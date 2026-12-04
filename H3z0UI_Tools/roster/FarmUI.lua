-- Farming tracker, what you see: the tracker card on screen (movable, lockable, scalable through the Layout), the one-line mode, a right-click
-- menu on the card, the Farming window (the figures, where the gold came from, saved runs, options) and the copy window for an export.
-- Counting and saving live in Farm.lua; this file only shows them. Nothing here touches a game frame.

local SC = H3z0UI_SB
local U = SC.U
local K = SC.Kit
local F = SC.Flow
local D = SC.Design
local UI = SC.UI
local SL = SC.Stormlight
local Farm = SC.Farm

local DASH = "-"

---------------------------------------------------------------------------
-- What the rows say
---------------------------------------------------------------------------
local function hourly(v) if v == nil then return DASH end return Farm.Money(v) end

-- Does the experience row make sense for this character? (not at the level cap)
local function xpApplies()
  if not Farm.Opt("farmXP") then return false end
  local max = U.Num(UnitXPMax and UnitXPMax("player"))
  return max ~= nil and max > 0
end

local function totals()
  local o = Farm.Opts()
  local r = Farm.Run()
  return r and Farm.Totals(r, o) or nil, Farm.Totals(Farm.Session(), o), r
end

---------------------------------------------------------------------------
-- The card
---------------------------------------------------------------------------
local card

-- 0.4.56 (owner: "that /h3z0ui farm 'ledger farming' is WAAAAY to big. It needs to be similar to the xp per hour window, just a small simple
-- effective window"; and "it would go off of the last known scan price etc when looting"): the gold tracker is now a small panel built
-- like the XP tracker - the same Stormlight plate, width, caption, one large figure, two figures under it, a few rows, Pause and Reset.
--   GOLD PER HOUR  the gold you looted, sold to vendors and got from quests, PLUS what the items you looted are worth at the last known
--                  auction price (your scans, searches, Auctionator; after the auction house's cut), or the vendor's price when that is
--                  higher - per hour. One figure for "what this farming earns".
--   GOLD / ITEMS   the two parts so far.
--   rows           items looted, the most valuable item looted (with its worth), items still without a price, the time.
-- It shows the run while one is going, otherwise the session; Pause and Reset act on what it shows. The full Farming window (where the
-- gold came from, saved runs, options) is one click away (Details) and /h3z0ui farm window. Double-click the caption: the compact panel
-- (the large figure and the time only).
local W, PADX = 252, 14
local BRASS = { 0.89, 0.75, 0.40 }

-- what the panel shows: the run while one is going, else the session
local function shownAcc()
  local r = Farm.Run()
  if r then return r, true end
  return Farm.Session(), false
end

function Farm.PausePanel()
  local acc, isRun = shownAcc()
  if isRun then
    if Farm.Counting(acc) then return Farm:Pause() end
    return Farm:ResumeRun()
  end
  if Farm.Counting(acc) then Farm.StopClock(acc); acc.userPaused = true else Farm.StartClock(acc); acc.userPaused = nil end
  SC:Fire("SC_FARM_CHANGED")
  return true
end
function Farm.ResetPanel()
  local _, isRun = shownAcc()
  if isRun then return Farm:ResetRun() end
  return Farm:ResetSession()
end

-- The most valuable item looted (by its worth in all: units x the price now), or nil.
function Farm.BestItem(acc)
  if not acc then return nil end
  local mode = Farm.Opt("farmValue")
  local best
  for id, n in pairs(acc.loot or {}) do
    local v = Farm.CachedValue(id, mode)
    if v and v.copper then
      local all = v.copper * n
      if not best or all > best.all then best = { id = id, n = n, all = all, each = v.copper, source = v.source } end
    end
  end
  if best then
    local info = U.ItemInfo(best.id)
    best.name = (info and info.name) or ("item " .. tostring(best.id))
    best.quality = info and info.quality
  end
  return best
end

local function showMenu(owner)
  local r = Farm.Run()
  local entries = {}
  if not r then entries[#entries + 1] = { "Start a farming run", function() Farm:Start() end }
  else
    if Farm.Counting(r) then entries[#entries + 1] = { "Pause the run", function() Farm:Pause() end }
    else entries[#entries + 1] = { "Resume the run", function() Farm:ResumeRun() end } end
    entries[#entries + 1] = { "Stop and save the run", function() Farm:Stop(true) end }
    entries[#entries + 1] = { "Reset the run", function() Farm:ResetRun() end }
  end
  entries[#entries + 1] = { "Reset the session", function() Farm:ResetSession() end }
  entries[#entries + 1] = { Farm.Opt("farmMode") == "line" and "Show the panel" or "Show one line", function()
    SC.settings.farmMode = Farm.Opt("farmMode") == "line" and "card" or "line"; SC:Fire("SC_SETTINGS_CHANGED", "farmMode", SC.settings.farmMode)
  end }
  entries[#entries + 1] = { "Open the farming window", function() Farm.ToggleWindow() end }
  entries[#entries + 1] = { "Hide the tracker", function() SC.settings.farmShow = false; SC:Fire("SC_SETTINGS_CHANGED", "farmShow", false) end }
  K.Menu(owner, entries, "Gold tracker")
end

-- a figure under the headline: a tracked-caps caption over one value (the XP tracker's two figures)
local function stat(f, caption)
  local c = CreateFrame("Frame", nil, f)
  c.cap = SL.Label(c, caption, "tertiary", 11.5); c.cap:SetPoint("TOPLEFT", 0, -4)
  c.val = K.Text(c, "semi", 17, "tx"); c.val:SetPoint("BOTTOMLEFT", 0, 4); c.val:SetWordWrap(false)
  function c:Fit(w)
    local size = 17
    local text = self.val:GetText() or ""
    K.SetFont(self.val, "semi", size); self.val:SetText(text)
    while size > 12 and (tonumber(self.val:GetStringWidth()) or 0) > w - 4 do
      size = size - 1; K.SetFont(self.val, "semi", size); self.val:SetText(text)
    end
  end
  return c
end

function Farm.BuildCard()
  if card then return card end
  local f = CreateFrame("Frame", "H3z0UISBFarmCard", UIParent)
  f:SetFrameStrata("MEDIUM")
  f:SetSize(W, 150)
  f:SetClampedToScreen(true)
  f.sl = SL.Plate(f, "M")
  f.sl:SetFillAlpha(0.92)
  K.DesignAlpha(f.sl.top, 0.10)
  f.caption = SL.Label(f, "Gold per hour", "tertiary", 11.5); f.caption:SetPoint("TOPLEFT", PADX, -11)
  f.title = K.Text(f, "title", 24, "tx"); f.title:SetPoint("TOPLEFT", PADX, -22); f.title:SetWordWrap(false)
  f.close = K.IconButton(f, "close", 22, function() SC.settings.farmShow = false; SC:Fire("SC_SETTINGS_CHANGED", "farmShow", false) end)
  f.close:SetPoint("TOPRIGHT", -6, -8)
  f.close:SetScript("OnEnter", function(self) SC.Tip.Show(self, { title = "Close the gold tracker", lines = { "Bring it back with /h3z0ui farm" }, sides = "bottom", combat = true }) end)
  f.close:SetScript("OnLeave", function(self) SC.Tip.Hide(self) end)
  f.sub = K.Text(f, "semi", 13, "tx2", "RIGHT"); f.sub:SetPoint("RIGHT", f.close, "LEFT", -8, -1)
  -- the caption row: double-click for the compact panel; right-click anywhere for the run menu
  f.head = CreateFrame("Button", nil, f)
  f.head:SetPoint("TOPLEFT", 0, 0); f.head:SetPoint("TOPRIGHT", -36, 0); f.head:SetHeight(50)
  f.head:SetScript("OnDoubleClick", function() SC.settings.farmCompact = not (Farm.Opt("farmCompact") == true); SC:Fire("SC_SETTINGS_CHANGED", "farmCompact", SC.settings.farmCompact) end)
  if f.head.RegisterForClicks then f.head:RegisterForClicks("LeftButtonUp", "RightButtonUp") end
  f.head:SetScript("OnClick", function(self, btn) if btn == "RightButton" then showMenu(f) end end)
  f.head:SetScript("OnEnter", function(self)
    local acc = shownAcc()
    local tt = Farm.Totals(acc, Farm.Opts())
    SC.Tip.Show(self, { title = "Gold per hour", lines = {
      "Gold you looted, sold to vendors and got from quests, plus what the items you looted are worth, per hour of counted time.",
      "Items are valued at the last known auction price after the auction house's cut, or the vendor's price when that is higher: " .. Farm.WorthNote(tt.worth, Farm.Opt("farmValue")),
      "Shows after a minute. Double-click: compact. Right-click: runs." }, sides = { "right", "left", "bottom" }, combat = true })
  end)
  f.head:SetScript("OnLeave", function(self) SC.Tip.Hide(self) end)
  f.cardGold = stat(f, "Gold")
  f.cardItems = stat(f, "Items")
  f.rows = {}
  for i = 1, 4 do
    f.rows[i] = { label = K.Text(f, "text", 12, "tx3"), value = K.Text(f, "semi", 13, "tx", "RIGHT") }
    f.rows[i].label:SetWordWrap(false); f.rows[i].value:SetWordWrap(false)
  end
  f.foot = SL.Hairline(f, 0.14)
  local function tip(b, title, text)
    b:HookScript("OnEnter", function(self) SC.Tip.Show(self, { title = title, lines = text and { text } or nil, sides = "top", combat = true }) end)
    b:HookScript("OnLeave", function(self) SC.Tip.Hide(self) end)
  end
  f.pause = K.Secondary(f, "Pause", function() Farm.PausePanel() end, 26)
  f.reset = K.Secondary(f, "Reset", function() Farm.ResetPanel() end, 26)
  f.more = K.Secondary(f, "Details", function() Farm.ToggleWindow() end, 26)
  tip(f.pause, "Pause", "Stops the clock and ignores gold and loot until you press it again.")
  tip(f.reset, "Reset", "Starts fresh: the gold, the items and the time go back to zero.")
  tip(f.more, "Details", "The farming window: where the gold came from, runs you saved, options.")
  f.line = K.Text(f, "semi", 12.5, "tx", "LEFT"); f.line:SetPoint("LEFT", f, "LEFT", 12, 0); f.line:Hide()
  f:EnableMouse(true)
  f:SetScript("OnMouseUp", function(self, btn) if btn == "RightButton" and not (IsAltKeyDown and IsAltKeyDown()) then showMenu(self) end end)
  card = f
  Farm.card = f
  if SC.Layout then SC.Layout:Register(f, "farm", { "LEFT", "LEFT", 24, 120 }, { group = "economy", title = "Gold tracker", contextual = false }) end
  f:SetScript("OnShow", function() Farm.PaintCard() end)   -- its real size from the first frame, not the first tick
  f:SetShown(Farm.Opt("farmShow") == true)
  Farm.PaintCard(true)
  return f
end

local function lineText(acc, tt)
  local s = Farm.Clock(tt.seconds) .. (tt.counting and "" or " paused")
  local total = (tt.farmedH or 0) + (tt.worthH or 0)
  if tt.farmedH then s = s .. "   " .. Farm.Money(total) .. "/h" else s = s .. "   " .. Farm.Money(tt.farmed + tt.worth.total) .. " so far" end
  if Farm.Opt("farmItems") then s = s .. "   " .. Farm.Num(tt.items) .. " items" end
  return s
end

local function setColour(fs, c) c = c or K.c.tx; fs:SetTextColor(c[1], c[2], c[3]) end

function Farm.PaintCard(force)   -- force: lay it out while hidden (once, when built), so every child is placed inside it
  local f = card
  if not f or (not force and not f:IsShown()) then return end
  local acc, isRun = shownAcc()
  local tt = Farm.Totals(acc, Farm.Opts())
  local all = { f.caption, f.title, f.sub, f.close, f.head, f.cardGold, f.cardItems, f.foot, f.pause, f.reset, f.more, f.sl.fill, f.sl.rim, f.sl.top }
  if Farm.Opt("farmMode") == "line" then
    for _, r in ipairs(f.rows) do r.label:Hide(); r.value:Hide() end
    for _, x in ipairs(all) do if x and x.Hide then x:Hide() end end
    f.line:SetText(lineText(acc, tt)); f.line:Show()
    f:SetSize(math.max(160, math.floor((tonumber(f.line:GetStringWidth()) or 200) + 28)), 26)
    if f.sl.fill then f.sl.fill:Show() end
    if f.sl.rim then f.sl.rim:Show() end
    return
  end
  for _, x in ipairs(all) do if x and x.Show then x:Show() end end
  f.line:Hide()
  local compact = Farm.Opt("farmCompact") == true
  local w = W
  f:SetWidth(w)
  local inner = w - 2 * PADX
  local paused = not tt.counting
  f.caption:SetLabel(isRun and "Run: gold per hour" or "Gold per hour")
  local rate = tt.farmedH and ((tt.farmedH or 0) + (tt.worthH or 0)) or nil
  if rate then f.title:SetText(Farm.Money(rate)); setColour(f.title, K.c.tx)
  else f.title:SetText("measuring..."); setColour(f.title, K.c.tx3) end
  f.sub:SetText(paused and "Paused" or Farm.Clock(tt.seconds))
  setColour(f.sub, paused and K.c.cau or K.c.tx2)
  local y = 60
  local items = Farm.Opt("farmItems") ~= false
  f.cardGold:SetShown(not compact); f.cardItems:SetShown(not compact and items)
  if not compact then
    local cw = items and (inner - 16) / 2 or inner
    f.cardGold:ClearAllPoints(); f.cardGold:SetPoint("TOPLEFT", f, "TOPLEFT", PADX, -y); f.cardGold:SetSize(cw, 44)
    f.cardGold.val:SetText(Farm.Money(tt.farmed)); f.cardGold:Fit(cw)
    if items then
      f.cardItems:ClearAllPoints(); f.cardItems:SetPoint("TOPLEFT", f, "TOPLEFT", PADX + cw + 16, -y); f.cardItems:SetSize(cw, 44)
      f.cardItems.val:SetText((tt.worth.total > 0 and "~" or "") .. Farm.Money(tt.worth.total)); f.cardItems:Fit(cw)
    end
    y = y + 44 + 8
  end
  local lines = {}
  if not compact and items then
    lines[#lines + 1] = { "Items looted", Farm.Num(tt.items) }
    local best = Farm.BestItem(acc)
    if best then
      local qc = best.quality and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[best.quality]
      lines[#lines + 1] = { best.name .. (best.n > 1 and (" x" .. best.n) or ""), Farm.Money(best.all), nil, qc and { qc.r, qc.g, qc.b } or K.c.tx2 }
    end
    if (tt.worth.unpriced or 0) > 0 then lines[#lines + 1] = { "No price yet", Farm.Num(tt.worth.unpriced), K.c.tx3 } end
  end
  for i, r in ipairs(f.rows) do
    local l = lines[i]
    if l then
      r.value:ClearAllPoints(); r.value:SetPoint("TOPRIGHT", f, "TOPRIGHT", -PADX, -y); r.value:SetText(l[2]); r.value:Show()
      setColour(r.value, l[3] or K.c.tx)
      local vw = tonumber(r.value:GetStringWidth()) or 0
      r.label:ClearAllPoints(); r.label:SetPoint("TOPLEFT", f, "TOPLEFT", PADX, -y); r.label:SetWidth(math.max(40, inner - vw - 10))
      r.label:SetText(l[1]); r.label:Show(); setColour(r.label, l[4] or K.c.tx3)
      y = y + 19
    else r.label:Hide(); r.value:Hide() end
  end
  if compact then
    f.foot:Hide(); f.pause:Hide(); f.reset:Hide(); f.more:Hide()
    f:SetHeight(y - 6)
    return
  end
  f.foot:ClearAllPoints(); f.foot:SetPoint("TOPLEFT", f, "TOPLEFT", PADX, -(y + 3)); f.foot:SetPoint("TOPRIGHT", f, "TOPRIGHT", -PADX, -(y + 3))
  f.pause:SetLabel(paused and "Resume" or "Pause")
  local bw = math.floor((inner - 12) / 3)
  for i, b in ipairs({ f.pause, f.reset, f.more }) do
    b:SetWidth(bw); b:ClearAllPoints(); b:SetPoint("TOPLEFT", f, "TOPLEFT", PADX + (i - 1) * (bw + 6), -(y + 12))
  end
  f:SetHeight(y + 56)
end

---------------------------------------------------------------------------
-- The copy window (an export, plain text, ready for Ctrl+C)
---------------------------------------------------------------------------
local copyWin
function Farm.ShowText(text, title)
  if not copyWin then
    local w = CreateFrame("Frame", "H3z0UISBFarmCopy", UIParent)
    w:SetSize(560, 360)
    w:SetFrameStrata("DIALOG")
    w:SetPoint("CENTER")
    w:EnableMouse(true)
    if w.SetMovable then w:SetMovable(true) end
    if w.SetClampedToScreen then w:SetClampedToScreen(true) end
    if w.RegisterForDrag then w:RegisterForDrag("LeftButton") end
    w:SetScript("OnDragStart", function(self) if self.StartMoving then self:StartMoving() end end)
    w:SetScript("OnDragStop", function(self) if self.StopMovingOrSizing then self:StopMovingOrSizing() end end)
    K.DialogSurface(w, { plain = true })
    w.kicker, w.title = K.DialogHead(w, "Farming", "", { size = 20 })
    w.hint = UI.Text(w, 12, "muted"); w.hint:SetPoint("TOPRIGHT", -18, -18); w.hint:SetText("Ctrl+A, Ctrl+C to copy.")
    w.box = UI.TextBox(w)
    w.box:SetPoint("TOPLEFT", 16, -64); w.box:SetPoint("BOTTOMRIGHT", -16, 52)
    w.close = SL.Button(w, "secondary", "Close", function() w:Hide() end, 28)
    w.close:SetPoint("BOTTOMRIGHT", -16, 14)
    if UISpecialFrames then table.insert(UISpecialFrames, "H3z0UISBFarmCopy") end
    copyWin = w
  end
  copyWin.title:SetText(title or "Export")
  copyWin.box.edit:SetText(text or "")
  copyWin:Show()
  if copyWin.box.edit.SetFocus then copyWin.box.edit:SetFocus() end
  if copyWin.box.edit.HighlightText then copyWin.box.edit:HighlightText() end
end

---------------------------------------------------------------------------
-- The window
---------------------------------------------------------------------------
local win, V = nil, {}

-- a figure: a quiet label, a number, a quiet line under it
local function figure(parent, label)
  local n = CreateFrame("Frame", nil, parent)
  n:SetSize(10, 1)
  n.label = K.Text(n, "text", 12, "tx3"); n.label:SetText(label); n.label:SetPoint("TOPLEFT", 0, 0)
  n.value = K.Text(n, "semi", 20, "tx"); n.value:SetPoint("TOPLEFT", n.label, "BOTTOMLEFT", 0, -4)
  n.sub = K.Text(n, "text", 11.5, "tx3"); n.sub:SetPoint("TOPLEFT", n.value, "BOTTOMLEFT", 0, -3)
  function n:Fit(width)
    self:SetWidth(width)
    for _, fs in ipairs({ self.label, self.value, self.sub }) do fs:SetWidth(width) end
    self:SetHeight(68)
    return 68
  end
  return n
end

-- a table of rows: label, run, session
local function table3(parent)
  local n = CreateFrame("Frame", nil, parent)
  n:SetSize(10, 1)
  n.rows, n.n, n.runCol = {}, 0, true
  local function row(i)
    if not n.rows[i] then
      n.rows[i] = { label = K.Text(n, "text", 12.5, "tx2"), a = K.Text(n, "semi", 12.5, "tx", "RIGHT"), b = K.Text(n, "semi", 12.5, "tx", "RIGHT"),
        rule = K.Tex(n, nil, "BORDER", K.p.steel) }
      n.rows[i].rule:SetHeight(1); n.rows[i].rule:SetAlpha(0.10)
    end
    return n.rows[i]
  end
  function n:Set(rows, showRun)
    self.data, self.runCol = rows, showRun
    F.Invalidate(self)
  end
  function n:Fit(width)
    self:SetWidth(width)
    local data = rawget(self, "data") or {}
    local colW = math.min(150, math.floor(width * 0.28))
    local rowH = 22
    local used = 0
    for i, d in ipairs(data) do
      local r = row(i)
      local y = -(i - 1) * rowH
      r.label:ClearAllPoints(); r.label:SetPoint("TOPLEFT", self, "TOPLEFT", 0, y - 3)
      r.label:SetWidth(math.max(40, width - colW * (self.runCol and 2 or 1) - 8)); r.label:SetText(d.label); r.label:Show()
      r.b:ClearAllPoints(); r.b:SetPoint("TOPRIGHT", self, "TOPRIGHT", 0, y - 3); r.b:SetWidth(colW - 6); r.b:SetText(d.session or ""); r.b:Show()
      if self.runCol then
        r.a:ClearAllPoints(); r.a:SetPoint("TOPRIGHT", self, "TOPRIGHT", -colW, y - 3); r.a:SetWidth(colW - 6); r.a:SetText(d.run or ""); r.a:Show()
      else r.a:Hide() end
      r.rule:ClearAllPoints(); r.rule:SetPoint("TOPLEFT", self, "TOPLEFT", 0, y - rowH + 1); r.rule:SetPoint("TOPRIGHT", self, "TOPRIGHT", 0, y - rowH + 1); r.rule:Show()
      if d.dim then r.label:SetTextColor(K.c.tx3[1], K.c.tx3[2], K.c.tx3[3]) else r.label:SetTextColor(K.c.tx2[1], K.c.tx2[2], K.c.tx2[3]) end
      local vc = d.dim and d.head and K.c.tx3 or K.c.tx
      r.a:SetTextColor(vc[1], vc[2], vc[3]); r.b:SetTextColor(vc[1], vc[2], vc[3])
      used = i
    end
    for i = used + 1, #self.rows do local r = self.rows[i]; r.label:Hide(); r.a:Hide(); r.b:Hide(); r.rule:Hide() end
    local h = math.max(1, used * rowH)
    self:SetHeight(h)
    return h
  end
  return n
end

local function breakdown(tr, ts, o)
  local rows = {}
  local function add(label, a, b, dim, head) rows[#rows + 1] = { label = label, run = a, session = b, dim = dim, head = head } end
  local run, ses = Farm.Run(), Farm.Session()
  local function money(rr, group, kind) return Farm.Money((rr and (group == "spend" and rr.spend or rr.gold)[kind]) or 0) end
  add("", tr and "Run" or nil, "Session", true, true)
  add("Counted time", tr and (Farm.Clock(tr.seconds) .. (tr.counting and "" or " (paused)")) or nil, Farm.Clock(ts.seconds))
  for _, kd in ipairs(Farm.FARMED) do add(Farm.LABEL[kd], run and money(run, "gold", kd), money(ses, "gold", kd)) end
  for _, kd in ipairs(Farm.OTHER) do
    local any = ((run and run.gold[kd]) or 0) + (ses.gold[kd] or 0) > 0
    if any then add(Farm.LABEL[kd] .. (o.other and "" or " (not counted)"), run and money(run, "gold", kd), money(ses, "gold", kd), not o.other) end
  end
  add("Farmed in all", tr and Farm.Money(tr.farmed) or nil, Farm.Money(ts.farmed))
  for _, kd in ipairs(Farm.SPEND) do
    local any = ((run and run.spend[kd]) or 0) + (ses.spend[kd] or 0) > 0
    if any then add(kd == "other" and "Other spending" or Farm.LABEL[kd], run and money(run, "spend", kd), money(ses, "spend", kd)) end
  end
  add("Net", tr and Farm.Money(tr.net) or nil, Farm.Money(ts.net))
  if Farm.Opt("farmItems") then
    add("Items looted", tr and Farm.Num(tr.items) or nil, Farm.Num(ts.items))
    add("Item value (estimate)", tr and ("~" .. Farm.Money(tr.worth.total)) or nil, "~" .. Farm.Money(ts.worth.total))
    local unp = (tr and tr.worth.unpriced or 0) + ts.worth.unpriced
    if unp > 0 then add("Items without a price", tr and Farm.Num(tr.worth.unpriced) or nil, Farm.Num(ts.worth.unpriced), true) end
  end
  if xpApplies() then
    add("Experience", tr and Farm.Num(tr.xp) or nil, Farm.Num(ts.xp))
    add("Kills with experience", tr and Farm.Num(tr.kills) or nil, Farm.Num(ts.kills))
  end
  return rows
end

-- one saved run
local function historyRow(parent)
  local n = CreateFrame("Frame", nil, parent)
  n:SetSize(10, 46)
  n.title = K.Text(n, "semi", 13, "tx"); n.title:SetPoint("TOPLEFT", 0, -2)
  n.sub = K.Text(n, "text", 12, "tx3"); n.sub:SetPoint("TOPLEFT", n.title, "BOTTOMLEFT", 0, -3)
  n.export = UI.Button(n, "Copy", 56, 22, function() if n.rec then Farm.ShowText(Farm.Export(n.rec, SC.player and SC.player.name), "Farming run") end end)
  n.export.tooltip = "Shows this run as text you can copy."
  n.del = UI.Button(n, "Delete", 60, 22, function()
    if rawget(n, "confirmAt") and Farm.clock() - n.confirmAt < 3 then Farm:DeleteHistory(n.index); n.confirmAt = nil return end
    n.confirmAt = Farm.clock(); n.del.text:SetText("Sure?")
    if C_Timer and C_Timer.After then C_Timer.After(3.1, function() if n.del and n.del.text then n.del.text:SetText("Delete"); n.confirmAt = nil end end) end
  end)
  n.del.tooltip = "Click twice to delete this saved run."
  function n:Show_(rec, index)
    self.rec, self.index = rec, index
    local when = (date and rec.started and rec.started > 0) and date("%d %b, %H:%M", rec.started) or "?"
    self.title:SetText((rec.name and rec.name ~= "" and (rec.name .. "  ") or "") .. when .. "   " .. Farm.Clock(rec.seconds or 0))
    local bits = { Farm.Money(rec.farmed or 0) .. " farmed" }
    if rec.netH then bits[#bits + 1] = "net " .. Farm.Money(rec.netH) .. "/h" end
    bits[#bits + 1] = Farm.Num(rec.items or 0) .. " items"
    if (rec.worthTotal or 0) > 0 then bits[#bits + 1] = "~" .. Farm.Money(rec.worthTotal) .. " value" end
    self.sub:SetText(table.concat(bits, "  "))
    self.del.text:SetText("Delete"); self.confirmAt = nil
  end
  function n:Fit(width)
    self:SetWidth(width); self:SetHeight(46)
    self.del:ClearAllPoints(); self.del:SetPoint("TOPRIGHT", self, "TOPRIGHT", 0, -4)
    self.export:ClearAllPoints(); self.export:SetPoint("RIGHT", self.del, "LEFT", -6, 0)
    self.title:SetWidth(math.max(60, width - 136)); self.sub:SetWidth(math.max(60, width - 136))
    return 46
  end
  return n
end

-- an option row: a switch with its label
local function switchRow(parent, label, tip, get, set)
  local n = CreateFrame("Frame", nil, parent)
  n:SetSize(10, 30)
  n.cb = UI.Check(n, label, get, set, tip)
  n.cb:SetPoint("LEFT", n, "LEFT", 0, 0)
  function n:Fit(width)
    self:SetWidth(width); self:SetHeight(30)
    self.cb.labelMax = math.max(60, width - UI.SWITCH_W - 18)
    self.cb.label:SetWidth(math.min(self.cb.labelMax, (tonumber(self.cb.label:GetStringWidth()) or self.cb.labelMax) + 8))
    return 30
  end
  function n:Refresh() self.cb:SetChecked(get() and true or false) end
  return n
end

-- an option row: a label over a segmented choice
local function choiceRow(parent, label, tip, options, get, set)
  local n = CreateFrame("Frame", nil, parent)
  n:SetSize(10, 56)
  n.label = K.Text(n, "text", 13, "tx2"); n.label:SetText(label); n.label:SetPoint("TOPLEFT", 0, -2)
  n.choice = UI.Choice(n, options, 300, get, set)
  n.choice:SetPoint("TOPLEFT", n.label, "BOTTOMLEFT", 0, -6)
  n.tip = tip
  n:EnableMouse(true)
  n:SetScript("OnEnter", function(self) if SC.Tip and tip then SC.Tip.Label(self, tip, "bottom") end end)
  n:SetScript("OnLeave", function(self) if SC.Tip then SC.Tip.Hide(self) end end)
  function n:Fit(width)
    self:SetWidth(width); self:SetHeight(56)
    self.label:SetWidth(width)
    self.choice:SetWidth(math.min(width, 340))
    return 56
  end
  function n:Refresh() if self.choice.Update then self.choice:Update() end end
  return n
end

local function setting(key, value) SC.settings[key] = value; SC:Fire("SC_SETTINGS_CHANGED", key, value) end

local function buildWindow()
  local w = CreateFrame("Frame", "H3z0UISBFarmWindow", UIParent)
  w:SetSize(600, 660)
  w:SetFrameStrata("HIGH")
  w:SetPoint("CENTER", 0, 20)
  w:EnableMouse(true)
  if w.SetToplevel then w:SetToplevel(true) end
  if w.SetClampedToScreen then w:SetClampedToScreen(true) end
  if w.SetMovable then w:SetMovable(true) end
  if w.RegisterForDrag then w:RegisterForDrag("LeftButton") end
  w:SetScript("OnDragStart", function(self) if self.StartMoving then self:StartMoving() end end)
  w:SetScript("OnDragStop", function(self) if self.StopMovingOrSizing then self:StopMovingOrSizing() end end)
  K.DialogSurface(w)
  w.kicker, w.title = K.DialogHead(w, "Roster", "Farming", { size = 24 })
  w.close = K.IconButton(w, "close", 26, function() w:Hide() end)
  w.close:SetPoint("TOPRIGHT", -12, -14)
  if UISpecialFrames then table.insert(UISpecialFrames, "H3z0UISBFarmWindow") end

  local sa = F.ScrollArea(w, { bar = 6 })
  sa:SetPoint("TOPLEFT", w, "TOPLEFT", 22, -72)
  sa:SetPoint("BOTTOMRIGHT", w, "BOTTOMRIGHT", -18, 18)
  sa:SetSize(560, 570)   -- (the two anchors decide in the game; this is the size the offline harness reads)
  V.sa = sa

  -- Now: the figures for the run (or the session) and the controls
  V.now = F.TextBlock(sa, { style = "small", color = "tertiary", text = "" })
  sa:Add(V.now)
  local figs = F.Columns(sa, { thresholds = { { 0, 2 }, { 480, 4 } }, gap = 18, rowGap = 10 })
  V.figs = {}
  for i, label in ipairs({ "Gold / hour", "Net / hour", "Loot value / hour", "XP / hour" }) do V.figs[i] = figure(figs, label); figs:Add(V.figs[i]) end
  sa:Add(figs, { gap = 6 })
  V.actions = F.Actions(sa, { gap = 8 })
  V.start = SL.Button(V.actions, "primary", "Start a run", function() Farm:Start() end, 30)
  V.pause = SL.Button(V.actions, "secondary", "Pause", function() if Farm.Counting(Farm.Run()) then Farm:Pause() else Farm:ResumeRun() end end, 30)
  V.stop = SL.Button(V.actions, "secondary", "Stop and save", function() Farm:Stop(true) end, 30)
  V.reset = SL.Button(V.actions, "secondary", "Reset run", function() Farm:ResetRun() end, 30)
  V.show = SL.Button(V.actions, "secondary", "Show tracker", function() setting("farmShow", not Farm.Opt("farmShow")) end, 30)
  for _, b in ipairs({ V.start, V.pause, V.stop, V.reset, V.show }) do V.actions:Add(b) end
  sa:Add(V.actions, { gap = 12 })

  -- Where it came from
  V.break_ = F.Disclosure(sa, { key = "farm.breakdown", title = "Where it came from", open = true })
  V.table = table3(V.break_)
  V.break_:Add(V.table)
  V.worthNote = F.TextBlock(V.break_, { style = "caption", color = "tertiary", text = "" })
  V.break_:Add(V.worthNote, { gap = 8 })
  sa:Add(V.break_, { gap = 16 })

  -- Saved runs
  V.hist = F.Disclosure(sa, { key = "farm.history", title = "Saved runs", open = true })
  V.histEmpty = F.TextBlock(V.hist, { style = "small", color = "tertiary", text = "No saved runs yet. Start a run, then Stop and save." })
  V.hist:Add(V.histEmpty)
  V.histRows = {}
  V.histClear = SL.Button(V.hist, "secondary", "Clear saved runs", function()
    if V.clearAt and Farm.clock() - V.clearAt < 3 then Farm:ClearHistory(); V.clearAt = nil; V.histClear.text:SetText("Clear saved runs") return end
    V.clearAt = Farm.clock(); V.histClear.text:SetText("Click again to delete them all")
    if C_Timer and C_Timer.After then C_Timer.After(3.1, function() V.clearAt = nil; if V.histClear.text then V.histClear.text:SetText("Clear saved runs") end end) end
  end, 26)
  V.hist:Add(V.histClear, { gap = 10 })
  sa:Add(V.hist, { gap = 16 })

  -- Options
  V.opts = F.Disclosure(sa, { key = "farm.options", title = "Options", open = false })
  local rows = {}
  local function opt(node) V.opts:Add(node); rows[#rows + 1] = node end
  opt(switchRow(V.opts, "Show the tracker on screen", "The small card with your rates. Move and resize it on the Layout page; right-click it for the run controls.",
    function() return Farm.Opt("farmShow") == true end, function(v) setting("farmShow", v) end))
  opt(choiceRow(V.opts, "Tracker style", "The full card, or a single line.", { { "card", "Card" }, { "line", "One line" } },
    function() return Farm.Opt("farmMode") end, function(v) setting("farmMode", v) end))
  opt(choiceRow(V.opts, "Item values", "Best known: the auction value after the auction house's cut where a scan or Auctionator has one, else the vendor's price. Vendor only: just what a vendor pays.",
    { { "best", "Best known" }, { "vendor", "Vendor only" } }, function() return Farm.Opt("farmValue") end, function(v) setting("farmValue", v) end))
  opt(switchRow(V.opts, "Count mail, trade and auction money as gold", "Money from mail, trades and the auction house is kept apart from farming by default: it is often your own characters sending gold around.",
    function() return Farm.Opt("farmOther") == true end, function(v) setting("farmOther", v) end))
  opt(switchRow(V.opts, "Show items and their value", "The items looted and what they are worth (an estimate, never added to the gold).",
    function() return Farm.Opt("farmItems") ~= false end, function(v) setting("farmItems", v) end))
  opt(switchRow(V.opts, "Show experience", "Experience per hour and kills that gave experience (hidden at the level cap).",
    function() return Farm.Opt("farmXP") ~= false end, function(v) setting("farmXP", v) end))
  V.optRows = rows
  sa:Add(V.opts, { gap = 16 })

  V.foot = F.TextBlock(sa, { style = "caption", color = "tertiary",
    text = "Counted from your own money, loot and experience messages. Nothing is read from combat. Saved runs stay when you reset H3z0 UI's settings." })
  sa:Add(V.foot, { gap = 18 })
  F.Refit(sa, 540)
  w:Hide()
  return w
end

local function rebuildHistory()
  if not win then return end
  local h = Farm.History()
  -- only when the list changed (the window repaints every second)
  local sig = #h .. ":" .. tostring(h[1] and h[1].started) .. ":" .. tostring(h[#h] and h[#h].started) .. ":" .. tostring(h[1] and h[1].seconds)
  if sig == V.histSig then return end
  V.histSig = sig
  while #V.histRows < #h do V.histRows[#V.histRows + 1] = historyRow(V.hist) end
  V.hist.body:Clear(false)
  V.hist.body:Add(V.histEmpty); V.histEmpty:SetShown(#h == 0)
  for i = 1, #h do
    local r = V.histRows[i]
    r:Show_(h[i], i); r:Show()
    V.hist.body:Add(r, { gap = 4 })
  end
  for i = #h + 1, #V.histRows do V.histRows[i]:Hide() end
  V.histClear:SetShown(#h > 0)
  V.hist.body:Add(V.histClear, { gap = 10 })
  V.hist:SetTitle("Saved runs" .. (#h > 0 and (" (" .. #h .. ")") or ""))
end

function Farm.PaintWindow()
  if not (win and win:IsShown()) then return end
  local tr, ts, run = totals()
  local o = Farm.Opts()
  local t = tr or ts
  V.now:SetText(run and ((Farm.Counting(run) and "Run going: " or "Run paused: ") .. Farm.Clock(tr.seconds) .. " counted" .. (run.name and ("  -  " .. run.name) or "") ..
    (run.note and ("  (" .. run.note .. ")") or "")) or ("This session: " .. Farm.Clock(ts.seconds) .. ". Start a run to count one stretch of farming."))
  local function figSet(i, value, sub) V.figs[i].value:SetText(value); V.figs[i].sub:SetText(sub or "") end
  local after = (t.seconds < Farm.MIN_RATE_SECONDS) and "after a minute" or ""
  figSet(1, hourly(t.farmedH), t.farmedH and (Farm.Money(t.farmed) .. " in all") or after)
  figSet(2, hourly(t.netH), t.netH and ("after " .. Farm.Money(t.spent) .. " spent") or after)
  figSet(3, t.worthH and ("~" .. Farm.Money(t.worthH)) or DASH, "an estimate")
  figSet(4, t.xpH and Farm.Num(t.xpH) or DASH, Farm.Num(t.kills) .. " kills with experience")
  V.figs[3]:SetShown(Farm.Opt("farmItems") ~= false)
  V.figs[4]:SetShown(xpApplies())
  V.start:SetShown(run == nil)
  V.pause:SetShown(run ~= nil); if run then V.pause.text:SetText(Farm.Counting(run) and "Pause" or "Resume") end
  V.stop:SetShown(run ~= nil)
  V.reset:SetShown(run ~= nil)
  V.show.text:SetText(Farm.Opt("farmShow") and "Hide tracker" or "Show tracker")
  V.table:Set(breakdown(tr, ts, o), tr ~= nil)
  V.worthNote:SetText("Item value: " .. Farm.WorthNote(t.worth, Farm.Opt("farmValue")) .. ". It is an estimate and is never added to the gold.")
  rebuildHistory()
  for _, r in ipairs(V.optRows or {}) do if r.Refresh then r:Refresh() end end
  F.Invalidate(V.sa.content)
end

function Farm.Window()
  if not win then win = buildWindow(); Farm.win = win; Farm.V = V end
  return win
end
function Farm.ToggleWindow()
  local w = Farm.Window()
  if w:IsShown() then w:Hide() else w:Show(); Farm.PaintWindow(); Farm.Refresh() end
end
function Farm.OpenWindow()
  local w = Farm.Window()
  if not w:IsShown() then w:Show() end
  Farm.PaintWindow()
end

---------------------------------------------------------------------------
-- Keeping both up to date
---------------------------------------------------------------------------
local ticking, dirty = false, false
function Farm.Refresh()
  if card then
    local want = Farm.Opt("farmShow") == true
    if card:IsShown() ~= want then card:SetShown(want) end
    Farm.PaintCard()
  end
  Farm.PaintWindow()
end
local function tick()
  ticking = false
  if (card and card:IsShown()) or (win and win:IsShown()) then Farm.Refresh(); if C_Timer and C_Timer.After then ticking = true; C_Timer.After(1, tick) end end
end
local function kick()
  if not ticking and C_Timer and C_Timer.After and ((card and card:IsShown()) or (win and win:IsShown())) then ticking = true; C_Timer.After(1, tick) end
end
SC:Listen("SC_FARM_CHANGED", function()
  if dirty then return end
  dirty = true
  local function go() dirty = false; Farm.Refresh(); kick() end
  if C_Timer and C_Timer.After then C_Timer.After(0.2, go) else go() end
end)
SC:Listen("SC_SETTINGS_CHANGED", function(k)
  if type(k) == "string" and k:sub(1, 4) == "farm" then Farm.Refresh(); kick() end
end)
SC:Listen("SC_LOCK_CHANGED", function() if card then Farm.Refresh() end end)
