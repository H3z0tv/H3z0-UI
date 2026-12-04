-- Stormcall Bags: moving an item to a chosen slot, and telling the truth about where it went.
--
-- The tiles are the game's own container buttons, so dragging onto a tile
-- places the cursor item in that tile's real bag and slot (the game's
-- PickupContainerItem). In the physical "slots" view every tile IS one real
-- slot, so that is the slot you chose. This file adds:
--   * B:MoveItem(src, dst [, count]): the same move by code (pick up the
--     source, then the destination), with every refusal checked first, and
--   * a verifier: after any move, from here or by hand, the slots are read
--     again and the real outcome is reported ("placed in bag 2 slot 7
--     instead"). Nothing is ever assumed to have worked.
-- Never in combat, never with an item already on the cursor, no scripts on
-- any game frame.

local SC = H3z0UI_SB
local U = SC.U
local B = SC.Bags

B.moveText = {
  combat = "Items can't be moved during combat.",
  cursor = "Your cursor already holds something. Put it down first.",
  empty = "There is nothing in that slot to move.",
  same = "That is the same slot.",
  locked = "One of those items is locked (in use or being moved).",
  unavailable = "That slot isn't available.",
  bankclosed = "Bank slots can only be changed while you're at the banker.",
  wrongbag = "That bag only takes its own kind of item.",
  split = "A part of a stack can only go to an empty slot or the same kind of item.",
  stackfull = "That stack is already full.",
  nofree = "No room: every slot that takes this item is full.",
}

---------------------------------------------------------------------------
-- Drop diagnostics (V10): the last B.ATTEMPT_MAX drop attempts, newest last, in memory only (nothing is saved).
-- One line per attempt: mode, kind (native = the game's own drop on a tile, code = B:MoveItem), the tile's bag:slot, the item on the
-- cursor and the result. /h3z0ui bags probe prints them so a failed move can be pasted.
---------------------------------------------------------------------------
B.ATTEMPT_MAX = 20
B.attempts = B.attempts or {}
B.attemptSeq = B.attemptSeq or 0
function B:LogAttempt(a)
  B.attemptSeq = (B.attemptSeq or 0) + 1
  a.n = B.attemptSeq
  a.mode = a.mode or (B.Get and B:Get("view")) or "?"
  a.t = GetTime and GetTime() or 0
  a.combat = InCombatLockdown() and true or false
  a.open = true
  table.insert(B.attempts, a)
  while #B.attempts > B.ATTEMPT_MAX do table.remove(B.attempts, 1) end
  B.lastAttempt = a
  return a
end
function B:AttemptLines(n)
  local out, from = {}, math.max(1, #B.attempts - (n or 10) + 1)
  for i = from, #B.attempts do
    local a = B.attempts[i]
    out[#out + 1] = string.format("#%d %s %s tile=%s cursor=%s%s -> %s", a.n, a.mode or "?", a.kind or "?",
      a.tile and (a.tile[1] .. ":" .. a.tile[2]) or "none", tostring(a.cursor or "none"),
      a.src and (" from=" .. a.src[1] .. ":" .. a.src[2]) or "",
      (a.result or "pending") .. (a.class and (" [" .. a.class .. (a.at and (" at " .. a.at[1] .. ":" .. a.at[2]) or "") .. "]") or "") .. (a.combat and " (combat)" or ""))
  end
  return out
end
local function attemptResult(a, r) if a and (a.result == nil or a.result:find("^drop received")) then a.result = r end end
-- Where a verified outcome is written: the open attempt, or (when the game's own drop was verified before the tile's hook logged it,
-- which the inventory event can do) a holding place the next attempt adopts.
local function sink()
  local la = B.lastAttempt
  if la and la.open then return la end
  local o = B.orphan
  if not o or o.seq ~= (B.attemptSeq or 0) then o = { seq = B.attemptSeq or 0 }; B.orphan = o end
  return o
end

-- The most one stack of this item holds (nil: unknown).
local function stackMax(link)
  local g = link and ((C_Item and C_Item.GetItemInfo) or GetItemInfo)
  if not g then return nil end
  local r = { pcall(g, link) }
  return U.Num(r[9])   -- (ok, name, link, quality, ilvl, req, type, subtype, stackCount)
end

local function look(bag, slot)
  local i = U.Safe(C_Container.GetContainerItemInfo, bag, slot)
  if i and i.itemID then return { id = i.itemID, count = i.stackCount or 1, locked = i.isLocked and true or false, link = i.hyperlink } end
  return nil
end
B.Look = look

function B:IsBankBag(bag)
  for _, b in ipairs(B.BANKTABS) do if b == bag then return true end end
  return false
end

local function band(a, b)
  local r, bit = 0, 1
  a, b = math.floor(a or 0), math.floor(b or 0)
  while a > 0 and b > 0 do
    if a % 2 == 1 and b % 2 == 1 then r = r + bit end
    a, b, bit = math.floor(a / 2), math.floor(b / 2), bit * 2
  end
  return r
end

-- Does the bag take this item? Unknown answers count as yes (the game decides).
local function takes(bag, link)
  if not (C_Container.GetContainerNumFreeSlots and bag ~= B.KEYRING and link) then return true end
  local _, fam = U.Safe(C_Container.GetContainerNumFreeSlots, bag)
  fam = U.Num(fam) or 0
  if fam == 0 then return true end
  local fn = (C_Item and C_Item.GetItemFamily) or GetItemFamily
  local item = fn and U.Num(U.Safe(fn, link))
  if item == nil then return true end
  return band(item, fam) ~= 0
end

local function cursorFull()
  return GetCursorInfo and GetCursorInfo() ~= nil
end

-- src, dst = { bag, slot }; count = part of the stack (nil: all). -> true | false, reason key
function B:CheckMove(src, dst, count)
  if InCombatLockdown() then return false, "combat" end
  if type(src) ~= "table" or type(dst) ~= "table" then return false, "unavailable" end
  if src[1] == dst[1] and src[2] == dst[2] then return false, "same" end
  if cursorFull() then return false, "cursor" end
  local a = look(src[1], src[2])
  if not a then return false, "empty" end
  for _, p in ipairs({ src, dst }) do
    local n = U.Num(U.Safe(C_Container.GetContainerNumSlots, p[1])) or 0
    if n == 0 or p[2] < 1 or p[2] > n then return false, "unavailable" end
    if B:IsBankBag(p[1]) and not B.bankOpen then return false, "bankclosed" end
  end
  local b = look(dst[1], dst[2])
  if a.locked or (b and b.locked) then return false, "locked" end
  if not takes(dst[1], a.link) then return false, "wrongbag" end
  if b and not takes(src[1], b.link) and not (count and count < a.count) then return false, "wrongbag" end
  if count and count < a.count and b and b.id ~= a.id then return false, "split" end
  if b and b.id == a.id then
    local m = stackMax(a.link)
    if m and m > 1 and b.count >= m then return false, "stackfull" end
  end
  return true
end

-- What every slot holds now, to tell a placement from a shuffle afterwards.
function B:SlotMap()
  local map = {}
  for _, bank in ipairs({ false, true }) do
    if not bank or B.bankOpen then
      for _, bag in ipairs(B:BagList(bank)) do
        local n = U.Num(U.Safe(C_Container.GetContainerNumSlots, bag)) or 0
        for s = 1, n do local i = look(bag, s); if i then map[bag .. ":" .. s] = i.id .. "x" .. i.count end end
      end
    end
  end
  return map
end

local function where(bag, slot) return B:BagName(bag, B:IsBankBag(bag)) .. ", slot " .. slot end

-- Read the slots again and say what really happened.
-- m = { src, dst, id, count (moved), srcBefore, dstBefore, snap, name }
-- -> { state = "ok" | "elsewhere" | "failed", text, at = { bag, slot } }
function B:Verify(m)
  local d, s = look(m.dst[1], m.dst[2]), look(m.src[1], m.src[2])
  local name = m.name or "The item"
  local placed = d and d.id == m.id and (not m.dstBefore or m.dstBefore.id ~= m.id or d.count > m.dstBefore.count)
  if placed then
    if m.dstBefore and m.dstBefore.id ~= m.id and not (s and s.id == m.dstBefore.id) then
      return { state = "elsewhere", at = m.dst, text = name .. " is in " .. where(m.dst[1], m.dst[2]) .. ", but the item it replaced did not go back to " .. where(m.src[1], m.src[2]) .. "." }
    end
    return { state = "ok", at = m.dst, text = name .. " is in " .. where(m.dst[1], m.dst[2]) .. "." }
  end
  local unchanged = s and s.id == m.id and s.count == (m.srcBefore and m.srcBefore.count or s.count)
  if unchanged then
    return { state = "failed", at = m.src, text = "Nothing moved: " .. name .. " is still in " .. where(m.src[1], m.src[2]) .. "." }
  end
  -- It left, and it is not where it was sent: find it.
  for _, bank in ipairs({ false, true }) do
    if not bank or B.bankOpen then
      for _, bag in ipairs(B:BagList(bank)) do
        local n = U.Num(U.Safe(C_Container.GetContainerNumSlots, bag)) or 0
        for slot = 1, n do
          local i = look(bag, slot)
          if i and i.id == m.id and (m.snap or {})[bag .. ":" .. slot] ~= i.id .. "x" .. i.count then
            return { state = "elsewhere", at = { bag, slot }, text = "The game put " .. name .. " in " .. where(bag, slot) .. ", not where you dropped it." }
          end
        end
      end
    end
  end
  -- (live report 2026-11-14: "Shiny Red Apple did not arrive in Red Linen Bag, slot 4" for an item that had moved) the slots can read
  -- empty for a moment while the game settles a move: say nothing yet, look again shortly (ReportMove), and only then call it failed.
  return { state = "failed", recheck = (not m.rechecked) and m or nil, text = name .. " did not arrive in " .. where(m.dst[1], m.dst[2]) .. "." }
end

-- Show the outcome (footer note for a few seconds; chat when it isn't what was asked).
function B:ReportMove(r)
  if r and r.recheck and C_Timer and C_Timer.After then
    local m = r.recheck
    m.rechecked = true
    C_Timer.After(0.8, function() B:ReportMove(B:Verify(m)) end)
    return
  end
  B.lastMove = r
  r.at_time = GetTime and GetTime() or 0
  B.moveNote = { text = r.text, state = r.state, untilT = (GetTime and GetTime() or 0) + 7 }
  local sk = sink()
  if sk.result == nil or sk.result:find("^drop received") then
    sk.result = tostring(r.state) .. ": " .. tostring(r.text)
    if r.at then sk.at = { r.at[1], r.at[2] } end
  end
  sk.open = false
  if r.flash and B.FlashTarget then B:FlashTarget(r.flash, r.state) end
  if r.state ~= "ok" and r.text and r.text ~= "" then SC:Print(r.text) end
  SC:Fire("SC_BAGS_MOVED", r)
  B:Refresh()
  if C_Timer and C_Timer.After then C_Timer.After(7.2, function() B:Refresh() end) end
  return r
end

-- Move an item (or a part of a stack) to a chosen slot. Returns true when the
-- two calls were made; the real result arrives through B:Verify (SC_BAGS_MOVED).
function B:MoveItem(src, dst, count)
  local ok, why = B:CheckMove(src, dst, count)
  local held = type(src) == "table" and look(src[1], src[2]) or nil
  B:LogAttempt({ kind = "code", tile = type(dst) == "table" and { dst[1], dst[2] } or nil, src = type(src) == "table" and { src[1], src[2] } or nil, cursor = held and held.id or nil })
  if not ok then
    local r = { state = "refused", reason = why, text = B.moveText[why] or "That move isn't possible." }
    B:ReportMove(r)
    return false, why
  end
  local a, b = look(src[1], src[2]), look(dst[1], dst[2])
  local ii = a.link and U.ItemInfo(a.link)
  local moved = (count and count < a.count) and count or a.count
  local m = { src = { src[1], src[2] }, dst = { dst[1], dst[2] }, id = a.id, count = moved, srcBefore = a, dstBefore = b, snap = B:SlotMap(), name = ii and ii.name }
  if moved < a.count then C_Container.SplitContainerItem(src[1], src[2], moved) else C_Container.PickupContainerItem(src[1], src[2]) end
  -- The first call must have put the item on the cursor; otherwise the second call would pick up the DESTINATION item. Stop instead.
  if not cursorFull() or InCombatLockdown() then
    local r = { state = "failed", text = "Nothing moved: the game did not pick up the item." .. (InCombatLockdown() and " (Combat started.)" or "") }
    B:ReportMove(r)
    return false, "pickup"
  end
  C_Container.PickupContainerItem(dst[1], dst[2])
  -- A swap leaves the old destination item on the cursor: it goes into the vacated source slot.
  if cursorFull() and b then C_Container.PickupContainerItem(src[1], src[2]) end
  -- Still holding the moved item (the game refused the slot): put it down where it came from.
  if cursorFull() and not b then if ClearCursor then ClearCursor() end end
  B.pending = m
  local function settle()
    if B.pending ~= m then return end
    B.pending = nil
    B:ReportMove(B:Verify(m))
  end
  m.settle = settle
  if C_Timer and C_Timer.After then C_Timer.After(0.6, settle) else settle() end
  return true
end

-- The one pick-up call of the drop safety net (B:DropCheck below decides when; the call itself lives here with the other item moves).
-- Only for a tile that stands for one real slot, out of combat, with the cursor holding an item.
function B:PlaceHeld(where)
  if InCombatLockdown() or type(where) ~= "table" or not cursorFull() then return false end
  C_Container.PickupContainerItem(where[1], where[2])
  return true
end

---------------------------------------------------------------------------
-- The drop safety net and its circuit breaker (B:DropCheck; Buttons.lua calls it when a tile gets a drop).
--
-- Slots view: every tile IS one real (bag, slot), so a drop on it must land in that slot. Categories views: item tiles are also
-- real slots (dropping swaps with that slot, the game's own rule), but the "Free space" tiles are VIRTUAL: they stand for the first
-- free slots overall, so a drop there lands in the free slot the tile points at, never in a position of your choosing (Slots view does that).
-- The game's own button normally places the item. Only when, a good while after the drop, the SAME item is still on the cursor, the
-- slot is unchanged, the pointer is still on the tile and the slot can take the item, does this make the single pick-up call itself,
-- then reads every slot again.
-- Anything unexpected switches the fallback off for the rest of the session (a plain session flag; nothing saved is touched):
--   the item did not arrive in an EMPTY slot, it landed somewhere else, more slots changed than one move explains, the cursor holds
--   something it should not, an error was raised, or two verifications in a row failed.
-- After that only the game's own drop is left, which is what every player had before. The Bags options show it and turn it back on.
---------------------------------------------------------------------------
B.drop = B.drop or {}
for k, v in pairs({ normal = 0, fallback = 0, fallbackOk = 0, fallbackFail = 0, skipped = 0, refused = 0, streak = 0, last = "none" }) do
  if B.drop[k] == nil then B.drop[k] = v end
end
B.DROP_SOFT_LIMIT = 2          -- failures in a row, in a slot that could legitimately refuse, before the fallback is paused
B.waiters = B.waiters or {}

function B:DropFallbackOn() return B:Get("dropFallback") ~= false and not B.drop.tripped end

function B:DropTrip(reason)
  local D = B.drop
  if D.tripped then return end
  D.tripped = reason
  D.last = "fallback paused: " .. reason
  SC:Print("Bags: drop help is paused for this session (" .. reason .. "). Items still drop with the game's own click. Switch it off and on again in the Bags options to retry.")
  B.moveNote = { text = "Drop help paused: " .. reason, state = "failed", untilT = (GetTime and GetTime() or 0) + 7 }
  SC:Fire("SC_BAGS_DROPPAUSED", reason)
end

function B:DropReset()
  B.drop.tripped, B.drop.streak = nil, 0
  B.drop.last = "drop help on"
end

-- Why the destination cannot take the item held right now (nil: nothing known against it).
function B:DropRefusal(where, link)
  local n = U.Num(U.Safe(C_Container.GetContainerNumSlots, where[1])) or 0
  if n == 0 or where[2] < 1 or where[2] > n then return "unavailable" end
  if B:IsBankBag(where[1]) and not B.bankOpen then return "bankclosed" end
  local d = look(where[1], where[2])
  if d and d.locked then return "locked" end
  if not takes(where[1], link) then return "wrongbag" end
end


-- Run fn when the inventory reports a change (BAG_UPDATE_DELAYED / ITEM_LOCK_CHANGED), or at the latest after `delay` seconds.
-- fn(timedOut) returns true when it is finished; at the timeout it is always finished. An error pauses the fallback.
local function await(delay, fn)
  local w = { done = false }
  w.run = function(timedOut)
    if w.done then return end
    local ok, fin = pcall(fn, timedOut)
    if not ok then w.done = true; B.waiters[w] = nil; B.fixing = nil; B:DropTrip("an error: " .. tostring(fin):sub(1, 60)); return end
    if fin or timedOut then w.done = true; B.waiters[w] = nil end
  end
  B.waiters[w] = true
  if C_Timer and C_Timer.After then C_Timer.After(delay, function() w.run(true) end) else w.run(true) end
end
local function poke()
  local list = {}
  for w in pairs(B.waiters) do list[#list + 1] = w end
  for _, w in ipairs(list) do w.run(false) end
end

local function heldInfo()
  if not GetCursorInfo then return nil end
  local k, id, link = GetCursorInfo()
  if k == "item" then return id, link end
end
local function sigOf(where) local i = look(where[1], where[2]); return i and (i.id .. "x" .. i.count) or "empty" end
local function diff(a, b)
  local out, n = {}, 0
  for k, v in pairs(b) do if a[k] ~= v then out[k] = true; n = n + 1 end end
  for k in pairs(a) do if b[k] ~= a[k] and not out[k] then out[k] = true; n = n + 1 end end
  return out, n
end

---------------------------------------------------------------------------
-- Where did it REALLY go? (V7). "The cursor emptied" or "the game accepted it" proves nothing about the slot, so every drop
-- is checked against what the slots hold afterwards, using only item ids and counts (nothing else is read or kept):
--   asIntended  the item is in the slot the tile stands for       swapped   it replaced the item there, which went to the source slot
--   stacked     it joined a stack of the same item there          elsewhere it ended in another slot (where is recorded)
--   refused     nothing changed                                   unknown   something changed that none of the above explains
-- Looked at twice: when the inventory reports the change, and again 1.5 s later once it has settled (drifted = the two differ).
-- Session only. Counters in B.track, the last few non-matching drops in B.trackRing (itemID, count, view, intended, observed).
---------------------------------------------------------------------------
B.track = B.track or {}
for k, v in pairs({ drops = 0, asIntended = 0, swapped = 0, stacked = 0, elsewhere = 0, refused = 0, unknown = 0, drifted = 0, virtual = 0, mapOk = 0, mapBad = 0, last = "none" }) do
  if B.track[k] == nil then B.track[k] = v end
end
B.trackRing = B.trackRing or {}
B.TRACK_RING_MAX = 8
B.TRACK_SETTLE = 1.5

local function parseSig(sig)
  if not sig then return nil end
  local i, c = sig:match("^(%d+)x(%d+)$")
  return tonumber(i), tonumber(c)
end

-- m = { dst = { bag, slot }, src = { bag, slot } | nil, id, snap (the slot map BEFORE) }; after = B:SlotMap(). -> class, at
function B:DropOutcome(m, after)
  local before = m.snap or {}
  local dk = m.dst[1] .. ":" .. m.dst[2]
  local sk = m.src and (m.src[1] .. ":" .. m.src[2]) or nil
  local changed, n = diff(before, after)
  if n == 0 then return "refused" end
  local bid, bc = parseSig(before[dk])
  local aid, ac = parseSig(after[dk])
  if aid == m.id and not (bid == m.id and ac <= bc) then
    if bid == nil then return "asIntended", m.dst end
    if bid == m.id then return "stacked", m.dst end
    local sid = sk and parseSig(after[sk])
    if sid == bid then return "swapped", m.dst end
    local held = GetCursorInfo and select(2, GetCursorInfo())
    if held == bid then return "swapped", m.dst end   -- the real game: the item that was there is now on the cursor
    return "unknown", m.dst
  end
  for k in pairs(changed) do
    if k ~= dk and k ~= sk then
      local i = parseSig(after[k])
      if i == m.id then
        local b, sl = k:match("^(-?%d+):(%d+)$")
        return "elsewhere", { tonumber(b), tonumber(sl) }
      end
    end
  end
  return "unknown"
end

local function ringAdd(m, class, at, first)
  local R = B.trackRing
  local ii = m.id
  R[#R + 1] = { id = ii, count = m.count, view = m.view, intended = { m.dst[1], m.dst[2] }, observed = at and { at[1], at[2] } or nil, class = class, first = first, virtual = m.virtual and true or false }
  while #R > B.TRACK_RING_MAX do table.remove(R, 1) end
end

-- Record one drop: first look now, a second after the inventory has settled.
function B:TrackDrop(m)
  local T = B.track
  m.view = m.view or B:Get("view")
  T.drops = T.drops + 1
  if m.virtual then T.virtual = T.virtual + 1 end
  local c1, at1 = B:DropOutcome(m, B:SlotMap())
  T[c1] = T[c1] + 1
  T.last = c1 .. (at1 and (" bag " .. at1[1] .. " slot " .. at1[2]) or "")
  m.first = c1
  local la = sink()
  if not la.class then la.class = c1; la.at = at1 and { at1[1], at1[2] } or nil end
  local function again()
    local c2, at2 = B:DropOutcome(m, B:SlotMap())
    if c2 ~= c1 and la then la.class = c2; la.at = at2 and { at2[1], at2[2] } or la.at end
    if c2 ~= c1 then T[c1] = math.max(0, T[c1] - 1); T[c2] = T[c2] + 1; T.drifted = T.drifted + 1; T.last = c2 .. (at2 and (" bag " .. at2[1] .. " slot " .. at2[2]) or "") .. " (was " .. c1 .. ")" end
    if c2 == "elsewhere" or c2 == "unknown" or c2 == "refused" or (c2 ~= c1) then ringAdd(m, c2, at2, c1) end
  end
  if C_Timer and C_Timer.After then C_Timer.After(B.TRACK_SETTLE, again) else again() end
  return c1, at1
end

-- Is this tile really the (bag, slot) it claims to be? The game's own button reads its bag from its parent's ID and its slot from its own.
function B:CheckTileMap(tile)
  local where = rawget(tile, "where")
  if not where or tile.plain then return nil end
  local par = tile.GetParent and tile:GetParent()
  local bag, slot = par and par.GetID and par:GetID(), tile.GetID and tile:GetID()
  if type(bag) ~= "number" or type(slot) ~= "number" then return nil end   -- not readable here: say nothing
  local ok = bag == where[1] and slot == where[2]
  local T = B.track
  if ok then T.mapOk = T.mapOk + 1 else
    T.mapBad = T.mapBad + 1
    local R = B.trackRing
    R[#R + 1] = { class = "tile-mapping", intended = { where[1], where[2] }, observed = { bag, slot }, view = B:Get("view") }
    while #R > B.TRACK_RING_MAX do table.remove(R, 1) end
  end
  return ok
end

-- The text added to the /h3z0ui probe bags line (the existing fields stay where they are).
function B:ProbeExtra()
  local T = B.track
  local r = B.trackRing[#B.trackRing]
  return string.format(" attempts=%d landed: intended=%d elsewhere=%d swapped=%d stacked=%d refused=%d unknown=%d drifted=%d virtualTile=%d tileMap=%d/%d%s last=%s",
    #B.attempts, T.asIntended, T.elsewhere, T.swapped, T.stacked, T.refused, T.unknown, T.drifted, T.virtual, T.mapOk, T.mapOk + T.mapBad,
    r and (" lastMismatch=" .. tostring(r.class) .. "@" .. (r.intended and (r.intended[1] .. ":" .. r.intended[2]) or "?") .. ">" .. (r.observed and (r.observed[1] .. ":" .. r.observed[2]) or "?")) or "", T.last)
end

-- A drop happened on `tile` (a Stormcall tile standing for one real slot).
function B:DropCheck(tile)
  local D = B.drop
  local tw = rawget(tile, "where")
  local att = B:LogAttempt({ kind = "native", tile = tw and { tw[1], tw[2] } or nil, cursor = tile.sc and tile.sc.cur or nil, result = "drop received" })
  local o = B.orphan
  if o and o.seq == att.n - 1 then
    B.orphan = nil
    if o.result then att.result = o.result end
    att.class, att.at, att.open = o.class, o.at, (o.result == nil)
  end
  if InCombatLockdown() then att.result = "combat: left to the game, not verified"; return end
  B:CheckTileMap(tile)
  local where, id = rawget(tile, "where"), tile.sc.cur
  if not (where and id) or B.pending or B.fixing then return end
  if not B:DropFallbackOn() then return end
  local sig, stamp = sigOf(where), (GetTime and GetTime() or 0)
  B.fixing = stamp
  B.hoverWhere = where                      -- (the drop happened on this tile: the pointer is here; leaving it before the check cancels)
  local function release() if B.fixing == stamp then B.fixing = nil end end
  -- Phase 1: wait (inventory events, then a short timeout) to see whether the game placed the item itself.
  await(0.45, function(timedOut)
    if B.fixing ~= stamp then return true end
    if InCombatLockdown() then release(); D.skipped = D.skipped + 1; D.last = "combat: left alone"; return true end
    local h, link = heldInfo()
    if h ~= id then release(); D.normal = D.normal + 1; D.last = "game placed it (cursor empty or changed)"; attemptResult(att, "drop received: " .. D.last); return true end
    if sigOf(where) ~= sig then release(); D.normal = D.normal + 1; D.last = "game placed it (slot changed)"; attemptResult(att, "drop received: " .. D.last); return true end
    if not timedOut then return false end
    release()
    -- Still the same item on the cursor and the slot unchanged. Is it still meant for this tile, and can the slot take it?
    local hw = B.hoverWhere
    if not (hw and hw[1] == where[1] and hw[2] == where[2]) then D.skipped = D.skipped + 1; D.last = "pointer left the tile: left alone"; attemptResult(att, D.last); return true end
    if B.pending then D.skipped = D.skipped + 1; D.last = "a move is in progress: left alone"; return true end
    local why = B:DropRefusal(where, link)
    if why then
      D.refused = D.refused + 1; D.last = "refused: " .. why; attemptResult(att, D.last); att.class = "refused"
      B.moveNote = { text = B.moveText[why] or "That slot can't take it.", state = "refused", untilT = (GetTime and GetTime() or 0) + 5 }
      B:Refresh()
      return true
    end
    -- Phase 2: the single fallback call, then verify against a fresh read of every slot.
    local before, dstBefore = B:SlotMap(), look(where[1], where[2])
    D.fallback = D.fallback + 1
    local ok, placed = pcall(B.PlaceHeld, B, where)
    if not ok then D.fallbackFail = D.fallbackFail + 1; B:DropTrip("an error: " .. tostring(placed):sub(1, 60)); return true end
    if not placed then D.fallback = D.fallback - 1; D.skipped = D.skipped + 1; D.last = "nothing to place: left alone"; return true end
    local key = where[1] .. ":" .. where[2]
    await(0.6, function(late)
      local changed, n = diff(before, B:SlotMap())
      local hid = heldInfo()
      -- one move changes the destination and at most the source slot; the cursor is empty, or holds what was swapped out / a stack remainder
      local cursorOk = hid == nil or (dstBefore and hid == dstBefore.id) or hid == id
      if changed[key] and n <= 2 and cursorOk then
        D.fallbackOk = D.fallbackOk + 1; D.streak = 0
        D.last = "fallback placed it in bag " .. where[1] .. " slot " .. where[2]; attemptResult(att, D.last)
        B:Refresh()
        return true
      end
      if not late then return false end                    -- wait for the inventory before judging anything but a clean success
      B:Refresh()
      if changed[key] then
        D.fallbackOk = D.fallbackOk + 1
        if n > 2 then B:DropTrip(n .. " slots changed from one drop") else B:DropTrip("the cursor holds something unexpected afterwards") end
        return true
      end
      D.fallbackFail = D.fallbackFail + 1
      if n > 0 then B:DropTrip("the item landed in another slot"); return true end
      D.last = "fallback did not change bag " .. where[1] .. " slot " .. where[2] .. ": item returned"; attemptResult(att, D.last)
      if heldInfo() == id and ClearCursor and not InCombatLockdown() then ClearCursor() end
      D.streak = D.streak + 1
      -- an empty slot that takes the item must work; an occupied one can legitimately refuse (a split stack onto another item, a full stack)
      if not dstBefore then B:DropTrip("it did not place the item in an empty slot")
      elseif D.streak >= B.DROP_SOFT_LIMIT then B:DropTrip(D.streak .. " failed drops in a row") end
      return true
    end)
    return true
  end)
end

---------------------------------------------------------------------------
-- Drops made by hand: the tile under the pointer is where it was meant to go.
---------------------------------------------------------------------------
-- (B.hoverWhere is kept by the tiles' existing enter/leave hooks.)
local function onLock(_, bag, slot)
  if InCombatLockdown() or type(bag) ~= "number" or type(slot) ~= "number" then return end
  if B.pending then return end
  local n = B.native
  if n and n.dropAt and cursorFull() then n = nil; B.native = nil end   -- a new pick-up: the last one ended without a change
  if not n then
    if cursorFull() then
      local i = look(bag, slot)
      if i and i.locked then
        local ii = i.link and U.ItemInfo(i.link)
        B.native = { src = { bag, slot }, id = i.id, count = i.count, srcBefore = i, snap = B:SlotMap(), name = ii and ii.name }
      end
    end
    return
  end
  if not cursorFull() and not n.dropAt then n.dropAt = B.hoverWhere end
end
local function onSettle()
  local n = B.native
  if not n or InCombatLockdown() then return end
  -- A swap in the real game: the item that was in the destination is now ON THE CURSOR. The drop is complete (and verifiable) now;
  -- the displaced item becomes the next pick-up, tracked from this slot.
  local swapHeld
  if cursorFull() then
    local hid = heldInfo()
    local hw = B.hoverWhere
    local d = hw and look(hw[1], hw[2])
    if hid and hid ~= n.id and d and d.id == n.id and not (hw[1] == n.src[1] and hw[2] == n.src[2]) then swapHeld = { id = hid, dst = hw }; n.dropAt = hw
    else return end
  end
  B.native = nil
  local after, changed = B:SlotMap(), false
  for k, v in pairs(after) do if n.snap[k] ~= v then changed = true break end end
  if not changed then for k, v in pairs(n.snap) do if after[k] ~= v then changed = true break end end end
  if not changed then return end                                  -- picked up and put back, or cancelled
  local dst = n.dropAt or B.hoverWhere
  if not dst or (dst[1] == n.src[1] and dst[2] == n.src[2]) then return end
  local key = dst[1] .. ":" .. dst[2]
  local before = n.snap[key]
  if before then local id, c = before:match("^(%d+)x(%d+)$"); n.dstBefore = { id = tonumber(id), count = tonumber(c) } end
  n.dst = dst
  local r = B:Verify(n)
  local view = B:Get("view")
  local virtual = view ~= "slots" and view ~= "grid"
  n.virtual = virtual
  local cls, cat = B:TrackDrop(n)
  r.flash = dst
  -- Short, per-outcome toast from the verified class (what happened, and where).
  do
    local nm = n.name or "The item"
    local w = where(dst[1], dst[2])
    local tail = virtual and " (grouped view)" or ""
    if cls == "asIntended" then r.text = nm .. " placed in " .. w .. "." .. tail; r.state = "ok"
    elseif cls == "stacked" then r.text = nm .. " stacked in " .. w .. "." .. tail; r.state = "ok"
    elseif cls == "swapped" then
      r.text = nm .. " swapped with the item in " .. w .. "." .. tail .. ((GetCursorInfo and GetCursorInfo()) and " The other item is on your cursor." or ""); r.state = "ok"
    elseif cls == "elsewhere" and cat then r.text = nm .. " went to " .. where(cat[1], cat[2]) .. ", not where you dropped it (" .. w .. ")."; r.state = "elsewhere"; r.flash = cat
    end
  end
  -- Categories views: a Free space tile is virtual (the first free slots, not a position you chose). Always say where it went.
  if virtual and B.hoverVirtual and B.hoverVirtual.w[1] == dst[1] and B.hoverVirtual.w[2] == dst[2] and r.state ~= "failed" then
    local name = n.name or "The item"
    r.text = name .. " went to " .. where(dst[1], dst[2]) .. ", the first free slot. This view can't place an item at a position you choose; Grid and Exact slots do."
  end
  B:ReportMove(r)
  if swapHeld then
    local ii = U.ItemInfo(swapHeld.id)
    B.native = { src = { swapHeld.dst[1], swapHeld.dst[2] }, id = swapHeld.id, count = 1, snap = B:SlotMap(), name = ii and ii.name }
  end
end
SC:On("ITEM_LOCK_CHANGED", function(...) onLock(...); poke() end)
SC:On("BAG_UPDATE_DELAYED", function() poke(); if B.pending then local p = B.pending; if p.settle then p.settle() end else onSettle() end end)
-- Picked up and put back / thrown away: forget it.
SC:On("CURSOR_CHANGED", function() if B.native and not cursorFull() then B.native.dropAt = B.native.dropAt or B.hoverWhere end end)
