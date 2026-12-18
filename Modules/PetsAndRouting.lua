local _, ns = ...
local type, pairs, ipairs, tonumber, tostring, pcall, math, table, string =
    type, pairs, ipairs, tonumber, tostring, pcall, math, table, string

local CreateFrame = (ns.GamePad and ns.GamePad.MakeFrame) or CreateFrame
local isSecret = _G.issecretvalue or function() return false end

local PR = {}
ns.PetsAndRouting = PR

local function safeNum(v)
    if v == nil or isSecret(v) then return nil end
    local n = tonumber(v)
    if n and n == n then return n end
    return nil
end

local function safeStr(v)
    if type(v) ~= "string" or isSecret(v) or v == "" then return nil end
    return v
end

local function isKo()
    return ns.activeLocale == "koKR"
end

local function playerFaction()
    if type(UnitFactionGroup) ~= "function" then return "Neutral" end
    local ok, fac = pcall(UnitFactionGroup, "player")
    fac = ok and safeStr(fac) or nil
    if fac == "Alliance" or fac == "Horde" then return fac end
    return "Neutral"
end

PR.sortMode = "default"

local FAMILY_ROLES = {
    [1]   = { dungeon = 3, solo = 2, pvp = 2 },
    [2]   = { dungeon = 4, solo = 2, pvp = 4 },
    [3]   = { dungeon = 2, solo = 1, pvp = 3 },
    [4]   = { dungeon = 1, solo = 4, pvp = 1 },
    [5]   = { dungeon = 1, solo = 4, pvp = 3 },
    [6]   = { dungeon = 1, solo = 3, pvp = 1 },
    [7]   = { dungeon = 2, solo = 4, pvp = 1 },
    [8]   = { dungeon = 1, solo = 3, pvp = 2 },
    [9]   = { dungeon = 1, solo = 3, pvp = 1 },
    [11]  = { dungeon = 3, solo = 1, pvp = 2 },
    [12]  = { dungeon = 1, solo = 2, pvp = 1 },
    [20]  = { dungeon = 1, solo = 3, pvp = 3 },
    [21]  = { dungeon = 1, solo = 4, pvp = 1 },
    [24]  = { dungeon = 3, solo = 3, pvp = 4 },
    [25]  = { dungeon = 2, solo = 2, pvp = 3 },
    [26]  = { dungeon = 3, solo = 4, pvp = 2 },
    [27]  = { dungeon = 4, solo = 2, pvp = 4 },
    [319] = { dungeon = 2, solo = 2, pvp = 3 },
}

function PR.SetSortMode(mode)
    if mode == "speed" or mode == "dmg" or mode == "dungeon" or mode == "solo" or mode == "pvp" then
        PR.sortMode = mode
    else
        PR.sortMode = "default"
    end
    return PR.sortMode
end

function PR.GetSortMode()
    return PR.sortMode
end

function PR.ScorePet(entry, mode)
    if not (type(entry) == "table" and entry.isPet and type(entry.petInfo) == "table") then
        return -9999
    end
    local pi = entry.petInfo
    local fam = pi.family and _G.BayzUIMapFinderPetFamilies and _G.BayzUIMapFinderPetFamilies[pi.family]
    local spd = safeNum(pi.speed) or 2.0
    local dmg = fam and safeNum(fam.dmg) or 1.0
    local arm = fam and safeNum(fam.arm) or 1.0
    local hp  = fam and safeNum(fam.hp) or 1.0
    local role = pi.family and FAMILY_ROLES[pi.family] or {}

    if mode == "speed" then
        return -spd * 100 + dmg * 10
    elseif mode == "dmg" then
        return dmg * 100 - spd * 5
    elseif mode == "dungeon" then
        return (role.dungeon or 1) * 50 + dmg * 25 - spd * 5
    elseif mode == "solo" then
        return (role.solo or 1) * 50 + (hp + arm) * 15
    elseif mode == "pvp" then
        local fastBonus = spd <= 1.3 and 30 or (spd <= 1.5 and 15 or 0)
        return (role.pvp or 1) * 50 + fastBonus + dmg * 10 - spd * 10
    end
    return 0
end

function PR.SortPetResults(results, mode)
    mode = mode or PR.sortMode
    if mode == "default" or type(results) ~= "table" or #results < 2 then return false end
    local anyPet = false
    for i = 1, math.min(#results, 40) do
        if results[i] and results[i].isPet then anyPet = true; break end
    end
    if not anyPet then return false end
    local scores, idx = {}, {}
    for i, e in ipairs(results) do
        scores[e] = PR.ScorePet(e, mode)
        idx[e] = i
    end
    table.sort(results, function(a, b)
        local sa, sb = scores[a] or -9999, scores[b] or -9999
        if sa ~= sb then return sa > sb end
        return (idx[a] or 0) < (idx[b] or 0)
    end)
    return true
end

local petById

local function ensurePetIndex()
    if petById then return petById end
    petById = {}
    for _, e in ipairs(_G.BayzUIMapFinderData or {}) do
        if type(e) == "table" and e.isPet and type(e.id) == "number" then
            petById[e.id] = e
        end
    end
    return petById
end

local function sightingsStore()
    local db = ns.DB or (ns.InitializeDatabase and ns.InitializeDatabase())
    if type(db) ~= "table" then return nil end
    if type(db.petSightings) ~= "table" then db.petSightings = {} end
    return db.petSightings
end

local function creatureIdFromGuid(guid)
    guid = safeStr(guid)
    if not guid then return nil end
    local unitType, _, _, _, _, id = strsplit("-", guid)
    if unitType == "Creature" or unitType == "Vehicle" then
        return tonumber(id)
    end
    return nil
end

function PR.InspectWildUnit(unit)
    if type(unit) ~= "string" or type(UnitGUID) ~= "function" then return nil end
    if type(UnitIsPlayer) == "function" then
        local okP, isP = pcall(UnitIsPlayer, unit)
        if okP and not isSecret(isP) and isP then return nil end
    end

    local okG, guid = pcall(UnitGUID, unit)
    local npcID = okG and creatureIdFromGuid(guid) or nil
    if not npcID then return nil end
    if not ensurePetIndex()[npcID] then return nil end

    local dead = false
    if type(UnitIsDeadOrGhost) == "function" then
        local okD, d = pcall(UnitIsDeadOrGhost, unit)
        if okD and not isSecret(d) and d then dead = true end
    end
    local mapID = C_Map and type(C_Map.GetBestMapForUnit) == "function" and safeNum(select(2, pcall(C_Map.GetBestMapForUnit, "player"))) or nil
    local now = (type(time) == "function" and time()) or 0
    local store = sightingsStore()
    if store then
        local rec = { seenAt = now, alive = not dead, mapID = mapID }
        store[npcID] = rec
        return rec
    end
    return nil
end

function PR.GetSighting(npcID)
    if type(npcID) ~= "number" then return nil end
    local store = sightingsStore()
    local rec = store and store[npcID]
    if type(rec) ~= "table" or type(rec.seenAt) ~= "number" then return nil end
    local now = (type(time) == "function" and time()) or rec.seenAt
    local age = math.max(0, now - rec.seenAt)
    if age > 7200 then return nil end
    return rec, age
end

function PR.FormatSightingBadge(npcID, koFlag)
    local rec, age = PR.GetSighting(npcID)
    if not rec then return nil end
    local ko = koFlag ~= nil and koFlag or isKo()
    local ageText
    if age < 60 then
        ageText = ko and "방금" or "now"
    elseif age < 3600 then
        local m = math.floor(age / 60)
        ageText = ko and (m .. "분 전") or (m .. "m ago")
    else
        local h = math.floor(age / 3600)
        ageText = ko and (h .. "시간 전") or (h .. "h ago")
    end
    if rec.alive then
        return "|cff4ee89d[" .. (ko and "생존 " or "Alive ") .. ageText .. "]|r"
    end
    return "|cffe86b6b[" .. (ko and "사망 " or "Dead ") .. ageText .. "]|r"
end

local ROAD_GRAPHS = {
    [0] = {
        nodes = {
            stormwind  = { x = -8833, y =  628, fac = "Alliance" },
            goldshire  = { x = -9464, y =   62, fac = "Alliance" },
            westfall   = { x = -10516, y = 1042, fac = "Alliance" },
            darkshire  = { x = -10557, y = -1171, fac = "Alliance" },
            lakeshire  = { x = -9222, y = -2150, fac = "Alliance" },
            gromgol    = { x = -12432, y =  210, fac = "Horde" },
            bootybay   = { x = -14297, y =  531, fac = "Neutral" },
            morganvigil= { x = -8361, y = -2753, fac = "Alliance" },
            kargath    = { x = -6657, y = -2156, fac = "Horde" },
            thelsmar   = { x = -5365, y = -2952, fac = "Alliance" },
            ironforge  = { x = -4918, y = -940, fac = "Alliance" },
            menethil   = { x = -3784, y = -833, fac = "Alliance" },
            refuge     = { x = -1255, y = -2520, fac = "Alliance" },
            hammerfall = { x = -927,  y = -3515, fac = "Horde" },
            southshore = { x = -855,  y = -531, fac = "Alliance" },
            tarrenmill = { x = -31,   y = -926, fac = "Horde" },
            aeriepeak  = { x = 282,   y = -2005, fac = "Alliance" },
            undercity  = { x = 1633,  y =  240, fac = "Horde" },
            chillwind  = { x = 945,   y = -1432, fac = "Alliance" },
            bulwark    = { x = 1676,  y = -1344, fac = "Horde" },
            lightshope = { x = 2282,  y = -5312, fac = "Neutral" },
            stonard    = { x = -10459, y = -3262, fac = "Horde" },
        },
        edges = {
            { "stormwind", "goldshire" }, { "goldshire", "westfall" }, { "goldshire", "darkshire" },
            { "goldshire", "lakeshire" }, { "westfall", "darkshire" }, { "darkshire", "gromgol" },
            { "darkshire", "stonard" }, { "gromgol", "bootybay" }, { "lakeshire", "morganvigil" },
            { "lakeshire", "stonard" }, { "morganvigil", "kargath" }, { "kargath", "thelsmar" },
            { "thelsmar", "ironforge" }, { "ironforge", "menethil" }, { "thelsmar", "menethil" },
            { "menethil", "refuge" }, { "refuge", "hammerfall" }, { "refuge", "southshore" },
            { "southshore", "tarrenmill" }, { "tarrenmill", "undercity" }, { "tarrenmill", "aeriepeak" },
            { "tarrenmill", "chillwind" }, { "undercity", "bulwark" }, { "bulwark", "chillwind" },
            { "chillwind", "lightshope" }, { "hammerfall", "aeriepeak" }, { "stormwind", "ironforge" },
        },
    },
    [1] = {
        nodes = {
            orgrimmar  = { x =  1629, y = -4373, fac = "Horde" },
            razorhill  = { x =   317, y = -4741, fac = "Horde" },
            crossroads = { x =  -441, y = -2596, fac = "Horde" },
            ratchet    = { x =  -956, y = -3754, fac = "Neutral" },
            taurajo    = { x = -2374, y = -1949, fac = "Horde" },
            thunderbluff={ x = -1277, y =   124, fac = "Horde" },
            freewind   = { x = -5442, y = -2429, fac = "Horde" },
            gadgetzan  = { x = -7177, y = -3785, fac = "Neutral" },
            theramore  = { x = -3747, y = -4530, fac = "Alliance" },
            astranaar  = { x =  2728, y = -1459, fac = "Alliance" },
            splintertree={ x =  2332, y = -2558, fac = "Horde" },
            auberdine  = { x =  6422, y =   530, fac = "Alliance" },
            bloodvenom = { x =  5096, y =  -334, fac = "Horde" },
            everlook   = { x =  6723, y = -4649, fac = "Neutral" },
            moonglade  = { x =  7964, y = -2492, fac = "Neutral" },
            hyjal      = { x =  5530, y = -2750, fac = "Neutral" },
            sunrock    = { x =   915, y =   911, fac = "Horde" },
            nijel      = { x =   168, y =  1288, fac = "Alliance" },
            feathermoon= { x = -4370, y =  3340, fac = "Alliance" },
            mojache    = { x = -4418, y =   225, fac = "Horde" },
            marshals   = { x = -6106, y = -1095, fac = "Neutral" },
            cenarion   = { x = -6835, y =   754, fac = "Neutral" },
        },
        edges = {
            { "orgrimmar", "razorhill" }, { "orgrimmar", "crossroads" }, { "orgrimmar", "splintertree" },
            { "razorhill", "crossroads" }, { "crossroads", "ratchet" }, { "crossroads", "taurajo" },
            { "crossroads", "sunrock" }, { "crossroads", "astranaar" }, { "taurajo", "thunderbluff" },
            { "taurajo", "theramore" }, { "taurajo", "freewind" }, { "freewind", "gadgetzan" },
            { "freewind", "mojache" }, { "mojache", "feathermoon" }, { "gadgetzan", "marshals" },
            { "marshals", "cenarion" }, { "astranaar", "splintertree" }, { "astranaar", "auberdine" },
            { "astranaar", "bloodvenom" }, { "bloodvenom", "everlook" }, { "bloodvenom", "moonglade" },
            { "everlook", "moonglade" }, { "everlook", "hyjal" }, { "splintertree", "hyjal" },
            { "sunrock", "nijel" }, { "nijel", "feathermoon" }, { "nijel", "mojache" },
        },
    },
}

local function buildAdjacency(graph)
    if graph._adj then return graph._adj end
    local adj = {}
    for id in pairs(graph.nodes) do adj[id] = {} end
    for _, edge in ipairs(graph.edges) do
        local a, b = edge[1], edge[2]
        local na, nb = graph.nodes[a], graph.nodes[b]
        if na and nb then
            local dx, dy = na.x - nb.x, na.y - nb.y
            local d = math.sqrt(dx * dx + dy * dy)
            adj[a][#adj[a] + 1] = { to = b, dist = d }
            adj[b][#adj[b] + 1] = { to = a, dist = d }
        end
    end
    graph._adj = adj
    return adj
end

local function isHostileNode(nodeFac, playerFac)
    if not nodeFac or nodeFac == "Neutral" then return false end
    if playerFac ~= "Alliance" and playerFac ~= "Horde" then return false end
    return nodeFac ~= playerFac
end

function PR.ComputeRoadPath(continent, startX, startY, endX, endY, facOverride)
    local graph = ROAD_GRAPHS[continent]
    if not (graph and safeNum(startX) and safeNum(startY) and safeNum(endX) and safeNum(endY)) then
        return nil
    end
    local directDx, directDy = endX - startX, endY - startY
    local directDist = math.sqrt(directDx * directDx + directDy * directDy)
    if directDist < 450 then
        return { { continent, startX, startY }, { continent, endX, endY } }
    end

    local fac = facOverride or playerFaction()
    local adj = buildAdjacency(graph)
    local dist, prev, visited = {}, {}, {}
    local START_KEY, END_KEY = "__start", "__end"
    dist[START_KEY] = 0

    local function nearestNodes(wx, wy)
        local list = {}
        for id, n in pairs(graph.nodes) do
            local dx, dy = n.x - wx, n.y - wy
            local d = math.sqrt(dx * dx + dy * dy)
            list[#list + 1] = { id = id, dist = d }
        end
        table.sort(list, function(a, b) return a.dist < b.dist end)
        return list
    end

    local startLinks = nearestNodes(startX, startY)
    local endLinks = nearestNodes(endX, endY)
    local endMap = {}
    for i = 1, math.min(4, #endLinks) do
        endMap[endLinks[i].id] = endLinks[i].dist
    end

    for i = 1, math.min(4, #startLinks) do
        local link = startLinks[i]
        local pen = isHostileNode(graph.nodes[link.id].fac, fac) and 5.0 or 1.0
        dist[link.id] = link.dist * pen
        prev[link.id] = START_KEY
    end
    dist[END_KEY] = directDist * 1.45
    prev[END_KEY] = START_KEY

    for _ = 1, 64 do
        local u, best = nil, math.huge
        for id, d in pairs(dist) do
            if not visited[id] and d < best then
                u, best = id, d
            end
        end
        if not u or u == END_KEY then break end
        visited[u] = true
        if u ~= START_KEY then
            if endMap[u] then
                local altEnd = best + endMap[u]
                if altEnd < (dist[END_KEY] or math.huge) then
                    dist[END_KEY] = altEnd
                    prev[END_KEY] = u
                end
            end
            for _, edge in ipairs(adj[u] or {}) do
                local v = edge.to
                if not visited[v] then
                    local pen = isHostileNode(graph.nodes[v].fac, fac) and 5.0 or 1.0
                    local alt = best + edge.dist * pen
                    if alt < (dist[v] or math.huge) then
                        dist[v] = alt
                        prev[v] = u
                    end
                end
            end
        end
    end

    local rev = {}
    local cur = END_KEY
    local guard = 0
    while cur and guard < 40 do
        guard = guard + 1
        rev[#rev + 1] = cur
        if cur == START_KEY then break end
        cur = prev[cur]
    end
    local path = {}
    for i = #rev, 1, -1 do
        local k = rev[i]
        if k == START_KEY then
            path[#path + 1] = { continent, startX, startY, "start" }
        elseif k == END_KEY then
            path[#path + 1] = { continent, endX, endY, "end" }
        else
            local n = graph.nodes[k]
            if n then path[#path + 1] = { continent, n.x, n.y, k } end
        end
    end
    return path
end

local overlayFrame
local heatTextures = {}
local routeDots = {}

local function ensureOverlayFrame()
    if overlayFrame then return overlayFrame end
    local canvas = (WorldMapFrame and WorldMapFrame.ScrollContainer and WorldMapFrame.ScrollContainer.Child)
        or (WorldMapFrame and WorldMapFrame.GetCanvas and WorldMapFrame:GetCanvas())
    if not canvas then return nil end
    overlayFrame = CreateFrame("Frame", nil, canvas)
    overlayFrame:SetAllPoints(canvas)
    overlayFrame:SetFrameLevel((canvas:GetFrameLevel() or 10) + 390)
    overlayFrame:EnableMouse(false)
    return overlayFrame
end

function PR.HideOverlays()
    for _, t in ipairs(heatTextures) do t:Hide() end
    for _, d in ipairs(routeDots) do d:Hide() end
end

local function acquireHeatTex(idx)
    local t = heatTextures[idx]
    if t then return t end
    local f = ensureOverlayFrame()
    if not f then return nil end
    t = f:CreateTexture(nil, "ARTWORK")
    t:SetTexture("Interface\\Buttons\\WHITE8X8")
    heatTextures[idx] = t
    return t
end

local function acquireRouteDot(idx)
    local d = routeDots[idx]
    if d then return d end
    local f = ensureOverlayFrame()
    if not f then return nil end
    d = f:CreateTexture(nil, "OVERLAY")
    d:SetColorTexture(0.294, 0.884, 0.960, 0.85)
    d:SetSize(4, 4)
    routeDots[idx] = d
    return d
end

function PR.RenderOverlays()
    PR.HideOverlays()
    if not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    local f = ensureOverlayFrame()
    if not f then return end
    local cw, ch = f:GetWidth() or 0, f:GetHeight() or 0
    if cw <= 1 or ch <= 1 then return end
    local viewMapID = WorldMapFrame.GetMapID and WorldMapFrame:GetMapID()
    if not viewMapID then return end

    local entity = ns.selectedEntity
    local project = ns.ProjectSpawnToWorldMapCoords
    local panel = ns.EntityExplorerPanel

    if entity and entity.isPet and type(entity.spawns) == "table" and #entity.spawns > 0 and project then
        local used = 0
        local seenZones = {}
        local mapInfo = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(viewMapID)
        local isContinent = mapInfo and mapInfo.mapType == 2
        if isContinent and C_Map and type(C_Map.GetMapRectOnMap) == "function" then
            for _, sp in ipairs(entity.spawns) do
                local zMap = project(sp, nil)
                if zMap and not seenZones[zMap] then
                    seenZones[zMap] = true
                    local okR, minX, maxX, minY, maxY = pcall(C_Map.GetMapRectOnMap, zMap, viewMapID)
                    if okR and safeNum(minX) and safeNum(maxX) and safeNum(minY) and safeNum(maxY) and maxX > minX and maxY > minY then
                        used = used + 1
                        local tex = acquireHeatTex(used)
                        if tex then
                            tex:ClearAllPoints()
                            tex:SetPoint("TOPLEFT", f, "TOPLEFT", minX * cw, -minY * ch)
                            tex:SetSize((maxX - minX) * cw, (maxY - minY) * ch)
                            tex:SetColorTexture(0.24, 0.82, 0.58, 0.24)
                            tex:Show()
                        end
                    end
                end
            end
        else
            local step = (#entity.spawns > 36) and math.ceil(#entity.spawns / 36) or 1
            for i = 1, #entity.spawns, step do
                local _, mx, my = project(entity.spawns[i], viewMapID)
                if safeNum(mx) and safeNum(my) and mx >= 0 and mx <= 1 and my >= 0 and my <= 1 then
                    used = used + 1
                    local tex = acquireHeatTex(used)
                    if tex then
                        tex:ClearAllPoints()
                        tex:SetPoint("CENTER", f, "TOPLEFT", mx * cw, -my * ch)
                        tex:SetSize(26, 26)
                        tex:SetColorTexture(0.24, 0.85, 0.62, 0.16)
                        tex:Show()
                    end
                end
            end
        end
    end

    if ns.DB and ns.DB.showRoadRoute ~= false and entity and type(entity.spawns) == "table" and panel and project then
        local sp = entity.spawns[ns.selectedSpawnIdx or 1]
        local pInst, pwx, pwy = panel.resolvePlayerWorldPosition and panel.resolvePlayerWorldPosition()
        local tInst, twx, twy = sp and panel.spawnWorldPosition and panel.spawnWorldPosition(sp)
        if pInst and tInst and pInst == tInst and pwx and twx then
            local path = PR.ComputeRoadPath(pInst, pwx, pwy, twx, twy)
            if path and #path >= 2 then
                local dotIdx = 0
                local maxDots = 120
                for i = 1, #path - 1 do
                    local a, b = path[i], path[i + 1]
                    local _, ax, ay = project({ a[1], a[2], a[3] }, viewMapID)
                    local _, bx, by = project({ b[1], b[2], b[3] }, viewMapID)
                    if safeNum(ax) and safeNum(ay) and safeNum(bx) and safeNum(by) then
                        local px1, py1 = ax * cw, ay * ch
                        local px2, py2 = bx * cw, by * ch
                        local segLen = math.sqrt((px2 - px1) ^ 2 + (py2 - py1) ^ 2)
                        local steps = math.max(1, math.min(24, math.floor(segLen / 10)))
                        for s = 0, steps do
                            if dotIdx >= maxDots then break end
                            local t = s / steps
                            local x = px1 + (px2 - px1) * t
                            local y = py1 + (py2 - py1) * t
                            if x >= 0 and x <= cw and y >= 0 and y <= ch then
                                dotIdx = dotIdx + 1
                                local dot = acquireRouteDot(dotIdx)
                                if dot then
                                    dot:ClearAllPoints()
                                    dot:SetPoint("CENTER", f, "TOPLEFT", x, -y)
                                    dot:Show()
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end

local activeCorpseWaypoint = nil

local function resolveCorpsePosition()
    if not (C_DeathInfo and type(C_DeathInfo.GetCorpseMapPosition) == "function" and C_Map) then return nil end
    local okM, mapID = pcall(C_Map.GetBestMapForUnit, "player")
    mapID = okM and safeNum(mapID) or nil
    local tried = {}
    while mapID and mapID > 0 and not tried[mapID] do
        tried[mapID] = true
        local okP, pos = pcall(C_DeathInfo.GetCorpseMapPosition, mapID)
        if okP and type(pos) == "table" then
            local x, y
            if type(pos.GetXY) == "function" then
                local okXY, a, b = pcall(pos.GetXY, pos)
                if okXY then x, y = safeNum(a), safeNum(b) end
            end
            x, y = x or safeNum(pos.x), y or safeNum(pos.y)
            if x and y and x > 0 and y > 0 then
                return mapID, x, y
            end
        end
        local info = C_Map.GetMapInfo and select(2, pcall(C_Map.GetMapInfo, mapID))
        mapID = type(info) == "table" and safeNum(info.parentMapID) or nil
    end
    return nil
end

function PR.UpdateCorpseWaypoint()
    if ns.DB and ns.DB.corpseArrow == false then return false end
    local isDead = type(UnitIsDeadOrGhost) == "function" and select(2, pcall(UnitIsDeadOrGhost, "player"))
    if isSecret(isDead) or not isDead then return false end
    local mapID, x, y = resolveCorpsePosition()
    if not (mapID and x and y and C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates) then
        return false
    end
    if C_Map.CanSetUserWaypointOnMap and not select(2, pcall(C_Map.CanSetUserWaypointOnMap, mapID)) then
        return false
    end
    local pt = UiMapPoint.CreateFromCoordinates(mapID, x, y)
    if not pt then return false end
    pcall(C_Map.SetUserWaypoint, pt)
    if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
        pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true)
    end
    if ns.SetWaypointArrowLabel then
        pcall(ns.SetWaypointArrowLabel, isKo() and "시체 위치" or "Corpse", "BayzUI - Map Finder")
    end
    activeCorpseWaypoint = { mapID = mapID, x = x, y = y }
    return true
end

function PR.ClearCorpseWaypoint()
    if not activeCorpseWaypoint then return false end
    local was = activeCorpseWaypoint
    activeCorpseWaypoint = nil
    if C_Map and C_Map.HasUserWaypoint and C_Map.GetUserWaypoint and C_Map.ClearUserWaypoint then
        local okH, has = pcall(C_Map.HasUserWaypoint)
        if okH and has then
            local okW, wp = pcall(C_Map.GetUserWaypoint)
            if okW and type(wp) == "table" and wp.uiMapID == was.mapID then
                local px = wp.position and (wp.position.x or (wp.position.GetXY and select(1, wp.position:GetXY())))
                local py = wp.position and (wp.position.y or (wp.position.GetXY and select(2, wp.position:GetXY())))
                if safeNum(px) and safeNum(py) and math.abs(px - was.x) < 0.005 and math.abs(py - was.y) < 0.005 then
                    pcall(C_Map.ClearUserWaypoint)
                    return true
                end
            end
        end
    end
    return false
end

local evFrame = CreateFrame("Frame")
for _, ev in ipairs({
    "PLAYER_TARGET_CHANGED", "UPDATE_MOUSEOVER_UNIT", "NAME_PLATE_UNIT_ADDED",
    "PLAYER_DEAD", "PLAYER_ALIVE", "PLAYER_UNGHOST", "PLAYER_ENTERING_WORLD",
}) do
    pcall(evFrame.RegisterEvent, evFrame, ev)
end

local mapHooked = false
local function ensureMapHook()
    if mapHooked or not WorldMapFrame then return end
    mapHooked = true
    if type(WorldMapFrame.OnMapChanged) == "function" then
        hooksecurefunc(WorldMapFrame, "OnMapChanged", function() pcall(PR.RenderOverlays) end)
    end
    if type(WorldMapFrame.HookScript) == "function" then
        WorldMapFrame:HookScript("OnShow", function() pcall(PR.RenderOverlays) end)
        WorldMapFrame:HookScript("OnHide", function() pcall(PR.HideOverlays) end)
    end
end

evFrame:SetScript("OnEvent", function(_, event, arg1)
    if event == "PLAYER_TARGET_CHANGED" then
        pcall(PR.InspectWildUnit, "target")
    elseif event == "UPDATE_MOUSEOVER_UNIT" then
        pcall(PR.InspectWildUnit, "mouseover")
    elseif event == "NAME_PLATE_UNIT_ADDED" then
        pcall(PR.InspectWildUnit, arg1)
    elseif event == "PLAYER_DEAD" then
        if C_Timer and C_Timer.After then
            C_Timer.After(0.5, function() pcall(PR.UpdateCorpseWaypoint) end)
        else
            pcall(PR.UpdateCorpseWaypoint)
        end
    elseif event == "PLAYER_ALIVE" or event == "PLAYER_UNGHOST" then
        pcall(PR.ClearCorpseWaypoint)
    elseif event == "PLAYER_ENTERING_WORLD" then
        ensureMapHook()
        pcall(PR.UpdateCorpseWaypoint)
    end
end)
