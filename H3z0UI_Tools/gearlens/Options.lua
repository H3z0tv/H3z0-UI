-- GearSense tab: settings, and honest coverage per class and spec.

local SC = H3z0UI_SB
local UI = SC.UI
local G = SC.GearSense

G.classSpecs = {
  WARRIOR = { "Arms", "Fury", "Protection" }, PALADIN = { "Holy", "Protection", "Retribution" },
  HUNTER = { "Beast Mastery", "Marksmanship", "Survival" }, ROGUE = { "Assassination", "Combat", "Subtlety" },
  PRIEST = { "Discipline", "Holy", "Shadow" }, SHAMAN = { "Elemental", "Enhancement", "Restoration" },
  MAGE = { "Arcane", "Fire", "Frost" }, WARLOCK = { "Affliction", "Demonology", "Destruction" },
  DRUID = { "Balance", "Feral", "Restoration" },
}
G.classOrder = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" }

-- -> { { class, spec, leveling, endgame, tank, pvp, weights } } (true = a sourced list exists)
function G:Coverage()
  local out = {}
  for _, class in ipairs(G.classOrder) do
    for _, spec in ipairs(G.classSpecs[class]) do
      local s = G.profiles[class] and G.profiles[class][spec] or {}
      local weights = false
      for _, p in pairs(s) do if p.weights and p.weightsSource then weights = true end end
      table.insert(out, { class = class, spec = spec, leveling = s.leveling ~= nil, endgame = s.endgame ~= nil, tank = s.tank ~= nil, pvp = s.pvp ~= nil, weights = weights })
    end
  end
  return out
end

function G:CoverageLines()
  local lines, n, total = {}, 0, 0
  for _, c in ipairs(G:Coverage()) do
    total = total + 1
    if c.leveling or c.endgame then n = n + 1 end
    table.insert(lines, string.format("%s %s: leveling %s · 60 %s%s · PvP %s", c.class:sub(1, 1) .. c.class:sub(2):lower(), c.spec,
      c.leveling and "yes" or "-", c.endgame and "yes" or "-", c.tank and " · tank yes" or "", c.pvp and "yes" or "-"))
  end
  table.insert(lines, 1, string.format("Gear Lens: %d of %d specs have a sourced stat order. No source publishes Forever stat weights, so no percentages are shown.", n, total))
  return lines
end

-- What the client calls each stat on an item (stat keys differ between
-- clients; this is how to check Forever's).
SC:RegisterSlash("gearprobe", "gearsense: raw stat keys of the item under your mouse or a link", function(arg)
  local link = (arg and arg ~= "") and arg or (GameTooltip and GameTooltip.GetItem and select(2, GameTooltip:GetItem()))
  if not link then SC:Print("Hover an item or paste a link: /h3z0ui gearprobe <link>") return end
  for k, v in pairs(SC.U.ItemStats(link) or {}) do SC:Print(tostring(k) .. " = " .. tostring(v) .. (G.statLabel[k] and "" or "  (not known to Gear Lens)")) end
end)

---------------------------------------------------------------------------
-- The page: switches and how a verdict reads on the left; what in your bags is worth wearing (the lead upgrade with its before and after
-- stats, then the rest) and sourced coverage per class and spec on the right.
---------------------------------------------------------------------------
local LEAD_H, ROW_H = 158, 56

-- Upgrade candidates in the bags: items GearSense rates as an upgrade, a likely one, or a trade-off for the current spec, best first.
function G:BagCandidates()
  local U = SC.U
  local out, seen, checked = {}, {}, 0
  if U and U.ForEachBagItem then
    U.ForEachBagItem(function(_, _, info)
      local link = info.hyperlink
      if not link or seen[link] or checked >= 120 then return end
      seen[link] = true
      local item = U.ItemInfo(link)
      if not (item and item.equipLoc and item.equipLoc ~= "" and G.slotFor[item.equipLoc]) then return end
      checked = checked + 1
      local ok, res = pcall(G.Evaluate, G, link)
      local r = ok and res and res.primary
      if r and res.slot and not res.unusable and not res.notYet then
        local rank = G.verdictRank[r.verdict] or 9
        if rank <= 3 then table.insert(out, { link = link, res = res, r = r, rank = rank, count = info.stackCount or 1 }) end
      end
    end, false)
  end
  table.sort(out, function(a, b)
    if a.rank ~= b.rank then return a.rank < b.rank end
    local pa, pb = a.r.pct or 0, b.r.pct or 0
    if pa ~= pb then return pa > pb end
    return (#a.r.gains - #a.r.losses) > (#b.r.gains - #b.r.losses)
  end)
  return out, checked
end

local function build(page)
  local K = SC.Kit
  local S = G.style
  local F, D = SC.Flow, SC.Design
  local function kick(parent, text) local t = K.Text(parent, "bold", 11.5, "brass"); t:SetText(string.upper(text)); return t end

  -- Left: switches, and a compact legend (M7: Flow cards; the long footnote is behind "More details") -----------------------------------
  local col1 = CreateFrame("Frame", nil, page)
  col1:SetPoint("TOPLEFT", 0, 0); col1:SetPoint("BOTTOMLEFT", 0, 0); col1:SetWidth(330)
  local leftRoot = F.Stack(col1, { gap = D.space.md })
  leftRoot:SetPoint("TOPLEFT", col1, "TOPLEFT", 6, -8); leftRoot:SetPoint("TOPRIGHT", col1, "TOPRIGHT", -8, -8)
  page.leftRoot = leftRoot
  -- V11: both groups sit on the field (flat Flow cards: a section label and hairline, no plate, no module colour).
  local sw = F.Card(leftRoot, { title = "Switches", flat = true })
  leftRoot:Add(sw)
  for _, c in ipairs({
    { "tooltip", "Comparison on item tooltips" },
    { "allSpecs", "Show every spec of your class", "Each item says how it does for all your class's specs, not only the one you play. Only shown: what is kept from selling still follows your spec, your plan and your other talents." },
    { "pvp", "Show a PvP row", "Only where a PvP stat list exists: ForeverDB's low-level lists for Warriors, Paladins, Hunters and Rogues. No level-60 PvP guidance exists yet." },
    { "protectTradeoffs", "Keep trade-offs too", "Upgrades for your current spec, your plan and your other talents are always kept from selling, auction and disenchant suggestions. This also keeps items that might be better, depending on how you weigh the stats." },
  }) do
    local cb = UI.Check(sw, c[2], function() return G:Get(c[1]) end, function(v) G:Set(c[1], v) end, c[3])
    sw:Add(cb, { fill = false })
  end

  -- How a verdict reads: behind one disclosure (V11 review: the explainer is reference, not page content). One line per mark, then the caveats.
  local more = F.Disclosure(leftRoot, { key = "gearsense.verdicts", title = "How a verdict reads" })
  leftRoot:Add(more)
  local legend = {
    { "upgrade", "Upgrade", "Better on the stats your guide ranks" },
    { "likely-upgrade", "Likely upgrade", "Leaning better; some stats are unranked" },
    { "tradeoff", "Trade-off", "More of one ranked stat, less of another" },
    { "likely-downgrade", "Downgrade", "Worse on the stats you care about" },
  }
  page.legend = {}
  for i, e in ipairs(legend) do
    local row = F.LabelValue(more, { labelWidth = 104, label = e[2], value = e[3], valueStyle = "small", labelStyle = { role = "semi", size = 13 } })
    row.label:SetColor(S.verdict[e[1]])
    row.value:SetColor("secondary")
    more:Add(row)
    page.legend[i] = row
  end
  more:Add(F.TextBlock(more, { style = "small", color = "tertiary",
    text = "Effects, weapon speed, talents and set bonuses are not valued, so an item with any of them is never recommended outright. No Forever guide publishes stat weights: no percentages. Every list is from the beta and may change after launch." }))
  page.legendMore = more

  -- Right: the lead upgrade, the rest, coverage -------------------------------
  local right = CreateFrame("Frame", nil, page)
  right:SetPoint("TOPLEFT", col1, "TOPRIGHT", 0, 0); right:SetPoint("BOTTOMRIGHT", 0, 0)
  page.right = right
  page.view = "bags"
  local tabs = K.Tabs(right, { { "bags", "In your bags" }, { "coverage", "Coverage" } }, function(key) page.view = key; page.refreshAll() end)
  tabs:SetPoint("TOPLEFT", right, "TOPLEFT", 12, -4)
  page.tabs = tabs
  local k3 = tabs
  page.bagMeta = K.Text(right, "text", 12, "tx3", "RIGHT"); page.bagMeta:SetPoint("TOPRIGHT", -14, -14); page.bagMeta:SetWidth(300)

  -- The best upgrade now is the view's one focal object (SL.Focus: raised ink, quiet atmosphere, stormlight rim, now-edge): the item in a
  -- 56-unit slot with its rarity light, its name as the display line, the verdict with its chevron, then the ranked stats as figures.
  local SL = SC.Stormlight
  local lead = CreateFrame("Button", nil, right)
  lead:SetPoint("TOPLEFT", 8, -50); lead:SetPoint("TOPRIGHT", -12, -50); lead:SetHeight(LEAD_H)
  SL.Focus(lead)
  lead.kick = SL.Label(lead, "Best upgrade in your bags", K.p.tide); lead.kick:SetPoint("TOPLEFT", 92, -16)
  lead.socket = CreateFrame("Frame", nil, lead); SL.Slot(lead.socket, 56); lead.socket:SetPoint("TOPLEFT", 22, -18)
  lead.name = SL.Display(lead, 24); lead.name:SetPoint("TOPLEFT", 92, -34)
  lead.sub = K.Text(lead, "text", 13, "tx2"); lead.sub:SetPoint("TOPLEFT", 92, -64)
  lead.verdict = K.Text(lead, "semi", 17, "pos", "RIGHT"); lead.verdict:SetPoint("TOPRIGHT", -22, -16); lead.verdict:SetWidth(200)
  lead.arrow = SL.Glyph(lead, "chev_up", 16, "idle"); lead.arrow:SetPoint("RIGHT", lead.verdict, "RIGHT", 0, 0)
  lead.rule = SL.Hairline(lead, 0.14); lead.rule:SetPoint("TOPLEFT", 22, -90); lead.rule:SetPoint("TOPRIGHT", -22, -90)
  lead.stats = {}
  for i = 1, 4 do
    local st = {}
    st.name = SL.Label(lead, ""); st.delta = K.Text(lead, "semi", 24, "tx"); st.span = K.Text(lead, "text", 12, "tx3")   -- numerals: Barlow SemiBold (ART_DIRECTION section 4)
    lead.stats[i] = st
  end
  -- The ranked stats as columns across the card, placed from the card's width NOW and again whenever it changes size, so a column never
  -- sits past the card's edge (owner 2026-11-14: the fourth stat, Armor, was drawn outside the window). As many columns as fit (at least
  -- 130 units each), up to four; the rest are left out (the full comparison is on the tooltip).
  function lead.placeStats()
    local rows = lead.rows or {}
    local W = tonumber(lead:GetWidth()) or 0
    if W <= 0 then return end
    local n = math.max(1, math.min(4, math.floor((W - 44) / 130)))
    local sw2 = math.floor((W - 44) / n)
    for i, st in ipairs(lead.stats) do
      local d = i <= n and rows[i] or nil
      for _, fs in ipairs({ st.name, st.delta, st.span }) do fs:SetShown(d ~= nil) end
      if d then
        local delta = d.b - d.a
        local dc = (d.unranked or delta == 0) and K.c.tx3 or (delta > 0 and K.c.pos or K.c.neg)
        st.name:SetLabel(d.name); st.delta:SetText(G:Num(delta, true)); st.delta:SetTextColor(dc[1], dc[2], dc[3])
        st.span:SetText((d.a ~= 0 and G:Num(d.a) or "-") .. "  >  " .. (d.b ~= 0 and G:Num(d.b) or "-"))
        local x = 22 + (i - 1) * sw2
        st.name:ClearAllPoints(); st.name:SetPoint("TOPLEFT", lead, "TOPLEFT", x, -102); st.name:SetWidth(sw2 - 12)
        st.delta:ClearAllPoints(); st.delta:SetPoint("TOPLEFT", lead, "TOPLEFT", x, -118)
        st.span:ClearAllPoints(); st.span:SetPoint("BOTTOMLEFT", st.delta, "BOTTOMRIGHT", 8, 3)
      end
    end
  end
  lead:SetScript("OnSizeChanged", function() lead.placeStats() end)
  lead:SetScript("OnEnter", function(self) self.sl:SetRim(K.p.tide, 0.60); if self.cand then G:ShowCompare(self.cand.link, self) end end)
  lead:SetScript("OnLeave", function(self) self.sl:SetRim(K.p.tide, 0.30); G:HideCompare() end)
  page.lead = lead

  local list = UI.List(right, ROW_H, function(row)
    row.sock = CreateFrame("Frame", nil, row); SC.Stormlight.Slot(row.sock, 38); row.sock:SetPoint("LEFT", 10, 0)
    row.name = K.Text(row, "semi", 14.5, "tx"); row.name:SetPoint("TOPLEFT", 60, -8)
    row.deltas = K.Text(row, "text", 12, "tx2"); row.deltas:SetPoint("TOPLEFT", 60, -29)
    row.arrow = SC.Stormlight.Glyph(row, "chev_up", 14, "idle"); row.arrow:SetPoint("TOPRIGHT", -16, -10)
    row.verdict = K.Text(row, "semi", 13.5, "pos", "RIGHT"); row.verdict:SetPoint("RIGHT", row.arrow, "LEFT", -6, 0); row.verdict:SetWidth(150)
    row.who = K.Text(row, "text", 11.5, "tx3", "RIGHT"); row.who:SetPoint("TOPRIGHT", -16, -30); row.who:SetWidth(210)
    row.OnEnterRow = function(r) if r.item and r.item.link then r.sock:SetState("checked"); G:ShowCompare(r.item.link, r) end end
    row:HookScript("OnLeave", function(r) G:HideCompare(); r.sock:SetState("ready") end)
  end, function(row, cand)
    local item = cand.res.item or {}
    local c = S.verdict[cand.r.verdict] or S.verdict["no-data"]
    row.sock:SetQuality(item.quality); row.sock:SetIcon(item.icon)
    local qc = K.qText[item.quality or 1] or K.qText[1]
    row.name:SetText(item.name or "?"); row.name:SetTextColor(qc[1], qc[2], qc[3])
    row.deltas:SetText(G:ReasonLine(cand.r) or "")
    row.arrow:SetGlyph((cand.r.verdict == "downgrade" or cand.r.verdict == "likely-downgrade") and "chev_down" or ((cand.r.verdict == "upgrade" or cand.r.verdict == "likely-upgrade") and "chev_up" or "minus"))
    row.arrow:SetVertexColor(c[1], c[2], c[3], 1)
    row.verdict:SetText(G:VerdictText(cand.r)); row.verdict:SetTextColor(c[1], c[2], c[3])
    row.who:SetText(G:Who(cand.r))
    local w = math.max(160, (tonumber(row:GetWidth()) or 600) - 60 - 190)
    row.name:SetWidth(w); row.deltas:SetWidth(w)
  end)
  page.list = list

  -- Coverage: one block per class, the three specs with a mark for each list GearSense has (leveling, level 60, PvP). A Flow grid: 1, 2
  -- or 3 columns by the width of the pane.
  page.coverMeta = K.Text(right, "text", 12, "tx3", "RIGHT"); page.coverMeta:SetWidth(400)
  page.cover = {}
  local coverRoot = F.Stack(right, { gap = D.space.sm })
  coverRoot:SetPoint("TOPLEFT", right, "TOPLEFT", 8, -46); coverRoot:SetPoint("TOPRIGHT", right, "TOPRIGHT", -12, -46)
  local grid = F.Columns(coverRoot, { gap = 8, rowGap = 8, max = 3, thresholds = { { 0, 1 }, { 480, 2 }, { 720, 3 } } })
  coverRoot:Add(grid)
  -- What the three marks on each spec mean: one short line under the grid.
  page.coverNote = F.TextBlock(coverRoot, { style = "caption", color = "tertiary", text = "Marks on each spec, left to right: leveling list, level 60 list, PvP list." })
  coverRoot:Add(page.coverNote)
  page.coverRoot = coverRoot
  for ci, class in ipairs(G.classOrder) do
    -- V11: a class is a block on the field (a hairline over it), not a plate.
    local plate = CreateFrame("Frame", nil, grid)
    plate.rule = SC.Stormlight.Hairline(plate, 0.14); plate.rule:SetPoint("TOPLEFT", 0, 0); plate.rule:SetPoint("TOPRIGHT", 0, 0)
    plate.name = K.Text(plate, "semi", 13, "tx"); plate.name:SetPoint("TOPLEFT", 0, -9)
    plate.lines = {}
    for si = 1, 3 do
      local ln = { spec = K.Text(plate, "text", 12, "tx2"), marks = {} }
      ln.spec:SetPoint("TOPLEFT", 0, -27 - (si - 1) * 15)
      for mi = 1, 3 do
        local m = K.Tex(plate, nil, "ARTWORK", { 1, 1, 1, 0.12 }); m:SetSize(7, 7)
        m:SetPoint("TOPRIGHT", plate, "TOPRIGHT", -4 - (3 - mi) * 12, -30 - (si - 1) * 15)
        ln.marks[mi] = m
      end
      plate.lines[si] = ln
    end
    plate.class = class
    function plate:Fit(w)
      self:SetSize(w, 74)
      for _, ln in ipairs(self.lines) do ln.spec:SetWidth(math.max(40, w - 12 - 50)) end
      return 74
    end
    grid:Add(plate)
    page.cover[ci] = plate
  end
  page.coverData = G:Coverage()

  -- Nothing better in the bags: a helpful empty state (what GearSense does, where to look next, how the current spec is covered) instead of
  -- a blank pane.
  local emptyRoot = F.Stack(right, { gap = D.space.md })
  emptyRoot:SetPoint("TOPLEFT", right, "TOPLEFT", 8, -46); emptyRoot:SetPoint("TOPRIGHT", right, "TOPRIGHT", -12, -46)
  page.emptyRoot = emptyRoot
  local cop = K.p.tide   -- (V11: stormlight for information; no module colour)
  local emptyCard = SC.Dress.Summary(emptyRoot, { accent = cop, icon = K.tex("N_gearsense"), kicker = "Your bags", title = "No upgrades yet",
    sub = "Bags checked against your stat order.",
    tiles = { { label = "Class and spec", accent = cop }, { label = "Stat lists", accent = K.p.gold }, { label = "In your bags", accent = K.p.tide } },
    minTile = 160,
    right = function(slot)
      local b = K.Secondary(slot, "What is covered", function() page.view = "coverage"; page.refreshAll() end, D.control.md)
      b:SetPoint("RIGHT", slot, "RIGHT", 0, 0)
      return b:GetWidth() + 4
    end })
  emptyRoot:Add(emptyCard)
  -- (V11 review: one hint line; the full explanation is its tooltip)
  page.emptyHint = F.Status(emptyRoot, { style = "caption", color = "tertiary" })
  page.emptyHint:SetText("Hover any item in the game for its verdict.",
    "Hover any item in the game for its verdict: the tooltip shows it against what you wear. This page lists the pieces in your bags that Gear Lens rates as an upgrade, a likely upgrade or a trade-off.")
  emptyRoot:Add(page.emptyHint)
  page.emptyCard = emptyCard

  -- The line beside the tabs takes the room the tabs leave: the longest wording that measures (at 1.07x) inside it, else the next shorter.
  local function fitMeta(fs, variants)
    local W = tonumber(right:GetWidth()) or 0
    local avail = (W > 0) and (W - 14 - (12 + (tonumber(tabs:GetWidth()) or 240)) - 20) or 300
    avail = math.max(60, avail)
    fs:SetWidth(avail)
    for _, t in ipairs(variants) do
      fs:SetText(t)
      if (tonumber(fs:GetStringWidth()) or 0) * 1.07 <= avail then return end
    end
    fs:SetText(variants[#variants])
  end
  page.fitMetas = function()
    if rawget(page, "bagMetaVars") then fitMeta(page.bagMeta, page.bagMetaVars) end
    if rawget(page, "coverMetaVars") then fitMeta(page.coverMeta, page.coverMetaVars) end
  end

  local function layout()
    local W = tonumber(right:GetWidth()) or 0
    if W <= 0 then return end
    page.fitMetas()
    page.coverMeta:ClearAllPoints(); page.coverMeta:SetPoint("TOPRIGHT", right, "TOPRIGHT", -14, -14)
    F.Refit(coverRoot, W - 20); F.Refit(emptyRoot, W - 20)
    local LW = tonumber(col1:GetWidth()) or 330
    F.Refit(leftRoot, LW - 14)
    list:ClearAllPoints()
    list:SetPoint("TOPLEFT", lead:IsShown() and lead or right, lead:IsShown() and "BOTTOMLEFT" or "TOPLEFT", lead:IsShown() and -4 or 4, lead:IsShown() and -8 or -46)
    list:SetPoint("BOTTOMRIGHT", right, "BOTTOMRIGHT", -12, 8)
  end
  right:SetScript("OnSizeChanged", function() layout() end)

  page.refreshAll = function()
    local cands, checked = G:BagCandidates()
    local best = cands[1]
    page.bagMetaVars = checked == 0 and { "No gear in your bags" } or { #cands .. " of " .. checked .. " pieces look better, or are a trade-off", #cands .. " of " .. checked .. " look better or trade off", #cands .. " of " .. checked .. " look better" }
    local bagsView = page.view == "bags"
    tabs:Set(page.view)
    page.bagMeta:SetShown(bagsView); list:SetShown(bagsView and best ~= nil); page.coverMeta:SetShown(not bagsView)
    page.coverRoot:SetShown(not bagsView); page.emptyRoot:SetShown(bagsView and best == nil)
    lead:SetShown(bagsView and best ~= nil)
    if best then
      lead.cand = best
      local item = best.res.item or {}
      local c = S.verdict[best.r.verdict] or S.verdict["no-data"]
      lead.socket:SetQuality(item.quality); lead.socket:SetIcon(item.icon)
      local qc = K.qText[item.quality or 1] or K.qText[1]
      lead.name:SetText(item.name or "?"); lead.name:SetTextColor(qc[1], qc[2], qc[3])
      local worn = best.res.equipped and SC.U.ItemInfo(best.res.equipped)
      lead.sub:SetText((worn and ("Replaces " .. (worn.name or "?")) or "Nothing worn in that slot") .. "  ·  " .. G:Who(best.r))
      lead.verdict:SetText(G:VerdictText(best.r)); lead.verdict:SetTextColor(c[1], c[2], c[3])
      local up = best.r.verdict == "upgrade" or best.r.verdict == "likely-upgrade"
      lead.arrow:SetGlyph(up and "chev_up" or "minus"); lead.arrow:SetVertexColor(c[1], c[2], c[3], 1)
      lead.arrow:ClearAllPoints(); lead.arrow:SetPoint("RIGHT", lead, "TOPRIGHT", -22 - math.min(200, (tonumber(lead.verdict:GetStringWidth()) or 120)) - 6, -26)
      lead.rows = G:CompareRows(best.res, best.r)
      lead.placeStats()
      local W = tonumber(lead:GetWidth()) or 600
      lead.name:SetWidth(math.max(160, W - 92 - 24)); lead.sub:SetWidth(math.max(160, W - 92 - 24))
      if lead.name.SetWordWrap then lead.name:SetWordWrap(false) end
    end
    local rest = {}
    for i = 2, #cands do rest[#rest + 1] = cands[i] end
    list:SetItems(rest)
    list:SetEmpty(false)
    if best == nil then
      page.emptyCard:Set({ title = checked == 0 and "No gear yet" or "No upgrades yet", sub = checked == 0 and "Gear you pick up is checked here." or "Nothing in bags beats what you wear." })
      local class = SC.player and SC.player.class
      local spec = SC.classPack and SC.classPack.SpecName and SC.classPack:SpecName() or ""
      local cc
      for _, c in ipairs(G:Coverage()) do if c.class == class and c.spec == spec then cc = c end end
      local sname = ((spec ~= "" and (spec .. " ") or "") .. (SC.player and SC.player.className or ""))
      page.emptyCard.tiles[1]:Set(spec ~= "" and spec or "Unknown", SC.player and SC.player.className or "your current spec", K.c.tx)
      local nl = cc and ((cc.leveling and 1 or 0) + (cc.endgame and 1 or 0) + (cc.pvp and 1 or 0)) or 0
      page.emptyCard.tiles[2]:Set(cc and (nl .. " of 3") or "None", cc and string.format("Lv %s · 60 %s · PvP %s", cc.leveling and "yes" or "no", cc.endgame and "yes" or "no", cc.pvp and "yes" or "no") or "sourced for this spec", nl > 0 and K.c.pos or K.c.tx3, cc and nl / 3 or nil)
      page.emptyCard.tiles[3]:Set(checked == 0 and "No gear" or tostring(checked), checked == 0 and "carried right now" or "pieces checked", K.c.tx)
    end
    local total, have = 0, 0
    local byKey = {}
    for _, c in ipairs(page.coverData) do byKey[c.class .. "|" .. c.spec] = c; total = total + 1; if c.leveling or c.endgame then have = have + 1 end end
    page.coverMetaVars = { have .. " of " .. total .. " specs have a list", have .. " of " .. total .. " specs" }
    for _, plate in ipairs(page.cover) do
      local r, g, b = SC.U.ClassColor(plate.class)
      plate.name:SetText(plate.class:sub(1, 1) .. plate.class:sub(2):lower()); plate.name:SetTextColor(r, g, b)
      for si, spec in ipairs(G.classSpecs[plate.class]) do
        local c = byKey[plate.class .. "|" .. spec] or {}
        local ln = plate.lines[si]
        ln.spec:SetText(spec)
        local flags = { c.leveling, c.endgame, c.pvp }
        for mi, m in ipairs(ln.marks) do
          if flags[mi] then m:SetVertexColor(K.p.emerald[1], K.p.emerald[2], K.p.emerald[3], 1) else m:SetVertexColor(K.p.steel[1], K.p.steel[2], K.p.steel[3], 0.28) end
        end
      end
    end
    layout()
    page.fitMetas()
  end
  G.optionsPage = page
  page.refreshAll()
end

SC:RegisterTab({ id = "gearsense", title = "Gear Lens", order = 58, build = build,
  refresh = function() if G.optionsPage then G.optionsPage.refreshAll() end end })
