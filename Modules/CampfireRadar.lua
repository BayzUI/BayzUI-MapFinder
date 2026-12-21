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
local PIN_SIZE = 18
local FIRE_ICON = "Interface\\Icons\\Spell_Fire_Fire"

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
    if type(v) ~= "string" or v == "" or isSecret(v) then return nil end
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

local function currentLayer()
    if ns.RareAlertNotifier and type(ns.RareAlertNotifier.GetCurrentLayer) == "function" then
        local ok, z = pcall(ns.RareAlertNotifier.GetCurrentLayer)
        z = ok and safeNum(z) or nil
        if z and z > 0 then return floor(z) end
    end
    local share = ns.Share or rawget(_G, "BayzUI_Share")
    if type(share) == "table" and type(share.GetCurrentLayer) == "function" then
        local ok, z = pcall(share.GetCurrentLayer)
        z = ok and safeNum(z) or nil
        if z and z > 0 then return floor(z) end
    end
    return 0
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
    local key = spotKey(floor(mapID), x, y, layer)
    local rec = {
        key = key,
        mapID = floor(mapID),
        x = x,
        y = y,
        layer = layer,
        expires = floor(expires),
        buff = sanitizeLabel(buffName),
        sender = sanitizeLabel(sender),
        updated = now,
    }
    activeCamps[key] = rec
    Radar.Prune(now)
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
    local layer = currentLayer()
    local now = nowEpoch()
    local dur = safeNum(durationSec) or DEFAULT_DURATION
    dur = max(60, min(MAX_DURATION, dur))
    local key = spotKey(mapID, x, y, layer)
    local rec = Radar.Record(mapID, x, y, layer, now + dur, buffName, UnitName and UnitName("player") or "")
    if not rec then return nil end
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
    local myLayer = currentLayer()
    local out = {}
    for _, rec in pairs(activeCamps) do
        if not mapID or rec.mapID == mapID then
            local left = max(0, (rec.expires or 0) - now)
            if left > 0 then
                out[#out + 1] = {
                    key = rec.key,
                    mapID = rec.mapID,
                    x = rec.x,
                    y = rec.y,
                    layer = rec.layer,
                    sameLayer = (myLayer == 0 or rec.layer == 0 or rec.layer == myLayer),
                    remaining = left,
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
    local tex = btn:CreateTexture(nil, "ARTWORK")
    tex:SetAllPoints()
    tex:SetTexture(FIRE_ICON)
    tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    btn.icon = tex
    local ring = btn:CreateTexture(nil, "OVERLAY")
    ring:SetPoint("TOPLEFT", -1, 1)
    ring:SetPoint("BOTTOMRIGHT", 1, -1)
    ring:SetColorTexture(1.0, 0.62, 0.16, 0.30)
    btn.ring = ring
    btn:SetScript("OnClick", function(self)
        if self.campData then Radar.TrackCamp(self.campData) end
    end)
    btn:SetScript("OnEnter", function(self)
        local c = self.campData
        if not c or not GameTooltip then return end
        local L = ns.L or {}
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        local head = L.campfirePinTitle or "Campfire"
        if c.buff and c.buff ~= "" then head = head .. " · " .. c.buff end
        GameTooltip:SetText(head, 1.0, 0.72, 0.22)
        GameTooltip:AddLine(format(L.campfireTimeLeftFmt or "Time left: %s", formatRemaining(c.remaining)), 0.92, 0.95, 0.98)
        GameTooltip:AddLine(format("(%.1f, %.1f)", c.x * 100, c.y * 100), 0.75, 0.80, 0.85)
        if c.layer and c.layer > 0 then
            local fmt = c.sameLayer and (L.campfireSameLayerFmt or "Same layer #%d") or (L.campfireLayerFmt or "Layer #%d")
            local r, g, b = c.sameLayer and 0.32 or 0.85, c.sameLayer and 0.90 or 0.62, c.sameLayer and 0.48 or 0.35
            GameTooltip:AddLine(format(fmt, c.layer), r, g, b)
        end
        GameTooltip:AddLine(L.campfireClickHint or "Click: 3D beam & waypoint", 1.0, 0.84, 0.30)
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function()
        if GameTooltip then GameTooltip:Hide() end
    end)
    pinPool[idx] = btn
    return btn
end

function Radar.RenderPins()
    for i = 1, #pinPool do
        pinPool[i]:Hide()
    end
    if not isEnabled() then return 0 end
    local wm = rawget(_G, "WorldMapFrame")
    if not (wm and type(wm.IsShown) == "function" and wm:IsShown() and type(wm.GetCanvas) == "function") then
        return 0
    end
    local mapID = type(wm.GetMapID) == "function" and safeNum(wm:GetMapID()) or nil
    if not mapID then return 0 end
    local canvas = wm:GetCanvas()
    if not canvas or type(canvas.GetWidth) ~= "function" then return 0 end
    local w, h = safeNum(canvas:GetWidth()), safeNum(canvas:GetHeight())
    if not w or not h or w <= 0 or h <= 0 then return 0 end

    local camps = Radar.GetMapCamps(floor(mapID))
    for i = 1, #camps do
        local c = camps[i]
        local pin = acquirePin(i, canvas)
        if pin then
            pin.campData = c
            pin:ClearAllPoints()
            pin:SetPoint("CENTER", canvas, "TOPLEFT", c.x * w, -c.y * h)
            pin:SetAlpha(c.sameLayer and 1.0 or 0.55)
            pin:Show()
        end
    end
    return #camps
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
            Radar.ShareHere(nm or "", rem or DEFAULT_DURATION)
            return
        end
    end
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
    for _, ev in ipairs({ "PLAYER_LOGIN", "CHAT_MSG_ADDON", "ZONE_CHANGED_NEW_AREA" }) do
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
        elseif ev == "ZONE_CHANGED_NEW_AREA" then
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
end
