if H3z0UI_SB.libs["Blackout"] then return end
H3z0UI_SB.libs["Blackout"] = true
-- Blackout borders (0.4.8, owner 2026-11-15: "the 'blackout' type of look people are really liking at the moment, the thick black borders
-- (slick looking though), it really emphasises the information and images within the black borders"). Off by default.
--
-- One crisp black border, the same thickness everywhere, round the suite's pictures: action buttons (the Stormcall Bars skin), bag and
-- bank slots, buff reminders and proc alerts, the cast bar, nameplates; the blacked-out unit frames (Essentials, Borders.lua) take the same
-- thickness. One main switch (SC.settings.blackout), a thickness in physical pixels (blackoutPx, 1-4, default 2) and one switch per area.
--
-- The API (stable; the custom unit frames will use it):
--   SC.Blackout:Enabled(area)      true when the main switch and that area's switch are on. area nil = the main switch alone.
--                                  "units" = the blacked-out unit frames (their own Essentials switch, unitBorders; not tied to the main one).
--   SC.Blackout:Thickness()        the border's width in physical pixels (1-4).
--   SC.Blackout.Pixel(frame)       one physical pixel in that frame's units (pixel-exact at any UI scale).
--   SC.Blackout:Units(frame)       Thickness() in that frame's units.
--   SC.Blackout:Border(frame, opts) add (or refresh) a black border round frame; returns the border (kept in Stormcall's own weak table,
--                                  nothing is written into the frame). Shown only while opts.area is enabled (and opts.when() is not false).
--     opts.area   "bars" | "bags" | "procs" | "cast" | "plates" | "units" | any area in BO.AREAS (nil: the main switch alone)
--     opts.shape  "square" (default): four edges outside the frame, not overlapping (no doubled corners at any alpha);
--                 "chamfer" | "bevel" | "rounded" | "circle" | "hex" (the buttons' shapes, SL.SHAPES) | "cuts" (the HUD's chamfer S):
--                 the shape, black, one border-width larger, UNDER the frame's own picture (the picture covers its middle).
--     opts.anchor the region to wrap (default frame); opts.host the frame the textures are made on (default frame)
--     opts.margin the shape's slice margin on this frame, in units (number or function; default 8); opts.inset units the border's
--                 inner edge sits inside the anchor (default 0); opts.layer / opts.sub the draw layer (default BACKGROUND -7)
--     opts.when   function: false hides the border (e.g. the skin is off)
--   SC.Blackout:Release(frame)     hide frame's border (it stays made, hidden; turning the option on again shows it)
--   SC.Blackout:Refresh()          re-place every border (settings, UI scale); out of combat only, in combat it waits for the end
--   SC.Blackout:Color()            the border's colour r, g, b (ink black by default; a preset or a custom colour from Features > Look). Every
--                                  part that draws a Blackout border takes its colour from here; SC.Blackout:ColorTable() is { r, g, b, 1 }.
--   SC.Blackout:Ink(frame, kind, extra)  (BlackoutSurfaces.lua) the one call Stormcall's own windows, cards, buttons, inputs and icons make:
--                                  kind "window" | "card" | "button" | "field" | "dialog" | "icon" -> the right shape, area and cap.
--   opts.cap    the most physical pixels this border may be (controls and icons stay slim whatever the thickness is)
--   SC_BLACKOUT_CHANGED            fired after a change, for parts that draw their own border (the cast bar, nameplates, unit frames)
--
-- Placement waits for the end of combat (anchors on the action and bag buttons may not change then). In combat nothing is re-anchored;
-- the borders already placed simply ride on their frames. Nothing here reads a unit, an aura or a stat; nothing is compared that could be
-- a secret (sizes and scales pass through U.Num).

local SC = H3z0UI_SB
local U = SC.U

local BO = {}
SC.Blackout = BO

-- 0.4.81 (owner 2026-11-22: "make the black border way more thick/prominent ... it is supposed to make the windows pop, instead of just being a
-- black outline"): 4 px by default (2 before; a saved 2 is moved to 4 once, Core.lua schema 3), up to 8.
BO.MIN_PX, BO.MAX_PX, BO.DEFAULT_PX = 1, 8, 4
-- area -> its switch in SC.settings (each on by default; they only matter while the main switch is on)
-- 0.4.15 the four surfaces: windows (Stormcall's windows, cards, buttons, inputs and the game's own windows), tips (tooltips), icons (buff and
-- debuff and aura icons), frames (Stormcall's unit frames, the minimap rim)
-- 0.4.15 (owner: "blackout on every player-facing part, on or off in specific areas"): the on-screen parts each have a switch too: journey (the
-- guide's step card, arrow and quest items), trackers (XP, farm, flight bar, combat strip), alerts (toasts, alert line, boss alerts and banners),
-- loot (loot window and rolls), chat, panels (the other on-screen panels: PvP, Market dock and panels, dungeon guide) and slots (item and spell tiles).
BO.AREAS = { bars = "blackoutBars", bags = "blackoutBags", procs = "blackoutProcs", cast = "blackoutCast", plates = "blackoutPlates",
  windows = "blackoutWindows", tips = "blackoutTips", icons = "blackoutIcons", frames = "blackoutFrames",
  journey = "blackoutJourney", trackers = "blackoutTrackers", alerts = "blackoutAlerts", loot = "blackoutLoot", chat = "blackoutChat",
  panels = "blackoutPanels", slots = "blackoutSlots", micro = "blackoutMicro", bagbar = "blackoutBagbar", xpbar = "blackoutXpbar",
  caps = "blackoutCaps" }
BO.ORDER = { "bars", "bags", "procs", "cast", "plates", "windows", "tips", "icons", "frames",
  "journey", "trackers", "alerts", "loot", "chat", "panels", "slots", "micro", "bagbar", "xpbar", "caps" }

-- Which on-screen area a HUD frame belongs to: its own name, or its parent's (up to five levels), matched by prefix; "panels" when nothing matches.
-- A caller may pass the area itself (SL.Plate's fourth argument).
BO.HUD_NAMES = {
  { "H3z0UISBStepCard", "journey" }, { "H3z0UISBArrow", "journey" }, { "H3z0UISBDuo", "journey" }, { "H3z0UISBQuestItem", "journey" },
  { "H3z0UISBMapTip", "journey" },
  { "H3z0UISBXPTracker", "trackers" }, { "H3z0UISBFarm", "trackers" }, { "H3z0UISBFlightBar", "trackers" }, { "H3z0UISBCombatStrip", "trackers" },
  { "H3z0UISBToast", "alerts" }, { "H3z0UISBAlert", "alerts" }, { "H3z0UISBCastAlert", "alerts" }, { "H3z0UISBInterruptBanner", "alerts" },
  { "H3z0UISBEncounter", "alerts" }, { "H3z0UISBBossFrames", "alerts" },
  { "H3z0UISBLoot", "loot" },
  { "H3z0UISBChat", "chat" },
}
function BO.HudArea(f, hint)
  if hint and BO.AREAS[hint] then return hint end
  local g = f
  for _ = 1, 5 do
    if type(g) ~= "table" then break end
    local nm = g.GetName and g:GetName() or nil
    if type(nm) == "string" then
      for _, e in ipairs(BO.HUD_NAMES) do if nm:sub(1, #e[1]) == e[1] then return e[2] end end
    end
    g = g.GetParent and g:GetParent() or nil
  end
  return "panels"
end

-- The border's colour: ink black by default (the look it was made with), a preset, or a custom colour the player picked (blackoutColor =
-- { r, g, b }). Presets are named so the Features row can offer them; "custom" reads the saved colour.
BO.INK = { 0, 0, 0 }
BO.PRESETS = {
  ink = { 0, 0, 0 }, graphite = { 0.10, 0.11, 0.13 }, navy = { 0.02, 0.05, 0.12 }, plum = { 0.08, 0.03, 0.10 }, forest = { 0.02, 0.08, 0.05 },
}
BO.PRESET_ORDER = { "ink", "graphite", "navy", "plum", "forest" }

local WHITE = "Interface\\Buttons\\WHITE8X8"
local function tex(name) return (SC.Kit and SC.Kit.tex) and SC.Kit.tex(name) or ("Interface\\AddOns\\H3z0UI\\assets\\modern\\Textures\\" .. name) end

-- The shapes drawn under a picture: the texture, and how its corner grows so the ring is as thick on a cut or a curve as on a side.
-- cut = the corner's cut as a share of the slice margin; k = how much the cut grows per unit of border (a 45-degree cut: 2 - sqrt 2;
-- a quarter circle: 1). stretch = a whole-texture shape (never sliced; it grows evenly with its box).
BO.SHAPES = {
  chamfer = { tex = "V11_ABWell", cut = 0.5, k = 0.586 },
  bevel   = { tex = "V11_ABWellBevel", cut = 0.5, k = 0.586 },
  rounded = { tex = "V11_ABWellRound", cut = 0.6, k = 1 },
  circle  = { tex = "V11_ABWellCircle", stretch = true },
  hex     = { tex = "V11_ABWellHex", stretch = true },
  cuts    = { tex = "CutS", cut = 0.55, k = 0.586 },
  cutM    = { tex = "CutM", cut = 0.55, k = 0.586 },
  cutL    = { tex = "CutL", cut = 0.55, k = 0.586 },
  -- 0.4.78 (owner 2026-11-22: "it isn't following the curves/edges of any of the windows its on ... doesn't give you that popout"): the
  -- windows' and cards' own silhouettes. A window (K.Panel) is V9_Panel at slice margin 20 with its top-left and bottom-right corners cut
  -- 16 texels deep; a card (K.Card) is V9_Card at margin 12, cut 7. The black is that same picture, one border-width larger, so it runs
  -- along the cut instead of leaving a grey wedge inside a square ring.
  panel   = { tex = "V9_Panel", cut = 0.8, k = 0.586, ring = { tl = 16, br = 15.5 } },
  card    = { tex = "V9_Card", cut = 0.583, k = 0.586, ring = { tl = 7, br = 6.5 } },
}
-- 0.4.78 (the render of the fix above: a window or strip whose body is see-through turned solid black, the black shape showing through it):
-- these shapes are drawn as a HOLLOW ring, never a fill under the picture. ring = the shape's cut corners, in units (= texels at the slice
-- scale; never deeper than the slice margin). The straight sides are four bars; each cut corner is one black piece masked to the band
-- between the picture's own diagonal and a parallel one a border-width further out (PlateCut removes the outside, V11_RingKeep the inside).
BO.SHAPES.cuts.ring = { br = 6 }
BO.SHAPES.cutM.ring = { br = 11 }
BO.SHAPES.cutL.ring = { br = 18 }
BO.RING_CORNERS = { tl = { "TOPLEFT", -1, 1, "TL" }, tr = { "TOPRIGHT", 1, 1, "TR" }, bl = { "BOTTOMLEFT", -1, -1, "BL" }, br = { "BOTTOMRIGHT", 1, -1, "BR" } }
BO.SQRT2 = math.sqrt(2)

BO.borders = setmetatable({}, { __mode = "k" })   -- frame -> border
BO.count = 0                                        -- borders placed and shown (the probe line)

local function inCombat() return U.Readable(U.Safe(InCombatLockdown)) == true end
local function s() return SC.settings end

local function clamp01(v) v = tonumber(v); if not v then return nil end if v < 0 then return 0 elseif v > 1 then return 1 end return v end
-- r, g, b of the saved colour choice. Only while the main switch is on does a chosen colour apply: with Blackout off (and only the blacked-out
-- unit frames on, their own switch) the border stays the ink black it always was.
function BO:Color()
  local st = s()
  if type(st) ~= "table" or st.blackout ~= true then return BO.INK[1], BO.INK[2], BO.INK[3] end
  local c = st.blackoutColor
  if type(c) == "string" and BO.PRESETS[c] then local p = BO.PRESETS[c]; return p[1], p[2], p[3] end
  if type(c) == "table" then
    local r, g, b = clamp01(c[1]), clamp01(c[2]), clamp01(c[3])
    if r and g and b then return r, g, b end
  end
  return BO.INK[1], BO.INK[2], BO.INK[3]
end
function BO:ColorTable() local r, g, b = BO:Color(); return { r, g, b, 1 } end
-- Which choice is saved: a preset name, "custom", or "ink".
function BO:ColorChoice()
  local st = s()
  local c = type(st) == "table" and st.blackoutColor or nil
  if type(c) == "string" and BO.PRESETS[c] then return c end
  if type(c) == "table" and clamp01(c[1]) and clamp01(c[2]) and clamp01(c[3]) then return "custom" end
  return "ink"
end

function BO:Enabled(area)
  if area == "units" then
    local E = SC.Essentials
    if not (E and E.Get) then return false end
    local on = E:Get("unitBorders") == true
    if on and E.Enabled then on = E:Enabled() and true or false end
    return on
  end
  local st = s()
  if type(st) ~= "table" or st.blackout ~= true then return false end
  if area == nil then return true end
  local key = BO.AREAS[area]
  if not key then return false end
  return st[key] ~= false
end

function BO:Thickness()
  local st = s()
  local v = type(st) == "table" and tonumber(st.blackoutPx) or nil
  if not v then return BO.DEFAULT_PX end
  v = math.floor(v + 0.5)
  if v < BO.MIN_PX then v = BO.MIN_PX elseif v > BO.MAX_PX then v = BO.MAX_PX end
  return v
end

-- One physical pixel in this frame's units.
function BO.Pixel(f)
  local sc = f and f.GetEffectiveScale and U.Num(f:GetEffectiveScale()) or nil
  sc = sc or 1
  local ph
  if GetPhysicalScreenSize then local _, h = GetPhysicalScreenSize(); ph = U.Num(h) end
  if ph and ph > 0 and sc > 0 then return (768 / ph) / sc end
  return 1
end
function BO:Units(f) return self:Thickness() * BO.Pixel(f) end
BO.MAX_UNITS = 12   -- (0.4.81: 6 -> 12, the 8 px setting) 0.4.32: no border is ever thicker than this many units (a tiny reported scale made traced icons huge black squares)

local function snap(t)
  if t.SetSnapToPixelGrid then pcall(t.SetSnapToPixelGrid, t, true) end
  if t.SetTexelSnappingBias then pcall(t.SetTexelSnappingBias, t, 0) end
  return t
end

-- opts.lift(frame, on): told when the border shows or hides (a window softens its own drop shadow under the ring, so the black edge reads
-- crisp against the world instead of melting into the shadow). Called only on a change.
local function lifted(b, on)
  local o = b.opts
  if not (o and o.lift) or b.lifted == on then return end
  b.lifted = on
  pcall(o.lift, b.frame, on)
end

local function hide(b)
  lifted(b, false)
  if b.under then b.under:Hide() end
  if b.edges then for _, e in ipairs(b.edges) do e:Hide() end end
  if b.sil then for _, e in ipairs(b.sil) do e:Hide() end end
  if b.ring then for _, e in ipairs(b.ring.edges) do e:Hide() end for _, p in pairs(b.ring.pieces) do p.tex:Hide() end end
  BO.HideHalo(b)
  b.shown = false
end

-- The hollow ring (BO.SHAPES[..].ring): four bars and a masked piece on each cut corner. t = the ring's width, out = how far its outer
-- edge is outside the anchor, cuts = { tl, tr, bl, br } in units. Out of combat only (from place).
local function ringParts(b, host, layer, sub, store)
  local r = store or b.ring
  if r and r.edges then return r end
  r = r or {}
  r.edges, r.pieces = {}, {}
  for i = 1, 4 do local e = snap(host:CreateTexture(nil, layer, nil, sub)); e:SetTexture(WHITE); r.edges[i] = e end
  if not store then b.ring = r end
  return r
end
local function ringPiece(r, host, k, layer, sub)
  local p = r.pieces[k]
  if p then return p end
  local c = BO.RING_CORNERS[k]
  p = { tex = snap(host:CreateTexture(nil, layer, nil, sub)) }
  p.tex:SetTexture(WHITE)
  if host.CreateMaskTexture and p.tex.AddMaskTexture then
    p.out = host:CreateMaskTexture()
    p.out:SetTexture(tex("PlateCut" .. c[4]), "CLAMPTOWHITE", "CLAMPTOWHITE")
    p.keep = host:CreateMaskTexture()
    p.keep:SetTexture(tex("V11_RingKeep" .. c[4]), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    if not pcall(p.tex.AddMaskTexture, p.tex, p.out) then p.out = nil end
    if not (p.out and pcall(p.tex.AddMaskTexture, p.tex, p.keep)) then p.keep = nil end
  end
  r.pieces[k] = p
  return p
end
-- (0.4.81) alpha (default 1), store (a table to keep the parts in instead of b.ring: a layer of the shadow), dIn / dOut = how far the band's
-- inner and outer edges are from the picture's outline (default 0 and t: the ring itself). clip (a shadow layer): the straight bars run on
-- into each cut corner and are trimmed by the band's inner diagonal (a PlateCut mask), and the corner piece holds only what lies between
-- the two diagonals, so bar and piece meet exactly on the diagonal: no overlap (a darker seam) and no gap. The ring itself needs no clip (it
-- is opaque, and its inner diagonal is the picture's own edge).
BO.EDGE_CORNERS = { { "tl", "tr" }, { "bl", "br" }, { "tl", "bl" }, { "tr", "br" } }
local function barMask(r, i, k, host, x)
  r.bm = r.bm or {}
  local row = r.bm[i]; if not row then row = {}; r.bm[i] = row end
  if row[k] ~= nil then return row[k] or nil end
  local m = false
  if host.CreateMaskTexture and x.AddMaskTexture then
    local mk = host:CreateMaskTexture()
    mk:SetTexture(tex("PlateCut" .. BO.RING_CORNERS[k][4]), "CLAMPTOWHITE", "CLAMPTOWHITE")
    if pcall(x.AddMaskTexture, x, mk) then m = mk end
  end
  row[k] = m
  return m or nil
end
function BO.PlaceRing(b, host, anchor, t, out, cuts, layer, sub, cr, cg, cb, alpha, store, dIn, dOut, clip)
  local r = ringParts(b, host, layer, sub, store)
  alpha = tonumber(alpha) or 1
  dIn, dOut = tonumber(dIn) or 0, tonumber(dOut) or t
  local function c(k) return math.max(0, tonumber(cuts[k]) or 0) end
  local cv = { tl = c("tl"), tr = c("tr"), bl = c("bl"), br = c("br") }
  local function keepOf(k) return cv[k] + 2 * out - dIn * BO.SQRT2 end
  -- clip: a bar's end at a cut corner runs to the corner when that corner's mask can be made (else it stops at the cut, as the ring does)
  local e = r.edges
  local into = { tl = {}, tr = {}, bl = {}, br = {} }
  for i, ks in ipairs(BO.EDGE_CORNERS) do
    for _, k in ipairs(ks) do
      local m = clip and cv[k] > 0 and barMask(r, i, k, host, e[i]) or (r.bm and r.bm[i] and r.bm[i][k]) or nil
      if m then
        local def = BO.RING_CORNERS[k]
        m:ClearAllPoints()
        if clip and cv[k] > 0 then
          local ks_ = keepOf(k)
          m:SetPoint(def[1], anchor, def[1], def[2] * out, def[3] * out); m:SetSize(ks_, ks_)
          into[k][i] = true
        else
          m:SetPoint(def[1], anchor, def[1], 0, 0); m:SetSize(0.01, 0.01)   -- (a mask left from a clipped layout: removes nothing now)
        end
      end
    end
  end
  local function endAt(i, k) if cv[k] > 0 and not into[k][i] then return cv[k] end return nil end
  for _, x in ipairs(e) do x:ClearAllPoints(); x:SetDrawLayer(layer, sub); x:SetVertexColor(cr, cg, cb, alpha) end
  -- top and bottom: from corner to corner, stopping where a cut begins (or, clipped, running into it); the sides between them likewise
  local a1, a2 = endAt(1, "tl"), endAt(1, "tr")
  e[1]:SetPoint("TOPLEFT", anchor, "TOPLEFT", a1 or -out, out); e[1]:SetPoint("BOTTOMRIGHT", anchor, "TOPRIGHT", a2 and -a2 or out, out - t)
  a1, a2 = endAt(2, "bl"), endAt(2, "br")
  e[2]:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", a1 or -out, -out + t); e[2]:SetPoint("BOTTOMRIGHT", anchor, "BOTTOMRIGHT", a2 and -a2 or out, -out)
  a1, a2 = endAt(3, "tl"), endAt(3, "bl")
  e[3]:SetPoint("TOPLEFT", anchor, "TOPLEFT", -out, a1 and -a1 or (into.tl[3] and out or out - t)); e[3]:SetPoint("BOTTOMRIGHT", anchor, "BOTTOMLEFT", -out + t, a2 or (into.bl[3] and -out or -out + t))
  a1, a2 = endAt(4, "tr"), endAt(4, "br")
  e[4]:SetPoint("TOPLEFT", anchor, "TOPRIGHT", out - t, a1 and -a1 or (into.tr[4] and out or out - t)); e[4]:SetPoint("BOTTOMRIGHT", anchor, "BOTTOMRIGHT", out, a2 or (into.br[4] and -out or -out + t))
  for _, x in ipairs(e) do x:Show() end
  -- the cut corners: a piece from `out` outside the corner to the cut's depth inside it, masked to the diagonal band
  local made = 0
  for k, def in pairs(BO.RING_CORNERS) do
    local cut = cv[k]
    local p = r.pieces[k]
    if cut > 0 then
      p = ringPiece(r, host, k, layer, sub)
      local pt, sx, sy = def[1], def[2], def[3]
      local x = p.tex
      x:SetDrawLayer(layer, sub); x:SetVertexColor(cr, cg, cb, alpha)
      x:ClearAllPoints()
      x:SetPoint(pt, anchor, pt, sx * out, sy * out)
      -- measured from the piece's outer corner: the picture's diagonal is at u + v = cut + 2 out, the ring's outer one t * sqrt2 nearer
      -- (0.4.81) a band further out: its inner diagonal is dIn, its outer dOut from the picture's (the ring itself: 0 and t)
      local keepS = keepOf(k)
      local outS = math.max(0.01, cut + 2 * out - dOut * BO.SQRT2)
      -- clipped: the piece reaches as far as its inner diagonal does (the bars stop at that diagonal, so nothing of the band is left out)
      local size = cut + out
      if clip and keepS > size then size = keepS end
      x:SetSize(size, size)
      if p.out then p.out:ClearAllPoints(); p.out:SetPoint(pt, x, pt, 0, 0); p.out:SetSize(outS, outS) end
      if p.keep then p.keep:ClearAllPoints(); p.keep:SetPoint(pt, x, pt, 0, 0); p.keep:SetSize(keepS, keepS) end
      p.cut, p.t = cut, t
      -- without masks (a client that refuses them) a solid square corner would sit over the picture's cut: the piece stays hidden and
      -- the corner is left open rather than wrong
      x:SetShown(p.out ~= nil and p.keep ~= nil)
      made = made + 1
    elseif p then
      p.tex:Hide()
    end
  end
  return made
end

-- 0.4.81 POP (owner 2026-11-22: "it is supposed to make the windows pop almost instead of it just being a black outline"): round a floating
-- surface (a window, dialog, tooltip, HUD plate, unit frame) the ring is followed by a soft shadow. It is BO.POP layers, each the same hollow
-- shape as the ring (BO.PlaceRing, so it follows the cut corners and never covers the surface: a see-through window stays see-through),
-- each starting at the ring and reaching a step further out, so where they overlap the shadow is darkest next to the ring and fades to
-- nothing BO.POP_REACH ring-widths out. Its own switch: blackoutPop (on by default).
BO.POP = { 0.15, 0.15, 0.15, 0.15 }   -- each layer's alpha (innermost about 0.48 where all four overlap)
BO.POP_REACH = 3                         -- how far the shadow reaches, in ring widths
function BO:PopOn()
  local st = s()
  return type(st) == "table" and st.blackoutPop ~= false
end
function BO.HideHalo(b)
  if not b.halo then return end
  for _, r in ipairs(b.halo) do
    if r.edges then for _, e in ipairs(r.edges) do e:Hide() end end
    if r.pieces then for _, p in pairs(r.pieces) do p.tex:Hide() end end
  end
end
function BO.PlaceHalo(b, host, anchor, t, out, cuts, layer, sub, cr, cg, cb)
  b.halo = b.halo or {}
  local hsub = math.max(-8, (sub or -7) - 1)
  local n = #BO.POP
  local reach = t * BO.POP_REACH
  for i, a in ipairs(BO.POP) do
    local store = b.halo[i]; if not store then store = {}; b.halo[i] = store end
    local w = reach * i / n
    -- a layer from the ring's outer edge (out from the anchor) to w beyond it, clipped so its bars and corner pieces meet on the diagonal
    BO.PlaceRing(b, host, anchor, w, out + w, cuts, layer, hsub, cr, cg, cb, a, store, out, out + w, true)
  end
  return n
end

-- 0.4.18 (owner: "the blackout actually detects the shapes of whatever it is blacking out and shapes itself accordingly, it traces the exact
-- outlines"): the border style. "shape" (the default) draws each border in the element's real shape; "square" is the old look, a plain square
-- frame round everything.
function BO:Style()
  local v = s() and s().blackoutStyle
  if v == "square" then return "square" end
  return "shape"
end

-- TRACE: for a picture that is just an alpha-shaped texture (a spell or aura icon, a round disc, a masked icon) the border is the picture's own
-- silhouette: eight copies of the texture (the same file or atlas, the same texture coordinates and masks), drawn black, each moved by one border
-- width in a different direction and drawn under the picture. Whatever the picture's outline is, the black follows it at the set thickness.
-- Eight textures per picture, made once and reused. Only a texture whose file or atlas can be read (never a secret) can be traced; otherwise the
-- border falls back to its shape and then to the square.
local OFFS = { { -1, 1 }, { 0, 1 }, { 1, 1 }, { -1, 0 }, { 1, 0 }, { -1, -1 }, { 0, -1 }, { 1, -1 } }
BO.OFFS = OFFS
local function plain(v) return v ~= nil and not (issecretvalue and issecretvalue(v)) end
local function traceSource(b)
  local o, f = b.opts, b.frame
  local r = o.trace
  if type(r) == "function" then local ok, v = pcall(r, f); r = ok and v or nil end
  if r == nil or r == true then r = f.icon or f.Icon end
  if type(r) ~= "table" or not r.GetObjectType then return nil end
  local okT, ty = pcall(r.GetObjectType, r)
  if not okT or ty ~= "Texture" then return nil end
  local atlas
  if r.GetAtlas then local ok, v = pcall(r.GetAtlas, r); if ok and plain(v) and type(v) == "string" and v ~= "" then atlas = v end end
  local file
  if not atlas and r.GetTexture then local ok, v = pcall(r.GetTexture, r); if ok and plain(v) and (type(v) == "string" or type(v) == "number") and v ~= "" then file = v end end
  if not atlas and not file then return nil end
  local coords
  if r.GetTexCoord then
    local ok, a1, a2, a3, a4, a5, a6, a7, a8 = pcall(r.GetTexCoord, r)
    if ok and plain(a1) and plain(a8) and type(a1) == "number" and type(a8) == "number" then coords = { a1, a2, a3, a4, a5, a6, a7, a8 } end
  end
  return r, atlas, file, coords
end

local function wanted(b)
  local o = b.opts
  if not BO:Enabled(o.area) then return false end
  if o.when then
    local ok, v = pcall(o.when)
    if not ok or v == false or v == nil then return false end
  end
  return true
end

local function num(v, d) if type(v) == "function" then local ok, r = pcall(v); v = ok and r or nil end return tonumber(v) or d end

-- Place (or hide) one border. Out of combat only.
local function place(b)
  local o, f = b.opts, b.frame
  if not wanted(b) then hide(b) return false end
  local host = o.host or f
  local anchor = o.anchor or f
  local t = BO:Units(host)
  -- 0.4.78: a window, dialog or tooltip draws its ring this many pixels heavier than the set thickness (2 -> 3 by default): the frame
  -- should stand out from the world, not just sit there
  if o.boost then t = t + (tonumber(o.boost) or 0) * BO.Pixel(host) end
  if o.cap then t = math.min(t, math.max(1, tonumber(o.cap) or 2) * BO.Pixel(host)) end   -- a slim border for controls and icons
  -- 0.4.32 (owner live: a huge black square on enemy nameplates, over a mob's buff icon): a nameplate can report a tiny scale, so its "pixel"
  -- in units is huge and the cap above (in pixels) grows with it. The border is never more than a few units, nor more than an eighth of what
  -- it surrounds, whatever the scale says.
  do
    local w = U.Num(U.Safe(anchor.GetWidth, anchor))
    local lim = BO.MAX_UNITS or 6
    if w and w > 0 then lim = math.min(lim, math.max(0.5, w / 8)) end
    if t > lim then t = lim end
  end
  local cr, cg, cb = BO:Color()
  local inset = num(o.inset, 0)
  local out = t - inset                           -- how far the border's outer edge sits outside the anchor
  local layer, sub = o.layer or "BACKGROUND", o.sub or -7
  local shape = o.shape
  if type(shape) == "function" then local okS, v = pcall(shape, f); shape = okS and v or nil end
  shape = shape or "square"
  if BO:Style() == "square" then shape = "square" end   -- the old look: a plain square frame round everything
  local tr, tAtlas, tFile, tCoords
  if shape == "trace" then
    tr, tAtlas, tFile, tCoords = traceSource(b)
    if not tr then
      shape = o.fallback or "square"
      if type(shape) == "function" then local okS, v = pcall(shape, f); shape = okS and v or "square" end
    end
  end
  local def = BO.SHAPES[shape]
  b.t, b.shape = t, shape
  if b.sil and shape ~= "trace" then for _, x in ipairs(b.sil) do x:Hide() end end
  if shape == "trace" or not (def and def.ring) and def then BO.HideHalo(b) end
  if shape == "trace" then
    if b.under then b.under:Hide() end
    if b.edges then for _, x in ipairs(b.edges) do x:Hide() end end
    b.sil = b.sil or {}
    local masks
    if o.masks then local okM, ms = pcall(o.masks, f); if okM and type(ms) == "table" then masks = ms end end
    for i, d in ipairs(OFFS) do
      local x = b.sil[i]
      if not x then x = snap(host:CreateTexture(nil, layer, nil, sub)); b.sil[i] = x end
      x:SetDrawLayer(layer, sub)
      if tAtlas then x:SetAtlas(tAtlas, false) else x:SetTexture(tFile) end
      if tCoords then x:SetTexCoord(tCoords[1], tCoords[2], tCoords[3], tCoords[4], tCoords[5], tCoords[6], tCoords[7], tCoords[8]) end
      x:SetVertexColor(cr, cg, cb, 1)
      if masks and x.AddMaskTexture then
        b.silMasks = b.silMasks or {}
        local done = b.silMasks[i]; if not done then done = {}; b.silMasks[i] = done end
        for _, m in ipairs(masks) do if not done[m] then done[m] = true; pcall(x.AddMaskTexture, x, m) end end
      end
      x:ClearAllPoints()
      x:SetPoint("TOPLEFT", tr, "TOPLEFT", d[1] * t, d[2] * t)
      x:SetPoint("BOTTOMRIGHT", tr, "BOTTOMRIGHT", d[1] * t, d[2] * t)
      x:Show()
    end
    b.shown = true
    lifted(b, true)
    return true
  end
  if def and def.ring then
    -- 0.4.78: a hollow ring in the picture's own shape (never a fill: a see-through picture must stay see-through)
    if b.under then b.under:Hide() end
    if b.edges then for _, x in ipairs(b.edges) do x:Hide() end end
    local m = num(o.margin, 8)
    local cuts = {}
    for k, v in pairs(def.ring) do cuts[k] = math.min(v, m) end
    BO.PlaceRing(b, host, anchor, t, out, cuts, layer, sub, cr, cg, cb)
    if o.pop and BO:PopOn() then BO.PlaceHalo(b, host, anchor, t, out, cuts, layer, sub, cr, cg, cb) else BO.HideHalo(b) end
    b.shown = true
    lifted(b, true)
    return true
  end
  if b.ring then for _, x in ipairs(b.ring.edges) do x:Hide() end for _, p in pairs(b.ring.pieces) do p.tex:Hide() end end
  if not def then
    -- square: four edges round the anchor, top and bottom full width, the sides between them (no corner drawn twice)
    if b.under then b.under:Hide() end
    if not b.edges then
      b.edges = {}
      for i = 1, 4 do
        local e = snap(host:CreateTexture(nil, layer, nil, sub))
        e:SetTexture(WHITE)
        b.edges[i] = e
      end
    end
    local e = b.edges
    for _, x in ipairs(e) do x:ClearAllPoints(); x:SetDrawLayer(layer, sub); x:SetVertexColor(cr, cg, cb, 1) end
    e[1]:SetPoint("TOPLEFT", anchor, "TOPLEFT", -out, out); e[1]:SetPoint("BOTTOMRIGHT", anchor, "TOPRIGHT", out, out - t)
    e[2]:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", -out, -out + t); e[2]:SetPoint("BOTTOMRIGHT", anchor, "BOTTOMRIGHT", out, -out)
    e[3]:SetPoint("TOPLEFT", anchor, "TOPLEFT", -out, out - t); e[3]:SetPoint("BOTTOMRIGHT", anchor, "BOTTOMLEFT", -out + t, -out + t)
    e[4]:SetPoint("TOPLEFT", anchor, "TOPRIGHT", out - t, out - t); e[4]:SetPoint("BOTTOMRIGHT", anchor, "BOTTOMRIGHT", out, -out + t)
    for _, x in ipairs(e) do x:Show() end
    if o.pop and BO:PopOn() then BO.PlaceHalo(b, host, anchor, t, out, {}, layer, sub, cr, cg, cb) else BO.HideHalo(b) end
  else
    -- a shape: the same shape, black, `out` larger on every side, under the picture
    if b.edges then for _, x in ipairs(b.edges) do x:Hide() end end
    if not b.under then b.under = snap(host:CreateTexture(nil, layer, nil, sub)) end
    local u = b.under
    u:SetDrawLayer(layer, sub)
    u:SetTexture(tex(def.tex)); u:SetVertexColor(cr, cg, cb, 1)
    if def.stretch then
      if u.SetTextureSliceMargins and b.sliced then pcall(u.SetTextureSliceMargins, u, 0, 0, 0, 0) end
      b.margin = nil
    elseif u.SetTextureSliceMargins then
      local m = num(o.margin, 8)
      local m2 = m + (def.k or 0) * out / (def.cut or 1)   -- the cut grows so the ring keeps its width round the corner
      m2 = math.floor(m2 * 100 + 0.5) / 100
      u:SetTextureSliceMargins(m2, m2, m2, m2)
      if u.SetTextureSliceMode and Enum and Enum.UITextureSliceMode then u:SetTextureSliceMode(Enum.UITextureSliceMode.Stretched) end
      b.sliced, b.margin = true, m2
    end
    u:ClearAllPoints()
    u:SetPoint("TOPLEFT", anchor, "TOPLEFT", -out, out); u:SetPoint("BOTTOMRIGHT", anchor, "BOTTOMRIGHT", out, -out)
    u:Show()
  end
  b.shown = true
  lifted(b, true)
  return true
end

local function recount()
  local n = 0
  for _, b in pairs(BO.borders) do if b.shown then n = n + 1 end end
  BO.count = n
  return n
end

function BO:Border(frame, opts)
  if type(frame) ~= "table" then return nil end
  local b = BO.borders[frame]
  if not b then b = { frame = frame }; BO.borders[frame] = b end
  b.opts = opts or {}
  b.released = nil                                  -- (a Border after Release shows it again, when its area is on)
  if inCombat() then BO.pending = true return b end
  place(b)
  recount()
  return b
end

function BO:Release(frame)
  local b = frame and BO.borders[frame]
  if b then
    b.released = true
    hide(b)
  end
end

-- Re-place every border (a setting or the UI scale changed). In combat it waits for the end.
function BO:Refresh()
  if inCombat() then BO.pending = true return false end
  BO.pending = nil
  for _, b in pairs(BO.borders) do
    if b.released then hide(b) else place(b) end
  end
  recount()
  SC:Fire("SC_BLACKOUT_CHANGED")
  return true
end

function BO:ProbeLine()
  local on = {}
  for _, a in ipairs(BO.ORDER) do if BO:Enabled(a) then on[#on + 1] = a end end
  local r, g, b = BO:Color()
  local line = string.format("Blackout borders: %s, %d px, colour %s (%.2f,%.2f,%.2f), areas %s, %d drawn%s; unit frames %s", BO:Enabled() and "on" or "off", BO:Thickness(),
    BO:ColorChoice(), r, g, b, #on > 0 and table.concat(on, ",") or "-", BO.count or 0, BO.pending and " (waiting for combat to end)" or "", BO:Enabled("units") and "on" or "off")
  if BO.OverlayLine then line = line .. " | " .. BO:OverlayLine() end
  if SC.DarkArt then line = line .. " | " .. SC.DarkArt:Line() end
  return line
end

SC:Listen("SC_SETTINGS_CHANGED", function(key)
  if key == nil or (type(key) == "string" and key:sub(1, 8) == "blackout") then BO:Refresh() end
end)
SC:On("PLAYER_REGEN_ENABLED", function() if BO.pending then BO:Refresh() end end)
-- The screen or a frame's scale changed: the same pixels need other units. Only while something is drawn (an update with Blackout off
-- does nothing here); coalesced, so dragging a scale does not re-place everything each step.
function BO:RequestRefresh()
  if not (BO:Enabled() or BO:Enabled("units")) then return end
  if BO.queued then return end
  BO.queued = true
  local function go() BO.queued = nil; BO:Refresh() end
  if C_Timer and C_Timer.After then C_Timer.After(0.2, go) else go() end
end
SC:On("UI_SCALE_CHANGED", function() BO:RequestRefresh() end)
SC:On("DISPLAY_SIZE_CHANGED", function() BO:RequestRefresh() end)
SC:Listen("SC_LAYOUT_WIDGET", function(_, field) if field ~= "point" then BO:RequestRefresh() end end)   -- (a move keeps the scale)
SC:Listen("SC_LAYOUT_CHANGED", function() BO:RequestRefresh() end)
