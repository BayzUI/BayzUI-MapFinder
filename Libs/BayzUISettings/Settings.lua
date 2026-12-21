local ADDON_NAME, ns = ...
local LIB_VERSION = 14

local _bzExisting = rawget(_G, "BayzUISettings")
if type(_bzExisting) == "table" then
    if type(ns) == "table" then ns.BzSettings = _bzExisting end
    if type(_bzExisting.hosts) ~= "table" then _bzExisting.hosts = {} end
    if type(ADDON_NAME) == "string" then _bzExisting.hosts[ADDON_NAME] = LIB_VERSION end
    if (tonumber(_bzExisting.version) or 0) >= LIB_VERSION then return end
end
local _bzFn, _bzErr = loadstring([====[
local LIB_VERSION, ADDON_NAME, ns = ...
local type, pairs, ipairs, pcall, xpcall, tonumber, tostring, setmetatable, rawget, unpack =
    type, pairs, ipairs, pcall, xpcall, tonumber, tostring, setmetatable, rawget, unpack
local floor, ceil, max, min, abs = math.floor, math.ceil, math.max, math.min, math.abs
local format = string.format

local lib = rawget(_G, "BayzUISettings")
if type(lib) ~= "table" then
    lib = {}
    _G.BayzUISettings = lib
end
if type(ns) == "table" then ns.BzSettings = lib end
if type(lib.hosts) ~= "table" then lib.hosts = {} end
if type(ADDON_NAME) == "string" then lib.hosts[ADDON_NAME] = LIB_VERSION end
if (tonumber(lib.version) or 0) >= LIB_VERSION then return end
lib.version = LIB_VERSION
lib.owner = type(ADDON_NAME) == "string" and ADDON_NAME or nil

local S = lib._state
if type(S) ~= "table" then
    S = { windows = {}, canvases = {}, compartments = {} }
    lib._state = S
end
if type(S.windows) ~= "table" then S.windows = {} end
if type(S.canvases) ~= "table" then S.canvases = {} end
if type(S.compartments) ~= "table" then S.compartments = {} end
local Methods = lib._methods
if type(Methods) ~= "table" then
    Methods = {}
    lib._methods = Methods
    lib._meta = { __index = Methods }
end
for name in pairs(Methods) do Methods[name] = nil end

local function report(err)
    local get = rawget(_G, "geterrorhandler")
    local handler = type(get) == "function" and get() or nil
    if type(handler) == "function" then pcall(handler, err) end
    return err
end

local function call(fn, a, b, c)
    if type(fn) ~= "function" then return false end
    return xpcall(function() return fn(a, b, c) end, report)
end

local function ask(fn, fallback, a, b)
    if type(fn) ~= "function" then return fallback end
    local ok, value = call(fn, a, b)
    if ok then return value end
    return fallback
end

local function inCombat()
    local fn = rawget(_G, "InCombatLockdown")
    return type(fn) == "function" and fn() and true or false
end

local function padLibrary()
    local pad = rawget(_G, "BayzUI_GamePad")
    if type(pad) == "table" and type(pad.RegisterWindow) == "function" then return pad end
    return nil
end

local function padOn()
    local api = rawget(_G, "C_GamePad")
    if type(api) == "table" and type(api.IsEnabled) == "function" then
        local ok, on = pcall(api.IsEnabled)
        if ok and on == true then return true end
    end
    local cvars = rawget(_G, "C_CVar")
    if type(cvars) == "table" and type(cvars.GetCVarBool) == "function" then
        local ok, on = pcall(cvars.GetCVarBool, "GamePadEnable")
        if ok and on == true then return true end
    end
    return false
end

local WORDS = {
    on = { "켬", "On" },
    off = { "끔", "Off" },
    close = { "닫기", "Close" },
    hint = { "제목을 끌어 창 이동  ·  설정은 변경 즉시 적용",
        "Drag the title to move this window. Changes apply immediately." },
}

local function translate(win, ko, en)
    local fn = win.spec.text
    if type(fn) == "function" then
        local ok, text = call(fn, ko, en)
        if ok and type(text) == "string" then return text end
    end
    local locale = rawget(_G, "GetLocale")
    if type(locale) == "function" and locale() == "koKR" then return ko or en or "" end
    return en or ko or ""
end

local function textOf(win, text)
    if type(text) == "function" then text = ask(text) end
    if type(text) == "table" then
        local out = translate(win, text[1], text[2])
        if text[3] ~= nil then
            local ok, filled = pcall(format, out, unpack(text, 3))
            if ok then out = filled end
        end
        return out
    end
    if type(text) == "string" then return text end
    if type(text) == "number" then return tostring(text) end
    return ""
end

local function word(win, key)
    local given = win.spec.words
    local pair = type(given) == "table" and type(given[key]) == "table" and given[key] or WORDS[key]
    return translate(win, pair[1], pair[2])
end

local WIDTH, BANNER, FOOT = 760, 60, 74
local TAB_Y, TAB_H = 72, 32
local HEAD_Y, HEAD_H, HEAD_GAP, SECTION_GAP = 116, 28, 6, 8
local REGION = HEAD_H + HEAD_GAP + 240
local PITCH_MAX, PITCH_EASY, PITCH_MIN, ROW_MAX = 40, 30, 22, 34
local LIST_ROW, LIST_WIDTH, LIST_MOST = 24, 190, 12

local function hex(code)
    local function part(at) return tonumber(code:sub(at, at + 1), 16) / 255 end
    return { part(1), part(3), part(5) }
end
local INK = hex("0B0F14")
local OUTLINE = INK
local NIGHT, NAVY, SLATE, LINE = hex("12181F"), hex("1D2831"), hex("24323D"), hex("344C5B")
local HEADER_BG = hex("17212A")
local DEEP = hex("0C1116")
local ORANGE, WARM = hex("F8A51C"), hex("362A18")
local GOLD = ORANGE
local WHITE = { 1, 1, 1 }
local SOFT = { .76, .82, .88 }
local VALUE = hex("FFD83A")
local GREEN = hex("56C896")
local THEMES = {
    base = { edge = 1, bg = { NIGHT[1], NIGHT[2], NIGHT[3], .97 } },
    compact = { edge = 1, bg = { .056, .073, .091, .97 } },
    contrast = { edge = 1, bg = { .012, .016, .022, .99 } },
}

local function tone(border, face, dark)
    local a, b, c = hex(border), hex(face), hex(dark)
    return { a[1], a[2], a[3], b[1], b[2], b[3], c[1], c[2], c[3] }
end
local TONES = {
    steel = tone("385161", "202C36", "162028"),
    green = tone("56C896", "1C362A", "13261D"),
    red = tone("E0635C", "3A1C1E", "281314"),
    gold = tone("E5B04A", "362A18", "241C10"),
}
local function brightAccent(c)
    return .30 + c[1] * .70, .30 + c[2] * .70, .30 + c[3] * .70
end
local GLOSS, SHINE = .16, .1
local POINTS = {
    TOPLEFT = true, TOP = true, TOPRIGHT = true, LEFT = true, CENTER = true, RIGHT = true,
    BOTTOMLEFT = true, BOTTOM = true, BOTTOMRIGHT = true,
}
local CENTER = { "CENTER", "CENTER", 0, 0 }

local function tex(parent, layer, sub)
    return parent:CreateTexture(nil, layer or "BACKGROUND", nil, sub)
end

local function anchor(region, parent, x, y, w, h)
    region:ClearAllPoints()
    region:SetPoint("TOPLEFT", parent, "TOPLEFT", x, -y)
    region:SetSize(max(w, 1), max(h, 1))
end

local function fill(region, parent, x, y, w, h, r, g, b, a)
    anchor(region, parent, x, y, w, h)
    region:SetColorTexture(r, g, b, a or 1)
end

local function art(win, parent, layer, file, tile)
    local region = tex(parent, layer)
    if win.media then
        if tile then
            region:SetTexture(win.media .. file, "REPEAT", "REPEAT")
        else
            region:SetTexture(win.media .. file)
        end
    else
        region:SetColorTexture(1, 1, 1, 1)
        region.bzFlat = true
    end
    return region
end

local function glaze(region, alpha)
    if region.bzFlat then
        region:Hide()
        return
    end
    region:SetAlpha(alpha)
    region:Show()
end

local function stamp(region, parent, x, y, w, h, r, g, b, a)
    anchor(region, parent, x, y, w, h)
    region:SetVertexColor(r, g, b, a or 1)
    region:Show()
end

local function slab(region, parent, x, y, w, h, r, g, b, a)
    fill(region, parent, x, y, w, h, r, g, b, a)
    region:Show()
end

local function label(parent, font)
    local text = parent:CreateFontString(nil, "OVERLAY", font or "GameFontHighlight")
    text:SetJustifyH("LEFT")
    text:SetJustifyV("MIDDLE")
    text:SetWordWrap(false)
    return text
end

local function placeText(text, parent, x, y, w, h, wrap)
    text:ClearAllPoints()
    text:SetPoint("TOPLEFT", parent, "TOPLEFT", x, -y)
    text:SetWidth(max(1, w))
    text:SetHeight(max(1, h))
    text:SetWordWrap(wrap == true)
    if wrap and text.SetNonSpaceWrap then text:SetNonSpaceWrap(true) end
end

local function outline(text)
    local look = rawget(_G, "BayzUILook")
    if type(look) == "table" and type(look.Font) == "function" and type(look.Text) == "function" then
        pcall(look.Text, text, "outline")
    end
end

local function clipped(win, parent, layer)
    return { corner = art(win, parent, layer, "cut10-tl"), body = tex(parent, layer), foot = tex(parent, layer) }
end

local function panelFace(piece, parent, x, y, w, h, r, g, b)
    piece.corner:Hide()
    piece.foot:Hide()
    fill(piece.body, parent, x, y, w, h, r, g, b)
    piece.body:Show()
end

local function card(win, parent)
    return {
        rim = clipped(win, parent, "BACKGROUND"), face = clipped(win, parent, "BORDER"),
        shine = art(win, parent, "ARTWORK", "bevel"), stripes = art(win, parent, "ARTWORK", "stripes", true),
    }
end

local function placeCard(c, parent, x, y, w, h, tab, active, accent)
    local ac = accent or ORANGE
    local rr, rg, rb = LINE[1], LINE[2], LINE[3]
    local fr, fg, fb = NAVY[1], NAVY[2], NAVY[3]
    if active then
        rr, rg, rb = ac[1], ac[2], ac[3]
        fr, fg, fb = .10 + ac[1] * .15, .14 + ac[2] * .15, .18 + ac[3] * .15
    end
    panelFace(c.rim, parent, x, y, w, h, rr, rg, rb)
    panelFace(c.face, parent, x + 1, y + 1, w - 2, h - 2, fr, fg, fb)
    c.shine:Hide()
    c.stripes:Hide()
end

local function held(button)
    if not button:IsEnabled() then return end
    button.held = true
    if button.bzControlArt then BayzUILook.ControlState(button, true) end
    button.selected:SetVertexColor(.08, .08, .08)
end

local function released(button)
    if not button.held then return end
    button.held = nil
    if button.bzControlArt then BayzUILook.ControlState(button) end
    button.selected:SetVertexColor(1, 1, 1)
end

local function pressFeedback(button)
    button:SetScript("OnMouseDown", held)
    button:SetScript("OnMouseUp", released)
    button:SetScript("OnHide", released)
end

local function surface(win, parent)
    local button = CreateFrame("Button", nil, parent)
    button:EnableMouse(true)
    local accent = win.accent
    button.selected = tex(button, "ARTWORK")
    button.selected:SetAllPoints(button)
    button.selected:SetColorTexture(accent[1], accent[2], accent[3], .16)
    button.selected:Hide()
    pressFeedback(button)
    button.label = label(button)
    button.label:SetJustifyH("CENTER")
    button.label:SetAllPoints(button)
    button.win = win
    return button
end

local function arcade(button, anchor)
    local look = rawget(_G, "BayzUILook")
    if look and look.ArcadeFace then look.ArcadeFace(button, anchor) end
end

local function frameButton(win, button, w, h, tone)
    button:SetSize(w, h)
    button.label:SetTextColor(WHITE[1], WHITE[2], WHITE[3])
    if tone == "inset" then
        button.selected:SetDrawLayer("ARTWORK", 3)
        return
    end
    local ac = win.accent
    if tone == "tab" or tone == "active" then
        button.plate = button.plate or card(win, button)
        placeCard(button.plate, button, 0, 0, w, h, true, tone == "active", ac)
        button.selected:SetDrawLayer("ARTWORK", 3)
        button.selected:SetColorTexture(ac[1], ac[2], ac[3], .14)
        if tone == "tab" then
            button.label:SetTextColor(SOFT[1], SOFT[2], SOFT[3])
            if button.underline then button.underline:Hide() end
        else
            local tr, tg, tb = brightAccent(ac)
            button.label:SetTextColor(tr, tg, tb)
            button.underline = button.underline or tex(button, "ARTWORK", 2)
            slab(button.underline, button, 1, h - 2, w - 2, 2, ac[1], ac[2], ac[3])
        end
        outline(button.label)
        return
    end
    if not button.rim then
        button.rim, button.face = tex(button), tex(button, "BORDER")
        button.top, button.depth = tex(button, "BORDER"), tex(button, "BORDER")
        button.gloss = art(win, button, "ARTWORK", "bevel")
        button.selected:SetDrawLayer("ARTWORK", 3)
        outline(button.label)
    end
    button.selected:SetColorTexture(ac[1], ac[2], ac[3], .18)
    local rr, rg, rb, fr, fg, fb
    if tone == "green" then
        rr, rg, rb = ac[1] * .88, ac[2] * .88, ac[3] * .88
        fr, fg, fb = .09 + ac[1] * .18, .13 + ac[2] * .18, .16 + ac[3] * .18
    else
        local c = TONES[tone] or TONES.steel
        rr, rg, rb, fr, fg, fb = c[1], c[2], c[3], c[4], c[5], c[6]
    end
    fill(button.rim, button, 0, 0, w, h, rr, rg, rb)
    fill(button.face, button, 1, 1, w - 2, h - 2, fr, fg, fb)
    button.top:Hide()
    button.depth:Hide()
    button.gloss:Hide()
end

local function locate(win, button, parent, x, y, w, h, text, tone)
    button:ClearAllPoints()
    frameButton(win, button, w, h, tone)
    button:SetPoint("TOPLEFT", parent, "TOPLEFT", x, -y)
    if text then button.label:SetText(text) end
end

local function diagonal(win, parent, file, layer, lower)
    local region = art(win, parent, layer, file .. (lower and "-br" or "-tl"))
    local at = lower and 22 / 32 or 0
    region:SetTexCoord(at, at + 10 / 32, at, at + 10 / 32)
    return region
end

local function windowArt(win, frame)
    local a = {}
    a.under = tex(frame, "BACKGROUND")
    a.tail = diagonal(win, frame, "cut10", "BACKGROUND", true)
    a.background, a.leftFill, a.rightFill = tex(frame, "BACKGROUND"), tex(frame, "BACKGROUND"), tex(frame, "BACKGROUND")
    a.titlePanel = art(win, frame, "BORDER", "title")
    a.titleGlow = art(win, frame, "BORDER", "fade")
    a.stripes = art(win, frame, "BORDER", "stripes", true)
    a.topLine = art(win, frame, "ARTWORK", "fade")
    a.bottomWash = tex(frame, "BORDER")
    a.edges, a.outline, a.corners = {}, {}, {}
    for i = 1, 4 do
        a.edges[i] = tex(frame, "ARTWORK")
        a.outline[i] = tex(frame, "ARTWORK")
    end
    for i = 1, 2 do
        a.corners[i] = {
            fill = diagonal(win, frame, "cut10", "BACKGROUND", i == 2),
            inset = diagonal(win, frame, "edge10", "BORDER", i == 2),
            rim = diagonal(win, frame, "edge10", "ARTWORK", i == 2),
        }
    end
    return a
end

local function shape(win, w, h)
    local frame, a = win.frame, win.art
    local look = rawget(_G, "BayzUI_DisplayPreferences")
    local skin = type(look) == "table" and look.skin or "base"
    local theme = THEMES[skin] or THEMES.base
    local high = skin == "contrast"
    local bg = theme.bg
    local r, g, b = win.accent[1], win.accent[2], win.accent[3]
    if abs(frame:GetWidth() - w) > .01 or abs(frame:GetHeight() - h) > .01 then frame:SetSize(w, h) end
    slab(a.under, frame, 0, h, w, 3, 0, 0, 0, .28)
    slab(a.background, frame, 0, 0, w, h, bg[1], bg[2], bg[3], bg[4])
    a.tail:Hide()
    a.leftFill:Hide()
    a.rightFill:Hide()
    for i = 1, 2 do
        local part = a.corners[i]
        part.fill:Hide()
        part.inset:Hide()
        part.rim:Hide()
    end
    for i = 1, 4 do a.outline[i]:Hide() end
    local er = LINE[1] * .22 + r * .78
    local eg = LINE[2] * .22 + g * .78
    local eb = LINE[3] * .22 + b * .78
    slab(a.edges[1], frame, 0, 0, w, 1, er, eg, eb, .95)
    slab(a.edges[2], frame, 0, h - 1, w, 1, er, eg, eb, .92)
    slab(a.edges[3], frame, 0, 1, 1, h - 2, er, eg, eb, .92)
    slab(a.edges[4], frame, w - 1, 1, 1, h - 2, er, eg, eb, .92)
    local panelW, panelH = w - 2, BANNER - 3
    a.titlePanel:SetColorTexture(HEADER_BG[1], HEADER_BG[2], HEADER_BG[3], .98)
    anchor(a.titlePanel, frame, 1, 1, panelW, panelH)
    a.titlePanel:Show()
    a.titleGlow:SetColorTexture(r, g, b, .92)
    anchor(a.titleGlow, frame, 1, 1, 3, panelH)
    a.titleGlow:Show()
    a.stripes:Hide()
    a.topLine:SetColorTexture(r, g, b, .90)
    anchor(a.topLine, frame, 1, BANNER - 2, w - 2, 2)
    a.topLine:Show()
    slab(a.bottomWash, frame, 1, h - FOOT, w - 2, FOOT - 1, 0, 0, 0, high and .48 or .14)
end

local MAKE = {}

local function optionsOf(row)
    local options = row.options
    if type(options) == "function" then options = ask(options) end
    return type(options) == "table" and options or {}
end

local function columnsOf(row)
    local columns = floor(tonumber(row.columns) or 2)
    if columns < 1 then columns = 1 end
    return columns
end

local function unitsOf(row)
    if row.kind == "multi" then return max(1, ceil(#optionsOf(row) / columnsOf(row))) end
    if row.kind == "note" then return max(1, floor(tonumber(row.lines) or 1)) end
    return 1
end

local function columnOf(section, index)
    if section.column == 1 or section.column == 2 then return section.column end
    return (index - 1) % 2 + 1
end

local function hiddenRow(row)
    return type(row.hidden) == "function" and ask(row.hidden, false) and true or false
end

local function measure(tab)
    local fixed, units = { 0, 0 }, { 0, 0 }
    local sections = type(tab.sections) == "table" and tab.sections or {}
    for index, section in ipairs(sections) do
        local c = columnOf(section, index)
        if fixed[c] > 0 then fixed[c] = fixed[c] + SECTION_GAP end
        fixed[c] = fixed[c] + HEAD_H + HEAD_GAP
        for _, row in ipairs(type(section.rows) == "table" and section.rows or {}) do
            if MAKE[row.kind] then units[c] = units[c] + unitsOf(row) end
        end
    end
    return fixed, units
end

local function measureAll(tabs, screenH)
    local sizes, pitch = {}, PITCH_MAX
    for index, tab in ipairs(tabs) do
        local fixed, units = measure(tab)
        sizes[index] = { fixed, units }
        for c = 1, 2 do
            if units[c] > 0 then pitch = min(pitch, floor((REGION - fixed[c]) / units[c])) end
        end
    end
    if pitch < PITCH_EASY then pitch = PITCH_EASY end
    local region = REGION
    for index = 1, #sizes do
        for c = 1, 2 do region = max(region, sizes[index][1][c] + sizes[index][2][c] * pitch) end
    end
    local most = screenH - 20 - HEAD_Y - FOOT
    if region > most and most >= REGION then
        region = most
        for index = 1, #sizes do
            local fixed, units = sizes[index][1], sizes[index][2]
            for c = 1, 2 do
                if units[c] > 0 then pitch = min(pitch, floor((region - fixed[c]) / units[c])) end
            end
        end
        if pitch < PITCH_MIN then pitch = PITCH_MIN end
    end
    return region, pitch
end

local function tabsOf(win)
    return type(win.spec.tabs) == "table" and win.spec.tabs or {}
end

local function tabIndex(win, key)
    for index, tab in ipairs(tabsOf(win)) do
        if tab.key == key then return index end
    end
    return nil
end

local draw, closeList

local function helpOf(win)
    if win.notice ~= nil then return textOf(win, win.notice) end
    local at = win.at
    if at then
        local tip = (at.option and at.option.tip) or (at.row and at.row.tip)
        if tip ~= nil then return textOf(win, tip) end
    end
    local tab = tabsOf(win)[tabIndex(win, win.tab) or 0]
    if tab and tab.help ~= nil then return textOf(win, tab.help) end
    return textOf(win, win.spec.help)
end

local function mark(win, control)
    local was = win.at
    if was == control then return end
    if was and was.selected then was.selected:Hide() end
    win.at = control
    if control and control.selected and control:IsEnabled() then control.selected:Show() end
    if win.note then win.note:SetText(helpOf(win)) end
end

local function entered(self) mark(self.win, self) end
local function left(self)
    released(self)
    local win = self.win
    if win.at == self and not win.padOwn then mark(win, nil) end
end

local function redraw(win)
    if win.frame and win.frame:IsShown() and win.builtBy == LIB_VERSION then draw(win) end
end

local function used(win)
    win.notice = nil
    closeList(win)
end

local function snap(row, value)
    local lo, hi, step = tonumber(row.min) or 0, tonumber(row.max) or 100, tonumber(row.step) or 1
    value = tonumber(value)
    if not value or value ~= value then return nil end
    if step <= 0 then step = 1 end
    if value < lo then value = lo elseif value > hi then value = hi end
    value = lo + floor((value - lo) / step + 0.5) * step
    if value > hi then value = hi end
    return floor(value * 10000 + 0.5) / 10000
end

local function plain(value)
    if value == floor(value) then return format("%d", value) end
    return (format("%.4f", value):gsub("0+$", ""))
end

local function numberOf(row)
    local lo, hi = tonumber(row.min) or 0, tonumber(row.max) or 100
    local value = tonumber(ask(row.get))
    if not value or value ~= value then return lo end
    if value < lo then return lo elseif value > hi then return hi end
    return value
end

local function stepNumber(win, row, direction, big)
    used(win)
    local now = numberOf(row)
    local step = big and tonumber(row.bigStep) or tonumber(row.step) or 1
    local value = snap(row, now + direction * step)
    if value ~= nil and abs(value - now) > 1e-9 then call(row.set, value) end
    redraw(win)
end

local function choiceIndex(row, options)
    local value = ask(row.get)
    for index, option in ipairs(options) do
        if option.value == value then return index end
    end
    return nil
end

local function stepChoice(win, row, direction)
    used(win)
    local options = optionsOf(row)
    local count = #options
    if count > 0 then
        local index = choiceIndex(row, options)
        if index then
            index = (index - 1 + direction) % count + 1
        else
            index = direction > 0 and 1 or count
        end
        call(row.set, options[index].value)
    end
    redraw(win)
end

local function listed(row, options)
    if row.list ~= nil then return row.list and true or false end
    return #(options or optionsOf(row)) > 5
end

local list

local function listFocus(index)
    list.focus = index
    for i, entry in ipairs(list.entries) do
        if i == index and entry:IsShown() then entry.selected:Show() else entry.selected:Hide() end
    end
end

local function listPick(entry)
    local win, row, option = list.win, list.row, entry.option
    if not (win and row and option) then return end
    list.frame:Hide()
    win.notice = nil
    call(row.set, option.value)
    redraw(win)
end

local function listDraw()
    local win, row = list.win, list.row
    local options = optionsOf(row)
    local shown = min(#options, LIST_MOST)
    local first = max(0, min(list.first or 0, #options - shown))
    list.first = first
    local current = choiceIndex(row, options)
    local frame = list.frame
    frame:SetSize(LIST_WIDTH, shown * LIST_ROW + 8)
    fill(list.rim, frame, 0, 0, LIST_WIDTH, shown * LIST_ROW + 8, LINE[1], LINE[2], LINE[3])
    fill(list.face, frame, 1, 1, LIST_WIDTH - 2, shown * LIST_ROW + 6, NAVY[1], NAVY[2], NAVY[3])
    for i = 1, shown do
        local entry = list.entries[i]
        if not entry then
            entry = CreateFrame("Button", nil, frame)
            entry:EnableMouse(true)
            entry.wash = tex(entry, "BACKGROUND")
            entry.wash:SetAllPoints(entry)
            entry.selected = tex(entry, "ARTWORK")
            entry.selected:SetAllPoints(entry)
            entry.selected:Hide()
            pressFeedback(entry)
            entry.tick = tex(entry, "OVERLAY")
            entry.tick:SetTexture("Interface\\Buttons\\UI-CheckBox-Check")
            entry.tick:SetSize(18, 18)
            entry.tick:SetPoint("LEFT", entry, "LEFT", 4, 0)
            entry.label = label(entry, "GameFontHighlightSmall")
            entry.label:SetPoint("LEFT", entry, "LEFT", 26, 0)
            entry.label:SetPoint("RIGHT", entry, "RIGHT", -6, 0)
            entry:SetScript("OnClick", listPick)
            entry:SetScript("OnEnter", function(self) listFocus(self.index) end)
            entry:SetScript("OnLeave", function(self)
                released(self)
                if list.focus == self.index then listFocus(nil) end
            end)
            entry.index = i
            list.entries[i] = entry
        end
        local option = options[first + i]
        entry.option = option
        entry:SetSize(LIST_WIDTH - 8, LIST_ROW)
        entry:ClearAllPoints()
        entry:SetPoint("TOPLEFT", frame, "TOPLEFT", 4, -(4 + (i - 1) * LIST_ROW))
        entry.label:SetText(textOf(win, option.text))
        local accent = win.accent
        entry.selected:SetColorTexture(accent[1], accent[2], accent[3], .16)
        if first + i == current then
            entry.wash:SetColorTexture(accent[1], accent[2], accent[3], .12)
        else
            entry.wash:SetColorTexture(NIGHT[1], NIGHT[2], NIGHT[3], i % 2 == 0 and .58 or .26)
        end
        if first + i == current then
            local ar, ag, ab = brightAccent(accent)
            entry.label:SetTextColor(ar, ag, ab)
        else
            entry.label:SetTextColor(WHITE[1], WHITE[2], WHITE[3])
        end
        if first + i == current then entry.tick:Show() else entry.tick:Hide() end
        entry:Show()
    end
    for i = shown + 1, #list.entries do list.entries[i]:Hide() end
    local clipped = #options > shown and shown > 0
    if clipped then
        local track = shown * LIST_ROW
        local length = max(14, floor(track * shown / #options))
        local top = floor((track - length) * first / (#options - shown))
        local c = win.accent
        fill(list.track, frame, LIST_WIDTH - 7, 4, 5, track, DEEP[1], DEEP[2], DEEP[3], .92)
        fill(list.thumb, frame, LIST_WIDTH - 6, 4 + top, 3, length, c[1], c[2], c[3], .95)
    end
    list.track:SetShown(clipped)
    list.thumb:SetShown(clipped)
    listFocus(list.focus and min(list.focus, shown) or nil)
end

local function listOutside()
    local frame, owner = list.frame, list.owner
    if not frame:IsShown() then return end
    if frame:IsMouseOver() or (owner and owner:IsMouseOver()) then return end
    frame:Hide()
end

local function listJumpToCursor()
    if not (list and list.win and list.row and list.track:IsShown()) then return end
    local options = optionsOf(list.row)
    local shown = min(#options, LIST_MOST)
    local maxFirst = max(0, #options - shown)
    if maxFirst <= 0 then return end
    local getCursor = rawget(_G, "GetCursorPosition")
    local top = list.track:GetTop()
    local height = list.track:GetHeight()
    local scale = list.track:GetEffectiveScale() or 1
    if type(getCursor) ~= "function" or not (top and height and height > 1) then return end
    local _, cy = getCursor()
    if not cy then return end
    local ratio = (top - (cy / scale)) / height
    if ratio < 0 then ratio = 0 elseif ratio > 1 then ratio = 1 end
    local nextFirst = floor(ratio * maxFirst + 0.5)
    if nextFirst ~= list.first then
        list.first = nextFirst
        listDraw()
    end
end

local function listBuild()
    list = { entries = {} }
    local frame = CreateFrame("Frame", nil, UIParent)
    frame:Hide()
    frame:SetFrameStrata("FULLSCREEN_DIALOG")
    frame:SetClampedToScreen(true)
    frame:EnableMouse(true)
    frame:EnableMouseWheel(true)
    list.frame = frame
    list.rim, list.face = tex(frame, "BACKGROUND"), tex(frame, "BORDER")
    list.track = CreateFrame("Frame", nil, frame)
    list.trackBg = tex(list.track, "ARTWORK")
    list.trackBg:SetAllPoints(list.track)
    function list.track:SetColorTexture(r, g, b, a) list.trackBg:SetColorTexture(r, g, b, a) end
    list.track:EnableMouse(true)
    list.track:SetScript("OnMouseDown", function(self)
        listJumpToCursor()
        self:SetScript("OnUpdate", listJumpToCursor)
    end)
    list.track:SetScript("OnMouseUp", function(self) self:SetScript("OnUpdate", nil) end)
    list.track:SetScript("OnHide", function(self) self:SetScript("OnUpdate", nil) end)
    list.thumb = tex(list.track, "OVERLAY")
    local look = rawget(_G, "BayzUILook")
    if look and look.WindowRim then look.WindowRim(frame) end
    frame:SetScript("OnMouseWheel", function(_, delta)
        list.first = (list.first or 0) + (delta > 0 and -1 or 1)
        listDraw()
    end)
    frame:SetScript("OnEvent", listOutside)
    frame:SetScript("OnShow", function(self) pcall(self.RegisterEvent, self, "GLOBAL_MOUSE_DOWN") end)
    frame:SetScript("OnHide", function(self)
        self:UnregisterAllEvents()
        local win = list.win
        list.win, list.row, list.owner, list.focus = nil, nil, nil, nil
        if win then win.listOpen = nil end
    end)
end

closeList = function(win)
    if list and list.frame:IsShown() and (win == nil or list.win == win) then list.frame:Hide() end
end

local function openList(win, control)
    if list and list.frame:IsShown() and list.owner == control then
        list.frame:Hide()
        return false
    end
    closeList()
    win.notice = nil
    local row = control.row
    local options = optionsOf(row)
    if #options == 0 then return false end
    if not list then listBuild() end
    local frame = list.frame
    list.win, list.row, list.owner = win, row, control
    list.first = max(0, (choiceIndex(row, options) or 1) - LIST_MOST)
    list.focus = nil
    listDraw()

    local scale = (control:GetEffectiveScale() or 1) / (UIParent:GetEffectiveScale() or 1)
    local bottom = control:GetBottom()
    local up = bottom ~= nil and bottom * scale - frame:GetHeight() - 2 < 0
    frame:ClearAllPoints()
    if up then
        frame:SetPoint("BOTTOMRIGHT", control, "TOPRIGHT", -8, 2)
    else
        frame:SetPoint("TOPRIGHT", control, "BOTTOMRIGHT", -8, -2)
    end
    win.listOpen = true

    local pad = padLibrary()
    if pad and not list.padDone then
        list.padDone = pcall(pad.RegisterWindow, frame, { modal = true, close = function() frame:Hide() end })
    end
    frame:Show()
    frame:Raise()
    return true
end

local function smallButton(win, parent, text, tone)
    local button = surface(win, parent)
    frameButton(win, button, 26, 26, tone)
    button.label:SetText(text)
    local look = rawget(_G, "BayzUILook")
    if look and look.ControlIcon then
        local key = text == "X" and "close" or text == "+" and "add" or text == "-" and "minus"
        if key then look.ControlIcon(button, key, 16, button.label, true) end
    end
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    button:SetScript("OnEnter", function(self) self.selected:Show() end)
    button:SetScript("OnLeave", function(self) released(self); self.selected:Hide() end)
    return button
end

local function checkbox(win, button, y, on)
    if not button.tick then

        button.track, button.trackFace = tex(button, "BORDER"), tex(button, "BORDER", 1)
        button.checkFace, button.checkTop = tex(button, "ARTWORK"), tex(button, "ARTWORK", 1)
        button.tick = tex(button, "OVERLAY")
        local look = rawget(_G, "BayzUILook")
        button.customTick = look and look.ControlTexture and look.ControlTexture("check")
        button.tick:SetTexture(button.customTick or "Interface\\Buttons\\UI-CheckBox-Check")
        if not button.customTick then button.tick:SetVertexColor(INK[1], INK[2], INK[3]) end
    end
    local ac = win.accent
    local br = on and ac[1] or LINE[1]
    local bg = on and ac[2] or LINE[2]
    local bb = on and ac[3] or LINE[3]
    fill(button.track, button, 9, y + 1, 19, 19, br, bg, bb)
    fill(button.trackFace, button, 10, y + 2, 17, 17, DEEP[1], DEEP[2], DEEP[3])
    button.checkTop:Hide()
    if on then
        fill(button.checkFace, button, 10, y + 2, 17, 17, ac[1] * .80, ac[2] * .80, ac[3] * .80)
        if button.customTick then anchor(button.tick, button, 10, y + 2, 17, 17)
        else anchor(button.tick, button, 6, y - 2, 25, 25) end
        button.checkFace:Show()
        button.tick:Show()
    else
        button.checkFace:Hide()
        button.tick:Hide()
    end
end

local function valueBox(button, w, h, narrow, showArrow)
    if not button.boxRim then
        button.boxRim, button.boxTrim, button.boxFace = tex(button), tex(button, "BORDER"), tex(button, "ARTWORK")
    end
    local width = narrow and 50 or 124
    local x = w - width - (narrow and 38 or 8)
    local height = min(h, 25)
    local y = floor((h - height) / 2)
    fill(button.boxRim, button, x, y, width, height, LINE[1], LINE[2], LINE[3])
    button.boxTrim:Hide()
    fill(button.boxFace, button, x + 1, y + 1, width - 2, height - 2, DEEP[1], DEEP[2], DEEP[3])
    if showArrow then

        button.arrow = button.arrow or {}
        for i = 1, 4 do
            local t = button.arrow[i] or tex(button, "ARTWORK", 1)
            button.arrow[i] = t
            slab(t, button, x - 12 + i, floor(h / 2) - 3 + i, 9 - i * 2, 1, .74, .86, .96)
        end
    elseif button.arrow then
        for _, t in ipairs(button.arrow) do t:Hide() end
    end
    placeText(button.value, button, x + 4, 0, width - 8, h, false)
    return x
end

local function usable(spec)
    local enabled = spec.enabled
    if type(enabled) == "function" then return ask(enabled, true) and true or false end
    return enabled ~= false
end

local function setUsable(button, on, inherit)
    if on then button:Enable() else button:Disable() end
    if button.bzControlArt then BayzUILook.ControlState(button, button.held) end
    button:SetAlpha((on or inherit) and 1 or .60)
    if not on then released(button); button.selected:Hide() end
end

local function valueText(button)
    if not button.value then
        button.value = label(button)
        button.value:SetJustifyH("CENTER")
        button.label:SetJustifyH("LEFT")
    end
    return button.value
end

local PAINT = {}

function PAINT.toggle(win, button, row, w, h)
    local on = ask(row.get) and true or false
    button.on = on
    frameButton(win, button, w, h, "inset")
    valueText(button)
    checkbox(win, button, floor((h - 21) / 2), on)
    placeText(button.label, button, 37, 0, w - 82, h, true)
    placeText(button.value, button, w - 43, 0, 36, h, false)
    button.value:SetText(on and word(win, "on") or word(win, "off"))
    if on then
        local ar, ag, ab = brightAccent(win.accent)
        button.value:SetTextColor(ar, ag, ab)
    else
        button.value:SetTextColor(SOFT[1], SOFT[2], SOFT[3])
    end
end

function PAINT.choice(win, button, row, w, h)
    frameButton(win, button, w, h, "inset")
    valueText(button)
    local options = optionsOf(row)
    local drop = listed(row, options)
    local x = valueBox(button, w, h, false, drop)
    placeText(button.label, button, 11, 0, x - (drop and 26 or 16), h, true)
    local option = options[choiceIndex(row, options) or 0]
    button.option = nil
    button.value:SetText(option and textOf(win, option.text) or "")
    local ar, ag, ab = brightAccent(win.accent)
    button.value:SetTextColor(ar, ag, ab)
end

function PAINT.number(win, button, row, w, h)
    frameButton(win, button, w, h, "inset")
    valueText(button)
    local x = valueBox(button, w, h, true)
    placeText(button.label, button, 11, 0, x - 48, h, true)
    button.minus:ClearAllPoints()
    button.minus:SetPoint("RIGHT", button, "RIGHT", -92, 0)
    button.plus:ClearAllPoints()
    button.plus:SetPoint("RIGHT", button, "RIGHT", -8, 0)
    local value = numberOf(row)
    local text = ask(row.format, nil, value)
    button.value:SetText(type(text) == "string" and text or plain(value))
    local ar, ag, ab = brightAccent(win.accent)
    button.value:SetTextColor(ar, ag, ab)
end

local actionIcons = { prev = "left", next = "right", back = "back", config = "settings",
    delete = "delete", reset = "reset", resetPos = "reset", resetPosition = "reset",
    settings = "settings", copy = "copy", save = "save", refresh = "refresh", search = "search" }
function PAINT.action(win, button, row, w, h)
    frameButton(win, button, w, h, "inset")
    valueText(button)
    if not button.plateRim then
        button.plateRim, button.plateFace = tex(button), tex(button, "BORDER")
        button.plateTop, button.plateDepth = tex(button, "BORDER"), tex(button, "BORDER")
        button.plateGloss = art(win, button, "ARTWORK", "bevel")
        outline(button.value)
    end
    local caption = row.button
    local width = caption ~= nil and 124 or w - 16
    local x, height = w - width - 8, min(h, 26)
    local y = floor((h - height) / 2)
    local ac = win.accent
    local rr, rg, rb, fr, fg, fb
    if row.tone == "green" then
        rr, rg, rb = ac[1] * .88, ac[2] * .88, ac[3] * .88
        fr, fg, fb = .09 + ac[1] * .18, .13 + ac[2] * .18, .16 + ac[3] * .18
    else
        local c = TONES[row.tone] or TONES.steel
        rr, rg, rb, fr, fg, fb = c[1], c[2], c[3], c[4], c[5], c[6]
    end
    fill(button.plateRim, button, x, y, width, height, rr, rg, rb)
    fill(button.plateFace, button, x + 1, y + 1, width - 2, height - 2, fr, fg, fb)
    button.plateTop:Hide()
    button.plateDepth:Hide()
    button.plateGloss:Hide()
    placeText(button.label, button, 11, 0, max(1, x - 16), h, true)
    placeText(button.value, button, x + 4, 0, width - 8, h, false)
    button.value:SetText(textOf(win, caption ~= nil and caption or row.text))
    if row.tone == "gold" then
        button.value:SetTextColor(.98, .88, .62)
    else
        button.value:SetTextColor(.94, .96, .98)
    end
    button.wide = caption == nil
    local action = row.icon or actionIcons[row.key]
    local look = rawget(_G, "BayzUILook")
    if action and look and look.ControlIcon then
        button.bzControlSpace = width - 8
        look.ControlIcon(button, action, 16, button.value)
    end
end

function PAINT.chip(win, button, row, w, h)
    local option = button.option
    local on = ask(row.get, false, option.value) and true or false
    button.on = on
    frameButton(win, button, w, h, "inset")
    button.label:SetJustifyH("LEFT")
    checkbox(win, button, floor((h - 21) / 2), on)
    placeText(button.label, button, 37, 0, w - 41, h, false)
    button.label:SetText(textOf(win, option.text))
    local color = option.color
    if type(color) == "function" then color = ask(color) end
    if type(color) == "table" and tonumber(color[1]) and tonumber(color[2]) and tonumber(color[3]) then
        button.label:SetTextColor(color[1], color[2], color[3])
    end
end

local function control(win, parent, row)
    local button = surface(win, parent)
    button.row = row

    button.base = tex(button, "BACKGROUND", -8)
    button.base:SetAllPoints(button)
    button.base:SetColorTexture(NAVY[1], NAVY[2], NAVY[3], .50)
    outline(button.label)
    button:SetMotionScriptsWhileDisabled(true)
    button:SetScript("OnEnter", entered)
    button:SetScript("OnLeave", left)
    return button
end

local function wheel(button, fn)
    button:EnableMouseWheel(true)
    button:SetScript("OnMouseWheel", function(_, delta) fn(delta > 0 and 1 or -1) end)
end

function MAKE.toggle(win, parent, row)
    local button = control(win, parent, row)
    button.press = function()
        used(win)
        call(row.set, not (ask(row.get) and true or false))
        redraw(win)
    end
    button:SetScript("OnClick", button.press)
    return button
end

function MAKE.choice(win, parent, row)
    local button = control(win, parent, row)
    button.adjust = function(direction) stepChoice(win, row, direction) end
    button.press = function(mouseButton)
        if mouseButton == "RightButton" then
            stepChoice(win, row, -1)
        elseif listed(row) then
            openList(win, button)
        else
            stepChoice(win, row, 1)
        end
    end
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    button:SetScript("OnClick", function(_, mouseButton) button.press(mouseButton) end)
    wheel(button, button.adjust)
    return button
end

function MAKE.number(win, parent, row)
    local button = control(win, parent, row)
    button.adjust = function(direction) stepNumber(win, row, direction, false) end
    button.press = function(mouseButton) stepNumber(win, row, mouseButton == "RightButton" and -1 or 1, false) end
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    button:SetScript("OnClick", function(_, mouseButton) button.press(mouseButton) end)
    wheel(button, button.adjust)
    local function small(text, direction)
        local part = smallButton(win, button, text, "steel")
        part:SetScript("OnClick", function(_, mouseButton)
            local shift = rawget(_G, "IsShiftKeyDown")
            local big = mouseButton == "RightButton" or (type(shift) == "function" and shift() and true or false)
            stepNumber(win, row, direction, big)
        end)
        return part
    end
    button.minus, button.plus = small("-", -1), small("+", 1)
    return button
end

function MAKE.action(win, parent, row)
    local button = control(win, parent, row)
    button.press = function()
        used(win)
        if type(row.run) == "function" then
            call(row.run, win.handle)
        elseif row.key == "donate" or row.donate then
            lib.OpenDonate({
                icon = win.spec.icon,
                accent = win.accent,
                text = win.spec.text,
                url = row.url,
            })
        end
        redraw(win)
    end
    button:SetScript("OnClick", button.press)
    return button
end

MAKE.donate = function(win, parent, row)
    row.tone = row.tone or "gold"
    row.key = row.key or "donate"
    row.text = row.text or { "후원", "Support" }
    row.tip = row.tip or { "후원 링크 복사 창을 엽니다. (Ctrl+C로 복사)", "Opens the support link popup. (Ctrl+C to copy)" }
    return MAKE.action(win, parent, row)
end
PAINT.donate = PAINT.action

function PAINT.edit(win, button, row, w, h)
    frameButton(win, button, w, h, "inset")
    local boxW = min(max(96, tonumber(row.width) or 176), max(96, w - 96))
    local boxH = min(h, 25)
    local x = w - boxW - 8
    local y = floor((h - boxH) / 2)
    local focused = button.edit:HasFocus()
    local ac = win.accent
    if focused then
        fill(button.boxRim, button, x, y, boxW, boxH, ac[1], ac[2], ac[3])
    else
        fill(button.boxRim, button, x, y, boxW, boxH, LINE[1], LINE[2], LINE[3])
    end
    fill(button.boxFace, button, x + 1, y + 1, boxW - 2, boxH - 2, DEEP[1], DEEP[2], DEEP[3])
    anchor(button.edit, button, x + 6, y + 1, boxW - 12, boxH - 2)
    placeText(button.label, button, 11, 0, max(1, x - 16), h, true)
    if not focused then
        local currentVal = ask(row.get)
        button.edit:SetText(currentVal ~= nil and tostring(currentVal) or "")
    end
    if row.placeholder ~= nil then
        button.placeholder:SetText(textOf(win, row.placeholder))
        button.placeholder:SetShown((button.edit:GetText() or "") == "" and not focused)
    else
        button.placeholder:Hide()
    end
end

function MAKE.edit(win, parent, row)
    local button = control(win, parent, row)
    button.boxRim = tex(button)
    button.boxFace = tex(button, "BORDER")
    local edit = CreateFrame("EditBox", nil, button)
    edit:SetFontObject(rawget(_G, "ChatFontNormal") or "GameFontHighlightSmall")
    edit:SetAutoFocus(false)
    edit:SetTextColor(1, 1, 1)
    if tonumber(row.maxLetters) and edit.SetMaxLetters then
        edit:SetMaxLetters(tonumber(row.maxLetters))
    end
    local ph = label(edit, "GameFontDisableSmall")
    ph:SetPoint("LEFT", edit, "LEFT", 0, 0)
    ph:SetPoint("RIGHT", edit, "RIGHT", 0, 0)
    ph:SetTextColor(SOFT[1] * .72, SOFT[2] * .72, SOFT[3] * .72)
    button.edit = edit
    button.placeholder = ph
    local function commitText()
        local val = edit:GetText() or ""
        local old = ask(row.get)
        if tostring(old or "") ~= val then
            call(row.set, val)
        end
    end
    edit:SetScript("OnEnter", function() entered(button) end)
    edit:SetScript("OnLeave", function() left(button) end)
    edit:SetScript("OnEditFocusGained", function()
        used(win)
        mark(win, button)
        local ac = win.accent
        button.boxRim:SetColorTexture(ac[1], ac[2], ac[3], 1)
        ph:Hide()
    end)
    edit:SetScript("OnEditFocusLost", function()
        commitText()
        redraw(win)
    end)
    edit:SetScript("OnEnterPressed", function(self)
        commitText()
        self:ClearFocus()
        redraw(win)
    end)
    edit:SetScript("OnEscapePressed", function(self)
        local old = ask(row.get)
        self:SetText(old ~= nil and tostring(old) or "")
        self:ClearFocus()
        redraw(win)
    end)
    edit:SetScript("OnTextChanged", function(self)
        if row.placeholder ~= nil then
            ph:SetShown((self:GetText() or "") == "" and not self:HasFocus())
        end
    end)
    button.press = function()
        if edit:IsEnabled() then edit:SetFocus() end
    end
    button:SetScript("OnClick", button.press)
    return button
end

function MAKE.multi(win, parent, row)
    local holder = CreateFrame("Frame", nil, parent)
    holder.row, holder.chips = row, {}
    return holder
end

local function chipOf(win, holder, index, option)
    local chip = holder.chips[index]
    if not chip then
        local row = holder.row
        chip = control(win, holder, row)
        chip.press = function()
            local now = chip.option
            if not now then return end
            used(win)
            call(row.set, now.value, not (ask(row.get, false, now.value) and true or false))
            redraw(win)
        end
        chip:SetScript("OnClick", chip.press)
        holder.chips[index] = chip
    end
    chip.option = option
    return chip
end

function MAKE.note(win, parent, row)
    local text = label(parent, "GameFontHighlightSmall")
    text:SetTextColor(SOFT[1], SOFT[2], SOFT[3])
    text.row, text.isNote = row, true
    return text
end

local function pageOf(win, index)
    local page = win.pages[index]
    if page then return page end
    local tab = tabsOf(win)[index]
    local frame = CreateFrame("Frame", nil, win.frame)
    frame:SetAllPoints(win.frame)
    frame:Hide()
    page = { frame = frame, sections = {}, byKey = {} }
    for at, section in ipairs(type(tab.sections) == "table" and tab.sections or {}) do
        local entry = { spec = section, column = columnOf(section, at), rows = {} }

        entry.ground = tex(frame, "BACKGROUND")
        entry.ribbon, entry.ribbonLine = tex(frame, "ARTWORK"), tex(frame, "ARTWORK", 1)
        entry.ribbonMark = tex(frame, "ARTWORK", 2)
        entry.ribbonGlow = art(win, frame, "ARTWORK", "fade")
        entry.title = label(frame, "GameFontNormal")
        entry.title:SetTextColor(WHITE[1], WHITE[2], WHITE[3])
        outline(entry.title)
        for _, row in ipairs(type(section.rows) == "table" and section.rows or {}) do
            local make = MAKE[row.kind]
            if make then
                local part = make(win, frame, row)
                entry.rows[#entry.rows + 1] = { spec = row, part = part }
                if row.key ~= nil then page.byKey[row.key] = part end
            end
        end
        page.sections[at] = entry
    end
    win.pages[index] = page
    return page
end

local function fitScale(win, w, h)
    local frame = win.frame
    if win.padDone then return end
    local screenW, screenH = UIParent:GetWidth() or 0, UIParent:GetHeight() or 0
    if screenW <= 20 or screenH <= 20 then return end
    local scale = min(1, (screenW - 20) / w, (screenH - 20) / h)
    if scale > 0 and abs((frame:GetScale() or 1) - scale) > .001 then frame:SetScale(scale) end
end

local function drawRow(win, page, entry, x, y, width, height, pitch, stops)
    local row, part = entry.spec, entry.part
    local kind = row.kind
    if kind == "note" then
        placeText(part, page.frame, x + 11, y, width - 19, unitsOf(row) * pitch - 4, true)
        part:SetJustifyV("MIDDLE")
        part:SetText(textOf(win, row.text))
        part:Show()
        return
    end
    local top = y + floor((pitch - height) / 2)
    if kind == "multi" then
        local options, columns = optionsOf(row), columnsOf(row)
        local chipWidth = floor((width - (columns - 1) * 6) / columns)
        part:ClearAllPoints()
        part:SetPoint("TOPLEFT", page.frame, "TOPLEFT", x, -y)
        part:SetSize(width, unitsOf(row) * pitch)
        local on = usable(row)
        for index, option in ipairs(options) do
            local chip = chipOf(win, part, index, option)
            local line, place = floor((index - 1) / columns), (index - 1) % columns
            chip:ClearAllPoints()
            chip:SetPoint("TOPLEFT", part, "TOPLEFT", place * (chipWidth + 6), -(line * pitch + (top - y)))
            PAINT.chip(win, chip, row, chipWidth, height)
            local can = on and usable(option)
            setUsable(chip, can)
            chip:Show()
            if can then stops[#stops + 1] = chip end
        end
        for index = #options + 1, #part.chips do
            part.chips[index]:Hide()
            part.chips[index].option = nil
        end
        part:Show()
        return
    end
    part:ClearAllPoints()
    part:SetPoint("TOPLEFT", page.frame, "TOPLEFT", x, -top)
    PAINT[kind](win, part, row, width, height)
    part.label:SetText(part.wide and "" or textOf(win, row.text))
    local can = usable(row)
    setUsable(part, can)
    if part.minus then
        setUsable(part.minus, can, true)
        setUsable(part.plus, can, true)
    end
    if part.edit then
        if can then
            if part.edit.Enable then part.edit:Enable() end
            part.edit:EnableMouse(true)
        else
            if part.edit:HasFocus() then part.edit:ClearFocus() end
            if part.edit.Disable then part.edit:Disable() end
            part.edit:EnableMouse(false)
        end
    end
    part:Show()
    if can then stops[#stops + 1] = part end
end

draw = function(win)
    local frame, spec = win.frame, win.spec
    local tabs = tabsOf(win)
    local current = tabIndex(win, win.tab) or 1
    if tabs[current] then win.tab = tabs[current].key end
    local screenW, screenH = UIParent:GetWidth() or 1024, UIParent:GetHeight() or 768
    local w = min(WIDTH, max(320, screenW - 20))

    local region, pitch = measureAll(tabs, screenH)
    local h = HEAD_Y + region + FOOT
    shape(win, w, h)
    fitScale(win, w, h)

    win.header:SetHeight(BANNER)
    win.titleText:SetWidth(max(1, w - 124))
    win.titleText:SetText(textOf(win, spec.title))
    placeText(win.subtitle, frame, 65, 35, w - 124, 17, false)
    win.subtitle:SetText(spec.subtitle ~= nil and textOf(win, spec.subtitle) or word(win, "hint"))

    local count = max(1, #tabs)
    local span = (w - 28) / count
    for index, tab in ipairs(tabs) do
        local button = win.tabButtons[index]
        locate(win, button, frame, 18 + (index - 1) * span, TAB_Y, span - 8, TAB_H, textOf(win, tab.text),
            index == current and "active" or "tab")
        if win.at == button then button.selected:Show() else button.selected:Hide() end
    end

    for index, page in pairs(win.pages) do
        if index ~= current then page.frame:Hide() end
    end
    local stops = {}
    if tabs[current] then
        local page = pageOf(win, current)
        local height = min(ROW_MAX, pitch - 2)
        local column = (w - 60) / 2
        local y = { HEAD_Y, HEAD_Y }
        for c = 1, 2 do
            for _, entry in ipairs(page.sections) do
                if entry.column == c then
                    local x = c == 1 and 18 or w / 2 + 12
                    if y[c] > HEAD_Y then y[c] = y[c] + SECTION_GAP end
                    local sectionTop = y[c]
                    fill(entry.ribbon, page.frame, x, y[c], column, HEAD_H, SLATE[1], SLATE[2], SLATE[3])
                    fill(entry.ribbonLine, page.frame, x, y[c] + HEAD_H - 1, column, 1, LINE[1], LINE[2], LINE[3])
                    local mark = win.accent
                    entry.ribbonGlow:Hide()
                    fill(entry.ribbonMark, page.frame, x, y[c], 3, HEAD_H - 1, mark[1], mark[2], mark[3])
                    placeText(entry.title, page.frame, x + 12, y[c], column - 22, HEAD_H - 1, false)
                    entry.title:SetText(textOf(win, entry.spec.text))
                    y[c] = y[c] + HEAD_H + HEAD_GAP
                    for _, rowEntry in ipairs(entry.rows) do
                        local row, part = rowEntry.spec, rowEntry.part
                        if hiddenRow(row) then
                            part:Hide()
                        else
                            drawRow(win, page, rowEntry, x, y[c], column, height, pitch, stops)
                            y[c] = y[c] + unitsOf(row) * pitch
                        end
                    end
                    fill(entry.ground, page.frame, x, sectionTop, column, y[c] - sectionTop,
                        .055, .075, .098, .38)
                end
            end
        end
        page.frame:Show()
    end
    fill(win.divider, frame, w / 2, HEAD_Y, 1, h - HEAD_Y - FOOT, LINE[1], LINE[2], LINE[3], .6)

    locate(win, win.closeButton, frame, w - 140, h - 68, 122, 30, word(win, "close"), "green")
    local look = rawget(_G, "BayzUILook")
    if look and look.ControlIcon then look.ControlIcon(win.closeButton, "close", 16, win.closeButton.label) end
    stops[#stops + 1] = win.closeButton
    placeCard(win.help, frame, 18, h - 68, w - 175, 54)
    placeText(win.note, frame, 32, h - 62, w - 205, 42, true)
    win.note:SetText(helpOf(win))

    win.stops = stops
    local at = win.at
    if at and not at.tabKey then
        local still = false
        for i = 1, #stops do
            if stops[i] == at then still = true end
        end
        if not still then mark(win, nil) end
    end
    if list and list.frame:IsShown() and list.win == win then listDraw() end
end

local function focusIndex(win)
    for i = 1, #win.stops do
        if win.stops[i] == win.at then return i end
    end
    return nil
end

local function setFocus(win, index)
    local count = #win.stops
    if count == 0 then return end
    mark(win, win.stops[(index - 1) % count + 1])
end

local selectTab

local function onPad(frame, key)
    local win = frame.bzSettings
    if not (win and win.padOwn) or inCombat() or not frame:IsShown() then return end
    if list and list.frame:IsShown() and list.win == win then
        local shown = 0
        for _, entry in ipairs(list.entries) do
            if entry:IsShown() then shown = shown + 1 end
        end
        local at = list.focus or 0
        if shown == 0 then
            list.frame:Hide()
        elseif key == "PADDUP" or key == "PADDLEFT" then
            listFocus(at <= 1 and shown or at - 1)
        elseif key == "PADDDOWN" or key == "PADDRIGHT" then
            listFocus(at % shown + 1)
        elseif key == "PAD1" and list.entries[at] then
            listPick(list.entries[at])
        elseif key == "PAD2" or key == "PADBACK" or key == "PADSOCIAL" then
            list.frame:Hide()
        end
        return
    end
    if key == "PADLSHOULDER" or key == "PADRSHOULDER" then
        local tabs = tabsOf(win)
        local index = (tabIndex(win, win.tab) or 1) + (key == "PADLSHOULDER" and -1 or 1)
        local tab = tabs[(index - 1) % max(1, #tabs) + 1]
        if tab then
            selectTab(win, tab.key)
            setFocus(win, 1)
        end
        return
    end
    local index = focusIndex(win)
    local at = index and win.stops[index] or nil
    if at and at.adjust and (key == "PADDLEFT" or key == "PADDRIGHT") then
        at.adjust(key == "PADDLEFT" and -1 or 1)
    elseif key == "PAD2" or key == "PADBACK" or key == "PADSOCIAL" then
        frame:Hide()
    elseif key == "PADDUP" or key == "PADDLEFT" then
        setFocus(win, (index or 1) - 1)
    elseif key == "PADDDOWN" or key == "PADDRIGHT" then
        setFocus(win, index and index + 1 or 1)
    elseif (key == "PAD1" or key == "PAD3") and at and at.press then
        at.press(key == "PAD3" and "RightButton" or "LeftButton")
    end
end

local function padSync(win)
    local frame = win.frame
    if not frame or win.padDone then return end
    local enable = frame.EnableGamePadButton
    if type(enable) ~= "function" then return end
    if inCombat() then return end
    local active = frame:IsShown() and padOn()
    if active == (win.padOwn or false) then return end
    win.padOwn = active or nil
    pcall(enable, frame, active)
    if active then
        if not focusIndex(win) then setFocus(win, 1) end
    else
        mark(win, nil)
    end
end

local PAD_EVENTS = { "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "GAME_PAD_ACTIVE_CHANGED", "GAME_PAD_CONNECTED",
    "GAME_PAD_DISCONNECTED" }

local function validPlace(place)
    return type(place) == "table" and POINTS[place[1]] == true and POINTS[place[2]] == true
        and type(place[3]) == "number" and type(place[4]) == "number"
end

local function fit(frame)
    local left, bottom, width, height = frame:GetRect()
    local screenW, screenH = UIParent:GetWidth(), UIParent:GetHeight()
    if not (left and bottom and width and height and screenW and screenH) then return false end
    local scale = frame:GetScale()
    if not scale or scale <= 0 then scale = 1 end
    local l, b, w, h = left * scale, bottom * scale, width * scale, height * scale
    local dx, dy = 0, 0
    if l < 0 or w >= screenW then dx = -l elseif l + w > screenW then dx = screenW - (l + w) end
    if b + h > screenH or h >= screenH then dy = screenH - (b + h) elseif b < 0 then dy = -b end
    if dx == 0 and dy == 0 then return false end
    frame:ClearAllPoints()
    frame:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", (l + dx) / scale, (b + dy) / scale)
    return true
end

local function place(win)
    local frame = win.frame
    local saved = ask(win.spec.place)
    local at = validPlace(saved) and saved or CENTER
    frame:ClearAllPoints()
    frame:SetPoint(at[1], UIParent, at[2], at[3], at[4])
    fit(frame)
end

local function stopMoving(win)
    if not win.moving then return end
    win.moving = nil
    local frame = win.frame
    frame:StopMovingOrSizing()
    frame:SetUserPlaced(false)
    local onMove = win.spec.onMove
    if type(onMove) ~= "function" then return end
    local point, rel, relPoint, x, y = frame:GetPoint(1)
    if POINTS[point] and (rel == nil or rel == UIParent) and type(x) == "number" and type(y) == "number" then
        call(function() onMove(point, POINTS[relPoint] and relPoint or point, x, y) end)
        return
    end
    local left, top = frame:GetLeft(), frame:GetTop()
    if left and top then call(function() onMove("TOPLEFT", "BOTTOMLEFT", left, top) end) end
end

local function padRegister(win)
    if win.padDone then return end
    local pad = padLibrary()
    if not pad then return end
    local frame = win.frame
    win.padDone = pcall(pad.RegisterWindow, frame, { close = function() frame:Hide() end })
    if win.padDone and type(pad.KeepOnScreen) == "function" then pcall(pad.KeepOnScreen, frame) end
end

local function shown(win)
    local frame = win.frame
    padRegister(win)
    if not win.padDone then
        for i = 1, #PAD_EVENTS do pcall(frame.RegisterEvent, frame, PAD_EVENTS[i]) end
    end
    draw(win)
    fit(frame)
    padSync(win)
    call(win.spec.onShow, win.handle)
end

local function hidden(win)
    local frame = win.frame
    stopMoving(win)
    frame:UnregisterAllEvents()
    closeList(win)
    win.notice = nil
    if win.padOwn and not inCombat() and type(frame.EnableGamePadButton) == "function" then
        pcall(frame.EnableGamePadButton, frame, false)
    end
    win.padOwn = nil
    mark(win, nil)
    call(win.spec.onHide, win.handle)
end

selectTab = function(win, key)
    local index = tabIndex(win, key)
    if not index or win.tab == key then return false end
    used(win)
    mark(win, nil)
    win.tab = key
    redraw(win)
    return true
end

local bindRefont

local function build(win)
    if bindRefont then bindRefont() end
    local spec = win.spec
    local accent = spec.accent
    win.accent = type(accent) == "table" and tonumber(accent[1]) and tonumber(accent[2]) and tonumber(accent[3])
        and { tonumber(accent[1]), tonumber(accent[2]), tonumber(accent[3]) } or { GOLD[1], GOLD[2], GOLD[3] }
    win.media = type(spec.media) == "string" and spec.media ~= "" and spec.media or nil
    win.pages, win.tabButtons, win.stops, win.at = {}, {}, {}, nil
    win.padDone, win.padOwn, win.moving = nil, nil, nil

    local frame = CreateFrame("Frame", spec.name, UIParent)
    frame:Hide()
    win.frame = frame
    frame.bzSettings = win
    frame:SetFrameStrata(type(spec.strata) == "string" and spec.strata or "HIGH")
    frame:SetToplevel(true)
    frame:SetClampedToScreen(false)
    frame:EnableMouse(true)
    frame:SetMovable(true)
    frame:SetSize(WIDTH, HEAD_Y + REGION + FOOT)
    win.art = windowArt(win, frame)
    local look = rawget(_G, "BayzUILook")
    if look and look.WindowRim then look.WindowRim(frame, win.accent) end
    if look and look.ManageWindow then look.ManageWindow(frame) end

    local header = CreateFrame("Frame", nil, frame)
    header:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
    header:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
    header:SetHeight(BANNER)
    header:EnableMouse(true)
    header:RegisterForDrag("LeftButton")
    header:SetScript("OnDragStart", function()
        local lk = rawget(_G, "BayzUILook")
        if lk and lk.BringToFront then lk.BringToFront(frame) end
        win.moving = true
        frame:StartMoving()
    end)
    header:SetScript("OnDragStop", function() stopMoving(win) end)
    win.header = header
    win.chip = art(win, frame, "ARTWORK", "fade")
    win.chip:Hide()
    win.brand = tex(frame, "OVERLAY")
    if type(spec.icon) == "string" or type(spec.icon) == "number" then win.brand:SetTexture(spec.icon) end
    win.brand:SetSize(36, 36)
    win.brand:SetPoint("TOPLEFT", frame, "TOPLEFT", 17, -12)
    win.titleText = label(frame, "GameFontNormalLarge")
    win.titleText:SetJustifyV("TOP")
    win.titleText:SetPoint("TOPLEFT", frame, "TOPLEFT", 65, -12)
    local tr, tg, tb = brightAccent(win.accent)
    win.titleText:SetTextColor(tr, tg, tb)
    outline(win.titleText)
    win.subtitle = label(frame, "GameFontHighlightSmall")
    win.subtitle:SetTextColor(SOFT[1], SOFT[2], SOFT[3])
    local dismiss = smallButton(win, header, "X", "red")
    dismiss:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -17, -17)
    dismiss:SetScript("OnClick", function() frame:Hide() end)
    win.dismiss = dismiss

    for index, tab in ipairs(tabsOf(win)) do
        local button = surface(win, frame)
        button.tabKey = tab.key
        button.press = function() selectTab(win, tab.key) end
        button:SetScript("OnClick", button.press)
        button:SetScript("OnEnter", entered)
        button:SetScript("OnLeave", left)
        win.tabButtons[index] = button
    end

    win.divider = tex(frame, "ARTWORK")
    win.help = card(win, frame)
    win.note = label(frame, "GameFontNormalSmall")
    win.note:SetTextColor(SOFT[1], SOFT[2], SOFT[3])
    local close = surface(win, frame)
    close.press = function() frame:Hide() end
    close:SetScript("OnClick", close.press)
    close:SetScript("OnEnter", entered)
    close:SetScript("OnLeave", left)
    win.closeButton = close

    frame:SetScript("OnShow", function() shown(win) end)
    frame:SetScript("OnHide", function() hidden(win) end)
    frame:SetScript("OnEvent", function(_, event)
        if event == "PLAYER_REGEN_DISABLED" then

            if win.padOwn and type(frame.EnableGamePadButton) == "function" then
                pcall(frame.EnableGamePadButton, frame, false)
            end
            win.padOwn = nil
            mark(win, nil)
        else
            padSync(win)
        end
    end)
    pcall(frame.SetScript, frame, "OnGamePadButtonDown", onPad)
    local special = rawget(_G, "UISpecialFrames")
    if spec.esc ~= false and type(special) == "table" and type(spec.name) == "string" then
        local there = false
        for i = 1, #special do
            if special[i] == spec.name then there = true end
        end
        if not there then special[#special + 1] = spec.name end
    end
    win.builtBy = LIB_VERSION
    place(win)
    return frame
end

local function retire(win)
    local frame = win.frame
    if not frame then return false end
    local was = frame:IsShown()
    if was then frame:Hide() end
    for _, script in ipairs({ "OnShow", "OnHide", "OnEvent" }) do pcall(frame.SetScript, frame, script, nil) end
    win.frame, win.builtBy, win.pages, win.tabButtons, win.stops, win.at = nil, nil, nil, nil, nil, nil
    win.padDone, win.padOwn, win.note = nil, nil, nil
    return was
end

local function current(win)
    if win.frame and win.builtBy ~= LIB_VERSION then
        if retire(win) then build(win):Show() end
    end
    return win.frame
end

local function stateOf(handle)
    local win = type(handle) == "table" and rawget(handle, "_win") or nil
    if type(win) == "table" and type(win.spec) == "table" then return win end
    return nil
end

function Methods:IsOpen()
    local win = stateOf(self)
    return win ~= nil and win.frame ~= nil and win.frame:IsShown() and true or false
end

function Methods:Open(tab)
    local win = stateOf(self)
    if not win then return nil end
    if tab ~= nil and tabIndex(win, tab) then win.tab = tab end
    local frame = current(win) or build(win)
    if frame:IsShown() then
        frame:Raise()
        draw(win)
        return frame
    end
    frame:Show()
    return frame
end

function Methods:Close()
    local win = stateOf(self)
    if win and win.frame and win.frame:IsShown() then win.frame:Hide() end
end

function Methods:Toggle()
    if Methods.IsOpen(self) then
        Methods.Close(self)
        return false
    end
    return Methods.Open(self) ~= nil
end

function Methods:Refresh()
    local win = stateOf(self)
    if not (win and current(win) and win.frame:IsShown()) then return false end
    draw(win)
    return true
end

function Methods:Tab()
    local win = stateOf(self)
    if not win then return nil end
    local tabs = tabsOf(win)
    local tab = tabs[tabIndex(win, win.tab) or 1]
    return tab and tab.key or nil
end

function Methods:SelectTab(key)
    local win = stateOf(self)
    if not win then return false end
    current(win)
    return selectTab(win, key)
end

function Methods:Row(key)
    local win = stateOf(self)
    if not (win and win.frame and win.pages) then return nil end
    for index in ipairs(tabsOf(win)) do
        local page = win.pages[index]
        if page and page.byKey[key] ~= nil then return page.byKey[key] end
    end
    return nil
end

function Methods:Chip(key, value)
    local holder = Methods.Row(self, key)
    if type(holder) ~= "table" or type(holder.chips) ~= "table" then return nil end
    for _, chip in ipairs(holder.chips) do
        if chip.option and chip.option.value == value then return chip end
    end
    return nil
end

local PARTS = { title = "titleText", subtitle = "subtitle", help = "note", header = "header", x = "dismiss",
    close = "closeButton", icon = "brand" }

function Methods:Part(name, key)
    local win = stateOf(self)
    if not (win and win.frame and win.builtBy == LIB_VERSION) then return nil end
    if name == "tab" then
        local index = tabIndex(win, key)
        return index and win.tabButtons[index] or nil
    end
    local field = PARTS[name]
    return field and win[field] or nil
end

function Methods:List()
    local win = stateOf(self)
    if not (win and list and list.win == win and list.frame:IsShown()) then return nil end
    local entries = {}
    for _, entry in ipairs(list.entries) do
        if entry:IsShown() then entries[#entries + 1] = entry end
    end
    return list.frame, entries
end

function Methods:Stops()
    local win = stateOf(self)
    local out = {}
    if win and win.frame and win.frame:IsShown() and win.stops then
        for i = 1, #win.stops do out[i] = win.stops[i] end
    end
    return out
end

function Methods:Notice(text)
    local win = stateOf(self)
    if not win then return end
    win.notice = text
    if win.frame and win.frame:IsShown() and win.note then win.note:SetText(helpOf(win)) end
end

function Methods:ResetPlace()
    local win = stateOf(self)
    if win and current(win) then place(win) end
end

function Methods:Frame()
    local win = stateOf(self)
    return win and win.frame or nil
end

function lib.New(spec)
    if type(spec) ~= "table" or type(spec.name) ~= "string" or spec.name == "" then return nil end
    local old = S.windows[spec.name]
    if old then retire(old) end
    local win = { spec = spec, name = spec.name }
    local first = tabsOf(win)[1]
    win.tab = first and first.key or nil
    win.handle = setmetatable({ _win = win, name = spec.name }, lib._meta)
    S.windows[spec.name] = win
    return win.handle
end

function lib.Get(name)
    local win = S.windows[name]
    return win and win.handle or nil
end

local DEFAULT_DONATE_URL = "https://buymeacoffee.com/qqhrqqhr2"

local function pickText(opts, value)
    if type(value) == "function" then
        local ok, res = call(value)
        if ok then value = res end
    end
    if type(value) == "table" then
        local fn = opts and opts.text
        if type(fn) == "function" then
            local ok, res = call(fn, value[1], value[2])
            if ok and type(res) == "string" then
                if value[3] ~= nil then
                    local okFmt, filled = pcall(format, res, unpack(value, 3))
                    if okFmt then return filled end
                end
                return res
            end
        end
        local locale = rawget(_G, "GetLocale")
        local isKo = type(locale) == "function" and locale() == "koKR"
        local base = isKo and (value[1] or value[2] or "") or (value[2] or value[1] or "")
        if value[3] ~= nil then
            local okFmt, filled = pcall(format, base, unpack(value, 3))
            if okFmt then return filled end
        end
        return base
    end
    if type(value) == "string" then return value end
    return ""
end

local function ensureCopyDialog()
    local dlg = S.copyDialog
    if dlg and dlg.builtBy == LIB_VERSION then return dlg end
    if dlg and dlg.frame then dlg.frame:Hide() end

    local W, H = 440, 128
    local frame = CreateFrame("Frame", "BayzUISettingsDonateDialog", UIParent)
    frame:Hide()
    frame:SetSize(W, H)
    frame:SetPoint("CENTER", UIParent, "CENTER", 0, 120)
    frame:SetFrameStrata("FULLSCREEN_DIALOG")
    frame:SetFrameLevel(260)
    frame:SetToplevel(true)
    frame:SetClampedToScreen(true)
    frame:EnableMouse(true)
    frame:SetMovable(true)

    local rim = tex(frame, "BACKGROUND")
    local bg = tex(frame, "BACKGROUND", 1)
    fill(rim, frame, 0, 0, W, H, TONES.gold[1], TONES.gold[2], TONES.gold[3], 1)
    fill(bg, frame, 1, 1, W - 2, H - 2, NIGHT[1], NIGHT[2], NIGHT[3], .98)

    local headH = 38
    local header = CreateFrame("Frame", nil, frame)
    header:SetPoint("TOPLEFT", frame, "TOPLEFT", 1, -1)
    header:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -1, -1)
    header:SetHeight(headH)
    header:EnableMouse(true)
    header:RegisterForDrag("LeftButton")
    header:SetScript("OnDragStart", function() frame:StartMoving() end)
    header:SetScript("OnDragStop", function()
        frame:StopMovingOrSizing()
        frame:SetUserPlaced(false)
    end)
    local headBg = tex(header, "BACKGROUND")
    fill(headBg, header, 0, 0, W - 2, headH, HEADER_BG[1], HEADER_BG[2], HEADER_BG[3], .98)
    local headLine = tex(header, "ARTWORK")
    fill(headLine, header, 0, headH - 1, W - 2, 1, LINE[1], LINE[2], LINE[3], .9)

    local icon = tex(header, "OVERLAY")
    icon:SetSize(24, 24)
    icon:SetPoint("LEFT", header, "LEFT", 12, 0)

    local title = label(header, "GameFontNormal")
    title:SetPoint("LEFT", icon, "RIGHT", 8, 0)
    title:SetTextColor(VALUE[1], VALUE[2], VALUE[3])
    outline(title)

    local closeBtn = CreateFrame("Button", nil, header)
    closeBtn:SetSize(24, 24)
    closeBtn:SetPoint("RIGHT", header, "RIGHT", -8, 0)
    local cRim = tex(closeBtn, "BACKGROUND")
    local cFace = tex(closeBtn, "BORDER")
    fill(cRim, closeBtn, 0, 0, 24, 24, TONES.red[1], TONES.red[2], TONES.red[3], 1)
    fill(cFace, closeBtn, 1, 1, 22, 22, TONES.red[4], TONES.red[5], TONES.red[6], 1)
    local cHl = tex(closeBtn, "ARTWORK")
    cHl:SetAllPoints(closeBtn)
    cHl:SetColorTexture(1, 1, 1, .14)
    cHl:Hide()
    local cTxt = label(closeBtn, "GameFontNormal")
    cTxt:SetJustifyH("CENTER")
    cTxt:SetAllPoints(closeBtn)
    cTxt:SetText("X")
    cTxt:SetTextColor(1, 1, 1)
    outline(cTxt)
    local look = rawget(_G, "BayzUILook")
    if type(look) == "table" and type(look.ControlIcon) == "function" then
        pcall(look.ControlIcon, closeBtn, "close", 14, cTxt, true)
    end
    closeBtn:SetScript("OnEnter", function() cHl:Show() end)
    closeBtn:SetScript("OnLeave", function() cHl:Hide() end)
    closeBtn:SetScript("OnClick", function() frame:Hide() end)

    local prompt = label(frame, "GameFontHighlight")
    prompt:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -50)
    prompt:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -16, -50)
    prompt:SetJustifyH("LEFT")
    prompt:SetWordWrap(true)
    prompt:SetTextColor(.95, .96, .98)

    local boxWrap = CreateFrame("Frame", nil, frame)
    boxWrap:SetSize(W - 32, 28)
    boxWrap:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -82)
    local boxRim = tex(boxWrap, "BACKGROUND")
    local boxFace = tex(boxWrap, "BORDER")
    fill(boxRim, boxWrap, 0, 0, W - 32, 28, LINE[1], LINE[2], LINE[3], 1)
    fill(boxFace, boxWrap, 1, 1, W - 34, 26, DEEP[1], DEEP[2], DEEP[3], 1)

    local edit = CreateFrame("EditBox", nil, boxWrap)
    edit:SetPoint("TOPLEFT", boxWrap, "TOPLEFT", 8, -1)
    edit:SetPoint("BOTTOMRIGHT", boxWrap, "BOTTOMRIGHT", -8, 1)
    edit:SetFontObject(rawget(_G, "ChatFontNormal") or "GameFontHighlight")
    edit:SetAutoFocus(false)
    edit:SetTextColor(1, 1, 1)

    dlg = {
        builtBy = LIB_VERSION,
        frame = frame,
        rim = rim,
        icon = icon,
        title = title,
        prompt = prompt,
        boxRim = boxRim,
        edit = edit,
        url = DEFAULT_DONATE_URL,
        border = TONES.gold,
    }

    local function selectAll()
        if not frame:IsShown() then return end
        edit:SetText(dlg.url or DEFAULT_DONATE_URL)
        edit:SetFocus()
        edit:HighlightText()
    end
    dlg.selectAll = selectAll

    edit:SetScript("OnEditFocusGained", function(self)
        local b = dlg.border or TONES.gold
        boxRim:SetColorTexture(b[1], b[2], b[3], 1)
        self:HighlightText()
    end)
    edit:SetScript("OnEditFocusLost", function()
        boxRim:SetColorTexture(LINE[1], LINE[2], LINE[3], 1)
    end)
    edit:SetScript("OnMouseUp", function(self) self:HighlightText() end)
    edit:SetScript("OnTextChanged", function(self, userInput)
        if userInput then
            self:SetText(dlg.url or DEFAULT_DONATE_URL)
            self:HighlightText()
        end
    end)
    edit:SetScript("OnEscapePressed", function() frame:Hide() end)
    edit:SetScript("OnEnterPressed", function() frame:Hide() end)
    frame:SetScript("OnHide", function() edit:ClearFocus() end)

    local pad = padLibrary()
    if pad then pcall(pad.RegisterWindow, frame, { modal = true, close = function() frame:Hide() end }) end

    local special = rawget(_G, "UISpecialFrames")
    if type(special) == "table" then
        local exists = false
        for i = 1, #special do
            if special[i] == "BayzUISettingsDonateDialog" then exists = true; break end
        end
        if not exists then special[#special + 1] = "BayzUISettingsDonateDialog" end
    end

    S.copyDialog = dlg
    return dlg
end

function lib.OpenCopyPopup(opts)
    opts = type(opts) == "table" and opts or {}
    local dlg = ensureCopyDialog()
    if opts.toggle and dlg.frame:IsShown() and dlg.url == (opts.url or DEFAULT_DONATE_URL) then
        dlg.frame:Hide()
        return false
    end
    local url = type(opts.url) == "string" and opts.url ~= "" and opts.url or DEFAULT_DONATE_URL
    dlg.url = url
    local ac = type(opts.accent) == "table" and tonumber(opts.accent[1]) and opts.accent or TONES.gold
    dlg.border = ac
    dlg.rim:SetColorTexture(ac[1], ac[2], ac[3], 1)
    if opts.icon then
        dlg.icon:SetTexture(opts.icon)
        dlg.icon:Show()
        dlg.title:ClearAllPoints()
        dlg.title:SetPoint("LEFT", dlg.icon, "RIGHT", 8, 0)
    else
        dlg.icon:Hide()
        dlg.title:ClearAllPoints()
        dlg.title:SetPoint("LEFT", dlg.frame, "TOPLEFT", 14, -20)
    end
    dlg.title:SetTextColor(brightAccent(ac))
    dlg.title:SetText(pickText(opts, opts.title or { "후원", "Support" }))
    dlg.prompt:SetText(pickText(opts, opts.prompt or {
        "도움이 되셨다면 커피 한 잔으로 응원해 주세요! (Ctrl+C로 복사)",
        "If you find this useful, you can support me with a coffee! (Ctrl+C to copy)",
    }))
    dlg.frame:Show()
    dlg.frame:Raise()
    dlg.selectAll()
    local timer = rawget(_G, "C_Timer")
    if type(timer) == "table" and type(timer.After) == "function" then
        timer.After(0, dlg.selectAll)
    end
    return true
end

function lib.OpenDonate(opts)
    opts = type(opts) == "table" and opts or {}
    return lib.OpenCopyPopup({
        url = opts.url or DEFAULT_DONATE_URL,
        icon = opts.icon,
        accent = TONES.gold,
        title = opts.title or { "후원", "Support" },
        prompt = opts.prompt or {
            "도움이 되셨다면 커피 한 잔으로 응원해 주세요! (Ctrl+C로 복사)",
            "If you find this useful, you can support me with a coffee! (Ctrl+C to copy)",
        },
        text = opts.text,
        toggle = opts.toggle,
    })
end

local function makeCanvasButton(parent, width, height, toneName)
    local btn = CreateFrame("Button", nil, parent)
    btn:SetSize(width, height)
    btn:EnableMouse(true)
    local c = TONES[toneName] or TONES.steel
    btn.rim = tex(btn, "BACKGROUND")
    btn.face = tex(btn, "BORDER")
    fill(btn.rim, btn, 0, 0, width, height, c[1], c[2], c[3], 1)
    fill(btn.face, btn, 1, 1, width - 2, height - 2, c[4], c[5], c[6], 1)
    btn.hl = tex(btn, "ARTWORK")
    btn.hl:SetAllPoints(btn)
    btn.hl:SetColorTexture(1, 1, 1, .12)
    btn.hl:Hide()
    btn.label = label(btn, "GameFontNormal")
    btn.label:SetJustifyH("CENTER")
    btn.label:SetPoint("LEFT", btn, "LEFT", 8, 0)
    btn.label:SetPoint("RIGHT", btn, "RIGHT", -8, 0)
    if toneName == "gold" then
        btn.label:SetTextColor(.98, .88, .62)
    else
        btn.label:SetTextColor(.94, .96, .98)
    end
    outline(btn.label)
    pressFeedback(btn)
    btn.selected = btn.hl
    btn:SetScript("OnEnter", function() btn.hl:Show() end)
    btn:SetScript("OnLeave", function() released(btn); btn.hl:Hide() end)
    return btn
end

local function styleCanvasStandaloneButton(btn, ac, secondary)
    local w, h = btn:GetWidth(), btn:GetHeight()
    if w < 1 then w = 220 end
    if h < 1 then h = 28 end
    if not btn.rim then
        btn.rim = tex(btn, "BACKGROUND")
        btn.face = tex(btn, "BORDER")
        btn.hl = tex(btn, "ARTWORK")
        btn.hl:SetAllPoints(btn)
        btn.hl:SetColorTexture(1, 1, 1, .12)
        btn.hl:Hide()
        btn.selected = btn.hl
        pressFeedback(btn)
        btn:SetScript("OnEnter", function() btn.hl:Show() end)
        btn:SetScript("OnLeave", function() released(btn); btn.hl:Hide() end)
    end
    btn.rim:Show()
    btn.face:Show()
    if secondary or not ac then
        local c = TONES.steel
        local rr, rg, rb = c[1], c[2], c[3]
        local fr, fg, fb = c[4], c[5], c[6]
        if ac then
            rr = LINE[1] * .52 + ac[1] * .48
            rg = LINE[2] * .52 + ac[2] * .48
            rb = LINE[3] * .52 + ac[3] * .48
            fr = .11 + ac[1] * .12
            fg = .15 + ac[2] * .12
            fb = .19 + ac[3] * .12
        end
        fill(btn.rim, btn, 0, 0, w, h, rr, rg, rb, 1)
        fill(btn.face, btn, 1, 1, w - 2, h - 2, fr, fg, fb, 1)
        btn.label:SetTextColor(.94, .96, .98)
    else
        fill(btn.rim, btn, 0, 0, w, h, ac[1] * .88, ac[2] * .88, ac[3] * .88, 1)
        fill(btn.face, btn, 1, 1, w - 2, h - 2, .08 + ac[1] * .20, .11 + ac[2] * .20, .14 + ac[3] * .20, 1)
        btn.label:SetTextColor(.35 + ac[1] * .65, .35 + ac[2] * .65, .35 + ac[3] * .65)
    end
    outline(btn.label)
end

local function makePlainCanvasButton(parent, width, height)
    local btn = CreateFrame("Button", nil, parent)
    btn:SetSize(width, height)
    btn:EnableMouse(true)
    btn.label = label(btn, "GameFontHighlight")
    btn.label:SetJustifyH("CENTER")
    btn.label:SetPoint("CENTER", btn, "CENTER", 0, 0)
    btn.label:SetWidth(width - 12)
    return btn
end

local function ensureStandaloneHeroCard(entry, frame, ac)
    local card = entry.heroCard
    if not card then
        card = {}
        local rim = tex(frame, "BACKGROUND", -8)
        rim:SetPoint("TOPLEFT", frame, "TOPLEFT", 5, -5)
        rim:SetPoint("BOTTOM", entry.hint, "BOTTOM", 0, -17)
        rim:SetWidth(558)
        card.rim = rim
        local bg = tex(frame, "BACKGROUND", -7)
        bg:SetPoint("TOPLEFT", frame, "TOPLEFT", 6, -6)
        bg:SetPoint("BOTTOM", entry.hint, "BOTTOM", 0, -16)
        bg:SetWidth(556)
        bg:SetColorTexture(.071, .094, .122, .94)
        card.bg = bg
        local topBar = tex(frame, "BORDER", 1)
        topBar:SetPoint("TOPLEFT", bg, "TOPLEFT", 0, 0)
        topBar:SetPoint("TOPRIGHT", bg, "TOPRIGHT", 0, 0)
        topBar:SetHeight(2)
        card.topBar = topBar
        local iconRim = tex(frame, "BORDER", -2)
        iconRim:SetPoint("CENTER", entry.icon, "CENTER", 0, 0)
        iconRim:SetSize(38, 38)
        card.iconRim = iconRim
        local iconBg = tex(frame, "BORDER", -1)
        iconBg:SetPoint("CENTER", entry.icon, "CENTER", 0, 0)
        iconBg:SetSize(36, 36)
        iconBg:SetColorTexture(.047, .067, .086, .98)
        card.iconBg = iconBg
        local divider = tex(frame, "BORDER", 0)
        divider:SetPoint("TOPLEFT", entry.about, "BOTTOMLEFT", 0, -9)
        divider:SetSize(520, 1)
        divider:SetColorTexture(LINE[1], LINE[2], LINE[3], .50)
        card.divider = divider
        local hintPill = tex(frame, "BACKGROUND", -4)
        hintPill:SetPoint("TOPLEFT", entry.hint, "TOPLEFT", -8, 5)
        hintPill:SetPoint("BOTTOMRIGHT", entry.hint, "BOTTOMRIGHT", 8, -5)
        hintPill:SetColorTexture(.047, .067, .086, .72)
        card.hintPill = hintPill
        local hintBar = tex(frame, "BORDER", 0)
        hintBar:SetPoint("TOPLEFT", hintPill, "TOPLEFT", 0, 0)
        hintBar:SetPoint("BOTTOMLEFT", hintPill, "BOTTOMLEFT", 0, 0)
        hintBar:SetWidth(2)
        card.hintBar = hintBar
        entry.heroCard = card
    end
    card.rim:SetColorTexture(LINE[1] * .22 + ac[1] * .78, LINE[2] * .22 + ac[2] * .78, LINE[3] * .22 + ac[3] * .78, .92)
    card.topBar:SetColorTexture(ac[1], ac[2], ac[3], .95)
    card.iconRim:SetColorTexture(LINE[1] * .45 + ac[1] * .55, LINE[2] * .45 + ac[2] * .55, LINE[3] * .45 + ac[3] * .55, .90)
    card.hintBar:SetColorTexture(ac[1], ac[2], ac[3], .80)
    return card
end

local function setHeroCardShown(card, on)
    if not card then return end
    for _, part in pairs(card) do
        if type(part) == "table" and part.SetShown then part:SetShown(on) end
    end
end

local function refreshCanvasEntry(entry)
    local frame, opts = entry.frame, entry.opts
    if not frame then return end
    if bindRefont then bindRefont() end
    if not entry.built or entry.builtBy ~= LIB_VERSION then
        entry.built, entry.builtBy = true, LIB_VERSION
        entry.icon = entry.icon or tex(frame, "ARTWORK")
        entry.icon:ClearAllPoints()
        entry.icon:SetSize(32, 32)
        entry.icon:SetPoint("TOPLEFT", frame, "TOPLEFT", 18, -18)

        entry.heading = entry.heading or label(frame, "GameFontNormalLarge")
        entry.heading:ClearAllPoints()
        entry.heading:SetPoint("LEFT", entry.icon, "RIGHT", 10, 0)

        entry.about = entry.about or label(frame, "GameFontHighlight")
        entry.about:ClearAllPoints()
        entry.about:SetPoint("TOPLEFT", entry.icon, "BOTTOMLEFT", 0, -14)
        entry.about:SetWidth(520)
        entry.about:SetHeight(0)
        entry.about:SetJustifyH("LEFT")
        entry.about:SetJustifyV("TOP")
        entry.about:SetWordWrap(true)
        if entry.about.SetSpacing then entry.about:SetSpacing(3) end

        entry.openBtn = entry.openBtn or makePlainCanvasButton(frame, 220, 28)
        entry.openBtn:ClearAllPoints()
        entry.openBtn:SetPoint("TOPLEFT", entry.about, "BOTTOMLEFT", 0, -18)

        entry.mainBtn = entry.mainBtn or makePlainCanvasButton(frame, 220, 28)
        entry.mainBtn:ClearAllPoints()
        entry.mainBtn:SetPoint("LEFT", entry.openBtn, "RIGHT", 8, 0)

        entry.hint = entry.hint or label(frame, "GameFontHighlightSmall")
        entry.hint:ClearAllPoints()
        entry.hint:SetPoint("TOPLEFT", entry.openBtn, "BOTTOMLEFT", 0, -14)
        entry.hint:SetWidth(520)
        entry.hint:SetHeight(0)
        entry.hint:SetJustifyH("LEFT")
        entry.hint:SetJustifyV("TOP")
        entry.hint:SetWordWrap(true)
        entry.hint:SetTextColor(SOFT[1], SOFT[2], SOFT[3])
    end

    local look = rawget(_G, "BayzUILook")
    local hasLook = type(look) == "table" and (tonumber(look.version) or 0) >= 13 and type(look.Entry) == "function"
    local cmd = type(opts.command) == "string" and opts.command ~= "" and opts.command or "/bayzui"
    local ac = type(opts.accent) == "table" and tonumber(opts.accent[1]) and opts.accent
        or (hasLook and type(look.Accent) == "function" and (look.Accent(opts.addon or entry.name) or look.Accent(cmd)))
        or GOLD
    if opts.icon then entry.icon:SetTexture(opts.icon) end
    local titleText = pickText(opts, opts.title or opts.name or "")
    local descRaw = opts.desc ~= nil and opts.desc or opts.description
    local descText = pickText(opts, descRaw or "")
    entry.heading:SetText(titleText)
    entry.about:SetText(descText)

    local openRaw = opts.openText ~= nil and opts.openText or opts.openLabel
    local openLabel = openRaw and pickText(opts, openRaw)
        or pickText(opts, { "설정 (%s)", "Settings (%s)", cmd })
    entry.openBtn:SetScript("OnClick", function()
        if type(opts.onOpen) == "function" then call(opts.onOpen) end
    end)

    local mainRaw = opts.mainText ~= nil and opts.mainText or opts.secondaryLabel
    local onMainFn = type(opts.onMain) == "function" and opts.onMain
        or (type(opts.onSecondary) == "function" and opts.onSecondary or nil)
    local otherBtn = nil
    if mainRaw and onMainFn then
        entry.mainBtn.label:SetText(pickText(opts, mainRaw))
        entry.mainBtn:SetScript("OnClick", function() call(onMainFn) end)
        entry.mainBtn:Show()
        otherBtn = entry.mainBtn
    else
        entry.mainBtn:Hide()
    end

    local hintRaw = opts.hint ~= nil and opts.hint or opts.slashHint
    local hintText = hintRaw and pickText(opts, hintRaw)
        or pickText(opts, { "채팅창에 %s 명령어를 입력해도 설정을 열 수 있습니다.", "Type %s in chat to open settings.", cmd })

    if hasLook then
        setHeroCardShown(entry.heroCard, false)
        if entry.openBtn.rim then entry.openBtn.rim:Hide() end
        if entry.openBtn.face then entry.openBtn.face:Hide() end
        if entry.mainBtn.rim then entry.mainBtn.rim:Hide() end
        if entry.mainBtn.face then entry.mainBtn.face:Hide() end
        entry.openBtn.label:SetText(openRaw and openLabel or pickText(opts, { "설정", "Settings" }))
        look.Entry(frame, entry.icon, entry.heading, entry.about, entry.openBtn, entry.hint, cmd, descText, otherBtn, ac)
        if openRaw then
            entry.openBtn.label:SetText(openLabel)
            if type(look.ControlIcon) == "function" then look.ControlIcon(entry.openBtn, "settings", 18, entry.openBtn.label) end
        end
        if hintRaw then entry.hint:SetText(hintText) end
        entry.heading:SetText(titleText)
        entry.heading:SetTextColor(brightAccent(ac))
    else
        ensureStandaloneHeroCard(entry, frame, ac)
        setHeroCardShown(entry.heroCard, true)
        entry.heading:SetFontObject("GameFontNormalLarge")
        entry.heading:SetTextColor(brightAccent(ac))
        outline(entry.heading)
        entry.about:SetFontObject("GameFontHighlight")
        entry.about:SetTextColor(.94, .96, 1)
        outline(entry.about)
        entry.openBtn.label:SetText(openLabel)
        styleCanvasStandaloneButton(entry.openBtn, ac, false)
        if otherBtn then styleCanvasStandaloneButton(otherBtn, ac, true) end
        entry.hint:SetFontObject("GameFontHighlightSmall")
        entry.hint:SetTextColor(.70, .79, .91)
        entry.hint:SetText(hintText)
        outline(entry.hint)
    end
end

local function tryRegisterCanvas(entry)
    if entry.registered then return end
    local opts = entry.opts
    local loggedIn = rawget(_G, "IsLoggedIn")
    if inCombat() or (type(loggedIn) == "function" and not loggedIn()) then
        if not entry.waiter then
            local w = CreateFrame("Frame")
            w:SetScript("OnEvent", function(self)
                if not inCombat() then
                    self:UnregisterAllEvents()
                    tryRegisterCanvas(entry)
                end
            end)
            entry.waiter = w
        end
        entry.waiter:RegisterEvent(inCombat() and "PLAYER_REGEN_ENABLED" or "PLAYER_LOGIN")
        return
    end

    local frame = entry.frame
    if not frame then
        frame = CreateFrame("Frame", type(opts) == "table" and type(opts.frameName) == "string" and opts.frameName or nil, UIParent)
        frame:Hide()
        entry.frame = frame
    end
    frame.name = entry.name
    frame:SetScript("OnShow", function() refreshCanvasEntry(entry) end)
    refreshCanvasEntry(entry)

    local api = rawget(_G, "Settings")
    if type(api) == "table" and type(api.RegisterCanvasLayoutCategory) == "function"
        and type(api.RegisterAddOnCategory) == "function" then
        local ok, category = pcall(api.RegisterCanvasLayoutCategory, frame, entry.name)
        if ok and category then
            pcall(api.RegisterAddOnCategory, category)
            entry.category = category
            entry.registered = true
            return
        end
    end
    local legacy = rawget(_G, "InterfaceOptions_AddCategory")
    if type(legacy) == "function" then
        pcall(legacy, frame)
        entry.registered = true
    end
end

function lib.RegisterCanvas(opts)
    if type(opts) ~= "table" then return nil end
    local name = type(opts.name) == "string" and opts.name ~= "" and opts.name
        or (type(opts.title) == "string" and opts.title or nil)
    if not name or name == "" then return nil end

    local entry = S.canvases[name]
    if not entry then
        entry = { name = name, opts = opts, frame = opts.frame }
        entry.handle = {
            Refresh = function() refreshCanvasEntry(entry) end,
            Frame = function() return entry.frame end,
            Category = function() return entry.category end,
            Open = function()
                local api = rawget(_G, "Settings")
                if entry.category and type(api) == "table" and type(api.OpenToCategory) == "function"
                    and type(entry.category.GetID) == "function" then
                    pcall(api.OpenToCategory, entry.category:GetID())
                    return true
                end
                if type(opts.onOpen) == "function" then
                    call(opts.onOpen)
                    return true
                end
                return false
            end,
        }
        S.canvases[name] = entry
    else
        entry.opts = opts
        if entry.frame and entry.frame:IsShown() then refreshCanvasEntry(entry) end
    end
    tryRegisterCanvas(entry)
    if lib._bindCompartment then lib._bindCompartment(entry) end
    return entry.handle, entry.category
end

local ADDON_DB_MAP = {
    Bags = "BayzUI_BagsDB",
    BestGearFinder = "BayzUI_BestGearDB",
    ChatTranslator = "BayzUI_TranslatorDB",
    Data = "BayzUIDataAccountV1",
    DruidForms = "BayzUI_DruidFormsDB",
    DungeonRouteGuide = "BayzUI_DungeonGuideDB",
    ErrorCatcher = "BayzUI_ErrorCatcherDB",
    FlightMap = "BayzUI_FlightMapDB",
    FontChanger = "BayzUI_FontChangerDB",
    FrameMover = "BayzUI_FrameMoverDB",
    GroupFinder = "BayzUI_GroupFinderDB",
    MapFinder = "BayzUI_MapFinderDB",
    ProfessionRecipes = "BayzUI_ProfessionsDB",
    Quest = "BayzUI_QuestDB",
    SmartFishing = "BayzUI_FishingDB",
    BuffDispel = "BayzUI_BuffDispelDB",
    Tooltip = "BayzUI_TooltipDB",
    UnitFrames = "BayzUI_UnitFramesDB",
    UtilityBar = "BayzUI_UtilityBarDB",
}

local SHORT_ALIASES = {
    ChatTranslator = "Translator",
    SmartFishing = "Fishing",
}
local function shortAddonKey(raw)
    if type(raw) ~= "string" then return nil end
    local s = raw:gsub("^BayzUI%s*%-%s*", ""):gsub("^BayzUI%-", ""):gsub("[%s&]+", "")
    if SHORT_ALIASES[s] then s = SHORT_ALIASES[s] end
    if ADDON_DB_MAP[s] then return s end
    local lower = s:lower()
    for k in pairs(ADDON_DB_MAP) do
        if k:lower() == lower then return k end
    end
    return nil
end

local function invokeCompartment(short, mouseButton)
    local entry = S.compartments[short]
    if not entry then
        for _, cand in pairs(S.canvases) do
            if shortAddonKey(cand.name) == short
                or (type(cand.opts) == "table" and shortAddonKey(cand.opts.addon or cand.opts.title) == short) then
                entry = cand
                S.compartments[short] = entry
                break
            end
        end
    end
    if entry and type(entry.opts) == "table" then
        local opts = entry.opts
        local mainFn = type(opts.onMain) == "function" and opts.onMain
            or (type(opts.onSecondary) == "function" and opts.onSecondary or nil)
        local openFn = type(opts.onOpen) == "function" and opts.onOpen or nil
        if mouseButton == "RightButton" then
            if openFn then call(openFn) elseif mainFn then call(mainFn) end
        else
            if mainFn then call(mainFn) elseif openFn then call(openFn) end
        end
        return true
    end
    for _, win in pairs(S.windows) do
        local n = win.spec and (win.spec.addon or win.spec.name) or ""
        if n:lower():find(short:lower(), 1, true) then
            win:Toggle()
            return true
        end
    end
    return false
end

function lib._bindCompartment(entry)
    if type(entry) ~= "table" then return end
    local opts = type(entry.opts) == "table" and entry.opts or {}
    local short = shortAddonKey(opts.addon) or shortAddonKey(entry.name) or shortAddonKey(opts.title)
    if not short then return end
    S.compartments[short] = entry
    local fnName = "BayzUI_" .. short .. "_OnAddonCompartmentClick"
    if type(rawget(_G, fnName)) ~= "function" then
        _G[fnName] = function(_, button) invokeCompartment(short, button) end
    end
    if type(rawget(_G, "SlashCmdList")) == "table" and not rawget(_G, "SLASH_BAYZUIHUB1") then
        _G.SLASH_BAYZUIHUB1 = "/bz"
        _G.SLASH_BAYZUIHUB2 = "/bayzui"
        _G.SLASH_BAYZUIHUB3 = "/베이즈"
        _G.SlashCmdList.BAYZUIHUB = function(msg)
            local q = type(msg) == "string" and msg:gsub("^%s+", ""):gsub("%s+$", "") or ""
            local lower = q:lower()
            if lower == "backup" or lower == "백업" or lower:find("^backup%s+") or lower:find("^백업%s+") then
                local arg = q:match("^%S+%s+(.+)$")
                lib.OpenBackup(arg)
            elseif lower == "icons" or lower == "align" or lower == "dock" or lower == "아이콘" or lower == "정렬" or lower == "icons reset" then
                local gp = rawget(_G, "BayzUI_GamePad")
                if type(gp) == "table" and type(gp.ResetAllLaunchers) == "function" then
                    gp.ResetAllLaunchers()
                end
            else
                lib.ToggleHub(q)
            end
        end
    end
end

for _, existing in pairs(S.canvases) do lib._bindCompartment(existing) end

local BACKUP_PREFIX = "BZCFG1"
local BACKUP_MAX_DEPTH = 12
local BACKUP_MAX_LEN = 262144

local function checksum31(str)
    local h = 5381
    for i = 1, #str do
        h = (h * 33 + string.byte(str, i)) % 2147483647
    end
    return format("%08x", h)
end

local function escapeStr(s)
    return (s:gsub("([\\|\1-\31\127%%])", function(ch)
        return format("%%%02X", string.byte(ch))
    end))
end

local function unescapeStr(s)
    return (s:gsub("%%(%x%x)", function(hex)
        return string.char(tonumber(hex, 16))
    end))
end

local function encodeValue(v, buf, seen, depth)
    local tv = type(v)
    if tv == "boolean" then
        buf[#buf + 1] = v and "T" or "F"
        return true
    elseif tv == "number" then
        if v ~= v or v == math.huge or v == -math.huge then return false end
        buf[#buf + 1] = "N" .. format("%.14g", v) .. ";"
        return true
    elseif tv == "string" then
        local esc = escapeStr(v)
        buf[#buf + 1] = "S" .. tostring(#esc) .. ":" .. esc .. ";"
        return true
    elseif tv == "table" then
        if depth >= BACKUP_MAX_DEPTH or seen[v] then return false end
        if type(v.GetObjectType) == "function" then return false end
        seen[v] = true
        buf[#buf + 1] = "{"
        local keys = {}
        for k in pairs(v) do
            local tk = type(k)
            if tk == "string" or tk == "number" then keys[#keys + 1] = k end
        end
        table.sort(keys, function(a, b)
            local ta, tb = type(a), type(b)
            if ta ~= tb then return ta < tb end
            return a < b
        end)
        for i = 1, #keys do
            local k = keys[i]
            local val = v[k]
            local tval = type(val)
            if tval == "boolean" or tval == "number" or tval == "string" or (tval == "table" and not seen[val] and type(val.GetObjectType) ~= "function") then
                local mark = #buf
                if encodeValue(k, buf, seen, depth + 1) and encodeValue(val, buf, seen, depth + 1) then

                else
                    for j = #buf, mark + 1, -1 do buf[j] = nil end
                end
            end
        end
        buf[#buf + 1] = "}"
        seen[v] = nil
        return true
    end
    return false
end

local function decodeValue(str, pos, depth)
    if depth > BACKUP_MAX_DEPTH or pos > #str then return nil, nil, "depth" end
    local ch = str:sub(pos, pos)
    if ch == "T" then
        return true, pos + 1
    elseif ch == "F" then
        return false, pos + 1
    elseif ch == "N" then
        local semi = str:find(";", pos + 1, true)
        if not semi then return nil, nil, "num" end
        local n = tonumber(str:sub(pos + 1, semi - 1))
        if n == nil then return nil, nil, "num" end
        return n, semi + 1
    elseif ch == "S" then
        local colon = str:find(":", pos + 1, true)
        if not colon then return nil, nil, "str" end
        local len = tonumber(str:sub(pos + 1, colon - 1))
        if not len or len < 0 or len > BACKUP_MAX_LEN then return nil, nil, "str" end
        local stop = colon + len
        if str:sub(stop + 1, stop + 1) ~= ";" then return nil, nil, "str" end
        return unescapeStr(str:sub(colon + 1, stop)), stop + 2
    elseif ch == "{" then
        local t = {}
        local p = pos + 1
        local count = 0
        while p <= #str do
            if str:sub(p, p) == "}" then return t, p + 1 end
            count = count + 1
            if count > 50000 then return nil, nil, "size" end
            local k, p2, err1 = decodeValue(str, p, depth + 1)
            if err1 or (type(k) ~= "string" and type(k) ~= "number") then return nil, nil, err1 or "key" end
            local v, p3, err2 = decodeValue(str, p2, depth + 1)
            if err2 then return nil, nil, err2 end
            t[k] = v
            p = p3
        end
        return nil, nil, "unclosed"
    end
    return nil, nil, "token"
end

function lib.Serialize(tbl, tag)
    if type(tbl) ~= "table" then return nil, "not_table" end
    local cleanTag = tostring(tag or "ALL"):gsub("[^%w_%-]", "")
    if cleanTag == "" then cleanTag = "ALL" end
    local buf = {}
    if not encodeValue(tbl, buf, {}, 0) then return nil, "encode_failed" end
    local payload = table.concat(buf)
    if #payload > BACKUP_MAX_LEN then return nil, "too_large" end
    local sum = checksum31(cleanTag .. ":" .. payload)
    return BACKUP_PREFIX .. ":" .. cleanTag .. ":" .. sum .. ":" .. payload
end

function lib.Deserialize(raw, expectedTag)
    if type(raw) ~= "string" then return nil, "not_string" end
    local trimmed = raw:gsub("^%s+", ""):gsub("%s+$", "")
    if #trimmed > BACKUP_MAX_LEN + 64 then return nil, "too_large" end
    local prefix, tag, sum, payload = trimmed:match("^([%w]+):([%w_%-]+):(%x%x%x%x%x%x%x%x):(.*)$")
    if prefix ~= BACKUP_PREFIX or not tag or not sum or not payload or payload == "" then
        return nil, "invalid_format"
    end
    if expectedTag and expectedTag ~= "" and expectedTag ~= tag then
        return nil, "tag_mismatch:" .. tag
    end
    if checksum31(tag .. ":" .. payload) ~= sum:lower() then
        return nil, "checksum_mismatch"
    end
    local data, nextPos, err = decodeValue(payload, 1, 0)
    if err or type(data) ~= "table" or nextPos ~= #payload + 1 then
        return nil, "corrupt_payload"
    end
    return data, nil, tag
end

local function resolveDBForAddon(addonOrTag)
    local short = shortAddonKey(addonOrTag)
    if not short then return nil, nil end
    local dbName = ADDON_DB_MAP[short]
    local db = dbName and rawget(_G, dbName)
    return type(db) == "table" and db or nil, short
end

function lib.ExportDB(addonOrTag, dbTable)
    local db, tag = dbTable, addonOrTag
    if type(db) ~= "table" then
        db, tag = resolveDBForAddon(addonOrTag)
    else
        tag = shortAddonKey(addonOrTag) or tostring(addonOrTag or "Custom")
    end
    if type(db) ~= "table" then return nil, "no_db" end
    return lib.Serialize(db, tag)
end

local function copyInto(dst, src, depth)
    if depth > BACKUP_MAX_DEPTH then return 0 end
    local n = 0
    for k in pairs(dst) do
        if src[k] == nil then dst[k] = nil end
    end
    for k, v in pairs(src) do
        if type(v) == "table" then
            if type(dst[k]) ~= "table" then dst[k] = {} end
            n = n + copyInto(dst[k], v, depth + 1)
        else
            dst[k] = v
            n = n + 1
        end
    end
    return n
end

function lib.ImportDB(raw, addonOrTag, dbTable)
    local db, tag = dbTable, addonOrTag
    if type(db) ~= "table" then
        db, tag = resolveDBForAddon(addonOrTag)
    else
        tag = shortAddonKey(addonOrTag) or tostring(addonOrTag or "")
    end
    local parsed, err, parsedTag = lib.Deserialize(raw, tag ~= "" and tag or nil)
    if not parsed then return false, err end
    if type(db) ~= "table" then
        db, tag = resolveDBForAddon(parsedTag)
    end
    if type(db) ~= "table" then return false, "no_db" end
    local count = copyInto(db, parsed, 0)
    return true, count, parsedTag
end

local function isKoreanUI()
    local fn = rawget(_G, "GetLocale")
    return type(fn) ~= "function" or fn() == "koKR"
end

local function hubText(ko, en) return isKoreanUI() and ko or en end

local function stylePopupFrame(f, w, h, titleText)
    f:SetSize(w, h)
    f:SetPoint("CENTER", UIParent, "CENTER", 0, 20)
    f:SetFrameStrata("DIALOG")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", function(self) if not inCombat() then self:StartMoving() end end)
    f:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)
    local rim = tex(f, "BACKGROUND")
    rim:SetAllPoints()
    rim:SetColorTexture(0.05, 0.08, 0.14, 0.96)
    local border = tex(f, "BORDER")
    border:SetPoint("TOPLEFT", 1, -1)
    border:SetPoint("BOTTOMRIGHT", -1, 1)
    border:SetColorTexture(0.10, 0.14, 0.22, 0.96)
    local topRule = tex(f, "ARTWORK")
    topRule:SetPoint("TOPLEFT", 1, -1)
    topRule:SetPoint("TOPRIGHT", -1, -1)
    topRule:SetHeight(2)
    topRule:SetColorTexture(GOLD[1], GOLD[2], GOLD[3], 0.95)
    f.title = label(f, "GameFontNormalLarge")
    f.title:SetPoint("TOPLEFT", 16, -12)
    f.title:SetTextColor(GOLD[1], GOLD[2], GOLD[3])
    outline(f.title)
    f.title:SetText(titleText)
    local closeX = makeCanvasButton(f, 24, 22, "red")
    closeX:SetPoint("TOPRIGHT", -10, -10)
    closeX.label:SetText("X")
    outline(closeX.label)
    local look = rawget(_G, "BayzUILook")
    if type(look) == "table" and type(look.ControlIcon) == "function" then
        pcall(look.ControlIcon, closeX, "close", 14, closeX.label, true)
    end
    closeX:SetScript("OnClick", function() f:Hide() end)
    f.closeX = closeX
    if type(UISpecialFrames) == "table" and f:GetName() then
        local fname, exists = f:GetName(), false
        for i = 1, #UISpecialFrames do if UISpecialFrames[i] == fname then exists = true break end end
        if not exists then UISpecialFrames[#UISpecialFrames + 1] = fname end
    end
    local pad = rawget(_G, "BayzUI_GamePad")
    if type(pad) == "table" and type(pad.KeepOnScreen) == "function" then pcall(pad.KeepOnScreen, f) end
    return f
end

function lib.OpenBackup(addonOrTag, dbTable, onRestored)
    local f = S.backupFrame
    if not f then
        f = CreateFrame("Frame", "BayzUISettingsBackupFrame", UIParent)
        f:Hide()
        stylePopupFrame(f, 520, 370, hubText("BayzUI 설정 백업 · 복원", "BayzUI Settings Backup & Restore"))

        f.sub = label(f, "GameFontHighlightSmall")
        f.sub:SetPoint("TOPLEFT", 16, -38)
        f.sub:SetPoint("TOPRIGHT", -16, -38)
        f.sub:SetJustifyH("LEFT")
        f.sub:SetTextColor(SOFT[1], SOFT[2], SOFT[3])

        local boxBg = CreateFrame("Frame", nil, f)
        boxBg:SetPoint("TOPLEFT", 16, -62)
        boxBg:SetPoint("BOTTOMRIGHT", -16, 82)
        local bgTex = tex(boxBg, "BACKGROUND")
        bgTex:SetAllPoints()
        bgTex:SetColorTexture(0.04, 0.06, 0.10, 0.98)

        local scroll = CreateFrame("ScrollFrame", "BayzUISettingsBackupScroll", boxBg, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 6, -6)
        scroll:SetPoint("BOTTOMRIGHT", -26, 6)

        local eb = CreateFrame("EditBox", nil, scroll)
        eb:SetMultiLine(true)
        eb:SetAutoFocus(false)
        eb:SetFontObject("ChatFontNormal")
        eb:SetWidth(452)
        eb:SetMaxLetters(BACKUP_MAX_LEN + 64)
        eb:SetScript("OnEscapePressed", function(self) self:ClearFocus(); f:Hide() end)
        scroll:SetScrollChild(eb)
        f.editBox = eb

        f.status = label(f, "GameFontHighlightSmall")
        f.status:SetPoint("BOTTOMLEFT", 16, 54)
        f.status:SetPoint("BOTTOMRIGHT", -16, 54)
        f.status:SetJustifyH("LEFT")
        f.status:SetTextColor(0.65, 0.90, 0.72)

        local expBtn = makeCanvasButton(f, 154, 28, "steel")
        expBtn:SetPoint("BOTTOMLEFT", 16, 16)
        expBtn.label:SetText(hubText("내보내기 생성", "Generate Export"))
        expBtn:SetScript("OnClick", function()
            local str, err = lib.ExportDB(f._targetTag, f._targetDB)
            if str then
                eb:SetText(str)
                eb:HighlightText()
                eb:SetFocus()
                f.status:SetTextColor(0.65, 0.90, 0.72)
                f.status:SetText(hubText("복사 준비 완료 (Ctrl+C). 길이: " .. #str .. "자", "Ready to copy (Ctrl+C). Length: " .. #str))
            else
                f.status:SetTextColor(1, 0.45, 0.45)
                f.status:SetText(hubText("내보내기 실패: " .. tostring(err), "Export failed: " .. tostring(err)))
            end
        end)

        local impBtn = makeCanvasButton(f, 174, 28, "gold")
        impBtn:SetPoint("LEFT", expBtn, "RIGHT", 10, 0)
        impBtn.label:SetText(hubText("문자열에서 복원", "Restore from Text"))
        impBtn:SetScript("OnClick", function()
            local raw = eb:GetText()
            local ok, res, restoredTag = lib.ImportDB(raw, f._targetTag, f._targetDB)
            if ok then
                f.status:SetTextColor(0.65, 0.95, 0.70)
                f.status:SetText(hubText(
                    format("%s 복원 완료 (%d항목). /reload 로 모든 창에 반영하세요.", tostring(restoredTag or f._targetTag), res or 0),
                    format("Restored %s (%d entries). Type /reload to apply everywhere.", tostring(restoredTag or f._targetTag), res or 0)))
                if type(f._onRestored) == "function" then call(f._onRestored, restoredTag) end
            else
                f.status:SetTextColor(1, 0.45, 0.45)
                f.status:SetText(hubText("복원 실패 (" .. tostring(res) .. ") - 문자열을 확인하세요.", "Restore failed (" .. tostring(res) .. "). Check string."))
            end
        end)

        local closeBtn = makeCanvasButton(f, 110, 28, "steel")
        closeBtn:SetPoint("BOTTOMRIGHT", -16, 16)
        closeBtn.label:SetText(hubText("닫기", "Close"))
        closeBtn:SetScript("OnClick", function() f:Hide() end)

        S.backupFrame = f
    end

    local short = shortAddonKey(addonOrTag)
    if not short and type(dbTable) ~= "table" then
        for k in pairs(ADDON_DB_MAP) do
            if type(rawget(_G, ADDON_DB_MAP[k])) == "table" then short = k break end
        end
    end
    f._targetTag = short or tostring(addonOrTag or "")
    f._targetDB = dbTable
    f._onRestored = onRestored
    f.sub:SetText(hubText(
        "대상 애드온: BayzUI - " .. f._targetTag .. " (내보내기 후 Ctrl+C, 복원 시 붙여넣기)",
        "Target Addon: BayzUI - " .. f._targetTag .. " (Export & Ctrl+C, or paste & Restore)"))
    local initial, err = lib.ExportDB(f._targetTag, f._targetDB)
    if initial then
        f.editBox:SetText(initial)
        f.editBox:HighlightText()
        f.status:SetTextColor(0.65, 0.90, 0.72)
        f.status:SetText(hubText("현재 설정을 불러왔습니다. Ctrl+C로 복사하거나 백업을 붙여넣으세요.", "Current settings exported. Press Ctrl+C to copy or paste a backup."))
    else
        f.editBox:SetText("")
        f.status:SetTextColor(1, 0.75, 0.35)
        f.status:SetText(hubText("백업 문자열을 붙여넣어 복원할 수 있습니다. (" .. tostring(err) .. ")", "Paste a backup string to restore. (" .. tostring(err) .. ")"))
    end
    f:Show()
    return f
end

local function flattenText(opts, raw)
    if type(raw) == "string" then return raw, raw end
    if type(raw) == "table" then
        local ko = type(raw[1]) == "string" and raw[1] or ""
        local en = type(raw[2]) == "string" and raw[2] or ko
        return pickText(opts, raw), (ko .. " " .. en)
    end
    if type(raw) == "function" then
        local ok, v = pcall(raw)
        if ok and type(v) == "string" then return v, v end
    end
    return "", ""
end

function lib.SearchIndex(query)
    local q = type(query) == "string" and query:lower():gsub("^%s+", ""):gsub("%s+$", "") or ""
    local results = {}
    local seenAddon = {}

    local canvasList = {}
    for _, entry in pairs(S.canvases) do canvasList[#canvasList + 1] = entry end
    table.sort(canvasList, function(a, b) return tostring(a.name) < tostring(b.name) end)

    for _, entry in ipairs(canvasList) do
        local opts = type(entry.opts) == "table" and entry.opts or {}
        local short = shortAddonKey(opts.addon) or shortAddonKey(entry.name) or shortAddonKey(opts.title)
        local title, titleBlob = flattenText(opts, opts.title or entry.name)
        local desc, descBlob = flattenText(opts, opts.desc or opts.description or "")
        local cmd = type(opts.command) == "string" and opts.command or ""
        local hay = (tostring(entry.name) .. " " .. titleBlob .. " " .. descBlob .. " " .. cmd .. " " .. tostring(short or "")):lower()
        if q == "" or hay:find(q, 1, true) then
            seenAddon[short or entry.name] = true
            results[#results + 1] = {
                kind = "addon",
                short = short,
                title = title ~= "" and title or tostring(entry.name),
                sub = (cmd ~= "" and (cmd .. " · ") or "") .. desc,
                icon = opts.icon,
                accent = opts.accent,
                onMain = type(opts.onMain) == "function" and opts.onMain or opts.onSecondary,
                onOpen = type(opts.onOpen) == "function" and opts.onOpen or nil,
            }
        end
    end

    if q ~= "" then
        local winList = {}
        for _, win in pairs(S.windows) do winList[#winList + 1] = win end
        table.sort(winList, function(a, b) return tostring(a.name) < tostring(b.name) end)
        for _, win in ipairs(winList) do
            local spec = type(win.spec) == "table" and win.spec or nil
            if spec and type(spec.tabs) == "table" then
                local winTitle, winBlob = flattenText(spec, spec.title or win.name)
                for _, tab in ipairs(spec.tabs) do
                    local tabTitle, tabBlob = flattenText(spec, tab.text or tab.key or "")
                    if type(tab.sections) == "table" then
                        for _, sec in ipairs(tab.sections) do
                            local secTitle, secBlob = flattenText(spec, sec.text or "")
                            if type(sec.rows) == "table" then
                                for _, row in ipairs(sec.rows) do
                                    local rowTitle, rowBlob = flattenText(spec, row.text or row.key or "")
                                    local tipText, tipBlob = flattenText(spec, row.tip or "")
                                    local hay = (winBlob .. " " .. tabBlob .. " " .. secBlob .. " " .. rowBlob .. " " .. tipBlob):lower()
                                    if hay:find(q, 1, true) then
                                        results[#results + 1] = {
                                            kind = "setting",
                                            title = rowTitle ~= "" and rowTitle or tostring(row.key),
                                            sub = winTitle .. " > " .. tabTitle .. (secTitle ~= "" and (" · " .. secTitle) or ""),
                                            tip = tipText,
                                            icon = spec.icon,
                                            accent = spec.accent,
                                            win = win,
                                            tabKey = tab.key,
                                        }
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return results
end

local HUB_ROWS = 10
local HUB_ROW_H = 34

function lib.OpenHub(initialQuery)
    local f = S.hubFrame
    if not f then
        f = CreateFrame("Frame", "BayzUIFeatureHub", UIParent)
        f:Hide()
        stylePopupFrame(f, 580, 470, hubText("BayzUI 통합 검색 허브 (/bz)", "BayzUI Feature Hub (/bz)"))

        local searchBox = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
        searchBox:SetSize(370, 24)
        searchBox:SetPoint("TOPLEFT", 20, -42)
        searchBox:SetAutoFocus(false)
        f.searchBox = searchBox

        local clearBtn = makeCanvasButton(f, 54, 24, "steel")
        clearBtn:SetPoint("LEFT", searchBox, "RIGHT", 6, 0)
        clearBtn.label:SetText(hubText("지움", "Clear"))
        clearBtn:SetScript("OnClick", function() searchBox:SetText(""); f._offset = 0; f._refresh() end)

        local backupBtn = makeCanvasButton(f, 108, 24, "gold")
        backupBtn:SetPoint("TOPRIGHT", -14, -42)
        backupBtn.label:SetText(hubText("설정 백업", "Backup"))
        backupBtn:SetScript("OnClick", function() lib.OpenBackup() end)

        f.countLabel = label(f, "GameFontHighlightSmall")
        f.countLabel:SetPoint("TOPLEFT", 18, -72)
        f.countLabel:SetTextColor(SOFT[1], SOFT[2], SOFT[3])

        local listFrame = CreateFrame("Frame", nil, f)
        listFrame:SetPoint("TOPLEFT", 14, -90)
        listFrame:SetPoint("BOTTOMRIGHT", -14, 34)
        listFrame:EnableMouseWheel(true)
        listFrame:SetScript("OnMouseWheel", function(_, delta)
            local maxOff = max(0, #(f._items or {}) - HUB_ROWS)
            f._offset = max(0, min(maxOff, (f._offset or 0) - delta * 2))
            f._render()
        end)

        f.rows = {}
        for i = 1, HUB_ROWS do
            local row = CreateFrame("Button", nil, listFrame)
            row:SetPoint("TOPLEFT", 0, -(i - 1) * HUB_ROW_H)
            row:SetPoint("TOPRIGHT", 0, -(i - 1) * HUB_ROW_H)
            row:SetHeight(HUB_ROW_H - 2)
            row.bg = tex(row, "BACKGROUND")
            row.bg:SetAllPoints()
            row.bg:SetColorTexture(0.08, 0.11, 0.18, 0.78)
            row.hl = tex(row, "ARTWORK")
            row.hl:SetAllPoints()
            row.hl:SetColorTexture(1, 1, 1, 0.08)
            row.hl:Hide()
            row.bar = tex(row, "BORDER")
            row.bar:SetPoint("TOPLEFT", 0, 0)
            row.bar:SetPoint("BOTTOMLEFT", 0, 0)
            row.bar:SetWidth(3)
            row.icon = tex(row, "ARTWORK")
            row.icon:SetSize(22, 22)
            row.icon:SetPoint("LEFT", 8, 0)
            row.title = label(row, "GameFontNormal")
            row.title:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 8, 1)
            row.title:SetPoint("RIGHT", -176, 0)
            row.title:SetJustifyH("LEFT")
            row.sub = label(row, "GameFontHighlightSmall")
            row.sub:SetPoint("BOTTOMLEFT", row.icon, "BOTTOMRIGHT", 8, -1)
            row.sub:SetPoint("RIGHT", -176, 0)
            row.sub:SetJustifyH("LEFT")
            row.sub:SetTextColor(SOFT[1], SOFT[2], SOFT[3])

            row.act1 = makeCanvasButton(row, 54, 22, "steel")
            row.act1:SetPoint("RIGHT", -114, 0)
            row.act2 = makeCanvasButton(row, 52, 22, "gold")
            row.act2:SetPoint("RIGHT", -58, 0)
            row.act3 = makeCanvasButton(row, 50, 22, "steel")
            row.act3:SetPoint("RIGHT", -4, 0)
            row.act3.label:SetText(hubText("백업", "Save"))

            row:SetScript("OnEnter", function(self) self.hl:Show() end)
            row:SetScript("OnLeave", function(self) self.hl:Hide() end)
            row:SetScript("OnClick", function(self)
                local item = self._item
                if not item then return end
                if item.kind == "setting" and item.win then
                    f:Hide()
                    item.win:Open(item.tabKey)
                    if item.tip and item.tip ~= "" then item.win:Notice(item.tip) end
                elseif item.onOpen then
                    f:Hide()
                    call(item.onOpen)
                elseif item.onMain then
                    f:Hide()
                    call(item.onMain)
                end
            end)
            f.rows[i] = row
        end

        f.footer = label(f, "GameFontHighlightSmall")
        f.footer:SetPoint("BOTTOMLEFT", 16, 12)
        f.footer:SetTextColor(SOFT[1], SOFT[2], SOFT[3])
        f.footer:SetText(hubText("명령어: /bz [검색어] · /bz backup · 마우스 휠로 스크롤", "Commands: /bz [query] · /bz backup · Mouse wheel to scroll"))

        f._render = function()
            local items = f._items or {}
            local off = f._offset or 0
            for i = 1, HUB_ROWS do
                local row = f.rows[i]
                local item = items[off + i]
                row._item = item
                if item then
                    local ac = type(item.accent) == "table" and tonumber(item.accent[1]) and item.accent or GOLD
                    row.bar:SetColorTexture(ac[1], ac[2], ac[3], 0.95)
                    if item.icon then
                        row.icon:SetTexture(item.icon)
                        row.icon:Show()
                    else
                        row.icon:Hide()
                    end
                    row.title:SetText(item.title or "")
                    row.sub:SetText(item.sub or "")
                    if item.kind == "addon" then
                        if item.onMain then
                            row.act1.label:SetText(hubText("열기", "Open"))
                            row.act1:SetScript("OnClick", function() f:Hide(); call(item.onMain) end)
                            row.act1:Show()
                        else
                            row.act1:Hide()
                        end
                        if item.onOpen then
                            row.act2.label:SetText(hubText("설정", "Opts"))
                            row.act2:SetScript("OnClick", function() f:Hide(); call(item.onOpen) end)
                            row.act2:Show()
                        else
                            row.act2:Hide()
                        end
                        if item.short and ADDON_DB_MAP[item.short] then
                            row.act3:SetScript("OnClick", function() lib.OpenBackup(item.short) end)
                            row.act3:Show()
                        else
                            row.act3:Hide()
                        end
                    else
                        row.act1:Hide()
                        row.act3:Hide()
                        row.act2.label:SetText(hubText("이동", "Go"))
                        row.act2:SetScript("OnClick", function()
                            f:Hide()
                            item.win:Open(item.tabKey)
                            if item.tip and item.tip ~= "" then item.win:Notice(item.tip) end
                        end)
                        row.act2:Show()
                    end
                    row:Show()
                else
                    row:Hide()
                end
            end
        end

        f._refresh = function()
            local q = searchBox:GetText() or ""
            f._items = lib.SearchIndex(q)
            f._offset = 0
            f.countLabel:SetText(hubText(
                format("검색 결과 %d건 (애드온 · 설정 항목)", #f._items),
                format("%d matches (addons & settings)", #f._items)))
            f._render()
        end

        searchBox:SetScript("OnTextChanged", function() f._refresh() end)
        searchBox:SetScript("OnEscapePressed", function(self) self:ClearFocus(); f:Hide() end)
        S.hubFrame = f
    end

    if type(initialQuery) == "string" then f.searchBox:SetText(initialQuery) end
    f._refresh()
    f:Show()
    f.searchBox:SetFocus()
    return f
end

function lib.ToggleHub(query)
    if S.hubFrame and S.hubFrame:IsShown() and (not query or query == "") then
        S.hubFrame:Hide()
        return false
    end
    lib.OpenHub(query)
    return true
end

function lib.Refont()
    for _, win in pairs(S.windows) do
        if win.frame and win.frame:IsShown() and win.builtBy == LIB_VERSION then
            if win.titleText then outline(win.titleText) end
            draw(win)
        end
    end
    for _, entry in pairs(S.canvases) do
        if entry.frame and entry.frame:IsShown() then
            refreshCanvasEntry(entry)
        end
    end
    if S.copyDialog and S.copyDialog.title then outline(S.copyDialog.title) end
    if S.hubFrame and S.hubFrame.title then outline(S.hubFrame.title) end
    if S.backupFrame and S.backupFrame.title then outline(S.backupFrame.title) end
    if list and list.frame and list.frame:IsShown() then listDraw() end
end

local refontLook = nil
bindRefont = function()
    local look = rawget(_G, "BayzUILook")
    if type(look) == "table" and type(look.OnRefont) == "function" and refontLook ~= look then
        refontLook = look
        pcall(look.OnRefont, "BayzUISettings", lib.Refont)
    end
end
bindRefont()
]====], "@BayzUISettings/Settings.lua")
if not _bzFn then error(_bzErr) end
return _bzFn(LIB_VERSION, ...)
