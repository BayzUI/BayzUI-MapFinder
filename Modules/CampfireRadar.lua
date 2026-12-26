local _, ns = ...
local type, pairs, ipairs, tonumber, tostring, pcall, rawget, select =
    type, pairs, ipairs, tonumber, tostring, pcall, rawget, select
local floor, max, min, format, sort =
    math.floor, math.max, math.min, string.format, table.sort

local Radar = ns.CampfireRadar or {}
ns.CampfireRadar = Radar

local PREFIX = "BZMF_CMP"
local CHANNEL_NAME = "bayzdata26"
local DEFAULT_DURATION = 900
local MAX_DURATION = 3600
local MAX_CAMPS = 40
local REPORT_COOLDOWN = 45
local AURA_SCAN_THROTTLE = 3.0
local PIN_SIZE = 22
local MERGE_PIXELS = 18
local SAME_CAMP_DIST = 0.012
local SAME_BUFF_SEC = 3
local TOOLTIP_MAX_CAMPS = 5
local PIN_ART = "Interface\\AddOns\\BayzUI-MapFinder\\Media\\Campfire-Pin"
local FIRE_ICON = "Interface\\Icons\\Spell_Fire_Fire"
local DISC = "Interface\\CharacterFrame\\TempPortraitAlphaMask"

local CAMP_SPELL_IDS = { [818] = true }
local CAMP_BUFF_IDS = { [7353] = true }
local CAMP_NAME_PATTERNS = {
    "야영", "모닥불", "campfire", "cozy fire", "warmth", "lagerfeuer",
    "feu de camp", "fogata", "костер", "костёр", "营火", "營火",
}

local activeCamps = {}
local lastReportAt = {}
local lastAuraScan = 0
local pinPool = {}
local prefixReady = false

local function isSecret(v)
    return issecretvalue and issecretvalue(v) or false
end

local function safeNum(v)
    if isSecret(v) then return nil end
    local n = tonumber(v)
    if not n or n ~= n or n == math.huge or n == -math.huge then return nil end
    return n
end

local function safeStr(v)
    if type(v) ~= "string" or isSecret(v) or v == "" then return nil end
    return v
end

local function isEnabled()
    return not ns.DB or ns.DB.campfireRadar ~= false
end

local function nowEpoch()
    if type(GetServerTime) == "function" then
        local ok, t = pcall(GetServerTime)
        t = ok and safeNum(t) or nil
        if t and t > 0 then return floor(t) end
    end
    return (type(time) == "function" and floor(time())) or 0
end

local myLayer, myLayerMap = 0, nil

local function layerOn(mapID)
    return mapID and myLayerMap == mapID and myLayer or 0
end

local function forgetLayer()
    myLayer, myLayerMap = 0, nil
end

local function observeLayer(unit)
    if type(UnitGUID) ~= "function" or not (C_Map and C_Map.GetBestMapForUnit) then return end
    local okG, guid = pcall(UnitGUID, unit)
    guid = okG and safeStr(guid) or nil
    if not guid then return end
    local kind, zoneUID = guid:match("^(%a+)%-%d+%-%d+%-%d+%-(%d+)%-")
    if kind ~= "Creature" and kind ~= "Vehicle" then return end
    local layer = safeNum(zoneUID)
    local okM, mapID = pcall(C_Map.GetBestMapForUnit, "player")
    mapID = okM and safeNum(mapID) or nil
    if not layer or layer <= 0 or not mapID then return end
    if layer == myLayer and mapID == myLayerMap then return end
    myLayer, myLayerMap = layer, mapID
    Radar.RenderPins()
end

local function playerLocation()
    if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then return nil end
    local okM, mapID = pcall(C_Map.GetBestMapForUnit, "player")
    mapID = okM and safeNum(mapID) or nil
    if not mapID or mapID <= 0 then return nil end
    local okP, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
    if not okP or type(pos) ~= "table" or type(pos.GetXY) ~= "function" then return nil end
    local okXY, x, y = pcall(pos.GetXY, pos)
    x, y = okXY and safeNum(x) or nil, okXY and safeNum(y) or nil
    if not x or not y or x < 0 or x > 1 or y < 0 or y > 1 then return nil end
    return floor(mapID), x, y
end

local function isCampText(name)
    local s = safeStr(name)
    if not s then return false end
    local low = s:lower()
    for i = 1, #CAMP_NAME_PATTERNS do
        if low:find(CAMP_NAME_PATTERNS[i], 1, true) then
            return true
        end
    end
    return false
end

local function sanitizeLabel(text)
    local s = safeStr(text) or ""
    s = s:gsub("[|\r\n]", " "):gsub("^%s+", ""):gsub("%s+$", "")
    if #s > 48 then s = s:sub(1, 48) end
    return s
end

local function spotKey(mapID, x, y, layer)
    return format("%d:%d:%d:%d", mapID, floor(x * 100 + 0.5), floor(y * 100 + 0.5), layer or 0)
end

function Radar.Prune(now)
    now = now or nowEpoch()
    local removed = false
    for k, rec in pairs(activeCamps) do
        if not rec or (rec.expires or 0) <= now then
            activeCamps[k] = nil
            removed = true
        end
    end
    return removed
end

local function enforceCap()
    local keys = {}
    for k, rec in pairs(activeCamps) do
        keys[#keys + 1] = { k = k, exp = rec.expires or 0 }
    end
    if #keys <= MAX_CAMPS then return end
    sort(keys, function(a, b)
        if a.exp ~= b.exp then return a.exp < b.exp end
        return a.k < b.k
    end)
    for i = 1, #keys - MAX_CAMPS do
        activeCamps[keys[i].k] = nil
    end
end

local function isNear(ax, ay, bx, by)
    local dx, dy = ax - bx, ay - by
    return dx * dx + dy * dy <= SAME_CAMP_DIST * SAME_CAMP_DIST
end

local function findSameCamp(mapID, x, y, layer, expires, buff, sender)
    local best, bestDist
    for _, rec in pairs(activeCamps) do
        if rec.mapID == mapID then
            if sender ~= "" and rec.sender == sender and rec.buff == buff
                and math.abs(rec.expires - expires) <= SAME_BUFF_SEC then
                return rec
            end
            if (rec.layer == layer or rec.layer == 0 or layer == 0) and isNear(rec.x, rec.y, x, y) then
                local dx, dy = rec.x - x, rec.y - y
                local dist = dx * dx + dy * dy
                if not best or dist < bestDist or (dist == bestDist and rec.key < best.key) then
                    best, bestDist = rec, dist
                end
            end
        end
    end
    return best
end

function Radar.Record(mapID, x, y, layer, expires, buffName, sender)
    mapID = safeNum(mapID)
    x = safeNum(x)
    y = safeNum(y)
    if not mapID or mapID <= 0 or not x or not y or x < 0 or x > 1 or y < 0 or y > 1 then
        return nil
    end
    local now = nowEpoch()
    expires = safeNum(expires) or (now + DEFAULT_DURATION)
    if expires <= now then return nil end
    if expires > now + MAX_DURATION then expires = now + MAX_DURATION end
    layer = max(0, floor(safeNum(layer) or 0))
    mapID, expires = floor(mapID), floor(expires)
    local buff, from = sanitizeLabel(buffName), sanitizeLabel(sender)
    Radar.Prune(now)
    local known = findSameCamp(mapID, x, y, layer, expires, buff, from)
    if known then
        known.expires = max(known.expires, expires)
        if known.layer == 0 and not known.own then known.layer = layer end
        if known.buff == "" then known.buff = buff end
        known.updated = now
        Radar.RenderPins()
        return known
    end
    local key = spotKey(mapID, x, y, layer)
    local rec = {
        key = key,
        mapID = mapID,
        x = x,
        y = y,
        layer = layer,
        expires = expires,
        buff = buff,
        sender = from,
        updated = now,
    }
    activeCamps[key] = rec
    enforceCap()
    Radar.RenderPins()
    return rec
end

function Radar.Encode(rec)
    if type(rec) ~= "table" then return nil end
    return format("CF|%d|%d|%d|%d|%d|%s",
        rec.mapID,
        floor(rec.x * 1000 + 0.5),
        floor(rec.y * 1000 + 0.5),
        rec.layer or 0,
        rec.expires or 0,
        sanitizeLabel(rec.buff))
end

function Radar.Decode(msg)
    local s = safeStr(msg)
    if not s or not s:find("^CF|") then return nil end
    local m, x1000, y1000, layer, exp, buff = s:match("^CF|(%d+)|(%d+)|(%d+)|(%d+)|(%d+)|(.*)$")
    if not m then return nil end
    local mapID = tonumber(m)
    local x = tonumber(x1000) / 1000
    local y = tonumber(y1000) / 1000
    if not mapID or mapID <= 0 or x < 0 or x > 1 or y < 0 or y > 1 then return nil end
    return {
        mapID = mapID,
        x = x,
        y = y,
        layer = tonumber(layer) or 0,
        expires = tonumber(exp) or 0,
        buff = sanitizeLabel(buff),
    }
end

local function ensurePrefix()
    if prefixReady then return true end
    if C_ChatInfo and type(C_ChatInfo.RegisterAddonMessagePrefix) == "function" then
        local ok = pcall(C_ChatInfo.RegisterAddonMessagePrefix, PREFIX)
        if ok then prefixReady = true end
    end
    return prefixReady
end

local function broadcastCamp(rec)
    if InCombatLockdown and InCombatLockdown() then return false end
    if not ensurePrefix() or not (C_ChatInfo and type(C_ChatInfo.SendAddonMessage) == "function") then
        return false
    end
    local payload = Radar.Encode(rec)
    if not payload then return false end
    local sent = false
    if type(GetChannelName) == "function" then
        local okC, chID = pcall(GetChannelName, CHANNEL_NAME)
        chID = okC and safeNum(chID) or nil
        if chID and chID > 0 then
            pcall(C_ChatInfo.SendAddonMessage, PREFIX, payload, "CHANNEL", chID)
            sent = true
        end
    end
    if type(IsInGuild) == "function" and select(2, pcall(IsInGuild)) == true then
        pcall(C_ChatInfo.SendAddonMessage, PREFIX, payload, "GUILD")
        sent = true
    end
    return sent
end

function Radar.ShareHere(buffName, durationSec)
    if not isEnabled() then return nil end
    local mapID, x, y = playerLocation()
    if not mapID then return nil end
    local layer = layerOn(mapID)
    local now = nowEpoch()
    local dur = safeNum(durationSec) or DEFAULT_DURATION
    dur = max(60, min(MAX_DURATION, dur))
    local key = spotKey(mapID, x, y, layer)
    local rec = Radar.Record(mapID, x, y, layer, now + dur, buffName, UnitName and UnitName("player") or "")
    if not rec then return nil end
    rec.own, rec.layer = true, layer
    Radar.RenderPins()
    if (lastReportAt[key] or 0) + REPORT_COOLDOWN <= now then
        lastReportAt[key] = now
        broadcastCamp(rec)
    end
    return rec
end

function Radar.OnAddonMessage(prefix, msg, _, sender)
    if not isEnabled() or safeStr(prefix) ~= PREFIX then return false end
    local parsed = Radar.Decode(msg)
    if not parsed then return false end
    local rec = Radar.Record(parsed.mapID, parsed.x, parsed.y, parsed.layer, parsed.expires, parsed.buff, sender)
    return rec ~= nil
end

function Radar.GetMapCamps(mapID)
    local now = nowEpoch()
    Radar.Prune(now)
    local out = {}
    for _, rec in pairs(activeCamps) do
        if not mapID or rec.mapID == mapID then
            local mine = layerOn(rec.mapID)
            local left = max(0, (rec.expires or 0) - now)
            if left > 0 then
                out[#out + 1] = {
                    key = rec.key,
                    mapID = rec.mapID,
                    x = rec.x,
                    y = rec.y,
                    layer = rec.layer,
                    sameLayer = (mine == 0 or rec.layer == 0 or rec.layer == mine),
                    remaining = left,
                    expires = rec.expires,
                    buff = rec.buff,
                    sender = rec.sender,
                }
            end
        end
    end
    sort(out, function(a, b)
        if a.sameLayer ~= b.sameLayer then return a.sameLayer end
        if a.remaining ~= b.remaining then return a.remaining > b.remaining end
        return a.key < b.key
    end)
    return out
end

function Radar.TrackCamp(camp)
    if type(camp) ~= "table" or not (camp.mapID and camp.x and camp.y) then return false end
    if not (C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates) then
        return false
    end
    if C_Map.CanSetUserWaypointOnMap and select(2, pcall(C_Map.CanSetUserWaypointOnMap, camp.mapID)) == false then
        return false
    end
    local pt = UiMapPoint.CreateFromCoordinates(camp.mapID, camp.x, camp.y)
    if not pt then return false end
    pcall(C_Map.SetUserWaypoint, pt)
    if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
        pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true)
    end
    local L = ns.L or {}
    local title = L.campfirePinTitle or "Campfire"
    if camp.buff and camp.buff ~= "" then
        title = title .. " · " .. camp.buff
    end
    if ns.SetWaypointArrowLabel then
        pcall(ns.SetWaypointArrowLabel, title, "BayzUI - Map Finder")
    end
    return true
end

local function formatRemaining(sec)
    sec = max(0, floor(sec or 0))
    local m = floor(sec / 60)
    local s = sec % 60
    return format("%d:%02d", m, s)
end

local function zoomGrow(wm, cScale)
    local sc = wm.ScrollContainer
    local minScale
    if sc and sc.GetScaleForMinZoom then
        local ok, v = pcall(sc.GetScaleForMinZoom, sc)
        v = ok and safeNum(v) or nil
        if v and v > 0 then minScale = v end
    end
    if not minScale or cScale <= minScale then return 1 end
    return min(3, (cScale / minScale) ^ 0.6)
end

function Radar.GroupCamps(camps, w, h, limit)
    local groups = {}
    for i = 1, #camps do
        local c = camps[i]
        local px, py = c.x * w, c.y * h
        local home
        for g = 1, #groups do
            local dx, dy = groups[g].px - px, groups[g].py - py
            if dx * dx + dy * dy <= limit * limit then
                home = groups[g]
                break
            end
        end
        if home then
            home.camps[#home.camps + 1] = c
        else
            groups[#groups + 1] = { px = px, py = py, camps = { c } }
        end
    end
    return groups
end

local function showPinTooltip(self)
    local camps = self.camps
    if not camps or not GameTooltip then return end
    local L = ns.L or {}
    local now = nowEpoch()
    local title = L.campfirePinTitle or "Campfire"
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(#camps > 1 and format("%s (%d)", title, #camps) or title, 1.0, 0.72, 0.22)
    for i = 1, min(#camps, TOOLTIP_MAX_CAMPS) do
        local c = camps[i]
        if #camps > 1 then GameTooltip:AddLine(" ") end
        if c.buff and c.buff ~= "" then GameTooltip:AddLine(c.buff, 1, 1, 1) end
        GameTooltip:AddLine(format(L.campfireTimeLeftFmt or "Time left: %s", formatRemaining(c.expires - now)), 0.92, 0.95, 0.98)
        GameTooltip:AddLine(format("(%.1f, %.1f)", c.x * 100, c.y * 100), 0.75, 0.80, 0.85)
    end
    if #camps > TOOLTIP_MAX_CAMPS then
        GameTooltip:AddLine(format("+%d", #camps - TOOLTIP_MAX_CAMPS), 0.75, 0.80, 0.85)
    end
    GameTooltip:AddLine(L.campfireClickHint or "Click: 3D beam & waypoint", 1.0, 0.84, 0.30)
    GameTooltip:Show()
end

local function paintArt(btn, tex)
    local ok, loaded = pcall(tex.SetTexture, tex, PIN_ART)
    if ok and loaded ~= false then return end
    tex:SetTexture(FIRE_ICON)
    tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    if btn.CreateMaskTexture and tex.AddMaskTexture then
        local mask = btn:CreateMaskTexture()
        mask:SetTexture(DISC, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(tex)
        tex:AddMaskTexture(mask)
    end
end

local function acquirePin(idx, parent)
    local pin = pinPool[idx]
    if pin then
        if pin:GetParent() ~= parent then pin:SetParent(parent) end
        return pin
    end
    if type(CreateFrame) ~= "function" then return nil end
    local ok, btn = pcall(CreateFrame, "Button", nil, parent)
    if not ok or not btn then return nil end
    btn:SetSize(PIN_SIZE, PIN_SIZE)
    btn:SetFrameStrata("HIGH")
    btn:SetFrameLevel(950)
    btn.icon = btn:CreateTexture(nil, "ARTWORK")
    btn.icon:SetAllPoints()
    paintArt(btn, btn.icon)
    btn.glow = btn:CreateTexture(nil, "HIGHLIGHT")
    btn.glow:SetAllPoints()
    paintArt(btn, btn.glow)
    btn.glow:SetBlendMode("ADD")
    btn.glow:SetAlpha(0.35)
    btn.count = btn:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
    btn.count:SetPoint("BOTTOMRIGHT", 3, -2)
    btn:SetScript("OnClick", function(self)
        if self.camps then Radar.TrackCamp(self.camps[1]) end
    end)
    btn:SetScript("OnEnter", showPinTooltip)
    btn:SetScript("OnLeave", function()
        if GameTooltip then GameTooltip:Hide() end
    end)
    if ns.GamePad and ns.GamePad.MapMark then ns.GamePad.MapMark(btn) end
    if ns.PassMapRightClicks then ns.PassMapRightClicks(btn) end
    pinPool[idx] = btn
    return btn
end

function Radar.RenderPins()
    local shown = 0
    local function finish()
        for i = shown + 1, #pinPool do pinPool[i]:Hide() end
        return shown
    end
    if not isEnabled() then return finish() end
    local wm = rawget(_G, "WorldMapFrame")
    if not (wm and type(wm.IsShown) == "function" and wm:IsShown() and type(wm.GetCanvas) == "function") then
        return finish()
    end
    local mapID = type(wm.GetMapID) == "function" and safeNum(wm:GetMapID()) or nil
    if not mapID then return finish() end
    local canvas = wm:GetCanvas()
    if not canvas or type(canvas.GetWidth) ~= "function" then return finish() end
    local w, h = safeNum(canvas:GetWidth()), safeNum(canvas:GetHeight())
    if not w or not h or w <= 0 or h <= 0 then return finish() end
    local cScale = type(wm.GetCanvasScale) == "function" and safeNum(wm:GetCanvasScale()) or 1
    if cScale <= 0 then cScale = 1 end
    local pinScale = zoomGrow(wm, cScale) / cScale

    local camps = {}
    for _, c in ipairs(Radar.GetMapCamps(floor(mapID))) do
        if c.sameLayer then camps[#camps + 1] = c end
    end
    local groups = Radar.GroupCamps(camps, w, h, MERGE_PIXELS * pinScale)
    for i = 1, #groups do
        local g = groups[i]
        local pin = acquirePin(i, canvas)
        if not pin then break end
        shown = i
        pin.camps = g.camps
        pin.count:SetText(#g.camps > 1 and tostring(#g.camps) or "")
        pin:SetScale(pinScale)
        pin:ClearAllPoints()
        pin:SetPoint("CENTER", canvas, "TOPLEFT", g.px / pinScale, -g.py / pinScale)
        pin:Show()
    end
    return finish()
end

local campAura

local function shareCampAura(auraID, name, remaining)
    local mapID, x, y = playerLocation()
    if not mapID then return end
    if not campAura or campAura.id ~= auraID then
        campAura = { id = auraID, mapID = mapID, x = x, y = y }
    end
    if campAura.mapID ~= mapID or not isNear(campAura.x, campAura.y, x, y) then return end
    Radar.ShareHere(name or "", remaining or DEFAULT_DURATION)
end

local function scanPlayerCampAura()
    if not isEnabled() then return end
    if InCombatLockdown and InCombatLockdown() then return end
    local gt = type(GetTime) == "function" and safeNum(GetTime()) or 0
    if gt - lastAuraScan < AURA_SCAN_THROTTLE then return end
    lastAuraScan = gt
    if not (C_UnitAuras and type(C_UnitAuras.GetAuraDataByIndex) == "function") then return end
    for i = 1, 40 do
        local ok, aura = pcall(C_UnitAuras.GetAuraDataByIndex, "player", i, "HELPFUL")
        if not ok or type(aura) ~= "table" then break end
        local sid = safeNum(aura.spellId)
        local nm = safeStr(aura.name)
        if (sid and CAMP_BUFF_IDS[sid]) or isCampText(nm) then
            local rem
            local expTime = safeNum(aura.expirationTime)
            if expTime and expTime > gt then
                rem = expTime - gt
            end
            shareCampAura(safeNum(aura.auraInstanceID) or sid or nm, nm, rem)
            return
        end
    end
    campAura = nil
end

local function onSpellCast(unit, _, spellID)
    if not isEnabled() or safeStr(unit) ~= "player" then return end
    local sid = safeNum(spellID)
    local sName
    if sid and C_Spell and type(C_Spell.GetSpellName) == "function" then
        local ok, n = pcall(C_Spell.GetSpellName, sid)
        sName = ok and safeStr(n) or nil
    elseif sid and type(GetSpellInfo) == "function" then
        local ok, n = pcall(GetSpellInfo, sid)
        sName = ok and safeStr(n) or nil
    end
    if (sid and CAMP_SPELL_IDS[sid]) or isCampText(sName) then
        Radar.ShareHere(sName or "", DEFAULT_DURATION)
    end
end

local evFrame = type(CreateFrame) == "function" and CreateFrame("Frame") or nil
if evFrame then
    for _, ev in ipairs({ "PLAYER_LOGIN", "PLAYER_ENTERING_WORLD", "CHAT_MSG_ADDON", "ZONE_CHANGED_NEW_AREA",
        "PLAYER_TARGET_CHANGED", "UPDATE_MOUSEOVER_UNIT", "NAME_PLATE_UNIT_ADDED" }) do
        pcall(evFrame.RegisterEvent, evFrame, ev)
    end
    for _, ev in ipairs({ "UNIT_SPELLCAST_SUCCEEDED", "UNIT_AURA" }) do
        if type(evFrame.RegisterUnitEvent) == "function" then
            pcall(evFrame.RegisterUnitEvent, evFrame, ev, "player")
        else
            pcall(evFrame.RegisterEvent, evFrame, ev)
        end
    end
    evFrame:SetScript("OnEvent", function(_, ev, ...)
        if ev == "PLAYER_LOGIN" then
            ensurePrefix()
        elseif ev == "UNIT_SPELLCAST_SUCCEEDED" then
            onSpellCast(...)
        elseif ev == "UNIT_AURA" then
            if safeStr((...)) == "player" then scanPlayerCampAura() end
        elseif ev == "CHAT_MSG_ADDON" then
            Radar.OnAddonMessage(...)
        elseif ev == "PLAYER_TARGET_CHANGED" then
            observeLayer("target")
        elseif ev == "UPDATE_MOUSEOVER_UNIT" then
            observeLayer("mouseover")
        elseif ev == "NAME_PLATE_UNIT_ADDED" then
            observeLayer((...))
        elseif ev == "ZONE_CHANGED_NEW_AREA" or ev == "PLAYER_ENTERING_WORLD" then
            forgetLayer()
            Radar.RenderPins()
        end
    end)
end

local wm = rawget(_G, "WorldMapFrame")
if wm and type(wm.HookScript) == "function" then
    pcall(wm.HookScript, wm, "OnShow", Radar.RenderPins)
    if type(hooksecurefunc) == "function" and type(wm.OnMapChanged) == "function" then
        pcall(hooksecurefunc, wm, "OnMapChanged", Radar.RenderPins)
    end
    if type(hooksecurefunc) == "function" and type(wm.OnCanvasScaleChanged) == "function" then
        pcall(hooksecurefunc, wm, "OnCanvasScaleChanged", Radar.RenderPins)
    end
end
