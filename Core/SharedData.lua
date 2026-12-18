local _, ns = ...
local type, pairs, ipairs, pcall, next, setmetatable = type, pairs, ipairs, pcall, next, setmetatable

local Shared = { active = false }
ns.SharedData = Shared

local entries, count, source
function ns.EntityIndex()
    local data = _G.BayzUIMapFinderData
    if type(data) ~= "table" then return nil end
    if source ~= data or #data < count then
        entries, count, source = { npc = {}, object = {}, quest = {}, item = {} }, 0, data
    end
    for i = count + 1, #data do
        local row = data[i]
        local byID = type(row) == "table" and entries[row.kind]
        if byID and type(row.id) == "number" and (not byID[row.id] or row.kind == "quest") then
            byID[row.id] = row
        end
    end
    count = #data
    return entries
end

local decoded, recent, cursor = setmetatable({}, { __mode = "v" }), {}, 0
local packed = {
    __index = function(row, key)
        if key ~= "spawns" then return nil end
        local points = decoded[row]
        if points then return points end
        points = {}
        for m, x, y, z in row.packedSpawns:gmatch("{([^,]+),([^,]+),([^,]+),([^}]+)}") do
            points[#points + 1] = { tonumber(m), tonumber(x), tonumber(y), tonumber(z) }
        end
        cursor = cursor % 256 + 1
        recent[cursor], decoded[row] = points, points
        return points
    end,
}

function ns.AddLocations(first)
    local data = _G.BayzUIMapFinderData
    for i = first, #data do
        local row = data[i]
        if type(row.spawns[1]) == "string" then
            row.packedSpawns, row.spawns = row.spawns[1], nil
            setmetatable(row, packed)
        end
    end
    ns.EntityIndex()
end

local FORMAT_VERSION = 2

local ENTRY_KINDS = { "item", "npc", "object", "quest" }

local NAME_KINDS = { "item", "npc", "object", "quest", "subname" }

local NAME_LOCALES = { "koKR", "deDE", "frFR", "esES", "ruRU", "zhCN", "zhTW" }

local QUEST_TABLES = { "quests", "itemDrops", "itemObjects", "turnIns", "givers", "eventSpots" }

local lazyLocales = {}

local function inCombat()
    return type(InCombatLockdown) == "function" and InCombatLockdown() and true or false
end

local function api()
    local D = _G.BayzUI_Data
    if type(D) ~= "table" or D.formatVersion ~= FORMAT_VERSION then return nil end
    for _, fn in ipairs({ "Load", "IsAvailable", "Peek", "CanLoad" }) do
        if type(D[fn]) ~= "function" then return nil end
    end
    return D
end

local function loadModule(D, key)
    local ok, available = pcall(D.IsAvailable, key)
    if not (ok and available) then
        if inCombat() then return nil end
        if not pcall(D.Load, key) then return nil end
    end
    local isOk, m = pcall(D.Peek, key)
    if not isOk or type(m) ~= "table" or m.formatVersion ~= FORMAT_VERSION then return nil end
    return m
end

local function hasTable(m, name)
    return type(m) == "table" and type(m[name]) == "table" and next(m[name]) ~= nil
end

local function readThrough(t)
    return setmetatable({}, { __index = t })
end

local function clientLocale(D)
    local ok, loc = pcall(D.ClientLocale)
    if ok and type(loc) == "string" then return loc end
    return "enUS"
end

local function sharedNames(m, builtIn)
    local t = {}
    for _, kind in ipairs(NAME_KINDS) do
        if type(m[kind]) == "table" then
            t[kind] = readThrough(m[kind])
        elseif type(builtIn) == "table" then
            t[kind] = builtIn[kind]
        end
    end
    return t
end

function Shared.AfterLocations()

    if type(_G.BayzUIMapFinderData) == "table" and #_G.BayzUIMapFinderData > 0 then return end
    local D = api()
    if not D then return end
    local spawns = loadModule(D, "Spawns")
    if not spawns then return end
    for _, kind in ipairs(ENTRY_KINDS) do
        if not hasTable(spawns, kind) then return end
    end
    local english = loadModule(D, "Names-enUS")
    if not (english and hasTable(english, "npc")) then return end
    local korean = loadModule(D, "Names-koKR")
    if not (korean and hasTable(korean, "npc")) then return end

    local entries = {}
    for _, kind in ipairs(ENTRY_KINDS) do
        local spots = spawns[kind]
        local flags = type(spawns[kind .. "Flags"]) == "table" and spawns[kind .. "Flags"] or {}
        local names = type(english[kind]) == "table" and english[kind] or {}
        local ids = {}
        for id in pairs(spots) do
            if type(id) == "number" then ids[#ids + 1] = id end
        end
        table.sort(ids)
        for _, id in ipairs(ids) do
            local spot = spots[id]
            entries[#entries + 1] = {
                id = id,
                kind = kind,
                names = { enUS = names[id] },
                flags = flags[id] or 0,
                spawns = type(spot) == "table" and spot or {},
            }
        end
    end
    if #entries == 0 then return end

    local nameModules = { koKR = korean }
    local client = clientLocale(D)
    if client ~= "enUS" and client ~= "koKR" then
        local m = loadModule(D, "Names-" .. client)
        if m then nameModules[client] = m end
    end

    Shared.active = true
    Shared.english = english
    Shared.names = nameModules
    Shared.quests = loadModule(D, "QuestMap")
    _G.BayzUIMapFinderData = entries
    ns.Data = entries
end

function Shared.DeferBundledLocale(loc)
    local D = api()
    if not D or loc == "koKR" then return false end
    local ok, client = pcall(D.ClientLocale)
    if not ok or type(client) ~= "string" or loc == client then return false end
    local checked, available = pcall(D.CanLoad, "Names-" .. loc)
    if not checked or not available then return false end
    lazyLocales[loc] = true
    return true
end

local function dropUnusedBuiltInNames()
    local translations = _G.BayzUIMapFinderTranslations
    if type(translations) ~= "table" then return end
    for _, loc in ipairs(NAME_LOCALES) do
        if type(translations[loc]) == "table" and not lazyLocales[loc] and Shared.DeferBundledLocale(loc) then
            translations[loc] = {}
        end
    end
end

function Shared.AfterNames()
    if not Shared.active then
        dropUnusedBuiltInNames()
        return
    end
    local D = api()
    local translations = _G.BayzUIMapFinderTranslations
    if type(translations) ~= "table" then
        translations = {}
        _G.BayzUIMapFinderTranslations = translations
    end
    for loc, m in pairs(Shared.names or {}) do
        translations[loc] = sharedNames(m, translations[loc])
    end

    if D then
        for _, loc in ipairs(NAME_LOCALES) do
            if not (Shared.names or {})[loc] and type(translations[loc]) == "table" then
                local ok, canLoad = pcall(D.CanLoad, "Names-" .. loc)
                if ok and canLoad then
                    translations[loc] = {}
                    lazyLocales[loc] = true
                end
            end
        end
    end
    local english = Shared.english
    if english and type(english.subname) == "table" then
        _G.BayzUIMapFinderSubNames = readThrough(english.subname)
    end
    Shared.names = nil
    Shared.english = nil
end

local function useLoadedLocale(loc)
    local D = api()
    if not (D and lazyLocales[loc]) then return end
    local ok, m = pcall(D.Peek, "Names-" .. loc)
    if not ok or type(m) ~= "table" then return end
    lazyLocales[loc] = nil
    local translations = _G.BayzUIMapFinderTranslations
    if type(translations) ~= "table" then return end
    translations[loc] = sharedNames(m, nil)
    for _, e in ipairs(ns.Data or {}) do
        if e._searchLocale == loc then e._searchStr, e._searchLocale = nil, nil end
    end
end

function Shared.UseLocale(loc)
    if not (type(loc) == "string" and lazyLocales[loc]) then return end
    local D = api()
    if not D then return end
    pcall(D.Load, "Names-" .. loc, function(_, success)
        if success then useLoadedLocale(loc) end
    end)
end

function Shared.AfterQuests()
    local m = Shared.quests
    Shared.quests = nil
    local builtIn = _G.BayzUIMapFinderQuestData

    local function hasBuiltIn(key)
        return type(builtIn) == "table" and type(builtIn[key]) == "table" and next(builtIn[key]) ~= nil
    end
    local missing = false
    for _, key in ipairs(QUEST_TABLES) do
        if not hasBuiltIn(key) then missing = true break end
    end
    if not missing then return end
    if not m and not inCombat() then
        local D = api()
        if D then m = loadModule(D, "QuestMap") end
    end
    if type(m) ~= "table" then return end
    local t = {}
    for _, key in ipairs(QUEST_TABLES) do
        if hasBuiltIn(key) then
            t[key] = builtIn[key]
        elseif type(m[key]) == "table" then
            t[key] = m[key]
        elseif type(builtIn) == "table" then
            t[key] = builtIn[key]
        end
    end
    if type(builtIn) == "table" then
        for k, v in pairs(builtIn) do
            if t[k] == nil then t[k] = v end
        end
    end
    _G.BayzUIMapFinderQuestData = t
end
