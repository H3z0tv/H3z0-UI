--[[
    H3z0 UI Tools - the Tools button on the minimap.

    Left-click: a small panel with a button for each tool (Gear Lens, Gold Desk, Roster, Pathfinder);
    a click on one opens or closes its window. Right-click: the Tools page of the options.
    Drag it round the minimap's edge. The minimap button bag (Minimap page) collects it like any other.
    Setting: profile.tools.minimap = { hide = false, angle = 200 }  (Tools page > Minimap Button)
]]

local ADDON_NAME, ns = ...
local SC = H3z0UI_SB
local T = SC and SC.Tools
if not T then return end

local ICON = "Interface\\Icons\\INV_Misc_Gear_01"
local WHITE = "Interface\\Buttons\\WHITE8x8"

local function Store()
    local s = T.Settings()
    if not s then return { hide = false, angle = 200 } end
    s.minimap = type(s.minimap) == "table" and s.minimap or { hide = false, angle = 200 }
    if s.minimap.angle == nil then s.minimap.angle = 200 end
    return s.minimap
end

local function AnyOn()
    for _, d in ipairs(T.DEFS) do if T.Enabled(d.id) then return true end end
    return false
end

local button, panel

---------------------------------------------------------------------------
-- placement on the minimap's edge
---------------------------------------------------------------------------
local function Place()
    if not (button and Minimap) then return end
    -- the button bag may have taken it: then it is not ours to place
    if button:GetParent() ~= Minimap then return end
    local a = math.rad(tonumber(Store().angle) or 200)
    local w, h = Minimap:GetWidth() or 140, Minimap:GetHeight() or 140
    local square = GetMinimapShape and GetMinimapShape() == "SQUARE"
    local x, y = math.cos(a), math.sin(a)
    if square then
        local m = math.max(math.abs(x), math.abs(y))
        x, y = x / m, y / m
        x, y = x * (w / 2 + 2), y * (h / 2 + 2)
    else
        x, y = x * (w / 2 + 5), y * (h / 2 + 5)
    end
    button:ClearAllPoints()
    button:SetPoint("CENTER", Minimap, "CENTER", x, y)
end

local function DragUpdate()
    local mx, my = Minimap:GetCenter()
    local cx, cy = GetCursorPosition()
    local scale = Minimap:GetEffectiveScale()
    cx, cy = cx / scale, cy / scale
    Store().angle = math.deg(math.atan2(cy - my, cx - mx)) % 360
    Place()
end

---------------------------------------------------------------------------
-- the panel of tools
---------------------------------------------------------------------------
local function BuildPanel()
    local K = SC.Kit
    local p = CreateFrame("Frame", "H3z0UIToolsMinimapPanel", UIParent, "BackdropTemplate")
    p:SetFrameStrata("DIALOG")
    p:SetClampedToScreen(true)
    p:EnableMouse(true)
    if p.SetBackdrop then
        p:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
        p:SetBackdropColor(0.04, 0.055, 0.075, 0.96)
        p:SetBackdropBorderColor(0, 0, 0, 1)
    end
    p.title = p:CreateFontString(nil, "OVERLAY")
    p.title:SetFont("Interface\\AddOns\\H3z0UI\\assets\\hub\\Barlow-SemiBold.ttf", 12, "")
    p.title:SetTextColor(0.902, 0.710, 0.337)
    p.title:SetPoint("TOPLEFT", 10, -8)
    p.title:SetText("Tools")
    p.rows = {}
    p:Hide()
    tinsert(UISpecialFrames, "H3z0UIToolsMinimapPanel")
    -- a click anywhere else closes it
    p:SetScript("OnShow", function(self) self.shownAt = GetTime() end)
    pcall(p.RegisterEvent, p, "GLOBAL_MOUSE_DOWN")
    p:SetScript("OnEvent", function(self)
        if not self:IsShown() or (GetTime() - (self.shownAt or 0)) < 0.05 then return end
        if self:IsMouseOver() or (button and button:IsMouseOver()) then return end
        self:Hide()
    end)
    return p
end

local function Row(p, i)
    local r = p.rows[i]
    if r then return r end
    r = CreateFrame("Button", nil, p)
    r:SetHeight(26)
    r.hl = r:CreateTexture(nil, "BACKGROUND")
    r.hl:SetAllPoints()
    r.hl:SetTexture(WHITE)
    r.hl:SetVertexColor(1, 1, 1, 0.06)
    r.hl:Hide()
    r.icon = r:CreateTexture(nil, "ARTWORK")
    r.icon:SetSize(20, 20)
    r.icon:SetPoint("LEFT", 6, 0)
    r.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    r.text = r:CreateFontString(nil, "OVERLAY")
    r.text:SetFont("Interface\\AddOns\\H3z0UI\\assets\\hub\\Barlow-SemiBold.ttf", 12.5, "")
    r.text:SetPoint("LEFT", r.icon, "RIGHT", 8, 0)
    r.text:SetTextColor(0.953, 0.965, 0.980)
    r.state = r:CreateFontString(nil, "OVERLAY")
    r.state:SetFont("Interface\\AddOns\\H3z0UI\\assets\\hub\\Barlow-SemiBold.ttf", 10.5, "")
    r.state:SetPoint("RIGHT", -8, 0)
    r:SetScript("OnEnter", function(self)
        self.hl:Show()
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(self.def.name, 1, 1, 1)
        GameTooltip:AddLine(self.def.desc, 0.8, 0.8, 0.8, true)
        if not T.Enabled(self.def.id) then GameTooltip:AddLine("Off: switch it on in the Tools page of the options.", 1, 0.5, 0.4, true) end
        GameTooltip:Show()
    end)
    r:SetScript("OnLeave", function(self) self.hl:Hide(); GameTooltip:Hide() end)
    r:SetScript("OnClick", function(self)
        p:Hide()
        if T.Enabled(self.def.id) then T.Toggle(self.def.id) else T.OpenSettings() end
    end)
    p.rows[i] = r
    return r
end

local function Fill(p)
    local y = -28
    for i, def in ipairs(T.DEFS) do
        local r = Row(p, i)
        r.def = def
        r.icon:SetTexture(def.icon)
        r.text:SetText(def.name)
        local on = T.Enabled(def.id)
        local w = T.windows[def.tab]
        if not on then
            r.state:SetText("off"); r.state:SetTextColor(0.6, 0.6, 0.6)
            r.icon:SetDesaturated(true); r:SetAlpha(0.6)
        elseif w and w:IsShown() then
            r.state:SetText("open"); r.state:SetTextColor(0.55, 0.85, 1)
            r.icon:SetDesaturated(false); r:SetAlpha(1)
        else
            r.state:SetText(""); r.icon:SetDesaturated(false); r:SetAlpha(1)
        end
        r:ClearAllPoints()
        r:SetPoint("TOPLEFT", p, "TOPLEFT", 4, y)
        r:SetPoint("TOPRIGHT", p, "TOPRIGHT", -4, y)
        r:Show()
        y = y - 26
    end
    p:SetSize(190, -y + 6)
end

local function TogglePanel()
    panel = panel or BuildPanel()
    if panel:IsShown() then panel:Hide() return end
    Fill(panel)
    panel:ClearAllPoints()
    -- open towards the middle of the screen
    local bx, by = button:GetCenter()
    local sw, sh = UIParent:GetWidth(), UIParent:GetHeight()
    local scale = button:GetEffectiveScale() / UIParent:GetEffectiveScale()
    bx, by = (bx or 0) * scale, (by or 0) * scale
    local v = by > sh / 2 and "TOP" or "BOTTOM"
    local h = bx > sw / 2 and "RIGHT" or "LEFT"
    local rv = v == "TOP" and "BOTTOM" or "TOP"
    panel:SetPoint(v .. h, button, rv .. h, 0, v == "TOP" and -4 or 4)
    panel:Show()
end

-- the options' Tools page
function T.OpenSettings()
    local A = _G.H3z0UI
    if A and A.EnsureOptionsLoaded then pcall(A.EnsureOptionsLoaded, A) end
    local G = A and A.GUI
    if not G then return end
    if G.Show then pcall(G.Show, G) end
    local frame = G.MainFrame
    if not (frame and frame._tiles and G.SelectFeatureTile) then return end
    for i, t in ipairs(frame._tiles) do
        if t.id == "h3z_tools" then pcall(G.SelectFeatureTile, G, frame, i) break end
    end
end

---------------------------------------------------------------------------
-- the button
---------------------------------------------------------------------------
local function Build()
    if button or not Minimap then return end
    local b = CreateFrame("Button", "H3z0UIToolsMinimapButton", Minimap)
    b:SetSize(31, 31)
    b:SetFrameStrata("MEDIUM")
    b:SetFrameLevel((Minimap:GetFrameLevel() or 1) + 8)
    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    b:RegisterForDrag("LeftButton")
    b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    b.bg = b:CreateTexture(nil, "BACKGROUND")
    b.bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
    b.bg:SetSize(20, 20)
    b.bg:SetPoint("TOPLEFT", 7, -5)
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetTexture(ICON)
    b.icon:SetSize(18, 18)
    b.icon:SetPoint("TOPLEFT", 7, -6)
    b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    b.border = b:CreateTexture(nil, "OVERLAY")
    b.border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    b.border:SetSize(53, 53)
    b.border:SetPoint("TOPLEFT")
    b:SetScript("OnClick", function(self, btn)
        if btn == "RightButton" then
            if panel then panel:Hide() end
            T.OpenSettings()
        else
            TogglePanel()
        end
    end)
    b:SetScript("OnDragStart", function(self)
        if self:GetParent() ~= Minimap then return end
        self:SetScript("OnUpdate", DragUpdate)
    end)
    b:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
    b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:SetText("|cFF30D1FFH3z0 UI|r Tools", 1, 1, 1)
        GameTooltip:AddLine("Left-click: Gear Lens, Gold Desk, Roster, Pathfinder", 1, 1, 1)
        GameTooltip:AddLine("Right-click: the Tools page", 1, 1, 1)
        GameTooltip:AddLine("Drag: move it round the minimap", 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    button = b
    Place()
end

function T.ApplyMinimap()
    local hide = Store().hide or not AnyOn()
    if hide then
        if button then button:Hide() end
        if panel then panel:Hide() end
        return
    end
    Build()
    if button then button:Show(); Place() end
end

if ns.WhenLoggedIn then
    ns.WhenLoggedIn(function() C_Timer.After(1, function() pcall(T.ApplyMinimap) end) end)
else
    local f = CreateFrame("Frame")
    f:RegisterEvent("PLAYER_LOGIN")
    f:SetScript("OnEvent", function() C_Timer.After(1, function() pcall(T.ApplyMinimap) end) end)
end
