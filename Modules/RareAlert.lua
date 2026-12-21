local _, ns = ...
local type, pairs, ipairs, tonumber, tostring, select, pcall = type, pairs, ipairs, tonumber, tostring, select, pcall

local RareAlertNotifier = ns.RareAlertNotifier or {}
ns.RareAlertNotifier = RareAlertNotifier
ns.RareAlert = RareAlertNotifier

local Theme = ns.Theme
local L = ns.L

local REPEAT_COOLDOWN = 300
local SHARED_ALERT_COOLDOWN = 45
local SHARED_FRESH_MAX_AGE = 180
local LIVE_REPORT_COOLDOWN = 15
local DEATH_REPORT_COOLDOWN = 180
local LIVE_STATUS_MAX_AGE = 3600
local CARD_LIFETIME = 15
local CARD_FADE = 1.2
local RARE_CLASSIFICATIONS = { rare = true, rareelite = true }

local rareEntityById
local lastAlertAt = {}
local lastSharedAlertAt = 0
local lastSharedSeenAt = {}
local lastLiveReportAt = {}
local lastDeathReportAt = {}
local observedRares = {}
local currentLayerID = nil
local alertCard

local function isKo()
    return ns.activeLocale == "koKR" or (ns.activeLocale == nil and type(GetLocale) == "function" and GetLocale() == "koKR")
end

local function tr(ko, en)
    return isKo() and ko or en
end

local function getShare()
    local s = ns.Share or _G.BayzUI_Share
    return type(s) == "table" and s or nil
end

local function nowEpoch()
    if type(GetServerTime) == "function" then
        local ok, t = pcall(GetServerTime)
        if ok and type(t) == "number" and not (issecretvalue and issecretvalue(t)) and t > 0 then return t end
    end
    return (type(time) == "function" and time()) or 0
end

local function safeNum(v)
    if issecretvalue and issecretvalue(v) then return nil end
    local n = tonumber(v)
    if not n or n ~= n or n == math.huge or n == -math.huge then return nil end
    return n
end

local function extractLayerFromGuid(guid)
    if type(guid) ~= "string" or (issecretvalue and issecretvalue(guid)) then return nil end
    local kind, _, _, _, zoneUID = guid:match("^(%a+)%-(%d+)%-(%d+)%-(%d+)%-(%d+)%-")
    if (kind == "Creature" or kind == "Vehicle" or kind == "GameObject") and zoneUID then
        local z = tonumber(zoneUID)
        if z and z > 0 then return z end
    end
    return nil
end

local function observeLayerFromUnit(unit)
    local guid = UnitGUID and UnitGUID(unit)
    local z = extractLayerFromGuid(guid)
    if not z then return nil end
    currentLayerID = z
    local share = getShare()
    if share and type(share.SetCurrentLayer) == "function" then
        pcall(share.SetCurrentLayer, z)
    end
    return z
end

local function resolveCurrentLayer()
    local share = getShare()
    if share and type(share.GetCurrentLayer) == "function" then
        local ok, z = pcall(share.GetCurrentLayer)
        z = ok and safeNum(z) or nil
        if z and z > 0 then return math.floor(z) end
    end
    local gf = _G.BayzUI_GroupFinder
    if type(gf) == "table" and type(gf.CurrentLayerInfo) == "function" then
        local ok, z = pcall(gf.CurrentLayerInfo)
        z = ok and safeNum(z) or nil
        if z and z > 0 then return math.floor(z) end
    end
    return currentLayerID
end

RareAlertNotifier.GetCurrentLayer = resolveCurrentLayer

local normalizeLiveRare

function RareAlertNotifier.GetTrackedZoneRare()
    if alertCard and alertCard:IsShown() and (alertCard.targetName or alertCard.pinName) then
        return {
            name = alertCard.targetName or alertCard.pinName,
            entity = alertCard.entity,
            spawnIdx = alertCard.spawnIdx,
            mapID = alertCard.routeMapID,
            x = alertCard.routeX,
            y = alertCard.routeY,
            layer = alertCard.rareLayer,
            shared = alertCard.isShared == true,
        }
    end
    local share = getShare()
    if not share then return nil end
    local pMapID = RareAlertNotifier.resolvePlayerLocation and RareAlertNotifier.resolvePlayerLocation()
    if not pMapID then return nil end
    local list
    if type(share.GetAllLiveRares) == "function" then
        local ok, res = pcall(share.GetAllLiveRares)
        if ok and type(res) == "table" then list = res end
    elseif type(share.GetLiveRares) == "function" then
        local ok, res = pcall(share.GetLiveRares, pMapID)
        if ok and type(res) == "table" then list = res end
    end
    if type(list) ~= "table" then return nil end
    local myLayer = resolveCurrentLayer()
    local best
    for key, raw in pairs(list) do
        if type(raw) == "table" then
            local rawNpcId = safeNum(raw.npcID or raw.npcId or raw.id or key)
            local rec = normalizeLiveRare(rawNpcId and math.floor(rawNpcId) or nil, raw)
            if rec and rec.mapID == pMapID and not rec.dead
                and (not rec.age or (rec.age >= 0 and rec.age < LIVE_STATUS_MAX_AGE)) then
                local layerOk = not (rec.layer and rec.layer > 0 and myLayer and myLayer > 0) or rec.layer == myLayer
                if layerOk and (not best or (rec.age or 0) < (best.age or math.huge)) then
                    best = rec
                    best.rawName = type(raw.name) == "string" and raw.name or nil
                end
            end
        end
    end
    if not best then return nil end
    local npcId = safeNum(best.npcId)
    local byId = rareEntityById or RareAlertNotifier.buildRareEntityIndex()
    local entity = npcId and byId and byId[math.floor(npcId)] or nil
    local shareName
    if npcId and type(share.SourceName) == "function" then
        local okName, sn = pcall(share.SourceName, "n" .. math.floor(npcId))
        if okName and type(sn) == "string" and sn ~= "" then shareName = sn end
    end
    local name = (entity and ns.GetLocalizedEntityName and ns.GetLocalizedEntityName(entity))
        or shareName
        or best.rawName
        or (npcId and ("NPC #" .. tostring(math.floor(npcId))))
    if not name then return nil end
    return {
        name = name,
        npcID = npcId and math.floor(npcId) or nil,
        entity = entity,
        spawnIdx = entity and RareAlertNotifier.findNearestSpawnIndex and RareAlertNotifier.findNearestSpawnIndex(entity, best.mapID or pMapID, best.x, best.y) or 1,
        mapID = best.mapID or pMapID,
        x = safeNum(best.x),
        y = safeNum(best.y),
        hpPct = best.hpPct,
        layer = safeNum(best.layer),
        seenAt = best.seenAt,
        shared = best.shared ~= false,
        age = safeNum(best.age),
    }
end

local function unitHpPct(unit)
    if UnitIsDead and UnitIsDead(unit) then return 0 end
    if UnitIsDeadOrGhost and UnitIsDeadOrGhost(unit) then return 0 end
    if type(UnitHealth) ~= "function" or type(UnitHealthMax) ~= "function" then return 100 end
    local ok1, hp = pcall(UnitHealth, unit)
    local ok2, hpMax = pcall(UnitHealthMax, unit)
    if not ok1 or not ok2 then return 100 end
    hp, hpMax = safeNum(hp), safeNum(hpMax)
    if not hp or not hpMax or hpMax <= 0 then return 100 end
    if hp <= 0 then return 0 end
    return math.max(1, math.min(100, math.floor((hp / hpMax) * 100 + 0.5)))
end

local function reportLiveRare(npcId, mapID, px, py, hpPct)
    npcId = safeNum(npcId)
    if not npcId or npcId <= 0 then return false end
    hpPct = safeNum(hpPct) or 100
    local tClock = (type(GetTime) == "function" and GetTime()) or 0
    local nowTs = nowEpoch()
    local existing = observedRares[npcId]
    local m = safeNum(mapID) or (existing and existing.mapID)
    local x = safeNum(px) or (existing and existing.x)
    local y = safeNum(py) or (existing and existing.y)
    local layer = resolveCurrentLayer()
    if hpPct <= 0 then
        if lastDeathReportAt[npcId] and (tClock - lastDeathReportAt[npcId]) < DEATH_REPORT_COOLDOWN then
            return false
        end
        lastDeathReportAt[npcId] = tClock
        observedRares[npcId] = {
            mapID = m, x = x, y = y, hpPct = 0, layer = layer,
            seenAt = nowTs, killedAt = nowTs, own = true,
        }
    else
        observedRares[npcId] = {
            mapID = m, x = x, y = y, hpPct = hpPct, layer = layer,
            seenAt = nowTs, own = true,
        }
        if lastLiveReportAt[npcId] and (tClock - lastLiveReportAt[npcId]) < LIVE_REPORT_COOLDOWN then
            return false
        end
        lastLiveReportAt[npcId] = tClock
    end
    local share = getShare()
    if share and type(share.ReportLiveRare) == "function" and m and x and y then
        pcall(share.ReportLiveRare, npcId, m, x, y, hpPct)
        return true
    end
    return false
end

normalizeLiveRare = function(npcId, raw)
    if type(raw) ~= "table" then return nil end
    local nowTs = nowEpoch()
    local mapID = safeNum(raw.mapID or raw.map or raw.m)
    local x = safeNum(raw.x)
    local y = safeNum(raw.y)
    local hpPct = safeNum(raw.hpPct)
    if hpPct == nil then hpPct = safeNum(raw.hp) end
    local layer = safeNum(raw.layer or raw.z or raw.zoneUID)
    local seenAt = safeNum(raw.seenAt or raw.t or raw.time or raw.at)
    local age = safeNum(raw.age)
    if not seenAt and age then seenAt = nowTs - age end
    if not age and seenAt and seenAt > 0 then age = math.max(0, nowTs - seenAt) end
    local killedAt = safeNum(raw.killedAt)
    if not killedAt and hpPct == 0 then killedAt = seenAt or nowTs end
    local respawnedAlive = (raw.alive == true)
        and (hpPct == nil or hpPct > 0)
        and (not killedAt or (seenAt ~= nil and seenAt > killedAt))
    local dead
    if respawnedAlive then
        dead = false
        killedAt = nil
    else
        dead = (hpPct ~= nil and hpPct <= 0)
            or (killedAt ~= nil and killedAt > 0)
            or (raw.dead == true)
            or (raw.alive == false)
    end
    return {
        npcId = npcId,
        mapID = mapID,
        x = x,
        y = y,
        hpPct = hpPct,
        dead = dead,
        layer = (layer and layer > 0) and math.floor(layer) or nil,
        seenAt = seenAt,
        killedAt = killedAt,
        age = age,
        shared = raw.shared,
        own = raw.own == true,
    }
end

local function queryLiveRare(npcId)
    npcId = safeNum(npcId)
    if not npcId or npcId <= 0 then return nil end
    local share = getShare()
    if share and type(share.GetLiveRare) == "function" then
        local ok, raw = pcall(share.GetLiveRare, npcId)
        local rec = ok and normalizeLiveRare(npcId, raw) or nil
        if rec then return rec end
    end
    if share and type(share.GetRare) == "function" then
        local ok, raw = pcall(share.GetRare, npcId)
        local rec = ok and normalizeLiveRare(npcId, raw) or nil
        if rec then return rec end
    end
    if observedRares[npcId] then
        return normalizeLiveRare(npcId, observedRares[npcId])
    end
    return nil
end

function RareAlertNotifier.GetLiveStatusText(npcId)
    local rec = queryLiveRare(npcId)
    if not rec then return nil end
    local age = rec.age
    if not age and rec.seenAt and rec.seenAt > 0 then
        age = math.max(0, nowEpoch() - rec.seenAt)
    end
    if not age or age < 0 or age > LIVE_STATUS_MAX_AGE then return nil end
    local mins = math.floor(age / 60)
    local base
    if rec.dead then
        if isKo() then
            base = (mins < 1) and "방금 처치됨" or (mins .. "분 전 처치됨")
        else
            base = (mins < 1) and "Killed just now" or ("Killed " .. mins .. "m ago")
        end
    else
        if isKo() then
            base = (mins < 1) and "방금 발견" or (mins .. "분 전 발견")
        else
            base = (mins < 1) and "Spotted just now" or ("Spotted " .. mins .. "m ago")
        end
    end
    if rec.layer and rec.layer > 0 then
        base = base .. (isKo() and (" · 위상 #" .. rec.layer) or (" · Layer #" .. rec.layer))
    end
    return base, rec
end
ns.GetRareLiveStatusText = RareAlertNotifier.GetLiveStatusText

function RareAlertNotifier.buildRareEntityIndex()
    if ns.EnsureLocations then ns.EnsureLocations() end
    rareEntityById = {}
    for _, e in ipairs(_G.BayzUIMapFinderData or {}) do
        if e and e.kind == "npc" and e.isRare and e.id then
            rareEntityById[e.id] = e
        end
    end
    return rareEntityById
end

function RareAlertNotifier.extractCreatureId(unit)
    local guid = UnitGUID and UnitGUID(unit)

    if type(guid) ~= "string" or (issecretvalue and issecretvalue(guid)) then return nil end
    local unitType, _, _, _, _, npcId = strsplit("-", guid)
    if unitType ~= "Creature" and unitType ~= "Vehicle" then return nil end
    return tonumber(npcId)
end

function RareAlertNotifier.resolvePlayerLocation()
    if not (C_Map and C_Map.GetBestMapForUnit) then return nil end
    local mapID = C_Map.GetBestMapForUnit("player")
    if not mapID then return nil end
    local pos = C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(mapID, "player")
    local px, py
    if pos and pos.GetXY then px, py = pos:GetXY() end
    if issecretvalue and (issecretvalue(px) or issecretvalue(py)) then px, py = nil, nil end
    local mapInfo = C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
    return mapID, px, py, mapInfo and mapInfo.name or ""
end

function RareAlertNotifier.findNearestSpawnIndex(entity, mapID, px, py)
    local spawns = entity and entity.spawns
    if not spawns or #spawns == 0 then return nil end
    local bestIdx, bestDist = 1, nil
    if not (mapID and px and py) then return bestIdx end
    local project = ns.ProjectSpawnToWorldMapCoords
    for index, sp in ipairs(spawns) do

        local sx, sy
        if sp[1] == -1 then
            if sp[2] == mapID then sx, sy = sp[3], sp[4] end
        elseif project then
            local okProj, projMap, mx, my = pcall(project, sp, mapID)
            if okProj and projMap == mapID then sx, sy = mx, my end
        end
        if sx and sy then
            local dx, dy = sx - px, sy - py
            local dist = dx * dx + dy * dy
            if not bestDist or dist < bestDist then
                bestIdx, bestDist = index, dist
            end
        end
    end
    return bestIdx
end

local WHITE = "Interface\\Buttons\\WHITE8X8"
local HALO = 14

local function gradientTexture(parent, layer, orientation, color, a1, a2)
    local tex = parent:CreateTexture(nil, layer)
    tex:SetTexture(WHITE)
    tex:SetBlendMode("ADD")
    local r, g, b = color[1], color[2], color[3]
    local ok = CreateColor and pcall(tex.SetGradient, tex, orientation, CreateColor(r, g, b, a1), CreateColor(r, g, b, a2))
    if not ok then tex:SetVertexColor(r, g, b, (a1 + a2) / 2) end
    return tex
end

function RareAlertNotifier.buildCardEffects(card, icon, color)
    local fx = {}
    card.fx = fx

    local halo = CreateFrame("Frame", nil, card)
    halo:SetPoint("TOPLEFT", -HALO, HALO)
    halo:SetPoint("BOTTOMRIGHT", HALO, -HALO)
    halo:SetFrameLevel(math.max(0, card:GetFrameLevel() - 1))
    local top = gradientTexture(halo, "BACKGROUND", "VERTICAL", color, 0.75, 0)
    top:SetPoint("BOTTOMLEFT", card, "TOPLEFT", 0, 0); top:SetPoint("BOTTOMRIGHT", card, "TOPRIGHT", 0, 0); top:SetHeight(HALO)
    local bottom = gradientTexture(halo, "BACKGROUND", "VERTICAL", color, 0, 0.75)
    bottom:SetPoint("TOPLEFT", card, "BOTTOMLEFT", 0, 0); bottom:SetPoint("TOPRIGHT", card, "BOTTOMRIGHT", 0, 0); bottom:SetHeight(HALO)
    local left = gradientTexture(halo, "BACKGROUND", "HORIZONTAL", color, 0, 0.75)
    left:SetPoint("TOPRIGHT", card, "TOPLEFT", 0, 0); left:SetPoint("BOTTOMRIGHT", card, "BOTTOMLEFT", 0, 0); left:SetWidth(HALO)
    local right = gradientTexture(halo, "BACKGROUND", "HORIZONTAL", color, 0.75, 0)
    right:SetPoint("TOPLEFT", card, "TOPRIGHT", 0, 0); right:SetPoint("BOTTOMLEFT", card, "BOTTOMRIGHT", 0, 0); right:SetWidth(HALO)

    local rim = CreateFrame("Frame", nil, card, BackdropTemplateMixin and "BackdropTemplate" or nil)
    rim:SetAllPoints()
    rim:SetFrameLevel(card:GetFrameLevel() + 2)
    if rim.SetBackdrop then
        rim:SetBackdrop({ edgeFile = WHITE, edgeSize = 2 })
        rim:SetBackdropBorderColor(color[1], color[2], color[3], 1)
    end
    local pulse = halo:CreateAnimationGroup()
    pulse:SetLooping("BOUNCE")
    local fade = pulse:CreateAnimation("Alpha")
    fade:SetFromAlpha(1); fade:SetToAlpha(0.25); fade:SetDuration(0.6); fade:SetSmoothing("IN_OUT")
    local rimPulse = rim:CreateAnimationGroup()
    rimPulse:SetLooping("BOUNCE")
    local rimFade = rimPulse:CreateAnimation("Alpha")
    rimFade:SetFromAlpha(1); rimFade:SetToAlpha(0.35); rimFade:SetDuration(0.6); rimFade:SetSmoothing("IN_OUT")
    fx.pulse, fx.rimPulse = pulse, rimPulse

    local clip = CreateFrame("Frame", nil, card)
    clip:SetAllPoints()
    clip:SetFrameLevel(card:GetFrameLevel() + 1)
    if clip.SetClipsChildren then clip:SetClipsChildren(true) end
    local band = CreateFrame("Frame", nil, clip)
    band:SetSize(90, 200)
    band:SetPoint("CENTER", clip, "LEFT", -60, 0)
    local bandL = gradientTexture(band, "ARTWORK", "HORIZONTAL", { 1, 1, 1 }, 0, 0.45)
    bandL:SetPoint("TOPLEFT"); bandL:SetPoint("BOTTOMRIGHT", band, "BOTTOM", 0, 0)
    local bandR = gradientTexture(band, "ARTWORK", "HORIZONTAL", { 1, 1, 1 }, 0.45, 0)
    bandR:SetPoint("TOPRIGHT"); bandR:SetPoint("BOTTOMLEFT", band, "BOTTOM", 0, 0)
    band:Hide()
    local sweep = band:CreateAnimationGroup()
    local move = sweep:CreateAnimation("Translation")
    move:SetOffset(card:GetWidth() + 120, 0); move:SetDuration(0.9); move:SetSmoothing("IN_OUT")
    sweep:SetLooping("REPEAT")
    sweep:SetScript("OnLoop", function(self)
        self.loops = (self.loops or 0) + 1
        if self.loops >= 3 then self:Stop(); band:Hide() end
    end)
    fx.sweep, fx.band = sweep, band

    local enter = card:CreateAnimationGroup()
    local show = enter:CreateAnimation("Alpha")
    show:SetFromAlpha(0); show:SetToAlpha(1); show:SetDuration(0.25)
    fx.enter = enter

    card:HookScript("OnHide", function()
        pulse:Stop(); rimPulse:Stop(); sweep:Stop(); band:Hide()
    end)
end

function RareAlertNotifier.playCardEffects(card)
    local fx = card.fx
    if not fx then return end
    fx.enter:Stop(); fx.enter:Play()
    fx.pulse:Play(); fx.rimPulse:Play()
    fx.sweep.loops = 0
    fx.band:Show(); fx.sweep:Stop(); fx.sweep:Play()
end

function RareAlertNotifier.buildAlertCard()
    if alertCard then return alertCard end
    local rareColor = { 0.80, 0.40, 1.00, 1.00 }

    local card = CreateFrame("Frame", "BayzUIMapFinderRareCard", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
    card:SetSize(470, 102)
    card:SetFrameStrata("HIGH")
    card:SetClampedToScreen(true)
    card:SetMovable(true)
    card:EnableMouse(true)
    card:RegisterForDrag("LeftButton")
    card:SetScript("OnDragStart", function(self)
        self:StartMoving()
        self.dragging = true
    end)
    card:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        self.dragging = false
        local point, _, relPoint, x, y = self:GetPoint(1)
        ns.DB.rareCardPos = { point = point, relPoint = relPoint, x = x, y = y }
        RareAlertNotifier.updateTargetButton()
    end)
    card:HookScript("OnHide", function(self)
        self.closeAfterCombat = nil
        RareAlertNotifier.updateTargetButton()
    end)
    local pos = ns.DB and ns.DB.rareCardPos
    if type(pos) == "table" and pos.point then
        card:SetPoint(pos.point, UIParent, pos.relPoint or pos.point, pos.x or 0, pos.y or 0)
    else
        card:SetPoint("TOP", UIParent, "TOP", 0, -150)
    end
    local look = rawget(_G, "BayzUILook")
    if look and look.Panel then
        card.lookPanel = look.Panel(card, "window")
        if look.WindowRim then
            card.lookRim = look.WindowRim(card, rareColor)
        end
    elseif card.SetBackdrop then
        ns.UIKit:ApplyBackdrop(card, 1, 1)
        card:SetBackdropColor(unpack(Theme.bg))
        card:SetBackdropBorderColor(unpack(Theme.border))
    end

    local topAccent = card:CreateTexture(nil, "ARTWORK")
    topAccent:SetColorTexture(unpack(rareColor))
    topAccent:SetPoint("TOPLEFT", 1, -1)
    topAccent:SetPoint("TOPRIGHT", -1, -1)
    topAccent:SetHeight(2)

    local stripe = card:CreateTexture(nil, "ARTWORK")
    stripe:SetColorTexture(unpack(rareColor))
    stripe:SetPoint("TOPLEFT", 1, -1)
    stripe:SetPoint("BOTTOMLEFT", 1, 1)
    stripe:SetWidth(4)

    local icon = card:CreateTexture(nil, "ARTWORK")
    icon:SetSize(30, 30)
    icon:SetPoint("TOPLEFT", 14, -14)
    icon:SetTexture("Interface\\AddOns\\BayzUI-MapFinder\\Media\\Icon")
    if not icon:GetTexture() then
        icon:SetTexture("Interface\\Icons\\INV_Misc_Spyglass_03")
    end

    card.heading = card:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    card.heading:SetPoint("TOPLEFT", icon, "TOPRIGHT", 10, 4)
    card.heading:SetTextColor(unpack(rareColor))
    if look and look.Text then look.Text(card.heading, "outline") end

    card.nameText = card:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    card.nameText:SetPoint("TOPLEFT", card.heading, "BOTTOMLEFT", 0, -3)
    card.nameText:SetWidth(170)
    card.nameText:SetJustifyH("LEFT")
    if card.nameText.SetWordWrap then card.nameText:SetWordWrap(false) end
    card.nameText:SetTextColor(unpack(Theme.text))
    if look and look.Text then look.Text(card.nameText, "outline") end

    card.placeText = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    card.placeText:SetPoint("TOPLEFT", card.nameText, "BOTTOMLEFT", 0, -3)
    card.placeText:SetWidth(170)
    card.placeText:SetJustifyH("LEFT")
    if card.placeText.SetWordWrap then card.placeText:SetWordWrap(false) end
    card.placeText:SetTextColor(unpack(Theme.muted))

    card.mapBtn = ns.CreateStyledButton(card, 86, 22, true, function()
        RareAlertNotifier.focusCardEntityOnMap()
    end)
    card.mapBtn:SetPoint("TOPRIGHT", -12, -30)
    card.mapBtn.label:SetFontObject("GameFontHighlightSmall")
    card.mapBtn.label:SetTextColor(unpack(Theme.accent))

    local shareBtn = ns.CreateStyledButton(card, 68, 18, false, function()
        local name = card.pinName or card.targetName
        if not name or name == "" then return end
        local mapName = (type(card.routeMapName) == "string" and card.routeMapName ~= "") and card.routeMapName or ""
        local coord = (card.routeX and card.routeY) and string.format("%.1f, %.1f", card.routeX * 100, card.routeY * 100) or ""
        local layerStr = (card.rareLayer and card.rareLayer > 0) and (isKo() and (" #" .. card.rareLayer) or (" L" .. card.rareLayer)) or ""
        local parts = { "[BayzUI] " .. name }
        if mapName ~= "" then parts[#parts + 1] = mapName end
        if coord ~= "" then parts[#parts + 1] = coord end
        local msg = table.concat(parts, " · ") .. layerStr
        local channel
        if type(IsInGroup) == "function" and LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then
            channel = "INSTANCE_CHAT"
        elseif type(IsInRaid) == "function" and IsInRaid() then
            channel = "RAID"
        elseif type(IsInGroup) == "function" and IsInGroup() then
            channel = "PARTY"
        end
        if channel and type(SendChatMessage) == "function" then
            pcall(SendChatMessage, msg, channel)
        elseif ns.ChatPrint then
            ns.ChatPrint(msg)
        end
    end)
    shareBtn:SetPoint("BOTTOMRIGHT", card, "BOTTOMRIGHT", -12, 7)
    shareBtn.label:SetFontObject("GameFontHighlightSmall")
    shareBtn:HookScript("OnEnter", function(self)
        if GameTooltip then
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:AddLine(tr("파티 공유", "Share to Group"), unpack(Theme.accent))
            GameTooltip:AddLine(tr("발견한 희귀 이름·지역·좌표를 파티/공대 채팅에 알립니다.", "Announce rare name, zone and coords to party/raid chat."), Theme.text[1], Theme.text[2], Theme.text[3], true)
            GameTooltip:Show()
        end
    end)
    shareBtn:HookScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
    card.shareBtn = shareBtn

    local flightBtn = ns.CreateStyledButton(card, 68, 18, false, function()
        local api = rawget(_G, "BayzUI_FlightMapAPI")
        if not (type(api) == "table" and type(api.PlanTrip) == "function") then return end
        if not (card.routeMapID and card.routeX and card.routeY) then return end
        local ok, trip = pcall(api.PlanTrip, card.routeMapID, card.routeX, card.routeY, card.pinName or card.targetName, { source = "BayzUI - Map Finder" })
        if ok and type(trip) == "table" and type(trip.nodeName) == "string" and ns.ChatPrint then
            local shortNode = trip.nodeName:match("^([^,]+)") or trip.nodeName
            ns.ChatPrint(string.format(tr("비행 경로 설정: %s", "Flight route set: %s"), shortNode))
        end
        RareAlertNotifier.pinCardMonster()
    end)
    flightBtn:SetPoint("RIGHT", shareBtn, "LEFT", -6, 0)
    flightBtn.label:SetFontObject("GameFontHighlightSmall")
    flightBtn.label:SetTextColor(1.0, 0.86, 0.36)
    flightBtn:HookScript("OnEnter", function(self)
        if GameTooltip then
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:AddLine(tr("비행 경로", "Flight Route"), 1.0, 0.84, 0.25)
            GameTooltip:AddLine(tr("이 희귀 몬스터 위치로 가장 가까운 비행 지점을 안내합니다.", "Set smart flight trip to the nearest flight master."), Theme.text[1], Theme.text[2], Theme.text[3], true)
            GameTooltip:Show()
        end
    end)
    flightBtn:HookScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
    flightBtn:Hide()
    card.flightBtn = flightBtn

    local closeBtn = CreateFrame("Button", nil, card, BackdropTemplateMixin and "BackdropTemplate" or nil)
    closeBtn:SetSize(20, 20)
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
        if not self.__bzSkinFace and self.SetBackdropBorderColor then
            self:SetBackdropBorderColor(1, 0.55, 0.55, 1)
        end
    end)
    closeBtn:HookScript("OnLeave", function(self)
        if not self.__bzSkinFace and self.SetBackdropBorderColor then
            self:SetBackdropBorderColor(0.878, 0.388, 0.361, 1.0)
        end
    end)
    closeBtn:SetScript("OnClick", function() RareAlertNotifier.closeCard() end)
    card.closeBtn = closeBtn

    pcall(RareAlertNotifier.buildCardEffects, card, icon, rareColor)

    card:SetScript("OnUpdate", function(self)

        if self.dragging and not InCombatLockdown() then RareAlertNotifier.updateTargetButton() end
        if not self.shownAt then return end
        local age = GetTime() - self.shownAt

        if self:IsMouseOver() or (InCombatLockdown() and RareAlertNotifier.secureButtonsShown()) then
            self.shownAt = GetTime() - math.min(age, CARD_LIFETIME - CARD_FADE - 1)
            self:SetAlpha(1)
            return
        end
        if age >= CARD_LIFETIME then
            self:Hide()
        elseif age >= CARD_LIFETIME - CARD_FADE then
            self:SetAlpha((CARD_LIFETIME - age) / CARD_FADE)
        end
    end)
    card:Hide()
    alertCard = card
    return card
end

function RareAlertNotifier.closeCard()
    local card = alertCard
    if not card then return end
    if InCombatLockdown() and RareAlertNotifier.secureButtonsShown() then
        card.closeAfterCombat = true
        return
    end
    card:Hide()
end

local targetBtn
local markBtns = {}
local MARK_SIZE, MARK_GAP = 18, 4
local secureUpdatePending = false

local function createSecureButton(name, w, h)
    local b = CreateFrame("Button", name, UIParent, "SecureActionButtonTemplate,BackdropTemplate")
    b:SetSize(w, h)
    b:SetFrameStrata("HIGH")
    b:RegisterForClicks("AnyUp", "AnyDown")
    b:SetAttribute("type", "macro")
    b:Hide()
    return b
end

function RareAlertNotifier.buildSecureButtons()
    if targetBtn then return end
    local b = createSecureButton("BayzUIMapFinderRareTarget", 76, 22)
    ns.UIKit:ApplyBackdrop(b)
    local label = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    label:SetPoint("CENTER", 0, 0)
    b.label = label
    local function normalLook()
        b:SetBackdropColor(0.14, 0.24, 0.30, 0.96)
        b:SetBackdropBorderColor(unpack(Theme.accent))
        label:SetTextColor(unpack(Theme.accent))
    end
    normalLook()
    b:SetScript("OnEnter", function(self)
        self:SetBackdropColor(0.18, 0.28, 0.35, 1)
        self:SetBackdropBorderColor(unpack(Theme.accent))
        if GameTooltip then
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:AddLine(L.rareTarget or "Target", 1, 1, 1)
            GameTooltip:AddLine(L.rareTargetTip or "", 0.85, 0.86, 0.90, true)
            GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
            GameTooltip:Show()
        end
    end)
    b:SetScript("OnLeave", function()
        normalLook()
        if GameTooltip then GameTooltip:Hide() end
    end)

    b:HookScript("PostClick", function() pcall(RareAlertNotifier.pinCardMonster) end)
    targetBtn = b

    for index = 1, 8 do
        local m = createSecureButton("BayzUIMapFinderRareMark" .. index, MARK_SIZE, MARK_SIZE)
        local icon = m:CreateTexture(nil, "ARTWORK")
        icon:SetAllPoints()
        icon:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcons")
        local col, row = (index - 1) % 4, math.floor((index - 1) / 4)
        icon:SetTexCoord(col * 0.25, (col + 1) * 0.25, row * 0.25, (row + 1) * 0.25)
        local hl = m:CreateTexture(nil, "HIGHLIGHT")
        hl:SetAllPoints()
        hl:SetColorTexture(1, 1, 1, 0.25)
        m.index = index
        m:HookScript("PostClick", function() pcall(RareAlertNotifier.pinCardMonster) end)
        markBtns[index] = m
    end
end

local function setSecureAlpha(alpha)
    if not targetBtn then return end
    targetBtn:SetAlpha(alpha)
    for _, m in ipairs(markBtns) do m:SetAlpha(alpha) end
end

local placedRects, clickBlockers = {}, {}
local function blockSecureClicks(on)
    for i, rect in ipairs(on and placedRects or {}) do
        local f = clickBlockers[i]
        if not f then
            f = CreateFrame("Frame", nil, UIParent)
            f:SetFrameStrata("HIGH")
            f:EnableMouse(true)
            local shade = f:CreateTexture(nil, "ARTWORK")
            shade:SetAllPoints()
            shade:SetColorTexture(0.04, 0.05, 0.07, 0.85)
            clickBlockers[i] = f
        end
        f:SetFrameLevel(rect.level + 5)
        f:ClearAllPoints()
        f:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", rect[1], rect[2])
        f:SetSize(rect[3], rect[4])
        f:Show()
    end
    if not on then
        for _, f in ipairs(clickBlockers) do f:Hide() end
    end
end

local function hideSecureButtons()
    blockSecureClicks(false)
    if not targetBtn then return end
    targetBtn:Hide()
    for _, m in ipairs(markBtns) do m:Hide() end
    targetBtn.forName = nil
    setSecureAlpha(1)
end

function RareAlertNotifier.secureButtonsShown()
    return targetBtn ~= nil and targetBtn:IsShown()
end

function RareAlertNotifier.updateTargetButton()
    if InCombatLockdown() then
        secureUpdatePending = true

        if targetBtn and targetBtn:IsShown() then
            local shown = alertCard and alertCard:IsShown() and alertCard.targetName
            local stale = not shown or shown ~= targetBtn.forName
            blockSecureClicks(stale)
        end
        return
    end
    secureUpdatePending = false
    blockSecureClicks(false)
    local card = alertCard
    local name = card and card:IsShown() and card.targetName
    if not name then
        hideSecureButtons()
        return
    end
    RareAlertNotifier.buildSecureButtons()
    local level = card:GetFrameLevel() + 10

    local middle = select(2, card.mapBtn:GetCenter())
    local right
    if card.mapBtn:IsShown() then
        right = card.mapBtn:GetLeft()
        right = right and right - 6
    else
        right = card:GetRight()
        right = right and right - 12
    end
    local left, bottom = card.nameText:GetLeft(), card:GetBottom()
    if not (right and middle and left and bottom) then
        hideSecureButtons()
        return
    end
    targetBtn:SetAttribute("macrotext", "/targetexact " .. name)
    targetBtn.forName = name
    targetBtn.label:SetText(L.rareTarget or "Target")
    targetBtn:SetFrameLevel(level)
    targetBtn:ClearAllPoints()
    targetBtn:SetPoint("RIGHT", UIParent, "BOTTOMLEFT", right, middle)
    setSecureAlpha(1)
    targetBtn:Show()

    for index, m in ipairs(markBtns) do
        m:SetAttribute("macrotext", "/targetexact " .. name .. "\n/tm " .. index)
        m:SetFrameLevel(level)
        m:ClearAllPoints()
        m:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", left + (index - 1) * (MARK_SIZE + MARK_GAP), bottom + 7)
        m:Show()
    end
    local tw, th = targetBtn:GetSize()
    placedRects[1] = { right - tw, middle - th / 2, tw, th, level = level }
    placedRects[2] = { left, bottom + 7, #markBtns * (MARK_SIZE + MARK_GAP) - MARK_GAP, MARK_SIZE, level = level }
end

local combatWatcher = CreateFrame("Frame")
combatWatcher:RegisterEvent("PLAYER_REGEN_ENABLED")
combatWatcher:SetScript("OnEvent", function()
    if alertCard and alertCard.closeAfterCombat then
        alertCard.closeAfterCombat = nil
        alertCard:Hide()
    end
    if secureUpdatePending then pcall(RareAlertNotifier.updateTargetButton) end
end)

local lastPinAt = 0
function RareAlertNotifier.pinCardMonster()
    local card = alertCard
    if not (card and card:IsShown() and card.pinSpot) then return end
    local now = GetTime()
    if now - lastPinAt < 0.5 then return end
    lastPinAt = now
    if card.entity then
        ns.selectedEntity = card.entity
        ns.selectedSpawnIdx = card.spawnIdx or 1
    end
    if ns.ApplyWaypointForSpawn then ns.ApplyWaypointForSpawn(card.pinSpot, card.pinName, nil, true) end
    if ns.RefreshMapPins and not (InCombatLockdown and InCombatLockdown()) then pcall(ns.RefreshMapPins) end
end

function RareAlertNotifier.openEntityOnMap(entity, spawnIdx)

    if WorldMapFrame and not WorldMapFrame:IsShown() and not ns.IsGamePadUI()
        and not (InCombatLockdown and InCombatLockdown()) then

        if C_Map and C_Map.OpenWorldMap then pcall(C_Map.OpenWorldMap) end
    end
    if ns.SelectEntityOnMap then
        ns.SelectEntityOnMap(entity, spawnIdx)
    end
end

function RareAlertNotifier.focusCardEntityOnMap()
    local card = alertCard
    if not card then return end
    if not card.entity then return end
    RareAlertNotifier.openEntityOnMap(card.entity, card.spawnIdx)
    RareAlertNotifier.closeCard()
end

function RareAlertNotifier.presentAlertCard(unitName, entity, spawnIdx, mapName, px, py, sharedMeta)
    local card = RareAlertNotifier.buildAlertCard()
    card.entity = entity
    card.spawnIdx = spawnIdx

    local readable = type(unitName) == "string" and not (issecretvalue and issecretvalue(unitName))
        and unitName ~= "" and unitName ~= "?"
    card.targetName = readable and unitName or nil

    local isShared = type(sharedMeta) == "table" and sharedMeta.shared == true
    local routeMapID, routeX, routeY
    if isShared and sharedMeta.mapID and sharedMeta.x and sharedMeta.y then
        card.pinSpot = { -1, sharedMeta.mapID, sharedMeta.x, sharedMeta.y }
        routeMapID, routeX, routeY = sharedMeta.mapID, sharedMeta.x, sharedMeta.y
    else
        card.pinSpot = entity and spawnIdx and entity.spawns and entity.spawns[spawnIdx] or nil
        if card.pinSpot and ns.ProjectSpawnToWorldMapCoords then
            local okP, mID, mx, my = pcall(ns.ProjectSpawnToWorldMapCoords, card.pinSpot, nil)
            if okP and mID and mx and my then routeMapID, routeX, routeY = mID, mx, my end
        elseif px and py then
            routeMapID = RareAlertNotifier.resolvePlayerLocation and RareAlertNotifier.resolvePlayerLocation()
            routeX, routeY = px, py
        end
    end
    card.isShared = isShared
    card.routeMapID = routeMapID
    card.routeMapName = mapName or ""
    card.routeX = routeX
    card.routeY = routeY
    card.rareLayer = (isShared and sharedMeta.layer) or resolveCurrentLayer()
    if card.shareBtn then
        card.shareBtn:SetText(tr("파티 공유", "Share"))
        card.shareBtn:Show()
    end
    if card.flightBtn then
        local api = rawget(_G, "BayzUI_FlightMapAPI")
        local canFly = type(api) == "table" and type(api.PlanTrip) == "function" and routeMapID and routeX and routeY
        card.flightBtn:SetText(tr("비행 경로", "Fly Route"))
        card.flightBtn:SetShown(canFly and true or false)
    end
    card.pinName = card.targetName
        or (entity and ns.GetLocalizedEntityName and ns.GetLocalizedEntityName(entity)) or L.rareTitle
    card.heading:SetText(isShared and tr("실시간 희귀 제보", "Live Rare Sighting") or L.rareTitle)
    card.nameText:SetText(unitName)
    local placeExtra = ""
    if isShared and sharedMeta.layer and sharedMeta.layer > 0 then
        placeExtra = isKo() and (" · 위상 #" .. sharedMeta.layer) or (" · Layer #" .. sharedMeta.layer)
    end
    if entity then
        if px and py then
            card.placeText:SetText(string.format("%s · %.1f, %.1f%s", mapName or "", px * 100, py * 100, placeExtra))
        else
            card.placeText:SetText((mapName or "") .. placeExtra)
        end
        card.mapBtn:SetText(L.rareShowMap)
        card.mapBtn:Show()
        card.nameText:SetWidth(160)
    elseif isShared and px and py then
        card.placeText:SetText(string.format("%s · %.1f, %.1f%s", mapName or "", px * 100, py * 100, placeExtra))
        card.mapBtn:Hide()
        card.nameText:SetWidth(250)
    else
        card.placeText:SetText(L.rareUnlisted)
        card.mapBtn:Hide()
        card.nameText:SetWidth(250)
    end
    card.placeText:SetWidth(card.nameText:GetWidth())
    card:SetAlpha(1)
    card.shownAt = GetTime()
    card.closeAfterCombat = nil
    card:Show()
    pcall(RareAlertNotifier.playCardEffects, card)
    RareAlertNotifier.updateTargetButton()
end

function RareAlertNotifier.handleSharedRares(kinds)
    local share = getShare()
    if not share or type(kinds) ~= "table" then return 0 end
    if not (kinds.rare or kinds.liveRare or kinds.R or kinds.ephemeral) then return 0 end

    local candidates, seen, liveRecById = {}, {}, {}
    local function pushId(id)
        id = safeNum(id)
        if id and id > 0 then
            id = math.floor(id)
            if not seen[id] then
                seen[id] = true
                candidates[#candidates + 1] = id
            end
        end
    end
    if type(share.TakeNewRares) == "function" then
        local ok, list = pcall(share.TakeNewRares)
        if ok and type(list) == "table" then
            for _, id in ipairs(list) do pushId(id) end
        end
    end
    if type(share.TakeNewLiveRares) == "function" then
        local ok, list = pcall(share.TakeNewLiveRares)
        if ok and type(list) == "table" then
            for _, id in ipairs(list) do pushId(id) end
        end
    end
    if type(kinds.liveRare) == "number" then
        pushId(kinds.liveRare)
    elseif type(kinds.liveRare) == "table" then
        for _, id in ipairs(kinds.liveRare) do pushId(id) end
    end
    if (#candidates == 0 or kinds.liveRare) and type(share.GetAllLiveRares) == "function" then
        local ok, allLive = pcall(share.GetAllLiveRares)
        if ok and type(allLive) == "table" then
            local liveList = {}
            for key, raw in pairs(allLive) do
                if type(raw) == "table" then
                    local rawNpcId = safeNum(raw.npcID or raw.npcId or raw.id or key)
                    if rawNpcId and rawNpcId > 0 then
                        rawNpcId = math.floor(rawNpcId)
                        local rec = normalizeLiveRare(rawNpcId, raw)
                        if rec and not rec.own and rec.shared ~= false and not rec.dead
                            and rec.age ~= nil and rec.age >= 0 and rec.age < SHARED_FRESH_MAX_AGE then
                            local prevSeen = lastSharedSeenAt[rawNpcId]
                            if not (rec.seenAt and prevSeen and rec.seenAt <= prevSeen) then
                                liveList[#liveList + 1] = rec
                            end
                        end
                    end
                end
            end
            table.sort(liveList, function(a, b)
                return (a.age or math.huge) < (b.age or math.huge)
            end)
            for i = 1, #liveList do
                local rec = liveList[i]
                liveRecById[rec.npcId] = rec
                pushId(rec.npcId)
            end
        end
    end
    if #candidates == 0 then return 0 end

    local db = ns.DB
    if not db or db.rareAlert == false or db.sharedRareAlert == false then return 0 end
    if type(InCombatLockdown) == "function" and InCombatLockdown() then return 0 end
    if type(IsInInstance) == "function" then
        local inInst, instType = IsInInstance()
        if inInst and instType ~= "none" then return 0 end
    end

    local playerMapID, _, _, playerMapName = RareAlertNotifier.resolvePlayerLocation()
    if not playerMapID then return 0 end
    local myLayer = resolveCurrentLayer()
    local nowClock = (type(GetTime) == "function" and GetTime()) or 0
    if lastSharedAlertAt > 0 and (nowClock - lastSharedAlertAt) < SHARED_ALERT_COOLDOWN then return 0 end

    local byId = rareEntityById or RareAlertNotifier.buildRareEntityIndex()
    local alerted = 0
    for _, npcId in ipairs(candidates) do
        local rec = liveRecById[npcId] or queryLiveRare(npcId)
        local seenFresh = not (rec and rec.seenAt and lastSharedSeenAt[npcId] and rec.seenAt <= lastSharedSeenAt[npcId])
        if rec and seenFresh and not rec.own and rec.shared ~= false and not rec.dead
            and rec.mapID == playerMapID and rec.age ~= nil and rec.age >= 0 and rec.age < SHARED_FRESH_MAX_AGE then
            local layerMatch = true
            if rec.layer and rec.layer > 0 then
                layerMatch = (myLayer ~= nil and myLayer == rec.layer)
            end
            if layerMatch and (not lastAlertAt[npcId] or (nowClock - lastAlertAt[npcId]) >= REPEAT_COOLDOWN) then
                lastAlertAt[npcId] = nowClock
                lastSharedAlertAt = nowClock
                if rec.seenAt then lastSharedSeenAt[npcId] = rec.seenAt end
                local entity = byId[npcId]
                local shareName
                if type(share.SourceName) == "function" then
                    local okName, sn = pcall(share.SourceName, "n" .. npcId)
                    if okName and type(sn) == "string" and sn ~= "" then shareName = sn end
                end
                local npcName = (entity and ns.GetLocalizedEntityName and ns.GetLocalizedEntityName(entity))
                    or shareName
                    or ("NPC #" .. tostring(npcId))
                local spawnIdx = entity and RareAlertNotifier.findNearestSpawnIndex(entity, rec.mapID, rec.x, rec.y)
                local mapName = playerMapName
                if (not mapName or mapName == "") and C_Map and C_Map.GetMapInfo then
                    local okInfo, info = pcall(C_Map.GetMapInfo, rec.mapID)
                    if okInfo and type(info) == "table" and type(info.name) == "string" then mapName = info.name end
                end
                RareAlertNotifier.presentAlertCard(npcName, entity, spawnIdx, mapName, rec.x, rec.y, {
                    shared = true, mapID = rec.mapID, x = rec.x, y = rec.y, layer = rec.layer, hpPct = rec.hpPct,
                })
                if ns.ChatPrint then
                    local statusText = RareAlertNotifier.GetLiveStatusText(npcId) or tr("방금 발견", "Spotted just now")
                    local coords = (rec.x and rec.y) and string.format(" · %.1f, %.1f", rec.x * 100, rec.y * 100) or ""
                    ns.ChatPrint(string.format("%s%s|r — %s (%s%s)",
                        ns.KIND_COLORS and ns.KIND_COLORS.rare or "|cffcc66ff",
                        tr("실시간 희귀 제보", "Live Rare Sighting"), npcName, statusText, coords))
                end
                alerted = alerted + 1
                break
            end
        end
    end
    return alerted
end

do
    local share = getShare()
    if share and share.RegisterCallback then
        share.RegisterCallback("BayzUI-MapFinder", function(kinds)
            pcall(RareAlertNotifier.handleSharedRares, kinds)
        end)
    end
end

function RareAlertNotifier.checkUnitHealth(unit)
    if type(unit) ~= "string" then return false end
    if unit ~= "target" and unit ~= "mouseover" and not unit:find("^nameplate") then return false end
    if not UnitExists or not UnitExists(unit) or (UnitIsPlayer and UnitIsPlayer(unit)) then return false end
    local hp = unitHpPct(unit)
    if hp > 0 then return false end
    if IsInInstance then
        local inInst, instType = IsInInstance()
        if inInst and instType ~= "none" then return false end
    end
    local npcId = RareAlertNotifier.extractCreatureId(unit)
    if not npcId then return false end
    local isClassRare = UnitClassification and RARE_CLASSIFICATIONS[UnitClassification(unit) or ""] or false
    local entity = rareEntityById and rareEntityById[npcId] or nil
    if not entity and not rareEntityById and (not ns.IsLocationsReady or ns.IsLocationsReady()) then
        entity = RareAlertNotifier.buildRareEntityIndex()[npcId]
    end
    if not observedRares[npcId] and not entity and not isClassRare then
        return false
    end
    observeLayerFromUnit(unit)
    local mapID, px, py = RareAlertNotifier.resolvePlayerLocation()
    return reportLiveRare(npcId, mapID, px, py, 0)
end

function RareAlertNotifier.inspectUnit(unit)
    local db = ns.DB
    if not db or db.rareAlert == false or not unit then return end
    if not UnitExists(unit) or UnitIsPlayer(unit) then return end
    if UnitIsFriend and UnitIsFriend("player", unit) then return end
    local inInstance, instanceType = IsInInstance()
    if inInstance and instanceType ~= "none" then return end

    observeLayerFromUnit(unit)
    local npcId = RareAlertNotifier.extractCreatureId(unit)
    if not npcId then return end
    local isClassRare = RARE_CLASSIFICATIONS[UnitClassification(unit) or ""] or false
    local entity = rareEntityById and rareEntityById[npcId] or nil
    if not entity and not rareEntityById and (not ns.IsLocationsReady or ns.IsLocationsReady()) then
        entity = RareAlertNotifier.buildRareEntityIndex()[npcId]
    end
    if not entity and not isClassRare then return end

    local mapID, px, py, mapName = RareAlertNotifier.resolvePlayerLocation()
    if (UnitIsDead and UnitIsDead(unit)) or (UnitIsDeadOrGhost and UnitIsDeadOrGhost(unit)) then
        reportLiveRare(npcId, mapID, px, py, 0)
        return
    end

    local hpPct = unitHpPct(unit)
    reportLiveRare(npcId, mapID, px, py, hpPct)

    local now = GetTime()
    if lastAlertAt[npcId] and now - lastAlertAt[npcId] < REPEAT_COOLDOWN then return end
    lastAlertAt[npcId] = now

    local unitName = UnitName(unit) or (entity and ns.GetLocalizedEntityName and ns.GetLocalizedEntityName(entity)) or "?"
    local spawnIdx = entity and RareAlertNotifier.findNearestSpawnIndex(entity, mapID, px, py)

    RareAlertNotifier.presentAlertCard(unitName, entity, spawnIdx, mapName, px, py)
    if db.rareAlertSound ~= false and PlaySound then

        for _, kit in ipairs({ (SOUNDKIT and SOUNDKIT.UI_LEGENDARY_LOOT_TOAST) or 63971,
                (SOUNDKIT and SOUNDKIT.LEVELUP) or 888, (SOUNDKIT and SOUNDKIT.RAID_WARNING) or 8959 }) do
            local ok, willPlay = pcall(PlaySound, kit, "Master")
            if ok and willPlay then break end
        end
    end

    local shownName = unitName
    if issecretvalue and issecretvalue(shownName) then
        shownName = entity and ns.GetLocalizedEntityName and ns.GetLocalizedEntityName(entity) or nil
    end
    if shownName and ns.ChatPrint then
        local place = (px and py) and string.format(" · %s %.1f, %.1f", mapName or "", px * 100, py * 100) or ""
        ns.ChatPrint(string.format("%s%s|r — %s%s", ns.KIND_COLORS.rare, L.rareTitle, shownName, place))
    end
end

local watcher = CreateFrame("Frame")
watcher:RegisterEvent("NAME_PLATE_UNIT_ADDED")
watcher:RegisterEvent("UPDATE_MOUSEOVER_UNIT")
watcher:RegisterEvent("PLAYER_TARGET_CHANGED")
pcall(watcher.RegisterEvent, watcher, "UNIT_HEALTH")
watcher:SetScript("OnEvent", function(_, event, unit)
    if event == "UNIT_HEALTH" then
        pcall(RareAlertNotifier.checkUnitHealth, unit)
        return
    elseif event == "UPDATE_MOUSEOVER_UNIT" then
        unit = "mouseover"
    elseif event == "PLAYER_TARGET_CHANGED" then
        unit = "target"
    end
    pcall(RareAlertNotifier.inspectUnit, unit)
end)

ns.BuildRareEntityIndex = RareAlertNotifier.buildRareEntityIndex
ns.InspectRareUnit = RareAlertNotifier.inspectUnit
