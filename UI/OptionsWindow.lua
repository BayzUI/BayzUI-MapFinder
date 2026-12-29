local _, ns = ...
local ipairs, pcall, rawget, tonumber, tostring, type =
    ipairs, pcall, rawget, tonumber, tostring, type
local floor = math.floor

local SettingsDialog = ns.SettingsDialog or {}
ns.SettingsDialog = SettingsDialog

local Theme = ns.Theme
local L = ns.L
local LANG_OPTIONS = ns.LANG_OPTIONS
local OPTION_TIPS_KO = ns.OPTION_TIPS_KO
local OPTION_TIPS_EN = ns.OPTION_TIPS_EN
local determineLocale = ns.SynchronizeActiveLocale
local syncMapExplorations = ns.RefreshMapExplorations
local refreshMapCoordsVisibility = ns.UpdateMapCoordsVisibility
local commitMapFade = ns.ApplyMapFade
local commitMapBackdrop = ns.ApplyMapBackdrop
local renderWorldTransitMarkers = ns.RefreshTransitPins

local ICON = "Interface\\AddOns\\BayzUI-MapFinder\\Media\\Icon"
local settingsWin, optionsCanvas

local function tr(ko, en)
    return ns.activeLocale == "koKR" and ko or en
end

function SettingsDialog.openDonateDialog()
    local lib = rawget(_G, "BayzUISettings")
    if type(lib) == "table" and type(lib.OpenDonate) == "function" then
        lib.OpenDonate({
            url = ns.DONATE_URL,
            icon = ICON,
            text = tr,
        })
    end
end

local function tipOf(dbKey)
    return function()
        local hasKo = (ns.activeLocale == "koKR")
        local otherTips = ns.OPTION_TIPS_OTHER and ns.OPTION_TIPS_OTHER[ns.activeLocale]
        return (hasKo and OPTION_TIPS_KO and OPTION_TIPS_KO[dbKey])
            or (otherTips and otherTips[dbKey])
            or (OPTION_TIPS_EN and OPTION_TIPS_EN[dbKey])
            or nil
    end
end

local function gatherKindOn(key)
    local v = ns.DB and ns.DB[key]
    if v == nil then return not (ns.DB and ns.DB.gatherPins == false) end
    return v ~= false
end

local function arrowSettings()
    local share = _G.BayzUI_Share
    if type(share) == "table" and type(share.ArrowOn) == "function" and type(share.MapArrowOn) == "function" then
        return share
    end
    return nil
end

local function currentBackdropPercent()
    local stored = ns.DB and ns.DB.mapBackdropAlpha
    if type(stored) == "number" then
        return floor(stored * 100 + 0.5)
    end
    local tex = ns.GetMapBackdropTexture and ns.GetMapBackdropTexture()
    local current = tex and type(tex.GetAlpha) == "function" and tex:GetAlpha() or nil
    if type(current) ~= "number" or (issecretvalue and issecretvalue(current)) then current = 1 end
    return floor(current * 20 + 0.5) * 5
end

local function liveStatusSummary()
    local parts1, parts2 = {}, {}
    local pinLabel = tr("핀: 없음", "Pin: none")
    if ns.selectedEntity then
        local okN, nm = pcall(ns.GetLocalizedEntityName, ns.selectedEntity)
        local short = (okN and type(nm) == "string" and nm ~= "") and nm or tr("선택됨", "Selected")
        pinLabel = tr("핀: ", "Pin: ") .. short
    elseif C_Map and C_Map.HasUserWaypoint and select(2, pcall(C_Map.HasUserWaypoint)) == true then
        local okP, pt = pcall(C_Map.GetUserWaypoint)
        if okP and type(pt) == "table" and pt.position and pt.position.GetXY then
            local okXY, x, y = pcall(pt.position.GetXY, pt.position)
            if okXY and type(x) == "number" and type(y) == "number" then
                pinLabel = string.format("%s %.1f, %.1f", tr("핀:", "Pin:"), x * 100, y * 100)
            end
        end
    end
    parts1[#parts1 + 1] = "|cffeeeff2" .. pinLabel .. "|r"
    if C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition then
        local okM, mapID = pcall(C_Map.GetBestMapForUnit, "player")
        if okM and type(mapID) == "number" and not (issecretvalue and issecretvalue(mapID)) then
            local okPos, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
            if okPos and pos and pos.GetXY then
                local okXY, px, py = pcall(pos.GetXY, pos)
                if okXY and type(px) == "number" and type(py) == "number" and not (issecretvalue and issecretvalue(px)) then
                    local okI, info = C_Map.GetMapInfo and pcall(C_Map.GetMapInfo, mapID)
                    local zName = (okI and type(info) == "table" and info.name) or ("#" .. mapID)
                    parts1[#parts1 + 1] = string.format("%s %.1f, %.1f", zName, px * 100, py * 100)
                end
            end
        end
    end
    local totalTypes = #(ns.SERVICE_NPC_TYPES or {})
    local disabled = (ns.DB and type(ns.DB.serviceNpcTypes) == "table") and ns.DB.serviceNpcTypes or {}
    local enabledCount = 0
    for _, t in ipairs(ns.SERVICE_NPC_TYPES or {}) do
        if disabled[t.key] ~= false then enabledCount = enabledCount + 1 end
    end
    if totalTypes > 0 then
        parts2[#parts2 + 1] = string.format(tr("NPC %d/%d", "NPCs %d/%d"), enabledCount, totalTypes)
    end
    local layer = ns.RareAlertNotifier and ns.RareAlertNotifier.GetCurrentLayer and ns.RareAlertNotifier.GetCurrentLayer()
    parts2[#parts2 + 1] = layer and (tr("위상 #", "Layer #") .. tostring(layer)) or tr("위상 -", "Layer -")
    local questOwned = ns.IsQuestAddonActive and ns.IsQuestAddonActive()
    parts2[#parts2 + 1] = questOwned and tr("퀘스트: 연동됨", "Quest: Handoff") or tr("퀘스트: 자체", "Quest: Built-in")
    return table.concat(parts1, "  ·  ") .. "\n" .. table.concat(parts2, "  ·  ")
end

local ensureWindow
local panelProxy = {
    autoCheck = {
        SetChecked = function()
            if settingsWin then settingsWin:Refresh() end
        end,
    },
    IsShown = function()
        return settingsWin ~= nil and settingsWin:IsOpen()
    end,
    Show = function()
        local w = ensureWindow()
        if w then w:Open() end
    end,
    Hide = function()
        if settingsWin then settingsWin:Close() end
    end,
    SetShown = function(self, on)
        if on then self:Show() else self:Hide() end
    end,
    Raise = function()
        local f = settingsWin and settingsWin:Frame()
        if f and f.Raise then f:Raise() end
    end,
    RefreshTexts = function()
        if settingsWin then settingsWin:Refresh() end
        if optionsCanvas and optionsCanvas.RefreshTexts then optionsCanvas:RefreshTexts() end
    end,
}

ensureWindow = function()
    if settingsWin then return settingsWin end
    local lib = rawget(_G, "BayzUISettings")
    if type(lib) ~= "table" or type(lib.New) ~= "function" then return nil end

    local langOptions = function()
        local out = {}
        for i, entry in ipairs(LANG_OPTIONS or {}) do
            out[i] = {
                value = entry.code,
                text = entry.code == "auto" and (L.langAuto or "Auto") or entry.label,
            }
        end
        return out
    end

    local function toggleRow(dbKey, labelFn, defaultOn, after, extra)
        local row = {
            kind = "toggle",
            key = dbKey,
            text = labelFn,
            tip = tipOf(dbKey),
            get = function()
                local v = ns.DB and ns.DB[dbKey]
                if v == nil then return defaultOn and true or false end
                return v and true or false
            end,
            set = function(on)
                if not ns.DB then return end
                ns.DB[dbKey] = on and true or false
                if after then after(ns.DB[dbKey]) end
            end,
        }
        if type(extra) == "table" then
            for k, v in pairs(extra) do row[k] = v end
        end
        return row
    end

    local function redrawGatherSpots()
        if ns.RefreshServiceNpcPins then ns.RefreshServiceNpcPins() end
        if ns.GatherPins and ns.GatherPins.updateMinimap then pcall(ns.GatherPins.updateMinimap) end
    end

    settingsWin = lib.New({
        name = "BayzUIMapFinderSettings",
        title = "BayzUI - Map Finder",
        subtitle = function() return L.subtitle end,
        icon = ICON,
        accent = Theme.accent,
        text = tr,
        place = function()
            local pos = ns.DB and ns.DB.settingsPos
            if type(pos) == "table" then
                if type(pos[1]) == "string" then return pos end
                if type(pos.point) == "string" then
                    return { pos.point, pos.relPoint or pos.point, tonumber(pos.x) or 0, tonumber(pos.y) or 0 }
                end
            end
            return nil
        end,
        onMove = function(p, rp, x, y)
            if ns.DB then ns.DB.settingsPos = { point = p, relPoint = rp, x = x, y = y } end
        end,
        tabs = {
            {
                key = "map",
                text = { "지도·탐험", "Map & Exploration" },
                sections = {
                    {
                        column = 1,
                        text = function() return L.settings end,
                        rows = {
                            { kind = "note", key = "liveSummary", lines = 2,
                                text = liveStatusSummary },
                            { kind = "action", key = "clearPins", tone = "steel",
                                text = function() return L.clearPins or tr("지도 핀 초기화", "Clear Map Pins") end,
                                run = function()
                                    if ns.ClearPointedSpawn then
                                        ns.ClearPointedSpawn()
                                    elseif C_Map and C_Map.ClearUserWaypoint then
                                        pcall(C_Map.ClearUserWaypoint)
                                    end
                                end },
                            { kind = "choice", key = "lang", list = true,
                                text = function() return L.language end,
                                options = langOptions,
                                get = function() return (ns.DB and ns.DB.lang) or "auto" end,
                                set = function(code)
                                    ns.DB.lang = code
                                    determineLocale()
                                    if ns.RefreshUITexts then ns.RefreshUITexts() end
                                    panelProxy:RefreshTexts()
                                end },
                            toggleRow("autoAlign", function() return L.autoAlign end, true, function()
                                if _G.BayzUIWorldMapDock then _G.BayzUIWorldMapDock:Layout() end
                                if ns.PositionPanel then ns.PositionPanel() end
                            end),
                            toggleRow("autoWaypoint", function() return L.autoWaypoint end, true, function(enabled)
                                if not enabled then
                                    if ns.ClearUserWaypointPin then ns.ClearUserWaypointPin() end
                                elseif ns.selectedEntity and ns.selectedEntity.spawns and ns.selectedEntity.spawns[ns.selectedSpawnIdx or 1] then
                                    if ns.ApplyWaypointForSpawn then ns.ApplyWaypointForSpawn(ns.selectedEntity.spawns[ns.selectedSpawnIdx or 1]) end
                                end
                            end),
                            toggleRow("revealMap", function() return L.revealMap end, true, function() syncMapExplorations() end),
                            toggleRow("revealTint", function() return L.revealTint end, true, function() syncMapExplorations() end),
                            toggleRow("showCoords", function() return L.showCoords end, true, function() refreshMapCoordsVisibility() end),
                            toggleRow("showZoneLevels", function() return L.showZoneLevels end, true, function()
                                if ns.RefreshZoneLevelLabel then ns.RefreshZoneLevelLabel() end
                            end),
                            toggleRow("noMapFade", function() return L.noMapFade end, true, function() commitMapFade() end),
                        },
                    },
                    {
                        column = 2,
                        text = { "배경·이동·화살표·지원", "Backdrop, Transit & Support" },
                        rows = {
                            { kind = "number", key = "mapBackdropAlpha",
                                text = function() return L.mapBackdrop end,
                                tip = tipOf("mapBackdrop"),
                                min = 0, max = 100, step = 5, bigStep = 10,
                                get = currentBackdropPercent,
                                format = function(v)
                                    if type(ns.DB and ns.DB.mapBackdropAlpha) ~= "number" then
                                        return L.mapBackdropDefault or "Default"
                                    end
                                    return tostring(v) .. "%"
                                end,
                                set = function(v)
                                    if not ns.DB then return end
                                    ns.DB.mapBackdropAlpha = v / 100
                                    if commitMapBackdrop then commitMapBackdrop() end
                                end },
                            { kind = "action", key = "mapBackdropDefault",
                                text = function() return (L.mapBackdrop or "Map backdrop") .. " · " .. (L.mapBackdropDefault or "Default") end,
                                run = function()
                                    if not ns.DB then return end
                                    ns.DB.mapBackdropAlpha = nil
                                    if commitMapBackdrop then commitMapBackdrop() end
                                end },
                            toggleRow("showTransit", function() return L.showTransit end, true, function()
                                renderWorldTransitMarkers()
                                local liveT = rawget(_G, "BayzUI_LiveTransit")
                                if type(liveT) == "table" and type(liveT.RenderPins) == "function" then
                                    pcall(liveT.RenderPins)
                                end
                            end),
                            toggleRow("showRoadRoute", function() return tr("오프라인 도로 경로선 표시", "Show offline road route") end, true, function()
                                if ns.PetsAndRouting and ns.PetsAndRouting.RenderOverlays then pcall(ns.PetsAndRouting.RenderOverlays) end
                            end),
                            toggleRow("corpseArrow", function() return tr("사망 시 시체 화살표 자동 안내", "Auto corpse waypoint arrow on death") end, true),
                            toggleRow("rareAlert", function() return L.rareAlert end, true),
                            toggleRow("rareAlertSound", function() return L.rareAlertSound end, true),
                            toggleRow("sharedRareAlert", function() return tr("같은 지역·위상 실시간 희귀 공유 알림", "Live same-zone/layer shared rare alerts") end, true),
                            toggleRow("libraryBooks", function() return L.libraryBooks end, true, function()
                                if ns.LibraryBookFinder then pcall(ns.LibraryBookFinder.Refresh) end
                            end),
                            toggleRow("campfireRadar", function() return L.campfireRadar or tr("야영(모닥불) 실시간 공유 레이더", "Live shared campfire radar") end, true, function()
                                if ns.CampfireRadar and ns.CampfireRadar.RenderPins then pcall(ns.CampfireRadar.RenderPins) end
                            end),
                            { kind = "toggle", key = "arrowWindow",
                                hidden = function() return arrowSettings() == nil end,
                                text = function() return L.arrowWindow end,
                                tip = tipOf("arrowWindow"),
                                get = function()
                                    local a = arrowSettings()
                                    return a ~= nil and a.ArrowOn() == true
                                end,
                                set = function(on)
                                    local a = arrowSettings()
                                    if a and type(a.SetArrow) == "function" then pcall(a.SetArrow, on and true or false) end
                                end },
                            { kind = "toggle", key = "mapArrows",
                                hidden = function() return arrowSettings() == nil end,
                                text = function() return L.mapArrows end,
                                tip = tipOf("mapArrows"),
                                get = function()
                                    local a = arrowSettings()
                                    return a ~= nil and a.MapArrowOn() == true
                                end,
                                set = function(on)
                                    local a = arrowSettings()
                                    if a and type(a.SetMapArrow) == "function" then pcall(a.SetMapArrow, on and true or false) end
                                end },
                            { kind = "action", key = "resetPos", tone = "steel",
                                text = function() return L.resetPos end,
                                run = function(w)
                                    ns.DB.autoAlign = true
                                    ns.DB.buttonPos = { x = 0.04, y = 0.12 }
                                    ns.DB.settingsPos = nil
                                    if _G.BayzUIWorldMapDock then _G.BayzUIWorldMapDock:Layout() end
                                    if ns.PositionPanel then ns.PositionPanel() end
                                    if w then w:ResetPlace() end
                                end },
                            { kind = "donate", key = "donate", run = function() SettingsDialog.openDonateDialog() end },
                        },
                    },
                },
            },
            {
                key = "pins",
                text = { "표시·채집·편의 NPC", "Pins, Gathering & NPCs" },
                sections = {
                    {
                        column = 1,
                        text = { "퀘스트·채집·NPC 표시", "Quests, Gathering & NPCs" },
                        rows = {
                            { kind = "note", key = "questManaged", lines = 1,
                                hidden = function() return not (ns.IsQuestAddonActive and ns.IsQuestAddonActive()) end,
                                text = function() return L.questManagedByQuest or "" end },
                            toggleRow("questLogPins", function() return L.questLogPins end, true, function()
                                if ns.RefreshQuestLogPins then ns.RefreshQuestLogPins() end
                            end, { hidden = function() return ns.IsQuestAddonActive and ns.IsQuestAddonActive() end }),
                            toggleRow("questLogPinsAll", function() return L.questLogPinsAll end, false, function()
                                if ns.RefreshQuestLogPins then ns.RefreshQuestLogPins() end
                            end, { hidden = function() return ns.IsQuestAddonActive and ns.IsQuestAddonActive() end }),
                            toggleRow("questObjectivePins", function() return L.questObjectivePins end, true, function()
                                if ns.RefreshQuestObjectivePins then ns.RefreshQuestObjectivePins() end
                            end, { hidden = function() return ns.IsQuestAddonActive and ns.IsQuestAddonActive() end }),
                            toggleRow("serviceNpcPins", function() return L.serviceNpcPins end, true, function()
                                if ns.RefreshServiceNpcPins then ns.RefreshServiceNpcPins() end
                            end),
                            toggleRow("serviceNpcPinsZones", function() return L.serviceNpcPinsZones end, false, function()
                                if ns.RefreshServiceNpcPins then ns.RefreshServiceNpcPins() end
                            end),
                            { kind = "toggle", key = "gatherHerbs",
                                text = function() return L.gatherHerbs end,
                                tip = tipOf("gatherHerbs"),
                                get = function() return gatherKindOn("gatherHerbs") end,
                                set = function(on) ns.DB.gatherHerbs = on and true or false; redrawGatherSpots() end },
                            { kind = "toggle", key = "gatherOre",
                                text = function() return L.gatherOre end,
                                tip = tipOf("gatherOre"),
                                get = function() return gatherKindOn("gatherOre") end,
                                set = function(on) ns.DB.gatherOre = on and true or false; redrawGatherSpots() end },
                            toggleRow("gatherInteractIcons", function() return L.gatherInteractIcons end, true, function()
                                if ns.GatherPins and ns.GatherPins.applyInteractIcons then pcall(ns.GatherPins.applyInteractIcons) end
                            end),
                            toggleRow("lootGatherSparkles", function() return L.lootGatherSparkles end, false, function()
                                if ns.GatherPins and ns.GatherPins.applyInteractIcons then pcall(ns.GatherPins.applyInteractIcons) end
                            end),
                            toggleRow("gatherAutoTrack", function() return L.gatherAutoTrack end, true, function(enabled)
                                if enabled and ns.GatherPins and ns.GatherPins.autoTrack then pcall(ns.GatherPins.autoTrack) end
                            end),
                        },
                    },
                    {
                        column = 2,
                        text = function() return L.serviceNpcTypes or tr("편의 NPC 종류", "Service NPC Types") end,
                        rows = {
                            { kind = "multi", key = "serviceTypes", columns = 2,
                                options = function()
                                    local out = {}
                                    for i, t in ipairs(ns.SERVICE_NPC_TYPES or {}) do
                                        out[i] = { value = t.key, text = L["serviceType_" .. t.key] or t.key }
                                    end
                                    return out
                                end,
                                get = function(k)
                                    local disabled = type(ns.DB.serviceNpcTypes) == "table" and ns.DB.serviceNpcTypes or {}
                                    return disabled[k] ~= false
                                end,
                                set = function(k, on)
                                    if type(ns.DB.serviceNpcTypes) ~= "table" then ns.DB.serviceNpcTypes = {} end
                                    ns.DB.serviceNpcTypes[k] = (not on) and false or nil
                                    if ns.RefreshServiceNpcPins then ns.RefreshServiceNpcPins() end
                                end },
                            { kind = "action", key = "serviceAll",
                                text = function() return L.serviceNpcAll or tr("모두 켜기", "Enable All") end,
                                run = function()
                                    ns.DB.serviceNpcTypes = {}
                                    if ns.RefreshServiceNpcPins then ns.RefreshServiceNpcPins() end
                                end },
                            { kind = "action", key = "serviceNone",
                                text = function() return L.serviceNpcNone or tr("모두 끄기", "Disable All") end,
                                run = function()
                                    ns.DB.serviceNpcTypes = {}
                                    for _, t in ipairs(ns.SERVICE_NPC_TYPES or {}) do
                                        ns.DB.serviceNpcTypes[t.key] = false
                                    end
                                    if ns.RefreshServiceNpcPins then ns.RefreshServiceNpcPins() end
                                end },
                        },
                    },
                },
            },
        },
    })

    local share = arrowSettings()
    if share and type(share.RegisterCallback) == "function" then
        share.RegisterCallback("BayzUI-MapFinder-Options", function(kinds)
            if type(kinds) ~= "table" or not (kinds.arrow or kinds.mapArrow) then return end
            if settingsWin and settingsWin:IsOpen() then settingsWin:Refresh() end
        end)
    end
    ns.settingsPanel = panelProxy
    return settingsWin
end

function SettingsDialog.buildMapFinderSettingsFrame()
    ensureWindow()
    ns.settingsPanel = panelProxy
    return panelProxy
end

ns.ShowDonate = SettingsDialog.openDonateDialog
ns.CreateSettingsPanel = SettingsDialog.buildMapFinderSettingsFrame
ns.SetOptionsCanvas = function(c) optionsCanvas = c end
