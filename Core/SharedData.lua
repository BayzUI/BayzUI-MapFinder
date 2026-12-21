local _, ns = ...
local type, pairs, ipairs, pcall, next, setmetatable, getmetatable, rawget, rawset, tonumber =
    type, pairs, ipairs, pcall, next, setmetatable, getmetatable, rawget, rawset, tonumber
local find, sub, byte, concat = string.find, string.sub, string.byte, table.concat

local Shared = { active = false }
ns.SharedData = Shared

local VALID_KINDS = { npc = true, object = true, quest = true, item = true }
local entries, count, source

local function rowKind(row)
    return rawget(row, 2) or rawget(row, "kind")
end

local function rowId(row)
    return rawget(row, 1) or rawget(row, "id")
end

local function buildKindIndex(kind)
    local byID = {}
    local data = source
    if type(data) == "table" then
        for i = 1, #data do
            local row = data[i]
            if type(row) == "table" and rowKind(row) == kind then
                local id = rowId(row)
                if type(id) == "number" and (not byID[id] or kind == "quest") then
                    byID[id] = row
                end
            end
        end
    end
    rawset(entries, kind, byID)
    return byID
end

local entriesMT = {
    __index = function(_, k)
        if VALID_KINDS[k] then
            return buildKindIndex(k)
        end
        return nil
    end,
}

function ns.EntityIndex()
    if ns.EnsureLocations then ns.EnsureLocations() end
    local data = _G.BayzUIMapFinderData
    if type(data) ~= "table" then return nil end
    if source ~= data or #data < count then
        entries, count, source = setmetatable({}, entriesMT), #data, data
    elseif #data > count then
        for i = count + 1, #data do
            local row = data[i]
            local kind = type(row) == "table" and rowKind(row)
            local byID = kind and rawget(entries, kind)
            if byID then
                local id = rowId(row)
                if type(id) == "number" and (not byID[id] or kind == "quest") then
                    byID[id] = row
                end
            end
        end
        count = #data
    end
    return entries
end

local SPAN_SHIFT = 65536
local EN_SHIFT = 1024

local blobParts, blobN, blobOff, seenSp, spawnBlob = nil, 0, 1, nil, nil
local enParts, enN, enOff, seenEn, enBlob = nil, 0, 1, nil, nil
local baseCount, byKindSpan = 0, nil

local function ensureSpawnBlob()
    if blobParts and blobN > 0 then
        if spawnBlob and #spawnBlob > 0 then
            spawnBlob = spawnBlob .. concat(blobParts)
        else
            spawnBlob = concat(blobParts)
        end
        blobParts, blobN = nil, 0
    end
    return spawnBlob
end

local function ensureEnBlob()
    if enParts and enN > 0 then
        if enBlob and #enBlob > 0 then
            enBlob = enBlob .. concat(enParts)
        else
            enBlob = concat(enParts)
        end
        enParts, enN = nil, 0
    end
    return enBlob
end

local function internSpawns(packed)
    if type(packed) ~= "string" or packed == "" then return 0 end
    local plen = #packed
    if plen >= SPAN_SHIFT then return packed end
    if not seenSp then seenSp = {} end
    local span = seenSp[packed]
    if span then return span end
    span = blobOff * SPAN_SHIFT + plen
    seenSp[packed] = span
    if not blobParts then blobParts = {} end
    blobN = blobN + 1
    blobParts[blobN] = packed
    blobOff = blobOff + plen
    return span
end

local function internEn(en)
    if type(en) ~= "string" or en == "" then return 0 end
    local elen = #en
    if elen >= EN_SHIFT then return en end
    if not seenEn then seenEn = {} end
    local span = seenEn[en]
    if span then return span end
    span = enOff * EN_SHIFT + elen
    seenEn[en] = span
    if not enParts then enParts = {} end
    enN = enN + 1
    enParts[enN] = en
    enOff = enOff + elen
    return span
end

local function unpackSpan(span)
    if type(span) ~= "number" or span <= 0 then return nil end
    local blob = ensureSpawnBlob()
    if not blob then return nil end
    local len = span % SPAN_SHIFT
    local off = (span - len) / SPAN_SHIFT
    return sub(blob, off, off + len - 1)
end

local function unpackEnSpan(span)
    if type(span) ~= "number" or span <= 0 then return nil end
    local blob = ensureEnBlob()
    if not blob then return nil end
    local len = span % EN_SHIFT
    local off = (span - len) / EN_SHIFT
    return sub(blob, off, off + len - 1)
end

local function finalizeBlobs()
    ensureSpawnBlob()
    ensureEnBlob()
    blobParts, blobN, seenSp = nil, 0, nil
    enParts, enN = nil, 0
    local data = _G.BayzUIMapFinderData
    baseCount = type(data) == "table" and #data or 0
end

local function releaseLoadCaches()
    seenEn, byKindSpan = nil, nil
end

local decoded, recent, cursor = setmetatable({}, { __mode = "v" }), {}, 0
local namesWeak = setmetatable({}, { __mode = "v" })

local function decodeSpawnsSlice(raw, pos, limit)
    local points, n = {}, 0
    if type(raw) == "string" and pos <= limit then
        while pos <= limit do
            local open = find(raw, "{", pos, true)
            if not open or open > limit then break end
            local c1 = find(raw, ",", open + 1, true)
            local c2 = c1 and c1 <= limit and find(raw, ",", c1 + 1, true)
            local c3 = c2 and c2 <= limit and find(raw, ",", c2 + 1, true)
            local close = c3 and c3 <= limit and find(raw, "}", c3 + 1, true)
            if not close or close > limit then break end
            n = n + 1
            points[n] = {
                tonumber(sub(raw, open + 1, c1 - 1)),
                tonumber(sub(raw, c1 + 1, c2 - 1)),
                tonumber(sub(raw, c2 + 1, c3 - 1)),
                tonumber(sub(raw, c3 + 1, close - 1)),
            }
            pos = close + 1
        end
    end
    return points
end

local function decodeSpawns(raw)
    if type(raw) ~= "string" or raw == "" then return {} end
    return decodeSpawnsSlice(raw, 1, #raw)
end

function ns.EntryEnglishName(e)
    if type(e) ~= "table" then return nil end
    local v3 = rawget(e, 3)
    if type(v3) == "number" then return unpackEnSpan(v3) end
    if type(v3) == "string" then return v3 end
    local names = rawget(e, "names")
    return type(names) == "table" and names.enUS or nil
end

function ns.EntryPackedSpawns(e)
    if type(e) ~= "table" then return nil end
    local v4 = rawget(e, 4)
    if type(v4) == "number" then return unpackSpan(v4) end
    if type(v4) == "string" then return v4 end
    return rawget(e, "packedSpawns")
end

function ns.HasEntrySpawns(e)
    if type(e) ~= "table" then return false end
    local sp = rawget(e, "spawns")
    if type(sp) == "table" then return sp[1] ~= nil end
    local v4 = rawget(e, 4)
    if type(v4) == "number" then return v4 > 0 end
    if type(v4) == "string" then return v4 ~= "" end
    local pk = rawget(e, "packedSpawns")
    return type(pk) == "string" and pk ~= ""
end

local function sliceHasOpenMap(raw, pos, limit, isClosedMap)
    if type(raw) ~= "string" or pos > limit then return true end
    local b2, b3 = byte(raw, pos + 1, pos + 2)
    if b3 == 44 and (b2 == 48 or (b2 == 49 and not isClosedMap(1))) then
        return true
    end
    local anyOpen, anyPoint = false, false
    while pos <= limit do
        local open = find(raw, "{", pos, true)
        if not open or open > limit then break end
        local comma = find(raw, ",", open + 1, true)
        if not comma or comma > limit then break end
        anyPoint = true
        local mapID = tonumber(sub(raw, open + 1, comma - 1))
        if type(mapID) ~= "number" or mapID <= 0 or not isClosedMap(mapID) then
            anyOpen = true
            break
        end
        local close = find(raw, "}", comma + 1, true)
        if not close or close > limit then break end
        pos = close + 1
    end
    return not anyPoint or anyOpen
end

function ns.IsEntrySpawnsOpen(e, isClosedMap)
    if type(e) ~= "table" then return true end
    local v4 = rawget(e, 4)
    if type(v4) == "number" then
        if v4 <= 0 then return true end
        local blob = ensureSpawnBlob()
        if not blob then return true end
        local len = v4 % SPAN_SHIFT
        local off = (v4 - len) / SPAN_SHIFT
        return sliceHasOpenMap(blob, off, off + len - 1, isClosedMap)
    elseif type(v4) == "string" then
        return sliceHasOpenMap(v4, 1, #v4, isClosedMap)
    end
    local pk = rawget(e, "packedSpawns")
    if type(pk) == "string" and pk ~= "" then
        return sliceHasOpenMap(pk, 1, #pk, isClosedMap)
    end
    return true
end

function ns.FindByEnglishName(kind, name)
    if type(kind) ~= "string" or type(name) ~= "string" or name == "" then return nil end
    if ns.EnsureLocations then ns.EnsureLocations() end
    local data = _G.BayzUIMapFinderData
    if type(data) ~= "table" then return nil end
    if seenEn then
        local span = seenEn[name]
        if span then
            if not byKindSpan then byKindSpan = {} end
            local bucket = byKindSpan[kind]
            if not bucket then
                bucket = {}
                byKindSpan[kind] = bucket
                local n = baseCount > 0 and baseCount or #data
                for i = 1, n do
                    local row = data[i]
                    if type(row) == "table" and rawget(row, 2) == kind then
                        local k3 = rawget(row, 3)
                        if k3 and not bucket[k3] then bucket[k3] = row end
                    end
                end
            end
            if bucket[span] then return bucket[span] end
        end
        local startIdx = baseCount > 0 and (baseCount + 1) or 1
        for i = startIdx, #data do
            local row = data[i]
            if type(row) == "table" and rowKind(row) == kind and ns.EntryEnglishName(row) == name then
                return row
            end
        end
        return nil
    end
    for i = 1, #data do
        local row = data[i]
        if type(row) == "table" and rowKind(row) == kind and ns.EntryEnglishName(row) == name then
            return row
        end
    end
    return nil
end

local entryMT = {
    __index = function(row, key)
        if key == "id" then return rawget(row, 1)
        elseif key == "kind" then return rawget(row, 2)
        elseif key == "flags" then return rawget(row, 5) or 0
        elseif key == "packedSpawns" then
            local v4 = rawget(row, 4)
            if type(v4) == "number" then return unpackSpan(v4) end
            if type(v4) == "string" then return v4 end
            return nil
        elseif key == "spawns" then
            local points = decoded[row]
            if points then return points end
            local v4 = rawget(row, 4)
            if type(v4) == "number" and v4 > 0 then
                local blob = ensureSpawnBlob()
                if blob then
                    local len = v4 % SPAN_SHIFT
                    local off = (v4 - len) / SPAN_SHIFT
                    points = decodeSpawnsSlice(blob, off, off + len - 1)
                else
                    points = {}
                end
            elseif type(v4) == "string" then
                points = decodeSpawns(v4)
            else
                points = decodeSpawns(rawget(row, "packedSpawns"))
            end
            cursor = cursor % 256 + 1
            recent[cursor], decoded[row] = points, points
            return points
        elseif key == "names" then
            local t = namesWeak[row]
            if not t then
                t = { enUS = ns.EntryEnglishName(row) }
                namesWeak[row] = t
            end
            return t
        end
        return nil
    end,
}

function ns.PackSpawnTable(spawns)
    if type(spawns) ~= "table" or not spawns[1] then return "" end
    local parts = {}
    for i = 1, #spawns do
        local s = spawns[i]
        if type(s) == "table" then
            parts[i] = "{" .. (s[1] or 0) .. "," .. (s[2] or 0) .. "," .. (s[3] or 0) .. "," .. (s[4] or 0) .. "}"
        end
    end
    return concat(parts, ",")
end

function ns.AttachPackedSpawns(e, packed)
    if type(e) ~= "table" then return end
    decoded[e] = nil
    e.spawns = nil
    if rawget(e, 1) ~= nil then
        rawset(e, 4, packed or "")
        rawset(e, "packedSpawns", nil)
    else
        e.packedSpawns = packed or ""
    end
    if getmetatable(e) ~= entryMT then
        setmetatable(e, entryMT)
    end
end

local function unescapeLua(s)
    if not find(s, "\\", 1, true) then return s end
    return (s:gsub("\\(.)", function(c)
        if c == "n" then return "\n"
        elseif c == "r" then return "\r"
        elseif c == "t" then return "\t" end
        return c
    end))
end

local pendingPages, pendingPageIdx = {}, 1
local deferredHooks = {}
local locationsReady = false
local flushingLocations = false

local function parseLocationsPage(raw)
    if type(raw) ~= "string" then return end
    local data = _G.BayzUIMapFinderData
    if type(data) ~= "table" then
        data = {}
        _G.BayzUIMapFinderData = data
    end
    local n = #data
    local pos, len = 1, #raw
    while pos <= len do
        local idStart = find(raw, "{id=", pos, true)
        if not idStart then break end
        local nl = find(raw, "\n", idStart + 4, true) or (len + 1)
        local kindMark = find(raw, ',kind="', idStart + 4, true)
        local nameMark = kindMark and find(raw, '",names={enUS="', kindMark + 7, true)
        local flagMark = nameMark and find(raw, '"},flags=', nameMark + 15, true)
        local spMark = flagMark and find(raw, ",spawns={", flagMark + 9, true)
        if spMark and spMark < nl then
            local id = tonumber(sub(raw, idStart + 4, kindMark - 1))
            local kind = sub(raw, kindMark + 7, nameMark - 1)
            local en = unescapeLua(sub(raw, nameMark + 15, flagMark - 1))
            local flags = tonumber(sub(raw, flagMark + 9, spMark - 1)) or 0
            local spStart = spMark + 9
            local packed = ""
            if sub(raw, spStart, spStart + 1) == "[[" then
                local spEnd = find(raw, "]]}", spStart + 2, true)
                if spEnd and spEnd < nl then
                    packed = sub(raw, spStart + 2, spEnd - 1)
                end
            else
                local spEnd = find(raw, "}}", spStart, true)
                if spEnd and spEnd < nl then
                    packed = sub(raw, spStart, spEnd - 1)
                end
            end
            local enSpan = internEn(en)
            local spSpan = internSpawns(packed)
            local row
            if flags ~= 0 then
                row = { id, kind, enSpan, spSpan, flags }
            else
                row = { id, kind, enSpan, spSpan }
            end
            setmetatable(row, entryMT)
            n = n + 1
            data[n] = row
        end
        pos = nl + 1
    end
end

function ns.AddLocationsPage(raw)
    if type(raw) ~= "string" then return end
    pendingPages[#pendingPages + 1] = raw
    locationsReady = false
end

function ns.DeferLocationsHook(fn)
    if type(fn) ~= "function" then return end
    if locationsReady and pendingPageIdx > #pendingPages and not flushingLocations then
        fn()
    else
        deferredHooks[#deferredHooks + 1] = fn
    end
end

function ns.EnsureLocations()
    if flushingLocations then return end
    if locationsReady and pendingPageIdx > #pendingPages and #deferredHooks == 0 then return end
    flushingLocations = true
    local total = #pendingPages
    while pendingPageIdx <= total do
        local raw = pendingPages[pendingPageIdx]
        pendingPages[pendingPageIdx] = nil
        pendingPageIdx = pendingPageIdx + 1
        parseLocationsPage(raw)
    end
    pendingPages, pendingPageIdx = {}, 1
    finalizeBlobs()
    locationsReady = true
    while #deferredHooks > 0 do
        local queue = deferredHooks
        deferredHooks = {}
        for i = 1, #queue do
            queue[i]()
        end
    end
    releaseLoadCaches()
    flushingLocations = false
end

function ns.IsLocationsReady()
    return locationsReady and pendingPageIdx > #pendingPages
end

function ns.AddLocations(first)
    local data = _G.BayzUIMapFinderData
    for i = first, #data do
        local row = data[i]
        local sp = rawget(row, "spawns")
        if type(sp) == "table" and type(sp[1]) == "string" then
            local en = type(row.names) == "table" and row.names.enUS or ""
            local flags = row.flags or 0
            local enSpan = internEn(en)
            local spSpan = internSpawns(sp[1])
            local compact
            if flags ~= 0 then
                compact = { row.id, row.kind, enSpan, spSpan, flags }
            else
                compact = { row.id, row.kind, enSpan, spSpan }
            end
            setmetatable(compact, entryMT)
            data[i] = compact
        end
    end
end

local FORMAT_VERSION = 2

local ENTRY_KINDS = { "item", "npc", "object", "quest" }

local NAME_KINDS = { "item", "npc", "object", "quest", "subname" }

local NAME_LOCALES = { "koKR", "deDE", "frFR", "esES", "ruRU", "zhCN", "zhTW" }

local QUEST_TABLES = { "quests", "itemDrops", "itemObjects", "turnIns", "givers", "eventSpots" }

local lazyLocales = {}
local localeFallbacks = {}
local localeProxyMTs = {}
local loginHooked = false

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
    if D and type(D.ClientLocale) == "function" then
        local ok, loc = pcall(D.ClientLocale)
        if ok and type(loc) == "string" then return loc end
    end
    local loc = (type(GetLocale) == "function" and GetLocale()) or "enUS"
    if loc == "esMX" then loc = "esES" elseif loc == "enGB" then loc = "enUS" end
    return loc
end

local function sharedNames(m, builtIn)
    local t = {}
    for _, kind in ipairs(NAME_KINDS) do
        local src = type(m) == "table" and m[kind] or nil
        local fb = type(builtIn) == "table" and builtIn[kind] or nil
        if type(src) == "table" then
            local extra
            if type(fb) == "table" then
                for id, val in pairs(fb) do
                    if src[id] == nil then
                        if not extra then extra = {} end
                        extra[id] = val
                    end
                end
            end
            t[kind] = extra and setmetatable(extra, { __index = src }) or src
        elseif type(fb) == "table" then
            t[kind] = fb
        end
    end
    return t
end

local function bindLoadedLocale(loc, m)
    if type(m) ~= "table" or m.formatVersion ~= FORMAT_VERSION then return end
    local translations = _G.BayzUIMapFinderTranslations
    if type(translations) ~= "table" then
        translations = {}
        _G.BayzUIMapFinderTranslations = translations
    end
    local fb = localeFallbacks[loc]
    local curLoc = translations[loc]
    if type(curLoc) == "table" then
        for _, kind in ipairs(NAME_KINDS) do
            local subTbl = rawget(curLoc, kind)
            if type(subTbl) == "table" and next(subTbl) ~= nil then
                fb = fb or {}
                fb[kind] = fb[kind] or {}
                for id, val in pairs(subTbl) do
                    if fb[kind][id] == nil then fb[kind][id] = val end
                end
            end
        end
    end
    local bound = sharedNames(m, fb)
    local mts = localeProxyMTs[loc]
    if mts then
        for _, kind in ipairs(NAME_KINDS) do
            if mts[kind] and bound[kind] then
                mts[kind].__index = bound[kind]
            end
        end
    end
    translations[loc] = bound
    lazyLocales[loc] = nil
    localeFallbacks[loc] = nil
    localeProxyMTs[loc] = nil
    for _, e in ipairs(ns.Data or {}) do
        if rawget(e, "_searchLocale") == loc then
            e._searchStr, e._searchLocale = nil, nil
        end
    end
end

local function setupDeferredLocales()
    local D = api()
    if not D then return end
    local translations = _G.BayzUIMapFinderTranslations
    if type(translations) ~= "table" then
        translations = {}
        _G.BayzUIMapFinderTranslations = translations
    end
    local anyDeferred = false
    for _, loc in ipairs(NAME_LOCALES) do
        if lazyLocales[loc] then
            anyDeferred = true
            local existing = translations[loc]
            if type(existing) == "table" then
                local fb = {}
                local hasFb = false
                for _, kind in ipairs(NAME_KINDS) do
                    local subTbl = rawget(existing, kind)
                    if type(subTbl) == "table" and next(subTbl) ~= nil then
                        fb[kind] = subTbl
                        hasFb = true
                    end
                end
                if hasFb then localeFallbacks[loc] = fb end
            end
            local proxies, mts = {}, {}
            for _, kind in ipairs(NAME_KINDS) do
                local mt = {}
                mt.__index = function(_, id)
                    local dataApi = api()
                    if dataApi then
                        local okP, mod = pcall(dataApi.Peek, "Names-" .. loc)
                        if okP and type(mod) == "table" and mod.formatVersion == FORMAT_VERSION then
                            bindLoadedLocale(loc, mod)
                            local cur = _G.BayzUIMapFinderTranslations
                            local tbl = cur and cur[loc] and cur[loc][kind]
                            return tbl and tbl[id] or nil
                        end
                        if not inCombat() then
                            pcall(dataApi.Load, "Names-" .. loc)
                            local okP2, mod2 = pcall(dataApi.Peek, "Names-" .. loc)
                            if okP2 and type(mod2) == "table" and mod2.formatVersion == FORMAT_VERSION then
                                if lazyLocales[loc] then bindLoadedLocale(loc, mod2) end
                                local cur = _G.BayzUIMapFinderTranslations
                                local tbl = cur and cur[loc] and cur[loc][kind]
                                return tbl and tbl[id] or nil
                            end
                        elseif type(dataApi.Request) == "function" then
                            pcall(dataApi.Request, "Names-" .. loc, "BayzUI-MapFinder:names")
                        end
                    end
                    local fb = localeFallbacks[loc] and localeFallbacks[loc][kind]
                    return fb and fb[id] or nil
                end
                mts[kind] = mt
                proxies[kind] = setmetatable({}, mt)
            end
            localeProxyMTs[loc] = mts
            translations[loc] = proxies
            if type(D.OnModuleLoaded) == "function" then
                pcall(D.OnModuleLoaded, "Names-" .. loc, function(_, m)
                    if lazyLocales[loc] then bindLoadedLocale(loc, m) end
                end)
            end
        end
    end
    if anyDeferred and not loginHooked and type(D._On) == "function" then
        loginHooked = true
        D._On("PLAYER_LOGIN", function()
            local dataApi = api()
            if not (dataApi and type(dataApi.Request) == "function") then return end
            if lazyLocales.koKR then
                pcall(dataApi.Request, "Names-koKR", "BayzUI-MapFinder:names")
            end
            local client = clientLocale(dataApi)
            if client ~= "enUS" and client ~= "koKR" and lazyLocales[client] then
                pcall(dataApi.Request, "Names-" .. client, "BayzUI-MapFinder:names")
            end
        end)
    end
end

function Shared.AfterLocations()
    if pendingPageIdx <= #pendingPages then return end
    finalizeBlobs()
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

    local list = {}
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
            list[#list + 1] = {
                id = id,
                kind = kind,
                names = { enUS = names[id] },
                flags = flags[id] or 0,
                spawns = type(spot) == "table" and spot or {},
            }
        end
    end
    if #list == 0 then return end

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
    _G.BayzUIMapFinderData = list
    ns.Data = list
end

function Shared.DeferBundledLocale(loc)
    if loc == "enUS" then return false end
    local D = api()
    if D then
        local checked, available = pcall(D.CanLoad, "Names-" .. loc)
        if checked and available then
            lazyLocales[loc] = true
            return true
        end
    end
    if loc == "koKR" then return false end
    local client = clientLocale(D)
    if loc == client then return false end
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
        local translations = _G.BayzUIMapFinderTranslations
        if type(translations) == "table" then
            for _, loc in ipairs(NAME_LOCALES) do
                if lazyLocales[loc] then
                    local t = translations[loc]
                    if type(t) ~= "table" then
                        t = {}
                        translations[loc] = t
                    end
                    for _, kind in ipairs(NAME_KINDS) do
                        if type(t[kind]) ~= "table" then t[kind] = {} end
                    end
                end
            end
        end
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
    bindLoadedLocale(loc, m)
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
    if pendingPageIdx > #pendingPages and #deferredHooks == 0 then
        releaseLoadCaches()
    end
    setupDeferredLocales()
    local m = Shared.quests
    Shared.quests = nil
    local builtIn = _G.BayzUIMapFinderQuestData

    local lazy = type(builtIn) == "table" and rawget(builtIn, "_lazy") or nil
    local function hasBuiltIn(key)
        if type(builtIn) ~= "table" then return false end
        if type(lazy) == "table" and type(lazy[key]) == "string" and lazy[key] ~= "" then return true end
        local v = rawget(builtIn, key)
        return type(v) == "table" and next(v) ~= nil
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

if type(CreateFrame) == "function" then
    local pumpFrame = CreateFrame("Frame")
    pumpFrame:Hide()
    pcall(pumpFrame.RegisterEvent, pumpFrame, "PLAYER_LOGIN")
    pumpFrame:SetScript("OnEvent", function(self)
        self:UnregisterEvent("PLAYER_LOGIN")
        if pendingPageIdx <= #pendingPages or #deferredHooks > 0 then
            self:Show()
            self:SetScript("OnUpdate", function(f)
                if inCombat() then return end
                if flushingLocations then return end
                if pendingPageIdx <= #pendingPages then
                    local t0 = type(debugprofilestop) == "function" and debugprofilestop() or nil
                    local processed = 0
                    while pendingPageIdx <= #pendingPages do
                        local raw = pendingPages[pendingPageIdx]
                        pendingPages[pendingPageIdx] = nil
                        pendingPageIdx = pendingPageIdx + 1
                        parseLocationsPage(raw)
                        processed = processed + 1
                        if t0 then
                            if (debugprofilestop() - t0) >= 2 then break end
                        elseif processed >= 2 then
                            break
                        end
                    end
                    return
                end
                f:SetScript("OnUpdate", nil)
                f:Hide()
                if not locationsReady or #deferredHooks > 0 then
                    ns.EnsureLocations()
                end
            end)
        end
    end)
end
