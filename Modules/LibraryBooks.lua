local _, ns = ...

-- Library books this character has not found yet: a book mark on the map and one chat line when one is close by.
local Books = {}
ns.LibraryBookFinder = Books

local CreateFrame = (ns.GamePad and ns.GamePad.MakeFrame) or CreateFrame
local L, Theme = ns.L, ns.Theme
local ITEM, QUEST, CONT, X, Y, KO, EN, HINT = 1, 2, 3, 4, 5, 6, 7, 8
local NEAR = 100          -- yards
local EVERY = 4           -- seconds between looks
local ICON = "Interface\\Icons\\INV_Misc_Book_09"
local DISC = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
local told, pins = {}, {}

local function secret(v) return issecretvalue and issecretvalue(v) or false end
local function read(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, a, b = pcall(fn, ...)
    if not ok or secret(a) or secret(b) then return nil end
    return a, b
end

function Books.On() return ns.DB ~= nil and ns.DB.libraryBooks ~= false end

-- a book once seen in the bags or bank stays found, also after it was handed in
local function foundList()
    local guid = read(UnitGUID, "player")
    if not (ns.DB and type(guid) == "string") then return nil end
    if type(ns.DB.libraryBooksFound) ~= "table" then ns.DB.libraryBooksFound = {} end
    local all = ns.DB.libraryBooksFound
    if type(all[guid]) ~= "table" then all[guid] = {} end
    return all[guid]
end

function Books.Found(row)
    if read(C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted, row[QUEST]) == true then return true end
    local list = foundList()
    if list and list[row[ITEM]] then return true end
    local held = read(C_Item and C_Item.GetItemCount or GetItemCount, row[ITEM], true)
    if type(held) == "number" and held > 0 then
        if list then list[row[ITEM]] = true end
        return true
    end
    return false
end

function Books.Count()
    local seen, have, total = {}, 0, 0
    for _, row in ipairs(ns.LibraryBooks or {}) do
        if not seen[row[ITEM]] then
            seen[row[ITEM]] = true
            total = total + 1
            if Books.Found(row) then have = have + 1 end
        end
    end
    return have, total
end

function Books.Name(row)
    local name = read(C_Item and C_Item.GetItemNameByID, row[ITEM])
    if type(name) == "string" and name ~= "" then return name end
    return ns.activeLocale == "koKR" and row[KO] or row[EN]
end

local function hintOf(row) return row[HINT] and L["libraryBookHint_" .. row[HINT]] or nil end

local function playerWorld()
    if not C_Map then return nil end
    local map = read(C_Map.GetBestMapForUnit, "player")
    local pos = map and read(C_Map.GetPlayerMapPosition, map, "player")
    if not pos then return nil end
    local cont, world = read(C_Map.GetWorldPosFromMapPos, map, pos)
    if not (cont and world) then return nil end
    local x, y = read(function() return world.x, world.y end)
    if type(x) ~= "number" or type(y) ~= "number" then return nil end
    return cont, x, y
end

function Books.Look()
    if not Books.On() then return end
    if InCombatLockdown and InCombatLockdown() then return end
    if read(IsInInstance) or read(UnitOnTaxi, "player") then return end
    local cont, x, y = playerWorld()
    if not cont then return end
    for _, row in ipairs(ns.LibraryBooks or {}) do
        if row[CONT] == cont and not told[row[ITEM]] and (row[X] - x) ^ 2 + (row[Y] - y) ^ 2 <= NEAR * NEAR
            and not Books.Found(row) then
            told[row[ITEM]] = true
            local text = L.libraryBookNear:format(Books.Name(row))
            local hint = hintOf(row)
            if hint then text = text .. " " .. hint end
            ns.ChatPrint(text)
        end
    end
end

local function mapMarksOn()
    local share = _G.BayzUI_Share
    if type(share) ~= "table" or type(share.MapMarksOn) ~= "function" then return true end
    return read(share.MapMarksOn) ~= false
end

local function showTip(self)
    local row = self.row
    if not row then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(Books.Name(row), unpack(Theme.accent))
    GameTooltip:AddLine(L.libraryBookPin:format(Books.Count()), 0.929, 0.957, 0.969, true)
    local hint = hintOf(row)
    if hint then GameTooltip:AddLine(hint, 1, 0.82, 0.3, true) end
    GameTooltip:AddLine(L.serviceNpcHint, unpack(Theme.muted))
    GameTooltip:AddDoubleLine(" ", "BayzUI - Map Finder", 0, 0, 0, 0.5, 0.5, 0.5)
    GameTooltip:Show()
end

local function click(self)
    local row, mark = self.row, ns.MarkClick
    if not row or not mark then return end
    if mark.clear(row.spawn) then return end
    mark.point(row.spawn, Books.Name(row))
    mark.remember(row.spawn)
end

local function pinAt(index, canvas)
    local pin = pins[index]
    if pin then return pin end
    pin = CreateFrame("Button", nil, canvas)
    if ns.GamePad and ns.GamePad.MapMark then ns.GamePad.MapMark(pin) end
    pin:SetSize(16, 16)
    pin:SetFrameStrata("HIGH")
    pin:RegisterForClicks("LeftButtonUp")
    local rim = pin:CreateTexture(nil, "BACKGROUND")
    rim:SetTexture(DISC)
    rim:SetAllPoints()
    rim:SetVertexColor(0.45, 0.75, 1, 1)
    local icon = pin:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(ICON)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    icon:SetPoint("CENTER")
    icon:SetSize(13, 13)
    if pin.CreateMaskTexture and icon.AddMaskTexture then
        local mask = pin:CreateMaskTexture()
        mask:SetTexture(DISC, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(icon)
        icon:AddMaskTexture(mask)
    end
    pin:SetScript("OnEnter", showTip)
    pin:SetScript("OnLeave", function() GameTooltip:Hide() end)
    pin:SetScript("OnClick", click)
    if ns.PassMapRightClicks then ns.PassMapRightClicks(pin) end
    pins[index] = pin
    return pin
end

local function place(pin, canvas, scale)
    pin:SetScale(1 / scale)
    pin:ClearAllPoints()
    pin:SetPoint("CENTER", canvas, "TOPLEFT", pin.mx * canvas:GetWidth() * scale, -pin.my * canvas:GetHeight() * scale)
end

local function canvasNow()
    if not (WorldMapFrame and WorldMapFrame:IsShown() and WorldMapFrame.GetCanvas) then return nil end
    local canvas = WorldMapFrame:GetCanvas()
    local scale = read(WorldMapFrame.GetCanvasScale, WorldMapFrame) or 1
    if not canvas or scale <= 0 then return nil end
    return canvas, scale
end

function Books.Refresh()
    for _, pin in ipairs(pins) do pin:Hide() end
    if not Books.On() or not mapMarksOn() then return end
    local canvas, scale = canvasNow()
    local mapID = canvas and read(WorldMapFrame.GetMapID, WorldMapFrame)
    local bounds = mapID and ns.ZONE_BOUNDS_BY_ID and ns.ZONE_BOUNDS_BY_ID[mapID]
    if not bounds or bounds.mtype ~= 3 then return end
    local shown = 0
    for _, row in ipairs(ns.LibraryBooks or {}) do
        if row[CONT] and row[CONT] == bounds.mapID and not Books.Found(row) then
            row.spawn = row.spawn or { row[CONT], row[X], row[Y] }
            local ok, onMap, mx, my = pcall(ns.ProjectSpawnToWorldMapCoords, row.spawn, mapID)
            if ok and onMap == mapID and type(mx) == "number" and type(my) == "number"
                and mx >= 0 and mx <= 1 and my >= 0 and my <= 1 then
                shown = shown + 1
                local pin = pinAt(shown, canvas)
                pin:SetParent(canvas)
                pin:SetFrameLevel((canvas:GetFrameLevel() or 10) + 180)
                pin.row, pin.mx, pin.my = row, mx, my
                place(pin, canvas, scale)
                pin:Show()
            end
        end
    end
end

function Books.Rescale()
    local canvas, scale = canvasNow()
    if not canvas then return end
    for _, pin in ipairs(pins) do
        if pin:IsShown() then place(pin, canvas, scale) end
    end
end

local hooked = false
local function hookMap()
    if hooked or not WorldMapFrame then return end
    hooked = true
    if WorldMapFrame.OnMapChanged then hooksecurefunc(WorldMapFrame, "OnMapChanged", Books.Refresh) end
    if WorldMapFrame.OnCanvasScaleChanged then hooksecurefunc(WorldMapFrame, "OnCanvasScaleChanged", Books.Rescale) end
    WorldMapFrame:HookScript("OnShow", Books.Refresh)
end

local frame = CreateFrame("Frame")
for _, event in ipairs({ "PLAYER_LOGIN", "QUEST_TURNED_IN" }) do pcall(frame.RegisterEvent, frame, event) end
frame:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_LOGIN" then
        hookMap()
        if C_Timer and C_Timer.NewTicker then C_Timer.NewTicker(EVERY, Books.Look) end
    else
        Books.Refresh()
    end
end)
