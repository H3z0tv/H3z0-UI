-- Prices: where Stormcall gets an item's value, and how sure it is.
--
-- Sources, in order:
--   1. Auctionator, if installed (its documented Auctionator.API.v1).
--   2. Stormcall's own scans of the auction house (Market tab button).
--   3. Vendor prices: the game's sell price; buy prices seen at merchants.
-- Auction prices are LISTING prices (cheapest buyout per unit), not sale
-- prices: a listing may never sell. Markets are kept per realm + faction
-- + client version, so beta and live prices never mix.

local SC = H3z0UI_SB
local U = SC.U

local P = {}
SC.Price = P

P.MAX_SCANS_PER_ITEM = 14
P.MAX_ITEMS = 15000
P.STALE_DAYS = 7
-- Fees (warcraft.wiki.gg's general auction house page; not confirmed for
-- Forever): 5% of the sale, and a deposit of 15% of the vendor price for a
-- 12-hour listing, lost if it doesn't sell.
P.fees = { cut = 0.05, depositRate = 0.15, estimated = true }

local function clientVersion()
  local v = U.Safe(GetBuildInfo)
  return v and tostring(v):match("^(%d+%.%d+)") or "?"
end

function P:MarketKey()
  return (SC.player.realm or "?") .. "|" .. (SC.player.faction or "?") .. "|" .. clientVersion()
end

function P:Store()
  SC.db.market = SC.db.market or {}
  local m = SC.db.market
  if (m.v or 1) < 2 then
    -- 0.1/0.2 had an unused flat price table; start the versioned store.
    m.prices = nil
    m.realms = m.realms or {}
    m.vendorBuy = m.vendorBuy or {}
    m.v = 2
  end
  m.realms = m.realms or {}
  m.vendorBuy = m.vendorBuy or {}
  local key = P:MarketKey()
  m.realms[key] = m.realms[key] or { items = {}, count = 0 }
  return m.realms[key], m
end

-- One scan's result for one item: cheapest unit buyout, quantity, listings
-- and the market value (the cheapest 15% of the quantity, Scanner.lua).
-- partial: a quick look (the cheapest few listings you browsed), not a full
-- scan: its cheapest price is real, but it says nothing about the market
-- value or depth, so prices come from full scans while there are some.
-- src (0.4.52): where the record came from: "scan" (the full scan), "commodity" (a commodity's whole list, from a search), "browse" (the
-- auction house's browse list: real cheapest unit price and total quantity, no depth), "item" (one item's listings). Old records have none
-- (they count as "scan" when not partial, "browse" when partial).
function P:Record(itemID, minUnit, quantity, listings, t, market, partial, src)
  if not (itemID and minUnit and minUnit > 0) then return end
  local store = P:Store()
  local e = store.items[itemID]
  if not e then
    if store.count >= P.MAX_ITEMS then P:MakeRoom(1) end
    if store.count >= P.MAX_ITEMS then return end
    e = { s = {} }
    store.items[itemID] = e
    store.count = store.count + 1
  end
  table.insert(e.s, { t = t or time(), p = math.floor(minUnit), q = quantity or 0, n = listings or 0, m = market and math.floor(market) or nil, pt = partial and true or nil,
    src = src })
  if src == "commodity" then e.c = true end
  while #e.s > P.MAX_SCANS_PER_ITEM do table.remove(e.s, 1) end
end

-- 0.4.55 (owner: a scan must price the WHOLE auction house, so an item looted much later already has a price): the store holds at most
-- MAX_ITEMS items, and when it was full a new item was silently refused - after enough scans on a busy realm, items first listed in a
-- later scan got no price at all. Now room is made instead: the items gone longest without being seen are dropped, never the ones
-- in `keep` (the scan being stored). Returns how many were dropped.
-- tick (optional): called once per item, so a long pass can pause for the next frame (the scan's storing does)
function P:MakeRoom(need, keep, tick)
  local store = P:Store()
  local over = (store.count or 0) + (need or 0) - P.MAX_ITEMS
  if over <= 0 then return 0 end
  local list = {}
  for id, e in pairs(store.items) do
    if tick then tick() end
    if not (keep and keep[id]) then
      local last = e.s and e.s[#e.s]
      list[#list + 1] = { id, last and last.t or 0 }
    end
  end
  -- every one goes: no need to sort them by age first
  if over < #list then table.sort(list, function(a, b) return a[2] < b[2] end) end
  local n = 0
  for i = 1, math.min(over, #list) do store.items[list[i][1]] = nil; n = n + 1 end
  store.count = (store.count or 0) - n
  store.evicted = (store.evicted or 0) + n
  return n
end

function P:Prune(maxAgeDays, tick)
  local store = P:Store()
  local cutoff = time() - (maxAgeDays or 30) * 86400
  local n = 0
  for id, e in pairs(store.items) do
    if tick then tick() end
    while e.s[1] and e.s[1].t < cutoff do table.remove(e.s, 1) end
    if #e.s == 0 then store.items[id] = nil else n = n + 1 end
  end
  store.count = n
end

local function median(list)
  table.sort(list)
  local n = #list
  if n == 0 then return nil end
  if n % 2 == 1 then return list[(n + 1) / 2] end
  return math.floor((list[n / 2] + list[n / 2 + 1]) / 2)
end

-- Evidence rating for a local record.
function P:Rate(e)
  if not e or #e.s == 0 then return "unknown" end
  local last = e.s[#e.s]
  for i = #e.s, 1, -1 do if not e.s[i].pt then last = e.s[i]; break end end
  local age = (time() - last.t) / 86400
  if age > P.STALE_DAYS then return "stale" end
  local recent, lo, hi = 0, nil, nil
  for _, s in ipairs(e.s) do
    if time() - s.t < 3 * 86400 then
      recent = recent + 1
      lo = math.min(lo or s.p, s.p); hi = math.max(hi or s.p, s.p)
    end
  end
  local consistent = lo and hi and hi <= lo * 1.5
  if age < 1 and last.n >= 5 and recent >= 2 and consistent then return "high" end
  if age < 3 and last.n >= 2 then return "medium" end
  return "low"
end

P.confidence = {
  high = { "HIGH", "ok", 1.0 },
  medium = { "MEDIUM", "gold", 0.85 },
  low = { "LOW", "danger", 0.6 },
  stale = { "STALE", "slate2", 0.5 },
  unknown = { "UNKNOWN", "slate2", 0 },
}

---------------------------------------------------------------------------
-- Adapters
---------------------------------------------------------------------------
P.adapters = {
  {
    name = "Auctionator",
    available = function()
      return Auctionator and Auctionator.API and Auctionator.API.v1 and Auctionator.API.v1.GetAuctionPriceByItemID ~= nil
    end,
    get = function(itemID)
      local api = Auctionator.API.v1
      local price = U.Num(U.Safe(api.GetAuctionPriceByItemID, "H3z0 UI", itemID))
      if not price or price <= 0 then return nil end
      local age = api.GetAuctionAgeByItemID and U.Num(U.Safe(api.GetAuctionAgeByItemID, "H3z0 UI", itemID))
      local conf = (age == nil) and "medium" or (age <= 1 and "medium" or (age <= 3 and "low" or "stale"))
      -- Auctionator doesn't tell us listing depth, so never "high".
      return { value = price, source = "Auctionator", conf = conf, ageDays = age }
    end,
  },
  {
    name = "H3z0 UI scans",
    available = function() return true end,
    get = function(itemID)
      local store = P:Store()
      local e = store.items[itemID]
      if not e or #e.s == 0 then return nil end
      return P.Pick(e)
    end,
  },
}

-- 0.4.52 (owner: "the tooltip information of our items after doing AH scans is not accurate at all": Frilled Lichen read 1g 60s lowest,
-- 16 listed, from the full scan, while the auction house showed 48s with 1,068 available). On this client the full scan's commodity rows
-- (herbs, ore, cloth, reagents) are incomplete or stale - no source documents them, and the established addons price commodities from the
-- auction house's own commodity list and browse list instead (docs/v11/research, 2026-11-19). So:
--   * the price shown NOW (lowest, how many listed, how old) is the newest record you can trust; the browse list's cheapest unit price and
--     total quantity are real, so a browse counts for those
--   * a commodity (an item seen in a commodity search) never takes its price from the full scan while a search or browse record exists
--   * the typical price is the median market value of the last 3 days' trusted records (a browse only fills in when nothing else does)
local function kindOf(s) return s.src or (s.pt and "browse" or "scan") end
P.KindOf = kindOf
local SOURCE = { scan = "full scan", commodity = "your search", browse = "auction list", item = "your search" }
function P.Pick(e)
  local now = time()
  local useScan = true
  if e.c then
    for _, s in ipairs(e.s) do
      local k = kindOf(s)
      if (k == "commodity" or k == "browse") and now - s.t < 14 * 86400 then useScan = false break end
    end
  end
  local ok = {}
  for _, s in ipairs(e.s) do if useScan or kindOf(s) ~= "scan" then ok[#ok + 1] = s end end
  if #ok == 0 then ok = e.s end
  local cur = ok[#ok]                                   -- newest trusted: the price you would see now
  local hasExact = false
  for _, s in ipairs(ok) do if kindOf(s) ~= "browse" and now - s.t < 3 * 86400 then hasExact = true end end
  local recent, sum, k, last = {}, 0, 0, cur
  for _, s in ipairs(ok) do
    if not (hasExact and kindOf(s) == "browse") then
      local v = s.m or s.p
      if now - s.t < 3 * 86400 then recent[#recent + 1] = v end
      if now - s.t < 14 * 86400 then sum = sum + v; k = k + 1 end
      last = s
    end
  end
  local value = median(#recent > 0 and recent or { last.m or last.p })
  local kind = kindOf(cur)
  return { value = value, source = "H3z0 UI scan", src = kind, srcText = SOURCE[kind] or "full scan", conf = P:Rate(e), ageDays = (now - cur.t) / 86400, depth = cur.n,
    quantity = cur.q, min = cur.p, avg14 = k > 0 and math.floor(sum / k) or nil, scans = k, partial = cur.pt or false, commodity = e.c and true or false,
    minNow = cur.p, minNowDays = (now - cur.t) / 86400 }
end

-- Best available auction value for one unit, or nil.
function P:Auction(itemID)
  if not itemID then return nil end
  for _, a in ipairs(P.adapters) do
    local ok, avail = pcall(a.available)
    if ok and avail then
      local ok2, r = pcall(a.get, itemID)
      if ok2 and r then return r end
    end
  end
  return nil
end

function P:Vendor(itemID)
  local info = U.ItemInfo(itemID)
  return info and info.sellPrice or 0, info
end

-- Buy prices seen at merchants (for vendor reagents in profession plans).
function P:VendorBuy(itemID)
  local _, m = P:Store()
  return m.vendorBuy[itemID]
end

SC:On("MERCHANT_SHOW", function()
  if not GetMerchantNumItems then return end
  local _, m = P:Store()
  for i = 1, (U.Safe(GetMerchantNumItems) or 0) do
    local link = U.Safe(GetMerchantItemLink, i)
    local id = link and tonumber(link:match("item:(%d+)"))
    local _, _, price, quantity = U.Safe(GetMerchantItemInfo, i)
    price, quantity = U.Num(price), U.Num(quantity)
    if id and price and price > 0 then m.vendorBuy[id] = math.floor(price / math.max(1, quantity or 1)) end
  end
end)

-- Net from selling count units at the auction house: after the cut and an
-- estimated deposit, scaled down by how sure we are of the price.
function P:NetAuction(itemID, count, r)
  r = r or P:Auction(itemID)
  if not r then return nil end
  count = count or 1
  local vendor = P:Vendor(itemID)
  local deposit = math.floor((vendor or 0) * count * P.fees.depositRate)
  local gross = r.value * count
  local net = math.floor(gross * (1 - P.fees.cut)) - deposit
  local factor = (P.confidence[r.conf] or P.confidence.unknown)[3]
  return net, math.floor(net * factor), r
end

-- One-line description for tooltips and panels.
function P:Describe(r)
  if not r then return "no auction data" end
  local c = P.confidence[r.conf] or P.confidence.unknown
  local age = r.ageDays and (r.ageDays < 1 / 24 and "just now" or (r.ageDays < 1 and (math.floor(r.ageDays * 24) .. "h ago") or (math.floor(r.ageDays) .. "d ago"))) or "age unknown"
  return string.format("%s (%s, %s, %s)", U.Money(r.value, true), r.source, c[1]:lower(), age)
end
