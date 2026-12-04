-- Auction house workspace: where the Sell list and the Bags window go around the game's auction house.
--
-- The game's own window (AuctionHouseFrame) is never moved, resized or hooked: its rectangle is only READ
-- (GetLeft/GetRight/GetTop/GetBottom), or its classic UIPanel place is assumed when it does not answer.
-- Stormcall's own windows are arranged around it:
--   * the Sell list goes beside the auction house (right, else left), top-aligned, compact on small screens;
--   * the Bags window goes under the Sell list, else under the auction house, else beside them: the first place
--     where it covers neither (the Sell list is made shorter, never below its minimum, to make that room).
-- A window you have placed (a saved position) is never moved; the arrangement only sets the DEFAULT place of
-- windows with no saved one, and the defaults are put back when the auction house closes. Nothing is hidden.
--
-- Rectangles are { left, bottom, right, top } in UIParent units, origin bottom-left (what Layout.RectAt returns).

local SC = H3z0UI_SB
local U = SC.U
local M = SC.Market

local Wk = {}
M.Workspace = Wk

Wk.GAP = 8              -- between windows
Wk.MARGIN = 8           -- from the screen edge
Wk.SELL = { minW = 300, defW = 380, maxW = 560, minH = 280, compactW = 340, compactPx = 900, compactH = 480, foldH = 360,
  comfortH = 420, foldedH = 76 }   -- comfortH: the height at which the list shows several rows; foldedH: the strip it folds to
Wk.BAGS_DEFAULT = { w = 600, h = 380 }
Wk.BAGS_MIN = { w = 420, h = 300 }       -- the smallest the Bags window goes (its own limits)
Wk.AH_DEFAULT = { x = 16, topGap = 116, w = 838, h = 538 }   -- the classic UIPanel place and size of the auction house

local function overlap(a, b)
  local ox, oy = math.min(a[3], b[3]) - math.max(a[1], b[1]), math.min(a[4], b[4]) - math.max(a[2], b[2])
  if ox <= 0 or oy <= 0 then return 0 end
  return ox * oy
end
Wk.Overlap = overlap

local function clamp(v, lo, hi) return math.max(lo, math.min(hi, v)) end

-- Compact (single-line rows, abbreviated badges, collapsed filters) on a small screen (under 900 physical pixels
-- tall), a narrow panel (under 340 wide) or a short one (under 480 tall). `pref` is the player's own choice (true/false), nil = automatic.
function Wk.Compact(physH, panelW, pref, panelH)
  if pref ~= nil then return pref and true or false end
  return (tonumber(physH) or 1080) < Wk.SELL.compactPx or (tonumber(panelW) or Wk.SELL.defW) < Wk.SELL.compactW
    or (tonumber(panelH) or 9999) < Wk.SELL.compactH
end

-- The auction house's rectangle, assumed from its classic place when it is not readable.
function Wk.AssumedAH(W, H)
  local d = Wk.AH_DEFAULT
  return { d.x, H - d.topGap - d.h, d.x + d.w, H - d.topGap }
end

-- env = { W, H, ah = rect|nil, sellW, sellH (wanted size: saved or default), sellRect = rect (when the player has placed it),
--         bags = { w, h, rect = rect (when placed or already where it is) } | nil, keep = { rect, ... } (soft: the action bars) }
-- -> { sell = { l, t, w, h, side }, bags = { l, t, side } | nil }
function Wk.Plan(env)
  local S, G, Mg = Wk.SELL, Wk.GAP, Wk.MARGIN
  local W, H = env.W, env.H
  local ah = env.ah or Wk.AssumedAH(W, H)
  local out = {}

  -- The Sell list: wanted size, inside the screen.
  local w = clamp(env.sellW or S.defW, S.minW, math.max(S.minW, math.min(S.maxW, W - 2 * Mg)))
  local top = math.min(ah[4], H - Mg)
  local h = clamp(env.sellH or (ah[4] - ah[2]), S.minH, math.max(S.minH, H - 2 * Mg))
  if env.sellFolded then h = S.foldedH end        -- folded by the player: only the strip (title, counts, the unfold button)
  h = math.min(h, math.max(env.sellFolded and S.foldedH or S.minH, top - Mg))
  local sell
  if env.sellRect then
    sell = { l = env.sellRect[1], t = env.sellRect[4], w = env.sellRect[3] - env.sellRect[1], h = env.sellRect[4] - env.sellRect[2], side = "saved" }
  else
    local side, l
    local function fitsRight(width) return ah[3] + G + width <= W - Mg end
    if fitsRight(w) then side, l = "right", ah[3] + G
    elseif fitsRight(S.minW) and not env.sellW then w = clamp(W - Mg - (ah[3] + G), S.minW, w); side, l = "right", ah[3] + G
    elseif ah[1] - G - w >= Mg then side, l = "left", ah[1] - G - w
    elseif ah[1] - G - S.minW >= Mg and not env.sellW then w = S.minW; side, l = "left", ah[1] - G - w
    else side, l = "over", W - Mg - w end   -- no room beside it: against the screen edge, over the auction house's edge (flagged)
    sell = { l = l, t = top, w = w, h = h, side = side }
    -- A short column beside the auction house (it hangs from the screen top by its own place): when Bags needs the room under the Sell
    -- list and the list would be squeezed below a comfortable height, the pair is raised to the screen top. Only the default place moves.
    local bg0 = env.bags
    if bg0 and not bg0.rect and side ~= "over" and not env.sellFolded and top < H - Mg then
      local bh0 = bg0.minH and math.min(bg0.h, bg0.minH) or bg0.h
      local want = math.min(h, S.comfortH)
      if top - (Mg + bh0 + G) < want then
        sell.t = H - Mg
        sell.h = math.min(h, H - 2 * Mg)
        sell.raised = true
      end
    end
  end
  local function sellRect() return { sell.l, sell.t - sell.h, sell.l + sell.w, sell.t } end

  local bg = env.bags
  if bg and not bg.rect then
    -- Candidate places, tried with the window's own size first and, when Bags can be fitted (bg.minW/minH), its smallest.
    local sizes = { { bg.w, bg.h } }
    if bg.minW and bg.minH and (bg.minW < bg.w or bg.minH < bg.h) then sizes[2] = { math.min(bg.w, bg.minW), math.min(bg.h, bg.minH) } end
    local best, bestS
    for si, sz in ipairs(sizes) do
      local bw, bh = sz[1], sz[2]
      local function place(l, t, side, sellH)
        l = clamp(l, Mg, math.max(Mg, W - Mg - bw))
        t = clamp(t, Mg + bh, H - Mg)
        return { l = l, t = t, side = side, w = bw, h = bh, shrunk = si == 2, sellH = sellH }
      end
      local cands = {}
      -- Under the Sell list: it gives up height (never below its minimum) to make the room.
      local room = sell.t - (Mg + bh + G)
      if sell.side ~= "over" and (env.sellRect or room >= S.minH) then
        local sh = env.sellRect and sell.h or math.min(sell.h, room)
        cands[#cands + 1] = function() return place(sell.l, sell.t - sh - G, "under sell list", sh) end
      end
      cands[#cands + 1] = function() return place(ah[1], ah[2] - G, "under auction house") end
      cands[#cands + 1] = function() return place(sell.l + sell.w + G, sell.t, "right of sell list") end
      cands[#cands + 1] = function() return place(ah[1] - G - bw, ah[4], "left of auction house") end
      cands[#cands + 1] = function() return place(W - Mg - bw, Mg + bh, "corner") end
      for _, f in ipairs(cands) do
        local c = f()
        local r = { c.l, c.t - c.h, c.l + c.w, c.t }
        local sr = { sell.l, sell.t - (c.sellH or sell.h), sell.l + sell.w, sell.t }
        local hard = overlap(r, ah) + overlap(r, sr)
        local sc = (hard > 0 and 1e9 or 0) + hard * 10     -- covering a window beats any amount of covering the action bars
        for _, k in ipairs(env.keep or {}) do sc = sc + overlap(r, k) end
        if bestS == nil or sc < bestS then best, bestS = c, sc end
        if sc == 0 then break end
      end
      if bestS < 1e9 then break end    -- only covering a window makes Bags shrink; the action bars alone never do
    end
    if best.sellH and not env.sellRect then sell.h = math.max(env.sellFolded and S.foldedH or S.minH, best.sellH) end
    best.overlap = bestS
    out.bags = best
  end
  out.sell = sell
  -- The list got less than a comfortable height (the screen is small): the panel folds its filters and scrolls its rows.
  out.short = not env.sellFolded and sell.h < S.comfortH
  return out
end

---------------------------------------------------------------------------
-- In the game
---------------------------------------------------------------------------
local original = {}      -- key -> the default place before the workspace changed it
local active = false

local function ahRect(W, H)
  local f = rawget(_G, "AuctionHouseFrame")
  if f and f.GetLeft then
    local l, b, r, t = U.Num(U.Safe(f.GetLeft, f)), U.Num(U.Safe(f.GetBottom, f)), U.Num(U.Safe(f.GetRight, f)), U.Num(U.Safe(f.GetTop, f))
    if l and b and r and t and r - l > 100 and t - b > 100 then
      local s = (U.Num(U.Safe(f.GetEffectiveScale, f)) or 1) / (U.Num(U.Safe(UIParent.GetEffectiveScale, UIParent)) or 1)
      return { l * s, b * s, r * s, t * s }, true
    end
  end
  return Wk.AssumedAH(W, H), false
end

local function widgetFrame(key)
  local w = SC.Layout and SC.Layout.widgets and SC.Layout.widgets[key]
  return w and w.frame, w
end

local function framesRect(key)
  local f = widgetFrame(key)
  if not (f and f.IsShown and f:IsShown()) then return nil end
  local l, b, r, t = U.Num(U.Safe(f.GetLeft, f)), U.Num(U.Safe(f.GetBottom, f)), U.Num(U.Safe(f.GetRight, f)), U.Num(U.Safe(f.GetTop, f))
  if l and b and r and t and r > l and t > b then return { l, b, r, t } end
  return nil
end

-- Where a widget's default place is set so that it is the arranged one (UIParent bottom-left, in the widget's own scale).
local function setDefault(key, l, t)
  local f, w = widgetFrame(key)
  if not w then return false end
  if not original[key] then original[key] = w.default end
  local s = SC.Layout:ScaleFor(key)
  w.default = { "TOPLEFT", UIParent, "BOTTOMLEFT", l / s, t / s }
  return true
end

-- Folded to its strip (the player's choice, kept in the settings, never reset by the arrangement).
function Wk.Folded() return SC.settings and SC.settings.sellFolded == true end

-- The size the Sell list is asked for: what the player chose (Layout width/height), else the defaults.
function Wk.SellSize()
  local g = SC.Layout and SC.Layout.Get and SC.Layout:Get("sellPanel") or {}
  return g.width, g.height
end

-- Arrange around the auction house now. -> the plan (nil when there is no layout system or screen size).
function Wk.Arrange()
  local L = SC.Layout
  local W, H = U.Num(U.Safe(UIParent.GetWidth, UIParent)), U.Num(U.Safe(UIParent.GetHeight, UIParent))
  if not (L and W and H and W >= 400 and H >= 300) then return nil end   -- no real screen size (an offline harness): leave the defaults
  local ah, real = ahRect(W, H)
  local sw, sh = Wk.SellSize()
  local sellSaved = L:SavedPoint("sellPanel")
  local bf = widgetFrame("bags")
  if not bf and SC.Bags and SC.Bags.Win then pcall(SC.Bags.Win, SC.Bags, "bags"); bf = widgetFrame("bags") end
  local bagsSaved = L:SavedPoint("bags")
  -- Bags' own size is what is planned with: a fit made by an earlier arrangement is released first (and made again below if still needed).
  if Wk.bagsFitted and SC.Bags and SC.Bags.FitWindow then pcall(SC.Bags.FitWindow, SC.Bags, "bags", nil, nil); Wk.bagsFitted = false end
  local bw, bh = Wk.BAGS_DEFAULT.w, Wk.BAGS_DEFAULT.h
  local bg = L:Get("bags")
  if bg.width then bw = bg.width end
  if bg.height then bh = bg.height end
  if bf and bf.GetWidth then
    local fw, fh = U.Num(U.Safe(bf.GetWidth, bf)), U.Num(U.Safe(bf.GetHeight, bf))
    if fw and fw > 100 then bw = fw end
    if fh and fh > 100 then bh = fh end
  end
  local bs = bf and L:ScaleFor("bags") or 1
  local sellScale = L:ScaleFor("sellPanel")
  local sellW = math.max(Wk.SELL.minW, sw or Wk.SELL.defW) * sellScale
  local sellH = sh and sh * sellScale or nil
  -- A window you placed: its saved rectangle, whether it is shown yet or not.
  local function savedRect(pos, w, h, scale)
    return L.RectAt(pos[1], pos[2] or pos[1], pos[3] * scale, pos[4] * scale, w * scale, h * scale, W, H)
  end
  local env = {
    W = W, H = H, ah = ah, sellW = sw and sw * sellScale or nil, sellH = sellH, sellFolded = Wk.Folded(),
    keep = { { W / 2 - 512, 0, W / 2 + 512, 130 } },
  }
  if sellSaved then env.sellRect = savedRect(sellSaved, sw or Wk.SELL.defW, Wk.Folded() and Wk.SELL.foldedH or sh or (ah[4] - ah[2]) / sellScale, sellScale) end
  if bf or bagsSaved then
    env.bags = { w = bw * bs, h = bh * bs, minW = Wk.BAGS_MIN.w * bs, minH = Wk.BAGS_MIN.h * bs }
    if bagsSaved then env.bags.rect = savedRect(bagsSaved, bw, bh, bs) end
  end
  local plan = Wk.Plan(env)
  plan.realAH = real
  plan.env = env
  if not sellSaved then
    setDefault("sellPanel", plan.sell.l, plan.sell.t)
    Wk.autoSize = { w = plan.sell.w / sellScale, h = plan.sell.h / sellScale }
  else
    Wk.autoSize = nil
  end
  if plan.bags then
    setDefault("bags", plan.bags.l, plan.bags.t)
    -- Bags is made smaller only through its own interface (not a saved size), and only when the arrangement needs it.
    local B = SC.Bags
    if plan.bags.shrunk and B and B.FitWindow then
      pcall(B.FitWindow, B, "bags", plan.bags.w / bs, plan.bags.h / bs); Wk.bagsFitted = true
    end
  end
  active = true
  Wk.plan = plan
  return plan
end

-- Put the defaults back (the auction house closed): windows without a saved place return to their own default place.
function Wk.Restore()
  if not active then return end
  active = false
  Wk.plan, Wk.autoSize = nil, nil
  local B = SC.Bags
  if B and B.FitWindow then pcall(B.FitWindow, B, "bags", nil, nil) end
  Wk.bagsFitted = false
  for key, d in pairs(original) do
    local _, w = widgetFrame(key)
    if w then w.default = d end
    original[key] = nil
    if SC.Layout and SC.Layout.Place and not SC.Layout:SavedPoint(key) then SC.Layout:Place(key) end
  end
end
function Wk.Active() return active end

-- Reset AH layout: the Sell list's saved place and size, and the Bags window's saved place, are dropped; both follow the arrangement again.
function Wk.Reset()
  local L = SC.Layout
  if not L then return false end
  local p = L:Profile()
  for _, key in ipairs({ "sellPanel", "bags" }) do
    if L.widgets[key] then
      p.points[key] = nil
      local o = SC.cdb and SC.cdb.layoutOver and SC.cdb.layoutOver[key]
      if o then o.point = nil; if next(o) == nil then SC.cdb.layoutOver[key] = nil end end
    end
  end
  if p.widgets and p.widgets.sellPanel then p.widgets.sellPanel.width, p.widgets.sellPanel.height = nil, nil end
  local o = SC.cdb and SC.cdb.layoutOver and SC.cdb.layoutOver.sellPanel
  if o then o.width, o.height = nil, nil; if next(o) == nil then SC.cdb.layoutOver.sellPanel = nil end end
  if active then Wk.Restore() end
  if M.Sell and M.Sell.Relayout then M.Sell:Relayout(true) end
  SC:Fire("SC_LAYOUT_WIDGET", "sellPanel", "reset")
  return true
end
