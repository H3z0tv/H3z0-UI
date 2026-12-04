local ADDON_NAME, ns = ...
local H3z0UI = H3z0UI
local GUI = H3z0UI and H3z0UI.GUI
if not GUI or type(GUI.CreateMainFrame) ~= "function" then return end
local C = GUI.Colors

---------------------------------------------------------------------------
-- Shell v4 "Hub" (0.30.0 build 16): the options window in the Stormcall
-- window design (GPL-3.0; its art is in H3z0UI\assets\hub, see NOTICE.txt),
-- with H3z0 UI's own pages inside it.
--
--   * the window: ink field, storm light at the top, grain, vignette, a quiet
--     slate rim and a stormlight seam along the top edge, cut corners
--   * the menu: the darkest column, our logo and name over it, group labels
--     in the game's heading gold, quiet rows; the page you are on has a gold
--     bar, a gold wash and a white name; its own pages open under it
--   * the head: the page's group over its title (Marcellus, heading gold),
--     the search field, who you are (portrait, name, level, where), close
--   * the footer: gold, bags and durability
-- Each part is built in its own protected step: a part that fails is left
-- out and named by /h3z0ui menucheck, the rest still works.
-- "/h3z0ui menu rail" = the icon bar look, "/h3z0ui menu classic" = no new look.
---------------------------------------------------------------------------

local MEDIA = "Interface\\AddOns\\H3z0UI\\assets\\hub\\"
local WHITE = "Interface\\Buttons\\WHITE8x8"
local GROUPS_W, LIST_W = 58, 204
local RAIL_FULL, RAIL_MIN, HEAD, FOOT = 58 + 204, 58, 78, 30
local ROW, SUB, LABEL_H, GAP = 27, 23, 26, 12

local function H(h)
    h = h:gsub("#", "")
    return { tonumber(h:sub(1, 2), 16) / 255, tonumber(h:sub(3, 4), 16) / 255, tonumber(h:sub(5, 6), 16) / 255 }
end
local P = {
    abyss = H("#030406"), well = H("#05070A"),
    sideLo = H("#040507"), sideHi = H("#06080B"),
    pageLo = H("#0A0D12"), pageHi = H("#10141B"),
    steel = H("#8592A8"), frost = H("#DCE6F4"),
    goldHi = H("#FFE3A1"), gold = H("#E6B556"), goldLo = H("#D4A04A"),
    tide = H("#8FD3FF"), stormLo = H("#2F7FC0"),
    tx = H("#F3F6FA"), tx2 = H("#BAC4D3"), tx3 = H("#97A3B7"),
}
local FONT = { text = MEDIA .. "Barlow-Medium.ttf", semi = MEDIA .. "Barlow-SemiBold.ttf",
    bold = MEDIA .. "Barlow-Bold.ttf", title = "Interface\\AddOns\\H3z0UI\\assets\\Marcellus-Regular.ttf" }

local function WowGold()
    local c = rawget(_G, "NORMAL_FONT_COLOR")
    if type(c) == "table" and type(c.r) == "number" then return { c.r, c.g, c.b } end
    return { 1, 0.82, 0 }
end

local errors = {}
GUI.ShellErrors = errors
local function Step(name, fn, ...)
    local ok, err = pcall(fn, ...)
    if not ok then
        errors[#errors + 1] = name .. ": " .. tostring(err)
        if geterrorhandler then pcall(geterrorhandler(), "H3z0 UI options window (" .. name .. "): " .. tostring(err)) end
    end
    return ok
end

local function Profile()
    local core = H3z0UI.H3z0UICore or ns.Addon
    return core and core.db and core.db.profile
end

local function IsActive()
    local p = Profile()
    local mode = p and p.optionsShell
    return mode ~= "classic" and mode ~= "rail"
end

local function Settings()
    local p = Profile()
    if not p then return { folded = {} } end
    if type(p.optionsMenu) ~= "table" then p.optionsMenu = {} end
    if type(p.optionsMenu.folded) ~= "table" then p.optionsMenu.folded = {} end
    return p.optionsMenu
end
local function IsNarrow() return Settings().narrow == true end
local function RailW() return IsNarrow() and RAIL_MIN or RAIL_FULL end

local function MotionOn() return not GUI.IsOptionsMotionEnabled or GUI:IsOptionsMotionEnabled() end
local function Animate(owner, key, duration, onUpdate, onFinish)
    local UK = ns.UIKit
    if MotionOn() and UK and UK.AnimateValue then
        UK.AnimateValue(owner, key, { fromValue = 0, toValue = 1, duration = duration,
            onUpdate = function(o, _, p) onUpdate(o, 1 - (1 - p) ^ 3) end, onFinish = onFinish })
    else
        onUpdate(owner, 1)
        if onFinish then onFinish(owner) end
    end
end

---------------------------------------------------------------------------
-- drawing kit (same pieces and values as the reference design)
---------------------------------------------------------------------------
local function Tex(parent, file, layer, color, sub)
    local t = parent:CreateTexture(nil, layer or "ARTWORK", nil, sub)
    t:SetTexture(file and (MEDIA .. file) or WHITE)
    if color then t:SetVertexColor(color[1], color[2], color[3], color[4] or 1) end
    return t
end

local function Slice(parent, file, margin, layer, color, sub)
    local t = Tex(parent, file, layer, color, sub)
    if t.SetTextureSliceMargins then
        t:SetTextureSliceMargins(margin, margin, margin, margin)
        if t.SetTextureSliceMode and Enum and Enum.UITextureSliceMode then
            t:SetTextureSliceMode(Enum.UITextureSliceMode.Stretched)
        end
    end
    return t
end

local function Gradient(t, lo, hi, a)
    if t.SetGradient and CreateColor then
        t:SetVertexColor(1, 1, 1, 1)
        t:SetGradient("VERTICAL", CreateColor(lo[1], lo[2], lo[3], a or 1), CreateColor(hi[1], hi[2], hi[3], a or 1))
    else
        t:SetVertexColor(lo[1], lo[2], lo[3], a or 1)
    end
end

local function SetFont(fs, role, size, flags)
    local ok, res = pcall(fs.SetFont, fs, FONT[role] or FONT.text, size, flags or "")
    if not ok or res == false or not fs:GetFont() then
        local path = GUI.GetFontPath and GUI:GetFontPath() or STANDARD_TEXT_FONT
        pcall(fs.SetFont, fs, path, size, flags or "")
    end
end

local function Text(parent, role, size, color, justify, layer)
    local fs = parent:CreateFontString(nil, layer or "OVERLAY")
    SetFont(fs, role, size)
    fs:SetShadowOffset(1, -1)
    fs:SetShadowColor(0, 0, 0, 0.9)
    fs:SetJustifyH(justify or "LEFT")
    color = color or P.tx
    fs:SetTextColor(color[1], color[2], color[3], 1)
    fs:SetWordWrap(false)
    return fs
end

local function Paint(fs, c) fs:SetTextColor(c[1], c[2], c[3], 1) end

---------------------------------------------------------------------------
-- live figures
---------------------------------------------------------------------------
local function FreeBagSlots()
    local num = (C_Container and C_Container.GetContainerNumFreeSlots) or GetContainerNumFreeSlots
    if not num then return nil end
    local free = 0
    for bag = 0, (NUM_BAG_SLOTS or 4) do
        local ok, n, family = pcall(num, bag)
        if ok and tonumber(n) and (family == nil or family == 0) then free = free + n end
    end
    return free
end

local function QuestCount()
    local n, max
    if C_QuestLog and C_QuestLog.GetNumQuestLogEntries then
        local ok, _, q = pcall(C_QuestLog.GetNumQuestLogEntries)
        if ok then n = q end
        if C_QuestLog.GetMaxNumQuestsCanAccept then
            local okm, m = pcall(C_QuestLog.GetMaxNumQuestsCanAccept)
            if okm then max = m end
        end
    elseif GetNumQuestLogEntries then
        local ok, _, q = pcall(GetNumQuestLogEntries)
        if ok then n = q end
    end
    max = max or MAX_QUESTS
    if not tonumber(n) then return nil end
    return max and (n .. " / " .. max) or tostring(n)
end

local function Durability()
    local cur, most = 0, 0
    for slot = 1, 19 do
        local ok, c, m = pcall(GetInventoryItemDurability, slot)
        if ok and tonumber(c) and tonumber(m) and m > 0 then cur, most = cur + c, most + m end
    end
    if most <= 0 then return nil end
    return math.floor(cur / most * 100 + 0.5)
end

local function Money()
    local copper = GetMoney and GetMoney() or 0
    local g = math.floor(copper / 10000)
    local s = math.floor((copper % 10000) / 100)
    local c = copper % 100
    local gs = BreakUpLargeNumbers and BreakUpLargeNumbers(g) or tostring(g)
    if g > 0 then return string.format("%s|cffe6b556g|r %d|cffbac4d3s|r", gs, s) end
    if s > 0 then return string.format("%d|cffbac4d3s|r %d|cffe8905ac|r", s, c) end
    return string.format("%d|cffe8905ac|r", c)
end

local COUNTS = {
    bags = function() local n = FreeBagSlots() return n and (n .. " free") end,
    h3z_quests = QuestCount,
}

local function GroupOf(tile)
    for _, def in ipairs(GUI.SidebarGroups or {}) do
        for _, id in ipairs(def[2]) do if tile and id == tile.id then return def[1] end end
    end
end

---------------------------------------------------------------------------
-- 1. the window surface: H3z0 UI's own background (H3_* art): a deep slate
--    field, light falling from the top in the theme colour, a fine diamond
--    lattice, a soft vignette and a lit seam along the top edge
---------------------------------------------------------------------------
local function AccentRGB()
    local a = C.accent or { 0.2, 0.83, 0.6, 1 }
    return { a[1], a[2], a[3] }
end
local function Lighter(c, k) return { c[1] + (1 - c[1]) * k, c[2] + (1 - c[2]) * k, c[3] + (1 - c[3]) * k } end
local BG = {
    pageTop = H("#131C27"), pageBot = H("#0A0F16"),
    sideTop = H("#0D1219"), sideBot = H("#080B10"),
}

local function BuildWindow(frame)
    local s = CreateFrame("Frame", nil, frame)
    s:SetAllPoints(frame)
    s:SetFrameLevel(math.max(1, frame:GetFrameLevel()))
    s:EnableMouse(false)
    local hub = { surface = s }
    frame._hub = hub
    -- a soft shadow round the window
    local shadow = Slice(s, "H3_Shadow", 24, "BACKGROUND", { 0, 0, 0, 1 }, -8)
    shadow:SetPoint("TOPLEFT", -24, 22); shadow:SetPoint("BOTTOMRIGHT", 24, -28); shadow:SetAlpha(0.6)
    -- the field
    local body = Tex(s, nil, "BACKGROUND", nil, -7)
    body:SetAllPoints(); Gradient(body, BG.pageBot, BG.pageTop); body:SetAlpha(0.985)
    -- the menu column (its group bar a shade darker)
    local side = Tex(s, nil, "BACKGROUND", nil, -6)
    side:SetPoint("TOPLEFT"); side:SetPoint("BOTTOMLEFT"); side:SetWidth(RAIL_FULL)
    Gradient(side, BG.sideBot, BG.sideTop); side:SetAlpha(0.99)
    local groupsBar = Tex(s, nil, "BACKGROUND", { 0, 0, 0, 1 }, -5)
    groupsBar:SetPoint("TOPLEFT", 0, -HEAD); groupsBar:SetPoint("BOTTOMLEFT"); groupsBar:SetWidth(GROUPS_W); groupsBar:SetAlpha(0.28)
    -- light from the top: a broad glow, a second cooler one on the right, falling beams, a glow behind the logo
    local glowL = Tex(s, "H3_Glow", "BACKGROUND", nil, -4)
    glowL:SetBlendMode("ADD")
    local glowR = Tex(s, "H3_Glow", "BACKGROUND", nil, -4)
    glowR:SetBlendMode("ADD")
    glowR:SetPoint("TOPRIGHT", s, "TOPRIGHT", 140, 160); glowR:SetSize(700, 340)
    local beams = Tex(s, "H3_Beams", "BACKGROUND", nil, -3)
    beams:SetBlendMode("ADD")
    local logoGlow = Tex(s, "H3_Glow", "BACKGROUND", nil, -3)
    logoGlow:SetBlendMode("ADD")
    logoGlow:SetPoint("TOPLEFT", s, "TOPLEFT", -120, 120); logoGlow:SetSize(480, 260)
    -- the lattice over the page area
    local lattice = s:CreateTexture(nil, "BACKGROUND", nil, -2)
    lattice:SetTexture(MEDIA .. "H3_Lattice", "REPEAT", "REPEAT")
    if lattice.SetHorizTile then lattice:SetHorizTile(true); lattice:SetVertTile(true) end
    lattice:SetPoint("BOTTOMRIGHT")
    -- edges
    local vig = Tex(s, "H3_Vignette", "BORDER", { 0, 0, 0, 1 }, -6)
    vig:SetAllPoints(); vig:SetAlpha(0.55)
    local sideLine = Tex(s, nil, "BORDER", P.steel, -2)
    sideLine:SetWidth(1); sideLine:SetAlpha(0.12)
    local groupsLine = Tex(s, nil, "BORDER", P.steel, -2)
    groupsLine:SetWidth(1); groupsLine:SetAlpha(0.08)
    groupsLine:SetPoint("TOPLEFT", s, "TOPLEFT", GROUPS_W, -HEAD - 8); groupsLine:SetPoint("BOTTOMLEFT", s, "BOTTOMLEFT", GROUPS_W, 8)
    -- the rim and the seam, above the pages (mouse goes through)
    local trim = CreateFrame("Frame", nil, frame)
    trim:SetAllPoints()
    trim:SetFrameLevel(frame:GetFrameLevel() + 60)
    trim:EnableMouse(false)
    local rim = {}
    for i = 1, 8 do rim[i] = Tex(trim, nil, "OVERLAY", nil, i <= 4 and 0 or 1) end
    -- outer black line, inner slate line
    rim[1]:SetPoint("TOPLEFT", -1, 1); rim[1]:SetPoint("TOPRIGHT", 1, 1); rim[1]:SetHeight(1)
    rim[2]:SetPoint("BOTTOMLEFT", -1, -1); rim[2]:SetPoint("BOTTOMRIGHT", 1, -1); rim[2]:SetHeight(1)
    rim[3]:SetPoint("TOPLEFT", -1, 1); rim[3]:SetPoint("BOTTOMLEFT", -1, -1); rim[3]:SetWidth(1)
    rim[4]:SetPoint("TOPRIGHT", 1, 1); rim[4]:SetPoint("BOTTOMRIGHT", 1, -1); rim[4]:SetWidth(1)
    for i = 1, 4 do rim[i]:SetVertexColor(0, 0, 0, 0.9) end
    rim[5]:SetPoint("TOPLEFT"); rim[5]:SetPoint("TOPRIGHT"); rim[5]:SetHeight(1)
    rim[6]:SetPoint("BOTTOMLEFT"); rim[6]:SetPoint("BOTTOMRIGHT"); rim[6]:SetHeight(1)
    rim[7]:SetPoint("TOPLEFT"); rim[7]:SetPoint("BOTTOMLEFT"); rim[7]:SetWidth(1)
    rim[8]:SetPoint("TOPRIGHT"); rim[8]:SetPoint("BOTTOMRIGHT"); rim[8]:SetWidth(1)
    for i = 5, 8 do rim[i]:SetVertexColor(P.steel[1], P.steel[2], P.steel[3], 0.22) end
    local seam = Tex(trim, "H3_Seam", "OVERLAY", nil, 2)
    seam:SetHeight(3); seam:SetPoint("TOPLEFT", 30, 1); seam:SetPoint("TOPRIGHT", -30, 1)
    seam:SetBlendMode("ADD")

    function hub.PaintSurface()
        local acc = AccentRGB()
        local light = Lighter(acc, 0.3)
        glowL:SetVertexColor(acc[1], acc[2], acc[3], 1); glowL:SetAlpha(0.28)
        glowR:SetVertexColor(light[1], light[2], light[3], 1); glowR:SetAlpha(0.12)
        beams:SetVertexColor(light[1], light[2], light[3], 1); beams:SetAlpha(0.13)
        logoGlow:SetVertexColor(acc[1], acc[2], acc[3], 1); logoGlow:SetAlpha(0.14)
        lattice:SetVertexColor(light[1], light[2], light[3], 1); lattice:SetAlpha(0.035)
        seam:SetVertexColor(light[1], light[2], light[3], 1); seam:SetAlpha(0.9)
    end
    function hub.PlaceSurface(w)
        side:SetWidth(w)
        groupsLine:SetShown(w > GROUPS_W + 1)
        sideLine:ClearAllPoints()
        sideLine:SetPoint("TOPLEFT", s, "TOPLEFT", w, 0); sideLine:SetPoint("BOTTOMLEFT", s, "BOTTOMLEFT", w, 0)
        glowL:ClearAllPoints(); glowL:SetPoint("TOPLEFT", s, "TOPLEFT", w - 200, 220); glowL:SetSize(900, 480)
        beams:ClearAllPoints(); beams:SetPoint("TOPLEFT", s, "TOPLEFT", w, 0); beams:SetPoint("TOPRIGHT", s, "TOPRIGHT", 0, 0); beams:SetHeight(300)
        lattice:ClearAllPoints(); lattice:SetPoint("TOPLEFT", s, "TOPLEFT", w, 0); lattice:SetPoint("BOTTOMRIGHT")
    end
    frame:HookScript("OnSizeChanged", function(_, _, h)
        if type(h) == "number" then beams:SetHeight(math.max(8, math.min(300, h * 0.5))) end
    end)
    hub.PaintSurface()
    hub.PlaceSurface(RailW())
end

---------------------------------------------------------------------------
-- 2. the old look goes (each piece on its own; only after the window is drawn)
---------------------------------------------------------------------------
local function Try(fn, ...) pcall(fn, ...) end
local function FirstPoint(o)
    if not (o and o.GetNumPoints) then return nil end
    local ok, n = pcall(o.GetNumPoints, o)
    if not ok or not n or n < 1 then return nil end
    return o:GetPoint(1)
end

local function HideOldLook(frame)
    Try(function() if frame._bg then frame._bg:SetAlpha(0) end end)
    for _, key in ipairs({ "_shellSidebarPanel", "_shellContentCard", "_h3zLogoLayer", "_brandLogo", "_titleText", "_brandVariant", "_sidebarVersion" }) do
        Try(function() if frame[key] then frame[key]:Hide() end end)
    end
    local sb = frame.sidebar
    Try(function()
        for _, r in ipairs({ sb:GetRegions() }) do
            if r:GetObjectType() == "Texture" then r:SetAlpha(0) end
        end
    end)
    -- the quick rows of the old sidebar (Profiles & Presets, Patch Notes: both are pages in the menu)
    Try(function()
        for _, c in ipairs({ sb:GetChildren() }) do
            if c:GetObjectType() == "Button" then
                local p, _, _, _, y = FirstPoint(c)
                if p == "TOPLEFT" and type(y) == "number" and (math.abs(y + 58) < 1 or math.abs(y + 82) < 1) then
                    c:Hide(); c:SetScript("OnShow", c.Hide)
                end
            end
        end
    end)
    Try(function()
        local ca = frame.contentArea
        for _, r in ipairs({ ca:GetRegions() }) do
            if r:GetObjectType() == "Texture" then r:SetAlpha(0) end
        end
        if ca._accentGlow then
            ca._accentGlow:SetAlpha(0)
            local layer = ca._accentGlow:GetParent()
            if layer and layer ~= ca then layer:Hide() end
        end
    end)
    Try(function()
        for _, r in ipairs({ frame:GetRegions() }) do
            if r:GetObjectType() == "Texture" and r ~= frame._bg then
                local p, _, _, x, y = FirstPoint(r)
                if p == "TOPLEFT" and x == 14 and y == -1 then r:Hide() end
            end
        end
    end)
    Try(function()
        local bar = frame._titleBar
        bar:SetHeight(24)
        for _, r in ipairs({ bar:GetRegions() }) do
            if r:GetObjectType() == "Texture" then r:SetAlpha(0) end
        end
        -- its close button (ours is drawn in the head)
        for _, c in ipairs({ bar:GetChildren() }) do
            if c:GetObjectType() == "Button" and c ~= frame._accentSwatch then
                local w = c:GetWidth() or 0
                if w >= 18 and w <= 26 then c:Hide(); c:SetScript("OnShow", c.Hide) end
            end
        end
    end)
    Try(function()
        local footer = frame.footerBar
        if footer.SetBackdrop then pcall(footer.SetBackdrop, footer, nil) end
        for _, r in ipairs({ footer:GetRegions() }) do
            if r:GetObjectType() == "Texture" then r:SetAlpha(0) end
        end
        if frame._footerCloseBtn then frame._footerCloseBtn:Hide() end
    end)
end

---------------------------------------------------------------------------
-- 3. brand, head, footer
---------------------------------------------------------------------------
local function BuildBrand(frame)
    local b = CreateFrame("Frame", nil, frame)
    b:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
    b:SetSize(RAIL_FULL, HEAD)
    b:SetFrameLevel(frame:GetFrameLevel() + 25)
    b:EnableMouse(true)
    b:RegisterForDrag("LeftButton")
    b:SetScript("OnDragStart", function() frame:StartMoving() end)
    b:SetScript("OnDragStop", function() frame:StopMovingOrSizing() end)
    b.logo = b:CreateTexture(nil, "ARTWORK")
    b.logo:SetTexture("Interface\\AddOns\\H3z0UI\\assets\\h3z0ui_logo_bg.png")
    b.logo:SetSize(42, 21)
    b.logo:SetPoint("TOPLEFT", b, "TOPLEFT", 18, -28)
    b.name = Text(b, "title", 19, P.tx)
    b.name:SetPoint("LEFT", b.logo, "RIGHT", 8, -1)
    b.name:SetText("H3z0 UI")
    frame._hub.brand = b
end

local function BuildHead(frame)
    local h = CreateFrame("Frame", nil, frame)
    h:SetPoint("TOPLEFT", frame, "TOPLEFT", RailW() + 1, 0)
    h:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
    h:SetHeight(HEAD)
    h:SetFrameLevel(frame:GetFrameLevel() + 25)
    h:EnableMouse(true)
    h:RegisterForDrag("LeftButton")
    h:SetScript("OnDragStart", function() frame:StartMoving() end)
    h:SetScript("OnDragStop", function() frame:StopMovingOrSizing() end)
    local gold = WowGold()
    h.kicker = Text(h, "semi", 11.5, gold)
    h.kicker:SetPoint("TOPLEFT", 24, -18)
    h.kicker:SetPoint("TOPRIGHT", h, "TOPRIGHT", -440, -18)
    h.title = Text(h, "title", 30, gold)
    h.title:SetPoint("TOPLEFT", 22, -32)
    h.title:SetPoint("RIGHT", h, "RIGHT", -460, 0)

    -- close
    local close = CreateFrame("Button", nil, h)
    close:SetSize(24, 24)
    close:SetPoint("TOPRIGHT", -12, -12)
    close.icon = Tex(close, "V11_U_close", "ARTWORK", P.tx3)
    close.icon:SetSize(14, 14); close.icon:SetPoint("CENTER")
    close:SetScript("OnEnter", function(self) self.icon:SetVertexColor(P.tx[1], P.tx[2], P.tx[3], 1) end)
    close:SetScript("OnLeave", function(self) self.icon:SetVertexColor(P.tx3[1], P.tx3[2], P.tx3[3], 1) end)
    close:SetScript("OnClick", function() frame:Hide() end)

    -- who you are
    local who = CreateFrame("Frame", nil, h)
    who:SetSize(46, 46)
    who:SetPoint("TOPRIGHT", h, "TOPRIGHT", -48, -14)
    who.back = Tex(who, "Disc", "BACKGROUND", { 0.035, 0.038, 0.045, 1 })
    who.back:SetPoint("TOPLEFT", -3, 3); who.back:SetPoint("BOTTOMRIGHT", 3, -3)
    who.ring = Tex(who, "Disc", "BORDER", P.gold)
    who.ring:SetPoint("TOPLEFT", -2, 2); who.ring:SetPoint("BOTTOMRIGHT", 2, -2)
    who.ringIn = Tex(who, "Disc", "BORDER", { 0.035, 0.038, 0.045, 1 }, 1)
    who.ringIn:SetPoint("TOPLEFT", 0, 0); who.ringIn:SetPoint("BOTTOMRIGHT", 0, 0)
    who.icon = who:CreateTexture(nil, "ARTWORK")
    who.icon:SetPoint("TOPLEFT", 1, -1); who.icon:SetPoint("BOTTOMRIGHT", -1, 1)
    if who.CreateMaskTexture then
        local m = who:CreateMaskTexture()
        m:SetTexture(MEDIA .. "IconMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        m:SetAllPoints(who.icon)
        who.icon:AddMaskTexture(m)
    end
    who.badge = CreateFrame("Frame", nil, who)
    who.badge:SetSize(20, 20)
    who.badge:SetPoint("BOTTOMLEFT", who, "BOTTOMLEFT", -6, -4)
    who.badge:SetFrameLevel(who:GetFrameLevel() + 3)
    who.badge.rim = Tex(who.badge, "Disc", "BACKGROUND", P.gold)
    who.badge.rim:SetAllPoints()
    who.badge.fill = Tex(who.badge, "Disc", "BORDER", { 0.035, 0.038, 0.045, 1 })
    who.badge.fill:SetPoint("TOPLEFT", 1.5, -1.5); who.badge.fill:SetPoint("BOTTOMRIGHT", -1.5, 1.5)
    who.badge.text = Text(who.badge, "bold", 9.5, P.goldHi, "CENTER")
    who.badge.text:SetPoint("CENTER", 0, 0)
    local name = Text(h, "semi", 13.5, P.tx, "RIGHT")
    name:SetPoint("BOTTOMRIGHT", who, "LEFT", -12, 1)
    name:SetWidth(330)
    local line = Text(h, "text", 12.5, P.tx2, "RIGHT")
    line:SetPoint("TOPRIGHT", who, "LEFT", -12, -3)
    line:SetWidth(330)
    local function Refresh()
        name:SetText(UnitName("player") or "")
        local level = UnitLevel("player") or ""
        local race = UnitRace and UnitRace("player") or ""
        local className = UnitClass("player") or ""
        local sub = GetSubZoneText and GetSubZoneText() or ""
        local zone = GetZoneText and GetZoneText() or ""
        local where = (sub ~= "" and sub) or zone
        local state = where ~= "" and (((IsResting and IsResting()) and "Resting in " or "") .. where) or ""
        line:SetText(string.format("Level %s %s", tostring(level), className) .. (state ~= "" and ("  ·  " .. state) or ""))
        who.badge.text:SetText(tostring(level))
        pcall(SetPortraitTexture, who.icon, "player")
    end
    local ev = CreateFrame("Frame", nil, h)
    for _, e in ipairs({ "PLAYER_LEVEL_UP", "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED_NEW_AREA",
        "PLAYER_UPDATE_RESTING", "UNIT_PORTRAIT_UPDATE" }) do
        pcall(ev.RegisterEvent, ev, e)
    end
    ev:SetScript("OnEvent", function(_, e, unit)
        if e == "UNIT_PORTRAIT_UPDATE" and unit ~= "player" then return end
        C_Timer.After(0, function() if h:IsVisible() then Refresh() end end)
    end)
    h:HookScript("OnShow", Refresh)
    frame._hub.head, frame._hub.refreshWho = h, Refresh
    Refresh()
end

-- the "..." menu: theme colour, language, panel scale, links (they lived in the old title bar)
local function BuildMore(frame)
    local h = frame._hub.head
    local btn = CreateFrame("Button", nil, h)
    btn:SetSize(24, 24)
    btn:SetPoint("TOPRIGHT", h, "TOPRIGHT", -12, -42)
    btn.icon = Tex(btn, "V11_U_more", "ARTWORK", P.tx3)
    btn.icon:SetSize(14, 14); btn.icon:SetPoint("CENTER")
    local menu = CreateFrame("Frame", nil, frame)
    menu:SetSize(370, 170)
    menu:SetPoint("TOPRIGHT", btn, "BOTTOMRIGHT", 0, -6)
    menu:SetFrameLevel(frame:GetFrameLevel() + 80)
    menu:EnableMouse(true)
    local bg = Slice(menu, "V9_Panel", 20, "BACKGROUND", nil, -7)
    bg:SetAllPoints(); Gradient(bg, P.pageLo, P.pageHi); bg:SetAlpha(0.99)
    Slice(menu, "V9_PanelRim", 20, "BORDER", { P.steel[1], P.steel[2], P.steel[3], 0.4 }):SetAllPoints()
    menu:Hide()
    btn:SetScript("OnClick", function() menu:SetShown(not menu:IsShown()) end)
    btn:SetScript("OnEnter", function(self)
        self.icon:SetVertexColor(P.tx[1], P.tx[2], P.tx[3], 1)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:SetText("Theme colour, language, scale and links", 1, 1, 1)
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function(self) self.icon:SetVertexColor(P.tx3[1], P.tx3[2], P.tx3[3], 1) GameTooltip:Hide() end)
    frame:HookScript("OnHide", function() menu:Hide() end)

    local bar, swatch = frame._titleBar, frame._accentSwatch
    if bar and swatch then
        local function AnchoredTo(target, kind)
            for _, list in ipairs({ { bar:GetRegions() }, { bar:GetChildren() } }) do
                for _, o in ipairs(list) do
                    if o:GetObjectType() == kind then
                        local _, rel = FirstPoint(o)
                        if rel == target then return o end
                    end
                end
            end
        end
        local themeLabel = AnchoredTo(swatch, "FontString")
        local themeDrop = themeLabel and AnchoredTo(themeLabel, "Button")
        local langLabel = themeDrop and AnchoredTo(themeDrop, "FontString")
        local langDrop = langLabel and AnchoredTo(langLabel, "Button")
        local scale = langDrop and AnchoredTo(langDrop, "Frame")
        for _, o in ipairs({ swatch, themeLabel, themeDrop, langLabel, langDrop, scale }) do
            if o then o:SetParent(menu) end
        end
        swatch:ClearAllPoints(); swatch:SetPoint("TOPLEFT", menu, "TOPLEFT", 18, -20)
        if langLabel then langLabel:ClearAllPoints(); langLabel:SetPoint("TOPLEFT", menu, "TOPLEFT", 18, -54) end
        if scale then scale:ClearAllPoints(); scale:SetPoint("TOPLEFT", menu, "TOPLEFT", 18, -86) end
        for _, o in ipairs({ swatch, themeDrop, langDrop, scale }) do
            if o and o.SetFrameLevel then o:SetFrameLevel(menu:GetFrameLevel() + 2) end
        end
    end
    local x = 18
    for _, c in ipairs({ frame.footerBar:GetChildren() }) do
        if c:GetObjectType() == "Button" and math.abs((c:GetWidth() or 0) - 64) < 0.5 and math.abs((c:GetHeight() or 0) - 22) < 0.5 then
            c:SetParent(menu)
            c:ClearAllPoints()
            c:SetPoint("BOTTOMLEFT", menu, "BOTTOMLEFT", x, 16)
            c:SetFrameLevel(menu:GetFrameLevel() + 2)
            x = x + 70
        end
    end
    local rule = Tex(menu, nil, "BORDER", P.steel)
    rule:SetHeight(1); rule:SetAlpha(0.12)
    rule:SetPoint("BOTTOMLEFT", menu, "BOTTOMLEFT", 14, 50); rule:SetPoint("BOTTOMRIGHT", menu, "BOTTOMRIGHT", -14, 50)
end

local function BuildFooter(frame)
    local f = frame.footerBar
    f.hubBand = Tex(f, nil, "BACKGROUND", nil, -2)
    Gradient(f.hubBand, P.sideLo, P.sideHi)
    f.hubBand:SetPoint("TOPLEFT", 0, 0); f.hubBand:SetPoint("BOTTOMRIGHT", -20, 0)
    f.hubRule = Tex(f, nil, "BORDER", P.steel)
    f.hubRule:SetHeight(1); f.hubRule:SetPoint("TOPLEFT", 0, 0); f.hubRule:SetPoint("TOPRIGHT", -20, 0); f.hubRule:SetAlpha(0.10)
    local cols = {}
    local function Group(label, x)
        local g = CreateFrame("Frame", nil, f)
        g:SetSize(170, 24)
        g:SetPoint("LEFT", f, "LEFT", x, 0)
        g.label = Text(g, "semi", 12, P.tx3)
        g.label:SetPoint("LEFT", 0, 0)
        g.label:SetText(label)
        g.value = Text(g, "semi", 13, P.tx)
        g.value:SetPoint("LEFT", g.label, "RIGHT", 10, 0)
        cols[#cols + 1] = g
        return g
    end
    local gold, bags, dur = Group("Gold", 30), Group("Bags", 234), Group("Durability", 414)
    local function Refresh()
        gold.value:SetText(Money())
        local free = FreeBagSlots()
        bags.value:SetText(free and (free .. " free") or "-")
        local d = Durability()
        dur.value:SetText(d and (d .. "%") or "-")
        if d and d < 30 then Paint(dur.value, { 1, 0.44, 0.51 })
        elseif d and d < 60 then Paint(dur.value, { 1, 0.75, 0.36 })
        else Paint(dur.value, P.tx) end
        if frame._hub.paintCounts then frame._hub.paintCounts() end
    end
    local ev = CreateFrame("Frame", nil, f)
    for _, e in ipairs({ "PLAYER_MONEY", "BAG_UPDATE_DELAYED", "UPDATE_INVENTORY_DURABILITY", "QUEST_LOG_UPDATE" }) do
        pcall(ev.RegisterEvent, ev, e)
    end
    local pending = false
    ev:SetScript("OnEvent", function()
        if pending or not f:IsVisible() then return end
        pending = true
        C_Timer.After(0.3, function() pending = false Refresh() end)
    end)
    f:HookScript("OnShow", Refresh)
    frame._hub.refreshFooter = Refresh
    -- Reload UI and the profile: quiet, on the right
    local reload = frame._footerReloadBtn
    if reload then reload:ClearAllPoints(); reload:SetPoint("RIGHT", f, "RIGHT", -34, 0) end
    local chip = frame._shellProfileChip
    if chip then
        chip:SetParent(f)
        chip:ClearAllPoints()
        chip:SetPoint("RIGHT", reload or f, reload and "LEFT" or "RIGHT", -12, 0)
        chip:SetFrameLevel(f:GetFrameLevel() + 2)
    end
    Refresh()
end

-- the search field: the reference look on our search box
local function StyleSearch(frame)
    local box = frame._searchBox
    if not box or box._hub then return end
    box._hub = true
    for _, r in ipairs({ box:GetRegions() }) do
        if r:GetObjectType() == "Texture" and r ~= box._icon then r:SetAlpha(0) end
    end
    if box.SetBackdrop then pcall(box.SetBackdrop, box, nil) end
    local bg = Slice(box, "V9_Plate", 10, "BACKGROUND", nil, -4)
    bg:SetAllPoints(); Gradient(bg, P.abyss, P.abyss); bg:SetAlpha(0.94)
    local edge = Slice(box, "V9_PlateRim", 10, "BORDER", P.steel, -1)
    edge:SetAllPoints(); edge:SetAlpha(0.24)
    local icon = box._icon
    if icon then
        icon:SetTexture(MEDIA .. "V11_U_search")
        icon:SetSize(14, 14)
        icon:ClearAllPoints(); icon:SetPoint("LEFT", box, "LEFT", 11, 0)
        icon:SetVertexColor(P.tx3[1], P.tx3[2], P.tx3[3], 1)
    end
    local eb = box._editBox or box.editBox
    if eb then
        SetFont(eb, "text", 13.5)
        for _, r in ipairs({ eb:GetRegions() }) do
            if r:GetObjectType() == "FontString" then SetFont(r, "text", 13.5) r:SetText("Search") Paint(r, P.tx3) end
        end
        eb:HookScript("OnEditFocusGained", function() edge:SetVertexColor(P.frost[1], P.frost[2], P.frost[3], 1) edge:SetAlpha(0.34) end)
        eb:HookScript("OnEditFocusLost", function() edge:SetVertexColor(P.steel[1], P.steel[2], P.steel[3], 1) edge:SetAlpha(0.24) end)
    end
end

---------------------------------------------------------------------------
-- 4. the menu
---------------------------------------------------------------------------
local function Lift(parent)
    local t = Tex(parent, "V9_WashH", "BACKGROUND", P.frost, -3)
    t:SetAllPoints(); t:SetAlpha(0.05); t:Hide()
    return t
end

local function StyleTile(frame, tile)
    if tile._hub then return end
    tile._hub = true
    tile:SetHeight(ROW)
    if tile.hoverBg then tile.hoverBg:SetAlpha(0) end
    if tile.indicator then tile.indicator:SetAlpha(0) end
    tile._lift = Lift(tile)
    tile._wash = Tex(tile, "V9_WashH", "BACKGROUND", P.gold, -2)
    tile._wash:SetAllPoints(); tile._wash:SetAlpha(0.13); tile._wash:Hide()
    tile._mark = Tex(tile, nil, "ARTWORK", P.gold, 2)
    tile._mark:SetWidth(3); tile._mark:SetPoint("TOPLEFT", 0, 0); tile._mark:SetPoint("BOTTOMLEFT", 0, 0); tile._mark:Hide()
    if tile.iconTexture then tile.iconTexture:SetSize(15, 15) end
    if tile.text then
        SetFont(tile.text, "semi", 13.5)
        tile.text:SetShadowOffset(1, -1); tile.text:SetShadowColor(0, 0, 0, 0.9)
    end
    tile._state = Text(tile, "semi", 12, P.tx3, "RIGHT")
    tile._state:SetPoint("RIGHT", -10, 0)
    tile:HookScript("OnEnter", function(self)
        self._hover = true
        if frame._hub.paintTile then frame._hub.paintTile(self) end
        if IsNarrow() then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText((self.config and self.config.name) or self.id, 1, 1, 1)
            local s = self._state:GetText()
            if s and s ~= "" then GameTooltip:AddLine(s, 0.73, 0.77, 0.83) end
            GameTooltip:Show()
        end
    end)
    tile:HookScript("OnLeave", function(self)
        self._hover = false
        if frame._hub.paintTile then frame._hub.paintTile(self) end
        if IsNarrow() then GameTooltip:Hide() end
    end)
    tile:SetScript("OnClick", function(self)
        if frame._searchBox and frame._searchBox._editBox then frame._searchBox._editBox:SetText("") end
        if frame._searchResultsArea then frame._searchResultsArea:Hide() end
        if frame._tileContent then frame._tileContent:Show() end
        GUI:SelectFeatureTile(frame, self.index)
    end)
end

local function PaintTile(frame, tile)
    if not tile._hub then return end
    local on = frame._lastTileIndex == tile.index
    local hover = tile._hover == true
    local acc = AccentRGB()
    tile._wash:SetVertexColor(acc[1], acc[2], acc[3], 1); tile._mark:SetVertexColor(acc[1], acc[2], acc[3], 1)
    tile._wash:SetShown(on); tile._mark:SetShown(on)
    tile._lift:SetShown(hover and not on)
    local tc, ic
    if on then tc, ic = P.tx, Lighter(acc, 0.25) elseif hover then tc, ic = P.tx, P.frost else tc, ic = P.tx2, P.tx3 end
    if tile.text then Paint(tile.text, tc) end
    if tile.iconTexture then tile.iconTexture:SetVertexColor(ic[1], ic[2], ic[3], 1) end
    local fn = COUNTS[tile.id]
    local text = ""
    if fn then local ok, v = pcall(fn) text = ok and v or "" end
    tile._state:SetText(text or "")
    if tile.text then
        tile.text:ClearAllPoints()
        tile.text:SetPoint("LEFT", tile, "LEFT", 38, 0)
        local w = ((text or "") ~= "" and (tile._state:GetStringWidth() or 40) + 18) or 8
        tile.text:SetPoint("RIGHT", tile, "RIGHT", -w, 0)
    end
    Paint(tile._state, on and acc or P.tx3)
    tile._state:SetShown(not IsNarrow() and (text or "") ~= "")
    if tile._navArrow then tile._navArrow:Hide() end
    if tile.moduleToggle then tile.moduleToggle:Hide() end
end

-- the open page's own pages (one row each; sections of a page are not listed)
local function OwnPages(tile)
    if not (GUI.GetTileNavigationPages and tile) then return {} end
    local ok, pages = pcall(GUI.GetTileNavigationPages, GUI, tile)
    if not ok or type(pages) ~= "table" then return {} end
    local rows, seen = {}, {}
    local activeIndex = tile._activeSubPageIndex or 1
    for _, page in ipairs(pages) do
        local key = tostring(page.pageIndex) .. "|" .. tostring(page.key or "")
        if not seen[key] then
            seen[key] = true
            local label = page.label
            if page.section or page.sectionId then label = page.group or label end
            if type(label) == "string" and label:find(" / ") then label = label:match(".* / (.+)$") or label end
            local d = tile._surfacePagesByPage and tile._surfacePagesByPage[page.pageIndex]
            local activeKey = d and d.getActiveTab and d.getActiveTab()
            rows[#rows + 1] = { label = label, pageIndex = page.pageIndex, key = page.key, disabled = page.disabled,
                active = page.pageIndex == activeIndex and (not page.key or page.key == activeKey) }
        end
    end
    if #rows < 2 then return {} end
    return rows
end

local function SubRow(frame, i)
    local list = frame._hub.subRows
    if list[i] then return list[i] end
    local r = CreateFrame("Button", nil, frame._sidebarScrollChild)
    r:SetHeight(SUB)
    r.lift = Lift(r)
    r.text = Text(r, "text", 12.5, P.tx3)
    r.text:SetPoint("LEFT", 38, 0); r.text:SetPoint("RIGHT", -4, 0)
    r:SetScript("OnEnter", function(self) self.lift:Show() if not self.on then Paint(self.text, P.tx) end end)
    r:SetScript("OnLeave", function(self) self.lift:Hide() if not self.on then Paint(self.text, self.dim and P.tx3 or P.tx2) end end)
    r:SetScript("OnClick", function(self)
        local tile, page = self.tile, self.page
        if not (tile and page) or page.disabled then return end
        if GUI.SelectNavigationPage then
            GUI:SelectNavigationPage(frame, tile, { pageIndex = page.pageIndex, key = page.key, label = page.label })
        else
            GUI:SelectFeatureTile(frame, tile.index, { subPageIndex = page.pageIndex })
        end
    end)
    list[i] = r
    return r
end

local function Label(frame, key)
    local labels = frame._hub.labels
    if labels[key] then return labels[key] end
    local b = CreateFrame("Button", nil, frame._sidebarScrollChild)
    b:SetHeight(LABEL_H)
    b.text = Text(b, "semi", 12, WowGold())
    b.text:SetPoint("BOTTOMLEFT", b, "BOTTOMLEFT", 14, 5)
    b.chev = Tex(b, "V11_U_chev_up", "ARTWORK", P.tx3)
    b.chev:SetSize(10, 10); b.chev:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -10, 7); b.chev:Hide()
    b.rule = Tex(b, nil, "ARTWORK", P.steel)
    b.rule:SetHeight(1); b.rule:SetAlpha(0.14)
    b.rule:SetPoint("LEFT", b, "LEFT", 8, 0); b.rule:SetPoint("RIGHT", b, "RIGHT", -8, 0)
    b:SetScript("OnEnter", function(self) if not IsNarrow() then self.chev:Show() end end)
    b:SetScript("OnLeave", function(self) if not Settings().folded[self.key] then self.chev:Hide() end end)
    b:SetScript("OnClick", function(self)
        if IsNarrow() or not self.key or self.key == "head" then return end
        local folded = Settings().folded
        folded[self.key] = not folded[self.key] or nil
        frame._hub.layout()
    end)
    labels[key] = b
    return b
end

local function ToolRow(frame, i, btn)
    local list = frame._hub.toolRows
    if list[i] then return list[i] end
    local r = CreateFrame("Button", nil, frame._sidebarScrollChild)
    r:SetHeight(ROW)
    r.lift = Lift(r)
    r.icon = r:CreateTexture(nil, "OVERLAY")
    r.icon:SetSize(15, 15)
    local path = btn.iconTexture and btn.iconTexture:GetTexture()
    if path then r.icon:SetTexture(path) else r.icon:SetTexture(WHITE) r.icon:SetAlpha(0.25) end
    r.icon:SetVertexColor(P.tx3[1], P.tx3[2], P.tx3[3], 1)
    r.text = Text(r, "semi", 13.5, P.tx2)
    r.text:SetPoint("LEFT", 38, 0)
    r.text:SetText(btn.label and btn.label:GetText() or "")
    r:SetScript("OnEnter", function(self)
        self.lift:Show() Paint(self.text, P.tx) self.icon:SetVertexColor(P.frost[1], P.frost[2], P.frost[3], 1)
        if IsNarrow() then GameTooltip:SetOwner(self, "ANCHOR_RIGHT") GameTooltip:SetText(self.text:GetText() or "", 1, 1, 1) GameTooltip:Show() end
    end)
    r:SetScript("OnLeave", function(self)
        self.lift:Hide() Paint(self.text, P.tx2) self.icon:SetVertexColor(P.tx3[1], P.tx3[2], P.tx3[3], 1)
        GameTooltip:Hide()
    end)
    r:SetScript("OnClick", function() btn:Click() end)
    list[i] = r
    return r
end

-- the groups of pages, in menu order (Tools last)
local SHORT = { ["H3z0 UI"] = "H3z0", ["Frames & Bars"] = "Frames", ["Abilities & Auras"] = "Abilities", ["Gameplay & Utilities"] = "Gameplay" }
local function ShortName(t) return SHORT[t] or (t and t:match("^(%S+)")) or t end

local function GroupList(frame)
    local out, byId, placed = {}, {}, {}
    for _, t in ipairs(frame._tiles or {}) do byId[t.id] = t end
    for _, def in ipairs(GUI.SidebarGroups or {}) do
        local tiles = {}
        for _, id in ipairs(def[2]) do
            local t = byId[id]
            if t then tiles[#tiles + 1] = t; placed[t] = true end
        end
        if #tiles > 0 then out[#out + 1] = { key = def[1], title = def[1], tiles = tiles } end
    end
    -- the Tools group: the Tools page, then a row per tool
    local toolTiles = {}
    for _, id in ipairs({ "h3z_tools" }) do
        local t = byId[id]
        if t and not placed[t] then toolTiles[#toolTiles + 1] = t; placed[t] = true end
    end
    local more = {}
    for _, t in ipairs(frame._tiles or {}) do
        if not placed[t] and t._sidebarBucket == "top" then more[#more + 1] = t end
    end
    if #more > 0 then out[#out + 1] = { key = "More", title = "More", tiles = more } end
    if (frame._tools and #frame._tools > 0) or #toolTiles > 0 then
        out[#out + 1] = { key = "Tools", title = "Tools", tools = frame._tools, tiles = #toolTiles > 0 and toolTiles or nil }
    end
    return out
end

local function GroupOfTileKey(frame, tile)
    for _, g in ipairs(GroupList(frame)) do
        for _, t in ipairs(g.tiles or {}) do if t == tile then return g.key end end
    end
end

-- the group bar: one button per group; the list beside it shows that group only
local function RailButton(frame, g)
    local hub = frame._hub
    local b = hub.railButtons[g.key]
    if b then return b end
    b = CreateFrame("Button", nil, frame)
    b:SetSize(GROUPS_W - 10, 46)
    b:SetFrameLevel(frame:GetFrameLevel() + 20)
    b.lift = Tex(b, "V9_WashH", "BACKGROUND", P.frost, -3)
    b.lift:SetAllPoints(); b.lift:SetAlpha(0.06); b.lift:Hide()
    b.wash = Tex(b, "V9_WashH", "BACKGROUND", nil, -2)
    b.wash:SetAllPoints(); b.wash:SetAlpha(0.16); b.wash:Hide()
    b.mark = Tex(b, nil, "ARTWORK", nil, 2)
    b.mark:SetWidth(3); b.mark:SetPoint("TOPLEFT", -5, -8); b.mark:SetPoint("BOTTOMLEFT", -5, 8); b.mark:Hide()
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetSize(20, 20)
    local first = g.tiles and g.tiles[1]
    local path = first and first.iconTexture and first.iconTexture:GetTexture()
    if not path and g.tools and g.tools[1] and g.tools[1].iconTexture then path = g.tools[1].iconTexture:GetTexture() end
    if path then b.icon:SetTexture(path) else b.icon:SetTexture(WHITE) b.icon:SetAlpha(0.3) end
    b.label = Text(b, "semi", 9.5, P.tx3, "CENTER")
    b.label:SetPoint("BOTTOM", b, "BOTTOM", 0, 5)
    b.label:SetWidth(GROUPS_W - 8)
    b.label:SetText(ShortName(g.title))
    b.key = g.key
    b:SetScript("OnEnter", function(self)
        self.hover = true
        hub.paintRail()
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(self.group.title, 1, 1, 1)
        for _, t in ipairs(self.group.tiles or {}) do GameTooltip:AddLine((t.config and t.config.name) or t.id, 0.73, 0.77, 0.83) end
        for _, tb in ipairs(self.group.tools or {}) do GameTooltip:AddLine(tb.label and tb.label:GetText() or "", 0.73, 0.77, 0.83) end
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function(self) self.hover = false hub.paintRail() GameTooltip:Hide() end)
    b:SetScript("OnClick", function(self)
        local grp = self.group
        hub.group = grp.key
        if grp.tools then
            if IsNarrow() then Settings().narrow = nil hub.applyRail(true) else hub.layout() end
            hub.paintRail()
            return
        end
        local current = frame._lastTileIndex and frame._tiles and frame._tiles[frame._lastTileIndex]
        local target = grp.tiles[1]
        for _, t in ipairs(grp.tiles) do if t == current then target = current end end
        if frame._searchBox and frame._searchBox._editBox then frame._searchBox._editBox:SetText("") end
        if frame._searchResultsArea then frame._searchResultsArea:Hide() end
        if frame._tileContent then frame._tileContent:Show() end
        if target then GUI:SelectFeatureTile(frame, target.index) end
        hub.layout()
        hub.paintRail()
        -- a soft pulse on the icon
        Animate(self.icon, "hubPulse", 0.35, function(icon, e)
            local sz = 20 + 5 * math.sin(e * math.pi)
            icon:SetSize(sz, sz)
        end, function(icon) icon:SetSize(20, 20) end)
    end)
    hub.railButtons[g.key] = b
    return b
end

local function LayoutRail(frame, force)
    local hub = frame._hub
    local list = GroupList(frame)
    local sig = math.floor((frame:GetHeight() or 0) + 0.5) .. ":" .. #list
    if not force and hub.railSig == sig then
        hub.paintRail()
        return
    end
    hub.railSig = sig
    local top = HEAD + 6
    local bottom = 34
    local avail = (frame:GetHeight() or 600) - top - bottom
    local n = #list
    local h = n > 0 and math.min(46, math.floor(avail / n) - 4) or 46
    local withLabel = h >= 38
    local used = {}
    for i, g in ipairs(list) do
        local b = RailButton(frame, g)
        b.group = g
        used[b] = true
        b:SetHeight(math.max(24, h))
        b:ClearAllPoints()
        b:SetPoint("TOP", frame, "TOPLEFT", GROUPS_W / 2, -(top + (i - 1) * (math.max(24, h) + 4)))
        b.label:SetShown(withLabel)
        b.icon:ClearAllPoints()
        if withLabel then b.icon:SetPoint("TOP", b, "TOP", 0, -7) else b.icon:SetPoint("CENTER") end
        b:Show()
    end
    for _, b in pairs(hub.railButtons) do if not used[b] then b:Hide() end end
    hub.paintRail()
end

local function PaintRail(frame)
    local hub = frame._hub
    local acc = AccentRGB()
    for _, b in pairs(hub.railButtons) do
        local on = b.key == hub.group
        b.wash:SetVertexColor(acc[1], acc[2], acc[3], 1)
        b.mark:SetVertexColor(acc[1], acc[2], acc[3], 1)
        b.wash:SetShown(on); b.mark:SetShown(on)
        b.lift:SetShown(b.hover and not on or false)
        if on then
            b.icon:SetVertexColor(acc[1], acc[2], acc[3], 1); Paint(b.label, P.tx)
        elseif b.hover then
            b.icon:SetVertexColor(P.frost[1], P.frost[2], P.frost[3], 1); Paint(b.label, P.tx)
        else
            b.icon:SetVertexColor(P.tx3[1], P.tx3[2], P.tx3[3], 1); Paint(b.label, P.tx3)
        end
    end
end

-- the list: the chosen group's pages (the open page's own pages under it), or the tools
local function Layout(frame)
    local hub = frame._hub
    local parent = frame._sidebarScrollChild
    if not (parent and frame._tiles) then return end
    local list = GroupList(frame)
    local active = frame._lastTileIndex and frame._tiles[frame._lastTileIndex]
    if not hub.group then hub.group = GroupOfTileKey(frame, active) or (list[1] and list[1].key) end
    local group
    for _, g in ipairs(list) do if g.key == hub.group then group = g end end
    group = group or list[1]
    local inset = 10
    local y = 8
    local shown, subUsed = {}, 0
    for _, tile in ipairs(frame._tiles) do StyleTile(frame, tile) end
    local function Place(o, h)
        o:ClearAllPoints()
        o:SetPoint("TOPLEFT", parent, "TOPLEFT", inset, -y)
        o:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -inset, -y)
        o:SetHeight(h)
        o:Show()
        y = y + h
    end
    -- the group's name over its list
    local lb = Label(frame, "head")
    lb.key = "head"
    lb:EnableMouse(false)
    lb.text:Show(); lb.text:SetText(group and group.title or ""); lb.rule:Hide(); lb.chev:Hide()
    Place(lb, LABEL_H + 2)
    y = y + 2
    if group and group.tiles then
        for _, tile in ipairs(group.tiles) do
            shown[tile] = true
            tile._sidebarTop = y
            Place(tile, ROW)
            if tile.text then tile.text:Show() end
            if tile.iconTexture then tile.iconTexture:ClearAllPoints() tile.iconTexture:SetPoint("LEFT", tile, "LEFT", 14, 0) end
            PaintTile(frame, tile)
            if tile == active then
                for _, page in ipairs(OwnPages(tile)) do
                    subUsed = subUsed + 1
                    local r = SubRow(frame, subUsed)
                    r.tile, r.page, r.on, r.dim = tile, page, page.active, page.disabled
                    r.text:SetText(page.label or "")
                    local acc = AccentRGB()
                    Paint(r.text, page.active and acc or (page.disabled and P.tx3 or P.tx2))
                    r:SetAlpha(page.disabled and 0.5 or 1)
                    Place(r, SUB)
                end
                if subUsed > 0 then y = y + 4 end
            end
        end
    end
    for _, tile in ipairs(frame._tiles) do if not shown[tile] then tile:Hide() end end
    for i = subUsed + 1, #hub.subRows do hub.subRows[i]:Hide() end
    local toolsShown = group and group.tools
    for i, btn in ipairs(frame._tools or {}) do
        local r = ToolRow(frame, i, btn)
        if toolsShown then
            Place(r, ROW)
            r.text:Show()
            r.icon:ClearAllPoints(); r.icon:SetPoint("LEFT", 14, 0)
        else
            r:Hide()
        end
    end
    if frame._toolsStrip then frame._toolsStrip:Hide() end
    for key, l in pairs(hub.labels) do if key ~= "head" then l:Hide() end end
    for _, orig in pairs(frame._sidebarGroups or {}) do orig:Hide() end
    parent:SetHeight(y + 10)
    local scroll = frame._sidebarScroll
    if scroll then
        scroll:ClearAllPoints()
        scroll:SetPoint("TOPLEFT", frame.sidebar, "TOPLEFT", 0, 0)
        scroll:SetPoint("BOTTOMRIGHT", frame.sidebar, "BOTTOMRIGHT", 0, 28)
        if scroll.SetVerticalScroll and hub.lastGroup ~= hub.group then pcall(scroll.SetVerticalScroll, scroll, 0) end
    end
    -- a new group's list fades in
    if hub.lastGroup and hub.lastGroup ~= hub.group then
        Animate(parent, "hubList", 0.2, function(p, e) p:SetAlpha(0.15 + 0.85 * e) end, function(p) p:SetAlpha(1) end)
    end
    hub.lastGroup = hub.group
    if frame._sidebarClampScroll then pcall(frame._sidebarClampScroll) end
    if frame._sidebarUpdateThumb then pcall(frame._sidebarUpdateThumb) end
    LayoutRail(frame)
end

local function BuildToggle(frame)
    local t = CreateFrame("Button", nil, frame.sidebar)
    t:SetHeight(22)
    t:SetFrameLevel(frame.sidebar:GetFrameLevel() + 10)
    t.lift = Lift(t)
    t.icon = Tex(t, "V11_U_chev_left", "ARTWORK", P.tx3)
    t.icon:SetSize(11, 11)
    t.text = Text(t, "text", 12, P.tx3)
    t.text:SetPoint("LEFT", 38, 0)
    t.text:SetText("Collapse menu")
    function t:Paint()
        local mini = IsNarrow()
        self.icon:SetTexture(MEDIA .. (mini and "V11_U_chev_right" or "V11_U_chev_left"))
        self.icon:ClearAllPoints()
        if mini then self.icon:SetPoint("CENTER", 0, 0) else self.icon:SetPoint("LEFT", 16, 0) end
        self.text:SetShown(not mini)
        local c = self.hover and P.tx or P.tx3
        self.icon:SetVertexColor(c[1], c[2], c[3], 1); Paint(self.text, c)
        self.lift:SetShown(self.hover == true)
    end
    t:SetScript("OnEnter", function(self)
        self.hover = true; self:Paint()
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(IsNarrow() and "Show the page names" or "Collapse the menu to icons", 1, 1, 1)
        GameTooltip:AddLine("Each icon names its page in its tooltip. The choice is kept.", 0.73, 0.77, 0.83, true)
        GameTooltip:Show()
    end)
    t:SetScript("OnLeave", function(self) self.hover = false; self:Paint(); GameTooltip:Hide() end)
    t:SetScript("OnClick", function()
        Settings().narrow = not IsNarrow() or nil
        frame._hub.applyRail(true)
    end)
    frame._hub.toggle = t
end

---------------------------------------------------------------------------
-- 5. geometry
---------------------------------------------------------------------------
local function Place(frame, force)
    local hub = frame._hub
    local w = hub.railW or RailW()
    local listOn = w > GROUPS_W + 20
    if frame._pageDock then frame._pageDock:Hide() end
    if frame._pageFlyout then frame._pageFlyout:Hide() end
    if frame._navigationModeButton then frame._navigationModeButton:Hide() end
    if frame._navigationBack then frame._navigationBack:Hide() end
    -- placing the parts again (above all the page area) makes the game lay the whole open page out
    -- again: only when the menu width or the window size changed
    local sig = string.format("%.1f:%d:%d", w, math.floor((frame:GetWidth() or 0) + 0.5), math.floor((frame:GetHeight() or 0) + 0.5))
    if not force and hub.placeSig == sig then return end
    hub.placeSig = sig
    local sb = frame.sidebar
    sb:ClearAllPoints()
    sb:SetPoint("TOPLEFT", frame, "TOPLEFT", GROUPS_W, -HEAD)
    sb:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", GROUPS_W, 12)
    sb:SetWidth(math.max(1, w - GROUPS_W))
    sb:SetShown(listOn)
    if hub.PlaceSurface then hub.PlaceSurface(w) end
    if hub.head then
        hub.head:ClearAllPoints()
        hub.head:SetPoint("TOPLEFT", frame, "TOPLEFT", w + 1, 0)
        hub.head:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
    end
    if hub.brand then
        local mini = w < RAIL_FULL - 1
        hub.brand:SetWidth(w)
        hub.brand.name:SetShown(not mini)
        hub.brand.logo:ClearAllPoints()
        if mini then hub.brand.logo:SetPoint("CENTER", hub.brand, "TOPLEFT", w / 2, -HEAD / 2 + 2)
        else hub.brand.logo:SetPoint("TOPLEFT", hub.brand, "TOPLEFT", 18, -28) end
    end
    if hub.toggle then
        hub.toggle:ClearAllPoints()
        hub.toggle:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 6, 8)
        hub.toggle:SetWidth(math.max(GROUPS_W - 12, w - 12))
        hub.toggle:Paint()
    end
    local f = frame.footerBar
    if f then
        f:ClearAllPoints()
        f:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", w + 1, 1)
        f:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -1, 1)
        f:SetHeight(FOOT)
    end
    local ca = frame.contentArea
    if ca then
        ca:ClearAllPoints()
        ca:SetPoint("TOPLEFT", frame, "TOPLEFT", w + 1 + 10, -HEAD - 2)
        ca:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -14, FOOT + 8)
    end
    if frame._pageDock then frame._pageDock:Hide() end
    if frame._pageFlyout then frame._pageFlyout:Hide() end
    if frame._navigationModeButton then frame._navigationModeButton:Hide() end
    if frame._navigationBack then frame._navigationBack:Hide() end
    local box = frame._searchBox
    local container = box and box:GetParent()
    if container and hub.head then
        container:ClearAllPoints()
        container:SetPoint("TOPRIGHT", hub.head, "TOPRIGHT", -444, -32)
        container:SetSize(270, 28)
        container:SetFrameLevel(hub.head:GetFrameLevel() + 5)
        if box.SetFrameLevel then box:SetFrameLevel(hub.head:GetFrameLevel() + 6) end
        pcall(StyleSearch, frame)
        if hub.head.title then
            hub.head.title:ClearAllPoints()
            hub.head.title:SetPoint("TOPLEFT", hub.head, "TOPLEFT", 22, -32)
            hub.head.title:SetPoint("RIGHT", container, "LEFT", -16, 0)
            hub.head.kicker:ClearAllPoints()
            hub.head.kicker:SetPoint("TOPLEFT", hub.head, "TOPLEFT", 24, -18)
            hub.head.kicker:SetPoint("RIGHT", container, "LEFT", -16, 0)
        end
    end
    if hub.railButtons then pcall(LayoutRail, frame) end
end

-- the page you are on, in the head; the page's own title band goes
local function UpdateHead(frame)
    local h = frame._hub.head
    local tile = frame._lastTileIndex and frame._tiles and frame._tiles[frame._lastTileIndex]
    if not (h and tile) then return end
    local name = tile.config and tile.config.name or ""
    local title = tile._title and tile._title:GetText() or name
    local kicker
    if title ~= "" and title ~= name then kicker = (GroupOf(tile) or "H3z0 UI") .. "  ·  " .. name else kicker = GroupOf(tile) or "H3z0 UI" end
    h.kicker:SetText(kicker)
    h.title:SetText(title ~= "" and title or name)
    -- the page's favourites chip: beside the search field
    local box = frame._searchBox
    local container = box and box:GetParent()
    for _, t in ipairs(frame._tiles) do
        local chip = t._header and t._header._h3z0uiPinChip
        if chip then
            if t == tile and container then
                chip:SetParent(h)
                chip:ClearAllPoints()
                chip:SetPoint("RIGHT", container, "LEFT", -10, 0)
                chip:SetFrameLevel(h:GetFrameLevel() + 6)
                chip:Show()
                h.title:SetPoint("RIGHT", chip, "LEFT", -12, 0)
            elseif chip:GetParent() == h then
                chip:Hide()
            end
        end
    end
end

local function SlimPageHeader(tile)
    local header = tile and tile._header
    if not header or header._hub then return end
    header._hub = true
    for _, key in ipairs({ "_title", "_subtitle", "_groupTag", "_headerBand", "_headerLine" }) do
        local r = tile[key]
        if r then r:SetAlpha(0) if key ~= "_title" then r:Hide() end end
    end
    header:SetHeight(1)
end

---------------------------------------------------------------------------
local function Apply(frame)
    if frame._hub then return end
    if not Step("window", BuildWindow, frame) then return end   -- without the window the old look stays as it is
    local hub = frame._hub
    hub.subRows, hub.labels, hub.toolRows, hub.railButtons = {}, {}, {}, {}
    hub.paintRail = function() pcall(PaintRail, frame) end
    -- the menu is laid out once per frame: more calls in the same frame (select, title, groups) wait for the next one
    hub.layout = function()
        local now = GetTime and GetTime() or 0
        if hub.layoutAt == now then
            if not hub.layoutQueued then
                hub.layoutQueued = true
                C_Timer.After(0, function()
                    hub.layoutQueued = nil
                    hub.layoutAt = GetTime and GetTime() or 0
                    Step("menu", Layout, frame)
                end)
            end
            return
        end
        hub.layoutAt = now
        Step("menu", Layout, frame)
    end
    hub.paintTile = function(tile) pcall(PaintTile, frame, tile) end
    hub.paintCounts = function() for _, t in ipairs(frame._tiles or {}) do pcall(PaintTile, frame, t) end end
    hub.applyRail = function(animate)
        local to = RailW()
        local from = hub.railW or to
        local function Done()
            hub.railW = to
            Step("place", Place, frame)
            hub.layout()
        end
        if not animate or from == to then Done() return end
        if to < from then
            frame.sidebar:Hide()
            if hub.brand then hub.brand.name:Hide() end
        end
        Animate(frame.sidebar, "hubRail", 0.2, function(_, e)
            hub.railW = from + (to - from) * e
            pcall(Place, frame)
        end, Done)
    end

    Step("old look", HideOldLook, frame)
    Step("brand", BuildBrand, frame)
    Step("head", BuildHead, frame)
    Step("more menu", BuildMore, frame)
    Step("footer", BuildFooter, frame)
    Step("collapse", BuildToggle, frame)
    Step("place", Place, frame)

    hooksecurefunc(GUI, "LayoutSidebarGroups", function(_, f) if f == frame then hub.layout() end end)
    if type(GUI.UpdateTileNavigationTitle) == "function" then
        hooksecurefunc(GUI, "UpdateTileNavigationTitle", function(_, tile)
            if not tile or tile.index ~= frame._lastTileIndex then return end
            pcall(UpdateHead, frame)
            if not hub.relayoutQueued then
                hub.relayoutQueued = true
                C_Timer.After(0, function() hub.relayoutQueued = nil hub.layout() end)
            end
        end)
    end
    hooksecurefunc(GUI, "SelectFeatureTile", function(_, f, index)
        if f ~= frame then return end
        local tile = frame._tiles and frame._tiles[index]
        if not tile then return end
        hub.group = GroupOfTileKey(frame, tile) or hub.group
        pcall(SlimPageHeader, tile)
        hub.layout()
        pcall(UpdateHead, frame)
        if frame._pageFlyout then frame._pageFlyout:Hide() end
    end)
    frame:HookScript("OnShow", function()
        pcall(Place, frame, true)
        if hub.refreshWho then pcall(hub.refreshWho) end
        if hub.refreshFooter then pcall(hub.refreshFooter) end
        C_Timer.After(0, function() pcall(UpdateHead, frame) hub.layout() end)
    end)
    if type(GUI.RefreshAccentColor) == "function" then
        hooksecurefunc(GUI, "RefreshAccentColor", function()
            if hub.PaintSurface then pcall(hub.PaintSurface) end
            hub.layout()
        end)
    end
    frame:HookScript("OnSizeChanged", function() pcall(LayoutRail, frame) end)
    C_Timer.After(0, function() hub.applyRail(false) end)
end

-- no pop-out page lists and no page column with this look: the menu lists a page's own pages
-- the page dock of the older looks: this look places its own parts (Place, only when something changed)
local originalDock = GUI.RefreshNavigationDock
if type(originalDock) == "function" then
    function GUI:RefreshNavigationDock(frame, ...)
        if frame and frame._hub then
            pcall(Place, frame)
            return
        end
        return originalDock(self, frame, ...)
    end
end

local originalFlyout = GUI.OpenNavigationFlyout
if type(originalFlyout) == "function" then
    function GUI:OpenNavigationFlyout(frame, ...)
        if frame and frame._hub then return false end
        return originalFlyout(self, frame, ...)
    end
end

if IsActive() then
    GUI.SIDEBAR_WIDTH = RAIL_FULL
    GUI.SIDEBAR_TOP_RESERVE = 4
    if GUI.PANEL_WIDTH and not GUI._hubWidened then
        GUI._hubWidened = true
        GUI.PANEL_WIDTH = math.max(GUI.PANEL_WIDTH, 1100)
    end
end

local original = GUI.CreateMainFrame
function GUI:CreateMainFrame(...)
    local existed = self.MainFrame ~= nil
    local frame = original(self, ...)
    if frame and not existed and IsActive() then
        Step("start", Apply, frame)
    end
    return frame
end

-- /h3z0ui menucheck: what the options window could not build
_G.H3z0UI_MenuCheck = function(say)
    say = say or print
    local p = Profile()
    say("Options window look: " .. tostring(p and p.optionsShell or "new") .. (IsActive() and " (new window)" or ""))
    local frame = GUI.MainFrame
    say("Window made: " .. (frame and "yes" or "not yet (open the options once)") .. ((frame and frame._hub) and ", new look on" or ""))
    if #errors == 0 then say("No errors.") return end
    for i, e in ipairs(errors) do say(i .. ". " .. e) end
end

ns.H3z0UI_ShellV4 = { Apply = Apply, IsActive = IsActive }
