if H3z0UI_SB.libs["Kit"] then return end
H3z0UI_SB.libs["Kit"] = true
-- Stormcall UI kit: the shared look of Stormcall's utility windows (Bags,
-- GearSense, and the modules after them). Approved direction: "Field Kit
-- with brass" (docs/design/HYBRID.md). Everything here is drawn with
-- shipped textures (Media/Textures, white, tinted), bundled fonts
-- (Media/Fonts, OFL) and plain WoW widgets: no effect a client can't draw.
--
-- Tokens: K.c (colours), K.fonts (roles). Factories: K.Text, K.Panel,
-- K.Chip, K.Field, K.Segmented, K.IconButton, K.Button, K.Tabs, K.Bar,
-- K.Grip, K.Menu, K.Money. Sizes are UI units.

local SC = H3z0UI_SB
local U = SC.U
local UI = SC.UI
local K = {}
SC.Kit = K

local MEDIA = "Interface\\AddOns\\H3z0UI\\assets\\modern\\"
K.MEDIA = MEDIA
-- V11 iconography (ART_DIRECTION section 7): the M9 navigation glyphs (N_<page>) and the most-used interface icons (I_*) now draw the V11 glyph
-- set (V11_G_<page>, V11_U_<name>). ONE table: every K.tex / K.Tex / K.Glyph / K.IconButton caller follows it; the old files stay in place
-- (a name not in the table, or a client that misses a V11 file, is unchanged). I_bang is not mapped: it is the quest "!" (not a warning).
K.v11tex = {
  I_close = "V11_U_close", I_more = "V11_U_more", I_check = "V11_U_check", I_search = "V11_U_search", I_gear = "V11_U_gear",
  I_lock = "V11_U_lock", I_unlock = "V11_U_unlock", I_pin = "V11_U_pin", I_info = "V11_U_info",
  I_expand = "V11_U_chev_down", I_collapse = "V11_U_chev_up", I_down = "V11_U_chev_down", I_up = "V11_U_chev_up",
  I_left = "V11_U_chev_left", I_right = "V11_U_chev_right",
}
for _, id in ipairs({ "account", "addons", "atlas", "bags", "bars", "character", "combat", "encounters", "essentials", "features", "gearsense",
  "journey", "layout", "market", "notices", "overview", "plates", "professions", "pvp", "restore", "settings", "profiles" }) do K.v11tex["N_" .. id] = "V11_G_" .. id end
K.tex = function(name) return MEDIA .. "Textures\\" .. (K.v11tex[name] or name) end

---------------------------------------------------------------------------
-- Tokens
---------------------------------------------------------------------------
-- Stormglass palette (M9, docs/v9/DESIGN_SPEC.md section 3): ONE source for the suite. Cool near-black graphite (a blue undertone, not navy), surface
-- steps that are distinct at a glance (nav column < page < card, wells recessed), warm gold for what is earned or actionable, module colours as small
-- accents. tools/v9_contrast.py reads this block to print the contrast table in the spec: keep the `H("#rrggbb")` form.
local function H(h)
  h = h:gsub("#", "")
  return { tonumber(h:sub(1, 2), 16) / 255, tonumber(h:sub(3, 4), 16) / 255, tonumber(h:sub(5, 6), 16) / 255 }
end
K.Hex = H
--@palette-begin
-- V11 "Stormlight" (docs/v11/ART_DIRECTION.md section 3): matte ink ground, a storm atmosphere at the top of windows, stormlight = live / now / focus,
-- gold = the player's (action, reward, selection). Key names are the M9 ones so every module keeps reading the same tokens; cards now sit almost on the
-- field (cards are no longer the default container), raised = something you can press.
K.p = {
  abyss = H("#030406"), well = H("#05070A"),
  sideLo = H("#040507"), sideHi = H("#06080B"),          -- ink0: the navigation rail (darkest surface)
  pageLo = H("#0A0D12"), pageHi = H("#10141B"),          -- ink1 / ink2: the window field
  headLo = H("#0D1117"), headHi = H("#141922"),          -- the head band (quiet: the atmosphere lights it)
  cardLo = H("#0E1218"), cardHi = H("#161B24"),          -- a card where one is still used: one step above the field, no more
  btnLo = H("#171C25"), btnHi = H("#262E3B"),            -- ink3 / ink4: raised controls
  selLo = H("#3A2A0E"), selHi = H("#6E4D14"),            -- a SELECTED control: deep amber under a gold rim
  lift = H("#2E3746"),                                   -- mist: badges, key caps, toggle-off ground
  steel = H("#8592A8"), steelDim = H("#4F5A6E"), frost = H("#DCE6F4"),
  goldHi = H("#FFE3A1"), gold = H("#E6B556"), goldLo = H("#D4A04A"), goldInk = H("#241704"),
  tide = H("#8FD3FF"), teal = H("#36D2BE"),               -- tide is now STORMLIGHT (focus, live, links, info)
  stormHi = H("#E6F6FF"), stormLo = H("#2F7FC0"), stormDeep = H("#10243A"),
  emerald = H("#5BE3A0"), amber = H("#FFBE5C"), crimson = H("#FF6F83"), violet = H("#B088FF"), copper = H("#E8905A"),
  tx = H("#F3F6FA"), tx2 = H("#BAC4D3"), tx3 = H("#97A3B7"),
}
--@palette-end
local P = K.p
local function mixc(a, b, k) return { a[1] + (b[1] - a[1]) * k, a[2] + (b[2] - a[2]) * k, a[3] + (b[3] - a[3]) * k } end
-- The tokens every page already reads (K.c), now drawn from the palette. Names are unchanged so no page needs editing.
K.c = {
  win = P.pageLo, winTop = P.pageHi,
  raised = P.cardLo, raised2 = mixc(P.btnLo, P.btnHi, 0.55), field = P.well,
  edge = { P.steel[1], P.steel[2], P.steel[3], 0.13 }, edge2 = { P.steel[1], P.steel[2], P.steel[3], 0.24 },
  tx = P.tx, tx2 = P.tx2, tx3 = P.tx3,
  brass = P.gold, brassDim = P.goldLo, brassA = { P.gold[1], P.gold[2], P.gold[3], 0.16 },
  heading = mixc(P.gold, P.goldHi, 0.55), bronze = P.goldLo,
  pos = mixc(P.emerald, { 1, 1, 1 }, 0.12), cau = P.amber, neg = mixc(P.crimson, { 1, 1, 1 }, 0.12),
  gold = mixc(P.gold, P.goldHi, 0.35), silver = { 0.79, 0.83, 0.89 }, copper = P.copper,
}
-- Item quality: the edge (1px) and the bottom glow.
K.qEdge = {
  [0] = { 0.54, 0.58, 0.66, 0.30 }, [1] = { 0.84, 0.88, 0.95, 0.14 }, [2] = { 0.27, 0.86, 0.56, 0.70 },
  [3] = { 0.30, 0.61, 1.00, 0.80 }, [4] = { 0.70, 0.42, 1.00, 0.85 }, [5] = { 1.00, 0.60, 0.18, 0.90 },
}
K.qGlow = { [2] = { 0.27, 0.86, 0.56, 0.34 }, [3] = { 0.30, 0.61, 1.00, 0.42 }, [4] = { 0.70, 0.42, 1.00, 0.46 }, [5] = { 1.00, 0.60, 0.18, 0.48 } }
K.qText = { [0] = { 0.54, 0.58, 0.66 }, [1] = { 0.84, 0.88, 0.95 }, [2] = { 0.27, 0.86, 0.56 }, [3] = { 0.30, 0.61, 1.00 }, [4] = { 0.70, 0.42, 1.00 }, [5] = { 1.00, 0.60, 0.18 } }

-- The game's own heading gold (Blizzard's NORMAL_FONT_COLOR): the menu's category labels and the page title (owner 2026-11-15: "the
-- typical WoW professional look"). Read from the client when it has it.
function K.WowGold()
  local c = rawget(_G, "NORMAL_FONT_COLOR")
  if type(c) == "table" and type(c.r) == "number" then return { c.r, c.g, c.b } end
  return { 1, 0.82, 0 }
end

K.fonts = {
  text = "Interface\\AddOns\\H3z0UI\\assets\\hub\\Barlow-Medium.ttf",
  semi = "Interface\\AddOns\\H3z0UI\\assets\\hub\\Barlow-SemiBold.ttf",
  bold = "Interface\\AddOns\\H3z0UI\\assets\\hub\\Barlow-Bold.ttf",
  title = "Interface\\AddOns\\H3z0UI\\assets\\Marcellus-Regular.ttf",
  fallback = "Fonts\\ARIALN.TTF",
}

function K.hex(c) return string.format("%02x%02x%02x", math.floor(c[1] * 255 + 0.5), math.floor(c[2] * 255 + 0.5), math.floor(c[3] * 255 + 0.5)) end
function K.col(c, text) return "|cff" .. K.hex(c) .. tostring(text) .. "|r" end

---------------------------------------------------------------------------
-- Text
---------------------------------------------------------------------------
function K.SetFont(fs, role, size, flags)
  if rawget(fs, "scSnap") then   -- a main-window string: the type scale (Design.lua D.Snap, REFINEMENT R1)
    local D = SC.Design
    if D and D.Snap then size = D.Snap(size); role = D.SnapRole(role) end
  end
  local ok = fs:SetFont(K.fonts[role] or K.fonts.text, size, flags or "")
  -- A font that failed to load leaves the string without one: fall back.
  if ok == false or (fs.GetFont and fs:GetFont() == nil) then
    fs:SetFont(K.fonts.fallback, size, flags or "")
    if UI and UI.FontLater then UI.FontLater(fs, K.fonts[role] or K.fonts.text, size, flags) end   -- set again after login (UI.lua)
  elseif UI and UI.fontPending then
    UI.fontPending[fs] = nil   -- a later successful SetFont wins over an older queued one
  end
end

-- A colour by name (the kit's palette, then the older UI palette) or as
-- { r, g, b }; anything else falls back. Live bug: the Ledger asked for
-- "ok", which only the UI palette has, and the game rejected the nil colour
-- ("Tab failed to load: ... SetTextColor").
function K.Color(color, fallback)
  if type(color) == "table" and type(color[1]) == "number" then return color end
  if type(color) == "string" then
    local c = K.c[color] or (UI and UI.color and UI.color[color])
    if type(c) == "table" and type(c[1]) == "number" then return c end
  end
  return fallback or K.c.tx
end

-- role: text | semi | bold | title. Hard 1px shadow, as WoW draws it.
function K.Text(parent, role, size, color, justify, layer)
  local fs = parent:CreateFontString(nil, layer or "OVERLAY")
  if SC.Design and SC.Design.InScale and SC.Design.InScale(parent) then fs.scSnap = true end
  K.SetFont(fs, role, size)
  fs:SetShadowOffset(1, -1)
  if fs.SetShadowColor then fs:SetShadowColor(0, 0, 0, 0.9) end
  fs:SetJustifyH(justify or "LEFT")
  fs:SetTextColor(unpack(K.Color(color, K.c.tx), 1, 3))
  if fs.SetWordWrap then fs:SetWordWrap(false) end
  K.WatchTruncation(fs)
  return fs
end

-- Text the game cuts short ("...") shows in full when you hover it (live
-- report: labels ended in "..." and hovering showed nothing). One light
-- check a few times a second, off in combat: the text under the mouse, if
-- it's cut short, goes into the tooltip (added to one that's already up).
K.watched = setmetatable({}, { __mode = "k" })
function K.WatchTruncation(fs) if fs and fs.IsTruncated then K.watched[fs] = true end end
do
  local poll = CreateFrame("Frame")
  local owner = CreateFrame("Frame", nil, UIParent)
  local acc, shown = 0, nil
  local function clear()
    if shown and SC.Tip then SC.Tip.Hide(owner) end
    shown = nil
  end
  -- Stormglass / Tip: the cut string's full text is a Stormcall tooltip of its own (SC.Tip, priority "info"), beside the string. It is never added to
  -- another module's tooltip (that line used to stay after the pointer left) and never shown over one that is up.
  K.TruncationTick = function()
    if InCombatLockdown and InCombatLockdown() then clear() return end
    local hit
    -- 0.4.9 (live 0.4.8, 47 errors: "attempt to perform boolean test on a secret boolean value"): a string holding a secret (a unit
    -- frame's name in an instance) answers IsTruncated with a secret. Each answer is checked first; a secret one is skipped.
    local sec = issecretvalue
    for fs in pairs(K.watched) do
      -- 0.4.48 (live 0.4.47: "calling 'IsVisible' on bad self (Attempt to access forbidden object...)"): a string on a game frame that
      -- became forbidden (a nameplate in an instance) is dropped from the watch; no call is made on it. Any other refusal is skipped too.
      local okF, forb = pcall(function() return fs.IsForbidden and fs:IsForbidden() end)
      local v = false
      if not okF or (sec and sec(forb)) or forb == true then
        K.watched[fs] = nil
      else
        local okV, vis = pcall(fs.IsVisible, fs)
        -- 0.4.49 (live 0.4.48: "boolean test on local 'vis' (a secret boolean value)"): the answer is never tested before the secret check
        if okV then v = vis end
      end
      if sec and sec(v) then v = false end
      if v then
        local t = fs:IsTruncated()
        if sec and sec(t) then t = false end
        if t then
          local m = fs:IsMouseOver()
          if sec and sec(m) then m = false end
          if m then hit = fs break end
        end
      end
    end
    if hit == shown then return end
    clear()
    if not (hit and GameTooltip and SC.Tip) then return end
    local text = hit:GetText()
    if issecretvalue and issecretvalue(text) then return end
    if not text or text == "" then return end
    if GameTooltip:IsShown() and GameTooltip:GetOwner() ~= owner then return end   -- another tooltip is up: leave it alone
    -- the owner frame is laid over the string; the tooltip goes beside it, never over it
    owner:ClearAllPoints(); owner:SetPoint("TOPLEFT", hit, "TOPLEFT", 0, 0); owner:SetPoint("BOTTOMRIGHT", hit, "BOTTOMRIGHT", 0, 0)
    shown = hit
    SC.Tip.Show(owner, { kind = "text", title = text, sides = { "bottom", "top" }, priority = "info" })
  end
  poll:SetScript("OnUpdate", function(_, dt)
    acc = acc + dt
    if acc < 0.25 then return end
    acc = 0
    K.TruncationTick()
  end)
end

---------------------------------------------------------------------------
-- Textures
---------------------------------------------------------------------------
-- Stormglass shapes (M9): the old rounded body, card and edge textures now draw as the opposite-corner chamfer family, so every page that asks for
-- "Round", "Panel" and their edges (about 90 call sites) changes shape and lighting without being edited. Cut*, Pill, Disc and the masks are unchanged.
K.shape = { Round = "V9_Card", RoundEdge = "V9_CardRim", Panel = "V9_Panel", PanelEdge = "V9_PanelRim" }
K.shapeMargin = { V9_Card = 10, V9_CardRim = 10, V9_Panel = 20, V9_PanelRim = 20 }
function K.Tex(parent, file, layer, color, sub)
  local t = parent:CreateTexture(nil, layer or "ARTWORK", nil, sub)
  if file and K.shape[file] and K.glass ~= false then file = K.shape[file] end
  t:SetTexture(file and K.tex(file) or UI.WHITE)
  if color then t:SetVertexColor(color[1], color[2], color[3], color[4] or 1) end
  return t
end

-- A texture's designed opacity: carried by SetAlpha only (its colour keeps alpha 1). Layout's background slider multiplies it (scA), so a
-- registered background never jumps to solid.
function K.DesignAlpha(t, a)
  if a and a < 1 then rawset(t, "scA", a) else rawset(t, "scA", nil) end
  if t.SetAlpha then t:SetAlpha(a or 1) end
  return t
end

-- A 9-slice texture (falls back to a stretched one on clients without slicing).
function K.Slice(parent, file, margin, layer, color, sub)
  local t = K.Tex(parent, file, layer, color, sub)
  if t.SetTextureSliceMargins then
    if file and K.shape[file] and K.glass ~= false then margin = K.shapeMargin[K.shape[file]] or margin end
    t:SetTextureSliceMargins(margin, margin, margin, margin)
    if t.SetTextureSliceMode and Enum and Enum.UITextureSliceMode then t:SetTextureSliceMode(Enum.UITextureSliceMode.Stretched) end
  end
  return t
end

-- An ability or aura icon (Stormglass): the chamfer plate the sockets use, a masked icon, an identity or rarity wash rising from the foot (shown when the
-- rim colour is strong), a lit chamfer rim you tint (f:SetEdge(colour [, strong])), a chamfer-shaped cooldown swipe, an outer stroke for strong states and a
-- small pill badge (f:SetBadge(text, colour)). Size in UI units. Same API as before.
function K.Icon(parent, size)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(size, size)
  local margin = math.max(3, math.min(10, math.floor(size / 2) - 1))
  f.shadow = K.Slice(f, "Shadow", 32, "BACKGROUND", { 0, 0, 0, 0.55 }, -8)
  f.shadow:SetPoint("TOPLEFT", -6, 5); f.shadow:SetPoint("BOTTOMRIGHT", 6, -8)
  f.mask = f.CreateMaskTexture and f:CreateMaskTexture() or nil
  if f.mask then f.mask:SetTexture(K.tex("CutS"), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE"); f.mask:SetAllPoints() end
  local function masked(t) if f.mask and t.AddMaskTexture then t:AddMaskTexture(f.mask) end return t end
  f.bg = masked(K.Tex(f, nil, "BACKGROUND", K.c.field)); f.bg:SetAllPoints()
  if f.bg.SetGradient and CreateColor then f.bg:SetVertexColor(1, 1, 1, 1); f.bg:SetGradient("VERTICAL", CreateColor(K.p.abyss[1], K.p.abyss[2], K.p.abyss[3], 1), CreateColor(K.p.sideHi[1], K.p.sideHi[2], K.p.sideHi[3], 1)) end
  f.icon = masked(f:CreateTexture(nil, "ARTWORK"))
  f.icon:SetAllPoints()
  f.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
  f.wash = masked(K.Tex(f, "V9_WashUp", "ARTWORK", { 1, 1, 1, 1 }, 1))
  f.wash:SetPoint("BOTTOMLEFT"); f.wash:SetPoint("BOTTOMRIGHT"); f.wash:SetHeight(math.floor(size * 0.55)); f.wash:SetAlpha(0); f.wash:Hide()
  f.cd = CreateFrame("Cooldown", nil, f, "CooldownFrameTemplate")
  f.cd:SetAllPoints()
  if f.cd.SetSwipeTexture then f.cd:SetSwipeTexture(K.tex("CutS")) end
  if f.cd.SetSwipeColor then f.cd:SetSwipeColor(0, 0, 0, 0.62) end
  if f.cd.SetDrawEdge then f.cd:SetDrawEdge(false) end
  if f.cd.SetDrawBling then f.cd:SetDrawBling(false) end
  f.edge = K.Slice(f, "V9_PlateRim", margin, "OVERLAY", K.c.edge2, 1)
  f.edge:SetAllPoints()
  -- A second, outer stroke for states that must be seen at a glance.
  f.halo = K.Slice(f, "V9_PlateRim", margin, "OVERLAY", K.c.edge2, 2)
  f.halo:SetPoint("TOPLEFT", -2, 2); f.halo:SetPoint("BOTTOMRIGHT", 2, -2)
  f.halo:Hide()
  f.badge = CreateFrame("Frame", nil, f)
  f.badge:SetSize(10, 12); f.badge:SetPoint("BOTTOM", f, "BOTTOM", 0, -5)
  f.badge.bg = K.Slice(f.badge, "Pill", 6, "BACKGROUND", K.c.win); f.badge.bg:SetAllPoints()
  f.badge.text = K.Text(f.badge, "bold", 8.5, "tx", "CENTER"); f.badge.text:SetPoint("CENTER", 0, 0)
  f.badge:Hide()
  function f:SetEdge(c, strong)
    local a = c[4] or 1
    self.edge:SetVertexColor(c[1], c[2], c[3], a)
    self.halo:SetVertexColor(c[1], c[2], c[3], 0.75)
    self.halo:SetShown(strong and true or false)
    -- the identity wash: the rim colour rising from the foot of the tile, only for a colour that means something
    local wa = strong and 0.38 or math.min(0.34, a * 0.45)
    if wa > 0.12 then self.wash:SetVertexColor(c[1], c[2], c[3], 1); self.wash:SetAlpha(wa); self.wash:Show() else self.wash:Hide() end
  end
  function f:SetBadge(text, c)
    if not text or text == "" then self.badge:Hide(); self.badge.text:SetText(""); return end
    self.badge.text:SetText(text)
    if c then self.badge.text:SetTextColor(c[1], c[2], c[3]); self.badge.bg:SetVertexColor(c[1] * 0.18, c[2] * 0.18, c[3] * 0.18, 0.96) end
    self.badge:SetWidth((tonumber(self.badge.text:GetStringWidth()) or 24) + 8)
    self.badge:Show()
  end
  return f
end

-- A window or panel body (Stormglass): drop shadow, a top-lit glass gradient in the opposite-corner chamfer, an inner lip and a steel rim whose
-- light is baked into the texture. Colours stay opaque; the design opacity is the texture's alpha (a colour alpha would be replaced by Layout's SetAlpha).
function K.Panel(f, opts)
  opts = opts or {}
  local shadow = K.Slice(f, "Shadow", 32, "BACKGROUND", { 0, 0, 0, 1 }, -8)
  K.DesignAlpha(shadow, opts.shadow or 0.62)
  shadow:SetPoint("TOPLEFT", -18, 14); shadow:SetPoint("BOTTOMRIGHT", 18, -22)
  local body = K.Slice(f, "Panel", 20, "BACKGROUND", nil, -7)
  body:SetAllPoints()
  local top, bot = opts.top or K.c.winTop, opts.bottom or K.c.win
  if body.SetGradient and CreateColor then
    body:SetGradient("VERTICAL", CreateColor(bot[1], bot[2], bot[3], 1), CreateColor(top[1], top[2], top[3], 1))
  else
    body:SetVertexColor(bot[1], bot[2], bot[3], 1)
  end
  K.DesignAlpha(body, opts.alpha or 0.97)
  local lip = K.Slice(f, "V9_PanelIn", 20, "BORDER", { 0, 0, 0, 1 }, -3)
  lip:SetAllPoints(); K.DesignAlpha(lip, 0.5)
  local edge = K.Slice(f, "PanelEdge", 20, "BORDER", { K.p.steel[1], K.p.steel[2], K.p.steel[3], 0.5 }, -2)
  edge:SetAllPoints()
  f.kit = { shadow = shadow, body = body, edge = edge, lip = lip }
  return f
end

-- A thin divider.
function K.Rule(parent, color)
  local t = K.Tex(parent, nil, "BORDER", color or K.c.edge)
  t:SetHeight(1)
  return t
end

---------------------------------------------------------------------------
-- Controls
---------------------------------------------------------------------------
local function hoverTint(btn, tex, normal, hover)
  btn:SetScript("OnEnter", function() tex:SetVertexColor(hover[1], hover[2], hover[3], hover[4] or 1) end)
  btn:SetScript("OnLeave", function() tex:SetVertexColor(normal[1], normal[2], normal[3], normal[4] or 1) end)
end

-- A 16-unit glyph button (search, lock, settings, close, views, more).
function K.IconButton(parent, glyph, size, onClick, tip)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(size or 26, size or 26)
  b.icon = K.Tex(b, "I_" .. glyph, "ARTWORK", K.c.tx3)
  b.icon:SetSize(14, 14); b.icon:SetPoint("CENTER")
  -- hover: a lit steel plate under the glyph; pressed: the plate darkens and the glyph settles one unit; disabled: dimmed
  b.plate = K.Slice(b, "V9_Plate", 10, "BACKGROUND", nil, -3); b.plate:SetAllPoints(); K.SetGradient(b.plate, K.p.btnLo, K.p.btnHi); b.plate:Hide()
  b.plateRim = K.Slice(b, "V9_PlateRim", 10, "BORDER", K.p.frost); b.plateRim:SetAllPoints(); b.plateRim:SetAlpha(0.45); b.plateRim:Hide()
  local function paint(hover, press)
    b.plate:SetShown(hover); b.plateRim:SetShown(hover)
    if hover then
      if press then K.SetGradient(b.plate, K.Mix(K.p.btnLo, { 0, 0, 0 }, 0.3), K.Mix(K.p.btnHi, { 0, 0, 0 }, 0.3)) else K.SetGradient(b.plate, K.p.btnLo, K.p.btnHi) end
    end
    local c = hover and K.c.tx or K.c.tx3
    b.icon:SetVertexColor(c[1], c[2], c[3], 1)
    b.icon:ClearAllPoints(); b.icon:SetPoint("CENTER", 0, press and -1 or 0)
  end
  b:SetScript("OnEnter", function() paint(true, false) end)
  b:SetScript("OnLeave", function() paint(false, false) end)
  if b.HookScript then
    b:HookScript("OnMouseDown", function() paint(true, true) end)
    b:HookScript("OnMouseUp", function(self) paint(self.IsMouseOver == nil or self:IsMouseOver() and true or false, false) end)
  end
  local setEnabled = b.SetEnabled
  function b:SetEnabled(on)
    if setEnabled then setEnabled(self, on) end
    self:SetAlpha(on == false and 0.42 or 1)
    if on == false then paint(false, false) end
  end
  b:SetScript("OnClick", onClick)
  b.tip = tip
  function b:SetGlyph(g) self.icon:SetTexture(K.tex("I_" .. g)) end
  return b
end

-- A text button (Stormglass glass button); primary = the lit gold action.
function K.Button(parent, label, onClick, primary)
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(30)
  K.GlassButton(b, primary and "primary" or "secondary", 13.5, 30)
  function b:SetLabel(t)
    self.text:SetText(t)
    self:SetWidth(math.max(56, (tonumber(self.text:GetStringWidth()) or 40) + 26))
  end
  b:SetLabel(label)
  b:SetScript("OnClick", onClick)
  return b
end

-- A filter chip: dot, bold count, label. :SetActive(on) lights it in gold.
function K.Chip(parent, label, color, onClick)
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(26)
  -- V11: a raised chip (chamfer S, ink3 -> ink4, slate rim); active = the gold rim and goldHi text (the one state rule, K.RaisedState)
  b.bg = K.Slice(b, "V9_Plate", 10, "BACKGROUND"); b.bg:SetAllPoints()
  b.edge = K.Slice(b, "V9_PlateRim", 10, "BORDER", K.p.gold); b.edge:SetAllPoints(); b.edge:SetAlpha(0.90); b.edge:Hide()
  b.rest = K.Slice(b, "V9_PlateRim", 10, "BORDER", K.p.steel); b.rest:SetAllPoints(); b.rest:SetAlpha(0.22)
  b.light = K.Tex(b, nil, "ARTWORK", K.p.frost); b.light:SetHeight(1); b.light:SetPoint("TOPLEFT", 6, -1); b.light:SetPoint("TOPRIGHT", -2, -1); b.light:SetAlpha(0.10)
  b.dot = K.Tex(b, "Pill", "ARTWORK", color); b.dot:SetSize(6, 6); b.dot:SetPoint("LEFT", 10, 0)
  b.count = K.Text(b, "bold", 13, "tx"); b.count:SetPoint("LEFT", b.dot, "RIGHT", 6, 0)
  b.label = K.Text(b, "text", 13, "tx2"); b.label:SetPoint("LEFT", b.count, "RIGHT", 4, 0)
  b.label:SetText(label)
  function b:SetCount(n)
    self.count:SetText(tostring(n))
    local w = 10 + 6 + 6 + (tonumber(self.count:GetStringWidth()) or 8) + 4 + (tonumber(self.label:GetStringWidth()) or 40) + 11
    self:SetWidth(math.floor(w + 0.5))
  end
  function b:SetActive(on)
    self.active = on and true or false
    self:PaintState()
  end
  function b:PaintState()
    local hv = rawget(self, "chipHover") and 1 or 0
    local lo, hi, rc, ra = K.RaisedState(hv, 0, self.active)
    K.SetGradient(self.bg, lo, hi)
    self.edge:SetShown(self.active); self.rest:SetShown(not self.active)
    self.rest:SetVertexColor(rc[1], rc[2], rc[3], 1); self.rest:SetAlpha(self.active and 0.22 or ra)
    local t = self.active and K.p.goldHi or (hv > 0 and K.c.tx or K.c.tx2)
    self.label:SetTextColor(t[1], t[2], t[3])
  end
  if b.HookScript then
    b:HookScript("OnEnter", function(self) self.chipHover = true; self:PaintState() end)
    b:HookScript("OnLeave", function(self) self.chipHover = false; self:PaintState() end)
  end
  b:SetScript("OnClick", onClick)
  b:SetCount(0)
  b.active = false; b:PaintState()
  return b
end

-- A search field (V11 well): void, an inner shadow under the top edge, chamfer S, a slate rim; with keyboard focus the rim is stormlight
-- (.85); holding text, frost (.40) (the accent, when one is given, replaces stormlight). A search glyph, placeholder, result count. No bloom.
function K.Field(parent, placeholder, onChange, accent)
  local e = CreateFrame("EditBox", nil, parent)
  e:SetHeight(34)
  e:SetAutoFocus(false)
  K.SetFont(e, "text", 14)
  if e.SetTextInsets then e:SetTextInsets(32, 70, 0, 0) end
  if e.SetTextColor then e:SetTextColor(K.c.tx[1], K.c.tx[2], K.c.tx[3]) end
  e.bg = K.Slice(e, "V9_Plate", 10, "BACKGROUND", nil, -4); e.bg:SetAllPoints(); K.SetGradient(e.bg, K.p.abyss, K.p.abyss)
  K.DesignAlpha(e.bg, 0.94)
  e.shade = K.Tex(e, "V9_Gloss", "BORDER", { 0, 0, 0, 1 }, -2); e.shade:SetPoint("TOPLEFT", 4, -1); e.shade:SetPoint("TOPRIGHT", -1, -1); e.shade:SetHeight(8); e.shade:SetAlpha(0); e.shade:Hide()
  e.edge = K.Slice(e, "V9_PlateRim", 10, "BORDER", K.p.steel, -1); e.edge:SetAllPoints(); e.edge:SetAlpha(0.24)
  -- REFINEMENT R3: keyboard focus is a 2-unit stormlight underline along the foot (the accent replaces stormlight); the rim stays quiet
  e.focusLine = K.Tex(e, nil, "OVERLAY", accent or K.p.tide, 2); e.focusLine:SetHeight(2); e.focusLine:SetPoint("BOTTOMLEFT", 2, 0); e.focusLine:SetPoint("BOTTOMRIGHT", -10, 0); e.focusLine:Hide()
  e.bloom = K.Slice(e, "Shadow", 32, "BACKGROUND", { K.p.tide[1], K.p.tide[2], K.p.tide[3], 1 }, -6)
  e.bloom:SetPoint("TOPLEFT", -6, 4); e.bloom:SetPoint("BOTTOMRIGHT", 6, -8); e.bloom:SetAlpha(0); e.bloom:Hide()
  if e.bloom.SetBlendMode then e.bloom:SetBlendMode("ADD") end
  e.icon = K.Tex(e, "I_search", "ARTWORK", K.c.tx3); e.icon:SetSize(14, 14); e.icon:SetPoint("LEFT", 11, 0)
  e.hint = K.Text(e, "text", 13.5, "tx3"); e.hint:SetPoint("LEFT", 32, 0); e.hint:SetText(placeholder or "")
  e.result = K.Text(e, "text", 12, "tx3", "RIGHT"); e.result:SetPoint("RIGHT", -11, 0)
  local function rim(self)
    local t = self:GetText() or ""
    local focus = self.scFocus == true
    local c, a
    if focus then c, a = K.p.frost, 0.34
    elseif t ~= "" then c, a = K.p.frost, 0.34
    else c, a = K.p.steel, 0.24 end
    self.edge:SetVertexColor(c[1], c[2], c[3], 1); self.edge:SetAlpha(a)
    self.focusLine:SetShown(focus)
    self.icon:SetVertexColor((focus and K.p.tide or K.c.tx3)[1], (focus and K.p.tide or K.c.tx3)[2], (focus and K.p.tide or K.c.tx3)[3], 1)
  end
  e:SetScript("OnTextChanged", function(self)
    local t = self:GetText() or ""
    self.hint:SetShown(t == "")
    rim(self)
    if onChange then onChange(t) end
  end)
  if e.HookScript then
    e:HookScript("OnEditFocusGained", function(self) self.scFocus = true; rim(self) end)
    e:HookScript("OnEditFocusLost", function(self) self.scFocus = false; rim(self) end)
  end
  e:SetScript("OnEscapePressed", function(self) self:SetText(""); self:ClearFocus() end)
  e:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
  if SC.Blackout and SC.Blackout.Ink then SC.Blackout:Ink(e, "field") end   -- 0.4.15 Blackout over everything
  return e
end

-- Segmented glyph buttons (views). items = { { key, glyph }, ... }. The selected one is a lit gold-tinted plate.
function K.Segmented(parent, items, onSelect)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(#items * 32 + 4, 34)
  -- REFINEMENT R3: glyphs on the field (no well); the chosen one goldHi over a 2-unit gold underline, hover frost. (bg / edge / on / onRim
  -- are the V11 well and raised segment: kept as hidden fields.)
  f.bg = K.Slice(f, "V9_Plate", 10, "BACKGROUND", nil, -4); f.bg:SetAllPoints(); f.bg:Hide()
  f.edge = K.Slice(f, "V9_PlateRim", 10, "BORDER", K.p.steel); f.edge:SetAllPoints(); f.edge:Hide()
  f.buttons = {}
  for i, it in ipairs(items) do
    local b = CreateFrame("Button", nil, f)
    b:SetSize(30, 28); b:SetPoint("LEFT", 2 + (i - 1) * 32, 0)
    b.on = K.Slice(b, "V9_Plate", 10, "BACKGROUND", nil, -3); b.on:SetAllPoints(); K.SetGradient(b.on, K.p.btnLo, K.p.btnHi); b.on:Hide()
    b.onRim = K.Slice(b, "V9_PlateRim", 10, "BORDER", K.p.gold); b.onRim:SetAllPoints(); b.onRim:SetAlpha(0.90); b.onRim:Hide()
    b.line = K.Tex(b, nil, "ARTWORK", K.p.gold, 1); b.line:SetHeight(2); b.line:SetPoint("BOTTOMLEFT", 7, 0); b.line:SetPoint("BOTTOMRIGHT", -7, 0); b.line:Hide()
    b.icon = K.Tex(b, "I_" .. it[2], "ARTWORK", K.c.tx3); b.icon:SetSize(15, 15); b.icon:SetPoint("CENTER")
    b.key = it[1]
    b:SetScript("OnClick", function() f:Set(it[1]); if onSelect then onSelect(it[1]) end end)
    b:SetScript("OnEnter", function(self) if not self.isOn then self.icon:SetVertexColor(K.p.frost[1], K.p.frost[2], K.p.frost[3], 1) end end)
    b:SetScript("OnLeave", function(self) if not self.isOn then self.icon:SetVertexColor(K.c.tx3[1], K.c.tx3[2], K.c.tx3[3], 1) end end)
    f.buttons[i] = b
  end
  function f:Set(key)
    self.value = key
    for _, b in ipairs(self.buttons) do
      local on = b.key == key
      b.isOn = on
      b.on:Hide(); b.onRim:Hide(); b.line:SetShown(on)
      local c = on and K.p.goldHi or K.c.tx3
      b.icon:SetVertexColor(c[1], c[2], c[3], 1)
    end
  end
  return f
end

-- Tabs (V11): tracked capitals on the field, no plate. Selected = gold text over a 3-unit gold foot; hover = primary text over a 1-unit frost
-- foot. (plate, plateRim, wash and bloom are the M9 layers: kept as fields, never shown.) Same API as before (items = { { key, label } },
-- onSelect, accent, f:Set(key), b.text, b.line, b.key). An accent colour replaces gold for the selected foot and text.
function K.Tabs(parent, items, onSelect, accent)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(10, 30)
  f.tabs = {}
  local CS = SC.CharStyle
  for i, it in ipairs(items) do
    local b = CreateFrame("Button", nil, f)
    b.plate = K.Slice(b, "V9_Plate", 10, "BACKGROUND", nil, -5); b.plate:SetPoint("TOPLEFT", 2, -3); b.plate:SetPoint("BOTTOMRIGHT", -2, 1); b.plate:Hide()
    b.plateRim = K.Slice(b, "V9_PlateRim", 10, "BORDER", K.p.gold, -1); b.plateRim:SetPoint("TOPLEFT", 2, -3); b.plateRim:SetPoint("BOTTOMRIGHT", -2, 1); b.plateRim:Hide()
    b.wash = K.Tex(b, "V9_WashUp", "BACKGROUND", K.p.gold, -3); b.wash:SetAllPoints(); b.wash:SetAlpha(0); b.wash:Hide()
    if CS and CS.Text then b.text = CS.Text(b, "caps", 12, K.c.tx2, "CENTER") else b.text = K.Text(b, "semi", 12, "tx2", "CENTER") end
    b.text:SetPoint("CENTER", 0, 1); b.text:SetText(it[2])   -- sentence case (R1)
    b:SetSize(40, 30)
    b.line = K.Tex(b, nil, "ARTWORK", accent or K.p.gold, 1); b.line:SetHeight(2); b.line:SetPoint("BOTTOMLEFT", 8, 0); b.line:SetPoint("BOTTOMRIGHT", -8, 0); b.line:Hide()
    b.bloom = K.Tex(b, "V9_Aurora", "ARTWORK", accent or K.p.gold, 0); b.bloom:SetPoint("BOTTOMLEFT", -6, -2); b.bloom:SetPoint("BOTTOMRIGHT", 6, -2); b.bloom:SetHeight(18)
    b.bloom:SetAlpha(0); b.bloom:Hide()
    b.key = it[1]
    b:SetScript("OnClick", function() if onSelect then onSelect(it[1]) end end)
    b:SetScript("OnEnter", function(self)
      if self.on then return end
      self.text:SetTextColor(K.c.tx[1], K.c.tx[2], K.c.tx[3]); self.line:SetVertexColor(K.p.frost[1], K.p.frost[2], K.p.frost[3], 1); self.line:SetAlpha(0.35); self.line:SetHeight(1); self.line:Show()
    end)
    b:SetScript("OnLeave", function(self) if not self.on then self.text:SetTextColor(K.c.tx2[1], K.c.tx2[2], K.c.tx2[3]); self.line:Hide() end end)
    f.tabs[i] = b
  end
  -- Each tab is as wide as its text measures plus 6%, the label padding and 2 units of slack, so a font a little wider than the one measured (the client can
  -- report a stand-in font's widths until it has loaded the real one) never runs into the next tab; measured again once fonts have loaded.
  function f:Measure()
    local x = 0
    for _, b in ipairs(self.tabs) do
      local w = math.ceil((tonumber(b.text:GetStringWidth()) or 40) * 1.06) + 26
      b:SetSize(w, 30); b:ClearAllPoints(); b:SetPoint("BOTTOMLEFT", x, 0)
      x = x + w + 4
    end
    self:SetWidth(math.max(10, x - 4))
  end
  f:Measure()
  if C_Timer and C_Timer.After then C_Timer.After(0.3, function() f:Measure() end); C_Timer.After(1.2, function() f:Measure() end) end
  f:SetScript("OnShow", function(self) self:Measure() end)
  function f:Set(key)
    for _, b in ipairs(self.tabs) do
      local on = b.key == key
      b.on = on
      b.line:SetShown(on); b.bloom:Hide(); b.plate:Hide(); b.plateRim:Hide(); b.wash:Hide()
      if on then
        local ac = accent or K.p.gold
        b.line:SetVertexColor(ac[1], ac[2], ac[3], 1); b.line:SetAlpha(1); b.line:SetHeight(2)
        local c = accent and mixc(accent, { 1, 1, 1 }, 0.55) or K.p.goldHi
        b.text:SetTextColor(c[1], c[2], c[3])
      else
        b.text:SetTextColor(K.c.tx2[1], K.c.tx2[2], K.c.tx2[3])
      end
    end
  end
  return f
end

-- A thin progress bar (capacity): a dark trough with a lit edge, a gold gradient fill.
function K.Bar(parent, w)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(w or 86, 3)
  f.track = K.Tex(f, nil, "BACKGROUND", K.p.well); f.track:SetAllPoints()
  f.fill = K.Tex(f, nil, "ARTWORK"); f.fill:SetPoint("TOPLEFT"); f.fill:SetPoint("BOTTOMLEFT")
  if f.fill.SetGradient and CreateColor then
    f.fill:SetGradient("HORIZONTAL", CreateColor(K.p.goldLo[1], K.p.goldLo[2], K.p.goldLo[3], 1), CreateColor(K.p.goldHi[1], K.p.goldHi[2], K.p.goldHi[3], 1))
  else f.fill:SetVertexColor(K.c.brass[1], K.c.brass[2], K.c.brass[3], 1) end
  -- the leading edge: a bright core with a soft bloom behind it (ADD), only while the bar is neither empty nor full
  f.cap = K.Tex(f, "V9_BarCap", "ARTWORK", K.Mix(K.p.goldHi, { 1, 1, 1 }, 0.4), 2)
  f.cap:SetSize(12, 9); f.cap:SetPoint("RIGHT", f.fill, "RIGHT", 1, 0)
  if f.cap.SetBlendMode then f.cap:SetBlendMode("ADD") end
  f.cap:SetAlpha(0.85); f.cap:Hide()
  function f:SetValue(frac)
    frac = math.max(0, math.min(1, tonumber(frac) or 0))
    self.fill:SetWidth(math.max(0.01, (self:GetWidth() or 86) * frac))
    local c = frac >= 0.95 and K.c.neg or nil
    if c then self.fill:SetVertexColor(c[1], c[2], c[3], 1) end
    self.cap:SetShown(frac > 0.02 and frac < 0.985)
    self.frac = frac
  end
  -- anchored by two points the width arrives with the layout: repaint then
  if f.HookScript then f:HookScript("OnSizeChanged", function(self) if self.frac then self:SetValue(self.frac) end end) end
  return f
end

-- Resize grip. onResize(w, h) is called when a drag ends.
function K.Grip(frame, onResize, minW, minH)
  local g = CreateFrame("Button", nil, frame)
  g:SetSize(16, 16); g:SetPoint("BOTTOMRIGHT", -3, 3)
  g.icon = K.Tex(g, "Grip", "OVERLAY", { 0.60, 0.64, 0.68, 0.6 }); g.icon:SetAllPoints()
  if frame.SetResizable then frame:SetResizable(true) end
  if frame.SetResizeBounds then frame:SetResizeBounds(minW or 300, minH or 200) end
  g:SetScript("OnMouseDown", function()
    if InCombatLockdown() or (frame.IsLocked and frame:IsLocked()) then return end
    if frame.StartSizing then frame:StartSizing("BOTTOMRIGHT") end
  end)
  g:SetScript("OnMouseUp", function()
    if frame.StopMovingOrSizing then frame:StopMovingOrSizing() end
    if onResize then onResize(frame:GetWidth(), frame:GetHeight()) end
  end)
  return g
end

-- Money as "1843g 27s" with coloured letters (copper only under a gold).
function K.Money(copper, plain)
  copper = math.floor(tonumber(copper) or 0)
  local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
  local parts = {}
  local function add(n, letter, col)
    table.insert(parts, plain and (n .. letter) or (n .. K.col(col, letter)))
  end
  if g > 0 then add(g, "g", K.c.gold) end
  if g > 0 or s > 0 then add(s, "s", K.c.silver) end
  if g == 0 then add(c, "c", K.c.copper) end
  return table.concat(parts, " ")
end

---------------------------------------------------------------------------
-- F7 dialogs and menus (V11 Stormlight; ART_DIRECTION sections 5, 6 and 9). One surface for every Stormcall dialog, copy window and menu:
--   K.DialogSurface(f [, opts])  paints f: a soft outer shadow, the ink field (ink2 at the top to ink1) in the chamfer (M for menus, L for
--                                dialogs: the opposite-corner cut the windows use), a 1-unit slate rim (.30), the inner top light (frost .10)
--                                and, unless opts.plain (F17 copy windows), the storm atmosphere in the head (opts.head units, default 72)
--                                under a stormlight horizon seam. opts.size "M" | "L" (default L), opts.alpha (field, default .98).
--                                Returns f.dlg = { shadow, fill, rim, top, atmo, horizon }; f.dlg:SetFieldAlpha(a).
--   K.DialogHead(f, kicker, title [, opts])  the head: a tracked-caps kicker (tertiary) over the Marcellus title (display 22; opts.size),
--                                at (opts.x 18, opts.y -16). Returns kicker, title (font strings; kicker is nil when not given).
-- Plain textures and font strings on plain frames: nothing secure, nothing animates.
---------------------------------------------------------------------------
function K.DialogSurface(f, opts)
  opts = opts or {}
  local P = K.p
  local cut = opts.size == "M" and "CutM" or "CutL"
  local m = opts.size == "M" and 15 or 22
  local d = {}
  d.shadow = K.Slice(f, "Shadow", 32, "BACKGROUND", { 0, 0, 0, 1 }, -8)
  d.shadow:SetPoint("TOPLEFT", -10, 8); d.shadow:SetPoint("BOTTOMRIGHT", 10, -14)
  K.DesignAlpha(d.shadow, 0.55)
  d.fill = K.Slice(f, cut, m, "BACKGROUND", nil, -7); d.fill:SetAllPoints()
  K.SetGradient(d.fill, P.pageLo, P.pageHi, opts.alpha or 0.98)
  if not opts.plain then
    d.atmo = K.Tex(f, "V11_Storm", "BACKGROUND", P.stormLo, -5)
    d.atmo:SetPoint("TOPLEFT", 2, -2); d.atmo:SetPoint("TOPRIGHT", -2, -2); d.atmo:SetHeight(opts.head or 72)
    if d.atmo.SetTexCoord then d.atmo:SetTexCoord(0.08, 0.62, 0, 0.42) end
    if d.atmo.SetBlendMode then d.atmo:SetBlendMode("ADD") end
    K.DesignAlpha(d.atmo, 0.30)
    d.horizon = K.Tex(f, "V11_Horizon", "BORDER", P.tide, 2)
    d.horizon:SetHeight(4); d.horizon:SetPoint("TOPLEFT", 14, 1); d.horizon:SetPoint("TOPRIGHT", -14, 1)
    if d.horizon.SetBlendMode then d.horizon:SetBlendMode("ADD") end
    K.DesignAlpha(d.horizon, 0.70)
  end
  d.rim = K.Slice(f, cut .. "Edge", m, "BORDER", P.steel, 0); d.rim:SetAllPoints()
  K.DesignAlpha(d.rim, 0.30)
  d.top = K.Tex(f, nil, "BORDER", P.frost, 1); d.top:SetHeight(1)
  d.top:SetPoint("TOPLEFT", 2, -1); d.top:SetPoint("TOPRIGHT", -2, -1)
  K.DesignAlpha(d.top, 0.10)
  function d:SetFieldAlpha(a) K.DesignAlpha(self.fill, a) end
  f.dlg = d
  -- 0.4.15 Blackout over everything: the dialog's own cut shape, black, one border-width larger, under its (opaque) fill
  if SC.Blackout and SC.Blackout.Ink then SC.Blackout:Ink(f, "dialog", { shape = opts.size == "M" and "cutM" or "cutL", margin = m }) end   -- (0.4.81: full thickness, no cap)
  return d
end

function K.DialogHead(f, kicker, title, opts)
  opts = opts or {}
  local SLm = SC.Stormlight
  local x, y = opts.x or 18, opts.y or -16
  local k
  if kicker then
    k = (SLm and SLm.Label) and SLm.Label(f, kicker, "tertiary", 11.5) or K.Text(f, "semi", 11.5, "tx3")
    k:SetPoint("TOPLEFT", x, y)
  end
  local t = K.Text(f, "title", opts.size or 22, "tx")
  if t.SetWordWrap then t:SetWordWrap(false) end
  if k then t:SetPoint("TOPLEFT", k, "BOTTOMLEFT", 0, -5) else t:SetPoint("TOPLEFT", x, y) end
  t:SetText(title or "")
  return k, t
end

---------------------------------------------------------------------------
-- A small context menu (Stormcall's own, so it works everywhere).
-- entries = { { text, func, disabled [, chosen] } }. V11: the dialog surface in chamfer M, the title as a tracked-caps label over a hairline,
-- items as flat rows (SL.Row: a frost lift under the pointer, the chosen one the 3-unit gold bar, a gold wash and goldHi text). An entry is
-- "chosen" when e[4] or e.chosen is true, or its text starts with "> " (the callers' existing marker: the prefix is not drawn). A disabled
-- entry is tertiary and never lights. Same frame, same fields (rows, entries, catcher) and the same click and close behaviour as before.
---------------------------------------------------------------------------
local menu
K.MENU_ROW = 28
function K.Menu(owner, entries, title)
  if not menu then
    menu = CreateFrame("Frame", "H3z0UISBKitMenu", UIParent)
    menu:SetFrameStrata("FULLSCREEN_DIALOG")
    K.DialogSurface(menu, { size = "M", plain = true })
    local SLm = SC.Stormlight
    menu.title = (SLm and SLm.Label) and SLm.Label(menu, "", "tertiary", 11.5) or K.Text(menu, "semi", 11.5, "tx3"); menu.title:SetPoint("TOPLEFT", 14, -12)
    menu.rule = K.Tex(menu, nil, "BORDER", K.p.steel); menu.rule:SetHeight(1); K.DesignAlpha(menu.rule, 0.14)
    menu.rule:SetPoint("TOPLEFT", 14, -31); menu.rule:SetPoint("TOPRIGHT", -14, -31)
    menu.rows = {}
    menu:EnableMouse(true)
    menu:SetFrameLevel(60)
    -- A click anywhere else (the button that opened it included) closes it.
    menu.catcher = CreateFrame("Button", nil, UIParent)
    menu.catcher:SetAllPoints(UIParent)
    menu.catcher:SetFrameStrata("FULLSCREEN_DIALOG")
    menu.catcher:SetFrameLevel(50)
    menu.catcher:RegisterForClicks("AnyUp")
    menu.catcher:SetScript("OnClick", function() menu:Hide(); menu.catcher:Hide() end)
    menu.catcher:Hide()
    menu:SetScript("OnShow", function() menu.catcher:Show() end)
    menu:SetScript("OnHide", function() menu.catcher:Hide() end)
    menu:Hide()
    if UISpecialFrames then table.insert(UISpecialFrames, "H3z0UISBKitMenu") end
  end
  local y = title and -38 or -8
  if menu.title.SetLabel then menu.title:SetLabel(title or "") else menu.title:SetText(title or "") end
  menu.title:SetShown(title and true or false); menu.rule:SetShown(title and true or false)
  local w = 180
  local RH = K.MENU_ROW
  local SLm = SC.Stormlight
  for i, e in ipairs(entries) do
    local r = menu.rows[i]
    if not r then
      r = CreateFrame("Button", nil, menu)
      r:SetHeight(RH)
      if SLm and SLm.Row then SLm.Row(menu, { button = r, sep = 0 }) end
      -- (the M9 lit-plate fields, kept for anything that reads them: hl is the row's lift, hlBar its gold mark; hlRim is never drawn)
      r.hl = r.bg or K.Tex(r, nil, "BACKGROUND", K.p.frost, -3); r.hlBar = r.mark or K.Tex(r, nil, "ARTWORK", K.p.gold)
      r.hlRim = K.Tex(r, nil, "BORDER", K.p.frost); r.hlRim:Hide()
      r.text = K.Text(r, "text", 13.5, "tx"); r.text:SetPoint("LEFT", 14, 0); r.text:SetPoint("RIGHT", r, "RIGHT", -28, 0)
      if r.text.SetWordWrap then r.text:SetWordWrap(false) end
      r.check = K.Tex(r, "I_check", "ARTWORK", K.p.goldHi); r.check:SetSize(12, 12); r.check:SetPoint("RIGHT", -10, 0); r.check:Hide()
      r:HookScript("OnEnter", function(self) if self.disabledRow then self.hover = false; if self.PaintRow then self:PaintRow() end end end)
      menu.rows[i] = r
    end
    local text, chosen = tostring(e[1] or ""), (e[4] == true or e.chosen == true)
    if text:sub(1, 2) == "> " then text, chosen = text:sub(3), true end
    r.text:SetText(text)
    r.disabledRow = e[3] and true or false
    r.chosen = chosen
    local c = e[3] and K.c.tx3 or (chosen and K.p.goldHi or K.c.tx)
    r.text:SetTextColor(c[1], c[2], c[3])
    r.check:SetShown(chosen and not e[3])
    r.hover = false
    if r.SetSelected then r:SetSelected(chosen and not e[3]) end
    r:SetScript("OnClick", function() menu:Hide(); if not e[3] and e[2] then e[2]() end end)
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", 4, y); r:SetPoint("TOPRIGHT", -4, y)
    r:Show()
    w = math.max(w, math.ceil((tonumber(r.text:GetStringWidth()) or 100) * 1.04) + 14 + 36 + 8)
    y = y - RH
  end
  for i = #entries + 1, #menu.rows do menu.rows[i]:Hide() end
  if title then w = math.max(w, math.ceil((tonumber(menu.title:GetStringWidth()) or 100) * 1.07) + 30) end
  w = math.min(w, 420)
  menu:SetSize(w, -y + 8)
  menu:ClearAllPoints()
  -- Open away from the screen edge: leftwards for an owner on the right
  -- half (the minimap launcher), rightwards otherwise.
  local ox = owner.GetCenter and tonumber((owner:GetCenter()))
  local sw = tonumber(UIParent:GetWidth())
  if ox and sw and ox > sw / 2 then menu:SetPoint("TOPRIGHT", owner, "BOTTOMLEFT", 8, 4)
  else menu:SetPoint("TOPLEFT", owner, "BOTTOMRIGHT", -8, 4) end
  menu:Show()
  menu.catcher:Show()
  menu.entries = entries
  return menu
end
function K.CloseMenu() if menu then menu:Hide(); if menu.catcher then menu.catcher:Hide() end end end

---------------------------------------------------------------------------
-- V3 identity (docs/design/V3_VISUAL_SYSTEM.md): the storm-and-brass layer
-- for main windows. Storm blue marks where you are and what to press next;
-- brass is the trim, the emblem and progress. HUD elements don't use it.
---------------------------------------------------------------------------
K.c.blue = K.p.tide                       -- links, focus, information
K.c.blueHi = K.p.frost                    -- text and glyphs on a blue state
K.c.blueDeep = { 0.16, 0.30, 0.52 }       -- blue fills under white text
K.c.night = K.p.pageLo                    -- window body, bottom
K.c.nightTop = K.p.pageHi                 -- window body, top
K.c.inset = K.p.sideHi                    -- the side menu's column
K.c.card = K.p.cardLo                     -- a card on the body: bottom
K.c.cardFoot = mixc(K.p.cardLo, { 0, 0, 0 }, 0.06)   -- the very foot of a card (a deeper vertical gradient than card to cardTop alone)
K.c.cardTop = K.p.cardHi                  -- a card on the body: top
K.c.trim = K.p.gold                       -- gold trim and emblem
K.c.sel = { 1.0, 0.953, 0.80 }             -- text on a selected control (gold-white)

-- The least a window's background can fade to (the Layout slider scales the body, never this floor). Computed by tools/v9_contrast.py: at this opacity
-- the secondary text tier keeps 4.5:1 over bright sunlit terrain and pale sand, the primary tier 7:1.
K.FLOOR = 0.75

-- A main window (Stormglass): the glass body with a split light on its top edge (warm gold on the left, cool tide on the right, both ADD), a soft
-- vignette (these fade with the Layout background slider), a floor backing that keeps text readable at any slider value, and the chrome on a frame above
-- the page so content never covers it: a steel rim, an inner lit bezel, a gold rim light along the top, a gem-cut gold diagonal on the two chamfered
-- corners and a lit L bracket on the two square ones. opts as K.Panel. The floor, bezel and corner chrome belong to MAIN windows (a K.Frame called without
-- opts.trim); a small translucent panel that sets its own trim (a strip, a card, a menu) keeps the quiet rim only. opts.floor / opts.chrome = true or false
-- override either way.
-- 0.4.78 (owner 2026-11-22, the window corners "buggy"): a panel's square washes (the vignette, the storm light, the grain) were drawn into the
-- panel's cut corners, a lighter wedge at the top left and a dark square at the bottom right where the window itself is cut away. Each is now
-- cut too: one PlateCut corner mask per cut corner (the panel's own cut, 16 units), anchored to the panel. Never more than 2 masks a texture.
K.PANEL_CUT = 16
function K.CutCorners(f, textures, cut)
  if not (f and f.CreateMaskTexture) then return nil end
  cut = cut or K.PANEL_CUT
  local masks = rawget(f, "cutMasks")
  if not masks then
    masks = {}
    for _, k in ipairs({ "TL", "BR" }) do
      local ok, m = pcall(f.CreateMaskTexture, f)
      if ok and m then
        m:SetTexture(K.tex("PlateCut" .. k), "CLAMPTOWHITE", "CLAMPTOWHITE")
        local pt = k == "TL" and "TOPLEFT" or "BOTTOMRIGHT"
        m:SetPoint(pt, f, pt, 0, 0); m:SetSize(cut, cut)
        masks[#masks + 1] = m
      end
    end
    rawset(f, "cutMasks", masks)
  end
  for _, t in ipairs(textures) do
    if t and t.AddMaskTexture then for _, m in ipairs(masks) do pcall(t.AddMaskTexture, t, m) end end
  end
  return masks
end

function K.Frame(f, opts)
  opts = opts or {}
  local main = opts.trim == nil
  if opts.floor == nil then opts.floor = main end
  if opts.chrome == nil then opts.chrome = main end
  K.Panel(f, { alpha = opts.alpha or 0.98, top = K.c.nightTop, bottom = K.c.night, shadow = 0.78 })
  local floor
  if opts.floor then
    floor = K.Slice(f, "Panel", 20, "BACKGROUND", nil, -8)
    floor:SetAllPoints(); K.SetGradient(floor, K.p.pageLo, K.p.pageHi)
    floor:SetAlpha(K.FLOOR)   -- not a layout background: it never fades with the slider
  end
  -- V11 atmosphere: the storm at the top of the window (one stretched painting, never tiled, ADD in stormLo) plus a quiet grain over the field.
  -- Main windows only; a small panel (strip, card, menu) stays plain ink. Replaces the M9 split gold/tide aurora.
  local aur, aur2
  if main then
    aur = K.Tex(f, "V11_Storm", "BACKGROUND", K.p.stormLo, -6)
    aur:SetPoint("TOPLEFT", 2, -2); aur:SetPoint("TOPRIGHT", -2, -2); aur:SetHeight(260)
    if aur.SetBlendMode then aur:SetBlendMode("ADD") end
    K.DesignAlpha(aur, 0.55)
    aur2 = K.Tex(f, "V11_Grain", "BACKGROUND", { 1, 1, 1, 1 }, -5)
    aur2:SetAllPoints()
    if aur2.SetTexture then aur2:SetTexture(K.tex("V11_Grain"), "REPEAT", "REPEAT") end
    if aur2.SetHorizTile then aur2:SetHorizTile(true); aur2:SetVertTile(true) end
    K.DesignAlpha(aur2, 0.25)
    -- a texture is not clipped by its frame: never taller than the window
    if f.HookScript then f:HookScript("OnSizeChanged", function(self, w, h) if type(h) == "number" then aur:SetHeight(math.max(8, math.min(260, h * 0.55))) end end) end
  end
  local vig = K.Slice(f, "V9_Vig", 26, "BACKGROUND", { 0, 0, 0, 1 }, -5)
  vig:SetAllPoints(); K.DesignAlpha(vig, 0.85)
  local trim = CreateFrame("Frame", nil, f)
  trim:SetAllPoints()
  trim:SetFrameLevel((f:GetFrameLevel() or 1) + 40)
  trim:EnableMouse(false)
  f.kit.edge:SetAlpha(0)   -- the rim is drawn on the trim frame, above the page
  trim.outer = K.Slice(trim, "V9_PanelRim", 20, "OVERLAY", { 0, 0, 0, 0.9 }, 1)
  trim.outer:SetPoint("TOPLEFT", -1, 1); trim.outer:SetPoint("BOTTOMRIGHT", 1, -1)
  -- V11: one quiet 1px slate rim (ART_DIRECTION section 5), not a lit steel frame
  trim.tex = K.Slice(trim, "V9_PanelRim", 20, "OVERLAY", { K.p.steel[1], K.p.steel[2], K.p.steel[3], opts.trim or 0.40 })
  trim.tex:SetAllPoints()
  -- the bezel: a second, dimmer lit line just inside the rim, so the edge reads as a machined frame and not one hairline
  if opts.chrome then
    trim.inner = K.Slice(trim, "V9_PanelRim", 20, "OVERLAY", { K.p.steel[1], K.p.steel[2], K.p.steel[3], opts.bezel or 0.04 }, 0)
    trim.inner:SetPoint("TOPLEFT", 3, -3); trim.inner:SetPoint("BOTTOMRIGHT", -3, 3)
    -- V11 horizon: one stormlight seam along the top edge, fading out at both ends (ADD). Replaces the M9 gold/frost split rim light and the
    -- gold gem-cut corners (ornament the owner rejected as "glow as quality"). Field names kept for anything that reads them.
    trim.lightL = K.Tex(trim, "V11_Horizon", "OVERLAY", K.p.tide, 2)
    trim.lightL:SetHeight(4); trim.lightL:SetPoint("TOPLEFT", 16, 1); trim.lightL:SetPoint("TOPRIGHT", -16, 1)
    if trim.lightL.SetBlendMode then trim.lightL:SetBlendMode("ADD") end
    trim.lightL:SetAlpha(0.85)
  end
  f.kit.trim, f.kit.aurora, f.kit.aurora2, f.kit.vig, f.kit.floor = trim, aur, aur2, vig, floor
  K.CutCorners(f, { vig, aur, aur2 })
  -- 0.4.15 Blackout over everything: the window's border (area "windows"; nothing is drawn while it is off)
  if SC.Blackout and SC.Blackout.Ink then SC.Blackout:Ink(f, "window") end
  return f
end

-- The H3z0 UI logo (wide, 2:1, its own colours), cropped to the drawn part. h = height; the width follows.
K.LOGO = "Interface\\AddOns\\H3z0UI\\assets\\h3z0ui_logo_bg.png"
function K.Logo(parent, h, layer, sub)
  local t = parent:CreateTexture(nil, layer or "ARTWORK", nil, sub)
  t:SetTexture(K.LOGO)
  if t.SetTexCoord then t:SetTexCoord(16 / 1024, 1008 / 1024, 48 / 512, 464 / 512) end
  h = h or 14
  t:SetSize(math.floor(h * 992 / 416 + 0.5), h)
  return t
end

-- The emblem: the H3z0 UI logo with a soft light behind it.
function K.Emblem(parent, size)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(size, size)
  f.glow = K.Tex(f, "EmblemGlow", "BACKGROUND", { K.c.blue[1], K.c.blue[2], K.c.blue[3], 0.32 })
  f.glow:SetPoint("TOPLEFT", -size * 0.45, size * 0.45); f.glow:SetPoint("BOTTOMRIGHT", size * 0.45, -size * 0.45)
  if f.glow.SetBlendMode then f.glow:SetBlendMode("ADD") end
  -- V11: the Stormcall mark (Blender-built, flat): V11_MarkSmall at 20-28 units (minimap, window head; heavier strokes that hold at that size),
  -- V11_Mark64 above that. Same API and fields as before.
  f.mark = K.Logo(f, math.floor((size or 24) * 0.5 + 0.5))
  f.mark:SetPoint("CENTER")
  return f
end

-- A page's navigation glyph (Media/Textures/N_<id>), tinted.
function K.Glyph(parent, id, size, color, layer)
  local t = K.Tex(parent, "N_" .. id, layer or "ARTWORK", color or K.c.tx2)
  t:SetSize(size, size)
  return t
end

-- Card depth (shared by K.Card, the Flow group plates and the raised UI.Panel tiles): a top-lit sheen across the head, a one-pixel inner highlight under
-- the rim, and a shadow gathering at the foot, so a card steps clearly out of the page. Returns { sheen, hi, foot }. o = { sheen = 34, foot = 18,
-- sheenA = .07, hiA = .16, footA = .36 } (heights in units; all optional).
function K.CardDepth(f, o)
  o = o or {}
  local d = {}
  local L = o.lift or 0   -- raises the three layers above a surface that draws at a higher sublevel (plates +3, raised tiles -2)
  d.sheen = K.Tex(f, "V9_Gloss", "BACKGROUND", { 1, 1, 1, 1 }, -4 + L)
  d.sheen:SetPoint("TOPLEFT", 3, -2); d.sheen:SetPoint("TOPRIGHT", -3, -2); d.sheen:SetHeight(o.sheen or 48); K.DesignAlpha(d.sheen, o.sheenA or 0.21)
  d.foot = K.Tex(f, "V9_WashUp", "BORDER", { 0, 0, 0, 1 }, -3 + L)
  d.foot:SetPoint("BOTTOMLEFT", 3, 2); d.foot:SetPoint("BOTTOMRIGHT", -3, 2); d.foot:SetHeight(o.foot or 22); K.DesignAlpha(d.foot, o.footA or 0.40)
  d.hi = K.Tex(f, nil, "BORDER", { 1, 1, 1, 1 }, -2 + L)
  d.hi:SetHeight(1); d.hi:SetPoint("TOPLEFT", 9, -2); d.hi:SetPoint("TOPRIGHT", -9, -2); K.DesignAlpha(d.hi, o.hiA or 0.34)
  -- A texture is not clipped by its frame: never taller than the card.
  if f.HookScript then
    f:HookScript("OnSizeChanged", function(self, w, h)
      if type(h) == "number" then d.sheen:SetHeight(math.max(4, math.min(o.sheen or 48, h * 0.45))); d.foot:SetHeight(math.max(4, math.min(o.foot or 22, h * 0.35))) end
    end)
  end
  return d
end

-- A coloured edge for a card (the left side): a 2.5-unit lit bar and a faint wash running in from it. colour = { r, g, b }. Returns { bar, glow }.
function K.CardEdge(f, colour, alpha)
  local e = {}
  e.bar = K.Tex(f, nil, "ARTWORK", K.Mix(colour, { 1, 1, 1 }, 0.12), 0)
  e.bar:SetWidth(2.5); e.bar:SetPoint("TOPLEFT", 0, -9); e.bar:SetPoint("BOTTOMLEFT", 0, 9)
  e.glow = K.Tex(f, "V9_WashH", "BACKGROUND", colour, -3)
  e.glow:SetWidth(90); e.glow:SetPoint("TOPLEFT", 2, -3); e.glow:SetPoint("BOTTOMLEFT", 2, 3)
  if e.glow.SetBlendMode then e.glow:SetBlendMode("ADD") end
  K.DesignAlpha(e.glow, alpha or 0.16)
  return e
end

-- A section marker: a short lit gold bar (with a soft glow) that sits at a heading's left edge. Returns the bar. K.SectionMark(parent, x, y, height [, colour]).
function K.SectionMark(parent, x, y, h, colour)
  local c = colour or K.p.gold
  local m = K.Tex(parent, nil, "ARTWORK", K.Mix(c, { 1, 1, 1 }, 0.15), 3)
  m:SetSize(3, h or 14); m:SetPoint("TOPLEFT", parent, "TOPLEFT", x or 0, y or 0)
  m.glow = K.Tex(parent, "Shadow", "ARTWORK", c, 2)
  m.glow:SetPoint("TOPLEFT", m, "TOPLEFT", -5, 4); m.glow:SetPoint("BOTTOMRIGHT", m, "BOTTOMRIGHT", 5, -4)
  if m.glow.SetBlendMode then m.glow:SetBlendMode("ADD") end
  m.glow:SetAlpha(0.35)
  return m
end

-- Corner detail for a card-like frame: two crisp 1.5-unit gold lines per corner at the top-right and bottom-left (a solid L survives UI scale 0.64, where a
-- baked 16-unit texture washes out). o = { size = 14, colour = K.p.goldHi, alpha = 0.62 }. Returns { tr = { h, v }, bl = { h, v } }; K.Recolour(line, c) tints them.
function K.CardCorners(f, o)
  o = o or {}
  local len, th = o.size or 14, 1.5
  local function bracket(point)
    local h = K.Tex(f, nil, "OVERLAY", o.colour or K.p.goldHi, 2)
    h:SetSize(len, th); h:SetPoint(point, f, point, 0, 0)
    local v = K.Tex(f, nil, "OVERLAY", o.colour or K.p.goldHi, 2)
    v:SetSize(th, len); v:SetPoint(point, f, point, 0, 0)
    for _, t in ipairs({ h, v }) do
      if t.SetBlendMode then t:SetBlendMode("ADD") end
      K.DesignAlpha(t, o.alpha or 0.62)
    end
    return { h, v }
  end
  return { tr = bracket("TOPRIGHT"), bl = bracket("BOTTOMLEFT") }
end

-- A card on the page (Stormglass): clearly lighter than the page, a baked top light, an inner shadow, a lit steel rim, a soft drop shadow with a foot, and
-- the card depth (sheen, inner highlight, foot shadow). Optional: a coloured top light across its head (opts.lit = true for gold, or opts.accent = a
-- colour), a coloured left edge (opts.edge = colour). card:SetHover(on) lights the rim in gold.
function K.Card(parent, opts)
  opts = opts or {}
  local f = CreateFrame(opts.button and "Button" or "Frame", nil, parent)
  f.shadow = K.Slice(f, "Shadow", 32, "BACKGROUND", { 0, 0, 0, 1 }, -8); K.DesignAlpha(f.shadow, 0.55)
  f.shadow:SetPoint("TOPLEFT", -9, 5); f.shadow:SetPoint("BOTTOMRIGHT", 9, -13)
  f.bg = K.Slice(f, "V9_Card", 12, "BACKGROUND", nil, -6); f.bg:SetAllPoints()
  local lo, hi = K.c.cardFoot, opts.hi or K.c.cardTop
  if f.bg.SetGradient and CreateColor then
    f.bg:SetGradient("VERTICAL", CreateColor(lo[1], lo[2], lo[3], 1), CreateColor(hi[1], hi[2], hi[3], 1))
  else f.bg:SetVertexColor(lo[1], lo[2], lo[3], 1) end
  f.bg:SetAlpha(0.97)
  f.bgLo, f.bgHi = lo, hi
  f.shade = K.Slice(f, "V9_CardIn", 12, "BORDER", { 0, 0, 0, 1 }, -5); f.shade:SetAllPoints(); K.DesignAlpha(f.shade, 0.5)
  f.edge = K.Slice(f, "V9_CardRim", 12, "BORDER", { K.p.steel[1], K.p.steel[2], K.p.steel[3], 0.44 }, -4); f.edge:SetAllPoints()
  f.depth = K.CardDepth(f, opts.depth)
  -- Corner detail: a short lit L bracket on the top-right and bottom-left corners (ADD; the window's pair), so a card's corners read as cut metal.
  if opts.corners ~= false then
    local c = K.CardCorners(f, { size = opts.cornerSize, colour = opts.cornerColour, alpha = opts.cornerA })
    f.cornerTR, f.cornerBL = c.tr, c.bl
  end
  -- card:SetAccent(colour [, strength]): a coloured top light across the head (nil removes it). Also what opts.accent / opts.lit do at build.
  function f:SetAccent(col, a)
    self.accentColour = col
    local lo, hi = self.bgLo, self.bgHi
    if not col then
      if rawget(self, "haze") then self.haze:Hide(); self.top:Hide() end
      K.SetGradient(self.bg, lo, hi)
      return self
    end
    -- the card body itself warms toward the accent at its head (a clean tint, not only an additive haze)
    K.SetGradient(self.bg, lo, K.Mix(hi, col, 0.20))
    if not rawget(self, "haze") then
      self.haze = K.Tex(self, "V9_Aurora", "BACKGROUND", col, -5)
      self.haze:SetPoint("TOPLEFT", 4, -1); self.haze:SetPoint("TOPRIGHT", -4, -1); self.haze:SetHeight(54)
      if self.haze.SetBlendMode then self.haze:SetBlendMode("ADD") end
      self.top = K.Tex(self, nil, "ARTWORK", col, -2)
      self.top:SetHeight(1.5); self.top:SetPoint("TOPLEFT", 9, -1); self.top:SetPoint("TOPRIGHT", -9, -1)
      -- Never taller than the card: a glow is a texture, and a texture is not clipped by its frame.
      if self.HookScript then self:HookScript("OnSizeChanged", function(card, w, h) if type(h) == "number" then card.haze:SetHeight(math.max(8, math.min(54, h))) end end) end
    end
    self.haze:SetVertexColor(col[1], col[2], col[3], 1)
    K.DesignAlpha(self.haze, a or opts.accentA or 0.20)
    local tc = mixc(col, { 1, 1, 1 }, 0.25)
    self.top:SetVertexColor(tc[1], tc[2], tc[3], 1); self.top:SetAlpha(0.85)
    self.haze:Show(); self.top:Show()
    if rawget(self, "cornerTR") then
      for _, pair in ipairs({ self.cornerTR, self.cornerBL }) do for _, c in ipairs(pair) do K.Recolour(c, tc) end end
    end
    return self
  end
  local accent = opts.accent or (opts.lit and K.p.gold) or nil
  if accent then f:SetAccent(accent) end
  if opts.edge then f.accentEdge = K.CardEdge(f, opts.edge, opts.edgeA) end
  function f:SetHover(on)
    local c = on and { K.p.gold[1], K.p.gold[2], K.p.gold[3], 0.66 } or { K.p.steel[1], K.p.steel[2], K.p.steel[3], 0.44 }
    self.edge:SetVertexColor(c[1], c[2], c[3], c[4])
    self.bg:SetAlpha(on and 1 or 0.97)
    if self.depth then self.depth.hi:SetAlpha(on and 0.26 or 0.16) end
  end
  if SC.Blackout and SC.Blackout.Ink then SC.Blackout:Ink(f, "card") end   -- 0.4.15 Blackout over everything
  return f
end

-- The window's main action (Stormglass): the lit gold primary button. A gold gradient with a gloss, a lit rim and a soft glow; hover brightens and
-- glows, a pressed button settles darker with its label one unit lower, a disabled one dims. Same signature as before: K.Action(parent, label, onClick).
function K.Action(parent, label, onClick)
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(32)
  K.GlassButton(b, "primary", 14, 32)
  function b:SetLabel(t)
    self.text:SetText(t)
    self:SetWidth(math.max(96, (tonumber(self.text:GetStringWidth()) or 60) + 36))
  end
  b:SetLabel(label)
  if onClick then b:SetScript("OnClick", onClick) end
  return b
end

-- The small Stormcall button used on other people's windows (the auction house): a graphite glass button with a gold rim, brighter on hover.
-- mark = the Stormcall emblem at its left, for the first one.
function K.BrandButton(parent, label, onClick, mark)
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(24)
  b.bg = K.Slice(b, "V9_Plate", 10, "BACKGROUND", nil, -4); b.bg:SetAllPoints()
  K.SetGradient(b.bg, K.p.btnLo, K.p.btnHi)
  b.edge = K.Slice(b, "V9_PlateRim", 10, "BORDER", { K.p.gold[1], K.p.gold[2], K.p.gold[3], 0.60 }); b.edge:SetAllPoints()
  b.glow = K.Tex(b, "V9_Gloss", "ARTWORK", { 1, 1, 1, 1 }, -2); b.glow:SetPoint("TOPLEFT", 3, -1.5); b.glow:SetPoint("TOPRIGHT", -3, -1.5); b.glow:SetHeight(11); b.glow:SetAlpha(0.2)
  local lead = 12
  if mark then
    b.mark = K.Logo(b, 9); b.mark:SetPoint("LEFT", 9, 0)
    lead = 9 + (tonumber(b.mark:GetWidth()) or 21) + 6
  end
  b.text = K.Text(b, "semi", 12.5, "tx", "LEFT"); b.text:SetPoint("LEFT", lead, 0)
  local function paint(hover)
    local c = hover and K.p.goldHi or K.p.gold
    b.edge:SetVertexColor(c[1], c[2], c[3], hover and 0.95 or 0.60)
    if hover then K.SetGradient(b.bg, K.Mix(K.p.btnLo, K.p.gold, 0.18), K.Mix(K.p.btnHi, K.p.gold, 0.14)) else K.SetGradient(b.bg, K.p.btnLo, K.p.btnHi) end
  end
  b.paintHover = paint
  b:SetScript("OnEnter", function() paint(true) end)
  b:SetScript("OnLeave", function() paint(false) end)
  -- pressed: a darker plate and the label one unit lower; disabled: dimmed
  if b.HookScript then
    b:HookScript("OnMouseDown", function()
      K.SetGradient(b.bg, K.Mix(K.p.btnLo, { 0, 0, 0 }, 0.3), K.Mix(K.p.btnHi, { 0, 0, 0 }, 0.3)); b.glow:SetAlpha(0.08)
      b.text:ClearAllPoints(); b.text:SetPoint("LEFT", lead, -1)
    end)
    b:HookScript("OnMouseUp", function(self)
      b.glow:SetAlpha(0.2); b.text:ClearAllPoints(); b.text:SetPoint("LEFT", lead, 0)
      paint(self.IsMouseOver ~= nil and self:IsMouseOver() and true or false)
    end)
  end
  local setEnabled = b.SetEnabled
  function b:SetEnabled(on) if setEnabled then setEnabled(self, on) end self:SetAlpha(on == false and 0.42 or 1) end
  function b:SetLabel(t)
    self.text:SetText(t)
    self:SetWidth(lead + (tonumber(self.text:GetStringWidth()) or 50) + 14)
  end
  b:SetLabel(label)
  b:SetScript("OnClick", onClick)
  return b
end

-- A thin rule that fades out to the right (brass by default).
function K.FadeRule(parent, color, alpha)
  local c = color or K.c.trim
  local t = K.Tex(parent, nil, "BORDER")
  t:SetHeight(1)
  if t.SetGradient and CreateColor then
    t:SetGradient("HORIZONTAL", CreateColor(c[1], c[2], c[3], alpha or 0.32), CreateColor(c[1], c[2], c[3], 0))
  else t:SetVertexColor(c[1], c[2], c[3], (alpha or 0.32) / 2) end
  return t
end

-- A tag: a small pill in a meaning colour (a K.c token name or a colour), for states such as "In progress" or "Duo: challenging". tag:Set(text, c).
-- size: nil (20 units) | "small" (18) | "mini" (16, for dense rows and tile corners). opts (additive): { caps = true } draws tracked capitals (the
-- section-label face, text upper-cased by the tag) when CharStyle is loaded, else plain semibold capitals; { dot = true } adds a lit dot before the text.
local TAG = { [false] = { 20, 12, 18 }, small = { 18, 11.5, 18 }, mini = { 16, 11.5, 14 } }
function K.Tag(parent, size, opts)
  opts = opts or {}
  local d = TAG[size or false] or TAG[false]
  local f = CreateFrame("Frame", nil, parent)
  f:SetHeight(d[1])
  -- V11: a status tag is chamfer S (no pill), a dark wash of its meaning colour and a quiet rim of it
  f.bg = K.Slice(f, "V9_Plate", 6, "BACKGROUND"); f.bg:SetAllPoints()
  f.rim = K.Slice(f, "V9_PlateRim", 6, "BORDER", { 1, 1, 1, 0.0 }); f.rim:SetAllPoints()
  local CS = SC.CharStyle
  if opts.caps and CS and CS.Text then f.text = CS.Text(f, "caps", d[2] - (size == "mini" and 0 or 0.5), "tx", "CENTER")
  else f.text = K.Text(f, "semi", d[2], "tx", "CENTER") end
  f.text:SetShadowOffset(0, 0)
  f.caps = opts.caps and true or false
  if opts.dot then
    f.dot = K.Tex(f, "V9_Dot", "ARTWORK", { 1, 1, 1, 1 }, 1); f.dot:SetSize(6, 6)
    f.dot:SetPoint("LEFT", f, "LEFT", 6, 0)
    f.text:SetPoint("CENTER", f, "CENTER", 4, 0)
  else f.text:SetPoint("CENTER", 0, 0) end
  function f:Set(text, c)
    if not text or text == "" then self:Hide() return self end
    c = K.Color(c, K.c.tx2)
    self.text:SetText(self.caps and string.upper(tostring(text)) or text)
    local lc = mixc(c, { 1, 1, 1 }, 0.25)
    self.text:SetTextColor(lc[1], lc[2], lc[3])
    if rawget(self, "dot") then self.dot:SetVertexColor(lc[1], lc[2], lc[3], 1) end
    self.bg:SetVertexColor(c[1] * 0.16 + 0.02, c[2] * 0.16 + 0.025, c[3] * 0.16 + 0.03, 0.96)
    self.rim:SetVertexColor(c[1], c[2], c[3], 0.45)
    self:SetWidth(math.floor((tonumber(self.text:GetStringWidth()) or 40) + d[3] + (rawget(self, "dot") and 8 or 0) + 0.5))
    self:Show()
    return self
  end
  return f
end

-- An empty state: a lit icon container on a soft glow, a title and one hint line ("Nothing to sell yet" / "Open a bag to see it here"). Never a bare
-- grey sentence. opts = { icon = texture path or K.tex("N_bags") (white art), title, hint, colour = a page colour, width = 280, size = 48 }.
-- e:Set(title, hint [, icon [, colour]]); e:Layout(width) -> height (re-wraps the hint; the Flow node F.Empty calls it from Fit).
function K.Empty(parent, opts)
  opts = opts or {}
  local D = SC.Design
  local f = CreateFrame("Frame", nil, parent)
  f.iconSize = opts.size or 48
  local col = opts.colour or K.p.steel
  f.glow = K.Tex(f, "V9_Aurora", "BACKGROUND", col, -4)
  if f.glow.SetBlendMode then f.glow:SetBlendMode("ADD") end
  K.DesignAlpha(f.glow, 0.22)
  f.badge = K.Container(f, f.iconSize, col, opts.icon)
  f.title = K.Text(f, "semi", 15, "tx", "CENTER")
  f.hint = K.Text(f, "text", 12.5, "tx3", "CENTER"); f.hint:SetWordWrap(true)
  f.hintText = ""
  function f:Layout(width)
    width = math.max(40, tonumber(width) or self.laidW or 280)
    self.laidW = width
    self:SetWidth(width)
    local pad = 10
    self.badge:ClearAllPoints(); self.badge:SetPoint("TOP", self, "TOP", 0, -pad)
    self.glow:ClearAllPoints(); self.glow:SetPoint("TOPLEFT", self, "TOPLEFT", 0, 0); self.glow:SetPoint("TOPRIGHT", self, "TOPRIGHT", 0, 0)
    self.title:ClearAllPoints(); self.title:SetPoint("TOP", self.badge, "BOTTOM", 0, -12); self.title:SetWidth(width)
    local th = 20
    local y = pad + self.iconSize + 12 + th
    local hh = 0
    if self.hintText ~= "" then
      local _, h = D.Measure(self.hintText, "text", 12.5, width)
      self.hint:ClearAllPoints(); self.hint:SetPoint("TOP", self.title, "BOTTOM", 0, -5); self.hint:SetWidth(width)
      self.hint:SetHeight(h); self.hint:Show()
      hh = math.max(16, h)
      y = y + 5 + hh
    else self.hint:Hide() end
    y = y + pad
    self.glow:SetHeight(math.min(y, self.iconSize + 50))
    self:SetSize(width, y)
    return y
  end
  function f:Set(title, hint, icon, colour)
    self.title:SetText(title or "")
    self.hintText = hint or ""
    self.hint:SetText(self.hintText)
    if icon then self.badge.glyph:SetTexture(icon) end
    if colour then self.badge:SetColor(colour); self.glow:SetVertexColor(colour[1], colour[2], colour[3], 1) end
    return self:Layout(self.laidW)
  end
  f.laidW = opts.width or 280
  f:Set(opts.title, opts.hint, nil, nil)
  return f
end

-- An item tile (Codex): the item's icon in a rounded, bevelled tile.
--   known quality: a rim and a soft glow from below in the quality colour;
--   unknown quality (Forever's client has none for most Classic loot): an
--   etched steel frame, so the tile still looks finished without colour.
-- tile:SetItem(icon, quality or nil), :SetSelected(on), :SetHover(on).
function K.ItemTile(parent, size, button)
  local f = CreateFrame(button and "Button" or "Frame", nil, parent)
  f:SetSize(size, size)
  f.shadow = K.Tex(f, "PlateGlow", "BACKGROUND", { 0, 0, 0, 0.6 }, -8)
  f.shadow:SetPoint("TOPLEFT", -5, 4); f.shadow:SetPoint("BOTTOMRIGHT", 5, -7)
  f.mask = f.CreateMaskTexture and f:CreateMaskTexture() or nil
  if f.mask then f.mask:SetTexture(K.tex("TileMask"), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE"); f.mask:SetAllPoints() end
  local function masked(t) if f.mask and t.AddMaskTexture then t:AddMaskTexture(f.mask) end return t end
  f.bg = masked(K.Tex(f, nil, "BACKGROUND", K.c.field)); f.bg:SetAllPoints()
  f.icon = masked(f:CreateTexture(nil, "ARTWORK")); f.icon:SetAllPoints()
  if f.icon.SetTexCoord then f.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92) end
  f.glow = masked(K.Tex(f, nil, "ARTWORK", nil, 1)); f.glow:SetPoint("BOTTOMLEFT"); f.glow:SetPoint("BOTTOMRIGHT"); f.glow:SetHeight(math.floor(size * 0.55))
  -- The bevel: a soft light across the top edge.
  f.light = masked(K.Tex(f, nil, "ARTWORK", nil, 2)); f.light:SetPoint("TOPLEFT"); f.light:SetPoint("TOPRIGHT"); f.light:SetHeight(math.floor(size * 0.4))
  if f.light.SetGradient and CreateColor then f.light:SetGradient("VERTICAL", CreateColor(1, 1, 1, 0), CreateColor(1, 1, 1, 0.14)) else f.light:SetVertexColor(1, 1, 1, 0.06) end
  f.edge = K.Tex(f, "TileEdge", "OVERLAY", nil, 1); f.edge:SetAllPoints()
  f.rim = K.Tex(f, "TileRim", "OVERLAY", nil, 2); f.rim:SetAllPoints(); f.rim:Hide()
  f.ring = K.Tex(f, "Ring", "OVERLAY", { 0.890, 0.784, 0.561, 1 }, 3)
  f.ring:SetPoint("TOPLEFT", -4, 4); f.ring:SetPoint("BOTTOMRIGHT", 4, -4); f.ring:Hide()
  function f:SetItem(icon, quality)
    self.icon:SetTexture(icon or 134400)
    self.quality = quality
    local qc = quality and K.qText[quality]
    if qc and quality >= 2 then
      self.rim:SetVertexColor(qc[1], qc[2], qc[3], 0.95); self.rim:Show()
      self.edge:SetVertexColor(qc[1], qc[2], qc[3], 0.5)
      -- Stormglass: the rarity wash rises from the foot (a baked-alpha texture tinted in the quality colour, never alpha inside a gradient)
      self.glow:SetTexture(K.tex("V9_WashUp")); self.glow:SetVertexColor(qc[1], qc[2], qc[3], 1); self.glow:SetAlpha(0.42)
      self.glow:Show()
    else
      -- Common, poor or unknown: the etched steel frame.
      self.rim:Hide(); self.glow:Hide()
      local a = quality == nil and 0.62 or 0.4
      self.edge:SetVertexColor(0.70, 0.75, 0.81, a)
    end
  end
  function f:SetSelected(on) self.ring:SetShown(on and true or false) end
  function f:SetHover(on)
    self.light:SetAlpha(on and 1.6 or 1)
    self.shadow:SetVertexColor(0, 0, 0, on and 0.8 or 0.6)
  end
  return f
end

---------------------------------------------------------------------------
-- V4 Wayfinder pieces (Journey, Ledger)
---------------------------------------------------------------------------
-- A class crest: a lit disc in the class colour, ringed, with the game's
-- class icon inside when the client has it (the disc alone otherwise).
-- crest:SetClass(classToken or nil). Without a class: a quiet steel disc.
function K.Crest(parent, size)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(size, size)
  f.glow = K.Tex(f, "PlateGlow", "BACKGROUND", { 1, 1, 1, 0 }, -2)
  f.glow:SetPoint("TOPLEFT", -size * 0.3, size * 0.3); f.glow:SetPoint("BOTTOMRIGHT", size * 0.3, -size * 0.3)
  if f.glow.SetBlendMode then f.glow:SetBlendMode("ADD") end
  f.disc = K.Tex(f, "Crest", "ARTWORK"); f.disc:SetAllPoints()
  f.mask = f.CreateMaskTexture and f:CreateMaskTexture() or nil
  if f.mask then f.mask:SetTexture(K.tex("Disc"), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE"); f.mask:SetPoint("TOPLEFT", 3, -3); f.mask:SetPoint("BOTTOMRIGHT", -3, 3) end
  f.icon = f:CreateTexture(nil, "ARTWORK", nil, 1); f.icon:SetPoint("TOPLEFT", 3, -3); f.icon:SetPoint("BOTTOMRIGHT", -3, 3)
  if f.mask and f.icon.AddMaskTexture then f.icon:AddMaskTexture(f.mask) end
  f.ring = K.Tex(f, "DiscRing", "OVERLAY"); f.ring:SetPoint("TOPLEFT", -1.5, 1.5); f.ring:SetPoint("BOTTOMRIGHT", 1.5, -1.5)
  function f:SetClass(class)
    local r, g, b = 0.55, 0.60, 0.66
    if class then r, g, b = SC.U.ClassColor(class) end
    self.disc:SetVertexColor(r, g, b, class and 1 or 0.5)
    self.ring:SetVertexColor(r, g, b, 1)
    self.glow:SetVertexColor(r, g, b, class and 0.30 or 0)
    local has = class and SC.UI.ClassIcon(self.icon, class) or false
    self.icon:SetShown(has and true or false)
  end
  return f
end

-- Segmented progress: one segment per objective count up to ten, a
-- continuous fill beyond. prog:Set(have, need, done).
function K.Progress(parent, w, h)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(w or 120, h or 5)
  f.segs = {}
  f.track = K.Slice(f, "Pill", 2, "BACKGROUND", { 1, 1, 1, 0.07 }); f.track:SetAllPoints()
  f.fill = K.Slice(f, "Pill", 2, "ARTWORK", K.c.pos); f.fill:SetPoint("TOPLEFT"); f.fill:SetPoint("BOTTOMLEFT")
  function f:Set(have, need, done)
    have, need = tonumber(have) or 0, tonumber(need) or 0
    local W, H = tonumber(self:GetWidth()) or 120, tonumber(self:GetHeight()) or 5
    -- A bright green while you work on it, gold once it is finished.
    local c = done and K.c.gold or { 0.40, 0.90, 0.56 }
    local gap0 = need > 6 and 2 or 3
    -- One bar for each thing to get (8 kills = 8 bars), as many as will fit: that
    -- reads better than a long bar that creeps along.
    local segmented = need > 1 and need <= 24 and (W - gap0 * (need - 1)) / need >= 5.5
    self.track:SetShown(not segmented); self.fill:SetShown(not segmented and need > 0 and have > 0)
    for _, s in ipairs(self.segs) do s:Hide() end
    if segmented then
      local gap = need > 6 and 2 or 3
      local sw = (W - gap * (need - 1)) / need
      for i = 1, need do
        local s = self.segs[i]
        if not s then s = K.Slice(self, "Pill", 2, "ARTWORK"); self.segs[i] = s end
        s:ClearAllPoints(); s:SetPoint("TOPLEFT", (i - 1) * (sw + gap), 0); s:SetSize(math.max(1, sw), H)
        local on = i <= have
        if on and s.SetGradient and CreateColor then
          -- a lit top edge: the fill reads as a glossy bar, not a flat block
          s:SetVertexColor(1, 1, 1, 1)
          s:SetGradient("VERTICAL", CreateColor(c[1] * 0.78, c[2] * 0.78, c[3] * 0.78, 1), CreateColor(math.min(1, c[1] * 1.12 + 0.05), math.min(1, c[2] * 1.12 + 0.05), math.min(1, c[3] * 1.12 + 0.05), 1))
        elseif s.SetGradient and CreateColor then
          -- an empty piece: a faint white (set as a flat gradient so an earlier lit one is cleared)
          s:SetVertexColor(1, 1, 1, 1)
          s:SetGradient("VERTICAL", CreateColor(1, 1, 1, 0.10), CreateColor(1, 1, 1, 0.10))
        else
          s:SetVertexColor(on and c[1] or 1, on and c[2] or 1, on and c[3] or 1, on and 1 or 0.10)
        end
        s:Show()
      end
    else
      local frac = need > 0 and math.min(1, have / need) or 0
      self.fill:SetVertexColor(c[1], c[2], c[3], 1)
      self.fill:SetWidth(math.max(0.01, W * frac))
    end
  end
  return f
end

-- The compass medallion: a dark face, the brass bezel (ticks, north notch),
-- a faint blue light, and the arrow. med:Point(relativeAngle or nil,
-- facingTarget) turns it; nil dims the arrow (no direction to give).
-- bare: the arrow alone, larger, with a soft shadow so it reads on any
-- ground (the movable on-screen arrow).
function K.Medallion(parent, size, bare)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(size, size)
  if bare then
    f.under = f:CreateTexture(nil, "ARTWORK")
    f.under:SetTexture(K.tex("Arrow")); f.under:SetSize(size * 0.92, size * 0.92); f.under:SetPoint("CENTER", 1.5, -2)
    f.under:SetVertexColor(0, 0, 0, 1); f.under:SetAlpha(0.65)
    f.arrow = f:CreateTexture(nil, "OVERLAY")
    f.arrow:SetTexture(K.tex("Arrow")); f.arrow:SetSize(size * 0.88, size * 0.88); f.arrow:SetPoint("CENTER")
    f.arrow:SetVertexColor(K.p.tide[1], K.p.tide[2], K.p.tide[3])
    function f:Point(rel, facing)
      if not rel then self.arrow:SetAlpha(0.25); self.under:SetAlpha(0.15); return end
      self.arrow:SetRotation(-rel); self.under:SetRotation(-rel)
      self.arrow:SetAlpha(1); self.under:SetAlpha(0.65)
      if facing then self.arrow:SetVertexColor(0.60, 0.88, 0.68) else self.arrow:SetVertexColor(K.p.tide[1], K.p.tide[2], K.p.tide[3]) end
    end
    return f
  end
  f.light = K.Tex(f, "EmblemGlow", "BACKGROUND", { K.c.blue[1], K.c.blue[2], K.c.blue[3], 0.30 }, -3)
  f.light:SetPoint("TOPLEFT", -size * 0.35, size * 0.35); f.light:SetPoint("BOTTOMRIGHT", size * 0.35, -size * 0.35)
  if f.light.SetBlendMode then f.light:SetBlendMode("ADD") end
  f.shadow = K.Tex(f, "PlateGlow", "BACKGROUND", { 0, 0, 0, 0.7 }, -2)
  f.shadow:SetPoint("TOPLEFT", -size * 0.12, size * 0.10); f.shadow:SetPoint("BOTTOMRIGHT", size * 0.12, -size * 0.16)
  f.face = K.Tex(f, "Crest", "BORDER", K.p.stormDeep); f.face:SetAllPoints()
  f.bezel = K.Tex(f, "Compass", "ARTWORK", { K.p.gold[1], K.p.gold[2], K.p.gold[3], 0.95 }); f.bezel:SetAllPoints()
  f.arrow = f:CreateTexture(nil, "OVERLAY")
  f.arrow:SetTexture(K.tex("Arrow")); f.arrow:SetSize(size * 0.46, size * 0.46); f.arrow:SetPoint("CENTER")
  f.arrow:SetVertexColor(K.p.tide[1], K.p.tide[2], K.p.tide[3])
  f.arrowGlow = K.Tex(f, "EmblemGlow", "ARTWORK", { 1, 0.9, 0.7, 1 }, 1); f.arrowGlow:SetAlpha(0.20); f.arrowGlow:SetSize(size * 0.62, size * 0.62); f.arrowGlow:SetPoint("CENTER")
  if f.arrowGlow.SetBlendMode then f.arrowGlow:SetBlendMode("ADD") end
  function f:Point(rel, facing)
    if not rel then self.arrow:SetAlpha(0.25); self.arrowGlow:SetAlpha(0); return end
    self.arrow:SetRotation(-rel); self.arrow:SetAlpha(1); self.arrowGlow:SetAlpha(0.20)
    if facing then
      self.arrow:SetVertexColor(0.60, 0.88, 0.68); self.bezel:SetVertexColor(0.60, 0.88, 0.68, 0.95)
    else
      self.arrow:SetVertexColor(K.p.tide[1], K.p.tide[2], K.p.tide[3]); self.bezel:SetVertexColor(0.890, 0.784, 0.561, 0.95)
    end
  end
  return f
end

-- A quest mark: the gold "!" (a quest to take) or "?" (ready to hand in)
-- on a lit disc, the game's own quest symbols in Stormcall's finish.
-- mark:Set("!"|"?", dim).
function K.QuestMark(parent, size)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(size, size)
  f.shadow = K.Tex(f, "PlateGlow", "BACKGROUND", { 0, 0, 0, 0.65 }, -2); f.shadow:SetPoint("TOPLEFT", -4, 3); f.shadow:SetPoint("BOTTOMRIGHT", 4, -5)
  f.disc = K.Tex(f, "Crest", "ARTWORK", { 0.95, 0.75, 0.30, 1 }); f.disc:SetAllPoints()
  f.ring = K.Tex(f, "DiscRing", "OVERLAY", { 0.16, 0.10, 0.02, 0.85 }); f.ring:SetAllPoints()
  f.glyph = K.Text(f, "bold", size * 0.62, { 0.16, 0.10, 0.02 }, "CENTER"); f.glyph:SetPoint("CENTER", 0, 0.5)
  f.glyph:SetShadowOffset(0, 0)
  function f:Set(g, dim)
    self.glyph:SetText(g or "!")
    self.disc:SetVertexColor(0.95, 0.75, 0.30, dim and 0.45 or 1)
    self.glyph:SetAlpha(dim and 0.6 or 1)
  end
  f:Set("!")
  return f
end

---------------------------------------------------------------------------
-- V5 foundation. One chamfer, three sizes; a tween clock; the secondary button; quality sockets; segmented cells; measured text lines;
-- the XP ring. Everything is drawn with textures and plain widgets and was proven in the real client by the Stormcall Lab (0.1.2 / 0.1.3).
-- Sizes are UI units. Nothing here touches a Blizzard frame.
---------------------------------------------------------------------------
K.c.steel = K.p.steel                         -- hover and focus (gold is for action, state and progress)
K.c.rested = { 0.30, 0.55, 0.86 }
K.c.plateTop, K.c.plateBot = K.p.btnHi, K.p.btnLo
K.motion = true                              -- false = no transitions (reduced motion)

function K.Mix(a, b, k)
  local function l(x, y) return x + (y - x) * k end
  return { l(a[1], b[1]), l(a[2], b[2]), l(a[3], b[3]), l(a[4] or 1, b[4] or 1) }
end

-- Tween clock: one OnUpdate for everything. K.Tween(obj, key, to, seconds, apply(v)); the current value of each key lives on the object.
do
  local tweens = {}
  local clock = CreateFrame("Frame")
  clock:SetScript("OnUpdate", function(_, dt)
    for obj, keys in pairs(tweens) do
      local any = false
      for key, tw in pairs(keys) do
        tw.t = tw.t + dt
        local k = math.min(1, tw.t / tw.dur)
        local e = tw.out and (1 - (1 - k) * (1 - k)) or k * k * (3 - 2 * k)   -- ease-out (the motion rule) or the older smoothstep
        tw.apply(tw.from + (tw.to - tw.from) * e)
        if k >= 1 then keys[key] = nil else any = true end
      end
      if not any then tweens[obj] = nil end
    end
  end)
  function K.Tween(obj, key, to, dur, apply, ease)
    if not rawget(obj, "__v") then obj.__v = {} end
    local from = obj.__v[key] or 0
    if not K.motion or dur <= 0 then obj.__v[key] = to; apply(to); if tweens[obj] then tweens[obj][key] = nil end return end
    tweens[obj] = tweens[obj] or {}
    tweens[obj][key] = { from = from, to = to, t = 0, dur = dur, out = ease == "out", apply = function(v) obj.__v[key] = v; apply(v) end }
  end
  -- The one motion rule for controls (REFINEMENT R3, Design.lua D.motion): K.Motion(obj, key, to, kind, apply) eases out over the kind's
  -- duration ("hover" 80 ms, "press" 60 ms, "release" 100 ms, "open" 140 ms, "slide" 120 ms, "knob" 100 ms). With Reduce motion
  -- (K.motion = false) or in combat it settles at once: nothing animates in combat. Plain values on plain frames only (no animation groups).
  function K.Motion(obj, key, to, kind, apply)
    local D = SC.Design
    local dur = (D and D.motion and D.motion[kind or "hover"]) or 0.08
    if not K.motion or (InCombatLockdown and InCombatLockdown()) then
      if not rawget(obj, "__v") then obj.__v = {} end
      obj.__v[key] = to; if tweens[obj] then tweens[obj][key] = nil end; apply(to); return
    end
    K.Tween(obj, key, to, dur, apply, "out")
  end
  function K.Settle(obj, key, v, apply)
    if not rawget(obj, "__v") then obj.__v = {} end
    obj.__v[key] = v; if tweens[obj] then tweens[obj][key] = nil end; apply(v)
  end
end

local function setGrad(tex, lo, hi, a)
  a = a or 1
  -- Opaque colours; a designed opacity below 1 is the texture's alpha (see K.DesignAlpha).
  if tex.SetGradient and CreateColor then
    tex:SetVertexColor(1, 1, 1, 1)
    tex:SetGradient("VERTICAL", CreateColor(lo[1], lo[2], lo[3], 1), CreateColor(hi[1], hi[2], hi[3], 1))
  else tex:SetVertexColor(hi[1], hi[2], hi[3], 1) end
  if a < 1 or rawget(tex, "scA") then K.DesignAlpha(tex, a) end
end
K.SetGradient = setGrad
-- Recolour a texture without losing its designed opacity: the client keeps ONE alpha per texture and the last SetVertexColor/SetAlpha call wins, so a plain
-- SetVertexColor(r, g, b) would reset a glow to solid. K.Recolour(t, c) writes the colour and keeps the alpha the texture has now.
function K.Recolour(t, c)
  local a = (t.GetAlpha and tonumber(t:GetAlpha())) or rawget(t, "scA") or 1
  -- 0.4.14: the game can answer GetAlpha with a secret number (a unit frame texture in combat); comparing it raised "attempt to compare a secret
  -- number value" on every target change. A secret alpha is passed straight back to SetAlpha, which takes it, and is never tested.
  local secret = issecretvalue and issecretvalue(a)
  t:SetVertexColor(c[1], c[2], c[3], 1)   -- the colour keeps alpha 1 (the kit's rule); the designed opacity is carried by SetAlpha, written last
  if secret then pcall(t.SetAlpha, t, a) elseif a < 1 then t:SetAlpha(a) end
end

-- Plate: the chamfered surface. size "S" | "M" | "L". S and M are the Stormglass plate (opposite-corner chamfer, a lit rim); L keeps the large
-- bottom-right cut. opts.shadow = true gives it a soft drop shadow. plate:SetFill(c [, c2]) (a second colour makes a gradient: c is the top, c2 the
-- bottom), plate:SetEdge(c [, a]), plate:SetLift(0..1) raises the shadow.
local MARGIN = { S = 10, M = 10, L = 22 }
function K.Plate(parent, size, kind, opts)
  opts = opts or {}
  size = size or "M"
  local f = CreateFrame(kind or "Frame", nil, parent)
  if opts.shadow then
    f.shadow = K.Slice(f, "Shadow", 32, "BACKGROUND", { 0, 0, 0, 0.5 }, -8)
    f.shadow:SetPoint("TOPLEFT", -10, 8); f.shadow:SetPoint("BOTTOMRIGHT", 10, -14)
  end
  if size == "L" then
    f.fill = K.Slice(f, "CutL", MARGIN.L, "BACKGROUND", nil, -2)
    f.edge = K.Slice(f, "CutLEdge", MARGIN.L, "BORDER", nil, -1)
  else
    f.fill = K.Slice(f, "V9_Plate", MARGIN[size], "BACKGROUND", nil, -2)
    f.edge = K.Slice(f, "V9_PlateRim", MARGIN[size], "BORDER", nil, -1)
  end
  f.fill:SetAllPoints(); f.edge:SetAllPoints()
  -- A single colour is set as a flat gradient: the game does not clear an earlier gradient on a plain colour change, and the two multiply (darker fills).
  function f:SetFill(c, c2) if c2 then setGrad(self.fill, c2, c, c[4]) else setGrad(self.fill, c, c, c[4]) end end
  function f:SetEdge(c, a) self.edge:SetVertexColor(c[1], c[2], c[3], a or c[4] or 1) end
  function f:SetLift(v) if self.shadow then self.shadow:SetVertexColor(0, 0, 0, 0.5 + 0.28 * v) end end
  f:SetFill(K.c.plateTop, K.c.plateBot); f:SetEdge(K.c.edge2)
  return f
end

-- Buttons (V11 F4; REFINEMENT R3 "controls v2"). One component for K.Action, K.Secondary, K.Button, UI.Button and SL.Button:
--   primary     FLAT gold (one colour, no gradient sheen), one 1-unit top highlight, goldInk text, a soft drop; hover: one step lighter;
--               the one primary action per view
--   secondary   TRANSPARENT: no fill, a 1-unit slate hairline that turns frost on hover; pressed: a faint ink well under it
--   selected    the secondary with a gold hairline (.90) and goldHi text      danger: the secondary with a neg hairline and text
--   disabled    42 percent, no hover
-- Motion (K.Motion): hover 80 ms, press 60 ms, release 100 ms, ease-out; nothing animates in combat or with Reduce motion.
-- No gloss, no specular, no bevel, no glow (the fields stay so callers that touch them keep working). Chamfer S (the V9 plate, opposite corners).
local GB = { primary = { ink = K.p.goldInk } }
GB.primary.rest = mixc(K.p.gold, K.p.goldHi, 0.10)
GB.primary.hover = mixc(K.p.gold, K.p.goldHi, 0.42)
function K.GlassLayers(b, h, glowCol)
  b.glow = K.Slice(b, "Shadow", 32, "BACKGROUND", glowCol or K.p.tide, -8); b.glow:SetPoint("TOPLEFT", -9, 7); b.glow:SetPoint("BOTTOMRIGHT", 9, -12)
  if b.glow.SetBlendMode then b.glow:SetBlendMode("ADD") end
  b.glow:SetAlpha(0); b.glow:Hide()
  b.drop = K.Slice(b, "Shadow", 32, "BACKGROUND", { 0, 0, 0, 1 }, -7); b.drop:SetPoint("TOPLEFT", -4, 2); b.drop:SetPoint("BOTTOMRIGHT", 4, -5); b.drop:SetAlpha(0.40)
  b.fill = K.Slice(b, "V9_Plate", 10, "BACKGROUND", nil, -4); b.fill:SetAllPoints()
  b.gloss = K.Tex(b, "V9_Gloss", "ARTWORK", { 1, 1, 1, 1 }, -2)
  b.gloss:SetPoint("TOPLEFT", b, "TOPLEFT", 3, -2); b.gloss:SetPoint("TOPRIGHT", b, "TOPRIGHT", -3, -2); b.gloss:SetHeight(math.max(8, (h or 30) * 0.52))
  b.gloss:SetAlpha(0); b.gloss:Hide()
  b.rim = K.Slice(b, "V9_PlateRim", 10, "BORDER", nil, 0); b.rim:SetAllPoints()
  b.shade = K.Slice(b, "V9_CardIn", 12, "BORDER", { 0, 0, 0, 1 }, -1); b.shade:SetAllPoints(); b.shade:SetAlpha(0)
  b.spec = K.Tex(b, "V9_Gloss", "ARTWORK", { 1, 1, 1, 1 }, -1)
  b.spec:SetPoint("TOPLEFT", b, "TOPLEFT", 4, -3); b.spec:SetPoint("TOPRIGHT", b, "TOPRIGHT", -4, -3); b.spec:SetHeight(math.max(6, (h or 30) * 0.40))
  b.spec:SetAlpha(0); b.spec:Hide()
  -- the inner top light: one unit, inset past the top-left chamfer (the primary's only highlight)
  b.bevel = K.Tex(b, nil, "ARTWORK", { 1, 1, 1, 1 }, 0)
  b.bevel:SetHeight(1); b.bevel:SetPoint("TOPLEFT", b, "TOPLEFT", 6, -1); b.bevel:SetPoint("TOPRIGHT", b, "TOPRIGHT", -2, -1); b.bevel:SetAlpha(0)
  b.bevelLo = K.Tex(b, nil, "ARTWORK", { 0, 0, 0, 1 }, 0)
  b.bevelLo:SetHeight(1); b.bevelLo:SetPoint("BOTTOMLEFT", b, "BOTTOMLEFT", 6, 1.5); b.bevelLo:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -6, 1.5); b.bevelLo:SetAlpha(0); b.bevelLo:Hide()
  b.bg, b.edge = b.fill, b.rim   -- the field names the earlier buttons had, so callers that tint them keep working
end

-- The one state rule for raised controls (chips, icon buttons, menus, the selected segment of a glyph set): returns fill bottom, fill top, rim
-- colour, rim alpha. hv, pr 0..1 (hover, pressed); sel = selected (gold rim); focus = keyboard focus (stormlight rim).
function K.RaisedState(hv, pr, sel, focus)
  local lo, hi = K.p.btnLo, K.p.btnHi
  lo, hi = K.Mix(lo, { lo[1] * 1.18 + 0.01, lo[2] * 1.18 + 0.012, lo[3] * 1.18 + 0.016 }, hv), K.Mix(hi, { hi[1] * 1.10 + 0.02, hi[2] * 1.10 + 0.024, hi[3] * 1.10 + 0.03 }, hv)
  lo, hi = K.Mix(lo, { 0, 0, 0 }, 0.22 * pr), K.Mix(hi, { 0, 0, 0 }, 0.30 * pr)
  local rc, ra = K.Mix(K.p.steel, K.p.frost, hv), 0.22 + 0.23 * hv
  if sel then rc, ra = K.p.gold, 0.90 end
  if focus then rc, ra = K.p.tide, 0.85 end
  return lo, hi, rc, ra
end

-- b.sel (selected), b.danger, b.tone ("muted") are read here; hv and pr are 0..1 hover and pressed amounts.
function K.GlassPaint(b, kind, hv, pr, en)
  local fc, fa, rc, ra, ink, lightA, dropA
  if kind == "primary" then
    local s = GB.primary
    fc = K.Mix(K.Mix(s.rest, s.hover, hv), { 0, 0, 0 }, 0.16 * pr)
    fa, rc, ra, ink = 1, K.p.goldLo, 0, s.ink
    lightA = 0.55 * (1 - pr)
    dropA = 0.34 - 0.18 * pr
  else
    local sel = rawget(b, "sel") and true or false
    -- transparent: the field shows through; a pressed button sinks into a faint ink well; hover lifts only the hairline (and the label)
    fc, fa = K.p.abyss, 0.28 * pr
    rc, ra = K.Mix(K.p.steel, K.p.frost, hv), 0.30 + 0.30 * hv
    ink = K.Mix(K.c.tx, { 1, 1, 1 }, hv)
    lightA, dropA = 0, 0
    if sel then
      -- (live report 2026-11-15: "white on yellow isn't really effective") the chosen one is a solid gold plate with dark ink, the same
      -- reading as the Journey page's gold: never a light word on gold
      local s = GB.primary
      fc, fa = K.Mix(s.rest, s.hover, 0.5 * hv), 1
      rc, ra, ink = K.p.goldLo, 0, s.ink
    elseif rawget(b, "danger") then
      rc, ra, ink = K.p.crimson, 0.50 + 0.35 * hv, K.Mix(K.p.crimson, { 1, 1, 1 }, 0.30 + 0.2 * hv)
    elseif rawget(b, "tone") == "muted" and hv < 0.5 then
      ink = K.c.tx2
    end
  end
  K.SetGradient(b.fill, fc, fc)
  K.DesignAlpha(b.fill, fa)
  b.gloss:SetAlpha(0)
  b.rim:SetVertexColor(rc[1], rc[2], rc[3], 1); b.rim:SetAlpha(ra)
  b.glow:SetAlpha(0)
  b.shade:SetAlpha(0)
  if b.bevel then
    b.bevel:SetVertexColor(1, 0.96, 0.84, 1); b.bevel:SetAlpha(lightA)
    b.bevelLo:SetAlpha(0)
    b.spec:SetAlpha(0)
    b.drop:SetAlpha(dropA)
  end
  if rawget(b, "glassText") and b.text then
    b.text:SetTextColor(ink[1], ink[2], ink[3])
    if b.text.SetShadowOffset then
      if kind == "primary" or rawget(b, "sel") then b.text:SetShadowOffset(0, 0) else b.text:SetShadowOffset(1, -1) end
    end
    local dy = pr > 0.5 and -1 or 0
    if b.text.scDy ~= dy then
      b.text.scDy = dy
      b.text:ClearAllPoints(); b.text:SetPoint("CENTER", b, "CENTER", 0, dy)
    end
  end
  b:SetAlpha(en == false and 0.42 or 1)
end

-- Make an existing Button frame a glass button: layers, label, hover/press motion, Force(), SetEnabled. kind "primary" | "secondary".
function K.GlassButton(b, kind, size, h)
  K.GlassLayers(b, h, kind == "primary" and K.p.gold or K.p.tide)
  b.kind = kind
  b.glassText = true
  b.text = K.Text(b, "semi", size or 13.5, "tx", "CENTER")
  b.text:SetShadowOffset(0, 0)
  b.text:SetPoint("CENTER", b, "CENTER", 0, 0)   -- one anchor: a label wider than a tiny button is never cut
  b.hv, b.pr, b.forced = 0, 0, false
  function b:Repaint()
    local hv, pr = self.hv, self.pr
    if self.forced then hv = (self.forced == "hover" or self.forced == "pressed") and 1 or 0; pr = self.forced == "pressed" and 1 or 0 end
    K.GlassPaint(self, self.kind, hv, pr, self:IsEnabled())
  end
  local function go(key, to, kind2) K.Motion(b, key, to, kind2, function(v) b[key == "h" and "hv" or "pr"] = v; b:Repaint() end) end
  b:SetScript("OnEnter", function(self) if self:IsEnabled() ~= false then go("h", 1, "hover") end end)
  b:SetScript("OnLeave", function() go("h", 0, "hover"); go("p", 0, "release") end)
  b:SetScript("OnMouseDown", function(self) if self:IsEnabled() ~= false then go("p", 1, "press") end end)
  b:SetScript("OnMouseUp", function() go("p", 0, "release") end)
  local setEnabled = b.SetEnabled
  function b:SetEnabled(on) setEnabled(self, on); self:Repaint() end
  function b:Force(st) self.forced = st; self:Repaint() end
  b:Repaint()
  if SC.Blackout and SC.Blackout.Ink then SC.Blackout:Ink(b, "button") end   -- 0.4.15 Blackout over everything
  return b
end

-- The secondary action: graphite glass, a steel rim that brightens on hover, gold when selected. Same API as K.Action (SetLabel, SetEnabled), plus
-- b:Force("hover"|"pressed"|nil).
function K.Secondary(parent, label, onClick, height)
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(height or 30)
  K.GlassButton(b, "secondary", 13.5, height or 30)
  function b:SetLabel(t) self.text:SetText(t); self:SetWidth(math.max(80, (tonumber(self.text:GetStringWidth()) or 50) + 40)) end
  b:SetLabel(label)
  if onClick then b:SetScript("OnClick", onClick) end
  return b
end

-- Socket (Stormglass slot): a chamfered well, the icon masked to the same shape, a RARITY WASH rising from the foot in the quality colour, a lit rim in
-- the quality colour and a corner flag for rare and better. s = K.Socket(parent, size, texturePath, quality 0..5 or nil); s:SetIcon(path), s:SetQuality(q).
function K.Socket(parent, size, icon, quality)
  local f = K.Plate(parent, "S")
  f:SetSize(size, size)
  f:SetFill(K.p.sideHi, K.p.abyss)
  f.icon = f:CreateTexture(nil, "ARTWORK")
  f.icon:SetPoint("TOPLEFT", 2.5, -2.5); f.icon:SetPoint("BOTTOMRIGHT", -2.5, 2.5)
  f.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
  if f.CreateMaskTexture and f.icon.AddMaskTexture then
    f.mask = f:CreateMaskTexture()
    f.mask:SetTexture(K.tex("CutS"), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE"); f.mask:SetAllPoints(f.icon)
    f.icon:AddMaskTexture(f.mask)
  end
  f.wash = K.Tex(f, "V9_WashUp", "ARTWORK", { 1, 1, 1, 1 }, 1)
  f.wash:SetPoint("BOTTOMLEFT", 2.5, 2.5); f.wash:SetPoint("BOTTOMRIGHT", -2.5, 2.5); f.wash:SetHeight(size * 0.58); f.wash:Hide()
  f.under = K.Tex(f, "V9_WashUp", "ARTWORK", { 1, 1, 1, 1 }, 2)
  f.under:SetPoint("BOTTOMLEFT", 2.5, 2.5); f.under:SetPoint("BOTTOMRIGHT", -2.5, 2.5); f.under:SetHeight(size * 0.32); f.under:Hide()
  if f.under.SetBlendMode then f.under:SetBlendMode("ADD") end
  f.shade = K.Slice(f, "V9_CardIn", 12, "OVERLAY", { 0, 0, 0, 1 }, 0); f.shade:SetAllPoints(); f.shade:SetAlpha(0.5)
  f.flag = K.Tex(f, "V9_Dot", "OVERLAY", { 1, 1, 1, 1 }, 3); f.flag:SetSize(size * 0.62, size * 0.62); f.flag:SetPoint("CENTER", f, "TOPLEFT", 5, -5)
  if f.flag.SetBlendMode then f.flag:SetBlendMode("ADD") end
  f.flag:Hide()
  function f:SetIcon(path) self.icon:SetTexture(path or "Interface\\Icons\\INV_Misc_QuestionMark") end
  function f:SetQuality(q)
    local col = q and q >= 2 and K.qText[q]
    if col then
      self:SetEdge(col, 1)
      self.wash:SetVertexColor(col[1], col[2], col[3], 1); self.wash:SetAlpha(0.42); self.wash:Show()
      self.under:SetVertexColor(col[1], col[2], col[3], 1); self.under:SetAlpha(0.30); self.under:Show()
      if q >= 3 then self.flag:SetVertexColor(col[1], col[2], col[3], 1); self.flag:SetAlpha(0.95); self.flag:Show() else self.flag:Hide() end
    else
      self.wash:Hide(); self.under:Hide(); self.flag:Hide()
      if q == 0 then self:SetEdge(K.qEdge[0], 0.7) else self:SetEdge(K.Mix(K.p.steel, K.p.frost, 0.2), 0.40) end
    end
  end
  f:SetIcon(icon); f:SetQuality(quality)
  return f
end

-- Page identity (Stormglass): each page has ONE colour, used for its header light, its icon container and its navigation mark, never for body text.
-- Journey gold, Bags and GearSense copper, Market and Ledger emerald, Professions teal, Atlas tide, Class and Character violet, Encounters and PvP
-- crimson, and the neutral steel for Overview and every Setup page.
K.page = {
  overview = K.p.steel, journey = K.p.gold, combat = K.p.violet, character = K.p.violet, professions = K.p.teal,
  bags = K.p.copper, gearsense = K.p.copper, market = K.p.emerald, account = K.p.emerald,
  atlas = K.p.tide, encounters = K.p.crimson, pvp = K.p.crimson,
}
function K.PageColor(id) return K.page[id] or K.p.steel end

-- Icon container (Stormglass): an octagon filled in a colour, a sheen, a lit rim and a glyph. size, colour {r,g,b}, glyph = a texture path (white art).
-- c:SetColor(col) recolours it (the header does this for each page).
function K.Container(parent, size, col, iconTex)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(size, size)
  f.shadow = K.Slice(f, "Shadow", 32, "BACKGROUND", { 0, 0, 0, 0.6 }, -8); f.shadow:SetPoint("TOPLEFT", -6, 4); f.shadow:SetPoint("BOTTOMRIGHT", 6, -8)
  f.fill = K.Tex(f, "V9_Octo", "BACKGROUND", nil, -3); f.fill:SetAllPoints()
  f.sheen = K.Tex(f, "V9_Gloss", "ARTWORK", { 1, 1, 1, 1 }, -2); f.sheen:SetAlpha(0.18)
  f.sheen:SetPoint("TOPLEFT", f, "TOPLEFT", 3, -3); f.sheen:SetPoint("TOPRIGHT", f, "TOPRIGHT", -3, -3); f.sheen:SetHeight(size * 0.46)
  f.rim = K.Tex(f, "V9_OctoRim", "BORDER", nil, 0); f.rim:SetAllPoints()
  f.glyph = f:CreateTexture(nil, "ARTWORK", nil, 1)
  f.glyph:SetSize(size * 0.52, size * 0.52); f.glyph:SetPoint("CENTER", 0, 0); f.glyph:SetVertexColor(1, 0.97, 0.9, 1)
  if iconTex then f.glyph:SetTexture(iconTex) end
  function f:SetColor(c)
    K.SetGradient(self.fill, { c[1] * 0.34, c[2] * 0.34, c[3] * 0.34 }, { c[1] * 0.82, c[2] * 0.82, c[3] * 0.82 })
    local r = K.Mix(c, { 1, 1, 1 }, 0.35); self.rim:SetVertexColor(r[1], r[2], r[3], 0.95)
  end
  f:SetColor(col or K.p.steel)
  return f
end

-- Section label (Stormglass): tracked capitals in a colour (default dark gold) with a hairline running out to the edge. Returns the label; the line
-- is label.line (anchored from the label's right edge to `right` units before the parent's right edge).
-- REFINEMENT R1: the label is sentence case SemiBold 12 in tx3 (a caller's colour is kept), the hairline slate; the gold marker is gone
-- (fs.mark is kept, hidden, for callers that read it).
function K.SectionLabel(parent, text, col, right)
  local CS = SC.CharStyle
  col = col or K.c.tx3
  local fs = (CS and CS.Text) and CS.Text(parent, "caps", 12, col, "LEFT") or K.Text(parent, "semi", 12, col, "LEFT")
  fs:SetText(text or "")
  fs.line = K.Tex(parent, nil, "ARTWORK", K.p.steel); fs.line:SetHeight(1); fs.line:SetAlpha(0.12)
  fs.line:SetPoint("LEFT", fs, "RIGHT", 12, 0)
  fs.mark = K.Tex(parent, nil, "ARTWORK", K.p.gold, 3); fs.mark:SetSize(3, 11); fs.mark:SetPoint("RIGHT", fs, "LEFT", -6, 0); fs.mark:Hide()
  if right ~= false then fs.line:SetPoint("RIGHT", parent, "RIGHT", -(right or 12), 0) end
  return fs
end

-- Cells: the one gauge family (bags, durability, XP, route). cells:Set(filled, warnFrom, tone, rested). Each cell is the small chamfer.
function K.Cells(parent, w, h, n, gap)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(w, h); f.n = n; f.cells = {}
  gap = gap or 2.5
  local cw = (w - gap * (n - 1)) / n
  for i = 1, n do
    local t = f:CreateTexture(nil, "ARTWORK")
    t:SetTexture(K.tex("CutS")); t:SetSize(cw, h); t:SetPoint("LEFT", (i - 1) * (cw + gap), 0)
    f.cells[i] = t
  end
  function f:Set(filled, warnFrom, tone, rested)
    for i, t in ipairs(self.cells) do
      local col
      if i <= filled then col = tone or { 0.64, 0.62, 0.55 }
      elseif rested and i <= rested then col = K.c.rested
      elseif warnFrom and i > warnFrom then col = { 0.90, 0.655, 0.282, 0.55 }
      else col = { 1, 1, 1, 0.09 } end
      t:SetVertexColor(col[1], col[2], col[3], col[4] or 1)
    end
  end
  return f
end

-- Lines: primary text as N unwrapped, fixed-width strings that Stormcall breaks itself. Wrapped multi-line strings failed to draw in two places
-- in the real client; a fixed-width string never runs past its lane, and text longer than the lines ends in "...". Re-broken after the client
-- has had time to load the font (it can report widths from a stand-in font at first). lines:SetText(text); lines:SetPoint(...).
function K.Lines(parent, role, size, color, width, n, gap, name)
  local o = { fs = {}, w = width, n = n, text = "", lane = width * 0.96 }
  for i = 1, n do
    local fs = K.Text(parent, role, size, color, "LEFT")
    fs:SetWidth(width)
    if name then fs.primaryName = name .. "#" .. i end
    if i > 1 then fs:SetPoint("TOPLEFT", o.fs[i - 1], "BOTTOMLEFT", 0, -(gap or 2)) end
    o.fs[i] = fs
  end
  local function measure(fs, text) fs:SetText(text); return tonumber(fs:GetStringWidth()) or 0 end
  function o:SetPoint(...) self.fs[1]:ClearAllPoints(); self.fs[1]:SetPoint(...) end
  function o:SetWidth(w) self.w = w; self.lane = w * 0.96; for _, fs in ipairs(self.fs) do fs:SetWidth(w) end end
  function o:SetShown(on) for _, fs in ipairs(self.fs) do fs:SetShown(on) end end
  function o:SetAlpha(a) for _, fs in ipairs(self.fs) do fs:SetAlpha(a) end end
  function o:Break()
    local m = self.fs[1]
    local lines, line, words = {}, "", {}
    for word in tostring(self.text):gmatch("%S+") do words[#words + 1] = word end
    local i = 1
    while i <= #words do
      local try = (line == "") and words[i] or (line .. " " .. words[i])
      if measure(m, try) > self.lane and line ~= "" then
        lines[#lines + 1] = line; line = ""
        if #lines == self.n then break end
      else line = try; i = i + 1 end
    end
    if #lines < self.n and line ~= "" then lines[#lines + 1] = line; line = ""; i = #words + 1 end
    local rest = {}
    for k = i, #words do rest[#rest + 1] = words[k] end
    if #rest > 0 or (line ~= "" and #lines == self.n) then
      if line ~= "" then rest[#rest + 1] = line end
      local cand = ((lines[#lines] or "") ~= "" and (lines[#lines] .. " ") or "") .. table.concat(rest, " ")
      while #cand > 1 and measure(m, cand .. "...") > self.lane do
        local cut = cand:match("^(.*)%s+%S*$")
        cand = (cut and cut ~= "") and cut or cand:sub(1, -2)
      end
      lines[#lines] = cand .. "..."
    elseif #lines > 0 and measure(m, lines[#lines]) > self.lane then
      local cand = lines[#lines]
      while #cand > 1 and measure(m, cand .. "...") > self.lane do cand = cand:sub(1, -2) end
      lines[#lines] = cand .. "..."
    end
    for k, fs in ipairs(self.fs) do fs:SetText(lines[k] or "") end
    self.lines = lines
    if self.afterBreak then self.afterBreak(self) end
  end
  function o:SetText(text)
    self.text = text or ""; self:Break()
    if C_Timer and C_Timer.After then C_Timer.After(0.3, function() self:Break() end); C_Timer.After(1.2, function() self:Break() end) end
  end
  return o
end

-- Ring: the character's live portrait inside a 20-segment XP ring (engine cooldown swipe, brass earned, blue rested), level badge at the lower left.
-- r = K.Ring(parent, size [, thickness]); r:SetData(level, xpFraction, restedFraction) (rested never below earned; all clamped 0..1).
function K.Ring(parent, size, thick)
  thick = thick or math.max(7, size * 0.105)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(size, size)
  f.back = f:CreateTexture(nil, "BACKGROUND"); f.back:SetTexture(K.tex("Disc")); f.back:SetAllPoints(); f.back:SetVertexColor(0.035, 0.038, 0.045, 1)
  f.cdRest = CreateFrame("Cooldown", nil, f, "CooldownFrameTemplate")
  f.cdXp = CreateFrame("Cooldown", nil, f, "CooldownFrameTemplate")
  f.cdRest:SetFrameLevel(f:GetFrameLevel() + 1); f.cdXp:SetFrameLevel(f:GetFrameLevel() + 2)
  f.swipeOk = false
  for _, cd in ipairs({ f.cdRest, f.cdXp }) do
    cd:SetAllPoints()
    pcall(function()
      if cd == f.cdRest then cd:SetSwipeTexture(K.tex("Disc"), K.c.rested[1], K.c.rested[2], K.c.rested[3], 1) else cd:SetSwipeTexture(K.tex("Disc"), 0.89, 0.75, 0.40, 1) end
      cd:SetDrawEdge(false); cd:SetDrawBling(false)
      if cd.SetHideCountdownNumbers then cd:SetHideCountdownNumbers(true) end
      if cd.SetReverse then cd:SetReverse(true) end
      f.swipeOk = true
    end)
  end
  f.tickLayer = CreateFrame("Frame", nil, f); f.tickLayer:SetAllPoints(); f.tickLayer:SetFrameLevel(f:GetFrameLevel() + 4)
  f.ticks, f.bars = {}, {}
  local r = size / 2 - thick / 2
  for i = 1, 20 do
    local a = (i - 1) / 20 * math.pi * 2
    local tk = f.tickLayer:CreateTexture(nil, "OVERLAY", nil, 1)
    tk:SetColorTexture(0.075, 0.078, 0.09, 1); tk:SetSize(2, thick + 2); tk:SetPoint("CENTER", f, "CENTER", math.sin(a) * r, math.cos(a) * r); tk:SetRotation(-a)
    f.ticks[i] = tk
    local ab = (i - 0.5) / 20 * math.pi * 2
    local br = f:CreateTexture(nil, "ARTWORK", nil, 2)
    br:SetColorTexture(1, 1, 1, 1); br:SetSize(size * 0.085, thick - 2.5); br:SetPoint("CENTER", f, "CENTER", math.sin(ab) * r, math.cos(ab) * r); br:SetRotation(-ab)
    f.bars[i] = br
  end
  f.face = CreateFrame("Frame", nil, f); f.face:SetAllPoints(); f.face:SetFrameLevel(f:GetFrameLevel() + 6)
  f.inner = f.face:CreateTexture(nil, "BACKGROUND"); f.inner:SetTexture(K.tex("Disc")); f.inner:SetVertexColor(0.02, 0.022, 0.026, 1)
  f.inner:SetPoint("TOPLEFT", thick - 2.5, -(thick - 2.5)); f.inner:SetPoint("BOTTOMRIGHT", -(thick - 2.5), thick - 2.5)
  f.portrait = f.face:CreateTexture(nil, "ARTWORK")
  f.portrait:SetPoint("TOPLEFT", thick, -thick); f.portrait:SetPoint("BOTTOMRIGHT", -thick, thick)
  f.portraitOk = SetPortraitTexture and pcall(SetPortraitTexture, f.portrait, "player") or false
  if not f.portraitOk then f.portrait:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark") end
  if f.face.CreateMaskTexture and f.portrait.AddMaskTexture then
    f.pmask = f.face:CreateMaskTexture()
    f.pmask:SetTexture(K.tex("Disc"), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE"); f.pmask:SetAllPoints(f.portrait)
    f.portrait:AddMaskTexture(f.pmask)
  end
  f.rim = f.face:CreateTexture(nil, "OVERLAY"); f.rim:SetTexture(K.tex("DiscRing")); f.rim:SetVertexColor(0.88, 0.76, 0.45, 0.9)
  f.rim:SetPoint("TOPLEFT", thick - 2.5, -(thick - 2.5)); f.rim:SetPoint("BOTTOMRIGHT", -(thick - 2.5), thick - 2.5)
  f.badge = CreateFrame("Frame", nil, f.face)
  local bs = math.max(24, size * 0.355)
  f.badge:SetSize(bs, bs); f.badge:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", -1.5, 3); f.badge:SetFrameLevel(f.face:GetFrameLevel() + 3)
  f.badge.bg = f.badge:CreateTexture(nil, "BACKGROUND"); f.badge.bg:SetTexture(K.tex("Disc")); f.badge.bg:SetAllPoints(); f.badge.bg:SetVertexColor(0.17, 0.13, 0.07, 1)
  f.badge.ring = f.badge:CreateTexture(nil, "BORDER"); f.badge.ring:SetTexture(K.tex("DiscRing")); f.badge.ring:SetAllPoints(); f.badge.ring:SetVertexColor(0.79, 0.64, 0.31, 1)
  f.badge.text = K.Text(f.badge, "title", bs * 0.52, { 0.95, 0.89, 0.70 }, "CENTER"); f.badge.text:SetPoint("CENTER", 0, 0)
  f.data = false
  local function setSwipe(cd, frac)
    if not f.swipeOk then return end
    pcall(function() if frac <= 0.001 then cd:Clear() else cd:SetCooldown(GetTime() - frac * 1000, 1000); if cd.Pause then cd:Pause() end end end)
  end
  function f:SetData(level, xp, rest)
    xp = math.max(0, math.min(1, tonumber(xp) or 0))
    rest = math.max(xp, math.min(1, tonumber(rest) or xp))
    self.badge.text:SetText(tostring(level or ""))
    if self.portraitOk then pcall(SetPortraitTexture, self.portrait, "player") end
    self.swipeFrac = { xp = xp, rest = rest }
    self.segCounts = { brass = 0, rest = 0, empty = 0 }
    for i = 1, 20 do
      local mid = (i - 0.5) / 20
      local col
      if xp >= mid then col = { 0.89, 0.75, 0.40, 1 }; self.segCounts.brass = self.segCounts.brass + 1
      elseif rest >= mid then col = { K.c.rested[1], K.c.rested[2], K.c.rested[3], 1 }; self.segCounts.rest = self.segCounts.rest + 1
      else col = { 1, 1, 1, 0.09 }; self.segCounts.empty = self.segCounts.empty + 1 end
      self.bars[i]:SetVertexColor(col[1], col[2], col[3], col[4]); self.bars[i]:SetShown(not self.swipeOk)   -- the bars are the fallback for a client without the swipe
      self.ticks[i]:SetShown(self.swipeOk)
    end
    self.cdRest:SetShown(self.swipeOk); self.cdXp:SetShown(self.swipeOk)
    setSwipe(self.cdRest, rest); setSwipe(self.cdXp, xp)
  end
  return f
end

---------------------------------------------------------------------------
-- M9 Stormglass composition helpers (additive): ready-made pieces a page can adopt. Documented in docs/v9/MODULE_ADAPTATION.md section 3b.
---------------------------------------------------------------------------
-- Hero: the lead card of a page. An accent card (coloured top light and left edge) with the octagon identity container, a tracked kicker, a display title and
-- a sub line; hero.right is an empty frame at the right edge for stats or the one primary action (hero:SetRightWidth(w) reserves room for it so the text
-- never runs under it). opts = { accent = colour, icon = texture path, kicker, title, sub, height = 84, iconSize = 52 }. hero:Set{ kicker, title, sub, accent, icon }.
function K.Hero(parent, opts)
  opts = opts or {}
  local accent = opts.accent or K.p.gold
  local f = K.Card(parent, { accent = accent, accentA = 0.34, edge = accent, edgeA = 0.20 })
  f:SetHeight(opts.height or 84)
  local isz = opts.iconSize or 52
  f.container = K.Container(f, isz, accent, opts.icon)
  f.container:SetPoint("LEFT", f, "LEFT", 20, 0)
  f.right = CreateFrame("Frame", nil, f)
  f.right:SetSize(1, 40); f.right:SetPoint("RIGHT", f, "RIGHT", -16, 0)
  local CS = SC.CharStyle
  local light = K.Mix(accent, { 1, 1, 1 }, 0.35)
  f.kicker = (CS and CS.Text) and CS.Text(f, "caps", 11.5, light, "LEFT") or K.Text(f, "bold", 11.5, light, "LEFT")
  f.title = (CS and CS.Text) and CS.Text(f, "display", 24, K.c.tx, "LEFT") or K.Text(f, "title", 24, "tx", "LEFT")
  f.sub = K.Text(f, "text", 13, "tx2", "LEFT")
  f.kicker:SetPoint("TOPLEFT", f.container, "TOPRIGHT", 16, 1); f.kicker:SetPoint("RIGHT", f.right, "LEFT", -12, 0)
  f.title:SetPoint("TOPLEFT", f.kicker, "BOTTOMLEFT", 0, -3); f.title:SetPoint("RIGHT", f.right, "LEFT", -12, 0)
  f.sub:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -4); f.sub:SetPoint("RIGHT", f.right, "LEFT", -12, 0)
  function f:SetRightWidth(w) self.right:SetWidth(math.max(1, w or 1)) end
  function f:Set(o)
    o = o or {}
    if o.accent then
      self.container:SetColor(o.accent)
      if self.haze then K.Recolour(self.haze, o.accent) end
      if self.top then K.Recolour(self.top, K.Mix(o.accent, { 1, 1, 1 }, 0.25)) end
      if self.accentEdge then K.Recolour(self.accentEdge.bar, K.Mix(o.accent, { 1, 1, 1 }, 0.12)); K.Recolour(self.accentEdge.glow, o.accent) end
      local l = K.Mix(o.accent, { 1, 1, 1 }, 0.35); self.kicker:SetTextColor(l[1], l[2], l[3])
    end
    if o.icon then self.container.glyph:SetTexture(o.icon) end
    if o.kicker ~= nil then self.kicker:SetText(o.kicker) end   -- a label: sentence case (R1)
    if o.title ~= nil then self.title:SetText(o.title) end
    if o.sub ~= nil then self.sub:SetText(o.sub) end
    return self
  end
  f:Set({ kicker = opts.kicker or "", title = opts.title or "", sub = opts.sub or "" })
  return f
end

-- StatTile: a raised tile with a tracked label, a large value and a sub line, and an optional thin lit gauge along the foot. tile:Set(value, sub, colour, frac)
-- (colour = a token or colour for the value; frac 0..1 shows the gauge, nil hides it). Height 78 by default. opts = { accent = colour } adds a left edge.
function K.StatTile(parent, label, w, h, opts)
  opts = opts or {}
  local f = K.Card(parent, { edge = opts.accent, edgeA = 0.14 })
  f:SetSize(w or 150, h or 78)
  local CS = SC.CharStyle
  f.label = (CS and CS.Text) and CS.Text(f, "caps", 11.5, K.c.tx3, "LEFT") or K.Text(f, "bold", 11.5, "tx3", "LEFT")
  f.label:SetPoint("TOPLEFT", 12, -9); f.label:SetPoint("TOPRIGHT", -10, -9); f.label:SetText(label or "")   -- the SL.Figure anatomy (R1)
  f.value = K.Text(f, "semi", 20, "tx", "LEFT"); f.value:SetPoint("TOPLEFT", f.label, "BOTTOMLEFT", 0, -4); f.value:SetPoint("RIGHT", f, "RIGHT", -10, 0)
  f.sub = K.Text(f, "text", 12, "tx2", "LEFT"); f.sub:SetPoint("TOPLEFT", f.value, "BOTTOMLEFT", 0, -1); f.sub:SetPoint("RIGHT", f, "RIGHT", -10, 0)
  f.gauge = K.Bar(f, 10); f.gauge:SetHeight(3)
  f.gauge:SetPoint("BOTTOMLEFT", 12, 9); f.gauge:Hide()
  local function fitGauge(self) self.gauge:SetWidth(math.max(10, (tonumber(self:GetWidth()) or 150) - 24)); if self.gauge.frac then self.gauge:SetValue(self.gauge.frac) end end
  if f.HookScript then f:HookScript("OnSizeChanged", fitGauge) end
  function f:Set(value, sub, colour, frac)
    self.value:SetText(value ~= nil and tostring(value) or "")
    self.sub:SetText(sub or "")
    local c = K.Color(colour, K.c.tx); self.value:SetTextColor(c[1], c[2], c[3])
    if frac then self.gauge:Show(); fitGauge(self); self.gauge:SetValue(frac) else self.gauge:Hide() end
    return self
  end
  return f
end

-- StepRow: one row of an ordered list (journey steps, a rotation, a checklist). A state disc (done = lit emerald with a check, active = lit in the accent
-- with a bloom, todo = an empty ring, locked = dim), a title, a sub line, a right-hand meta text and an optional thin bar. row:Set{ state, title, sub, meta,
-- frac, accent, number }. The active row sits on an accent-tinted plate with a lit rim; hover (button rows) brightens it. Height 46 by default.
function K.StepRow(parent, opts)
  opts = opts or {}
  local f = CreateFrame(opts.button and "Button" or "Frame", nil, parent)
  f:SetHeight(opts.height or 46)
  f.plate = K.Slice(f, "V9_Plate", 10, "BACKGROUND", nil, -4); f.plate:SetAllPoints(); K.SetGradient(f.plate, K.p.selLo, K.p.selHi); f.plate:Hide()
  f.rim = K.Slice(f, "V9_PlateRim", 10, "BORDER", { K.p.gold[1], K.p.gold[2], K.p.gold[3], 0.7 }); f.rim:SetAllPoints(); f.rim:Hide()
  f.hover = K.Tex(f, "V9_WashH", "BACKGROUND", K.p.tide, -3); f.hover:SetAllPoints(); f.hover:SetAlpha(0.12); f.hover:Hide()
  f.bloom = K.Tex(f, "V9_Dot", "ARTWORK", K.p.gold, 0); f.bloom:SetSize(44, 44); f.bloom:SetPoint("CENTER", f, "LEFT", 24, 0)
  if f.bloom.SetBlendMode then f.bloom:SetBlendMode("ADD") end
  f.bloom:SetAlpha(0); f.bloom:Hide()
  f.disc = K.Tex(f, "Disc", "ARTWORK", K.p.steelDim, 1); f.disc:SetSize(24, 24); f.disc:SetPoint("LEFT", 12, 0)
  f.ring = K.Tex(f, "DiscRing", "OVERLAY", K.p.steelDim, 2); f.ring:SetAllPoints(f.disc)
  f.glyph = K.Tex(f, "I_check", "OVERLAY", K.p.goldInk, 3); f.glyph:SetSize(13, 13); f.glyph:SetPoint("CENTER", f.disc, "CENTER", 0, 0); f.glyph:Hide()
  f.num = K.Text(f, "bold", 12, "tx3", "CENTER"); f.num:SetPoint("CENTER", f.disc, "CENTER", 0, 0)
  f.meta = K.Text(f, "semi", 12.5, "tx2", "RIGHT"); f.meta:SetPoint("RIGHT", -14, 0)
  f.title = K.Text(f, "semi", 14, "tx", "LEFT"); f.title:SetPoint("TOPLEFT", f.disc, "TOPRIGHT", 12, 7); f.title:SetPoint("RIGHT", f.meta, "LEFT", -10, 0)
  f.sub = K.Text(f, "text", 12, "tx2", "LEFT"); f.sub:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -2); f.sub:SetPoint("RIGHT", f.meta, "LEFT", -10, 0)
  f.bar = K.Bar(f, 10); f.bar:SetHeight(3); f.bar:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 48, 4); f.bar:Hide()
  local function fitBar(self) self.bar:SetWidth(math.max(10, (tonumber(self:GetWidth()) or 200) - 62)); if self.bar.frac then self.bar:SetValue(self.bar.frac) end end
  if f.HookScript then f:HookScript("OnSizeChanged", fitBar) end
  if opts.button then
    f:SetScript("OnEnter", function(self) if self.state ~= "active" then self.hover:Show() end end)
    f:SetScript("OnLeave", function(self) self.hover:Hide() end)
  end
  function f:Set(o)
    o = o or {}
    local st = o.state or self.state or "todo"
    self.state = st
    local acc = o.accent or K.p.gold
    local done, active, locked = st == "done", st == "active", st == "locked"
    self.plate:SetShown(active); self.rim:SetShown(active); self.bloom:SetShown(active)
    if active then
      K.SetGradient(self.plate, K.Mix({ 0.05, 0.05, 0.06 }, acc, 0.26), K.Mix({ 0.07, 0.07, 0.08 }, acc, 0.46))
      self.rim:SetVertexColor(acc[1], acc[2], acc[3], 1); self.rim:SetAlpha(0.75)
      self.bloom:SetVertexColor(acc[1], acc[2], acc[3], 1); self.bloom:SetAlpha(0.55)
      self.hover:Hide()
    end
    local dc = done and K.p.emerald or (active and acc or K.p.steelDim)
    local k = active and 1 or (done and 0.85 or 0.35)
    self.disc:SetVertexColor(dc[1] * k, dc[2] * k, dc[3] * k, 1)
    self.ring:SetVertexColor(dc[1], dc[2], dc[3], locked and 0.5 or 1)
    self.glyph:SetShown(done); self.num:SetShown(not done)
    if o.number ~= nil then self.num:SetText(tostring(o.number)) end
    local nc = active and K.p.goldInk or K.c.tx3
    self.num:SetTextColor(nc[1], nc[2], nc[3])
    local tc = locked and K.c.tx3 or (done and K.c.tx2 or (active and K.c.sel or K.c.tx))
    self.title:SetTextColor(tc[1], tc[2], tc[3])
    if o.title ~= nil then self.title:SetText(o.title) end
    if o.sub ~= nil then self.sub:SetText(o.sub) end
    if o.meta ~= nil then self.meta:SetText(o.meta) end
    local mc = active and acc or (done and K.c.pos or K.c.tx2); self.meta:SetTextColor(mc[1], mc[2], mc[3])
    if o.frac then self.bar:Show(); fitBar(self); self.bar:SetValue(o.frac) else self.bar:Hide() end
    self:SetAlpha(locked and 0.6 or 1)
    return self
  end
  f:Set({ state = "todo" })
  return f
end
