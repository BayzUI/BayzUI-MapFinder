local _, ns = ...

local function bzMapOn(sharedOnly)
    local share = _G.BayzUI_Share
    local fn = type(share) == "table" and share[sharedOnly and "SharedMarksOn" or "MapMarksOn"]
    if type(fn) ~= "function" then return true end
    local ok, on = pcall(fn)
    return not ok or on ~= false
end

local CreateFrame = (ns.GamePad and ns.GamePad.MakeFrame) or CreateFrame

local pendingPropagate = {}
local propagateFrame
local function setPropagateClicks(frame, value)
    if not frame.SetPropagateMouseClicks then return end
    if InCombatLockdown and InCombatLockdown() then
        pendingPropagate[frame] = value
        if not propagateFrame then
            propagateFrame = CreateFrame("Frame")
            propagateFrame:SetScript("OnEvent", function()
                for f, v in pairs(pendingPropagate) do
                    pendingPropagate[f] = nil
                    f:SetPropagateMouseClicks(v)
                end
            end)
            pcall(propagateFrame.RegisterEvent, propagateFrame, "PLAYER_REGEN_ENABLED")
        end
        return
    end
    pendingPropagate[frame] = nil
    frame:SetPropagateMouseClicks(value)
end

local PANEL_LANG_INDEX = { deDE = 1, frFR = 2, esES = 3, esMX = 3, ruRU = 4, zhCN = 5, zhTW = 6, de = 1, fr = 2, es = 3, ru = 4 }
local function panelText(code, ko, en, others)
    if code == "koKR" or code == "ko" then return ko end
    local index = PANEL_LANG_INDEX[code or ""]
    return (index and others and others[index]) or en
end
local type, pairs, ipairs, tonumber, tostring, select, pcall = type, pairs, ipairs, tonumber, tostring, select, pcall

local WorldMapCanvasEnhancer = ns.WorldMapCanvasEnhancer or {}
ns.WorldMapCanvasEnhancer = WorldMapCanvasEnhancer

local Theme = ns.Theme
local L = ns.L
local ZONE_LEVEL_DATA = ns.ZONE_LEVEL_DATA
local TRANSIT_DATA = ns.TRANSIT_DATA
local FACTION_COLORS = ns.FACTION_COLORS

local revealStates = {}

function WorldMapCanvasEnhancer.resolvePartialTileFileSize(pixels)
    local size = 16
    while size < pixels do size = size * 2 end
    return size
end

function WorldMapCanvasEnhancer.revealUnexploredMapTiles(state)
    if not state then return end
    for index = 1, state.used do state.textures[index]:Hide() end
    state.used = 0
    if not (ns.DB and ns.DB.revealMap ~= false) or not BayzUIMapFinderRevealData then return end
    local mapFrame = state.mapFrame
    if not mapFrame:IsShown() then return end
    local uiMapID = mapFrame.GetMapID and mapFrame:GetMapID()
    local artID = uiMapID and C_Map and C_Map.GetMapArtID and C_Map.GetMapArtID(uiMapID)
    local artData = artID and BayzUIMapFinderRevealData[artID]
    if not artData then return end

    local tileW, tileH = 256, 256
    local artLayers = C_Map.GetMapArtLayers and C_Map.GetMapArtLayers(uiMapID)
    if artLayers and artLayers[1] and artLayers[1].tileWidth and artLayers[1].tileHeight then
        tileW, tileH = artLayers[1].tileWidth, artLayers[1].tileHeight
    end

    local mapInfo = C_Map.GetMapInfo and C_Map.GetMapInfo(uiMapID)
    local useTint = (ns.DB.revealTint ~= false) and mapInfo and mapInfo.mapType == 3

    local exploredKeys, exploredFiles = {}, {}
    local exList = C_MapExplorationInfo and C_MapExplorationInfo.GetExploredMapTextures and C_MapExplorationInfo.GetExploredMapTextures(uiMapID)
    for _, apiInfo in ipairs(exList or {}) do
        if apiInfo.textureWidth and apiInfo.textureHeight and apiInfo.offsetX and apiInfo.offsetY then
            exploredKeys[string.format("%d:%d:%d:%d", apiInfo.textureWidth, apiInfo.textureHeight, apiInfo.offsetX, apiInfo.offsetY)] = true
        end
        if apiInfo.fileDataIDs and apiInfo.fileDataIDs[1] then
            exploredFiles[apiInfo.fileDataIDs[1]] = true
        end
    end

    for lookupKey, filesStr in pairs(artData) do
        local files = { strsplit(",", filesStr) }
        local firstFile = tonumber(files[1])
        if not exploredKeys[lookupKey] and not (firstFile and exploredFiles[firstFile]) then
            local boxWidth, boxHeight, oxVal, oyVal = lookupKey:match("^(%d+):(%d+):(%d+):(%d+)$")
            boxWidth, boxHeight, oxVal, oyVal = tonumber(boxWidth), tonumber(boxHeight), tonumber(oxVal), tonumber(oyVal)
            if boxWidth and boxHeight and oxVal and oyVal then
                local numX = math.ceil(boxWidth / tileW)
                local numY = math.ceil(boxHeight / tileH)
                for rowIndex = 1, numY do
                    local pixH = (rowIndex < numY) and tileH or (boxHeight - tileH * (numY - 1))
                    local texH = (rowIndex < numY) and tileH or WorldMapCanvasEnhancer.resolvePartialTileFileSize(pixH)
                    for colIndex = 1, numX do
                        local pixW = (colIndex < numX) and tileW or (boxWidth - tileW * (numX - 1))
                        local texW = (colIndex < numX) and tileW or WorldMapCanvasEnhancer.resolvePartialTileFileSize(pixW)
                        local fileDataID = tonumber(files[(rowIndex - 1) * numX + colIndex])
                        if fileDataID and fileDataID > 0 then
                            state.used = state.used + 1
                            local textureRegion = state.textures[state.used]
                            if not textureRegion then
                                textureRegion = state.layer:CreateTexture(nil, "ARTWORK")
                                state.textures[state.used] = textureRegion
                            end
                            textureRegion:SetSize(pixW, pixH)
                            textureRegion:SetTexCoord(0, pixW / texW, 0, pixH / texH)
                            textureRegion:ClearAllPoints()
                            textureRegion:SetPoint("TOPLEFT", state.layer, "TOPLEFT", oxVal + tileW * (colIndex - 1), -(oyVal + tileH * (rowIndex - 1)))
                            textureRegion:SetTexture(fileDataID, nil, nil, "TRILINEAR")
                            if useTint then
                                textureRegion:SetVertexColor(0.62, 0.76, 0.92, 1.0)
                            else
                                textureRegion:SetVertexColor(1, 1, 1, 1)
                            end
                            textureRegion:Show()
                        end
                    end
                end
            end
        end
    end
end

local function attachMapLayer(map, layer)
    layer.owningMap = map
    layer.GetMap = function() return map end
    local function run(method, ...)
        local fn = layer[method]
        if type(fn) == "function" then fn(layer, ...) end
    end
    hooksecurefunc(map, "OnMapChanged", function() run("OnMapChanged") end)
    for _, method in ipairs({ "OnCanvasScaleChanged", "OnCanvasSizeChanged", "SetGlobalAlpha" }) do
        if type(map[method]) == "function" then
            local target = method == "SetGlobalAlpha" and "OnGlobalAlphaChanged" or method
            hooksecurefunc(map, method, function() run(target) end)
        end
    end
    map:HookScript("OnShow", function() run("OnShow"); run("RefreshAllData", true) end)
    map:HookScript("OnHide", function() run("OnHide") end)
end

function WorldMapCanvasEnhancer.bindMapExplorationPins(mapFrame)
    if not (mapFrame and mapFrame.OnMapChanged and mapFrame.HookScript and mapFrame.ScrollContainer and mapFrame.ScrollContainer.Child) then return end
    if revealStates[mapFrame] then return revealStates[mapFrame] end
    if not (MapCanvasDataProviderMixin and CreateFromMixins) then return end

    local state = { mapFrame = mapFrame, textures = {}, used = 0 }
    local layerFrame = CreateFrame("Frame", nil, mapFrame.ScrollContainer.Child)
    layerFrame:SetAllPoints()
    local levelsManager = mapFrame.GetPinFrameLevelsManager and mapFrame:GetPinFrameLevelsManager()
    local isLevelOk, frameLevel = pcall(function() return levelsManager:GetValidFrameLevel("PIN_FRAME_LEVEL_MAP_EXPLORATION") end)
    layerFrame:SetFrameLevel(isLevelOk and frameLevel or ((mapFrame.ScrollContainer.Child:GetFrameLevel() or 0) + 1))
    layerFrame:SetScript("OnEvent", function() WorldMapCanvasEnhancer.revealUnexploredMapTiles(state) end)
    state.layer = layerFrame

    local provider = CreateFromMixins(MapCanvasDataProviderMixin)
    provider.OnMapChanged = function() WorldMapCanvasEnhancer.revealUnexploredMapTiles(state) end
    provider.RefreshAllData = provider.OnMapChanged
    provider.RemoveAllData = function()
        for index = 1, state.used do state.textures[index]:Hide() end
        state.used = 0
    end
    provider.OnShow = function() layerFrame:RegisterEvent("MAP_EXPLORATION_UPDATED") end
    provider.OnHide = function() layerFrame:UnregisterEvent("MAP_EXPLORATION_UPDATED") end
    provider.OnGlobalAlphaChanged = function(self)
        local map = self:GetMap()
        if map and map.GetGlobalAlpha then layerFrame:SetAlpha(map:GetGlobalAlpha()) end
    end
    attachMapLayer(mapFrame, provider)
    provider:OnGlobalAlphaChanged()
    if mapFrame:IsShown() then provider:OnShow() end
    state.provider = provider
    revealStates[mapFrame] = state
    WorldMapCanvasEnhancer.revealUnexploredMapTiles(state)
    return state
end

function WorldMapCanvasEnhancer.syncMapExplorations()
    WorldMapCanvasEnhancer.bindMapExplorationPins(WorldMapFrame)
    WorldMapCanvasEnhancer.bindMapExplorationPins(BattlefieldMapFrame)
    for _, state in pairs(revealStates) do
        WorldMapCanvasEnhancer.revealUnexploredMapTiles(state)
    end
end

function WorldMapCanvasEnhancer.installMapFogRevealHooks()
    WorldMapCanvasEnhancer.bindMapExplorationPins(WorldMapFrame)
    WorldMapCanvasEnhancer.bindMapExplorationPins(BattlefieldMapFrame)
    local mapWatcher = CreateFrame("Frame")
    mapWatcher:RegisterEvent("ADDON_LOADED")
    mapWatcher:SetScript("OnEvent", function(_, _, addonName)
        if addonName == "Blizzard_WorldMap" then
            WorldMapCanvasEnhancer.bindMapExplorationPins(WorldMapFrame)
        elseif addonName == "Blizzard_BattlefieldMap" then
            WorldMapCanvasEnhancer.bindMapExplorationPins(BattlefieldMapFrame)
        end
    end)
end

function WorldMapCanvasEnhancer.mapPinFront()
    local f = _G.BayzUIMapPinFront
    if type(f) == "table" and (tonumber(f.v) or 0) >= 2 then return f end
    f = { v = 2 }
    local STRATA = { BACKGROUND = 1, LOW = 2, MEDIUM = 3, HIGH = 4, DIALOG = 5, FULLSCREEN = 6,
        FULLSCREEN_DIALOG = 7, TOOLTIP = 8 }
    function f.Restore(pin)
        if not pin then return end
        if pin.bzBaseLevel ~= nil then
            if pin.bzBaseStrata then pcall(pin.SetFrameStrata, pin, pin.bzBaseStrata) end

            if pin:GetFrameLevel() == pin.bzFrontLevel then pcall(pin.SetFrameLevel, pin, pin.bzBaseLevel) end
        end
        pin.bzBaseLevel, pin.bzBaseStrata, pin.bzFrontLevel = nil, nil, nil
        if f.pin == pin then f.pin = nil end
    end
    function f.Raise(pin)
        if not pin then return end
        if f.pin == pin then
            if pin:GetFrameLevel() == pin.bzFrontLevel then return end

            pin.bzBaseLevel = pin:GetFrameLevel()
        else
            if f.pin then f.Restore(f.pin) end
            pin.bzBaseLevel, pin.bzBaseStrata = pin:GetFrameLevel(), pin:GetFrameStrata()
            f.pin = pin
        end

        if (STRATA[pin.bzBaseStrata] or 0) < STRATA.HIGH then pcall(pin.SetFrameStrata, pin, "HIGH") end
        local parent = pin:GetParent()
        pcall(pin.SetFrameLevel, pin, ((parent and parent:GetFrameLevel()) or 0) + 1200)
        pin.bzFrontLevel = pin:GetFrameLevel()
    end
    _G.BayzUIMapPinFront = f
    return f
end
function WorldMapCanvasEnhancer.raisePin(pin) WorldMapCanvasEnhancer.mapPinFront().Raise(pin) end

function WorldMapCanvasEnhancer.lowerPin() end

local WORLD_BUFF_NAMES = {
    ony  = { ko = "오닉시아", en = "Onyxia" },
    nef  = { ko = "네파리안", en = "Nefarian" },
    zg   = { ko = "잔달라", en = "Zandalar" },
    rend = { ko = "렌드", en = "Warchief's Blessing" },
}

function WorldMapCanvasEnhancer.formatWorldBuffTimers()
    local share = ns.Share or _G.BayzUI_Share
    if type(share) ~= "table" or type(share.GetWorldBuffTimers) ~= "function" then return nil end
    local ok, raw = pcall(share.GetWorldBuffTimers)
    if not ok or type(raw) ~= "table" then return nil end
    local isKo = ns.activeLocale == "koKR"
    local nowTs = (type(GetServerTime) == "function" and GetServerTime()) or (type(time) == "function" and time()) or 0
    local lines = {}
    local function addEntry(key, rec)
        if type(rec) ~= "table" then return end
        local buffKey = tostring(rec.buff or rec.kind or rec.id or key or ""):lower()
        local labelDef = WORLD_BUFF_NAMES[buffKey]
        local label = (labelDef and (isKo and labelDef.ko or labelDef.en)) or rec.name or buffKey
        if not label or label == "" then return end
        local droppedAt = tonumber(rec.droppedAt or rec.t or rec.time or rec.at)
        local remaining = tonumber(rec.remaining or rec.cdLeft)
        local layer = tonumber(rec.layer or rec.z)
        local timePart
        if remaining and remaining > 0 then
            local hrs = math.floor(remaining / 3600)
            local mins = math.floor((remaining % 3600) / 60)
            if hrs > 0 then
                timePart = isKo and string.format("%d시간 %d분 남음", hrs, mins) or string.format("%dh %dm left", hrs, mins)
            else
                timePart = isKo and string.format("%d분 남음", mins) or string.format("%dm left", mins)
            end
        elseif droppedAt and droppedAt > 0 and nowTs >= droppedAt then
            local ago = nowTs - droppedAt
            if ago > 21600 then return end
            local hrs = math.floor(ago / 3600)
            local mins = math.floor((ago % 3600) / 60)
            if hrs > 0 then
                timePart = isKo and string.format("%d시간 %d분 전", hrs, mins) or string.format("%dh %dm ago", hrs, mins)
            elseif mins >= 1 then
                timePart = isKo and string.format("%d분 전", mins) or string.format("%dm ago", mins)
            else
                timePart = isKo and "방금" or "just now"
            end
        end
        if not timePart then return end
        local layerStr = (layer and layer > 0) and (isKo and (" · 위상 #" .. math.floor(layer)) or (" · Layer #" .. math.floor(layer))) or ""
        lines[#lines + 1] = label .. " " .. timePart .. layerStr
    end
    if raw[1] ~= nil then
        for i = 1, #raw do addEntry(i, raw[i]) end
    else
        local keys = {}
        for k in pairs(raw) do keys[#keys + 1] = k end
        table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
        for _, k in ipairs(keys) do addEntry(k, raw[k]) end
    end
    if #lines == 0 then return nil end
    return lines
end
ns.FormatWorldBuffTimers = WorldMapCanvasEnhancer.formatWorldBuffTimers

local mapCoordsFrame
function WorldMapCanvasEnhancer.refreshMapCoordsVisibility()
    if not mapCoordsFrame then return end
    if ns.DB and ns.DB.showCoords ~= false then
        mapCoordsFrame:Show()
    else
        mapCoordsFrame:Hide()
    end
end

function WorldMapCanvasEnhancer.initializeMapCoordOverlay()
    if mapCoordsFrame or not WorldMapFrame then return end
    local parentFrame = WorldMapFrame.BorderFrame or WorldMapFrame
    local windowFrame = CreateFrame("Frame", "BayzUIMapFinderCoordsFrame", parentFrame, BackdropTemplateMixin and "BackdropTemplate" or nil)
    windowFrame:SetSize(250, 20)
    local scrollFrame = WorldMapFrame.ScrollContainer or WorldMapFrame

    local placedW, placedH
    local function place()
        local spot = ns.DB and ns.DB.coordsSpot
        local w, h = scrollFrame:GetWidth(), scrollFrame:GetHeight()
        placedW, placedH = w, h
        windowFrame:ClearAllPoints()
        if type(spot) == "table" and tonumber(spot[1]) and tonumber(spot[2]) and w and h and w > 0 and h > 0 then
            local fx = math.min(1, math.max(0, tonumber(spot[1])))
            local fy = math.min(1, math.max(0, tonumber(spot[2])))
            windowFrame:SetPoint("CENTER", scrollFrame, "BOTTOMLEFT", fx * w, fy * h)
        else
            windowFrame:SetPoint("BOTTOM", scrollFrame, "BOTTOM", 0, 8)
        end
    end
    place()
    windowFrame:SetMovable(true)

    if windowFrame.SetDontSavePosition then pcall(windowFrame.SetDontSavePosition, windowFrame, true) end
    windowFrame:SetClampedToScreen(true)
    windowFrame:EnableMouse(true)
    windowFrame:RegisterForDrag("LeftButton")
    windowFrame:SetScript("OnDragStart", function(self) self.isDragged = true; self:StartMoving() end)
    windowFrame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        if self.SetUserPlaced then pcall(self.SetUserPlaced, self, false) end
        self.isDragged = nil
        local cx, cy = self:GetCenter()
        local left, bottom = scrollFrame:GetLeft(), scrollFrame:GetBottom()
        local w, h = scrollFrame:GetWidth(), scrollFrame:GetHeight()
        if cx and cy and left and bottom and w and h and w > 0 and h > 0 and ns.DB then

            local scale = (self:GetEffectiveScale() or 1) / (scrollFrame:GetEffectiveScale() or 1)
            ns.DB.coordsSpot = { (cx * scale - left) / w, (cy * scale - bottom) / h }
        end
        place()
    end)
    windowFrame:SetScript("OnMouseUp", function(_, button)
        if button == "RightButton" and ns.DB then
            ns.DB.coordsSpot = nil
            place()
        end
    end)
    windowFrame:SetScript("OnEnter", function(self)
        if self.lookRim and self.lookRim.SetLit then
            self.lookRim:SetLit(true)
        elseif self.SetBackdropBorderColor then
            self:SetBackdropBorderColor(Theme.accent[1], Theme.accent[2], Theme.accent[3], 1.0)
        end
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(L.coordsMoveTip or "Drag to move · Right-click: back to the default place", 1, 1, 1, 1, true)
        local wbLines = WorldMapCanvasEnhancer.formatWorldBuffTimers()
        if wbLines and #wbLines > 0 then
            local header = ns.activeLocale == "koKR" and "월드 버프 타이머" or "World Buff Timers"
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(header, 1, 0.84, 0.30)
            for _, line in ipairs(wbLines) do
                GameTooltip:AddLine("· " .. line, 0.85, 0.94, 0.98)
            end
        end
        GameTooltip:Show()
    end)
    windowFrame:SetScript("OnLeave", function(self)
        if self.lookRim and self.lookRim.SetLit then
            self.lookRim:SetLit(false)
        elseif self.SetBackdropBorderColor then
            self:SetBackdropBorderColor(0.204, 0.298, 0.357, 0.90)
        end
        GameTooltip:Hide()
    end)

    windowFrame:SetScript("OnHide", function(self)
        if not self.isDragged then return end
        self:StopMovingOrSizing()
        if self.SetUserPlaced then pcall(self.SetUserPlaced, self, false) end
        self.isDragged = nil
        place()
    end)
    windowFrame:SetFrameStrata("HIGH")
    windowFrame:SetFrameLevel((parentFrame:GetFrameLevel() or 10) + 50)
    local look = rawget(_G, "BayzUILook")
    if look and look.Panel then
        windowFrame.lookPanel = look.Panel(windowFrame, "window")
        if look.WindowRim then
            windowFrame.lookRim = look.WindowRim(windowFrame, Theme.accent)
        end
    elseif windowFrame.SetBackdrop then
        ns.UIKit:ApplyBackdrop(windowFrame)
        windowFrame:SetBackdropColor(0.071, 0.094, 0.122, 0.82)
        windowFrame:SetBackdropBorderColor(0.204, 0.298, 0.357, 0.90)
    end
    local displayText = windowFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    displayText:SetPoint("CENTER", 0, 0)
    if look and look.Text then look.Text(displayText, "outline") end
    windowFrame.txt = displayText

    local elapsedAcc = 0
    windowFrame:SetScript("OnUpdate", function(self, elapsed)
        elapsedAcc = elapsedAcc + (elapsed or 0)
        if elapsedAcc < 0.05 then return end
        elapsedAcc = 0
        if not WorldMapFrame:IsShown() then return end

        if not self.isDragged and (scrollFrame:GetWidth() ~= placedW or scrollFrame:GetHeight() ~= placedH) then place() end

        local uiMapID = WorldMapFrame.GetMapID and WorldMapFrame:GetMapID()
        local pStr = "--, --"
        if uiMapID and C_Map and C_Map.GetPlayerMapPosition then
            local coordPos = C_Map.GetPlayerMapPosition(uiMapID, "player")
            if coordPos then
                local pxVal, pyVal = coordPos:GetXY()
                local isSecret = issecretvalue and (issecretvalue(pxVal) or issecretvalue(pyVal))
                if pxVal and pyVal and not isSecret and (pxVal > 0 or pyVal > 0) then
                    pStr = string.format("%.1f, %.1f", pxVal * 100, pyVal * 100)
                end
            end
        end

        local cStr = "--, --"
        local scVal = WorldMapFrame.ScrollContainer
        if scVal and scVal.IsMouseOver and scVal:IsMouseOver() then
            local cxVal, cyVal
            if scVal.GetNormalizedCursorPosition then
                cxVal, cyVal = scVal:GetNormalizedCursorPosition()
            end
            if cxVal and cyVal and cxVal >= 0 and cxVal <= 1 and cyVal >= 0 and cyVal <= 1 then
                cStr = string.format("%.1f, %.1f", cxVal * 100, cyVal * 100)
            end
        end

        local nextText = string.format("|cff4bc8e8%s:|r |cffedf4f7%s|r   |cff4bc8e8%s:|r |cffedf4f7%s|r",
            L.playerCoord or "Player", pStr, L.cursorCoord or "Cursor", cStr)
        if self._lastText ~= nextText then
            self._lastText = nextText
            self.txt:SetText(nextText)
            local wantW = math.max(250, math.ceil((self.txt:GetStringWidth() or 0) + 24))
            if math.abs((self:GetWidth() or 0) - wantW) >= 2 then
                self:SetWidth(wantW)
            end
        end
    end)

    mapCoordsFrame = windowFrame
    WorldMapCanvasEnhancer.refreshMapCoordsVisibility()
end

local zoneLevelLabel, zoneLevelText, zoneFishText, zoneLevelByName

function WorldMapCanvasEnhancer.buildZoneLevelNames()
    zoneLevelByName = {}
    if not (C_Map and C_Map.GetMapInfo) then return end
    for mapID in pairs(ZONE_LEVEL_DATA) do
        local ok, info = pcall(C_Map.GetMapInfo, mapID)
        local name = ok and type(info) == "table" and info.name
        if type(name) == "string" and name ~= "" and not zoneLevelByName[name] then
            zoneLevelByName[name] = mapID
        end
    end
end

function WorldMapCanvasEnhancer.formatZoneLevel(minL, maxL)
    local pLvl = UnitLevel("player") or 1
    local color
    if pLvl < minL - 3 then
        color = "|cffff5050"
    elseif pLvl < minL then
        color = "|cffff9933"
    elseif pLvl <= maxL + 2 then
        color = "|cff55e673"
    else
        color = "|cff99aabb"
    end
    if minL == maxL then return string.format("%sLv.%d|r", color, minL) end
    return string.format("%sLv.%d-%d|r", color, minL, maxL)
end

function WorldMapCanvasEnhancer.refreshZoneLevelLabel()
    if not (zoneLevelText and zoneLevelLabel) then return end
    zoneLevelText:Hide()
    zoneFishText:Hide()
    if not (ns.DB and ns.DB.showZoneLevels ~= false) then return end
    if zoneLevelLabel.IsShown and not zoneLevelLabel:IsShown() then return end
    local nameFS = zoneLevelLabel.Name
    local name = nameFS and nameFS:GetText()
    if type(name) ~= "string" or (issecretvalue and issecretvalue(name)) or name == "" then return end
    if not zoneLevelByName then WorldMapCanvasEnhancer.buildZoneLevelNames() end
    local mapID = zoneLevelByName[name]
    local zInfo = mapID and ZONE_LEVEL_DATA[mapID]
    if not zInfo then return end

    local anchor = nameFS
    local descFS = zoneLevelLabel.Description
    local desc = descFS and descFS.GetText and descFS:GetText()
    if type(desc) == "string" and not (issecretvalue and issecretvalue(desc)) and desc ~= "" then anchor = descFS end
    zoneLevelText:ClearAllPoints()
    zoneLevelText:SetPoint("TOP", anchor, "BOTTOM", 0, -4)

    local text = WorldMapCanvasEnhancer.formatZoneLevel(zInfo[1], zInfo[2])
    local fishReq = zInfo[3]
    if fishReq and fishReq > 0 then
        text = text .. string.format("   |TInterface\\Icons\\Trade_Fishing:0:0:0:0:64:64:5:59:5:59|t |cff7ecbe0%d|r", fishReq)
    end
    zoneLevelText:SetText(text)
    zoneLevelText:Show()
end

function WorldMapCanvasEnhancer.installZoneLevelHeaderHook()
    if zoneLevelLabel or not (WorldMapFrame and WorldMapFrame.dataProviders) then return end
    local labelFrame
    for provider in pairs(WorldMapFrame.dataProviders) do
        local label = type(provider) == "table" and provider.Label
        if label and label.Name and type(label.Name.SetText) == "function" then
            labelFrame = label
            break
        end
    end
    if not labelFrame then return end
    zoneLevelLabel = labelFrame

    local holder = CreateFrame("Frame", nil, WorldMapFrame.ScrollContainer or WorldMapFrame)
    holder:SetAllPoints()
    holder:SetFrameStrata("HIGH")
    holder:EnableMouse(false)
    zoneLevelText = holder:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    zoneFishText = holder:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    local look = rawget(_G, "BayzUILook")
    local font, size, flags = labelFrame.Name:GetFont()
    local lvlH = size and math.max(10, math.floor(size * 0.65 + 0.5)) or 14
    local fishH = size and math.max(9, math.floor(size * 0.45 + 0.5)) or 11
    if look and look.Text then
        look.Text(zoneLevelText, "outline", { height = lvlH })
        look.Text(zoneFishText, "outline", { height = fishH })
    elseif font and size then
        zoneLevelText:SetFont(font, lvlH, flags)
        zoneFishText:SetFont(font, fishH, flags)
        zoneLevelText:SetShadowOffset(1, -1)
        zoneLevelText:SetShadowColor(0, 0, 0, 1)
        zoneFishText:SetShadowOffset(1, -1)
        zoneFishText:SetShadowColor(0, 0, 0, 1)
    end
    zoneFishText:SetPoint("TOP", zoneLevelText, "BOTTOM", 0, -2)
    zoneLevelText:Hide()
    zoneFishText:Hide()

    local refresh = WorldMapCanvasEnhancer.refreshZoneLevelLabel
    hooksecurefunc(labelFrame.Name, "SetText", refresh)
    if labelFrame.Description and type(labelFrame.Description.SetText) == "function" then
        hooksecurefunc(labelFrame.Description, "SetText", refresh)
    end
    if labelFrame.HookScript then
        labelFrame:HookScript("OnShow", refresh)
        labelFrame:HookScript("OnHide", refresh)
    end
    refresh()
end

function WorldMapCanvasEnhancer.readCVar(name)
    if C_CVar and C_CVar.GetCVar then
        local ok, value = pcall(C_CVar.GetCVar, name)
        if ok then return value end
    end
    if type(GetCVar) == "function" then
        local ok, value = pcall(GetCVar, name)
        if ok then return value end
    end
end

function WorldMapCanvasEnhancer.writeCVar(name, value)
    if C_CVar and C_CVar.SetCVar then
        if pcall(C_CVar.SetCVar, name, value) then return end
    end
    if type(SetCVar) == "function" then pcall(SetCVar, name, value) end
end

function WorldMapCanvasEnhancer.commitMapFade()
    if not ns.DB then return end
    if ns.DB.noMapFade ~= false then
        if ns.DB.mapFadeOriginal == nil then
            local current = WorldMapCanvasEnhancer.readCVar("mapFade")
            if type(current) ~= "string" or current == "" then current = nil end

            if current == "0" and not ns.DB.mapFadeSaveV1 then
                local ok, default
                if C_CVar and C_CVar.GetCVarDefault then ok, default = pcall(C_CVar.GetCVarDefault, "mapFade") end
                current = (ok and type(default) == "string" and default ~= "") and default or "1"
            end
            ns.DB.mapFadeOriginal = current or "1"
        end
        ns.DB.mapFadeSaveV1 = true
        if WorldMapCanvasEnhancer.readCVar("mapFade") ~= "0" then
            WorldMapCanvasEnhancer.writeCVar("mapFade", "0")
        end
    elseif ns.DB.mapFadeOriginal ~= nil then
        WorldMapCanvasEnhancer.writeCVar("mapFade", tostring(ns.DB.mapFadeOriginal))
        ns.DB.mapFadeOriginal = nil
    end
end

local backdropOriginalAlpha
local backdropTouched = false
local backdropHooked = false
local backdropMouse

function WorldMapCanvasEnhancer.commitBackdropMouse(holder, clear)
    if not (holder and holder.EnableMouse and holder.IsMouseEnabled) then return end
    if holder.IsProtected and holder:IsProtected() and InCombatLockdown and InCombatLockdown() then return end
    if clear then
        if not backdropMouse then
            local click = holder.IsMouseClickEnabled and holder:IsMouseClickEnabled()
            local motion = holder.IsMouseMotionEnabled and holder:IsMouseMotionEnabled()
            if click == nil then click = holder:IsMouseEnabled() end
            if motion == nil then motion = holder:IsMouseEnabled() end
            backdropMouse = { click and true or false, motion and true or false,
                holder.IsMouseWheelEnabled and holder:IsMouseWheelEnabled() and true or false }
        end
        holder:EnableMouse(false)
        if holder.EnableMouseWheel then holder:EnableMouseWheel(false) end
    elseif backdropMouse then
        local saved = backdropMouse
        backdropMouse = nil
        if holder.SetMouseClickEnabled and holder.SetMouseMotionEnabled then
            holder:SetMouseClickEnabled(saved[1])
            holder:SetMouseMotionEnabled(saved[2])
        else
            holder:EnableMouse(saved[1] or saved[2])
        end
        if holder.EnableMouseWheel then holder:EnableMouseWheel(saved[3]) end
    end
end

function WorldMapCanvasEnhancer.getMapBackdropTexture()
    local mapFrame = _G.WorldMapFrame
    local holder = mapFrame and mapFrame.BlackoutFrame
    local tex = holder and holder.Blackout
    if tex and type(tex.SetAlpha) == "function" then return tex end
    return nil
end

function WorldMapCanvasEnhancer.commitMapBackdrop()
    local tex = WorldMapCanvasEnhancer.getMapBackdropTexture()
    if not tex then return end
    local value = ns.DB and ns.DB.mapBackdropAlpha
    if type(value) == "number" then
        if value < 0 then value = 0 elseif value > 1 then value = 1 end
        if not backdropTouched then
            local current = type(tex.GetAlpha) == "function" and tex:GetAlpha() or nil
            if type(current) ~= "number" or (issecretvalue and issecretvalue(current)) then current = 1 end
            backdropOriginalAlpha = current
            backdropTouched = true
        end
        tex:SetAlpha(value)
        WorldMapCanvasEnhancer.commitBackdropMouse(tex:GetParent(), value <= 0)
    elseif backdropTouched then
        tex:SetAlpha(backdropOriginalAlpha or 1)
        backdropTouched = false
        WorldMapCanvasEnhancer.commitBackdropMouse(tex:GetParent(), false)
    end
end

function WorldMapCanvasEnhancer.installMapBackdropHooks()
    if backdropHooked then return end
    local mapFrame = _G.WorldMapFrame
    if not mapFrame then return end
    backdropHooked = true
    local apply = WorldMapCanvasEnhancer.commitMapBackdrop
    mapFrame:HookScript("OnShow", apply)
    mapFrame:HookScript("OnSizeChanged", apply)
    for _, method in ipairs({ "Maximize", "Minimize", "SynchronizeDisplayState" }) do
        if type(mapFrame[method]) == "function" then
            hooksecurefunc(mapFrame, method, apply)
        end
    end
    local holder = mapFrame.BlackoutFrame
    if holder and holder.HookScript then holder:HookScript("OnShow", apply) end
    apply()
end

local transitPins = {}
local activeTransitCount = 0
local TRANSIT_ICONS = {
    boat = "Interface\\AddOns\\BayzUI-MapFinder\\Media\\Transit-Boat",
    zepp = "Interface\\AddOns\\BayzUI-MapFinder\\Media\\Transit-Zeppelin",
    tram = "Interface\\AddOns\\BayzUI-MapFinder\\Media\\Transit-Tram",
    portal = "Interface\\AddOns\\BayzUI-MapFinder\\Media\\Transit-Portal",
    lift = "Interface\\AddOns\\BayzUI-MapFinder\\Media\\Transit-Lift",
    exit ="Interface\\Buttons\\UI-SpellbookIcon-NextPage-Up",
}
local pendingTransitMapID, transitNavigationFrame

function WorldMapCanvasEnhancer.reportTransitNavigation(key, target)
    local message = L[key]
    if not message then return end
    if target then message = message:format(target) end
    if InCombatLockdown and InCombatLockdown() then
        if GameTooltip and GameTooltip:IsShown() then
            GameTooltip:AddLine(message, unpack(Theme.warn))
            GameTooltip:Show()
        end
        return
    end
    if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage("|cff4bc8e8BayzUI - Map Finder:|r " .. message) end
end

function WorldMapCanvasEnhancer.openTransitMap(target)
    target = tonumber(target)
    if not target or not WorldMapFrame or not (C_Map and C_Map.OpenWorldMap) then return end

    if ns.IsGamePadUI() then return end
    if InCombatLockdown and InCombatLockdown() then
        pendingTransitMapID = target
        if not transitNavigationFrame then
            transitNavigationFrame = CreateFrame("Frame")
            transitNavigationFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
            transitNavigationFrame:SetScript("OnEvent", function()
                local mapID = pendingTransitMapID
                pendingTransitMapID = nil
                if mapID then WorldMapCanvasEnhancer.openTransitMap(mapID) end
            end)
        end
        WorldMapCanvasEnhancer.reportTransitNavigation("transitQueued")
        return
    end
    local function navigate()
        if InCombatLockdown and InCombatLockdown() then
            WorldMapCanvasEnhancer.openTransitMap(target)
            return
        end

        local ok, errorText = pcall(C_Map.OpenWorldMap, target)
        if ok and WorldMapFrame.GetMapID then
            local readable, current = pcall(WorldMapFrame.GetMapID, WorldMapFrame)
            ok = readable and current == target
        end
        if not ok then
            ns.lastTransitNavigationError = errorText or "Map did not change"
            WorldMapCanvasEnhancer.reportTransitNavigation("transitFailed", target)
        elseif GameTooltip then
            GameTooltip:Hide()
        end
    end

    if C_Timer and C_Timer.After then C_Timer.After(0, navigate) else navigate() end
end

function WorldMapCanvasEnhancer.obtainTransitPin(entryIndex)
    local pin = transitPins[entryIndex]
    if pin then return pin end
    local canvasFrame = (WorldMapFrame and WorldMapFrame.GetCanvas and WorldMapFrame:GetCanvas())
        or (_G.BayzUIWorldMapDock and _G.BayzUIWorldMapDock:GetCanvas())
        or WorldMapFrame
    pin = CreateFrame("Button", nil, canvasFrame)
    if ns.GamePad and ns.GamePad.MapMark then ns.GamePad.MapMark(pin) end
    pin:EnableMouse(true)
    pin:RegisterForClicks("LeftButtonUp")
    if pin.SetMouseClickEnabled then pin:SetMouseClickEnabled(true) end
    setPropagateClicks(pin, false)
    pin:SetSize(20, 20)
    pin:SetFrameStrata("HIGH")
    pin:SetFrameLevel((canvasFrame:GetFrameLevel() or 10) + 180)
    local iconTex = pin:CreateTexture(nil, "ARTWORK")
    iconTex:SetAllPoints()
    pin.icon = iconTex
    pin:SetScript("OnEnter", function(self)
        local apiInfo = self.info
        if not apiInfo then return end
        if apiInfo.exit then

            local destName = ns.ZoneExits and ns.ZoneExits.MapName(apiInfo.dest) or tostring(apiInfo.dest)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(string.format(L.zoneExitTo or "To %s", destName), unpack(Theme.accent))
            GameTooltip:AddLine(L.transitClick or "Click: Open destination map", unpack(Theme.muted))
            GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
            GameTooltip:Show()
            if _G.BayzUITooltipTagSizer and _G.BayzUITooltipTagSizer.Refit then pcall(_G.BayzUITooltipTagSizer.Refit, GameTooltip) end
            return
        end
        local hasKo = (ns.activeLocale == "koKR")
        local titleStr = hasKo and apiInfo.ko or apiInfo.en
        local fcVal = FACTION_COLORS[apiInfo.fac] or FACTION_COLORS.N
        local facText = (apiInfo.fac == "A" and panelText(ns.activeLocale, "얼라이언스", "Alliance", { "Allianz", "Alliance", "Alianza", "Альянс", "联盟", "聯盟" }))
            or (apiInfo.fac == "H" and panelText(ns.activeLocale, "호드", "Horde", { "Horde", "Horde", "Horda", "Орда", "部落", "部落" }))
            or panelText(ns.activeLocale, "중립", "Neutral", { "Neutral", "Neutre", "Neutral", "Нейтрально", "中立", "中立" })
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        if apiInfo.members then

            local zoneInfo = C_Map.GetMapInfo and C_Map.GetMapInfo(apiInfo.zone)
            GameTooltip:SetText(zoneInfo and zoneInfo.name or titleStr, unpack(Theme.accent))
            for _, member in ipairs(apiInfo.members) do
                local mc = FACTION_COLORS[member.fac] or FACTION_COLORS.N
                GameTooltip:AddLine(hasKo and member.ko or member.en, mc[1], mc[2], mc[3], true)
            end
            GameTooltip:AddLine(L.transitClickZone or (hasKo and "클릭: 이 지역 지도 열기" or "Click: Open this zone's map"), unpack(Theme.muted))
            GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
            GameTooltip:Show()
            if _G.BayzUITooltipTagSizer and _G.BayzUITooltipTagSizer.Refit then pcall(_G.BayzUITooltipTagSizer.Refit, GameTooltip) end
            return
        end
        GameTooltip:SetText(titleStr, unpack(Theme.accent))
        GameTooltip:AddLine(string.format("[%s] (%.1f, %.1f)", facText, apiInfo.x, apiInfo.y), fcVal[1], fcVal[2], fcVal[3])
        local liveT = rawget(_G, "BayzUI_LiveTransit")
        local fmDB = rawget(_G, "BayzUI_FlightMapDB")
        if type(liveT) == "table" and type(liveT.FindForStop) == "function"
            and type(liveT.Predict) == "function" and type(liveT.StatusText) == "function"
            and (type(fmDB) ~= "table" or fmDB.liveTransit ~= false) then
            local curMapID = WorldMapFrame and WorldMapFrame.GetMapID and WorldMapFrame:GetMapID()
            local r, side = curMapID and liveT.FindForStop(curMapID, apiInfo.x, apiInfo.y, apiInfo.kind)
            if r and side then
                local pred = liveT.Predict(r.id, side)
                local statusTxt, sr, sg, sb = liveT.StatusText(pred)
                if type(statusTxt) == "string" and statusTxt ~= "" then
                    GameTooltip:AddLine(statusTxt, sr or 1, sg or 0.84, sb or 0.3)
                end
            end
        end
        if apiInfo.dest then
            GameTooltip:AddLine(L.transitClick or "Click: Open destination map", unpack(Theme.muted))
        end
        GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
        GameTooltip:Show()
        if _G.BayzUITooltipTagSizer and _G.BayzUITooltipTagSizer.Refit then pcall(_G.BayzUITooltipTagSizer.Refit, GameTooltip) end
    end)
    pin:SetScript("OnLeave", function() GameTooltip:Hide() end)
    pin:HookScript("OnEnter", WorldMapCanvasEnhancer.raisePin)
    pin:HookScript("OnLeave", WorldMapCanvasEnhancer.lowerPin)
    pin:SetScript("OnMouseDown", function(self, button)
        if button ~= "LeftButton" then return end
        local apiInfo = self.info
        local target = apiInfo and (apiInfo.members and apiInfo.zone or apiInfo.dest)
        if target then WorldMapCanvasEnhancer.openTransitMap(target) end
    end)
    if ns.PassMapRightClicks then ns.PassMapRightClicks(pin) end
    transitPins[entryIndex] = pin
    return pin
end

function WorldMapCanvasEnhancer.anchorTransitPin(pin, canvasFrame, cwVal, chVal, cScale)
    local pinScale = 1 / cScale
    pin:SetScale(pinScale)
    pin:ClearAllPoints()
    pin:SetPoint("CENTER", canvasFrame, "TOPLEFT", (pin.nx * cwVal) / pinScale, -(pin.ny * chVal) / pinScale)
end

function WorldMapCanvasEnhancer.canvasMetrics()
    local canvasFrame = (WorldMapFrame and WorldMapFrame.GetCanvas and WorldMapFrame:GetCanvas())
        or (_G.BayzUIWorldMapDock and _G.BayzUIWorldMapDock:GetCanvas())
        or WorldMapFrame
    if not canvasFrame then return nil end
    local cwVal, chVal = canvasFrame:GetWidth(), canvasFrame:GetHeight()
    if not cwVal or not chVal or cwVal <= 0 or chVal <= 0 then return nil end
    local cScale = (WorldMapFrame.GetCanvasScale and WorldMapFrame:GetCanvasScale()) or 1
    if not cScale or cScale <= 0 then cScale = 1 end
    return canvasFrame, cwVal, chVal, cScale
end

function WorldMapCanvasEnhancer.rescaleTransitPins()
    if activeTransitCount == 0 then return end
    local canvasFrame, cwVal, chVal, cScale = WorldMapCanvasEnhancer.canvasMetrics()
    if not canvasFrame then return end
    for index = 1, activeTransitCount do
        local pin = transitPins[index]
        if pin and pin:IsShown() and pin.nx then
            WorldMapCanvasEnhancer.anchorTransitPin(pin, canvasFrame, cwVal, chVal, cScale)
        end
    end
end

local TRANSIT_MERGE_DISTANCE = 1.2

function WorldMapCanvasEnhancer.filterTransitByFaction(stops, playerFaction)
    local visible = {}
    for _, stop in ipairs(stops or {}) do
        local enemy = (playerFaction == "Horde" and stop.fac == "A")
            or (playerFaction == "Alliance" and stop.fac == "H")
        if not enemy then visible[#visible + 1] = stop end
    end
    return visible
end

local LIFT_DOOR_NEAR = 4
function WorldMapCanvasEnhancer.nearLift(stops, item)
    for _, stop in ipairs(stops) do
        if stop.kind == "lift" and stop.dest == item.dest and math.abs(stop.x - item.x) < LIFT_DOOR_NEAR
            and math.abs(stop.y - item.y) < LIFT_DOOR_NEAR then
            return true
        end
    end
    return false
end

function WorldMapCanvasEnhancer.collectTransitForMap(uiMapID)
    local playerFaction = UnitFactionGroup and UnitFactionGroup("player")
    local direct = WorldMapCanvasEnhancer.filterTransitByFaction(TRANSIT_DATA[uiMapID], playerFaction)
    local mapInfo = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(uiMapID)
    local mapType = mapInfo and mapInfo.mapType
    local isOverview = Enum and Enum.UIMapType and (mapType == Enum.UIMapType.Continent or mapType == Enum.UIMapType.World
        or mapType == Enum.UIMapType.Cosmic)
    if not isOverview or not (C_Map and C_Map.GetMapRectOnMap) then

        if not isOverview and ns.ZoneExits and ns.ZoneExits.ForMap then
            local okExits, exits = pcall(ns.ZoneExits.ForMap, uiMapID)
            if okExits and type(exits) == "table" then
                for _, item in ipairs(exits) do
                    if not WorldMapCanvasEnhancer.nearLift(direct, item) then direct[#direct + 1] = item end
                end
            end
        end
        return direct
    end
    local groups = {}
    for zoneID, stops in pairs(TRANSIT_DATA) do
        local ok, minX, maxX, minY, maxY = pcall(C_Map.GetMapRectOnMap, zoneID, uiMapID)
        if ok and minX and maxX and minY and maxY and maxX > minX and maxY > minY then
            for _, stop in ipairs(WorldMapCanvasEnhancer.filterTransitByFaction(stops, playerFaction)) do

                if stop.kind ~= "lift" then
                    local x = (minX + (stop.x / 100) * (maxX - minX)) * 100
                    local y = (minY + (stop.y / 100) * (maxY - minY)) * 100
                    local group
                    for _, existing in ipairs(groups) do
                        if existing.kind == stop.kind and math.abs(existing.x - x) < TRANSIT_MERGE_DISTANCE and math.abs(existing.y - y) < TRANSIT_MERGE_DISTANCE then
                            group = existing
                            break
                        end
                    end
                    if group then
                        local duplicate = false
                        for _, member in ipairs(group.members) do
                            if member.en == stop.en then duplicate = true break end
                        end
                        if not duplicate then group.members[#group.members + 1] = stop end
                    else
                        groups[#groups + 1] = { kind = stop.kind, fac = stop.fac, x = x, y = y, ko = stop.ko, en = stop.en,
                            zone = zoneID, members = { stop } }
                    end
                end
            end
        end
    end
    return groups
end

local EXIT_ATLAS = { u = "poi-door-up", d = "poi-door-down", l = "poi-door-left", r = "poi-door-right" }
local exitAtlasKnown = {}
function WorldMapCanvasEnhancer.exitAtlas(dir)
    local atlas = EXIT_ATLAS[dir] or "poi-door"
    local known = exitAtlasKnown[atlas]
    if known == nil then
        known = false
        if C_Texture and C_Texture.GetAtlasInfo then
            local ok, info = pcall(C_Texture.GetAtlasInfo, atlas)
            known = ok and type(info) == "table" or false
        end
        exitAtlasKnown[atlas] = known
    end
    if known then return atlas end
    if atlas ~= "poi-door" then return WorldMapCanvasEnhancer.exitAtlas(nil) end
    return nil
end

function WorldMapCanvasEnhancer.renderWorldTransitMarkers()
    for index = 1, #transitPins do
        transitPins[index]:Hide()
    end
    activeTransitCount = 0
    if not (ns.DB and ns.DB.showTransit ~= false) or not bzMapOn() then return end
    if not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    local uiMapID = WorldMapFrame.GetMapID and WorldMapFrame:GetMapID()
    local itemList = uiMapID and WorldMapCanvasEnhancer.collectTransitForMap(uiMapID)
    if not itemList or #itemList == 0 then return end

    local canvasFrame, cwVal, chVal, cScale = WorldMapCanvasEnhancer.canvasMetrics()
    if not canvasFrame then return end

    for index = 1, #itemList do
        local apiInfo = itemList[index]
        local pin = WorldMapCanvasEnhancer.obtainTransitPin(index)
        pin:SetParent(canvasFrame)
        pin.info = apiInfo
        local texture = TRANSIT_ICONS[apiInfo.kind] or TRANSIT_ICONS.boat
        local atlas = apiInfo.exit and WorldMapCanvasEnhancer.exitAtlas(apiInfo.dir)
        if atlas then
            pin.icon:SetAtlas(atlas)
            pin:SetHighlightAtlas(atlas, "ADD")
        else
            pin.icon:SetTexture(texture)
            pin.icon:SetTexCoord(0, 1, 0, 1)
            pin:SetHighlightTexture(texture, "ADD")
        end
        local highlight = pin:GetHighlightTexture()
        if highlight then
            if not atlas then highlight:SetTexCoord(0, 1, 0, 1) end
            highlight:SetAlpha(0.3)
        end
        pin.nx, pin.ny = apiInfo.x / 100, apiInfo.y / 100
        WorldMapCanvasEnhancer.anchorTransitPin(pin, canvasFrame, cwVal, chVal, cScale)
        pin:Show()
        activeTransitCount = index
    end
end

ns.RevealPinOverlays = WorldMapCanvasEnhancer.revealUnexploredMapTiles
ns.HookMapExplorationPins = WorldMapCanvasEnhancer.bindMapExplorationPins
ns.RefreshMapExplorations = WorldMapCanvasEnhancer.syncMapExplorations
ns.SetupMapReveal = WorldMapCanvasEnhancer.installMapFogRevealHooks
ns.UpdateMapCoordsVisibility = WorldMapCanvasEnhancer.refreshMapCoordsVisibility
ns.SetupMapCoords = WorldMapCanvasEnhancer.initializeMapCoordOverlay
ns.SetupZoneLevels = WorldMapCanvasEnhancer.installZoneLevelHeaderHook
ns.RefreshZoneLevelLabel = WorldMapCanvasEnhancer.refreshZoneLevelLabel
ns.ApplyMapFade = WorldMapCanvasEnhancer.commitMapFade
ns.ApplyMapBackdrop = WorldMapCanvasEnhancer.commitMapBackdrop
ns.SetupMapBackdrop = WorldMapCanvasEnhancer.installMapBackdropHooks
ns.GetMapBackdropTexture = WorldMapCanvasEnhancer.getMapBackdropTexture
ns.AcquireTransitPin = WorldMapCanvasEnhancer.obtainTransitPin
ns.RefreshTransitPins = WorldMapCanvasEnhancer.renderWorldTransitMarkers
ns.RescaleTransitPins = WorldMapCanvasEnhancer.rescaleTransitPins

do
    local share = _G.BayzUI_Share
    if type(share) == "table" and type(share.RegisterCallback) == "function" then
        share.RegisterCallback("BayzUI-MapFinder-Marks", function(kinds)
            if type(kinds) ~= "table" or not kinds.mapMarks then return end
            for _, fn in ipairs({ ns.RefreshTransitPins, ns.RefreshServiceNpcPins, ns.RefreshQuestLogPins, ns.RefreshQuestObjectivePins,
                ns.LibraryBookFinder and ns.LibraryBookFinder.Refresh }) do
                if type(fn) == "function" then pcall(fn) end
            end
        end)
    end
end
