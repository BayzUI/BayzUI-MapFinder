local ADDON_NAME, ns = ...
local type, pcall, tostring, tonumber, ipairs = type, pcall, tostring, tonumber, ipairs
local atan2, sqrt, floor, abs = math.atan2 or math.atan, math.sqrt, math.floor, math.abs

local LIB_VERSION = 10

local lib = _G.BayzUI_WaypointArrow
if type(lib) ~= "table" then
    lib = {}
    _G.BayzUI_WaypointArrow = lib
end
ns.WaypointArrow = lib
if (tonumber(lib.version) or 0) >= LIB_VERSION then return end
lib.version = LIB_VERSION

local LIB_DIR = "Interface\\AddOns\\" .. tostring(ADDON_NAME) .. "\\Libs\\BayzUIWaypointArrow\\"
local ARROW_FALLBACK = "Interface\\Minimap\\MinimapArrow"
local ARRIVE_YARDS = 10
local TICK = 0.1

local OTHER_ARROWS = { "BayzUI_DungeonGuideArrow" }

local TEXT = {
    enUS = { yards = "%d yd", arrived = "Arrived", noPos = "Position unknown here", other = "On another continent: %s", stop = "Clear the waypoint" },
    koKR = { yards = "%d야드", arrived = "도착", noPos = "여기서는 위치를 알 수 없음", other = "다른 대륙: %s", stop = "추적 핀 지우기" },
    deDE = { yards = "%d m", arrived = "Angekommen", noPos = "Position hier unbekannt", other = "Anderer Kontinent: %s", stop = "Wegpunkt löschen" },
    frFR = { yards = "%d m", arrived = "Arrivé", noPos = "Position inconnue ici", other = "Autre continent : %s", stop = "Effacer le point de passage" },
    esES = { yards = "%d m", arrived = "Has llegado", noPos = "Posición desconocida aquí", other = "Otro continente: %s", stop = "Borrar el punto de ruta" },
    ruRU = { yards = "%d м", arrived = "На месте", noPos = "Позиция здесь неизвестна", other = "Другой континент: %s", stop = "Убрать путевую точку" },
    zhCN = { yards = "%d码", arrived = "已到达", noPos = "此处无法获取位置", other = "其他大陆：%s", stop = "清除路径点" },
    zhTW = { yards = "%d碼", arrived = "已抵達", noPos = "此處無法取得位置", other = "其他大陸：%s", stop = "清除路徑點" },
}

local STYLE_TEXT = {
    enUS = { "Right-click: change arrow & beam look", "Arrow look", "Gold arrow", "Sticker", "Buddy", "Candy", "Car", "Airplane", "Dragonfly" },
    koKR = { "오른쪽 클릭: 화살표·빛기둥 모양 바꾸기", "화살표 모양", "금색 화살표", "노란 스티커", "파란 친구", "사탕", "자동차", "비행기", "잠자리" },
    deDE = { "Rechtsklick: Pfeil & Lichtstrahl ändern", "Pfeilform", "Goldpfeil", "Sticker", "Kumpel", "Zuckerstange", "Auto", "Flugzeug", "Libelle" },
    frFR = { "Clic droit : flèche & faisceau", "Style de flèche", "Flèche dorée", "Autocollant", "Copain", "Sucre d'orge", "Voiture", "Avion", "Libellule" },
    esES = { "Clic derecho: flecha y haz de luz", "Estilo de flecha", "Flecha dorada", "Pegatina", "Amiguito", "Caramelo", "Coche", "Avión", "Libélula" },
    ruRU = { "ПКМ: вид стрелки и луча", "Вид стрелки", "Золотая стрелка", "Наклейка", "Дружок", "Леденец", "Машина", "Самолёт", "Стрекоза" },
    zhCN = { "右键：更换箭头与光柱样式", "箭头样式", "金色箭头", "贴纸", "小伙伴", "糖果", "汽车", "飞机", "蜻蜓" },
    zhTW = { "右鍵：更換箭頭與光柱樣式", "箭頭樣式", "金色箭頭", "貼紙", "小夥伴", "糖果", "汽車", "飛機", "蜻蜓" },
}
local STYLES = { "classic", "sticker", "buddy", "candy", "car", "plane", "dragonfly" }
local STYLE_FILE = {
    classic = "arrow", sticker = "arrow_sticker", buddy = "arrow_buddy", candy = "arrow_candy",
    car = "arrow_car", plane = "arrow_plane", dragonfly = "arrow_dragonfly",
}
for locale, list in pairs(STYLE_TEXT) do
    local t = TEXT[locale]
    t.styleHint, t.styleTitle = list[1], list[2]
    for i, key in ipairs(STYLES) do t["style_" .. key] = list[i + 2] end
end

local BEAM_STYLES = { "classic", "beacon", "crystal", "flame", "star", "minimal" }
local BEAM_CFG = {
    classic = { file = "beam_classic", w = 52, hScale = 1.00, rw = 44, rh = 16, r = 1.00, g = 0.86, b = 0.42 },
    beacon  = { file = "beam_beacon",  w = 68, hScale = 1.12, rw = 52, rh = 18, r = 1.00, g = 0.94, b = 0.65 },
    crystal = { file = "beam_crystal", w = 58, hScale = 1.05, rw = 46, rh = 16, r = 0.36, g = 0.88, b = 1.00 },
    flame   = { file = "beam_flame",   w = 58, hScale = 1.04, rw = 48, rh = 17, r = 1.00, g = 0.50, b = 0.16 },
    star    = { file = "beam_star",    w = 60, hScale = 1.08, rw = 46, rh = 16, r = 0.72, g = 0.90, b = 1.00 },
    minimal = { file = "beam_minimal", w = 36, hScale = 0.96, rw = 34, rh = 13, r = 0.35, g = 0.95, b = 0.90 },
}
local BEAM_TEXT = {
    enUS = { "Beam shape", "Gold pillar", "Holy light ray", "Arcane crystal", "Torch flame", "Starlight flare", "Thin laser" },
    koKR = { "빛기둥 모양", "황금 기둥", "성스러운 빛줄기", "수호 수정", "불꽃 봉화", "별빛 신호탄", "얇은 레이저" },
    deDE = { "Strahlform", "Goldene Säule", "Heiliger Strahl", "Arkaner Kristall", "Fackelflamme", "Sternenlicht", "Dünner Laser" },
    frFR = { "Forme du faisceau", "Pilier doré", "Rayon sacré", "Cristal arcanique", "Flamme", "Éclat stellaire", "Laser fin" },
    esES = { "Forma del haz", "Pilar dorado", "Rayo sagrado", "Cristal arcano", "Llama", "Luz estelar", "Láser fino" },
    ruRU = { "Вид луча", "Золотой столб", "Святой луч", "Кристалл", "Огненный факел", "Звёздный свет", "Тонкий лазер" },
    zhCN = { "光柱样式", "黄金光柱", "圣光射线", "奥术水晶", "火焰烽火", "星光信号", "细激光" },
    zhTW = { "光柱樣式", "黃金光柱", "聖光射線", "奧術水晶", "火焰烽火", "星光信號", "細雷射" },
}
for locale, list in pairs(BEAM_TEXT) do
    local t = TEXT[locale]
    t.beamTitle = list[1]
    for i, key in ipairs(BEAM_STYLES) do t["beam_" .. key] = list[i + 1] end
end

local OFF_HINT = {
    enUS = "Hide this arrow: /bzshare",
    koKR = "이 화살표 끄기: /bzshare",
    deDE = "Pfeil ausblenden: /bzshare",
    frFR = "Masquer cette flèche : /bzshare",
    esES = "Ocultar esta flecha: /bzshare",
    ruRU = "Скрыть стрелку: /bzshare",
    zhCN = "隐藏此箭头：/bzshare",
    zhTW = "隱藏此箭頭：/bzshare",
}
for locale, hint in pairs(OFF_HINT) do TEXT[locale].offHint = hint end
local EXTRA_TEXT = {
    enUS = { beam = "3D World Beam", edge = "Screen-Edge Arrow", eta = "Show ETA" },
    koKR = { beam = "3D 월드 기둥", edge = "화면 외곽 화살표", eta = "도착 예정 시간(ETA)" },
    deDE = { beam = "3D-Lichtstrahl", edge = "Bildschirmrand-Pfeil", eta = "Ankunftszeit (ETA)" },
    frFR = { beam = "Faisceau 3D", edge = "Flèche bord d'écran", eta = "Temps estimé (ETA)" },
    esES = { beam = "Haz 3D en mundo", edge = "Flecha de borde", eta = "Tiempo estimado" },
    ruRU = { beam = "3D-луч на цели", edge = "Стрелка у края", eta = "Время прибытия" },
    zhCN = { beam = "3D世界光柱", edge = "屏幕边缘箭头", eta = "预计到达时间" },
    zhTW = { beam = "3D世界光柱", edge = "螢幕邊緣箭頭", eta = "預計到達時間" },
}
for locale, ex in pairs(EXTRA_TEXT) do
    local t = TEXT[locale]
    t.beam, t.edge, t.eta = ex.beam, ex.edge, ex.eta
end
TEXT.esMX = TEXT.esES
TEXT.enGB = TEXT.enUS

local function text(key)
    local locale = GetLocale and GetLocale() or "enUS"
    local t = TEXT[locale] or TEXT.enUS
    return t[key] or TEXT.enUS[key]
end

local function isSecret(v) return issecretvalue and issecretvalue(v) or false end

local function num(v)
    if type(v) ~= "number" or isSecret(v) then return nil end
    return v
end

local function call(fn, ...)
    if type(fn) ~= "function" then return false end
    return pcall(fn, ...)
end

local function xy(v)
    if type(v) ~= "table" then return nil end
    local x, y
    if type(v.GetXY) == "function" then
        local ok, a, b = pcall(v.GetXY, v)
        if ok then x, y = a, b end
    end
    if x == nil or y == nil then x, y = v.x, v.y end
    x, y = num(x), num(y)
    if not x or not y then return nil end
    return x, y
end

local function inInstance()
    if type(IsInInstance) ~= "function" then return false end
    local ok, inside, kind = pcall(IsInInstance)
    if not ok or isSecret(inside) then return false end
    return inside == true and kind ~= "none"
end

local function otherArrowShown()
    for _, name in ipairs(OTHER_ARROWS) do
        local f = _G[name]
        if type(f) == "table" and f.IsShown and f:IsShown() then return true end
    end
    return false
end

local function currentWaypoint()
    if not (C_Map and C_Map.HasUserWaypoint and C_Map.GetUserWaypoint) then return nil end
    local okHas, has = call(C_Map.HasUserWaypoint)
    if not okHas or has ~= true then return nil end
    local ok, point = call(C_Map.GetUserWaypoint)
    if not ok or type(point) ~= "table" then return nil end
    local mapID = num(point.uiMapID)
    local x, y = xy(point.position)
    if not (mapID and x and y) then return nil end
    return mapID, x, y
end

local function playerPosition()
    if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then return nil end
    local okMap, mapID = call(C_Map.GetBestMapForUnit, "player")
    mapID = okMap and num(mapID)
    if not mapID then return nil end
    local okPos, pos = call(C_Map.GetPlayerMapPosition, mapID, "player")
    if not okPos then return nil end
    local x, y = xy(pos)
    if not x or not y or (x == 0 and y == 0) then return nil end
    return mapID, x, y
end

local function worldPos(mapID, x, y)
    if not (C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then return nil end
    local ok, cont, pos = call(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(x, y))
    if not ok or not pos then return nil end
    return num(cont), pos
end

local function targetOnMap(playerMap, tMap, tx, ty)
    if tMap == playerMap then return tx, ty end
    local tCont, tWorld = worldPos(tMap, tx, ty)
    local pCont = worldPos(playerMap, 0.5, 0.5)
    if not tWorld or not tCont or (pCont and pCont ~= tCont) then return nil end
    if not C_Map.GetMapPosFromWorldPos then return nil end
    local ok, _, mapPos = call(C_Map.GetMapPosFromWorldPos, tCont, tWorld, playerMap)
    if not ok then return nil end
    return xy(mapPos)
end

local function mapName(mapID)
    local ok, info = call(C_Map and C_Map.GetMapInfo, mapID)
    local name = ok and type(info) == "table" and info.name
    if type(name) == "string" and not isSecret(name) and name ~= "" then return name end
    return tostring(mapID)
end

local function savedPosition()
    local share = _G.BayzUI_Share
    if type(share) ~= "table" or type(share.Data) ~= "function" then return nil end
    local ok, data = pcall(share.Data)
    if not ok or type(data) ~= "table" or type(data.settings) ~= "table" then return nil end
    return data.settings
end

local localStyle, localBeamStyle
local localBeam, localEdge, localEta = true, true, true

function lib.IsBeamEnabled()
    local settings = savedPosition()
    if settings and settings.arrowBeam ~= nil then return settings.arrowBeam == true end
    return localBeam
end

function lib.SetBeamEnabled(on)
    localBeam = on == true
    local settings = savedPosition()
    if settings then settings.arrowBeam = localBeam end
    if lib.UpdateWorldBeam then pcall(lib.UpdateWorldBeam) end
end

function lib.IsEdgeEnabled()
    local settings = savedPosition()
    if settings and settings.arrowEdge ~= nil then return settings.arrowEdge == true end
    return localEdge
end

function lib.SetEdgeEnabled(on)
    localEdge = on == true
    local settings = savedPosition()
    if settings then settings.arrowEdge = localEdge end
    if lib.UpdateWorldBeam then pcall(lib.UpdateWorldBeam) end
end

function lib.IsEtaEnabled()
    local settings = savedPosition()
    if settings and settings.arrowEta ~= nil then return settings.arrowEta == true end
    return localEta
end

function lib.SetEtaEnabled(on)
    localEta = on == true
    local settings = savedPosition()
    if settings then settings.arrowEta = localEta end
end

function lib.FormatETA(distYards, speedYps)
    if type(distYards) ~= "number" or type(speedYps) ~= "number" or distYards <= ARRIVE_YARDS or speedYps < 0.8 then
        return nil
    end
    local secs = floor(distYards / speedYps + 0.5)
    if secs <= 0 or secs > 3599 then return nil end
    local mins = floor(secs / 60)
    return string.format("%d:%02d", mins, secs % 60)
end

function lib.GetBeamStyle()
    local settings = savedPosition()
    local key = (settings and settings.beamStyle) or localBeamStyle
    if type(key) == "string" and BEAM_CFG[key] then return key end
    return "classic"
end

local function applyBeamStyle()
    local bf = lib.beamFrame
    if not bf then return end
    local key = lib.GetBeamStyle()
    local cfg = BEAM_CFG[key] or BEAM_CFG.classic
    if bf.SetWidth then bf:SetWidth(cfg.w) elseif bf.SetSize then bf:SetSize(cfg.w, 230) end
    if bf.beam then
        if bf.beam:SetTexture(LIB_DIR .. cfg.file) == false then
            bf.beam:SetColorTexture(cfg.r, cfg.g, cfg.b, 0.55)
        else
            bf.beam:SetVertexColor(1, 1, 1, 1)
        end
        if bf.beam.SetBlendMode then pcall(bf.beam.SetBlendMode, bf.beam, "ADD") end
    end
    if bf.ring then
        bf.ring:SetSize(cfg.rw, cfg.rh)
        if bf.ring:SetTexture(LIB_DIR .. "beam_ring") == false then
            bf.ring:SetColorTexture(cfg.r, cfg.g, cfg.b, 0.36)
        else
            bf.ring:SetVertexColor(cfg.r, cfg.g, cfg.b, 0.92)
        end
        if bf.ring.SetBlendMode then pcall(bf.ring.SetBlendMode, bf.ring, "ADD") end
    end
    bf.cfg = cfg
end

function lib.SetBeamStyle(key)
    if not BEAM_CFG[key] then return end
    localBeamStyle = key
    local settings = savedPosition()
    if settings then settings.beamStyle = key end
    applyBeamStyle()
    if lib.UpdateWorldBeam then pcall(lib.UpdateWorldBeam) end
    if lib.menu and lib.menu:IsShown() then
        local onShow = lib.menu:GetScript("OnShow")
        if type(onShow) == "function" then pcall(onShow, lib.menu) end
    end
end

function lib.GetStyle()
    local settings = savedPosition()
    local key = (settings and settings.arrowStyle) or localStyle
    if type(key) == "string" and STYLE_FILE[key] then return key end
    return "classic"
end

local function applyStyle()
    local f = lib.frame
    if not f then return end
    if f.arrow:SetTexture(LIB_DIR .. STYLE_FILE[lib.GetStyle()]) == false then f.arrow:SetTexture(ARROW_FALLBACK) end
end

function lib.SetStyle(key)
    if not STYLE_FILE[key] then return end
    localStyle = key
    local settings = savedPosition()
    if settings then settings.arrowStyle = key end
    applyStyle()
    if lib.menu and lib.menu:IsShown() then
        local onShow = lib.menu:GetScript("OnShow")
        if type(onShow) == "function" then pcall(onShow, lib.menu) end
    end
end

local function buildMenu()
    if lib.menu then return lib.menu end
    local m = CreateFrame("Frame", "BayzUI_WaypointArrowMenu", UIParent, "BackdropTemplate")
    lib.menu = m
    m:Hide()
    m:SetFrameStrata("DIALOG")
    m:SetClampedToScreen(true)
    m:EnableMouse(true)
    if m.SetBackdrop then
        m:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
        m:SetBackdropColor(0.071, 0.094, 0.122, 0.96)
        m:SetBackdropBorderColor(0.294, 0.784, 0.910, 0.85)
    end
    local ROW = 28
    local OPT_H = 24
    local COL_W = 166
    local maxRows = math.max(#STYLES, #BEAM_STYLES)
    local optDefs = {
        { key = "beam", get = lib.IsBeamEnabled, set = lib.SetBeamEnabled },
        { key = "edge", get = lib.IsEdgeEnabled, set = lib.SetEdgeEnabled },
        { key = "eta",  get = lib.IsEtaEnabled,  set = lib.SetEtaEnabled },
    }
    m:SetSize(COL_W * 2 + 18, 28 + maxRows * ROW + 10 + #optDefs * OPT_H + 8)
    m.title = m:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    m.title:SetPoint("TOPLEFT", 12, -8)
    m.beamTitle = m:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    m.beamTitle:SetPoint("TOPLEFT", COL_W + 16, -8)

    local vsep = m:CreateTexture(nil, "ARTWORK")
    vsep:SetPoint("TOPLEFT", COL_W + 9, -6)
    vsep:SetSize(1, 22 + maxRows * ROW)
    vsep:SetColorTexture(0.294, 0.784, 0.910, 0.25)

    m.rows = {}
    for i, key in ipairs(STYLES) do
        local row = CreateFrame("Button", nil, m)
        row:SetSize(COL_W, ROW)
        row:SetPoint("TOPLEFT", 5, -24 - (i - 1) * ROW)
        row.key = key
        row.hl = row:CreateTexture(nil, "BACKGROUND")
        row.hl:SetAllPoints()
        row.hl:SetColorTexture(0.294, 0.784, 0.910, 0.25)
        row.hl:Hide()
        row.icon = row:CreateTexture(nil, "ARTWORK")
        row.icon:SetSize(22, 22)
        row.icon:SetPoint("LEFT", 6, 0)
        if row.icon:SetTexture(LIB_DIR .. STYLE_FILE[key]) == false then row.icon:SetTexture(ARROW_FALLBACK) end
        row.label = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        row.label:SetPoint("LEFT", row.icon, "RIGHT", 7, 0)
        row:SetScript("OnEnter", function(self) self.hl:Show() end)
        row:SetScript("OnLeave", function(self) if lib.GetStyle() ~= self.key then self.hl:Hide() end end)
        row:SetScript("OnClick", function(self) lib.SetStyle(self.key) end)
        m.rows[i] = row
    end

    m.beamRows = {}
    for i, key in ipairs(BEAM_STYLES) do
        local cfg = BEAM_CFG[key]
        local row = CreateFrame("Button", nil, m)
        row:SetSize(COL_W, ROW)
        row:SetPoint("TOPLEFT", COL_W + 13, -24 - (i - 1) * ROW)
        row.key = key
        row.hl = row:CreateTexture(nil, "BACKGROUND")
        row.hl:SetAllPoints()
        row.hl:SetColorTexture(0.294, 0.784, 0.910, 0.25)
        row.hl:Hide()
        row.iconBg = row:CreateTexture(nil, "BORDER")
        row.iconBg:SetSize(18, 24)
        row.iconBg:SetPoint("LEFT", 6, 0)
        row.iconBg:SetColorTexture(0.05, 0.07, 0.10, 0.9)
        row.icon = row:CreateTexture(nil, "ARTWORK")
        row.icon:SetSize(16, 22)
        row.icon:SetPoint("CENTER", row.iconBg, "CENTER", 0, 0)
        if row.icon:SetTexture(LIB_DIR .. cfg.file) == false then
            row.icon:SetColorTexture(cfg.r, cfg.g, cfg.b, 0.85)
        end
        row.label = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        row.label:SetPoint("LEFT", row.iconBg, "RIGHT", 7, 0)
        row:SetScript("OnEnter", function(self) self.hl:Show() end)
        row:SetScript("OnLeave", function(self) if lib.GetBeamStyle() ~= self.key then self.hl:Hide() end end)
        row:SetScript("OnClick", function(self) lib.SetBeamStyle(self.key) end)
        m.beamRows[i] = row
    end

    local sepY = -26 - maxRows * ROW - 3
    local sep = m:CreateTexture(nil, "ARTWORK")
    sep:SetPoint("TOPLEFT", 8, sepY)
    sep:SetPoint("TOPRIGHT", -8, sepY)
    sep:SetHeight(1)
    sep:SetColorTexture(0.294, 0.784, 0.910, 0.35)

    m.optRows = {}
    for i, def in ipairs(optDefs) do
        local row = CreateFrame("Button", nil, m)
        row:SetSize(COL_W * 2 + 8, OPT_H)
        row:SetPoint("TOPLEFT", 5, sepY - 5 - (i - 1) * OPT_H)
        row.def = def
        row.hl = row:CreateTexture(nil, "BACKGROUND")
        row.hl:SetAllPoints()
        row.hl:SetColorTexture(0.294, 0.784, 0.910, 0.22)
        row.hl:Hide()
        row.mark = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        row.mark:SetPoint("LEFT", 8, 0)
        row.label = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        row.label:SetPoint("LEFT", 28, 0)
        row:SetScript("OnEnter", function(self) self.hl:Show() end)
        row:SetScript("OnLeave", function(self) self.hl:Hide() end)
        row:SetScript("OnClick", function(self)
            local nextVal = not self.def.get()
            self.def.set(nextVal)
            self.mark:SetText(nextVal and "|cff55ff55[V]|r" or "|cff777777[ ]|r")
        end)
        m.optRows[i] = row
    end
    m:SetScript("OnShow", function(self)
        self.title:SetText(text("styleTitle"))
        self.beamTitle:SetText(text("beamTitle"))
        local current = lib.GetStyle()
        for _, row in ipairs(self.rows) do
            row.label:SetText(text("style_" .. row.key))
            if row.key == current then
                row.hl:Show()
                row.label:SetTextColor(1.0, 0.82, 0.0)
            else
                row.hl:Hide()
                row.label:SetTextColor(1, 1, 1)
            end
        end
        local curBeam = lib.GetBeamStyle()
        for _, row in ipairs(self.beamRows) do
            row.label:SetText(text("beam_" .. row.key))
            if row.key == curBeam then
                row.hl:Show()
                row.label:SetTextColor(0.38, 0.92, 0.96)
            else
                row.hl:Hide()
                row.label:SetTextColor(1, 1, 1)
            end
        end
        for _, row in ipairs(self.optRows) do
            local on = row.def.get()
            row.mark:SetText(on and "|cff55ff55[V]|r" or "|cff777777[ ]|r")
            row.label:SetText(text(row.def.key))
        end
    end)

    m:SetScript("OnEvent", function(self)
        if self:IsShown() and not self:IsMouseOver() then self:Hide() end
    end)
    pcall(m.RegisterEvent, m, "GLOBAL_MOUSE_DOWN")
    return m
end

function lib.ToggleMenu()
    local m = buildMenu()
    if m:IsShown() then m:Hide() return end
    m:ClearAllPoints()
    if lib.frame then
        m:SetPoint("TOP", lib.frame, "BOTTOM", 0, -4)
    else
        m:SetPoint("CENTER")
    end
    m:Show()
end

local label

local function labelKey()
    local ok, guid = call(UnitGUID, "player")
    if ok and type(guid) == "string" and not isSecret(guid) and guid ~= "" then return guid end
    return nil
end

local function storeLabel(v)
    label = v
    local settings = savedPosition()
    if not settings then return end
    local key = labelKey()
    if key then
        if type(settings.arrowLabels) ~= "table" then settings.arrowLabels = {} end
        settings.arrowLabels[key] = v
    else
        settings.arrowLabel = v
    end
end

function lib.SetLabel(name, source)
    local mapID, x, y = currentWaypoint()
    if type(name) ~= "string" or isSecret(name) or name == "" or not mapID then
        storeLabel(nil)
    else
        if type(source) ~= "string" or isSecret(source) or source == "" then source = nil end
        storeLabel({ text = name, source = source, mapID = mapID, x = x, y = y,
            t = (type(time) == "function" and time()) or 0 })
    end
    if lib.Refresh then pcall(lib.Refresh) end
end

local function validLabel(v)
    return type(v) == "table" and type(v.text) == "string" and v.text ~= ""
        and num(v.mapID) and num(v.x) and num(v.y) and v or nil
end

local function savedLabel()
    local settings = savedPosition()
    if not settings then return nil end
    local key = labelKey()
    if key then
        local labels = settings.arrowLabels
        return validLabel(type(labels) == "table" and labels[key] or nil)
    end
    return validLabel(settings.arrowLabel)
end

local function labelFor(mapID, x, y)
    local l = label
    if not l then

        l = savedLabel()
        if l then label = l end
    end
    if l and l.mapID == mapID and abs(l.x - x) < 0.0005 and abs(l.y - y) < 0.0005 then
        return l.text, type(l.source) == "string" and l.source or nil
    end
    return mapName(mapID), nil
end

-- the name given to the pin that is set now, and who gave it; nil when it has none
function lib.GetLabel()
    local mapID, x, y = currentWaypoint()
    if not mapID then return nil end
    local text, source = labelFor(mapID, x, y)
    if text == mapName(mapID) and not source then return nil end
    return text, source
end

local lastDist, lastDistAt, smoothSpeed = nil, nil, 0

local function sampleEta(dist)
    if not lib.IsEtaEnabled() then return nil end
    local now = (type(GetTime) == "function" and num(GetTime())) or nil
    if now and lastDist and lastDistAt and now > lastDistAt then
        local dt = now - lastDistAt
        if dt >= 0.25 and dt <= 3.0 then
            local closing = (lastDist - dist) / dt
            if closing > 0.5 and closing < 120 then
                smoothSpeed = smoothSpeed > 0 and (smoothSpeed * 0.65 + closing * 0.35) or closing
            elseif closing < -0.5 then
                smoothSpeed = 0
            else
                smoothSpeed = smoothSpeed * 0.7
            end
            lastDist, lastDistAt = dist, now
        elseif dt > 3.0 then
            lastDist, lastDistAt, smoothSpeed = dist, now, 0
        end
    elseif now then
        lastDist, lastDistAt = dist, now
    end
    local spd = smoothSpeed
    if spd < 0.8 and type(GetUnitSpeed) == "function" then
        local okS, cur = call(GetUnitSpeed, "player")
        cur = okS and num(cur) or 0
        if cur > 0.8 and smoothSpeed > 0.2 then spd = cur end
    end
    return lib.FormatETA(dist, spd)
end

local function turnedOff()
    local settings = savedPosition()
    return settings ~= nil and settings.noArrow == true
end

local function ensureWorldBeam()
    if lib.beamFrame then return lib.beamFrame end
    local bf = CreateFrame("Frame", "BayzUI_WaypointWorldBeam", UIParent)
    bf:SetFrameStrata("LOW")
    bf:SetSize(52, 230)
    bf:EnableMouse(false)
    bf:Hide()

    bf.ring = bf:CreateTexture(nil, "BACKGROUND")
    bf.ring:SetSize(44, 16)
    bf.ring:SetPoint("BOTTOM", bf, "BOTTOM", 0, -4)

    bf.beam = bf:CreateTexture(nil, "ARTWORK")
    bf.beam:SetPoint("BOTTOMLEFT", bf, "BOTTOMLEFT", 0, 0)
    bf.beam:SetPoint("TOPRIGHT", bf, "TOPRIGHT", 0, 0)

    local ef = CreateFrame("Frame", "BayzUI_WaypointEdgeArrow", UIParent)
    ef:SetFrameStrata("LOW")
    ef:SetSize(30, 30)
    ef:EnableMouse(false)
    ef:Hide()
    ef.tex = ef:CreateTexture(nil, "ARTWORK")
    ef.tex:SetAllPoints()
    if ef.tex:SetTexture(LIB_DIR .. "arrow") == false then ef.tex:SetTexture(ARROW_FALLBACK) end
    ef.tex:SetVertexColor(1.0, 0.85, 0.35, 0.88)

    lib.beamFrame = bf
    lib.edgeFrame = ef
    applyBeamStyle()
    return bf
end

function lib.HideWorldBeam()
    if lib.beamFrame and lib.beamFrame:IsShown() then lib.beamFrame:Hide() end
    if lib.edgeFrame and lib.edgeFrame:IsShown() then lib.edgeFrame:Hide() end
end

-- 1.60.2 (interface 16002) keeps C_Navigation and SuperTrackedFrame for the game's own code.
-- pcall does not stop the blocked-action popup, so the beam must not touch them there.
local function navigationReserved()
    if type(GetBuildInfo) ~= "function" then return false end
    local ok, _, _, _, interface = pcall(GetBuildInfo)
    interface = ok and tonumber(interface)
    return interface ~= nil and interface >= 16002
end

function lib.UpdateWorldBeam(distYards)
    local wantBeam = lib.IsBeamEnabled()
    local wantEdge = lib.IsEdgeEnabled()
    if (not wantBeam and not wantEdge) or turnedOff() or inInstance() or otherArrowShown() then
        lib.HideWorldBeam()
        return
    end
    if navigationReserved() then
        lib.HideWorldBeam()
        return
    end
    local stf = rawget(_G, "SuperTrackedFrame")
    if type(stf) ~= "table" or not stf.IsShown or not stf.GetCenter then
        lib.HideWorldBeam()
        return
    end
    local okVis, vis = pcall(stf.IsShown, stf)
    if not okVis or vis ~= true then
        lib.HideWorldBeam()
        return
    end
    local okC, cx, cy = pcall(stf.GetCenter, stf)
    cx, cy = okC and num(cx), okC and num(cy)
    if not cx or not cy then
        lib.HideWorldBeam()
        return
    end
    local navDist = distYards
    if C_Navigation and type(C_Navigation.GetDistance) == "function" then
        local okD, d = pcall(C_Navigation.GetDistance)
        d = okD and num(d)
        if d and d > 0 then navDist = d end
    end
    if type(navDist) == "number" and navDist < ARRIVE_YARDS then
        lib.HideWorldBeam()
        return
    end
    local clamped = false
    if C_Navigation and type(C_Navigation.WasClampedToScreen) == "function" then
        local okCl, cl = pcall(C_Navigation.WasClampedToScreen)
        if okCl and cl == true then clamped = true end
    end
    ensureWorldBeam()
    local bf, ef = lib.beamFrame, lib.edgeFrame
    if not clamped and wantBeam then
        ef:Hide()
        local cfg = bf.cfg or BEAM_CFG[lib.GetBeamStyle()] or BEAM_CFG.classic
        local d = type(navDist) == "number" and navDist or 80
        local distRatio = 1 - math.min(1, d / 400)
        local now = (type(GetTime) == "function" and num(GetTime())) or 0
        local pulse = 0.92 + 0.08 * math.sin(now * 2.8)
        local height = (105 + 145 * distRatio) * (cfg.hScale or 1)
        local width = cfg.w * (0.76 + 0.34 * distRatio)
        local alpha = (d < 25 and math.max(0.14, (d - ARRIVE_YARDS) / 15) or 0.94) * pulse
        if bf.SetSize then bf:SetSize(width, height) elseif bf.SetHeight then bf:SetHeight(height) end
        if bf.ring and bf.ring.SetSize then
            local rs = (0.78 + 0.32 * distRatio) * (0.95 + 0.05 * math.sin(now * 2.8))
            bf.ring:SetSize(cfg.rw * rs, cfg.rh * rs)
        end
        bf:SetAlpha(alpha)
        bf:ClearAllPoints()
        bf:SetPoint("BOTTOM", UIParent, "BOTTOMLEFT", cx, cy)
        bf:Show()
    elseif clamped and wantEdge then
        bf:Hide()
        local sw = num(UIParent and UIParent.GetWidth and UIParent:GetWidth()) or 1280
        local sh = num(UIParent and UIParent.GetHeight and UIParent:GetHeight()) or 720
        local dx, dy = cx - sw * 0.5, cy - sh * 0.5
        if dx == 0 and dy == 0 then
            ef:Hide()
            return
        end
        local ang = atan2(dy, dx)
        local rx, ry = sw * 0.38, sh * 0.38
        ef:ClearAllPoints()
        ef:SetPoint("CENTER", UIParent, "BOTTOMLEFT", sw * 0.5 + math.cos(ang) * rx, sh * 0.5 + math.sin(ang) * ry)
        ef.tex:SetRotation(ang - math.pi * 0.5)
        ef:Show()
    else
        lib.HideWorldBeam()
    end
end

local function updateView()
    local f = lib.frame
    if not f then return end
    local tMap, tx, ty = currentWaypoint()
    if not tMap then lib.HideWorldBeam(); lib.Refresh() return end
    local title = labelFor(tMap, tx, ty)
    if f.title:GetText() ~= title then
        f.title:SetText(title)

        local okH, h = pcall(f.title.GetStringHeight, f.title)
        h = okH and num(h) or 14
        f:SetHeight(h + 78)
    end
    local pMap, px, py = playerPosition()
    if not pMap then
        f.arrow:Hide()
        f.text:SetText(text("noPos"))
        lib.HideWorldBeam()
        return
    end
    local mx, my = targetOnMap(pMap, tMap, tx, ty)
    if not mx or not my then
        f.arrow:Hide()
        f.text:SetText(string.format(text("other"), mapName(tMap)))
        lib.HideWorldBeam()
        return
    end
    local okSize, width, height = call(C_Map.GetMapWorldSize, pMap)
    width, height = okSize and num(width), okSize and num(height)
    if not width or not height or width <= 0 or height <= 0 then
        f.arrow:Hide()
        f.text:SetText(text("noPos"))
        lib.HideWorldBeam()
        return
    end
    local east, south = (mx - px) * width, (my - py) * height
    local dist = sqrt(east * east + south * south)
    if dist < ARRIVE_YARDS then
        f.arrow:Hide()
        f.text:SetText("|cff55ff55" .. text("arrived") .. "|r")
        lib.HideWorldBeam()
        return
    end
    local okFacing, facing = call(GetPlayerFacing)
    facing = okFacing and num(facing)
    if facing then
        f.arrow:SetRotation(atan2(-east, -south) - facing)
        f.arrow:Show()
    else
        f.arrow:Hide()
    end
    local ydText = string.format(text("yards"), floor(dist + 0.5))
    local eta = sampleEta(dist)
    f.text:SetText(eta and (ydText .. " |cffb5d9ff(" .. eta .. ")|r") or ydText)
    lib.UpdateWorldBeam(dist)
end

local ARROW_HALF, STOP_RIGHT = 24, 24 + 22 + 16
local function textHalf(fs)
    local ok, w = pcall(fs.GetStringWidth, fs)
    w = ok and num(w) or 0
    if w > 176 then w = 176 end
    return w / 2
end

function lib.FitHitArea()
    local f = lib.frame
    if not (f and f.SetHitRectInsets) then return end
    local width = num(f:GetWidth()) or 180
    local words = textHalf(f.title)
    local distance = textHalf(f.text)
    if distance > words then words = distance end
    local left = words
    if f.arrow:IsShown() and ARROW_HALF > left then left = ARROW_HALF end
    local right = words
    if STOP_RIGHT > right then right = STOP_RIGHT end
    local insetLeft = floor(width / 2 - left - 2)
    local insetRight = floor(width / 2 - right - 2)
    local insetBottom = 0
    local frameBottom, textBottom = num(f:GetBottom()), num(f.text:GetBottom())
    if frameBottom and textBottom then insetBottom = floor(textBottom - frameBottom - 2) end
    f:SetHitRectInsets(insetLeft > 0 and insetLeft or 0, insetRight > 0 and insetRight or 0, 0,
        insetBottom > 0 and insetBottom or 0)
end

function lib.Update()
    updateView()
    local f = lib.frame
    if f and f:IsShown() then lib.FitHitArea() end
end

function lib.Create()
    if lib.frame then return lib.frame end
    local f = CreateFrame("Frame", "BayzUI_WaypointArrowFrame", UIParent)
    lib.frame = f
    f:Hide()
    f:SetSize(180, 92)
    f:SetFrameStrata("MEDIUM")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", function(self) self:StartMoving() end)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, relativePoint, x, y = self:GetPoint(1)
        local settings = savedPosition()
        if settings then settings.arrowPos = { point, relativePoint, x, y } end
    end)
    local settings = savedPosition()
    local saved = settings and settings.arrowPos
    if type(saved) == "table" and type(saved[1]) == "string" and type(saved[2]) == "string"
        and num(saved[3]) and num(saved[4]) then
        f:SetPoint(saved[1], UIParent, saved[2], saved[3], saved[4])
    else
        f:SetPoint("TOP", UIParent, "TOP", 0, -150)
    end

    local function outline(fs, size)
        local path, height = fs:GetFont()
        if path then fs:SetFont(path, size or height, "OUTLINE") end
    end

    f.title = f:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    f.title:SetPoint("TOP", 0, -2)
    f.title:SetWidth(176)
    if f.title.SetWordWrap then f.title:SetWordWrap(true) end
    if f.title.SetMaxLines then f.title:SetMaxLines(3) end
    outline(f.title)
    f.title:SetTextColor(1.0, 0.82, 0.0)

    f.arrow = f:CreateTexture(nil, "ARTWORK")
    f.arrow:SetSize(48, 48)
    applyStyle()
    f.arrow:SetPoint("TOP", f.title, "BOTTOM", 0, -2)

    f.text = f:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    f.text:SetPoint("TOP", f.arrow, "BOTTOM", 0, -1)
    f.text:SetWidth(176)
    outline(f.text)

    local stop = CreateFrame("Button", nil, f)
    stop:SetSize(16, 16)
    stop:SetPoint("LEFT", f.arrow, "RIGHT", 22, 0)
    local stopLabel = stop:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    stopLabel:SetPoint("CENTER")
    outline(stopLabel)
    stopLabel:SetText("X")
    stopLabel:SetTextColor(0.6, 0.6, 0.6)
    stop:SetScript("OnEnter", function(self)
        stopLabel:SetTextColor(1.0, 0.35, 0.35)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(text("stop"), 1, 1, 1)
        GameTooltip:Show()
    end)
    stop:SetScript("OnLeave", function()
        stopLabel:SetTextColor(0.6, 0.6, 0.6)
        GameTooltip:Hide()
    end)
    stop:SetScript("OnClick", function()
        storeLabel(nil)
        if C_Map and C_Map.ClearUserWaypoint then pcall(C_Map.ClearUserWaypoint) end
        lib.Refresh()
    end)

    f:SetScript("OnMouseUp", function(_, button)
        if button == "RightButton" then lib.ToggleMenu() end
    end)
    f:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")

        GameTooltip:SetText(text("styleHint") .. "\n|cffb3b3b3" .. text("offHint") .. "|r", 1, 1, 1)
        GameTooltip:Show()
    end)
    f:SetScript("OnLeave", function() GameTooltip:Hide() end)

    local elapsedAcc = 0
    f:SetScript("OnShow", function() elapsedAcc = TICK end)
    f:SetScript("OnHide", function()
        if lib.menu then lib.menu:Hide() end
        lib.HideWorldBeam()
    end)
    f:SetScript("OnUpdate", function(_, elapsed)
        elapsedAcc = elapsedAcc + (elapsed or 0)
        if elapsedAcc < TICK then return end
        elapsedAcc = 0
        pcall(lib.Update)
    end)
    return f
end

function lib.Refresh()
    local want = not turnedOff() and not inInstance() and not otherArrowShown() and currentWaypoint() ~= nil
    if want then
        lib.Create()
        if not lib.frame:IsShown() then lib.frame:Show() end
    elseif lib.frame and lib.frame:IsShown() then
        lib.frame:Hide()
        lib.HideWorldBeam()
    else
        lib.HideWorldBeam()
    end
end

if not lib.events then
    local events = CreateFrame("Frame")
    lib.events = events
    events:SetScript("OnEvent", function() pcall(lib.Refresh) end)
    for _, event in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA", "USER_WAYPOINT_UPDATED", "SUPER_TRACKING_CHANGED" }) do
        pcall(events.RegisterEvent, events, event)
    end

    if C_Timer and C_Timer.NewTicker then
        C_Timer.NewTicker(1, function() pcall(lib.Refresh) end)
    end
end

if SlashCmdList and not SlashCmdList.BZBEAM then
    SLASH_BZBEAM1 = "/bzbeam"
    SLASH_BZBEAM2 = "/빛기둥"
    SlashCmdList.BZBEAM = function(msg)
        local arg = type(msg) == "string" and msg:lower():gsub("^%s+", ""):gsub("%s+$", "") or ""
        local idx = tonumber(arg)
        if idx and BEAM_STYLES[idx] then
            lib.SetBeamStyle(BEAM_STYLES[idx])
            return
        end
        if arg ~= "" and BEAM_CFG[arg] then
            lib.SetBeamStyle(arg)
            return
        end
        lib.ToggleMenu()
    end
end
