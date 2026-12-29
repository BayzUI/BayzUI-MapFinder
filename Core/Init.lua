local ADDON_NAME, ns = ...
local type, pairs, ipairs, tonumber, tostring, select, pcall = type, pairs, ipairs, tonumber, tostring, select, pcall

local CoreBootstrap = ns.CoreBootstrap or {}
ns.CoreBootstrap = CoreBootstrap

_G.BayzUI_MapFinder = ns
_G.BayzUI_MapFinder = ns
_G.BayzUIMapFinderData = _G.BayzUIMapFinderData or {}
ns.Data = _G.BayzUIMapFinderData

ns.ADDON_NAME = ADDON_NAME or "BayzUI-MapFinder"
ns.DONATE_URL = "https://buymeacoffee.com/qqhrqqhr2"

local Theme = {
    bg     = { 0.071, 0.094, 0.122, 0.96 },
    bgSub  = { 0.114, 0.157, 0.192, 0.94 },
    border = { 0.204, 0.298, 0.357, 1.00 },
    accent = { 0.294, 0.784, 0.910, 1.00 },
    text   = { 0.929, 0.957, 0.969, 1.00 },
    muted  = { 0.655, 0.725, 0.773, 1.00 },
    warn   = { 0.906, 0.486, 0.439, 1.00 },
}
ns.Theme = Theme

ns.KIND_COLORS = {
    rare    = "|cffcc66ff",
    pet     = "|cff60cea3",
    monster = "|cffff6b6b",
    npc     = "|cff4bc8e8",
    object  = "|cffeba86a",
    quest   = "|cfff1bd57",
    item    = "|cffc9a4ef",
}

ns.activeLocale = "enUS"
ns.activeCategory = "all"

function ns.ToLowerSafeString(s)
    if not s or s == "" then return "" end
    return (string.gsub(s, "[A-Z]", string.lower))
end

function ns.InitializeDatabase()
    if type(_G.BayzUI_MapFinderDB) ~= "table" and type(_G.BayzUI_MapFinderDB) == "table" then
        _G.BayzUI_MapFinderDB = _G.BayzUI_MapFinderDB
    end
    -- First install only: accounts that already have saved settings keep theirs.
    _G.BayzUI_MapFinderDB = _G.BayzUI_MapFinderDB
        or { rareCardPos = { point = "TOPLEFT", relPoint = "TOPLEFT", x = 478, y = -58 } }
    _G.BayzUI_MapFinderDB = _G.BayzUI_MapFinderDB
    local CONST_DB = _G.BayzUI_MapFinderDB
    ns.DB = CONST_DB

    if CONST_DB.lang == nil then CONST_DB.lang = "auto" end
    if CONST_DB.autoAlign == nil then CONST_DB.autoAlign = true end
    if CONST_DB.autoWaypoint == nil then CONST_DB.autoWaypoint = true end
    if CONST_DB.revealMap == nil then CONST_DB.revealMap = true end
    if CONST_DB.revealTint == nil then CONST_DB.revealTint = true end
    if CONST_DB.showCoords == nil then CONST_DB.showCoords = true end
    if CONST_DB.showZoneLevels == nil then CONST_DB.showZoneLevels = true end
    CONST_DB.showBiomeHud, CONST_DB.biomeHudPos = nil, nil
    if CONST_DB.lootGatherSparkles == nil then CONST_DB.lootGatherSparkles = false end
    if CONST_DB.noMapFade == nil then CONST_DB.noMapFade = true end

    if type(CONST_DB.mapBackdropAlpha) ~= "number" then CONST_DB.mapBackdropAlpha = nil end

    CONST_DB.enableMapZoom = nil
    if CONST_DB.showTransit == nil then CONST_DB.showTransit = true end
    if CONST_DB.showRoadRoute == nil then CONST_DB.showRoadRoute = true end
    if CONST_DB.corpseArrow == nil then CONST_DB.corpseArrow = true end
    if CONST_DB.rareAlert == nil then CONST_DB.rareAlert = true end
    if CONST_DB.rareAlertSound == nil then CONST_DB.rareAlertSound = true end
    if CONST_DB.sharedRareAlert == nil then CONST_DB.sharedRareAlert = true end
    if CONST_DB.libraryBooks == nil then CONST_DB.libraryBooks = true end
    if CONST_DB.campfireRadar == nil then CONST_DB.campfireRadar = true end
    if CONST_DB.questLogPins == nil then CONST_DB.questLogPins = true end
    if CONST_DB.questLogPinsAll == nil then CONST_DB.questLogPinsAll = false end
    if CONST_DB.questObjectivePins == nil then CONST_DB.questObjectivePins = true end
    if CONST_DB.serviceNpcPins == nil then CONST_DB.serviceNpcPins = true end
    if CONST_DB.serviceNpcPinsZones == nil then CONST_DB.serviceNpcPinsZones = false end
    if CONST_DB.showWishlistPins == nil then CONST_DB.showWishlistPins = true end
    if type(CONST_DB.serviceNpcTypes) ~= "table" then CONST_DB.serviceNpcTypes = {} end
    if type(CONST_DB.buttonPos) ~= "table" then
        CONST_DB.buttonPos = { x = 0.04, y = 0.12 }
    end
    if ns.SynchronizeActiveLocale then
        ns.SynchronizeActiveLocale()
    end
    return CONST_DB
end

function ns.CreateStyledButton(parent, w, h, isAccent, onClick)
    local buttonWidget = CreateFrame("Button", nil, parent, BackdropTemplateMixin and "BackdropTemplate" or nil)
    buttonWidget:SetSize(w, h)
    if buttonWidget.SetBackdrop then
        ns.UIKit:ApplyBackdrop(buttonWidget)
        if ns.Skin then ns.Skin.Button(buttonWidget, isAccent and "blue") end
    end
    local formatLocalizedLabel = buttonWidget:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    formatLocalizedLabel:SetPoint("CENTER", 0, 0)
    buttonWidget.label = formatLocalizedLabel
    local function applyNormalButtonLook()
        if not buttonWidget.SetBackdropColor then return end
        if isAccent then
            buttonWidget:SetBackdropColor(0.14, 0.24, 0.30, 0.96)
            buttonWidget:SetBackdropBorderColor(unpack(Theme.accent))
            formatLocalizedLabel:SetTextColor(unpack(Theme.accent))
        else
            buttonWidget:SetBackdropColor(unpack(Theme.bgSub))
            buttonWidget:SetBackdropBorderColor(unpack(Theme.border))
            formatLocalizedLabel:SetTextColor(unpack(Theme.text))
        end
    end
    applyNormalButtonLook()
    buttonWidget:SetScript("OnEnter", function(self)
        if not self.SetBackdropColor then return end
        self:SetBackdropColor(0.18, 0.28, 0.35, 1)
        self:SetBackdropBorderColor(unpack(Theme.accent))
    end)
    buttonWidget:SetScript("OnLeave", applyNormalButtonLook)

    function buttonWidget:SetText(txt)
        self.label:SetText(txt or "")
        if w >= 40 then ns.UIKit:FitFontString(self.label, w - 8, 1) end
    end
    function buttonWidget:GetText() return self.label:GetText() end
    buttonWidget:SetScript("OnMouseDown", function() formatLocalizedLabel:SetPoint("CENTER", 1, -1) end)
    buttonWidget:SetScript("OnMouseUp", function() formatLocalizedLabel:SetPoint("CENTER", 0, 0) end)
    if onClick then buttonWidget:SetScript("OnClick", onClick) end
    return buttonWidget
end

local passApplied = setmetatable({}, { __mode = "k" })
local passWaiting = {}
local passEvents

local function applyRightClickPass(frame)
    if passApplied[frame] or type(frame.SetPassThroughButtons) ~= "function" then return end
    if pcall(frame.SetPassThroughButtons, frame, "RightButton") then passApplied[frame] = true end
end

function ns.PassMapRightClicks(frame)
    if not frame or passApplied[frame] then return end
    if InCombatLockdown and InCombatLockdown() then
        passWaiting[#passWaiting + 1] = frame
        if not passEvents then
            passEvents = CreateFrame("Frame")
            pcall(passEvents.RegisterEvent, passEvents, "PLAYER_REGEN_ENABLED")
            passEvents:SetScript("OnEvent", function()
                if InCombatLockdown and InCombatLockdown() then return end
                local list = passWaiting
                passWaiting = {}
                for _, waiting in ipairs(list) do applyRightClickPass(waiting) end
            end)
        end
        return
    end
    applyRightClickPass(frame)
end

function ns.IsGamePadUI()
    return ns.GamePad and ns.GamePad.IsActive() or false
end

local QUEST_ADDON = "BayzUI-Quest"
local questAddonActive

function ns.IsQuestAddonActive()
    if questAddonActive ~= nil then return questAddonActive end
    local isLoaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or _G.IsAddOnLoaded
    if type(isLoaded) == "function" then
        local ok, loaded = pcall(isLoaded, QUEST_ADDON)
        if ok and loaded then
            questAddonActive = true
            return true
        end
    end
    if IsLoggedIn and IsLoggedIn() then
        questAddonActive = false
        return false
    end
    local getState = C_AddOns and C_AddOns.GetAddOnEnableState
    local isLoadable = C_AddOns and C_AddOns.IsAddOnLoadable
    if type(getState) == "function" then
        local okName, character = pcall(UnitName, "player")
        local okState, state = pcall(getState, QUEST_ADDON, okName and character or nil)
        if okState and type(state) == "number" and state > 0 then
            if type(isLoadable) ~= "function" then return true end
            local okLoad, loadable = pcall(isLoadable, QUEST_ADDON)
            return (not okLoad) or (loadable and true or false)
        end
    end
    return false
end

function ns.SetWaypointArrowLabel(text, source)
    local arrow = _G.BayzUI_WaypointArrow
    if type(arrow) == "table" and type(arrow.SetLabel) == "function" then
        pcall(arrow.SetLabel, text, source or "BayzUI - Map Finder")
    end
end

local CHAT_PREFIX = "|cff4bc8e8BayzUI - Map Finder|r: "
local MAX_HELD_LINES = 10
local heldLines, heldFrame = {}, nil
local function flushHeldLines()
    if InCombatLockdown and InCombatLockdown() then return end
    local list = heldLines
    heldLines = {}
    for _, line in ipairs(list) do
        if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage(line) end
    end
end
function ns.ChatPrint(text)
    if text == nil or (issecretvalue and issecretvalue(text)) then return end
    local line = CHAT_PREFIX .. tostring(text)
    if InCombatLockdown and InCombatLockdown() then
        if heldLines[#heldLines] ~= line and #heldLines < MAX_HELD_LINES then
            heldLines[#heldLines + 1] = line
        end
        if not heldFrame then
            heldFrame = CreateFrame("Frame")
            pcall(heldFrame.RegisterEvent, heldFrame, "PLAYER_REGEN_ENABLED")
            heldFrame:SetScript("OnEvent", flushHeldLines)
        end
        return
    end
    if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage(line) end
end

_G.BayzUIMapFinderAPI = {
    version = 1,

    ProjectSpawn = function(spawn, mapID)
        local fn = ns.ProjectSpawnToWorldMapCoords
        if type(fn) == "function" then return fn(spawn, mapID) end
        return nil
    end,

    ApplyWaypoint = function(spawn, labelText, source)
        local fn = ns.ApplyWaypointForSpawn
        if type(fn) == "function" then fn(spawn, labelText, source) end
    end,

    PointAtSpawn = function(entry, spawnIdx)
        local fn = ns.PointAtSpawn
        if type(fn) == "function" then return fn(entry, spawnIdx) == true end
        return false
    end,

    ClearPoint = function()
        local fn = ns.ClearPointedSpawn
        if type(fn) == "function" then fn() end
    end,
    HasPoint = function()
        local fn = ns.HasPointedSpawn
        return type(fn) == "function" and fn() == true
    end,
    PassMapRightClicks = function(frame)
        ns.PassMapRightClicks(frame)
    end,
    LocalizedName = function(entry)
        local fn = ns.GetLocalizedEntityName
        if type(fn) == "function" then return fn(entry) end
        return nil
    end,

    EntityIndex = function() return ns.EntityIndex and ns.EntityIndex() end,
    NameByIDTakesLocale = true,
    NameByID = function(kind, id, locale)
        if type(locale) ~= "string" or locale == "" then locale = nil end
        local index = ns.EntityIndex and ns.EntityIndex()
        local e = index and index[kind] and index[kind][tonumber(id)]
        local fn = ns.GetLocalizedEntityName
        if e and type(fn) == "function" then
            local ok, name = pcall(fn, e, locale)
            if ok and type(name) == "string" and name ~= "" then return name end
        end
        local names = e and rawget(e, "names")
        if type(names) == "table" then
            return names[locale or (GetLocale and GetLocale()) or "enUS"] or names.enUS
        end
        return ns.EntryEnglishName and ns.EntryEnglishName(e) or nil
    end,
    IsAutoWaypoint = function()
        return not (ns.DB and ns.DB.autoWaypoint == false)
    end,
    GetData = function()
        if ns.EnsureLocations then ns.EnsureLocations() end
        return _G.BayzUIMapFinderData
    end,
    GetTranslations = function() return _G.BayzUIMapFinderTranslations end,
    GetQuestData = function() return _G.BayzUIMapFinderQuestData end,

    GetQuestRequirements = function()
        if type(ns._loadQuestRequirements) == "function" then
            local fn = ns._loadQuestRequirements
            ns._loadQuestRequirements = nil
            pcall(fn)
        end
        return _G.BayzUIMapFinderQuestRequirements
    end,

    PlanSmartRoute = function(mapID, x, y, label, opts)
        local fn = ns.PlanSmartRoute
        if type(fn) == "function" then return fn(mapID, x, y, label, opts) end
        return false, nil, "not_ready"
    end,

    ShowItemSource = function(itemID, itemName)
        local fn = ns.ShowItemSource
        if type(fn) == "function" then return fn(itemID, itemName) end
        return false, "not_ready"
    end,

    FindNearestService = function(quickKey, opts)
        local fn = ns.FindNearestServiceNpc
        if type(fn) == "function" then return fn(quickKey, opts) end
        return nil, "not_ready"
    end,

    StartFarmingLoop = function(mode, mapID, opts)
        local fn = ns.PetsAndRouting and ns.PetsAndRouting.StartLoop
        if type(fn) == "function" then return fn(mode, mapID, opts) end
        return nil, "not_ready"
    end,

    ClearFarmingLoop = function()
        local fn = ns.PetsAndRouting and ns.PetsAndRouting.ClearLoop
        if type(fn) == "function" then return fn() end
        return false
    end,

    GetActiveFarmingLoop = function()
        local fn = ns.PetsAndRouting and ns.PetsAndRouting.GetActiveLoop
        if type(fn) == "function" then return fn() end
        return nil
    end,

    RefreshWishlistPins = function()
        local fn = ns.RefreshWishlistPins
        if type(fn) == "function" then return fn() end
    end,
}

CoreBootstrap.InitializeDatabase = ns.InitializeDatabase
CoreBootstrap.CreateStyledButton = ns.CreateStyledButton
CoreBootstrap.ToLowerSafeString = ns.ToLowerSafeString
