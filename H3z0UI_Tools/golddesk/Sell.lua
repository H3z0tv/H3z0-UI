-- Sell list: what you can put on the auction house, and a price to list it at.
--
-- A list beside the auction house of the items in your bags worth listing,
-- best first. Each shows the price Stormcall suggests: just under the lowest
-- listing at the last scan (by 1 copper, or 1% or 5%, your choice), what you
-- would net after the auction house's cut and deposit, and whether a vendor
-- would pay more. Click an item and it goes into the auction house's sell
-- box with that price already typed in; you can change the price and you
-- press Post yourself.
--
-- It never posts, buys, bids or cancels, and sends no searches of its own:
-- the prices are the ones the scanner and your own browsing recorded, with
-- their age shown. Where the game's sell box can't be filled in (the window
-- looks different on this client) the suggested price stays on the list for
-- you to type.
--
-- Switches: Features > Market (the sell list, filling the price in
-- automatically when you pick an item in the auction house yourself).
--
-- The panel is a Layout element ("sellPanel"): it opens docked beside the auction
-- house and can be moved and locked like any other window.

local SC = H3z0UI_SB
local U = SC.U
local K = SC.Kit
local UI = SC.UI
local M = SC.Market

local Sl = {}
M.Sell = Sl

---------------------------------------------------------------------------
-- The price
---------------------------------------------------------------------------
Sl.MODES = { { "copper", 1, "1 copper" }, { "percent", 1, "1%" }, { "percent", 5, "5%" } }
local function mode()
  local i = tonumber(SC.settings.sellUndercutIndex) or 1
  return Sl.MODES[i] or Sl.MODES[1], i
end
function Sl:UndercutText() return (mode())[3] end
function Sl:UndercutShort() local m = mode(); return m[1] == "copper" and (m[2] .. "c") or (m[2] .. "%") end
function Sl:CycleUndercut()
  local _, i = mode()
  SC.settings.sellUndercutIndex = i % #Sl.MODES + 1
  Sl:Refresh()
end

-- The price to list one item at: just below the lowest listing.
-- (Sl:SafePrice then applies the floors and the silver rounding; the undercut itself stays this simple rule.)
function Sl:Undercut(lowest)
  local m = mode()
  if not lowest or lowest <= 1 then return lowest end
  local cut = (m[1] == "copper") and m[2] or math.max(1, math.floor(lowest * m[2] / 100))
  return math.max(1, lowest - cut)
end

---------------------------------------------------------------------------
-- Fees, read from the game where it can say
---------------------------------------------------------------------------
-- The auction house's cut is not exposed by any API Stormcall knows (5% is the general rule, not confirmed for Forever),
-- so it stays a labelled assumption. The deposit is asked of the game (C_AuctionHouse.CalculateCommodityDeposit) while the
-- auction house is open; when that fails it falls back to 15% of the vendor price. Nothing here is posted.
-- The listing lengths: the game's own words (its global strings) when it has them. Sources disagree on Forever's hours (2/8/24 or
-- 12/24/48, research 2026-11-13), so Stormcall never prints hours of its own.
Sl.DURATIONS = setmetatable({}, { __index = function(_, d)
  local g = ({ "AUCTION_DURATION_ONE", "AUCTION_DURATION_TWO", "AUCTION_DURATION_THREE" })[d]
  local w = g and rawget(_G, g)
  if type(w) == "string" and w ~= "" then return w end
  return ({ "the short duration", "the medium duration", "the long duration" })[d]
end })
local depositCache = {}
-- The listing length: the sell form's own choice when it says, else 12 hours (assumed). -> enum, words, basis ("game" | "assumed")
function Sl:Duration()
  local host = rawget(_G, "AuctionHouseFrame")
  if host then
    for _, name in ipairs({ "CommoditiesSellFrame", "ItemSellFrame" }) do
      local f = host[name]
      if type(f) == "table" and f.IsShown and f:IsShown() and f.GetDuration then
        local ok, d = pcall(f.GetDuration, f)
        d = ok and tonumber(d) or nil
        if d and d >= 1 and d <= 3 then return d, Sl.DURATIONS[d], "game" end
      end
    end
  end
  return 1, Sl.DURATIONS[1], "assumed"
end

-- The game's deposit for ONE unit of a commodity, or nil. Only while the auction house is open.
function Sl:LiveDeposit(itemID)
  local C = rawget(_G, "C_AuctionHouse")
  local host = rawget(_G, "AuctionHouseFrame")
  if not (itemID and C and C.CalculateCommodityDeposit and host and host.IsShown and host:IsShown()) then return nil end
  -- The commodity formula only applies to commodities; an item auction's deposit needs the item itself (CalculateItemDeposit)
  if M.Eligible and M.Eligible.AuctionKind and M.Eligible:AuctionKind(itemID) == "item" then return nil end
  local d = Sl:Duration()
  local key = itemID .. ":" .. d
  local hit = depositCache[key]
  if hit and time() - hit.t < 60 then return hit.v end
  local ok, v = pcall(C.CalculateCommodityDeposit, itemID, d, 1)
  v = ok and tonumber(v) or nil
  if not (v and v >= 0) then return nil end
  depositCache[key] = { t = time(), v = v }
  Sl.depositLive = true
  return v
end

-- One sentence for the panel: which fee numbers are read and which are assumed.
function Sl:FeeNote()
  local fees = SC.Price.fees or {}
  local _, words, basis = Sl:Duration()
  local len = tostring(words):lower() .. " listing"
  local cut = math.floor((fees.cut or 0.05) * 100 + 0.5)
  if Sl.depositLive then
    return "Fees: " .. cut .. "% cut assumed, deposit from the game (" .. len .. (basis == "assumed" and ", assumed" or "") .. ")"
  end
  return string.format("Fees assumed: %d%% cut, %d%% deposit, %s", cut, math.floor((fees.depositRate or 0.15) * 100 + 0.5), len)
end

-- The short footer line: a few words on the surface, FeeNote (the full sentence) in the tooltip. The 5% cut is always an assumption.
function Sl:FeeShort()
  local fees = SC.Price.fees or {}
  local cut = math.floor((fees.cut or 0.05) * 100 + 0.5)
  if Sl.depositLive then return "Fees: " .. cut .. "% cut (assumed), deposit from the game" end
  return string.format("Fees: %d%% cut, %d%% deposit (assumed)", cut, math.floor((fees.depositRate or 0.15) * 100 + 0.5))
end

---------------------------------------------------------------------------
-- How old a price is
---------------------------------------------------------------------------
-- Thresholds in days: under 1 fresh, under 3 recent, up to STALE_DAYS (7) aging, beyond that stale. The same lines as
-- Price:Rate's, so a "stale" price here is a "stale" price everywhere.
function Sl:Freshness(days)
  if not days then return "unknown", "unknown" end
  if days < 1 then return "fresh", "fresh" end
  if days < 3 then return "recent", "recent" end
  if days <= (SC.Price.STALE_DAYS or 7) then return "aging", "aging" end
  return "stale", "stale"
end
Sl.FRESH_COLOR = { fresh = "pos", recent = "tx2", aging = "cau", stale = "cau", unknown = "tx3" }

-- "10 Nov 14:02" for a time that many days ago.
function Sl:Stamp(days)
  if not days then return nil end
  local ok, t = pcall(date, "%d %b %H:%M", time() - math.floor(days * 86400))
  return ok and t or nil
end

-- The price Stormcall will put in the price box, made safe (2026-11-13, after the Forever research):
--   * never below what a vendor pays (listing below it loses money; the decision line says "vendor it")
--   * a lone listing under half the typical price is an outlier (a 1c troll): the price follows the typical price instead
--   * item auctions (gear: anything that doesn't stack) are rounded to whole silver - Forever refuses copper on them
--     ("Internal Auction Error", 6-12 Nov reports; Blizzard's own UI rounds when C_AuctionHouse.SupportsCopperValues() is false)
-- -> price, guard ("vendor" | "outlier" | "silver" | nil: what changed it)
function Sl:SafePrice(itemID, price, typical, vendor, lowest)
  if not price then return price end
  local guard
  if lowest and typical and typical > 0 and lowest < typical * 0.5 then
    price, guard = math.max(price, Sl:Undercut(typical) or price), "outlier"
  end
  if vendor and vendor > 0 and price < vendor then price, guard = vendor, "vendor" end
  local C = rawget(_G, "C_AuctionHouse")
  local copperOK = C and C.SupportsCopperValues and U.Safe(C.SupportsCopperValues)
  local kind = M.Eligible and M.Eligible.AuctionKind and M.Eligible:AuctionKind(itemID)
  if price >= 100 and (kind == "item" or copperOK == false) and price % 100 ~= 0 then
    local down = price - price % 100
    -- rounding down must not cross the vendor floor: then round up instead
    price = (vendor and vendor > 0 and down < vendor) and (down + 100) or down
    guard = guard or "silver"
  end
  return price, guard
end

-- -> { price, guard, lowest, typical, net, vendor, edge, deposit, depositBasis, age, listed, conf, tag, fresh } for one item, or nil + why.
-- tag: "list" | "vendor" (a vendor pays more) | "typical" (no lowest known) | "none"
-- edge: what the auction nets per item minus what a vendor pays.
function Sl:Suggest(itemID)
  local P = SC.Price
  local r = P:Auction(itemID)
  local vendor, vinfo = P:Vendor(itemID)
  vendor = vendor or 0
  local vendorKnown = vinfo ~= nil          -- the game has told us this item's vendor price (0 = a vendor won't buy it)
  if not (r and r.value and r.value > 0) then return nil, "no price yet" end
  -- The lowest: the newest look when it is newer than the last full scan (a browse you just did beats this morning's scan)
  local lowest = (r.min and r.min > 0) and r.min or nil
  if r.minNow and r.minNow > 0 and r.minNowDays and r.minNowDays < (r.ageDays or math.huge) then lowest = r.minNow end
  local price, guard = Sl:SafePrice(itemID, lowest and Sl:Undercut(lowest) or r.value, r.value, vendor, lowest)
  local live = Sl:LiveDeposit(itemID)
  -- The deposit: the game's own figure, else a share of the vendor price (an assumption), else not known at all (never a made-up 0).
  local deposit, depositBasis
  if live then deposit, depositBasis = live, "game"
  elseif vendorKnown and vendor > 0 then deposit, depositBasis = math.floor(vendor * (P.fees and P.fees.depositRate or 0.15)), "assumed"
  else deposit, depositBasis = 0, "unknown" end
  local net = math.floor(price * (1 - (P.fees and P.fees.cut or 0.05))) - deposit
  local out = { price = price, guard = guard, lowest = lowest, typical = r.value, net = net, vendor = vendor, vendorKnown = vendorKnown, edge = net - vendor, deposit = deposit,
    depositBasis = depositBasis, age = r.ageDays, listed = r.quantity, conf = r.conf, source = r.source, partial = r.partial }
  out.fresh = Sl:Freshness(r.ageDays)
  if vendor > 0 and net < vendor then out.tag = "vendor"
  elseif not lowest then out.tag = "typical"
  else out.tag = "list" end
  return out
end

-- The one-line decision for a priced item, vendor against auction, with the reason. Every auction figure is an estimate (the cut and the
-- deposit are not confirmed for Forever and a listing is not a sale); a vendor's price is the game's own. -> { kind, text, tone }
-- kind: "vendor" | "list" | "close" (a vendor pays about the same) | "check" (price too old or thin to say) | "novendor" | "none"
function Sl:Decision(e)
  local s = e and e.s
  local M2 = U.Money
  if not s then
    local info = U.ItemInfo(e and (e.link or e.itemID))
    if info and (info.sellPrice or 0) > 0 then return { kind = "vendor", text = "No auction price yet: a vendor pays " .. M2(info.sellPrice, true) .. " each (certain)", tone = "tx2" } end
    return { kind = "none", text = "No price yet: look it up in the auction house or scan", tone = "tx3" }
  end
  local old = s.conf == "stale" or s.fresh == "stale"
  local thin = s.conf == "low" or s.conf == "unknown"
  local tail = ""
  if old then tail = " · price " .. (Sl.AgeWords and Sl.AgeWords(s.age) or "old") .. ": check first"
  elseif thin then tail = " · low confidence" end
  local about = "about "
  if s.vendor > 0 then
    local margin = math.max(100, math.floor(s.vendor * 0.10))
    if s.net < s.vendor then
      return { kind = old and "check" or "vendor", tone = "cau", text = "Vendor it: pays " .. M2(s.vendor, true) .. " (certain); a listing nets " .. about .. M2(math.max(0, s.net), true) .. tail }
    elseif s.net - s.vendor < margin then
      return { kind = "close", tone = "tx2", text = "Close call: auction nets " .. about .. M2(s.net, true) .. " vs vendor " .. M2(s.vendor, true) .. "; the vendor is certain" .. tail }
    end
    return { kind = old and "check" or "list", tone = "pos", text = "List it: nets " .. about .. M2(s.net, true) .. ", " .. M2(s.net - s.vendor, true) .. " over a vendor" .. tail }
  end
  if s.vendorKnown then
    return { kind = old and "check" or "novendor", tone = "pos", text = "No vendor will buy it: list it, nets " .. about .. M2(s.net, true) .. tail }
  end
  return { kind = "check", tone = "cau", text = "Vendor price not loaded yet: auction nets " .. about .. M2(s.net, true) .. tail }
end

---------------------------------------------------------------------------
-- What there is to list
---------------------------------------------------------------------------
-- Everything in the bags that can be listed (or may be), each with Stormcall's recommendation beside it:
-- see Eligible.lua. filterID: "all" | "sell" | "alt" | "keep". -> entries, counts, blocked items, blocked stacks
function Sl:View(filterID) return M.Eligible:View(filterID) end

-- The original "worth listing" list, kept for callers that want only the items Stormcall does not protect:
-- listable, not kept for you, not junk. { itemID, link, name, icon, count, stacks, bag, slot, quality, s } best first
function Sl:Items()
  local all = M.Eligible:View("all")
  local out = {}
  for _, e in ipairs(all) do
    local protected = e.rec and e.rec.protected
    if not protected and (e.quality or 1) ~= 0 then table.insert(out, e) end
  end
  -- Ones worth listing first, then the rest, then the ones with no price.
  local function rank(e)
    if not e.s then return 3 end
    if e.s.tag == "vendor" then return 2 end
    return 1
  end
  table.sort(out, function(a, b)
    local ra, rb = rank(a), rank(b)
    if ra ~= rb then return ra < rb end
    if (a.total or 0) ~= (b.total or 0) then return (a.total or 0) > (b.total or 0) end
    return (a.name or "") < (b.name or "")
  end)
  return out
end

---------------------------------------------------------------------------
-- Putting an item in the sell box, and the price in the price box
---------------------------------------------------------------------------
local function ahFrame() return _G.AuctionHouseFrame end

-- A warning when the price about to be listed is below what a vendor pays (the game's own price): you would lose money listing it.
function Sl:BelowVendorNote(s)
  if s and (s.vendor or 0) > 0 and s.price and s.price < s.vendor then
    return "Heads up: " .. U.MoneyIcons(s.price, true) .. " is below the vendor price of " .. U.MoneyIcons(s.vendor, true) .. " each. A vendor pays more."
  end
  -- The safe price never goes under the vendor's: when the auction's lowest is under it, say so (the price was raised to it).
  if s and s.guard == "vendor" and (s.vendor or 0) > 0 then
    return "Heads up: the lowest listing is below the vendor price, so the price is set to the vendor's " .. U.MoneyIcons(s.vendor, true) .. " each. A vendor pays the same, for certain."
  end
  return nil
end

-- Type a price into whichever sell form is showing. -> true when it was set.
function Sl:FillPrice(copper)
  local host = ahFrame()
  if not (host and copper and copper > 0) then return false end
  for _, name in ipairs({ "CommoditiesSellFrame", "ItemSellFrame" }) do
    local f = host[name]
    if type(f) == "table" and f.IsShown and f:IsShown() and type(f.PriceInput) == "table" and f.PriceInput.SetAmount then
      local ok = pcall(f.PriceInput.SetAmount, f.PriceInput, copper)
      if ok then return true end
    end
  end
  return false
end

-- Put the item in the sell box (the game's own call), then the price.
function Sl:Pick(e)
  if InCombatLockdown and InCombatLockdown() then return false, "not in combat" end
  local host = ahFrame()
  if not (host and host.SetPostItem and ItemLocation and ItemLocation.CreateFromBagAndSlot) then
    return false, "The sell box can't be filled in on this auction house window: list it yourself at " .. (e.s and U.MoneyIcons(e.s.price, true) or "your price") .. "."
  end
  local loc = ItemLocation:CreateFromBagAndSlot(e.bag, e.slot)
  Sl.picking = GetTime and GetTime() or 0   -- the SetPostItem hook's AutoFill stands aside: Pick fills the price itself
  local ok = pcall(host.SetPostItem, host, loc)
  if not ok then return false, "The game wouldn't take that item." end
  -- Remembered for the confirmation card ("In the sell box"): only what was put there, never posted.
  Sl.picked = { itemID = e.itemID, name = e.name, icon = e.icon, quality = e.quality, price = e.s and e.s.price, net = e.s and e.s.net, t = time() }
  if Sl.PaintNext then Sl:PaintNext() end
  C_Timer.After(0.25, function()
    Sl.picking = nil   -- Pick's own fill has happened: the next pick (yours) is filled by the hook again
    if Sl.box.itemID ~= e.itemID then Sl:NewBoxItem(e.itemID) end
    -- The listings the game shows beside the form win when they are already there; they also correct this when they arrive.
    if Sl:ApplyLive() then return end
    if not e.s then return end
    if Sl:BoxIsOurs() and Sl:FillPrice(e.s.price) then
      Sl.lastFilled = e.s.price; Sl.box.known[e.s.price] = true
      SC:Print(string.format("%s: price set to %s from the last scan; it follows the live listings as they load. Check it, then press Post.", tostring(e.name), U.MoneyIcons(e.s.price, true)))
    else
      SC:Print(string.format("%s: suggested price %s (type it in the price box).", tostring(e.name), U.MoneyIcons(e.s.price, true)))
    end
    local warn = Sl:BelowVendorNote(e.s)
    if warn then SC:Print(warn) end
  end)
  return true
end

-- Is the auction house on a sell page right now?
function Sl:OnSellPage()
  local host = ahFrame()
  if not host then return false end
  for _, name in ipairs({ "CommoditiesSellFrame", "ItemSellFrame" }) do
    local f = host[name]
    if type(f) == "table" and f.IsShown and f:IsShown() then return true end
  end
  return false
end

-- Put an item's name in the Buy page's search box (Shift-click in the sell list),
-- going to the Buy page first if you are somewhere else. You press Enter or
-- Search yourself; Stormcall never starts the search.
function Sl:Search(e)
  local host = ahFrame()
  local name = e and e.name
  if not name or name == "" then return false, "No name to search for." end
  if not host then return false, "Open the auction house's Buy page and type " .. name .. " in the search box." end
  local mode = rawget(_G, "AuctionHouseFrameDisplayMode")
  if mode and mode.Buy and host.SetDisplayMode and Sl:OnSellPage() then pcall(host.SetDisplayMode, host, mode.Buy) end
  local bar = host.SearchBar
  local box = type(bar) == "table" and bar.SearchBox
  if not (type(box) == "table" and box.SetText) then return false, "The search box wasn't found: type " .. name .. " in it yourself." end
  pcall(box.SetText, box, name)
  if box.SetFocus then pcall(box.SetFocus, box) end
  if box.HighlightText then pcall(box.HighlightText, box, 0, 0) end
  return true
end

-- A click on a row (or the card's button): Shift-click searches it on the Buy page, Ctrl-click or a click on the Sell page puts it in the sell
-- box with the price filled in; a plain click elsewhere searches. Nothing is posted: you set the quantity and press Post.
function Sl:Activate(e, how)
  if not e then return end
  local shift = IsShiftKeyDown and IsShiftKeyDown()
  local ctrl = IsControlKeyDown and IsControlKeyDown()
  local ok, msg
  if how ~= "pick" and (shift or (not ctrl and not Sl:OnSellPage() and _G.AuctionHouseFrame and _G.AuctionHouseFrame:IsShown())) then
    ok, msg = Sl:Search(e)
  else
    ok, msg = Sl:Pick(e)
    if ok and (e.cat == "keep" or e.cat == "alt") then
      SC:Print(string.format("%s: H3z0 UI suggests \"%s\". It's in the sell box only because you chose it; you press Post.", tostring(e.name), tostring(e.label)))
    end
  end
  if not ok and msg then SC:Print(msg) end
end

-- The price box's current amount (0 when empty or unreadable).
function Sl:CurrentPrice()
  local host = ahFrame()
  if not host then return 0 end
  for _, name in ipairs({ "CommoditiesSellFrame", "ItemSellFrame" }) do
    local f = host[name]
    if type(f) == "table" and f.IsShown and f:IsShown() and type(f.PriceInput) == "table" and f.PriceInput.GetAmount then
      local ok, v = pcall(f.PriceInput.GetAmount, f.PriceInput)
      return ok and tonumber(v) or 0
    end
  end
  return 0
end

---------------------------------------------------------------------------
-- The live undercut (live report 2026-11-15: "even after a scan, it still is not correctly undercutting the lowest price by 1 copper")
---------------------------------------------------------------------------
-- When an item is in the sell box the game itself searches for it and shows every listing beside the form. That list is the truth:
-- Stormcall reads it (C_AuctionHouse.GetCommoditySearchResultInfo / GetItemSearchResultInfo), takes the cheapest listing that is
-- not yours, and puts that minus the undercut in the price box - after the game has put its own price there, every time the list
-- updates. A stored scan price is only the first guess while the list loads.
-- The box is ours to fill while it holds a price Stormcall or the game put there; once you type your own price it is left alone
-- until you put another item in the box.
-- Floors kept: never under what a vendor pays (listing there loses money; chat says so), whole silver on item auctions where the
-- game refuses copper. The stored price's "lone 1c troll" guard does NOT apply here: you can see the listing being undercut.
Sl.box = { itemID = nil, known = {}, mine = false }

-- The sell form showing now. -> frame, "commodity" | "item"
local function sellForm()
  local host = ahFrame()
  if not host then return nil end
  for _, pair in ipairs({ { "CommoditiesSellFrame", "commodity" }, { "ItemSellFrame", "item" } }) do
    local f = host[pair[1]]
    if type(f) == "table" and f.IsShown and f:IsShown() then return f, pair[2] end
  end
  return nil
end

-- The item in the sell box: the form's own item when it says, else the one last put there. -> itemID or nil
function Sl:BoxItem()
  local f = sellForm()
  if f and type(f.GetItem) == "function" then
    local ok, loc = pcall(f.GetItem, f)
    if ok and type(loc) == "table" and C_Item and C_Item.GetItemID then
      local okID, id = pcall(C_Item.GetItemID, loc)
      if okID and tonumber(id) then return tonumber(id) end
    end
  end
  return Sl.box.itemID
end

-- A new item went into the box: forget what was known about the last one.
function Sl:NewBoxItem(itemID)
  Sl.box = { itemID = itemID, known = {}, mine = false, t = GetTime and GetTime() or 0 }
  local now = Sl:CurrentPrice()
  if now > 0 then Sl.box.known[now] = true end   -- the game's starting price
end

-- The cheapest listing someone else has up, from the list the game shows beside the sell form.
-- -> lowest (copper per item; nil when every listing is yours), quantity at that price, rows read, the first rows' prices;
--    nothing at all when the list has not arrived
function Sl:LiveLowest(itemID)
  local C = rawget(_G, "C_AuctionHouse")
  if not (C and itemID) then return nil end
  local lowest, qty, rows, firstPrices = nil, 0, 0, {}
  if C.GetNumCommoditySearchResults and C.GetCommoditySearchResultInfo then
    local n = U.Num(U.Safe(C.GetNumCommoditySearchResults, itemID)) or 0
    for i = 1, math.min(n, 100) do
      local r = U.Safe(C.GetCommoditySearchResultInfo, itemID, i)
      local unit = type(r) == "table" and U.Num(r.unitPrice)
      if unit and unit > 0 then
        rows = rows + 1
        local q = U.Num(r.quantity) or 0
        if i <= 5 then firstPrices[unit] = true end
        local mine = U.Num(r.numOwnerItems) or 0
        if q > mine then
          if not lowest or unit < lowest then lowest, qty = unit, q - mine elseif unit == lowest then qty = qty + q - mine end
        end
      end
    end
    if rows > 0 then return lowest, qty, rows, firstPrices end
  end
  -- an item auction (gear and the like): the item's own search
  if C.GetNumItemSearchResults and C.GetItemSearchResultInfo and C.MakeItemKey then
    local key = U.Safe(C.MakeItemKey, itemID)
    local n = key and (U.Num(U.Safe(C.GetNumItemSearchResults, key)) or 0) or 0
    for i = 1, math.min(n, 100) do
      local r = U.Safe(C.GetItemSearchResultInfo, key, i)
      local b = type(r) == "table" and U.Num(r.buyoutAmount)
      if b and b > 0 then
        rows = rows + 1
        local q = math.max(1, U.Num(r.quantity) or 1)
        -- (live report 2026-11-20: a row of 19 Linen Reagent Bags at 9s 99c read as 52c, and 2s was listed) an item row's
        -- buyout is the price of each item there, as the auction house shows it; dividing it by the row's count undersold
        local unit = b
        if i <= 5 then firstPrices[unit] = true end
        if not r.containsOwnerItem then
          if not lowest or unit < lowest then lowest, qty = unit, q elseif unit == lowest then qty = qty + q end
        end
      end
    end
    if rows > 0 then return lowest, qty, rows, firstPrices end
  end
  return nil
end

-- The price for the live lowest: the undercut, then the floors. -> price, guard
function Sl:LivePrice(itemID, lowest)
  local vendor = SC.Price and SC.Price:Vendor(itemID) or 0
  return Sl:SafePrice(itemID, Sl:Undercut(lowest), nil, vendor, nil)
end

-- Is the price box still ours (or the game's) to fill? You typing a price takes it over.
function Sl:BoxIsOurs(firstPrices)
  local now = Sl:CurrentPrice()
  -- the box holds Stormcall's own last fill (or nothing): ours again
  if now == 0 or now == Sl.lastFilled then Sl.box.mine = false; return true end
  if Sl.box.mine then return false end
  if Sl.box.known[now] or (firstPrices and firstPrices[now]) then return true end
  Sl.box.mine = true   -- a price nobody but you put there
  return false
end

-- Read the list beside the form and set the price. quiet: no chat line. -> price set, or nil
function Sl:ApplyLive(quiet)
  if SC.settings.sellAutoFill == false then return nil end
  if InCombatLockdown and InCombatLockdown() then return nil end
  if not sellForm() then return nil end
  local id = Sl:BoxItem()
  if not id then return nil end
  if id ~= Sl.box.itemID then Sl:NewBoxItem(id) end
  local lowest, qty, rows, firstPrices = Sl:LiveLowest(id)
  if not rows then return nil end
  Sl.box.lowest, Sl.box.rows, Sl.box.liveRead = lowest, rows, true
  if not lowest then
    -- every listing is yours: nothing to undercut, the price is left as it is
    if not quiet and not Sl.box.toldOwn then
      Sl.box.toldOwn = true
      SC:Print("Every listing of this item is yours: there is no one to undercut, so the price was left as it is.")
    end
    return nil
  end
  if not Sl:BoxIsOurs(firstPrices) then return nil end
  local price, guard = Sl:LivePrice(id, lowest)
  if not price or price <= 0 then return nil end
  if Sl:CurrentPrice() ~= price and not Sl:FillPrice(price) then return nil end
  Sl.lastFilled = price
  Sl.box.known[price] = true
  if not quiet and Sl.box.told ~= price then
    Sl.box.told = price
    local name = (U.ItemInfo(id) or {}).name or "Item"
    local how
    if guard == "vendor" then how = "the vendor's price: the lowest listing, " .. U.MoneyIcons(lowest, true) .. ", is below what a vendor pays"
    elseif guard == "silver" then how = Sl:UndercutText() .. " under the lowest listing " .. U.MoneyIcons(lowest, true) .. ", in whole silver (item auctions take no copper)"
    else how = Sl:UndercutText() .. " under the lowest listing " .. U.MoneyIcons(lowest, true) end
    SC:Print(string.format("%s: price set to %s each, %s. Check it, then press Post.", tostring(name), U.MoneyIcons(price, true), how))
  end
  return price
end

-- The list beside the form arrives (or grows) after the item goes in, and the game then puts its own price in the box: read it
-- just after the game has.
local liveTimer
local function liveSoon()
  if liveTimer then return end
  liveTimer = true
  C_Timer.After(0.1, function() liveTimer = nil; Sl:ApplyLive() end)
end
SC:On("COMMODITY_SEARCH_RESULTS_UPDATED", function() if sellForm() then liveSoon() end end)
SC:On("ITEM_SEARCH_RESULTS_UPDATED", function() if sellForm() then liveSoon() end end)

-- You picked an item in the auction house yourself: fill the price in too. The live list wins as soon as it is there; until then
-- the stored suggestion (unless the sell list's own Pick is doing it, or you have typed a price of your own).
function Sl:AutoFill(loc)
  if SC.settings.sellAutoFill == false or not (loc and C_Item and C_Item.GetItemID) then return end
  if Sl.picking and GetTime and GetTime() - Sl.picking < 1 then return end
  local id = U.Safe(C_Item.GetItemID, loc)
  if not id then return end
  if id ~= Sl.box.itemID then Sl:NewBoxItem(id) end
  if Sl:ApplyLive() then return end
  local s = Sl:Suggest(id)
  if s and Sl:BoxIsOurs() then
    if Sl:FillPrice(s.price) then Sl.lastFilled = s.price; Sl.box.known[s.price] = true end
    local warn = Sl:BelowVendorNote(s)
    if warn then SC:Print(warn) end
  end
  Sl:EnsureLive(id)
end

-- (owner 2026-11-20: "always 1c under whatever is listed, no matter how people are looking or scanning") The price always comes
-- from the auction house's current listings. When the list for the item in the sell box has not arrived shortly after it went
-- in (the game's own request was dropped by its limit, or never sent), Stormcall asks for that item's list itself, waiting
-- for the game's request limit to clear, a few times at most. The answer goes through ApplyLive like the game's own.
Sl.LIVE_WAIT, Sl.LIVE_TRIES = 1.5, 3
function Sl:AskLive(id)
  local C = rawget(_G, "C_AuctionHouse")
  if not (C and C.MakeItemKey and id) then return "no search api" end
  if C.IsThrottledMessageSystemReady then
    local ready = U.Safe(C.IsThrottledMessageSystemReady)
    if U.IsSecret(ready) or ready == false then Sl.box.wantLive = id; return "the game is busy" end
  end
  local key = U.Safe(C.MakeItemKey, id)
  if type(key) ~= "table" then return "no item key" end
  local E = rawget(_G, "Enum")
  local sorts = { { sortOrder = (E and E.AuctionHouseSortOrder and E.AuctionHouseSortOrder.Price) or 0, reverseSort = false } }
  Sl.box.asked = (Sl.box.asked or 0) + 1
  Sl.box.wantLive = nil
  -- the game's own sell-box search (what its sell form sends when an item goes in), read only; nothing else is ever sent from here
  if not C.SendSellSearchQuery then return "no search api" end
  U.Safe(C.SendSellSearchQuery, key, sorts, true)
  Sl.askedAt = GetTime and GetTime() or 0
  return "asked"
end
local function liveCheck(id)
  if Sl.box.itemID ~= id or Sl.box.liveRead or (Sl.box.asked or 0) >= Sl.LIVE_TRIES then return end
  if SC.settings.sellAutoFill == false or not sellForm() or Sl:BoxItem() ~= id then return end
  if InCombatLockdown and InCombatLockdown() then return end
  if Sl:ApplyLive(true) or Sl.box.liveRead then return end
  Sl:AskLive(id)
  C_Timer.After(Sl.LIVE_WAIT * 2, function() liveCheck(id) end)
end
function Sl:EnsureLive(id)
  if not (id and C_Timer and C_Timer.After) then return end
  C_Timer.After(Sl.LIVE_WAIT, function() liveCheck(id) end)
end
-- The game's limit cleared, or it dropped a request: a sell box still waiting for its list asks again.
SC:On("AUCTION_HOUSE_THROTTLED_SYSTEM_READY", function()
  local id = Sl.box and Sl.box.wantLive
  if id and Sl.box.itemID == id and not Sl.box.liveRead then C_Timer.After(0.2, function() liveCheck(id) end) end
end)
SC:On("AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED", function()
  local id = Sl.box and Sl.box.itemID
  if id and not Sl.box.liveRead and sellForm() then Sl.box.wantLive = id; C_Timer.After(2, function() liveCheck(id) end) end
end)

---------------------------------------------------------------------------
-- The panel
---------------------------------------------------------------------------
-- Every item you can list, with what Stormcall suggests beside it. Four filters: all eligible, to sell, for alts, keep / review.
-- Listing is your call: the filters change what is shown, never what is done.
--
-- A row says two different things, kept apart: the AUCTION HOUSE mark (Listable / Check first: can the game list it at all)
-- and the recommendation chip (Auction / Vendor / Use for profession / Keep / Send to an alt: what Stormcall suggests).
-- Money sits in one right-aligned column: price, then what it nets, so figures line up from row to row.
local panel, list, mlist, toggle
-- Money on the panel's figures (V11): the Kit formatter through the Market page's helper (white numerals, coin-coloured letters).
local function fig(c) return (M.MoneyFigure and M.MoneyFigure(c)) or U.Money(c, true) end
Sl.MIN_W, Sl.MAX_W, Sl.MIN_H = 300, 560, 280     -- the panel's size limits (UI units)
Sl.filter = "all"
Sl.view = "sell"                        -- "sell" (the list) | "margins" (materials against a vendor)
local PW, LISTW = 380, 348
local TEXT_X, TEXT_W = 54, 286          -- the text column of a row
local MONEY_W = 100                     -- the money column (right edge fixed)
local LEFT_W = TEXT_W - MONEY_W - 6     -- name and quantity beside it
local AH_W = 74                         -- the auction-house mark
local HEAD_H = 114                      -- the header, down to the filters
local compact = false                   -- single-line rows, abbreviated badges (small screens, narrow panels)
local FILTER_H = 24                     -- the filter buttons (compact: one line)
local LIST_BOTTOM = 76                  -- the footer (compact: shorter)
local NEXT_H = 58                       -- the "next to list" card above the footer (compact: shorter)
local QTY_W, CHIP_W = 34, 64            -- compact rows: the quantity badge and the category badge

-- Every width follows the panel's width; the compact flag follows the screen and the width (or the player's own choice).
local NAME_W = 200
local function dims(width)
  PW = width
  LISTW = PW - 32
  if compact then
    MONEY_W = 78
    TEXT_X = 40
    TEXT_W = PW - 6 - 26 - TEXT_X - 8
    LEFT_W = TEXT_W - MONEY_W - QTY_W - 6 - ((PW >= 360) and CHIP_W or 0)
    NAME_W = LEFT_W
    FILTER_H, LIST_BOTTOM, HEAD_H, NEXT_H = 24, 56, 96, 50
  else
    MONEY_W = 104
    TEXT_X = 56
    TEXT_W = PW - 94
    LEFT_W = TEXT_W - MONEY_W - 6
    NAME_W = TEXT_W - 58            -- the name shares line 1 with the verdict chip only (the price sits under the chip)
    FILTER_H, LIST_BOTTOM, HEAD_H, NEXT_H = 24, 52, 100, 52
  end
end

-- Abbreviated category badges for the compact row.
local SHORT = { sell = "Sell", alt = "Alt", keep = "Keep", review = "Check" }

local function ageWords(days)
  if not days then return nil end
  if days < 1 / 24 then return "just now" end
  if days < 1 then return math.floor(days * 24) .. "h ago" end
  return math.floor(days) .. "d ago"
end
Sl.AgeWords = ageWords

-- "47 total · 3 stacks: 20 + 20 + 7", with every stack size shown (up to six): the tooltip's.
local function stackFull(e)
  if e.count <= 1 then return "1 item" end
  if e.stacks <= 1 then return e.count .. " in one stack" end
  local sizes = {}
  for i = 1, math.min(6, #e.stackList) do sizes[i] = tostring(e.stackList[i]) end
  return e.count .. " total · " .. e.stacks .. " stacks: " .. table.concat(sizes, " + ") .. (#e.stackList > 6 and " + ..." or "")
end
Sl.StackFull = stackFull

-- The row's own, short enough for its column: "47 in 3 stacks · 20+20+7" (the first three sizes; the tooltip has them all).
local function stackText(e)
  if e.count <= 1 then return "1 item" end
  if e.stacks <= 1 then return e.count .. " in one stack" end
  local sizes = {}
  for i = 1, math.min(3, #e.stackList) do sizes[i] = tostring(e.stackList[i]) end
  return e.count .. " in " .. e.stacks .. " stacks · " .. table.concat(sizes, "+") .. (#e.stackList > 3 and "+..." or "")
end
Sl.StackText = stackText

-- The line under a row: where the price came from. "lowest 80c · vendor 79c · high · just now"
local function priceLine(e, narrow)
  local s = e.s
  if not s then return K.col(K.c.tx3, e.priceWhy or "no price yet") end
  local parts = {}
  table.insert(parts, K.col(K.c.tx3, s.lowest and "lowest " or "typical ") .. U.Money(s.lowest or s.typical, true))
  if (s.vendor or 0) > 0 and not narrow then table.insert(parts, K.col(K.c.tx3, "vendor ") .. U.Money(s.vendor, true)) end
  local conf = SC.Price.confidence[s.conf or "unknown"] or SC.Price.confidence.unknown
  local age = ageWords(s.age)
  if s.conf == "stale" then
    table.insert(parts, K.col(K.c.cau, "STALE" .. (age and (" " .. age) or "")))
  else
    table.insert(parts, K.col(s.fresh == "aging" and K.c.cau or K.c.tx3, conf[1]:lower() .. (age and (" · " .. age) or "")))
  end
  return table.concat(parts, K.col(K.c.tx3, "  ·  "))
end
Sl.PriceLine = priceLine

-- The caution under a row, in amber, when something about listing it is uncertain.
local function noteText(e)
  local bits = {}
  if e.elig and e.elig.state == "maybe" then table.insert(bits, "May not be listable: " .. (e.elig.short or "not confirmed")) end
  if e.mixed then table.insert(bits, "Its stacks are advised differently") end
  if (e.heldBack or 0) > 0 then table.insert(bits, e.heldBack .. (e.heldBack == 1 and " bound stack" or " bound stacks") .. " left out") end
  if #bits == 0 then return nil end
  return table.concat(bits, ". ")
end
Sl.NoteText = noteText


-- The net column: "nets 62c ea", green when it beats a vendor, amber when a vendor pays more.
local function netText(e)
  local s = e.s
  if not s then return "" end
  local tone = (s.vendor or 0) > 0 and (s.net >= s.vendor and K.c.pos or K.c.cau) or K.c.tx2
  return K.col(K.c.tx3, "nets ~") .. K.col(tone, U.Money(math.max(0, s.net), true)) .. K.col(K.c.tx3, " ea")
end
Sl.NetText = netText

local function tooltipFor(r, e)
  local lines = {}
  local function L(text, c, wrap) lines[#lines + 1] = { text, nil, c[1], c[2], c[3], wrap = wrap } end
  local vw, vc = M.Eligible:Verdict(e)
  lines[#lines + 1] = " "
  L("H3z0 UI suggests: " .. (e.labelFull or e.label or "Review"), vc)
  if e.reason and e.reason ~= "" then L(e.reason, K.c.tx2) end
  if e.decision and e.s then L("Vendor or auction: " .. e.decision.text, K.p.tide) end
  if e.mixed then L("Its stacks got different advice; this is the one most of them got.", K.c.cau) end
  local el = e.elig or {}
  if el.state == "maybe" then L("May not be listable. " .. (el.why or ""), K.c.cau) else L("Can be listed. " .. (el.why or ""), K.c.pos) end
  if e.kind == "commodity" then L("Sold as a commodity: any quantity, one price per item.", K.c.tx3)
  elseif e.kind == "item" then L("Sold as an item auction: one item per listing, one buyout.", K.c.tx3) end
  lines[#lines + 1] = " "
  L("You have " .. stackFull(e) .. (e.heldBack and e.heldBack > 0 and (" (" .. e.heldBack .. " bound stack left out)") or ""), K.c.tx2)
  if e.s then
    local s = e.s
    L("List at " .. U.MoneyIcons(s.price, true) .. " each" .. (s.lowest and (" (lowest " .. U.MoneyIcons(s.lowest, true) .. ", undercut " .. Sl:UndercutText() .. ")") or " (no lowest listing known: the typical price)"), K.p.tide)
    if s.lowest then L("Lowest listing " .. U.MoneyIcons(s.lowest, true) .. (s.listed and (" · " .. s.listed .. " listed") or "") .. (ageWords(s.age) and (" · " .. ageWords(s.age)) or ""), K.c.tx2) end
    L("You'd net about " .. U.MoneyIcons(math.max(0, s.net), true) .. " each if it sells, after the cut" .. (s.depositBasis ~= "unknown" and " and the deposit" or " (deposit not known)") .. ". " ..
      (s.vendor > 0 and ("A vendor pays " .. U.MoneyIcons(s.vendor, true) .. " (exact).") or (s.vendorKnown and "A vendor won't buy it." or "Its vendor price is not loaded yet.")), K.c.tx2)
    if (s.vendor or 0) > 0 then
      if s.edge >= 0 then L("Estimate: the auction house beats a vendor by about " .. U.MoneyIcons(s.edge, true) .. " each.", K.c.pos)
      else L("Estimate: a vendor beats the auction house by about " .. U.MoneyIcons(-s.edge, true) .. " each.", K.c.cau) end
    end
    local stamp = Sl:Stamp(s.age)
    local cf = SC.Price.confidence[s.conf or "unknown"]
    L("Price: " .. (s.source or "scan") .. ", " .. tostring(s.fresh) .. (stamp and (", read " .. stamp) or "") .. (cf and (", " .. cf[1]:lower() .. " confidence") or "") .. ".", K.c.tx2)
    L(Sl:FeeNote() .. ".", K.c.tx3)
    if s.conf == "stale" then L("This price is stale. Check the auction house before you list.", K.c.cau) end
  else
    L(e.priceWhy or "No price yet. Open the item in the auction house search, or scan.", K.c.cau)
  end
  L("Click: put " .. (e.biggest and e.biggest > 1 and ("your fullest stack (" .. e.biggest .. ")") or "it") .. " in the sell box with the price filled in; you set the quantity and press Post. Shift-click: search it on the Buy page.", K.c.tx3)
  SC.Tip.Show(r, { kind = "item", link = e.link, title = e.name or "?", lines = lines, sides = { "left", "right" }, suppressVerdict = true })
end

-- A UI.List row as an SL.Row (V11): the list's own rounded hover plate is retired; SL.Row draws the hairline, the frost lift and the gold mark.
local function slRow(row)
  if row.hl then row.hl:Hide(); row.hl.Show = function() end; row.hl.SetShown = function() end end
  if row.mark then row.mark:Hide() end
  SC.Stormlight.Row(nil, { button = row })
  row.selColor = K.p.gold
  return row
end

-- The verdict as a quiet signal (V11 Stormlight, ART_DIRECTION sections 3 and 5): a chamfer-S chip with a faint wash and a rim in the verdict's
-- colour, the word in tracked capitals in that colour (List / Vendor / Alt / Keep / Check). Gold stays for the one action; the verdict informs.
-- Local (the shared K.Tag is a tinted pill meant for secondary labels); same tokens, slices and alpha rules. API unchanged: f:Set(text, colour).
local function verdictChip(parent, height)
  local f = CreateFrame("Frame", nil, parent)
  local small = height and height < 20
  f:SetHeight(height or 22)
  f.bg = K.Slice(f, "V9_Plate", 4, "BACKGROUND"); f.bg:SetAllPoints()
  f.rim = K.Slice(f, "V9_PlateRim", 4, "BORDER", K.p.frost); f.rim:SetAllPoints()
  local SLc = SC.Stormlight
  f.text = (SLc and SLc.Label) and SLc.Label(f, "", "secondary", 11.5) or K.Text(f, "semi", 11.5, "tx2", "CENTER")
  f.text:SetJustifyH("CENTER"); f.text:ClearAllPoints(); f.text:SetPoint("CENTER", 0.5, 0)
  function f:Set(text, c)
    if not text or text == "" then self:Hide() return self end
    c = K.Color(c, K.c.tx2)
    self.text:SetText(string.upper(text))
    local ink = K.Mix(c, K.p.frost, 0.22)
    self.text:SetTextColor(ink[1], ink[2], ink[3])
    self.bg:SetVertexColor(c[1], c[2], c[3], 1); self.bg:SetAlpha(0.12)
    self.rim:SetVertexColor(c[1], c[2], c[3], 1); self.rim:SetAlpha(0.50)
    local tw = (tonumber(self.text:GetStringWidth()) or 30) * 1.07
    self:SetWidth(small and math.floor(tw + 16 + 0.5) or math.max(compact and CHIP_W or 56, math.floor(tw + 22 + 0.5)))
    self:Show()
    return self
  end
  return f
end

M.VerdictChip = verdictChip   -- the Market page's rows use the small one (16 units)

-- Position everything in a row and set the row's height. -> true when the height changed.
local function relayout(row)
  local e = row.item
  if not e or row.busy then return false end
  local hasReason = ((e.cat == "sell" and e.decision and e.s) and e.decision.text or e.reason or "") ~= ""
  if compact then
    -- One line: tile, name, category badge, quantity, price. The reason, source and caution are in the tooltip.
    row.tile:Resize(26); row.tile:ClearAllPoints(); row.tile:SetPoint("TOPLEFT", row, "TOPLEFT", 8, -7)
    row.nameL:SetPoint("TOPLEFT", row, "TOPLEFT", TEXT_X, -9)
    row.price:ClearAllPoints(); row.price:SetPoint("TOPRIGHT", row, "TOPRIGHT", -8, -10)
    row.stack:ClearAllPoints(); row.stack:SetPoint("TOPRIGHT", row, "TOPRIGHT", -(8 + MONEY_W + 4), -11)
    row.chip:ClearAllPoints(); row.chip:SetPoint("TOPRIGHT", row, "TOPRIGHT", -(8 + MONEY_W + 4 + QTY_W + 4), -9)
    row.chip:SetHeight(20); row.chip:SetShown(PW >= 360)
    row.net:Hide(); row.ahDot:Hide(); row.ahText:Hide(); row.reasonL:SetShown(false); row.detail:Hide(); row.noteL:SetShown(false)
    local changed = row.rowH ~= 40
    row.rowH = 40
    row:SetHeight(40)
    row.bar:ClearAllPoints(); row.bar:SetPoint("TOPLEFT", row, "TOPLEFT", 0, -9); row.bar:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 0, 9)
    return changed
  end
  -- Roomy row (tall enough to breathe): line 1 the name; right, the verdict chip with the price of the action under it; line 2 the
  -- quantity; line 3 what the other route nets. More lines only when something needs saying (a close call, a stale price, an
  -- alt or keep reason, a caution).
  row.tile:Resize(36); row.tile:ClearAllPoints(); row.tile:SetPoint("TOPLEFT", row, "TOPLEFT", 14, -11)
  row.net:Show(); row.chip:Show(); row.ahDot:Hide(); row.ahText:Hide()
  row.reasonL:SetShown(hasReason and row.showReason == true)
  row.noteL:SetShown(row.noteL.hasText == true)
  row.detail:SetShown(row.showDetail == true)
  row.nameL:SetPoint("TOPLEFT", row, "TOPLEFT", TEXT_X, -8)
  row.chip:SetHeight(22)
  row.chip:ClearAllPoints(); row.chip:SetPoint("TOPRIGHT", row, "TOPRIGHT", -10, -8)
  row.price:ClearAllPoints(); row.price:SetPoint("TOPRIGHT", row, "TOPRIGHT", -10, -35)
  row.stack:ClearAllPoints(); row.stack:SetPoint("TOPLEFT", row, "TOPLEFT", TEXT_X, -26)
  row.stack:SetWidth(math.max(30, LEFT_W))
  row.net:ClearAllPoints(); row.net:SetPoint("TOPLEFT", row, "TOPLEFT", TEXT_X, -43)
  row.net:SetJustifyH("LEFT"); row.net:SetWidth(math.max(30, LEFT_W))
  local y = 62
  if hasReason and row.showReason then row.reasonL:SetPoint("TOPLEFT", row, "TOPLEFT", TEXT_X, -y); y = y + 15 end
  if row.showDetail then row.detail:ClearAllPoints(); row.detail:SetPoint("TOPLEFT", row, "TOPLEFT", TEXT_X, -y); y = y + 15 end
  if row.noteL.hasText then row.noteL:SetPoint("TOPLEFT", row, "TOPLEFT", TEXT_X, -y); y = y + 15 end
  local h = (y == 62) and 64 or (y + 6)
  local changed = row.rowH ~= h
  row.rowH = h
  row:SetHeight(h)
  row.bar:ClearAllPoints(); row.bar:SetPoint("TOPLEFT", row, "TOPLEFT", 0, -12); row.bar:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 0, 12)
  return changed
end

-- A small glass button (shared look): the filters, views and footer controls. SetLabel(text, minWidth) sizes it to its text.
local function smallButton(parent, label, onClick)
  local b = UI.Button(parent, label, 56, 22, onClick)
  function b:SetLabel(t, minW)
    self.text:SetText(t)
    self:SetWidth(math.max(minW or 56, (tonumber(self.text:GetStringWidth()) or 40) + (tonumber(rawget(self, "pad")) or 22)))
  end
  b:SetLabel(label)
  return b
end

local function filterButton(parent, f)
  local b = UI.Button(parent, f.label, 60, 24, function() Sl.filter = f.id; Sl:Refresh() end)
  b.title = b.text
  b.filterID = f.id
  b:HookScript("OnEnter", function(self)
    local lines = { { (self.count or 0) .. ((self.count or 0) == 1 and " item" or " items"), nil, K.c.tx2[1], K.c.tx2[2], K.c.tx2[3] } }
    if self.filterID == "alt" and (self.count or 0) == 0 then lines[2] = { M.Eligible:AltStatus().text, nil, K.c.tx3[1], K.c.tx3[2], K.c.tx3[3] } end
    SC.Tip.Show(self, { title = self.label or "", lines = lines, sides = { "bottom", "top" } })
  end)
  return b
end

function Sl:PaintFilters()
  if not (panel and panel.filters) then return end
  for _, b in ipairs(panel.filters) do b:SetSelected(Sl.filter == b.filterID) end
end

local EMPTY = {
  all = "Nothing in your bags can be listed. Bound, quest and conjured items are left out.",
  sell = "Nothing is recommended for sale right now. The other items you can list are under All eligible.",
  alt = "Nothing is recommended for your alts right now. The other items you can list are under All eligible.",
  keep = "Nothing here to keep or review. The other items you can list are under All eligible.",
}
Sl.EMPTY = EMPTY

-- Why "For alts" is empty, from what is known about your other characters.
function Sl:EmptyText(filter)
  if filter == "alt" then
    return "Nothing is recommended for your alts right now. " .. M.Eligible:AltStatus().text
  end
  if filter == "vendor" then return "Nothing is recommended for a vendor right now." end
  if filter == "list" then return "Nothing priced is worth listing right now. Scan, or look items up in the auction house." end
  return EMPTY[filter] or EMPTY.all
end

-- The scan strip: how old the prices are, and whether a scan can run now. -> text, tone, buttonText, buttonEnabled, buttonTip
function Sl:ScanState()
  local P, S = SC.Price, M.Scanner
  if P.adapters[1].available() then return "Prices come from Auctionator.", "tx3", "Scan now", false, "Auctionator is installed: H3z0 UI reads its prices and does not scan." end
  local store = P:Store()
  local tip = "Reads every auction on your realm and faction from the game's own list: no searches are sent. The game allows one full scan about every " ..
    math.floor((S and S.MIN_INTERVAL or 900) / 60) .. " minutes. Prices you look at in the auction house also update those items one by one."
  local text, tone
  if store and store.lastScan then
    local age = time() - store.lastScan
    local days = age / 86400
    local _, label = Sl:Freshness(days)
    local stamp = Sl:Stamp(days)
    text = "Scanned " .. U.Duration(age) .. " ago · " .. label
    tip = tip .. (stamp and ("\nLast full scan: " .. stamp .. ".") or "")
    tone = Sl.FRESH_COLOR[label] or "tx3"
  else
    text, tone = "No scan yet", "cau"
    tip = tip .. "\nNo scan yet: prices come from the items you look at in the auction house."
  end
  if S and S.job then return text, tone, "Scanning...", false, tip end
  local ok, why = true, nil
  if S and S.CanScan then ok, why = S:CanScan() end
  if ok then return text, tone, "Scan now", true, tip end
  local wait
  if store and store.lastScan and S and time() - store.lastScan < S.MIN_INTERVAL then
    wait = "Scan in " .. U.Duration(S.MIN_INTERVAL - (time() - store.lastScan))
  end
  return text, tone, wait or "Scan later", false, tip .. (why and ("\n" .. why) or "")
end

local function paintViews()
  if not (panel and panel.views) then return end
  for _, b in ipairs(panel.views) do b:SetSelected(Sl.view == b.viewID) end
end

-- One row of the Margins view: a material in your bags against a vendor.
local function marginTooltip(r, g)
  local function L(t, c) return { t, nil, c[1], c[2], c[3] } end
  local lines = { " ",
    L("Auction nets " .. U.MoneyIcons(g.net, true) .. " each after the cut and deposit; a vendor pays " .. U.MoneyIcons(g.vendor, true) .. ".", K.c.tx2),
    L("Margin " .. M.Margins.Signed(g.margin) .. " each (" .. M.Margins.Percent(g.roi) .. " on the vendor price); " .. M.Margins.Signed(g.total) .. " for your " .. g.count .. ".", K.c.tx2) }
  if g.buy then lines[#lines + 1] = L("A merchant sells it for " .. U.MoneyIcons(g.buy, true) .. ": buying there and selling here nets " .. M.Margins.Signed(g.flip) .. " each (" .. M.Margins.Percent(g.flipRoi) .. ").", K.c.tx2) end
  lines[#lines + 1] = L("Listings are not sales: a price may never be paid. Price " .. (ageWords(g.age) or "age unknown") .. ".", K.c.tx3)
  SC.Tip.Show(r, { kind = "item", link = g.entry.link, title = g.name or "?", lines = lines, sides = { "left", "right" }, suppressVerdict = true })
end

local MARGIN_EMPTY = "No priced materials in your bags yet. Margins need an auction price: scan, or look the item up in the auction house."

-- Every position inside the panel follows its width and the compact flag. Called when it is built, resized or switched.
local SHORT_FILTER = { all = "All", sell = "Sell", alt = "Alts", keep = "Keep" }
function Sl:Compact() return compact end
-- Folded when you folded them, or (until you choose) when the panel is short.
function Sl:FiltersFolded()
  if not compact then return false end
  local v = SC.settings.sellFiltersFolded
  if v ~= nil then return v == true end
  return (panel and panel:GetHeight() or 9999) < M.Workspace.SELL.foldH
end
function Sl:Folded() return M.Workspace and M.Workspace.Folded() or false end
local function layoutPanel()
  if not panel then return end
  local W = panel:GetWidth() or PW
  dims(math.max(Sl.MIN_W, W))
  local folded = Sl:FiltersFolded()
  local top = compact and -52 or -50
  panel.sub:ClearAllPoints(); panel.sub:SetPoint("TOPLEFT", 16, top); panel.sub:SetWidth(math.max(40, LISTW - 150))
  panel.views[2]:ClearAllPoints(); panel.views[2]:SetPoint("TOPRIGHT", -16, compact and top + 6 or top + 6)
  panel.views[1]:ClearAllPoints(); panel.views[1]:SetPoint("RIGHT", panel.views[2], "LEFT", -4, 0)
  local sy = compact and -72 or -72
  panel.scanLine:ClearAllPoints(); panel.scanLine:SetPoint("TOPLEFT", 16, sy); panel.scanLine:SetWidth(math.max(40, LISTW - 100))
  panel.scan:ClearAllPoints(); panel.scan:SetPoint("TOPRIGHT", -16, compact and sy + 2 or sy + 4)
  panel.rule:ClearAllPoints(); panel.rule:SetPoint("TOPLEFT", 14, -(HEAD_H - 6)); panel.rule:SetPoint("TOPRIGHT", -14, -(HEAD_H - 6))
  -- The filters: four buttons over the width (one line each when compact), or folded away.
  local gap = 6
  local n = #panel.filters
  local share = math.floor((LISTW - gap * (n - 1)) / n)
  local x = 16
  for i, b in ipairs(panel.filters) do
    local w = (i == n) and (LISTW - gap * (n - 1) - share * (n - 1)) or share
    b:ClearAllPoints(); b:SetPoint("TOPLEFT", x, -HEAD_H); b:SetSize(w, FILTER_H)
    b.title:SetWidth(w - 8); b.title:ClearAllPoints(); b.title:SetPoint("CENTER", 0, 0)
    x = x + w + gap
  end
  local filtersH = folded and 0 or (FILTER_H + 10)
  -- The summary tiles (list these / vendor these) sit between the filters and the list when there is something to summarise.
  local stripH = (Sl.stripShown and not Sl:Folded()) and 36 or 0
  local ty = HEAD_H + filtersH - (folded and 6 or 2)
  panel.vstrip:ClearAllPoints(); panel.vstrip:SetPoint("TOPLEFT", 12, -ty); panel.vstrip:SetPoint("TOPRIGHT", -12, -ty)
  panel.vstrip:SetHeight(28)
  for i, t in ipairs({ panel.tileList, panel.tileVendor }) do
    t:ClearAllPoints()
    if i == 1 then t:SetPoint("TOPLEFT", panel.vstrip, "TOPLEFT", 0, 0); t:SetPoint("BOTTOMRIGHT", panel.vstrip, "BOTTOM", -3, 0)
    else t:SetPoint("TOPLEFT", panel.vstrip, "TOP", 3, 0); t:SetPoint("BOTTOMRIGHT", panel.vstrip, "BOTTOMRIGHT", 0, 0) end
    t.label:SetWidth(LISTW < 340 and 56 or 68); t.value:SetWidth(math.max(30, math.floor(LISTW / 2) - (LISTW < 340 and 66 or 88)))
  end
  local listTop = HEAD_H + filtersH + stripH
  -- The card above the footer takes its height from the bottom of the list.
  local nextOn = Sl.nextShown and not Sl:Folded() and Sl.view == "sell" and (panel:GetHeight() or 9999) >= 420
  panel.next:ClearAllPoints()
  panel.next:SetPoint("BOTTOMLEFT", 12, LIST_BOTTOM + 2); panel.next:SetPoint("BOTTOMRIGHT", -12, LIST_BOTTOM + 2); panel.next:SetHeight(NEXT_H)
  local narrow = LISTW < 300
  panel.next.action:SetLabel(narrow and "Fill" or "Fill sell box")
  if narrow then panel.next.action:SetWidth(60) end
  local nameW = math.max(40, LISTW - 56 - (panel.next.action:GetWidth() or 100) - 24)
  panel.next.name:SetWidth(nameW); panel.next.line:SetWidth(nameW + 6); panel.next.kick:SetWidth(nameW)
  panel.next:SetShown(nextOn and true or false)
  local listBottom = LIST_BOTTOM + (nextOn and (NEXT_H + 10) or 0)
  list:ClearAllPoints(); list:SetPoint("TOPLEFT", 6, -listTop); list:SetPoint("BOTTOMRIGHT", -26, listBottom)
  mlist:ClearAllPoints(); mlist:SetPoint("TOPLEFT", 6, -(HEAD_H + (compact and 34 or 40))); mlist:SetPoint("BOTTOMRIGHT", -26, LIST_BOTTOM)
  panel.empty:ClearAllPoints(); panel.empty:SetPoint("TOP", panel, "TOP", 0, -(listTop + 18))
  panel.mhead:ClearAllPoints(); panel.mhead:SetPoint("TOPLEFT", 16, -(HEAD_H + 2)); panel.mhead:SetWidth(LISTW)
  panel.mhead2:ClearAllPoints(); panel.mhead2:SetPoint("TOPLEFT", 16, -(HEAD_H + 18)); panel.mhead2:SetWidth(LISTW)
  -- The footer: the fee line and the count of what cannot be listed (a few words each; the full sentences and the click hints are the
  -- tooltip of the footer), then one row of small controls.
  panel.footRule:ClearAllPoints(); panel.footRule:SetPoint("BOTTOMLEFT", 14, LIST_BOTTOM - 4); panel.footRule:SetPoint("BOTTOMRIGHT", -14, LIST_BOTTOM - 4)
  panel.foot:Hide()
  panel.foot1:ClearAllPoints(); panel.foot1:SetPoint("BOTTOMLEFT", 16, 50); panel.foot1:SetWidth(LISTW)
  panel.foot2:ClearAllPoints(); panel.foot2:SetPoint("BOTTOMLEFT", 16, compact and 34 or 34); panel.foot2:SetWidth(LISTW)
  panel.foot1:Hide()   -- the count of what cannot be listed is the footer tooltip's (kept as text for it)
  panel.footInfo:ClearAllPoints(); panel.footInfo:SetPoint("BOTTOMLEFT", 12, 32); panel.footInfo:SetSize(LISTW + 8, compact and 16 or 32)
  panel.tools[1]:SetLabel(compact and (folded and "Show filters" or "Filters") or "Filters", 40)
  panel.tools[1]:SetShown(compact)
  panel.tools[2]:SetLabel(LISTW < 320 and "Rows" or (compact and "Compact" or "Roomy"), 40)
  panel.tools[3]:SetLabel((compact or LISTW < 320) and "Reset" or "Reset layout", 40)
  for _, b in ipairs({ panel.undercut, panel.tools[1], panel.tools[2], panel.tools[3] }) do b.pad = LISTW < 320 and 16 or 22 end
  local order = compact and { panel.undercut, panel.tools[1], panel.tools[2], panel.tools[3] } or { panel.undercut, panel.tools[2], panel.tools[3] }
  local prev
  for _, b in ipairs(order) do
    b:ClearAllPoints()
    if prev then b:SetPoint("LEFT", prev, "RIGHT", 6, 0) else b:SetPoint("BOTTOMLEFT", 14, 8) end
    prev = b
  end
  Sl.lastLaid = { compact = compact, folded = folded, w = W, stripH = stripH }
  -- Folded to its strip: only the title, the summary and the unfold button remain.
  local fold = Sl:Folded()
  panel.fold:ClearAllPoints(); panel.fold:SetPoint("TOPRIGHT", -8, -6)
  if fold then
    panel.sub:ClearAllPoints(); panel.sub:SetPoint("TOPLEFT", 16, -50); panel.sub:SetWidth(math.max(40, LISTW))
    for _, f in ipairs({ panel.undercut, panel.views[1], panel.views[2], panel.scanLine, panel.scan, panel.rule, panel.footRule, panel.foot, panel.foot1, panel.foot2,
      panel.tools[1], panel.tools[2], panel.tools[3], panel.grip, panel.vstrip, list, mlist, panel.mhead, panel.mhead2, panel.footInfo, panel.next, panel.empty }) do f:Hide() end
    for _, b in ipairs(panel.filters) do b:Hide() end
  else
    for _, f in ipairs({ panel.undercut, panel.views[1], panel.views[2], panel.scanLine, panel.scan, panel.rule, panel.footRule, panel.tools[2], panel.tools[3], panel.grip, panel.footInfo }) do f:Show() end
  end
  panel.fold.text:SetText(fold and "+" or "-")
end

local function build(host)
  if panel then return panel end
  panel = CreateFrame("Frame", "H3z0UISBSellPanel", UIParent)
  panel:SetSize(PW, 520)
  -- V11 Stormlight (W7): an attached panel is an SL.Plate (chamfer M, ink, slate rim, inner top light) at near-full opacity beside the
  -- game's window, with the storm atmosphere only at its head (as a window head) and no module colour in its chrome: the Market glyph and
  -- the title say whose it is. Everything below is content on that ink: tracked-caps labels, hairlines, rows, one gold action.
  local SL = SC.Stormlight
  SL.Plate(panel, "M"); panel.sl:SetFillAlpha(0.96)
  panel:SetFrameStrata("DIALOG")
  panel:SetClampedToScreen(true)
  panel.light = K.Tex(panel, "V11_Storm", "BACKGROUND", K.p.stormLo, -3)
  panel.light:SetPoint("TOPLEFT", 2, -2); panel.light:SetPoint("TOPRIGHT", -2, -2); panel.light:SetHeight(88)
  if panel.light.SetBlendMode then panel.light:SetBlendMode("ADD") end
  if panel.light.SetTexCoord then panel.light:SetTexCoord(0.05, 0.75, 0, 0.45) end
  K.DesignAlpha(panel.light, 0.26)
  panel.mark = SL.Glyph(panel, "market", 22, "idle"); panel.mark:SetPoint("TOPLEFT", 16, -16)
  panel.kick = SL.Label(panel, "H3z0 UI · Auction", "tertiary", 11.5); panel.kick:SetPoint("TOPLEFT", 48, -11)
  panel.title = K.Text(panel, "semi", 17, "tx"); panel.title:SetPoint("TOPLEFT", 48, -26); panel.title:SetText("Sell list")
  panel.undercut = smallButton(panel, "Undercut", function() Sl:CycleUndercut() end)
  local ucTip = "How far under the lowest price to list. Click to change: 1 copper, 1% or 5%."
  panel.undercut.tooltip = ucTip

  -- Line 1 under the title: how many, and the two views. Line 2: the age of the prices, and the scan button.
  panel.sub = K.Text(panel, "text", 11.5, "tx2"); panel.sub:SetWordWrap(false)
  panel.views = { smallButton(panel, "Sell list", function() Sl.view = "sell"; Sl:Refresh() end), smallButton(panel, "Margins", function() Sl.view = "margins"; Sl:Refresh() end) }
  panel.views[1].viewID, panel.views[2].viewID = "sell", "margins"
  panel.views[1]:SetLabel("Sell list", 66); panel.views[2]:SetLabel("Margins", 66)
  panel.scanLine = K.Text(panel, "text", 11.5, "tx3"); panel.scanLine:SetWordWrap(false)
  panel.scan = smallButton(panel, "Scan now", function()
    if M.Scanner and M.Scanner.Start then M.Scanner:Start(false) end
    C_Timer.After(0.2, function() Sl:RefreshScan() end)
  end)
  panel.scan:HookScript("OnEnter", function(b)
    local _, _, _, _, tip = Sl:ScanState()
    SC.Tip.Show(b, { title = "Scan the auction house", lines = { { tip or "", nil, K.c.tx2[1], K.c.tx2[2], K.c.tx2[3] } }, sides = { "bottom", "left" } })
  end)
  panel.rule = SL.Hairline(panel, 0.16)
  -- The fold button (top right corner): shrinks the panel to its strip so the Bags window and the auction house have the room.
  panel.fold = smallButton(panel, "-", function() Sl:SetFolded(not Sl:Folded()) end)
  panel.fold:SetSize(18, 16); panel.fold.text:SetText("-")
  panel.fold:HookScript("OnEnter", function(b)
    SC.Tip.Show(b, { title = Sl:Folded() and "Unfold the Sell list" or "Fold the Sell list", sides = { "bottom", "left" },
      lines = { { "Folded, it is only a strip with the counts, so the Bags window and the auction house get the room. Your list and settings are kept.", nil, K.c.tx2[1], K.c.tx2[2], K.c.tx2[3] } } })
  end)
  -- The summary: two lit tiles, what to LIST (an estimate) and what to VENDOR (exact: the game's own price). Each is also a filter.
  panel.vstrip = CreateFrame("Frame", nil, panel)
  local function summaryTile(key, colour, filterID, title, tipText)
    -- (V11: a flat figure in a quiet well, not a card: the label in tracked capitals in its signal colour, the total as a figure; hover a
    -- frost lift, chosen (it is also a filter) a 2-unit gold foot)
    local t = CreateFrame("Button", nil, panel.vstrip)
    t.key, t.filterID, t.colour = key, filterID, colour
    t.well = K.Slice(t, "V9_Plate", 4, "BACKGROUND", K.p.abyss, -1); t.well:SetAllPoints(); t.well:SetAlpha(0.55)
    t.lift = K.Tex(t, nil, "BACKGROUND", K.p.frost); t.lift:SetAllPoints(); t.lift:SetAlpha(0)
    t.foot = K.Tex(t, nil, "ARTWORK", K.p.gold); t.foot:SetHeight(2); t.foot:SetPoint("BOTTOMLEFT", 4, 0); t.foot:SetPoint("BOTTOMRIGHT", -4, 0); t.foot:Hide()
    t.label = K.Text(t, "semi", 11.5, K.Mix(colour, K.p.frost, 0.25), "LEFT"); t.label:SetPoint("LEFT", 10, 0); t.label:SetWordWrap(false)
    t.value = K.Text(t, "semi", 13, "tx", "RIGHT"); t.value:SetPoint("RIGHT", -9, 0); t.value:SetWordWrap(false)
    function t:SetHover(on) self.foot:SetShown(on and true or false) end
    t:SetScript("OnClick", function() Sl.filter = (Sl.filter == filterID) and "all" or filterID; Sl:Refresh() end)
    t:SetScript("OnEnter", function(self) self.lift:SetAlpha(0.05); SC.Tip.Show(self, { title = title, lines = { { tipText, nil, K.c.tx2[1], K.c.tx2[2], K.c.tx2[3] } }, sides = { "bottom", "top" } }) end)
    t:SetScript("OnLeave", function(self) self.lift:SetAlpha(0); self:SetHover(Sl.filter == self.filterID); SC.Tip.Hide(self) end)
    return t
  end
  panel.tileList = summaryTile("list", K.p.emerald, "list", "List these",
    "Items the auction house should beat a vendor on, with the price H3z0 UI suggests. The total is what they would net after the cut and deposit if they all sell: an estimate. Click to show only these.")
  panel.tileVendor = summaryTile("vendor", K.p.gold, "vendor", "Vendor these",
    "Items where a vendor pays more than a listing would net (or where only a vendor will buy). The vendor total is the game's own price. Click to show only these. H3z0 UI sells nothing: you sell at the merchant.")
  panel.vstripL, panel.vstripR = panel.tileVendor.value, panel.tileList.value
  panel.vstrip:Hide()

  -- The card above the footer: the item to list next with the ONE primary action (put it in the sell box), or, once it is there, the
  -- confirmation. Stormcall never posts: the card says so and the auction house's own Post button stays the last step.
  -- (V11: the panel's ONE focal object, SL.Focus: the raised ink plate, the stormlight rim and now-edge; the gold Fill is the one action)
  local nx = CreateFrame("Frame", nil, panel)
  SL.Focus(nx, { atmosphere = 0.22 })
  panel.next = nx
  nx.socket = SL.Slot(CreateFrame("Frame", nil, nx), 34); nx.socket:SetPoint("LEFT", 12, -1)
  nx.kick = SL.Label(nx, "", SL.c.storm, 11.5); nx.kick:SetPoint("TOPLEFT", 56, -8)
  nx.name = K.Text(nx, "semi", 13, "tx", "LEFT"); nx.name:SetPoint("TOPLEFT", 56, -22); nx.name:SetWordWrap(false)
  nx.line = K.Text(nx, "text", 11.5, "tx2", "LEFT"); nx.line:SetPoint("TOPLEFT", 56, -39); nx.line:SetWordWrap(false)
  nx.action = K.Action(nx, "Fill sell box", function() if Sl.nextEntry then Sl:Activate(Sl.nextEntry, "pick") end end)
  nx.action:SetPoint("RIGHT", -10, 0)
  nx.action:HookScript("OnEnter", function(b)
    SC.Tip.Show(b, { title = "Put it in the sell box", sides = { "top", "left" }, lines = { { "Puts the item in the auction house's sell box with this price filled in. You set the quantity and press Post yourself.", nil, K.c.tx2[1], K.c.tx2[2], K.c.tx2[3] } } })
  end)
  nx.action:HookScript("OnLeave", function(b) SC.Tip.Hide(b) end)
  nx:Hide()

  -- Empty state: one icon, one line, one hint (the list's own plain text is cleared while this shows).
  panel.empty = CreateFrame("Frame", nil, panel)
  panel.empty.icon = SL.Glyph(panel.empty, "market", 30, "idle"); panel.empty.icon:SetPoint("TOP", 0, 0)
  panel.empty.title = K.Text(panel.empty, "semi", 15, "tx", "CENTER"); panel.empty.title:SetPoint("TOP", panel.empty.icon, "BOTTOM", 0, -12)
  panel.empty.hint = K.Lines(panel.empty, "text", 12, "tx3", 260, 3, 2); panel.empty.hint:SetPoint("TOP", panel.empty.title, "BOTTOM", 0, -8)
  for _, fs in ipairs(panel.empty.hint.fs) do fs:SetJustifyH("CENTER") end
  panel.empty:SetSize(280, 150)
  panel.empty:Hide()

  -- Filters: what is shown, never what is done.
  panel.filters = {}
  for i, f in ipairs(M.Eligible.FILTERS) do
    local b = filterButton(panel, f)
    b.label = f.label
    panel.filters[i] = b
  end

  list = UI.List(panel, 68, function(row)
    -- (V11: an SL.Row on a hairline with a frost lift; the verdict is a 2-unit signal mark at the row's left and the quiet chip; no wash)
    slRow(row)
    row.tile = SL.Slot(CreateFrame("Frame", nil, row), 36); row.tile:SetPoint("TOPLEFT", 12, -10)
    row.bar = K.Tex(row, nil, "ARTWORK", K.c.brass); row.bar:SetWidth(2)
    row.nameL = K.Lines(row, "semi", 13, "tx", LEFT_W, 1, 1)
    row.price = K.Text(row, "semi", 14, "tx", "RIGHT"); row.price:SetWordWrap(false); row.price:SetWidth(MONEY_W)
    row.stack = K.Text(row, "text", 11.5, "tx2"); row.stack:SetWordWrap(false); row.stack:SetWidth(LEFT_W)
    row.net = K.Text(row, "text", 11.5, "tx2", "RIGHT"); row.net:SetWordWrap(false); row.net:SetWidth(MONEY_W)
    row.ahDot = K.Tex(row, "Pill", "ARTWORK", K.c.pos); row.ahDot:SetSize(6, 6)
    row.ahText = K.Text(row, "semi", 11.5, "pos"); row.ahText:SetWordWrap(false); row.ahText:SetWidth(AH_W - 14)
    row.chip = verdictChip(row)
    function row.chip:SetStyle(label, colour) self:Set(label, colour) end
    row.reasonL = K.Lines(row, "text", 11.5, "tx2", TEXT_W, 1, 1)
    row.detail = K.Text(row, "text", 11.5, "tx3"); row.detail:SetWidth(TEXT_W); row.detail:SetWordWrap(false)
    row.noteL = K.Lines(row, "text", 11.5, K.c.cau, TEXT_W, 1, 1)
    -- Re-laid out whenever the lines are re-broken (the font can load after the row is built).
    local function again()
      if row.busy or not row.item then return end
      if relayout(row) and list then
        row.busy = true
        list:Refresh()
        row.busy = false
      end
    end
    row.nameL.afterBreak, row.reasonL.afterBreak, row.noteL.afterBreak = again, again, again
    row:RegisterForClicks("LeftButtonUp")
    row:SetScript("OnClick", function(r) Sl:Activate(r.item) end)
    row.OnEnterRow = function(r) tooltipFor(r, r.item) end
  end, function(row, e)
    row.busy = true
    row.tile:SetIcon(e.icon); row.tile:SetQuality(e.quality)
    local vWord, bc = M.Eligible:Verdict(e)
    row.bar:SetVertexColor(bc[1], bc[2], bc[3], 0.85)
    -- The two marks.
    local ahText, ahTone = M.Eligible:AHMark(e)
    local ac = K.c[ahTone] or K.c.pos
    row.ahDot:SetVertexColor(ac[1], ac[2], ac[3], 1)
    row.ahText:SetText(ahText); row.ahText:SetTextColor(ac[1], ac[2], ac[3])
    -- One word at a glance (the full label and the destination are in the reason line and the tooltip): List | Vendor | Alt | Keep | Check.
    row.chip:SetStyle(vWord, bc)
    row.nameL:SetWidth(NAME_W); row.reasonL:SetWidth(TEXT_W); row.noteL:SetWidth(TEXT_W); row.detail:SetWidth(TEXT_W)
    row.stack:SetJustifyH(compact and "RIGHT" or "LEFT")
    if compact then row.stack:SetWidth(QTY_W) end
    row.price:SetWidth(MONEY_W); row.net:SetWidth(MONEY_W)
    row.nameL:SetText(tostring(e.name))
    local q = (K.qText and K.qText[e.quality or 1]) or K.c.tx
    for _, fs in ipairs(row.nameL.fs) do fs:SetTextColor(q[1], q[2], q[3]) end
    row.price:SetTextColor(K.c.tx[1], K.c.tx[2], K.c.tx[3])
    row.stack:SetText(compact and (e.count > 1 and ("x" .. e.count) or "") or (TEXT_W - MONEY_W < 150 and (e.count > 1 and ("x" .. e.count) or "1 item") or (stackText(e):gsub(" · .*$", ""))))
    -- The price is the one of the action: a vendor's own price (certain) for a Vendor row, else the suggested listing price.
    if e.vendorIt then
      row.price:SetText(fig(e.vendorEach) .. (compact and "" or K.col(K.c.tx3, " ea"))); row.price:SetAlpha(1)
    elseif e.s then
      row.price:SetText(fig(e.s.price) .. (compact and "" or K.col(K.c.tx3, " ea")))
      row.price:SetAlpha(e.s.conf == "stale" and 0.7 or 1)
    else
      row.price:SetText(K.col(K.c.tx3, "no price")); row.price:SetAlpha(1)
    end
    row.net:SetText(e.vendorIt and not compact and (e.s and (K.col(K.c.tx3, "auction ~") .. U.Money(math.max(0, e.s.net), true)) or K.col(K.c.tx3, "no auction price")) or netText(e))
    -- The third line only when it adds something: a close call or unsure price, an alt/keep/review reason, or a stale/aging price.
    local kind = e.decision and e.decision.kind
    row.showReason = e.cat ~= "sell" or kind == "close" or kind == "check" or kind == "none" or kind == "novendor"
    -- A stale price already says so, in amber, on the detail line: the long sentence would only repeat it.
    if e.cat == "sell" and kind == "check" and e.s and (e.s.conf == "stale" or e.s.fresh == "stale") then row.showReason = false end
    local s2 = e.s
    row.showDetail = s2 ~= nil and (s2.conf == "stale" or s2.fresh == "aging" or s2.fresh == "stale" or s2.conf == "low" or s2.conf == "unknown") or false
    -- One line for vendor against auction (from this row's own prices) on items to sell; the advisor's reason for the rest (alts, keep).
    row.reasonL:SetText((e.cat == "sell" and e.decision and e.s) and e.decision.text or e.reason or "")
    row.detail:SetText(priceLine(e, TEXT_W < 260))
    local note = noteText(e)
    row.noteL.hasText = note ~= nil
    row.noteL:SetText(note or "")
    row.busy = false
    relayout(row)
  end)
  list:SetEmpty(EMPTY.all)

  -- The Margins view: materials against a vendor, one fixed-height row each.
  mlist = UI.List(panel, 62, function(row)
    slRow(row)
    row.tile = SL.Slot(CreateFrame("Frame", nil, row), 36); row.tile:SetPoint("TOPLEFT", 12, -10)
    row.nameL = K.Lines(row, "semi", 13, "tx", LEFT_W, 1, 1)
    row.nameL:SetPoint("TOPLEFT", row, "TOPLEFT", TEXT_X, -8)
    row.margin = K.Text(row, "semi", 12.5, "tx", "RIGHT"); row.margin:SetWordWrap(false); row.margin:SetWidth(MONEY_W)
    row.margin:SetPoint("TOPRIGHT", row, "TOPRIGHT", -8, -9)
    row.how = K.Text(row, "text", 11.5, "tx3"); row.how:SetWordWrap(false); row.how:SetWidth(LEFT_W)
    row.how:SetPoint("TOPLEFT", row, "TOPLEFT", TEXT_X, -27)
    row.roi = K.Text(row, "text", 11.5, "tx2", "RIGHT"); row.roi:SetWordWrap(false); row.roi:SetWidth(MONEY_W)
    row.roi:SetPoint("TOPRIGHT", row, "TOPRIGHT", -8, -27)
    row.flipT = K.Text(row, "text", 11.5, "tx3"); row.flipT:SetWordWrap(false); row.flipT:SetWidth(TEXT_W)
    row.flipT:SetPoint("TOPLEFT", row, "TOPLEFT", TEXT_X, -44)
    row:RegisterForClicks("LeftButtonUp")
    row:SetScript("OnClick", function(r)
      local e = r.item and r.item.entry
      if not e then return end
      local shift = IsShiftKeyDown and IsShiftKeyDown()
      local ok, msg
      if shift or (not Sl:OnSellPage() and _G.AuctionHouseFrame and _G.AuctionHouseFrame:IsShown()) then ok, msg = Sl:Search(e) else ok, msg = Sl:Pick(e) end
      if not ok and msg then SC:Print(msg) end
    end)
    row.OnEnterRow = function(r) marginTooltip(r, r.item) end
  end, function(row, g)
    row.tile:SetIcon(g.entry.icon); row.tile:SetQuality(g.entry.quality)
    -- (live report 2026-11-14) the text starts after this row's 36-unit picture in every mode: compact's TEXT_X (40) is for the sell list's
    -- smaller 26-unit picture and put the first letters under the icon here
    local tx = math.max(TEXT_X, 12 + 36 + 8)
    local lw, tw = LEFT_W - (tx - TEXT_X), TEXT_W - (tx - TEXT_X)
    row.nameL:SetPoint("TOPLEFT", row, "TOPLEFT", tx, -8)   -- (K.Lines: SetPoint clears first)
    row.how:ClearAllPoints(); row.how:SetPoint("TOPLEFT", row, "TOPLEFT", tx, -27); row.how:SetWidth(lw)
    row.flipT:ClearAllPoints(); row.flipT:SetPoint("TOPLEFT", row, "TOPLEFT", tx, -44); row.flipT:SetWidth(tw)
    row.nameL:SetWidth(lw)
    row.nameL:SetText(tostring(g.name))
    local q = (K.qText and K.qText[g.entry.quality or 1]) or K.c.tx
    for _, fs in ipairs(row.nameL.fs) do fs:SetTextColor(q[1], q[2], q[3]) end
    local tone = g.margin > 0 and K.c.pos or K.c.cau
    row.margin:SetText(K.col(tone, M.Margins.Signed(g.margin)) .. K.col(K.c.tx3, " ea"))
    row.how:SetWidth(math.max(60, tw - 62)); row.roi:SetWidth(56); row.flipT:SetWidth(tw)
    local function fit(fs, variants)
      for _, v in ipairs(variants) do
        fs:SetText(v)
        if (tonumber(fs:GetStringWidth()) or 0) * 1.07 <= (fs:GetWidth() or 0) then return end
      end
    end
    fit(row.how, { K.col(K.c.tx3, "auction nets ") .. U.Money(g.net, true) .. K.col(K.c.tx3, " · vendor ") .. U.Money(g.vendor, true),
      K.col(K.c.tx3, "nets ") .. U.Money(g.net, true) .. K.col(K.c.tx3, " · vendor ") .. U.Money(g.vendor, true),
      K.col(K.c.tx3, "nets ") .. U.Money(g.net, true) })
    row.roi:SetText(K.col(tone, M.Margins.Percent(g.roi)))
    local age = ageWords(g.age)
    local tail = (g.conf == "stale" and (" · STALE" .. (age and (" " .. age) or "")) or (age and (" · " .. age) or ""))
    local flip = g.flip and ("  ·  buy at vendor: " .. M.Margins.Percent(g.flipRoi)) or ""
    fit(row.flipT, { K.col(K.c.tx3, g.count .. " in bags · " .. M.Margins.Signed(g.total) .. " in all" .. tail .. flip),
      K.col(K.c.tx3, g.count .. " in bags · " .. M.Margins.Signed(g.total) .. tail),
      K.col(K.c.tx3, g.count .. " · " .. M.Margins.Signed(g.total) .. tail) })
  end)
  mlist:SetEmpty(MARGIN_EMPTY)
  mlist:Hide()
  panel.mhead = K.Text(panel, "text", 11.5, "tx2"); panel.mhead:SetWordWrap(false)
  panel.mhead2 = K.Text(panel, "text", 11.5, "tx3"); panel.mhead2:SetWordWrap(false)

  panel.footRule = SL.Hairline(panel, 0.14)
  panel.foot2 = K.Text(panel, "text", 11.5, "tx3"); panel.foot2:SetWordWrap(false)
  panel.foot1 = K.Text(panel, "text", 11.5, "tx3"); panel.foot1:SetWordWrap(false)
  panel.foot = K.Text(panel, "text", 11.5, "tx3"); panel.foot:SetWordWrap(false)
  panel.foot:SetText("Shift-click: search. Ctrl-click: fill the sell box. You press Post.")
  panel.footInfo = CreateFrame("Button", nil, panel)
  panel.footInfo:SetScript("OnEnter", function(b)
    local function L(t, c) return { t, nil, c[1], c[2], c[3] } end
    SC.Tip.Show(b, { title = "Fees and listing", sides = { "top", "right" }, lines = {
      L(Sl:FeeNote() .. ".", K.c.tx2),
      L("The auction house's cut is not exposed by the game: 5% is assumed, not confirmed for Forever.", K.c.tx3),
      L((panel.foot1:GetText() or "") .. " (bound, quest or conjured items are left out).", K.c.tx3),
      L(panel.foot:GetText() or "", K.c.tx3) } })
  end)
  panel.footInfo:SetScript("OnLeave", function(b) SC.Tip.Hide(b) end)

  -- Three small controls: fold the filters (compact), the row style, and Reset layout.
  local function tip(b, text)
    b.tooltip = text
  end
  panel.tools = {
    smallButton(panel, "Filters", function() SC.settings.sellFiltersFolded = not Sl:FiltersFolded(); Sl:Relayout() end),
    smallButton(panel, "Roomy rows", function() SC.settings.sellCompact = not compact; Sl:Relayout() end),
    smallButton(panel, "Reset layout", function() if M.Workspace then M.Workspace.Reset() end end),
  }
  tip(panel.tools[1], "Show or hide the four filters to give the list more rows.")
  tip(panel.tools[2], "Compact rows: one line each (name, quantity, price) with the details in the tooltip. Roomy rows show the source, net and advice. Small screens start compact.")
  tip(panel.tools[3], "Put the Sell list and the Bags window back where H3z0 UI arranges them around the auction house (their saved places and the Sell list's size are cleared).")
  panel.tools[3]:SetLabel("Reset layout", 50)

  -- Resizable within limits; the size is kept (Layout width/height, per profile).
  panel:SetResizable(true)
  if panel.SetResizeBounds then panel:SetResizeBounds(Sl.MIN_W, Sl.MIN_H, Sl.MAX_W, 1400) end
  panel.grip = K.Grip(panel, function(w, h) Sl:Resized(w, h) end, Sl.MIN_W, Sl.MIN_H)
  panel.grip:SetFrameLevel((panel:GetFrameLevel() or 1) + 20)
  panel:SetScript("OnSizeChanged", function() if not panel.sizing then Sl:Relayout() end end)

  -- The scan strip counts time: once a second, only while shown.
  local acc = 0
  panel:SetScript("OnUpdate", function(_, dt)
    acc = acc + (dt or 0)
    if acc < 1 then return end
    acc = 0
    Sl:RefreshScan()
  end)

  -- A Layout element: movable, lockable, scalable like the rest. Its default is docked beside the auction house.
  if SC.Layout and SC.Layout.Register then
    SC.Layout:Register(panel, "sellPanel", { "TOPLEFT", host or UIParent, "TOPRIGHT", 8, 0 }, { group = "tools", contextual = false, title = "Auction: sell list" })
  end
  layoutPanel()
  panel:Hide()
  return panel
end

-- The age line and the scan button.
function Sl:RefreshScan()
  if not (panel and panel:IsShown()) then return end
  local text, tone, btn, enabled = Sl:ScanState()
  local c = K.c[tone] or K.c.tx3
  panel.scanLine:SetText(text); panel.scanLine:SetTextColor(c[1], c[2], c[3])
  panel.scan:SetLabel(btn)
  panel.scan:SetEnabled(enabled)
  panel.scan:SetAlpha(enabled and 1 or 0.55)
end

-- The card above the footer: next to list (with the primary action), or "In the sell box" after a pick.
function Sl:PaintNext()
  local nx = panel and panel.next
  if not nx then return end
  local p = Sl.picked
  if p and time() - (p.t or 0) > 120 then Sl.picked = nil; p = nil end
  if p then
    nx.kick:SetText("IN THE SELL BOX"); nx.kick:SetTextColor(K.c.pos[1], K.c.pos[2], K.c.pos[3])
    nx.socket:SetIcon(p.icon); nx.socket:SetQuality(p.quality)
    local qc = K.qText[p.quality or 1] or K.qText[1]
    nx.name:SetText(tostring(p.name)); nx.name:SetTextColor(qc[1], qc[2], qc[3])
    nx.line:SetText(p.price and (fig(p.price) .. K.col(K.c.tx3, " each") .. (p.net and (K.col(K.c.tx3, " · nets ~") .. fig(math.max(0, p.net))) or "") .. K.col(K.c.cau, "  · press Post")) or K.col(K.c.cau, "Type the price, then press Post"))
    nx.action:Hide()
  elseif Sl.nextEntry then
    local e = Sl.nextEntry
    nx.kick:SetText("NEXT TO LIST"); nx.kick:SetTextColor(K.p.tide[1], K.p.tide[2], K.p.tide[3])
    nx.socket:SetIcon(e.icon); nx.socket:SetQuality(e.quality)
    local qc = K.qText[e.quality or 1] or K.qText[1]
    nx.name:SetText(tostring(e.name) .. ((e.count > 1 and LISTW >= 300) and (K.col(K.c.tx3, "  x" .. e.count)) or "")); nx.name:SetTextColor(qc[1], qc[2], qc[3])
    nx.line:SetText(fig(e.s.price) .. K.col(K.c.tx3, (LISTW or 380) < 300 and " · ~" or " each · nets ~") .. fig(math.max(0, e.s.net)))
    nx.action:Show()
    local inCombat = InCombatLockdown and InCombatLockdown()
    nx.action:SetEnabled(not inCombat)
  end
  -- Widths: the text runs to the card's edge when there is no button beside it.
  local w = math.max(40, LISTW - 56 - 8 - (nx.action:IsShown() and ((tonumber(nx.action:GetWidth()) or 100) + 8) or 0))
  nx.name:SetWidth(w); nx.line:SetWidth(w + 4); nx.kick:SetWidth(w)
end

function Sl:Refresh()
  if not (panel and panel:IsShown()) then return end
  local items, counts, blocked = Sl:View(Sl.filter)
  list:SetItems(items)
  panel.undercut:SetLabel((compact or LISTW < 320) and ("Undercut " .. (Sl.UndercutShort and Sl:UndercutShort() or Sl:UndercutText())) or ("Undercut " .. Sl:UndercutText()), 40)
  for _, b in ipairs(panel.filters) do
    local n = counts[b.filterID] or 0
    b.count = n
    b.title:SetText((SHORT_FILTER[b.filterID] or b.label) .. " " .. n)
  end
  Sl:PaintFilters()
  paintViews()
  local margins = Sl.view == "margins"
  panel.title:SetText(margins and "Margins" or "Sell list")
  list:SetShown(not margins and not Sl:Folded())
  mlist:SetShown(margins and not Sl:Folded())
  local showF = not margins and not Sl:FiltersFolded() and not Sl:Folded()
  for _, b in ipairs(panel.filters) do b:SetShown(showF) end
  panel.mhead:SetShown(margins and not Sl:Folded()); panel.mhead2:SetShown(margins and not Sl:Folded())
  if margins then
    mlist:SetEmpty(MARGIN_EMPTY)
    mlist:SetItems(M.Margins:List())
    panel.mhead:SetText(M.Margins:SessionText() or "Materials in your bags: auction net against a vendor.")
    panel.mhead2:SetText("Margin: auction net minus vendor price.")
  end
  panel.sub:SetText(counts.all .. (counts.all == 1 and " item" or " items") .. " you can list")
  -- The summary: list these (an estimate) and vendor these (exact).
  local vtxt = counts.vendor > 0 and ("Vendor " .. counts.vendor .. " · " .. U.Money(counts.vendorValue, true)) or nil
  local ltxt = counts.list > 0 and ("List " .. counts.list .. " · about " .. U.Money(counts.listNet, true) .. (counts.listUnpriced > 0 and (" +" .. counts.listUnpriced .. " unpriced") or "")) or nil
  local show = (vtxt or ltxt) and not margins and not Sl:Folded() and (panel:GetHeight() or 9999) >= 360
  if show then
    local tl, tv = panel.tileList, panel.tileVendor
    tl.label:SetText("LIST " .. counts.list); tv.label:SetText("VENDOR " .. counts.vendor)
    local nar = LISTW < 300
    tl.value:SetText(counts.list > 0 and ("~" .. fig(counts.listNet) .. K.col(K.c.tx3, counts.listUnpriced > 0 and (" +" .. counts.listUnpriced .. "?") or (nar and "" or " net"))) or K.col(K.c.tx3, nar and "none" or "none priced"))
    tv.value:SetText(counts.vendor > 0 and (fig(counts.vendorValue) .. K.col(K.c.tx3, nar and "" or " exact")) or K.col(K.c.tx3, nar and "none" or "none to vendor"))
    -- the tracked label takes its measured width; the figure has the rest of the tile
    for _, t in ipairs({ tl, tv }) do
      local lw = math.ceil((tonumber(t.label:GetStringWidth()) or 60) * 1.07) + 2
      local tw = (tonumber(t:GetWidth()) or 0) > 20 and t:GetWidth() or math.floor(LISTW / 2)
      t.label:SetWidth(lw); t.value:SetWidth(math.max(30, tw - lw - 22))
    end
    tl:SetEnabled(counts.list > 0); tv:SetEnabled(counts.vendor > 0)
    tl:SetAlpha(counts.list > 0 and 1 or 0.55); tv:SetAlpha(counts.vendor > 0 and 1 or 0.55)
    tl:SetHover(Sl.filter == "list"); tv:SetHover(Sl.filter == "vendor")
  end
  if Sl:Folded() then
    panel.sub:SetText(counts.all .. " items" .. (vtxt and (" · " .. vtxt) or "") .. (ltxt and (" · " .. ltxt) or ""))
  end
  panel.vstrip:SetShown(show and true or false)
  if (show and true or false) ~= (Sl.stripShown and true or false) then Sl.stripShown = show and true or false; layoutPanel() end
  -- The card: the first item worth listing in what is shown (priced, to auction), else nothing; or the confirmation of a pick.
  Sl.nextEntry = nil
  for _, e in ipairs(items) do
    if e.cat == "sell" and e.s and not e.vendorIt then Sl.nextEntry = e; break end
  end
  if Sl.picked then
    local found
    for _, e in ipairs(items) do if e.itemID == Sl.picked.itemID then found = true; break end end
    if not found and Sl.filter == "all" then Sl.picked = nil end
  end
  local nextOn = (Sl.nextEntry ~= nil or Sl.picked ~= nil) and not margins and not Sl:Folded()
  if nextOn ~= (Sl.nextShown and true or false) then Sl.nextShown = nextOn; layoutPanel() end
  Sl:PaintNext()
  -- Empty: one icon and a short line.
  local isEmpty = #items == 0 and not margins and not Sl:Folded()
  list:SetEmpty(isEmpty and "" or Sl:EmptyText(Sl.filter))
  panel.empty:SetShown(isEmpty)
  if isEmpty then
    panel.empty.title:SetText(Sl.filter == "all" and "Nothing to list" or "Nothing here")
    panel.empty.hint:SetText(Sl:EmptyText(Sl.filter))
  end
  Sl:RefreshScan()
  panel.foot2:SetText(Sl:FeeShort())
  panel.foot1:SetText(blocked > 0 and (blocked .. (blocked == 1 and " other item" or " other items") .. " can't be listed") or "Everything in your bags can be listed.")
end

-- The panel's size: the player's own (Layout width/height) clamped to the limits and the screen, else the arranged one.
local function wantedSize()
  local UW = U.Num(U.Safe(UIParent.GetWidth, UIParent)) or 1920
  local UH = U.Num(U.Safe(UIParent.GetHeight, UIParent)) or 1080
  local s = SC.Layout and SC.Layout.ScaleFor and SC.Layout:ScaleFor("sellPanel") or 1
  local g = SC.Layout and SC.Layout.Get and SC.Layout:Get("sellPanel") or {}
  local auto = M.Workspace and M.Workspace.autoSize
  local w = g.width or (auto and auto.w) or 380
  local h = g.height or (auto and auto.h) or 520
  w = math.max(Sl.MIN_W, math.min(Sl.MAX_W, w, UW / s - 16))
  h = math.max(Sl.MIN_H, math.min(h, UH / s - 16))
  if M.Workspace and M.Workspace.Folded() then h = M.Workspace.SELL.foldedH end   -- folded: only the strip (the saved height is kept)
  return w, h
end

Sl.WantedSize = function() return wantedSize() end
local function applyCompact()
  local UH = U.Num(U.Safe(UIParent.GetHeight, UIParent)) or 1080
  local es = U.Num(U.Safe(UIParent.GetEffectiveScale, UIParent)) or 1
  if UH < 300 then compact = SC.settings.sellCompact == true; return end   -- no real screen size (an offline harness)
  compact = M.Workspace.Compact(UH * es, panel and panel:GetWidth() or PW, SC.settings.sellCompact, panel and panel:GetHeight() or nil)
end

-- Lay the panel out again: after a resize, a switch of row style, or when the arrangement changes.
function Sl:Relayout(arrange)
  if not panel then return end
  panel.sizing = true
  if arrange and M.Workspace then
    if _G.AuctionHouseFrame and _G.AuctionHouseFrame:IsShown() then M.Workspace.Arrange() end
    local w, h = wantedSize(); panel:SetSize(w, h)
    if SC.Layout and SC.Layout.Place then SC.Layout:Place("sellPanel"); if SC.Layout.widgets.bags then SC.Layout:Place("bags") end end
  end
  applyCompact()
  layoutPanel()
  panel.sizing = false
  if panel:IsShown() then Sl:Refresh() end
end

-- Fold or unfold the panel (the player's choice; kept in the settings). The arrangement gives the room to Bags and the auction house.
function Sl:SetFolded(v)
  SC.settings.sellFolded = v and true or nil
  Sl:Relayout(true)
end

-- The grip was released: keep the size (within the limits) for this profile.
function Sl:Resized(w, h)
  w, h = math.floor(w + 0.5), math.floor(h + 0.5)
  w = math.max(Sl.MIN_W, math.min(Sl.MAX_W, w)); h = math.max(Sl.MIN_H, h)
  if panel then panel.sizing = true; panel:SetSize(w, h); panel.sizing = false end
  if SC.Layout and SC.Layout.Set then SC.Layout:Set("sellPanel", "width", w); SC.Layout:Set("sellPanel", "height", h) end
  Sl:Relayout()
end

function Sl:Show(host)
  host = host or ahFrame()
  if not host then return end
  build(host)
  -- Arranged around the auction house (never moving it) until you place or size it; a saved place and size are kept (Layout owns them).
  local lw = SC.Layout and SC.Layout.widgets and SC.Layout.widgets.sellPanel
  local plan = M.Workspace and M.Workspace.Arrange()
  if lw and not plan then lw.default = { "TOPLEFT", host, "TOPRIGHT", 8, 0 } end
  local w, h = wantedSize()
  panel.sizing = true
  panel:SetSize(w, plan and h or math.max(360, tonumber(host:GetHeight()) or 520))
  panel.sizing = false
  if lw and SC.Layout.Place then SC.Layout:Place("sellPanel"); if plan and SC.Layout.widgets.bags then SC.Layout:Place("bags") end
  else panel:ClearAllPoints(); panel:SetPoint("TOPLEFT", host, "TOPRIGHT", 8, 0) end
  applyCompact()
  layoutPanel()
  panel:Show()
  Sl:Refresh()
end
function Sl:Hide() if panel then panel:Hide() end end
function Sl:Closed() Sl.picked = nil; Sl:Hide(); if M.Workspace then M.Workspace.Restore() end end
function Sl:Toggle() if panel and panel:IsShown() then Sl:Hide() else Sl:Show() end end
function Sl:Enabled() return SC.settings.sellPanel ~= false end

-- Edit layout shows where the panel goes even when the auction house is closed.
if SC.Layout and SC.Layout.Builder then
  SC.Layout:Builder("sellPanel", function() if not panel then build(ahFrame()) end end)
end

local hooked
local function attach()
  local host = ahFrame()
  if not host then return end
  if not toggle then
    toggle = M.DockButton(host, "Sell list", "Your items worth listing, with a price just under the lowest. You still press Post.", function() Sl:Toggle() end)
  end
  if not hooked and hooksecurefunc and host.SetPostItem then
    hooked = true
    hooksecurefunc(host, "SetPostItem", function(_, loc)
      local id = loc and C_Item and C_Item.GetItemID and U.Safe(C_Item.GetItemID, loc)
      if id then Sl:NewBoxItem(id) end
      C_Timer.After(0.25, function() Sl:AutoFill(loc) end)
    end)
  end
  toggle:SetShown(Sl:Enabled())
  if Sl:Enabled() then Sl:Show(host) end
end

SC:On("AUCTION_HOUSE_SHOW", function() C_Timer.After(0.4, attach) end)
SC:On("AUCTION_HOUSE_CLOSED", function() Sl:Closed() end)
SC:On("UI_SCALE_CHANGED", function() if panel and panel:IsShown() then Sl:Relayout(true) end end)
SC:On("DISPLAY_SIZE_CHANGED", function() if panel and panel:IsShown() then Sl:Relayout(true) end end)
SC:On("BAG_UPDATE_DELAYED", function() if panel and panel:IsShown() then Sl:Refresh() end end)
SC:Listen("SC_PRICES_UPDATED", function() Sl:Refresh() end)

function Sl:StatusLine()
  local n = 0
  for _, e in ipairs(Sl:Items()) do if e.s then n = n + 1 end end
  return string.format("sell list: %s · undercut %s · autofill %s · %d priced items in bags · SetPostItem %s", Sl:Enabled() and "on" or "off", Sl:UndercutText(),
    SC.settings.sellAutoFill == false and "off" or "on", n, (ahFrame() and ahFrame().SetPostItem) and "present" or "missing")
end

SC:RegisterSlash("sell", "auction sell list: on|off, reset (layout), undercut <1|2|3> (1 copper, 1%, 5%), autofill on|off, status", function(arg)
  local a, b = (arg or ""):lower():match("^%s*(%S*)%s*(%S*)")
  if a == "on" or a == "off" then SC.settings.sellPanel = (a == "on"); SC:Print("Sell list " .. a .. ".")
  elseif a == "reset" then M.Workspace.Reset(); SC:Print("Auction layout reset: the Sell list and Bags follow the arrangement again.")
  elseif a == "autofill" and (b == "on" or b == "off") then SC.settings.sellAutoFill = (b == "on"); SC:Print("Filling in the price automatically: " .. b)
  elseif a == "undercut" and tonumber(b) and Sl.MODES[tonumber(b)] then SC.settings.sellUndercutIndex = tonumber(b); SC:Print("Undercut: " .. Sl:UndercutText())
  else SC:Print(Sl:StatusLine()) end
end)
