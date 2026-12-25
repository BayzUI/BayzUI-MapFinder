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
local type, pairs, ipairs, tonumber, tostring, pcall = type, pairs, ipairs, tonumber, tostring, pcall

local QuestLogPins = ns.QuestLogPins or {}
ns.QuestLogPins = QuestLogPins

local L = ns.L
local Theme = ns.Theme

local ICON_READY = "Interface\\GossipFrame\\ActiveQuestIcon"
local ICON_ACTIVE = "Interface\\GossipFrame\\IncompleteQuestIcon"
local MERGE_PIXELS = 12

local pins = {}
local questIndex
local npcBySpot
local entryByKey

local function isSecret(v) return issecretvalue and issecretvalue(v) end

local function spotKeyCoords(m, x, y)
    if type(x) ~= "number" or type(y) ~= "number" then return nil end
    x, y = math.floor(x + 0.5), math.floor(y + 0.5)
    if type(m) == "number" and m >= 0 and m < 524288 and m == math.floor(m)
        and x >= -65536 and x < 65536 and y >= -65536 and y < 65536 then
        return (m * 131072 + x + 65536) * 131072 + y + 65536
    end
    return tostring(m) .. ":" .. x .. ":" .. y
end

local function spotKey(sp)
    if type(sp) ~= "table" then return nil end
    return spotKeyCoords(sp[1], sp[2], sp[3])
end

local sfind, ssub = string.find, string.sub
local function scanPackedSpotKeys(raw, onKey)
    local pos, len = 1, #raw
    while pos <= len do
        local open = sfind(raw, "{", pos, true)
        if not open then break end
        local c1 = sfind(raw, ",", open + 1, true)
        local c2 = c1 and sfind(raw, ",", c1 + 1, true)
        local c3 = c2 and sfind(raw, ",", c2 + 1, true)
        local close = c3 and sfind(raw, "}", c3 + 1, true)
        if not close then break end
        local key = spotKeyCoords(
            tonumber(ssub(raw, open + 1, c1 - 1)),
            tonumber(ssub(raw, c1 + 1, c2 - 1)),
            tonumber(ssub(raw, c2 + 1, c3 - 1))
        )
        if key then onKey(key) end
        pos = close + 1
    end
end

function ns.QuestLevelPrefix(questID)
    local level
    if C_QuestLog and C_QuestLog.GetLogIndexForQuestID and C_QuestLog.GetInfo then
        local okIndex, index = pcall(C_QuestLog.GetLogIndexForQuestID, questID)
        if okIndex and type(index) == "number" and not isSecret(index) then
            local okInfo, info = pcall(C_QuestLog.GetInfo, index)
            if okInfo and type(info) == "table" then level = info.level end
        end
    end
    if (type(level) ~= "number" or level <= 0) and C_QuestLog and C_QuestLog.GetQuestDifficultyLevel then
        local ok, l = pcall(C_QuestLog.GetQuestDifficultyLevel, questID)
        if ok then level = l end
    end
    if type(level) ~= "number" or isSecret(level) or level <= 0 then return "" end

    local suffix = ""
    if C_QuestLog and C_QuestLog.GetQuestTagInfo then
        local okTag, tag = pcall(C_QuestLog.GetQuestTagInfo, questID)
        if okTag and type(tag) == "table" then
            local tagID, tagName = tag.tagID, tag.tagName
            if isSecret(tagID) then tagID = nil end
            if isSecret(tagName) then tagName = nil end
            if tagID == 81 or (tagName and tagName == _G.LFG_TYPE_DUNGEON) then
                suffix = "D"
            elseif tagID == 62 or (tagName and tagName == _G.LFG_TYPE_RAID) then
                suffix = "R"
            elseif tagID == 41 or (tagName and tagName == _G.PVP) then
                suffix = "P"
            elseif tagID or tagName then
                suffix = "+"
            end
        end
    end
    return "[" .. level .. suffix .. "] "
end

local function ensureNpcBySpot()
    if npcBySpot then return npcBySpot end
    if not questIndex then return nil end
    local index = ns.EntityIndex and ns.EntityIndex()
    local data = _G.BayzUIMapFinderData or {}
    local wantedSpots, questRawToKey = {}, {}
    local hasUnpackedQuest = false
    local getPacked = ns.EntryPackedSpawns
    for _, q in pairs(questIndex) do
        local pk = getPacked and getPacked(q) or rawget(q, "packedSpawns")
        if type(pk) == "string" and pk ~= "" then
            local pos, len = 1, #pk
            while pos <= len do
                local open = sfind(pk, "{", pos, true)
                if not open then break end
                local c1 = sfind(pk, ",", open + 1, true)
                local c2 = c1 and sfind(pk, ",", c1 + 1, true)
                local c3 = c2 and sfind(pk, ",", c2 + 1, true)
                local close = c3 and sfind(pk, "}", c3 + 1, true)
                if not close then break end
                local k = spotKeyCoords(
                    tonumber(ssub(pk, open + 1, c1 - 1)),
                    tonumber(ssub(pk, c1 + 1, c2 - 1)),
                    tonumber(ssub(pk, c2 + 1, c3 - 1))
                )
                if k then
                    wantedSpots[k] = true
                    questRawToKey[ssub(pk, open + 1, c3 - 1)] = k
                end
                pos = close + 1
            end
        else
            local sp = rawget(q, "spawns")
            if type(sp) == "table" then
                for i = 1, #sp do
                    local key = spotKey(sp[i])
                    if key then
                        wantedSpots[key] = true
                        hasUnpackedQuest = true
                    end
                end
            end
        end
    end
    local bySpot = {}
    if next(wantedSpots) ~= nil then
        local function scanNpc(e)
            local pk = getPacked and getPacked(e) or rawget(e, "packedSpawns")
            if type(pk) == "string" and pk ~= "" then
                if not hasUnpackedQuest then
                    local pos, len = 1, #pk
                    while pos <= len do
                        local open = sfind(pk, "{", pos, true)
                        if not open then break end
                        local c1 = sfind(pk, ",", open + 1, true)
                        local c2 = c1 and sfind(pk, ",", c1 + 1, true)
                        local c3 = c2 and sfind(pk, ",", c2 + 1, true)
                        local close = c3 and sfind(pk, "}", c3 + 1, true)
                        if not close then break end
                        local k = questRawToKey[ssub(pk, open + 1, c3 - 1)]
                        if k and not bySpot[k] then bySpot[k] = e end
                        pos = close + 1
                    end
                else
                    scanPackedSpotKeys(pk, function(k)
                        if wantedSpots[k] and not bySpot[k] then bySpot[k] = e end
                    end)
                end
            else
                local sp = rawget(e, "spawns")
                if type(sp) == "table" then
                    for i = 1, #sp do
                        local key = spotKey(sp[i])
                        if key and wantedSpots[key] and not bySpot[key] then bySpot[key] = e end
                    end
                end
            end
        end
        local npcs = index and index.npc
        if npcs then
            for _, e in pairs(npcs) do scanNpc(e) end
        else
            for i = 1, #data do
                local e = data[i]
                if type(e) == "table" and e.kind == "npc" then scanNpc(e) end
            end
        end
    end
    npcBySpot = bySpot
    return bySpot
end

function QuestLogPins.buildIndexes()
    if questIndex then return end
    if InCombatLockdown and InCombatLockdown() then return end
    local index = ns.EntityIndex and ns.EntityIndex()
    local quests, byKey = index and index.quest or {}, {}
    if index then
        setmetatable(byKey, { __index = function(_, key)
            local kind, id = key:match("^(%a+):(%d+)$")
            if kind == "npc" or kind == "object" then return index[kind][tonumber(id)] end
        end })
    else
        local data = _G.BayzUIMapFinderData or {}
        local hasSpawns = ns.HasEntrySpawns
        for _, e in ipairs(data) do
            if (e.kind == "npc" or e.kind == "object") and e.id and (hasSpawns and hasSpawns(e) or e.spawns) then
                local k = e.kind .. ":" .. e.id
                if not byKey[k] then byKey[k] = e end
            elseif e.kind == "quest" and e.id then
                quests[e.id] = e
            end
        end
    end
    questIndex, npcBySpot, entryByKey = quests, nil, byKey
end

local turnInCache = {}

function QuestLogPins.turnInSpawns(entry)
    local cached = turnInCache[entry]
    if cached then return cached end
    local spawns = entry.spawns

    if entry.kind == "quest" and type(entry.flags) == "number" and entry.flags % 2 == 1 then
        cached = { spawns = spawns, sure = true }
        turnInCache[entry] = cached
        return cached
    end
    local n = #spawns
    local result = spawns
    if n >= 2 and n % 2 == 0 then
        local bySpot = ensureNpcBySpot()
        local npcCount = 0
        for _, sp in ipairs(spawns) do
            local key = spotKey(sp)
            if key and bySpot and bySpot[key] then npcCount = npcCount + 1 end
        end
        local allNpc = npcCount == n
        local noNpc = npcCount == 0
        if allNpc or noNpc then
            result = {}
            for i = n / 2 + 1, n do result[#result + 1] = spawns[i] end
        end
    end

    local unique = {}
    for _, sp in ipairs(result) do unique[spotKey(sp) or tostring(sp)] = true end
    local uniqueCount = 0
    for _ in pairs(unique) do uniqueCount = uniqueCount + 1 end
    cached = { spawns = result, sure = (result ~= spawns) or uniqueCount <= 1 }
    turnInCache[entry] = cached
    return cached
end

local function starterStore()
    if not ns.DB then return nil end
    if type(ns.DB.questStarters) ~= "table" then ns.DB.questStarters = {} end
    return ns.DB.questStarters
end

local function guidToStarter(guid)
    if type(guid) ~= "string" or isSecret(guid) then return nil end
    local unitType, _, _, _, _, id = strsplit("-", guid)
    id = tonumber(id)
    if not id then return nil end
    if unitType == "Creature" or unitType == "Vehicle" then return "npc:" .. id end
    if unitType == "GameObject" then return "object:" .. id end
    return nil
end

local function currentStarter()
    for _, unit in ipairs({ "questnpc", "npc" }) do
        local ok, guid = pcall(UnitGUID, unit)
        if ok then
            local starter = guidToStarter(guid)
            if starter then return starter end
        end
    end
    return nil
end

local NO_SPOTS = {}

function QuestLogPins.spotsFor(entry, questID)
    local info = QuestLogPins.turnInSpawns(entry)
    if info.sure then return info.spawns end
    local store = starterStore()
    local starter = store and store[questID]
    local giver = type(starter) == "string" and entryByKey[starter]
    if not (giver and giver.spawns) then return NO_SPOTS end
    local giverSpots = {}
    for _, sp in ipairs(giver.spawns) do
        local key = spotKey(sp)
        if key then giverSpots[key] = true end
    end
    local kept = {}
    for _, sp in ipairs(info.spawns) do
        if not giverSpots[spotKey(sp) or ""] then kept[#kept + 1] = sp end
    end
    if #kept == 0 then return info.spawns end
    return kept
end

function QuestLogPins.turnInSpotsForQuest(questID)
    QuestLogPins.buildIndexes()
    local entry = questIndex and questIndex[questID]
    if not (entry and entry.spawns) then return nil end
    return QuestLogPins.spotsFor(entry, questID)
end

function QuestLogPins.turnInNameAt(sp)
    QuestLogPins.buildIndexes()
    local key = spotKey(sp)
    local bySpot = key and ensureNpcBySpot()
    local npc = bySpot and bySpot[key]
    local name = npc and ns.GetLocalizedEntityName and ns.GetLocalizedEntityName(npc)
    return type(name) == "string" and name ~= "" and name or nil
end

function QuestLogPins.questEntry(questID)
    QuestLogPins.buildIndexes()
    return questIndex and questIndex[questID] or nil
end

function QuestLogPins.questSpots(questID)
    QuestLogPins.buildIndexes()
    local entry = questIndex and questIndex[questID]
    return entry and entry.spawns or nil
end

function QuestLogPins.isQuestComplete(questID, legacyComplete)
    if C_QuestLog then
        if C_QuestLog.ReadyForTurnIn then
            local ok, ready = pcall(C_QuestLog.ReadyForTurnIn, questID)
            if ok and ready == true then return true end
        end
        if C_QuestLog.IsComplete then
            local ok, done = pcall(C_QuestLog.IsComplete, questID)
            if ok and type(done) == "boolean" then return done end
        end
    end
    return legacyComplete == 1 or legacyComplete == true
end

function QuestLogPins.collectQuests()
    local list = {}
    local seen = {}
    local function add(questID, title, legacyComplete)
        questID = tonumber(questID)
        if not questID or questID <= 0 or seen[questID] or isSecret(questID) then return end
        seen[questID] = true
        list[#list + 1] = { id = questID, title = title, complete = QuestLogPins.isQuestComplete(questID, legacyComplete) }
    end
    if C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo then
        local ok, count = pcall(C_QuestLog.GetNumQuestLogEntries)
        if ok and type(count) == "number" then
            for index = 1, count do
                local okInfo, info = pcall(C_QuestLog.GetInfo, index)
                if okInfo and type(info) == "table" and not info.isHeader and not info.isHidden then
                    add(info.questID, info.title)
                end
            end
            return list
        end
    end
    if type(GetNumQuestLogEntries) == "function" and type(GetQuestLogTitle) == "function" then
        local count = GetNumQuestLogEntries()
        for index = 1, tonumber(count) or 0 do
            local title, _, _, isHeader, _, isComplete, _, questID = GetQuestLogTitle(index)
            if not isHeader then add(questID, title, isComplete) end
        end
    end
    return list
end

function QuestLogPins.canvas()
    return (WorldMapFrame and WorldMapFrame.GetCanvas and WorldMapFrame:GetCanvas())
        or (_G.BayzUIWorldMapDock and _G.BayzUIWorldMapDock:GetCanvas())
        or WorldMapFrame
end

local lastPinSpawn
local function hasUserWaypoint()
    if not (C_Map and C_Map.HasUserWaypoint) then return false end
    local ok, has = pcall(C_Map.HasUserWaypoint)
    return ok and has == true
end

local function clearPinWaypoint(sp)
    if not (sp and lastPinSpawn == sp) then return false end
    lastPinSpawn = nil
    local api = _G.BayzUIMapFinderAPI
    local guided = api and type(api.HasPoint) == "function" and api.HasPoint() == true
    if not (guided or hasUserWaypoint()) then return false end
    if api and type(api.ClearPoint) == "function" then pcall(api.ClearPoint) end
    if C_Map and C_Map.ClearUserWaypoint then pcall(C_Map.ClearUserWaypoint) end
    return true
end

local function rememberPinWaypoint(sp)
    lastPinSpawn = sp
end

local function pointAtPin(sp, label)
    local api = _G.BayzUIMapFinderAPI
    if api and type(api.ClearPoint) == "function" then pcall(api.ClearPoint) end
    if api and type(api.PointAtSpawn) == "function" then
        local text = label or ""
        local shown = {
            kind = "npc",
            names = setmetatable({}, { __index = function() return text end }),
            spawns = { sp },
        }
        pcall(api.PointAtSpawn, shown, 1)
    end
    if ns.ApplyWaypointForSpawn then ns.ApplyWaypointForSpawn(sp, label or "") end
end

ns.MarkClick = {
    point = pointAtPin,
    clear = clearPinWaypoint,
    remember = rememberPinWaypoint,
}

function QuestLogPins.obtainPin(index)
    local pin = pins[index]
    if pin then return pin end
    local canvasFrame = QuestLogPins.canvas()
    pin = CreateFrame("Button", nil, canvasFrame)
    if ns.GamePad and ns.GamePad.MapMark then ns.GamePad.MapMark(pin) end
    pin:EnableMouse(true)
    pin:RegisterForClicks("LeftButtonUp")
    setPropagateClicks(pin, false)
    pin:SetSize(15, 15)
    pin:SetFrameStrata("HIGH")

    local disc = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
    pin.rim = pin:CreateTexture(nil, "BACKGROUND", nil, 0)
    pin.rim:SetTexture(disc)
    pin.rim:SetPoint("CENTER")
    pin.rim:SetSize(16, 16)
    pin.rim:SetVertexColor(0.95, 0.85, 0.45, 0.95)
    pin.back = pin:CreateTexture(nil, "BACKGROUND", nil, 1)
    pin.back:SetTexture(disc)
    pin.back:SetPoint("CENTER")
    pin.back:SetSize(14, 14)
    pin.back:SetVertexColor(0.08, 0.06, 0.04, 0.92)
    pin.icon = pin:CreateTexture(nil, "ARTWORK")
    pin.icon:SetPoint("CENTER")
    pin.icon:SetSize(12, 12)
    pin:SetScript("OnEnter", function(self)
        local group = self.group
        if not group then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(group.npcName or (L.title or "BayzUI - Map Finder"), unpack(Theme.accent))
        for _, quest in ipairs(group.quests) do
            local state = quest.complete and ("|cff40ff59" .. L.questPinReady .. "|r") or ("|cffa7b9c5" .. L.questPinActive .. "|r")
            GameTooltip:AddLine(ns.QuestLevelPrefix(quest.id) .. (quest.title or ("#" .. quest.id)) .. "  " .. state, 0.929, 0.957, 0.969, true)
        end
        GameTooltip:AddLine(L.questPinHint, Theme.muted[1], Theme.muted[2], Theme.muted[3], true)
        GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
        GameTooltip:Show()
        if _G.BayzUITooltipTagSizer and _G.BayzUITooltipTagSizer.Refit then pcall(_G.BayzUITooltipTagSizer.Refit, GameTooltip) end
    end)
    pin:SetScript("OnLeave", function() GameTooltip:Hide() end)
    pin:HookScript("OnEnter", raisePin)
    pin:HookScript("OnLeave", lowerPin)
    pin:SetScript("OnClick", function(self)
        local group = self.group
        if not group then return end
        local sp = group.spawn
        if clearPinWaypoint(sp) then return end
        if sp then
            local q = group.quests and group.quests[1]
            pointAtPin(sp, group.npcName or (q and q.title) or "")
            rememberPinWaypoint(sp)
        end
    end)
    if ns.PassMapRightClicks then ns.PassMapRightClicks(pin) end
    pins[index] = pin
    return pin
end

function QuestLogPins.hideAll()
    for _, pin in ipairs(pins) do pin:Hide() end
end

function QuestLogPins.refresh()
    QuestLogPins.hideAll()

    if ns.IsQuestAddonActive and ns.IsQuestAddonActive() then return end
    if not (ns.DB and ns.DB.questLogPins ~= false) or not bzMapOn() then return end
    if not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    local project = ns.ProjectSpawnToWorldMapCoords
    if not project then return end
    local mapID = WorldMapFrame.GetMapID and WorldMapFrame:GetMapID()
    if not mapID or isSecret(mapID) then return end
    local canvasFrame = QuestLogPins.canvas()
    local cw, ch = canvasFrame:GetWidth(), canvasFrame:GetHeight()
    if not cw or not ch or cw <= 0 or ch <= 0 then return end
    local cScale = (WorldMapFrame.GetCanvasScale and WorldMapFrame:GetCanvasScale()) or 1
    if not cScale or cScale <= 0 then cScale = 1 end

    QuestLogPins.buildIndexes()
    if not questIndex then return end
    local showAll = ns.DB.questLogPinsAll == true
    local groups = {}
    for _, quest in ipairs(QuestLogPins.collectQuests()) do
        local entry = (quest.complete or showAll) and questIndex[quest.id]
        if entry and entry.spawns then
            if not quest.title or quest.title == "" or isSecret(quest.title) then
                quest.title = ns.GetLocalizedEntityName and ns.GetLocalizedEntityName(entry) or nil
            end
            local seenSpot = {}
            for _, sp in ipairs(QuestLogPins.spotsFor(entry, quest.id)) do
                local key = spotKey(sp) or tostring(sp)
                if not seenSpot[key] then
                    seenSpot[key] = true
                    local mapID2, mx, my = project(sp, mapID)
                    if mx and my and mapID2 == mapID then
                        local px, py = mx * cw, my * ch
                        local group
                        for _, g in ipairs(groups) do
                            if math.abs(g.px - px) * cScale < MERGE_PIXELS and math.abs(g.py - py) * cScale < MERGE_PIXELS then
                                group = g
                                break
                            end
                        end
                        if not group then
                            local bySpot = npcBySpot or ensureNpcBySpot()
                            local npc = bySpot and bySpot[key]
                            group = { px = px, py = py, cw = cw, ch = ch, spawn = sp, quests = {}, ids = {},
                                npcName = npc and ns.GetLocalizedEntityName and ns.GetLocalizedEntityName(npc) or nil }
                            groups[#groups + 1] = group
                        end
                        if not group.ids[quest.id] then
                            group.ids[quest.id] = true
                            group.quests[#group.quests + 1] = quest
                            if quest.complete then group.complete = true end
                        end
                    end
                end
            end
        end
    end

    for index, group in ipairs(groups) do
        local pin = QuestLogPins.obtainPin(index)
        pin:SetParent(canvasFrame)
        pin:SetFrameLevel((canvasFrame:GetFrameLevel() or 10) + (group.complete and 200 or 190))
        pin.group = group
        pin.icon:SetTexture(group.complete and ICON_READY or ICON_ACTIVE)
        QuestLogPins.anchorPin(pin, canvasFrame, cw, ch, cScale)
        pin:Show()
    end
end

function QuestLogPins.anchorPin(pin, canvasFrame, cw, ch, cScale)
    local group = pin.group
    local pinScale = zoomGrow(cScale) / cScale
    local px = group.px * (cw / (group.cw or cw))
    local py = group.py * (ch / (group.ch or ch))
    pin:SetScale(pinScale)
    pin:ClearAllPoints()
    pin:SetPoint("CENTER", canvasFrame, "TOPLEFT", px / pinScale, -py / pinScale)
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
    QuestLogPins.refresh()
end

function QuestLogPins.rescale()
    if not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    local canvasFrame = QuestLogPins.canvas()
    local cw, ch = canvasFrame:GetWidth(), canvasFrame:GetHeight()
    if not cw or not ch or cw <= 0 or ch <= 0 then return end
    local cScale = (WorldMapFrame.GetCanvasScale and WorldMapFrame:GetCanvasScale()) or 1
    if not cScale or cScale <= 0 then cScale = 1 end
    local any = false
    for _, pin in ipairs(pins) do
        if pin:IsShown() and pin.group then
            QuestLogPins.anchorPin(pin, canvasFrame, cw, ch, cScale)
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

local events = CreateFrame("Frame")
for _, event in ipairs({ "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN" }) do
    pcall(events.RegisterEvent, events, event)
end
pcall(events.RegisterEvent, events, "QUEST_DETAIL")
local queued = false
local detailQuest, detailStarter

local function rememberStarter(questID, starter)
    questID = tonumber(questID)
    if not questID or not starter or isSecret(questID) then return end
    local store = starterStore()
    if store then store[questID] = starter end
end

local function onQuestEvent(event, ...)
    if ns.IsQuestAddonActive and ns.IsQuestAddonActive() then return true end
    if event == "QUEST_DETAIL" then
        local questID = type(GetQuestID) == "function" and GetQuestID() or nil
        detailQuest, detailStarter = tonumber(questID), currentStarter()
        return true
    elseif event == "QUEST_ACCEPTED" then

        local a, b = ...
        local questID = tonumber(b) or tonumber(a)
        local starter = currentStarter()
        if not starter and questID == detailQuest then starter = detailStarter end
        rememberStarter(questID, starter)
    elseif event == "QUEST_TURNED_IN" then
        local questID = tonumber((...))
        local store = starterStore()
        if store and questID and not isSecret(questID) then store[questID] = nil end
    end
    return false
end

events:SetScript("OnEvent", function(_, event, ...)
    local ok, skip = pcall(onQuestEvent, event, ...)
    if ok and skip then return end
    if queued or not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    queued = true
    C_Timer.After(0.2, function()
        queued = false
        QuestLogPins.refresh()
    end)
end)

ns.RefreshQuestLogPins = QuestLogPins.refresh
ns.RescaleQuestLogPins = QuestLogPins.rescale
