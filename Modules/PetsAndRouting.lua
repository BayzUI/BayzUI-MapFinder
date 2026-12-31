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
    if ns.EnsureLocations then ns.EnsureLocations() end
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
    if not petById and ns.IsLocationsReady and not ns.IsLocationsReady() then return nil end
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
local loopDots = {}
local loopMarkers = {}
local renderLoopOverlayOnCanvas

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
    for _, d in ipairs(loopDots) do d:Hide() end
    for _, m in ipairs(loopMarkers) do m:Hide() end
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

    if renderLoopOverlayOnCanvas then
        renderLoopOverlayOnCanvas(f, cw, ch, viewMapID)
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

local function userWaypoint()
    if not (C_Map and C_Map.HasUserWaypoint and C_Map.GetUserWaypoint) then return nil end
    local okH, has = pcall(C_Map.HasUserWaypoint)
    if not (okH and has) then return nil end
    local okW, wp = pcall(C_Map.GetUserWaypoint)
    local pos = okW and type(wp) == "table" and wp.position
    if type(pos) ~= "table" then return nil end
    local x, y = pos.x, pos.y
    if (x == nil or y == nil) and type(pos.GetXY) == "function" then x, y = pos:GetXY() end
    local mapID = safeNum(wp.uiMapID)
    x, y = safeNum(x), safeNum(y)
    if mapID and x and y then return { mapID = mapID, x = x, y = y } end
    return nil
end

local function samePin(a, b)
    return a and b and a.mapID == b.mapID and math.abs(a.x - b.x) < 0.005 and math.abs(a.y - b.y) < 0.005 or false
end

-- The game holds one map pin only. The corpse arrow borrows its place: the player's own pin is kept here, with its
-- name and whether the arrow followed it, and comes back after the run.
local ownPin = nil

local function keepOwnPin(corpse)
    local pin = userWaypoint()
    if not pin or samePin(pin, corpse) or samePin(pin, activeCorpseWaypoint) then return end
    local tracked = C_SuperTrack and C_SuperTrack.IsSuperTrackingUserWaypoint
    if type(tracked) == "function" then
        local ok, on = pcall(tracked)
        pin.quiet = ok and not isSecret(on) and on == false
    end
    local arrow = _G.BayzUI_WaypointArrow
    if type(arrow) == "table" and type(arrow.GetLabel) == "function" then
        local ok, name, from = pcall(arrow.GetLabel)
        if ok then pin.name, pin.from = name, from end
    end
    ownPin = pin
end

local function giveBackOwnPin()
    local pin = ownPin
    ownPin = nil
    if not (pin and C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates) then return end
    local ok, point = pcall(UiMapPoint.CreateFromCoordinates, pin.mapID, pin.x, pin.y)
    if not (ok and point) then return end
    pcall(C_Map.SetUserWaypoint, point)
    if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
        pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, not pin.quiet)
    end
    if pin.name and ns.SetWaypointArrowLabel then pcall(ns.SetWaypointArrowLabel, pin.name, pin.from) end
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
    keepOwnPin({ mapID = mapID, x = x, y = y })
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
    local pin = userWaypoint()
    -- a pin set during the run back is the newer one: it stays
    if pin and not samePin(pin, was) then
        ownPin = nil
        return false
    end
    if pin and C_Map.ClearUserWaypoint then pcall(C_Map.ClearUserWaypoint) end
    giveBackOwnPin()
    return pin ~= nil
end

local function corpseWaypointSoon(delay, again)
    if not (C_Timer and C_Timer.After) then
        pcall(PR.UpdateCorpseWaypoint)
        return
    end
    C_Timer.After(delay, function()
        local ok, set = pcall(PR.UpdateCorpseWaypoint)
        if again and not (ok and set) then corpseWaypointSoon(again) end
    end)
end

local function stillGhost()
    if type(UnitIsDeadOrGhost) ~= "function" then return false end
    local ok, dead = pcall(UnitIsDeadOrGhost, "player")
    return ok and not isSecret(dead) and dead and true or false
end

local evFrame = CreateFrame("Frame")
for _, ev in ipairs({
    "PLAYER_TARGET_CHANGED", "UPDATE_MOUSEOVER_UNIT", "NAME_PLATE_UNIT_ADDED",
    "PLAYER_DEAD", "PLAYER_ALIVE", "PLAYER_UNGHOST", "PLAYER_ENTERING_WORLD", "ADDON_LOADED",
}) do
    pcall(evFrame.RegisterEvent, evFrame, ev)
end

local mapHooked = false
local function ensureMapHook()
    if mapHooked or not WorldMapFrame then return end
    mapHooked = true
    if type(WorldMapFrame.OnMapChanged) == "function" then
        hooksecurefunc(WorldMapFrame, "OnMapChanged", function()
            pcall(PR.RenderOverlays)
            if ns.RefreshWishlistPins then pcall(ns.RefreshWishlistPins) end
        end)
    end
    if type(WorldMapFrame.OnCanvasScaleChanged) == "function" then
        hooksecurefunc(WorldMapFrame, "OnCanvasScaleChanged", function()
            if ns.RescaleWishlistPins then pcall(ns.RescaleWishlistPins) end
        end)
    end
    if type(WorldMapFrame.HookScript) == "function" then
        WorldMapFrame:HookScript("OnShow", function()
            pcall(PR.RenderOverlays)
            if ns.RefreshWishlistPins then pcall(ns.RefreshWishlistPins) end
        end)
        WorldMapFrame:HookScript("OnHide", function()
            pcall(PR.HideOverlays)
            if ns.WishlistPins and ns.WishlistPins.HideAll then pcall(ns.WishlistPins.HideAll) end
        end)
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
        corpseWaypointSoon(0.5)
    elseif event == "PLAYER_ALIVE" or event == "PLAYER_UNGHOST" then
        -- PLAYER_ALIVE also fires when the spirit is released; the run back starts then.
        if stillGhost() then
            corpseWaypointSoon(0.5, 2)
        else
            pcall(PR.ClearCorpseWaypoint)
        end
    elseif event == "ADDON_LOADED" then
        if arg1 == "BayzUI-BestGear" and ns.WishlistPins and ns.WishlistPins.Subscribe then
            pcall(ns.WishlistPins.Subscribe)
            if WorldMapFrame and WorldMapFrame:IsShown() then pcall(ns.RefreshWishlistPins) end
        end
    elseif event == "PLAYER_ENTERING_WORLD" then
        ensureMapHook()
        pcall(PR.UpdateCorpseWaypoint)
        if ns.WishlistPins and ns.WishlistPins.Subscribe then
            pcall(ns.WishlistPins.Subscribe)
        end
    end
end)

-- ============================================================================
-- Smart Farming / Rare / School Loop Route Generator (Nearest-Neighbor + 2-opt)
-- ============================================================================

local MAX_LOOP_NODES = 60
local LOOP_ADVANCE_YARDS = 40
local LOOP_TICK = 0.4
local LOOP_COLORS = {
    herb = { 0.35, 0.95, 0.55 },
    ore  = { 1.00, 0.78, 0.30 },
    rare = { 0.80, 0.45, 1.00 },
    pool = { 0.30, 0.82, 1.00 },
}
local LOOP_MINI_OUTDOOR = { [0] = 466 + 2 / 3, 400, 333 + 1 / 3, 266 + 2 / 3, 200, 133 + 1 / 3 }
local LOOP_MINI_INDOOR = { [0] = 300, 240, 180, 120, 80, 50 }

local activeLoop = nil
local loopSelectedMode = "herb"
local loopDriver = CreateFrame("Frame")
if loopDriver.Hide then loopDriver:Hide() end
local loopElapsed = 0
local miniLoopDots = {}

local function loopModeLabel(mode)
    local L = ns.L or {}
    if mode == "herb" then return L.loopHerb or (isKo() and "약초" or "Herb") end
    if mode == "ore" then return L.loopOre or (isKo() and "광맥" or "Ore") end
    if mode == "rare" then return L.loopRare or (isKo() and "희귀" or "Rare") end
    if mode == "pool" then return L.loopPool or (isKo() and "어군" or "Pool") end
    return tostring(mode or "")
end

local function readGatherSkillRank(mode)
    local wantLine = (mode == "herb") and 182 or ((mode == "ore") and 186 or nil)
    if not wantLine then return nil end
    if type(GetProfessions) == "function" and type(GetProfessionInfo) == "function" then
        local list = { pcall(GetProfessions) }
        for i = 2, #list do
            local idx = list[i]
            if type(idx) == "number" then
                local ok, _, _, rank, _, _, _, skillLine = pcall(GetProfessionInfo, idx)
                if ok and skillLine == wantLine then
                    return tonumber(rank) or 1
                end
            end
        end
    end
    if type(GetNumSkillLines) == "function" and type(GetSkillLineInfo) == "function" then
        local okN, total = pcall(GetNumSkillLines)
        for i = 1, (okN and tonumber(total) or 0) do
            local ok, name, _, _, rank = pcall(GetSkillLineInfo, i)
            if ok and type(name) == "string" then
                local ln = name:lower()
                if mode == "herb" and (ln == "약초채집" or ln == "herbalism") then return tonumber(rank) or 1 end
                if mode == "ore" and (ln == "채광" or ln == "mining") then return tonumber(rank) or 1 end
            end
        end
    end
    return nil
end

local function resolveLoopPlayerWorld()
    local panel = ns.EntityExplorerPanel
    if panel and type(panel.resolvePlayerWorldPosition) == "function" then
        local ok, inst, wx, wy = pcall(panel.resolvePlayerWorldPosition)
        if ok and safeNum(inst) and safeNum(wx) and safeNum(wy) then
            return inst, wx, wy
        end
    end
    if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then return nil end
    local okM, mapID = pcall(C_Map.GetBestMapForUnit, "player")
    mapID = okM and safeNum(mapID) or nil
    if not mapID then return nil end
    local okP, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
    if not okP or type(pos) ~= "table" then return nil end
    if C_Map.GetWorldPosFromMapPos then
        local okW, inst, world = pcall(C_Map.GetWorldPosFromMapPos, mapID, pos)
        if okW and safeNum(inst) and type(world) == "table" then
            local wx, wy = safeNum(world.x), safeNum(world.y)
            if wx and wy then return inst, wx, wy end
        end
    end
    local b = ns.ZONE_BOUNDS_BY_ID and ns.ZONE_BOUNDS_BY_ID[mapID]
    if b and b.xMax then
        local mx = safeNum(pos.x or (type(pos.GetXY) == "function" and select(1, pos:GetXY())))
        local my = safeNum(pos.y or (type(pos.GetXY) == "function" and select(2, pos:GetXY())))
        if mx and my then
            return b.mapID, b.xMax - my * (b.xMax - b.xMin), b.yMax - mx * (b.yMax - b.yMin)
        end
    end
    return nil
end

local function isFishingPoolName(en)
    if type(en) ~= "string" or en == "" then return false end
    local lo = en:lower()
    if lo:find("mistress", 1, true) or lo:find("test", 1, true) then return false end
    return lo:find("school", 1, true) ~= nil
        or lo:find("floating wreckage", 1, true) ~= nil
        or lo:find("floating debris", 1, true) ~= nil
        or lo:find("oil spill", 1, true) ~= nil
        or lo:find("patch of elemental water", 1, true) ~= nil
end

local function appendDedupNode(list, wx, wy, mx, my, name, radius)
    local rSq = radius * radius
    for i = 1, #list do
        local ex = list[i]
        local dx, dy = ex.x - wx, ex.y - wy
        if dx * dx + dy * dy <= rSq then return end
    end
    list[#list + 1] = { x = wx, y = wy, mx = mx, my = my, name = name or "" }
end

local function subsampleNodes(list, cap)
    local n = #list
    if n <= cap then return list end
    table.sort(list, function(a, b)
        if a.x ~= b.x then return a.x < b.x end
        return a.y < b.y
    end)
    local out = {}
    local step = n / cap
    for i = 0, cap - 1 do
        local idx = math.min(n, math.floor(i * step) + 1)
        out[#out + 1] = list[idx]
    end
    return out
end

function PR.CollectLoopCandidates(mode, mapID, opts)
    opts = type(opts) == "table" and opts or {}
    if not safeNum(mapID) then
        if WorldMapFrame and WorldMapFrame:IsShown() and WorldMapFrame.GetMapID then
            local okV, vm = pcall(WorldMapFrame.GetMapID, WorldMapFrame)
            if okV and safeNum(vm) then mapID = vm end
        end
        if not safeNum(mapID) and C_Map and C_Map.GetBestMapForUnit then
            local okP, pm = pcall(C_Map.GetBestMapForUnit, "player")
            if okP and safeNum(pm) then mapID = pm end
        end
    end
    if not safeNum(mapID) then return {}, nil, nil end
    local bounds = ns.ZONE_BOUNDS_BY_ID and ns.ZONE_BOUNDS_BY_ID[mapID] or nil
    if not (bounds and bounds.xMax and bounds.xMin and bounds.yMax and bounds.yMin) then
        return {}, mapID, nil
    end
    local cont = bounds.mapID
    local xSpan = bounds.xMax - bounds.xMin
    local ySpan = bounds.yMax - bounds.yMin
    if xSpan <= 0 or ySpan <= 0 then return {}, mapID, nil end

    if ns.EnsureLocations then ns.EnsureLocations() end
    local candidates = {}
    local data = _G.BayzUIMapFinderData or {}
    local getEn = ns.EntryEnglishName
    local getLoc = ns.GetLocalizedEntityName
    local share = ns.Share
    local isOtherSide = share and type(share.IsOtherSide) == "function" and share.IsOtherSide or nil

    local function worldToZone(wx, wy)
        if wx < bounds.xMin or wx > bounds.xMax or wy < bounds.yMin or wy > bounds.yMax then return nil, nil end
        return (bounds.yMax - wy) / ySpan, (bounds.xMax - wx) / xSpan
    end

    if mode == "herb" or mode == "ore" then
        local skillTbl = (mode == "herb") and (ns.HERB_SKILL_BY_OBJECT or {}) or (ns.MINE_SKILL_BY_OBJECT or {})
        local rank = safeNum(opts.skillRank) or readGatherSkillRank(mode)
        for i = 1, #data do
            local e = data[i]
            if type(e) == "table" then
                local kind = rawget(e, 2) or rawget(e, "kind")
                local id = rawget(e, 1) or rawget(e, "id")
                local need = (kind == "object" and id) and skillTbl[id] or nil
                if need and (not rank or rank <= 0 or need <= rank) then
                    local spawns = e.spawns
                    if type(spawns) == "table" then
                        local eName = (getLoc and getLoc(e)) or (getEn and getEn(e)) or loopModeLabel(mode)
                        for s = 1, #spawns do
                            local sp = spawns[s]
                            if type(sp) == "table" and sp[1] == cont and safeNum(sp[2]) and safeNum(sp[3]) then
                                local mx, my = worldToZone(sp[2], sp[3])
                                if mx and my then
                                    appendDedupNode(candidates, sp[2], sp[3], mx, my, eName, 45)
                                end
                            end
                        end
                    end
                end
            end
        end
    elseif mode == "rare" then
        for i = 1, #data do
            local e = data[i]
            if type(e) == "table" and rawget(e, "isRare") == true then
                local id = rawget(e, 1) or rawget(e, "id")
                local enemy = false
                if isOtherSide and id then
                    local okS, v = pcall(isOtherSide, id)
                    if okS and v == true then enemy = true end
                end
                if not enemy then
                    local spawns = e.spawns
                    if type(spawns) == "table" then
                        local eName = (getLoc and getLoc(e)) or (getEn and getEn(e)) or loopModeLabel(mode)
                        for s = 1, #spawns do
                            local sp = spawns[s]
                            if type(sp) == "table" then
                                if sp[1] == cont and safeNum(sp[2]) and safeNum(sp[3]) then
                                    local mx, my = worldToZone(sp[2], sp[3])
                                    if mx and my then
                                        appendDedupNode(candidates, sp[2], sp[3], mx, my, eName, 60)
                                    end
                                elseif sp[1] == -1 and sp[2] == mapID and safeNum(sp[3]) and safeNum(sp[4]) then
                                    local wx = bounds.xMax - sp[4] * xSpan
                                    local wy = bounds.yMax - sp[3] * ySpan
                                    appendDedupNode(candidates, wx, wy, sp[3], sp[4], eName, 60)
                                end
                            end
                        end
                    end
                end
            end
        end
    elseif mode == "pool" then
        local fish = _G.BayzUI_Fishing
        if type(fish) == "table" then
            if type(fish.GetPoolSpots) == "function" then
                local okF, list = pcall(fish.GetPoolSpots, mapID)
                if okF and type(list) == "table" then
                    for _, pt in ipairs(list) do
                        local mx = safeNum(pt.x or pt.mx)
                        local my = safeNum(pt.y or pt.my)
                        if mx and my then
                            if mx > 1 or my > 1 then mx, my = mx / 100, my / 100 end
                            if mx >= 0 and mx <= 1 and my >= 0 and my <= 1 then
                                local wx = bounds.xMax - my * xSpan
                                local wy = bounds.yMax - mx * ySpan
                                appendDedupNode(candidates, wx, wy, mx, my, pt.name or loopModeLabel("pool"), 45)
                            end
                        end
                    end
                end
            else
                local rawPools = (type(fish.Data) == "table" and type(fish.Data.pools) == "table" and fish.Data.pools[mapID])
                    or (type(fish.pools) == "table" and fish.pools[mapID])
                if type(rawPools) == "table" and #rawPools >= 3 then
                    if type(rawPools[1]) == "number" then
                        for idx = 1, #rawPools - 2, 3 do
                            local mx = safeNum(rawPools[idx + 1])
                            local my = safeNum(rawPools[idx + 2])
                            if mx and my then
                                if mx > 1 or my > 1 then mx, my = mx / 100, my / 100 end
                                if mx >= 0 and mx <= 1 and my >= 0 and my <= 1 then
                                    local wx = bounds.xMax - my * xSpan
                                    local wy = bounds.yMax - mx * ySpan
                                    appendDedupNode(candidates, wx, wy, mx, my, loopModeLabel("pool"), 45)
                                end
                            end
                        end
                    else
                        for _, pt in ipairs(rawPools) do
                            if type(pt) == "table" then
                                local mx = safeNum(pt.x or pt.mx or pt[1])
                                local my = safeNum(pt.y or pt.my or pt[2])
                                if mx and my then
                                    if mx > 1 or my > 1 then mx, my = mx / 100, my / 100 end
                                    if mx >= 0 and mx <= 1 and my >= 0 and my <= 1 then
                                        local wx = bounds.xMax - my * xSpan
                                        local wy = bounds.yMax - mx * ySpan
                                        appendDedupNode(candidates, wx, wy, mx, my, pt.name or loopModeLabel("pool"), 45)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        for i = 1, #data do
            local e = data[i]
            if type(e) == "table" then
                local kind = rawget(e, 2) or rawget(e, "kind")
                local id = rawget(e, 1) or rawget(e, "id")
                if kind == "object" and id ~= 180184 then
                    local en = getEn and getEn(e) or (type(rawget(e, "names")) == "table" and rawget(e, "names").enUS) or nil
                    if isFishingPoolName(en) then
                        local spawns = e.spawns
                        if type(spawns) == "table" then
                            local eName = (getLoc and getLoc(e)) or en or loopModeLabel("pool")
                            for s = 1, #spawns do
                                local sp = spawns[s]
                                if type(sp) == "table" and sp[1] == cont and safeNum(sp[2]) and safeNum(sp[3]) then
                                    local mx, my = worldToZone(sp[2], sp[3])
                                    if mx and my then
                                        appendDedupNode(candidates, sp[2], sp[3], mx, my, eName, 45)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    candidates = subsampleNodes(candidates, opts.maxNodes or MAX_LOOP_NODES)
    return candidates, mapID, cont
end

function PR.SolveLoopTSP(nodes, startX, startY)
    if type(nodes) ~= "table" or #nodes == 0 then return {}, 0 end
    local pts = subsampleNodes(nodes, MAX_LOOP_NODES)
    local n = #pts
    if n == 1 then
        return { pts[1] }, 0
    end

    local dmat = {}
    for i = 1, n do
        local row = {}
        local xi, yi = pts[i].x, pts[i].y
        for j = 1, n do
            if i == j then
                row[j] = 0
            else
                local dx, dy = xi - pts[j].x, yi - pts[j].y
                row[j] = math.sqrt(dx * dx + dy * dy)
            end
        end
        dmat[i] = row
    end

    local startIdx = 1
    if safeNum(startX) and safeNum(startY) then
        local bestD = math.huge
        for i = 1, n do
            local dx, dy = pts[i].x - startX, pts[i].y - startY
            local d = dx * dx + dy * dy
            if d < bestD then
                bestD, startIdx = d, i
            end
        end
    end

    -- Nearest-Neighbor initial tour
    local visited = { [startIdx] = true }
    local tour = { startIdx }
    local cur = startIdx
    for step = 2, n do
        local bestNext, bestD = nil, math.huge
        local row = dmat[cur]
        for j = 1, n do
            if not visited[j] and row[j] < bestD then
                bestNext, bestD = j, row[j]
            end
        end
        if not bestNext then break end
        visited[bestNext] = true
        tour[step] = bestNext
        cur = bestNext
    end

    -- 2-opt cyclic loop improvement
    if n >= 4 then
        for _ = 1, 25 do
            local improved = false
            for i = 1, n - 2 do
                local a, b = tour[i], tour[i + 1]
                local dab = dmat[a][b]
                for k = i + 2, n do
                    if not (i == 1 and k == n) then
                        local c = tour[k]
                        local d = tour[(k % n) + 1]
                        if dmat[a][c] + dmat[b][d] + 1e-4 < dab + dmat[c][d] then
                            local lo, hi = i + 1, k
                            while lo < hi do
                                tour[lo], tour[hi] = tour[hi], tour[lo]
                                lo = lo + 1
                                hi = hi - 1
                            end
                            b = tour[i + 1]
                            dab = dmat[a][b]
                            improved = true
                        end
                    end
                end
            end
            if not improved then break end
        end
    end

    -- Rotate tour so closest node to player is index 1
    if safeNum(startX) and safeNum(startY) then
        local bestPos, bestD = 1, math.huge
        for pos = 1, n do
            local p = pts[tour[pos]]
            local dx, dy = p.x - startX, p.y - startY
            local d = dx * dx + dy * dy
            if d < bestD then bestD, bestPos = d, pos end
        end
        if bestPos > 1 then
            local rotated = {}
            for i = 0, n - 1 do
                rotated[i + 1] = tour[((bestPos - 1 + i) % n) + 1]
            end
            tour = rotated
        end
    end

    local ordered = {}
    local totalYards = 0
    for i = 1, n do
        ordered[i] = pts[tour[i]]
        local nxt = tour[(i % n) + 1]
        totalYards = totalYards + dmat[tour[i]][nxt]
    end
    return ordered, totalYards
end

local function hideMinimapLoopDots()
    for i = 1, #miniLoopDots do
        miniLoopDots[i]:Hide()
    end
end

local function resolveMinimapRadius()
    if C_Minimap and type(C_Minimap.GetViewRadius) == "function" then
        local ok, r = pcall(C_Minimap.GetViewRadius)
        if ok and safeNum(r) and r > 0 then return r end
    end
    local zoom = Minimap and type(Minimap.GetZoom) == "function" and select(2, pcall(Minimap.GetZoom, Minimap))
    if not safeNum(zoom) then return nil end
    local indoors = type(IsIndoors) == "function" and select(2, pcall(IsIndoors)) == true
    return (indoors and LOOP_MINI_INDOOR or LOOP_MINI_OUTDOOR)[zoom]
end

local function updateMinimapLoopDots(pInst, pwx, pwy)
    if not (activeLoop and Minimap and type(Minimap.GetWidth) == "function") then
        hideMinimapLoopDots()
        return
    end
    if type(IsInInstance) == "function" and select(2, pcall(IsInInstance)) == true then
        hideMinimapLoopDots()
        return
    end
    if not (pInst and pwx and pwy and activeLoop.continent == pInst) then
        hideMinimapLoopDots()
        return
    end
    local radius = resolveMinimapRadius()
    local halfW = (Minimap:GetWidth() or 0) / 2
    if not (radius and radius > 0 and halfW > 0) then
        hideMinimapLoopDots()
        return
    end
    local getCVar = (C_CVar and C_CVar.GetCVar) or (type(GetCVar) == "function" and GetCVar) or nil
    local rotate = false
    if getCVar then
        local okC, val = pcall(getCVar, "rotateMinimap")
        rotate = okC and val == "1"
    end
    local facing = 0
    if rotate and type(GetPlayerFacing) == "function" then
        local okF, fVal = pcall(GetPlayerFacing)
        if okF and safeNum(fVal) then facing = fVal else hideMinimapLoopDots(); return end
    end
    local cf, sf = math.cos(facing), math.sin(facing)
    local scale = halfW / radius
    local limitSq = (radius * 0.92) ^ 2
    local col = LOOP_COLORS[activeLoop.mode] or LOOP_COLORS.herb
    local used = 0
    local maxMini = 28

    for idx, node in ipairs(activeLoop.nodes) do
        if used >= maxMini then break end
        local north, east = node.x - pwx, pwy - node.y
        if north * north + east * east <= limitSq then
            local ex, ny = east, north
            if rotate then
                ex = east * cf + north * sf
                ny = -east * sf + north * cf
            end
            used = used + 1
            local dot = miniLoopDots[used]
            if not dot then
                dot = Minimap:CreateTexture(nil, "OVERLAY")
                dot:SetTexture("Interface\\Buttons\\WHITE8X8")
                miniLoopDots[used] = dot
            end
            local isCur = (idx == activeLoop.currentIdx)
            dot:SetSize(isCur and 7 or 4, isCur and 7 or 4)
            if isCur then
                dot:SetColorTexture(1.0, 0.88, 0.25, 1.0)
            else
                dot:SetColorTexture(col[1], col[2], col[3], 0.90)
            end
            dot:ClearAllPoints()
            dot:SetPoint("CENTER", Minimap, "CENTER", ex * scale, ny * scale)
            dot:Show()
        end
    end
    for i = used + 1, #miniLoopDots do
        miniLoopDots[i]:Hide()
    end
end

local function pointToLoopNode(idx)
    if not (activeLoop and activeLoop.nodes and activeLoop.nodes[idx]) then return false end
    local node = activeLoop.nodes[idx]
    local total = #activeLoop.nodes
    local L = ns.L or {}
    local modeText = loopModeLabel(activeLoop.mode)
    local label = string.format(L.loopNextFmt or "[%s %d/%d] %s", modeText, idx, total, node.name or modeText)

    if C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates then
        local allowed = not C_Map.CanSetUserWaypointOnMap or select(2, pcall(C_Map.CanSetUserWaypointOnMap, activeLoop.mapID)) ~= false
        if allowed then
            local okPt, pt = pcall(UiMapPoint.CreateFromCoordinates, activeLoop.mapID, node.mx, node.my)
            if okPt and pt then
                if ns.SetWaypointSilently then
                    pcall(ns.SetWaypointSilently, pt)
                else
                    pcall(C_Map.SetUserWaypoint, pt)
                end
                if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
                    pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true)
                end
            end
        end
    end
    if ns.SetWaypointArrowLabel then
        pcall(ns.SetWaypointArrowLabel, label, "BayzUI - Map Finder")
    end
    local arrow = _G.BayzUI_WaypointArrow
    if type(arrow) == "table" and type(arrow.Refresh) == "function" then
        pcall(arrow.Refresh)
    end
    return true
end

local function acquireLoopDot(idx)
    local d = loopDots[idx]
    if d then return d end
    local f = ensureOverlayFrame()
    if not f then return nil end
    d = f:CreateTexture(nil, "OVERLAY")
    d:SetTexture("Interface\\Buttons\\WHITE8X8")
    loopDots[idx] = d
    return d
end

local function acquireLoopMarker(idx)
    local m = loopMarkers[idx]
    if m then return m end
    local f = ensureOverlayFrame()
    if not f then return nil end
    m = f:CreateTexture(nil, "OVERLAY", nil, 2)
    m:SetTexture("Interface\\Buttons\\WHITE8X8")
    loopMarkers[idx] = m
    return m
end

renderLoopOverlayOnCanvas = function(f, cw, ch, viewMapID)
    for _, d in ipairs(loopDots) do d:Hide() end
    for _, m in ipairs(loopMarkers) do m:Hide() end
    if not (activeLoop and activeLoop.mapID == viewMapID and activeLoop.nodes and #activeLoop.nodes > 0) then
        return
    end
    local col = LOOP_COLORS[activeLoop.mode] or LOOP_COLORS.herb
    local nodes = activeLoop.nodes
    local n = #nodes
    local dotIdx = 0
    local maxDots = 320

    for i = 1, n do
        local a = nodes[i]
        local b = nodes[(i % n) + 1]
        local x1, y1 = a.mx * cw, a.my * ch
        local x2, y2 = b.mx * cw, b.my * ch
        local dx, dy = x2 - x1, y2 - y1
        local segLen = math.sqrt(dx * dx + dy * dy)
        local steps = math.max(1, math.min(18, math.floor(segLen / 9)))
        for s = 1, steps - 1 do
            if dotIdx >= maxDots then break end
            local t = s / steps
            dotIdx = dotIdx + 1
            local dot = acquireLoopDot(dotIdx)
            if dot then
                local isActiveLeg = (i == activeLoop.currentIdx)
                dot:SetSize(isActiveLeg and 4 or 3, isActiveLeg and 4 or 3)
                if isActiveLeg then
                    dot:SetColorTexture(1.0, 0.88, 0.30, 0.95)
                else
                    dot:SetColorTexture(col[1], col[2], col[3], 0.72)
                end
                dot:ClearAllPoints()
                dot:SetPoint("CENTER", f, "TOPLEFT", x1 + dx * t, -(y1 + dy * t))
                dot:Show()
            end
        end

        local mk = acquireLoopMarker(i)
        if mk then
            local isCur = (i == activeLoop.currentIdx)
            mk:SetSize(isCur and 9 or 6, isCur and 9 or 6)
            if isCur then
                mk:SetColorTexture(1.0, 0.88, 0.20, 1.0)
            else
                mk:SetColorTexture(col[1], col[2], col[3], 0.95)
            end
            mk:ClearAllPoints()
            mk:SetPoint("CENTER", f, "TOPLEFT", x1, -y1)
            mk:Show()
        end
    end
end

function PR.CheckLoopAdvance(overrideInst, overrideX, overrideY)
    if not activeLoop then
        loopDriver:SetScript("OnUpdate", nil)
        if loopDriver.Hide then loopDriver:Hide() end
        hideMinimapLoopDots()
        return false, nil
    end
    local pInst, pwx, pwy
    if safeNum(overrideInst) and safeNum(overrideX) and safeNum(overrideY) then
        pInst, pwx, pwy = overrideInst, overrideX, overrideY
    else
        pInst, pwx, pwy = resolveLoopPlayerWorld()
    end
    if not (pInst and pwx and pwy) then return false, activeLoop.currentIdx end

    local advanced = false
    if activeLoop.continent == pInst then
        local target = activeLoop.nodes[activeLoop.currentIdx]
        if target then
            local dx, dy = target.x - pwx, target.y - pwy
            if dx * dx + dy * dy <= LOOP_ADVANCE_YARDS * LOOP_ADVANCE_YARDS then
                activeLoop.currentIdx = (activeLoop.currentIdx % #activeLoop.nodes) + 1
                activeLoop.visited = (activeLoop.visited or 0) + 1
                pointToLoopNode(activeLoop.currentIdx)
                advanced = true
                if WorldMapFrame and WorldMapFrame:IsShown() then
                    pcall(PR.RenderOverlays)
                end
            end
        end
    end
    updateMinimapLoopDots(pInst, pwx, pwy)
    return advanced, activeLoop.currentIdx
end

function PR.AdvanceLoop()
    if not (activeLoop and activeLoop.nodes and #activeLoop.nodes > 0) then return false, nil end
    activeLoop.currentIdx = (activeLoop.currentIdx % #activeLoop.nodes) + 1
    activeLoop.visited = (activeLoop.visited or 0) + 1
    pointToLoopNode(activeLoop.currentIdx)
    if WorldMapFrame and WorldMapFrame:IsShown() then
        pcall(PR.RenderOverlays)
    end
    local pInst, pwx, pwy = resolveLoopPlayerWorld()
    if pInst and pwx and pwy then
        updateMinimapLoopDots(pInst, pwx, pwy)
    end
    if ns.SyncLoopUI then pcall(ns.SyncLoopUI) end
    local node = activeLoop.nodes[activeLoop.currentIdx]
    local L = ns.L or {}
    local modeText = loopModeLabel(activeLoop.mode)
    local msg = string.format(L.loopNextFmt or "[%s %d/%d] %s", modeText, activeLoop.currentIdx, #activeLoop.nodes, (node and node.name) or modeText)
    if ns.SetSearchStatusText then pcall(ns.SetSearchStatusText, msg) end
    return true, activeLoop.currentIdx
end

local function loopOnUpdate(self, elapsed)
    loopElapsed = loopElapsed + (elapsed or 0)
    if loopElapsed < LOOP_TICK then return end
    loopElapsed = 0
    if not activeLoop then
        self:SetScript("OnUpdate", nil)
        if self.Hide then self:Hide() end
        hideMinimapLoopDots()
        return
    end
    pcall(PR.CheckLoopAdvance)
end

function PR.ClearLoop(silent)
    local had = activeLoop ~= nil
    activeLoop = nil
    loopElapsed = 0
    loopDriver:SetScript("OnUpdate", nil)
    if loopDriver.Hide then loopDriver:Hide() end
    hideMinimapLoopDots()
    for _, d in ipairs(loopDots) do d:Hide() end
    for _, m in ipairs(loopMarkers) do m:Hide() end
    if ns.SyncLoopUI then pcall(ns.SyncLoopUI) end
    if had and not silent then
        local L = ns.L or {}
        local msg = L.loopCleared or "Loop route cleared."
        if ns.SetSearchStatusText then pcall(ns.SetSearchStatusText, msg) end
        if ns.ChatPrint then ns.ChatPrint(msg) end
    end
    return had
end

function PR.SetLoopMode(mode)
    if mode == "herb" or mode == "ore" or mode == "rare" or mode == "pool" then
        loopSelectedMode = mode
    end
    return loopSelectedMode
end

function PR.GetLoopMode()
    return loopSelectedMode
end

function PR.GetActiveLoop()
    return activeLoop
end

function PR.GetLoopDriver()
    return loopDriver
end

function PR.StartLoop(mode, mapID, opts)
    opts = type(opts) == "table" and opts or {}
    if mode == "off" or mode == nil then
        PR.ClearLoop(opts.silent)
        return nil
    end
    loopSelectedMode = mode
    local L = ns.L or {}
    local candidates, resolvedMap, continent = PR.CollectLoopCandidates(mode, mapID, opts)
    if #candidates == 0 then
        local msg = string.format(L.loopEmptyFmt or "No %s spots in this zone.", loopModeLabel(mode))
        if ns.SetSearchStatusText then pcall(ns.SetSearchStatusText, msg) end
        if ns.ChatPrint and not opts.silent then ns.ChatPrint(msg) end
        return nil, "empty"
    end

    local startX, startY = opts.startX, opts.startY
    if not (safeNum(startX) and safeNum(startY)) then
        local pInst, pwx, pwy = resolveLoopPlayerWorld()
        if pInst == continent and pwx and pwy then
            startX, startY = pwx, pwy
        end
    end

    local ordered, totalYards = PR.SolveLoopTSP(candidates, startX, startY)
    activeLoop = {
        mode = mode,
        mapID = resolvedMap,
        continent = continent,
        nodes = ordered,
        currentIdx = 1,
        totalYards = math.floor(totalYards + 0.5),
        visited = 0,
    }
    pointToLoopNode(1)
    loopElapsed = 0
    loopDriver:SetScript("OnUpdate", loopOnUpdate)
    if loopDriver.Show then loopDriver:Show() end

    if WorldMapFrame and WorldMapFrame:IsShown() then
        pcall(PR.RenderOverlays)
    end
    if startX and startY and continent then
        updateMinimapLoopDots(continent, startX, startY)
    end
    if ns.SyncLoopUI then pcall(ns.SyncLoopUI) end

    local msg = string.format(L.loopStartedFmt or "Loop route (%s): %d stops · %d yd",
        loopModeLabel(mode), #ordered, activeLoop.totalYards)
    if ns.SetSearchStatusText then pcall(ns.SetSearchStatusText, msg) end
    if ns.ChatPrint and not opts.silent then ns.ChatPrint(msg) end
    return activeLoop
end

-- ============================================================================
-- BestGear Wishlist World Map Pin Layer ("★ 위시리스트 출처")
-- ============================================================================

local WishlistPins = {}
ns.WishlistPins = WishlistPins

local wishPinPool = {}
local wishActiveCount = 0
local subscribedOnChangedFn = nil

local function wishCanvas()
    return (WorldMapFrame and WorldMapFrame.GetCanvas and WorldMapFrame:GetCanvas())
        or (_G.BayzUIWorldMapDock and _G.BayzUIWorldMapDock:GetCanvas())
        or WorldMapFrame
end

local function wishZoomGrow(cScale)
    local sc = WorldMapFrame and WorldMapFrame.ScrollContainer
    local minScale
    if sc and sc.GetScaleForMinZoom then
        local ok, v = pcall(sc.GetScaleForMinZoom, sc)
        if ok and safeNum(v) and v > 0 then minScale = v end
    end
    if not minScale or not cScale or cScale <= minScale then return 1 end
    local factor = (cScale / minScale) ^ 0.6
    return factor > 3 and 3 or factor
end

local function projectPointToView(srcMapID, sx, sy, viewMapID)
    if srcMapID == viewMapID then return sx, sy end
    if C_Map and type(C_Map.GetMapRectOnMap) == "function" then
        local ok, minX, maxX, minY, maxY = pcall(C_Map.GetMapRectOnMap, srcMapID, viewMapID)
        if ok and safeNum(minX) and safeNum(maxX) and safeNum(minY) and safeNum(maxY) and maxX > minX and maxY > minY then
            local vx = minX + sx * (maxX - minX)
            local vy = minY + sy * (maxY - minY)
            if vx >= 0 and vx <= 1 and vy >= 0 and vy <= 1 then return vx, vy end
        end
    end
    return nil, nil
end

function WishlistPins.IsEnabled()
    return not (ns.DB and ns.DB.showWishlistPins == false)
end

function WishlistPins.SetEnabled(on)
    if ns.DB then ns.DB.showWishlistPins = on and true or false end
    WishlistPins.Refresh()
    if ns.SyncWishlistUI then pcall(ns.SyncWishlistUI) end
end

function WishlistPins.Toggle()
    WishlistPins.SetEnabled(not WishlistPins.IsEnabled())
    return WishlistPins.IsEnabled()
end

function WishlistPins.HideAll()
    for i = 1, #wishPinPool do
        wishPinPool[i]:Hide()
    end
    wishActiveCount = 0
end

function WishlistPins.Subscribe()
    local bg = _G.BayzUI_BestGear
    if type(bg) ~= "table" or type(bg.OnWishlistChanged) ~= "function" then return false end
    if subscribedOnChangedFn == bg.OnWishlistChanged then return true end
    subscribedOnChangedFn = bg.OnWishlistChanged
    pcall(bg.OnWishlistChanged, function()
        WishlistPins.Refresh()
    end)
    return true
end

function WishlistPins.CollectRawPins()
    local bg = _G.BayzUI_BestGear
    if type(bg) ~= "table" or type(bg.GetWishlistPins) ~= "function" then return {} end
    WishlistPins.Subscribe()
    local ok, raw = pcall(bg.GetWishlistPins)
    if not ok or type(raw) ~= "table" then return {} end

    local project = ns.ProjectSpawnToWorldMapCoords
    local idx = ns.EntityIndex and ns.EntityIndex()
    local out = {}

    for _, p in ipairs(raw) do
        if type(p) == "table" then
            local mapID = safeNum(p.mapID or p.uiMapID)
            local x = safeNum(p.x or p.mx)
            local y = safeNum(p.y or p.my)
            if x and y and (x > 1 or y > 1) then x, y = x / 100, y / 100 end
            if not (mapID and x and y) and type(p.spawn) == "table" and project then
                local okP, pm, px, py = pcall(project, p.spawn, nil)
                if okP and safeNum(pm) and safeNum(px) and safeNum(py) then
                    mapID, x, y = pm, px, py
                end
            end
            local itemID = safeNum(p.itemID or p.id)
            if not (mapID and x and y) and itemID and idx and idx.item and idx.item[itemID] and project then
                local e = idx.item[itemID]
                local sp = type(e.spawns) == "table" and e.spawns[1] or nil
                if sp then
                    local okP, pm, px, py = pcall(project, sp, nil)
                    if okP and safeNum(pm) and safeNum(px) and safeNum(py) then
                        mapID, x, y = pm, px, py
                    end
                end
            end
            if mapID and x and y and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
                local itemName = safeStr(p.itemName or p.name)
                    or (itemID and C_Item and C_Item.GetItemNameByID and safeStr(select(2, pcall(C_Item.GetItemNameByID, itemID))))
                    or (itemID and ("#" .. tostring(itemID)) or "?")
                local source = safeStr(p.source or p.sourceName or p.boss or p.place or p.zone) or ""
                out[#out + 1] = {
                    mapID = mapID,
                    x = x,
                    y = y,
                    itemID = itemID,
                    itemName = itemName,
                    source = source,
                    dropRate = safeStr(p.dropRate) or (safeNum(p.dropRate) and (tostring(p.dropRate) .. "%") or nil),
                }
            end
        end
    end
    return out
end

local function acquireWishPin(idx, parent)
    local pin = wishPinPool[idx]
    if pin then return pin end
    pin = CreateFrame("Button", nil, parent)
    if ns.GamePad and ns.GamePad.MapMark then ns.GamePad.MapMark(pin) end
    pin:EnableMouse(true)
    pin:RegisterForClicks("LeftButtonUp")
    if pin.SetPropagateMouseClicks and not (InCombatLockdown and InCombatLockdown()) then
        pcall(pin.SetPropagateMouseClicks, pin, false)
    end
    pin:SetSize(18, 18)
    pin:SetFrameStrata("HIGH")

    pin.glow = pin:CreateTexture(nil, "BACKGROUND")
    pin.glow:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask")
    pin.glow:SetPoint("CENTER")
    pin.glow:SetSize(22, 22)
    pin.glow:SetVertexColor(1.0, 0.82, 0.15, 0.45)

    pin.bg = pin:CreateTexture(nil, "BORDER")
    pin.bg:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask")
    pin.bg:SetPoint("CENTER")
    pin.bg:SetSize(17, 17)
    pin.bg:SetVertexColor(0.10, 0.08, 0.03, 0.92)

    pin.star = pin:CreateTexture(nil, "ARTWORK")
    pin.star:SetPoint("CENTER")
    pin.star:SetSize(14, 14)
    pin.star:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcons")
    pin.star:SetTexCoord(0, 0.25, 0, 0.25)

    pin:SetScript("OnEnter", function(self)
        local grp = self.group
        if not (grp and GameTooltip) then return end
        local front = ns.WorldMapCanvasEnhancer and ns.WorldMapCanvasEnhancer.mapPinFront
        if front then pcall(front().Raise, self) end
        local L = ns.L or {}
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L.wishlistTitle or "★ Wishlist Source", 1.0, 0.84, 0.20)
        for i, item in ipairs(grp.items) do
            if i > 10 then
                GameTooltip:AddLine("+" .. tostring(#grp.items - 10), 0.655, 0.725, 0.773)
                break
            end
            local right = item.source or ""
            if item.dropRate and item.dropRate ~= "" then
                right = right ~= "" and (right .. " (" .. item.dropRate .. ")") or item.dropRate
            end
            if right ~= "" then
                GameTooltip:AddDoubleLine("★ " .. item.itemName, right, 1.0, 0.94, 0.68, 0.75, 0.82, 0.88)
            else
                GameTooltip:AddLine("★ " .. item.itemName, 1.0, 0.94, 0.68)
            end
        end
        GameTooltip:AddLine(L.wishlistClickHint or "Click: Set waypoint & smart flight", 0.45, 0.82, 1.0)
        GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
        GameTooltip:Show()
        if _G.BayzUITooltipTagSizer and _G.BayzUITooltipTagSizer.Refit then
            pcall(_G.BayzUITooltipTagSizer.Refit, GameTooltip)
        end
    end)
    pin:SetScript("OnLeave", function()
        if GameTooltip then GameTooltip:Hide() end
    end)
    pin:SetScript("OnClick", function(self)
        local grp = self.group
        if not (grp and grp.items and grp.items[1]) then return end
        local first = grp.items[1]
        local label = "★ " .. tostring(first.itemName or "")
        if _G.BayzUIMapFinderAPI and type(_G.BayzUIMapFinderAPI.PlanSmartRoute) == "function" then
            _G.BayzUIMapFinderAPI.PlanSmartRoute(first.mapID, first.x, first.y, label)
        end
    end)
    if ns.PassMapRightClicks then ns.PassMapRightClicks(pin) end
    wishPinPool[idx] = pin
    return pin
end

local function anchorWishPin(pin, canvasFrame, cw, ch, cScale)
    local grp = pin.group
    local pinScale = wishZoomGrow(cScale) / cScale
    pin:SetScale(pinScale)
    pin:ClearAllPoints()
    pin:SetPoint("CENTER", canvasFrame, "TOPLEFT", grp.vx * cw / pinScale, -grp.vy * ch / pinScale)
end

function WishlistPins.Refresh()
    WishlistPins.HideAll()
    if not WishlistPins.IsEnabled() then return 0 end
    if not (WorldMapFrame and WorldMapFrame:IsShown()) then return 0 end
    local viewMapID = WorldMapFrame.GetMapID and WorldMapFrame:GetMapID()
    if not safeNum(viewMapID) then return 0 end
    local canvasFrame = wishCanvas()
    if not canvasFrame then return 0 end
    local cw, ch = canvasFrame:GetWidth() or 0, canvasFrame:GetHeight() or 0
    if cw <= 1 or ch <= 1 then return 0 end
    local cScale = (WorldMapFrame.GetCanvasScale and WorldMapFrame:GetCanvasScale()) or 1
    if not safeNum(cScale) or cScale <= 0 then cScale = 1 end

    local rawPins = WishlistPins.CollectRawPins()
    if #rawPins == 0 then return 0 end

    local groups = {}
    local mergePx = 14 / cScale
    for _, item in ipairs(rawPins) do
        local vx, vy = projectPointToView(item.mapID, item.x, item.y, viewMapID)
        if vx and vy then
            local px, py = vx * cw, vy * ch
            local grp
            for _, g in ipairs(groups) do
                if math.abs(g.px - px) < mergePx and math.abs(g.py - py) < mergePx then
                    grp = g
                    break
                end
            end
            if not grp then
                grp = { vx = vx, vy = vy, px = px, py = py, items = {}, seen = {} }
                groups[#groups + 1] = grp
            end
            local dedupKey = tostring(item.itemID or item.itemName) .. ":" .. tostring(item.source or "")
            if not grp.seen[dedupKey] then
                grp.seen[dedupKey] = true
                grp.items[#grp.items + 1] = item
            end
        end
    end

    local baseLevel = canvasFrame:GetFrameLevel() or 10
    for idx, grp in ipairs(groups) do
        local pin = acquireWishPin(idx, canvasFrame)
        pin:SetParent(canvasFrame)
        pin:SetFrameLevel(baseLevel + 430)
        pin.group = grp
        anchorWishPin(pin, canvasFrame, cw, ch, cScale)
        pin:Show()
        wishActiveCount = idx
    end
    return wishActiveCount
end

function WishlistPins.Rescale()
    if wishActiveCount == 0 or not (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    local canvasFrame = wishCanvas()
    if not canvasFrame then return end
    local cw, ch = canvasFrame:GetWidth() or 0, canvasFrame:GetHeight() or 0
    if cw <= 1 or ch <= 1 then return end
    local cScale = (WorldMapFrame.GetCanvasScale and WorldMapFrame:GetCanvasScale()) or 1
    if not safeNum(cScale) or cScale <= 0 then cScale = 1 end
    for i = 1, wishActiveCount do
        local pin = wishPinPool[i]
        if pin and pin:IsShown() and pin.group then
            anchorWishPin(pin, canvasFrame, cw, ch, cScale)
        end
    end
end

function WishlistPins.GetActiveCount()
    return wishActiveCount
end

function WishlistPins.GetPins()
    return wishPinPool
end

ns.RefreshWishlistPins = WishlistPins.Refresh
ns.RescaleWishlistPins = WishlistPins.Rescale
ns.ToggleWishlistPins = WishlistPins.Toggle
