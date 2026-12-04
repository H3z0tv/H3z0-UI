-- Stormcall Bags: the windows (V11 "Stormlight", docs/v11/ART_DIRECTION.md;
-- earlier: "Field Kit with brass", docs/design/HYBRID.md). The same window class serves two windows:
--
--   bags   header (Bags/Bank tabs, character, capacity, gold, lock,
--          settings, close), search with the view switch, filter chips,
--          the content, footer (Sort, Sell junk at a merchant), resize grip
--   bank   the same, with bank tabs instead of chips; opens beside the bags
--          at the bank, or from the Bank tab (your last visit, marked saved)
--
-- Two ways to show the same bags:
--   slots     PHYSICAL: one block per real bag (Backpack, Bag 1-4, the reagent
--             bag, the keyring; at the banker each bank tab), every slot in
--             its real place, empty ones too. A tile is exactly one
--             (bag, slot): drop an item on it and it goes to that slot.
--   categories  VIRTUAL: the views below. Tiles are a presentation (items
--             grouped by Stormcall's advice), so their position is not a slot.
-- Categorised views:
--   sections  (default for existing users) sections packed into columns of five tiles. Each
--             section keeps its column unless that column grows two rows
--             taller than the shortest, so things don't jump about as
--             items come and go. Order is always the section order.
--   grid      every slot in bag order, empty ones included; search dims
--   list      rows: icon, name, type, item level, Stormcall's advice, value
-- Taller content scrolls with the mouse wheel (out of combat). Both
-- windows move, lock, scale and resize through Stormcall Layout, per
-- layout profile (and so per character).

local SC = H3z0UI_SB
local U = SC.U
local UI = SC.UI
local B = SC.Bags
local S = B.style
local K = SC.Kit

B.windows = {}

function B:TileSize() return B:Get("compact") and S.tileCompact or S.tile end
local function cell() return B:TileSize() + S.gap end
local function colW() return S.perSection * cell() - S.gap end
-- Section columns for a given inner width: as many default-width columns as fit, then each column widened (5 to 8 tiles a row) to use
-- what is left, so a wide window has no dead strip on the right. -> columns, tiles per row, column width
function B:SectionMetrics(inner)
  local cl = B:TileSize() + S.gap
  local base = S.perSection * cl - S.gap
  local cols = math.max(1, math.floor((inner + S.colGap) / (base + S.colGap)))
  local cw = (inner - (cols - 1) * S.colGap)
  local per = math.floor(((cw / cols) + S.gap) / cl + 0.0001)
  per = math.max(S.perSection, math.min(S.maxPerSection or 8, per))
  return cols, per, per * cl - S.gap
end
-- Section columns of the default window: three on a wide screen, two where three would take half of it.
function B:AutoColumns()
  local sw = tonumber(UIParent and UIParent.GetWidth and UIParent:GetWidth()) or 1920
  if sw >= 600 and sw < 1700 then return math.min(2, S.defaultColumns) end
  return S.defaultColumns
end
function B:DefaultWidth(cols)
  cols = cols or B:AutoColumns()
  return cols * colW() + (cols - 1) * S.colGap + 2 * S.pad
end

---------------------------------------------------------------------------
-- Size rules (all in the window's own units; pure, so they can be tested)
---------------------------------------------------------------------------
function B:MinSize()
  if B:Get("compact") then return S.minWCompact, S.minHCompact end
  return S.minW, S.minH
end
-- screenW, screenH: the screen in the window's units. left / top (optional): the window's left edge and top edge, from the
-- screen's left and bottom. The result always fits on screen from where the window is.
function B:ClampSize(width, height, screenW, screenH, left, top)
  local minW, minH = B:MinSize()
  local maxW = math.min(S.maxW, math.max(minW, screenW - 8 - math.max(0, left or 0)))
  local maxH = math.min(S.maxH, math.max(minH, (top and math.min(top, screenH) or screenH) - 8))
  return math.max(minW, math.min(maxW, tonumber(width) or minW)), math.max(minH, math.min(maxH, tonumber(height) or minH)), maxW, maxH
end
-- The screen in this window's units.
local function screenOf(w)
  local ratio = (w and w.GetEffectiveScale and tonumber(w:GetEffectiveScale()) or 1) / ((UIParent.GetEffectiveScale and tonumber(UIParent:GetEffectiveScale())) or 1)
  ratio = math.max(0.3, ratio)
  return (tonumber(UIParent.GetWidth and UIParent:GetWidth()) or 1024) / ratio, (tonumber(UIParent.GetHeight and UIParent:GetHeight()) or 768) / ratio, ratio
end
-- Pull a window back on screen (a smaller resolution, a larger UI scale). Out of combat only.
function B:ClampRect(l, t, width, height, screenW, screenH)
  l = math.max(0, math.min(l, screenW - width))
  t = math.max(height, math.min(t, screenH))
  return l, t
end

---------------------------------------------------------------------------
-- Building a window
---------------------------------------------------------------------------
local function build(kind)
  local key = kind == "bank" and "bankwindow" or "bags"
  local w = CreateFrame("Frame", kind == "bank" and "H3z0UISBBankFrame" or "H3z0UISBBagsFrame", UIParent)
  w.kind, w.key = kind, key
  w.state = { tab = kind, query = "", chip = nil, char = nil, scroll = 0 }
  w:SetFrameStrata("HIGH")
  w:SetClampedToScreen(true)
  w:EnableMouse(true)
  -- The shell's window (K.Frame: the ink field, the storm atmosphere at the head, the horizon seam, the L chamfer).
  if K.Frame then K.Frame(w) else K.Panel(w) end
  w:SetSize(B:DefaultWidth(), 400)

  local SL = SC.Stormlight

  -- Header
  w.tabs = K.Tabs(w, { { "bags", "Bags" }, { "bank", "Bank" } }, function(t) B:SwitchTab(w, t) end, K.c.brass)
  -- Identity by the module's glyph only (ART_DIRECTION rule 7: no module colour in chrome).
  w.icon = SL.Glyph(w, "bags", 20, "idle"); w.icon:SetPoint("TOPLEFT", S.pad + 2, -19)
  w.tabs:SetPoint("TOPLEFT", S.pad + 30, -12)
  local WHO_Y = 9   -- the name on the tabs' text line (owner 2026-11-15: it sat 2 units off the Bags/Bank labels)
  w.who = K.Text(w, "semi", 12.5, "tx2")
  w.who:SetPoint("BOTTOMLEFT", w.tabs, "BOTTOMRIGHT", 18, WHO_Y)
  -- The character name opens a menu of every character with saved bags (pick one directly; the current one is ticked).
  w.whoArrow = K.Tex(w, "I_down", "ARTWORK", K.c.tx3); w.whoArrow:SetSize(10, 10); w.whoArrow:SetPoint("LEFT", w.who, "RIGHT", 5, 0)
  w.whoBtn = CreateFrame("Button", nil, w)
  w.whoBtn:SetPoint("TOPLEFT", w.who, "TOPLEFT", -4, 5); w.whoBtn:SetPoint("BOTTOMRIGHT", w.whoArrow, "BOTTOMRIGHT", 4, -7)
  local function whoLit(on)
    local c = on and K.c.tx or (w.whoBase or K.c.tx2); w.who:SetTextColor(c[1], c[2], c[3])   -- (0.4.16: the resting colour says whose bags: class colour live, amber for a saved alt)
    local a = on and K.c.tx or K.c.tx3; w.whoArrow:SetVertexColor(a[1], a[2], a[3], 1)
  end
  w.whoBtn:SetScript("OnClick", function(self) B:CharacterMenu(w, self) end)
  w.whoBtn:SetScript("OnEnter", function(self) whoLit(true); if SC.Tip then SC.Tip.Label(self, "Show another character's bags", "top") end end)
  w.whoBtn:SetScript("OnLeave", function(self) whoLit(false); if SC.Tip then SC.Tip.Hide(self) end end)
  w.saved = CreateFrame("Frame", nil, w); w.saved:SetSize(10, 20)
  w.saved.bg = K.Slice(w.saved, "CutS", 9, "BACKGROUND", K.c.brassA); w.saved.bg:SetAllPoints()   -- (0.4.4: the chamfer, not a pill)
  w.saved.text = K.Text(w.saved, "semi", 12, { 0.937, 0.875, 0.733 }); w.saved.text:SetPoint("CENTER")
  w.saved:SetPoint("LEFT", w.whoArrow, "RIGHT", 8, 0); w.saved:Hide()
  -- 0.4.16 (owner picked the wrong character in the menu and took a saved snapshot for their live bags): live is marked, a saved alt is
  -- amber with its chip, and one click goes back to the character you are playing.
  w.liveTag = K.Text(w, "text", 11, "tx3"); w.liveTag:SetPoint("LEFT", w.whoArrow, "RIGHT", 8, 0); w.liveTag:SetText("live"); w.liveTag:Hide()
  w.back = K.Secondary(w, "Back", function() w.state.char = nil; B:RefreshWindow(w, true) end, 22)
  w.back:SetPoint("LEFT", w.saved, "RIGHT", 8, 0); w.back:Hide()
  w.close = K.IconButton(w, "close", 26, function() B:HideWindow(w) end)
  w.close:SetPoint("TOPRIGHT", -10, -12)
  w.gear = K.IconButton(w, "gear", 26, function() if SC.ShowTab then SC:ShowTab("bags") end end)
  w.gear:SetPoint("RIGHT", w.close, "LEFT", -2, 0)
  w.lock = K.IconButton(w, "unlock", 26, function() B:ToggleLock(w) end)
  w.lock:SetPoint("RIGHT", w.gear, "LEFT", -2, 0)
  -- Bag slots (owner report 2026-11-15): equip, swap and remove bags; at a banker, fill and buy the bank's bag slots (SlotBar.lua).
  w.slotsBtn = K.IconButton(w, "grid", 26, function() if B.ToggleSlotBar then B:ToggleSlotBar(w) end end)
  w.slotsBtn:SetPoint("RIGHT", w.lock, "LEFT", -2, 0)
  if w.slotsBtn.icon then w.slotsBtn.icon:Hide() end
  w.slotsBtn.glyph = SL.Glyph(w.slotsBtn, "bags", 15, "idle", "OVERLAY"); w.slotsBtn.glyph:SetPoint("CENTER")
  w.slotsBtn:HookScript("OnEnter", function(self)
    if SC.Tip then SC.Tip.Label(self, kind == "bank" and "Bank bag slots: fill or buy them" or "Bag slots: equip, swap or remove bags", "top") end
  end)
  w.slotsBtn:HookScript("OnLeave", function(self) if SC.Tip then SC.Tip.Hide(self) end end)
  -- Money is a figure on the field (the shell footer's GOLD figure): a tracked label and the amount. Something you read, not press.
  w.goldWell = CreateFrame("Frame", nil, w); w.goldWell:SetSize(110, 28)
  w.goldWell:SetPoint("BOTTOMLEFT", S.pad, (S.footerH - 28) / 2)   -- in the footer, left of the free-slot figure: the header belongs to the capacity gauge
  w.goldWell.label = SL.Label(w.goldWell, "Gold"); w.goldWell.label:SetPoint("LEFT", 0, 0)
  w.gold = K.Text(w.goldWell, "semi", 14, "tx", "RIGHT")
  w.gold:SetPoint("RIGHT", w.goldWell, "RIGHT", 0, 0)

  -- Search and views
  w.field = K.Field(w, "Search, try #sell", function(t) w.state.query = t; w.state.scroll = 0; B:RefreshWindow(w) end, K.c.brass)
  w.field:SetPoint("TOPLEFT", S.pad, -S.headerH)
  -- The field is the Kit's void well (K.Field): a stormlight rim while it has focus (ART_DIRECTION: storm .85 on focus), gold while it holds a
  -- search (yours), slate at rest.
  if w.field.HookScript then
    w.field:HookScript("OnEditFocusGained", function(f) f.edge:SetVertexColor(K.p.tide[1], K.p.tide[2], K.p.tide[3], 1); f.edge:SetAlpha(0.85) end)
    w.field:HookScript("OnEditFocusLost", function(f)
      local on = (f:GetText() or "") ~= ""
      local c, a = on and K.p.gold or K.p.steel, on and 0.55 or 0.22
      f.edge:SetVertexColor(c[1], c[2], c[3], 1); f.edge:SetAlpha(a)
    end)
  end
  -- One layout switch: Exact slots (every tile is one real bag slot) | Sections | Packed grid | List (these three are grouped views: a tile
  -- is not a slot there). The long labels say what each does; a narrow window gets the short ones, or the switch on its own row.
  w.mode = B.TextSegmented(w, {
    { "slots", "Exact slots", "Slots", "Real bag slots, empty ones too, in bag order. A drop lands in exactly that slot, swaps, or is refused with a reason." },
    { "sections", "Sections", "Sections", "Items grouped by advice, empty slots hidden. A drop swaps or stacks with the item under it, or takes a free slot; the toast says where." },
    { "grid", "Grid", "Grid", "Every slot in one grid, empty ones too, like one big bag. Drag an item onto any tile: it lands exactly there, or swaps with the item on it, and stays where you put it." },
    { "list", "List", "List", "One row per item with item advice and value." },
  }, function(v) B:SetView(v) end)
  w.mode:SetPoint("TOPRIGHT", -S.pad, -S.headerH)
  w.field:SetPoint("RIGHT", w.mode, "LEFT", -8, 0)

  -- Chips (bags) or bank tabs (bank)
  w.chips, w.bankTabs = {}, false
  w.hint = K.Text(w, "text", 12, "tx3", "RIGHT")
  w.hint:SetPoint("TOPRIGHT", -S.pad, -(S.headerH + S.fieldH + 15))
  -- List view: switch between comfortable and compact rows.
  w.density = CreateFrame("Button", nil, w)
  w.density:SetSize(140, 22); w.density:SetPoint("TOPRIGHT", -S.pad, -(S.headerH + S.fieldH + 12))
  w.density.text = K.Text(w.density, "semi", 12, "tx2", "RIGHT"); w.density.text:SetPoint("RIGHT")
  w.density:SetScript("OnClick", function() B:Set("listDensity", B:Get("listDensity") == "compact" and "comfortable" or "compact") end)
  w.density:Hide()
  if kind == "bags" then
    for i, c in ipairs(B.chips) do
      local chip = B.Chip(w, c.label, c.color, function() B:ToggleChip(w, c.tag) end)
      chip.tag = c.tag
      w.chips[i] = chip
    end
    w.hint:SetText("Alt-click an item to inspect")
  else
    w.bankTabs = {}
    for i = 1, 9 do
      -- A tab chip shows just that tab; clicking it again shows them all.
      local t = B.Chip(w, "Tab " .. i, nil, function() w.state.bankTab = (w.state.bankTab ~= i) and i or nil; w.state.scroll = 0; B:RefreshWindow(w) end)
      t.dot:Hide(); t.count:SetText(""); t.label:ClearAllPoints(); t.label:SetPoint("CENTER")
      t:SetWidth(54); t:Hide()
      w.bankTabs[i] = t
    end
    w.hint:SetText("Bank bag slots: the bag button up top")
  end

  -- Content
  w.body = CreateFrame("Frame", nil, w)
  w.body:SetPoint("TOPLEFT", S.pad, -(S.headerH + S.fieldH + S.chipsH + 8))
  w.body:EnableMouseWheel(true)
  w.body:SetScript("OnMouseWheel", function(_, delta)
    if InCombatLockdown() then return end
    w.state.scroll = math.max(0, w.state.scroll - delta * (S.tile + S.gap) * 2)
    B:ScrollWindow(w)
  end)
  w.tiles, w.labels, w.rows = {}, {}, {}
  w.colOf, w.laidOut, w.fitWidth, w.fullViewH = {}, false, false, false
  w.liveW, w.liveH, w.sizing, w.sig, w.slotsFallback, w.tmpW, w.tmpH = false, false, false, false, false, false, false   -- (set here so a read never finds a method of the same name)
  w.empty = K.Text(w.body, "text", 14, "tx3"); w.empty:Hide()
  -- V11: content sits on the window's field (no section plates, no well behind the grid or the list); w.plates stays an empty pool.
  w.plates = {}
  w.contentWell = B.Well(w, -4); w.contentWell:SetShown(false)

  -- Footer: the slot gauge (K.Cells) with its readout on the left; Sort (secondary) and Sell junk (primary, at a merchant) on the right.
  w.rule = K.Rule(w); w.rule:SetPoint("BOTTOMLEFT", S.pad, S.footerH); w.rule:SetPoint("BOTTOMRIGHT", -S.pad, S.footerH)
  -- The capacity readout lives in the header (a glossy bar with a leading edge, the count above it); the footer keeps the free-slot note.
  w.capBar = B.CapBar(w, 116, 6)
  w.capBar:SetPoint("RIGHT", w.slotsBtn, "LEFT", -16, -8)
  w.cap = K.Text(w, "bold", 13, "tx", "LEFT")
  w.cap:SetPoint("BOTTOMLEFT", w.capBar, "TOPLEFT", 1, 3)
  w.note = K.Text(w, "semi", 13, "tx2"); w.note:SetPoint("LEFT", w.goldWell, "RIGHT", 22, 0)
  -- Sort is the primary action (gold) unless there is junk to sell at a merchant: then Sell junk is, and Sort steps back to secondary.
  -- (these two lines are the base's, guarded by the source tests; the look is applied below)
  w.sort = K.Secondary(w, "Sort", function() B:SortBags(w) end, 30); w.sort:SetPoint("BOTTOMRIGHT", -S.pad - 8, (S.footerH - 30) / 2)
  w.sell = K.Action(w, "Sell junk", function() B:SellJunk() end); w.sell:SetHeight(30); w.sell:SetPoint("RIGHT", w.sort, "LEFT", -8, 0); w.sell:Hide()
  -- Sort is the primary action (gold) unless there is junk to sell at a merchant: then Sell junk is, and Sort steps back to secondary.
  w.sort:SetHeight(34); w.sort:ClearAllPoints(); w.sort:SetPoint("BOTTOMRIGHT", -S.pad - 6, (S.footerH - 34) / 2)
  w.sort.kind = "primary"; w.sort:Repaint()
  w.sell:SetHeight(34); w.sell:ClearAllPoints(); w.sell:SetPoint("RIGHT", w.sort, "LEFT", -10, 0)
  -- The way to the game's own bank window (purchases and anything Stormcall's window does not replace), this visit only.
  if kind == "bank" then
    w.blizzBank = K.Secondary(w, "Blizzard bank", function() B:UseBlizzardBank() end, 30)
    w.blizzBank:SetPoint("RIGHT", w.sort, "LEFT", -10, 0)
    local tip = "Show the game's own bank window instead of this one (until you leave the banker). The Bank tab in your bags brings this window back. Turn it on for good in the Bags settings."
    w.blizzBank:HookScript("OnEnter", function(self) if SC.Tip then SC.Tip.Show(self, { title = "Blizzard bank", lines = { tip }, sides = { "top" } }) end end)
    w.blizzBank:HookScript("OnLeave", function(self) if SC.Tip then SC.Tip.Hide(self) end end)
    w.blizzBank:Hide()
    w.sell:ClearAllPoints(); w.sell:SetPoint("RIGHT", w.blizzBank, "LEFT", -10, 0)
  end
  -- Messages (where an item went, why a move was refused): wrapped, never cut, above the footer, until they fade or are clicked.
  w.toast = CreateFrame("Button", nil, w)
  w.toast:SetPoint("BOTTOMLEFT", S.pad, S.footerH + 8); w.toast:SetPoint("BOTTOMRIGHT", -S.pad, S.footerH + 8)
  w.toast:SetHeight(34); w.toast:SetFrameLevel((tonumber(w:GetFrameLevel()) or 1) + 40)
  w.toast.well = B.Well(w.toast, -3); w.toast.well:Place(w.toast, 0, 0, 0, 0)
  w.toast.bar = K.Tex(w.toast, nil, "ARTWORK", K.c.brass); w.toast.bar:SetWidth(3); w.toast.bar:SetPoint("TOPLEFT", 5, -6); w.toast.bar:SetPoint("BOTTOMLEFT", 5, 6)
  w.toast.text = K.Text(w.toast, "text", 12.5, "tx"); w.toast.text:SetPoint("TOPLEFT", 16, -9)
  if w.toast.text.SetWordWrap then w.toast.text:SetWordWrap(true) end
  if w.toast.text.SetJustifyV then w.toast.text:SetJustifyV("TOP") end
  w.toast:SetScript("OnClick", function() B.moveNote = nil; w.toast:Hide() end)
  w.toast:Hide()
  B:BuildSizer(w)
  if w.SetResizable then w:SetResizable(true) end
  if w.SetResizeBounds then w:SetResizeBounds(S.minW, S.minH, S.maxW, S.maxH) end
  function w:IsLocked() return SC.Layout and SC.Layout.Locked and SC.Layout:Locked(self.key) end

  w:Hide()
  local default = kind == "bank" and { "TOPRIGHT", UIParent, "TOPRIGHT", -900, -120 } or { "BOTTOMRIGHT", UIParent, "BOTTOMRIGHT", -60, 100 }
  UI.Movable(w, key, default, { group = "bags", contextual = false })
  if UISpecialFrames then table.insert(UISpecialFrames, w:GetName()) end
  B.windows[kind] = w
  return w
end

function B:Win(kind)
  kind = kind or "bags"
  return B.windows[kind] or build(kind)
end
-- Older callers: the bags window and its state.
function B:Window() return B:Win("bags") end
B.state = setmetatable({}, { __index = function(_, k) return B:Win("bags").state[k] end,
  __newindex = function(_, k, v) B:Win("bags").state[k] = v end })

---------------------------------------------------------------------------
-- Pools
---------------------------------------------------------------------------
local function tile(w, i)
  local t = w.tiles[i]
  if not t then
    -- Never create buttons in combat (the template is protected): the
    -- pool is filled ahead of time by B:Prepare.
    if InCombatLockdown() then B.dirty = true; return nil end
    t = B:NewTile(w.body, i); w.tiles[i] = t
  end
  return t
end
function B:EnsureTiles(n, kind)
  local w = B:Win(kind)
  for i = #w.tiles + 1, n do if not tile(w, i) then break end end
  return #w.tiles
end

local function label(w, i)
  local l = w.labels[i]
  if not l then
    l = {}
    -- Section label (SL.Section's language): a 3-unit signal key only where the section is a signal, the tracked-caps label, the count as
    -- a numeral, a slate hairline from the count to the column's edge. (l.cbg is the M9 count pill, kept hidden for older readers.)
    l.key = K.Tex(w.body, nil, "ARTWORK"); l.key:SetSize(3, 11)
    l.text = SC.Stormlight.Label(w.body, "", "tertiary", 11.5)
    l.cbg = K.Tex(w.body, "Pill", "ARTWORK", { 1, 1, 1, 0 }); l.cbg:SetHeight(16); l.cbg:Hide()
    l.count = K.Text(w.body, "semi", 12, "tx2", "LEFT")
    l.rule = SC.Stormlight.Hairline(w.body, 0.14, "ARTWORK")
    w.labels[i] = l
  end
  return l
end

local function row(w, i)
  local r = w.rows[i]
  if not r then
    r = CreateFrame("Frame", nil, w.body)
    r:SetHeight(S.rowH)
    r.stripe = SC.Stormlight.Hairline(r, 0.08); r.stripe:SetPoint("BOTTOMLEFT", 0, 0); r.stripe:SetPoint("BOTTOMRIGHT", 0, 0)   -- rows on the field: a hairline under each
    r.name = K.Text(r, "semi", 13.5, "tx")
    if r.name.SetWordWrap then r.name:SetWordWrap(false) end   -- one line; a long name is cut with "..."
    r.kind = K.Text(r, "text", 12, "tx3")
    r.ilvl = K.Text(r, "semi", 13.5, "tx2", "RIGHT")
    r.dot = K.Tex(r, "Pill", "ARTWORK"); r.dot:SetSize(6, 6)
    r.say = K.Text(r, "text", 13.5, "tx2")
    r.val = K.Text(r, "semi", 13.5, "tx2", "RIGHT")
    w.rows[i] = r
  end
  return r
end

local function hideFrom(list, n, fn) for i = n, #list do fn(list[i]) end end

---------------------------------------------------------------------------
-- What a window shows
---------------------------------------------------------------------------
-- Live report: at a vendor, new items "auto-sorted" into other sections
-- after a moment (the game stops calling them new, or their advice changes),
-- and you sold the wrong thing. While a window is open each item keeps the
-- section it first had; items that arrive meanwhile get one when they
-- arrive and keep it too. Reopening the window or pressing Sort starts over.
function B:HoldSections(state, items)
  if B:Get("holdWhileOpen") == false then state.held = nil return end
  local held = state.held
  if not held then held = {}; state.held = held end
  for _, it in ipairs(items) do
    local key = tostring(it.itemID) .. "|" .. tostring(it.link or "")
    local section = held[key]
    if section == nil then held[key] = it.section else it.section = section end
  end
end
function B:ReleaseHold(w)
  if w and w.state then w.state.held = nil end
end

function B:Items(state)
  state = state or B:Win("bags").state
  local me = B.charKey()
  if state.char and state.char ~= me then
    local items, when, total, free = B:Saved(state.char, state.tab)
    return items or {}, total, free, when, true
  end
  if state.tab == "bank" and not B.bankOpen then
    local items, when, total, free = B:Saved(me, "bank")
    return items or {}, total, free, when, true
  end
  local items, total, free = B:Scan(state.tab == "bank")
  B:HoldSections(state, items)
  return items, total, free, nil, false
end

-- The search, the active chip and (bank) the chosen tab together.
function B:WindowMatcher(w)
  local q = w.state.query or ""
  if w.state.chip then q = w.state.chip .. " " .. q end
  local m, searching = B:Matcher(q), q:match("%S") ~= nil
  local bag = w.kind == "bank" and w.state.bankTab and B.BANKTABS[w.state.bankTab]
  if bag then return function(it) return it.bag == bag and m(it) end, true end
  return m, searching
end

-- Stormcall's advice in a few words (list view).
function B:Advice(it)
  local rec = it.rec
  if it.quality == 0 then return "Junk", K.c.tx3 end
  if not rec then return "", K.c.tx3 end
  local first = rec.reason and rec.reason:match("^[^.]+") or ""
  if rec.action == "equip" then return first, K.c.pos end
  first = first:gsub(" %(other talents%)", ""):gsub(" %(plan%)", "")
  if rec.action == "spec" or rec.action == "hold" then return first ~= "" and first or "Kept", K.c.brass end
  if rec.action == "vendor" or rec.action == "auction" then return "Not wanted · sell", K.c.cau end
  if rec.action == "bank" or rec.action == "enchanter" or rec.action == "crafter" then return "Send to " .. tostring(rec.to or "your alt"), K.p.tide end
  if rec.action == "profession" then return first, K.c.tx2 end
  if rec.action == "quest" then return "Quest item", K.c.tx3 end
  if rec.action == "keep" then return first, K.c.tx3 end
  return "", K.c.tx3
end

---------------------------------------------------------------------------
-- Layout passes
---------------------------------------------------------------------------
local function packSections(w, groups, match, cols, per, cw)
  local heights = {}
  for i = 1, cols do heights[i] = 0 end
  local placed = {}
  for _, g in ipairs(groups) do
    local vis = {}
    for _, it in ipairs(g.items) do if match(it) then table.insert(vis, it) end end
    if #vis > 0 then
      local h = S.labelH + math.ceil(#vis / per) * cell() - S.gap
      local short = 1
      for i = 2, cols do if heights[i] < heights[short] then short = i end end
      -- Stay in last time's column unless it's now two rows taller than the shortest.
      local prev = w.colOf[g.id]
      local c = (prev and prev <= cols and heights[prev] - heights[short] <= 2 * cell()) and prev or short
      w.colOf[g.id] = c
      table.insert(placed, { g = g, vis = vis, x = (c - 1) * (cw + S.colGap), y = heights[c], h = h })
      heights[c] = heights[c] + h + S.secGap
    end
  end
  local H = 0
  for i = 1, cols do H = math.max(H, heights[i] - S.secGap) end
  return placed, math.max(0, H)
end

-- In combat the item buttons can't be moved, shown or re-pointed, so each
-- one keeps its place and is repainted from its own bag slot (a search
-- dims instead of hiding). The full layout runs when combat ends.
function B:RepaintInPlace(w)
  B.dirty = true
  local items, total, free, _, saved = B:Items(w.state)
  local at = {}
  for _, it in ipairs(items) do if it.bag and not saved then at[it.bag .. ":" .. it.slot] = it end end
  local match, searching = B:WindowMatcher(w)
  for _, t in ipairs(w.tiles) do
    local where = rawget(t, "where")
    if where then
      local now = at[where[1] .. ":" .. where[2]]
      B:Paint(t, now, searching and now and not match(now), nil, { inPlace = true })
      t.where = where
    end
  end
  if not rawget(w, "laidOut") then
    w.empty:SetText("Your bags fill in when combat ends."); w.empty:ClearAllPoints(); w.empty:SetPoint("TOPLEFT", 0, -4); w.empty:Show()
  end
  w.gold:SetText(K.Money(U.Num(GetMoney()) or 0))
  if total and total > 0 then w.cap:SetText((total - (free or 0)) .. " / " .. total); w.capBar:SetValue((total - (free or 0)) / total) end
  if w.sort.SetEnabled then w.sort:SetEnabled(false) end
end

-- Packed grid in your own order (owner report 2026-11-15: "I cannot drag and drop the shadowgem into the last slot, it doesnt place it
-- exactly where I want it"). The grid used to be re-sorted by bag position after every move, so an item dropped on the free tile at the
-- end showed up wherever its new real slot fell. Now the grid remembers its order by real slot (per character, bags and bank apart):
-- an item dropped on another swaps places with it there (the game's own swap); one dropped on a free tile, or newly looted, joins the end;
-- an item that leaves a slot leaves the order. Nothing extra is moved: the game's own drop does the moving, the order only follows it.
-- Sort resets it to bag order. A saved snapshot (another character, the bank away from the banker) is shown in bag order.
local function bagOrder(a, b) if a.bag ~= b.bag then return (a.bag or 0) < (b.bag or 0) end return (a.slot or 0) < (b.slot or 0) end
function B:GridOrder(items, kind, saved)
  local list = {}
  for _, it in ipairs(items or {}) do list[#list + 1] = it end
  table.sort(list, bagOrder)
  if saved or not SC.cdb then return list end
  kind = kind or "bags"
  SC.cdb.bagGridOrder = type(SC.cdb.bagGridOrder) == "table" and SC.cdb.bagGridOrder or {}
  local ord = SC.cdb.bagGridOrder[kind] or {}
  local byKey = {}
  for _, it in ipairs(list) do if it.bag and it.slot then byKey[it.bag .. ":" .. it.slot] = it end end
  local out, used, keep = {}, {}, {}
  for _, k in ipairs(ord) do
    local it = byKey[k]
    if it and not used[k] then used[k] = true; out[#out + 1] = it; keep[#keep + 1] = k end
  end
  for _, it in ipairs(list) do
    local k = it.bag and it.slot and (it.bag .. ":" .. it.slot)
    if not (k and used[k]) then if k then used[k] = true; keep[#keep + 1] = k end; out[#out + 1] = it end
  end
  SC.cdb.bagGridOrder[kind] = keep
  return out
end
function B:ResetGridOrder(kind)
  if SC.cdb and type(SC.cdb.bagGridOrder) == "table" then SC.cdb.bagGridOrder[kind or "bags"] = nil end
end

-- Scrolling: the content laid out by the last RefreshWindow is moved and shown or hidden by what is in view, nothing is rebuilt.
-- (Each wheel notch used to read every bag, sort, lay out and paint the whole window again: the stutter while scrolling.)
function B:ScrollWindow(w)
  local L = w and w.lastLayout
  if not L then return B:RefreshWindow(w) end
  local st = w.state
  local viewH = L.viewH
  st.scroll = math.max(0, math.min(st.scroll or 0, L.contentH - viewH))
  local off = st.scroll
  if off == w.lastOff then return end
  w.lastOff = off
  local function visible(y, h) return y - off >= -1 and y - off + h <= viewH + 1 end
  local combat = InCombatLockdown()
  for _, p in ipairs(L.tiles) do
    if not combat then
      p.t:ClearAllPoints()
      p.t:SetPoint("TOPLEFT", w.body, "TOPLEFT", p.x, -(p.y - off))
      p.t:SetShown(visible(p.y, p.h))
    end
  end
  for i = 1, L.nLabel do
    local l = w.labels[i]
    if l and l.sx then
      local y0 = -(l.y - off)
      l.key:ClearAllPoints(); l.key:SetPoint("TOPLEFT", w.body, "TOPLEFT", l.sx, y0 - 3)
      l.text:ClearAllPoints(); l.text:SetPoint("TOPLEFT", w.body, "TOPLEFT", l.sx + l.stx, y0 - 1)
      l.count:ClearAllPoints(); l.count:SetPoint("TOPLEFT", w.body, "TOPLEFT", l.sx + l.stx + l.stw + 8, y0 - 1)
      l.rule:ClearAllPoints()
      l.rule:SetPoint("TOPLEFT", w.body, "TOPLEFT", l.sx + l.stx + l.stw + 8 + l.scw + 10, y0 - 7)
      l.rule:SetPoint("TOPRIGHT", w.body, "TOPLEFT", l.sx + l.slw, y0 - 7)
      local vis = visible(l.y, 18)
      l.key:SetShown(vis and l.skey); l.text:SetShown(vis); l.count:SetShown(vis)
      l.rule:SetShown(vis and l.stw + 8 + l.scw + 10 + l.stx < l.slw - 8)
    end
  end
  for i = 1, L.nRow do
    local r = w.rows[i]
    if r then
      r:ClearAllPoints(); r:SetPoint("TOPLEFT", w.body, "TOPLEFT", 0, -(r.y - off))
      r:SetShown(visible(r.y, L.rh))
    end
  end
end

function B:RefreshWindow(w, force)
  if not (w and (force or w:IsShown())) then return end
  if InCombatLockdown() then return B:RepaintInPlace(w) end
  local st = w.state
  local items, total, free, savedAt, saved = B:Items(st)
  w.lastItems = items
  if w.kind == "bags" then B.lastItems = items end
  local match, searching = B:WindowMatcher(w)
  local view = B:Get("view")
  if view ~= "slots" and view ~= "grid" and view ~= "list" then view = "sections" end
  -- Saved snapshots (another character, the bank away from the banker) remember what they held, not where: shown as categories.
  local slotsFallback = view == "slots" and saved
  if slotsFallback then view = (B:Get("catView") == "grid" or B:Get("catView") == "list") and B:Get("catView") or "sections" end
  w.slotsFallback = slotsFallback and true or false
  local compact = B:Get("compact") and true or false
  local lay = SC.Layout and SC.Layout.Get and SC.Layout:Get(w.key) or {}
  local sW, sH = screenOf(w)
  local width = w.liveW or w.tmpW or w.fitWidth or lay.width or B:DefaultWidth()
  width = select(1, B:ClampSize(width, S.minH, sW, sH))
  local inner = width - 2 * S.pad
  local chipsH = compact and 0 or S.chipsH
  local cols, per, cw = B:SectionMetrics(inner)
  -- The layout switch: long labels when there is room, short ones when not; on its own row when even those would squeeze the search.
  local modeW = w.mode:SetShort(inner < 700)
  local stack = inner - modeW - 8 < 200
  local extraH = stack and 36 or 0
  local topY = S.headerH + S.fieldH + chipsH + extraH + 8
  w.mode:ClearAllPoints(); w.field:ClearAllPoints()
  w.field:SetPoint("TOPLEFT", S.pad, -S.headerH)
  if stack then
    w.mode:SetPoint("TOPLEFT", S.pad, -(S.headerH + S.fieldH + 2)); w.field:SetPoint("TOPRIGHT", -S.pad, -S.headerH)
  else
    w.mode:SetPoint("TOPRIGHT", -S.pad, -S.headerH); w.field:SetPoint("RIGHT", w.mode, "LEFT", -8, 0)
  end
  local cl = cell()
  local placedTiles, nTile, nLabel, nRow, shown = {}, 0, 0, 0, 0
  local contentH = 0
  local freeBlock, plated = nil, {}

  local sel = B.inspected
  local function putTile(it, x, y, dim, opts)
    if sel and it and sel.bag == it.bag and sel.slot == it.slot and not it.saved then opts = opts or {}; opts.selected = true end
    opts = opts or {}
    opts.size = opts.size or B:TileSize()
    local t = tile(w, nTile + 1)
    if not t then return end
    nTile = nTile + 1
    table.insert(placedTiles, { t = t, x = x, y = y, h = opts.size })
    B:Paint(t, it, dim, w.body, opts)
  end

  local slotBlocks
  if view == "slots" then
    -- Physical: one block per real bag, every slot where it really is (empty ones included).
    local gcols = math.max(1, math.floor((inner + S.gap) / cl))
    slotBlocks = B:SlotBlocks(w.kind == "bank", items)
    local y = 0
    for _, blk in ipairs(slotBlocks) do
      if not (w.kind == "bank" and st.bankTab and B.BANKTABS[st.bankTab] ~= blk.bag) then
        nLabel = nLabel + 1
        local l = label(w, nLabel)
        l.x, l.y, l.w = 0, y, inner
        l.g = { id = "bag:" .. blk.bag, label = blk.name .. (blk.special and " (special)" or ""), rgb = blk.special and K.c.gold or nil }
        l.n = blk.used .. "/" .. blk.size
        for slot = 1, blk.size do
          local it = blk.slots[slot]
          local ok = it and match(it)
          if ok then shown = shown + 1 end
          putTile(it or nil, ((slot - 1) % gcols) * cl, y + S.labelH + math.floor((slot - 1) / gcols) * cl, searching and it and not ok,
            (not it) and { emptyBag = blk.bag, emptySlot = slot, physical = true } or nil)
        end
        local h = S.labelH + math.ceil(blk.size / gcols) * cl - S.gap
        table.insert(plated, { x = 0, y = y, w = inner, h = h, id = "bag:" .. blk.bag })
        y = y + h + S.secGap
      end
    end
    contentH = math.max(0, y - S.secGap)
  elseif view == "grid" and not saved then
    -- One grid of every slot your normal bags have, empty ones too, bag after bag (one big bag): drag an item onto any tile and it
    -- lands exactly in that slot, or swaps with the item there. Nothing is reordered by itself, so the item stays where you put it.
    -- Bags that only take one kind of item (the reagent bag, a quiver, a soul or profession bag) are not part of it: each comes
    -- under the grid with its own name, so an empty tile in the grid always takes any item.
    local gcols = math.max(1, math.floor((inner + S.gap) / cl))
    local main, special = {}, {}
    for _, blk in ipairs(B:SlotBlocks(w.kind == "bank", items)) do
      if blk.bag ~= B.KEYRING and not (w.kind == "bank" and st.bankTab and B.BANKTABS[st.bankTab] ~= blk.bag) then
        if blk.special or blk.bag == B.REAGENT then special[#special + 1] = blk else main[#main + 1] = blk end
      end
    end
    local function tiles(blk, i, y0)
      for slot = 1, blk.size do
        local it = blk.slots[slot]
        local ok = it and match(it)
        if ok then shown = shown + 1 end
        putTile(it or nil, (i % gcols) * cl, y0 + math.floor(i / gcols) * cl, searching and it and not ok,
          (not it) and { emptyBag = blk.bag, emptySlot = slot, physical = true } or nil)
        i = i + 1
      end
      return i
    end
    local i = 0
    for _, blk in ipairs(main) do i = tiles(blk, i, 0) end
    local y = i > 0 and (math.ceil(i / gcols) * cl - S.gap) or 0
    for _, blk in ipairs(special) do
      if y > 0 then y = y + S.secGap end
      nLabel = nLabel + 1
      local l = label(w, nLabel)
      l.x, l.y, l.w = 0, y, inner
      l.g = { id = "bag:" .. blk.bag, label = blk.name .. (blk.bag == B.REAGENT and "" or " (only its own kind of item)"), rgb = K.c.gold }
      l.n = blk.used .. "/" .. blk.size
      local n = tiles(blk, 0, y + S.labelH)
      y = y + S.labelH + math.ceil(math.max(1, n) / gcols) * cl - S.gap
    end
    contentH = y
  elseif view == "grid" then
    -- a saved snapshot (another character, the bank away from the banker) knows what it held, not where: packed, in bag order
    local gcols = math.max(1, math.floor((inner + S.gap) / cl))
    local list = B:GridOrder(items, w.kind, saved)
    local n = #list + (saved and 0 or (free or 0))   -- (a saved snapshot has no free tiles to drop on)
    for i = 1, n do
      local it = list[i]
      local ok = it and match(it)
      if ok then shown = shown + 1 end
      -- A free tile is a real free slot (so an item can be dropped on it, or a
      -- split stack put there); a saved or other character's view has none.
      local eo
      if not it and not saved and B.emptySlots then
        local e = B.emptySlots[i - #list]
        if e then eo = { emptyBag = e[1], emptySlot = e[2] } end
      end
      putTile(it, ((i - 1) % gcols) * cl, math.floor((i - 1) / gcols) * cl, searching and it and not ok, eo)
    end
    contentH = math.ceil(math.max(1, n) / gcols) * cl - S.gap
  elseif view == "list" then
    local y = 0
    local rh, ic = S.rowH, S.listIcon
    if B:Get("listDensity") == "compact" then rh, ic = S.rowHCompact, S.listIconCompact end
    for _, g in ipairs(B:Group(items)) do
      local vis = {}
      for _, it in ipairs(g.items) do if match(it) then table.insert(vis, it) end end
      if #vis > 0 then
        nLabel = nLabel + 1
        local l = label(w, nLabel)
        l.y, l.x, l.g, l.n, l.w = y, 0, g, #vis, inner
        y = y + S.labelH
        for _, it in ipairs(vis) do
          shown = shown + 1
          nRow = nRow + 1
          local r = row(w, nRow)
          r.y, r.it = y, it
          putTile(it, 4, y + (rh - ic) / 2, false, { size = ic, noIlvl = true })
          y = y + rh
        end
        y = y + (rh == S.rowH and 8 or 4)
      end
    end
    contentH = math.max(0, y - (rh == S.rowH and 8 or 4))
  else
    local placed, H = packSections(w, B:Group(items), match, cols, per, cw)
    for _, p in ipairs(placed) do
      table.insert(plated, { x = p.x, y = p.y, w = cw, h = p.h, id = p.g and p.g.id, rgb = p.g and p.g.rgb })
      nLabel = nLabel + 1
      local l = label(w, nLabel)
      l.x, l.y, l.g, l.n, l.w = p.x, p.y, p.g, #p.vis, cw
      for i, it in ipairs(p.vis) do
        shown = shown + 1
        putTile(it, p.x + ((i - 1) % per) * cl, p.y + S.labelH + math.floor((i - 1) / per) * cl, false)
      end
    end
    contentH = H
    -- Free space: real free slots, so a split stack or a dragged item has a
    -- place to land. One row of them, with the full count in the heading.
    if not saved and not searching and B.emptySlots and #B.emptySlots > 0 then
      local gcols = math.max(1, math.floor((inner + S.gap) / cl))
      local nFree = math.min(#B.emptySlots, gcols)
      local y0 = H + (H > 0 and S.secGap or 0)
      nLabel = nLabel + 1
      local l = label(w, nLabel)
      l.x, l.y, l.g, l.n, l.w = 0, y0, { id = "free", label = "Free space" }, #B.emptySlots, inner
      freeBlock = { y = y0, h = S.labelH + cl - S.gap }
      for i = 1, nFree do
        local e = B.emptySlots[i]
        putTile(nil, (i - 1) * cl, y0 + S.labelH, false, { emptyBag = e[1], emptySlot = e[2] })
      end
      contentH = y0 + S.labelH + cl - S.gap
    end
  end

  -- Viewport: as tall as the content, up to most of the screen; scroll the rest.
  local screenH = sH
  local chrome = topY + S.footerH + 14
  -- Before the player ever resized by hand the saved height is only a ceiling (the window fits its content, as it always did);
  -- after that it is the height they chose, kept even when the content is shorter.
  local handH = (w.liveH or w.tmpH or (B:Get("fixedHeight") and lay.height)) and true or false
  local wantH = w.liveH or w.tmpH or lay.height
  local minW0, minH = B:MinSize()
  if w.SetResizeBounds then w:SetResizeBounds(minW0, minH, S.maxW, S.maxH) end   -- (the engine's own limit too, for any other way of sizing)
  local maxView = math.max(60, math.min(wantH or screenH * 0.86, screenH - 24) - chrome)
  if handH then maxView = math.max(minH - chrome, maxView) end
  local viewH = handH and maxView or math.min(contentH, maxView)
  -- While a search or chip filters, keep the window's height so it doesn't jump.
  if not handH then
    if searching then viewH = math.max(viewH, math.min(w.fullViewH or viewH, maxView)) else w.fullViewH = viewH end
  end
  st.scroll = math.max(0, math.min(st.scroll or 0, contentH - viewH))
  local off = st.scroll
  w.lastOff = off
  local function visible(y, h) return y - off >= -1 and y - off + h <= viewH + 1 end

  for _, p in ipairs(placedTiles) do
    p.t:ClearAllPoints()
    p.t:SetPoint("TOPLEFT", w.body, "TOPLEFT", p.x, -(p.y - off))
    if not visible(p.y, p.h) and not InCombatLockdown() then p.t:Hide() end
  end
  for i = 1, nLabel do
    local l = w.labels[i]
    local id = l.g.id or ""
    local c = l.g.rgb or B.sectionKey[id] or (id:find("^custom:") and K.p.gold) or nil
    local lw = l.w or colW()
    local y0 = -(l.y - off)
    local tx = c and 9 or 0
    if c then l.key:SetVertexColor(c[1], c[2], c[3], 1) end
    l.key:ClearAllPoints(); l.key:SetPoint("TOPLEFT", w.body, "TOPLEFT", l.x, y0 - 3)
    l.count:SetText(tostring(l.n))
    local cw2 = math.max(10, (tonumber(l.count:GetStringWidth()) or 8) + 2)
    l.text:SetLabel(l.g.label); l.text:ClearAllPoints(); l.text:SetPoint("TOPLEFT", w.body, "TOPLEFT", l.x + tx, y0 - 1)
    l.text:SetWidth(math.max(40, lw - tx - cw2 - 24))
    local textW = math.min(tonumber(l.text:GetStringWidth()) or 60, l.text:GetWidth() or 60)
    l.count:ClearAllPoints(); l.count:SetPoint("TOPLEFT", w.body, "TOPLEFT", l.x + tx + textW + 8, y0 - 1); l.count:SetWidth(cw2)   -- on the label's line (same face and size; owner 2026-11-15)
    l.rule:ClearAllPoints(); l.rule:SetPoint("TOPLEFT", w.body, "TOPLEFT", l.x + tx + textW + 8 + cw2 + 10, y0 - 7); l.rule:SetPoint("TOPRIGHT", w.body, "TOPLEFT", l.x + lw, y0 - 7)
    local vis = visible(l.y, 18)
    l.key:SetShown(vis and c ~= nil); l.text:SetShown(vis); l.count:SetShown(vis); l.cbg:Hide(); l.rule:SetShown(vis and textW + 8 + cw2 + 10 + tx < lw - 8)
    l.sx, l.stx, l.stw, l.scw, l.slw, l.skey = l.x, tx, textW, cw2, lw, c ~= nil   -- for a scroll without a new layout
  end
  -- Surfaces: none. V11 puts every view on the window's field; groups are told apart by their labels and hairlines, not by plates.
  w.body:ClearAllPoints(); w.body:SetPoint("TOPLEFT", S.pad, -topY)
  w.contentWell:SetShown(false)
  local nPlate = 0
  hideFrom(w.plates, nPlate + 1, function(pl) pl:SetShown(false) end)
  local compactRows = B:Get("listDensity") == "compact"
  local rh, ic = compactRows and S.rowHCompact or S.rowH, compactRows and S.listIconCompact or S.listIcon
  for i = 1, nRow do
    local r, it = w.rows[i], w.rows[i].it
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", w.body, "TOPLEFT", 0, -(r.y - off)); r:SetWidth(inner); r:SetHeight(rh)
    K.SetFont(r.name, "semi", compactRows and 13 or 14)
    r.stripe:Show()
    local qc = K.qText[it.quality or 1] or K.c.tx
    r.name:SetText(it.name); r.name:SetTextColor(qc[1], qc[2], qc[3])
    r.name:ClearAllPoints(); -- A narrow window drops Stormcall's advice column (the name and the value keep their room).
    local narrowList = inner < 700
    r.name:SetWidth(math.max(80, inner - ic - 16 - (narrowList and 150 or 380)))
    if compactRows then r.name:SetPoint("LEFT", ic + 14, 0) else r.name:SetPoint("TOPLEFT", ic + 16, -4) end
    r.kind:SetText(B:KindLabel(it)); r.kind:ClearAllPoints(); r.kind:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -1)
    r.kind:SetShown(not compactRows)
    r.val:ClearAllPoints(); r.val:SetPoint("RIGHT", -8, 0); r.val:SetWidth(76)
    local value = (it.rec and (it.rec.action == "vendor" or it.rec.action == "auction")) and (it.rec.value or 0) or 0
    r.val:SetText(value > 0 and K.Money(value) or "")
    local say, sc2 = B:Advice(it)
    r.say:SetShown(not narrowList); r.say:SetText(say); r.say:SetTextColor(sc2[1], sc2[2], sc2[3]); r.say:ClearAllPoints(); r.say:SetPoint("RIGHT", r.val, "LEFT", -12, 0); r.say:SetWidth(232)
    r.dot:SetVertexColor(sc2[1], sc2[2], sc2[3], 1); r.dot:ClearAllPoints(); r.dot:SetPoint("RIGHT", r.say, "LEFT", -7, 0); r.dot:SetShown(say ~= "" and not narrowList)
    r.ilvl:SetText(it.ilvl and (it.classID == 2 or it.classID == 4) and tostring(it.ilvl) or "")
    r.ilvl:ClearAllPoints(); r.ilvl:SetPoint("RIGHT", narrowList and r.val or r.dot, "LEFT", -12, 0); r.ilvl:SetWidth(34)
    r:SetShown(visible(r.y, rh))
  end
  -- what a scroll needs to move the content without laying it out again (B:ScrollWindow)
  w.lastLayout = { tiles = placedTiles, nLabel = nLabel, nRow = nRow, viewH = viewH, contentH = contentH, rh = rh }
  hideFrom(w.tiles, nTile + 1, function(t) if not InCombatLockdown() then t:Hide() end; t.item = false end)
  hideFrom(w.labels, nLabel + 1, function(l) l.key:Hide(); l.text:Hide(); l.count:Hide(); l.cbg:Hide(); l.rule:Hide() end)
  hideFrom(w.rows, nRow + 1, function(r) r:Hide() end)

  -- Empty states
  if shown == 0 and not (view == "slots" and nTile > 0 and not searching) then
    local msg = searching and "Nothing matches." or "Empty."
    if st.tab == "bank" and not saved and (total or 0) == 0 then msg = "No bank tab yet. Buy your first one in Blizzard's bank window." end
    if st.tab == "bank" and saved and not savedAt then msg = "Visit a bank once and H3z0 UI remembers what's in it." end
    w.empty:SetText(msg); w.empty:ClearAllPoints(); w.empty:SetPoint("TOPRIGHT", w.body, "TOPRIGHT", -6, -4); w.empty:SetJustifyH("RIGHT"); w.empty:Show()
    viewH = math.max(viewH, 30)
  else
    w.empty:Hide()
  end

  -- Header
  w.tabs:Set(w.kind)
  local who = SC:CharName(st.char or B.charKey())
  w.who:SetText(who or "")
  local showWho = width >= 460   -- narrower than this the gauge needs the room (the name returns with the width)
  w.who:SetShown(showWho); w.whoBtn:SetShown(showWho); w.whoArrow:SetShown(showWho)
  w.saved:SetShown(saved and true or false)
  if saved then w.saved.text:SetText("saved " .. B:Ago(savedAt)); w.saved:SetWidth((tonumber(w.saved.text:GetStringWidth()) or 60) + 18) end
  do   -- whose bags: the live character in its class colour with a small 'live', a saved snapshot in amber with its chip and a way back
    local base = K.c.tx2
    if saved then base = K.c.cau
    else
      local cls = SC.player and SC.player.class
      local r, g, b = nil, nil, nil
      if cls and U.ClassColor then r, g, b = U.ClassColor(cls) end
      if r then base = { r, g, b } end
    end
    w.whoBase = base; w.who:SetTextColor(base[1], base[2], base[3])
    w.liveTag:SetShown(showWho and not saved)
    local mine = B.charKey() and SC:CharName(B.charKey()) or ""
    local showBack = saved and st.char and st.char ~= B.charKey() and width >= 620
    w.back:SetShown(showBack and true or false)
    if showBack then w.back:SetLabel("Back to " .. mine) end
  end
  if total and total > 0 then
    w.cap:SetText((total - (free or 0)) .. " / " .. total); w.capBar:SetValue((total - (free or 0)) / total); w.cap:Show()
    w.capBar:SetWidth(width >= 560 and 116 or 84); w.capBar:SetValue((total - (free or 0)) / total)
    w.capBar:Show()
  else
    w.cap:SetText(#items .. " items"); w.capBar:Hide()
  end
  w.cap:ClearAllPoints()
  if w.capBar:IsShown() then w.cap:SetPoint("BOTTOMLEFT", w.capBar, "TOPLEFT", 1, 3) else w.cap:SetPoint("BOTTOMLEFT", w.capBar, "BOTTOMLEFT", 1, -1) end
  w.gold:SetText(K.Money(U.Num(GetMoney()) or 0))
  w.goldWell:SetWidth(math.max(80, (tonumber(w.gold:GetStringWidth()) or 70) + (tonumber(w.goldWell.label:GetStringWidth()) or 30) + 10))
  w.lock:SetGlyph(w:IsLocked() and "lock" or "unlock")
  -- Chips: counts from all items; the active one has a brass edge.
  local x = S.pad
  for _, chip in ipairs(w.chips) do
    local m, n = B:Matcher(chip.tag), 0
    for _, it in ipairs(items) do if m(it) then n = n + 1 end end
    chip:SetCount(n); chip:SetActive(st.chip == chip.tag)
    chip:ClearAllPoints(); chip:SetPoint("TOPLEFT", x, -(S.headerH + S.fieldH + extraH + 10))
    -- In the list view the density button owns the right end of this row: chips that would run under it wait (an active one stays).
    local limit = (view == "list" and not compact) and (width - S.pad - 150) or math.huge
    local want = n > 0 or st.chip == chip.tag
    if want and st.chip ~= chip.tag and x + (tonumber(chip:GetWidth()) or 0) > limit then want = false end
    chip:SetShown(want)
    if chip:IsShown() then x = x + chip:GetWidth() + 6 end
  end
  if w.bankTabs then
    local n = 0
    for i, bag in ipairs(B.BANKTABS) do
      if (U.Num(U.Safe(C_Container.GetContainerNumSlots, bag)) or 0) > 0 then n = i end
    end
    if saved then
      for _, it in ipairs(items) do for i, bag in ipairs(B.BANKTABS) do if it.bag == bag and i > n then n = i end end end
    end
    -- One tab: no chips. More: a chip per tab.
    if n < 2 then n = 0 end
    if st.bankTab and st.bankTab > n then st.bankTab = nil end
    for i, t in ipairs(w.bankTabs) do
      t:ClearAllPoints(); t:SetPoint("TOPLEFT", S.pad + (i - 1) * 60, -(S.headerH + S.fieldH + extraH + 10))
      t:SetShown(i <= n); t:SetActive(st.bankTab == i)
    end
    x = S.pad + n * 60
  end
  w.density:ClearAllPoints(); w.density:SetPoint("TOPRIGHT", -S.pad, -(S.headerH + S.fieldH + extraH + 12))
  w.hint:ClearAllPoints(); w.hint:SetPoint("TOPRIGHT", -S.pad, -(S.headerH + S.fieldH + extraH + 15))
  w.density:SetShown(view == "list" and not compact)
  w.density.text:SetText(compactRows and "Comfortable rows" or "Compact rows")
  w.hint:SetText((view == "slots" or (view == "grid" and not saved)) and "Every tile is a real slot: drop anywhere" or (w.kind == "bank" and "More tabs are bought in Blizzard's bank window" or "Alt-click inspects · Grid places exactly"))
  w.hint:SetShown(view ~= "list" and not compact and x < width - 230)
  for _, chip in ipairs(w.chips) do if compact then chip:Hide() end end
  if w.bankTabs and compact then for _, t in ipairs(w.bankTabs) do t:Hide() end end
  -- The layout switch shows the layout that is on screen (a saved snapshot has no slots, so it shows its grouped view).
  w.mode:Set(view)
  w.field.result:SetText(searching and (shown .. " of " .. #items) or "")
  if w.field.hint then w.field.hint:SetShown(not searching and (w.field:GetText() or "") == "") end   -- (a chip's result count never sits on the placeholder)

  -- Footer
  if saved then
    -- 0.4.16: a saved snapshot says how many slots were free when it was saved (older snapshots did not keep it)
    if total and total > 0 and free then w.note:SetText(free .. " free of " .. total .. " (as saved) · " .. #items .. " items")
    else w.note:SetText(#items .. " items · free slots show once that character has logged in") end
  elseif SC.Market and SC.Market.merchantOpen and w.kind == "bags" then
    w.note:SetText("At the merchant")
  else
    w.note:SetText((free or 0) .. " free of " .. (total or 0))
  end
  w.note:SetTextColor(K.c.tx2[1], K.c.tx2[2], K.c.tx2[3])
  if slotsFallback then w.note:SetText((w.note:GetText() or "") .. " · Exact slots show at the banker") end   -- (the free count stays; the fallback is said after it)
  -- A move's outcome (or refusal) is a toast above the footer: wrapped, never cut, until it fades or is clicked.
  local mn = B.moveNote
  if mn and (GetTime and GetTime() or 0) < mn.untilT and not saved and (mn.text or "") ~= "" then
    local c = mn.state == "ok" and K.c.pos or (mn.state == "elsewhere" and K.c.cau or K.c.neg)
    w.toast.bar:SetVertexColor(c[1], c[2], c[3], 1)
    w.toast.text:SetWidth(math.max(60, width - 2 * S.pad - 30))
    w.toast.text:SetText(mn.text)
    w.toast:SetHeight(math.max(34, math.ceil(tonumber(w.toast.text:GetStringHeight()) or 14) + 20))
    w.toast:Show()
  else
    w.toast:Hide()
  end
  if w.note.SetWordWrap then w.note:SetWordWrap(false) end
  w.note:SetWidth(math.max(60, width - 2 * S.pad - 230 - (w.goldWell:GetWidth() or 110) - 12))
  local junk = w.kind == "bags" and B:JunkValue(items) or 0
  w.sell:SetShown(not saved and junk > 0 and (SC.Market and SC.Market.merchantOpen) and true or false)
  w.sell:SetLabel("Sell junk · " .. K.Money(junk, true))
  w.sort:SetShown(not saved)
  w.sort.kind = w.sell:IsShown() and "secondary" or "primary"; w.sort:Repaint()
  if w.kind == "bank" and w.blizzBank then w.blizzBank:SetShown(not saved and B.bankOpen and B.live and true or false) end
  if w.sort.SetEnabled then w.sort:SetEnabled(not InCombatLockdown()) end

  -- Size: the user's width, and as tall as the content allows.
  w.body:SetSize(inner, viewH)
  w:SetSize(width, w.liveH or (chrome + viewH))
  w.contentH, w.viewH = contentH, viewH
  w.shown = shown
  w.laidOut = true
  w.slotBlocks = slotBlocks
  B:Announce(w)
end

function B:Refresh()
  for _, w in pairs(B.windows) do B:RefreshWindow(w) end
end

function B:KindLabel(it)
  local ii = it.link and U.ItemInfo(it.link)
  if ii and ii.subtype and ii.subtype ~= "" and ii.subtype ~= "Miscellaneous" then return ii.subtype end
  if ii and ii.type then return ii.type end
  return ""
end

---------------------------------------------------------------------------
-- Actions
---------------------------------------------------------------------------
function B:ToggleChip(w, tag)
  w.state.chip = (w.state.chip ~= tag) and tag or nil
  w.state.scroll = 0
  B:RefreshWindow(w)
end

function B:ToggleLock(w)
  if not (SC.Layout and SC.Layout.Set) then return end
  SC.Layout:Set(w.key, "locked", not SC.Layout:Get(w.key).locked)
  B:RefreshWindow(w)
end

-- Commit a size (a drag ending, or B:SetWindowSize): clamped to the screen and the min/max, saved per layout profile.
-- From here on the window keeps the height the player chose instead of fitting its content.
function B:Resized(w, width, height)
  local sW, sH = screenOf(w)
  local l, t = tonumber(w.GetLeft and w:GetLeft()), tonumber(w.GetTop and w:GetTop())
  width, height = B:ClampSize(width, height, sW, sH, l, t)
  if SC.Layout and SC.Layout.Set then
    SC.Layout:Set(w.key, "width", width)
    SC.Layout:Set(w.key, "height", height)
  end
  SC.db.bags = type(SC.db.bags) == "table" and SC.db.bags or {}
  SC.db.bags.fixedHeight = true
  w.liveW, w.liveH, w.fitWidth = false, false, false
  w.tmpW, w.tmpH = false, false     -- the player's own size replaces any temporary fit (the auction-house arrangement)
  B:RefreshWindow(w)
  B:ClampOnScreen(w)
end

-- Out of combat: a window whose edge went off screen (smaller resolution, larger scale, a bigger size) is pulled back.
function B:ClampOnScreen(w)
  if InCombatLockdown() or not w then return end
  local l, t = tonumber(w.GetLeft and w:GetLeft()), tonumber(w.GetTop and w:GetTop())
  local width, height = tonumber(w:GetWidth()) or 0, tonumber(w:GetHeight()) or 0
  if not (l and t) or width <= 0 then return end
  local sW, sH = screenOf(w)
  local nl, nt = B:ClampRect(l, t, width, height, sW, sH)
  if math.abs(nl - l) > 0.5 or math.abs(nt - t) > 0.5 then
    w:ClearAllPoints(); w:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", nl, nt)
    if SC.Layout and SC.Layout.SavePoint and w.key then SC.Layout:SavePoint(w.key) end
  end
end

-- Resize handles: the corner grip, and strips on the right and bottom edges. Dragging re-anchors the window by its top-left
-- corner (so it grows right and down from where it is), reflows live, and saves when released. Locked windows don't resize.
function B:BuildSizer(w)
  local function strip(name, mode, vertical)
    local h = CreateFrame("Button", nil, w)
    h.mode = mode
    if vertical then h:SetWidth(8); h:SetPoint("TOPRIGHT", 0, -64); h:SetPoint("BOTTOMRIGHT", 0, 26)
    else h:SetHeight(8); h:SetPoint("BOTTOMLEFT", 26, 0); h:SetPoint("BOTTOMRIGHT", -26, 0) end
    h.line = K.Tex(h, nil, "OVERLAY", { K.c.steel[1], K.c.steel[2], K.c.steel[3], 0 })
    if vertical then h.line:SetWidth(2); h.line:SetPoint("TOPRIGHT", -1, 0); h.line:SetPoint("BOTTOMRIGHT", -1, 0)
    else h.line:SetHeight(2); h.line:SetPoint("BOTTOMLEFT", 0, 1); h.line:SetPoint("BOTTOMRIGHT", 0, 1) end
    return h
  end
  local corner = CreateFrame("Button", nil, w)
  corner.mode = "RB"
  corner:SetSize(20, 20); corner:SetPoint("BOTTOMRIGHT", -2, 2)
  corner.icon = K.Tex(corner, "Grip", "OVERLAY", { K.p.steel[1], K.p.steel[2], K.p.steel[3], 0.55 }); corner.icon:SetAllPoints()
  w.sizers = { corner, strip("right", "R", true), strip("bottom", "B", false) }
  w.grip = corner
  for _, h in ipairs(w.sizers) do
    h:SetScript("OnMouseDown", function(self) B:BeginResize(w, self.mode, self) end)
    h:SetScript("OnMouseUp", function(self) B:EndResize(w, self) end)
    h:SetScript("OnEnter", function(self)
      if self.line then self.line:SetVertexColor(K.c.steel[1], K.c.steel[2], K.c.steel[3], 0.7) end
      if self.icon then self.icon:SetVertexColor(K.p.frost[1], K.p.frost[2], K.p.frost[3], 1) end
      if SC.Tip then SC.Tip.Label(self, w:IsLocked() and "Unlock the window to resize it" or "Drag to resize", "top") end
    end)
    h:SetScript("OnLeave", function(self)
      if self.line then self.line:SetVertexColor(K.c.steel[1], K.c.steel[2], K.c.steel[3], 0) end
      if self.icon then self.icon:SetVertexColor(K.p.steel[1], K.p.steel[2], K.p.steel[3], 0.55) end
      if SC.Tip then SC.Tip.Hide(self) end
    end)
  end
end

function B:BeginResize(w, mode, handle)
  if InCombatLockdown() or (w.IsLocked and w:IsLocked()) then return false end
  local l, t = tonumber(w.GetLeft and w:GetLeft()), tonumber(w.GetTop and w:GetTop())
  if l and t then w:ClearAllPoints(); w:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", l, t) end
  local cx, cy = 0, 0
  if GetCursorPosition then cx, cy = GetCursorPosition() end
  w.sizing = { mode = mode, cx = cx, cy = cy, w = tonumber(w:GetWidth()) or 0, h = tonumber(w:GetHeight()) or 0, left = l, top = t, handle = handle }
  local acc = 0
  handle:SetScript("OnUpdate", function(_, dt)
    acc = acc + (dt or 0)
    if acc < 0.03 then return end
    acc = 0
    B:ResizeStep(w)
  end)
  return true
end

-- One step of a drag: the size from the pointer, clamped, the window reflowed to it (nothing is saved yet).
function B:ResizeStep(w, cx, cy)
  local st = w.sizing
  if not st then return end
  if InCombatLockdown() then return B:EndResize(w, st.handle, true) end
  if not cx and GetCursorPosition then cx, cy = GetCursorPosition() end
  local es = math.max(0.1, tonumber(w.GetEffectiveScale and w:GetEffectiveScale()) or 1)
  local nw = st.w + ((st.mode == "B") and 0 or ((cx or st.cx) - st.cx) / es)
  local nh = st.h + ((st.mode == "R") and 0 or (st.cy - (cy or st.cy)) / es)
  local sW, sH = screenOf(w)
  nw, nh = B:ClampSize(nw, nh, sW, sH, st.left, st.top)
  w.liveW, w.liveH = nw, nh
  B:RefreshWindow(w)
  return nw, nh
end

function B:EndResize(w, handle, cancel)
  local st = w.sizing
  if not st then return end
  w.sizing = false
  if handle and handle.SetScript then handle:SetScript("OnUpdate", nil) end
  local nw, nh = w.liveW, w.liveH
  w.liveW, w.liveH = false, false
  if cancel or not (nw and nh) then B:RefreshWindow(w) return end
  B:Resized(w, nw, nh)
  if SC.Layout and SC.Layout.SavePoint and w.key then SC.Layout:SavePoint(w.key) end
end

-- The one layout switch: slots | sections | grid | list. A grouped view is remembered, so older callers' Categories returns to it.
function B:SetView(v)
  if v ~= "slots" and v ~= "sections" and v ~= "grid" and v ~= "list" then return false end
  local cur = B:Get("view")
  if v == "slots" then
    if cur ~= "slots" and cur ~= nil then B:Set("catView", cur) end
  else
    B:Set("catView", v)
  end
  B:Set("view", v)
  if not InCombatLockdown() then B:Refresh() end
  return true
end

-- (Older callers) Slots | Categories. Slots remembers the categorised view you were on, and Categories returns to it.
function B:SetMode(kind)
  local cur = B:Get("view")
  if kind == "slots" then
    if cur ~= "slots" then B:Set("catView", cur) end
    B:Set("view", "slots")
  else
    local v = B:Get("catView")
    B:Set("view", (v == "grid" or v == "list") and v or "sections")
  end
  if not InCombatLockdown() then B:Refresh() end
end

---------------------------------------------------------------------------
-- Public layout API (the auction-house workspace, tests)
---------------------------------------------------------------------------
-- B:SetCompact(bool): smaller tiles, no chip row, narrower minimum. B:IsCompact().
function B:SetCompact(on)
  on = on and true or false
  if (B:Get("compact") and true or false) == on then return on end
  B:Set("compact", on)
  for _, w in pairs(B.windows) do
    if w.liveW or w.liveH then w.liveW, w.liveH = false, false end
    B:RefreshWindow(w)
  end
  return on
end
function B:IsCompact() return B:Get("compact") and true or false end

-- B:GetRect(kind): where a window is, in UIParent units: { left, bottom, right, top, width, height, shown, compact, view }.
-- nil when it is not shown or its place is not known yet.
function B:GetRect(kind)
  local w = B.windows[kind or "bags"]
  if not (w and w:IsShown()) then return nil end
  local l, b, r, t = tonumber(w.GetLeft and w:GetLeft()), tonumber(w.GetBottom and w:GetBottom()), tonumber(w.GetRight and w:GetRight()), tonumber(w.GetTop and w:GetTop())
  if not (l and b and r and t) then return nil end
  local _, _, ratio = screenOf(w)
  return { left = l * ratio, bottom = b * ratio, right = r * ratio, top = t * ratio, width = (r - l) * ratio, height = (t - b) * ratio,
    shown = true, compact = B:IsCompact(), view = B:Get("view"), kind = w.kind }
end

-- B:SetWindowSize(kind, width, height): size in the window's units, clamped to the min/max and the screen, remembered.
function B:SetWindowSize(kind, width, height)
  local w = B:Win(kind or "bags")
  if InCombatLockdown() then return false end
  B:Resized(w, width, height)
  return tonumber(w:GetWidth()), tonumber(w:GetHeight())
end

-- B:FitWindow(kind, w, h): a TEMPORARY size (the AH workspace avoiding overlap on a small screen). Clamped to the min/max and the
-- screen, the grid reflows, nothing is saved: the player's own size and position stay as they were. nil, nil clears it and the
-- saved size returns. Returns the size the window has now.
function B:FitWindow(kind, width, height)
  local w = B:Win(kind or "bags")
  if width == nil and height == nil then
    w.tmpW, w.tmpH = false, false
  else
    local sW, sH = screenOf(w)
    local l, t = tonumber(w.GetLeft and w:GetLeft()), tonumber(w.GetTop and w:GetTop())
    local cw, ch = B:ClampSize(width or w:GetWidth(), height or w:GetHeight(), sW, sH, l, t)
    w.tmpW, w.tmpH = cw, ch
  end
  if not InCombatLockdown() then B:RefreshWindow(w, true) end
  return tonumber(w:GetWidth()), tonumber(w:GetHeight())
end

-- Tell listeners (E's workspace) when a window's size, place or mode changed: SC_BAGS_LAYOUT(kind, width, height).
function B:Announce(w)
  local sig = table.concat({ tostring(w:GetWidth()), tostring(w:GetHeight()), tostring(B:Get("view")), tostring(B:Get("compact")), tostring(w:IsShown()) }, "|")
  if w.sig ~= sig then
    w.sig = sig
    SC:Fire("SC_BAGS_LAYOUT", w.kind, w:GetWidth(), w:GetHeight())
  end
end

-- The Bank tab in the bags window opens the bank window (and vice versa).
function B:SwitchTab(w, tab)
  if tab == w.kind then return end
  B:ShowWindow(tab)
end

-- Place the bank window beside the bags unless you've moved it. Left of
-- the bags if it fits; if not, with fewer columns (not saved: your own
-- width returns when there's room); else above the bags; else at the left
-- edge of the screen.
function B:Arrange()
  local bags, bank = B.windows.bags, B.windows.bank
  if not (bags and bank and bags:IsShown() and bank:IsShown()) then return end
  local L = SC.Layout
  if L and L.Profile and L:Profile().points and L:Profile().points[bank.key] then return end
  if InCombatLockdown() then return end
  local left = tonumber(bags.GetLeft and bags:GetLeft())
  local top = tonumber(bags.GetTop and bags:GetTop())
  local sh = tonumber(UIParent.GetHeight and UIParent:GetHeight())
  bank.fitWidth = false
  B:RefreshWindow(bank)
  local bw, bh = bank:GetWidth() or 0, bank:GetHeight() or 0
  local room = left and (left - 12 - 8) or nil
  bank:ClearAllPoints()
  if not room or room >= bw then
    bank:SetPoint("TOPRIGHT", bags, "TOPLEFT", -12, 0); bank.side = "left"
    return
  end
  for cols = S.defaultColumns - 1, 1, -1 do
    local fw = B:DefaultWidth(cols)
    if fw <= room and fw >= S.minW then
      bank.fitWidth = fw
      B:RefreshWindow(bank)
      bank:ClearAllPoints(); bank:SetPoint("TOPRIGHT", bags, "TOPLEFT", -12, 0); bank.side = "left-narrow"
      return
    end
  end
  if top and sh and top + bh + 12 <= sh then
    bank:SetPoint("BOTTOMRIGHT", bags, "TOPRIGHT", 0, 12); bank.side = "above"
  else
    bank:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 12, -80); bank.side = "edge"
  end
end

function B:ShowWindow(kind)
  -- Asking for Stormcall's Bank at the banker (its tab, the option) takes the bank view back from Blizzard's window.
  if kind == "bank" and B.bankOpen and B.live and B:BankMode() ~= "stormcall" then B.bankView = "stormcall"; B:SuppressBlizzardBank() end
  local w = B:Win(kind or "bags")
  if not w:IsShown() then B:ReleaseHold(w) end     -- a fresh opening sorts afresh; an "open" while open doesn't
  w:Show()
  B:RefreshWindow(w)
  B:Arrange()
  return w
end
function B:HideWindow(w)
  if type(w) == "string" then w = B.windows[w] end   -- a window never built is not shown
  if w then w:Hide(); B:ReleaseHold(w) end
  if w and w.kind == "bags" and B.CloseInspector then B:CloseInspector() end
end

-- Older callers (bag keys, slash, tests): the bags window.
function B:Show() return B:ShowWindow("bags") end
function B:Hide() B:HideWindow("bags") end
function B:Toggle()
  local w = B.windows.bags
  if w and w:IsShown() then B:Hide() else B:Show() end
end

function B:Ago(t)
  if not t or not time then return "" end
  local s = math.max(0, time() - t)
  if s < 60 then return "just now" end
  if s < 3600 then return math.floor(s / 60) .. "m ago" end
  if s < 86400 then return math.floor(s / 3600) .. "h ago" end
  return math.floor(s / 86400) .. "d ago"
end

function B:JunkValue(items)
  local v = 0
  for _, it in ipairs(items or {}) do
    if it.quality == 0 and not (SC.cdb.keepItems and SC.cdb.keepItems[it.itemID]) then
      local ii = U.ItemInfo(it.link or it.itemID)
      v = v + ((ii and ii.sellPrice) or 0) * (it.count or 1)
    end
  end
  return v
end

-- The character menu: this character first, then the others alphabetically; the one on view is ticked; picking one shows its saved bags.
function B:CharacterMenuEntries(w)
  w = w or B:Win("bags")
  local me = B.charKey()
  local cur = w.state.char or me
  local keys = {}
  for _, k in ipairs(B:Characters()) do if k ~= me then keys[#keys + 1] = k end end
  table.insert(keys, 1, me)
  -- 0.4.63: names only, never the realm (Forever is one megaserver; the owner: "remove the server/realm/layer crap"). Two characters
  -- with the same name are told apart by level and class, never by the realm or an id.
  local seen = {}
  for _, k in ipairs(keys) do local n = SC:CharName(k) seen[n] = (seen[n] or 0) + 1 end
  local chars = (SC.db and SC.db.characters) or {}
  local out = {}
  for _, k in ipairs(keys) do
    local name = SC:CharName(k)
    local extra = ""
    if seen[name] > 1 then
      local c = type(chars[k]) == "table" and chars[k] or {}
      local bits = {}
      if tonumber(c.level) then bits[#bits + 1] = "level " .. c.level end
      if type(c.className) == "string" then bits[#bits + 1] = c.className elseif type(c.class) == "string" then bits[#bits + 1] = c.class:sub(1, 1) .. c.class:sub(2):lower() end
      if #bits == 0 and k ~= me then bits[1] = "older" end
      if #bits > 0 then extra = " (" .. table.concat(bits, " ") .. ")" end
    end
    local label = name .. extra .. (k == me and "  (this character)" or "")
    out[#out + 1] = { label, function()
      w.state.char = (k ~= me) and k or nil
      B:RefreshWindow(w)
    end, false, k == cur }
  end
  return out
end
function B:CharacterMenu(w, owner)
  w = w or B:Win("bags")
  return K.Menu(owner or w.whoBtn, B:CharacterMenuEntries(w), "Show bags for")
end

-- Cycle the bags window through characters with saved inventories (kept for key bindings and older callers).
function B:NextCharacter(w)
  w = w or B:Win("bags")
  local list = B:Characters()
  local me = B.charKey()
  local cur = w.state.char or me
  local idx = 1
  for i, k in ipairs(list) do if k == cur then idx = i end end
  w.state.char = list[(idx % math.max(1, #list)) + 1] or me
  if w.state.char == me then w.state.char = nil end
  B:RefreshWindow(w)
end
SC.Layout:Builder("bankwindow", function() B:Win("bank") end)
