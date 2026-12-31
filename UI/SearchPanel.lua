local _, ns = ...

local CreateFrame = (ns.GamePad and ns.GamePad.MakeFrame) or CreateFrame

local PANEL_LANG_INDEX = { deDE = 1, frFR = 2, esES = 3, esMX = 3, ruRU = 4, zhCN = 5, zhTW = 6, de = 1, fr = 2, es = 3, ru = 4 }
local function panelText(code, ko, en, others)
    if code == "koKR" or code == "ko" then return ko end
    local index = PANEL_LANG_INDEX[code or ""]
    return (index and others and others[index]) or en
end

local EntityExplorerPanel = ns.EntityExplorerPanel or {}
ns.EntityExplorerPanel = EntityExplorerPanel

local Theme = ns.Theme
local L = ns.L
local lower = ns.ToLowerSafeString
local KIND_COLORS = ns.KIND_COLORS
local LANG_ALIASES = ns.LANG_ALIASES

local pendingMapID, pendingMapEntry, combatMapWatcher
local function inCombat() return InCombatLockdown and InCombatLockdown() and true or false end
local function combatNote()

    if UIErrorsFrame and UIErrorsFrame.AddMessage and L.combatNote then
        pcall(UIErrorsFrame.AddMessage, UIErrorsFrame, L.combatNote, 1, 0.82, 0)
    end
end
local function moveWorldMap(uiMapID)
    if not (uiMapID and WorldMapFrame and C_Map and C_Map.OpenWorldMap) or ns.IsGamePadUI() then return false end
    if inCombat() then
        local repeated = pendingMapID == uiMapID and pendingMapEntry == ns.selectedEntity
        pendingMapID, pendingMapEntry = uiMapID, ns.selectedEntity
        if not combatMapWatcher then
            combatMapWatcher = CreateFrame("Frame")
            pcall(combatMapWatcher.RegisterEvent, combatMapWatcher, "PLAYER_REGEN_ENABLED")
            combatMapWatcher:SetScript("OnEvent", function()
                local id, entry = pendingMapID, pendingMapEntry
                pendingMapID, pendingMapEntry = nil, nil
                if not id or inCombat() or ns.selectedEntity ~= entry then return end
                if not (WorldMapFrame and WorldMapFrame:IsShown()) or ns.IsGamePadUI() then return end
                pcall(C_Map.OpenWorldMap, id)
                if ns.RefreshMapPins then pcall(ns.RefreshMapPins) end
            end)
        end
        if not repeated then combatNote() end
        return false
    end
    pendingMapID, pendingMapEntry = nil, nil
    return pcall(C_Map.OpenWorldMap, uiMapID)
end
local BADGE_PREFIX_POOLS = ns.BADGE_PREFIX_POOLS
local HERB_SKILL_BY_OBJECT = ns.HERB_SKILL_BY_OBJECT
local MINE_SKILL_BY_OBJECT = ns.MINE_SKILL_BY_OBJECT
local localizeZoneIdentifier = ns.FormatLocalizedZoneName
local bootstrapDB = ns.InitializeDatabase
local determineLocale = ns.SynchronizeActiveLocale
local createMapFinderButton = ns.CreateStyledButton
local resolveLocalizedEntityName = ns.GetLocalizedEntityName
local resolveLocalizedSubTitle = ns.GetLocalizedEntitySubtitle
local projectWorldSpawnToMap = ns.ProjectSpawnToWorldMapCoords
local resolveEntityZoneKey = ns.GetPrimaryEntityZoneKey
local resolveEntityZoneName = ns.GetPrimaryEntityZoneDisplayName
local buildGatheringSkillBadge = ns.FormatGatherSkillTag
local composePetRowTag = ns.FormatPetRowTag
local addPetTooltipLines = ns.AddPetTooltipLines
local parseSearchQueryTokens = ns.ParseQueryMatchers
local matchEntityZoneAgainstToken = ns.MatchEntityZoneFast
local matchEntityAgainstAllTokens = ns.MatchEntityAllTokens
local isFriendlyServiceNpc = ns.IsFriendlyNpcEntity
local acquireCategoryEntityPool = ns.GetSearchPool
local installMapFogRevealHooks = ns.SetupMapReveal
local initializeMapCoordOverlay = ns.SetupMapCoords
local installZoneLevelHeaderHook = ns.SetupZoneLevels
local commitMapFade = ns.ApplyMapFade
local installMapBackdropHooks = ns.SetupMapBackdrop
local renderWorldTransitMarkers = ns.RefreshTransitPins
local buildMapFinderSettingsFrame = ns.CreateSettingsPanel

local mapPins = {}
local activePinCount = 0
ns.selectedEntity = nil
ns.selectedSpawnIdx = 1
local pinAnimFrame = CreateFrame("Frame")
local animTime = 0
local renderActiveEntityMapPins
local refreshRows

local pointedWaypoint
local settingWaypoint = false
local function readUserWaypoint()
    if not (C_Map and C_Map.HasUserWaypoint and C_Map.GetUserWaypoint) then return nil end
    local okHas, has = pcall(C_Map.HasUserWaypoint)
    if not okHas or has ~= true then return nil end
    local ok, point = pcall(C_Map.GetUserWaypoint)
    if not ok or type(point) ~= "table" then return nil end
    local pos, x, y = point.position, nil, nil
    if type(pos) == "table" then
        if type(pos.GetXY) == "function" then
            local okXY, a, b = pcall(pos.GetXY, pos)
            if okXY then x, y = a, b end
        end
        if x == nil or y == nil then x, y = pos.x, pos.y end
    end
    local secret = _G.issecretvalue
    if secret and (secret(point.uiMapID) or secret(x) or secret(y)) then return nil end
    if type(point.uiMapID) ~= "number" or type(x) ~= "number" or type(y) ~= "number" then return nil end
    return point.uiMapID, x, y
end

local function notePointedWaypoint()
    local mapID, x, y = readUserWaypoint()
    pointedWaypoint = mapID and { map = mapID, x = x, y = y } or nil
end

function ns.SetWaypointSilently(anchorPoint)
    if not (anchorPoint and C_Map and C_Map.SetUserWaypoint) then return false end
    settingWaypoint = true
    local ok = pcall(C_Map.SetUserWaypoint, anchorPoint)
    settingWaypoint = false
    notePointedWaypoint()
    return ok
end

local statusRegion
local lastSmartFlight
local updateLiveStatusStrip

local function formatSmartEta(sec)
    if type(sec) ~= "number" or sec <= 0 then return nil end
    sec = math.floor(sec + 0.5)
    local ko = ns.activeLocale == "koKR"
    if sec < 60 then
        return ko and (tostring(sec) .. "초") or (tostring(sec) .. "s")
    end
    local m, s = math.floor(sec / 60), sec % 60
    if s == 0 then
        return ko and (tostring(m) .. "분") or (tostring(m) .. "m")
    end
    return ko and (tostring(m) .. "분 " .. tostring(s) .. "초") or (tostring(m) .. "m " .. tostring(s) .. "s")
end

local function applySmartFlightHook(mapID, mx, my, label, source, opts)
    local flightApi = _G.BayzUI_FlightMapAPI
    if not (type(flightApi) == "table" and type(flightApi.PlanTrip) == "function") then
        return nil, nil
    end
    local okTrip, trip, reason = pcall(flightApi.PlanTrip, mapID, mx, my, label, opts)
    if not (okTrip and type(trip) == "table" and type(trip.nodeName) == "string" and trip.nodeName ~= "") then
        return nil, reason
    end
    local shortNode = trip.nodeName:match("^([^,]+)") or trip.nodeName
    local etaStr = formatSmartEta(trip.etaSec)
    local notice
    if etaStr then
        notice = string.format(L.smartFlightEtaFmt or "✈ Recommended Flight: %s (~%s)", shortNode, etaStr)
    else
        notice = string.format(L.smartFlightNoticeFmt or "✈ Recommended Flight: %s", shortNode)
    end
    local combined = (type(label) == "string" and label ~= "")
        and (label .. "\n|cffffd240" .. notice .. "|r")
        or ("|cffffd240" .. notice .. "|r")
    if ns.SetWaypointArrowLabel then
        ns.SetWaypointArrowLabel(combined, source or "BayzUI - Map Finder")
    end
    if statusRegion and statusRegion.SetText then
        pcall(statusRegion.SetText, statusRegion, "|cffffd240" .. notice .. "|r")
    end
    lastSmartFlight = { mapID = mapID, nodeName = shortNode, etaSec = trip.etaSec, etaStr = etaStr, notice = notice }
    if updateLiveStatusStrip then pcall(updateLiveStatusStrip) end
    if ns.ChatPrint and not (type(opts) == "table" and opts.silent) then
        ns.ChatPrint(notice)
    end
    return trip, nil
end

function ns.PlanSmartRoute(mapID, x, y, label, opts)
    local secret = _G.issecretvalue
    if type(mapID) ~= "number" or type(x) ~= "number" or type(y) ~= "number"
        or (secret and (secret(mapID) or secret(x) or secret(y))) then
        return false, nil, "invalid_args"
    end
    if x > 1 or y > 1 then x, y = x / 100, y / 100 end
    if x < 0 or x > 1 or y < 0 or y > 1 then return false, nil, "invalid_coords" end
    if type(label) ~= "string" or (secret and secret(label)) then label = nil end

    local source = (type(opts) == "table" and type(opts.source) == "string") and opts.source or "BayzUI - Map Finder"
    if C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates then
        local canSet = not C_Map.CanSetUserWaypointOnMap or select(2, pcall(C_Map.CanSetUserWaypointOnMap, mapID)) ~= false
        if canSet then
            local okPt, anchorPoint = pcall(UiMapPoint.CreateFromCoordinates, mapID, x, y)
            if okPt and anchorPoint then
                ns.SetWaypointSilently(anchorPoint)
                EntityExplorerPanel.pendingWaypoint = nil
                if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
                    pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true)
                end
            end
        end
    end

    if ns.SetWaypointArrowLabel then
        ns.SetWaypointArrowLabel(label, source)
    end

    local trip, reason = applySmartFlightHook(mapID, x, y, label, source, opts)
    return true, trip, reason
end

function EntityExplorerPanel.setMapWaypointForSpawn(sp, labelText, source, force)
    if not ns.DB or (ns.DB.autoWaypoint == false and not force) or not sp then return end
    local mapID2, mxVal, myVal = projectWorldSpawnToMap(sp, nil)
    if mapID2 and mxVal and myVal and C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates then
        pcall(function()
            if C_Map.CanSetUserWaypointOnMap and not C_Map.CanSetUserWaypointOnMap(mapID2) then return end
            local anchorPoint = UiMapPoint.CreateFromCoordinates(mapID2, mxVal, myVal)
            if anchorPoint then
                settingWaypoint = true
                pcall(C_Map.SetUserWaypoint, anchorPoint)
                settingWaypoint = false

                EntityExplorerPanel.pendingWaypoint = nil
                notePointedWaypoint()
                if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
                    C_SuperTrack.SetSuperTrackedUserWaypoint(true)
                end
                local text = labelText
                local entity = ns.selectedEntity
                if not text and entity then
                    local okName, name = pcall(ns.GetLocalizedEntityName, entity)
                    if okName then text = name end
                end
                if ns.SetWaypointArrowLabel then
                    ns.SetWaypointArrowLabel(text, source)
                end
                applySmartFlightHook(mapID2, mxVal, myVal, text, source, nil)
            end
        end)
    end
end

function EntityExplorerPanel.removeActiveUserWaypoint()
    EntityExplorerPanel.pendingWaypoint = nil
    lastSmartFlight = nil
    if C_Map and C_Map.ClearUserWaypoint then
        pcall(C_Map.ClearUserWaypoint)
    end
    if updateLiveStatusStrip then pcall(updateLiveStatusStrip) end
end

function EntityExplorerPanel.clearPointedSpawn()
    if ns.ClearPasteRoute then ns.ClearPasteRoute(true) end
    pointedWaypoint = nil
    lastSmartFlight = nil
    EntityExplorerPanel.pendingWaypoint = nil
    ns.selectedEntity = nil
    EntityExplorerPanel.hideAllWorldMapPins()
    EntityExplorerPanel.removeActiveUserWaypoint()
    if renderActiveEntityMapPins then pcall(renderActiveEntityMapPins) end
    if refreshRows then pcall(refreshRows) end
    if updateLiveStatusStrip then pcall(updateLiveStatusStrip) end
end

function EntityExplorerPanel.hasPointedSpawn()
    return ns.selectedEntity ~= nil or EntityExplorerPanel.pendingWaypoint ~= nil
end

function EntityExplorerPanel.hideAllWorldMapPins()
    activePinCount = 0
    for _, pinFrame in ipairs(mapPins) do
        pinFrame:Hide()
    end
    pinAnimFrame:SetScript("OnUpdate", nil)
    if ns.PetsAndRouting and ns.PetsAndRouting.HideOverlays then
        pcall(ns.PetsAndRouting.HideOverlays)
    end
end

function EntityExplorerPanel.tickBouncingPinAnimation(_, elapsed)
    if activePinCount == 0 or not WorldMapFrame or not WorldMapFrame:IsShown() then return end
    animTime = animTime + (elapsed or 0.016)
    for index = 1, activePinCount do
        local pinFrame = mapPins[index]
        if pinFrame and pinFrame:IsShown() then
            if pinFrame.isPrimary then

                local bob = 4 + math.abs(math.sin(animTime * 5.2)) * 10
                pinFrame.arrow:ClearAllPoints()
                pinFrame.arrow:SetPoint("BOTTOM", pinFrame, "CENTER", 0, bob)

                local glow = 0.5 + 0.5 * math.sin(animTime * 6.5)
                local rowEntry = 0.294 + (1.0 - 0.294) * glow * 0.75
                local greenVal = 0.784 + (0.94 - 0.784) * glow * 0.75
                local buttonWidget = 0.910 - 0.35 * glow * 0.75
                pinFrame.headFill:SetColorTexture(rowEntry, greenVal, buttonWidget, 1.0)
                pinFrame.shaftFill:SetColorTexture(rowEntry, greenVal, buttonWidget, 1.0)

                local phase = (animTime * 1.15) % 1.0
                local ringSize = 10 + phase * 26
                local ringAlpha = (1.0 - phase) * 0.85
                pinFrame.pulseRing:SetSize(ringSize, ringSize)
                pinFrame.pulseRing:SetColorTexture(0.294, 0.784, 0.910, ringAlpha)
                pinFrame.pulseRing:Show()
            else

                pinFrame.pulseRing:Hide()
            end
        end
    end
end

function EntityExplorerPanel.acquireBouncingPinButton(idx)
    local pinFrame = mapPins[idx]
    if pinFrame then return pinFrame end
    local canvasFrame = (WorldMapFrame and WorldMapFrame.GetCanvas and WorldMapFrame:GetCanvas())
        or (_G.BayzUIWorldMapDock and _G.BayzUIWorldMapDock:GetCanvas())
        or WorldMapFrame
    pinFrame = CreateFrame("Button", nil, canvasFrame)
    if ns.GamePad and ns.GamePad.MapMark then ns.GamePad.MapMark(pinFrame) end
    pinFrame:SetSize(32, 46)
    pinFrame:SetFrameStrata("HIGH")
    pinFrame:SetFrameLevel((canvasFrame:GetFrameLevel() or 10) + 420)

    local pulseRing = pinFrame:CreateTexture(nil, "BACKGROUND")
    pulseRing:SetPoint("CENTER", pinFrame, "CENTER", 0, 0)
    pulseRing:SetSize(16, 16)
    pulseRing:SetTexture("Interface\\Buttons\\WHITE8X8")
    if pulseRing.SetRotation then
        pulseRing:SetRotation(math.rad(45))
    end
    pulseRing:SetColorTexture(0.294, 0.784, 0.910, 0.75)
    pinFrame.pulseRing = pulseRing

    local targetBorder = pinFrame:CreateTexture(nil, "BORDER")
    targetBorder:SetPoint("CENTER", pinFrame, "CENTER", 0, 0)
    targetBorder:SetSize(9, 9)
    targetBorder:SetTexture("Interface\\Buttons\\WHITE8X8")
    if targetBorder.SetRotation then
        targetBorder:SetRotation(math.rad(45))
    end
    targetBorder:SetColorTexture(0.05, 0.07, 0.09, 0.95)
    pinFrame.targetBorder = targetBorder

    local targetDot = pinFrame:CreateTexture(nil, "ARTWORK")
    targetDot:SetPoint("CENTER", pinFrame, "CENTER", 0, 0)
    targetDot:SetSize(5, 5)
    targetDot:SetTexture("Interface\\Buttons\\WHITE8X8")
    if targetDot.SetRotation then
        targetDot:SetRotation(math.rad(45))
    end
    targetDot:SetColorTexture(1.0, 0.88, 0.30, 1.0)
    pinFrame.targetDot = targetDot

    local arrow = CreateFrame("Frame", nil, pinFrame)
    arrow:SetSize(24, 28)
    arrow:SetPoint("BOTTOM", pinFrame, "CENTER", 0, 6)
    pinFrame.arrow = arrow

    local headBorder = arrow:CreateTexture(nil, "BACKGROUND")
    headBorder:SetTexture("Interface\\Buttons\\WHITE8X8")
    headBorder:SetSize(16, 16)
    headBorder:SetPoint("CENTER", arrow, "BOTTOM", 0, 11)
    if headBorder.SetRotation then
        headBorder:SetRotation(math.rad(45))
    end
    headBorder:SetColorTexture(0.05, 0.07, 0.09, 0.96)
    pinFrame.headBorder = headBorder

    local shaftBorder = arrow:CreateTexture(nil, "BACKGROUND")
    shaftBorder:SetTexture("Interface\\Buttons\\WHITE8X8")
    shaftBorder:SetSize(10, 14)
    shaftBorder:SetPoint("BOTTOM", arrow, "BOTTOM", 0, 11)
    shaftBorder:SetColorTexture(0.05, 0.07, 0.09, 0.96)
    pinFrame.shaftBorder = shaftBorder

    local headFill = arrow:CreateTexture(nil, "ARTWORK")
    headFill:SetTexture("Interface\\Buttons\\WHITE8X8")
    headFill:SetSize(12, 12)
    headFill:SetPoint("CENTER", arrow, "BOTTOM", 0, 11.2)
    if headFill.SetRotation then
        headFill:SetRotation(math.rad(45))
    end
    headFill:SetColorTexture(0.294, 0.784, 0.910, 1.0)
    pinFrame.headFill = headFill

    local shaftFill = arrow:CreateTexture(nil, "OVERLAY")
    shaftFill:SetTexture("Interface\\Buttons\\WHITE8X8")
    shaftFill:SetSize(6, 13)
    shaftFill:SetPoint("BOTTOM", arrow, "BOTTOM", 0, 10)
    shaftFill:SetColorTexture(0.294, 0.784, 0.910, 1.0)
    pinFrame.shaftFill = shaftFill

    pinFrame:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(self.title or L.title, 0.294, 0.784, 0.910)
        if self.sub then
            GameTooltip:AddLine(self.sub, 0.929, 0.957, 0.969, true)
        end
        if self.isRare and self.entityId and ns.RareAlertNotifier and type(ns.RareAlertNotifier.GetLiveStatusText) == "function" then
            local okLive, liveText = pcall(ns.RareAlertNotifier.GetLiveStatusText, self.entityId)
            if okLive and type(liveText) == "string" and liveText ~= "" then
                GameTooltip:AddLine(liveText, 0.85, 0.58, 1.0)
            end
        end
        if self.shared then
            GameTooltip:AddLine(L.spotShared or "Spot shared by BayzUI users", 0.6, 0.8, 1)
        end
        GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
        GameTooltip:Show()
        if _G.BayzUITooltipTagSizer and _G.BayzUITooltipTagSizer.Refit then pcall(_G.BayzUITooltipTagSizer.Refit, GameTooltip) end
    end)
    pinFrame:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)

    pinFrame:HookScript("OnEnter", function(self)
        local front = ns.WorldMapCanvasEnhancer and ns.WorldMapCanvasEnhancer.mapPinFront
        if front then front().Raise(self) end
    end)
    pinFrame:SetScript("OnClick", function(self)
        if self.spawnIndex and ns.selectedEntity then

            local last = EntityExplorerPanel.lastPinClick
            if last and last.entity == ns.selectedEntity and last.idx == self.spawnIndex
                and ns.selectedSpawnIdx == self.spawnIndex
                and EntityExplorerPanel.hasPointedSpawn() then
                EntityExplorerPanel.lastPinClick = nil
                EntityExplorerPanel.clearPointedSpawn()
                return
            end
            EntityExplorerPanel.lastPinClick = { entity = ns.selectedEntity, idx = self.spawnIndex }
            ns.selectedSpawnIdx = self.spawnIndex
            if ns.selectedEntity.spawns and ns.selectedEntity.spawns[ns.selectedSpawnIdx] then
                EntityExplorerPanel.setMapWaypointForSpawn(ns.selectedEntity.spawns[ns.selectedSpawnIdx])
            end
            renderActiveEntityMapPins()
        end
    end)
    if ns.PassMapRightClicks then ns.PassMapRightClicks(pinFrame) end
    mapPins[idx] = pinFrame
    return pinFrame
end

function EntityExplorerPanel.rescaleBouncingPins()
    if activePinCount == 0 or not WorldMapFrame then return end
    local cScale = (WorldMapFrame.GetCanvasScale and WorldMapFrame:GetCanvasScale()) or 1
    if not cScale or cScale <= 0 then cScale = 1 end
    for index = 1, activePinCount do
        local pinFrame = mapPins[index]
        if pinFrame and pinFrame:IsShown() then
            pinFrame.arrow:SetScale((pinFrame.isPrimary and 1.0 or 0.72) / cScale)
        end
    end
end

function EntityExplorerPanel.mapArrowsOn()
    local share = _G.BayzUI_Share
    if type(share) ~= "table" or type(share.MapArrowOn) ~= "function" then return true end
    local ok, on = pcall(share.MapArrowOn)
    return not ok or on ~= false
end

renderActiveEntityMapPins = function()
    EntityExplorerPanel.hideAllWorldMapPins()
    if not WorldMapFrame or not WorldMapFrame:IsShown() then return end
    if not ns.selectedEntity then
        if ns.PetsAndRouting and ns.PetsAndRouting.RenderOverlays then
            pcall(ns.PetsAndRouting.RenderOverlays)
        end
        return
    end
    if not EntityExplorerPanel.mapArrowsOn() then return end
    local mapID = WorldMapFrame.GetMapID and WorldMapFrame:GetMapID()
    local canvasFrame = (WorldMapFrame.GetCanvas and WorldMapFrame:GetCanvas())
        or (_G.BayzUIWorldMapDock and _G.BayzUIWorldMapDock:GetCanvas())
        or WorldMapFrame
    local cwVal, chVal = canvasFrame:GetWidth(), canvasFrame:GetHeight()
    if not cwVal or not chVal or cwVal <= 0 or chVal <= 0 then return end

    local cScale = (WorldMapFrame.GetCanvasScale and WorldMapFrame:GetCanvasScale()) or 1
    if not cScale or cScale <= 0 then cScale = 1 end

    local pinCount = 0
    local zName = resolveEntityZoneName(ns.selectedEntity, ns.selectedSpawnIdx)
    local eName = resolveLocalizedEntityName(ns.selectedEntity)
    local headerTitle = (zName ~= "" and (zName .. " > " .. eName)) or eName

    for index, sp in ipairs(ns.selectedEntity.spawns or {}) do
        local mapID2, mxVal, myVal = projectWorldSpawnToMap(sp, mapID)
        if mxVal and myVal and (not mapID or mapID2 == mapID) then
            pinCount = pinCount + 1
            local pinFrame = EntityExplorerPanel.acquireBouncingPinButton(pinCount)
            pinFrame:SetParent(canvasFrame)
            local hasPrimary = (index == ns.selectedSpawnIdx)
            pinFrame.isPrimary = hasPrimary
            pinFrame.spawnIndex = index
            pinFrame:SetFrameLevel((canvasFrame:GetFrameLevel() or 10) + (hasPrimary and 440 or 415))
            pinFrame.arrow:SetScale((hasPrimary and 1.0 or 0.72) / cScale)

            pinFrame.arrow:SetShown(hasPrimary)
            pinFrame:SetSize(hasPrimary and 32 or 12, hasPrimary and 46 or 12)
            if hasPrimary then
                pinFrame.headFill:SetColorTexture(0.294, 0.784, 0.910, 1.0)
                pinFrame.shaftFill:SetColorTexture(0.294, 0.784, 0.910, 1.0)
                pinFrame.targetDot:SetColorTexture(1.0, 0.88, 0.30, 1.0)
            else
                pinFrame.headFill:SetColorTexture(0.95, 0.66, 0.36, 0.92)
                pinFrame.shaftFill:SetColorTexture(0.95, 0.66, 0.36, 0.92)
                pinFrame.targetDot:SetColorTexture(0.95, 0.66, 0.36, 0.92)
            end
            pinFrame.title = headerTitle
            pinFrame.sub = string.format("(%.1f, %.1f) [%d/%d]", mxVal * 100, myVal * 100, index, #ns.selectedEntity.spawns)
            pinFrame.entityId = ns.selectedEntity.id
            pinFrame.isRare = ns.selectedEntity.isRare == true or nil

            pinFrame.shared = type(sp) == "table" and sp.shared == true or nil
            pinFrame:ClearAllPoints()
            pinFrame:SetPoint("CENTER", canvasFrame, "TOPLEFT", mxVal * cwVal, -myVal * chVal)
            pinFrame:Show()
        end
    end
    activePinCount = pinCount
    if pinCount > 0 then
        pinAnimFrame:SetScript("OnUpdate", EntityExplorerPanel.tickBouncingPinAnimation)
    end
    if ns.PetsAndRouting and ns.PetsAndRouting.RenderOverlays then
        pcall(ns.PetsAndRouting.RenderOverlays)
    end
end

do
    local share = _G.BayzUI_Share
    if type(share) == "table" and type(share.RegisterCallback) == "function" then
        share.RegisterCallback("BayzUI-MapFinder-Arrow", function(kinds)
            if type(kinds) ~= "table" or not kinds.mapArrow then return end
            pcall(renderActiveEntityMapPins)
        end)
    end
end

local switchBtn, uiPanel, edit, sliderWidget
local rowButtons = {}
local catButtons = {}
local filteredResults = {}
local scrollOffset = 0
local VISIBLE_ROWS = 10
-- as many as sortResultsByProximity puts in order, so the nearest results are not cut off before the sorting
local MAX_MATCHES = 1500

local searchWorker = CreateFrame("Frame")
local hasSearching = false
local searchPool = nil
local searchCursor = 1
local searchTotal = 0
local activeMatchers = nil
local matchedSpawnByEntity = {}

local nearestSpawnByEntity = {}
local resultsSorted = false
local SORT_LIMIT = 1500
local SORT_SPAWN_SAMPLE = 240

local ZONE_BOUNDS_BY_ID = ns.ZONE_BOUNDS_BY_ID or {}
local INSTANCE_ZONES = ns.INSTANCE_ZONES or {}

local function isUsableNumber(v)
    if v == nil then return false end
    if issecretvalue and issecretvalue(v) then return false end
    return type(v) == "number" and v == v
end

local function boundsToWorld(b, mx, my)
    if not (b and b.xMax and isUsableNumber(mx) and isUsableNumber(my)) then return nil end
    return b.mapID, b.xMax - my * (b.xMax - b.xMin), b.yMax - mx * (b.yMax - b.yMin)
end

function EntityExplorerPanel.spawnWorldPosition(sp)
    if type(sp) ~= "table" then return nil end
    local instID = sp[1]
    if instID == -1 then
        return boundsToWorld(ZONE_BOUNDS_BY_ID[sp[2]], sp[3], sp[4])
    end
    local instInfo = INSTANCE_ZONES[instID]
    if instInfo then
        return boundsToWorld(ZONE_BOUNDS_BY_ID[instInfo.uiMapID], instInfo.mx, instInfo.my)
    end
    if isUsableNumber(sp[2]) and isUsableNumber(sp[3]) then return instID, sp[2], sp[3] end
end

function EntityExplorerPanel.resolvePlayerWorldPosition()
    if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then return nil end
    local okMap, mapID = pcall(C_Map.GetBestMapForUnit, "player")
    if not okMap or not isUsableNumber(mapID) then return nil end
    for _ = 1, 4 do
        local b = ZONE_BOUNDS_BY_ID[mapID]
        if b then
            local okPos, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
            if okPos and pos and pos.GetXY then
                local inst, wx, wy = boundsToWorld(b, pos:GetXY())
                if inst then return inst, wx, wy, (b.mtype == 3) and b or nil end
            end
            return nil
        end
        local info = C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
        mapID = info and info.parentMapID
        if not isUsableNumber(mapID) or mapID == 0 then return nil end
    end
end

function EntityExplorerPanel.sortResultsByProximity()
    resultsSorted = true
    nearestSpawnByEntity = {}
    local count = #filteredResults
    if count < 2 or count > SORT_LIMIT then return end
    if ns.PetsAndRouting and ns.PetsAndRouting.GetSortMode() ~= "default" then
        if ns.PetsAndRouting.SortPetResults(filteredResults) then return end
    end
    local pInst, pwx, pwy, zone = EntityExplorerPanel.resolvePlayerWorldPosition()
    if not pInst then return end
    local tierOf, distOf, orderOf = {}, {}, {}
    for index, entry in ipairs(filteredResults) do
        local tier, best, bestIdx = 2, math.huge, nil
        local spawns = entry.spawns
        local n = spawns and #spawns or 0
        local step = (n > SORT_SPAWN_SAMPLE) and math.ceil(n / SORT_SPAWN_SAMPLE) or 1
        for spIdx = 1, n, step do
            local inst, wx, wy = EntityExplorerPanel.spawnWorldPosition(spawns[spIdx])
            if inst == pInst and wx then
                local dx, dy = wx - pwx, wy - pwy
                local d = dx * dx + dy * dy
                local inZone = zone and wx >= zone.xMin and wx <= zone.xMax and wy >= zone.yMin and wy <= zone.yMax
                local spTier = inZone and 0 or 1
                if spTier < tier or (spTier == tier and d < best) then
                    tier, best, bestIdx = spTier, d, spIdx
                end
            end
        end

        if entry.kind == "dungeon" then
            tier = -1
            for _, matcher in ipairs(activeMatchers or {}) do
                if ns.MatchEntityContentFast(entry, matcher) then tier = -2; break end
            end
        end
        tierOf[entry], distOf[entry], orderOf[entry] = tier, best, index
        if bestIdx then nearestSpawnByEntity[entry] = bestIdx end
    end
    table.sort(filteredResults, function(a, b)
        if tierOf[a] ~= tierOf[b] then return tierOf[a] < tierOf[b] end
        if tierOf[a] < 2 and distOf[a] ~= distOf[b] then return distOf[a] < distOf[b] end
        return orderOf[a] < orderOf[b]
    end)
    if ns.PetsAndRouting and ns.PetsAndRouting.GetSortMode() ~= "default" then
        ns.PetsAndRouting.SortPetResults(filteredResults)
    end
end

function EntityExplorerPanel.defaultSpawnIndex(entry)
    return matchedSpawnByEntity[entry] or nearestSpawnByEntity[entry] or 1
end

refreshRows = function()
    if not uiPanel then return end
    local grandTotal = #filteredResults
    local extraRows = hasSearching and 1 or 0
    local displayTotal = grandTotal + extraRows
    local maxOffset = math.max(0, displayTotal - VISIBLE_ROWS)
    if scrollOffset > maxOffset then scrollOffset = maxOffset end
    if scrollOffset < 0 then scrollOffset = 0 end
    if sliderWidget then
        -- a shorter list moves the slider by itself: that move is not the player's
        sliderWidget.syncing = true
        sliderWidget:SetMinMaxValues(0, maxOffset)
        sliderWidget:SetValue(scrollOffset)
        sliderWidget.syncing = nil
        sliderWidget:SetShown(maxOffset > 0)
    end
    local pct = (searchTotal > 0) and math.min(99, math.floor(((searchCursor - 1) / searchTotal) * 100)) or 0
    for index = 1, VISIBLE_ROWS do
        local buttonWidget = rowButtons[index]
        local rowIdx = scrollOffset + index
        local hasSearchingIndicator = hasSearching and (
            rowIdx == grandTotal + 1
            or (index == VISIBLE_ROWS and grandTotal >= VISIBLE_ROWS and scrollOffset == 0)
        )
        if hasSearchingIndicator then
            buttonWidget.label:SetText("|cff4bc8e8" .. string.format(L.searchingRow, pct) .. "|r")
            buttonWidget.entry = nil
            buttonWidget.bg:SetColorTexture(0.114, 0.220, 0.280, 0.55)
            buttonWidget:Show()
        else
            local entry = filteredResults[rowIdx]
            if entry then
                local badge
                if entry.isPet then
                    if entry.isRare then
                        badge = KIND_COLORS.rare .. "[R]|r" .. KIND_COLORS.pet .. "[P]|r "
                    else
                        badge = KIND_COLORS.pet .. "[P]|r "
                    end
                elseif entry.isRare then
                    badge = KIND_COLORS.rare .. "[R]|r "
                elseif entry.isMonster then
                    badge = KIND_COLORS.monster .. "[M]|r "
                else
                    local columnIndex = KIND_COLORS[entry.kind] or "|cffedf4f7"
                    badge = columnIndex .. "[" .. string.upper(string.sub(entry.kind, 1, 1)) .. "]|r "
                end
                local spIdx = (ns.selectedEntity == entry) and ns.selectedSpawnIdx or EntityExplorerPanel.defaultSpawnIndex(entry)
                local zName = resolveEntityZoneName(entry, spIdx)
                local zonePrefix = (zName and zName ~= "") and ("|cff7ecbe0" .. zName .. "|r |cffa7b9c5>|r ") or ""
                local eName = resolveLocalizedEntityName(entry)
                local sub = resolveLocalizedSubTitle(entry)
                local subStr = (sub and sub ~= "" and not string.find(eName, sub, 1, true)) and (" |cffa7b9c5<" .. sub .. ">|r") or ""
                if subStr == "" and entry.isPet then
                    subStr = composePetRowTag(entry) or ""
                elseif subStr == "" and entry.kind == "object" then
                    subStr = buildGatheringSkillBadge(entry) or ""
                end
                local countStr = entry.spawns and #entry.spawns > 1 and (" |cffa7b9c5(" .. #entry.spawns .. ")|r") or ""
                buttonWidget.label:SetText(badge .. zonePrefix .. eName .. subStr .. countStr)
                buttonWidget.entry = entry
                if ns.selectedEntity == entry then
                    buttonWidget.bg:SetColorTexture(0.294, 0.784, 0.910, 0.24)
                else
                    buttonWidget.bg:SetColorTexture(0.114, 0.157, 0.192, (index % 2 == 0) and 0.75 or 0.45)
                end
                buttonWidget:Show()
            else
                buttonWidget.entry = nil
                buttonWidget:Hide()
            end
        end
    end
    if hasSearching then
        statusRegion:SetText("|cff4bc8e8" .. string.format(L.searchingStatus, pct, grandTotal) .. "|r")
    elseif grandTotal == 0 then
        statusRegion:SetText(L.noResults)
    else
        local firstIdx = scrollOffset + 1
        local lastIdx = math.min(grandTotal, scrollOffset + VISIBLE_ROWS)
        statusRegion:SetText(string.format(L.resultsFmt, grandTotal, firstIdx, lastIdx))
    end
end

function EntityExplorerPanel.executeAsyncSearchBatch()
    if not hasSearching or not searchPool or searchCursor > searchTotal then
        hasSearching = false
        searchWorker:SetScript("OnUpdate", nil)
        if not resultsSorted then EntityExplorerPanel.sortResultsByProximity() end
        refreshRows()
        return
    end
    local t0Val = debugprofilestop and debugprofilestop() or 0
    local budgetMs = 6.0
    local maxSteps = 2500
    local steps = 0

    while searchCursor <= searchTotal do
        local recordEntry = searchPool[searchCursor]
        searchCursor = searchCursor + 1
        steps = steps + 1

        local isCallOk, spIdx = matchEntityAgainstAllTokens(recordEntry, activeMatchers)
        if isCallOk then
            filteredResults[#filteredResults + 1] = recordEntry
            if spIdx then
                matchedSpawnByEntity[recordEntry] = spIdx
            end
            if #filteredResults >= MAX_MATCHES then
                hasSearching = false
                searchWorker:SetScript("OnUpdate", nil)
                break
            end
        end

        if steps >= maxSteps then
            break
        end
        if t0Val > 0 and (steps % 32 == 0) and (debugprofilestop() - t0Val) >= budgetMs then
            break
        end
    end

    if searchCursor > searchTotal then
        hasSearching = false
        searchWorker:SetScript("OnUpdate", nil)
    end
    if not hasSearching and not resultsSorted then EntityExplorerPanel.sortResultsByProximity() end
    refreshRows()
end

function EntityExplorerPanel.restartAsyncEntitySearch()
    if not edit then return end
    acquireCategoryEntityPool(ns.activeCategory)
    local rawText = edit:GetText() or ""
    local leadTrimmed = lower(rawText:gsub("^[ \t\r\n>]+", ""))
    local prefixChar, afterPrefix = leadTrimmed:match("^([dmrnoqip])[ \t]+(.*)$")
    if not prefixChar then
        prefixChar, afterPrefix = leadTrimmed:match("^%[([dmrnoqip])%]%s*(.*)$")
    end

    local poolKey = prefixChar and BADGE_PREFIX_POOLS[prefixChar]
    if poolKey then
        searchPool = acquireCategoryEntityPool(poolKey)
    else
        searchPool = acquireCategoryEntityPool(ns.activeCategory)
    end
    if uiPanel and uiPanel.updatePetChips then
        uiPanel.updatePetChips(prefixChar == "p")
    end

    local priorityQueue = (afterPrefix or leadTrimmed):gsub("^[ \t\r\n>]+", ""):gsub("[ \t\r\n>]+$", "")
    searchTotal = #searchPool
    filteredResults = {}
    matchedSpawnByEntity = {}
    nearestSpawnByEntity = {}
    resultsSorted = false
    scrollOffset = 0
    activeMatchers = parseSearchQueryTokens(priorityQueue)

    if #activeMatchers == 0 then
        hasSearching = false
        searchWorker:SetScript("OnUpdate", nil)
        for index = 1, searchTotal do
            filteredResults[index] = searchPool[index]
        end
        EntityExplorerPanel.sortResultsByProximity()
        refreshRows()
        return
    end

    searchCursor = 1
    hasSearching = (searchTotal > 0)
    refreshRows()
    if hasSearching then
        searchWorker:SetScript("OnUpdate", EntityExplorerPanel.executeAsyncSearchBatch)
    else
        searchWorker:SetScript("OnUpdate", nil)
    end
end

function EntityExplorerPanel.handleSearchResultSelection(entry, forcedSpawnIdx)
    if not entry then return end
    if forcedSpawnIdx then
        ns.selectedEntity = entry
        ns.selectedSpawnIdx = forcedSpawnIdx
    elseif ns.selectedEntity == entry and entry.spawns and #entry.spawns > 1 then
        ns.selectedSpawnIdx = (ns.selectedSpawnIdx % #entry.spawns) + 1
    else
        ns.selectedEntity = entry
        ns.selectedSpawnIdx = EntityExplorerPanel.defaultSpawnIndex(entry)
    end
    refreshRows()
    local spawns = entry.spawns
    local anchorTarget = spawns and spawns[ns.selectedSpawnIdx]
    if not anchorTarget then
        local _, fallbackUiMapID = resolveEntityZoneKey(entry, 1)
        moveWorldMap(fallbackUiMapID)
        statusRegion:SetText(L.noCoords)
        renderActiveEntityMapPins()
        return
    end
    local uiMapID, mxVal, myVal, zKey = projectWorldSpawnToMap(anchorTarget, nil)
    moveWorldMap(uiMapID)
    local mapID = WorldMapFrame and WorldMapFrame.GetMapID and WorldMapFrame:GetMapID() or uiMapID
    local _, cxVal, cyVal, lookupKey = projectWorldSpawnToMap(anchorTarget, mapID)
    mxVal, myVal = cxVal or mxVal, cyVal or myVal
    local mapName = localizeZoneIdentifier(lookupKey or zKey)
    if not mapName or mapName == "" then
        local mapInfo = mapID and C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
        mapName = (mapInfo and mapInfo.name) or ("Map " .. tostring(mapID or anchorTarget[1]))
    end
    if mxVal and myVal then
        statusRegion:SetText(string.format(L.coordFmt, mapName, mxVal * 100, myVal * 100, ns.selectedSpawnIdx, #spawns))
    else
        statusRegion:SetText(string.format(L.worldCoordFmt, anchorTarget[1], anchorTarget[2], anchorTarget[3], ns.selectedSpawnIdx, #spawns))
    end
    EntityExplorerPanel.setMapWaypointForSpawn(anchorTarget)
    renderActiveEntityMapPins()
    if updateLiveStatusStrip then pcall(updateLiveStatusStrip) end
end

function EntityExplorerPanel.pointAtSpawn(entry, spawnIdx)
    local sp = entry and entry.spawns and entry.spawns[spawnIdx]
    if not sp then return false end
    ns.selectedEntity = entry
    ns.selectedSpawnIdx = spawnIdx
    pcall(refreshRows)
    local uiMapID, mx, my = projectWorldSpawnToMap(sp, nil)
    local wpMap = uiMapID
    local function setWaypoint(noSuperTrack)
        if not (wpMap and mx and my and C_Map and C_Map.SetUserWaypoint and UiMapPoint) then return end
        pcall(function()
            if C_Map.CanSetUserWaypointOnMap and not C_Map.CanSetUserWaypointOnMap(wpMap) then return end
            settingWaypoint = true
            pcall(C_Map.SetUserWaypoint, UiMapPoint.CreateFromCoordinates(wpMap, mx, my))
            settingWaypoint = false
            notePointedWaypoint()
            if not noSuperTrack and C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
                C_SuperTrack.SetSuperTrackedUserWaypoint(true)
            end
            if ns.SetWaypointArrowLabel then
                local okName, name = pcall(ns.GetLocalizedEntityName, entry)
                local label = okName and name or nil
                ns.SetWaypointArrowLabel(label)
                if not noSuperTrack then
                    applySmartFlightHook(wpMap, mx, my, label, "BayzUI - Map Finder", nil)
                end
            end
        end)
    end

    local details = _G.QuestMapFrame and _G.QuestMapFrame.DetailsFrame
    local keepMap = details and details.IsShown and details:IsShown() and WorldMapFrame and WorldMapFrame:IsShown()
    if keepMap then
        setWaypoint(true)
        EntityExplorerPanel.pendingWaypoint = setWaypoint
        if not EntityExplorerPanel.detailsHooked then
            EntityExplorerPanel.detailsHooked = true
            local function flush()
                local fn = EntityExplorerPanel.pendingWaypoint
                EntityExplorerPanel.pendingWaypoint = nil
                if fn then fn() end
            end
            WorldMapFrame:HookScript("OnHide", flush)
        end
        uiMapID = nil
    else
        EntityExplorerPanel.pendingWaypoint = nil
        setWaypoint()
    end
    if WorldMapFrame then
        if not WorldMapFrame:IsShown() and C_Map and C_Map.OpenWorldMap and not ns.IsGamePadUI() and not inCombat() then
            pcall(C_Map.OpenWorldMap, uiMapID)
        end
        moveWorldMap(uiMapID)
    end
    local okRender, err = pcall(renderActiveEntityMapPins)
    if not okRender and ns.ChatPrint then ns.ChatPrint(tostring(err)) end

    if uiMapID and C_Timer and C_Timer.After then
        for _, delay in ipairs({ 0.3, 1.0 }) do
            C_Timer.After(delay, function()
                if ns.selectedEntity ~= entry or not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
                if WorldMapFrame.GetMapID and WorldMapFrame:GetMapID() ~= uiMapID then
                    moveWorldMap(uiMapID)
                end
                pcall(renderActiveEntityMapPins)
            end)
        end
    end
    return true
end

function EntityExplorerPanel.positionPanel()
    if not uiPanel or not switchBtn then return end
    local canvasFrame = _G.BayzUIWorldMapDock:GetCanvas()
    local cwVal, chVal = canvasFrame:GetWidth(), canvasFrame:GetHeight()
    uiPanel:ClearAllPoints()
    if not cwVal or not chVal or cwVal <= 0 or chVal <= 0 then
        uiPanel:SetPoint("BOTTOMLEFT", switchBtn, "BOTTOMRIGHT", 6, 0)
        return
    end
    local bLeft, bBottom = switchBtn:GetLeft(), switchBtn:GetBottom()
    local cLeft, cBottom = canvasFrame:GetLeft(), canvasFrame:GetBottom()
    local bsVal, csVal = switchBtn:GetEffectiveScale(), canvasFrame:GetEffectiveScale()
    if bLeft and bBottom and cLeft and cBottom and csVal > 0 then
        local rxVal = (bLeft * bsVal / csVal) - cLeft
        local ryVal = (bBottom * bsVal / csVal) - cBottom
        local pxVal = rxVal + 28 + 6
        if pxVal + uiPanel:GetWidth() > cwVal - 8 then
            pxVal = math.max(8, rxVal - uiPanel:GetWidth() - 6)
        end
        local pyVal = math.max(35, math.min(chVal - uiPanel:GetHeight() - 8, ryVal))
        uiPanel:SetPoint("BOTTOMLEFT", canvasFrame, "BOTTOMLEFT", pxVal, pyVal)
    else
        uiPanel:SetPoint("BOTTOMLEFT", switchBtn, "BOTTOMRIGHT", 6, 0)
    end
end

function EntityExplorerPanel.anchorFreeButton(btn, canvasFrame)
    if _G.BayzUIWorldMapDock and _G.BayzUIWorldMapDock.NormalizeButtonParent then _G.BayzUIWorldMapDock:NormalizeButtonParent(btn, canvasFrame) end
    local cwVal, chVal = canvasFrame:GetWidth(), canvasFrame:GetHeight()
    if not cwVal or not chVal or cwVal <= 0 or chVal <= 0 then return end
    local coordPos = (ns.DB and ns.DB.buttonPos) or { x = 0.04, y = 0.12 }
    local coordX = math.max(4, math.min(cwVal - 32, (coordPos.x or 0.04) * cwVal))
    local coordY = math.max(4, math.min(chVal - 32, (coordPos.y or 0.12) * chVal))
    btn:SetSize(28, 28)
    btn:ClearAllPoints()
    btn:SetPoint("BOTTOMLEFT", canvasFrame, "BOTTOMLEFT", coordX, coordY)
    EntityExplorerPanel.positionPanel()
end

function EntityExplorerPanel.syncUITexts(skipSearch)
    if not uiPanel then return end
    uiPanel.head:SetText(L.title)
    if uiPanel.sub then uiPanel.sub:SetText(L.subtitle) end
    if uiPanel.cfgBtn and uiPanel.cfgBtn.label then
        uiPanel.cfgBtn.label:SetText(L.settings or "설정")

        ns.UIKit:SizeButtonToText(uiPanel.cfgBtn, uiPanel.cfgBtn.label, 40, 90, 10)
    end
    if uiPanel.clearBtn then uiPanel.clearBtn:SetText(L.clearPins) end
    if uiPanel.pasteBtn and uiPanel.pasteBtn.label then
        uiPanel.pasteBtn.label:SetText(L.pasteBtn or "Paste")
        ns.UIKit:FitFontString(uiPanel.pasteBtn.label, 64, 1)
    end
    if ns.RefreshPasteModalTexts then ns.RefreshPasteModalTexts() end
    if uiPanel.syncToolbarTexts then uiPanel.syncToolbarTexts() end
    if edit and edit.placeholder then edit.placeholder:SetText(L.searchHint or "") end
    local catLabels = {
        all     = L.catAll,
        monster = L.catMonster,
        npc     = L.catNpc,
        object  = L.catObj,
        quest   = L.catQuest,
        item    = L.catItem,
    }
    for _, checkWidget in ipairs(catButtons) do
        checkWidget.label:SetText(catLabels[checkWidget.cat] or checkWidget.cat)
        ns.UIKit:FitFontString(checkWidget.label, 46, 1)
    end
    if ns.settingsPanel and ns.settingsPanel.RefreshTexts then
        ns.settingsPanel:RefreshTexts()
    end
    if not skipSearch then
        EntityExplorerPanel.restartAsyncEntitySearch()
    else
        refreshRows()
    end
    renderActiveEntityMapPins()
end

function EntityExplorerPanel.init()
    if uiPanel then return end
    bootstrapDB()
    local canvasFrame = _G.BayzUIWorldMapDock:GetCanvas()

    local hostFrame = WorldMapFrame or canvasFrame

    switchBtn = CreateFrame("Button", "BayzUIMapFinderToggle", hostFrame)
    switchBtn:SetSize(28, 28)
    switchBtn:SetFrameStrata("HIGH")
    switchBtn:SetFrameLevel((canvasFrame:GetFrameLevel() or 10) + 450)
    local iconTex = switchBtn:CreateTexture(nil, "ARTWORK")
    iconTex:SetAllPoints()
    iconTex:SetTexture("Interface\\AddOns\\BayzUI-MapFinder\\Media\\Icon")
    if not iconTex:GetTexture() then
        iconTex:SetTexture("Interface\\AddOns\\BayzUI-MapFinder\\Textures\\BayzUIMapFinderIcon")
    end
    if not iconTex:GetTexture() then
        iconTex:SetTexture("Interface\\Icons\\INV_Misc_Spyglass_03")
    end
    iconTex:SetTexCoord(0, 1, 0, 1)
    switchBtn:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    switchBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    switchBtn:RegisterForDrag("LeftButton")

    switchBtn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L.title, unpack(Theme.accent))
        GameTooltip:AddLine(L.tipLeft, unpack(Theme.text))
        GameTooltip:AddLine(L.tipRight, unpack(Theme.muted))
        GameTooltip:AddLine(L.tipDrag, unpack(Theme.muted))
        GameTooltip:Show()
    end)
    switchBtn:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)

    switchBtn:SetScript("OnDragStart", function(self)
        GameTooltip:Hide()
        self.isDragging = true
        local dock = _G.BayzUIWorldMapDock
        local curX, curY, maxW, maxH = dock:GetCursorCanvasXY(self)
        local btnCX, btnCY = dock:GetButtonCanvasCenter(self)
        local grabDX = (btnCX and curX) and (btnCX - curX) or 0
        local grabDY = (btnCY and curY) and (btnCY - curY) or 0
        if btnCX and btnCY and maxW and maxH and maxW > 0 and maxH > 0 then
            ns.DB.buttonPos = {
                x = math.max(0.005, math.min(0.96, (btnCX - 14) / maxW)),
                y = math.max(0.005, math.min(0.95, (btnCY - 14) / maxH)),
            }
        end
        ns.DB.autoAlign = false
        if ns.settingsPanel and ns.settingsPanel.autoCheck then ns.settingsPanel.autoCheck:SetChecked(false) end
        dock:Layout()
        self:SetScript("OnUpdate", function(btn)
            local cx, cy, cw, ch = dock:GetCursorCanvasXY(btn)
            if not (cx and cy and cw and ch and cw > 0 and ch > 0) then return end
            local leftX = math.max(4, math.min(cw - 32, cx + grabDX - 14))
            local bottomY = math.max(4, math.min(ch - 32, cy + grabDY - 14))
            ns.DB.buttonPos = {
                x = leftX / cw,
                y = bottomY / ch,
            }
            EntityExplorerPanel.anchorFreeButton(btn, dock:GetCanvas())
        end)
    end)
    switchBtn:SetScript("OnDragStop", function(self)
        self:SetScript("OnUpdate", nil)
        self.isDragging = false
        EntityExplorerPanel.anchorFreeButton(self, _G.BayzUIWorldMapDock:GetCanvas())
    end)

    uiPanel = CreateFrame("Frame", "BayzUIMapFinderPanel", hostFrame, BackdropTemplateMixin and "BackdropTemplate" or nil)
    uiPanel:SetSize(368, 466)
    uiPanel:SetFrameStrata("DIALOG")
    uiPanel:SetFrameLevel(switchBtn:GetFrameLevel() + 10)
    uiPanel:SetClampedToScreen(true)
    uiPanel:EnableMouse(true)
    if type(UISpecialFrames) == "table" then
        local listed = false
        for i = 1, #UISpecialFrames do
            if UISpecialFrames[i] == "BayzUIMapFinderPanel" then listed = true; break end
        end
        if not listed then UISpecialFrames[#UISpecialFrames + 1] = "BayzUIMapFinderPanel" end
    end
    if uiPanel.SetBackdrop then
        ns.UIKit:ApplyBackdrop(uiPanel)
        uiPanel:SetBackdropColor(unpack(Theme.bg))
        uiPanel:SetBackdropBorderColor(unpack(Theme.border))
        if ns.Skin then ns.Skin.Window(uiPanel) end
    else
        local backdropTex = uiPanel:CreateTexture(nil, "BACKGROUND")
        backdropTex:SetAllPoints(uiPanel)
        backdropTex:SetColorTexture(unpack(Theme.bg))
    end
    local headerBg = uiPanel:CreateTexture(nil, "BACKGROUND")
    headerBg:SetPoint("TOPLEFT", 1, -1)
    headerBg:SetPoint("TOPRIGHT", -1, -1)
    headerBg:SetHeight(30)
    headerBg:SetColorTexture(unpack(Theme.bgSub))
    local headerLine = uiPanel:CreateTexture(nil, "OVERLAY")
    headerLine:SetPoint("TOPLEFT", headerBg, "BOTTOMLEFT", 0, 0)
    headerLine:SetPoint("TOPRIGHT", headerBg, "BOTTOMRIGHT", 0, 0)
    headerLine:SetHeight(1)
    headerLine:SetColorTexture(unpack(Theme.accent))
    if ns.Skin then ns.Skin.Header(uiPanel, headerLine, headerBg) end

    uiPanel.head = uiPanel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    uiPanel.head:SetPoint("LEFT", headerBg, "LEFT", 10, 0)
    uiPanel.head:SetTextColor(unpack(Theme.accent))

    uiPanel.sub = uiPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    uiPanel.sub:Hide()

    local look = rawget(_G, "BayzUILook")

    local close = CreateFrame("Button", nil, uiPanel, BackdropTemplateMixin and "BackdropTemplate" or nil)
    close:SetSize(20, 20)
    close:SetPoint("RIGHT", headerBg, "RIGHT", -5, 0)
    local dismissTxt = close:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    dismissTxt:SetPoint("CENTER", 0, 0)
    dismissTxt:SetText("X")
    dismissTxt:SetTextColor(1, 1, 1)
    close.label = dismissTxt
    if close.SetBackdrop then
        ns.UIKit:ApplyBackdrop(close)
        close:SetBackdropColor(0.227, 0.110, 0.118, 0.96)
        close:SetBackdropBorderColor(0.878, 0.388, 0.361, 1.0)
    end
    if ns.Skin and ns.Skin.Button then ns.Skin.Button(close, "red") end
    if look and look.ControlIcon then look.ControlIcon(close, "close", 12, dismissTxt, true) end
    close:HookScript("OnEnter", function(self)
        if not self.__bzSkinFace and self.SetBackdropBorderColor then
            self:SetBackdropBorderColor(unpack(Theme.accent))
        end
    end)
    close:HookScript("OnLeave", function(self)
        if not self.__bzSkinFace and self.SetBackdropBorderColor then
            self:SetBackdropBorderColor(0.878, 0.388, 0.361, 1.0)
        end
    end)
    close:SetScript("OnClick", function() uiPanel:Hide() end)

    local gearBtn = CreateFrame("Button", nil, uiPanel, BackdropTemplateMixin and "BackdropTemplate" or nil)
    gearBtn:SetSize(40, 20)
    gearBtn:SetPoint("RIGHT", close, "LEFT", -4, 0)
    gearBtn.label = gearBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    gearBtn.label:SetPoint("CENTER", 0, 0)
    gearBtn.label:SetText(L.settings or "설정")
    gearBtn.label:SetTextColor(unpack(Theme.text))
    if gearBtn.SetBackdrop then
        ns.UIKit:ApplyBackdrop(gearBtn)
        gearBtn:SetBackdropColor(0.071, 0.094, 0.122, 0.90)
        gearBtn:SetBackdropBorderColor(unpack(Theme.border))
    end
    if ns.Skin and ns.Skin.Button then ns.Skin.Button(gearBtn) end
    ns.UIKit:SizeButtonToText(gearBtn, gearBtn.label, 40, 90, 10)
    gearBtn:HookScript("OnEnter", function(self)
        if not self.__bzSkinFace and self.SetBackdropBorderColor then self:SetBackdropBorderColor(unpack(Theme.accent)) end
        self.label:SetTextColor(unpack(Theme.accent))
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText("BayzUI - Map Finder", unpack(Theme.accent))
        GameTooltip:AddLine((L.settings or "설정") .. " (/bzmf)", unpack(Theme.text))
        GameTooltip:Show()
    end)
    gearBtn:HookScript("OnLeave", function(self)
        if not self.__bzSkinFace and self.SetBackdropBorderColor then self:SetBackdropBorderColor(unpack(Theme.border)) end
        self.label:SetTextColor(unpack(Theme.text))
        GameTooltip:Hide()
    end)
    gearBtn:SetScript("OnClick", function()
        local sp = buildMapFinderSettingsFrame()
        EntityExplorerPanel.syncUITexts(true)
        sp:SetShown(not sp:IsShown())
        if sp:IsShown() then sp:Raise() end
    end)
    uiPanel.cfgBtn = gearBtn

    local wishBtn = CreateFrame("Button", "BayzUIMapFinderWishlistBtn", uiPanel, BackdropTemplateMixin and "BackdropTemplate" or nil)
    wishBtn:SetSize(82, 20)
    wishBtn:SetPoint("RIGHT", gearBtn, "LEFT", -4, 0)
    uiPanel.head:SetPoint("RIGHT", wishBtn, "LEFT", -6, 0)
    uiPanel.head:SetJustifyH("LEFT")
    if uiPanel.head.SetWordWrap then uiPanel.head:SetWordWrap(false) end
    wishBtn.label = wishBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    wishBtn.label:SetPoint("CENTER", 0, 0)
    if wishBtn.SetBackdrop then
        ns.UIKit:ApplyBackdrop(wishBtn)
    end
    if ns.Skin and ns.Skin.Button then ns.Skin.Button(wishBtn) end
    local function styleWishBtn()
        local active = not (ns.DB and ns.DB.showWishlistPins == false)
        wishBtn.label:SetText(L.wishlistBtn or "★ 위시리스트")
        ns.UIKit:SizeButtonToText(wishBtn, wishBtn.label, 68, 104, 10)
        if ns.Skin and ns.Skin.Select then
            ns.Skin.Select(wishBtn, active)
        elseif wishBtn.SetBackdropColor then
            if active then
                wishBtn:SetBackdropColor(0.24, 0.19, 0.06, 0.96)
                wishBtn:SetBackdropBorderColor(1.0, 0.82, 0.24, 1.0)
            else
                wishBtn:SetBackdropColor(0.071, 0.094, 0.122, 0.90)
                wishBtn:SetBackdropBorderColor(unpack(Theme.border))
            end
        end
        if active then
            wishBtn.label:SetTextColor(1.0, 0.86, 0.32)
        else
            wishBtn.label:SetTextColor(unpack(Theme.muted))
        end
    end
    styleWishBtn()
    wishBtn:HookScript("OnEnter", function(self)
        if not self.__bzSkinFace and self.SetBackdropBorderColor then self:SetBackdropBorderColor(1.0, 0.88, 0.35, 1.0) end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L.wishlistTitle or "★ 위시리스트 출처", 1.0, 0.84, 0.20)
        GameTooltip:AddLine(L.wishlistTip or "", Theme.text[1], Theme.text[2], Theme.text[3], true)
        GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
        GameTooltip:Show()
    end)
    wishBtn:HookScript("OnLeave", function()
        styleWishBtn()
        GameTooltip:Hide()
    end)
    wishBtn:SetScript("OnClick", function()
        if ns.ToggleWishlistPins then
            ns.ToggleWishlistPins()
        elseif ns.DB then
            ns.DB.showWishlistPins = not (ns.DB.showWishlistPins ~= false)
        end
        styleWishBtn()
    end)
    uiPanel.wishBtn = wishBtn
    ns.SyncWishlistUI = styleWishBtn

    local cats = { "all", "monster", "npc", "object", "quest", "item" }
    local function styleCatButton(checkWidget, isActive)
        if checkWidget.SetBackdropColor then
            if isActive then
                checkWidget:SetBackdropColor(0.14, 0.24, 0.30, 0.96)
                checkWidget:SetBackdropBorderColor(unpack(Theme.accent))
            else
                checkWidget:SetBackdropColor(unpack(Theme.bgSub))
                checkWidget:SetBackdropBorderColor(unpack(Theme.border))
            end
        end
        checkWidget.label:SetTextColor(unpack(isActive and Theme.accent or Theme.muted))
        if ns.Skin then ns.Skin.Select(checkWidget, isActive) end
    end
    for index, categoryKey in ipairs(cats) do
        local checkWidget = CreateFrame("Button", nil, uiPanel, BackdropTemplateMixin and "BackdropTemplate" or nil)
        checkWidget:SetSize(54, 20)
        checkWidget:SetPoint("TOPLEFT", uiPanel, "TOPLEFT", 12 + (index - 1) * 58, -36)
        if checkWidget.SetBackdrop then
            ns.UIKit:ApplyBackdrop(checkWidget)
        end
        checkWidget.label = checkWidget:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        checkWidget.label:SetPoint("CENTER")
        checkWidget.cat = categoryKey
        checkWidget:SetScript("OnEnter", function(self)
            if self.SetBackdropBorderColor then self:SetBackdropBorderColor(unpack(Theme.accent)) end
            self.label:SetTextColor(unpack(self.cat == ns.activeCategory and Theme.accent or Theme.text))
        end)
        checkWidget:SetScript("OnLeave", function(self)
            styleCatButton(self, self.cat == ns.activeCategory)
        end)
        checkWidget:SetScript("OnClick", function(self)
            ns.activeCategory = self.cat
            for _, other in ipairs(catButtons) do
                styleCatButton(other, other.cat == ns.activeCategory)
            end
            EntityExplorerPanel.restartAsyncEntitySearch()
        end)
        styleCatButton(checkWidget, categoryKey == ns.activeCategory)
        catButtons[index] = checkWidget
    end

    edit = CreateFrame("EditBox", nil, uiPanel, BackdropTemplateMixin and "BackdropTemplate" or nil)
    edit:SetSize(194, 22)
    edit:SetPoint("TOPLEFT", uiPanel, "TOPLEFT", 12, -62)
    if edit.SetBackdrop then
        ns.UIKit:ApplyBackdrop(edit)
        edit:SetBackdropColor(0.047, 0.067, 0.086, 0.96)
        edit:SetBackdropBorderColor(unpack(Theme.border))
        if ns.Skin then ns.Skin.Input(edit) end
    end
    edit:SetFontObject(ChatFontNormal)
    edit:SetTextColor(unpack(Theme.text))
    edit:SetTextInsets(6, 6, 0, 0)
    edit:SetAutoFocus(false)

    edit.placeholder = edit:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    edit.placeholder:SetPoint("LEFT", edit, "LEFT", 7, 0)
    edit.placeholder:SetPoint("RIGHT", edit, "RIGHT", -6, 0)
    edit.placeholder:SetJustifyH("LEFT")
    if edit.placeholder.SetWordWrap then edit.placeholder:SetWordWrap(false) end
    edit.placeholder:SetTextColor(unpack(Theme.muted))
    edit.placeholder:SetText(L.searchHint or "")
    local function updatePlaceholder(self)
        self.placeholder:SetShown((self:GetText() or "") == "" and not self:HasFocus())
    end
    edit:SetScript("OnEditFocusGained", function(self)
        if self.SetBackdropBorderColor then self:SetBackdropBorderColor(unpack(Theme.accent)) end
        updatePlaceholder(self)
    end)
    edit:SetScript("OnEditFocusLost", function(self)
        if self.SetBackdropBorderColor then self:SetBackdropBorderColor(unpack(Theme.border)) end
        updatePlaceholder(self)
    end)
    edit:SetScript("OnTextChanged", function(self)
        updatePlaceholder(self)
        if uiPanel and uiPanel:IsShown() then
            EntityExplorerPanel.restartAsyncEntitySearch()
        end
    end)
    edit:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    edit:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)

    local pasteBtn = CreateFrame("Button", "BayzUIMapFinderPasteBtn", uiPanel, BackdropTemplateMixin and "BackdropTemplate" or nil)
    pasteBtn:SetSize(72, 22)
    pasteBtn:SetPoint("LEFT", edit, "RIGHT", 6, 0)
    pasteBtn.label = pasteBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    pasteBtn.label:SetPoint("CENTER", 0, 0)
    pasteBtn.label:SetText(L.pasteBtn or "Paste")
    pasteBtn.label:SetTextColor(unpack(Theme.accent))
    if pasteBtn.SetBackdrop then
        ns.UIKit:ApplyBackdrop(pasteBtn)
        pasteBtn:SetBackdropColor(0.114, 0.188, 0.235, 0.96)
        pasteBtn:SetBackdropBorderColor(unpack(Theme.accent))
    end
    if ns.Skin and ns.Skin.Button then ns.Skin.Button(pasteBtn, "blue") end
    ns.UIKit:FitFontString(pasteBtn.label, 64, 1)
    pasteBtn:HookScript("OnEnter", function(self)
        if not self.__bzSkinFace and self.SetBackdropBorderColor then self:SetBackdropBorderColor(unpack(Theme.accent)) end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L.pasteTitle or "Coordinate Paste & Route Queue", unpack(Theme.accent))
        GameTooltip:AddLine(L.pasteBtnTip or "", Theme.text[1], Theme.text[2], Theme.text[3], true)
        GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
        GameTooltip:Show()
    end)
    pasteBtn:HookScript("OnLeave", function() GameTooltip:Hide() end)
    pasteBtn:SetScript("OnClick", function()
        if ns.OpenPasteRouteModal then ns.OpenPasteRouteModal() end
    end)
    uiPanel.pasteBtn = pasteBtn

    local resetPinsBtn = createMapFinderButton(uiPanel, 66, 22, false, function()
        EntityExplorerPanel.clearPointedSpawn()
    end)
    resetPinsBtn:SetPoint("LEFT", pasteBtn, "RIGHT", 6, 0)
    uiPanel.clearBtn = resetPinsBtn

    -- Row A: Icon-first Nearest Service NPC Quick Bar (no clipping across all 8 locales)
    local quickDefs = ns.QUICK_SERVICE_TYPES or {
        { key = "repair",     lKey = "quickRepair",           tex = "Interface\\Minimap\\Tracking\\Repair",       color = { 0.78, 0.80, 0.86 } },
        { key = "innkeeper",  lKey = "serviceType_innkeeper", tex = "Interface\\Minimap\\Tracking\\Innkeeper",    color = { 0.98, 0.78, 0.35 } },
        { key = "mailbox",    lKey = "quickMailbox",          tex = "Interface\\Minimap\\Tracking\\Mailbox",      color = { 0.90, 0.92, 0.98 } },
        { key = "flight",     lKey = "quickFlight",           tex = "Interface\\Minimap\\Tracking\\FlightMaster", color = { 0.45, 0.90, 0.50 } },
        { key = "banker",     lKey = "quickBanker",           tex = "Interface\\Minimap\\Tracking\\Banker",       color = { 0.98, 0.86, 0.32 } },
        { key = "auctioneer", lKey = "quickAuctioneer",       tex = "Interface\\Minimap\\Tracking\\Auctioneer",   color = { 0.95, 0.74, 0.34 } },
        { key = "trainer",    lKey = "quickTrainer",          tex = "Interface\\Minimap\\Tracking\\Class",        color = { 0.55, 0.78, 1.00 } },
    }
    local quickBar = CreateFrame("Frame", "BayzUIMapFinderQuickServiceBar", uiPanel)
    quickBar:SetPoint("TOPLEFT", uiPanel, "TOPLEFT", 12, -88)
    quickBar:SetSize(344, 22)
    local qCount = #quickDefs
    local qGap = 5
    local qW = math.floor((344 - qGap * (qCount - 1)) / qCount)
    local quickButtons = {}
    for qIdx, qDef in ipairs(quickDefs) do
        local qb = CreateFrame("Button", nil, quickBar, BackdropTemplateMixin and "BackdropTemplate" or nil)
        qb:SetSize(qW, 22)
        qb:SetPoint("LEFT", (qIdx - 1) * (qW + qGap), 0)
        if qb.SetBackdrop then
            ns.UIKit:ApplyBackdrop(qb)
            qb:SetBackdropColor(unpack(Theme.bgSub))
            qb:SetBackdropBorderColor(unpack(Theme.border))
        end
        qb.icon = qb:CreateTexture(nil, "ARTWORK")
        qb.icon:SetSize(15, 15)
        qb.icon:SetPoint("CENTER", qb, "CENTER", 0, 0)
        qb.icon:SetTexture(qDef.tex)
        qb.accentLine = qb:CreateTexture(nil, "OVERLAY")
        qb.accentLine:SetPoint("BOTTOMLEFT", 1, 1)
        qb.accentLine:SetPoint("BOTTOMRIGHT", -1, 1)
        qb.accentLine:SetHeight(2)
        qb.accentLine:SetColorTexture(qDef.color[1], qDef.color[2], qDef.color[3], 0.55)
        qb.def = qDef
        qb:SetScript("OnEnter", function(self)
            if self.SetBackdropColor then
                self:SetBackdropColor(0.16, 0.26, 0.34, 1.0)
                self:SetBackdropBorderColor(self.def.color[1], self.def.color[2], self.def.color[3], 1.0)
            end
            if self.accentLine then self.accentLine:SetColorTexture(self.def.color[1], self.def.color[2], self.def.color[3], 1.0) end
            local qName = L[self.def.lKey] or self.def.key
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(qName, self.def.color[1], self.def.color[2], self.def.color[3])
            GameTooltip:AddLine(string.format(L.quickTipFmt or "Click: Guide to nearest %s", qName), unpack(Theme.text))
            GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
            GameTooltip:Show()
        end)
        qb:SetScript("OnLeave", function(self)
            if self.SetBackdropColor then
                self:SetBackdropColor(unpack(Theme.bgSub))
                self:SetBackdropBorderColor(unpack(Theme.border))
            end
            if self.accentLine then self.accentLine:SetColorTexture(self.def.color[1], self.def.color[2], self.def.color[3], 0.55) end
            GameTooltip:Hide()
        end)
        qb:SetScript("OnClick", function(self)
            if ns.FindNearestServiceNpc then
                ns.FindNearestServiceNpc(self.def.key)
            end
            if updateLiveStatusStrip then pcall(updateLiveStatusStrip) end
        end)
        quickButtons[qIdx] = qb
    end
    uiPanel.quickBar = quickBar
    uiPanel.quickButtons = quickButtons

    -- Row B: Smart Farming / Rare / School Loop Route Generator Bar
    local loopBar = CreateFrame("Frame", "BayzUIMapFinderLoopBar", uiPanel)
    loopBar:SetPoint("TOPLEFT", uiPanel, "TOPLEFT", 12, -114)
    loopBar:SetSize(344, 22)
    local loopModeDefs = {
        { mode = "herb", lKey = "loopHerb", w = 52 },
        { mode = "ore",  lKey = "loopOre",  w = 52 },
        { mode = "rare", lKey = "loopRare", w = 52 },
        { mode = "pool", lKey = "loopPool", w = 52 },
    }
    local loopModeButtons = {}
    local loopGenBtn, loopNextBtn, loopStopBtn
    local function syncLoopBar()
        local pr = ns.PetsAndRouting
        local curMode = (pr and pr.GetLoopMode and pr.GetLoopMode()) or "herb"
        local active = pr and pr.GetActiveLoop and pr.GetActiveLoop() or nil
        local isActive = active and type(active.nodes) == "table" and #active.nodes > 0
        local ko = ns.activeLocale == "koKR"
        for _, lb in ipairs(loopModeButtons) do
            lb:SetShown(not isActive)
            lb.label:SetText(L[lb.def.lKey] or lb.def.mode)
            ns.UIKit:FitFontString(lb.label, lb.def.w - 6, 1)
            local isSel = (curMode == lb.def.mode)
            styleCatButton(lb, isSel)
        end
        if loopGenBtn then
            loopGenBtn:SetWidth(isActive and 68 or 116)
            loopGenBtn:ClearAllPoints()
            if isActive and loopStopBtn then
                loopGenBtn:SetPoint("RIGHT", loopStopBtn, "LEFT", -4, 0)
                loopGenBtn:SetText(ko and "재생성" or "Rebuild")
            else
                loopGenBtn:SetPoint("RIGHT", loopBar, "RIGHT", 0, 0)
                loopGenBtn:SetText(L.loopGenerate or (ko and "순환 루트 생성" or "Build Loop"))
            end
        end
        if loopNextBtn then
            loopNextBtn:SetShown(isActive and true or false)
            if isActive then
                loopNextBtn:SetText(string.format(ko and "다음 지점 (%d/%d)" or "Next Stop (%d/%d)", active.currentIdx or 1, #active.nodes))
            end
        end
        if loopStopBtn then
            loopStopBtn:SetShown(isActive and true or false)
            if isActive then
                loopStopBtn:SetText(ko and "루프 중지" or "Stop Loop")
            end
        end
        if updateLiveStatusStrip then pcall(updateLiveStatusStrip) end
    end
    ns.SyncLoopUI = syncLoopBar

    local loopX = 0
    for idx, def in ipairs(loopModeDefs) do
        local lb = CreateFrame("Button", nil, loopBar, BackdropTemplateMixin and "BackdropTemplate" or nil)
        lb:SetSize(def.w, 22)
        lb:SetPoint("LEFT", loopX, 0)
        loopX = loopX + def.w + 4
        if lb.SetBackdrop then ns.UIKit:ApplyBackdrop(lb) end
        lb.label = lb:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        lb.label:SetPoint("CENTER")
        lb.def = def
        lb:SetScript("OnEnter", function(self)
            if self.SetBackdropBorderColor then self:SetBackdropBorderColor(unpack(Theme.accent)) end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(L[self.def.lKey] or self.def.mode, unpack(Theme.accent))
            GameTooltip:AddLine(L.loopTip or "", Theme.text[1], Theme.text[2], Theme.text[3], true)
            GameTooltip:Show()
        end)
        lb:SetScript("OnLeave", function()
            syncLoopBar()
            GameTooltip:Hide()
        end)
        lb:SetScript("OnClick", function(self)
            local pr = ns.PetsAndRouting
            if pr and pr.SetLoopMode then pr.SetLoopMode(self.def.mode) end
            syncLoopBar()
        end)
        loopModeButtons[idx] = lb
    end

    loopStopBtn = createMapFinderButton(loopBar, 76, 22, false, function()
        local pr = ns.PetsAndRouting
        if pr and pr.ClearLoop then pr.ClearLoop() end
        syncLoopBar()
    end)
    loopStopBtn:SetPoint("RIGHT", loopBar, "RIGHT", 0, 0)
    if ns.Skin and ns.Skin.Button then pcall(ns.Skin.Button, loopStopBtn, "red") end
    if loopStopBtn.label then loopStopBtn.label:SetTextColor(1.0, 0.72, 0.70) end
    loopStopBtn:Hide()

    loopNextBtn = createMapFinderButton(loopBar, 192, 22, true, function()
        local pr = ns.PetsAndRouting
        if pr and pr.AdvanceLoop then pr.AdvanceLoop() end
        syncLoopBar()
    end)
    loopNextBtn:SetPoint("LEFT", loopBar, "LEFT", 0, 0)
    loopNextBtn:Hide()

    loopGenBtn = createMapFinderButton(loopBar, 116, 22, true, function()
        local pr = ns.PetsAndRouting
        if pr and pr.StartLoop then
            local mode = (pr.GetLoopMode and pr.GetLoopMode()) or "herb"
            pr.StartLoop(mode)
            syncLoopBar()
        end
    end)
    loopGenBtn:SetPoint("RIGHT", loopBar, "RIGHT", 0, 0)
    loopGenBtn:HookScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L.loopGenerate or "순환 루트 생성", unpack(Theme.accent))
        GameTooltip:AddLine(L.loopTip or "", Theme.text[1], Theme.text[2], Theme.text[3], true)
        GameTooltip:Show()
    end)
    loopGenBtn:HookScript("OnLeave", function() GameTooltip:Hide() end)
    uiPanel.loopBar = loopBar
    uiPanel.loopGenBtn = loopGenBtn
    uiPanel.loopNextBtn = loopNextBtn
    uiPanel.loopStopBtn = loopStopBtn

    uiPanel.syncToolbarTexts = function()
        styleWishBtn()
        syncLoopBar()
    end
    uiPanel.syncToolbarTexts()

    local petChipBar = CreateFrame("Frame", nil, uiPanel)
    petChipBar:SetPoint("TOPLEFT", uiPanel, "TOPLEFT", 12, -140)
    petChipBar:SetSize(344, 20)
    petChipBar:Hide()
    local petChipDefs = {
        { mode = "default", ko = "거리순", en = "Dist" },
        { mode = "speed",   ko = "공속",   en = "Speed" },
        { mode = "dmg",     ko = "배율",   en = "Dmg" },
        { mode = "dungeon", ko = "던전",   en = "Dungeon" },
        { mode = "solo",    ko = "솔로",   en = "Solo" },
        { mode = "pvp",     ko = "PvP",    en = "PvP" },
    }
    local petChips = {}
    local function refreshPetChips()
        local cur = ns.PetsAndRouting and ns.PetsAndRouting.GetSortMode() or "default"
        local ko = ns.activeLocale == "koKR"
        for i, def in ipairs(petChipDefs) do
            local chip = petChips[i]
            if chip then
                chip.label:SetText(ko and def.ko or def.en)
                styleCatButton(chip, cur == def.mode)
            end
        end
    end
    for i, def in ipairs(petChipDefs) do
        local chip = CreateFrame("Button", nil, petChipBar, BackdropTemplateMixin and "BackdropTemplate" or nil)
        chip:SetSize(54, 18)
        chip:SetPoint("LEFT", (i - 1) * 58, 0)
        if chip.SetBackdrop then ns.UIKit:ApplyBackdrop(chip) end
        chip.label = chip:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        chip.label:SetPoint("CENTER")
        chip.mode = def.mode
        chip:SetScript("OnClick", function(self)
            if ns.PetsAndRouting then ns.PetsAndRouting.SetSortMode(self.mode) end
            refreshPetChips()
            EntityExplorerPanel.restartAsyncEntitySearch()
        end)
        petChips[i] = chip
    end

    local listFrame = CreateFrame("Frame", nil, uiPanel)
    listFrame:SetPoint("TOPLEFT", uiPanel, "TOPLEFT", 12, -142)
    listFrame:SetPoint("BOTTOMRIGHT", uiPanel, "BOTTOMRIGHT", -12, 50)
    uiPanel.updatePetChips = function(show)
        petChipBar:SetShown(show == true)
        uiPanel:SetHeight(show and 490 or 466)
        listFrame:ClearAllPoints()
        listFrame:SetPoint("TOPLEFT", uiPanel, "TOPLEFT", 12, show and -164 or -142)
        listFrame:SetPoint("BOTTOMRIGHT", uiPanel, "BOTTOMRIGHT", -12, 50)
        if show then refreshPetChips() end
    end
    listFrame:EnableMouseWheel(true)
    listFrame:SetScript("OnMouseWheel", function(_, delta)
        scrollOffset = scrollOffset - delta * 3
        refreshRows()
    end)

    for index = 1, VISIBLE_ROWS do
        local buttonWidget = CreateFrame("Button", nil, listFrame)
        buttonWidget:SetSize(324, 25)
        buttonWidget:SetPoint("TOPLEFT", listFrame, "TOPLEFT", 0, -(index - 1) * 27)
        buttonWidget.bg = buttonWidget:CreateTexture(nil, "BACKGROUND")
        buttonWidget.bg:SetAllPoints()
        buttonWidget.bg:SetColorTexture(0.114, 0.157, 0.192, 0.6)
        buttonWidget:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
        buttonWidget.label = buttonWidget:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        buttonWidget.label:SetPoint("LEFT", 8, 0)
        buttonWidget.label:SetPoint("RIGHT", -8, 0)
        buttonWidget.label:SetJustifyH("LEFT")
        buttonWidget.label:SetWordWrap(false)
        buttonWidget.label:SetTextColor(unpack(Theme.text))

        buttonWidget:SetScript("OnEnter", function(self)
            local recordEntry = self.entry
            if not recordEntry then return end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            local eName = resolveLocalizedEntityName(recordEntry)
            local sub = resolveLocalizedSubTitle(recordEntry)
            local columnIndex = (recordEntry.isRare and KIND_COLORS.rare) or (recordEntry.isPet and KIND_COLORS.pet) or (recordEntry.isMonster and KIND_COLORS.monster) or (KIND_COLORS[recordEntry.kind] or "|cff4bc8e8")
            GameTooltip:SetText(columnIndex .. eName .. "|r", 1, 1, 1)
            if sub and sub ~= "" then
                GameTooltip:AddLine("<" .. sub .. ">", 0.655, 0.725, 0.773)
            end
            local spIdx = (ns.selectedEntity == recordEntry) and ns.selectedSpawnIdx or EntityExplorerPanel.defaultSpawnIndex(recordEntry)
            local zName = resolveEntityZoneName(recordEntry, spIdx)
            local spCount = recordEntry.spawns and #recordEntry.spawns or 0
            if zName and zName ~= "" then
                if spCount > 1 then
                    GameTooltip:AddLine(string.format(L.locCountFmt, zName, spCount), 0.929, 0.957, 0.969)
                elseif spCount == 1 and recordEntry.spawns[1] then
                    local _, mxVal, myVal = projectWorldSpawnToMap(recordEntry.spawns[1], nil)
                    if mxVal and myVal then
                        GameTooltip:AddLine(string.format("%s (%.1f, %.1f)", zName, mxVal * 100, myVal * 100), 0.929, 0.957, 0.969)
                    else
                        GameTooltip:AddLine(zName, 0.929, 0.957, 0.969)
                    end
                else
                    GameTooltip:AddLine(zName, 0.929, 0.957, 0.969)
                end
            end
            if recordEntry.entranceNote then
                GameTooltip:AddLine(recordEntry.entranceNote[ns.activeLocale] or recordEntry.entranceNote.enUS, 0.8, 0.8, 0.8, true)
            end

            local shownSpot = recordEntry.spawns and recordEntry.spawns[(spCount == 1) and 1 or spIdx]
            if type(shownSpot) == "table" and shownSpot.shared == true then
                GameTooltip:AddLine(L.spotShared or "Spot shared by BayzUI users", 0.6, 0.8, 1)
            end
            if recordEntry.kind == "object" and recordEntry.id then
                local hReq = HERB_SKILL_BY_OBJECT[recordEntry.id]
                local mReq = MINE_SKILL_BY_OBJECT[recordEntry.id]
                if hReq then
                    GameTooltip:AddLine(string.format("%s: %d", L.herbSkill or "Herbalism", hReq), 0.376, 0.808, 0.639)
                elseif mReq then
                    GameTooltip:AddLine(string.format("%s: %d", L.mineSkill or "Mining", mReq), 0.945, 0.741, 0.341)
                end
            end
            addPetTooltipLines(recordEntry)
            GameTooltip:AddLine(L.rowTipClick, 0.655, 0.725, 0.773)
            GameTooltip:Show()
        end)
        buttonWidget:SetScript("OnLeave", function() GameTooltip:Hide() end)

        buttonWidget:SetScript("OnClick", function(self)
            EntityExplorerPanel.handleSearchResultSelection(self.entry)
        end)
        buttonWidget:Hide()
        rowButtons[index] = buttonWidget
    end

    sliderWidget = CreateFrame("Slider", nil, listFrame, BackdropTemplateMixin and "BackdropTemplate" or nil)
    sliderWidget:SetPoint("TOPRIGHT", listFrame, "TOPRIGHT", 0, -2)
    sliderWidget:SetPoint("BOTTOMRIGHT", listFrame, "BOTTOMRIGHT", 0, 2)
    sliderWidget:SetWidth(8)
    sliderWidget:SetOrientation("VERTICAL")
    if sliderWidget.SetBackdrop then
        sliderWidget:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8" })
        sliderWidget:SetBackdropColor(0.055, 0.075, 0.098, 0.92)
    end
    local flatThumb = sliderWidget:CreateTexture(nil, "ARTWORK")
    flatThumb:SetTexture("Interface\\Buttons\\WHITE8X8")
    flatThumb:SetSize(6, 28)
    flatThumb:SetVertexColor(Theme.accent[1], Theme.accent[2], Theme.accent[3], 0.78)
    sliderWidget:SetThumbTexture(flatThumb)
    sliderWidget:SetValueStep(1)
    sliderWidget:SetObeyStepOnDrag(true)
    sliderWidget:SetScript("OnEnter", function() flatThumb:SetVertexColor(Theme.accent[1], Theme.accent[2], Theme.accent[3], 1.0) end)
    sliderWidget:SetScript("OnLeave", function() flatThumb:SetVertexColor(Theme.accent[1], Theme.accent[2], Theme.accent[3], 0.78) end)
    sliderWidget:SetScript("OnValueChanged", function(self, v)
        if self.syncing then return end
        v = math.floor(v + 0.5)
        if v ~= scrollOffset then
            scrollOffset = v
            refreshRows()
        end
    end)

    -- Persistent 1-row Live Status Strip (active pin/waypoint + loop + live rare)
    local liveStrip = CreateFrame("Frame", "BayzUIMapFinderLiveStrip", uiPanel)
    liveStrip:SetPoint("BOTTOMLEFT", uiPanel, "BOTTOMLEFT", 12, 24)
    liveStrip:SetPoint("BOTTOMRIGHT", uiPanel, "BOTTOMRIGHT", -12, 24)
    liveStrip:SetHeight(20)
    uiPanel.liveStrip = liveStrip

    local function makeStatusChip(parent, borderCol, bgCol, withClose, onClick, onClose, tipFn)
        local chip = CreateFrame("Button", nil, parent, BackdropTemplateMixin and "BackdropTemplate" or nil)
        chip:SetHeight(20)
        if chip.SetBackdrop then
            ns.UIKit:ApplyBackdrop(chip)
            chip:SetBackdropColor(bgCol[1], bgCol[2], bgCol[3], 0.94)
            chip:SetBackdropBorderColor(borderCol[1], borderCol[2], borderCol[3], 0.85)
        end
        chip.label = chip:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        chip.label:SetPoint("LEFT", 6, 0)
        chip.label:SetJustifyH("LEFT")
        if chip.label.SetWordWrap then chip.label:SetWordWrap(false) end
        chip.label:SetTextColor(borderCol[1], borderCol[2], borderCol[3])
        if withClose then
            local xBtn = CreateFrame("Button", nil, chip)
            xBtn:SetSize(16, 16)
            xBtn:SetPoint("RIGHT", -2, 0)
            xBtn.t = xBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            xBtn.t:SetPoint("CENTER")
            xBtn.t:SetText("×")
            xBtn.t:SetTextColor(1.0, 0.65, 0.65)
            xBtn:SetScript("OnEnter", function(s)
                s.t:SetTextColor(1, 1, 1)
                if GameTooltip then
                    GameTooltip:SetOwner(s, "ANCHOR_TOP")
                    GameTooltip:SetText(ns.activeLocale == "koKR" and "해제" or "Clear", 1.0, 0.65, 0.65)
                    GameTooltip:Show()
                end
            end)
            xBtn:SetScript("OnLeave", function(s)
                s.t:SetTextColor(1.0, 0.65, 0.65)
                if GameTooltip and GameTooltip:IsOwned(s) then GameTooltip:Hide() end
            end)
            xBtn:SetScript("OnClick", function() if onClose then onClose() end end)
            chip.xBtn = xBtn
            chip.label:SetPoint("RIGHT", xBtn, "LEFT", -2, 0)
        else
            chip.label:SetPoint("RIGHT", -6, 0)
        end
        chip:SetScript("OnEnter", function(self)
            if self.SetBackdropBorderColor then
                self:SetBackdropBorderColor(borderCol[1], borderCol[2], borderCol[3], 1.0)
            end
            if tipFn and GameTooltip then
                local title, desc = tipFn()
                if title then
                    GameTooltip:SetOwner(self, "ANCHOR_TOP")
                    GameTooltip:SetText(title, borderCol[1], borderCol[2], borderCol[3])
                    if desc then GameTooltip:AddLine(desc, 0.92, 0.95, 0.98, true) end
                    GameTooltip:Show()
                end
            end
        end)
        chip:SetScript("OnLeave", function(self)
            if self.SetBackdropBorderColor then
                self:SetBackdropBorderColor(borderCol[1], borderCol[2], borderCol[3], 0.85)
            end
            if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end
        end)
        chip:SetScript("OnClick", function() if onClick then onClick() end end)
        chip:Hide()
        return chip
    end

    local idleText = liveStrip:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    idleText:SetPoint("LEFT", 2, 0)
    idleText:SetPoint("RIGHT", -2, 0)
    idleText:SetJustifyH("LEFT")
    liveStrip.idleText = idleText

    local pinChip = makeStatusChip(liveStrip, { 0.45, 0.85, 0.96 }, { 0.08, 0.16, 0.22 }, true,
        function()
            if ns.selectedEntity then
                local sp = ns.selectedEntity.spawns and ns.selectedEntity.spawns[ns.selectedSpawnIdx or 1]
                local mID = sp and select(1, projectWorldSpawnToMap(sp, nil))
                if mID then moveWorldMap(mID) end
            end
        end,
        function() EntityExplorerPanel.clearPointedSpawn() end,
        function()
            local ko = ns.activeLocale == "koKR"
            return ko and "추적 중인 핀" or "Active Waypoint",
                ko and "클릭: 해당 지역 지도로 이동 · ×: 핀 해제" or "Click: Jump to map · ×: Clear waypoint"
        end)

    local loopChip = makeStatusChip(liveStrip, { 0.98, 0.82, 0.28 }, { 0.19, 0.15, 0.06 }, true,
        function()
            local pr = ns.PetsAndRouting
            if pr and pr.AdvanceLoop then pr.AdvanceLoop() end
            syncLoopBar()
        end,
        function()
            local pr = ns.PetsAndRouting
            if pr and pr.ClearLoop then pr.ClearLoop() end
            syncLoopBar()
        end,
        function()
            local ko = ns.activeLocale == "koKR"
            return ko and "파밍 루프 진행" or "Farming Loop",
                ko and "클릭: 다음 채집·파밍 지점으로 이동 · ×: 루프 종료" or "Click: Advance to next node · ×: Stop loop"
        end)

    local rareChip = makeStatusChip(liveStrip, { 0.84, 0.50, 1.00 }, { 0.18, 0.10, 0.24 }, false,
        function()
            local r = ns.RareAlertNotifier and ns.RareAlertNotifier.GetTrackedZoneRare and ns.RareAlertNotifier.GetTrackedZoneRare()
            if r and r.entity and ns.SelectEntityOnMap then
                ns.SelectEntityOnMap(r.entity, r.spawnIdx or 1)
            elseif r and r.mapID and r.x and r.y and ns.PlanSmartRoute then
                ns.PlanSmartRoute(r.mapID, r.x, r.y, r.name, { source = "BayzUI - Map Finder" })
            end
        end, nil,
        function()
            local ko = ns.activeLocale == "koKR"
            return ko and "현재 지역 희귀 목격" or "Nearby Rare Sighting",
                ko and "클릭: 지도에 표시하고 길 안내 시작" or "Click: Highlight on map & start route"
        end)

    updateLiveStatusStrip = function()
        if not liveStrip then return end
        local ko = ns.activeLocale == "koKR"
        local shown = {}

        -- 1. Active Waypoint/Pin chip
        local pinMsg
        if ns.selectedEntity then
            local okN, nm = pcall(ns.GetLocalizedEntityName, ns.selectedEntity)
            local label = (okN and type(nm) == "string" and nm ~= "") and nm or (ko and "핀" or "Pin")
            local sp = ns.selectedEntity.spawns and ns.selectedEntity.spawns[ns.selectedSpawnIdx or 1]
            local _, mx, my = sp and projectWorldSpawnToMap(sp, nil)
            local coord = (mx and my) and string.format(" %.0f,%.0f", mx * 100, my * 100) or ""
            local eta = (lastSmartFlight and lastSmartFlight.etaStr) and (" ✈" .. lastSmartFlight.etaStr) or ""
            pinMsg = label .. coord .. eta
        else
            local mapID, ux, uy = readUserWaypoint()
            if mapID and ux and uy then
                local eta = (lastSmartFlight and lastSmartFlight.etaStr) and (" ✈" .. lastSmartFlight.etaStr) or ""
                pinMsg = string.format("%s %.0f,%.0f%s", ko and "핀" or "Pin", ux * 100, uy * 100, eta)
            end
        end
        if pinMsg then
            pinChip.label:SetText(pinMsg)
            pinChip:Show()
            shown[#shown + 1] = pinChip
        else
            pinChip:Hide()
        end

        -- 2. Active Farming Loop chip
        local pr = ns.PetsAndRouting
        local activeLoop = pr and pr.GetActiveLoop and pr.GetActiveLoop() or nil
        if activeLoop and type(activeLoop.nodes) == "table" and #activeLoop.nodes > 0 then
            local mKey = activeLoop.mode == "herb" and "loopHerb" or activeLoop.mode == "ore" and "loopOre"
                or activeLoop.mode == "rare" and "loopRare" or "loopPool"
            local mName = L[mKey] or activeLoop.mode
            loopChip.label:SetText(string.format("%s %d/%d", mName, activeLoop.currentIdx or 1, #activeLoop.nodes))
            loopChip:Show()
            shown[#shown + 1] = loopChip
        else
            loopChip:Hide()
        end

        -- 3. Live/Nearby Rare chip
        local rare = ns.RareAlertNotifier and ns.RareAlertNotifier.GetTrackedZoneRare and ns.RareAlertNotifier.GetTrackedZoneRare()
        if rare and rare.name then
            rareChip.label:SetText((ko and "희귀: " or "Rare: ") .. rare.name)
            rareChip:Show()
            shown[#shown + 1] = rareChip
        else
            rareChip:Hide()
        end

        local n = #shown
        idleText:SetShown(n == 0)
        if n == 0 then
            idleText:SetText(ko and "활성 핀 · 루프 · 제보 없음" or "No active pin, loop, or rare")
            return
        end
        local gap = 4
        local chipW = math.floor((344 - gap * (n - 1)) / n)
        for i, c in ipairs(shown) do
            c:ClearAllPoints()
            c:SetWidth(chipW)
            c:SetPoint("LEFT", liveStrip, "LEFT", (i - 1) * (chipW + gap), 0)
        end
    end

    statusRegion = uiPanel:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    statusRegion:SetPoint("BOTTOMLEFT", uiPanel, "BOTTOMLEFT", 12, 6)
    statusRegion:SetPoint("RIGHT", uiPanel, "RIGHT", -12, 0)
    statusRegion:SetJustifyH("LEFT")
    statusRegion:SetTextColor(unpack(Theme.muted))
    updateLiveStatusStrip()

    uiPanel:SetScript("OnShow", function()
        if _G.BayzUIWorldMapDock and _G.BayzUIWorldMapDock.CloseOthers then
            _G.BayzUIWorldMapDock:CloseOthers("BayzUI_MapFinder")
        end
        EntityExplorerPanel.positionPanel()
        EntityExplorerPanel.syncUITexts()
        if updateLiveStatusStrip then pcall(updateLiveStatusStrip) end
    end)
    uiPanel:SetScript("OnHide", function()
        hasSearching = false
        searchWorker:SetScript("OnUpdate", nil)
    end)
    uiPanel:Hide()

    switchBtn:SetScript("OnClick", function(_, button)
        if switchBtn.isDragging then return end
        if button == "RightButton" then
            ns.DB.autoAlign = true
            ns.DB.buttonPos = nil
            if ns.settingsPanel and ns.settingsPanel.autoCheck then ns.settingsPanel.autoCheck:SetChecked(true) end
            _G.BayzUIWorldMapDock:Layout()
            return
        end
        if uiPanel:IsShown() then
            uiPanel:Hide()
        else
            if _G.BayzUIWorldMapDock and _G.BayzUIWorldMapDock.CloseOthers then
                _G.BayzUIWorldMapDock:CloseOthers("BayzUI_MapFinder")
            end
            uiPanel:Show()
        end
    end)

    _G.BayzUIWorldMapDock:Register("BayzUI_MapFinder", {
        order = 1,
        button = switchBtn,
        isAuto = function() return ns.DB and ns.DB.autoAlign ~= false end,
        onDockedLayout = function() EntityExplorerPanel.positionPanel() end,
        onFreeLayout = function(btn, themeColor) EntityExplorerPanel.anchorFreeButton(btn, themeColor) end,
        closePanel = function()
            if uiPanel and uiPanel:IsShown() then
                uiPanel:Hide()
            end
        end,
    })

    if WorldMapFrame then

        local lastScale
        local function onMapChanged()
            lastScale = nil
            renderActiveEntityMapPins()
            renderWorldTransitMarkers()
            if ns.RefreshQuestLogPins then ns.RefreshQuestLogPins() end
            if ns.RefreshServiceNpcPins then ns.RefreshServiceNpcPins() end
            if ns.RefreshWishlistPins then pcall(ns.RefreshWishlistPins) end
        end
        local function onCanvasScaleChanged()
            local s = WorldMapFrame.GetCanvasScale and WorldMapFrame:GetCanvasScale()
            if s and s == lastScale then return end
            lastScale = s
            EntityExplorerPanel.rescaleBouncingPins()
            if ns.RescaleTransitPins then ns.RescaleTransitPins() end
            if ns.RescaleQuestLogPins then ns.RescaleQuestLogPins() end
            if ns.RescaleServiceNpcPins then ns.RescaleServiceNpcPins() end
            if ns.RescaleWishlistPins then pcall(ns.RescaleWishlistPins) end
        end

        do
            if WorldMapFrame.OnMapChanged then
                hooksecurefunc(WorldMapFrame, "OnMapChanged", onMapChanged)
            end
            if WorldMapFrame.OnCanvasScaleChanged then
                hooksecurefunc(WorldMapFrame, "OnCanvasScaleChanged", onCanvasScaleChanged)
            end
        end
        WorldMapFrame:HookScript("OnShow", function()
            lastScale = nil
            renderActiveEntityMapPins()
            renderWorldTransitMarkers()
            if ns.RefreshQuestLogPins then ns.RefreshQuestLogPins() end
            if ns.RefreshServiceNpcPins then ns.RefreshServiceNpcPins() end
            if ns.RefreshWishlistPins then pcall(ns.RefreshWishlistPins) end
        end)
        WorldMapFrame:HookScript("OnSizeChanged", function()
            lastScale = nil
            renderActiveEntityMapPins()
            renderWorldTransitMarkers()
            if ns.RefreshQuestLogPins then ns.RefreshQuestLogPins() end
            if ns.RefreshServiceNpcPins then ns.RefreshServiceNpcPins() end
            if ns.RefreshWishlistPins then pcall(ns.RefreshWishlistPins) end
        end)
    end

    installMapFogRevealHooks()
    initializeMapCoordOverlay()
    installZoneLevelHeaderHook()
    commitMapFade()
    installMapBackdropHooks()
    renderWorldTransitMarkers()

    SLASH_BAYZUIMAPFINDER1 = "/bzmf"
    SLASH_BAYZUIMAPFINDER2 = "/emf"
    SLASH_BAYZUIMAPFINDER3 = "/맵파인더"
    SlashCmdList.BAYZUIMAPFINDER = function(msg)
        local raw = (msg or ""):gsub("^%s+", ""):gsub("%s+$", "")
        local cmd, rest = raw:match("^(%S+)%s*(.*)$")
        cmd = lower(cmd or "")
        if cmd == "config" or cmd == "settings" or cmd == "설정" then
            local sp = buildMapFinderSettingsFrame()
            sp:SetShown(not sp:IsShown())
            if sp:IsShown() then sp:Raise() end
            return
        elseif cmd == "paste" or cmd == "붙여넣기" then
            if ns.OpenPasteRouteModal then
                ns.OpenPasteRouteModal(rest ~= "" and rest or nil)
            end
            return
        elseif cmd == "clear" then
            EntityExplorerPanel.clearPointedSpawn()
            return
        elseif cmd == "lang" then
            local targetKey = LANG_ALIASES[lower(rest or "")]
            if targetKey then
                ns.DB.lang = targetKey
                determineLocale()
                EntityExplorerPanel.syncUITexts()
                print("|cff4bc8e8BayzUI - Map Finder|r: " .. L.language .. " = " .. targetKey)
            end
            return
        elseif cmd == "help" or cmd == "?" then
            print("|cff4bc8e8BayzUI - Map Finder|r: " .. L.help)
            return
        end
        if WorldMapFrame and not WorldMapFrame:IsShown() then
            if inCombat() then
                combatNote()
                return
            end
            if ns.IsGamePadUI() then
                print("|cff4bc8e8BayzUI - Map Finder|r: " .. L.padOpenMap)
                return
            end

            if C_Map and C_Map.OpenWorldMap then pcall(C_Map.OpenWorldMap) end
        end
        uiPanel:Show()
        if raw ~= "" then
            edit:SetText(raw)
        else
            EntityExplorerPanel.restartAsyncEntitySearch()
        end
    end

    do
        local lib = rawget(_G, "BayzUISettings")
        if type(lib) == "table" and type(lib.RegisterCanvas) == "function" then
            local handle
            handle = lib.RegisterCanvas({
                name = "BayzUI - Map Finder",
                frameName = "BayzUIMapFinderOptionsPanel",
                icon = "Interface\\AddOns\\BayzUI-MapFinder\\Media\\Icon",
                accent = Theme.accent,
                command = "/bzmf config",
                text = function(ko, en) return ns.activeLocale == "koKR" and ko or en end,
                desc = function()
                    return panelText(ns.activeLocale,
                        "세계지도에서 몬스터, NPC, 오브젝트, 퀘스트, 아이템 위치를 빠르게 검색하고 화살표 마커 및 지도 추적 핀(웨이포인트)으로 안내합니다.",
                        "Quickly searches and marks monster, NPC, object, quest, and item locations on the world map with arrow pins and map waypoints.",
                        {
                            "Sucht Monster, NSC, Objekte, Quests und Gegenstände auf der Weltkarte und markiert sie mit Pfeilen und Wegpunkten.",
                            "Recherche monstres, PNJ, objets interactifs, quêtes et objets sur la carte du monde et les marque avec des flèches et des points de passage.",
                            "Busca monstruos, PNJ, objetos interactivos, misiones y objetos en el mapa del mundo y los marca con flechas y puntos de ruta.",
                            "Быстро находит монстров, НИП, объекты, задания и предметы на карте мира и отмечает их стрелками и путевыми точками.",
                            "在世界地图上快速搜索怪物、NPC、物体、任务和物品，并用箭头和路径点标记。",
                            "在世界地圖上快速搜尋怪物、NPC、物件、任務和物品，並以箭頭和路徑點標記。",
                        })
                end,
                openText = function() return (L.settings or "설정") .. " (/bzmf config)" end,
                mainText = { "세계지도 검색 열기 (/bzmf)", "Open Map Search (/bzmf)" },
                onOpen = function()
                    local sp = buildMapFinderSettingsFrame()
                    sp:SetShown(not sp:IsShown())
                    if sp:IsShown() then sp:Raise() end
                end,
                onMain = function()
                    if SlashCmdList and SlashCmdList.BAYZUIMAPFINDER then
                        SlashCmdList.BAYZUIMAPFINDER("")
                    end
                end,
                hint = function()
                    return panelText(ns.activeLocale,
                        "채팅창에 /bzmf (세계지도 검색) 또는 /bzmf config (설정)를 입력해도 열립니다.",
                        "Type /bzmf (map search) or /bzmf config (settings) in chat.",
                        {
                            "Du kannst die Einstellungen auch mit /bzmf oder /bzmf config im Chat öffnen.",
                            "Vous pouvez aussi ouvrir les options en tapant /bzmf ou /bzmf config dans le chat.",
                            "También puedes abrir las opciones escribiendo /bzmf o /bzmf config en el chat.",
                            "Настройки также открываются командой /bzmf или /bzmf config в чате.",
                            "也可以在聊天框输入 /bzmf 或 /bzmf config 打开设置。",
                            "也可以在聊天框輸入 /bzmf 或 /bzmf config 開啟設定。",
                        })
                end,
            })
            if handle then
                ns.SetOptionsCanvas({ RefreshTexts = function() handle.Refresh() end })
            end
        end
    end
end

local function followMapPin(mapID, x, y)
    if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then return false end
    local ok, continent, pos = pcall(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(x, y))
    if not ok or type(continent) ~= "number" or type(pos) ~= "table" then return false end
    local wx, wy
    if type(pos.GetXY) == "function" then
        local okXY, a, b = pcall(pos.GetXY, pos)
        if okXY then wx, wy = a, b end
    end
    if wx == nil or wy == nil then wx, wy = pos.x, pos.y end
    local secret = _G.issecretvalue
    if type(wx) ~= "number" or type(wy) ~= "number" or (secret and (secret(wx) or secret(wy))) then return false end
    local label = (type(_G.MAP_PIN) == "string" and _G.MAP_PIN) or "Map pin"
    ns.selectedEntity = {
        kind = "npc",
        names = setmetatable({}, { __index = function() return label end }),
        spawns = { { continent, wx, wy } },
    }
    ns.selectedSpawnIdx = 1
    pointedWaypoint = { map = mapID, x = x, y = y }
    EntityExplorerPanel.pendingWaypoint = nil
    EntityExplorerPanel.hideAllWorldMapPins()
    if renderActiveEntityMapPins then pcall(renderActiveEntityMapPins) end
    if refreshRows then pcall(refreshRows) end
    return true
end

local function onWaypointChanged()
    if settingWaypoint then return end
    local was = pointedWaypoint
    local mapID, x, y = readUserWaypoint()
    if was and mapID == was.map and math.abs(x - was.x) < 0.0001 and math.abs(y - was.y) < 0.0001 then return end
    if mapID then
        if followMapPin(mapID, x, y) then return end
    end

    if not (was and ns.selectedEntity) then return end
    pointedWaypoint = nil
    EntityExplorerPanel.pendingWaypoint = nil
    ns.selectedEntity = nil
    EntityExplorerPanel.hideAllWorldMapPins()
    if renderActiveEntityMapPins then pcall(renderActiveEntityMapPins) end
    if refreshRows then pcall(refreshRows) end
end

local waypointWatch = CreateFrame("Frame")
pcall(waypointWatch.RegisterEvent, waypointWatch, "USER_WAYPOINT_UPDATED")
pcall(waypointWatch.RegisterEvent, waypointWatch, "PLAYER_ENTERING_WORLD")
waypointWatch:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_ENTERING_WORLD" then

        if C_Timer and C_Timer.After then
            C_Timer.After(2, function() if not ns.selectedEntity then pcall(onWaypointChanged) end end)
        end
        return
    end
    pcall(onWaypointChanged)
end)

local parentFrame = CreateFrame("Frame")
parentFrame:RegisterEvent("PLAYER_LOGIN")
parentFrame:SetScript("OnEvent", function(self, event, addonName)
    if event == "PLAYER_LOGIN" then
        if WorldMapFrame then
            EntityExplorerPanel.init()
            return
        end

        bootstrapDB()
        self:RegisterEvent("ADDON_LOADED")
        SLASH_BAYZUIMAPFINDER1 = "/bzmf"
        SLASH_BAYZUIMAPFINDER2 = "/emf"
        SLASH_BAYZUIMAPFINDER3 = "/맵파인더"
        local function pendingSlashHandler(msg)
            if not uiPanel and ns.IsGamePadUI() then
                print("|cff4bc8e8BayzUI - Map Finder|r: " .. L.padOpenMap)
                return
            end
            if not uiPanel and inCombat() then
                combatNote()
                return
            end
            if not uiPanel and C_Map and C_Map.OpenWorldMap then
                pcall(C_Map.OpenWorldMap)
            end
            local realHandler = SlashCmdList.BAYZUIMAPFINDER
            if uiPanel and realHandler and realHandler ~= pendingSlashHandler then
                realHandler(msg)
            end
        end
        SlashCmdList.BAYZUIMAPFINDER = pendingSlashHandler
    elseif event == "ADDON_LOADED" and addonName == "Blizzard_WorldMap" and WorldMapFrame then
        self:UnregisterEvent("ADDON_LOADED")
        EntityExplorerPanel.init()
    end
end)

function ns.SetSearchStatusText(msg)
    if statusRegion and statusRegion.SetText and type(msg) == "string" then
        pcall(statusRegion.SetText, statusRegion, msg)
    end
end

local gatherObjectsByItem
local function findGatherObjectsForItem(itemID)
    if not gatherObjectsByItem then
        gatherObjectsByItem = {}
        for objID, itID in pairs(ns.GATHER_ITEM_BY_OBJECT or {}) do
            local list = gatherObjectsByItem[itID]
            if not list then
                list = {}
                gatherObjectsByItem[itID] = list
            end
            list[#list + 1] = objID
        end
    end
    return gatherObjectsByItem[itemID]
end

local function pickBestSpawnIndex(spawns)
    if type(spawns) ~= "table" or #spawns == 0 then return nil end
    local pInst, pwx, pwy = EntityExplorerPanel.resolvePlayerWorldPosition()
    local bestIdx, bestTier, bestDist = 1, 2, math.huge
    for idx = 1, #spawns do
        local sp = spawns[idx]
        local sInst, swx, swy = EntityExplorerPanel.spawnWorldPosition(sp)
        if sInst and swx and swy then
            local tier = (pInst ~= nil and sInst == pInst) and 0 or 1
            local dist = (tier == 0 and pwx and pwy) and ((swx - pwx) ^ 2 + (swy - pwy) ^ 2) or 0
            if tier < bestTier or (tier == bestTier and dist < bestDist) then
                bestIdx, bestTier, bestDist = idx, tier, dist
            end
        end
    end
    return bestIdx
end

function ns.ShowItemSource(itemID, itemName)
    local secret = _G.issecretvalue
    if secret and (secret(itemID) or secret(itemName)) then return false, "secret" end
    itemID = tonumber(itemID)
    if type(itemName) ~= "string" or itemName == "" then itemName = nil end

    local idx = ns.EntityIndex and ns.EntityIndex()
    local targetEntry, sourceKind

    -- 1. Direct item row in compact BayzUIMapFinderData (vendor / drop locations; O(1) index, no full unpack)
    if itemID and idx and idx.item and idx.item[itemID] then
        local e = idx.item[itemID]
        if ns.HasEntrySpawns and ns.HasEntrySpawns(e) or (type(e.spawns) == "table" and #e.spawns > 0) then
            targetEntry = e
            sourceKind = "item"
        end
    end

    -- 2. Gatherable herb / ore object lookup via compact GATHER_ITEM_BY_OBJECT map
    if not targetEntry and itemID and idx and idx.object then
        local objIDs = findGatherObjectsForItem(itemID)
        if objIDs then
            local combined = {}
            for _, objID in ipairs(objIDs) do
                local oe = idx.object[objID]
                if oe and (not ns.HasEntrySpawns or ns.HasEntrySpawns(oe)) then
                    local spList = oe.spawns
                    if type(spList) == "table" then
                        for i = 1, #spList do
                            combined[#combined + 1] = spList[i]
                            if #combined >= 60 then break end
                        end
                    end
                end
                if #combined >= 60 then break end
            end
            if #combined > 0 then
                local resolvedName = itemName
                    or (C_Item and C_Item.GetItemNameByID and select(2, pcall(C_Item.GetItemNameByID, itemID)))
                    or ("#" .. tostring(itemID))
                targetEntry = {
                    id = itemID,
                    kind = "object",
                    names = { enUS = resolvedName, koKR = resolvedName },
                    spawns = combined,
                }
                sourceKind = "gather"
            end
        end
    end

    -- 3. Quest item drops / objects from QuestData
    if not targetEntry and itemID and idx then
        local qd = _G.BayzUIMapFinderQuestData
        if type(qd) == "table" then
            local combined = {}
            local function collectFromIds(idList, bucket)
                if type(idList) ~= "table" or type(bucket) ~= "table" then return end
                for _, srcID in ipairs(idList) do
                    local se = bucket[srcID]
                    if se and (not ns.HasEntrySpawns or ns.HasEntrySpawns(se)) then
                        local spList = se.spawns
                        if type(spList) == "table" then
                            for i = 1, #spList do
                                combined[#combined + 1] = spList[i]
                                if #combined >= 40 then break end
                            end
                        end
                    end
                    if #combined >= 40 then break end
                end
            end
            collectFromIds(qd.itemDrops and qd.itemDrops[itemID], idx.npc)
            collectFromIds(qd.itemObjects and qd.itemObjects[itemID], idx.object)
            if #combined > 0 then
                local resolvedName = itemName
                    or (C_Item and C_Item.GetItemNameByID and select(2, pcall(C_Item.GetItemNameByID, itemID)))
                    or ("#" .. tostring(itemID))
                targetEntry = {
                    id = itemID,
                    kind = "item",
                    names = { enUS = resolvedName, koKR = resolvedName },
                    spawns = combined,
                }
                sourceKind = "drop"
            end
        end
    end

    -- 4. Shared vendor spots (BayzUI_Share vendors / seed)
    if not targetEntry and itemID and idx and idx.npc and ns.Share then
        local combined = {}
        local function scanVendorTable(tbl)
            if type(tbl) ~= "table" then return end
            for k, v in pairs(tbl) do
                if type(k) == "number" and type(v) == "table" then
                    if v[itemID] then
                        local ne = idx.npc[k]
                        if ne and (not ns.HasEntrySpawns or ns.HasEntrySpawns(ne)) and type(ne.spawns) == "table" and ne.spawns[1] then
                            combined[#combined + 1] = ne.spawns[1]
                        end
                    elseif k == itemID then
                        for _, npcID in ipairs(v) do
                            local ne = idx.npc[npcID]
                            if ne and (not ns.HasEntrySpawns or ns.HasEntrySpawns(ne)) and type(ne.spawns) == "table" and ne.spawns[1] then
                                combined[#combined + 1] = ne.spawns[1]
                            end
                        end
                    end
                end
                if #combined >= 30 then break end
            end
        end
        if type(ns.Share.Data) == "function" then
            local okD, sd = pcall(ns.Share.Data)
            if okD and type(sd) == "table" then scanVendorTable(sd.vendors) end
        end
        if #combined == 0 and type(ns.Share.Seed) == "function" then
            local okS, seed = pcall(ns.Share.Seed, "vendors")
            if okS then scanVendorTable(seed) end
        end
        if #combined > 0 then
            local resolvedName = itemName
                or (C_Item and C_Item.GetItemNameByID and select(2, pcall(C_Item.GetItemNameByID, itemID)))
                or ("#" .. tostring(itemID))
            targetEntry = {
                id = itemID,
                kind = "item",
                names = { enUS = resolvedName, koKR = resolvedName },
                spawns = combined,
            }
            sourceKind = "vendor"
        end
    end

    local displayName = itemName
        or (targetEntry and resolveLocalizedEntityName and resolveLocalizedEntityName(targetEntry))
        or (itemID and C_Item and C_Item.GetItemNameByID and select(2, pcall(C_Item.GetItemNameByID, itemID)))
        or (itemID and ("#" .. tostring(itemID)) or "")

    if targetEntry and type(targetEntry.spawns) == "table" and #targetEntry.spawns > 0 then
        local bestIdx = pickBestSpawnIndex(targetEntry.spawns) or 1
        local bestSp = targetEntry.spawns[bestIdx]
        local uiMapID, mx, my = projectWorldSpawnToMap(bestSp, nil)
        ns.selectedEntity = targetEntry
        ns.selectedSpawnIdx = bestIdx

        if WorldMapFrame and not WorldMapFrame:IsShown() and C_Map and C_Map.OpenWorldMap and not ns.IsGamePadUI() and not inCombat() then
            pcall(C_Map.OpenWorldMap, uiMapID)
        end
        if uiMapID then moveWorldMap(uiMapID) end
        if uiMapID and mx and my then
            ns.PlanSmartRoute(uiMapID, mx, my, displayName)
        else
            EntityExplorerPanel.setMapWaypointForSpawn(bestSp, displayName, "BayzUI - Map Finder", true)
        end
        if uiPanel and edit and displayName ~= "" then
            uiPanel:Show()
            edit:SetText(displayName)
        end
        renderActiveEntityMapPins()
        return true, {
            entry = targetEntry,
            spawnIdx = bestIdx,
            mapID = uiMapID,
            x = mx,
            y = my,
            name = displayName,
            sourceKind = sourceKind,
        }
    end

    if uiPanel and edit and displayName ~= "" then
        if WorldMapFrame and not WorldMapFrame:IsShown() and C_Map and C_Map.OpenWorldMap and not ns.IsGamePadUI() and not inCombat() then
            pcall(C_Map.OpenWorldMap)
        end
        uiPanel:Show()
        edit:SetText(displayName)
    end
    if ns.ChatPrint and displayName ~= "" then
        ns.ChatPrint(string.format(L.itemSourceNotFound or "No location data found for item: %s", displayName))
    end
    return false, "not_found"
end

-- ==========================================================================
-- Bulk Coordinate Paste & Route Queue (/bzmf paste)
-- ==========================================================================
local pasteModal
local pasteRoute
local pasteTicker
local pasteZoneCache

local function buildPasteZoneCache()
    if pasteZoneCache then return pasteZoneCache end
    pasteZoneCache = {}
    local function regName(name, mapID)
        if type(name) ~= "string" or name == "" or type(mapID) ~= "number" or mapID <= 0 then return end
        local key = lower(name)
        if key ~= "" and not pasteZoneCache[key] then
            pasteZoneCache[key] = mapID
        end
    end
    if C_Map and C_Map.GetMapChildrenInfo then
        for _, rootID in ipairs({ 946, 947, 1414, 1415 }) do
            local ok, children = pcall(C_Map.GetMapChildrenInfo, rootID, nil, true)
            if ok and type(children) == "table" then
                for _, info in ipairs(children) do
                    if type(info) == "table" and info.mapID and info.name then
                        regName(info.name, info.mapID)
                    end
                end
            end
        end
    end
    if C_Map and C_Map.GetMapInfo and type(ns.ZONE_BOUNDS_BY_ID) == "table" then
        for mapID, b in pairs(ns.ZONE_BOUNDS_BY_ID) do
            if type(mapID) == "number" then
                local ok, info = pcall(C_Map.GetMapInfo, mapID)
                if ok and type(info) == "table" and info.name then
                    regName(info.name, mapID)
                end
                if type(b) == "table" then
                    if type(b.name) == "string" then regName(b.name, mapID) end
                    if type(b.en) == "string" then regName(b.en, mapID) end
                end
            end
        end
    end
    if type(ns.ZONE_NAME_TO_MAP_ID) == "table" then
        for name, mapID in pairs(ns.ZONE_NAME_TO_MAP_ID) do
            regName(name, mapID)
        end
    end
    return pasteZoneCache
end

local function resolvePasteZoneMapID(zoneText)
    if type(zoneText) ~= "string" then return nil end
    local trimmed = zoneText:gsub("^%s+", ""):gsub("%s+$", "")
    if trimmed == "" then return nil end
    local cache = buildPasteZoneCache()
    local key = lower(trimmed)
    if cache[key] then return cache[key] end
    -- a part of a name fits several zones: always the closest name in length, then the lowest map number
    local best, bestGap
    for nameKey, mapID in pairs(cache) do
        if nameKey:find(key, 1, true) or key:find(nameKey, 1, true) then
            local gap = math.abs(#nameKey - #key)
            if not best or gap < bestGap or (gap == bestGap and mapID < best) then best, bestGap = mapID, gap end
        end
    end
    return best
end

local function currentFallbackMapID()
    if WorldMapFrame and WorldMapFrame.IsShown and WorldMapFrame:IsShown() and WorldMapFrame.GetMapID then
        local ok, id = pcall(WorldMapFrame.GetMapID, WorldMapFrame)
        if ok and type(id) == "number" and id > 0 then
            if not (C_Map and C_Map.CanSetUserWaypointOnMap) or select(2, pcall(C_Map.CanSetUserWaypointOnMap, id)) ~= false then
                return id
            end
        end
    end
    if C_Map and C_Map.GetBestMapForUnit then
        local ok, id = pcall(C_Map.GetBestMapForUnit, "player")
        if ok and type(id) == "number" and id > 0 then return id end
    end
    return nil
end

function ns.ParseCoordinateLines(text, defaultMapID)
    local out = {}
    if type(text) ~= "string" or text == "" then return out end
    local fallbackID = (type(defaultMapID) == "number" and defaultMapID > 0) and defaultMapID or currentFallbackMapID()
    local stopIndex = 0
    for rawLine in text:gmatch("[^\r\n]+") do
        local line = rawLine:gsub("^%s+", ""):gsub("%s+$", "")
        if line ~= "" and line:sub(1, 1) ~= "#" and line:sub(1, 2) ~= "--" then
            local body = line:gsub("^/[%a]+%s+", "")
            local explicitMapID
            local hashID, afterHash = body:match("^#(%d+)%s+(.+)$")
            if hashID then
                explicitMapID = tonumber(hashID)
                body = afterHash
            end
            local xStart, yEnd, xStr, yStr = body:find("(%d+%.?%d*)%s*[,%s]+%s*(%d+%.?%d*)")
            if xStart then
                local xPct = tonumber(xStr)
                local yPct = tonumber(yStr)
                if xPct and yPct and xPct >= 0 and xPct <= 100 and yPct >= 0 and yPct <= 100 then
                    -- "(42.5, 60.1)" and "[42.5, 60.1]": the brackets belong to the numbers, not to a name
                    local before, after = body:sub(1, xStart - 1), body:sub(yEnd + 1)
                    if before:find("[%(%[]%s*$") and after:find("^%s*[%)%]]") then
                        before, after = before:gsub("[%(%[]%s*$", ""), after:gsub("^%s*[%)%]]", "")
                    end
                    local prefix = before:gsub("^%s+", ""):gsub("[%s,:;%-]+$", "")
                    local suffix = after:gsub("^[%s,:;%-]+", ""):gsub("%s+$", "")
                    local mapID = explicitMapID
                    local zoneName
                    if not mapID and prefix ~= "" then
                        local resolved = resolvePasteZoneMapID(prefix)
                        if resolved then
                            mapID = resolved
                            zoneName = prefix
                        end
                    end
                    mapID = mapID or fallbackID
                    stopIndex = stopIndex + 1
                    local labelText = suffix
                    if labelText == "" then
                        if not zoneName and prefix ~= "" then
                            labelText = prefix
                        elseif zoneName then
                            labelText = zoneName
                        else
                            labelText = string.format(L.pasteDefaultStopFmt or "Waypoint #%d", stopIndex)
                        end
                    end
                    if not zoneName and mapID and C_Map and C_Map.GetMapInfo then
                        local okI, info = pcall(C_Map.GetMapInfo, mapID)
                        if okI and type(info) == "table" and type(info.name) == "string" then
                            zoneName = info.name
                        end
                    end
                    out[#out + 1] = {
                        mapID = mapID,
                        x = xPct / 100,
                        y = yPct / 100,
                        xPct = xPct,
                        yPct = yPct,
                        zone = zoneName,
                        label = labelText,
                    }
                end
            end
        end
    end
    return out
end

local function syncPasteModalStatus()
    if not (pasteModal and pasteModal.status) then return end
    if pasteRoute and pasteRoute.list and pasteRoute.list[pasteRoute.index] then
        local stop = pasteRoute.list[pasteRoute.index]
        pasteModal.status:SetText(string.format(
            L.pasteActiveFmt or "Active [%d/%d]: %s (%.1f, %.1f)",
            pasteRoute.index, #pasteRoute.list, stop.label or "", stop.xPct or 0, stop.yPct or 0))
        pasteModal.status:SetTextColor(0.337, 0.784, 0.588)
        if pasteModal.nextBtn then pasteModal.nextBtn:SetEnabled(true) end
        if pasteModal.clearBtn then pasteModal.clearBtn:SetEnabled(true) end
    else
        pasteModal.status:SetText(L.pasteIdle or "Paste coordinates above and click Start Route.")
        pasteModal.status:SetTextColor(unpack(Theme.muted))
        if pasteModal.nextBtn then pasteModal.nextBtn:SetEnabled(false) end
        if pasteModal.clearBtn then pasteModal.clearBtn:SetEnabled(false) end
    end
end

local function stopPasteTicker()
    if pasteTicker then
        pasteTicker:SetScript("OnUpdate", nil)
        pasteTicker:Hide()
    end
end

local function activatePasteStop(idx, announce)
    if not (pasteRoute and pasteRoute.list) then return false end
    local stop = pasteRoute.list[idx]
    if not stop then return false end
    pasteRoute.index = idx
    local total = #pasteRoute.list
    local fullLabel = string.format("[%d/%d] %s", idx, total, stop.label or "")
    if stop.mapID then
        ns.PlanSmartRoute(stop.mapID, stop.x, stop.y, fullLabel, { silent = true, source = "BayzUI - Map Finder" })
    elseif ns.SetWaypointArrowLabel then
        ns.SetWaypointArrowLabel(fullLabel, "BayzUI - Map Finder")
    end
    local arrow = _G.BayzUI_WaypointArrow
    if type(arrow) == "table" and type(arrow.Refresh) == "function" then
        pcall(arrow.Refresh)
    end
    syncPasteModalStatus()
    if announce and ns.ChatPrint then
        ns.ChatPrint(string.format(
            L.pasteStartedFmt or "Route queued (%d stops). Active: [%d/%d] %s (%.1f, %.1f)",
            total, idx, total, stop.label or "", stop.xPct or 0, stop.yPct or 0))
    end
    return true
end

local function ensurePasteTicker()
    if pasteTicker then return pasteTicker end
    local f = CreateFrame("Frame")
    f:Hide()
    pasteTicker = f
    return f
end

local function startPasteTicker()
    local f = ensurePasteTicker()
    local acc = 0
    f:Show()
    f:SetScript("OnUpdate", function(_, elapsed)
        acc = acc + (elapsed or 0)
        if acc < 0.4 then return end
        acc = 0
        if not (pasteRoute and pasteRoute.list) then
            stopPasteTicker()
            return
        end
        local stop = pasteRoute.list[pasteRoute.index]
        if not (stop and stop.mapID and C_Map and C_Map.GetPlayerMapPosition) then return end
        local okPos, pos = pcall(C_Map.GetPlayerMapPosition, stop.mapID, "player")
        if not (okPos and pos and pos.GetXY) then return end
        local px, py = pos:GetXY()
        if issecretvalue and (issecretvalue(px) or issecretvalue(py)) then return end
        if type(px) ~= "number" or type(py) ~= "number" or (px == 0 and py == 0) then return end

        local arrived = false
        if C_Map.GetWorldPosFromMapPos and CreateVector2D then
            local ok1, c1, w1 = pcall(C_Map.GetWorldPosFromMapPos, stop.mapID, CreateVector2D(px, py))
            local ok2, c2, w2 = pcall(C_Map.GetWorldPosFromMapPos, stop.mapID, CreateVector2D(stop.x, stop.y))
            if ok1 and ok2 and c1 and c1 == c2 and w1 and w2 then
                local wx1, wy1 = w1:GetXY()
                local wx2, wy2 = w2:GetXY()
                if not (issecretvalue and (issecretvalue(wx1) or issecretvalue(wy1) or issecretvalue(wx2) or issecretvalue(wy2)))
                    and type(wx1) == "number" and type(wy1) == "number" and type(wx2) == "number" and type(wy2) == "number" then
                    local dx, dy = wx1 - wx2, wy1 - wy2
                    arrived = (dx * dx + dy * dy) <= (28 * 28)
                end
            end
        end
        if not arrived then
            local dx, dy = px - stop.x, py - stop.y
            arrived = (dx * dx + dy * dy) <= (0.015 * 0.015)
        end
        if arrived then
            ns.AdvancePasteRoute()
        end
    end)
end

function ns.GetActivePasteRoute()
    return pasteRoute
end

function ns.ClearPasteRoute(silent)
    local had = pasteRoute ~= nil
    pasteRoute = nil
    stopPasteTicker()
    if had and not silent then
        EntityExplorerPanel.removeActiveUserWaypoint()
        if ns.ChatPrint then
            ns.ChatPrint(L.pasteCleared or "Coordinate route queue cleared.")
        end
    end
    syncPasteModalStatus()
    return had
end

function ns.AdvancePasteRoute()
    if not (pasteRoute and pasteRoute.list) then return false end
    local nextIdx = (pasteRoute.index or 0) + 1
    if nextIdx > #pasteRoute.list then
        pasteRoute = nil
        stopPasteTicker()
        EntityExplorerPanel.removeActiveUserWaypoint()
        if ns.ChatPrint then
            ns.ChatPrint(L.pasteDone or "All queued waypoints completed!")
        end
        syncPasteModalStatus()
        return false
    end
    activatePasteStop(nextIdx, false)
    local stop = pasteRoute.list[nextIdx]
    if stop and ns.ChatPrint then
        ns.ChatPrint(string.format("[%d/%d] %s (%.1f, %.1f)", nextIdx, #pasteRoute.list, stop.label or "", stop.xPct or 0, stop.yPct or 0))
    end
    return true
end

function ns.StartPasteRoute(waypoints)
    if type(waypoints) ~= "table" or #waypoints == 0 then return false end
    pasteRoute = { list = waypoints, index = 1 }
    activatePasteStop(1, true)
    startPasteTicker()
    return true
end

function ns.RefreshPasteModalTexts()
    if not pasteModal then return end
    if pasteModal.title then pasteModal.title:SetText(L.pasteTitle or "Coordinate Paste & Route Queue") end
    if pasteModal.hint then pasteModal.hint:SetText(L.pasteHint or "") end
    if pasteModal.placeholder then pasteModal.placeholder:SetText(L.pastePlaceholder or "") end
    if pasteModal.startBtn and pasteModal.startBtn.label then pasteModal.startBtn.label:SetText(L.pasteStart or "Start Route") end
    if pasteModal.nextBtn and pasteModal.nextBtn.label then pasteModal.nextBtn.label:SetText(L.pasteNext or "Next") end
    if pasteModal.clearBtn and pasteModal.clearBtn.label then pasteModal.clearBtn.label:SetText(L.pasteClear or "Clear") end
    syncPasteModalStatus()
end

local function makePasteActionButton(parent, w, h, tone, onClick)
    local btn = CreateFrame("Button", nil, parent, BackdropTemplateMixin and "BackdropTemplate" or nil)
    btn:SetSize(w, h)
    btn.label = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    btn.label:SetPoint("CENTER", 0, 0)
    btn.label:SetTextColor(1, 1, 1)
    if btn.SetBackdrop then
        ns.UIKit:ApplyBackdrop(btn)
        btn:SetBackdropColor(unpack(Theme.bgSub))
        btn:SetBackdropBorderColor(unpack(Theme.border))
    end
    if ns.Skin and ns.Skin.Button then ns.Skin.Button(btn, tone) end
    btn:SetScript("OnClick", onClick)
    return btn
end

local function ensurePasteModal()
    if pasteModal then return pasteModal end
    local f = CreateFrame("Frame", "BayzUIMapFinderPasteModal", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
    f:SetSize(430, 286)
    f:SetPoint("CENTER", UIParent, "CENTER", 0, 40)
    f:SetFrameStrata("DIALOG")
    f:SetFrameLevel(220)
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    f:SetMovable(true)
    if f.SetBackdrop then
        ns.UIKit:ApplyBackdrop(f, 1, 1)
        f:SetBackdropColor(unpack(Theme.bg))
        f:SetBackdropBorderColor(unpack(Theme.accent))
    end
    if ns.Skin and ns.Skin.Window then ns.Skin.Window(f) end
    if type(UISpecialFrames) == "table" then
        local listed = false
        for i = 1, #UISpecialFrames do
            if UISpecialFrames[i] == "BayzUIMapFinderPasteModal" then listed = true; break end
        end
        if not listed then UISpecialFrames[#UISpecialFrames + 1] = "BayzUIMapFinderPasteModal" end
    end

    local headerBand = f:CreateTexture(nil, "BACKGROUND")
    headerBand:SetPoint("TOPLEFT", f, "TOPLEFT", 1, -1)
    headerBand:SetPoint("TOPRIGHT", f, "TOPRIGHT", -1, -1)
    headerBand:SetHeight(32)
    headerBand:SetColorTexture(0.090, 0.129, 0.165, 0.98)

    local headerLine = f:CreateTexture(nil, "BORDER")
    headerLine:SetPoint("TOPLEFT", f, "TOPLEFT", 1, -33)
    headerLine:SetPoint("TOPRIGHT", f, "TOPRIGHT", -1, -33)
    headerLine:SetHeight(2)
    headerLine:SetColorTexture(Theme.accent[1], Theme.accent[2], Theme.accent[3], 0.90)

    local dragBar = CreateFrame("Frame", nil, f)
    dragBar:SetPoint("TOPLEFT", f, "TOPLEFT", 1, -1)
    dragBar:SetPoint("TOPRIGHT", f, "TOPRIGHT", -32, -1)
    dragBar:SetHeight(32)
    dragBar:EnableMouse(true)
    dragBar:RegisterForDrag("LeftButton")
    dragBar:SetScript("OnDragStart", function() f:StartMoving() end)
    dragBar:SetScript("OnDragStop", function() f:StopMovingOrSizing() end)

    f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    f.title:SetPoint("TOPLEFT", 14, -10)
    f.title:SetPoint("RIGHT", f, "TOPRIGHT", -36, -10)
    f.title:SetJustifyH("LEFT")
    f.title:SetTextColor(unpack(Theme.accent))
    if ns.Skin and ns.Skin.Header then ns.Skin.Header(f, headerLine, headerBand) end

    local look = rawget(_G, "BayzUILook")
    local closeBtn = CreateFrame("Button", nil, f, BackdropTemplateMixin and "BackdropTemplate" or nil)
    closeBtn:SetSize(22, 22)
    closeBtn:SetPoint("TOPRIGHT", -6, -6)
    closeBtn.label = closeBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    closeBtn.label:SetPoint("CENTER", 0, 0)
    closeBtn.label:SetText("X")
    closeBtn.label:SetTextColor(1, 1, 1)
    if closeBtn.SetBackdrop then
        ns.UIKit:ApplyBackdrop(closeBtn)
        closeBtn:SetBackdropColor(0.227, 0.110, 0.118, 0.96)
        closeBtn:SetBackdropBorderColor(0.878, 0.388, 0.361, 1.0)
    end
    if ns.Skin and ns.Skin.Button then ns.Skin.Button(closeBtn, "red") end
    if look and look.ControlIcon then look.ControlIcon(closeBtn, "close", 12, closeBtn.label, true) end
    closeBtn:HookScript("OnEnter", function(self)
        if not self.__bzSkinFace and self.SetBackdropBorderColor then self:SetBackdropBorderColor(1, 0.55, 0.55, 1) end
    end)
    closeBtn:HookScript("OnLeave", function(self)
        if not self.__bzSkinFace and self.SetBackdropBorderColor then self:SetBackdropBorderColor(0.878, 0.388, 0.361, 1.0) end
    end)
    closeBtn:SetScript("OnClick", function() f:Hide() end)
    f.closeBtn = closeBtn

    f.hint = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.hint:SetPoint("TOPLEFT", 14, -42)
    f.hint:SetPoint("TOPRIGHT", -14, -42)
    f.hint:SetJustifyH("LEFT")
    f.hint:SetWordWrap(true)
    f.hint:SetTextColor(unpack(Theme.muted))

    local box = CreateFrame("Frame", nil, f, BackdropTemplateMixin and "BackdropTemplate" or nil)
    box:SetPoint("TOPLEFT", 14, -68)
    box:SetPoint("TOPRIGHT", -14, -68)
    box:SetHeight(144)
    if box.SetBackdrop then
        ns.UIKit:ApplyBackdrop(box, 1, 1)
        box:SetBackdropColor(0.047, 0.067, 0.086, 0.96)
        box:SetBackdropBorderColor(unpack(Theme.border))
    end
    if ns.Skin and ns.Skin.Input then ns.Skin.Input(box) end

    local scroll = CreateFrame("ScrollFrame", nil, box)
    scroll:SetPoint("TOPLEFT", 4, -4)
    scroll:SetPoint("BOTTOMRIGHT", -14, 4)
    scroll:EnableMouseWheel(true)
    scroll:SetScript("OnMouseWheel", function(self, delta)
        local range = self:GetVerticalScrollRange() or 0
        local cur = self:GetVerticalScroll() or 0
        self:SetVerticalScroll(math.max(0, math.min(range, cur - delta * 32)))
    end)
    if ns.GamePad and ns.GamePad.AttachScrollFrameBar then
        f.scrollBar = ns.GamePad.AttachScrollFrameBar(scroll, {
            parent = box, anchor = box, rightOffset = -2, topOffset = -3, bottomOffset = 3,
            color = Theme.accent,
        })
    end

    local eb = CreateFrame("EditBox", nil, scroll)
    eb:SetWidth(380)
    eb:SetHeight(136)
    eb:SetMultiLine(true)
    eb:SetFontObject(ChatFontNormal or "GameFontHighlightSmall")
    eb:SetTextColor(unpack(Theme.text))
    eb:SetTextInsets(4, 4, 2, 2)
    eb:SetAutoFocus(false)
    eb:SetMaxLetters(0)
    scroll:SetScrollChild(eb)
    f.editBox = eb

    local ph = box:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    ph:SetPoint("TOPLEFT", box, "TOPLEFT", 10, -8)
    ph:SetPoint("RIGHT", box, "RIGHT", -16, 0)
    ph:SetJustifyH("LEFT")
    ph:SetWordWrap(true)
    f.placeholder = ph

    local function syncPlaceholder()
        ph:SetShown((eb:GetText() or "") == "" and not eb:HasFocus())
    end
    eb:SetScript("OnTextChanged", syncPlaceholder)
    eb:SetScript("OnEditFocusGained", syncPlaceholder)
    eb:SetScript("OnEditFocusLost", syncPlaceholder)
    eb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    box:EnableMouse(true)
    box:SetScript("OnMouseDown", function() eb:SetFocus() end)

    f.status = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.status:SetPoint("TOPLEFT", box, "BOTTOMLEFT", 2, -8)
    f.status:SetPoint("TOPRIGHT", box, "BOTTOMRIGHT", -2, -8)
    f.status:SetJustifyH("LEFT")
    if f.status.SetWordWrap then f.status:SetWordWrap(false) end

    f.startBtn = makePasteActionButton(f, 134, 24, "green", function()
        local waypoints = ns.ParseCoordinateLines(eb:GetText() or "")
        if #waypoints == 0 then
            f.status:SetText(L.pasteNoneFound or "No valid coordinates found.")
            f.status:SetTextColor(unpack(Theme.warn))
            return
        end
        ns.StartPasteRoute(waypoints)
    end)
    f.startBtn:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 14, 14)

    f.nextBtn = makePasteActionButton(f, 116, 24, "blue", function()
        ns.AdvancePasteRoute()
    end)
    f.nextBtn:SetPoint("LEFT", f.startBtn, "RIGHT", 8, 0)

    f.clearBtn = makePasteActionButton(f, 116, 24, "red", function()
        ns.ClearPasteRoute(false)
    end)
    f.clearBtn:SetPoint("LEFT", f.nextBtn, "RIGHT", 8, 0)

    f:Hide()
    pasteModal = f
    ns.RefreshPasteModalTexts()
    return f
end

function ns.OpenPasteRouteModal(prefillText)
    local f = ensurePasteModal()
    ns.RefreshPasteModalTexts()
    if type(prefillText) == "string" and prefillText ~= "" then
        f.editBox:SetText(prefillText)
    end
    f:Show()
    if f.Raise then f:Raise() end
    if f.editBox and f.editBox.SetFocus then pcall(f.editBox.SetFocus, f.editBox) end
    return f
end

ns.ApplyWaypointForSpawn = EntityExplorerPanel.setMapWaypointForSpawn
ns.ClearUserWaypointPin = EntityExplorerPanel.removeActiveUserWaypoint
ns.ClearMapPins = EntityExplorerPanel.hideAllWorldMapPins
ns.RefreshMapPins = renderActiveEntityMapPins
ns.PositionPanel = EntityExplorerPanel.positionPanel
ns.RefreshUITexts = EntityExplorerPanel.syncUITexts
ns.RunSearch = EntityExplorerPanel.restartAsyncEntitySearch
ns.SelectEntityOnMap = EntityExplorerPanel.handleSearchResultSelection
ns.PointAtSpawn = EntityExplorerPanel.pointAtSpawn
ns.ClearPointedSpawn = EntityExplorerPanel.clearPointedSpawn
ns.HasPointedSpawn = EntityExplorerPanel.hasPointedSpawn
