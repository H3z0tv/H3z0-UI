local ADDON_NAME, ns = ...
local H3z0UI = H3z0UI
local GUI = H3z0UI and H3z0UI.GUI
if not GUI or type(GUI.CreateMainFrame) ~= "function" then return end
local C = GUI.Colors

---------------------------------------------------------------------------
-- Shell v3 (0.30.0): the options window's new look, on top of Shell v2.
--   * an icon bar on the far left: one big button per group of pages
--     (H3z0, Setup, Frames, Abilities, Interface, Gameplay), lit for the
--     group you are in; a click opens the group's first page
--   * a lit pill that glides to the chosen page in the page list
--   * the window fades in when it opens, the icon bar's buttons one by one
--   * a two-colour line along the top of the pages
-- Every page, tile and search keeps working: only new frames are added and
-- the page list moves to the right by the icon bar's width.
-- "/h3z0ui menu classic" turns the new look off (after /reload).
---------------------------------------------------------------------------

local WHITE = "Interface\\Buttons\\WHITE8x8"
local RAIL_W = 64
local BTN_W, BTN_H, BTN_GAP = 54, 50, 3
-- short names under the icon bar's buttons (by the group's name; other groups use their first word)
local SHORT = { ["H3z0 UI"] = "H3z0", ["Frames & Bars"] = "Frames", ["Abilities & Auras"] = "Abilities",
    ["Gameplay & Utilities"] = "Gameplay" }   -- (other groups use their first word)
local function ShortName(label)
    return SHORT[label] or (label and label:match("^(%S+)")) or label
end

local function Profile()
    local core = H3z0UI.H3z0UICore or ns.Addon
    return core and core.db and core.db.profile
end

-- 0.30.0 build 14: the icon bar is no longer the default look (Shell v4 is); "/h3z0ui menu rail" brings it back
local function IsClassic()
    local p = Profile()
    return not (p and p.optionsShell == "rail")
end

local function Accent()
    local a = C.accent or { 0.204, 0.827, 0.6, 1 }
    return a[1], a[2], a[3]
end

local function AccentLight()
    local a = C.accentLight or C.accent or { 0.4, 0.9, 0.7, 1 }
    return a[1], a[2], a[3]
end

local function MotionOn()
    return not GUI.IsOptionsMotionEnabled or GUI:IsOptionsMotionEnabled()
end

local function Animate(owner, key, duration, onUpdate, onFinish)
    local UK = ns.UIKit
    if MotionOn() and UK and UK.AnimateValue then
        UK.AnimateValue(owner, key, {
            fromValue = 0, toValue = 1, duration = duration,
            onUpdate = function(o, _, p) onUpdate(o, 1 - (1 - p) ^ 3) end,
            onFinish = onFinish,
        })
    else
        onUpdate(owner, 1)
        if onFinish then onFinish(owner) end
    end
end

local function Rounded(frame, radius, fill, border)
    local R = ns.UIKit and ns.UIKit.CreateRoundedSurface
    if R then
        local s = R(frame, { radius = radius, bgColor = fill, borderColor = border })
        return s
    end
    local t = frame:CreateTexture(nil, "BACKGROUND")
    t:SetAllPoints()
    t:SetColorTexture(fill[1], fill[2], fill[3], fill[4])
    return { SetColors = function(_, _, bg) t:SetColorTexture(bg[1], bg[2], bg[3], bg[4]) end }
end

local function Font(fs, size)
    local path = GUI:GetFontPath()
    if ns.Helpers and ns.Helpers.ApplyFontWithFallback then
        ns.Helpers.ApplyFontWithFallback(fs, path, size, "")
    else
        fs:SetFont(path, size, "")
    end
end

---------------------------------------------------------------------------
-- which group a page belongs to
---------------------------------------------------------------------------
local function GroupOfTile(tile)
    local groups = GUI.SidebarGroups
    if not (groups and tile) then return nil end
    for gi, def in ipairs(groups) do
        for _, id in ipairs(def[2]) do
            if id == tile.id then return gi end
        end
    end
    return nil
end

local function TilesOfGroup(frame, gi)
    local groups = GUI.SidebarGroups
    local def = groups and groups[gi]
    if not def then return {} end
    local byId = {}
    for _, tile in ipairs(frame._tiles or {}) do byId[tile.id] = tile end
    local list = {}
    for _, id in ipairs(def[2]) do
        if byId[id] then list[#list + 1] = byId[id] end
    end
    return list
end

---------------------------------------------------------------------------
-- the gliding pill behind the chosen page in the page list
---------------------------------------------------------------------------
local function BuildPill(frame)
    local parent = frame._sidebarScrollChild
    if not parent then return end
    local pill = CreateFrame("Frame", nil, parent)
    pill:SetHeight(26)
    pill:EnableMouse(false)
    local r, g, b = Accent()
    pill.surface = Rounded(pill, 8, { r, g, b, 0.16 }, { r, g, b, 0.35 })
    pill.bar = pill:CreateTexture(nil, "OVERLAY")
    pill.bar:SetTexture(WHITE)
    pill.bar:SetWidth(3)
    pill.bar:SetPoint("TOPLEFT", 1, -5)
    pill.bar:SetPoint("BOTTOMLEFT", 1, 5)
    pill.bar:SetVertexColor(r, g, b, 1)
    pill:Hide()
    frame._v3Pill = pill
    return pill
end

local function MovePill(frame, tile, instant)
    local pill = frame._v3Pill or BuildPill(frame)
    if not pill then return end
    if not (tile and tile._sidebarTop and tile:IsShown()) then pill:Hide() return end
    local parent = frame._sidebarScrollChild
    pill:SetFrameLevel(math.max(0, tile:GetFrameLevel() - 1))
    local toY, h = tile._sidebarTop, tile:GetHeight()
    local fromY = pill._y or toY
    pill:SetHeight(h)
    if not pill:IsShown() or instant then fromY = toY end
    pill:Show()
    local function Place(y)
        pill._y = y
        pill:ClearAllPoints()
        pill:SetPoint("TOPLEFT", parent, "TOPLEFT", 6, -y)
        pill:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -6, -y)
    end
    if fromY == toY then Place(toY) return end
    Animate(pill, "v3pill", 0.22, function(_, e) Place(fromY + (toY - fromY) * e) end)
    -- a soft flash as it lands
    Animate(pill.bar, "v3pillbar", 0.4, function(bar, e) bar:SetAlpha(0.4 + 0.6 * e) end)
end

---------------------------------------------------------------------------
-- the icon bar
---------------------------------------------------------------------------
local function PaintRail(frame)
    local rail = frame._v3Rail
    if not rail then return end
    local r, g, b = Accent()
    -- (pairs: a group without pages leaves a hole in the list)
    for gi, btn in pairs(rail.buttons) do
        local on = gi == rail.active
        local hover = btn._hover
        btn.surface:SetColors({ r, g, b, on and 0.45 or 0 }, { r, g, b, on and 0.2 or (hover and 0.08 or 0) })
        btn.bar:SetShown(on)
        btn.bar:SetVertexColor(r, g, b, 1)
        if on then
            btn.icon:SetVertexColor(r, g, b, 1)
            btn.label:SetTextColor(1, 1, 1, 1)
        else
            local d = C.textDim or { 0.7, 0.7, 0.7, 1 }
            btn.icon:SetVertexColor(d[1], d[2], d[3], hover and 1 or 0.75)
            btn.label:SetTextColor(d[1], d[2], d[3], hover and 1 or 0.8)
        end
    end
end

local function Pulse(btn)
    local base = 22
    Animate(btn.icon, "v3pulse", 0.35, function(icon, e)
        local s = base + 5 * math.sin(e * math.pi)
        icon:SetSize(s, s)
    end, function(icon) icon:SetSize(base, base) end)
end

-- the page list shows only the pages of the chosen group (pages that belong to no group stay)
local function FilterSidebar(frame, gi)
    local groups = GUI.SidebarGroups
    local parent = frame._sidebarScrollChild
    if not (groups and parent and gi) then return end
    local byId, inGroup = {}, {}
    for _, tile in ipairs(frame._tiles or {}) do byId[tile.id] = tile end
    for _, def in ipairs(groups) do
        for _, id in ipairs(def[2]) do inGroup[id] = true end
    end
    local y = 5
    for index, def in ipairs(groups) do
        local label = frame._sidebarGroups and frame._sidebarGroups[index]
        local show = index == gi
        if label then
            label:SetShown(show)
            if show then
                label:ClearAllPoints()
                label:SetPoint("TOPLEFT", parent, "TOPLEFT", 14, -y)
                label:SetPoint("RIGHT", parent, "RIGHT", -10, 0)
                y = y + 24
            end
        end
        for _, id in ipairs(def[2]) do
            local tile = byId[id]
            if tile then
                tile:SetShown(show)
                if show then
                    tile._sidebarTop = y
                    tile:ClearAllPoints()
                    tile:SetPoint("TOPLEFT", parent, "TOPLEFT", 6, -y)
                    tile:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -6, -y)
                    y = y + tile:GetHeight() + 2
                end
            end
        end
    end
    y = y + 5
    for _, tile in ipairs(frame._tiles or {}) do
        if not inGroup[tile.id] and tile._sidebarBucket == "top" then
            tile:Show()
            tile._sidebarTop = y
            tile:ClearAllPoints()
            tile:SetPoint("TOPLEFT", parent, "TOPLEFT", 6, -y)
            tile:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -6, -y)
            y = y + tile:GetHeight() + 2
        end
    end
    parent:SetHeight(y)
    local scroll = frame._sidebarScroll
    local UK = ns.UIKit
    local ctl = scroll and UK and UK.GetSmoothScroll and UK.GetSmoothScroll(scroll)
    if ctl and ctl.ScrollTo then pcall(ctl.ScrollTo, ctl, 0, true)
    elseif scroll and scroll.SetVerticalScroll then pcall(scroll.SetVerticalScroll, scroll, 0) end
    if frame._sidebarClampScroll then pcall(frame._sidebarClampScroll) end
    if frame._sidebarUpdateThumb then pcall(frame._sidebarUpdateThumb) end
    -- the new list fades in
    Animate(parent, "v3list", 0.2, function(p, e) p:SetAlpha(0.2 + 0.8 * e) end, function(p) p:SetAlpha(1) end)
end

local function SetActiveGroup(frame, gi, pulse)
    local rail = frame._v3Rail
    if not rail or rail.active == gi then return end
    rail.active = gi
    PaintRail(frame)
    if gi then pcall(FilterSidebar, frame, gi) end
    if pulse and gi and rail.buttons[gi] then Pulse(rail.buttons[gi]) end
end

local function ScrollToGroup(frame, gi)
    local scroll = frame._sidebarScroll
    local tiles = TilesOfGroup(frame, gi)
    local top
    for _, tile in ipairs(tiles) do
        if tile._sidebarTop and (not top or tile._sidebarTop < top) then top = tile._sidebarTop end
    end
    if not (scroll and top and scroll.SetVerticalScroll) then return end
    local target = math.max(0, top - 30)
    -- glide there with the list's own smooth scrolling (it keeps the scroll in range)
    local UK = ns.UIKit
    local ctl = UK and UK.GetSmoothScroll and UK.GetSmoothScroll(scroll)
    if ctl and ctl.ScrollTo then
        pcall(ctl.ScrollTo, ctl, target, not MotionOn())
    else
        local range = (scroll.GetVerticalScrollRange and scroll:GetVerticalScrollRange()) or 0
        pcall(scroll.SetVerticalScroll, scroll, math.min(range, target))
    end
    if frame._sidebarClampScroll then pcall(frame._sidebarClampScroll) end
end

local function BuildRail(frame)
    local groups = GUI.SidebarGroups
    if not groups or not frame.sidebar then return end
    local rail = CreateFrame("Frame", nil, frame)
    rail:SetPoint("TOPLEFT", frame, "TOPLEFT", 8, -8)
    rail:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 8, 8)
    rail:SetWidth(RAIL_W)
    rail:SetFrameLevel(frame:GetFrameLevel() + 5)
    Rounded(rail, 12, { 1, 1, 1, 0.03 }, { 1, 1, 1, 0.06 })
    rail.buttons = {}

    local y = -10
    for gi, def in ipairs(groups) do
        local tiles = TilesOfGroup(frame, gi)
        if #tiles > 0 then
            local btn = CreateFrame("Button", nil, rail)
            btn:SetSize(BTN_W, BTN_H)
            btn:SetPoint("TOP", rail, "TOP", 0, y)
            y = y - BTN_H - BTN_GAP
            btn.surface = Rounded(btn, 10, { 1, 1, 1, 0 }, { 1, 1, 1, 0 })
            btn.bar = btn:CreateTexture(nil, "OVERLAY")
            btn.bar:SetTexture(WHITE)
            btn.bar:SetWidth(3)
            btn.bar:SetPoint("TOPLEFT", btn, "TOPLEFT", -5, -12)
            btn.bar:SetPoint("BOTTOMLEFT", btn, "BOTTOMLEFT", -5, 12)
            btn.bar:Hide()
            btn.icon = btn:CreateTexture(nil, "ARTWORK")
            btn.icon:SetSize(22, 22)
            btn.icon:SetPoint("TOP", btn, "TOP", 0, -8)
            local first = tiles[1]
            local iconPath = first.iconTexture and first.iconTexture:GetTexture()
            if iconPath then btn.icon:SetTexture(iconPath) else btn.icon:SetColorTexture(1, 1, 1, 0.5) end
            btn.label = btn:CreateFontString(nil, "OVERLAY")
            Font(btn.label, 9)
            btn.label:SetPoint("BOTTOM", btn, "BOTTOM", 0, 7)
            btn.label:SetWidth(BTN_W - 2)
            btn.label:SetWordWrap(false)
            btn.label:SetText(ShortName(def[1]))
            btn.groupIndex = gi
            btn:SetScript("OnEnter", function(self)
                self._hover = true
                PaintRail(frame)
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetText(def[1], 1, 1, 1)
                for _, tile in ipairs(TilesOfGroup(frame, gi)) do
                    GameTooltip:AddLine((tile.config and tile.config.name) or tile.id, 0.75, 0.75, 0.75)
                end
                GameTooltip:Show()
            end)
            btn:SetScript("OnLeave", function(self)
                self._hover = nil
                PaintRail(frame)
                GameTooltip:Hide()
            end)
            btn:SetScript("OnClick", function()
                local list = TilesOfGroup(frame, gi)
                local target = list[1]
                -- stay on the open page when it is in this group already
                local current = frame._lastTileIndex and frame._tiles and frame._tiles[frame._lastTileIndex]
                if current and GroupOfTile(current) == gi then target = current end
                if target then
                    if frame._searchBox and frame._searchBox.editBox then frame._searchBox.editBox:SetText("") end
                    if frame._searchResultsArea then frame._searchResultsArea:Hide() end
                    if frame._tileContent then frame._tileContent:Show() end
                    GUI:SelectFeatureTile(frame, target.index)
                end
                SetActiveGroup(frame, gi, true)
            end)
            rail.buttons[gi] = btn
        end
    end
    frame._v3Rail = rail

    -- buttons shrink a little when the window is too short for all of them (labels go first)
    local function Fit()
        local list = {}
        for gi = 1, #groups do if rail.buttons[gi] then list[#list + 1] = rail.buttons[gi] end end
        local avail = (rail:GetHeight() or 0) - 16
        if avail <= 0 or #list == 0 then return end
        local h = math.min(BTN_H, math.floor(avail / #list) - BTN_GAP)
        local withLabel = h >= 40
        local yy = -10
        for _, btn in ipairs(list) do
            btn:SetHeight(math.max(26, h))
            btn:ClearAllPoints()
            btn:SetPoint("TOP", rail, "TOP", 0, yy)
            yy = yy - math.max(26, h) - BTN_GAP
            btn.label:SetShown(withLabel)
            btn.icon:ClearAllPoints()
            if withLabel then btn.icon:SetPoint("TOP", btn, "TOP", 0, -8) else btn.icon:SetPoint("CENTER") end
        end
    end
    rail:SetScript("OnSizeChanged", Fit)
    C_Timer.After(0, Fit)

    -- the page list moves right by the icon bar's width
    local sb = frame.sidebar
    sb:ClearAllPoints()
    sb:SetPoint("TOPLEFT", frame, "TOPLEFT", 8 + RAIL_W + 6, -35)
    sb:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 8 + RAIL_W + 6, 10)
    PaintRail(frame)
end

---------------------------------------------------------------------------
-- opening: the window fades in, the icon bar's buttons one after another
---------------------------------------------------------------------------
local function OpenAnimation(frame)
    local rail = frame._v3Rail
    Animate(frame, "v3open", 0.22, function(f, e) f:SetAlpha(0.15 + 0.85 * e) end,
        function(f) f:SetAlpha(1) end)
    if rail then
        local n = 0
        for _ in pairs(rail.buttons) do n = n + 1 end
        Animate(rail, "v3railin", 0.45, function(_, e)
            local i = 0
            for gi = 1, 20 do
                local btn = rail.buttons[gi]
                if btn then
                    i = i + 1
                    local t = math.max(0, math.min(1, e * (1 + n * 0.12) - (i - 1) * 0.12))
                    btn:SetAlpha(t)
                end
            end
        end, function()
            for _, btn in pairs(rail.buttons) do btn:SetAlpha(1) end
        end)
    end
end

---------------------------------------------------------------------------
local function Apply(frame)
    if frame._shellV3 then return end
    frame._shellV3 = true

    -- the pages are added after the window is made: the icon bar is built once the page list is laid out
    hooksecurefunc(GUI, "LayoutSidebarGroups", function(_, f)
        if f ~= frame or frame._v3Rail then return end
        local ok, err = pcall(BuildRail, frame)
        if not ok and geterrorhandler then geterrorhandler()(err) end
        -- the title bar's controls move right with the page list
        if frame._accentSwatch and frame._titleBar then
            frame._accentSwatch:ClearAllPoints()
            frame._accentSwatch:SetPoint("TOPLEFT", frame._titleBar, "TOPLEFT", (GUI.SIDEBAR_WIDTH or 200) + RAIL_W + 20, -8)
        end
        if frame._titleText then frame._titleText:Hide() end
    end)
    hooksecurefunc(GUI, "LayoutSidebarGroups", function(_, f)
        if f ~= frame or not frame._v3Rail or not frame._v3Rail.active then return end
        pcall(FilterSidebar, frame, frame._v3Rail.active)
    end)

    -- two-colour line along the top of the pages
    if frame.contentArea then
        local line = frame.contentArea:CreateTexture(nil, "OVERLAY")
        line:SetTexture(WHITE)
        line:SetHeight(2)
        line:SetPoint("BOTTOMLEFT", frame.contentArea, "TOPLEFT", 10, 2)
        line:SetPoint("BOTTOMRIGHT", frame.contentArea, "TOPRIGHT", -10, 2)
        local function Paint()
            local r, g, b = Accent()
            local lr, lg, lb = AccentLight()
            line:SetGradient("HORIZONTAL", CreateColor(r, g, b, 0.95), CreateColor(lr, lg, lb, 0.05))
        end
        Paint()
        frame._v3Line = line
        frame._v3PaintLine = Paint
    end

    -- the chosen page: pill in the page list, lit group in the icon bar
    hooksecurefunc(GUI, "SelectFeatureTile", function(_, f, index)
        if f ~= frame then return end
        local tile = frame._tiles and frame._tiles[index]
        if not tile then return end
        local before = frame._v3Rail and frame._v3Rail.active
        SetActiveGroup(frame, GroupOfTile(tile), false)
        local changed = frame._v3Rail and frame._v3Rail.active ~= before
        MovePill(frame, tile, changed)
    end)

    frame:HookScript("OnShow", function()
        OpenAnimation(frame)
        local tile = frame._lastTileIndex and frame._tiles and frame._tiles[frame._lastTileIndex]
        if tile then
            C_Timer.After(0, function()
                SetActiveGroup(frame, GroupOfTile(tile), false)
                MovePill(frame, tile, true)
            end)
        end
    end)

    -- keep the colours in step with the theme colour
    if type(GUI.RefreshAccentColor) == "function" then
        hooksecurefunc(GUI, "RefreshAccentColor", function()
            PaintRail(frame)
            if frame._v3PaintLine then frame._v3PaintLine() end
            local pill = frame._v3Pill
            if pill and pill.surface then
                local r, g, b = Accent()
                pill.surface:SetColors({ r, g, b, 0.35 }, { r, g, b, 0.16 })
                pill.bar:SetVertexColor(r, g, b, 1)
            end
        end)
    end
end

-- wider default window: room for the icon bar (only when you never sized the window yourself)
if not IsClassic() and GUI.PANEL_WIDTH and not GUI._v3Widened then
    GUI._v3Widened = true
    GUI.PANEL_WIDTH = GUI.PANEL_WIDTH + RAIL_W + 6
    if GUI.PANEL_MIN_WIDTH then GUI.PANEL_MIN_WIDTH = GUI.PANEL_MIN_WIDTH + RAIL_W + 6 end
end

local original = GUI.CreateMainFrame
function GUI:CreateMainFrame(...)
    local existed = self.MainFrame ~= nil
    local frame = original(self, ...)
    if frame and not existed and not IsClassic() then
        local ok, err = pcall(Apply, frame)
        if not ok and geterrorhandler then geterrorhandler()(err) end
    end
    return frame
end

ns.H3z0UI_ShellV3 = { Apply = Apply }
