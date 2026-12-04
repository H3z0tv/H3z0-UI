-- HUD helpers: toasts, combat dimming, scale, lock state.

local SC = H3z0UI_SB
local UI = SC.UI
local K = SC.Kit
local HUD = {}
SC.HUD = HUD

HUD.frames = {}

-- Flat: the HUD's chamfered surface drawn as textures on the frame itself (no child frame, no drop shadow: mode B/C sit over the world
-- with a hairline edge only). size "S" | "M"; ox = how far past the frame it reaches { l, t, r, b } (optional).
local CUT = { S = 9, M = 15, L = 22 }
function HUD.Flat(f, size, ox)
  size = size or "M"
  local m = CUT[size] or 15
  -- 0.4.15 blackout: a cut-shaped black border under the surface, in the area the frame belongs to (the farm card: trackers)
  if SC.Blackout and SC.Blackout.Ink and SC.Blackout.HudArea then
    SC.Blackout:Ink(f, size == "S" and "hudS" or "hudM", { area = SC.Blackout.HudArea(f, "trackers"), margin = m })
  end
  local p = { fill = K.Slice(f, "Cut" .. size, m, "BACKGROUND", nil, -3), edge = K.Slice(f, "Cut" .. size .. "Edge", m, "BORDER", nil, -2) }
  for _, t in ipairs({ p.fill, p.edge }) do
    t:ClearAllPoints()
    t:SetPoint("TOPLEFT", f, "TOPLEFT", ox and ox[1] or 0, ox and ox[2] or 0)
    t:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", ox and ox[3] or 0, ox and ox[4] or 0)
  end
  function p:SetFill(c, c2) if c2 then K.SetGradient(self.fill, c2, c, c[4]) else self.fill:SetVertexColor(c[1], c[2], c[3], 1); K.DesignAlpha(self.fill, c[4] or 1) end end
  function p:SetEdge(c, a) self.edge:SetVertexColor(c[1], c[2], c[3], a or c[4] or 1) end
  p:SetFill(K.c.plateTop, K.c.plateBot); p:SetEdge(K.c.edge2)
  return p
end

-- Bar geometry helpers (shared: the cast bar, XP gauge, flight bar and timers all draw progress, and none may leave its track).
-- Frac: a progress fraction made safe (nil, NaN, below 0, above 1 all become a number in 0..1; a secret or odd value is 0).
function HUD.Frac(v, max)
  v = tonumber(v)
  if max ~= nil then
    max = tonumber(max)
    if not (v and max and max > 0) then return 0 end
    v = v / max
  end
  if not v or v ~= v then return 0 end
  if v < 0 then return 0 elseif v > 1 then return 1 end
  return v
end
-- FillWidth: the width of a fill inside a track of width w, never past it (and never zero, which some clients read as "unset").
function HUD.FillWidth(w, frac) return math.max(0.01, (tonumber(w) or 0) * HUD.Frac(frac)) end
-- CellsWidth: re-lay the cells of a K.Cells gauge to a new width (K.Cells fixes its cell size at build time).
function HUD.CellsWidth(cells, w, gap)
  gap = gap or 2.5
  local n = cells.n or #cells.cells
  if n < 1 then return end
  local cw = math.max(1, (w - gap * (n - 1)) / n)
  cells:SetWidth(w)
  for i, t in ipairs(cells.cells) do
    t:SetWidth(cw); t:ClearAllPoints(); t:SetPoint("LEFT", cells, "LEFT", (i - 1) * (cw + gap), 0)
  end
end

-- Register a HUD frame so it follows scale, lock and combat-dim settings.
-- opts = { dim = true } to fade it in combat.
function HUD:Register(frame, opts)
  frame.hudOpts = opts or {}
  table.insert(HUD.frames, frame)
  if rawget(frame, "__scKey") and SC.Layout and SC.isReady then SC.Layout:Apply(rawget(frame, "__scKey"))
  else frame:SetScale(SC.settings and SC.settings.hudScale or 1) end
  -- Unlocked frames show a faint outline so they are easy to find.
  -- (opts.hint == false: no wash. The unit frames: their name line has no bar behind it, so the wash read as a pale strip.)
  if opts and opts.hint == false then return end
  frame.unlockHint = UI.Rect(frame, "storm", 0.12, "BACKGROUND")
  frame.unlockHint:SetAllPoints()
  frame.unlockHint:SetShown(SC.settings and not SC.settings.lockFrames or false)
end

function HUD:ApplyScale()
  for _, f in ipairs(HUD.frames) do
    if rawget(f, "__scKey") and SC.Layout then SC.Layout:Apply(rawget(f, "__scKey")) else f:SetScale(SC.settings.hudScale or 1) end
  end
end

SC:Listen("SC_LOCK_CHANGED", function(locked)
  for _, f in ipairs(HUD.frames) do
    local h = rawget(f, "unlockHint"); if h then h:SetShown(not locked) end
  end
end)

SC:OnReady(function()
  HUD:ApplyScale()
  for _, f in ipairs(HUD.frames) do
    local h = rawget(f, "unlockHint"); if h then h:SetShown(not SC.settings.lockFrames) end
  end
end)

local function setDim(inCombat)
  if not SC.settings.combatDim then inCombat = false end
  for _, f in ipairs(HUD.frames) do
    -- Layout widgets combine combat dimming with their own opacity.
    if f.hudOpts.dim and not (rawget(f, "__scKey") and SC.Layout) then f:SetAlpha((inCombat and not rawget(f, "__scFocus")) and 0.4 or 1) end
  end
end

-- Full strength for a dimmed frame you're looking at: while the mouse is
-- over it ("hover"), or until combat ends after you opened it on purpose
-- ("open"). Only alpha changes, which is safe in combat.
function HUD:Focus(frame, why)
  if not frame then return end
  local cur = rawget(frame, "__scFocus")
  if why == nil and cur == "open" then return end   -- leaving the mouse doesn't undo an open
  rawset(frame, "__scFocus", why)
  local key = rawget(frame, "__scKey")
  if key and SC.Layout then SC.Layout:Apply(key) else setDim(InCombatLockdown()) end
end

SC:On("PLAYER_REGEN_DISABLED", function()
  setDim(true)
  -- A routine card that is up when combat starts steps aside (it comes back after the fight): nothing routine sits over the fight.
  if HUD.SuspendToast then HUD:SuspendToast() end
end)
SC:On("PLAYER_REGEN_ENABLED", function()
  for _, f in ipairs(HUD.frames) do rawset(f, "__scFocus", nil) end
  setDim(false); HUD:FlushToasts()
end)

---------------------------------------------------------------------------
-- Toasts: the ordinary notice card. One at a time, held back in combat,
-- click to dismiss. Every toast passes SC.Notify's gate first (quiet mode,
-- module switches, duplicates), whoever posts it.
---------------------------------------------------------------------------
local toast
local queue = {}
local TOAST_W, PAD = 340, 14
local SLOT = 40                     -- the icon slot (chamfer S), when a notice carries a picture
HUD.TOAST_W = TOAST_W

-- The chip's colour: a verdict, an old UI colour name, or the category's.
local function toastColor(t)
  if t.verdict and UI.verdicts[t.verdict] then return UI.color[UI.verdicts[t.verdict].color] end
  if t.color and UI.color[t.color] then return UI.color[t.color] end
  local cat = SC.Notify and SC.Notify.categories[t.category or ""]
  return cat and cat.color or K.c.brass
end

-- V11 Stormlight (ART_DIRECTION section 9, F9): ONE toast family in three tones, told apart by the light on the left edge and the kicker,
-- never by a module's colour. info = stormlight (guide, system, news), reward = gold (yours: loot, levels, training, gold), warning = amber
-- (something to act on). t.tone ("info" | "reward" | "warning") says it outright; otherwise it follows the notice's own kind.
HUD.TONES = {
  info = { edge = K.p.tide, kicker = K.p.tide },
  reward = { edge = K.p.gold, kicker = K.p.goldHi },
  warning = { edge = K.p.amber, kicker = K.p.amber },
}
local WARN_COLORS = { cau = true, caution = true, warn = true, amber = true, bad = true, neg = true, danger = true, red = true }
local REWARD_COLORS = { gold = true, brass = true, ok = true, good = true, pos = true }
function HUD.ToastTone(t)
  if type(t) ~= "table" then return "info" end
  if HUD.TONES[t.tone or ""] then return t.tone end
  if t.verdict == "dont" then return "warning" end
  if t.verdict == "turn" or t.verdict == "hold" then return "reward" end
  if t.color and WARN_COLORS[t.color] then return "warning" end
  if t.color and REWARD_COLORS[t.color] then return "reward" end
  local cat = t.category or ""
  if cat == "encounter" or cat == "dispel" or cat == "combat" then return "warning" end
  if cat == "economy" or cat == "progression" or t.quality then return "reward" end
  return "info"
end

-- The icon slot: the shared Stormlight slot (SL.Slot: void well, the picture cropped and cut to the slot's chamfer, the rarity light rising from
-- the foot and a rarity rim; slate for common or no quality). Plain textures. s:Set(icon, quality) is the toast's call.
local function newSlot(parent, size)
  local s = SC.Stormlight.Slot(CreateFrame("Frame", nil, parent), size)
  function s:Set(icon, quality) self:SetIcon(icon or 134400); self:SetQuality(quality) end
  return s
end

local function buildToast()
  toast = CreateFrame("Frame", "H3z0UISBToast", UIParent)
  toast:SetSize(TOAST_W, 64)
  toast:SetFrameStrata("MEDIUM")
  -- The HUD plate language (REFINEMENT R8): ink .90, a 1-unit slate rim, chamfer M, the tone's signal on the left edge; title 15 SemiBold,
  -- meta 12; nothing glows.
  local SL = SC.Stormlight
  toast.sl = SL.Plate(toast, "M")
  toast.sl:SetFillAlpha(0.90)
  K.DesignAlpha(toast.sl.top, 0.10)   -- (SL.Plate tints its top light after setting its alpha; the client keeps the last one: put .10 back)
  toast.plate = { fill = toast.sl.fill, edge = toast.sl.rim }
  function toast.plate:SetFill() end      -- (the plate is the Stormlight one; kept for callers of the old Flat API)
  function toast.plate:SetEdge(c, a) K.Recolour(self.edge, c); K.DesignAlpha(self.edge, a or 0.28) end
  toast.now = SL.NowEdge(toast)
  toast.now.halo:Hide()                -- the light stays inside the plate (no glow over the world or a neighbour)
  function toast.now:SetShown(on) self.bar:SetShown(on) end
  toast.accent = toast.now.bar
  toast.slot = newSlot(toast, SLOT)
  toast.slot:SetPoint("TOPLEFT", toast, "TOPLEFT", PAD, -12); toast.slot:Hide()
  -- The kicker: a sentence-case label (meta 12) in the tone's colour (what kind of notice), then one title line and the body.
  toast.chip = SL.Label(toast, "", K.p.tide, 12)
  toast.chip:SetPoint("TOPLEFT", PAD, -PAD)
  -- the dismiss mark: the close glyph (a click anywhere dismisses; toast.close stays as the old field, empty)
  toast.close = K.Text(toast, "semi", 12, "tx3", "RIGHT")
  toast.close:SetPoint("TOPRIGHT", -PAD, -PAD + 1); toast.close:SetText("")
  toast.closeGlyph = SL.Glyph(toast, "close", 10, "idle"); toast.closeGlyph:SetPoint("TOPRIGHT", toast, "TOPRIGHT", -PAD + 1, -PAD - 1); toast.closeGlyph:SetAlpha(0.7)
  -- Primary text is measured, fixed-width lines (one for the title, three for the body), never wrapped strings.
  toast.titleL = K.Lines(toast, "semi", 15, "tx", TOAST_W - PAD * 2, 1, 4, "toast.title")
  toast.titleL:SetPoint("TOPLEFT", toast, "TOPLEFT", PAD, -PAD - 18)
  toast.title = toast.titleL.fs[1]
  toast.bodyL = K.Lines(toast, "text", 13.5, "tx2", TOAST_W - PAD * 2, 3, 4, "toast.body")
  toast.body = toast.bodyL.fs[1]
  toast.heads, toast.rows, toast.btns = {}, {}, {}
  toast.foot = K.Text(toast, "text", 12, "tx3")
  toast.foot:SetWordWrap(true); toast.foot:Hide()
  toast:Hide()
  -- The notification zone: the toast docks at the nearest clear place to this default (see HUD:PlaceToast); a position you saved wins.
  UI.Movable(toast, "toast", { "TOP", UIParent, "TOP", 0, -110 }, { group = "alerts", contextual = false, lane = { h = 133 }, dock = function() HUD:PlaceToast() end })
  -- Click to dismiss (the layout's drag still moves it when unlocked).
  toast:EnableMouse(true)
  toast:SetScript("OnMouseUp", function(self, button) if button ~= "RightButton" then HUD:DismissToast() end end)
  HUD:Register(toast)
end

-- A card with sections (a heading and rows, each with a picture, a name, a
-- quiet line under it and a value on the right) and buttons: for notices
-- that carry a list. t.sections = { { heading, items = { { icon, name, sub,
-- right, color } }, more = n } }, t.foot = text, t.actions = { { label, onClick } }.
local function pooled(list, make)
  list.used = (list.used or 0) + 1
  local w = list[list.used]
  if not w then w = make(); list[list.used] = w end
  w:Show()
  return w
end
local function resetRich()
  for _, list in ipairs({ toast.heads, toast.rows, toast.btns }) do
    for i = 1, #list do list[i]:Hide() end
    list.used = 0
  end
  toast.foot:Hide()
end

local function layoutRich(t, y)
  local W = TOAST_W - PAD * 2
  resetRich()
  for _, sec in ipairs(t.sections or {}) do
    if sec.items and #sec.items > 0 then
      y = y + 10
      local h = pooled(toast.heads, function() return SC.Stormlight.Label(toast, "", "tertiary", 12) end)
      h:ClearAllPoints(); h:SetPoint("TOPLEFT", toast, "TOPLEFT", PAD, -y)
      -- A sentence-case label (R1/R8); a coloured price after the words stays as it is.
      h:SetText(sec.heading or ""); h:SetTextColor(K.c.tx3[1], K.c.tx3[2], K.c.tx3[3])
      y = y + 18
      for _, it in ipairs(sec.items) do
        local r = pooled(toast.rows, function()
          local f = CreateFrame("Frame", nil, toast)
          -- the suite's slot (SL.Slot), as on the action bars and in Bags (0.4.4: the M9 bevelled tile is gone from the cards)
          if SC.Stormlight and SC.Stormlight.Slot then
            f.tile = SC.Stormlight.Slot(CreateFrame("Frame", nil, f), 28)
            function f.tile:SetItem(icon, quality) self:SetIcon(icon or 134400); self:SetQuality(quality) end
          else
            f.tile = K.ItemTile(f, 28)
          end
          f.tile:SetPoint("TOPLEFT", 0, 0)
          f.name = K.Text(f, "semi", 13.5, "tx"); f.name:SetWordWrap(false)
          f.sub = K.Text(f, "text", 12, "tx3"); f.sub:SetWordWrap(true)
          f.right = K.Text(f, "semi", 12, "tx2", "RIGHT"); f.right:SetWordWrap(false)
          return f
        end)
        r:ClearAllPoints(); r:SetPoint("TOPLEFT", toast, "TOPLEFT", PAD, -y); r:SetWidth(W)
        r.tile:SetItem(it.icon or 134400, nil)
        r.right:ClearAllPoints(); r.right:SetPoint("TOPRIGHT", r, "TOPRIGHT", 0, -6)
        r.right:SetText(it.right or "")
        local rw = it.right and (tonumber(r.right:GetStringWidth()) or 40) + 10 or 0
        r.name:ClearAllPoints(); r.name:SetPoint("TOPLEFT", r, "TOPLEFT", 38, it.sub and -1 or -6); r.name:SetWidth(W - 38 - rw)
        r.name:SetText(it.name or "")
        local c = it.color and UI.color[it.color]
        if c then r.name:SetTextColor(c[1], c[2], c[3]) else r.name:SetTextColor(K.c.tx[1], K.c.tx[2], K.c.tx[3]) end
        local rh = 28
        r.sub:SetShown(it.sub ~= nil)
        if it.sub then
          r.sub:ClearAllPoints(); r.sub:SetPoint("TOPLEFT", r, "TOPLEFT", 38, -17); r.sub:SetWidth(W - 38)
          r.sub:SetText(it.sub)
          rh = math.max(28, 17 + math.min(tonumber(r.sub:GetStringHeight()) or 13, 2 * 14))
        end
        r:SetHeight(rh)
        y = y + rh + 6
      end
      if (sec.more or 0) > 0 then
        local m = pooled(toast.heads, function() return K.Text(toast, "text", 12, "tx3") end)
        m:ClearAllPoints(); m:SetPoint("TOPLEFT", toast, "TOPLEFT", PAD + 38, -y)
        m:SetText("and " .. sec.more .. " more"); m:SetTextColor(K.c.tx3[1], K.c.tx3[2], K.c.tx3[3])
        y = y + 18
      end
    end
  end
  if t.foot and t.foot ~= "" then
    y = y + 8
    toast.foot:ClearAllPoints(); toast.foot:SetPoint("TOPLEFT", toast, "TOPLEFT", PAD, -y); toast.foot:SetWidth(W)
    toast.foot:SetText(t.foot); toast.foot:Show()
    y = y + math.min(tonumber(toast.foot:GetStringHeight()) or 14, 2 * 15) + 6
  end
  if t.actions and #t.actions > 0 then
    y = y + 4
    local x = PAD
    for i, a in ipairs(t.actions) do
      local b = pooled(toast.btns, function() return UI.Button(toast, a.label, 120, 24, function() end, i == 1 and "primary" or nil) end)
      b:SetLabel(a.label)
      b:SetScript("OnClick", function() if a.onClick then a.onClick() end if a.dismiss ~= false then HUD:DismissToast() end end)
      b:ClearAllPoints(); b:SetPoint("TOPLEFT", toast, "TOPLEFT", x, -y)
      x = x + 128
    end
    y = y + 30
  end
  return y
end

-- The notification zone. A routine notice must not cover the Journey arrow, the step card, the XP tracker, boss frames, the alert line or
-- the game's own buffs, target frame and minimap, nor the middle of the screen where you play. Where the default place (top centre) is
-- taken, the card docks at the nearest free place: first within the top third of the screen, then anywhere outside the keep-clear
-- box, then (a last resort on a very crowded screen) anywhere on screen. A position you saved is never replaced. Own frames only.
HUD.TOAST_TIERS = { { top = 0.36 }, {}, { keepClear = false } }
function HUD:PlaceToast()
  if not (toast and SC.Layout and SC.Layout.Dock) then return false end
  return SC.Layout:Dock("toast", { tiers = HUD.TOAST_TIERS, wx = 1, wy = 2 })
end

-- The layout changed while a card is up (an encounter's pieces appeared): find it a clear place again.
function HUD:ReplaceToast()
  if toast and toast:IsShown() then return HUD:PlaceToast() end
end

local function showNext()
  if InCombatLockdown() or #queue == 0 then return end
  -- An urgent alert (boss mechanic, dispel) is on screen: wait for it.
  if SC.Notify and SC.Notify:Busy() then return end
  if not toast then buildToast() end
  local t = table.remove(queue, 1)
  if type(t) ~= "table" then return end   -- (a hole in the queue never reaches the card)
  local c = toastColor(t)
  local label = t.verdict and UI.verdicts[t.verdict] and UI.verdicts[t.verdict].label or t.chipText
  if not label then
    local cat = SC.Notify and SC.Notify.categories[t.category or ""]
    label = cat and cat.label or "H3z0 UI"
  end
  local tone = HUD.ToastTone(t)
  local tc = HUD.TONES[tone]
  toast.chip:SetLabel(label)
  toast.chip:SetTextColor(tc.kicker[1], tc.kicker[2], tc.kicker[3])
  toast.now:SetColor(tc.edge)
  toast.chipColor = c
  toast.tone = tone
  toast.current = t
  -- The picture, when the notice has one: the slot on the left, the words beside it.
  local hasIcon = t.icon ~= nil
  toast.slot:SetShown(hasIcon)
  if hasIcon then toast.slot:Set(t.icon, tonumber(t.quality)) end
  local tx = hasIcon and (PAD + SLOT + 12) or PAD
  local tw = TOAST_W - tx - PAD
  toast.chip:ClearAllPoints(); toast.chip:SetPoint("TOPLEFT", toast, "TOPLEFT", tx, -PAD)
  toast.titleL:SetWidth(tw); toast.bodyL:SetWidth(tw)
  toast.titleL:SetPoint("TOPLEFT", toast, "TOPLEFT", tx, -PAD - 18)
  -- an item's name in its rarity colour; otherwise the primary text colour
  local q = tonumber(t.quality)
  local qc = q and K.qText[q]
  local ttc = (qc and q >= 2) and K.Mix(qc, { 1, 1, 1 }, 0.25) or K.c.tx
  for _, fs in ipairs(toast.titleL.fs) do fs:SetTextColor(ttc[1], ttc[2], ttc[3]) end
  -- Lines are measured and fixed: the height follows how many of them there are, and is worked out again when a line is re-broken
  -- after the font has loaded.
  local body = t.body and t.body ~= "" and t.body or nil
  local function fit()
    if toast.current ~= t then return end
    local tp = (tonumber(toast.title:GetStringHeight()) or 21) + 4
    local bp = (tonumber(toast.body:GetStringHeight()) or 17) + 4
    local h = PAD + 18 + math.max(1, #(toast.titleL.lines or {})) * tp
    toast.bodyL:SetPoint("TOPLEFT", toast, "TOPLEFT", tx, -(h + 1))
    if body then h = h + 1 + math.max(1, #(toast.bodyL.lines or {})) * bp - 4 end
    if hasIcon then h = math.max(h, 12 + SLOT - PAD + 2) end
    if t.sections or t.actions or t.foot then h = layoutRich(t, h) else resetRich() end
    toast:SetHeight(math.floor(h + PAD + 0.5))
    HUD:PlaceToast()
  end
  toast.titleL.afterBreak, toast.bodyL.afterBreak = nil, nil
  toast.titleL:SetText(t.title or "")
  toast.bodyL:SetText(body or "")
  toast.bodyL:SetShown(body ~= nil)
  toast.titleL.afterBreak, toast.bodyL.afterBreak = fit, fit
  fit()
  toast:Show()
  toast.expire = GetTime() + (t.duration or 6)
  toast:SetScript("OnUpdate", function(self)
    -- While the mouse is on it (to read, or to press a button) it stays.
    if self.IsMouseOver and self:IsMouseOver() == true then self.expire = math.max(self.expire, GetTime() + 2) end
    if GetTime() > self.expire then HUD:DismissToast() end
  end)
end

function HUD:DismissToast()
  if not toast then return end
  toast:Hide()
  toast:SetScript("OnUpdate", nil)
  toast.current = nil
  showNext()
end
function HUD:ToastFrame() return toast end
-- An urgent alert needs the space: put the card back at the front of the
-- queue; it shows again, in full, once the alert line is clear.
function HUD:SuspendToast()
  if not (toast and toast:IsShown() and toast.current) then return end
  table.insert(queue, 1, toast.current)
  toast:Hide(); toast:SetScript("OnUpdate", nil); toast.current = nil
end
function HUD:ClearToasts() wipe(queue); if toast then toast:Hide(); toast:SetScript("OnUpdate", nil); toast.current = nil end end
function HUD:ToastQueue() return queue end

-- t = { title, body, verdict | chipText+color, category, module, duration, sound }
-- A toast that didn't come through SC.Notify:Post goes through it now, so
-- quiet modes, module switches and duplicates apply to every caller.
function HUD:Toast(t)
  if type(t) ~= "table" then return false end
  if not t.__admitted and SC.Notify then
    t.toast = true
    return SC.Notify:Post(t)
  end
  if not SC.settings.toasts then return false end
  table.insert(queue, t)
  if #queue > 4 then table.remove(queue, 1) end
  local cat = t.category or "system"
  if t.sound and PlaySound and SOUNDKIT and (not SC.Notify or SC.Notify:SoundOn(cat)) then pcall(PlaySound, SOUNDKIT[t.sound] or t.sound) end
  if not (toast and toast:IsShown()) then showNext() end
  return true
end

function HUD:FlushToasts()
  if not (toast and toast:IsShown()) then showNext() end
end
SC.Layout:Builder("toast", function() if not toast then buildToast() end end)
