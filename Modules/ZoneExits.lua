local _, ns = ...

local function bzMapOn(sharedOnly)
    local share = _G.BayzUI_Share
    local fn = type(share) == "table" and share[sharedOnly and "SharedMarksOn" or "MapMarksOn"]
    if type(fn) ~= "function" then return true end
    local ok, on = pcall(fn)
    return not ok or on ~= false
end

local KIND = "X"
local SAMPLE = 0.5
local MAX_GAP = 1.5
local MAX_STEP = 40
local SAME = 60
local MAX_OWN = 6
local MAX_PEERS = 8
local MAX_VOTERS = 30

local FORMAT = 3
local ZONE_TYPE = (Enum and Enum.UIMapType and Enum.UIMapType.Zone) or 3

local isSecret = _G.issecretvalue or function() return false end
local sqrt, floor, abs = math.sqrt, math.floor, math.abs

local ZoneExits = {}
ns.ZoneExits = ZoneExits

local function share()
    return ns.Share
end

local function store()
    local s = share()
    if not (s and type(s.Store) == "function") then return nil end
    local ok, t = pcall(s.Store, KIND)
    return ok and type(t) == "table" and t or nil
end

local function round1(v)
    return floor(v * 10 + 0.5) / 10
end

local function near(c1, x1, y1, c2, x2, y2, yards)
    if c1 ~= c2 or type(x1) ~= "number" or type(y1) ~= "number" or type(x2) ~= "number" or type(y2) ~= "number" then
        return false
    end
    local dx, dy = x1 - x2, y1 - y2
    return dx * dx + dy * dy <= yards * yards
end

local zoneOfCache, isZoneCache = {}, {}

local function mapInfo(mapID)
    if type(mapID) ~= "number" or isSecret(mapID) or not (C_Map and C_Map.GetMapInfo) then return nil end
    local ok, info = pcall(C_Map.GetMapInfo, mapID)
    if not ok or type(info) ~= "table" then return nil end
    return info
end

local function isZoneMap(mapID)
    if type(mapID) ~= "number" then return false end
    local cached = isZoneCache[mapID]
    if cached ~= nil then return cached end
    local info = mapInfo(mapID)
    local result = info ~= nil and info.mapType == ZONE_TYPE
    isZoneCache[mapID] = result
    return result
end
ZoneExits.IsZoneMap = isZoneMap

local function zoneOf(mapID)
    if type(mapID) ~= "number" or isSecret(mapID) then return nil end
    local cached = zoneOfCache[mapID]
    if cached ~= nil then return cached or nil end
    local id, result = mapID, false
    for _ = 1, 8 do
        local info = mapInfo(id)
        if not info or type(info.mapType) ~= "number" or isSecret(info.mapType) then break end
        if info.mapType == ZONE_TYPE then result = id break end
        if info.mapType < ZONE_TYPE then break end
        id = info.parentMapID
        if type(id) ~= "number" or id == 0 then break end
    end
    zoneOfCache[mapID] = result
    return result or nil
end

local function mapName(mapID)
    local info = mapInfo(mapID)
    local name = info and info.name
    if type(name) ~= "string" or isSecret(name) or name == "" then return nil end
    return name
end
ZoneExits.MapName = mapName

local OPPOSITE = { u = "d", d = "u", l = "r", r = "l" }
local forMapCache = {}

local NEEDED = 3
local function shown(sp)
    return (tonumber(sp.n) or 0) >= NEEDED
end

local function ownShown(row, sp)
    for _, p in ipairs(type(row.peers) == "table" and row.peers or {}) do
        if type(p) == "table" and (tonumber(p.n) or 0) >= NEEDED - 1
            and near(p[1], p[2], p[3], sp[1], sp[2], sp[3], SAME) then
            return true
        end
    end
    return false
end

local function blocked(from, to, c, x, y)
    local s = ns.Share
    local list = s and type(s.Seed) == "function" and s.Seed("exitsBlocked")
    if type(list) ~= "table" then return false end
    for _, key in ipairs({ from .. ">" .. to, to .. ">" .. from }) do
        for _, sp in ipairs(type(list[key]) == "table" and list[key] or {}) do

            if type(sp) == "table" and near(sp[1], sp[2], sp[3], c, x, y, tonumber(sp[4]) or SAME) then return true end
        end
    end
    return false
end

local function roads(spots)
    local places, placeOf, top = {}, {}, 0
    for i, sp in ipairs(spots) do
        local place
        for _, k in ipairs(places) do
            if near(k.c, k.x, k.y, sp.c, sp.x, sp.y, SAME) then place = k break end
        end
        if not place then
            place = { c = sp.c, x = sp.x, y = sp.y, n = 0 }
            places[#places + 1] = place
        end
        place.n = math.max(place.n, sp.n)
        place.water = place.water or sp.water
        placeOf[i] = place
        top = math.max(top, place.n)
    end
    local dry = false
    for _, k in ipairs(places) do
        k.travelled = k.n * 5 >= top * 3
        if k.travelled and not k.water then dry = true end
    end
    local kept = {}
    for i, sp in ipairs(spots) do
        local k = placeOf[i]
        if k.travelled and not (k.water and dry and k.n < top) then kept[#kept + 1] = sp end
    end
    return kept
end

local function changed()
    forMapCache = {}
    if ns.RefreshTransitPins and WorldMapFrame and WorldMapFrame:IsShown() then pcall(ns.RefreshTransitPins) end
end

local function eachSpot(fn)
    local borders, order = {}, {}
    local function add(from, to, sp, n, water)
        local c, x, y = sp[1], sp[2], sp[3]
        if type(c) ~= "number" or type(x) ~= "number" or type(y) ~= "number" or blocked(from, to, c, x, y) then return end
        local key = math.min(from, to) .. ">" .. math.max(from, to)
        local list = borders[key]
        if not list then
            list = {}
            borders[key] = list
            order[#order + 1] = key
        end
        list[#list + 1] = { from = from, to = to, c = c, x = x, y = y, dir = sp[4], n = n, water = water or nil }
    end
    local function pairOf(key)
        local from, to
        if type(key) == "string" then from, to = key:match("^(%d+)>(%d+)$") end
        return tonumber(from), tonumber(to)
    end
    for key, row in pairs(store() or {}) do
        local from, to = pairOf(key)
        if from and to and type(row) == "table" then
            for _, sp in ipairs(type(row.own) == "table" and row.own or {}) do
                if type(sp) == "table" and ownShown(row, sp) then add(from, to, sp, NEEDED, sp[7] == true) end
            end
            for _, sp in ipairs(type(row.peers) == "table" and row.peers or {}) do
                if type(sp) == "table" and shown(sp) then add(from, to, sp, tonumber(sp.n) or NEEDED, sp.water) end
            end
        end
    end
    local s = share()
    local seed = s and type(s.Seed) == "function" and s.Seed("exits")
    for key, spots in pairs(type(seed) == "table" and seed or {}) do
        local from, to = pairOf(key)
        if from and to and type(spots) == "table" then
            for _, sp in ipairs(spots) do
                if type(sp) == "table" then add(from, to, sp, tonumber(sp[5]) or NEEDED) end
            end
        end
    end
    for _, key in ipairs(order) do
        for _, sp in ipairs(roads(borders[key])) do fn(sp.from, sp.to, sp.c, sp.x, sp.y, sp.dir) end
    end
end

function ZoneExits.ForMap(mapID)

    if not bzMapOn(true) or not isZoneMap(mapID) then return {} end
    local cached = forMapCache[mapID]
    if cached then return cached end
    local list, kept = {}, {}
    local toMapPos = C_Map and C_Map.GetMapPosFromWorldPos
    eachSpot(function(from, to, c, x, y, dir)
        local dest
        if from == mapID then dest = to elseif to == mapID then dest = from; dir = OPPOSITE[dir] end
        if not dest or dest == mapID or type(c) ~= "number" or type(x) ~= "number" or type(y) ~= "number" then return end
        if blocked(from, to, c, x, y) then return end

        for _, k in ipairs(kept) do
            if k.dest == dest and near(k.c, k.wx, k.wy, c, x, y, SAME) then return end
        end
        if not (toMapPos and CreateVector2D) then return end
        local ok, _, pos = pcall(toMapPos, c, CreateVector2D(x, y), mapID)
        if not ok or type(pos) ~= "table" then return end
        local okXY, mx, my = pcall(pos.GetXY, pos)
        if not okXY or type(mx) ~= "number" or type(my) ~= "number" or isSecret(mx) or isSecret(my) then return end
        if mx < -0.02 or mx > 1.02 or my < -0.02 or my > 1.02 then return end
        mx = math.max(0.01, math.min(0.99, mx))
        my = math.max(0.01, math.min(0.99, my))
        kept[#kept + 1] = { dest = dest, c = c, wx = x, wy = y }
        list[#list + 1] = { exit = true, kind = "exit", x = mx * 100, y = my * 100, dest = dest,
            dir = OPPOSITE[dir] and dir or nil }
    end)
    forMapCache[mapID] = list
    return list
end

local function direction(dx, dy)
    if abs(dx) >= abs(dy) then return dx >= 0 and "u" or "d" end
    return dy >= 0 and "l" or "r"
end

local function noteCrossing(from, to, c, x, y, dir, water)
    local t = store()
    if not t then return end
    local key = from .. ">" .. to
    local row = type(t[key]) == "table" and t[key] or {}
    row.own = type(row.own) == "table" and row.own or {}
    for _, sp in ipairs(row.own) do
        if type(sp) == "table" and near(sp[1], sp[2], sp[3], c, x, y, SAME) then
            sp[5] = math.min((tonumber(sp[5]) or 1) + 1, 999)

            if not water then
                local upgraded = sp[6] ~= FORMAT
                sp[6] = FORMAT
                sp[7] = nil
                t[key] = row
                if upgraded then changed() end
                return
            end
            t[key] = row
            return
        end
    end
    if #row.own >= MAX_OWN then return end
    row.own[#row.own + 1] = { c, round1(x), round1(y), dir, 1, FORMAT, water or nil }
    t[key] = row
    changed()
end

local function truthy(fn, ...)
    if type(fn) ~= "function" then return false end
    local ok, value = pcall(fn, ...)
    return ok and not isSecret(value) and value and true or false
end

local AIR_TICK = 0.25
local AIR_JUMP = 1.4
local AIR_WAIT = 15

local Air = { since = nil, held = {} }
ZoneExits.air = Air

function Air.isAirborne()
    if truthy(IsFalling) or truthy(IsFlying) then return true end
    local info = C_PlayerInfo and C_PlayerInfo.GetGlidingInfo
    if type(info) == "function" then
        local ok, gliding = pcall(info)
        if ok and not isSecret(gliding) and gliding == true then return true end
    end
    return false
end

function Air.tick(now, airborne)
    if airborne then
        Air.since = Air.since or now
        local first = Air.held[1]
        if first and now - first.at > AIR_WAIT then Air.held = {} end
        return
    end
    local since = Air.since
    Air.since = nil
    if not Air.held[1] then return end
    local list = Air.held
    Air.held = {}
    if since and now - since <= AIR_JUMP then
        for _, h in ipairs(list) do Air.note(h[1], h[2], h[3], h[4], h[5], h[6], h[7]) end
    end
end

function Air.hold(now, from, to, c, x, y, dir, water)
    Air.since = Air.since or now
    if #Air.held < 4 then Air.held[#Air.held + 1] = { from, to, c, x, y, dir, water, at = now } end
end

function Air.reset()
    Air.since, Air.held = nil, {}
end

Air.note = noteCrossing

local last

local function isPlayerMoving()
    if type(GetUnitSpeed) == "function" then
        local ok, s = pcall(GetUnitSpeed, "player")
        if ok and type(s) == "number" and not isSecret(s) and s > 0 then return true end
    end
    return false
end

local function shouldPausePolling()
    if truthy(InCombatLockdown) or truthy(IsInInstance) then return true end
    return false
end

local function sample()
    if truthy(InCombatLockdown) then return end
    if truthy(IsInInstance) or truthy(UnitOnTaxi, "player") or truthy(UnitInVehicle, "player")
        or truthy(UnitIsDeadOrGhost, "player") then
        last = nil
        Air.reset()
        return
    end
    if truthy(UnitIsAFK, "player") then return end
    if last and (last.speed or 0) <= 0 and not isPlayerMoving() and not Air.since and not Air.held[1] then
        return
    end
    if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition and C_Map.GetWorldPosFromMapPos) then return end
    local okMap, mapID = pcall(C_Map.GetBestMapForUnit, "player")
    if not okMap or type(mapID) ~= "number" or isSecret(mapID) then last = nil return end
    local okPos, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
    if not okPos or not pos then last = nil return end
    local okWorld, c, world = pcall(C_Map.GetWorldPosFromMapPos, mapID, pos)
    if not okWorld or type(c) ~= "number" or isSecret(c) or type(world) ~= "table" then last = nil return end
    local x, y = world.x, world.y
    if type(x) ~= "number" or type(y) ~= "number" or isSecret(x) or isSecret(y) then last = nil return end
    local speed = 0
    if type(GetUnitSpeed) == "function" then
        local okSpeed, s = pcall(GetUnitSpeed, "player")
        if okSpeed and type(s) == "number" and not isSecret(s) then speed = s end
    end
    local now = GetTime()
    local zone = zoneOf(mapID)
    local swimming = truthy(IsSwimming)
    local air = Air.isAirborne()
    local prev = last
    last = { zone = zone, c = c, x = x, y = y, t = now, speed = speed, swim = swimming, air = air }
    if not (prev and zone and prev.zone and zone ~= prev.zone and prev.c == c) then return end
    local dt = now - prev.t
    if dt <= 0 or dt > MAX_GAP then return end
    local dx, dy = x - prev.x, y - prev.y
    local dist = sqrt(dx * dx + dy * dy)

    local moving = math.max(prev.speed or 0, speed)
    if moving <= 0 or dist > MAX_STEP or dist > moving * dt * 1.5 + 3 then return end
    local dir
    if dist >= 0.5 then
        dir = direction(dx, dy)
    else
        local okFacing, facing = pcall(GetPlayerFacing)
        if not okFacing or type(facing) ~= "number" or isSecret(facing) then return end
        dir = direction(math.cos(facing), math.sin(facing))
    end
    local water = (swimming or prev.swim) and true or nil
    if air or prev.air or Air.since then
        Air.hold(now, prev.zone, zone, c, (prev.x + x) / 2, (prev.y + y) / 2, dir, water)
        return
    end
    noteCrossing(prev.zone, zone, c, (prev.x + x) / 2, (prev.y + y) / 2, dir, water)
end

local sampleTicker, airTicker

local function stopTickers()
    if sampleTicker and type(sampleTicker.Cancel) == "function" then pcall(sampleTicker.Cancel, sampleTicker) end
    if airTicker and type(airTicker.Cancel) == "function" then pcall(airTicker.Cancel, airTicker) end
    sampleTicker, airTicker = nil, nil
end

local function airPoll()
    if shouldPausePolling() or truthy(UnitIsAFK, "player") then return end
    if not Air.since and not Air.held[1] and not isPlayerMoving() and not Air.isAirborne() then return end
    pcall(Air.tick, GetTime(), Air.isAirborne())
end

local function syncTickers()
    if not (C_Timer and C_Timer.NewTicker) then return end
    if shouldPausePolling() then
        stopTickers()
        if truthy(IsInInstance) then
            last = nil
            Air.reset()
        end
        return
    end
    if not sampleTicker then
        sampleTicker = C_Timer.NewTicker(SAMPLE, function() pcall(sample) end)
    end
    if not airTicker then
        airTicker = C_Timer.NewTicker(AIR_TICK, airPoll)
    end
end

ZoneExits.SyncTickers = syncTickers
ZoneExits.IsPolling = function() return sampleTicker ~= nil or airTicker ~= nil end
ZoneExits.AIR_TICK = AIR_TICK

if type(CreateFrame) == "function" then
    local tickerWatch = CreateFrame("Frame")
    if tickerWatch and type(tickerWatch.RegisterEvent) == "function" and type(tickerWatch.SetScript) == "function" then
        for _, ev in ipairs({ "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA" }) do
            pcall(tickerWatch.RegisterEvent, tickerWatch, ev)
        end
        tickerWatch:SetScript("OnEvent", function(_, ev)
            if ev == "PLAYER_REGEN_DISABLED" then
                stopTickers()
            else
                syncTickers()
            end
        end)
    end
end

syncTickers()

local s = share()
if s and type(s.RegisterKind) == "function" then
    s.RegisterKind(KIND, {
        budgetOwn = true,
        own = function(pause)
            local out = {}
            for key, row in pairs(store() or {}) do
                local from, to
                if type(key) == "string" then from, to = key:match("^(%d+)>(%d+)$") end
                if from and type(row) == "table" then
                    for _, sp in ipairs(type(row.own) == "table" and row.own or {}) do
                        if type(sp) == "table" and type(sp[1]) == "number" and type(sp[2]) == "number"
                            and type(sp[3]) == "number" and OPPOSITE[sp[4]] then

                            local formatField = ""
                            if sp[6] == 2 or sp[6] == FORMAT then formatField = "," .. sp[6] .. (sp[7] == true and ",w" or "") end
                            out[#out + 1] = string.format("%s,%s,%d,%.1f,%.1f,%s%s", from, to, sp[1], sp[2], sp[3], sp[4], formatField)
                        end
                    end
                end
                if pause then pause() end
            end
            return out
        end,

        receive = function(text, hash)
            local from, to, c, x, y, dir, recordFormat, waterMark = text:match("^(%d+),(%d+),(%d+),(%-?[%d%.]+),(%-?[%d%.]+),([udlr]),(%d+),?(w?)$")
            if not from then
                from, to, c, x, y, dir = text:match("^(%d+),(%d+),(%d+),(%-?[%d%.]+),(%-?[%d%.]+),([udlr])$")
            end
            from, to, c, x, y = tonumber(from), tonumber(to), tonumber(c), tonumber(x), tonumber(y)
            if not (from and to and c and x and y) or from == to or from > 100000 or to > 100000 or c > 10000
                or abs(x) > 100000 or abs(y) > 100000 then return false end

            if not (isZoneMap(from) and isZoneMap(to)) then return false end

            if blocked(from, to, c, x, y) then return false end
            local t = store()
            if not t then return false end
            local key = from .. ">" .. to
            local row = type(t[key]) == "table" and t[key] or {}

            local ownNear = false
            for _, sp in ipairs(type(row.own) == "table" and row.own or {}) do
                if type(sp) == "table" and near(sp[1], sp[2], sp[3], c, x, y, SAME) then ownNear = true break end
            end
            row.peers = type(row.peers) == "table" and row.peers or {}
            local found
            for _, sp in ipairs(row.peers) do
                if type(sp) == "table" and near(sp[1], sp[2], sp[3], c, x, y, SAME) then found = sp break end
            end
            if not found then
                if #row.peers >= MAX_PEERS then

                    local drop, fewest
                    for i = #row.peers, 1, -1 do
                        local sp = row.peers[i]
                        if type(sp) ~= "table" then drop = i break end
                        if not shown(sp) then
                            local n = tonumber(sp.n) or 0
                            if not fewest or n < fewest then drop, fewest = i, n end
                        end
                    end
                    if not drop then return false end
                    table.remove(row.peers, drop)
                end
                found = { c, round1(x), round1(y), dir, by = {}, n = 0 }
                table.insert(row.peers, 1, found)
            end
            t[key] = row
            local wasShown = shown(found)
            local wasVotes = tonumber(found.n) or 0
            local fmt = tonumber(recordFormat) or 0
            if fmt >= 2 then
                if waterMark == "w" then found.water = true else found.land = true end
            end
            if fmt >= FORMAT then found.checked = true end
            found.by = type(found.by) == "table" and found.by or {}
            local h = tostring(hash or "?")
            if not found.by[h] and (found.n or 0) < MAX_VOTERS then
                found.by[h] = true
                found.n = (found.n or 0) + 1
            end
            local nowShown = shown(found)
            found.ok = nowShown or nil

            local ownNow = ownNear and wasVotes < NEEDED - 1 and (tonumber(found.n) or 0) >= NEEDED - 1
            if (nowShown and not wasShown) or ownNow then
                changed()
                return true
            end

            if wasShown and not nowShown then changed() end

            if not nowShown then return "wait" end
            return false
        end,
        describe = function(text)
            local from, to = text:match("^(%d+),(%d+),")
            if not from then return nil end
            return (mapName(tonumber(from)) or from) .. " > " .. (mapName(tonumber(to)) or to)
        end,

        used = function()
            local n = 0
            for key, row in pairs(store() or {}) do
                local from, to
                if type(key) == "string" then from, to = key:match("^(%d+)>(%d+)$") end
                from, to = tonumber(from), tonumber(to)
                if from and to and type(row) == "table" then
                    for _, sp in ipairs(type(row.peers) == "table" and row.peers or {}) do
                        if type(sp) == "table" and shown(sp) and not blocked(from, to, sp[1], sp[2], sp[3]) then
                            n = n + 1
                        end
                    end
                end
            end
            return n
        end,
    })
end

if s and type(s.RegisterCallback) == "function" then
    s.RegisterCallback("BayzUI-MapFinder-Exits", function(kinds)
        if type(kinds) == "table" and kinds[KIND] then forMapCache = {} end
    end)
end
