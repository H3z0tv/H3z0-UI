-- What can be listed on the auction house, kept apart from what Stormcall
-- recommends doing with it.
--
-- Two separate questions per bag item:
--   1. Can it be listed at all?   (eligibility: yes / maybe / no, with the evidence)
--   2. What does Stormcall suggest? (the advisor's classification, unchanged)
-- An item Stormcall would send to an alt, or keep, is still listable if the
-- game lets you list it, so the sell view shows it with its recommendation
-- beside it instead of hiding it.
--
-- Eligibility is grounded in what the client tells us:
--   * the container slot's isBound flag (soulbound / account-bound),
--   * GetItemInfo's bindType (0 none, 1 on pickup, 2 on equip, 3 on use, 4 quest),
--   * the item class (12 = quest) and the container's quest flag,
--   * the item tooltip (C_TooltipInfo, when the client has it): Soulbound,
--     Binds when picked up, Quest Item, Conjured Item.
-- When none of that settles it (item data not loaded, no bindType, an unbound
-- bind-on-pickup item) the answer is "maybe": the view says "May not be
-- listable" and never claims it can be.
--
-- Nothing here sells, posts, mails or destroys anything. It only reads.

local SC = H3z0UI_SB
local U = SC.U
local M = SC.Market

local E = {}
M.Eligible = E

---------------------------------------------------------------------------
-- Evidence
---------------------------------------------------------------------------
-- The client's own words for the tooltip lines we look for (localised when the
-- global exists), with the English text as a fallback.
local function g(name, fallback) local v = rawget(_G, name); return (type(v) == "string" and v ~= "") and v or fallback end
local function words()
  return {
    soulbound = { g("ITEM_SOULBOUND", "Soulbound"), g("ITEM_ACCOUNTBOUND", "Account Bound"), g("ITEM_BNETACCOUNTBOUND", "Battle.net Account Bound"),
      g("ITEM_BIND_TO_ACCOUNT", "Binds to account"), g("ITEM_BIND_TO_BNETACCOUNT", "Binds to Battle.net account") },
    pickup = { g("ITEM_BIND_ON_PICKUP", "Binds when picked up") },
    quest = { g("ITEM_BIND_QUEST", "Quest Item") },
    conjured = { g("ITEM_CONJURED", "Conjured Item") },
  }
end

-- The item's binding type, straight from the client (the 14th GetItemInfo
-- value). nil when the client doesn't give one.
function E:BindType(item)
  local getter = (C_Item and C_Item.GetItemInfo) or rawget(_G, "GetItemInfo")
  if not (getter and item) then return nil end
  local ok, a, _, _, _, _, _, _, _, _, _, _, _, _, bindType = pcall(getter, item)
  if not ok or not a then return nil end
  return tonumber(bindType)
end

-- The item's largest stack size (the 8th GetItemInfo value). nil when the client doesn't give one.
function E:MaxStack(item)
  local getter = (C_Item and C_Item.GetItemInfo) or rawget(_G, "GetItemInfo")
  if not (getter and item) then return nil end
  local ok, a, _, _, _, _, _, _, stack = pcall(getter, item)
  if not ok or not a then return nil end
  return tonumber(stack)
end

-- Modern auction houses list anything that stacks as a commodity (sold by the unit, any quantity, one price each) and
-- everything else as an item auction (one item or stack per listing, one buyout). -> "commodity" | "item" | nil (unknown)
function E:AuctionKind(item)
  local n = E:MaxStack(item)
  if not n then return nil end
  return n > 1 and "commodity" or "item"
end

-- Tooltip lines of one bag slot (or of the link), as plain strings. -> table, or nil when the client gives no tooltip data.
function E:TooltipLines(bag, slot, link)
  local T = rawget(_G, "C_TooltipInfo")
  if not T then return nil end
  local data
  if bag and slot and T.GetBagItem then data = U.Safe(T.GetBagItem, bag, slot) end
  if not (type(data) == "table" and type(data.lines) == "table") and link and T.GetHyperlink then data = U.Safe(T.GetHyperlink, link) end
  if type(data) ~= "table" then return nil end
  local TU = rawget(_G, "TooltipUtil")
  if TU and TU.SurfaceArgs and not data.lines then pcall(TU.SurfaceArgs, data) end
  local out = {}
  for _, ln in ipairs(data.lines or {}) do
    if type(ln) == "table" then
      if TU and TU.SurfaceArgs and ln.leftText == nil then pcall(TU.SurfaceArgs, ln) end
      if type(ln.leftText) == "string" then out[#out + 1] = ln.leftText end
    end
  end
  if #out == 0 then return nil end
  return out
end

local function has(text, list)
  for _, needle in ipairs(list) do
    if text == needle or text:find(needle, 1, true) then return true end
  end
  return false
end

-- -> { soulbound, pickup, quest, conjured, read } from tooltip lines (nil lines -> read = false)
function E:Flags(tipLines)
  local f = { read = false }
  if not tipLines then return f end
  f.read = true
  local L = words()
  for _, text in ipairs(tipLines) do
    if has(text, L.soulbound) then f.soulbound = true end
    if has(text, L.pickup) then f.pickup = true end
    if text == L.quest[1] then f.quest = true end
    if has(text, L.conjured) then f.conjured = true end
  end
  return f
end

---------------------------------------------------------------------------
-- The verdict on one bag slot
---------------------------------------------------------------------------
-- -> { state = "yes" | "maybe" | "no", why = "short reason", basis = "flag" | "bindType" | "tooltip" | "class" | "none", bindType }
function E:Check(bag, slot, info)
  info = info or {}
  local link = info.hyperlink or info.itemID
  local item = U.ItemInfo(link)
  local function r(state, why, basis, bindType, short) return { state = state, why = why, basis = basis, bindType = bindType, short = short } end

  if info.isBound then return r("no", "Soulbound or account-bound: it can't be listed", "flag") end
  if not item then return r("maybe", "Item data is still loading: it may not be listable", "none", nil, "item data still loading") end
  if item.classID == 12 or info.isQuestItem then return r("no", "Quest item: it can't be listed", "class") end
  if C_Container and C_Container.GetContainerItemQuestInfo and bag and slot then
    local q = U.Safe(C_Container.GetContainerItemQuestInfo, bag, slot)
    if type(q) == "table" and q.isQuestItem then return r("no", "Quest item: it can't be listed", "flag") end
  end

  local bindType = E:BindType(link)
  local flags = E:Flags(E:TooltipLines(bag, slot, info.hyperlink))
  if flags.conjured then return r("no", "Conjured items can't be listed", "tooltip", bindType) end
  if flags.soulbound then return r("no", "Soulbound (per its tooltip): it can't be listed", "tooltip", bindType) end
  if flags.quest or bindType == 4 then return r("no", "Quest item: it can't be listed", flags.quest and "tooltip" or "bindType", bindType) end
  if bindType == 1 or flags.pickup then
    return r("maybe", "Binds when picked up and isn't bound yet (a trade window?): it may not be listable", flags.pickup and "tooltip" or "bindType", bindType, "unbound bind-on-pickup")
  end
  if bindType == nil then
    return r("maybe", "The client gave no binding type: it may not be listable", "none", nil, "binding not confirmed")
  end
  -- Account- and warband-bound kinds of the modern client (7, 8, 9): whether the auction house takes them is not known here.
  if bindType == 7 or bindType == 8 or bindType == 9 then
    return r("maybe", "Account-bound kind: it may not be listable", "bindType", bindType, "account-bound kind")
  end
  if bindType == 2 then return r("yes", "Binds when equipped: list it before you equip it", "bindType", bindType) end
  if bindType == 3 then return r("yes", "Binds when used: list it before you use it", "bindType", bindType) end
  return r("yes", "Not bound: it can be listed", "bindType", bindType)
end

---------------------------------------------------------------------------
-- The recommendation, kept apart
---------------------------------------------------------------------------
-- The advisor's own classification, grouped. Not a second system: this only
-- maps M:Advise's action onto four names.
E.CATEGORY = {
  vendor = "sell", auction = "sell",
  bank = "alt", enchanter = "alt", crafter = "alt",
  equip = "keep", spec = "keep", profession = "keep", hold = "keep", quest = "keep", keep = "keep",
  unknown = "review",
}
-- One verdict palette for the whole Market (Stormglass tokens): List = emerald (money in), Vendor = gold (a coin, certain), Alt = violet,
-- Keep = tide, Check = steel. The Market page lanes and the Sell list rows both read these, so a colour means one thing everywhere.
local K = SC.Kit
E.CAT_COLOR = { sell = K.p.emerald, alt = K.p.violet, keep = K.p.tide, review = K.p.steel }
E.VENDOR_COLOR = K.p.gold
E.CAT_LABEL = { sell = "Sell", alt = "Send to alt", keep = "Keep", review = "Review" }

-- The one-word answer for a row: "List" | "Vendor" | "Alt" | "Keep" | "Check", and its colour. -> word, colour
function E:Verdict(e)
  local cat = e and e.cat or "review"
  if cat == "sell" then
    if e.vendorIt or (e.action == "vendor") then return "Vendor", E.VENDOR_COLOR end
    return "List", E.CAT_COLOR.sell
  end
  return ({ alt = "Alt", keep = "Keep", review = "Check" })[cat] or "Check", E.CAT_COLOR[cat] or E.CAT_COLOR.review
end

-- The chip text for one recommendation: names the alt when there is one.
-- A name cut for a chip (the full label stays in the tooltip). Never cuts through a UTF-8 character.
local function short(name, n)
  name = tostring(name or "alt")
  if #name <= n then return name end
  local cut = n
  while cut > 1 and name:byte(cut + 1) and name:byte(cut + 1) >= 0x80 and name:byte(cut + 1) < 0xC0 do cut = cut - 1 end
  return name:sub(1, cut) .. "..."
end

function E:Label(action, to, rec, full)
  local cat = E.CATEGORY[action] or "review"
  if not full then to = to and short(to, 12) end
  if action == "vendor" then return "Vendor" end
  if action == "auction" then return "Auction" end
  if cat == "alt" then
    if action == "enchanter" then return "Disenchant on " .. tostring(to or "alt") end
    return "Send to " .. tostring(to or "alt")
  end
  if action == "spec" and rec then return SC.UI.Sentence(M:ActionLabel(rec)) end
  if action == "profession" and rec and rec.tool then return "Profession tool" end
  if action == "profession" then return "Use for profession" end
  if action == "equip" then return "Equip" end
  if action == "hold" then return "Marked keep" end
  if action == "quest" then return "Quest item" end
  if action == "keep" then return "Keep" end
  return "Review"
end

-- The auction-house mark of a row: separate from the recommendation. -> text, tone ("ok" | "cau"), tooltip sentence
function E:AHMark(e)
  local el = e and e.elig or {}
  if el.state == "yes" then return "Listable", "ok", "The game lets you list this on the auction house. " .. (el.why or "") end
  return "Check first", "cau", "May not be listable. " .. (el.why or "")
end

-- Why "For alts" can be empty: what Stormcall knows about your other characters. Read-only.
-- -> { known (other characters on this realm and faction), bank (name or nil), crafters (profession names with an alt), text (one sentence) }
function E:AltStatus()
  local known, bank, profs, seen = 0, nil, {}, {}
  for _, c in ipairs(M:Mailable()) do
    known = known + 1
    if (M:HasRole(c, "bank") or M:HasRole(c, "auction")) and not bank then bank = c.name end
    for _, pr in ipairs(c.professions or {}) do if pr.name and not seen[pr.name] then seen[pr.name] = true; table.insert(profs, pr.name) end end
    for _, p in ipairs(SC.Roles:ProfessionNames(c)) do if not seen[p] then seen[p] = true; table.insert(profs, p) end end
  end
  table.sort(profs)
  local text
  if known == 0 then
    text = "H3z0 UI knows no other character on this realm and faction yet. Log in on your alts once so they are remembered."
  elseif not bank and #profs == 0 then
    text = "H3z0 UI knows " .. known .. (known == 1 and " other character" or " other characters") .. " but none is marked Bank alt or Auction seller (Account tab) and none has a profession on record."
  elseif not bank then
    text = "No alt is marked Bank alt or Auction seller (Account tab), so only items for an alt's profession (" .. table.concat(profs, ", ") .. ") are sent."
  else
    text = "Items worth more at auction than at a vendor go to " .. tostring(bank) .. "; nothing in your bags qualifies right now."
  end
  return { known = known, bank = bank, crafters = profs, text = text }
end

---------------------------------------------------------------------------
-- The view
---------------------------------------------------------------------------
-- Filters: id -> which recommendation categories it shows.
E.FILTERS = {
  { id = "all", label = "All eligible", cats = nil },
  { id = "sell", label = "To sell", cats = { sell = true } },
  { id = "alt", label = "For alts", cats = { alt = true } },
  { id = "keep", label = "Keep / review", cats = { keep = true, review = true } },
}

-- One entry per item (stacks merged, each stack's size kept):
-- { itemID, link, name, icon, quality, count, stacks, stackList (largest first), bag, slot (the fullest listable stack),
--   elig = { state, why, basis }, cat, action, to, label, reason, rec, mixed (stacks got different advice), heldBack (bound stacks left out),
--   s (price suggestion), priceWhy (why there is none), total (net of all, when priced), stale }
-- Items that can't be listed at all (soulbound, quest, conjured) are not entries; they are counted in `blocked`.
-- -> entries (for the filter), counts per filter, blocked items, blocked stacks
function E:View(filterID)
  local byID, order = {}, {}
  U.ForEachBagItem(function(bag, slot, info)
    local id = info.itemID
    if not id then return end
    local count = info.stackCount or 1
    local e = byID[id]
    if not e then
      local it = U.ItemInfo(info.hyperlink or id)
      e = { itemID = id, link = info.hyperlink, name = (it and it.name) or "?", icon = info.iconFileID or (it and it.icon),
        quality = info.quality or (it and it.quality) or 1, slots = {} }
      byID[id] = e; table.insert(order, e)
    end
    -- Each stack is judged on its own, by the same advisor the Market tab uses.
    local ok, rec = pcall(M.Advise, M, info)
    if not ok then rec = nil end
    table.insert(e.slots, { bag = bag, slot = slot, count = count, rec = rec, elig = E:Check(bag, slot, info) })
  end)

  local entries, blocked, blockedStacks = {}, 0, 0
  for _, e in ipairs(order) do
    local listable = {}
    for _, sl in ipairs(e.slots) do if sl.elig.state ~= "no" then table.insert(listable, sl) end end
    if #listable == 0 then
      blocked = blocked + 1
      blockedStacks = blockedStacks + #e.slots
    else
      -- Quantity: only the stacks that can be listed count; the sizes are kept as they are.
      e.count, e.stacks, e.stackList = 0, #listable, {}
      e.heldBack = #e.slots - #listable
      local best
      for _, sl in ipairs(listable) do
        e.count = e.count + sl.count
        table.insert(e.stackList, sl.count)
        if not e.biggest or sl.count > e.biggest then e.biggest, e.bag, e.slot = sl.count, sl.bag, sl.slot end
        -- A "yes" stack outranks a "maybe" one for the item's headline.
        if not best or (sl.elig.state == "yes" and best.state ~= "yes") then best = sl.elig end
      end
      table.sort(e.stackList, function(a, b) return a > b end)
      e.elig = best
      e.kind = E:AuctionKind(e.link or e.itemID)
      e.maxStack = E:MaxStack(e.link or e.itemID)
      -- The recommendation: what most of the listable stock was given; stacks given different advice are flagged.
      local qty, val, first = {}, {}, {}
      for _, sl in ipairs(listable) do
        if sl.rec then
          local key = tostring(sl.rec.action) .. ":" .. tostring(sl.rec.to)
          qty[key] = (qty[key] or 0) + sl.count; val[key] = (val[key] or 0) + (sl.rec.value or 0); first[key] = first[key] or sl.rec
        end
      end
      local bestKey, kinds = nil, 0
      for key, q in pairs(qty) do
        kinds = kinds + 1
        if not bestKey or q > qty[bestKey] or (q == qty[bestKey] and (val[key] > val[bestKey] or (val[key] == val[bestKey] and key < bestKey))) then bestKey = key end
      end
      local rec = bestKey and first[bestKey]
      if rec then
        e.rec, e.action, e.to, e.reason = rec, rec.action, rec.to, rec.reason
        e.cat = E.CATEGORY[rec.action] or "review"
        e.value = val[bestKey]
        e.mixed = kinds > 1
      else
        e.action, e.cat, e.reason, e.value = "unknown", "review", "Item data still loading", 0
      end
      e.label = E:Label(e.action, e.to, e.rec)
      e.labelFull = E:Label(e.action, e.to, e.rec, true)
      -- The price: the same suggestion the Sell list has always made.
      local s, why = M.Sell:Suggest(e.itemID)
      e.s, e.priceWhy = s, why
      e.total = s and (s.net * e.count) or 0
      e.decision = M.Sell:Decision(e)
      -- Vendor these: what a vendor pays is the game's own figure, so this count and sum are exact (never for kept or alt items).
      local ve = SC.Price:Vendor(e.itemID) or 0
      e.vendorEach = ve
      e.vendorIt = e.cat == "sell" and ve > 0 and (e.action == "vendor" or (e.decision and e.decision.kind == "vendor")) or false
      e.stale = (s and s.conf == "stale") or false
      table.insert(entries, e)
    end
  end

  -- Order: what Stormcall suggests selling first, then alts, keep, review; priced before unpriced; best value first.
  local rank = { sell = 1, alt = 2, keep = 3, review = 4 }
  table.sort(entries, function(a, b)
    if a.cat ~= b.cat then return rank[a.cat] < rank[b.cat] end
    local pa, pb = a.s and 0 or 1, b.s and 0 or 1
    if pa ~= pb then return pa < pb end
    if (a.total or 0) ~= (b.total or 0) then return (a.total or 0) > (b.total or 0) end
    return (a.name or "") < (b.name or "")
  end)
  local counts = { all = #entries, sell = 0, alt = 0, keep = 0, vendor = 0, vendorValue = 0, list = 0, listNet = 0, listUnpriced = 0 }
  for _, e in ipairs(entries) do
    if e.vendorIt then counts.vendor = counts.vendor + 1; counts.vendorValue = counts.vendorValue + e.vendorEach * e.count end
    if e.cat == "sell" and e.s and not e.vendorIt then counts.list = counts.list + 1; counts.listNet = counts.listNet + math.max(0, e.total or 0) end
    if e.cat == "sell" and not e.s and not e.vendorIt then counts.listUnpriced = counts.listUnpriced + 1 end
    if e.cat == "sell" then counts.sell = counts.sell + 1
    elseif e.cat == "alt" then counts.alt = counts.alt + 1
    else counts.keep = counts.keep + 1 end
  end
  local out = entries
  if filterID == "list" then
    out = {}
    for _, e in ipairs(entries) do if e.cat == "sell" and e.s and not e.vendorIt then table.insert(out, e) end end
  elseif filterID == "vendor" then
    out = {}
    for _, e in ipairs(entries) do if e.vendorIt then table.insert(out, e) end end
  elseif filterID and filterID ~= "all" then
    local cats
    for _, f in ipairs(E.FILTERS) do if f.id == filterID then cats = f.cats end end
    out = {}
    for _, e in ipairs(entries) do if not cats or cats[e.cat] then table.insert(out, e) end end
  end
  return out, counts, blocked, blockedStacks
end

-- Can a merged Market row (stacks of one item with one decision) be listed? Judged stack by stack with the same Check.
-- -> "yes" | "maybe" | "no", short reason for "maybe"
function E:RowState(row)
  local best, short
  for _, sl in ipairs(row.slots or {}) do
    local ck = E:Check(sl.bag, sl.slot, sl.info)
    if ck.state == "yes" then return "yes" end
    if ck.state == "maybe" and not best then best, short = "maybe", ck.short end
  end
  return best or "no", short
end
