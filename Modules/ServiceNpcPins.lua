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

local function mapPinFront()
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
local function raisePin(self) mapPinFront().Raise(self) end

local function lowerPin() end

local function zoomGrow(cScale)
    local sc = WorldMapFrame and WorldMapFrame.ScrollContainer
    local minScale
    if sc and sc.GetScaleForMinZoom then
        local ok, v = pcall(sc.GetScaleForMinZoom, sc)
        if ok and type(v) == "number" and v > 0 then minScale = v end
    end
    if not minScale or not cScale or cScale <= minScale then return 1 end
    local f = (cScale / minScale) ^ 0.6
    if f > 3 then f = 3 end
    return f
end
local type, pairs, ipairs, tostring, pcall = type, pairs, ipairs, tostring, pcall
local find, lower = string.find, string.lower

local ServiceNpcPins = ns.ServiceNpcPins or {}
ns.ServiceNpcPins = ServiceNpcPins

local L = ns.L
local Theme = ns.Theme

local PIN_SIZE = 14
local MERGE_PIXELS = 12
local TOOLTIP_MAX_NAMES = 8

local function isSecret(v) return issecretvalue and issecretvalue(v) end

local TYPES = {
    { key = "innkeeper",    tex = "Interface\\Minimap\\Tracking\\Innkeeper",    color = { 0.98, 0.78, 0.35 } },
    { key = "banker",       tex = "Interface\\Minimap\\Tracking\\Banker",       color = { 0.95, 0.85, 0.30 } },
    { key = "auctioneer",   tex = "Interface\\Minimap\\Tracking\\Auctioneer",   color = { 0.90, 0.70, 0.30 } },
    { key = "flight",       tex = "Interface\\Minimap\\Tracking\\FlightMaster", color = { 0.45, 0.85, 0.45 } },
    { key = "stable",       tex = "Interface\\Minimap\\Tracking\\StableMaster", color = { 0.75, 0.55, 0.35 } },
    { key = "classTrainer", tex = "Interface\\Minimap\\Tracking\\Class",        color = { 0.55, 0.75, 1.00 } },
    { key = "profTrainer",  tex = "Interface\\Minimap\\Tracking\\Profession",   color = { 0.85, 0.65, 1.00 } },
    { key = "repair",       tex = "Interface\\Minimap\\Tracking\\Repair",       color = { 0.70, 0.70, 0.75 } },
    { key = "general",      tex = "Interface\\GossipFrame\\VendorGossipIcon",   color = { 0.95, 0.95, 0.80 } },
    { key = "food",         tex = "Interface\\Minimap\\Tracking\\Food",         color = { 0.95, 0.55, 0.35 } },
    { key = "reagent",      tex = "Interface\\Minimap\\Tracking\\Reagents",     color = { 0.70, 0.45, 0.95 } },
    { key = "trade",        tex = "Interface\\Icons\\INV_Misc_Bag_10",          color = { 0.80, 0.80, 0.55 }, round = true },
    { key = "guild",        tex = "Interface\\GossipFrame\\TabardGossipIcon",   color = { 0.40, 0.80, 0.90 } },
    { key = "battlemaster", tex = "Interface\\Minimap\\Tracking\\BattleMaster", color = { 0.95, 0.35, 0.35 } },
    { key = "spirit",       tex = "Interface\\Icons\\Spell_Holy_Resurrection",  color = { 0.75, 0.90, 1.00 }, round = true },
    { key = "mailbox",      tex = "Interface\\Minimap\\Tracking\\Mailbox",      color = { 0.90, 0.90, 0.95 } },
}
local TYPE_BY_KEY = {}
for index, t in ipairs(TYPES) do
    t.order = index
    TYPE_BY_KEY[t.key] = t
end
ServiceNpcPins.TYPES = TYPES
ns.SERVICE_NPC_TYPES = TYPES

local PROFESSIONS = {
    alchemy        = { spell = 2259, icon = "Interface\\Icons\\Trade_Alchemy" },
    blacksmithing  = { spell = 2018, icon = "Interface\\Icons\\Trade_BlackSmithing" },
    enchanting     = { spell = 7411, icon = "Interface\\Icons\\Trade_Engraving" },
    engineering    = { spell = 4036, icon = "Interface\\Icons\\Trade_Engineering" },
    herbalism      = { spell = 2366, icon = "Interface\\Icons\\Spell_Nature_NatureTouchGrow" },
    leatherworking = { spell = 2108, icon = "Interface\\Icons\\Trade_LeatherWorking" },
    mining         = { spell = 2575, icon = "Interface\\Icons\\Trade_Mining" },
    skinning       = { spell = 8613, icon = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01" },
    tailoring      = { spell = 3908, icon = "Interface\\Icons\\Trade_Tailoring" },
    cooking        = { spell = 2550, icon = "Interface\\Icons\\INV_Misc_Food_15" },
    fishing        = { spell = 7620, icon = "Interface\\Icons\\Trade_Fishing" },
    firstAid       = { spell = 3273, icon = "Interface\\Icons\\Spell_Holy_SealOfSacrifice" },
}

local PROFESSION_WORDS = {
    { "first aid", "firstAid" }, { "physician", "firstAid" }, { "surgeon", "firstAid" },
    { "alchem", "alchemy" }, { "blacksmith", "blacksmithing" }, { "armorsmith", "blacksmithing" },
    { "weaponsmith", "blacksmithing" }, { "armor crafter", "blacksmithing" }, { "weapon crafter", "blacksmithing" },
    { "enchant", "enchanting" }, { "engineer", "engineering" }, { "herbal", "herbalism" },
    { "leather", "leatherworking" }, { "mining", "mining" }, { "miner", "mining" },
    { "skinn", "skinning" }, { "tailor", "tailoring" }, { "shadoweave", "tailoring" },
    { "cook", "cooking" }, { "chef", "cooking" }, { "fish", "fishing" },
    { "응급치료", "firstAid" }, { "연금술", "alchemy" }, { "대장장이", "blacksmithing" },
    { "마법부여", "enchanting" }, { "기술자", "engineering" }, { "약초", "herbalism" },
    { "가죽세공", "leatherworking" }, { "광부", "mining" }, { "채광", "mining" },
    { "무두", "skinning" }, { "재봉", "tailoring" }, { "요리", "cooking" }, { "낚시", "fishing" },
}

local CLASS_WORDS = {
    { "warrior", "WARRIOR" }, { "paladin", "PALADIN" }, { "hunter", "HUNTER" }, { "rogue", "ROGUE" },
    { "priest", "PRIEST" }, { "shaman", "SHAMAN" }, { "warlock", "WARLOCK" }, { "mage", "MAGE" },
    { "druid", "DRUID" },
    { "pet trainer", "HUNTER" }, { "demon trainer", "WARLOCK" }, { "portal trainer", "MAGE" },
    { "전사", "WARRIOR" }, { "성기사", "PALADIN" }, { "사냥꾼", "HUNTER" }, { "도적", "ROGUE" },
    { "사제", "PRIEST" }, { "주술사", "SHAMAN" }, { "흑마법사", "WARLOCK" }, { "마법사", "MAGE" },
    { "드루이드", "DRUID" }, { "악마 훈련사", "WARLOCK" },
}
local CLASS_CIRCLES = "Interface\\TargetingFrame\\UI-Classes-Circles"
local CLASS_COORDS = {
    WARRIOR = { 0, 0.25, 0, 0.25 },             MAGE = { 0.25, 0.49609375, 0, 0.25 },
    ROGUE = { 0.49609375, 0.7421875, 0, 0.25 }, DRUID = { 0.7421875, 0.98828125, 0, 0.25 },
    HUNTER = { 0, 0.25, 0.25, 0.5 },            SHAMAN = { 0.25, 0.49609375, 0.25, 0.5 },
    PRIEST = { 0.49609375, 0.7421875, 0.25, 0.5 }, WARLOCK = { 0.7421875, 0.98828125, 0.25, 0.5 },
    PALADIN = { 0, 0.25, 0.5, 0.75 },
}

local F_FLIGHT, F_TRAINER, F_SPIRIT = 8, 16, 32
local F_INN, F_BANK, F_PETITION, F_TABARD = 128, 256, 512, 1024
local F_BATTLE, F_AUCTION, F_STABLE, F_REPAIR = 2048, 4096, 8192, 16384

local function hasFlag(flags, bit)
    return flags % (bit * 2) >= bit
end

local function has(text, ...)
    if not text or text == "" then return false end
    for i = 1, select("#", ...) do
        if find(text, (select(i, ...)), 1, true) then return true end
    end
    return false
end

local function wordIn(list, text)
    if not text or text == "" then return nil end
    for _, pair in ipairs(list) do
        if find(text, pair[1], 1, true) then return pair[2] end
    end
    return nil
end

local function classWord(text)
    if not text or text == "" then return nil end

    local padded = " " .. text .. " "
    for _, pair in ipairs(CLASS_WORDS) do
        local w = pair[1]
        if w:byte(1) and w:byte(1) < 128 then
            if find(padded, "[^%a]" .. w .. "[^%a]") then return pair[2] end
        elseif find(text, w, 1, true) then
            return pair[2]
        end
    end
    return nil
end

local function localSubTitle(id)
    local tr = _G.BayzUIMapFinderTranslations
    local loc = ns.activeLocale
    local t = tr and loc and tr[loc] and tr[loc].subname
    local s = t and t[id]
    if (not s or s == "") and tr and tr.koKR and tr.koKR.subname then s = tr.koKR.subname[id] end
    return s
end

function ServiceNpcPins.classify(e)
    if type(e) ~= "table" or not e.id then return nil end
    local name = (ns.EntryEnglishName and ns.EntryEnglishName(e)) or (e.names and e.names.enUS) or ""
    if e.kind == "object" then
        if name == "Mailbox" then return "mailbox" end
        local tr = _G.BayzUIMapFinderTranslations
        local ko = tr and tr.koKR and tr.koKR.object and tr.koKR.object[e.id]
        if ko == "우체통" then return "mailbox" end
        return nil
    end
    if e.kind ~= "npc" then return nil end
    local flags = type(e.flags) == "number" and e.flags or 0
    local subRaw = _G.BayzUIMapFinderSubNames and _G.BayzUIMapFinderSubNames[e.id]
    local sub = subRaw and lower(subRaw) or ""
    local ko = (sub == "") and localSubTitle(e.id) or nil
    local lname = lower(name)

    if hasFlag(flags, F_AUCTION) or find(lname, "^auctioneer ") or has(sub, "auctioneer") or has(ko, "경매인") then
        return "auctioneer"
    end
    if hasFlag(flags, F_BANK) or has(sub, "banker") or has(ko, "은행원") then return "banker" end
    if (has(sub, "innkeeper") and not has(sub, "assistant")) or has(ko, "여관주인")
        or (hasFlag(flags, F_INN) and sub == "") then
        return "innkeeper"
    end
    if not has(sub, "spectral") and (hasFlag(flags, F_FLIGHT)
        or has(sub, "gryphon master", "wind rider master", "hippogryph master", "bat handler", "flight master")
        or has(ko, "그리핀 조련사", "와이번 조련사", "히포그리프 조련사", "박쥐 조련사", "비행 조련사")) then
        return "flight"
    end
    if hasFlag(flags, F_STABLE) or has(sub, "stable master") or has(ko, "야수 관리인") then return "stable" end
    if hasFlag(flags, F_BATTLE) or has(sub, "battlemaster", "battle master") or has(ko, "전투모병관") then
        return "battlemaster"
    end
    if hasFlag(flags, F_PETITION) or hasFlag(flags, F_TABARD) or has(sub, "guild master", "tabard")
        or has(ko, "길드 사무관", "길드 휘장") then
        return "guild"
    end
    if hasFlag(flags, F_SPIRIT) or lname == "spirit healer" or has(sub, "spirit healer") then return "spirit" end

    local trainerTitle = has(sub, "trainer") or find(sub, "^journeyman ") or find(sub, "^expert ")
        or find(sub, "^artisan ") or find(sub, "^master ") or has(ko, "상급 ", "수습 ", "숙련 ", "전문 ", "의 대가", "훈련사", "조련사")
    local isTrainer = hasFlag(flags, F_TRAINER) or (flags == 0 and trainerTitle)
        or has(sub, "demon trainer") or has(ko, "악마 훈련사")
    if isTrainer and not has(sub, "riding", "instructor", "*temp*") then
        local class = classWord(sub) or classWord(ko)
        if class then return "classTrainer", class end
        if has(sub, "weapon master") or has(ko, "무기 전문가") then return "classTrainer" end
        local prof = wordIn(PROFESSION_WORDS, sub) or wordIn(PROFESSION_WORDS, ko)
        if prof then return "profTrainer", prof end
    end

    if has(sub, "general goods", "general supplies", "general goods vendor", "general & trade")
        or has(ko, "일용품") then
        return "general"
    end
    if has(sub, "food", "drink", "baker", "bread", "butcher", "meat vendor", "fruit", "bartender", "barmaid",
        "waitress", "grocer", "fish vendor", "fish merchant", "vintner", "wine vendor", "beverage", "cheese", "pie vendor")
        or has(ko, "식료품", "빵 상인", "고기 상인", "과일", "바텐더", "생선 상인", "푸줏간") then
        return "food"
    end
    if has(sub, "reagent") or has(ko, "마법 재료") then return "reagent" end
    local armsTitle = has(sub, "armor", "armorer", "weapon", "weaponsmith", "armorsmith", "blade", "bowyer", "gunsmith",
        "shield", "macecrafter", "axecrafter", "staff merchant", "staves", "clothier")
        or has(ko, "방어구", "무기", "갑옷")
    if not armsTitle and not has(sub, "festival", "holiday", "quartermaster", "supply officer")
        and (has(sub, "trade supplies", "trade goods", "trade supplier", "tradesman", "tradeswoman", "supplies", "supplier")
            or has(ko, "직업용품", "용품 상인", "재료 상인")) then
        return "trade"
    end
    if hasFlag(flags, F_REPAIR) or (flags == 0 and armsTitle and not has(sub, "quartermaster")) then
        return "repair"
    end
    return nil
end

local serviceList, serviceListSource, serviceListCount
local mapCache = {}

function ServiceNpcPins.buildServiceList()
    if ns.EnsureLocations then ns.EnsureLocations() end
    local data = _G.BayzUIMapFinderData
    local count = type(data) == "table" and #data or 0
    if serviceList and serviceListSource == data and serviceListCount == count then
        return serviceList
    end
    serviceList = {}
    serviceListSource = data
    serviceListCount = count
    mapCache = {}
    local hasSpawns = ns.HasEntrySpawns
    for _, e in ipairs(data or {}) do
        if (e.kind == "npc" or e.kind == "object") and (hasSpawns and hasSpawns(e) or (type(e.spawns) == "table" and e.spawns[1])) then
            local ok, typeKey, detail = pcall(ServiceNpcPins.classify, e)
            if ok and typeKey then
                serviceList[#serviceList + 1] = { entry = e, typeKey = typeKey, detail = detail }
            end
        end
    end
    return serviceList
end

function ServiceNpcPins.spotsForMap(mapID)
    local cached = mapCache[mapID]
    if cached then return cached end
    local project = ns.ProjectSpawnToWorldMapCoords
    local list = {}
    if project then
        local bounds = ns.ZONE_BOUNDS_BY_ID and ns.ZONE_BOUNDS_BY_ID[mapID]
        local continent = bounds and bounds.mtype == 3 and bounds.mapID or nil
        for _, svc in ipairs(ServiceNpcPins.buildServiceList()) do
            for _, sp in ipairs(svc.entry.spawns) do

                if not continent or sp[1] == continent then
                    local ok, mapID2, mx, my = pcall(project, sp, mapID)
                    if ok and mapID2 == mapID and type(mx) == "number" and type(my) == "number" then
                        list[#list + 1] = { svc = svc, spawn = sp, mx = mx, my = my }
                    end
                end
            end
        end
    end
    mapCache[mapID] = list
    return list
end

local mapKindCache = {}
function ServiceNpcPins.mapKind(mapID)
    local cached = mapKindCache[mapID]
    if cached ~= nil then return cached or nil end
    local kind = false
    local bounds = ns.ZONE_BOUNDS_BY_ID and ns.ZONE_BOUNDS_BY_ID[mapID]
    if bounds then
        if bounds.isCity then kind = "town" elseif bounds.mtype == 3 then kind = "zone" end
    elseif C_Map and C_Map.GetMapInfo then
        local ok, info = pcall(C_Map.GetMapInfo, mapID)
        local mapType = ok and type(info) == "table" and info.mapType or nil
        if type(mapType) == "number" and not isSecret(mapType) then
            if mapType == 3 then
                kind = "zone"
            elseif mapType == 5 or mapType == 6 then
                kind = "town"
            end
        end
    end
    mapKindCache[mapID] = kind
    return kind or nil
end

local function typeEnabled(typeKey)
    local t = ns.DB and ns.DB.serviceNpcTypes
    return not (type(t) == "table" and t[typeKey] == false)
end
ServiceNpcPins.typeEnabled = typeEnabled

local profIconCache = {}
local function professionIcon(prof)
    local cached = profIconCache[prof]
    if cached then return cached end
    local info = PROFESSIONS[prof]
    if not info then return nil end
    local icon
    if C_Spell and C_Spell.GetSpellTexture then
        local ok, tex = pcall(C_Spell.GetSpellTexture, info.spell)
        if ok and tex and not isSecret(tex) and (type(tex) == "number" or type(tex) == "string") then icon = tex end
    end
    if not icon and type(GetSpellTexture) == "function" then
        local ok, tex = pcall(GetSpellTexture, info.spell)
        if ok and tex and not isSecret(tex) then icon = tex end
    end
    icon = icon or info.icon
    profIconCache[prof] = icon
    return icon
end

local function iconFor(typeKey, detail)
    local t = TYPE_BY_KEY[typeKey]
    if typeKey == "classTrainer" and detail then
        local coords = (type(_G.CLASS_ICON_TCOORDS) == "table" and _G.CLASS_ICON_TCOORDS[detail]) or CLASS_COORDS[detail]
        if coords then return CLASS_CIRCLES, coords, false end
    elseif typeKey == "profTrainer" and detail then
        local icon = professionIcon(detail)
        if icon then return icon, nil, true end
    end
    return t.tex, nil, t.round
end

local pins = {}

local function canvas()
    return (WorldMapFrame and WorldMapFrame.GetCanvas and WorldMapFrame:GetCanvas())
        or (_G.BayzUIWorldMapDock and _G.BayzUIWorldMapDock:GetCanvas())
        or WorldMapFrame
end

local function typeLabel(typeKey)
    return L["serviceType_" .. typeKey] or typeKey
end
ServiceNpcPins.typeLabel = typeLabel

local function showTooltip(self)
    local group = self.group
    if not group then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    local t = TYPE_BY_KEY[group.typeKey]
    GameTooltip:SetText(typeLabel(group.typeKey), t.color[1], t.color[2], t.color[3])
    for index, svc in ipairs(group.list) do
        if index > TOOLTIP_MAX_NAMES then
            GameTooltip:AddLine(string.format(L.serviceNpcMore or "+%d more", #group.list - TOOLTIP_MAX_NAMES), unpack(Theme.muted))
            break
        end
        local e = svc.entry
        local nameText = ns.GetLocalizedEntityName and ns.GetLocalizedEntityName(e) or (e.names and e.names.enUS) or ""
        local title = e.kind == "npc" and ns.GetLocalizedEntitySubtitle and ns.GetLocalizedEntitySubtitle(e) or nil
        if title and title ~= "" then
            GameTooltip:AddDoubleLine(nameText, "<" .. title .. ">", 0.929, 0.957, 0.969, 0.655, 0.725, 0.773)
        else
            GameTooltip:AddLine(nameText, 0.929, 0.957, 0.969)
        end
    end
    if group.shared then
        GameTooltip:AddLine(L.spotShared or "Spot shared by BayzUI users", 0.6, 0.8, 1)
    end
    GameTooltip:AddLine(L.serviceNpcHint or "Click: set waypoint", unpack(Theme.muted))
    GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
    GameTooltip:Show()
    if _G.BayzUITooltipTagSizer and _G.BayzUITooltipTagSizer.Refit then pcall(_G.BayzUITooltipTagSizer.Refit, GameTooltip) end
end

local DISC = "Interface\\CharacterFrame\\TempPortraitAlphaMask"

local function obtainPin(index)
    local pin = pins[index]
    if pin then return pin end
    pin = CreateFrame("Button", nil, canvas())
    if ns.GamePad and ns.GamePad.MapMark then ns.GamePad.MapMark(pin) end
    pin:EnableMouse(true)
    pin:RegisterForClicks("LeftButtonUp")
    setPropagateClicks(pin, false)
    pin:SetSize(PIN_SIZE, PIN_SIZE)
    pin:SetFrameStrata("HIGH")
    pin.rim = pin:CreateTexture(nil, "BACKGROUND", nil, 0)
    pin.rim:SetTexture(DISC)
    pin.rim:SetPoint("CENTER")
    pin.rim:SetSize(PIN_SIZE + 1, PIN_SIZE + 1)
    pin.back = pin:CreateTexture(nil, "BACKGROUND", nil, 1)
    pin.back:SetTexture(DISC)
    pin.back:SetPoint("CENTER")
    pin.back:SetSize(PIN_SIZE - 1, PIN_SIZE - 1)
    pin.back:SetVertexColor(0.06, 0.06, 0.06, 0.85)

    pin.icon = pin:CreateTexture(nil, "ARTWORK")
    pin.icon:SetPoint("CENTER")
    pin.icon:SetSize(PIN_SIZE - 1, PIN_SIZE - 1)

    pin.round = pin:CreateTexture(nil, "ARTWORK")
    pin.round:SetPoint("CENTER")
    pin.round:SetSize(PIN_SIZE - 3, PIN_SIZE - 3)
    if pin.CreateMaskTexture and pin.round.AddMaskTexture then
        local mask = pin:CreateMaskTexture()
        mask:SetTexture(DISC, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(pin.round)
        pin.round:AddMaskTexture(mask)
    end
    pin:SetScript("OnEnter", showTooltip)
    pin:SetScript("OnLeave", function() GameTooltip:Hide() end)
    pin:HookScript("OnEnter", raisePin)
    pin:HookScript("OnLeave", lowerPin)

    pin:SetScript("OnClick", function(self)
        local sp = self.group and self.group.spawn
        if not sp then return end
        local mark = ns.MarkClick
        if mark and mark.clear(sp) then return end
        local list = self.group.list
        local text = typeLabel(self.group.typeKey)
        if list and #list == 1 and ns.GetLocalizedEntityName then
            local okName, name = pcall(ns.GetLocalizedEntityName, list[1].entry)
            if okName and type(name) == "string" and name ~= "" then text = name end
        end
        if mark then
            mark.point(sp, text or "")
            mark.remember(sp)
        elseif ns.ApplyWaypointForSpawn then
            ns.ApplyWaypointForSpawn(sp, text or "")
        elseif ns.PlanSmartRoute and ns.ProjectSpawnToWorldMapCoords and (not ns.DB or ns.DB.autoWaypoint ~= false) then
            local okP, mID, mx, my = pcall(ns.ProjectSpawnToWorldMapCoords, sp, nil)
            if okP and mID and mx and my then
                pcall(ns.PlanSmartRoute, mID, mx, my, text or "")
            end
        end
    end)
    if ns.PassMapRightClicks then ns.PassMapRightClicks(pin) end
    pins[index] = pin
    return pin
end

local function paintPin(pin, group)
    local t = TYPE_BY_KEY[group.typeKey]
    local tex, coords, round = iconFor(group.typeKey, group.detail)
    pin.rim:SetVertexColor(t.color[1], t.color[2], t.color[3], 0.95)
    local target, other = pin.icon, pin.round
    if round then target, other = pin.round, pin.icon end
    other:Hide()
    local ok, loaded = pcall(target.SetTexture, target, tex)
    if ok and loaded ~= false then
        if coords then
            target:SetTexCoord(coords[1], coords[2], coords[3], coords[4])
        elseif round then
            target:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        else
            target:SetTexCoord(0, 1, 0, 1)
        end
        target:Show()
        pin.back:SetVertexColor(0.06, 0.06, 0.06, 0.85)
    else

        target:Hide()
        pin.back:SetVertexColor(t.color[1], t.color[2], t.color[3], 1)
    end
end

function ServiceNpcPins.hideAll()
    for _, pin in ipairs(pins) do pin:Hide() end
end

local function anchorPin(pin, canvasFrame, cw, ch, cScale)
    local group = pin.group
    local pinScale = zoomGrow(cScale) / cScale
    pin:SetScale(pinScale)
    pin:ClearAllPoints()
    pin:SetPoint("CENTER", canvasFrame, "TOPLEFT", group.mx * cw / pinScale, -group.my * ch / pinScale)
end

local function canvasMetrics()
    local canvasFrame = canvas()
    if not canvasFrame then return nil end
    local cw, ch = canvasFrame:GetWidth(), canvasFrame:GetHeight()
    if not cw or not ch or cw <= 0 or ch <= 0 then return nil end
    local cScale = (WorldMapFrame.GetCanvasScale and WorldMapFrame:GetCanvasScale()) or 1
    if not cScale or cScale <= 0 then cScale = 1 end
    return canvasFrame, cw, ch, cScale
end

function ServiceNpcPins.refresh()
    ServiceNpcPins.hideAll()
    if not (ns.DB and ns.DB.serviceNpcPins ~= false) or not bzMapOn() then return end
    if not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    local mapID = WorldMapFrame.GetMapID and WorldMapFrame:GetMapID()
    if not mapID or isSecret(mapID) then return end
    local kind = ServiceNpcPins.mapKind(mapID)
    if not kind or (kind == "zone" and ns.DB.serviceNpcPinsZones ~= true) then return end
    local canvasFrame, cw, ch, cScale = canvasMetrics()
    if not canvasFrame then return end

    local share = ns.Share
    local isOtherSide = share and type(share.IsOtherSide) == "function" and share.IsOtherSide or nil
    local otherMemo = {}
    local function otherSide(entry)
        if not isOtherSide or entry.kind ~= "npc" then return false end
        local known = otherMemo[entry]
        if known == nil then
            local ok, v = pcall(isOtherSide, entry.id)
            known = ok and v == true
            otherMemo[entry] = known
        end
        return known
    end

    local function flightManagedByFlightMap()
        local fm = rawget(_G, "BayzUI_FlightMapDB")
        if type(fm) ~= "table" or fm.worldMapFlights == false then return false end
        local isLoaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or rawget(_G, "IsAddOnLoaded")
        if type(isLoaded) == "function" then
            local ok, loaded = pcall(isLoaded, "BayzUI-FlightMap")
            return ok and loaded == true
        end
        return true
    end
    local skipFlight = flightManagedByFlightMap()
    local skipBattlemaster = false
    if C_GameRules and type(C_GameRules.IsHardcoreActive) == "function" then
        local okRule, hardcore = pcall(C_GameRules.IsHardcoreActive)
        skipBattlemaster = okRule and hardcore == true
    end

    local groups = {}
    local limit = MERGE_PIXELS / cScale
    for _, spot in ipairs(ServiceNpcPins.spotsForMap(mapID)) do
        local svc = spot.svc
        if not (skipFlight and svc.typeKey == "flight") and not (skipBattlemaster and svc.typeKey == "battlemaster")
            and typeEnabled(svc.typeKey) and not otherSide(svc.entry) then
            local px, py = spot.mx * cw, spot.my * ch
            local group
            for _, g in ipairs(groups) do
                if g.typeKey == svc.typeKey and g.detail == svc.detail
                    and math.abs(g.px - px) < limit and math.abs(g.py - py) < limit then
                    group = g
                    break
                end
            end
            if not group then
                group = { typeKey = svc.typeKey, detail = svc.detail, px = px, py = py, mx = spot.mx, my = spot.my,
                    spawn = spot.spawn, list = {}, seen = {} }
                groups[#groups + 1] = group
            end
            if not group.seen[svc] then
                group.seen[svc] = true
                group.list[#group.list + 1] = svc
            end

            if type(spot.spawn) == "table" and spot.spawn.shared == true then group.shared = true end
        end
    end

    local baseLevel = canvasFrame:GetFrameLevel() or 10
    for index, group in ipairs(groups) do
        local pin = obtainPin(index)
        pin:SetParent(canvasFrame)

        pin:SetFrameLevel(baseLevel + 150 + (TYPE_BY_KEY[group.typeKey].order or 0))
        pin.group = group
        paintPin(pin, group)
        anchorPin(pin, canvasFrame, cw, ch, cScale)
        pin:Show()
    end
end

local regroupPending = false
local lastRescaleAt = 0
local REGROUP_DELAY = 0.3

local function regroupWhenSettled()
    local waited = GetTime() - lastRescaleAt
    if waited < REGROUP_DELAY then
        C_Timer.After(REGROUP_DELAY - waited, regroupWhenSettled)
        return
    end
    regroupPending = false
    ServiceNpcPins.refresh()
end

function ServiceNpcPins.rescale()
    if not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    local canvasFrame, cw, ch, cScale = canvasMetrics()
    if not canvasFrame then return end
    local any = false
    for _, pin in ipairs(pins) do
        if pin:IsShown() and pin.group then
            anchorPin(pin, canvasFrame, cw, ch, cScale)
            any = true
        end
    end
    if not any then return end
    lastRescaleAt = GetTime()
    if not regroupPending and C_Timer and C_Timer.After then
        regroupPending = true
        C_Timer.After(REGROUP_DELAY, regroupWhenSettled)
    end
end

ns.RefreshServiceNpcPins = ServiceNpcPins.refresh
ns.RescaleServiceNpcPins = ServiceNpcPins.rescale

local GatherPins = {}
ns.GatherPins = GatherPins

local HERB_ICON = "Interface\\Icons\\INV_Misc_Flower_02"
local ORE_ICON = "Interface\\Icons\\INV_Ore_Copper_01"
local HERB_COLOR = { 0.38, 0.95, 0.55 }
local ORE_COLOR = { 1.00, 0.78, 0.35 }
local GATHER_MAP_SIZE = 12
local GATHER_MINI_SIZE = 14
local MAX_GATHER_MAP = 500
local MAX_GATHER_MINI = 40
local BUCKET = 250
local MINI_OUTDOOR = { [0] = 466 + 2/3, 400, 333 + 1/3, 266 + 2/3, 200, 133 + 1/3 }
local MINI_INDOOR = { [0] = 300, 240, 180, 120, 80, 50 }

local KIND_SWITCH = { herb = "gatherHerbs", ore = "gatherOre" }
local function kindOn(kind)
    local db, key = ns.DB, KIND_SWITCH[kind]
    if not (db and key) then return false end
    if db[key] == nil then return db.gatherPins ~= false end
    return db[key] ~= false
end
GatherPins.KindOn = kindOn

local function gatherOn()
    return ns.DB and (kindOn("herb") or kindOn("ore")) and bzMapOn()
end

local skills = { herb = nil, ore = nil }
local function readSkills()
    skills.herb, skills.ore = nil, nil
    if type(GetProfessions) == "function" and type(GetProfessionInfo) == "function" then
        local list = { pcall(GetProfessions) }
        for i = 2, #list do
            local index = list[i]
            if type(index) == "number" then
                local ok, _, _, rank, _, _, _, skillLine = pcall(GetProfessionInfo, index)
                if ok then
                    if skillLine == 182 then skills.herb = tonumber(rank) or 1 end
                    if skillLine == 186 then skills.ore = tonumber(rank) or 1 end
                end
            end
        end
    end
    if not skills.herb and not skills.ore and type(GetNumSkillLines) == "function" and type(GetSkillLineInfo) == "function" then
        for i = 1, GetNumSkillLines() do
            local ok, name, _, _, rank = pcall(GetSkillLineInfo, i)
            if ok and type(name) == "string" then
                local n = name:lower()
                if n == "약초채집" or n == "herbalism" then skills.herb = tonumber(rank) or 1 end
                if n == "채광" or n == "mining" then skills.ore = tonumber(rank) or 1 end
            end
        end
    end
end

local spotsByContinent
local spotsRev = 0
local SHARED_SAME = 10

local function gridKey(bx, by)
    return (bx + 512) * 1024 + (by + 512)
end

local function addSpot(continent, x, y, spot)
    local grid = spotsByContinent[continent]
    if not grid then grid = {}; spotsByContinent[continent] = grid end
    local key = gridKey(math.floor(x / BUCKET), math.floor(y / BUCKET))
    local cell = grid[key]
    if not cell then cell = {}; grid[key] = cell end
    cell[#cell + 1] = spot
end

local function knownNear(continent, x, y)
    local grid = spotsByContinent[continent]
    if not grid then return false end
    local bx, by = math.floor(x / BUCKET), math.floor(y / BUCKET)
    for dx = -1, 1 do
        for dy = -1, 1 do
            local cell = grid[gridKey(bx + dx, by + dy)]
            if cell then
                for _, s in ipairs(cell) do
                    local ex, ey = s.spawn[2] - x, s.spawn[3] - y
                    if ex * ex + ey * ey <= SHARED_SAME * SHARED_SAME then return true end
                end
            end
        end
    end
    return false
end

local function buildSpots()
    if spotsByContinent then return end
    if ns.EnsureLocations then ns.EnsureLocations() end
    spotsByContinent = {}
    spotsRev = spotsRev + 1
    local herbs, ores = ns.HERB_SKILL_BY_OBJECT or {}, ns.MINE_SKILL_BY_OBJECT or {}
    local entryByID = {}

    local sharedOn = bzMapOn(true)
    for _, e in ipairs(_G.BayzUIMapFinderData or {}) do
        if e.kind == "object" and e.id then
            local kind, need
            if herbs[e.id] then kind, need = "herb", herbs[e.id]
            elseif ores[e.id] then kind, need = "ore", ores[e.id] end
            if kind then
                local spawns = e.spawns
                if not sharedOn and type(e.dataSpawns) == "table" then spawns = e.dataSpawns end
                if type(spawns) == "table" then
                    entryByID[e.id] = entryByID[e.id] or e
                    for _, sp in ipairs(spawns) do
                        local continent, x, y = sp[1], sp[2], sp[3]
                        if type(continent) == "number" and continent >= 0 and type(x) == "number" and type(y) == "number" then

                            addSpot(continent, x, y, { kind = kind, need = need, entry = e, spawn = sp,
                                shared = sp.shared == true or nil })
                        end
                    end
                end
            end
        end
    end

    if not sharedOn then return end
    local share = ns.Share
    local gather = share and share.Data and share.Data().gather
    if type(gather) ~= "table" then return end

    local shipped = share.Seed and share.Seed("gather")
    local fromShipped = {}
    if type(shipped) == "table" then
        local merged = {}
        for objectID, spots in pairs(gather) do merged[objectID] = spots end
        for objectID, spots in pairs(shipped) do
            if type(spots) == "table" and type(objectID) == "number" then
                local mine = merged[objectID]
                if type(mine) ~= "table" then
                    merged[objectID] = spots
                    for _, sp in ipairs(spots) do fromShipped[sp] = true end
                else
                    local list = {}
                    for _, sp in ipairs(mine) do list[#list + 1] = sp end
                    for _, sp in ipairs(spots) do
                        local near = false
                        for _, m in ipairs(mine) do
                            if m[1] == sp[1] and type(m[2]) == "number" and type(sp[2]) == "number"
                                and math.abs(m[2] - sp[2]) < 3 and math.abs(m[3] - sp[3]) < 3 then
                                near = true
                                break
                            end
                        end
                        if not near then
                            list[#list + 1] = sp
                            fromShipped[sp] = true
                        end
                    end
                    merged[objectID] = list
                end
            end
        end
        gather = merged
    end

    local alias = type(ns.GATHER_NODE_ALIAS) == "table" and ns.GATHER_NODE_ALIAS or {}
    for objectID, spots in pairs(gather) do
        local id = alias[objectID] or objectID
        local kind, need
        if herbs[id] then kind, need = "herb", herbs[id]
        elseif ores[id] then kind, need = "ore", ores[id] end
        local e = kind and entryByID[id]
        if e and type(spots) == "table" then
            for _, sp in ipairs(spots) do
                local continent, x, y = sp[1], sp[2], sp[3]
                if type(continent) == "number" and type(x) == "number" and type(y) == "number"
                    and not knownNear(continent, x, y) then
                    addSpot(continent, x, y, { kind = kind, need = need, entry = e, spawn = sp,
                        shared = (sp.shared == true or fromShipped[sp]) or nil })
                end
            end
        end
    end
end

local invalidateMiniCache, syncGatherDriver

function GatherPins.forget()
    spotsByContinent = nil
    invalidateMiniCache()
end

if ns.Share and ns.Share.RegisterCallback then
    local gatherQueued = false
    local lastGatherApplyAt = -1000
    local MIN_GATHER_APPLY_GAP = 30
    local function applyGatherChange()
        gatherQueued = false
        if InCombatLockdown and InCombatLockdown() then
            if C_Timer and C_Timer.After then
                gatherQueued = true
                C_Timer.After(5, applyGatherChange)
            end
            return
        end
        lastGatherApplyAt = (type(GetTime) == "function" and GetTime()) or 0
        spotsByContinent = nil
        invalidateMiniCache()
        syncGatherDriver()
        if WorldMapFrame and WorldMapFrame:IsShown() and GatherPins.refresh then pcall(GatherPins.refresh) end
    end
    ns.Share.RegisterCallback("BayzUI-MapFinder-Gather", function(kinds)
        if type(kinds) ~= "table" or not (kinds.gather or kinds.mapMarks) then return end
        if kinds.mapMarks then
            spotsByContinent = nil
            invalidateMiniCache()
            syncGatherDriver()
            if WorldMapFrame and WorldMapFrame:IsShown() and GatherPins.refresh then pcall(GatherPins.refresh) end
            if GatherPins.updateMinimap then pcall(GatherPins.updateMinimap) end
            return
        end
        if C_Timer and C_Timer.After then
            if not gatherQueued then
                gatherQueued = true
                local now = (type(GetTime) == "function" and GetTime()) or 0
                local delay = 5
                if lastGatherApplyAt > 0 then
                    local remain = (lastGatherApplyAt + MIN_GATHER_APPLY_GAP) - now
                    if remain > delay then delay = remain end
                end
                C_Timer.After(delay, applyGatherChange)
            end
        else
            applyGatherChange()
        end
    end)
end

local function wanted(spot)
    local rank = skills[spot.kind]
    if not rank or not kindOn(spot.kind) then return false end
    return true, rank >= (spot.need or 1)
end

local function spotName(spot)
    return (ns.GetLocalizedEntityName and ns.GetLocalizedEntityName(spot.entry)) or (spot.entry.names and spot.entry.names.enUS) or "?"
end

local function showGatherTooltip(self)
    local list = self.spots
    if not list or #list == 0 then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    local first = list[1]
    local c = first.kind == "herb" and HERB_COLOR or ORE_COLOR
    GameTooltip:SetText(spotName(first), c[1], c[2], c[3])
    local seen = { [spotName(first)] = true }
    for i = 2, math.min(#list, 6) do
        local name = spotName(list[i])
        if not seen[name] then seen[name] = true; GameTooltip:AddLine(name, c[1], c[2], c[3]) end
    end
    local skillName = first.kind == "herb" and (L.herbSkill or "Herbalism") or (L.mineSkill or "Mining")
    local ok = (skills[first.kind] or 0) >= (first.need or 1)
    GameTooltip:AddLine(string.format("%s %d", skillName, first.need or 1), ok and 0.6 or 1, ok and 0.9 or 0.4, ok and 0.6 or 0.4)
    local bonusMap = ns.BLACK_LOTUS_BONUS_OBJECTS
    if bonusMap then
        for _, spot in ipairs(list) do
            if spot.entry and bonusMap[spot.entry.id] then
                GameTooltip:AddLine(L.gatherBlackLotusBonus or "Bonus: 1-3% extra Black Lotus chance", 0.43, 0.91, 0.72)
                break
            end
        end
    end
    GameTooltip:AddLine(L.gatherSpotHint or "A place where it can grow (not always there)", unpack(Theme.muted))
    for _, spot in ipairs(list) do
        if spot.shared then
            GameTooltip:AddLine(L.gatherShared or "Gathered here by an BayzUI user", 0.6, 0.8, 1)
            break
        end
    end
    if self.liveNote then
        GameTooltip:AddLine(self.liveNote, 0.38, 0.90, 0.65)
    end
    if self:GetParent() ~= Minimap then
        GameTooltip:AddLine(L.serviceNpcHint or "Click: set waypoint", unpack(Theme.muted))
    end
    GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
    GameTooltip:Show()
    if _G.BayzUITooltipTagSizer and _G.BayzUITooltipTagSizer.Refit then pcall(_G.BayzUITooltipTagSizer.Refit, GameTooltip) end
end

local itemIcons = {}
local function gatherIcon(spot)
    local byObject = ns.GATHER_ITEM_BY_OBJECT
    local itemID = byObject and spot.entry and byObject[spot.entry.id]
    if itemID then
        local icon = itemIcons[itemID]
        if not icon then
            local fn = (C_Item and C_Item.GetItemIconByID) or (type(GetItemIcon) == "function" and GetItemIcon) or nil
            if fn then
                local ok, v = pcall(fn, itemID)
                if ok and v and not isSecret(v) and (type(v) == "number" or type(v) == "string") then
                    icon = v
                    itemIcons[itemID] = v
                end
            end
        end
        if icon then return icon end
    end
    return spot.kind == "herb" and HERB_ICON or ORE_ICON
end

local function paintGather(pin, spot, size)
    local can = select(2, wanted(spot))
    local c = spot.kind == "herb" and HERB_COLOR or ORE_COLOR
    pin:SetSize(size, size)
    pin.rim:SetSize(size + 2, size + 2)
    pin.rim:SetVertexColor(c[1], c[2], c[3], can and 1 or 0.5)
    pin.icon:SetSize(size - 2, size - 2)
    pin.icon:SetTexture(gatherIcon(spot))
    pin.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    pin.icon:SetDesaturated(not can)
    pin:SetAlpha(can and 1 or 0.55)
end

local function newGatherPin(parent)
    local pin = CreateFrame("Frame", nil, parent)
    if ns.GamePad and ns.GamePad.MapMark then ns.GamePad.MapMark(pin) end
    pin.rim = pin:CreateTexture(nil, "BACKGROUND")
    pin.rim:SetTexture(DISC)
    pin.rim:SetPoint("CENTER")
    pin.icon = pin:CreateTexture(nil, "ARTWORK")
    pin.icon:SetPoint("CENTER")
    if pin.CreateMaskTexture and pin.icon.AddMaskTexture then
        local mask = pin:CreateMaskTexture()
        mask:SetTexture(DISC, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(pin.icon)
        pin.icon:AddMaskTexture(mask)
    end
    pin:EnableMouse(true)
    if parent == Minimap then
        setPropagateClicks(pin, true)
    else

        setPropagateClicks(pin, false)

        pin:SetFrameStrata("HIGH")
        pin:SetScript("OnMouseUp", function(self, button)
            if button ~= "LeftButton" then return end
            local first = self.spots and self.spots[1]
            local sp = first and first.spawn
            if not sp then return end
            local mark = ns.MarkClick
            if mark and mark.clear(sp) then return end
            local name = spotName(first)
            if mark then
                mark.point(sp, name)
                mark.remember(sp)
            elseif ns.ApplyWaypointForSpawn then
                ns.ApplyWaypointForSpawn(sp, name)
            elseif ns.PlanSmartRoute and ns.ProjectSpawnToWorldMapCoords and (not ns.DB or ns.DB.autoWaypoint ~= false) then
                local okP, mID, mx, my = pcall(ns.ProjectSpawnToWorldMapCoords, sp, nil)
                if okP and mID and mx and my then
                    pcall(ns.PlanSmartRoute, mID, mx, my, name)
                end
            end
        end)
    end
    pin:SetScript("OnEnter", showGatherTooltip)
    pin:SetScript("OnLeave", function() GameTooltip:Hide() end)
    pin:HookScript("OnEnter", raisePin)
    pin:HookScript("OnLeave", lowerPin)
    pin:Hide()
    return pin
end

local function betterSpot(a, b)
    local _, canA = wanted(a)
    local _, canB = wanted(b)
    if canA ~= canB then return canA end
    if canA then return (a.need or 1) > (b.need or 1) end
    return (a.need or 1) < (b.need or 1)
end

local mapPins = {}
function GatherPins.hideMap() for _, pin in ipairs(mapPins) do pin:Hide() end end

function GatherPins.refresh()
    GatherPins.hideMap()
    if not gatherOn() or not (skills.herb or skills.ore) then return end
    if not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    local mapID = WorldMapFrame.GetMapID and WorldMapFrame:GetMapID()
    if not mapID or isSecret(mapID) then return end
    local bounds = ns.ZONE_BOUNDS_BY_ID and ns.ZONE_BOUNDS_BY_ID[mapID]
    if not (bounds and bounds.mtype == 3) then return end
    local canvasFrame, cw, ch, cScale = canvasMetrics()
    if not canvasFrame then return end
    buildSpots()
    local grid = spotsByContinent[bounds.mapID]
    if not grid then return end
    local count = 0
    local merged = {}
    local limit = 10 / cScale
    local baseLevel = canvasFrame:GetFrameLevel() or 10
    local liveNodes = ns.LiveNodePins and type(ns.LiveNodePins.GetForMap) == "function"
        and ns.LiveNodePins.GetForMap(mapID) or nil
    local function nearbyLiveNote(mx, my)
        if not liveNodes or #liveNodes == 0 then return nil end
        for i = 1, #liveNodes do
            local ln = liveNodes[i]
            local lk = type(ln.kind) == "string" and ln.kind:lower() or ""
            if lk ~= "f" and lk ~= "fish" then
                local dx, dy = ln.x - mx, ln.y - my
                if dx * dx + dy * dy <= 0.025 * 0.025 then
                    return ns.LiveNodePins.FormatAgeText(ln.age, ln.layer)
                end
            end
        end
        return nil
    end
    for _, cell in pairs(grid) do
        for _, spot in ipairs(cell) do
            local x, y = spot.spawn[2], spot.spawn[3]
            if x >= bounds.xMin and x <= bounds.xMax and y >= bounds.yMin and y <= bounds.yMax and wanted(spot) then
                local mx = (bounds.yMax - y) / (bounds.yMax - bounds.yMin)
                local my = (bounds.xMax - x) / (bounds.xMax - bounds.xMin)
                local px, py = mx * cw, my * ch
                local key = spot.kind .. ":" .. math.floor(px / limit) .. ":" .. math.floor(py / limit)
                local pin = merged[key]
                if pin then
                    pin.spots[#pin.spots + 1] = spot
                    if not pin.liveNote then pin.liveNote = nearbyLiveNote(mx, my) end
                    if betterSpot(spot, pin.spots[1]) then
                        pin.spots[#pin.spots] = pin.spots[1]
                        pin.spots[1] = spot
                        paintGather(pin, spot, GATHER_MAP_SIZE)
                    end
                elseif count < MAX_GATHER_MAP then
                    count = count + 1
                    pin = mapPins[count]
                    if not pin then pin = newGatherPin(canvasFrame); mapPins[count] = pin end
                    pin:SetParent(canvasFrame)
                    pin:SetFrameLevel(baseLevel + 140)
                    pin.spots = { spot }
                    pin.liveNote = nearbyLiveNote(mx, my)
                    pin.px, pin.py = px, py
                    paintGather(pin, spot, GATHER_MAP_SIZE)
                    pin:SetScale(zoomGrow(cScale) / cScale)
                    pin:ClearAllPoints()
                    pin:SetPoint("CENTER", canvasFrame, "TOPLEFT", px / pin:GetScale(), -py / pin:GetScale())
                    pin:Show()
                    merged[key] = pin
                end
            end
        end
    end
end

function GatherPins.rescale()
    if not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    local canvasFrame, _, _, cScale = canvasMetrics()
    if not canvasFrame then return end
    for _, pin in ipairs(mapPins) do
        if pin:IsShown() and pin.px then
            pin:SetScale(zoomGrow(cScale) / cScale)
            pin:ClearAllPoints()
            pin:SetPoint("CENTER", canvasFrame, "TOPLEFT", pin.px / pin:GetScale(), -pin.py / pin:GetScale())
        end
    end
end

local miniPins = {}
local miniSamePlace = {}
local lastMiniCont, lastMiniPx, lastMiniPy, lastMiniRad, lastMiniRot, lastMiniFace, lastMiniHalfW
local lastMiniHerb, lastMiniOre, lastMiniHerbOn, lastMiniOreOn, lastMiniRev
invalidateMiniCache = function()
    lastMiniCont = nil
end
local function hideMini()
    invalidateMiniCache()
    for _, pin in ipairs(miniPins) do pin:Hide() end
end

local gatherDriver = CreateFrame("Frame")
local gatherElapsed = 0
local gatherActive = false
local function gatherOnUpdate(_, elapsed)
    gatherElapsed = gatherElapsed + (elapsed or 0)
    if gatherElapsed < 0.2 then return end
    gatherElapsed = 0
    pcall(GatherPins.updateMinimap)
end
syncGatherDriver = function()
    local want = (gatherOn() and (skills.herb or skills.ore)) and true or false
    if want == gatherActive then return end
    gatherActive = want
    gatherElapsed = 0
    if want then
        gatherDriver:SetScript("OnUpdate", gatherOnUpdate)
    else
        gatherDriver:SetScript("OnUpdate", nil)
        hideMini()
    end
end

local function playerWorld()
    if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition and C_Map.GetWorldPosFromMapPos) then return nil end
    local okMap, mapID = pcall(C_Map.GetBestMapForUnit, "player")
    if not okMap or type(mapID) ~= "number" or isSecret(mapID) then return nil end
    local okPos, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
    if not okPos or not pos then return nil end
    local okWorld, continent, world = pcall(C_Map.GetWorldPosFromMapPos, mapID, pos)
    if not okWorld or type(continent) ~= "number" or type(world) ~= "table" then return nil end
    local x, y = world.x, world.y
    if type(x) ~= "number" or type(y) ~= "number" or isSecret(x) or isSecret(y) then return nil end
    return continent, x, y
end

local function miniRadius()
    if C_Minimap and C_Minimap.GetViewRadius then
        local ok, r = pcall(C_Minimap.GetViewRadius)
        if ok and type(r) == "number" and not isSecret(r) and r > 0 then return r end
    end
    local zoom = Minimap and Minimap.GetZoom and Minimap:GetZoom()
    if type(zoom) ~= "number" or isSecret(zoom) then return nil end
    local indoors = type(IsIndoors) == "function" and IsIndoors() == true
    return (indoors and MINI_INDOOR or MINI_OUTDOOR)[zoom]
end

function GatherPins.updateMinimap()
    syncGatherDriver()
    if not (Minimap and gatherOn() and (skills.herb or skills.ore)) then hideMini() return end
    if type(IsInInstance) == "function" and IsInInstance() then hideMini() return end
    local continent, px, py = playerWorld()
    local radius = miniRadius()
    if not (continent and radius) then hideMini() return end
    buildSpots()
    local grid = spotsByContinent[continent]
    if not grid then hideMini() return end
    local getCVar = (C_CVar and C_CVar.GetCVar) or (type(GetCVar) == "function" and GetCVar) or nil
    local okCVar, rotateValue = false, nil
    if getCVar then okCVar, rotateValue = pcall(getCVar, "rotateMinimap") end
    local rotate = okCVar and rotateValue == "1"
    local facing = 0
    if rotate then
        facing = type(GetPlayerFacing) == "function" and GetPlayerFacing() or nil
        if type(facing) ~= "number" or isSecret(facing) then hideMini() return end
    end
    local halfW = (Minimap:GetWidth() or 0) / 2
    if halfW <= 0 then hideMini() return end

    local pxQ = math.floor(px * 2 + 0.5)
    local pyQ = math.floor(py * 2 + 0.5)
    local faceQ = rotate and math.floor(facing * 100 + 0.5) or 0
    local herbOn, oreOn = kindOn("herb"), kindOn("ore")
    if continent == lastMiniCont and pxQ == lastMiniPx and pyQ == lastMiniPy
        and radius == lastMiniRad and rotate == lastMiniRot and faceQ == lastMiniFace
        and halfW == lastMiniHalfW and skills.herb == lastMiniHerb and skills.ore == lastMiniOre
        and herbOn == lastMiniHerbOn and oreOn == lastMiniOreOn and spotsRev == lastMiniRev then
        return
    end
    lastMiniCont, lastMiniPx, lastMiniPy = continent, pxQ, pyQ
    lastMiniRad, lastMiniRot, lastMiniFace, lastMiniHalfW = radius, rotate, faceQ, halfW
    lastMiniHerb, lastMiniOre, lastMiniHerbOn, lastMiniOreOn, lastMiniRev = skills.herb, skills.ore, herbOn, oreOn, spotsRev

    local cf, sf = math.cos(facing), math.sin(facing)
    local scale = halfW / radius
    local limit = radius * 0.92
    local limitSq = limit * limit
    local count = 0

    local samePlace = miniSamePlace
    for k in pairs(samePlace) do samePlace[k] = nil end
    local cx, cy = math.floor(px / BUCKET), math.floor(py / BUCKET)
    local reach = math.ceil(limit / BUCKET)
    for gx = cx - reach, cx + reach do
        for gy = cy - reach, cy + reach do
            local cell = grid[gridKey(gx, gy)]
            if cell then
                for _, spot in ipairs(cell) do
                    if count >= MAX_GATHER_MINI then break end

                    local sx, sy = spot.spawn[2], spot.spawn[3]
                    local north, east = sx - px, py - sy
                    if north * north + east * east <= limitSq and wanted(spot) then
                        local placeKey = (spot.kind == "herb" and 0 or 1)
                            + ((math.floor(sx / 3) + 16384) * 32768 + (math.floor(sy / 3) + 16384)) * 2
                        local same = samePlace[placeKey]
                        if same then
                            same.spots[#same.spots + 1] = spot
                            if betterSpot(spot, same.spots[1]) then
                                same.spots[#same.spots] = same.spots[1]
                                same.spots[1] = spot
                                paintGather(same, spot, GATHER_MINI_SIZE)
                            end
                        else
                            local ex, ny = east, north
                            if rotate then
                                ex = east * cf + north * sf
                                ny = -east * sf + north * cf
                            end
                            count = count + 1
                            local pin = miniPins[count]
                            if not pin then
                                pin = newGatherPin(Minimap)
                                pin:SetFrameLevel((Minimap:GetFrameLevel() or 1) + 4)
                                miniPins[count] = pin
                            end
                            local spotsTbl = pin.spots
                            if spotsTbl then
                                for j = 2, #spotsTbl do spotsTbl[j] = nil end
                                spotsTbl[1] = spot
                            else
                                pin.spots = { spot }
                            end
                            paintGather(pin, spot, GATHER_MINI_SIZE)
                            pin:ClearAllPoints()
                            pin:SetPoint("CENTER", Minimap, "CENTER", ex * scale, ny * scale)
                            pin:Show()
                            samePlace[placeKey] = pin
                        end
                    end
                end
            end
        end
    end
    for i = count + 1, #miniPins do miniPins[i]:Hide() end
end

for _, event in ipairs({ "PLAYER_LOGIN", "SKILL_LINES_CHANGED", "TRADE_SKILL_LIST_UPDATE", "LEARNED_SPELL_IN_TAB" }) do
    pcall(gatherDriver.RegisterEvent, gatherDriver, event)
end
gatherDriver:SetScript("OnEvent", function()
    pcall(readSkills)
    invalidateMiniCache()
    syncGatherDriver()
    if WorldMapFrame and WorldMapFrame:IsShown() then pcall(GatherPins.refresh) end
end)

local INTERACT_CVARS = {
    SoftTargetInteract = "3",
    SoftTargetIconInteract = "1",
    SoftTargetIconGameObject = "1",
    SoftTargetInteractRange = "30",
}
local SPARKLE_EXTRA_CVARS = {
    outlineModeShowLootEffectWhenDisabled = "1",
    SoftTargetInteractOnlyInRange = "1",
    SoftTargetNameplateInteract = "1",
}
local TRACK_SPELL = { herb = 2383, ore = 2580 }

local function cvarGet(name)
    local fn = (C_CVar and C_CVar.GetCVar) or (type(GetCVar) == "function" and GetCVar) or nil
    if not fn then return nil end
    local ok, v = pcall(fn, name)
    if ok and type(v) == "string" and not (issecretvalue and issecretvalue(v)) then return v end
    return nil
end
local function cvarSet(name, value)
    local fn = (C_CVar and C_CVar.SetCVar) or (type(SetCVar) == "function" and SetCVar) or nil
    if fn then pcall(fn, name, value) end
end
local function isGamepadModeActive()
    if C_GamePad and type(C_GamePad.IsEnabled) == "function" then
        local ok, on = pcall(C_GamePad.IsEnabled)
        if ok and on == true then return true end
    end
    local gp = cvarGet("GamePadEnable")
    return gp == "1"
end
GatherPins.isGamepadModeActive = isGamepadModeActive

local function softTargetGuard()
    local g = rawget(_G, "BayzUI_SoftTargetGuard")
    if type(g) ~= "table" then
        g = { owners = {}, baseline = {} }
        _G.BayzUI_SoftTargetGuard = g
    end
    if type(g.owners) ~= "table" then g.owners = {} end
    if type(g.baseline) ~= "table" then g.baseline = {} end
    return g
end

local function otherSoftTargetClaim(guard, name)
    for owner, claims in pairs(guard.owners) do
        if owner ~= "mapfinder" and type(claims) == "table" and claims[name] ~= nil then
            return claims[name]
        end
    end
    return nil
end

local function applyCVarGroup(group, enable, backup)
    local guard = softTargetGuard()
    if type(guard.owners.mapfinder) ~= "table" then guard.owners.mapfinder = {} end
    local claims = guard.owners.mapfinder
    for name, want in pairs(group) do
        if guard.baseline[name] == nil and backup[name] ~= nil then
            guard.baseline[name] = backup[name]
        end
        local current = cvarGet(name)
        if current ~= nil then
            if enable then
                claims[name] = want
                if guard.baseline[name] == nil then guard.baseline[name] = current end
                if backup[name] == nil then backup[name] = guard.baseline[name] end
                if current ~= want then cvarSet(name, want) end
            else
                claims[name] = nil
                local otherClaim = otherSoftTargetClaim(guard, name)
                if otherClaim ~= nil then
                    if current ~= tostring(otherClaim) then cvarSet(name, otherClaim) end
                    backup[name] = nil
                elseif backup[name] ~= nil or guard.baseline[name] ~= nil then
                    local baseVal = guard.baseline[name] or backup[name]
                    if baseVal ~= nil and current ~= baseVal then cvarSet(name, baseVal) end
                    backup[name] = nil
                    guard.baseline[name] = nil
                end
            end
        elseif not enable then
            claims[name] = nil
        end
    end
end

function GatherPins.applyInteractIcons()
    if not ns.DB or (InCombatLockdown and InCombatLockdown()) then return end
    if type(ns.DB.gatherCVarBackup) ~= "table" then ns.DB.gatherCVarBackup = {} end
    local backup = ns.DB.gatherCVarBackup
    local sparkleOn = ns.DB.lootGatherSparkles == true
    local gatherOn = ns.DB.gatherInteractIcons ~= false and (skills.herb or skills.ore) and true or false
    local gamepadActive = isGamepadModeActive()
    -- Outline sparkle CVar is safe regardless of gamepad mode; SoftTarget CVars yield when Blizzard GamePad mode is active
    applyCVarGroup({ outlineModeShowLootEffectWhenDisabled = SPARKLE_EXTRA_CVARS.outlineModeShowLootEffectWhenDisabled }, sparkleOn, backup)
    applyCVarGroup(INTERACT_CVARS, (not gamepadActive) and (gatherOn or sparkleOn), backup)
    applyCVarGroup({
        SoftTargetInteractOnlyInRange = SPARKLE_EXTRA_CVARS.SoftTargetInteractOnlyInRange,
        SoftTargetNameplateInteract = SPARKLE_EXTRA_CVARS.SoftTargetNameplateInteract,
    }, (not gamepadActive) and sparkleOn, backup)
end

local function trackingEntry(index)
    local a, b, c, d, e, f = C_Minimap.GetTrackingInfo(index)
    if type(a) == "table" then return a.name, a.active, a.spellID end

    return a, c, f
end

function GatherPins.autoTrack()
    if not (ns.DB and ns.DB.gatherAutoTrack ~= false) then return end
    if InCombatLockdown and InCombatLockdown() then return end
    if not (C_Minimap and C_Minimap.GetNumTrackingTypes and C_Minimap.GetTrackingInfo and C_Minimap.SetTracking) then return end

    local spellID = (skills.herb and kindOn("herb") and TRACK_SPELL.herb) or (skills.ore and kindOn("ore") and TRACK_SPELL.ore)
        or (skills.herb and TRACK_SPELL.herb) or (skills.ore and TRACK_SPELL.ore)
    if not spellID then return end
    local spellName = C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(spellID)
    local okCount, count = pcall(C_Minimap.GetNumTrackingTypes)
    for index = 1, (okCount and tonumber(count)) or 0 do
        local ok, name, active, id = pcall(trackingEntry, index)
        if ok and (id == spellID or (spellName and name == spellName)) then
            if not active then pcall(C_Minimap.SetTracking, index, true) end
            return
        end
    end
end

local helperEvents = CreateFrame("Frame")
for _, event in ipairs({ "PLAYER_ENTERING_WORLD", "PLAYER_UNGHOST", "PLAYER_ALIVE", "PLAYER_REGEN_ENABLED", "SKILL_LINES_CHANGED" }) do
    pcall(helperEvents.RegisterEvent, helperEvents, event)
end
local trackedOnce = false
helperEvents:SetScript("OnEvent", function(_, event)
    pcall(readSkills)
    invalidateMiniCache()
    syncGatherDriver()
    if event == "PLAYER_REGEN_ENABLED" then

        pcall(GatherPins.applyInteractIcons)
        return
    end
    pcall(GatherPins.applyInteractIcons)
    if event == "PLAYER_ENTERING_WORLD" then
        if trackedOnce then return end
        trackedOnce = true
    end
    if event == "SKILL_LINES_CHANGED" then return end

    if C_Timer and C_Timer.After then
        C_Timer.After(3, function() pcall(GatherPins.autoTrack) end)
    else
        pcall(GatherPins.autoTrack)
    end
end)

local LiveNodePins = {}
ns.LiveNodePins = LiveNodePins

local LIVE_NODE_MAX_AGE = 1800
local LIVE_NODE_REPORT_COOLDOWN = 120
local LIVE_NODE_PIN_SIZE = 15
local FISH_ICON = "Interface\\Icons\\Trade_Fishing"
local LIVE_GATHER_COLOR = { 0.96, 0.82, 0.32 }
local LIVE_FISH_COLOR = { 0.36, 0.86, 0.96 }

local RARE_GATHER_OBJECTS = {
    [176589] = { kind = "herb", ko = "검은 연꽃", en = "Black Lotus" },
    [566786] = { kind = "herb", ko = "악마현자", en = "Demonsage" },
    [657410] = { kind = "herb", ko = "악마현자", en = "Demonsage" },
    [566788] = { kind = "herb", ko = "악몽풀", en = "Marefoil" },
    [657411] = { kind = "herb", ko = "악몽풀", en = "Marefoil" },
    [176588] = { kind = "herb", ko = "얼음송이", en = "Icecap" },
    [176587] = { kind = "herb", ko = "역병초", en = "Plaguebloom" },
    [176586] = { kind = "herb", ko = "은초롱이", en = "Mountain Silversage" },
    [176640] = { kind = "herb", ko = "은초롱이", en = "Mountain Silversage" },
    [180166] = { kind = "herb", ko = "은초롱이", en = "Mountain Silversage" },
    [176584] = { kind = "herb", ko = "꿈풀", en = "Dreamfoil" },
    [176639] = { kind = "herb", ko = "꿈풀", en = "Dreamfoil" },
    [180168] = { kind = "herb", ko = "꿈풀", en = "Dreamfoil" },
    [176583] = { kind = "herb", ko = "황금 산삼", en = "Golden Sansam" },
    [176638] = { kind = "herb", ko = "황금 산삼", en = "Golden Sansam" },
    [180167] = { kind = "herb", ko = "황금 산삼", en = "Golden Sansam" },
    [142145] = { kind = "herb", ko = "그롬의 피", en = "Gromsblood" },
    [176637] = { kind = "herb", ko = "그롬의 피", en = "Gromsblood" },
    [175404] = { kind = "ore",  ko = "풍부한 토륨 광맥", en = "Rich Thorium Vein" },
    [177388] = { kind = "ore",  ko = "풍부한 토륨 광맥", en = "Rich Thorium Vein" },
    [165658] = { kind = "ore",  ko = "검은무쇠 광맥", en = "Dark Iron Deposit" },
    [2047]   = { kind = "ore",  ko = "진은 광맥", en = "Truesilver Deposit" },
    [150081] = { kind = "ore",  ko = "진은 광맥", en = "Truesilver Deposit" },
    [123309] = { kind = "ore",  ko = "진은 광맥", en = "Truesilver Deposit" },
    [1734]   = { kind = "ore",  ko = "금 광맥", en = "Gold Vein" },
    [150080] = { kind = "ore",  ko = "금 광맥", en = "Gold Vein" },
    [73941]  = { kind = "ore",  ko = "금 광맥", en = "Gold Vein" },
    [1733]   = { kind = "ore",  ko = "은 광맥", en = "Silver Vein" },
    [105569] = { kind = "ore",  ko = "은 광맥", en = "Silver Vein" },
    [2653]   = { kind = "ore",  ko = "은 광맥", en = "Silver Vein" },
    [73940]  = { kind = "ore",  ko = "은 광맥", en = "Silver Vein" },
}
LiveNodePins.RARE_GATHER_OBJECTS = RARE_GATHER_OBJECTS

local liveNodeReportDedupe = {}
local liveNodePins = {}

local function liveNodeEpoch()
    if type(GetServerTime) == "function" then
        local ok, t = pcall(GetServerTime)
        if ok and type(t) == "number" and not isSecret(t) and t > 0 then return t end
    end
    return (type(time) == "function" and time()) or 0
end

local function liveNodeAgeText(age, layer)
    local isKo = ns.activeLocale == "koKR"
    local mins = math.floor(math.max(0, tonumber(age) or 0) / 60)
    local base
    if isKo then
        base = (mins < 1) and "실시간 제보 · 방금" or ("실시간 제보 · " .. mins .. "분 전")
    else
        base = (mins < 1) and "Live report · just now" or ("Live report · " .. mins .. "m ago")
    end
    if layer and layer > 0 then
        base = base .. (isKo and (" · 위상 #" .. layer) or (" · Layer #" .. layer))
    end
    return base
end
LiveNodePins.FormatAgeText = liveNodeAgeText

local function resolveLiveNodeList(mapID)
    if type(mapID) ~= "number" or isSecret(mapID) then return {} end
    local share = ns.Share or _G.BayzUI_Share
    if type(share) ~= "table" or type(share.GetLiveNodes) ~= "function" then return {} end
    local ok, raw = pcall(share.GetLiveNodes, mapID)
    if not ok or type(raw) ~= "table" then return {} end
    local nowTs = liveNodeEpoch()
    local out = {}
    for _, n in ipairs(raw) do
        if type(n) == "table" then
            local x, y = tonumber(n.x), tonumber(n.y)
            local seenAt = tonumber(n.seenAt or n.t or n.time or n.at)
            local age = tonumber(n.age)
            if not age and seenAt and seenAt > 0 then age = math.max(0, nowTs - seenAt) end
            if x and y and x >= 0 and x <= 1 and y >= 0 and y <= 1 and age and age >= 0 and age < LIVE_NODE_MAX_AGE then
                local rawKind = n.kind or n.k or n.type
                local kind = (type(rawKind) == "string" and rawKind ~= "") and rawKind:lower() or "g"
                local objID = tonumber(n.id or n.objectID or n.nodeID)
                local layer = tonumber(n.layer or n.z)
                out[#out + 1] = {
                    kind = kind,
                    id = objID,
                    mapID = mapID,
                    x = x,
                    y = y,
                    age = age,
                    layer = (layer and layer > 0) and math.floor(layer) or nil,
                    name = type(n.name) == "string" and n.name ~= "" and n.name or nil,
                }
            end
        end
    end
    return out
end
LiveNodePins.GetForMap = resolveLiveNodeList

local function isFishLiveKind(k)
    local low = type(k) == "string" and k:lower() or ""
    return low == "f" or low == "fish"
end

local function liveNodeName(node)
    local isKo = ns.activeLocale == "koKR"
    if node.id then
        local rare = RARE_GATHER_OBJECTS[node.id]
        if rare then return isKo and rare.ko or rare.en end
        local idx = ns.EntityIndex and ns.EntityIndex()
        local entry = idx and idx.object and idx.object[node.id]
        if entry then
            local locName = ns.GetLocalizedEntityName and ns.GetLocalizedEntityName(entry)
            if locName and locName ~= "" then return locName end
        end
    end
    if node.name then return node.name end
    if isFishLiveKind(node.kind) then
        return isKo and "낚시 웅덩이" or "Fishing Pool"
    end
    return isKo and "희귀 채집물" or "Rare Gather Node"
end

local function liveNodeIcon(node)
    if isFishLiveKind(node.kind) then return FISH_ICON end
    if node.id then
        local byObject = ns.GATHER_ITEM_BY_OBJECT
        local itemID = byObject and byObject[node.id]
        if itemID then
            local icon = itemIcons[itemID]
            if not icon then
                local fn = (C_Item and C_Item.GetItemIconByID) or (type(GetItemIcon) == "function" and GetItemIcon) or nil
                if fn then
                    local ok, v = pcall(fn, itemID)
                    if ok and v and not isSecret(v) and (type(v) == "number" or type(v) == "string") then
                        icon = v
                        itemIcons[itemID] = v
                    end
                end
            end
            if icon then return icon end
        end
        local rare = RARE_GATHER_OBJECTS[node.id]
        if rare and rare.kind == "ore" then return ORE_ICON end
    end
    return HERB_ICON
end

local function showLiveNodeTooltip(self)
    local node = self.liveNode
    if not node then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    local isFish = isFishLiveKind(node.kind)
    local c = isFish and LIVE_FISH_COLOR or LIVE_GATHER_COLOR
    GameTooltip:SetText(liveNodeName(node), c[1], c[2], c[3])
    GameTooltip:AddLine(liveNodeAgeText(node.age, node.layer), 0.38, 0.90, 0.65)
    if node.id and ns.BLACK_LOTUS_BONUS_OBJECTS and ns.BLACK_LOTUS_BONUS_OBJECTS[node.id] then
        GameTooltip:AddLine(L.gatherBlackLotusBonus or "Bonus: 1-3% extra Black Lotus chance", 0.43, 0.91, 0.72)
    end
    GameTooltip:AddLine(string.format("%.1f, %.1f", node.x * 100, node.y * 100), unpack(Theme.muted))
    GameTooltip:AddLine(L.serviceNpcHint or "Click: set waypoint", unpack(Theme.muted))
    GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
    GameTooltip:Show()
    if _G.BayzUITooltipTagSizer and _G.BayzUITooltipTagSizer.Refit then pcall(_G.BayzUITooltipTagSizer.Refit, GameTooltip) end
end

local function acquireLiveNodePin(parent, index)
    local pin = liveNodePins[index]
    if pin then return pin end
    pin = CreateFrame("Frame", nil, parent)
    if ns.GamePad and ns.GamePad.MapMark then ns.GamePad.MapMark(pin) end
    pin.rim = pin:CreateTexture(nil, "BACKGROUND")
    pin.rim:SetTexture(DISC)
    pin.rim:SetPoint("CENTER")
    pin.icon = pin:CreateTexture(nil, "ARTWORK")
    pin.icon:SetPoint("CENTER")
    if pin.CreateMaskTexture and pin.icon.AddMaskTexture then
        local mask = pin:CreateMaskTexture()
        mask:SetTexture(DISC, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(pin.icon)
        pin.icon:AddMaskTexture(mask)
    end
    pin:EnableMouse(true)
    setPropagateClicks(pin, false)
    pin:SetFrameStrata("HIGH")
    pin:SetScript("OnMouseUp", function(self, button)
        if button ~= "LeftButton" or not self.liveNode then return end
        local n = self.liveNode
        local sp = { -1, n.mapID, n.x, n.y }
        local name = liveNodeName(n)
        if ns.ApplyWaypointForSpawn then
            ns.ApplyWaypointForSpawn(sp, name)
        end
    end)
    pin:SetScript("OnEnter", showLiveNodeTooltip)
    pin:SetScript("OnLeave", function() GameTooltip:Hide() end)
    pin:HookScript("OnEnter", raisePin)
    pin:HookScript("OnLeave", lowerPin)
    pin:Hide()
    liveNodePins[index] = pin
    return pin
end

function LiveNodePins.hide()
    for _, pin in ipairs(liveNodePins) do pin:Hide() end
end

function LiveNodePins.refresh()
    LiveNodePins.hide()
    if not bzMapOn(true) then return end
    if not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    local mapID = WorldMapFrame.GetMapID and WorldMapFrame:GetMapID()
    if not mapID or isSecret(mapID) then return end
    local list = resolveLiveNodeList(mapID)
    if #list == 0 then return end
    local canvasFrame, cw, ch, cScale = canvasMetrics()
    if not canvasFrame then return end
    local baseLevel = canvasFrame:GetFrameLevel() or 10
    for i = 1, math.min(#list, 30) do
        local node = list[i]
        local pin = acquireLiveNodePin(canvasFrame, i)
        local isFish = isFishLiveKind(node.kind)
        local c = isFish and LIVE_FISH_COLOR or LIVE_GATHER_COLOR
        pin:SetParent(canvasFrame)
        pin:SetFrameLevel(baseLevel + 180)
        pin:SetSize(LIVE_NODE_PIN_SIZE, LIVE_NODE_PIN_SIZE)
        pin.rim:SetSize(LIVE_NODE_PIN_SIZE + 3, LIVE_NODE_PIN_SIZE + 3)
        pin.rim:SetVertexColor(c[1], c[2], c[3], 0.95)
        pin.icon:SetSize(LIVE_NODE_PIN_SIZE - 2, LIVE_NODE_PIN_SIZE - 2)
        pin.icon:SetTexture(liveNodeIcon(node))
        pin.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        pin.liveNode = node
        local px, py = node.x * cw, node.y * ch
        pin.px, pin.py = px, py
        pin:SetScale(zoomGrow(cScale) / cScale)
        pin:ClearAllPoints()
        pin:SetPoint("CENTER", canvasFrame, "TOPLEFT", px / pin:GetScale(), -py / pin:GetScale())
        pin:Show()
    end
end

function LiveNodePins.rescale()
    if not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    local canvasFrame, _, _, cScale = canvasMetrics()
    if not canvasFrame then return end
    for _, pin in ipairs(liveNodePins) do
        if pin:IsShown() and pin.px then
            pin:SetScale(zoomGrow(cScale) / cScale)
            pin:ClearAllPoints()
            pin:SetPoint("CENTER", canvasFrame, "TOPLEFT", pin.px / pin:GetScale(), -pin.py / pin:GetScale())
        end
    end
end

function LiveNodePins.OnLootOpened()
    if type(IsInInstance) == "function" and IsInInstance() then return 0 end
    if type(IsFishingLoot) == "function" and IsFishingLoot() then return 0 end
    local share = ns.Share or _G.BayzUI_Share
    if type(share) ~= "table" or type(share.ReportLiveNode) ~= "function" then return 0 end
    if type(GetNumLootItems) ~= "function" or type(GetLootSourceInfo) ~= "function" then return 0 end
    local okCount, count = pcall(GetNumLootItems)
    count = okCount and tonumber(count) or 0
    if isSecret(count) or count <= 0 then return 0 end
    local okMap, mapID = pcall(C_Map and C_Map.GetBestMapForUnit, "player")
    if not okMap or type(mapID) ~= "number" or isSecret(mapID) then return 0 end
    local okPos, pos = pcall(C_Map and C_Map.GetPlayerMapPosition, mapID, "player")
    if not okPos or not pos then return 0 end
    local mx, my = pos.x, pos.y
    if type(pos.GetXY) == "function" then
        local okXY, a, b = pcall(pos.GetXY, pos)
        if okXY then mx, my = a, b end
    end
    if type(mx) ~= "number" or type(my) ~= "number" or isSecret(mx) or isSecret(my) then return 0 end
    local alias = type(ns.GATHER_NODE_ALIAS) == "table" and ns.GATHER_NODE_ALIAS or {}
    local nowClock = (type(GetTime) == "function" and GetTime()) or 0
    local reported = 0
    for slot = 1, math.min(count, 20) do
        local sources = { pcall(GetLootSourceInfo, slot) }
        if sources[1] then
            for i = 2, #sources, 2 do
                local guid = sources[i]
                if type(guid) == "string" and not isSecret(guid) then
                    local kind, _, _, _, zoneUID, objStr = guid:match("^(%a+)%-(%d+)%-(%d+)%-(%d+)%-(%d+)%-(%d+)")
                    if kind == "GameObject" and objStr then
                        local z = tonumber(zoneUID)
                        if z and z > 0 and type(share.SetCurrentLayer) == "function" then
                            pcall(share.SetCurrentLayer, z)
                        end
                        local objID = tonumber(objStr)
                        objID = objID and (alias[objID] or objID) or nil
                        if objID and RARE_GATHER_OBJECTS[objID] then
                            local key = string.format("%d:%d:%d:%d", objID, mapID, math.floor(mx * 100 + 0.5), math.floor(my * 100 + 0.5))
                            if not liveNodeReportDedupe[key] or (nowClock - liveNodeReportDedupe[key]) >= LIVE_NODE_REPORT_COOLDOWN then
                                liveNodeReportDedupe[key] = nowClock
                                pcall(share.ReportLiveNode, "g", objID, mapID, mx, my)
                                reported = reported + 1
                            end
                        end
                    end
                end
            end
        end
    end
    return reported
end

local liveLootFrame = CreateFrame("Frame")
pcall(liveLootFrame.RegisterEvent, liveLootFrame, "LOOT_OPENED")
liveLootFrame:SetScript("OnEvent", function()
    pcall(LiveNodePins.OnLootOpened)
end)

do
    local share = ns.Share or _G.BayzUI_Share
    if type(share) == "table" and type(share.RegisterCallback) == "function" then
        share.RegisterCallback("BayzUI-MapFinder-LiveNodes", function(kinds)
            if type(kinds) ~= "table" then return end
            if kinds.liveNode or kinds.nodes or kinds.H or kinds.gather or kinds.mapMarks or kinds.ephemeral then
                if WorldMapFrame and WorldMapFrame:IsShown() then
                    pcall(LiveNodePins.refresh)
                end
            end
        end)
    end
end

ns.RefreshServiceNpcPins = function()
    ServiceNpcPins.refresh()
    pcall(GatherPins.refresh)
    pcall(LiveNodePins.refresh)
end
ns.RescaleServiceNpcPins = function()
    ServiceNpcPins.rescale()
    pcall(GatherPins.rescale)
    pcall(LiveNodePins.rescale)
end

local QUICK_TYPES = {
    { key = "repair",     lKey = "quickRepair",           tex = "Interface\\Minimap\\Tracking\\Repair",       color = { 0.78, 0.80, 0.86 } },
    { key = "innkeeper",  lKey = "serviceType_innkeeper", tex = "Interface\\Minimap\\Tracking\\Innkeeper",    color = { 0.98, 0.78, 0.35 } },
    { key = "mailbox",    lKey = "quickMailbox",          tex = "Interface\\Minimap\\Tracking\\Mailbox",      color = { 0.90, 0.92, 0.98 } },
    { key = "flight",     lKey = "quickFlight",           tex = "Interface\\Minimap\\Tracking\\FlightMaster", color = { 0.45, 0.90, 0.50 } },
    { key = "banker",     lKey = "quickBanker",           tex = "Interface\\Minimap\\Tracking\\Banker",       color = { 0.98, 0.86, 0.32 } },
    { key = "auctioneer", lKey = "quickAuctioneer",       tex = "Interface\\Minimap\\Tracking\\Auctioneer",   color = { 0.95, 0.74, 0.34 } },
    { key = "trainer",    lKey = "quickTrainer",          tex = "Interface\\Minimap\\Tracking\\Class",        color = { 0.55, 0.78, 1.00 } },
}
ServiceNpcPins.QUICK_TYPES = QUICK_TYPES
ns.QUICK_SERVICE_TYPES = QUICK_TYPES

local QUICK_BY_KEY = {}
for _, q in ipairs(QUICK_TYPES) do QUICK_BY_KEY[q.key] = q end

local CAPITAL_FACTION = {
    [1453] = "Alliance", [1455] = "Alliance", [1457] = "Alliance",
    [1454] = "Horde",    [1456] = "Horde",    [1458] = "Horde",
}

local PROF_SKILL_LINES = {
    [171] = "alchemy", [164] = "blacksmithing", [333] = "enchanting", [202] = "engineering",
    [182] = "herbalism", [165] = "leatherworking", [186] = "mining", [393] = "skinning",
    [197] = "tailoring", [185] = "cooking", [356] = "fishing", [129] = "firstAid",
}

local function detectPlayerProfessions()
    local learned = {}
    if type(GetProfessions) == "function" and type(GetProfessionInfo) == "function" then
        local list = { pcall(GetProfessions) }
        for i = 2, #list do
            local idx = list[i]
            if type(idx) == "number" then
                local ok, _, _, _, _, _, _, skillLine = pcall(GetProfessionInfo, idx)
                if ok and PROF_SKILL_LINES[skillLine] then
                    learned[PROF_SKILL_LINES[skillLine]] = true
                end
            end
        end
    end
    return learned
end

local function spawnWorldCoords(sp)
    if type(sp) ~= "table" then return nil end
    local panel = ns.EntityExplorerPanel
    if panel and type(panel.spawnWorldPosition) == "function" then
        local ok, inst, wx, wy = pcall(panel.spawnWorldPosition, sp)
        if ok and type(inst) == "number" and type(wx) == "number" and type(wy) == "number" then
            return inst, wx, wy
        end
    end
    local instID = sp[1]
    if instID == -1 then
        local b = ns.ZONE_BOUNDS_BY_ID and ns.ZONE_BOUNDS_BY_ID[sp[2]]
        if b and b.xMax and type(sp[3]) == "number" and type(sp[4]) == "number" then
            return b.mapID, b.xMax - sp[4] * (b.xMax - b.xMin), b.yMax - sp[3] * (b.yMax - b.yMin)
        end
        return nil
    end
    if type(instID) == "number" and type(sp[2]) == "number" and type(sp[3]) == "number" then
        return instID, sp[2], sp[3]
    end
    return nil
end

local function isHostileCapitalPoint(inst, wx, wy, playerFac)
    if playerFac ~= "Alliance" and playerFac ~= "Horde" then return false end
    local boundsMap = ns.ZONE_BOUNDS_BY_ID
    if type(boundsMap) ~= "table" then return false end
    for mapID, fac in pairs(CAPITAL_FACTION) do
        if fac ~= playerFac then
            local b = boundsMap[mapID]
            if b and b.mapID == inst and wx >= b.xMin and wx <= b.xMax and wy >= b.yMin and wy <= b.yMax then
                return true
            end
        end
    end
    return false
end

local function quickServiceTier(svc, quickKey, playerClass, learnedProfs)
    if quickKey == "trainer" then
        if svc.typeKey == "classTrainer" then
            if playerClass and svc.detail == playerClass then return 0 end
            if svc.detail == nil then return 1 end
            return 2
        elseif svc.typeKey == "profTrainer" then
            if svc.detail and learnedProfs[svc.detail] then return 1 end
            return 2
        end
        return nil
    end
    if svc.typeKey == quickKey then return 0 end
    return nil
end

local function resolveCurrentPlayerPos()
    local pMapID
    if C_Map and type(C_Map.GetBestMapForUnit) == "function" then
        local okM, m = pcall(C_Map.GetBestMapForUnit, "player")
        if okM and type(m) == "number" and not isSecret(m) then pMapID = m end
    end
    local panel = ns.EntityExplorerPanel
    if panel and type(panel.resolvePlayerWorldPosition) == "function" then
        local okW, inst, wx, wy = pcall(panel.resolvePlayerWorldPosition)
        if okW and type(inst) == "number" and type(wx) == "number" and type(wy) == "number" then
            return inst, wx, wy, pMapID
        end
    end
    local c, x, y = playerWorld()
    if c and x and y then return c, x, y, pMapID end
    return nil, nil, nil, pMapID
end

function ServiceNpcPins.FindNearest(quickKey, opts)
    local qDef = QUICK_BY_KEY[quickKey]
    if not qDef then return nil, "unknown_type" end
    local qLabel = (L and L[qDef.lKey]) or quickKey

    local playerFac = type(opts) == "table" and opts.faction or nil
    if not playerFac and type(UnitFactionGroup) == "function" then
        local okF, f = pcall(UnitFactionGroup, "player")
        if okF and type(f) == "string" and not isSecret(f) then playerFac = f end
    end
    local playerClass = type(opts) == "table" and opts.playerClass or nil
    if not playerClass and type(UnitClass) == "function" then
        local okC, _, cls = pcall(UnitClass, "player")
        if okC and type(cls) == "string" and not isSecret(cls) then playerClass = cls end
    end
    local learnedProfs = (quickKey == "trainer") and detectPlayerProfessions() or {}

    local pInst, pwx, pwy, pMapID = resolveCurrentPlayerPos()
    if type(opts) == "table" then
        if type(opts.continent) == "number" and type(opts.x) == "number" and type(opts.y) == "number" then
            pInst, pwx, pwy = opts.continent, opts.x, opts.y
        end
        if type(opts.mapID) == "number" then pMapID = opts.mapID end
    end
    local viewMapID = pMapID
    if not viewMapID and WorldMapFrame and WorldMapFrame.GetMapID then
        local okV, m = pcall(WorldMapFrame.GetMapID, WorldMapFrame)
        if okV and type(m) == "number" and not isSecret(m) then viewMapID = m end
    end
    local viewBounds = viewMapID and ns.ZONE_BOUNDS_BY_ID and ns.ZONE_BOUNDS_BY_ID[viewMapID] or nil
    if not pInst and viewBounds and type(viewBounds.mapID) == "number" then
        pInst = viewBounds.mapID
        pwx = (viewBounds.xMin + viewBounds.xMax) / 2
        pwy = (viewBounds.yMin + viewBounds.yMax) / 2
    end

    local share = ns.Share
    local isOtherSide = share and type(share.IsOtherSide) == "function" and share.IsOtherSide or nil
    local project = ns.ProjectSpawnToWorldMapCoords

    local bestSvc, bestSpawn, bestSpawnIdx
    local bestRoleTier, bestContTier, bestDistSq = math.huge, math.huge, math.huge

    for _, svc in ipairs(ServiceNpcPins.buildServiceList()) do
        local roleTier = quickServiceTier(svc, quickKey, playerClass, learnedProfs)
        if roleTier ~= nil then
            local e = svc.entry
            local blocked = false
            if e.kind == "npc" then
                if isOtherSide then
                    local okS, enemy = pcall(isOtherSide, e.id)
                    if okS and enemy == true then blocked = true end
                end
                local rawFac = rawget(e, "faction")
                if not blocked and (rawFac == "Alliance" or rawFac == "Horde")
                    and (playerFac == "Alliance" or playerFac == "Horde") and rawFac ~= playerFac then
                    blocked = true
                end
            end
            if not blocked then
                local spawns = e.spawns
                if type(spawns) == "table" then
                    for spIdx = 1, #spawns do
                        local sp = spawns[spIdx]
                        local sInst, swx, swy = spawnWorldCoords(sp)
                        if sInst and swx and swy and not isHostileCapitalPoint(sInst, swx, swy, playerFac) then
                            local contTier = (pInst ~= nil and sInst == pInst) and 0 or 1
                            local dSq
                            if contTier == 0 and pwx and pwy then
                                local dx, dy = swx - pwx, swy - pwy
                                dSq = dx * dx + dy * dy
                            else
                                dSq = 0
                            end
                            local better = false
                            if contTier < bestContTier then
                                better = true
                            elseif contTier == bestContTier then
                                if roleTier < bestRoleTier then
                                    better = true
                                elseif roleTier == bestRoleTier and dSq < bestDistSq then
                                    better = true
                                end
                            end
                            if better then
                                bestSvc, bestSpawn, bestSpawnIdx = svc, sp, spIdx
                                bestRoleTier, bestContTier, bestDistSq = roleTier, contTier, dSq
                            end
                        end
                    end
                end
            end
        end
    end

    if not (bestSvc and bestSpawn) then
        local msg = string.format(L.quickNotFoundFmt or "No nearby %s found.", qLabel)
        if ns.ChatPrint then ns.ChatPrint(msg) end
        return nil, "not_found"
    end

    local destMapID, mx, my, zKey
    if project then
        local okP, mID, x, y, k = pcall(project, bestSpawn, nil)
        if okP then destMapID, mx, my, zKey = mID, x, y, k end
    end
    local distYards = (bestContTier == 0 and bestDistSq < math.huge) and math.floor(math.sqrt(bestDistSq) + 0.5) or nil
    local entry = bestSvc.entry
    local npcName = (ns.GetLocalizedEntityName and ns.GetLocalizedEntityName(entry))
        or (ns.EntryEnglishName and ns.EntryEnglishName(entry))
        or qLabel
    local zoneName = (zKey and ns.FormatLocalizedZoneName and ns.FormatLocalizedZoneName(zKey)) or ""
    if zoneName == "" and destMapID and C_Map and C_Map.GetMapInfo then
        local okInfo, info = pcall(C_Map.GetMapInfo, destMapID)
        if okInfo and type(info) == "table" and type(info.name) == "string" then zoneName = info.name end
    end

    local arrowLabel
    if distYards then
        local ydFmt = ns.activeLocale == "koKR" and "%d야드" or "%d yd"
        arrowLabel = string.format("[%s] %s (%s)", qLabel, npcName, string.format(ydFmt, distYards))
    else
        arrowLabel = string.format("[%s] %s", qLabel, npcName)
    end

    ns.selectedEntity = entry
    ns.selectedSpawnIdx = bestSpawnIdx or 1

    local routed = false
    if destMapID and mx and my and ns.PlanSmartRoute then
        routed = ns.PlanSmartRoute(destMapID, mx, my, arrowLabel)
    end
    if not routed and ns.ApplyWaypointForSpawn then
        ns.ApplyWaypointForSpawn(bestSpawn, arrowLabel, "BayzUI - Map Finder", true)
    end
    if ns.RefreshMapPins and WorldMapFrame and WorldMapFrame:IsShown() then
        pcall(ns.RefreshMapPins)
    end

    local feedback
    if distYards then
        feedback = string.format(L.quickFoundFmt or "Nearest %s: %s · %s (%d yd)", qLabel, npcName, zoneName, distYards)
    else
        feedback = string.format(L.quickFoundNoDistFmt or "Nearest %s: %s · %s", qLabel, npcName, zoneName)
    end
    if ns.SetSearchStatusText then pcall(ns.SetSearchStatusText, feedback) end
    if ns.ChatPrint and not (type(opts) == "table" and opts.silent) then
        ns.ChatPrint(feedback)
    end

    return {
        entry = entry,
        spawn = bestSpawn,
        spawnIdx = bestSpawnIdx,
        mapID = destMapID,
        x = mx,
        y = my,
        distYards = distYards,
        name = npcName,
        zoneName = zoneName,
        label = arrowLabel,
        typeKey = bestSvc.typeKey,
    }
end

ns.FindNearestServiceNpc = ServiceNpcPins.FindNearest
