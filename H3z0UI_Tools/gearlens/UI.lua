-- Stormcall GearSense: what you see on an item tooltip (approved design
-- "Field Kit with brass", docs/design/HYBRID.md; V11 Stormlight: SL.Slot pairs, V11 chevrons).
--
--   Hover   at most three short lines added to Blizzard's own tooltip:
--           the verdict and who it's for ("Shift: compare" on the right),
--           your other specs in one line, and an amber caution only when
--           there is one. A status line (wishlist, saved set, BiS claim)
--           comes first when it applies.
--   Shift   the comparison panel beside the tooltip: the verdict banner,
--           what you wear vs this item, the ranked stats in aligned
--           columns, your other specs, how GearSense decided, the stat
--           order and its source, and the beta warning. It flips to the
--           other side at a screen edge. Bags' inspector opens the same panel.
-- Never a percentage unless a profile has published weights (none do yet).

local SC = H3z0UI_SB
local U = SC.U
local G = SC.GearSense
local S = G.style
local K = SC.Kit

local function col(c, t) return K.col(c, t) end

-- "+12 Agility" in the gain/loss colour.
function G:DeltaText(d)
  local c = d.delta > 0 and S.gain or S.loss
  local n = G:Num(d.delta, true)
  return col(c, n) .. " " .. col(S.textDim, G:Label(d.stat) or d.stat)
end

function G:ReasonLine(r, all)
  local bits = {}
  local n = all and 99 or 3
  for i = 1, math.min(n, #r.gains) do table.insert(bits, G:DeltaText(r.gains[i])) end
  for i = 1, math.min(n, #r.losses) do table.insert(bits, G:DeltaText(r.losses[i])) end
  if #bits == 0 then return nil end
  return table.concat(bits, "   ")
end

-- The guide's stat order as one line: "Spell Power > Hit > Haste".
function G:OrderLine(p)
  if not (p and p.priority) then return nil end
  local tiers = {}
  for _, tier in ipairs(p.priority) do
    local names = {}
    for _, s in ipairs(tier) do table.insert(names, G.tokenShort[s] or G.statLabel[s] or s) end
    table.insert(tiers, table.concat(names, " / "))
  end
  return table.concat(tiers, p.ordered == false and ", " or " > ")
end

function G:Who(r) return string.format(G.roleText[r.role] or "for %s", r.spec or "?") end
function G:Pct(r) return (r.level == "model" and r.pct) and string.format("%+.1f%%", r.pct) or nil end

-- Lines about the item itself, not one spec.
function G:ItemNotes(res)
  local out = {}
  if res.unusable then table.insert(out, col(S.loss, res.unusableWhy or "You can't use this item")) end
  if res.notYet then table.insert(out, col(S.textDim, "Usable at level " .. res.notYet)) end
  if res.situational then table.insert(out, col(S.textDim, "Situational: " .. res.situational)) end
  return out
end

---------------------------------------------------------------------------
-- Placement beside an anchor (tooltip, inspector), flipping at screen edges.
---------------------------------------------------------------------------
local function screen()
  local w = tonumber(UIParent and UIParent.GetWidth and UIParent:GetWidth())
  local h = tonumber(UIParent and UIParent.GetHeight and UIParent:GetHeight())
  if w and w > 0 and h and h > 0 then return w, h end
end

-- A frame's rectangle in UIParent's coordinates (left, bottom, right, top).
local function rectOf(fr)
  if type(fr) ~= "table" or not fr.GetLeft then return nil end
  local l, b, r, t = tonumber(fr:GetLeft()), tonumber(fr:GetBottom()), tonumber(fr:GetRight()), tonumber(fr:GetTop())
  if not (l and b and r and t) then return nil end
  local s = (tonumber(fr.GetEffectiveScale and fr:GetEffectiveScale()) or 1) / (tonumber(UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()) or 1)
  return { l * s, b * s, r * s, t * s }
end
local function overlap(a, b)
  if not (a and b) then return 0 end
  local w = math.min(a[3], b[3]) - math.max(a[1], b[1])
  local h = math.min(a[4], b[4]) - math.max(a[2], b[2])
  return (w > 0 and h > 0) and w * h or 0
end
-- The top-level window a frame sits in (the bags window for a bag item).
local function windowOf(fr)
  local n = 0
  while type(fr) == "table" and fr.GetParent and n < 20 do
    local p = fr:GetParent()
    if p == nil or p == UIParent or type(p) ~= "table" then return fr end
    fr, n = p, n + 1
  end
end

-- Beside the tooltip, never over the item you're hovering, and outside the
-- window it's in (your bags) when there's room. Tries left, right, below and
-- above the tooltip; if none fits on screen, the spot that hides the least
-- of that window (and none of the item). -> the side used.
function G:Place(f, anchor, kind)
  f:ClearAllPoints()
  if not anchor then f:SetPoint("CENTER"); return "center" end
  local sw, sh = screen()
  local T = rectOf(anchor)
  local fw, fh = f:GetWidth() or 0, f:GetHeight() or 0
  if not (T and sw) then
    f:SetPoint("TOPLEFT", anchor, "TOPRIGHT", 4, 0)
    return "right"
  end
  local owner = anchor.GetOwner and anchor:GetOwner()
  local O = owner ~= anchor and rectOf(owner) or nil
  local Wn = O and rectOf(windowOf(owner)) or nil
  if Wn and overlap(Wn, T) > 0.5 * (T[3] - T[1]) * (T[4] - T[2]) then Wn = nil end   -- the tooltip is inside it: nothing to avoid
  local g = 4
  local cands = {
    { "left", T[1] - g - fw, T[4] - fh }, { "left", T[1] - g - fw, T[2] },
    { "right", T[3] + g, T[4] - fh }, { "right", T[3] + g, T[2] },
    { "below", T[3] - fw, T[2] - g - fh }, { "below", T[1], T[2] - g - fh },
    { "above", T[3] - fw, T[4] + g }, { "above", T[1], T[4] + g },
    -- Diagonals: when the sides don't fit, a corner hides the least.
    { "below-left", T[1] - g - fw, T[2] - g - fh }, { "below-right", T[3] + g, T[2] - g - fh },
    { "above-left", T[1] - g - fw, T[4] + g }, { "above-right", T[3] + g, T[4] + g },
  }
  -- Also: just outside the window, on the tooltip's side of it.
  if Wn then
    table.insert(cands, { "beside-window", Wn[1] - g - fw, T[4] - fh })
    table.insert(cands, { "beside-window", Wn[3] + g, T[4] - fh })
  end
  -- The tooltip's top (name, stats) matters more than its last lines,
  -- which are GearSense's own and repeated in the panel.
  local Ttop = { T[1], T[2] + 0.3 * (T[4] - T[2]), T[3], T[4] }
  local best, bestScore
  for _, c in ipairs(cands) do
    local x, y = c[2], c[3]
    local fits = x >= 0 and y >= 0 and x + fw <= sw and y + fh <= sh
    -- Off screen: slide it on (as clamping would) and score that.
    x = math.max(0, math.min(x, sw - fw)); y = math.max(0, math.min(y, sh - fh))
    local P = { x, y, x + fw, y + fh }
    if overlap(P, O) == 0 then
      local score = overlap(P, Wn) * 8 + overlap(P, T) + overlap(P, Ttop) * 3 + (fits and 0 or 1)
      if not bestScore or score < bestScore then best, bestScore = { c[1], x, y, P }, score end
      if score == 0 then break end
    end
  end
  if not best then   -- nothing avoids the item (tiny screen): right of the tooltip, clamped
    local x = math.max(0, math.min(T[3] + g, sw - fw)); local y = math.max(0, math.min(T[4] - fh, sh - fh))
    best = { "right", x, y, { x, y, x + fw, y + fh } }
  end
  f:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", best[2], best[3])
  f.placed = best[4]
  return best[1]
end

---------------------------------------------------------------------------
-- Hover: lines in the tooltip
---------------------------------------------------------------------------
-- V11: the arrows are the Stormlight utility chevrons (V11_U_chev_up / chev_down, 64 px monoline glyphs), tinted by the verdict.
local UP = "|T" .. K.tex("V11_U_chev_up") .. ":11:11:0:0:64:64:0:64:0:64:%d:%d:%d|t "
local DOWN = "|T" .. K.tex("V11_U_chev_down") .. ":11:11:0:0:64:64:0:64:0:64:%d:%d:%d|t "
local function glyph(verdict, c)
  local tpl = (verdict == "upgrade" or verdict == "likely-upgrade") and UP or ((verdict == "downgrade" or verdict == "likely-downgrade") and DOWN or nil)
  if not tpl then return "" end
  return string.format(tpl, math.floor(c[1] * 255), math.floor(c[2] * 255), math.floor(c[3] * 255))
end

-- -> list of { left, right, wrap } for the tooltip (also used by tests).
-- opts (the Stormcall.Tip provider path): cap = most lines (3), suppressVerdict = the row that opened the tooltip already shows the decision
-- (no verdict line; the caution and your other specs remain). Capped: verdict first, then the one caution, a status, your other specs, notes.
-- Without opts the full list comes back (tests, diagnostics).
function G:TooltipLines(res, opts)
  local out = {}
  local r = res.primary
  if not r then
    -- An item you can't equip: say why, and nothing else.
    if res.unusable then table.insert(out, { col(S.loss, res.unusableWhy or "You can't use this item") }) end
    return out
  end
  opts = opts or {}
  local status = G.Status and G:Status(res.link)
  local c = S.verdict[r.verdict] or S.verdict["no-data"]
  local pct = G:Pct(r)
  local verdict = { glyph(r.verdict, c) .. col(c, G:VerdictText(r)) .. " " .. col(S.textDim, G:Who(r)) .. (pct and col(c, "  " .. pct) or ""),
                    col(S.textFaint, "Shift: compare") }
  -- the other specs, one short verdict each (each spec once: the first row for it wins)
  local others, seenSpec = {}, { [r.spec or ""] = true }
  for i = 2, #res.rows do
    local o = res.rows[i]
    if #others < 4 and not seenSpec[o.spec or ""] then
      seenSpec[o.spec or ""] = true
      local oc = S.verdict[o.verdict] or S.verdict["no-data"]
      table.insert(others, col(S.textDim, o.spec .. ": ") .. col(oc, G:VerdictText(o):lower()))
    end
  end
  local othersLine = others[1] and { table.concat(others, col(S.textFaint, "  ·  ")), nil, true } or nil
  local caution = (r.cautions and r.cautions[1]) and { col(S.caution, r.cautions[1]), nil, true } or nil
  local statusLine = status and { col(S.status, status) } or nil
  if not opts.cap then
    if statusLine then table.insert(out, statusLine) end
    table.insert(out, verdict)
    if othersLine then table.insert(out, othersLine) end
    if caution then table.insert(out, caution) end
    for _, n in ipairs(G:ItemNotes(res)) do table.insert(out, { n }) end
    return out
  end
  local want = {}
  if not opts.suppressVerdict then want[#want + 1] = { "verdict", verdict } end
  if othersLine then want[#want + 1] = { "others", othersLine } end
  if caution then want[#want + 1] = { "caution", caution } end
  if statusLine then want[#want + 1] = { "status", statusLine } end
  for _, n in ipairs(G:ItemNotes(res)) do want[#want + 1] = { "note", { n } } end
  local picked = {}
  for i = 1, math.min(opts.cap, #want) do picked[#picked + 1] = want[i] end
  local rank = { verdict = 1, status = 2, others = 3, caution = 4, note = 5 }   -- display order
  table.sort(picked, function(a, b) return rank[a[1]] < rank[b[1]] end)
  for _, w in ipairs(picked) do out[#out + 1] = w[2] end
  return out
end

-- Adds the lines to a tooltip. With a Stormcall.Tip provider context the lines go through ctx:Line (one spacer, the shared budget, capped at 3).
function G:AddToTooltip(tooltip, res, ctx)
  local lines = G:TooltipLines(res, ctx and { cap = 3, suppressVerdict = ctx.suppressVerdict } or nil)
  if not lines[1] then return 0 end
  if ctx then
    for _, l in ipairs(lines) do ctx:Line(l[1], l[2], 1, 1, 1) end
    return #lines
  end
  if tooltip.AddLine then tooltip:AddLine(" ") end
  for _, l in ipairs(lines) do
    if l[2] and tooltip.AddDoubleLine then tooltip:AddDoubleLine(l[1], l[2], 1, 1, 1, 1, 1, 1)
    elseif tooltip.AddLine then tooltip:AddLine(l[1], 1, 1, 1, l[3] and true or false) end
  end
  if tooltip.Show then tooltip:Show() end
  return #lines
end

---------------------------------------------------------------------------
-- Shift: the comparison panel
---------------------------------------------------------------------------
local cmp
local ROWS, OTHERS, FOOT = 9, 5, 5
local W = 344

local function buildCompare()
  cmp = CreateFrame("Frame", "H3z0UISBGearCompare", UIParent)
  cmp:SetFrameStrata("TOOLTIP")
  cmp:SetClampedToScreen(true)
  cmp:SetWidth(W)
  K.Frame(cmp, { alpha = 0.97, trim = 0.28 })
  cmp.ban = K.Slice(cmp, "Panel", 16, "BORDER")
  cmp.ban:SetPoint("TOPLEFT", 1, -1); cmp.ban:SetPoint("TOPRIGHT", -1, -1); cmp.ban:SetHeight(40)
  cmp.verdict = K.Text(cmp, "bold", 17, "tx"); cmp.verdict:SetPoint("TOPLEFT", 14, -12)
  cmp.who = K.Text(cmp, "text", 13.5, "tx2"); cmp.who:SetPoint("BOTTOMLEFT", cmp.verdict, "BOTTOMRIGHT", 9, 1)
  cmp.brand = SC.Stormlight.Label(cmp, "Gear Lens"); cmp.brand:SetJustifyH("RIGHT"); cmp.brand:SetPoint("TOPRIGHT", -16, -16)
  cmp.pair = {}
  for i = 1, 2 do
    local p = {}
    -- V11: worn and this item in the SL.Slot material (rarity light), the caption as a tracked label.
    p.slot = CreateFrame("Frame", nil, cmp); SC.Stormlight.Slot(p.slot, 32)
    p.icon, p.edge = p.slot, p.slot.rim
    p.cap = SC.Stormlight.Label(cmp, ""); p.cap:SetPoint("TOPLEFT", p.slot, "TOPRIGHT", 8, 0)
    p.name = K.Text(cmp, "text", 13, "tx2"); p.name:SetPoint("TOPLEFT", p.cap, "BOTTOMLEFT", 0, -1); p.name:SetWidth(W / 2 - 14 - 30 - 12)
    cmp.pair[i] = p
  end
  cmp.pair[1].cap:SetLabel("Worn"); cmp.pair[2].cap:SetLabel("This item")
  local function cols(parent, size, role)
    return { k = K.Text(parent, "semi", 11.5, "tx3"), n = K.Text(parent, role or "text", size, "tx"),
             a = K.Text(parent, role or "text", size, "tx3", "RIGHT"), b = K.Text(parent, role or "text", size, "tx", "RIGHT"),
             d = K.Text(parent, "bold", size, "tx", "RIGHT"), rule = K.Rule(parent) }
  end
  cmp.head = cols(cmp, 12, "semi")
  cmp.head.k:SetText("#"); cmp.head.n:SetText("Ranked stat"); cmp.head.a:SetText("Worn"); cmp.head.b:SetText("This"); cmp.head.d:SetText("Change")
  for _, k in ipairs({ "n", "a", "b", "d" }) do cmp.head[k]:SetTextColor(K.c.tx3[1], K.c.tx3[2], K.c.tx3[3]) end
  cmp.rows = {}
  for i = 1, ROWS do cmp.rows[i] = cols(cmp, 14) end
  cmp.rule1 = K.Rule(cmp); cmp.rule2 = K.Rule(cmp)
  cmp.others = {}
  for i = 1, OTHERS do cmp.others[i] = { l = K.Text(cmp, "text", 13, "tx2"), r = K.Text(cmp, "semi", 13, "tx", "RIGHT") } end
  cmp.cautions = K.Text(cmp, "text", 13, "cau"); if cmp.cautions.SetWordWrap then cmp.cautions:SetWordWrap(true) end
  cmp.foot = {}
  for i = 1, FOOT do local f = K.Text(cmp, "text", 12.5, "tx3"); if f.SetWordWrap then f:SetWordWrap(true) end; f:SetWidth(W - 28); cmp.foot[i] = f end
  -- opened with a click (the bags' Compare): it stays until closed, with a close button and Esc
  cmp.close = K.IconButton(cmp, "close", 22, function() cmp.pinned = nil; cmp:Hide() end, "Close")
  cmp.close:SetPoint("TOPRIGHT", -6, -6); cmp.close:Hide()
  cmp:SetScript("OnHide", function() cmp.pinned = nil end)
  if UISpecialFrames then table.insert(UISpecialFrames, "H3z0UISBGearCompare") end
  cmp:Hide()
end

local function height(fs, fallback) return tonumber(fs.GetStringHeight and fs:GetStringHeight()) or fallback end

-- Ranked stats for the compare table: worn and this item's totals per
-- token, in the guide's order, then stats the guide doesn't rank.
function G:CompareRows(res, r)
  local p = r and r.profile
  local new = G.Stats(res.link)
  local old = res.equipped and G.Stats(res.equipped) or {}
  local function sum(st, tok)
    local v = 0
    for _, key in ipairs(G.tokens[tok] or { tok }) do v = v + (st[key] or 0) end
    for _, sc in ipairs((tok == "SP" and p and p.schools) or {}) do v = v + (st[G.schoolKey(sc)] or 0) end
    return v
  end
  local out = {}
  for i, tier in ipairs(p and p.priority or {}) do
    for _, tok in ipairs(tier) do
      local a, b = sum(old, tok), sum(new, tok)
      if a ~= 0 or b ~= 0 then table.insert(out, { tier = tostring(i), name = G.tokenLabel[tok] or tok, a = a, b = b, rating = G.ratingToken[tok] }) end
    end
  end
  for _, o in ipairs(r and r.other or {}) do
    table.insert(out, { tier = "–", name = G:Label(o.stat) or o.stat, a = old[o.stat] or 0, b = new[o.stat] or 0, unranked = true, rating = G:IsRating(o.stat) })
  end
  return out
end

-- No verdict (you can't use it yet, or no spec is known): still the two items side by side, every stat that differs, and why
-- there is no verdict.
local function plainRow(res, link)
  if not res.equipped and res.item then res.equipped = G:Equipped(res.item) end
  local new, old = G.Stats(link), res.equipped and G.Stats(res.equipped) or {}
  local r = { verdict = "no-data", level = "none", gains = {}, losses = {}, other = {}, notes = {}, cautions = {}, detail = {}, plain = true }
  local keys = {}
  for k in pairs(new) do keys[k] = true end
  for k in pairs(old) do keys[k] = true end
  for k in pairs(keys) do
    local d = (new[k] or 0) - (old[k] or 0)
    if d ~= 0 and G:Label(k) then table.insert(r.other, { stat = k, delta = d, tier = 99 }) end
  end
  table.sort(r.other, function(a, b) return math.abs(a.delta) > math.abs(b.delta) end)
  if res.unusable then
    r.head = "No verdict"; r.who = res.why or res.unusableWhy or "You can't use this item"
  elseif res.why then
    r.head = "No verdict"; r.who = res.why
  else
    r.head = "Stats side by side"; r.who = "No spec known yet"
    table.insert(r.cautions, "Your spec could not be read from your talents. Type /h3z0ui gear spec <name> to set it and get a verdict.")
  end
  return r
end

function G:ShowCompare(link, anchor, res, pinned)
  res = res or (link and G:Evaluate(link))
  if not (res and res.slot) then return nil end
  if not cmp then buildCompare() end
  -- a hover panel never replaces one opened with a click
  if not pinned and cmp.pinned and cmp:IsShown() then return nil end
  cmp.pinned = pinned and true or nil
  cmp:EnableMouse(cmp.pinned and true or false)
  cmp:SetFrameStrata(cmp.pinned and "DIALOG" or "TOOLTIP")
  cmp.close:SetShown(cmp.pinned and true or false)
  cmp.brand:ClearAllPoints(); cmp.brand:SetPoint("TOPRIGHT", cmp.pinned and -34 or -16, -16)
  local r = res.primary or plainRow(res, link)
  local c = S.verdict[r.verdict] or S.verdict["no-data"]
  cmp.ban:SetVertexColor(c[1], c[2], c[3], 0.12)
  cmp.verdict:SetText(r.head or G:VerdictText(r)); cmp.verdict:SetTextColor(c[1], c[2], c[3])
  local pct = G:Pct(r)
  cmp.who:SetText(r.who or (G:Who(r) .. (pct and ("  " .. pct) or "")))
  local y = -50
  local newInfo, oldInfo = U.ItemInfo(link), res.equipped and U.ItemInfo(res.equipped)
  for i, info in ipairs({ oldInfo or false, newInfo or false }) do
    local p = cmp.pair[i]
    p.slot:ClearAllPoints(); p.slot:SetPoint("TOPLEFT", 14 + (i - 1) * (W / 2 - 7), y)
    p.slot:SetQuality(info and info.quality or 1); p.slot:SetIcon(info and info.icon or nil)
    p.name:SetText(info and info.name or "Nothing equipped")
  end
  y = y - 42
  local function placeRow(rw, yy)
    rw.k:ClearAllPoints(); rw.k:SetPoint("TOPLEFT", 14, yy - 1)
    rw.n:ClearAllPoints(); rw.n:SetPoint("TOPLEFT", 34, yy)
    rw.d:ClearAllPoints(); rw.d:SetPoint("TOPRIGHT", -14, yy); rw.d:SetWidth(52)
    rw.b:ClearAllPoints(); rw.b:SetPoint("TOPRIGHT", rw.d, "TOPLEFT", -4, 0); rw.b:SetWidth(46)
    rw.a:ClearAllPoints(); rw.a:SetPoint("TOPRIGHT", rw.b, "TOPLEFT", -4, 0); rw.a:SetWidth(46)
  end
  placeRow(cmp.head, y); cmp.head.rule:ClearAllPoints(); cmp.head.rule:SetPoint("TOPLEFT", 14, y - 18); cmp.head.rule:SetPoint("TOPRIGHT", -14, y - 18)
  y = y - 22
  local rows = G:CompareRows(res, r)
  for i, rw in ipairs(cmp.rows) do
    local d = rows[i]
    local show = d ~= nil
    for _, k in ipairs({ "k", "n", "a", "b", "d" }) do rw[k]:SetShown(show) end
    rw.rule:SetShown(show and i < #rows and i < ROWS)
    if show then
      placeRow(rw, y - 4)
      rw.k:SetText(d.tier); rw.n:SetText(d.name)
      local nc = d.unranked and K.c.tx3 or K.c.tx
      rw.n:SetTextColor(nc[1], nc[2], nc[3])
      rw.a:SetText(d.a ~= 0 and G:Num(d.a) or "–"); rw.b:SetText(d.b ~= 0 and G:Num(d.b) or "–")
      local delta = d.b - d.a
      rw.d:SetText(G:Num(delta, true))
      local dc = (d.unranked or delta == 0) and K.c.tx3 or (delta > 0 and K.c.pos or K.c.neg)
      rw.d:SetTextColor(dc[1], dc[2], dc[3])
      rw.rule:ClearAllPoints(); rw.rule:SetPoint("TOPLEFT", 14, y - 26); rw.rule:SetPoint("TOPRIGHT", -14, y - 26)
      y = y - 26
    end
  end
  -- Cautions (amber), then other specs.
  if r.cautions and r.cautions[1] then
    cmp.cautions:SetWidth(W - 28); cmp.cautions:SetText(table.concat(r.cautions, "\n"))
    cmp.cautions:ClearAllPoints(); cmp.cautions:SetPoint("TOPLEFT", 14, y - 8); cmp.cautions:Show()
    y = y - 8 - height(cmp.cautions, 16 * #r.cautions)
  else
    cmp.cautions:Hide()
  end
  local n = 0
  local list, seenSpec = {}, { [r.spec or ""] = true }
  for i = 2, #(res.rows or {}) do
    local rr = res.rows[i]
    if not seenSpec[rr.spec or ""] then seenSpec[rr.spec or ""] = true; list[#list + 1] = rr end
  end
  for i, o in ipairs(cmp.others) do
    local rr = list[i]
    if rr then
      if n == 0 then y = y - 10; cmp.rule1:ClearAllPoints(); cmp.rule1:SetPoint("TOPLEFT", 14, y); cmp.rule1:SetPoint("TOPRIGHT", -14, y); cmp.rule1:Show(); y = y - 8 end
      n = n + 1
      local oc = S.verdict[rr.verdict] or S.verdict["no-data"]
      local who = rr.spec .. (({ plan = " (plan)", other = " (other talents)", tank = " (tanking)", pvp = " (PvP)" })[rr.role or ""] or "")
      o.l:SetText(who); o.r:SetText(G:VerdictText(rr)); o.r:SetTextColor(oc[1], oc[2], oc[3])
      o.l:ClearAllPoints(); o.l:SetPoint("TOPLEFT", 14, y); o.r:ClearAllPoints(); o.r:SetPoint("TOPRIGHT", -14, y)
      o.l:Show(); o.r:Show()
      y = y - 18
    else
      o.l:Hide(); o.r:Hide()
    end
  end
  if n == 0 then cmp.rule1:Hide() end
  -- How it was decided, what isn't counted, the source, the beta warning.
  y = y - 8
  cmp.rule2:ClearAllPoints(); cmp.rule2:SetPoint("TOPLEFT", 14, y); cmp.rule2:SetPoint("TOPRIGHT", -14, y)
  y = y - 8
  local p = r.profile
  local foot = r.plain and { "Every stat that differs; nothing is weighed." } or {
    (r.level == "dominance" and (r.verdict == "downgrade" or r.verdict == "likely-downgrade") and G.evidenceLong.dominanceDown) or G.evidenceLong[r.level] or "",
    p and ("Stat order: " .. (G:OrderLine(p) or "?")) or "",
    p and (p.sourceLine or "") or "",
    "Beta guidance: stat lists may change after launch.",
  }
  -- Ratings are the game's own numbers, never converted to percent here.
  for i = 1, math.min(#rows, ROWS) do
    if rows[i].rating then
      table.insert(foot, 2, "Ratings are the game's numbers, not percentages; Forever's conversion isn't verified.")
      break
    end
  end
  local fi = 0
  for _, t in ipairs(foot) do
    if t ~= "" then
      fi = fi + 1
      local fs = cmp.foot[fi]
      fs:SetText(t); fs:ClearAllPoints(); fs:SetPoint("TOPLEFT", 14, y); fs:Show()
      y = y - height(fs, 15) - 3
    end
  end
  for i = fi + 1, FOOT do cmp.foot[i]:Hide() end
  cmp:SetHeight(-y + 10)
  if cmp.pinned and anchor and anchor ~= UIParent and anchor.GetLeft then
    -- opened with a click: right beside the window it came from (the bags, or the item card), top-aligned, on the side with room
    cmp:ClearAllPoints()
    local left = tonumber(anchor:GetLeft()) or 0
    local right = tonumber(anchor:GetRight()) or 0
    local sw = tonumber(UIParent:GetWidth()) or 0
    local w = (tonumber(cmp:GetWidth()) or W) + 8
    if left >= w or (sw - right) < w then
      cmp:SetPoint("TOPRIGHT", anchor, "TOPLEFT", -8, 0); cmp.side = "left"
    else
      cmp:SetPoint("TOPLEFT", anchor, "TOPRIGHT", 8, 0); cmp.side = "right"
    end
  else
    cmp.side = G:Place(cmp, anchor, "card")
  end
  cmp:Show()
  G.compare = cmp
  return cmp
end

function G:HideCompare(force) if cmp and (force or not cmp.pinned) then cmp:Hide() end end

---------------------------------------------------------------------------
-- Hooking the tooltip
---------------------------------------------------------------------------
function G:Hide()
  G:HideCompare()
  G.shown = nil
end

-- Hover: lines in the tooltip; with Shift, the comparison panel too. ctx = the Tip provider context (lines within its budget).
-- Returns the panel (Shift) and the evaluation.
function G:Show(link, anchor, shift, tooltip, ctx)
  G:Hide()
  if not G:Get("tooltip") then return nil end
  local res = G:Evaluate(link)
  if not res.slot then return nil end
  G.shown = { link = link, anchor = anchor }
  if tooltip then G:AddToTooltip(tooltip, res, ctx) end
  if shift then return G:ShowCompare(link, anchor, res), res end
  return nil, res
end

-- One Stormcall.Tip item provider (order 10: first under the native text): replaces the module's own TooltipDataProcessor post-call.
local function provider(tooltip, data, ctx)
  if tooltip ~= GameTooltip then return end
  -- Hide UI (Addons page): no tooltip lines or panel; its judgement keeps working.
  if SC.Scope and SC.Scope:Hidden("H3z0UI_Tools") then return end
  local link = tooltip.GetItem and select(2, U.Safe(tooltip.GetItem, tooltip))
  if link then pcall(G.Show, G, link, tooltip, IsShiftKeyDown(), tooltip, ctx) end
end
G.TipProvider = provider

SC:OnReady(function()
  if SC.Tip and SC.Tip.AddItemProvider then SC.Tip.AddItemProvider("gearsense", provider, 10) end
  if GameTooltip and GameTooltip.HookScript then GameTooltip:HookScript("OnHide", function() G:Hide() end) end
end)

-- Pressing or releasing Shift while hovering opens or closes the panel.
SC:On("MODIFIER_STATE_CHANGED", function(_, key)
  local s = G.shown
  if not (s and type(key) == "string" and key:find("SHIFT")) then return end
  if IsShiftKeyDown() then pcall(G.ShowCompare, G, s.link, s.anchor) else G:HideCompare() end
end)
