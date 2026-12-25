local _, ns = ...
local LIB_VERSION = 47

local _bzExisting = rawget(_G, "BayzUI_GamePad")
if type(_bzExisting) == "table" then
    if type(ns) == "table" then ns.GamePad = _bzExisting end
    if (tonumber(_bzExisting.version) or 0) >= LIB_VERSION then return end
end
local _bzFn, _bzErr = loadstring([====[
local LIB_VERSION, _, ns = ...
local type, pairs, ipairs, pcall, tonumber, select = type, pairs, ipairs, pcall, tonumber, select
local abs, huge = math.abs, math.huge

local lib = rawget(_G, "BayzUI_GamePad")
if type(lib) ~= "table" then
    lib = {}
    _G.BayzUI_GamePad = lib
end
if type(ns) == "table" then ns.GamePad = lib end
if (tonumber(lib.version) or 0) >= LIB_VERSION then return end
lib.version = LIB_VERSION

function lib.IsActive()

    local util = _G.InputUtil
    if type(util) == "table" and type(util.IsGamepadUIEnabled) == "function" then
        local ok, on = pcall(util.IsGamepadUIEnabled)
        if ok and not (issecretvalue and issecretvalue(on)) then return on == true end
    end
    if C_GamePad and type(C_GamePad.IsEnabled) == "function" then
        local ok, on = pcall(C_GamePad.IsEnabled)
        if ok and on then return true end
    end
    local getBool = C_CVar and C_CVar.GetCVarBool
    if type(getBool) == "function" then
        local ok, on = pcall(getBool, "GamePadEnable")
        if ok and on then return true end
    end
    return false
end

local function inCombat() return InCombatLockdown and InCombatLockdown() end

do
    local ko = GetLocale and GetLocale() == "koKR"
    _G.BINDING_HEADER_BAYZUIPAD = "BayzUI"
    _G.BINDING_NAME_BAYZUI_PAD_FOCUS = ko and "게임패드: BayzUI 창으로 이동/돌아가기" or "Gamepad: move to / leave the BayzUI frames"
end
local function isSecret(v) return issecretvalue and issecretvalue(v) end

local function ask(f, method, ...)
    local fn = f and f[method]
    if type(fn) ~= "function" then return nil end
    local ok, v = pcall(fn, f, ...)
    if not ok or isSecret(v) then return nil end
    return v
end

local function visible(f) return ask(f, "IsVisible") == true end

local KNOWN_WINDOWS = {
    "BayzUIBagsWindow", "BayzUIBagsOptions",
    "BayzUIBestGearFrame", "BayzUIBestGearConfig", "BayzUIBestGearSearchFrame", "BayzUIBestGearDonate",
    "BayzUIBestGearCriteria", "BayzUIBestGearTryOn", "BayzUIBestGearExport",
    "BayzUITranslatorOptions", "BayzUITranslatorCopy",
    "BayzUIDruidFormsConfig", "BayzUIDruidFormsMenu", "BayzUIDruidFormsDonate",
    "BayzUI_DungeonGuideFrame", "BayzUI_DungeonGuideMapPanel", "BayzUI_DungeonGuideConfig", "BayzUI_DungeonGuideWingPicker", "BayzUI_DungeonGuideDonate",
    "BayzUI_DungeonGuideExport", "BayzUIDungeonEarningsHistory",
    "BayzUIErrorCatcherMain", "BayzUIErrorCatcherDonate",
    "BayzUIFlightMapFrame", "BayzUIFlightMapSettings", "BayzUIFlightMapWorldPopover", "BayzUIFlightMapConfirm", "BayzUIFlightMapDonate",
    "BayzUIFontChangerSettings", "BayzUIFontChangerFamily", "BayzUIFontChangerAdvanced", "BayzUIFontChangerTest",
    "BayzUIFrameMoverSettings", "BayzUIFrameMoverDonatePopup",
    "BayzUIGroupFinderMain", "BayzUIGroupFinderConfig", "BayzUIGroupFinderDonate",
    "BayzUIMapFinderPanel", "BayzUIMapFinderSettings", "BayzUIMapFinderDonate",
    "BayzUIMiniGamesWindow",
    "BayzUIProfessionsFrame", "BayzUIProfessionsSettings", "BayzUIProfessionsDonate",
    "BayzUIQuestSettings", "BayzUIQuestProgressWindow",
    "BayzUIShareWindow",
    "BayzUI_FishingWindow", "BayzUI_FishingMapLegend", "BayzUI_FishingConfig", "BayzUI_FishingDonate",
    "BayzUIBuffDispelSettings", "BayzUIBuffDispelSpellsByLevel", "BayzUIBuffDispelDonate",
    "BayzUITooltipConfig", "BayzUITooltipDonate",
    "BayzUIUnitFramesConfig", "BayzUIUnitFramesDonate",
    "BayzUIUtilityBarConfig", "BayzUIUtilityBarDonate",
    "BayzUIDataStatus", "BayzUIUF_RaidReadiness", "BayzUI_FishingLogWindow",
    "BayzUIFeatureHub", "BayzUISettingsBackupFrame",
}

local HUD_FRAMES = {
    "BayzUIQuest_TrackerFrame", "BayzUIQuestTodayIcon", "BayzUIUtilityBarFrame", "BayzUIBuffDispelBoard", "BayzUIDruidFormsBar",
    "BayzUI_DungeonGuideHUD", "BayzUI_DungeonGuideIcon", "BayzUI_FishingHUD", "BayzUI_FishingMinimapButton",
    "BayzUI_ErrorCatcherIcon", "BayzUI_GroupFinderIcon", "BayzUIBestGearLauncher", "BayzUITranslatorMinimapButton", "BayzUIReadoutMinimap",
    "BayzUIProfessionsQuickButton", "BayzUIFlightMapBar",

    "BayzUIQuestXPFrame", "BayzUIMapFinderRareCard", "BayzUIGroupFinderRepost",
}
lib.windows = lib.windows or {}
lib.stack = lib.stack or {}
lib.launchers = lib.launchers or setmetatable({}, { __mode = "k" })
lib.launcherMeta = lib.launcherMeta or setmetatable({}, { __mode = "k" })

local LAUNCHER_SIZE, LAUNCHER_GAP, LAUNCHER_SNAP_DIST = 36, 4, 36
local LAUNCHER_ORDER = {
    BayzUI_DungeonGuideIcon = 1,
    BayzUI_GroupFinderIcon = 2,
    BayzUIBestGearLauncher = 3,
    BayzUIQuestTodayIcon = 4,
    BayzUITranslatorMinimapButton = 5,
    BayzUI_FishingMinimapButton = 6,
    BayzUIReadoutMinimap = 7,
    BayzUI_ErrorCatcherIcon = 8,
}
local ACTION_BAR_CANDIDATES = {
    "MultiBarBottomLeft", "MultiBarBottomRight", "MainMenuBar", "MainActionBar",
    "StanceBarFrame", "StanceBar", "PetActionBarFrame", "PetActionBar",
    "MultiBarBottomLeftButton1", "MultiBarBottomRightButton1", "ActionButton1", "ActionButton12",
}
local defaultLayoutScheduled, pendingCombatLayout = false, false
local snapGlowFrame
local dockEventFrame

local function isUIParentLauncher(btn)
    local parent = ask(btn, "GetParent")
    return parent == nil or parent == UIParent
end

function lib.ToUIParentCoords(x, y, srcScale)
    if type(x) ~= "number" or type(y) ~= "number" then return nil, nil end
    local uEff = ask(UIParent, "GetEffectiveScale") or 1
    if uEff <= 0 then uEff = 1 end
    local sEff = (type(srcScale) == "number" and srcScale > 0) and srcScale or uEff
    local uLeft = ask(UIParent, "GetLeft") or 0
    local uBottom = ask(UIParent, "GetBottom") or 0
    return (x * sEff - uLeft * uEff) / uEff, (y * sEff - uBottom * uEff) / uEff
end

function lib.CenterInUIParent(frame)
    if type(frame) ~= "table" or type(frame.GetCenter) ~= "function" then return nil, nil end
    local ok, cx, cy = pcall(frame.GetCenter, frame)
    if not ok or isSecret(cx) or isSecret(cy) or type(cx) ~= "number" or type(cy) ~= "number" then return nil, nil end
    local eff = ask(frame, "GetEffectiveScale")
    if type(eff) ~= "number" or eff <= 0 then return nil, nil end
    return lib.ToUIParentCoords(cx, cy, eff)
end

local function computeDefaultDockOrigin()
    local uiW = ask(UIParent, "GetWidth") or 1920
    local uiH = ask(UIParent, "GetHeight") or 1080
    local uEff = ask(UIParent, "GetEffectiveScale") or 1
    if uiW < 100 then uiW = 1920 end
    if uiH < 100 then uiH = 1080 end
    if uEff <= 0 then uEff = 1 end
    local uBottom = ask(UIParent, "GetBottom") or 0
    local maxTop = nil
    local anchorX = uiW * 0.5
    for _, barName in ipairs(ACTION_BAR_CANDIDATES) do
        local bar = _G[barName]
        if type(bar) == "table" and ask(bar, "IsForbidden") ~= true and visible(bar) then
            local bTop = ask(bar, "GetTop")
            local bEff = ask(bar, "GetEffectiveScale")
            if type(bTop) == "number" and type(bEff) == "number" and bEff > 0 then
                local topUI = (bTop * bEff - uBottom * uEff) / uEff
                if topUI >= 24 and topUI <= uiH * 0.45 then
                    if not maxTop or topUI > maxTop then maxTop = topUI end
                end
            end
        end
    end
    local half = LAUNCHER_SIZE * 0.5
    local cy = (maxTop and (maxTop + 14) or 124) + half
    if cy < half + 4 then cy = half + 4 elseif cy > uiH - half - 4 then cy = uiH - half - 4 end
    return math.floor(anchorX + 0.5), math.floor(cy + 0.5)
end

local function ensureDockEvents()
    if type(CreateFrame) ~= "function" then return end
    local f = lib.__bzDockEventFrame or dockEventFrame
    if not f then
        f = CreateFrame("Frame")
        f:RegisterEvent("PLAYER_ENTERING_WORLD")
        f:RegisterEvent("UI_SCALE_CHANGED")
        f:RegisterEvent("DISPLAY_SIZE_CHANGED")
        f:RegisterEvent("PLAYER_REGEN_ENABLED")
        lib.__bzDockEventFrame = f
    else
        pcall(f.RegisterEvent, f, "PLAYER_REGEN_ENABLED")
    end
    dockEventFrame = f
    f:SetScript("OnEvent", function(_, event)
        if event == "PLAYER_REGEN_ENABLED" then
            if not pendingCombatLayout then return end
            pendingCombatLayout = false
            lib.LayoutDefaultLaunchers()
            return
        end
        if C_Timer and C_Timer.After then
            C_Timer.After(0.05, lib.LayoutDefaultLaunchers)
            C_Timer.After(0.3, lib.LayoutDefaultLaunchers)
        else
            lib.LayoutDefaultLaunchers()
        end
    end)
end

function lib.LayoutDefaultLaunchers()
    defaultLayoutScheduled = false
    if inCombat() then
        pendingCombatLayout = true
        return
    end
    local list, customs = {}, {}
    for btn in pairs(lib.launchers) do
        if not btn.dragging and not btn.moving and ask(btn, "IsShown") == true then
            local name = ask(btn, "GetName") or ""
            local order = LAUNCHER_ORDER[name] or 999
            if btn.__bzDefaultDock then
                list[#list + 1] = { btn = btn, name = name, order = order }
            elseif isUIParentLauncher(btn) then
                local ux, uy = lib.CenterInUIParent(btn)
                if type(ux) == "number" and type(uy) == "number" then
                    customs[#customs + 1] = { btn = btn, name = name, order = order, x = ux, y = uy }
                end
            end
        end
    end
    if #list == 0 then return end
    table.sort(list, function(a, b)
        if a.order ~= b.order then return a.order < b.order end
        return a.name < b.name
    end)
    local uiW = ask(UIParent, "GetWidth") or 1920
    local uiH = ask(UIParent, "GetHeight") or 1080
    if uiW < 100 then uiW = 1920 end
    if uiH < 100 then uiH = 1080 end
    local half = LAUNCHER_SIZE * 0.5
    local step = LAUNCHER_SIZE + LAUNCHER_GAP
    local function placeBtn(b, px, py)
        if ask(b, "GetParent") ~= UIParent then
            pcall(b.SetParent, b, UIParent)
            pcall(b.SetScale, b, 1)
        end
        pcall(b.ClearAllPoints, b)
        pcall(b.SetPoint, b, "CENTER", UIParent, "BOTTOMLEFT", px, py)
    end

    if #customs > 0 then
        local tol = 8.0
        local clusters, visited = {}, {}
        for i = 1, #customs do
            if not visited[i] then
                visited[i] = true
                local queue, head = { customs[i] }, 1
                while head <= #queue do
                    local cur = queue[head]
                    head = head + 1
                    for j = 1, #customs do
                        if not visited[j] then
                            local cand = customs[j]
                            local dx, dy = abs(cand.x - cur.x), abs(cand.y - cur.y)
                            if (abs(dx - step) <= tol and dy <= tol)
                                or (abs(dy - step) <= tol and dx <= tol) then
                                visited[j] = true
                                queue[#queue + 1] = cand
                            end
                        end
                    end
                end
                clusters[#clusters + 1] = queue
            end
        end

        local bestCluster, bestRow, bestOrder
        for _, cl in ipairs(clusters) do
            local rows = {}
            local minOrd = 9999
            for _, node in ipairs(cl) do
                if node.order < minOrd then minOrd = node.order end
                local added = false
                for _, row in ipairs(rows) do
                    if abs(node.y - row.y) <= tol then
                        row.nodes[#row.nodes + 1] = node
                        added = true
                        break
                    end
                end
                if not added then
                    rows[#rows + 1] = { y = node.y, nodes = { node } }
                end
            end
            table.sort(rows, function(a, b)
                if #a.nodes ~= #b.nodes then return #a.nodes > #b.nodes end
                local ya, yb = math.floor(a.y + 0.5), math.floor(b.y + 0.5)
                if ya ~= yb then return ya > yb end
                return a.y > b.y
            end)
            local rowNodes = rows[1].nodes
            table.sort(rowNodes, function(a, b)
                if a.x ~= b.x then return a.x < b.x end
                return a.order < b.order
            end)
            if not bestCluster
                or #cl > #bestCluster
                or (#cl == #bestCluster and #rowNodes > #bestRow)
                or (#cl == #bestCluster and #rowNodes == #bestRow and minOrd < bestOrder) then
                bestCluster, bestRow, bestOrder = cl, rowNodes, minOrd
            end
        end

        local leftX = math.floor(bestRow[1].x + 0.5)
        local rightX = math.floor(bestRow[#bestRow].x + 0.5)
        local rowY = math.floor(bestRow[#bestRow].y + 0.5)
        if rowY < half + 4 then rowY = half + 4 elseif rowY > uiH - half - 4 then rowY = uiH - half - 4 end

        local occupied = {}
        for _, c in ipairs(customs) do
            occupied[#occupied + 1] = { x = c.x, y = c.y }
        end
        local function slotFree(px, py)
            if px < half + 4 or px > uiW - half - 4 or py < half + 4 or py > uiH - half - 4 then return false end
            for _, o in ipairs(occupied) do
                if abs(px - o.x) < step - 0.5 and abs(py - o.y) < step - 0.5 then return false end
            end
            return true
        end

        local fitsRight = true
        for i = 1, #list do
            if not slotFree(rightX + i * step, rowY) then fitsRight = false; break end
        end
        if fitsRight then
            for i, item in ipairs(list) do
                placeBtn(item.btn, rightX + i * step, rowY)
            end
            return
        end

        local fitsLeft = true
        for i = 1, #list do
            if not slotFree(leftX - (#list - i + 1) * step, rowY) then fitsLeft = false; break end
        end
        if fitsLeft then
            for i, item in ipairs(list) do
                placeBtn(item.btn, leftX - (#list - i + 1) * step, rowY)
            end
            return
        end

        local defX, defY = computeDefaultDockOrigin()
        for idx, item in ipairs(list) do
            local chosenX, chosenY
            for k = 1, 16 do
                if slotFree(rightX + k * step, rowY) then chosenX, chosenY = rightX + k * step, rowY; break end
            end
            if not chosenX then
                for k = 1, 16 do
                    if slotFree(leftX - k * step, rowY) then chosenX, chosenY = leftX - k * step, rowY; break end
                end
            end
            if not chosenX then
                for _, dy in ipairs({ -step, step }) do
                    local py = rowY + dy
                    for k = 0, 16 do
                        if slotFree(leftX + k * step, py) then chosenX, chosenY = leftX + k * step, py; break end
                    end
                    if chosenX then break end
                    for k = 1, 16 do
                        if slotFree(leftX - k * step, py) then chosenX, chosenY = leftX - k * step, py; break end
                    end
                    if chosenX then break end
                end
            end
            if not chosenX then
                chosenX = math.max(half + 4, math.min(uiW - half - 4, defX + (idx - 1) * step))
                chosenY = defY
            end
            placeBtn(item.btn, chosenX, chosenY)
            occupied[#occupied + 1] = { x = chosenX, y = chosenY }
        end
        return
    end

    local cx, cy = computeDefaultDockOrigin()
    local allFirst = true
    for _, item in ipairs(list) do
        if not item.btn.__bzFirstLayout then allFirst = false break end
    end
    if allFirst then cx, cy = cx - 197, math.max(cy, 147) end
    local totalW = (#list - 1) * step
    local startX = math.floor(cx - totalW * 0.5 + 0.5)
    if startX < half + 4 then startX = half + 4 end
    if startX + totalW > uiW - half - 4 then startX = math.max(half + 4, math.floor(uiW - half - 4 - totalW)) end
    for i, item in ipairs(list) do
        placeBtn(item.btn, startX + (i - 1) * step, cy)
    end
end

local function scheduleDefaultLayout()
    if defaultLayoutScheduled then return end
    defaultLayoutScheduled = true
    if C_Timer and C_Timer.After then
        C_Timer.After(0.05, lib.LayoutDefaultLaunchers)
    else
        lib.LayoutDefaultLaunchers()
    end
end

-- firstLayout: the button belongs to an addon installed for the first time; the row moves only when all of them do.
function lib.PlaceLauncherDefault(btn, firstLayout)
    if type(btn) ~= "table" then return end
    btn.__bzDefaultDock = true
    if firstLayout ~= nil then btn.__bzFirstLayout = firstLayout and true or false end
    if ask(btn, "GetParent") ~= UIParent then
        pcall(btn.SetParent, btn, UIParent)
        pcall(btn.SetScale, btn, 1)
    end
    ensureDockEvents()
    lib.LayoutDefaultLaunchers()
    scheduleDefaultLayout()
end

function lib.MarkLauncherCustom(btn)
    if type(btn) ~= "table" then return end
    btn.__bzDefaultDock = false
    if not btn.dragging and not btn.moving then
        for other in pairs(lib.launchers) do
            if other ~= btn and other.__bzDefaultDock then
                scheduleDefaultLayout()
                break
            end
        end
    end
end

function lib.ResetAllLaunchers()
    for btn in pairs(lib.launchers) do
        btn.__bzDefaultDock = true
        local meta = lib.launcherMeta[btn]
        if meta and type(meta.reset) == "function" then
            pcall(meta.reset)
        end
    end
    lib.LayoutDefaultLaunchers()
    scheduleDefaultLayout()
end

local function ensureSnapGlow()
    if snapGlowFrame then return snapGlowFrame end
    if type(CreateFrame) ~= "function" or not UIParent then return nil end
    local f = CreateFrame("Frame", nil, UIParent)
    f:SetFrameStrata("TOOLTIP")
    f:EnableMouse(false)
    f:Hide()
    local function edge()
        local t = f:CreateTexture(nil, "OVERLAY")
        t:SetColorTexture(0.42, 0.90, 0.98, 0.95)
        return t
    end
    local top, bot, lft, rgt = edge(), edge(), edge(), edge()
    top:SetPoint("TOPLEFT", -2, 2); top:SetPoint("TOPRIGHT", 2, 2); top:SetHeight(2)
    bot:SetPoint("BOTTOMLEFT", -2, -2); bot:SetPoint("BOTTOMRIGHT", 2, -2); bot:SetHeight(2)
    lft:SetPoint("TOPLEFT", -2, 2); lft:SetPoint("BOTTOMLEFT", -2, -2); lft:SetWidth(2)
    rgt:SetPoint("TOPRIGHT", 2, 2); rgt:SetPoint("BOTTOMRIGHT", 2, -2); rgt:SetWidth(2)
    snapGlowFrame = f
    return f
end

local function showSnapGlow(x, y, minDX, maxDX, minDY, maxDY)
    local f = ensureSnapGlow()
    if not f then return end
    local half = LAUNCHER_SIZE * 0.5
    local x0 = x + (minDX or 0) - half
    local x1 = x + (maxDX or 0) + half
    local y0 = y + (minDY or 0) - half
    local y1 = y + (maxDY or 0) + half
    f:ClearAllPoints()
    f:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", x0, y0)
    f:SetSize(math.max(LAUNCHER_SIZE, x1 - x0), math.max(LAUNCHER_SIZE, y1 - y0))
    f:Show()
end

local function hideSnapGlow()
    if snapGlowFrame then snapGlowFrame:Hide() end
end

local findLauncherCluster
local isFirstInCluster

function lib.RegisterLauncher(btn, trimPx, optsOrSave)
    if type(btn) ~= "table" then return end
    lib.launchers[btn] = true
    if type(optsOrSave) == "function" then
        lib.launcherMeta[btn] = { save = optsOrSave }
    elseif type(optsOrSave) == "table" then
        lib.launcherMeta[btn] = optsOrSave
    elseif not lib.launcherMeta[btn] then
        lib.launcherMeta[btn] = {}
    end
    if btn.SetSize then pcall(btn.SetSize, btn, LAUNCHER_SIZE, LAUNCHER_SIZE) end
    if btn.SetScale then pcall(btn.SetScale, btn, 1) end
    if btn.SetDontSavePosition then pcall(btn.SetDontSavePosition, btn, true) end
    if btn.SetUserPlaced then pcall(btn.SetUserPlaced, btn, false) end
    local trim = tonumber(trimPx) or 1
    local lo, hi = trim / 64, (64 - trim) / 64
    local icon = btn.icon or btn.art
    if icon and icon.SetTexCoord then pcall(icon.SetTexCoord, icon, lo, hi, lo, hi) end
    local hl = btn.hl or (btn.GetHighlightTexture and btn:GetHighlightTexture())
    if hl and hl.SetTexCoord then pcall(hl.SetTexCoord, hl, lo, hi, lo, hi) end
    if not btn.__bzDockHooks and type(btn.HookScript) == "function" then
        btn.__bzDockHooks = true
        pcall(btn.HookScript, btn, "OnShow", function(self)
            if self.__bzDefaultDock then
                lib.LayoutDefaultLaunchers()
                scheduleDefaultLayout()
            elseif not self.dragging and not self.moving then
                for other in pairs(lib.launchers) do
                    if other ~= self and other.__bzDefaultDock then
                        scheduleDefaultLayout()
                        break
                    end
                end
            end
        end)
        pcall(btn.HookScript, btn, "OnHide", function(self)
            if (self.dragging or self.moving) and self.__bzDragState then
                lib.EndLauncherDrag(self)
            end
            if self.__bzDefaultDock then scheduleDefaultLayout() end
        end)
    end
    if not lib.__bzTipHooked and GameTooltip and type(GameTooltip.HookScript) == "function" then
        lib.__bzTipHooked = true
        local function hasDockLine(tip)
            local n = ask(tip, "NumLines")
            if type(n) ~= "number" or n <= 0 then return false end
            local prefix = ask(tip, "GetName") or "GameTooltip"
            for i = 1, n do
                local fs = rawget(_G, prefix .. "TextLeft" .. i)
                local txt = fs and ask(fs, "GetText")
                if type(txt) == "string"
                    and (txt:find("자석 정렬", 1, true) or txt:find("Magnet docked", 1, true)) then
                    return true
                end
            end
            return false
        end
        pcall(GameTooltip.HookScript, GameTooltip, "OnShow", function(tip)
            if tip.__bzDockTipGuard then return end
            local owner = ask(tip, "GetOwner")
            if not (owner and lib.launchers[owner]) or owner.dragging then return end
            local function appendDockLine()
                if tip.__bzDockTipGuard or ask(tip, "IsShown") ~= true then return end
                if ask(tip, "GetOwner") ~= owner or owner.dragging then return end
                if hasDockLine(tip) then return end
                local cluster = findLauncherCluster and findLauncherCluster(owner)
                if not cluster or #cluster <= 1 then return end
                local ko = GetLocale and GetLocale() == "koKR"
                tip.__bzDockTipGuard = true
                if isFirstInCluster and isFirstInCluster(cluster[1], cluster) then
                    pcall(
                        tip.AddLine,
                        tip,
                        ko and ("자석 정렬 (" .. #cluster .. "개) · 드래그: 전체 이동 · Shift+드래그: 분리")
                            or ("Magnet docked (" .. #cluster .. ") · Drag: move all · Shift+Drag: detach"),
                        0.42, 0.88, 0.96, true
                    )
                else
                    pcall(
                        tip.AddLine,
                        tip,
                        ko and "자석 정렬됨 · 첫 번째 아이콘 드래그: 전체 이동 · 드래그: 분리/정렬"
                            or "Magnet docked · Drag 1st icon to move all · Drag: detach/snap",
                        0.58, 0.78, 0.84, true
                    )
                end
                pcall(tip.Show, tip)
                tip.__bzDockTipGuard = nil
            end
            appendDockLine()
        end)
    end
    ensureDockEvents()
end

function lib.SnapLauncher(self, x, y, excludeSet)
    if type(x) ~= "number" or type(y) ~= "number" then return x, y, false end
    if IsShiftKeyDown and IsShiftKeyDown() then return x, y, false end
    local uiW = ask(UIParent, "GetWidth") or 1920
    local uiH = ask(UIParent, "GetHeight") or 1080
    local uScale = ask(UIParent, "GetEffectiveScale") or 1
    if uiW <= 100 or uiH <= 100 or uScale <= 0 then return x, y, false end
    local half = LAUNCHER_SIZE * 0.5
    local step = LAUNCHER_SIZE + LAUNCHER_GAP
    if x < half then x = half elseif x > uiW - half then x = uiW - half end
    if y < half then y = half elseif y > uiH - half then y = uiH - half end
    local points = {}
    for other in pairs(lib.launchers) do
        if other ~= self and not (excludeSet and excludeSet[other])
            and not other.dragging and not other.moving
            and ask(other, "IsShown") == true and visible(other)
            and isUIParentLauncher(other) then
            local a, b = lib.CenterInUIParent(other)
            if type(a) == "number" and type(b) == "number" then
                points[#points + 1] = { math.floor(a + 0.5), math.floor(b + 0.5) }
            end
        end
    end
    if #points == 0 then return x, y, false end
    local best, bx, by
    local maxSnapSq = LAUNCHER_SNAP_DIST * LAUNCHER_SNAP_DIST
    local function consider(a, b)
        if a < half or b < half or a > uiW - half or b > uiH - half then return end
        local d = (a - x) * (a - x) + (b - y) * (b - y)
        if d > maxSnapSq then return end
        if best and (d > best or (d == best and (a < bx or (a == bx and b <= by)))) then return end
        for _, p in ipairs(points) do
            if abs(a - p[1]) < step - 0.5 and abs(b - p[2]) < step - 0.5 then return end
        end
        best, bx, by = d, a, b
    end
    for _, p in ipairs(points) do
        consider(p[1] + step, p[2])
        consider(p[1] - step, p[2])
        consider(p[1], p[2] + step)
        consider(p[1], p[2] - step)
    end
    if bx and by then return bx, by, true end
    return x, y, false
end

findLauncherCluster = function(seed)
    local step = LAUNCHER_SIZE + LAUNCHER_GAP
    local tol = 8.0
    if not isUIParentLauncher(seed) then
        local sx, sy = lib.CenterInUIParent(seed)
        return { { btn = seed, x = sx or 0, y = sy or 0 } }
    end
    local active = {}
    for other in pairs(lib.launchers) do
        if other == seed or (ask(other, "IsShown") == true and visible(other)
            and isUIParentLauncher(other) and not other.dragging and not other.moving) then
            local ux, uy = lib.CenterInUIParent(other)
            if type(ux) == "number" and type(uy) == "number" then
                active[#active + 1] = { btn = other, x = ux, y = uy }
            end
        end
    end
    local seedNode
    for _, n in ipairs(active) do
        if n.btn == seed then seedNode = n; break end
    end
    if not seedNode then return { { btn = seed, x = 0, y = 0 } } end
    local visited = { [seed] = true }
    local queue = { seedNode }
    local head = 1
    while head <= #queue do
        local cur = queue[head]
        head = head + 1
        for _, cand in ipairs(active) do
            if not visited[cand.btn] then
                local dx, dy = abs(cand.x - cur.x), abs(cand.y - cur.y)
                if (abs(dx - step) <= tol and dy <= tol) or (abs(dy - step) <= tol and dx <= tol) then
                    visited[cand.btn] = true
                    queue[#queue + 1] = cand
                end
            end
        end
    end
    return queue
end

isFirstInCluster = function(seedNode, cluster)
    if #cluster <= 1 then return false end
    local step = LAUNCHER_SIZE + LAUNCHER_GAP
    local bx, by = seedNode.x, seedNode.y
    for _, n in ipairs(cluster) do
        if n.btn ~= seedNode.btn then
            if (n.x <= bx - step * 0.5 and abs(n.y - by) <= 12)
                or (n.y >= by + step * 0.5 and abs(n.x - bx) <= 12) then
                return false
            end
        end
    end

    local best = seedNode
    for _, n in ipairs(cluster) do
        if n.btn ~= best.btn then
            local hasPrev = false
            for _, m in ipairs(cluster) do
                if m.btn ~= n.btn then
                    if (m.x <= n.x - step * 0.5 and abs(m.y - n.y) <= 12)
                        or (m.y >= n.y + step * 0.5 and abs(m.x - n.x) <= 12) then
                        hasPrev = true
                        break
                    end
                end
            end
            if not hasPrev then
                if (n.y > best.y + 12) or (abs(n.y - best.y) <= 12 and n.x < best.x - 1) then
                    best = n
                end
            end
        end
    end
    return best.btn == seedNode.btn
end

local function snapGroupAt(btn, sx, sy, state)
    if IsShiftKeyDown and IsShiftKeyDown() then return sx, sy, false end
    local uiW = ask(UIParent, "GetWidth") or 1920
    local uiH = ask(UIParent, "GetHeight") or 1080
    local half = LAUNCHER_SIZE * 0.5
    local step = LAUNCHER_SIZE + LAUNCHER_GAP
    local points = {}
    for other in pairs(lib.launchers) do
        if not state.excludeSet[other]
            and not other.dragging and not other.moving
            and ask(other, "IsShown") == true and visible(other)
            and isUIParentLauncher(other) then
            local ox, oy = lib.CenterInUIParent(other)
            if type(ox) == "number" and type(oy) == "number" then
                points[#points + 1] = { math.floor(ox + 0.5), math.floor(oy + 0.5) }
            end
        end
    end
    if #points == 0 then return sx, sy, false end

    local members = { { dx = 0, dy = 0 } }
    for _, f in ipairs(state.followers) do members[#members + 1] = { dx = f.dx, dy = f.dy } end

    local maxSnapSq = LAUNCHER_SNAP_DIST * LAUNCHER_SNAP_DIST
    local offsets = { { step, 0 }, { -step, 0 }, { 0, step }, { 0, -step } }
    local bestDist, bestSX, bestSY
    for _, m in ipairs(members) do
        local mx, my = sx + m.dx, sy + m.dy
        for _, p in ipairs(points) do
            for _, off in ipairs(offsets) do
                local tx, ty = p[1] + off[1], p[2] + off[2]
                local d = (tx - mx) * (tx - mx) + (ty - my) * (ty - my)
                if d <= maxSnapSq and (not bestDist or d < bestDist) then
                    local candSX, candSY = tx - m.dx, ty - m.dy
                    local valid = true
                    for _, chk in ipairs(members) do
                        local px, py = candSX + chk.dx, candSY + chk.dy
                        if px < half or py < half or px > uiW - half or py > uiH - half then
                            valid = false
                            break
                        end
                        for _, q in ipairs(points) do
                            if abs(px - q[1]) < step - 0.5 and abs(py - q[2]) < step - 0.5 then
                                valid = false
                                break
                            end
                        end
                        if not valid then break end
                    end
                    if valid then
                        bestDist, bestSX, bestSY = d, candSX, candSY
                    end
                end
            end
        end
    end
    if bestSX and bestSY then return bestSX, bestSY, true end
    return sx, sy, false
end

function lib.BeginLauncherDrag(btn)
    if type(btn) ~= "table" or not GetCursorPosition then return end
    if GameTooltip then GameTooltip:Hide() end
    if btn.SetScale then pcall(btn.SetScale, btn, 1) end
    local rawX, rawY = GetCursorPosition()
    if isSecret(rawX) or isSecret(rawY) or not rawX or not rawY then return end
    local cx, cy = lib.ToUIParentCoords(rawX, rawY, 1)
    local bx, by = lib.CenterInUIParent(btn)
    local okC, rawCenterX, rawCenterY = pcall(btn.GetCenter, btn)
    if not okC or isSecret(rawCenterX) or isSecret(rawCenterY) then rawCenterX, rawCenterY = nil, nil end
    local bEff = ask(btn, "GetEffectiveScale") or 1

    local cluster = findLauncherCluster(btn)
    local seedNode = cluster[1]
    local moveGroup = (not (IsShiftKeyDown and IsShiftKeyDown())) and isFirstInCluster(seedNode, cluster)

    local followers = {}
    local excludeSet = { [btn] = true }
    local minDX, maxDX, minDY, maxDY = 0, 0, 0, 0

    if moveGroup and bx and by then
        if ask(btn, "GetParent") ~= UIParent then
            btn:SetParent(UIParent)
            btn:SetScale(1)
        end
        for i = 2, #cluster do
            local n = cluster[i]
            local fBtn = n.btn
            excludeSet[fBtn] = true
            local rdx = math.floor((n.x - bx) + 0.5)
            local rdy = math.floor((n.y - by) + 0.5)
            if rdx < minDX then minDX = rdx end
            if rdx > maxDX then maxDX = rdx end
            if rdy < minDY then minDY = rdy end
            if rdy > maxDY then maxDY = rdy end
            fBtn.dragging = true
            fBtn.moving = true
            if ask(fBtn, "GetParent") ~= UIParent then
                fBtn:SetParent(UIParent)
                fBtn:SetScale(1)
            end
            followers[#followers + 1] = { btn = fBtn, dx = rdx, dy = rdy }
        end
    end

    btn.dragging = true
    btn.moving = true
    btn.__bzDragState = {
        grabDX = (bx and cx) and (bx - cx) or 0,
        grabDY = (by and cy) and (by - cy) or 0,
        grabPhysX = (rawCenterX and bEff > 0) and (rawCenterX * bEff - rawX) or 0,
        grabPhysY = (rawCenterY and bEff > 0) and (rawCenterY * bEff - rawY) or 0,
        followers = followers,
        excludeSet = excludeSet,
        minDX = minDX, maxDX = maxDX, minDY = minDY, maxDY = maxDY,
        docked = false,
    }
    btn:SetScript("OnUpdate", lib.UpdateLauncherDrag)
end

function lib.UpdateLauncherDrag(btn)
    local state = type(btn) == "table" and btn.__bzDragState
    if not state or not GetCursorPosition then return end
    local rawX, rawY = GetCursorPosition()
    if isSecret(rawX) or isSecret(rawY) or not rawX or not rawY then return end

    local meta = lib.launcherMeta[btn]
    if #state.followers == 0 and meta and type(meta.dockMinimap) == "function" then
        local ok, docked = pcall(meta.dockMinimap, rawX + state.grabPhysX, rawY + state.grabPhysY)
        if ok and docked then
            state.docked = true
            hideSnapGlow()
            return
        end
    end
    state.docked = false
    if ask(btn, "GetParent") ~= UIParent then
        btn:SetParent(UIParent)
        btn:SetScale(1)
    end

    local cx, cy = lib.ToUIParentCoords(rawX, rawY, 1)
    if not (cx and cy) then return end
    local nx, ny = cx + state.grabDX, cy + state.grabDY
    local uiW = ask(UIParent, "GetWidth") or 1920
    local uiH = ask(UIParent, "GetHeight") or 1080
    if uiW < 100 then uiW = 1920 end
    if uiH < 100 then uiH = 1080 end
    local half = LAUNCHER_SIZE * 0.5
    local loX, hiX = half - state.minDX, uiW - half - state.maxDX
    local loY, hiY = half - state.minDY, uiH - half - state.maxDY
    if loX > hiX then loX, hiX = half, uiW - half end
    if loY > hiY then loY, hiY = half, uiH - half end
    if nx < loX then nx = loX elseif nx > hiX then nx = hiX end
    if ny < loY then ny = loY elseif ny > hiY then ny = hiY end

    local drawX, drawY, snapped = nx, ny, false
    if #state.followers == 0 then
        local sx, sy, didSnap = lib.SnapLauncher(btn, nx, ny, state.excludeSet)
        if didSnap then drawX, drawY, snapped = sx, sy, true end
    else
        local sx, sy, didSnap = snapGroupAt(btn, nx, ny, state)
        if didSnap then drawX, drawY, snapped = sx, sy, true end
    end

    btn:ClearAllPoints()
    btn:SetPoint("CENTER", UIParent, "BOTTOMLEFT", drawX, drawY)
    for _, f in ipairs(state.followers) do
        f.btn:ClearAllPoints()
        f.btn:SetPoint("CENTER", UIParent, "BOTTOMLEFT", drawX + f.dx, drawY + f.dy)
    end
    if snapped then
        showSnapGlow(drawX, drawY, state.minDX, state.maxDX, state.minDY, state.maxDY)
    elseif #state.followers > 0 then
        showSnapGlow(drawX, drawY, state.minDX, state.maxDX, state.minDY, state.maxDY)
    else
        hideSnapGlow()
    end
end

function lib.EndLauncherDrag(btn)
    if type(btn) ~= "table" then return end
    btn:SetScript("OnUpdate", nil)
    hideSnapGlow()
    if btn.StopMovingOrSizing then pcall(btn.StopMovingOrSizing, btn) end
    if btn.SetUserPlaced then pcall(btn.SetUserPlaced, btn, false) end
    local state = btn.__bzDragState
    btn.__bzDragState = nil
    local followers = state and state.followers or {}

    if state and not state.docked then
        local ux, uy = lib.CenterInUIParent(btn)
        if ux and uy then
            local sx, sy = math.floor(ux + 0.5), math.floor(uy + 0.5)
            if #followers == 0 then
                sx, sy = lib.SnapLauncher(btn, sx, sy, state.excludeSet)
            else
                sx, sy = snapGroupAt(btn, sx, sy, state)
            end
            sx, sy = math.floor(sx + 0.5), math.floor(sy + 0.5)
            btn.__bzDefaultDock = false
            btn:ClearAllPoints()
            btn:SetPoint("CENTER", UIParent, "BOTTOMLEFT", sx, sy)
            local meta = lib.launcherMeta[btn]
            if meta and type(meta.save) == "function" then pcall(meta.save, sx, sy) end
            for _, f in ipairs(followers) do
                local fx, fy = sx + f.dx, sy + f.dy
                f.btn.__bzDefaultDock = false
                f.btn:ClearAllPoints()
                f.btn:SetPoint("CENTER", UIParent, "BOTTOMLEFT", fx, fy)
                local fMeta = lib.launcherMeta[f.btn]
                if fMeta and type(fMeta.save) == "function" then pcall(fMeta.save, fx, fy) end
            end
        end
    elseif state and state.docked then
        btn.__bzDefaultDock = false
    end

    local function clearFlags()
        btn.dragging = false
        btn.moving = false
        for _, f in ipairs(followers) do
            f.btn.dragging = false
            f.btn.moving = false
        end
    end
    if C_Timer and C_Timer.After then
        C_Timer.After(0, clearFlags)
    else
        clearFlags()
    end
end

if next(lib.launchers) ~= nil then
    ensureDockEvents()
    scheduleDefaultLayout()
end

function lib.RegisterWindow(frame, options)
    if type(frame) ~= "table" or type(frame.HookScript) ~= "function" or lib.windows[frame] then return end
    lib.windows[frame] = type(options) == "table" and options or {}
    if lib.EnsureWindowResizeGrip then pcall(lib.EnsureWindowResizeGrip, frame) end
    frame:HookScript("OnShow", function(f)
        if lib.EnsureWindowResizeGrip then pcall(lib.EnsureWindowResizeGrip, f) end
        if lib.OnWindowShown then pcall(lib.OnWindowShown, f) end
    end)
    frame:HookScript("OnHide", function(f) if lib.OnWindowHidden then pcall(lib.OnWindowHidden, f) end end)
    if visible(frame) then lib.OnWindowShown(frame) end
end

function lib.RegisterKnownWindows()
    for _, name in ipairs(KNOWN_WINDOWS) do
        local f = _G[name]
        if type(f) == "table" and not lib.windows[f] then lib.RegisterWindow(f) end
    end
end

local function makeHighlight()
    local hl = CreateFrame("Frame", nil, UIParent)
    hl:SetFrameStrata("TOOLTIP")
    hl:EnableMouse(false)
    hl.edges = {}
    for i = 1, 4 do
        local t = hl:CreateTexture(nil, "OVERLAY")
        t:SetColorTexture(1, 0.82, 0, 0.95)
        hl.edges[i] = t
    end
    local e = hl.edges
    e[1]:SetPoint("TOPLEFT"); e[1]:SetPoint("TOPRIGHT"); e[1]:SetHeight(2)
    e[2]:SetPoint("BOTTOMLEFT"); e[2]:SetPoint("BOTTOMRIGHT"); e[2]:SetHeight(2)
    e[3]:SetPoint("TOPLEFT"); e[3]:SetPoint("BOTTOMLEFT"); e[3]:SetWidth(2)
    e[4]:SetPoint("TOPRIGHT"); e[4]:SetPoint("BOTTOMRIGHT"); e[4]:SetWidth(2)
    hl:Hide()
    return hl
end

local MAX_TARGETS = 400

local function rectOf(f)
    local ok, l, b, w, h = pcall(f.GetRect, f)
    if not ok or not (l and b and w and h) or isSecret(l) or isSecret(b) or isSecret(w) or isSecret(h) then return nil end
    local s = ask(f, "GetEffectiveScale")
    if not s then return nil end
    return l * s, b * s, w * s, h * s
end

local function isTarget(f)
    if not (ask(f, "IsObjectType", "Button") or ask(f, "IsObjectType", "CheckButton") or ask(f, "IsObjectType", "Slider")) then
        return false
    end
    if f.IsMouseEnabled and ask(f, "IsMouseEnabled") ~= true then return false end
    if f.IsEnabled and ask(f, "IsEnabled") == false then return false end
    local _, _, w, h = rectOf(f)
    return w ~= nil and w >= 6 and h >= 6
end

local function collect(frame, out, depth, wl, wb, wr, wt)
    if depth > 14 or #out >= MAX_TARGETS then return end
    local children = { pcall(frame.GetChildren, frame) }
    for i = 2, #children do
        local child = children[i]
        if type(child) == "table" and visible(child) then
            local l, b, w, h = rectOf(child)
            if l and isTarget(child) then
                local cx, cy = l + w / 2, b + h / 2

                if cx >= wl and cx <= wr and cy >= wb and cy <= wt then
                    out[#out + 1] = { frame = child, x = cx, y = cy }
                end
            end
            collect(child, out, depth + 1, wl, wb, wr, wt)
        end
    end
end

local function addFrameTargets(window, out)
    local l, b, w, h = rectOf(window)
    if not l then return end
    if isTarget(window) then
        out[#out + 1] = { frame = window, x = l + w / 2, y = b + h / 2 }
    end
    collect(window, out, 0, l, b, l + w, b + h)
end

local addMapDock, onMap

local function targetsOf(window)
    local out = {}
    addFrameTargets(window, out)

    if onMap(window) then addMapDock(out) end
    return out
end

addMapDock = function(out)
    if not visible(_G.WorldMapFrame) then return end
    local dock = _G.BayzUIWorldMapDock
    if type(dock) ~= "table" or type(dock.items) ~= "table" then return end
    for _, entry in pairs(dock.items) do
        local btn = type(entry) == "table" and entry.button
        if type(btn) == "table" and visible(btn) then
            local l, b, w, h = rectOf(btn)
            if l then out[#out + 1] = { frame = btn, x = l + w / 2, y = b + h / 2 } end
        end
    end
end

onMap = function(frame)
    local map = _G.WorldMapFrame
    local f = frame
    for _ = 1, 12 do
        if not f then return false end
        if f == map then return true end
        f = ask(f, "GetParent")
    end
    return false
end

local function hudTargets()
    local out = {}
    addMapDock(out)
    for _, name in ipairs(HUD_FRAMES) do
        local f = _G[name]
        if type(f) == "table" and visible(f) then addFrameTargets(f, out) end
    end
    return out
end

local function topWindow()
    for i = #lib.stack, 1, -1 do
        local f = lib.stack[i]
        if visible(f) then return f end
        table.remove(lib.stack, i)
    end
    return nil
end

local function callScript(f, script)
    local fn = f and f.GetScript and f:GetScript(script)
    if fn then pcall(fn, f) end
end

local NAV_KEYS = { "PADDUP", "PADDDOWN", "PADDLEFT", "PADDRIGHT", "PAD2", "PADLSHOULDER", "PADRSHOULDER", "PADBACK" }

local function isItemButton(f)
    if ask(f, "IsObjectType", "ItemButton") then return true end
    return type(f) == "table" and (type(f.GetBagID) == "function" or type(f.GetSlotAndBagID) == "function")
end

local function clickedByBinding(f)
    return ask(f, "IsProtected") == true or isItemButton(f)
end

local function bindingName(f)
    local name = ask(f, "GetName")
    if type(name) == "string" and _G[name] == f then return name end
    return nil
end

local function keyButton()
    if lib.keyButton then return lib.keyButton end
    local b = CreateFrame("Button", "BayzUIPadNavKey", UIParent)
    b:SetSize(1, 1)
    b:SetPoint("TOPLEFT")

    b:EnableMouse(false)
    b:RegisterForClicks("AnyDown")
    b:SetScript("OnClick", function(_, key)
        if lib.OnButton then pcall(lib.OnButton, key) end
    end)
    lib.keyButton = b
    return b
end

local function bindSecure(target)
    local nav = lib.nav
    if not nav or inCombat() or not (ClearOverrideBindings and SetOverrideBindingClick) then return end
    pcall(ClearOverrideBindings, nav)
    local name = target and clickedByBinding(target) and bindingName(target)
    if type(name) == "string" then
        keyButton()
        for _, key in ipairs(NAV_KEYS) do
            pcall(SetOverrideBindingClick, nav, true, key, "BayzUIPadNavKey", key)
        end
        pcall(SetOverrideBindingClick, nav, true, "PAD1", name, "LeftButton")
        pcall(SetOverrideBindingClick, nav, true, "PAD3", name, "RightButton")
        pcall(nav.EnableGamePadButton, nav, false)
        lib.boundSecure = true
        return
    end
    lib.boundSecure = false
    if lib.nav:IsShown() and (lib.hudMode or #lib.stack > 0) then
        pcall(nav.EnableGamePadButton, nav, true)
    end
end

local HINTS = {
    koKR = { select = "선택", use = "사용", right = "오른쪽 클릭", scroll = "스크롤", close = "닫기", back = "돌아가기", move = "이동" },
    enUS = { select = "Select", use = "Use", right = "Right-click", scroll = "Scroll", close = "Close", back = "Back", move = "Move" },
}
local function hintText(key)
    local set = HINTS[(GetLocale and GetLocale()) or "enUS"] or HINTS.enUS
    return set[key] or HINTS.enUS[key]
end

local MAKER_STYLE = { [0x045E] = "ltr", [0x054C] = "shp", [0x057E] = "rev" }
local GAME_LABELS = { letters = true, shapes = true, reverse = true }
local STYLE_BUTTONS = {
    ltr = { PAD1 = "a", PAD2 = "b", PAD3 = "x", PAD4 = "y" },
    shp = { PAD1 = "cross", PAD2 = "circle", PAD3 = "square", PAD4 = "triangle" },

    rev = { PAD1 = "b", PAD2 = "a", PAD3 = "y", PAD4 = "x" },
}
local SHARED_BUTTONS = {
    PADLSHOULDER = "lshoulder", PADRSHOULDER = "rshoulder",
    PADDUP = "up", PADDDOWN = "down", PADDLEFT = "left", PADDRIGHT = "right",
}

function lib.PadStyle()
    local pad = C_GamePad
    if not (pad and pad.GetAllDeviceIDs and pad.GetDeviceRawState and pad.GetDeviceMappedState) then return nil end
    local ok, ids = pcall(pad.GetAllDeviceIDs)
    if not ok or type(ids) ~= "table" then return nil end
    for _, id in ipairs(ids) do
        local okRaw, raw = pcall(pad.GetDeviceRawState, id)
        local vendor = okRaw and type(raw) == "table" and raw.vendorID or nil
        local style = type(vendor) == "number" and not isSecret(vendor) and MAKER_STYLE[vendor] or nil
        if style then
            local okMap, mapped = pcall(pad.GetDeviceMappedState, id)
            local label = okMap and type(mapped) == "table" and mapped.labelStyle or nil
            if type(label) ~= "string" or isSecret(label) or not GAME_LABELS[label:lower()] then return style end
        end
    end
    return nil
end

local function glyph(key, fallback)
    local text
    if type(GetBindingText) == "function" then
        local ok, t = pcall(GetBindingText, key)
        if ok and type(t) == "string" and t ~= "" and t ~= key and not isSecret(t) then text = t end
    end
    if text and text:lower():find("gamepad_gen_", 1, true) then
        local style = lib.PadStyle()
        local name = style and ((STYLE_BUTTONS[style] or {})[key] or SHARED_BUTTONS[key])
        local atlas = name and ("gamepad_" .. style .. "_" .. name .. "_64")
        if atlas and C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo(atlas) then
            local swapped, n = text:gsub("|[Aa]:[^:|]+:", "|A:" .. atlas .. ":", 1)
            if n == 1 then return swapped end
        end
    end
    return text or fallback
end

local function hintFrame()
    if lib.hint then return lib.hint end
    local f = CreateFrame("Frame", nil, UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
    f:SetFrameStrata("TOOLTIP")
    f:EnableMouse(false)
    f:SetHeight(30)
    if f.SetBackdrop then
        f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
        f:SetBackdropColor(0.05, 0.05, 0.07, 0.92)
        f:SetBackdropBorderColor(1, 0.82, 0, 0.6)
    end
    f.text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    f.text:SetPoint("CENTER")
    f:Hide()
    lib.hint = f
    return f
end

function lib.UpdateHint()
    local holdingNow = lib.nav ~= nil and (lib.nav:IsGamePadButtonEnabled() or lib.boundSecure == true)
    if not holdingNow then
        if lib.hint then lib.hint:Hide() end
        return
    end
    local f = hintFrame()
    local secure = lib.boundSecure == true
    local window = nil
    for i = #lib.stack, 1, -1 do
        if visible(lib.stack[i]) then window = lib.stack[i] break end
    end
    local parts = {
        glyph("PADDUP", "") .. glyph("PADDDOWN", "") .. glyph("PADDLEFT", "") .. glyph("PADDRIGHT", "D-Pad") .. " " .. hintText("move"),
        glyph("PAD1", "A") .. " " .. hintText(secure and "use" or "select"),
        glyph("PAD3", "X") .. " " .. hintText("right"),
        glyph("PADLSHOULDER", "LB") .. glyph("PADRSHOULDER", "RB") .. " " .. hintText("scroll"),
        glyph("PAD2", "B") .. " " .. hintText(window and not lib.hudMode and "close" or "back"),
    }
    f.text:SetText(table.concat(parts, "    "))
    f:SetWidth((f.text:GetStringWidth() or 300) + 28)
    f:ClearAllPoints()
    if window and not lib.hudMode then
        f:SetPoint("TOP", window, "BOTTOM", 0, -4)
    else
        f:SetPoint("BOTTOM", UIParent, "BOTTOM", 0, 120)
    end
    f:Show()
end

function lib.Select(target)
    local previous = lib.current
    if previous == target then return end
    bindSecure(target)
    if previous then
        callScript(previous, "OnLeave")
        if GameTooltip and GameTooltip:IsOwned(previous) then GameTooltip:Hide() end
    end
    lib.current = target
    lib.highlight = lib.highlight or makeHighlight()
    local hl = lib.highlight
    if not target then
        hl:Hide()
        lib.UpdateHint()
        return
    end
    hl:ClearAllPoints()
    hl:SetPoint("TOPLEFT", target, "TOPLEFT", -3, 3)
    hl:SetPoint("BOTTOMRIGHT", target, "BOTTOMRIGHT", 3, -3)
    hl:Show()
    callScript(target, "OnEnter")
    lib.UpdateHint()
end

local function firstTarget(list)
    local best, bestScore = nil, huge
    for _, t in ipairs(list) do
        local score = -t.y * 2 + t.x
        if score < bestScore then best, bestScore = t, score end
    end
    return best and best.frame or nil
end

local function nextTarget(list, current, dx, dy)
    local cur
    for _, t in ipairs(list) do
        if t.frame == current then cur = t break end
    end
    if not cur then return firstTarget(list) end
    local best, bestScore = nil, huge
    for _, t in ipairs(list) do
        if t ~= cur then
            local vx, vy = t.x - cur.x, t.y - cur.y
            local along = vx * dx + vy * dy
            if along > 2 then
                local across = abs(vx * dy - vy * dx)
                local score = along + across * 2.5
                if score < bestScore then best, bestScore = t, score end
            end
        end
    end
    return best and best.frame or nil
end

local function stillThere(list, frame)
    for _, t in ipairs(list) do
        if t.frame == frame then return true end
    end
    return false
end

local function scroll(delta)
    local f = lib.current
    while f do
        local fn = f.GetScript and f:GetScript("OnMouseWheel")
        if fn then
            pcall(fn, f, delta)
            return
        end
        f = f.GetParent and f:GetParent()
    end
end

local DIRS = {
    PADDUP = { 0, 1 }, PADDDOWN = { 0, -1 }, PADDLEFT = { -1, 0 }, PADDRIGHT = { 1, 0 },
}

function lib.OnButton(button)
    local window = topWindow()
    if window then lib.hudMode = false end
    if not window and not lib.hudMode then lib.Release() return end
    local list = window and targetsOf(window) or hudTargets()
    if lib.current and not stillThere(list, lib.current) then lib.Select(nil) end
    local dir = DIRS[button]
    if dir then

        local nextOne
        if lib.current then nextOne = nextTarget(list, lib.current, dir[1], dir[2]) else nextOne = firstTarget(list) end
        if nextOne then lib.Select(nextOne) end
    elseif button == "PAD1" or button == "PAD3" then
        local target = lib.current or firstTarget(list)
        if not target then return end
        if target ~= lib.current then lib.Select(target) return end

        if clickedByBinding(target) then return end
        if target.Click then pcall(target.Click, target, button == "PAD3" and "RightButton" or "LeftButton") end
    elseif button == "PADLSHOULDER" then
        scroll(1)
    elseif button == "PADRSHOULDER" then
        scroll(-1)
    elseif button == "PADBACK" or button == "PADSOCIAL" then
        lib.ExitHUD()
    elseif button == "PAD2" then
        if not window then lib.ExitHUD() return end
        local options = lib.windows[window] or {}
        if type(options.close) == "function" then pcall(options.close, window) else window:Hide() end
    end
end

local function holding()
    local nav = lib.nav
    return nav ~= nil and (nav:IsGamePadButtonEnabled() or lib.boundSecure == true)
end

function lib.MakeFrame(kind, name, parent, template)
    local f = CreateFrame(kind or "Frame", name, nil, template)
    if parent then f:SetParent(parent) end
    return f
end

function lib.IsSmartNavActive()
    local sn = rawget(_G, "SmartNavigation")
    if type(sn) ~= "table" then return false end
    local enabled = rawget(sn, "IsActive") or rawget(sn, "IsEnabled")
    if type(enabled) == "function" then
        local ok, on = pcall(enabled, sn)
        if not ok or on ~= true then return false end
    end
    local f = rawget(sn, "focusedFrame")
    if not f and type(rawget(sn, "GetFocusedFrame")) == "function" then
        local ok, cur = pcall(sn.GetFocusedFrame, sn)
        if ok then f = cur end
    end
    if type(f) ~= "table" or not visible(f) then return false end
    local name = ask(f, "GetName")
    if type(name) == "string" and (name:find("^ChatFrame") or name:find("^BayzUI")) then return false end
    return true
end

function lib.GameHasFocus()
    if lib.IsSmartNavActive() then return true end
    local mode = rawget(_G, "GamepadMode")
    local fcm = type(mode) == "table" and rawget(mode, "FrameControlsManager")
    if type(fcm) ~= "table" then return false end
    local on = rawget(fcm, "isUIFocused")
    if on ~= true or isSecret(on) then return false end

    local f = rawget(fcm, "focusedFrame")
    if type(f) ~= "table" or not visible(f) then return false end

    local alpha = ask(f, "GetEffectiveAlpha")
    if type(alpha) == "number" and alpha < 0.05 then return false end
    local name = ask(f, "GetName")
    if type(name) == "string" and name:find("^ChatFrame") then return false end
    return true
end

function lib.Watchdog()
    local nav = lib.nav
    if not nav or inCombat() or not holding() then return end
    if topWindow() then return end
    if lib.hudMode and #hudTargets() > 0 then return end
    lib.hudMode = false
    lib.Release()
end

function lib.EnterHUD(toggle)
    if not lib.IsActive() or inCombat() then return end
    if holding() then
        if toggle then lib.ExitHUD() end
        return
    end
    local window = topWindow()
    local list = window and targetsOf(window) or hudTargets()
    if #list == 0 then return end
    lib.hudMode = not window
    lib.Capture()
    lib.Select(firstTarget(list))
end

function lib.ExitHUD()
    lib.exitAt = GetTime and GetTime() or 0
    lib.hudMode = false
    lib.Release()
end

local function navFrame()
    if lib.nav then return lib.nav end
    local f = CreateFrame("Frame", nil, UIParent)
    f:SetFrameStrata("FULLSCREEN_DIALOG")
    f:SetSize(1, 1)
    f:SetPoint("TOPLEFT")
    f:EnableMouse(false)
    f:SetScript("OnGamePadButtonDown", function(_, button)
        if lib.OnButton then pcall(lib.OnButton, button) end
    end)
    lib.nav = f
    return f
end

function lib.Capture()
    if not lib.IsActive() or inCombat() then return end
    local f = navFrame()
    f:Show()
    pcall(f.EnableGamePadButton, f, true)
    lib.UpdateHint()
end

function lib.Release()
    lib.Select(nil)
    if lib.nav and not inCombat() then
        pcall(lib.nav.EnableGamePadButton, lib.nav, false)
        if ClearOverrideBindings then pcall(ClearOverrideBindings, lib.nav) end
        lib.boundSecure = false
    end
    if lib.UpdateHint then lib.UpdateHint() end
end

local NO_AUTO = {
    BayzUIMapFinderPanel = true, BayzUI_FishingMapLegend = true, BayzUI_DungeonGuideMapPanel = true,
    BayzUIFlightMapWorldPopover = true, BayzUIMiniGamesWindow = true,
}

function lib.OnWindowShown(frame)
    for i = #lib.stack, 1, -1 do
        if lib.stack[i] == frame then table.remove(lib.stack, i) end
    end
    lib.stack[#lib.stack + 1] = frame
    if not lib.IsActive() or inCombat() then return end

    local already = lib.nav ~= nil and (lib.nav:IsGamePadButtonEnabled() or lib.boundSecure == true)

    local modal = (lib.windows[frame] or {}).modal == true
    if not already and not modal then
        local name = ask(frame, "GetName")
        if (name and NO_AUTO[name]) or lib.GameHasFocus() then return end
    end
    lib.hudMode = false

    if modal then lib.modalReturn = lib.current end
    lib.Select(nil)
    lib.Capture()
end

function lib.OnWindowHidden(frame)
    for i = #lib.stack, 1, -1 do
        if lib.stack[i] == frame then table.remove(lib.stack, i) end
    end
    local back
    if (lib.windows[frame] or {}).modal then back, lib.modalReturn = lib.modalReturn, nil end
    if lib.current then lib.Select(nil) end
    if not topWindow() and not lib.hudMode then
        lib.Release()
        return
    end
    if back and visible(back) and not inCombat() then lib.Select(back) end

    if lib.UpdateHint then lib.UpdateHint() end
end

local CONFIRM_WORDS = {
    koKR = { yes = "예", no = "아니요" },
    enUS = { yes = "Yes", no = "No" },
}

local function confirmWord(key)
    local set = CONFIRM_WORDS[(GetLocale and GetLocale()) or "enUS"] or CONFIRM_WORDS.enUS
    return set[key] or CONFIRM_WORDS.enUS[key]
end

local function runAnswer(fn)
    if type(fn) ~= "function" then return end
    local ok, err = pcall(fn)
    if not ok and geterrorhandler then geterrorhandler()(err) end
end

local function confirmFrame()
    if lib.confirm then return lib.confirm end
    local f = CreateFrame("Frame", "BayzUIPadConfirm", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
    f:SetFrameStrata("FULLSCREEN_DIALOG")
    f:SetToplevel(true)
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    f:SetSize(380, 130)
    f:SetPoint("CENTER", UIParent, "CENTER", 0, 120)
    if f.SetBackdrop then
        f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
        f:SetBackdropColor(0.05, 0.06, 0.08, 0.96)
        f:SetBackdropBorderColor(1, 0.82, 0, 0.7)
    end
    f.text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    f.text:SetPoint("TOP", f, "TOP", 0, -18)
    f.text:SetWidth(340)
    f.text:SetJustifyH("CENTER")
    local function answer(yes)
        local accept, cancel = f.onAccept, f.onCancel
        f.onAccept, f.onCancel, f.answered = nil, nil, true
        f:Hide()
        runAnswer(yes and accept or cancel)
    end
    f.yes = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    f.yes:SetSize(150, 24)
    f.yes:SetPoint("BOTTOMRIGHT", f, "BOTTOM", -6, 16)
    f.yes:SetScript("OnClick", function() answer(true) end)
    f.no = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    f.no:SetSize(150, 24)
    f.no:SetPoint("BOTTOMLEFT", f, "BOTTOM", 6, 16)
    f.no:SetScript("OnClick", function() answer(false) end)

    f:SetScript("OnHide", function()
        if f.answered then return end
        local cancel = f.onCancel
        f.onAccept, f.onCancel, f.answered = nil, nil, true
        runAnswer(cancel)
    end)
    f:Hide()
    if UISpecialFrames then tinsert(UISpecialFrames, "BayzUIPadConfirm") end
    lib.RegisterWindow(f, { modal = true, close = function() answer(false) end })
    lib.confirm = f
    return f
end

function lib.Confirm(text, onAccept, onCancel, yesText, noText)
    local f = confirmFrame()
    f.answered = true
    f:Hide()
    f.text:SetText(text or "")
    f.yes:SetText(yesText or confirmWord("yes"))
    f.no:SetText(noText or confirmWord("no"))
    f.onAccept, f.onCancel, f.answered = onAccept, onCancel, false
    f:SetHeight(math.max(110, (f.text:GetStringHeight() or 40) + 76))
    f:Show()
    return f
end

function lib.UpdateAimBinding()
    if not lib.aimBound then return end
    if not inCombat() and ClearOverrideBindings and lib.aimOwner then pcall(ClearOverrideBindings, lib.aimOwner) end
    lib.aimBound = false
end

function lib.HookAim() end

function lib.HookView()
    if lib.viewHooked or not hooksecurefunc then return end
    local mode = rawget(_G, "GamepadMode")
    if type(mode) ~= "table" or type(mode.ToggleUIFocus) ~= "function" then return end
    lib.viewHooked = pcall(hooksecurefunc, mode, "ToggleUIFocus", function()
        if C_Timer and C_Timer.After then
            C_Timer.After(0, function()

                local nav = lib.nav
                if nav and (nav:IsGamePadButtonEnabled() or lib.boundSecure == true) then
                    if lib.ExitHUD then pcall(lib.ExitHUD) end
                    return
                end
                if lib.EnterHUD and not lib.GameHasFocus() then pcall(lib.EnterHUD) end
            end)
        end
    end)
end
lib.HookView()

function lib.IsNoFrameMessage(text)
    if type(text) ~= "string" or isSecret(text) then return false end
    if ERROR_NO_FRAME_TO_FOCUS and text == ERROR_NO_FRAME_TO_FOCUS then return true end
    if text:find("사용자 인터페이스 창이 없", 1, true) then return true end
    local lower = text:lower()
    return lower:find("no ui window", 1, true) ~= nil or lower:find("no interface window", 1, true) ~= nil
end
if not lib.errorHooked and UIErrorsFrame and hooksecurefunc then
    lib.errorHooked = true
    local function onMessage(_, text)
        if not (lib.IsNoFrameMessage and lib.IsNoFrameMessage(text)) then return end
        if C_Timer and C_Timer.After then
            C_Timer.After(0, function() if lib.EnterHUD then pcall(lib.EnterHUD) end end)
        end
    end
    pcall(hooksecurefunc, UIErrorsFrame, "AddMessage", onMessage)
    if UIErrorsFrame.AddExternalErrorMessage then
        pcall(hooksecurefunc, UIErrorsFrame, "AddExternalErrorMessage", onMessage)
    end
end

local VIEW_KEYS = { "PADBACK", "PADSOCIAL" }
local function viewDown()
    local pad = C_GamePad
    if type(pad) ~= "table" or type(pad.GetDeviceMappedState) ~= "function" then return false end
    local okId, id = pcall(pad.GetActiveDeviceID)
    if not okId or not id then return false end
    local okState, state = pcall(pad.GetDeviceMappedState, id)
    if not okState or type(state) ~= "table" or type(state.buttons) ~= "table" then return false end

    for _, key in ipairs(VIEW_KEYS) do
        local okIndex, index = pcall(pad.ButtonBindingToIndex, key)

        if okIndex and type(index) == "number" and state.buttons[index + 1] == true then return true end
    end
    return false
end

function lib.PollMapView()
    if not lib.IsActive() or inCombat() then
        lib.viewWasDown = false
        return
    end
    local down = viewDown()
    local pressed = down and not lib.viewWasDown
    lib.viewWasDown = down
    if not pressed then
        if not down then lib.focusBefore = lib.GameHasFocus() end
        return
    end
    if holding() then return end
    if lib.exitAt and GetTime and GetTime() - lib.exitAt < 0.4 then return end
    if visible(_G.WorldMapFrame) then
        local icons = {}
        addMapDock(icons)
        if #icons > 0 and lib.EnterHUD then pcall(lib.EnterHUD) end
        return
    end

    if lib.focusBefore then return end
    if C_Timer and C_Timer.After then
        C_Timer.After(0.15, function()
            if holding() or inCombat() or lib.GameHasFocus() then return end
            if lib.EnterHUD then pcall(lib.EnterHUD) end
        end)
    end
end

if not lib.viewPoll then
    lib.viewPoll = CreateFrame("Frame")
    local wait = 0
    lib.viewPoll:SetScript("OnUpdate", function(_, elapsed)
        wait = wait - elapsed
        if wait > 0 then return end
        if not (lib.IsActive and lib.IsActive()) then
            lib.viewWasDown = false
            wait = 1.0
            return
        end
        wait = 0.03
        if lib.PollMapView then pcall(lib.PollMapView) end
    end)
end

lib.mapMarks = lib.mapMarks or setmetatable({}, { __mode = "k" })
function lib.MapMark(f)
    if type(f) == "table" then lib.mapMarks[f] = true end
end

local MARK_PAD = 3

local function runScript(f, script)
    local run = rawget(_G, "ExecuteFrameScript")
    if type(run) == "function" and pcall(run, f, script) then return end
    callScript(f, script)
end

local function markUnder(cx, cy)
    local best, bestLevel
    for f in pairs(lib.mapMarks) do

        if visible(f) and ask(f, "IsMouseEnabled") ~= false and onMap(f) then
            local l, b, w, h = rectOf(f)
            if l and cx >= l - MARK_PAD and cx <= l + w + MARK_PAD and cy >= b - MARK_PAD and cy <= b + h + MARK_PAD then
                local level = ask(f, "GetFrameLevel") or 0
                if not best or level > bestLevel then best, bestLevel = f, level end
            end
        end
    end
    return best
end

function lib.MapHoverTick()
    local hit
    local map, cursor = rawget(_G, "WorldMapFrame"), rawget(_G, "SoftCursor")
    if type(cursor) == "table" and visible(map) and ask(cursor, "IsShown") == true and lib.IsActive() then
        local l, b, w, h = rectOf(cursor)
        if l and w > 0 then hit = markUnder(l + w / 2, b + h / 2) end
    end
    if hit == lib.mapHover then

        if hit and ask(GameTooltip, "IsShown") ~= true and (lib.markRetry or 0) < 3 then
            lib.markRetry = (lib.markRetry or 0) + 1
            runScript(hit, "OnEnter")
        end
        return
    end
    lib.markRetry = 0
    local old = lib.mapHover
    lib.mapHover = hit
    if old then runScript(old, "OnLeave") end
    if hit then runScript(hit, "OnEnter") end
end

lib.ownPinSets = lib.ownPinSets or {}

local function ownPinCanvas(pin)
    local map = pin.owningMap
    return map, map and map.GetCanvas and map:GetCanvas()
end

local function placeOwnPin(pin)
    local _, canvas = ownPinCanvas(pin)
    local x, y = pin.normalizedX, pin.normalizedY
    if not (canvas and x and y) then return end
    local scale = pin:GetScale() or 1
    if scale <= 0 then scale = 1 end
    pin:ClearAllPoints()
    pin:SetPoint("CENTER", canvas, "TOPLEFT", canvas:GetWidth() * x / scale, -canvas:GetHeight() * y / scale)

    pin:SetShown(x >= 0 and x <= 1 and y >= 0 and y <= 1)
end

local function scaleOwnPin(pin)
    local map = pin.owningMap
    if not map then return end
    local ignoreGlobal = type(pin.IsIgnoringGlobalPinScale) == "function" and pin:IsIgnoringGlobalPinScale()
    local scale
    if pin.startScale and pin.endScale then
        local canvasScale = map.GetCanvasScale and map:GetCanvasScale() or 1
        local zoom = map.GetCanvasZoomPercent and map:GetCanvasZoomPercent() or 0
        local f = math.max(0, math.min(1, (pin.scaleFactor or 1) * zoom))
        scale = (1 / (canvasScale > 0 and canvasScale or 1)) * (pin.startScale + (pin.endScale - pin.startScale) * f)
    elseif not ignoreGlobal then
        scale = 1
    end
    if scale then
        if not ignoreGlobal and map.GetGlobalPinScale then scale = scale * (map:GetGlobalPinScale() or 1) end
        pin:SetScale(scale)
    end
    placeOwnPin(pin)
end

local function levelOwnPin(pin)
    local map, canvas = ownPinCanvas(pin)
    local level
    local mgr = map and map.GetPinFrameLevelsManager and map:GetPinFrameLevelsManager()
    if type(mgr) == "table" and type(mgr.GetValidFrameLevel) == "function" then
        local ok, l = pcall(mgr.GetValidFrameLevel, mgr, pin.pinFrameLevelType, pin.pinFrameLevelIndex)
        if ok and type(l) == "number" and not isSecret(l) then level = l end
    end
    if not level and canvas then level = (canvas:GetFrameLevel() or 0) + 40 end
    if level then pin:SetFrameLevel(level) end
end

local ownPinHooked, ownPinKey
local function refreshOwnPins()
    local map = rawget(_G, "WorldMapFrame")
    local canvas = map and map.GetCanvas and map:GetCanvas()

    local key = canvas and map.GetCanvasScale and format("%.4f:%.1f:%.1f", map:GetCanvasScale() or 0, canvas:GetWidth() or 0, canvas:GetHeight() or 0)
    if key and key == ownPinKey then return end
    ownPinKey = key
    for _, set in pairs(lib.ownPinSets) do
        for pin in pairs(set.active) do pcall(scaleOwnPin, pin) end
    end
end

local function hookOwnPins(map)
    if ownPinHooked or type(map) ~= "table" or not hooksecurefunc then return end
    ownPinHooked = true
    for _, method in ipairs({ "OnCanvasScaleChanged", "OnCanvasSizeChanged" }) do
        if type(map[method]) == "function" then
            pcall(hooksecurefunc, map, method, function() pcall(refreshOwnPins) end)
        end
    end
end

function lib.AcquireMapPin(map, template, ...)
    if not lib.IsActive() then return map:AcquirePin(template, ...) end
    local set = lib.ownPinSets[template]
    if not set then
        set = { active = {}, free = {} }
        lib.ownPinSets[template] = set
    end
    local canvas = map:GetCanvas()
    local pin = table.remove(set.free)
    if not pin then

        pin = CreateFrame("Frame", nil, nil, template)

        pin.SetPosition = function(self, x, y)
            self.normalizedX, self.normalizedY = x, y
            placeOwnPin(self)
        end
        pin.ApplyCurrentPosition = placeOwnPin
        pin.ApplyCurrentScale = scaleOwnPin
        pin.ApplyFrameLevel = levelOwnPin

        pin:SetScript("OnEnter", function(self) if self.OnMouseEnter then self:OnMouseEnter() end end)
        pin:SetScript("OnLeave", function(self) if self.OnMouseLeave then self:OnMouseLeave() end end)
        pin:SetScript("OnMouseUp", function(self, button) if self.OnClick then self:OnClick(button) end end)
        lib.MapMark(pin)

        pin.owningMap = map
        if type(pin.OnLoad) == "function" and not pin:GetScript("OnLoad") then pin:OnLoad() end
    end
    pin:SetParent(canvas)
    pin.pinTemplate = template
    pin.owningMap = map
    set.active[pin] = true
    hookOwnPins(map)
    pin:Show()
    levelOwnPin(pin)
    if pin.OnAcquired then pin:OnAcquired(...) end
    scaleOwnPin(pin)
    return pin
end

function lib.RemoveMapPins(map, template)
    if map and map.RemoveAllPinsByTemplate then map:RemoveAllPinsByTemplate(template) end
    local set = lib.ownPinSets[template]
    if not set then return end
    for pin in pairs(set.active) do
        if lib.mapHover == pin then
            lib.mapHover = nil
            runScript(pin, "OnLeave")
        end
        pin:Hide()
        pin:ClearAllPoints()
        if pin.OnReleased then pcall(pin.OnReleased, pin) end
        set.active[pin] = nil
        set.free[#set.free + 1] = pin
    end
end

lib.markPoll = lib.markPoll or CreateFrame("Frame")
do
    local wait = 0
    lib.markPoll:SetScript("OnUpdate", function(_, elapsed)
        wait = wait - elapsed
        if wait > 0 then return end
        if not lib.mapHover then
            local map = rawget(_G, "WorldMapFrame")
            if not (lib.IsActive and lib.IsActive()) or not (map and map.IsShown and map:IsShown()) then
                wait = 0.5
                return
            end
        end
        wait = 0.06
        if lib.MapHoverTick and (lib.mapHover or next(lib.mapMarks)) then pcall(lib.MapHoverTick) end
    end)
end

lib.fitted = lib.fitted or setmetatable({}, { __mode = "k" })

local GRIP_COLORS = {
    normal = { 0.62, 0.70, 0.76, 0.92 },
    hover  = { 0.88, 0.93, 0.97, 1.00 },
    down   = { 1.00, 0.84, 0.45, 1.00 },
}

function lib.StyleResizeGrip(grip, anchorParent, offsetX, offsetY)
    if type(grip) ~= "table" then return grip end
    if grip.SetNormalTexture then grip:SetNormalTexture("") end
    if grip.SetHighlightTexture then grip:SetHighlightTexture("") end
    if grip.SetPushedTexture then grip:SetPushedTexture("") end
    if grip.GetRegions then
        local regions = { grip:GetRegions() }
        for _, r in ipairs(regions) do
            if type(r) == "table" and not r.__bzGripDot and r.Hide then
                r:Hide()
                if r.SetAlpha then r:SetAlpha(0) end
            end
        end
    end
    local host = anchorParent or (grip.GetParent and grip:GetParent())
    grip:SetSize(12, 12)
    if host then
        grip:ClearAllPoints()
        grip:SetPoint("BOTTOMRIGHT", host, "BOTTOMRIGHT", offsetX or -2, offsetY or 2)
    end
    if not grip.__bzGripDots then
        local dots = {}
        for row = 0, 2 do
            for col = 0, 2 - row do
                local dot = grip:CreateTexture(nil, "OVERLAY")
                dot.__bzGripDot = true
                dot:SetSize(2, 2)
                dot:SetPoint("BOTTOMRIGHT", grip, "BOTTOMRIGHT", -(1 + col * 4), 1 + row * 4)
                dots[#dots + 1] = dot
            end
        end
        grip.__bzGripDots = dots
    end
    function grip:SetGripState(state)
        self.__bzGripState = state or "normal"
        local c = GRIP_COLORS[self.__bzGripState] or GRIP_COLORS.normal
        for _, dot in ipairs(self.__bzGripDots) do
            dot:SetColorTexture(c[1], c[2], c[3], c[4])
            dot:Show()
        end
    end
    function grip:SetHighlightState(active)
        if self.__bzGripDown then
            self:SetGripState("down")
        else
            self:SetGripState(active and "hover" or "normal")
        end
    end
    if not grip.__bzGripHooked and type(grip.HookScript) == "function" then
        grip.__bzGripHooked = true
        grip:HookScript("OnEnter", function(self)
            self.__bzGripOver = true
            if not self.__bzGripDown then self:SetGripState("hover") end
        end)
        grip:HookScript("OnLeave", function(self)
            self.__bzGripOver = false
            if not self.__bzGripDown then self:SetGripState("normal") end
        end)
        grip:HookScript("OnMouseDown", function(self, button)
            if button == "LeftButton" then
                self.__bzGripDown = true
                self:SetGripState("down")
            end
        end)
        grip:HookScript("OnMouseUp", function(self)
            self.__bzGripDown = false
            self:SetGripState(self.__bzGripOver and "hover" or "normal")
        end)
        if grip.HasScript and grip:HasScript("OnDragStart") then
            grip:HookScript("OnDragStart", function(self)
                self.__bzGripDown = true
                self:SetGripState("down")
            end)
            grip:HookScript("OnDragStop", function(self)
                self.__bzGripDown = false
                self:SetGripState(self.__bzGripOver and "hover" or "normal")
            end)
        end
        grip:HookScript("OnHide", function(self)
            self.__bzGripDown, self.__bzGripOver = false, false
            self:SetGripState("normal")
        end)
    end
    grip:SetGripState("normal")
    return grip
end

function lib.AnchorTopLeft(frame)
    if type(frame) ~= "table" then return nil, nil end
    if inCombat() and ask(frame, "IsProtected") then return nil, nil end
    local left, top = ask(frame, "GetLeft"), ask(frame, "GetTop")
    local eff = ask(frame, "GetEffectiveScale")
    local rootEff = ask(UIParent, "GetEffectiveScale") or 1
    if not (left and top and eff and eff > 0) then return nil, nil end
    local rootLeft = ask(UIParent, "GetLeft") or 0
    local rootBottom = ask(UIParent, "GetBottom") or 0
    local x = (left * eff - rootLeft * rootEff) / eff
    local y = (top * eff - rootBottom * rootEff) / eff
    frame:ClearAllPoints()
    frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x, y)
    return x, y
end

function lib.ScaleFromTopLeft(frame, nextScale)
    if type(frame) ~= "table" or type(nextScale) ~= "number" or nextScale <= 0 then return nil, nil end
    if inCombat() and ask(frame, "IsProtected") then return nil, nil end
    local left, top = ask(frame, "GetLeft"), ask(frame, "GetTop")
    local oldEff = ask(frame, "GetEffectiveScale")
    local rootEff = ask(UIParent, "GetEffectiveScale") or 1
    frame:SetScale(nextScale)
    local newEff = ask(frame, "GetEffectiveScale")
    if left and top and oldEff and newEff and newEff > 0 then
        local rootLeft = ask(UIParent, "GetLeft") or 0
        local rootBottom = ask(UIParent, "GetBottom") or 0
        local x = (left * oldEff - rootLeft * rootEff) / newEff
        local y = (top * oldEff - rootBottom * rootEff) / newEff
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x, y)
        return x, y
    end
    return nil, nil
end

lib.resizeBindings = lib.resizeBindings or setmetatable({}, { __mode = "k" })
function lib.AttachResize(frame, title, opts)
    if not frame or not opts or type(opts.get) ~= "function" or type(opts.set) ~= "function" then return end
    if inCombat() and ask(frame, "IsProtected") then return end
    title = title or frame
    local previous = lib.resizeBindings[title]
    if previous then return previous.grip end
    local binding = {}
    lib.resizeBindings[title] = binding
    local low, high, step = opts.min or 0.65, opts.max or 1.5, opts.step or 0.02
    local defaultScale = opts.default or 1
    local function allowed()
        if inCombat() and ask(frame, "IsProtected") then return false end
        return not opts.canResize or opts.canResize()
    end
    local function current()
        local n = opts.get()
        return not isSecret(n) and tonumber(n) or 1
    end
    local function apply(value, finish)
        local screenW, screenH = ask(UIParent, "GetWidth"), ask(UIParent, "GetHeight")
        local w, h = ask(frame, "GetWidth"), ask(frame, "GetHeight")
        local maxFit = high
        if opts.fitScreen ~= false and w and h and screenW and screenH and w > 0 and h > 0 and screenW > 20 and screenH > 20 then
            local left, top = ask(frame, "GetLeft"), ask(frame, "GetTop")
            local curScale = ask(frame, "GetScale") or 1
            if left and top and curScale > 0 then
                local physLeft = left * curScale
                local physTop = top * curScale
                local availW = math.max(w * low, screenW - math.max(0, physLeft) - 4)
                local availH = math.max(h * low, math.min(screenH, physTop) - 4)
                maxFit = math.min(high, availW / w, availH / h)
            else
                maxFit = math.min(high, (screenW - 12) / w, (screenH - 12) / h)
            end
        end
        local nextScale = math.max(low, math.min(maxFit, math.floor(value * 1000 + 0.5) / 1000))
        if abs(nextScale - current()) > 0.0005 then
            local left, top = ask(frame, "GetLeft"), ask(frame, "GetTop")
            local oldEff = ask(frame, "GetEffectiveScale")
            local rootEff = ask(UIParent, "GetEffectiveScale") or 1
            frame.__bzUserScale = nextScale
            opts.set(nextScale)
            if opts.lockTopLeft ~= false and left and top and oldEff and oldEff > 0 then
                local newEff = ask(frame, "GetEffectiveScale")
                if newEff and newEff > 0 then
                    local rootLeft = ask(UIParent, "GetLeft") or 0
                    local rootBottom = ask(UIParent, "GetBottom") or 0
                    local x = (left * oldEff - rootLeft * rootEff) / newEff
                    local y = (top * oldEff - rootBottom * rootEff) / newEff
                    frame:ClearAllPoints()
                    frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x, y)
                end
            end
        end
        if finish and type(opts.onSave) == "function" then
            pcall(opts.onSave, frame, current())
        end
    end
    if opts.wheel ~= false then
        local scroll = title:GetScript("OnMouseWheel")
        title:EnableMouseWheel(true)
        title:SetScript("OnMouseWheel", function(self, delta, ...)
            if not (IsControlKeyDown and IsControlKeyDown()) then
                if scroll then return scroll(self, delta, ...) end
            elseif allowed() and not isSecret(delta) and type(delta) == "number" and delta ~= 0 then
                apply(current() + (delta > 0 and step or -step), true)
            end
        end)
    end
    if opts.grip == false then return end
    local parent = opts.parent or frame
    local grip = CreateFrame("Button", nil, parent)
    binding.grip = grip
    grip:SetFrameLevel((ask(parent, "GetFrameLevel") or 1) + 28)
    grip:EnableMouse(true)
    grip:RegisterForClicks("RightButtonUp")
    grip:RegisterForDrag("LeftButton")
    lib.StyleResizeGrip(grip, parent, opts.offsetX or -2, opts.offsetY or 2)
    local startX, startY, startScale, width, height
    local function stop()
        if not startX then return end
        startX = nil
        grip:SetScript("OnUpdate", nil)
        grip.__bzGripDown = false
        grip:SetGripState(grip.__bzGripOver and "hover" or "normal")
        if type(opts.onSave) == "function" then pcall(opts.onSave, frame, current()) end
    end
    local function update()
        if not allowed() or (IsMouseButtonDown and not IsMouseButtonDown("LeftButton")) then stop(); return end
        local x, y = GetCursorPosition()
        if isSecret(x) or isSecret(y) or not x or not y then stop(); return end
        local delta = ((x - startX) * width + (startY - y) * height) / (width * width + height * height)
        apply(startScale + math.floor(startScale * delta / step + 0.5) * step, false)
    end
    grip:HookScript("OnEnter", function(self)
        if not GameTooltip or opts.tooltip == false then return end
        local ko = GetLocale and GetLocale() == "koKR"
        GameTooltip:SetOwner(self, "ANCHOR_TOPLEFT")
        GameTooltip:AddLine(ko and "끌어서 창 크기 조절" or "Drag to resize", 1, 1, 1)
        if opts.reset ~= false then
            GameTooltip:AddLine(ko and "오른쪽 클릭: 기본 크기" or "Right-click: reset size", 0.72, 0.78, 0.84)
        end
        GameTooltip:Show()
    end)
    grip:HookScript("OnLeave", function(self)
        if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end
    end)
    grip:SetScript("OnClick", function(_, button)
        if button == "RightButton" and opts.reset ~= false and allowed() then
            apply(defaultScale, true)
        end
    end)
    grip:SetScript("OnDragStart", function()
        if not allowed() or not GetCursorPosition or step <= 0 then return end
        local x, y = GetCursorPosition()
        if isSecret(x) or isSecret(y) or not x or not y then return end
        local scale = ask(parent, "GetEffectiveScale") or 1
        width, height = (ask(parent, "GetWidth") or 0) * scale, (ask(parent, "GetHeight") or 0) * scale
        if width <= 0 or height <= 0 then return end
        startX, startY, startScale = x, y, current()
        grip.__bzGripDown = true
        grip:SetGripState("down")
        grip:SetScript("OnUpdate", update)
    end)
    grip:SetScript("OnDragStop", stop)
    grip:SetScript("OnMouseUp", function(_, button)
        if button == "LeftButton" and startX then stop() end
    end)
    grip:SetScript("OnHide", stop)
    return grip
end

local AUTO_RESIZE_WINDOWS = {
    BayzUIBagsOptions = true,
    BayzUIBestGearConfig = true,
    BayzUITranslatorOptions = true,
    BayzUIDataStatus = true,
    BayzUIDruidFormsConfig = true,
    BayzUI_DungeonGuideConfig = true,
    BayzUIDungeonEarningsHistory = true,
    BayzUIErrorCatcherMain = true,
    BayzUIFlightMapSettings = true,
    BayzUIFontChangerSettings = true,
    BayzUIFontChangerTest = true,
    BayzUIFrameMoverSettings = true,
    BayzUIGroupFinderMain = true,
    BayzUIGroupFinderConfig = true,
    BayzUIMapFinderSettings = true,
    BayzUIProfessionsSettings = true,
    BayzUIQuestSettings = true,
    BayzUIQuestProgressWindow = true,
    BayzUIShareWindow = true,
    BayzUI_FishingWindow = true,
    BayzUI_FishingLogWindow = true,
    BayzUI_FishingConfig = true,
    BayzUIBuffDispelSettings = true,
    BayzUIBuffDispelSpellsByLevel = true,
    BayzUITooltipConfig = true,
    BayzUIUnitFramesConfig = true,
    BayzUIUF_RaidReadiness = true,
    BayzUIUtilityBarConfig = true,
}

local function sharedScaleStore()
    if type(_G.BayzUI_SharedData) ~= "table" then _G.BayzUI_SharedData = {} end
    if type(_G.BayzUI_SharedData.windowScales) ~= "table" then _G.BayzUI_SharedData.windowScales = {} end
    return _G.BayzUI_SharedData.windowScales
end

function lib.EnsureWindowResizeGrip(frame)
    if type(frame) ~= "table" or frame.__bzHasResizeGrip or frame.__bzAutoResizeBound then return end
    local name = ask(frame, "GetName")
    if type(name) ~= "string" or not AUTO_RESIZE_WINDOWS[name] then return end
    if ask(frame, "GetParent") ~= UIParent then return end
    frame.__bzAutoResizeBound = true
    local saved = tonumber(sharedScaleStore()[name])
    if saved and saved >= 0.55 and saved <= 1.5 then
        frame.__bzUserScale = saved
        if not (inCombat() and ask(frame, "IsProtected")) then
            frame:SetScale(saved)
        end
    end
    local grip = lib.AttachResize(frame, frame, {
        min = 0.65, max = 1.45, step = 0.01, default = 1,
        get = function() return frame.__bzUserScale or ask(frame, "GetScale") or 1 end,
        set = function(s)
            frame.__bzUserScale = s
            frame:SetScale(s)
        end,
        onSave = function(f, s)
            local store = sharedScaleStore()
            if abs((tonumber(s) or 1) - 1) < 0.005 then
                store[name] = nil
                f.__bzUserScale = nil
            else
                store[name] = s
            end
        end,
    })
    frame.bzResizeGrip = grip
end

function lib.FitToScreen(frame)
    if type(frame) ~= "table" or type(frame.GetHeight) ~= "function" then return end
    local width, height = ask(frame, "GetWidth"), ask(frame, "GetHeight")
    local screenW, screenH = ask(UIParent, "GetWidth"), ask(UIParent, "GetHeight")
    if not (width and height and screenW and screenH and width > 0 and height > 0 and screenW > 20 and screenH > 20) then return end
    local scale = ask(frame, "GetScale") or 1
    local effective = ask(frame, "GetEffectiveScale") or scale
    if scale <= 0 or effective <= 0 then return end
    local ratio = (ask(UIParent, "GetEffectiveScale") or 1) * scale / effective
    local wanted = tonumber(frame.__bzUserScale) or 1
    local fit = math.min(wanted, (screenW - 20) * ratio / width, (screenH - 20) * ratio / height)
    if fit > 0 and abs(scale - fit) > 0.001 then
        if frame.__bzUserScale and ask(frame, "IsShown") then
            lib.ScaleFromTopLeft(frame, fit)
        else
            frame:SetScale(fit)
        end
    end
end

local function buildInteractiveBar(parent, anchor, opts, onPage, onDragRatio, onWheel)
    opts = opts or {}
    local bar = CreateFrame("Button", nil, parent)
    bar:SetWidth(opts.width or 6)
    bar:SetFrameLevel((ask(parent, "GetFrameLevel") or 1) + 22)
    bar:EnableMouse(true)
    bar:EnableMouseWheel(true)

    local track = bar:CreateTexture(nil, "BACKGROUND")
    track:SetAllPoints()

    local thumbBtn = CreateFrame("Button", nil, bar)
    thumbBtn:SetWidth(opts.width or 6)
    thumbBtn:SetFrameLevel((ask(bar, "GetFrameLevel") or 1) + 2)
    thumbBtn:EnableMouse(true)
    thumbBtn:EnableMouseWheel(true)
    local thumbTex = thumbBtn:CreateTexture(nil, "ARTWORK")
    thumbTex:SetAllPoints()

    local baseColor = type(opts.color) == "table" and opts.color or nil
    local skin = rawget(_G, "BayzUI_Skin")
    if skin and type(skin.Scroll) == "function" then
        skin.Scroll(track, thumbTex)
        if baseColor then
            thumbTex:SetVertexColor(baseColor[1], baseColor[2], baseColor[3], baseColor[4] or 0.88)
        end
    else
        track:SetColorTexture(0.036, 0.055, 0.075, 0.92)
        local c = baseColor or { 0.48, 0.67, 0.79, 0.88 }
        thumbTex:SetColorTexture(c[1], c[2], c[3], c[4] or 0.88)
    end

    local function paintThumb()
        local active = thumbBtn.__dragging or thumbBtn.__over
        if skin and type(skin.Scroll) == "function" then
            if baseColor then
                local boost = active and 1.18 or 1.0
                thumbTex:SetVertexColor(math.min(1, baseColor[1] * boost), math.min(1, baseColor[2] * boost), math.min(1, baseColor[3] * boost), active and 1 or (baseColor[4] or 0.88))
            elseif active then
                thumbTex:SetVertexColor(0.68, 0.85, 0.96, 1)
            else
                thumbTex:SetVertexColor(0.48, 0.67, 0.79, 0.92)
            end
        else
            local c = baseColor or { 0.48, 0.67, 0.79 }
            local boost = active and 1.18 or 1.0
            thumbTex:SetColorTexture(math.min(1, c[1] * boost), math.min(1, c[2] * boost), math.min(1, c[3] * boost), active and 1 or 0.85)
        end
    end

    function bar:SetBounds(topOffset, bottomOffset, rightOffset)
        local host = anchor or parent
        self:ClearAllPoints()
        self:SetPoint("TOPRIGHT", host, "TOPRIGHT", rightOffset or -2, topOffset or -2)
        self:SetPoint("BOTTOMRIGHT", host, "BOTTOMRIGHT", rightOffset or -2, bottomOffset or 2)
    end
    bar:SetBounds(opts.topOffset or -2, opts.bottomOffset or 2, opts.rightOffset or -2)

    thumbBtn:SetScript("OnEnter", function(self) self.__over = true; paintThumb() end)
    thumbBtn:SetScript("OnLeave", function(self) self.__over = false; paintThumb() end)
    thumbBtn:SetScript("OnMouseDown", function(self, button)
        if button ~= "LeftButton" or not GetCursorPosition then return end
        local _, cy = GetCursorPosition()
        local eff = ask(self, "GetEffectiveScale") or 1
        if isSecret(cy) or not cy or eff <= 0 then return end
        self.__dragging = true
        self.__startY = cy / eff
        self.__startRatio = bar.__ratio or 0
        paintThumb()
        self:SetScript("OnUpdate", function(btn)
            if not btn.__dragging or (IsMouseButtonDown and not IsMouseButtonDown("LeftButton")) then
                btn.__dragging = false
                btn:SetScript("OnUpdate", nil)
                paintThumb()
                return
            end
            local _, y = GetCursorPosition()
            local s = ask(btn, "GetEffectiveScale") or 1
            if isSecret(y) or not y or s <= 0 then return end
            local travel = (ask(bar, "GetHeight") or 0) - (ask(btn, "GetHeight") or 0)
            if travel <= 1 then return end
            local nextRatio = math.max(0, math.min(1, btn.__startRatio + (btn.__startY - (y / s)) / travel))
            onDragRatio(nextRatio)
        end)
    end)
    thumbBtn:SetScript("OnMouseUp", function(self)
        self.__dragging = false
        self:SetScript("OnUpdate", nil)
        paintThumb()
    end)
    thumbBtn:SetScript("OnHide", function(self)
        self.__dragging = false
        self.__over = false
        self:SetScript("OnUpdate", nil)
        paintThumb()
    end)

    bar:SetScript("OnMouseDown", function(_, button)
        if button ~= "LeftButton" or not GetCursorPosition then return end
        local _, cy = GetCursorPosition()
        local eff = ask(bar, "GetEffectiveScale") or 1
        if isSecret(cy) or not cy or eff <= 0 then return end
        local cursorY = cy / eff
        local tTop, tBot = ask(thumbBtn, "GetTop"), ask(thumbBtn, "GetBottom")
        if tTop and cursorY > tTop then
            onPage(-1)
        elseif tBot and cursorY < tBot then
            onPage(1)
        end
    end)
    bar:SetScript("OnMouseWheel", function(_, delta) if onWheel then onWheel(delta) end end)
    thumbBtn:SetScript("OnMouseWheel", function(_, delta) if onWheel then onWheel(delta) end end)

    bar.track = track
    bar.thumb = thumbBtn
    bar.thumbTex = thumbTex
    paintThumb()
    bar:Hide()
    return bar
end

function lib.AttachScrollFrameBar(scrollFrame, opts)
    if type(scrollFrame) ~= "table" then return nil end
    if scrollFrame.__bzScrollBar then return scrollFrame.__bzScrollBar end
    opts = opts or {}
    local parent = opts.parent or ask(scrollFrame, "GetParent") or scrollFrame
    local anchor = opts.anchor or (opts.parent and opts.parent) or scrollFrame
    local step = opts.wheelStep or 36
    local function rangeOf()
        local r = ask(scrollFrame, "GetVerticalScrollRange") or 0
        local child = ask(scrollFrame, "GetScrollChild")
        if child then
            local diff = (ask(child, "GetHeight") or 0) - (ask(scrollFrame, "GetHeight") or 0)
            if diff > r then r = diff end
        end
        return math.max(0, r)
    end
    local bar
    local function setScroll(val)
        local maxR = rangeOf()
        local clamped = math.max(0, math.min(maxR, val or 0))
        scrollFrame:SetVerticalScroll(clamped)
        if bar then bar:Sync() end
    end
    bar = buildInteractiveBar(parent, anchor, opts,
        function(dir)
            local page = math.max(32, (ask(scrollFrame, "GetHeight") or 120) * 0.8)
            setScroll((ask(scrollFrame, "GetVerticalScroll") or 0) + dir * page)
        end,
        function(ratio)
            setScroll(ratio * rangeOf())
        end,
        function(delta)
            local wheel = scrollFrame.GetScript and scrollFrame:GetScript("OnMouseWheel")
            if wheel then wheel(scrollFrame, delta) else setScroll((ask(scrollFrame, "GetVerticalScroll") or 0) - delta * step) end
        end
    )
    function bar:Sync()
        local maxR = rangeOf()
        local viewH = ask(scrollFrame, "GetHeight") or 0
        local trackH = ask(self, "GetHeight") or viewH
        if maxR <= 1 or viewH <= 4 or trackH <= 8 then
            self:Hide()
            return
        end
        local cur = math.max(0, math.min(maxR, ask(scrollFrame, "GetVerticalScroll") or 0))
        local ratio = cur / maxR
        self.__ratio = ratio
        local thumbH = math.max(18, math.min(trackH, trackH * viewH / (viewH + maxR)))
        local y = (trackH - thumbH) * ratio
        self.thumb:ClearAllPoints()
        self.thumb:SetPoint("TOPRIGHT", self, "TOPRIGHT", 0, -y)
        self.thumb:SetHeight(thumbH)
        self:Show()
    end
    if type(scrollFrame.HookScript) == "function" then
        pcall(scrollFrame.HookScript, scrollFrame, "OnVerticalScroll", function() bar:Sync() end)
        pcall(scrollFrame.HookScript, scrollFrame, "OnScrollRangeChanged", function() bar:Sync() end)
        pcall(scrollFrame.HookScript, scrollFrame, "OnSizeChanged", function() bar:Sync() end)
        pcall(scrollFrame.HookScript, scrollFrame, "OnShow", function()
            if C_Timer and C_Timer.After then C_Timer.After(0, function() bar:Sync() end) else bar:Sync() end
        end)
    end
    scrollFrame.__bzScrollBar = bar
    return bar
end

function lib.AttachRowListBar(host, opts)
    if type(host) ~= "table" or type(opts) ~= "table" or type(opts.getState) ~= "function" or type(opts.setOffset) ~= "function" then return nil end
    if host.__bzRowListBar and not opts.allowMultiple then return host.__bzRowListBar end
    local wheelStep = opts.wheelStep or 3
    local bar
    bar = buildInteractiveBar(opts.parent or host, opts.anchor or host, opts,
        function(dir)
            local offset, visible, total = opts.getState()
            offset, visible, total = tonumber(offset) or 0, math.max(1, tonumber(visible) or 1), tonumber(total) or 0
            local maxOff = math.max(0, total - visible)
            if maxOff <= 0 then return end
            opts.setOffset(math.max(0, math.min(maxOff, offset + dir * visible)))
            bar:Sync()
        end,
        function(ratio)
            local _, visible, total = opts.getState()
            visible, total = math.max(1, tonumber(visible) or 1), tonumber(total) or 0
            local maxOff = math.max(0, total - visible)
            if maxOff <= 0 then return end
            opts.setOffset(math.floor(ratio * maxOff + 0.5))
            bar:Sync()
        end,
        function(delta)
            local offset, visible, total = opts.getState()
            offset, visible, total = tonumber(offset) or 0, math.max(1, tonumber(visible) or 1), tonumber(total) or 0
            local maxOff = math.max(0, total - visible)
            if maxOff <= 0 then return end
            opts.setOffset(math.max(0, math.min(maxOff, offset - (tonumber(delta) or 0) * wheelStep)))
            bar:Sync()
        end
    )
    function bar:Sync()
        local offset, visible, total = opts.getState()
        offset, visible, total = tonumber(offset) or 0, math.max(1, tonumber(visible) or 1), tonumber(total) or 0
        local maxOff = math.max(0, total - visible)
        local trackH = ask(self, "GetHeight") or 0
        if maxOff <= 0 or trackH <= 8 then
            self:Hide()
            return
        end
        local clamped = math.max(0, math.min(maxOff, offset))
        local ratio = clamped / maxOff
        self.__ratio = ratio
        local thumbH = math.max(18, math.min(trackH, trackH * visible / total))
        local y = (trackH - thumbH) * ratio
        self.thumb:ClearAllPoints()
        self.thumb:SetPoint("TOPRIGHT", self, "TOPRIGHT", 0, -y)
        self.thumb:SetHeight(thumbH)
        self:Show()
    end
    if not opts.allowMultiple then host.__bzRowListBar = bar end
    return bar
end

function lib.KeepOnScreen(frame)
    if type(frame) ~= "table" or type(frame.GetHeight) ~= "function" then return end
    if not lib.fitted[frame] then
        lib.fitted[frame] = true
        if C_Timer and C_Timer.After then
            C_Timer.After(0, function()
                if lib.EnsureWindowResizeGrip then pcall(lib.EnsureWindowResizeGrip, frame) end
            end)
        end
        local function fit(self)
            if lib.FitToScreen then pcall(lib.FitToScreen, type(self) == "table" and self or frame) end
        end

        for _, method in ipairs({ "Show", "SetShown", "SetHeight", "SetSize" }) do
            if type(frame[method]) == "function" then hooksecurefunc(frame, method, fit) end
        end
        if type(frame.HookScript) == "function" then
            pcall(frame.HookScript, frame, "OnShow", fit)
            pcall(frame.HookScript, frame, "OnSizeChanged", fit)
        end
    end
    lib.FitToScreen(frame)
end

if not lib.fitEvents then
    lib.fitEvents = CreateFrame("Frame")
    pcall(lib.fitEvents.RegisterEvent, lib.fitEvents, "UI_SCALE_CHANGED")
    pcall(lib.fitEvents.RegisterEvent, lib.fitEvents, "DISPLAY_SIZE_CHANGED")
end
lib.fitEvents:SetScript("OnEvent", function()
    for frame in pairs(lib.fitted) do
        if frame:IsShown() and lib.FitToScreen then pcall(lib.FitToScreen, frame) end
    end
end)

if not lib.watcher and C_Timer and C_Timer.NewTicker then
    lib.watcher = C_Timer.NewTicker(2, function()
        if lib.RegisterKnownWindows and not inCombat() then pcall(lib.RegisterKnownWindows) end
        if lib.Watchdog then pcall(lib.Watchdog) end
        if lib.HookView and not lib.viewHooked then pcall(lib.HookView) end
        if lib.HookAim and not lib.aimHooked then pcall(lib.HookAim) end
        if lib.UpdateAimBinding then pcall(lib.UpdateAimBinding) end
    end)
end

function lib.OnCombatEvent(event)
    if event == "PLAYER_REGEN_DISABLED" then

        lib.combatHold = holding() and { current = lib.current, hud = lib.hudMode == true, focus = lib.GameHasFocus() } or nil

        pcall(lib.Select, nil)
        lib.hudMode = false
        if lib.nav then
            pcall(lib.nav.EnableGamePadButton, lib.nav, false)
            if ClearOverrideBindings then pcall(ClearOverrideBindings, lib.nav) end
            lib.boundSecure = false
        end
        if lib.aimOwner and ClearOverrideBindings then
            pcall(ClearOverrideBindings, lib.aimOwner)
            lib.aimBound = false
        end
        pcall(lib.UpdateHint)
        return
    end
    local saved = lib.combatHold
    lib.combatHold = nil
    if not saved or inCombat() or not lib.IsActive() or holding() then return end

    if lib.GameHasFocus() and not saved.focus then return end
    local window = topWindow()
    local list = window and targetsOf(window) or (saved.hud and hudTargets()) or {}
    if #list == 0 then return end
    lib.hudMode = not window
    lib.Capture()

    if saved.current and stillThere(list, saved.current) then lib.Select(saved.current) end
end

lib.combatWatch = lib.combatWatch or CreateFrame("Frame")
pcall(lib.combatWatch.RegisterEvent, lib.combatWatch, "PLAYER_REGEN_DISABLED")
pcall(lib.combatWatch.RegisterEvent, lib.combatWatch, "PLAYER_REGEN_ENABLED")

lib.combatWatch:SetScript("OnEvent", function(_, event)
    if lib.OnCombatEvent then pcall(lib.OnCombatEvent, event) end
end)
]====], "@BayzUIGamePad/GamePad.lua")
if not _bzFn then error(_bzErr) end
return _bzFn(LIB_VERSION, ...)
