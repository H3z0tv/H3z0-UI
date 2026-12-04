-- Journey on the world map (prototype, off by default: /h3z0ui journeymap).
--
-- What it draws, on the map you're looking at (V4 "Wayfinder",
-- docs/design/V4_JOURNEY.md):
--   * where your active quests' objectives are recorded: each recorded
--     spawn point as a hatched disc of one map-aligned pattern, so close
--     points read as one estimated region of the shape the records give
--     (never an outline or radius of our own);
--   * one marker per area, merged where quests overlap ("3"), with a list
--     of each objective and your progress; click to expand;
--   * quest givers ahead on your route and quests ready to hand in, as the
--     game's gold marks, fanned where several stand together;
--   * the route ahead in this zone: numbered steps joined by a dotted
--     trail, from you to the next step; the next step's pin only when the
--     game's own map pin is turned off (Settings, "Place map waypoint"),
--     so the two never duplicate;
--   * a legend, and on every tooltip where its position comes from.
--
-- Areas come from Polestar forever-db spawn records (Classic-era server
-- records) converted with the transform in tools/map_transform.py; the
-- prototype covers Durotar and the Barrens (QuestAreas.lua). Frames sit on
-- the map canvas like Atlas's rare pins; nothing of the game's map is
-- replaced or hooked beyond OnShow and OnMapChanged.

local SC = H3z0UI_SB
local U = SC.U
local J = SC.Journey
local M = { pins = {}, dots = {}, expanded = {} }
J.Map = M

local function K() return SC.Kit end
local function on() return SC.settings.journeyMap == true end

---------------------------------------------------------------------------
-- What to draw (pure: tests read it without a map)
---------------------------------------------------------------------------
-- -> { areas = { { x, y, qid, o, n, pts, next } },
--      groups = { { x, y, members = { area, ... }, next } },
--      givers = { { x, y, qid, title, kind = "available"|"ready", src } },
--      route = { { x, y, index, type, text, src, current, qid } }, next }
function M:Collect(zone)
  local out = { areas = {}, groups = {}, givers = {}, route = {} }
  if not zone then return out end
  local cur, _, g = J:Current()
  local curQ = cur and cur.qidSet and next(cur.qidSet)
  for qid, q in pairs(J.logByID) do
    local a = J.areas[qid]
    if a and a.map == zone and not q.complete then
      -- Each objective's strongest areas: up to three, and fragments of one
      -- or two recorded spawns only when that's all there is.
      local byObj = {}
      for _, area in ipairs(a) do
        byObj[area.o] = byObj[area.o] or {}
        table.insert(byObj[area.o], area)
      end
      for _, list in pairs(byObj) do
        table.sort(list, function(x, y) return (x.n or 0) > (y.n or 0) end)
        for i, area in ipairs(list) do
          if i <= 3 and (i == 1 or (area.n or 0) >= 3) then
            local sx, sy, n = 0, 0, 0
            for k = 1, #area, 2 do sx = sx + area[k]; sy = sy + area[k + 1]; n = n + 1 end
            if n > 0 then
              table.insert(out.areas, { x = sx / n, y = sy / n, qid = qid, o = area.o, n = area.n, pts = area, next = qid == curQ })
            end
          end
        end
      end
    end
  end
  -- Places: areas whose centres are within 5 map percent of each other
  -- (about 200 yards in Durotar) share one marker. Merged until stable.
  for _, ar in ipairs(out.areas) do table.insert(out.groups, { x = ar.x, y = ar.y, members = { ar }, next = ar.next }) end
  local merged = true
  while merged do
    merged = false
    for i = 1, #out.groups do
      for j = i + 1, #out.groups do
        local a, b = out.groups[i], out.groups[j]
        if math.sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2) < 5 then
          local na, nb = #a.members, #b.members
          a.x, a.y = (a.x * na + b.x * nb) / (na + nb), (a.y * na + b.y * nb) / (na + nb)
          for _, m in ipairs(b.members) do table.insert(a.members, m) end
          a.next = a.next or b.next
          table.remove(out.groups, j)
          merged = true
          break
        end
      end
      if merged then break end
    end
  end
  -- Givers ahead on your route (accepts you can take), and turn-ins ready.
  if g then
    local _, p = J:Current()
    local shown = 0
    for i = p or 1, #g.steps do
      local s = g.steps[i]
      if shown >= 12 then break end
      if s.map == zone and s.x and s.qidSet then
        local qid = next(s.qidSet)
        local src = (s.verify or g.verify) and "approx" or "guide"
        if s.type == "accept" and J:Applies(s) and not J:StepDone(g, i) then
          local st = J:Availability(qid)
          if st == "available" or st == "later" then
            table.insert(out.givers, { x = s.x * 100, y = s.y * 100, qid = qid, title = s.quest, kind = "available", npc = s.npc, src = src }); shown = shown + 1
          end
        elseif s.type == "turnin" and J.logByID[qid] and J.logByID[qid].complete then
          table.insert(out.givers, { x = s.x * 100, y = s.y * 100, qid = qid, title = s.quest, kind = "ready", npc = s.npc, src = src }); shown = shown + 1
        end
      end
    end
  end
  -- The route ahead: the next six open steps from where you are, those in
  -- this zone, placed where J:StepLocation places them (and saying why).
  if g then
    local _, p = J:Current()
    local seen = 0
    for i = p or 1, #g.steps do
      if seen >= 6 then break end
      local s = g.steps[i]
      if J:Applies(s) and not J:StepDone(g, i) and not J:Passable(g, i) then
        seen = seen + 1
        local m, x, y, src = J:StepLocation(s, g)
        if m and x and U.MapName(m) == zone then
          table.insert(out.route, { x = x * 100, y = y * 100, index = i, type = s.type, text = J:StepText(s), src = src, current = i == p, qid = s.qidSet and next(s.qidSet) })
        end
      end
    end
  end
  if J.target and J.target.map then
    local tz = U.MapName(J.target.map)
    if tz == zone then out.next = { x = J.target.x * 100, y = J.target.y * 100 } end
  end
  return out
end

---------------------------------------------------------------------------
-- Tooltip: the kit's panel, so the list can carry progress bars
---------------------------------------------------------------------------
local tip
local function tipRow(i)
  local k = K()
  local r = tip.rows[i]
  if r then return r end
  r = CreateFrame("Frame", nil, tip)
  r:SetHeight(18)
  r.text = k.Text(r, "text", 12.5, "tx"); r.text:SetPoint("LEFT", 0, 0)
  r.count = k.Text(r, "semi", 12, "tx2", "RIGHT"); r.count:SetPoint("RIGHT", 0, 0)
  r.bar = k.Tex(r, nil, "BACKGROUND", { 0.149, 0.169, 0.204 }); r.bar:SetHeight(2); r.bar:SetPoint("BOTTOMLEFT", 0, 0); r.bar:SetPoint("BOTTOMRIGHT", 0, 0)
  r.fill = k.Tex(r, nil, "ARTWORK", k.c.pos); r.fill:SetHeight(2); r.fill:SetPoint("BOTTOMLEFT", 0, 0)
  tip.rows[i] = r
  return r
end

function M:ShowTip(owner, title, lines, foot)
  local k = K()
  if not tip then
    tip = CreateFrame("Frame", "H3z0UISBMapTip", UIParent)
    if k.DialogSurface then k.DialogSurface(tip, { size = "M", plain = true }) else k.Panel(tip, { alpha = 0.97, top = k.c.nightTop, bottom = k.c.night }) end   -- (0.4.4: the suite's cut surface, as K.Menu)
    tip:SetFrameStrata("TOOLTIP")
    tip.title = k.Text(tip, "semi", 14, "tx"); tip.title:SetPoint("TOPLEFT", 14, -12)
    tip.foot = k.Text(tip, "text", 11.5, "tx3"); tip.foot:SetWordWrap(true); tip.foot:SetJustifyV("TOP")
    tip.rows = {}
  end
  tip.title:SetText(title)
  local y, w = -36, math.max(240, (tonumber(tip.title:GetStringWidth()) or 0) + 28)
  local n = 0
  for _, l in ipairs(lines) do
    n = n + 1
    local r = tipRow(n)
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", 14, y); r:SetPoint("TOPRIGHT", -14, y)
    r:SetHeight(l.head and 20 or 19)
    k.SetFont(r.text, l.head and "semi" or "text", l.head and 13 or 12.5)
    local c = l.head and (l.color or k.c.brass) or (l.done and k.c.tx3 or k.c.tx)
    r.text:SetText((l.head and "" or "   ") .. l.text)
    r.text:SetTextColor(c[1], c[2], c[3])
    r.count:SetText(l.need and (l.have .. "/" .. l.need) or (l.right or ""))
    local frac = l.need and l.need > 0 and math.min(1, (l.have or 0) / l.need) or nil
    r.bar:SetShown(frac ~= nil); r.fill:SetShown(frac ~= nil and frac > 0)
    if r.bar.ClearAllPoints then r.bar:ClearAllPoints(); r.bar:SetPoint("BOTTOMLEFT", 12, -1); r.bar:SetPoint("BOTTOMRIGHT", 0, -1) end
    if frac then r.fill:SetWidth(math.max(0.01, (w - 40) * frac)); r.fill:ClearAllPoints(); r.fill:SetPoint("BOTTOMLEFT", 12, -1) end
    w = math.max(w, (tonumber(r.text:GetStringWidth()) or 0) + (tonumber(r.count:GetStringWidth()) or 0) + 54)
    r:Show()
    y = y - (l.head and 22 or 21) - (l.gap or 0)
  end
  for i = n + 1, #tip.rows do tip.rows[i]:Hide() end
  w = math.min(w, 380)
  tip.foot:ClearAllPoints(); tip.foot:SetPoint("TOPLEFT", 14, y - 6); tip.foot:SetWidth(w - 28)
  tip.foot:SetText(foot or "")
  local fh = foot and foot ~= "" and (tonumber(tip.foot:GetStringHeight()) or 30) or 0
  tip:SetSize(w, -y + 10 + fh + (fh > 0 and 8 or 0))
  -- Above the marker; below it when that would leave the screen.
  tip:ClearAllPoints()
  local top, sh = tonumber(owner:GetTop()) or 0, tonumber(UIParent:GetHeight()) or 768
  if top + 6 + tip:GetHeight() > sh then tip:SetPoint("TOPLEFT", owner, "BOTTOMRIGHT", 6, -6)
  else tip:SetPoint("BOTTOMLEFT", owner, "TOPRIGHT", 6, 6) end
  tip:Show()
end
function M:HideTip() if tip then tip:Hide() end end

local function areaLines(members)
  local lines, quests, order = {}, {}, {}
  for _, ar in ipairs(members) do
    if not quests[ar.qid] then quests[ar.qid] = {}; table.insert(order, ar.qid) end
    table.insert(quests[ar.qid], ar)
  end
  local spawns = 0
  for _, qid in ipairs(order) do
    local q = J.logByID[qid]
    table.insert(lines, { head = true, text = (q and q.title) or ("Quest " .. qid), color = quests[qid][1].next and K().c.blue or nil })
    local seen = {}
    for _, ar in ipairs(quests[qid]) do
      spawns = spawns + (ar.n or 0)
      local ob = J:Facts(qid).objectives[ar.o]
      for _, lo in ipairs((q and q.objectives) or {}) do
        local t = type(lo.text) == "string" and lo.text or ""
        if not seen[t] and (not (ob and ob.name) or t:lower():find(ob.name:lower(), 1, true)) then
          seen[t] = true
          table.insert(lines, { text = (t:gsub(":%s*%d+/%d+$", "")), have = U.Num(lo.numFulfilled), need = U.Num(lo.numRequired), done = lo.finished })
        end
      end
    end
    lines[#lines].gap = 4
  end
  return lines, #order, spawns
end

---------------------------------------------------------------------------
-- Frames (V4 Wayfinder, docs/design/V4_JOURNEY.md)
---------------------------------------------------------------------------
-- Where a position comes from, in words for the tooltips and the legend.
local PROVENANCE = {
  recorded = "Position seen by you (H3z0 UI's quest explorer).",
  quest = "Position from the game's own quest marker.",
  guide = "Position from the quest database (Polestar forever-db).",
  approx = "Approximate position from the route guide; check in game.",
}
local AREA_FOOT = "Hatched: recorded spawn points (Classic-era server records via forever-db), an estimate. Not yet checked on Forever."

-- The quest colours on the map: the next step's quest in guidance blue,
-- other quests in warm brass; quest marks in the game's gold.
local AREA_NEXT, AREA_OTHER = H3z0UI_SB.Kit.p.tide, H3z0UI_SB.Kit.p.gold   -- (0.4.4: the palette)

-- A marker: a dark disc with a ring and a number or glyph (objective
-- places, route steps), or the destination pin for the current step.
local function marker(parent)
  local k = K()
  local f = CreateFrame("Button", nil, parent)
  f.shadow = k.Tex(f, "PlateGlow", "BACKGROUND", { 0, 0, 0, 0.75 }); f.shadow:SetPoint("TOPLEFT", -7, 7); f.shadow:SetPoint("BOTTOMRIGHT", 7, -7)
  f.disc = k.Tex(f, "Disc", "BORDER", { k.p.sideHi[1], k.p.sideHi[2], k.p.sideHi[3], 0.94 }); f.disc:SetAllPoints()
  f.ring = k.Tex(f, "DiscRing", "ARTWORK"); f.ring:SetAllPoints()
  f.pin = k.Tex(f, "Pin", "BORDER"); f.pin:Hide()
  f.pinEdge = k.Tex(f, "PinEdge", "ARTWORK", k.p.abyss); f.pinEdge:Hide()
  f.glyph = k.Tex(f, nil, "OVERLAY"); f.glyph:SetPoint("CENTER")
  f.count = k.Text(f, "bold", 12, "tx", "CENTER"); f.count:SetPoint("CENTER", 0, 0); f.count:SetShadowOffset(0, 0)
  f.halo = k.Tex(f, "EmblemGlow", "BACKGROUND"); f.halo:SetPoint("TOPLEFT", -12, 12); f.halo:SetPoint("BOTTOMRIGHT", 12, -12); f.halo:Hide()
  if f.halo.SetBlendMode then f.halo:SetBlendMode("ADD") end
  local function badge(point, ring, text)
    local b = CreateFrame("Frame", nil, f); b:SetSize(18, 18); b:SetPoint("CENTER", f, point, 0, 0); b:Hide()
    b.bg = k.Tex(b, "Disc", "ARTWORK", k.p.sideLo); b.bg:SetAllPoints()
    b.ring = k.Tex(b, "DiscRing", "OVERLAY", ring); b.ring:SetAllPoints()
    b.text = k.Text(b, "bold", 10, text, "CENTER"); b.text:SetPoint("CENTER", 0, 0); b.text:SetShadowOffset(0, 0)
    return b
  end
  f.badge = badge("BOTTOMRIGHT", { k.p.steel[1], k.p.steel[2], k.p.steel[3], 0.9 }, k.p.frost)
  f.step = badge("TOPLEFT", { k.p.gold[1], k.p.gold[2], k.p.gold[3], 0.95 }, k.p.goldHi)
  f.marks = {}
  f:SetScript("OnLeave", function() M:HideTip() end)
  return f
end

local function reset(f)
  f.ring:ClearAllPoints(); f.ring:SetAllPoints()
  f.disc:Show(); f.ring:Show(); f.pin:Hide(); f.pinEdge:Hide(); f.halo:Hide(); f.badge:Hide(); f.step:Hide(); f.glyph:Hide(); f.count:SetText("")
  for _, m in ipairs(f.marks) do m:Hide() end
end

-- A numbered route step: the stone (dark, a ring in brass) or the pin.
local function styleStep(f, size, num, current)
  local k = K()
  reset(f)
  f:SetSize(size, size)
  f.shadow:SetVertexColor(0, 0, 0, 0.75)
  if current then
    f.disc:Hide(); f.ring:Hide()
    f.pin:Show(); f.pinEdge:Show()
    f.pin:ClearAllPoints(); f.pin:SetSize(size * 1.4, size * 1.4); f.pin:SetPoint("BOTTOM", f, "CENTER", 0, -size * 0.1)
    f.pinEdge:ClearAllPoints(); f.pinEdge:SetAllPoints(f.pin)
    f.pin:SetVertexColor(k.p.gold[1], k.p.gold[2], k.p.gold[3], 1)      -- the current step: gold, as on the Journey page's route
    f.halo:Show(); f.halo:SetVertexColor(k.p.gold[1], k.p.gold[2], k.p.gold[3], 0.45)
    f.count:ClearAllPoints(); f.count:SetPoint("CENTER", f.pin, "CENTER", 0, size * 0.175)
    k.SetFont(f.count, "bold", size * 0.42); f.count:SetTextColor(k.p.goldInk[1], k.p.goldInk[2], k.p.goldInk[3])
  else
    f.ring:SetVertexColor(k.p.steel[1], k.p.steel[2], k.p.steel[3], 0.9)
    f.disc:SetVertexColor(k.p.sideHi[1], k.p.sideHi[2], k.p.sideHi[3], 0.94)
    f.count:ClearAllPoints(); f.count:SetPoint("CENTER", 0, 0)
    k.SetFont(f.count, "bold", size * ((#tostring(num or "") > 3) and 0.34 or 0.42)); f.count:SetTextColor(k.p.goldHi[1], k.p.goldHi[2], k.p.goldHi[3])
  end
  f.count:SetText(num and tostring(num) or "")
end

-- Quest givers: one gold mark per place ("?" when anything there is ready
-- to hand in; dimmed when nothing there is open yet), the number of quests
-- when several stand together, and the route step they carry.
local function styleMarks(f, size, list, steps)
  local k = K()
  reset(f)
  f.disc:Hide(); f.ring:Hide()
  f:SetSize(size, size)
  local m = f.marks[1]
  if not m then m = k.QuestMark(f, size); f.marks[1] = m end
  m:SetSize(size, size); k.SetFont(m.glyph, "bold", size * 0.62)
  m:ClearAllPoints(); m:SetAllPoints(f); m:SetFrameLevel(f:GetFrameLevel() + 1)
  local ready, open = false, false
  for _, gv in ipairs(list) do
    if gv.kind == "ready" then ready = true end
    if not gv.dim then open = true end
  end
  m:Set(ready and "?" or "!", not (ready or open))
  m:Show()
  f.badge:SetShown(#list > 1)
  if #list > 1 then
    f.badge:SetSize(15, 15); f.badge.text:SetText(tostring(#list)); K().SetFont(f.badge.text, "bold", 9.5)
    f.badge:SetFrameLevel(f:GetFrameLevel() + 6)
  end
  if steps and steps[1] then
    local cur = false
    for _, rs in ipairs(steps) do if rs.current then cur = true end end
    local num = #steps > 1 and (steps[1].index .. "+") or tostring(steps[1].index)
    f.step:Show(); f.step.text:SetText(num); f.step:SetFrameLevel(f:GetFrameLevel() + 8)
    local c = cur and k.c.blue or k.p.gold
    f.step.ring:SetVertexColor(c[1], c[2], c[3], 0.95)
    f.step.text:SetTextColor(cur and 1 or 0.95, cur and 1 or 0.88, cur and 1 or 0.70)
    f.step:SetSize(math.max(18, 7 * #num + 6), 17)
  end
end

-- An objective place: a small dark disc ringed in the quest's colour, the
-- number of quests there when more than one.
local function stylePlace(f, size, color, nq, glyph)
  reset(f)
  f:SetSize(size, size)
  f.shadow:SetVertexColor(0, 0, 0, 0.45)
  f.disc:SetVertexColor(0.043, 0.051, 0.071, 0.82)
  f.ring:SetVertexColor(color[1], color[2], color[3], 0.7)
  if nq > 1 then f.count:SetText(tostring(nq)); K().SetFont(f.count, "bold", size * 0.5); f.count:SetTextColor(color[1], color[2], color[3])
  elseif glyph then f.glyph:SetTexture(K().tex(glyph)); f.glyph:SetSize(size * 0.52, size * 0.52); f.glyph:SetVertexColor(color[1], color[2], color[3], 0.85); f.glyph:Show() end
end

-- The legend, in the map's corner while the layer is on.
local legend
local function showLegend(wm, on2)
  local k = K()
  if not on2 then if legend then legend:Hide() end return end
  if not legend then
    legend = CreateFrame("Frame", nil, wm.ScrollContainer or wm)
    k.Panel(legend, { alpha = 0.92, top = k.c.nightTop, bottom = k.c.night })
    legend:SetSize(312, 136)
    legend.rows = {}
    local items = {
      { "mark", "Quests to take or hand in; click to spread" },
      { "hatch", "Objective area · recorded, estimated" },
      { "pin", "Your next step (blue), then route steps by number" },
    }
    for i, it in ipairs(items) do
      local r = CreateFrame("Frame", nil, legend); r:SetSize(290, 20); r:SetPoint("TOPLEFT", 12, -10 - (i - 1) * 22)
      if it[1] == "mark" then r.ic = k.QuestMark(r, 16); r.ic:SetPoint("LEFT", 2, 0)
      elseif it[1] == "hatch" then
        r.ic = r:CreateTexture(nil, "ARTWORK"); r.ic:SetSize(18, 14); r.ic:SetPoint("LEFT", 1, 0)
        r.ic:SetTexture(k.tex("Hatch"), "REPEAT", "REPEAT"); r.ic:SetTexCoord(0, 1, 0, 0.78); r.ic:SetVertexColor(AREA_OTHER[1], AREA_OTHER[2], AREA_OTHER[3], 0.85)
      else r.ic = k.Tex(r, "Pin", "ARTWORK", k.c.blue); r.ic:SetSize(18, 18); r.ic:SetPoint("LEFT", 1, 0) end
      r.text = k.Text(r, "text", 12, "tx2"); r.text:SetPoint("LEFT", 28, 0); r.text:SetText(it[2])
      legend.rows[i] = r
    end
    legend.note = k.Text(legend, "text", 11, "tx3"); legend.note:SetPoint("TOPLEFT", 12, -10 - #items * 22 - 6); legend.note:SetWidth(288); legend.note:SetWordWrap(true)
    legend.note:SetText("H3z0 UI's map layer is opt-in and not yet checked in the live client. Hover a mark to see where it comes from.")
  end
  legend:SetParent(wm.ScrollContainer or wm)
  legend:ClearAllPoints(); legend:SetPoint("BOTTOMLEFT", wm.ScrollContainer or wm, "BOTTOMLEFT", 12, 12)
  legend:SetFrameLevel(2200)
  legend:Show()
end
M.ShowLegend = showLegend

function M:Update()
  local wm = _G.WorldMapFrame
  for _, f in ipairs(M.pins) do f:Hide() end
  for _, t in ipairs(M.dots) do t:Hide() end
  for _, t in ipairs(M.trail or {}) do t:Hide() end
  if not (on() and wm and wm.IsShown and wm:IsShown()) then if wm then showLegend(wm, false) end return 0 end
  local canvas = wm.ScrollContainer and wm.ScrollContainer.Child
  local ui = wm.GetMapID and U.ReadableNum(U.Safe(wm.GetMapID, wm))
  if not (canvas and ui) then return 0 end
  local w, h = U.Num(canvas:GetWidth()) or 0, U.Num(canvas:GetHeight()) or 0
  if w <= 0 or h <= 0 then return 0 end
  local scale = 1
  if wm.ScrollContainer.GetCanvasScale then scale = U.Num(U.Safe(wm.ScrollContainer.GetCanvasScale, wm.ScrollContainer)) or 1 end
  local ps = (SC.settings.journeyMapScale or 1) / math.max(0.3, scale)
  local zone = U.MapName(ui)
  local data = M:Collect(zone)
  showLegend(wm, true)
  if not M.layer then M.layer = CreateFrame("Frame", nil, canvas) end
  local layer = M.layer
  layer:SetParent(canvas); layer:SetAllPoints(canvas); layer:SetFrameLevel(2050); layer:Show()
  -- Recorded spawn points, hatched. Each point is a disc of one hatch
  -- pattern that lines up across the map, so overlapping points read as one
  -- estimated region of the shape the records give (never an invented outline).
  local period = 14 * ps
  local nd = 0
  -- Dense records would stack into bright patches: one disc per small cell
  -- and colour keeps the region's shape at an even, quiet strength.
  local D = 26 * ps
  local cell, used = D * 0.45, {}
  for _, ar in ipairs(data.areas) do
    local c = ar.next and AREA_NEXT or AREA_OTHER
    for i = 1, #ar.pts, 2 do
      local ck = (ar.next and "n" or "o") .. math.floor(ar.pts[i] / 100 * w / cell) .. ":" .. math.floor(ar.pts[i + 1] / 100 * h / cell)
      if not used[ck] then
        used[ck] = true
        nd = nd + 1
        local t = M.dots[nd]
        if not t then
          t = layer:CreateTexture(nil, "ARTWORK")
          t:SetTexture(K().tex("Hatch"), "REPEAT", "REPEAT")
          t.mask = layer.CreateMaskTexture and layer:CreateMaskTexture() or nil
          if t.mask then t.mask:SetTexture(K().tex("Disc"), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE"); t:AddMaskTexture(t.mask) end
          M.dots[nd] = t
        end
        local cx, cy = ar.pts[i] / 100 * w, ar.pts[i + 1] / 100 * h
        t:SetSize(D, D)
        t:ClearAllPoints(); t:SetPoint("CENTER", canvas, "TOPLEFT", cx, -cy)
        if t.mask then t.mask:ClearAllPoints(); t.mask:SetAllPoints(t) end
        -- The pattern in map space: the same lines whichever disc draws them.
        local l, tp = (cx - D / 2) / period, (cy - D / 2) / period
        t:SetTexCoord(l, l + D / period, tp, tp + D / period)
        t:SetVertexColor(c[1], c[2], c[3], ar.next and 0.34 or 0.2)
        t:Show()
      end
    end
  end
  -- Markers in three tiers: your next step strongest (the pin, or a lit
  -- giver when the step is at one); givers and route stops next; objective
  -- places quietest. Sizes are on-screen sizes (ps undoes the map's zoom).
  local n = 0
  local placed = {}
  local function place(x, y, size, enter, click, level, fixed)
    n = n + 1
    local f = M.pins[n]
    if not f then f = marker(canvas); M.pins[n] = f end
    f:SetParent(canvas); f:SetFrameLevel(level or 2120)
    local cx, cy = x / 100 * w, y / 100 * h
    f:ClearAllPoints(); f:SetPoint("CENTER", canvas, "TOPLEFT", cx, -cy)
    f:SetScript("OnEnter", enter); f:SetScript("OnClick", click)
    -- A hit area of at least 28 px, whatever the mark's size.
    local pad = math.max(0, (28 * ps - size) / 2)
    if f.SetHitRectInsets then f:SetHitRectInsets(-pad, -pad, -pad, -pad) end
    f:Show()
    table.insert(placed, { f = f, x = cx, y = cy, r = size / 2, fixed = fixed, dx = 0, dy = 0 })
    return f
  end
  local function px(a, b) return math.sqrt(((a.x - b.x) * w / 100) ^ 2 + ((a.y - b.y) * h / 100) ^ 2) end
  -- Quest givers and turn-ins, one mark where they stand together.
  local clusters = {}
  for _, gv in ipairs(data.givers) do
    local home
    for _, cl in ipairs(clusters) do if px(cl, gv) < 22 * ps then home = cl break end end
    if not home then home = { x = gv.x, y = gv.y, list = {}, steps = {} }; table.insert(clusters, home) end
    gv.dim = J:Availability(gv.qid) == "later"
    table.insert(home.list, gv)
  end
  -- The route ahead, as stops: a step at a giver goes on the giver's mark;
  -- steps at one place share one numbered stone.
  local route = data.route or {}
  local stones, stops = {}, {}
  for _, rs in ipairs(route) do
    local home
    for _, cl in ipairs(clusters) do if px(cl, rs) < 22 * ps then home = cl break end end
    if not home then for _, st in ipairs(stones) do if px(st, rs) < 20 * ps then home = st break end end end
    if not home then home = { x = rs.x, y = rs.y, steps = {} }; table.insert(stones, home) end
    table.insert(home.steps, rs)
    if rs.current then home.current = true end
    if stops[#stops] ~= home then table.insert(stops, home) end
  end
  local function stepLines(steps, lines)
    for _, rs in ipairs(steps) do
      table.insert(lines, { head = true, text = (rs.current and "Next: step " or "Step ") .. rs.index, color = rs.current and K().c.blue or nil })
      table.insert(lines, { text = rs.text or "", gap = 2 })
    end
    return lines
  end
  local function stepFoot(steps, extra)
    local src = {}
    for _, rs in ipairs(steps) do src[PROVENANCE[rs.src or "guide"] or PROVENANCE.guide] = true end
    for _, t in ipairs(extra or {}) do src[t] = true end
    local foot = {}
    for t in pairs(src) do table.insert(foot, t) end
    table.sort(foot)
    return table.concat(foot, " ")
  end
  local function stepNumber(steps)
    local a = steps[1].index
    return #steps > 1 and (a .. "+") or tostring(a)
  end
  -- A dotted trail through the stops, in order: blue from you to the next
  -- step, a quieter brass after it.
  M.trail = M.trail or {}
  local nt = 0
  local function dotLine(a, b, color, gap)
    local ax, ay, bx, by = a.x / 100 * w, a.y / 100 * h, b.x / 100 * w, b.y / 100 * h
    local len = math.sqrt((bx - ax) ^ 2 + (by - ay) ^ 2)
    local count = math.floor(len / ((gap or 12) * ps))
    for i = 2, count - 2 do   -- clear of the markers at each end
      nt = nt + 1
      local d = M.trail[nt]
      if not d then d = K().Tex(layer, "Disc", "OVERLAY"); M.trail[nt] = d end
      local f = i / count
      d:SetSize(4 * ps, 4 * ps)
      d:ClearAllPoints(); d:SetPoint("CENTER", canvas, "TOPLEFT", ax + (bx - ax) * f, -(ay + (by - ay) * f))
      d:SetVertexColor(color[1], color[2], color[3], color[4] or 0.85)
      d:Show()
    end
  end
  local pm, ppx, ppy = U.PlayerPos()
  if route[1] and route[1].current and pm == ui and ppx then dotLine({ x = ppx * 100, y = ppy * 100 }, stops[1], { 0.75, 0.86, 1, 0.9 }, 10) end
  for i = 2, #stops do dotLine(stops[i - 1], stops[i], { K().p.goldHi[1], K().p.goldHi[2], K().p.goldHi[3], 0.5 }) end
  -- The game's own pin carries the next step: nothing of ours under it.
  local gamePin = data.next == nil
  -- Objective places: quiet; under a route stone they join it.
  for _, gr in ipairs(data.groups) do
    local key = string.format("%.0f:%.0f", gr.x, gr.y)
    local quests = {}
    for _, ar in ipairs(gr.members) do quests[ar.qid] = true end
    local nq = 0 for _ in pairs(quests) do nq = nq + 1 end
    local click = function() M.expanded[key] = not M.expanded[key]; M:Update() end
    local under
    for _, st in ipairs(stones) do if px(st, gr) < 24 * ps then under = st break end end
    if under and not M.expanded[key] then
      under.areas = under.areas or {}
      for _, ar in ipairs(gr.members) do table.insert(under.areas, ar) end
      under.click = click
    elseif M.expanded[key] and #gr.members > 1 then
      for _, ar in ipairs(gr.members) do
        local kind = J:Facts(ar.qid).objectives[ar.o]
        local glyph = kind and (kind.kind == "kill" and "N_pvp" or kind.kind == "item" and "N_bags" or "I_pin") or "I_dot"
        stylePlace(place(ar.x, ar.y, 16 * ps, function(self)
          local lines, _, spawns = areaLines({ ar })
          M:ShowTip(self, "Objective area", lines, string.format("%d recorded spawn points. ", spawns) .. AREA_FOOT .. " Click to group again.")
        end, click, 2110), 16 * ps, ar.next and AREA_NEXT or AREA_OTHER, 1, glyph)
      end
    else
      local size = (nq > 1 and 19 or 16) * ps
      stylePlace(place(gr.x, gr.y, size, function(self)
        local lines, count, spawns = areaLines(gr.members)
        M:ShowTip(self, count > 1 and (count .. " quests here") or "Objective area", lines,
          string.format("%d recorded spawn points. ", spawns) .. AREA_FOOT .. (#gr.members > 1 and " Click to show each objective." or ""))
      end, click, 2110), size, gr.next and AREA_NEXT or AREA_OTHER, nq, "N_journey")
    end
  end
  -- Givers: one gold mark per place (a "?" if anything there is ready to
  -- hand in), a count when several stand together; click to spread them out.
  local function giverLines(list, steps)
    local lines = {}
    for _, gv in ipairs(list) do
      local f2 = J:Facts(gv.qid)
      local _, why = J:Availability(gv.qid)
      table.insert(lines, { head = true, text = gv.title or "", color = gv.kind == "ready" and K().c.brass or K().p.goldHi })
      if gv.npc then table.insert(lines, { text = (gv.kind == "ready" and "Hand in to " or "From ") .. gv.npc }) end
      local lvl = f2.level and not (why or ""):lower():find("level", 1, true)
      table.insert(lines, { text = (lvl and ("Level " .. f2.level .. " · ") or "") .. (why or ""), gap = 4 })
      local fit = J:Suitability(gv.qid)
      if fit then table.insert(lines, { text = J.FITS[fit][1], gap = 4 }) end
    end
    if steps then stepLines(steps, lines) end
    return lines
  end
  local function giverFoot(list, steps)
    local giverSrc = {}
    for _, gv in ipairs(list) do table.insert(giverSrc, PROVENANCE[gv.src or "guide"] or PROVENANCE.guide) end
    return stepFoot(steps or {}, giverSrc)
  end
  for _, cl in ipairs(clusters) do
    local key = string.format("g%.0f:%.0f", cl.x, cl.y)
    local click = #cl.list > 1 and function() M.expanded[key] = not M.expanded[key]; M:Update() end or nil
    local cur = cl.current
    if M.expanded[key] and #cl.list > 1 then
      -- Spread in a ring around the place, each with its own tooltip.
      local R = (24 + 4 * #cl.list) * ps
      for i, gv in ipairs(cl.list) do
        local a = (i - 1) / #cl.list * 2 * math.pi - math.pi / 2
        local ox, oy = math.cos(a) * R / w * 100, math.sin(a) * R / h * 100
        local mine = {}
        for _, rs in ipairs(cl.steps) do if rs.qid == gv.qid or (rs.text or ""):find(gv.title or "\0", 1, true) then table.insert(mine, rs) end end
        local f = place(cl.x + ox, cl.y + oy, 20 * ps, function(self)
          M:ShowTip(self, gv.kind == "ready" and "Ready to hand in" or "Quest on your route", giverLines({ gv }, mine), giverFoot({ gv }, mine) .. " Click to group again.")
        end, click, 2130, true)
        styleMarks(f, 20 * ps, { gv }, mine[1] and mine or nil)
        local here = false
        for _, rs in ipairs(mine) do if rs.current then here = true end end
        if here then
          f.halo:Show(); f.halo:SetVertexColor(K().c.blue[1], K().c.blue[2], K().c.blue[3], 0.75)
          f.ring:Show(); f.ring:ClearAllPoints(); f.ring:SetPoint("TOPLEFT", -3 * ps, 3 * ps); f.ring:SetPoint("BOTTOMRIGHT", 3 * ps, -3 * ps)
          f.ring:SetVertexColor(K().c.blue[1], K().c.blue[2], K().c.blue[3], 1)
        end
      end
    else
      local size = (cur and 26 or 20) * ps
      local f = place(cl.x, cl.y, size, function(self)
        local title = #cl.list > 1 and (#cl.list .. " quests here") or (cl.list[1].kind == "ready" and "Ready to hand in" or "Quest on your route")
        M:ShowTip(self, title, giverLines(cl.list, cl.steps), giverFoot(cl.list, cl.steps) .. (#cl.list > 1 and " Click to show each quest." or ""))
      end, click, cur and 2140 or 2130, cur)
      styleMarks(f, size, cl.list, cl.steps[1] and cl.steps or nil)
      if cur then
        f.halo:Show(); f.halo:SetVertexColor(K().c.blue[1], K().c.blue[2], K().c.blue[3], 0.75)
        f.ring:Show(); f.ring:ClearAllPoints(); f.ring:SetPoint("TOPLEFT", -4 * ps, 4 * ps); f.ring:SetPoint("BOTTOMRIGHT", 4 * ps, -4 * ps)
        f.ring:SetVertexColor(K().c.blue[1], K().c.blue[2], K().c.blue[3], 1)
      end
    end
  end
  -- Stones for the other stops; the next step as the pin, only when the
  -- game's own waypoint is off (never two pins on one place).
  for _, st in ipairs(stones) do
    local cur = st.current
    if cur and gamePin then
      -- Under the game's pin: nothing of ours (the hatch still shows the area).
    else
      local size = (cur and 34 or 18) * ps
      local f = place(st.x, st.y, size, function(self)
        local lines, foot = stepLines(st.steps, {}), stepFoot(st.steps)
        if st.areas then
          local al, _, spawns = areaLines(st.areas)
          lines[#lines].gap = 6
          for _, l in ipairs(al) do table.insert(lines, l) end
          foot = foot .. " " .. string.format("%d recorded spawn points. ", spawns) .. AREA_FOOT
        end
        M:ShowTip(self, #st.steps > 1 and (#st.steps .. " steps here") or (cur and "Your next step" or "On your route"), lines, foot)
      end, st.click, cur and 2150 or 2125, cur)
      styleStep(f, size, cur and st.steps[1].index or stepNumber(st.steps), cur)
      if cur and #st.steps > 1 then f.badge:Show(); f.badge.text:SetText(tostring(#st.steps)); f.badge:SetFrameLevel(f:GetFrameLevel() + 8) end
    end
  end
  if data.next and not (route[1] and route[1].current) then
    local f = place(data.next.x, data.next.y, 34 * ps, nil, nil, 2150, true)
    styleStep(f, 34 * ps, nil, true)
  end
  -- Declutter: neighbours that overlap step apart, a few pixels at most and
  -- never the next step, so every mark stays readable near where it belongs.
  local maxShift = 12 * ps
  for _ = 1, 6 do
    local moved = false
    for i = 1, #placed do
      for j = i + 1, #placed do
        local a, b = placed[i], placed[j]
        if not (a.fixed and b.fixed) then
          local ax, ay, bx, by = a.x + a.dx, a.y + a.dy, b.x + b.dx, b.y + b.dy
          local d = math.sqrt((bx - ax) ^ 2 + (by - ay) ^ 2)
          local want = a.r + b.r + 2 * ps
          if d < want then
            local ux, uy = (d > 0.01) and (bx - ax) / d or 1, (d > 0.01) and (by - ay) / d or 0
            local push = want - d
            local sa, sb = 0.5, 0.5
            if a.fixed then sa, sb = 0, 1 elseif b.fixed then sa, sb = 1, 0 end
            a.dx, a.dy = a.dx - ux * push * sa, a.dy - uy * push * sa
            b.dx, b.dy = b.dx + ux * push * sb, b.dy + uy * push * sb
            moved = true
          end
        end
      end
    end
    for _, p in ipairs(placed) do
      local m = math.sqrt(p.dx ^ 2 + p.dy ^ 2)
      if m > maxShift then p.dx, p.dy = p.dx / m * maxShift, p.dy / m * maxShift end
    end
    if not moved then break end
  end
  for _, p in ipairs(placed) do
    if p.dx ~= 0 or p.dy ~= 0 then p.f:ClearAllPoints(); p.f:SetPoint("CENTER", canvas, "TOPLEFT", p.x + p.dx, -(p.y + p.dy)) end
  end
  return n, nd
end

SC:OnReady(function()
  local wm = _G.WorldMapFrame
  if not wm then return end
  if wm.HookScript then wm:HookScript("OnShow", function() M:Update() end) end
  if hooksecurefunc and wm.OnMapChanged then hooksecurefunc(wm, "OnMapChanged", function() M:Update() end) end
end)
SC:Listen("SC_JOURNEY_UPDATE", function() local wm = _G.WorldMapFrame if wm and wm.IsShown and wm:IsShown() then M:Update() end end)

SC:RegisterSlash("journeymap", "Pathfinder's quest map layer (prototype): on, off, or size 0.8-1.6", function(rest)
  local w, v = (rest or ""):match("^(%S*)%s*(.-)$")
  if w == "on" or w == "off" then SC.settings.journeyMap = (w == "on")
  elseif w == "size" and tonumber(v) then SC.settings.journeyMapScale = math.max(0.8, math.min(1.6, tonumber(v)))
  else SC.settings.journeyMap = not on() end
  SC:Print("Pathfinder map layer (prototype): " .. (on() and "on" or "off") .. ". It covers Durotar and the Barrens so far.")
  M:Update()
end)
