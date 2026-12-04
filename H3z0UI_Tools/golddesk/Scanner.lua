-- Auction house prices: for every item listed on your realm and faction,
-- the cheapest unit buyout, a market value, the quantity and the number of
-- listings. Junk, disenchanting, profession materials and Market's advice
-- all read these prices (SC.Price).
--
-- Three ways prices arrive, all read-only:
--
--  1. The full scan (the game's own "replicate" list: every listing at
--     once). It runs by itself when you open the auction house, and again
--     whenever the game's limit allows while the window stays open. The
--     game allows one about every 15 minutes, so a visit sooner than that
--     can't scan; Stormcall retries when the limit has passed.
--  2. Prices you look at. Whatever you search or browse in the auction
--     house window is recorded as you see it (the cheapest listings, or the
--     exact commodity list), at no extra cost: Stormcall asks the game for
--     nothing, it reads what the game already sent you.
--  3. Smooth reading: a scan's rows are read in slices of about 4 ms a
--     frame, with progress on the button, so the game never stalls.
--
-- Stormcall never sends its own searches (they would blank the results
-- you're looking at), and never buys, bids, posts or cancels.
-- With Auctionator installed, Stormcall reads Auctionator's prices and
-- doesn't scan.

local SC = H3z0UI_SB
local U = SC.U
local UI = SC.UI
local M = SC.Market

local S = {}
M.Scanner = S
S.MIN_INTERVAL = 15 * 60     -- the game's limit on full scans
S.BATCH = 400                -- rows per frame when there's no clock to go by
S.BUDGET_MS = 4              -- or at most this long per frame
S.TIMEOUT = 30               -- seconds to wait for the game's list before giving up
S.RETRY = 5 * 60             -- after the game stays silent, try again no sooner than this
S.TICK = 60                  -- while the window is open: check every minute whether a scan is allowed
S.PASSIVE_GAP = 5 * 60       -- an item you browse is recorded at most this often
S.MARKET_SHARE = 0.15        -- market value: the cheapest 15% of the quantity

-- Market value of one item from its listings ({ unit, count }): the
-- quantity-weighted average of the cheapest 15% of what's listed (at least
-- one listing). A handful of odd listings don't move it the way the single
-- cheapest one can.
local function marketValue(list)
  table.sort(list, function(a, b) return a[1] < b[1] end)
  local total = 0
  for _, l in ipairs(list) do total = total + l[2] end
  local want = math.max(1, total * S.MARKET_SHARE)
  local sum, qty = 0, 0
  for _, l in ipairs(list) do
    local take = math.min(l[2], want - qty)
    if take <= 0 then break end
    sum = sum + l[1] * take; qty = qty + take
  end
  return qty > 0 and math.floor(sum / qty) or nil
end
S.MarketValue = marketValue

local function addRow(by, itemID, count, buyout)
  if not (itemID and buyout and buyout > 0 and count and count > 0) then return end
  local unit = buyout / count
  local e = by[itemID]
  if not e then e = { min = unit, qty = 0, n = 0, list = {} }; by[itemID] = e end
  if unit < e.min then e.min = unit end
  e.qty = e.qty + count
  e.n = e.n + 1
  table.insert(e.list, { unit, count })
end

-- rows: { itemID, count, buyout } per listing; buyout is for the stack.
local function aggregate(rows)
  local by = {}
  for _, r in ipairs(rows) do addRow(by, r.itemID, r.count, r.buyout) end
  for _, e in pairs(by) do e.mv = marketValue(e.list); e.list = nil end
  return by
end
S.Aggregate = aggregate

-- tick (optional): called per item; inside the scan's storing it pauses for the next frame when the frame's time is used up
local function storeAll(by, t, tick)
  local n = 0
  -- 0.4.55: old records go first, then room is made for every item this scan found (the oldest-seen others make way), so a full
  -- scan always stores the whole auction house however many items earlier scans left behind.
  SC.Price:Prune(30, tick)
  local store0 = SC.Price:Store()
  -- More items than the store holds (a busy auction house): the most-listed ones, items already known first. Before, every item past
  -- the limit made room for itself one at a time (a pass over the whole store and a sort each): the long freeze after a scan.
  local cap = SC.Price.MAX_ITEMS or 15000
  local ids = {}
  for id in pairs(by) do if tick then tick() end; ids[#ids + 1] = id end
  if #ids > cap then
    -- picked in buckets (known items, then by number of listings, most first): no sort, so it can pause between frames
    local keep, taken = {}, 0
    for _, id in ipairs(ids) do
      if tick then tick() end
      if taken < cap and store0.items[id] then keep[id] = by[id]; taken = taken + 1 end
    end
    local buckets, top = {}, 0
    for _, id in ipairs(ids) do
      if tick then tick() end
      if not keep[id] then
        local n = math.min(500, by[id].n or 0)
        local b = buckets[n]
        if not b then b = {}; buckets[n] = b end
        b[#b + 1] = id
        if n > top then top = n end
      end
    end
    for n = top, 0, -1 do
      local b = buckets[n]
      if b then
        for _, id in ipairs(b) do
          if taken >= cap then break end
          if tick then tick() end
          keep[id] = by[id]; taken = taken + 1
        end
      end
      if taken >= cap then break end
    end
    S.lastSkipped = #ids - taken
    by = keep
  else
    S.lastSkipped = 0
  end
  local new = 0
  for id in pairs(by) do if tick then tick() end; if not store0.items[id] then new = new + 1 end end
  SC.Price:MakeRoom(new, by, tick)
  for id, e in pairs(by) do
    if tick then tick() end
    if e.list then e.mv = marketValue(e.list); e.list = nil end
    SC.Price:Record(id, e.min, e.qty, e.n, t, e.mv, nil, "scan")
    n = n + 1
  end
  SC.Price:Prune(30, tick)
  local store = SC.Price:Store()
  store.lastScan = t or time()
  store.lastScanItems = n
  return n
end
function S:Store(rows, t) return storeAll(aggregate(rows), t) end

function S:CanScan(statsOnly)
  if not statsOnly and SC.Price.adapters[1].available() then return false, "Auctionator is installed; H3z0 UI uses its prices." end
  if S.job then return false, "A scan is already running." end
  if S.storing then return false, "The last scan's prices are still being saved." end
  -- Classic-style clients say whether a full scan is allowed right now.
  if not (C_AuctionHouse and C_AuctionHouse.ReplicateItems) and CanSendAuctionQuery then
    local _, all = U.Safe(CanSendAuctionQuery)
    if all == false then return false, "The game doesn't allow a full scan yet (about one every 15 minutes)." end
  end
  local store = SC.Price:Store()
  if store.lastScan and time() - store.lastScan < S.MIN_INTERVAL then
    return false, "Last scan " .. U.Duration(time() - store.lastScan) .. " ago. Full scans are limited by the game."
  end
  -- The game stayed silent last time (its own limit, from a scan Stormcall
  -- didn't make): don't ask again straight away.
  if S.refusedAt and time() - S.refusedAt < S.RETRY then
    return false, "The game didn't send the list last time (its limit on full scans). Trying again in a few minutes."
  end
  return true
end

---------------------------------------------------------------------------
-- Reading a full scan, a slice per frame
---------------------------------------------------------------------------
-- 0.4.53 (owner: "I did a scan of the AH, then the tooltip did not show the correct price until I actually searched the item"): the
-- game marks a row whose item it has not loaded yet (hasAllInfo, the 18th value) - its count and price are not to be trusted until the
-- item loads. Stormcall used to read such rows as they were (and drop the ones with nothing in them), so items your game had not seen
-- this session came out with a handful of listings at the wrong price. Now such rows are put aside, the item is asked for, and the
-- rows are read again once it has loaded (the way the established scanners read a full scan).
local function readReplicate(i)
  local _, _, count, _, _, _, _, _, _, buyout, _, _, _, _, _, _, itemID, hasAllInfo = U.Safe(C_AuctionHouse.GetReplicateItemInfo, i)
  local all = true
  if hasAllInfo == false then all = false end   -- nil (a client without the flag) counts as complete
  return U.Num(itemID), U.Num(count), U.Num(buyout), all
end
local function readClassic(i)
  local _, _, count, _, _, _, _, _, _, buyout, _, _, _, _, _, _, itemID = U.Safe(GetAuctionItemInfo, "list", i)
  return U.Num(itemID), U.Num(count), U.Num(buyout), true
end
S.RETRY_EVERY = 0.5          -- seconds between re-reads of rows whose item was still loading
S.RETRY_TRIES = 30           -- about 15 seconds in all, then what was read is kept and the rest counted as dropped
local function askItem(j, itemID)
  if not itemID or j.asked[itemID] then return end
  j.asked[itemID] = true
  local CI = rawget(_G, "C_Item")
  if CI and CI.RequestLoadItemDataByID then U.Safe(CI.RequestLoadItemDataByID, itemID) end
end
-- One row into the job: complete rows are counted now; rows still loading are put aside for a second read.
-- (0.4.80) every complete listing is also offered to the stat search (gear only: it keeps the item's full link, read from the same row)
local function statRow(j, idx, itemID, count, buyout)
  local SSx = M.StatSearch
  if SSx and SSx.OnRow then pcall(SSx.OnRow, j, idx, itemID, count, buyout) end
end
local function take(j, idx, itemID, count, buyout, all)
  if all then
    if itemID and count and buyout and buyout > 0 and count > 0 then addRow(j.by, itemID, count, buyout); j.rows = j.rows + 1; statRow(j, idx, itemID, count, buyout)
    elseif itemID and count and (buyout == nil or buyout == 0) then j.bidOnly = j.bidOnly + 1
    else j.unreadable = j.unreadable + 1 end
    return
  end
  j.incomplete = j.incomplete + 1
  j.pending[#j.pending + 1] = { idx, itemID, count, buyout }
  askItem(j, itemID)
end

S.job = nil   -- { kind, i, n, by, auto, started, pending, asked, rows, incomplete, recovered, kept, dropped, grew, unreadable, bidOnly }
local function newJob(kind, auto)
  return { kind = kind, by = {}, auto = auto, started = GetTime and GetTime() or 0, pending = {}, asked = {}, rows = 0, incomplete = 0,
    recovered = 0, kept = 0, dropped = 0, grew = 0, unreadable = 0, bidOnly = 0, tries = 0 }
end
S.NewJob = newJob
local function progressText()
  local j = S.job
  if not j then return S.storing and "Saving prices..." or nil end
  if not j.n then return "Scanning..." end
  return string.format("Scanning %d%%", math.floor(100 * j.i / math.max(1, j.n)))
end
S.ProgressText = progressText

local button
local function paintButton()
  if not button then return end
  button:SetLabel(progressText() or "H3z0 UI scan")
end

local function now() return GetTime and GetTime() or 0 end

-- Rows still loading when the time is up: keep the ones that carry a count and a price (the best there is), count the rest as dropped.
local function settlePending(j)
  for _, p in ipairs(j.pending) do
    local itemID, count, buyout = p[2], p[3], p[4]
    if itemID and count and buyout and count > 0 and buyout > 0 then addRow(j.by, itemID, count, buyout); j.kept = j.kept + 1; statRow(j, p[1], itemID, count, buyout)
    else j.dropped = j.dropped + 1 end
  end
  j.pending = {}
end
-- Storing a whole auction house (tens of thousands of items: each one's market value, its record, the old records pruned) took a
-- second or more in one go, and the game froze after a scan. Now it is done a few milliseconds a frame (a coroutine that pauses when
-- the frame's time is used up), with "Saving prices" on the button meanwhile; a new scan waits for it.
S.STORE_MS = 6
local function finishWork(j)
  settlePending(j)
  local clock = debugprofilestop
  local t0 = clock and clock()
  local k = 0
  local function tick()
    k = k + 1
    if clock and k % 25 == 0 and clock() - t0 >= S.STORE_MS then
      coroutine.yield()
      t0 = clock()
    end
  end
  -- (0.4.80) a stat-search scan with Auctionator installed keeps only the gear index; Auctionator stays the price source
  local n = j.statsOnly and 0 or storeAll(j.by, nil, tick)
  local gear = 0
  if M.StatSearch and M.StatSearch.OnScanDone then local okS, g = pcall(M.StatSearch.OnScanDone, j); gear = okS and tonumber(g) or 0 end
  S.last = { items = n, listings = j.n or 0, seconds = now() - (j.started or 0), auto = j.auto, rowsPerFrame = j.slices and j.slices > 0 and math.floor((j.n or 0) / j.slices) or 0, slices = j.slices or 0,
    fallback = j.fallback, rows = j.rows, incomplete = j.incomplete, recovered = j.recovered, kept = j.kept, dropped = j.dropped, grew = j.grew,
    unreadable = j.unreadable, bidOnly = j.bidOnly, tries = j.tries }
  SC:Print("Auction scan done: " .. (j.statsOnly and (gear .. " pieces of gear indexed for Stat search") or (n .. " items priced")) .. " from " .. (j.n or 0) .. " listings, for " .. SC.player.realm .. " (" .. SC.player.faction .. ")."
    .. ((j.dropped > 0) and (" " .. j.dropped .. " listings could not be read (their items did not load).") or ""))
  S.storing = nil
  paintButton()
  SC:RefreshTab("market")
  SC:Fire("SC_PRICES_UPDATED", n)
end
local function finish()
  local j = S.job
  S.job = nil
  S.refusedAt = nil
  S.storing = coroutine.create(finishWork)
  paintButton()
  local co = S.storing
  local function resume()
    if S.storing ~= co then return end
    local ok, err = coroutine.resume(co, j)
    if not ok then
      S.storing = nil
      paintButton()
      SC:Print("Saving the scan's prices failed: " .. tostring(err))
      return
    end
    if coroutine.status(co) ~= "dead" then C_Timer.After(0, resume) end
  end
  resume()
end

-- One slice: rows until about BUDGET_MS has passed (or BATCH rows when
-- there's no clock), at least one row so it always moves.
-- The second read: rows put aside because their item was loading. Each pass re-reads them (in slices); the ones now complete are
-- counted, the rest wait for the next pass, up to RETRY_TRIES passes.
local retry
retry = function()
  local j = S.job
  if not j or j.phase ~= "retry" then return end
  local clock = debugprofilestop
  local t0 = clock and clock()
  local still, k = {}, 0
  for idx, p in ipairs(j.pending) do
    if clock and k > 0 and k % 20 == 0 and clock() - t0 >= S.BUDGET_MS then
      for r = idx, #j.pending do still[#still + 1] = j.pending[r] end
      j.pending = still
      C_Timer.After(0, retry)
      return
    end
    k = k + 1
    local itemID, count, buyout, all = readReplicate(p[1])
    if all and (itemID == nil or itemID == p[2]) then
      take(j, p[1], itemID or p[2], count, buyout, true)
      j.recovered = j.recovered + 1
    else
      if itemID and count and buyout then p[3], p[4] = count, buyout end
      still[#still + 1] = p
    end
  end
  j.pending = still
  j.tries = j.tries + 1
  paintButton()
  if #j.pending == 0 or j.tries >= S.RETRY_TRIES then finish() else C_Timer.After(S.RETRY_EVERY, retry) end
end
S.Retry = function() return retry() end

local function step()
  local j = S.job
  if not j or not j.n then return end
  local read = j.kind == "replicate" and readReplicate or readClassic
  local clock = debugprofilestop
  local t0 = clock and clock()
  local i, n, first = j.i, j.n, j.i
  while i < n do
    -- Replicate rows are 0-based, Classic ones 1-based.
    local idx = j.kind == "replicate" and i or (i + 1)
    local itemID, count, buyout, all = read(idx)
    take(j, idx, itemID, count, buyout, all)
    i = i + 1
    if clock then
      if (i - first) % 20 == 0 and clock() - t0 >= S.BUDGET_MS then break end
    elseif i - first >= S.BATCH then break end
  end
  j.i = i
  j.slices = (j.slices or 0) + 1
  -- 0.4.53: the list can still be arriving while it is read (above all when the game's "list ready" signal never came): if it grew,
  -- read the new rows too.
  if j.i >= j.n and j.kind == "replicate" then
    local more = U.Num(U.Safe(C_AuctionHouse.GetNumReplicateItems)) or 0
    if more > j.n then j.grew = j.grew + (more - j.n); j.n = more end
  end
  paintButton()
  if j.i < j.n then C_Timer.After(0, step); return end
  if #j.pending > 0 then j.phase = "retry"; C_Timer.After(S.RETRY_EVERY, retry) else finish() end
end

local function begin(n)
  local j = S.job
  if not j or j.n then return false end
  j.n = n or 0
  j.i = 0
  C_Timer.After(0, step)
  return true
end
S.Begin = begin

-- The game answers a scan request with a list; when it doesn't (its limit
-- applies), the scan must not wait for ever. Checked against the clock, so
-- an early check just waits again.
local function watch(job)
  C_Timer.After(5, function()
    if S.job ~= job or job.n then return end
    if now() - job.started >= S.TIMEOUT then
      S.job = nil
      S.refusedAt = time()
      S.refusals = (S.refusals or 0) + 1
      if not job.auto then SC:Print("The game hasn't sent the auction list: it allows a full scan about every 15 minutes. H3z0 UI will try again by itself while the window is open.") end
      paintButton()
    else watch(job) end
  end)
end

-- statsOnly (0.4.80): a scan for the Stat search when Auctionator is installed (Stormcall's prices are not stored then).
function S:Start(auto, statsOnly)
  statsOnly = statsOnly and SC.Price.adapters[1].available() or nil
  local ok, why = S:CanScan(statsOnly)
  if not ok then if not auto then SC:Print(why) end return false end
  if C_AuctionHouse and C_AuctionHouse.ReplicateItems then
    S.job = newJob("replicate", auto); S.job.statsOnly = statsOnly
    U.Safe(C_AuctionHouse.ReplicateItems)
  elseif QueryAuctionItems then
    S.job = newJob("classic", auto); S.job.statsOnly = statsOnly
    U.Safe(QueryAuctionItems, "", nil, nil, 0, false, 0, true)
  else
    if not auto then SC:Print("This client has no auction scan API H3z0 UI recognises.") end
    return false
  end
  S.attempts = (S.attempts or 0) + 1
  SC:Print((auto and "Scanning the auction house for prices (automatic, read-only)" or "Scanning the auction house") .. "... keep the window open.")
  paintButton()
  watch(S.job)
  return true
end

SC:On("REPLICATE_ITEM_LIST_UPDATE", function()
  if S.job and S.job.kind == "replicate" then begin(U.Num(U.Safe(C_AuctionHouse.GetNumReplicateItems)) or 0) end
end)
SC:On("AUCTION_ITEM_LIST_UPDATE", function()
  if S.job and S.job.kind == "classic" then begin(U.Num(U.Safe(GetNumAuctionItems, "list")) or 0) end
end)

---------------------------------------------------------------------------
-- Prices you look at: read what the game already sent, ask for nothing
---------------------------------------------------------------------------
S.passive = 0
S.passiveSeen = {}
-- 0.4.52: each kind keeps its own gap (a browse no longer blocks the exact commodity list a moment later: that was the stale tooltip),
-- and a commodity's whole list is kept every time it is fresh enough to matter.
S.GAP = { browse = 60, commodity = 20, item = 60 }
local function passiveRecord(itemID, min, qty, n, mv, partial, src)
  if not (itemID and min and min > 0) then return false end
  src = src or (partial and "browse" or "item")
  local t = time()
  local key = src .. ":" .. tostring(itemID)
  local last = S.passiveSeen[key]
  if last and t - last < (S.GAP[src] or S.PASSIVE_GAP) then return false end
  S.passiveSeen[key] = t
  SC.Price:Record(itemID, min, qty or 0, n or 0, t, mv, partial, src)
  S.passive = S.passive + 1
  S.passiveAt = t
  return true
end
S.PassiveRecord = passiveRecord

-- Browse results: the cheapest price and quantity per item. A quick look.
local function readBrowse()
  if not (C_AuctionHouse and C_AuctionHouse.GetBrowseResults) then return end
  local list = U.Safe(C_AuctionHouse.GetBrowseResults)
  if type(list) ~= "table" then return end
  local clock = debugprofilestop
  local t0 = clock and clock()
  local by = {}
  for i, r in ipairs(list) do
    local id = type(r) == "table" and type(r.itemKey) == "table" and U.Num(r.itemKey.itemID) or nil
    local price = type(r) == "table" and U.Num(r.minPrice) or nil
    if id and price and price > 0 then
      local e = by[id]
      if not e then e = { min = price, qty = 0 }; by[id] = e end
      if price < e.min then e.min = price end
      e.qty = e.qty + (U.Num(r.totalQuantity) or 0)
    end
    if clock and i % 50 == 0 and clock() - t0 >= S.BUDGET_MS * 2 then break end
  end
  for id, e in pairs(by) do passiveRecord(id, e.min, e.qty, 0, nil, true, "browse") end
end

-- A commodity's whole list (herbs, cloth, ore: every listing sorted by
-- price): exact, so it gets a market value like a full scan's.
local function readCommodity(itemID)
  itemID = U.Num(itemID)
  local C = C_AuctionHouse
  if not (itemID and C and C.GetNumCommoditySearchResults and C.GetCommoditySearchResultInfo) then return end
  local total = U.Num(U.Safe(C.GetNumCommoditySearchResults, itemID)) or 0
  if total <= 0 then return end
  local list, min, qty = {}, nil, 0
  for i = 1, math.min(total, 250) do
    local r = U.Safe(C.GetCommoditySearchResultInfo, itemID, i)
    local unit, q = type(r) == "table" and U.Num(r.unitPrice), type(r) == "table" and U.Num(r.quantity)
    -- (2026-11-13) your own units at a price are not competition: the lowest is the lowest someone else asks
    local mine = type(r) == "table" and (U.Num(r.numOwnerItems) or 0) or 0
    if unit and unit > 0 and q and q > mine then
      table.insert(list, { unit, q - mine })
      min = (not min or unit < min) and unit or min
      qty = qty + q - mine
    end
  end
  -- more than 250 rows: only the cheapest part was read, so it is a partial look, not the whole list
  if #list > 0 then passiveRecord(itemID, min, qty, total, marketValue(list), total > 250, "commodity") end
  if S.refresh and S.refresh.waiting == itemID then S.refresh.waiting = nil; S.refresh.done = S.refresh.done + 1 end
end

-- A single listed item (gear and the like): the cheapest buyout seen.
local function readItemSearch(itemKey)
  local C = C_AuctionHouse
  if type(itemKey) ~= "table" or not (C and C.GetNumItemSearchResults and C.GetItemSearchResultInfo) then return end
  local id = U.Num(itemKey.itemID)
  local total = U.Num(U.Safe(C.GetNumItemSearchResults, itemKey)) or 0
  if not id or total <= 0 then return end
  local min, qty, n = nil, 0, 0
  for i = 1, math.min(total, 150) do
    local r = U.Safe(C.GetItemSearchResultInfo, itemKey, i)
    local b = type(r) == "table" and U.Num(r.buyoutAmount)
    local q = type(r) == "table" and math.max(1, U.Num(r.quantity) or 1) or 1
    -- never your own listing. (live report 2026-11-20) an item row's buyout is already the price of each item, as the auction
    -- house shows it: 19 bags at 9s 99c were stored as 52c when it was divided by the row's count
    if b and b > 0 and not (type(r) == "table" and r.containsOwnerItem) then
      local unit = b
      if not min or unit < min then min = unit end
      qty, n = qty + q, n + 1
    end
  end
  if min then passiveRecord(id, min, qty, n, nil, true, "item") end
end

-- Several updates arrive in a burst while a list fills: read once it settles.
local pend, pendTimer = {}, nil
local function later(kind, arg)
  pend[#pend + 1] = { kind, arg }
  if pendTimer then return end
  pendTimer = true
  C_Timer.After(0.6, function()
    pendTimer = nil
    local work = pend; pend = {}
    local browsed
    for _, w in ipairs(work) do
      if w[1] == "browse" then if not browsed then browsed = true; readBrowse() end
      elseif w[1] == "commodity" then readCommodity(w[2])
      elseif w[1] == "item" then readItemSearch(w[2]) end
    end
  end)
end
local function passiveOn() return SC.settings.autoScan ~= false or SC.settings.passivePrices ~= false end
SC:On("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", function() if passiveOn() then later("browse") end end)
SC:On("AUCTION_HOUSE_BROWSE_RESULTS_ADDED", function() if passiveOn() then later("browse") end end)
SC:On("COMMODITY_SEARCH_RESULTS_UPDATED", function(_, itemID) if passiveOn() then later("commodity", itemID) end end)
SC:On("ITEM_SEARCH_RESULTS_UPDATED", function(_, itemKey) if passiveOn() then later("item", itemKey) end end)

---------------------------------------------------------------------------
-- The button on the auction house window, and the automatic scan
---------------------------------------------------------------------------
local function attach()
  local host = _G.AuctionHouseFrame or _G.AuctionFrame
  if not host or button then return end
  -- Live report: it sat behind the auction house's own Search button. It now
  -- lives in Stormcall's strip on the window's top edge, in front of everything.
  button = M.DockButton(host, "Scan prices", "Read every price on the auction house for this realm and faction (read-only: never buys or posts). Runs by itself when you open the auction house, and again whenever the game allows while it stays open; /h3z0ui scan auto off to stop that.", function() S:Start(false) end)
end
-- (2026-11-13, live report: searches not working at the auction house) Automatic full scans are OFF unless you turn them on: on the
-- modern auction house a full scan (ReplicateItems) shares the game's request limit with your own searches, and Stormcall started one
-- 1.5 s after the window opened - right when you type. Prices you browse are still recorded (they ask the game for nothing).
function S:AutoOn() return SC.settings.autoScan == true end

-- An automatic scan never gets in the way of yours: not while you have searched in the last minute, not in the window's first
-- 20 seconds, not while the game's request system is busy. -> true when it may go now.
S.QUIET = 60
function S:QuietNow()
  local t = time()
  if S.lastSearch and t - S.lastSearch < S.QUIET then return false end
  if S.openedAt and t - S.openedAt < 20 then return false end
  local C = rawget(_G, "C_AuctionHouse")
  if C and C.IsThrottledMessageSystemReady and U.Safe(C.IsThrottledMessageSystemReady) == false then return false end
  return true
end
for _, ev in ipairs({ "AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", "COMMODITY_SEARCH_RESULTS_UPDATED", "ITEM_SEARCH_RESULTS_UPDATED", "AUCTION_HOUSE_BROWSE_RESULTS_ADDED" }) do
  SC:On(ev, function() S.lastSearch = time() end)
end
-- The game dropped a request (its limit): an automatic scan in flight stops at once and waits, so your next search goes through.
-- (2026-11-14, live report: "No items found" for items that are listed, a minute after a full scan) What the game does with requests is
-- counted for the probe, and a dropped request is said in chat - the game's own window only shows "No items found".
S.net = { sent = 0, queued = 0, dropped = 0, answered = 0, ready = 0, browse = 0, empty = 0, failed = 0 }
local function since(t) return t and (time() - t) or nil end
-- The game's search filters differ from its defaults (its "clear filters" X beside the Filter button is showing). Read only. -> true|false|nil
function S:GameFiltersOn()
  local f = rawget(_G, "AuctionHouseFrame")
  local bar = type(f) == "table" and rawget(f, "SearchBar")
  local fb = type(bar) == "table" and rawget(bar, "FilterButton")
  local x = type(fb) == "table" and (rawget(fb, "ClearFiltersButton") or rawget(fb, "ResetButton"))
  if type(x) ~= "table" or not x.IsShown then return nil end
  local ok, on = pcall(x.IsShown, x)
  return (ok and not U.IsSecret(on) and on) and true or false
end
SC:On("AUCTION_HOUSE_THROTTLED_MESSAGE_SENT", function() S.net.sent = S.net.sent + 1 end)
SC:On("AUCTION_HOUSE_THROTTLED_MESSAGE_QUEUED", function() S.net.queued = S.net.queued + 1 end)
SC:On("AUCTION_HOUSE_THROTTLED_MESSAGE_RESPONSE_RECEIVED", function() S.net.answered = S.net.answered + 1 end)
SC:On("AUCTION_HOUSE_THROTTLED_SYSTEM_READY", function() S.net.ready = S.net.ready + 1 end)
SC:On("AUCTION_HOUSE_BROWSE_FAILURE", function() S.net.failed = S.net.failed + 1; S.net.lastFailScanAge = since(SC.Price and SC.Price:Store().lastScan) end)
SC:On("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", function()
  S.net.browse = S.net.browse + 1
  local C = rawget(_G, "C_AuctionHouse")
  local rows = C and C.GetBrowseResults and U.Safe(C.GetBrowseResults)
  if type(rows) == "table" and #rows == 0 then
    -- (live report 2026-11-14: "No items found" for listed items, with the game's own filter left on - the red X beside Filter) say so
    if S:GameFiltersOn() and (not S.saidFilter or time() - S.saidFilter > 120) then
      S.saidFilter = time()
      SC:Print("Nothing found, and the auction house's own filters are on (the red X beside Filter). Click that X to clear them and search again.")
    end
    S.net.empty = S.net.empty + 1
    S.net.lastEmptyScanAge = since(SC.Price and SC.Price:Store().lastScan)
    S.net.lastEmptyJob = S.job and S.job.kind or "none"
  end
end)
SC:On("AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED", function()
  S.net.dropped = S.net.dropped + 1
  S.net.lastDropScanAge = since(SC.Price and SC.Price:Store().lastScan)
  if S.job and S.job.auto then S.job = nil; S.refusedAt = time(); paintButton() end
  -- say it once per minute: the game's window only shows "No items found"
  if not S.saidDrop or time() - S.saidDrop > 60 then
    S.saidDrop = time()
    local recent = S.job or (S.net.lastDropScanAge and S.net.lastDropScanAge < 180)
    SC:Print(recent and "The auction house dropped a search: it is still busy with the full price scan. Wait a few seconds and search again (an empty result now is not a real one)."
      or "The auction house dropped a request (the game's request limit). Wait a few seconds and search again.")
  end
end)

local function ahShown() return (AuctionHouseFrame and AuctionHouseFrame:IsShown()) or (AuctionFrame and AuctionFrame:IsShown()) end

-- While the window is open: once a minute, scan if the game allows it.
S.open = false
local function tick()
  if not S.open then return end
  if S:AutoOn() and ahShown() and not (InCombatLockdown and InCombatLockdown()) and S:QuietNow() then S:Start(true) end
  C_Timer.After(S.TICK, tick)
end
S.Tick = function() if S:AutoOn() and ahShown() and not (InCombatLockdown and InCombatLockdown()) and S:QuietNow() then S:Start(true) end end   -- one tick, for tests

SC:On("AUCTION_HOUSE_SHOW", function()
  C_Timer.After(0.2, attach)
  if button then button:SetShown(not SC.Price.adapters[1].available()) end
  S.visits = (S.visits or 0) + 1
  local wasOpen = S.open
  S.open = true
  S.openedAt = time()
  -- (no scan on opening any more: the once-a-minute tick starts one when you have been quiet for a while, if it is on)
  if not wasOpen then C_Timer.After(S.TICK, tick) end
  -- 0.4.52: the reagents you carry, priced from the game's own commodity lists (a few seconds in, so the window settles first)
  C_Timer.After(4, function() S:StartRefresh() end)
end)

---------------------------------------------------------------------------
-- 0.4.52 (owner: tooltip prices of reagents wrong after a full scan): the commodities you carry (herbs, ore, cloth, reagents) are looked up
-- one at a time while the auction house is open, the way the established addons price commodities (the game's own commodity list, which
-- is exact; the full scan's commodity rows are not on this client). Read only (searches; nothing bought, posted or cancelled). It keeps out
-- of your way: one request at most every REFRESH_STEP seconds and only when the game's request system says it is ready; never while a
-- full scan runs; it waits REFRESH_QUIET seconds after any search of yours and while you are looking at something to buy; it stops when
-- the window closes; an item priced in the last REFRESH_FRESH seconds is skipped. Off with the Market option or /h3z0ui scan owned off.
---------------------------------------------------------------------------
S.REFRESH_STEP = 1.5
S.REFRESH_QUIET = 20
S.REFRESH_FRESH = 10 * 60
S.REFRESH_WAIT = 8
S.refresh = nil
function S:RefreshOn() return SC.settings.ahRefreshOwned ~= false end
local function commodityStatus()
  local E = rawget(_G, "Enum")
  return (E and E.ItemCommodityStatus and E.ItemCommodityStatus.Commodity) or 2
end
-- The commodities in your bags, not bound, not priced from a search lately.
-- 0.4.54 (live 0.4.53 probe: "reagent check: not run" with herbs in the bags): the game's commodity check takes the item's place in
-- your bags (an ItemLocation), not its number; asked with the number it failed quietly, so nothing was ever queued. Now it is asked
-- with the bag and slot; when the game cannot say (item not loaded yet), an item already seen as a commodity in a search counts.
-- What was found is kept for /h3z0ui probe (S.ownedWhy).
function S:OwnedCommodities()
  local C = rawget(_G, "C_AuctionHouse")
  local CC = rawget(_G, "C_Container")
  local why = { items = 0, commodity = 0, notCommodity = 0, unknown = 0, bound = 0, fresh = 0 }
  S.ownedWhy = why
  if not (C and C.GetItemCommodityStatus and CC and CC.GetContainerNumSlots and CC.GetContainerItemID) then why.noApi = true; return {} end
  local want = commodityStatus()
  local store = SC.Price:Store()
  local IL = rawget(_G, "ItemLocation")
  local out, seen = {}, {}
  for bag = 0, 4 do
    local n = U.Num(U.Safe(CC.GetContainerNumSlots, bag)) or 0
    for slot = 1, n do
      local id = U.Num(U.Safe(CC.GetContainerItemID, bag, slot))
      if id and not seen[id] then
        seen[id] = true
        why.items = why.items + 1
        local info = CC.GetContainerItemInfo and U.Safe(CC.GetContainerItemInfo, bag, slot)
        local bound = type(info) == "table" and info.isBound
        local st
        if IL and IL.CreateFromBagAndSlot then
          local loc = U.Safe(IL.CreateFromBagAndSlot, IL, bag, slot)
          if loc then st = U.Num(U.Safe(C.GetItemCommodityStatus, loc)) end
        end
        if st ~= want and (st == nil or st == 0) then
          local e0 = store.items and store.items[id]
          if e0 and e0.c then st = want else why.unknown = why.unknown + 1 end
        elseif st ~= want then why.notCommodity = why.notCommodity + 1 end
        if bound == true and st == want then why.bound = why.bound + 1 end
        if not (bound == true) and st == want then
          why.commodity = why.commodity + 1
          local e = store.items and store.items[id]
          local fresh = false
          if e and e.s then
            for i = #e.s, 1, -1 do
              local s = e.s[i]
              if s.src == "commodity" then fresh = (time() - s.t) < S.REFRESH_FRESH; break end
            end
          end
          if not fresh then out[#out + 1] = id else why.fresh = why.fresh + 1 end
        end
      end
    end
  end
  table.sort(out)
  return out
end
-- Is the game's window showing something to buy right now (a search of yours in progress)? Read only.
function S:BuyViewOpen()
  local f = rawget(_G, "AuctionHouseFrame")
  if type(f) ~= "table" then return false end
  for _, k in ipairs({ "CommoditiesBuyFrame", "ItemBuyFrame" }) do
    local v = rawget(f, k)
    if type(v) == "table" and v.IsShown then
      local ok, sh = pcall(v.IsShown, v)
      if ok and not U.IsSecret(sh) and sh then return true end
    end
  end
  return false
end
function S:RefreshStep()
  local r = S.refresh
  if not r then return "idle" end
  if not S.open or not S:RefreshOn() then S.refresh = nil; return "stopped" end
  local t = time()
  if S.job then return "full scan running" end
  if r.waiting and t - (r.sentAt or 0) < S.REFRESH_WAIT then return "waiting for an answer" end
  if r.waiting then r.waiting = nil; r.missed = r.missed + 1 end
  if S.lastPlayerSearch and t - S.lastPlayerSearch < S.REFRESH_QUIET then return "you are searching" end
  if S:BuyViewOpen() then return "you are buying" end
  local C = rawget(_G, "C_AuctionHouse")
  if not (C and C.SendSearchQuery and C.MakeItemKey) then S.refresh = nil; return "no search api" end
  if C.IsThrottledMessageSystemReady then
    local ready = U.Safe(C.IsThrottledMessageSystemReady)
    if U.IsSecret(ready) or ready == false then return "the game is busy" end
  end
  local id = table.remove(r.queue, 1)
  if not id then S.refresh = nil; S.refreshLast = { done = r.done, sent = r.sent, missed = r.missed, at = t }; return "done" end
  local key = U.Safe(C.MakeItemKey, id)
  if type(key) ~= "table" then return "no item key" end
  local E = rawget(_G, "Enum")
  local priceSort = (E and E.AuctionHouseSortOrder and E.AuctionHouseSortOrder.Price) or 0
  r.waiting, r.sentAt, r.sent = id, t, r.sent + 1
  U.Safe(C.SendSearchQuery, key, { { sortOrder = priceSort, reverseSort = false } }, true)
  return "asked"
end
local function refreshLoop()
  if not S.refresh then return end
  pcall(S.RefreshStep, S)
  if S.refresh and C_Timer and C_Timer.After then C_Timer.After(S.REFRESH_STEP, refreshLoop) end
end
function S:StartRefresh()
  if S.refresh or not S.open or not S:RefreshOn() then return false end
  local q = S:OwnedCommodities()
  if #q == 0 then S.refreshSkipAt = time(); return false end
  S.refresh = { queue = q, total = #q, done = 0, sent = 0, missed = 0, started = time() }
  if C_Timer and C_Timer.After then C_Timer.After(S.REFRESH_STEP, refreshLoop) end
  return true
end
-- Your own searches (anything the refresh did not ask for) pause it.
for _, ev in ipairs({ "AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", "AUCTION_HOUSE_BROWSE_RESULTS_ADDED", "ITEM_SEARCH_RESULTS_UPDATED" }) do
  SC:On(ev, function() S.lastPlayerSearch = time() end)
end
SC:On("COMMODITY_SEARCH_RESULTS_UPDATED", function(_, itemID)
  local r = S.refresh
  local id = U.Num(itemID)
  if r and r.waiting and id == r.waiting then return end   -- ours (read by the passive reader, which marks it done)
  S.lastPlayerSearch = time()
end)
SC:Listen("SC_PRICES_UPDATED", function() if S.open then C_Timer.After(2, function() S:StartRefresh() end) end end)

-- Closing the auction house stops a scan; nothing half-read is stored.
SC:On("AUCTION_HOUSE_CLOSED", function()
  S.refresh = nil
  S.open = false
  -- 0.4.53: closed during the second read (the whole list was already read): keep what was read rather than throw the scan away.
  if S.job and S.job.phase == "retry" then
    pcall(finish)
  elseif S.job then SC:Print("Auction scan stopped: the auction house closed.") end
  S.job = nil
  paintButton()
end)

SC:RegisterSlash("scan", "auction house prices: scan (at the auction house), auto on|off, owned on|off (reagents in your bags), status", function(arg)
  local a, b = (arg or ""):lower():match("^%s*(%S*)%s*(%S*)")
  if a == "auto" and (b == "on" or b == "off") then
    SC.settings.autoScan = (b == "on")
    SC:Print("Automatic auction scans " .. b .. ".")
  elseif a == "owned" and (b == "on" or b == "off") then
    SC.settings.ahRefreshOwned = (b == "on")
    if b == "off" then S.refresh = nil end
    SC:Print("Checking the prices of reagents in your bags at the auction house: " .. b .. ".")
  elseif a == "status" or a == "" and not ahShown() then
    SC:Print(S:StatusLine())
  else
    S:Start(false)
  end
end)

function S:StatusLine()
  local store = SC.Price:Store()
  local age = store.lastScan and U.Duration(time() - store.lastScan) or nil
  local C = C_AuctionHouse
  local function has(f) return (C and f and C[f]) and "yes" or "no" end
  return string.format("scan auto=%s last=%s items=%s stored=%d/%d madeWay=%d running=%s api=%s auctionator=%s visits=%d attempts=%d refused=%d lookedAt=%d browse=%s commodity=%s itemSearch=%s%s",
    S:AutoOn() and "on" or "off", age and (age .. " ago") or "never", tostring(store.lastScanItems or 0),
    store.count or 0, SC.Price.MAX_ITEMS, store.evicted or 0,
    progressText() or "no", (C and C.ReplicateItems) and "replicate" or (QueryAuctionItems and "getall" or "none"),
    SC.Price.adapters[1].available() and "yes" or "no", S.visits or 0, S.attempts or 0, S.refusals or 0, S.passive or 0,
    has("GetBrowseResults"), has("GetNumCommoditySearchResults"), has("GetNumItemSearchResults"),
    S.last and string.format(" lastSlices=%d(%d rows each, %.1fs)", S.last.slices, S.last.rowsPerFrame, S.last.seconds) or "")
    .. (S.last and S.last.rows and string.format(" | last scan via=%s rows=%d loading=%d recovered=%d keptAsRead=%d dropped=%d grew=%d unreadable=%d bidOnly=%d passes=%d",
      S.last.fallback and "own-read" or "signal", S.last.rows, S.last.incomplete, S.last.recovered, S.last.kept, S.last.dropped, S.last.grew,
      S.last.unreadable, S.last.bidOnly, S.last.tries) or "")
    .. (S.refresh and string.format(" | reagent check queued=%d sent=%d done=%d missed=%d", #S.refresh.queue, S.refresh.sent, S.refresh.done, S.refresh.missed)
      or (S.refreshLast and string.format(" | reagent check last: sent=%d done=%d missed=%d %s ago", S.refreshLast.sent, S.refreshLast.done, S.refreshLast.missed,
        U.Duration(time() - S.refreshLast.at))) or (" | reagent check: not run" .. (S.ownedWhy and string.format(
          " (bags: %d items, %d commodities to check, %d checked lately, %d not commodities, %d unknown, %d bound%s)", S.ownedWhy.items,
          S.ownedWhy.commodity - S.ownedWhy.fresh, S.ownedWhy.fresh, S.ownedWhy.notCommodity, S.ownedWhy.unknown, S.ownedWhy.bound,
          S.ownedWhy.noApi and ", no game api" or "") or "")))
    .. (S.net and string.format(" | requests sent=%d queued=%d dropped=%d answered=%d ready=%d browse=%d empty=%d failed=%d lastEmpty=%ss after scan (job %s) lastDrop=%ss after scan gameFilters=%s",
      S.net.sent, S.net.queued, S.net.dropped, S.net.answered, S.net.ready, S.net.browse, S.net.empty, S.net.failed,
      tostring(S.net.lastEmptyScanAge or "-"), tostring(S.net.lastEmptyJob or "-"), tostring(S.net.lastDropScanAge or "-"),
      S:GameFiltersOn() == nil and "unknown" or (S:GameFiltersOn() and "ON" or "default")) or "")
end
