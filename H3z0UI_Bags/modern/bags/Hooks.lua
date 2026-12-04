-- Stormcall Bags: opening with your bag keys, events, sorting, selling,
-- the bank, other characters, the "you have" tooltip line, /h3z0ui bags.

local SC = H3z0UI_SB
local U = SC.U
local B = SC.Bags

---------------------------------------------------------------------------
-- Replacing the default bags: Blizzard's open and toggle functions are
-- post-hooked (never overwritten), and Blizzard's bag frames are parented
-- to a hidden frame while ours is on, as Baganator and BetterBags do.
-- Blizzard's bank window is never shown, hidden, reparented or scripted:
-- doing so is reported to taint right-click use (docs/research/BAGS_RESEARCH.md).
-- It stays "shown" for the client's own bank logic; only its look is
-- changed (alpha and scale of the frame itself, out of combat), see
-- B:SuppressBlizzardBank below.
---------------------------------------------------------------------------
B.blizzardFrames = { "ContainerFrameCombinedBags" }
for i = 1, 6 do table.insert(B.blizzardFrames, "ContainerFrame" .. i) end

-- On: its own setting, and not suspended from the Addons page. B.live is
-- what's actually applied: Blizzard's bag frames can only be moved out of
-- combat, so a change made in combat waits for it to end.
function B:Enabled() return B:Get("enabled") ~= false and not SC:ModuleSuspended("H3z0UISB_Bags") end

function B:HideBlizzard()
  if not B:Enabled() or InCombatLockdown() then return end
  -- Switch bagsReparent (SC.Diag): read once at startup; off = the game's bag frames are never reparented.
  if not SC.Diag:Allowed("bagsReparent") then return end
  SC.Diag:Registered("bagsReparent", "ContainerFrame reparent")
  B.hidden = B.hidden or CreateFrame("Frame")
  B.hidden:Hide()
  for _, name in ipairs(B.blizzardFrames) do
    local f = _G[name]
    if f and f.SetParent and f.GetParent and f:GetParent() ~= B.hidden then
      B.origParent = B.origParent or {}
      B.origParent[name] = f:GetParent()
      f:SetParent(B.hidden)
    end
  end
end

-- Give Blizzard's bags back (when you turn Stormcall Bags off).
function B:RestoreBlizzard()
  if InCombatLockdown() then return false end
  if not B.origParent then return true end     -- nothing was reparented (the switch bagsReparent is off, or nothing to give back)
  for name, p in pairs(B.origParent or {}) do
    local f = _G[name]
    if f and f.SetParent then f:SetParent(p or UIParent) end
  end
  B.origParent = nil
  return true
end
-- Bring the bags in line with B:Enabled(): ours, or Blizzard's. Our
-- windows hold secure item buttons, so neither side changes in combat.
function B:ApplyRunning()
  if InCombatLockdown() then B.applyAfterCombat = true return false end
  B.applyAfterCombat = nil
  if B:Enabled() then
    B.live = true; B:HideBlizzard()
    if B.bankOpen then B:ApplyBankView() end
  else
    B.live = false; B:Hide(); B:HideWindow("bank"); B:RestoreBlizzard(); B:RestoreBlizzardBank()
  end
  return true
end

---------------------------------------------------------------------------
-- Blizzard's bank window. At the banker Stormcall's Bank window replaces
-- it. The frame stays shown (the client's bank logic, the purchase button
-- and ending the interaction depend on it); only its look changes, on the
-- frame itself: fully transparent and shrunk so its item buttons cannot
-- catch clicks. Never in combat, never BankPanel, never Show/Hide.
---------------------------------------------------------------------------
B.NATIVE_SCALE = 0.001
function B:SuppressBlizzardBank()
  local f = _G.BankFrame
  if not (f and f.SetAlpha and f.SetScale) then return false end
  if B.bankSuppressed then return true end
  if InCombatLockdown() then B.bankLookAfterCombat = true return false end
  B.bankOrig = { alpha = f.GetAlpha and f:GetAlpha() or 1, scale = f.GetScale and f:GetScale() or 1 }
  f:SetAlpha(0); f:SetScale(B.NATIVE_SCALE)
  B.bankSuppressed = true
  return true
end
function B:RestoreBlizzardBank()
  B.bankLookAfterCombat = nil
  if not B.bankSuppressed then return true end
  if InCombatLockdown() then B.bankLookAfterCombat = true return false end
  local f = _G.BankFrame
  local o = B.bankOrig or {}
  if f and f.SetAlpha then f:SetAlpha(o.alpha or 1); f:SetScale(o.scale or 1) end
  B.bankOrig, B.bankSuppressed = nil, nil
  return true
end

-- Which bank you see at the banker: "stormcall" (default) or "blizzard"
-- (the option, or the button on the Bank window for this visit).
function B:BankMode()
  if not B.live then return "blizzard" end
  return B.bankView or (B:Get("blizzardBank") and "blizzard" or "stormcall")
end
-- Bring the bank interface in line with the mode while the banker is open.
function B:ApplyBankView()
  if not (B.bankOpen and B.live) then return end
  if B:BankMode() == "stormcall" then
    B:SuppressBlizzardBank()
    B:ShowWindow("bank")
  else
    B:RestoreBlizzardBank()
    B:HideWindow("bank")
  end
end
-- The Bank window's "Blizzard bank" button: this visit only.
function B:UseBlizzardBank()
  B.bankView = "blizzard"
  if not B:RestoreBlizzardBank() then SC:Print("The game's bank window appears when combat ends.") end
  B:HideWindow("bank")
end
SC:Listen("SC_BAGS_CHANGED", function(k)
  if k == "enabled" then B:ApplyRunning()
  elseif k == "blizzardBank" then B.bankView = nil; B:ApplyBankView() end
end)
SC:On("PLAYER_REGEN_ENABLED", function()
  if B.bankLookAfterCombat then
    B.bankLookAfterCombat = nil
    if B.bankOpen and B:BankMode() == "stormcall" then B:SuppressBlizzardBank() else B:RestoreBlizzardBank() end
  end
  if B.applyAfterCombat then B:ApplyRunning(); if SC.Addons and SC.Addons.page and SC.Addons.page.refreshAll then SC.Addons.page.refreshAll() end end
end)

local function hook(name, fn)
  if type(_G[name]) == "function" and hooksecurefunc then hooksecurefunc(name, fn) return true end
  return false
end

SC:OnReady(function()
  -- First ever run (no bag settings, no saved inventories): the physical Slots view, the layout every other game's bags have.
  -- Anyone who already has settings or saved inventories keeps what they have (sections unless they chose otherwise).
  if SC.db then
    local own = type(SC.db.bags) == "table" and next(SC.db.bags) ~= nil
    local inv = type(SC.db.inventories) == "table" and next(SC.db.inventories) ~= nil
    if not own and not inv then SC.db.bags = { view = "slots" } end
  end
  B.live = B:Enabled()
  B:HideBlizzard()
  B.hooked = {}
  -- One key press reaches several of these: ToggleAllBags (your B key)
  -- calls ToggleBag for every bag, OpenAllBags calls OpenBag for each. Each
  -- used to toggle (and redraw) the window again, so whether B opened the
  -- bags depended on how many bags you carry, and it lagged. Now all the
  -- calls of one frame collapse into one action, applied once: an explicit
  -- open or close wins over toggles, and many toggles count as one.
  local intent
  local function apply()
    local k = intent
    intent = nil
    if not (k and B.live) then return end
    if k == "open" then B:Show() elseif k == "close" then B:Hide() else B:Toggle() end
    if k ~= "close" then B:HideBlizzard() end
  end
  local function want(kind)
    if not B.live then return end
    if not intent then
      intent = kind
      if C_Timer and C_Timer.After then C_Timer.After(0, apply) else apply() end
    elseif kind ~= "toggle" then
      intent = kind
    end
  end
  B.WantBags = want
  local open = function() want("open") end
  -- Blizzard's own bank window passes itself when it hides (the banker interaction ended): that is not the player closing the bags.
  local close = function(src) if src ~= nil and src == _G.BankFrame then return end want("close") end
  local toggle = function() want("toggle") end
  for _, n in ipairs({ "OpenAllBags", "OpenBackpack", "OpenBag" }) do if hook(n, open) then table.insert(B.hooked, n) end end
  for _, n in ipairs({ "CloseAllBags", "CloseBackpack", "CloseSpecialWindows" }) do if hook(n, close) then table.insert(B.hooked, n) end end
  for _, n in ipairs({ "ToggleAllBags", "ToggleBackpack", "ToggleBag" }) do if hook(n, toggle) then table.insert(B.hooked, n) end end
end)

---------------------------------------------------------------------------
-- Events: refresh while open (coalesced), save snapshots, the bank
---------------------------------------------------------------------------
local pending = false
function B:Queue()
  if pending then return end
  pending = true
  local run = function()
    pending = false
    -- In combat the item buttons stay where they are, but each tile is repainted from its own slot at once (B:RepaintInPlace via
    -- B:Refresh), so a deleted, used or looted item shows straight away (owner 2026-11-14: a deleted item stayed until the bags were
    -- reopened). The full layout still waits for combat to end (B.dirty).
    if InCombatLockdown() then B.dirty = true; B:Refresh() return end
    B:Refresh()
    B:KeepHiddenCurrent()
    B:SaveSnapshots()
  end
  if C_Timer and C_Timer.After then C_Timer.After(0.1, run) else run() end
end

-- (owner 2026-11-20, screenshots: Sections out of combat, everything under "Other" when the bags were opened in a fight) the bags are laid
-- out once while hidden at login, so they can open in a fight; the game had not told us what the items were yet, so all of them sat
-- under "Other", and only a shown window was laid out again. A closed window is now kept current out of combat too (item details
-- arriving, loot, a new item): opened in a fight it shows the sections you see outside one.
function B:KeepHiddenCurrent()
  if InCombatLockdown() then return end
  local w = B.windows and B.windows.bags
  -- (a closed window holds no section: "nothing moves while the bags are open" is for an open window; the login layout pinned all to Other)
  if w and w.laidOut and not w:IsShown() then B:ReleaseHold(w); B:RefreshWindow(w, true) end
end

function B:SaveSnapshots()
  local items, total, free = B:Scan(false)
  B:Snapshot("bags", items, total, free)
  if B.bankOpen then local bi, bt, bf = B:Scan(true); B:Snapshot("bank", bi, bt, bf) end
end

for _, ev in ipairs({ "BAG_UPDATE_DELAYED", "ITEM_LOCK_CHANGED", "PLAYER_MONEY", "PLAYERBANKSLOTS_CHANGED", "BAG_NEW_ITEMS_UPDATED" }) do
  SC:On(ev, function() B:Queue() end)
end
-- 0.4.14 cooldown swipe on the tiles: an item used (elixir, potion, quest item) or an internal cooldown ending; the tiles are not re-laid out.
for _, ev in ipairs({ "BAG_UPDATE_COOLDOWN", "SPELL_UPDATE_COOLDOWN", "ACTIONBAR_UPDATE_COOLDOWN", "PLAYER_ENTERING_WORLD" }) do
  SC:On(ev, function() B:RefreshCooldowns() end)
end
-- Item data that was not cached when the bags were read (name "?", no type): redraw once the client has it, not before.
SC:On("GET_ITEM_INFO_RECEIVED", function() if (B.unresolved or 0) > 0 then B:Queue() end end)
SC:Listen("SC_SPEC_CHANGED", function() B:Queue() end)
SC:Listen("SC_WISHLIST_CHANGED", function() B:Queue() end)
SC:Listen("SC_BAGS_CHANGED", function() B:Queue() end)
SC:On("PLAYER_REGEN_ENABLED", function() if B.dirty then B.dirty = false; B:Queue() end end)
SC:On("MERCHANT_SHOW", function() B:Queue() end)
SC:On("MERCHANT_CLOSED", function() B:Queue() end)
SC:On("BANKFRAME_OPENED", function()
  B.bankOpen = true
  B.bankView = nil
  B:Prepare()
  -- The bank window opens beside your bags (an open Bags window stays as it
  -- is). Blizzard's bank frame stays shown and untouched except for its look,
  -- so its secure actions (buying tabs) keep working.
  if B.live then
    B:ShowWindow("bags")
    B:ApplyBankView()
    -- Blizzard's own handler may show the frame after this one runs.
    if C_Timer and C_Timer.After then C_Timer.After(0, function() if B.bankOpen then B:ApplyBankView() end end) end
  end
  B:Queue()
end)
-- The interaction is over: the Bank window closes with it, the Bags window
-- is left alone, and Blizzard's bank look is given back.
SC:On("BANKFRAME_CLOSED", function()
  B.bankOpen = false
  B.bankView = nil
  B:HideWindow("bank")
  B:RestoreBlizzardBank()
  B:Queue()
end)
-- Buying a bank slot or tab (with the game's own purchase button, which stays shown and untouched) changes which bank bags exist:
-- make buttons for them (out of combat) and redraw, so the new space shows without closing the window. Event names that this client does
-- not have are ignored by SC:On.
for _, ev in ipairs({ "PLAYERBANKBAGSLOTS_CHANGED", "BANK_TAB_SETTINGS_UPDATED", "BANK_TABS_CHANGED" }) do
  SC:On(ev, function()
    if B.bankOpen and not InCombatLockdown() then B:Prepare() end
    B:Queue()
  end)
end
SC:On("PLAYER_LOGIN", function()
  if C_Timer and C_Timer.After then C_Timer.After(2, function() B:SaveSnapshots(); B:Prepare() end) end
  -- /reload at the banker: no BANKFRAME_OPENED comes again, but the frame may still be shown.
  local bf = _G.BankFrame
  if B.live and bf and bf.IsShown and bf:IsShown() then B.bankOpen = true; B:ApplyBankView() end
end)

-- Item buttons are made ahead of time, out of combat: one per bag and bank
-- slot, so opening the bags in combat never creates buttons.
function B:Prepare()
  if InCombatLockdown() then return false end
  local counts = {}
  for _, bank in ipairs({ false, true }) do
    local n = 0
    for _, bag in ipairs(B:BagList(bank)) do n = n + (U.Num(U.Safe(C_Container.GetContainerNumSlots, bag)) or 0) end
    counts[bank and "bank" or "bags"] = n
  end
  -- The bank window also shows your last visit when you're away: enough
  -- buttons for that snapshot too.
  local saved = B:Saved(B.charKey(), "bank")
  counts.bank = math.max(counts.bank, saved and #saved or 0)
  B:EnsureTiles(counts.bags, "bags")
  if counts.bank > 0 then B:EnsureTiles(counts.bank, "bank") end
  -- Lay the bags out once while hidden, so opening them in combat shows
  -- your items (in place) rather than waiting for combat to end.
  local w = B:Win("bags")
  if not w.laidOut then B:RefreshWindow(w, true) end
  return counts.bags + counts.bank
end
SC:On("BAG_CONTAINER_UPDATE", function() B:Prepare() end)
SC:On("PLAYER_REGEN_DISABLED", function() for _, w in pairs(B.windows) do if w.sort.SetEnabled then w.sort:SetEnabled(false) end end end)
SC:On("PLAYER_REGEN_ENABLED", function() for _, w in pairs(B.windows) do if w.sort.SetEnabled then w.sort:SetEnabled(true) end end end)

---------------------------------------------------------------------------
-- Actions
---------------------------------------------------------------------------
function B:SortBags(w)
  if InCombatLockdown() then SC:Print("Sorting waits until combat ends.") return false end
  if GetCursorInfo and GetCursorInfo() ~= nil then SC:Print("Put down what you're holding first; then Sort.") return false end   -- a sort while an item is in hand would move things under it
  if w then B:ReleaseHold(w) else for _, x in pairs(B.windows) do B:ReleaseHold(x) end end
  local bank = w and w.kind == "bank"
  if B.ResetGridOrder then B:ResetGridOrder(bank and "bank" or "bags") end   -- Sort: the Packed grid goes back to bag order
  local fn = bank and C_Container and C_Container.SortBankBags or (C_Container and C_Container.SortBags)
  if fn then U.Safe(fn) return true end
  return false
end

-- Junk goes through Market's own seller (it rechecks each slot and skips
-- items you've marked keep); without Market, nothing is sold.
function B:SellJunk()
  local M = SC.Market
  if not (M and M.merchantOpen and M.SellIfStillJunk) then return 0 end
  local n = 0
  for _, it in ipairs(B:Scan(false)) do
    if it.quality == 0 and M:SellIfStillJunk(it.bag, it.slot, it.itemID) then n = n + 1 end
  end
  return n
end

---------------------------------------------------------------------------
-- Tooltip: how many you and your other characters have.
---------------------------------------------------------------------------
SC:OnReady(function()
  if not (SC.Tip and SC.Tip.AddItemProvider) then return end
  -- One owner for "how many do I have": on any item tooltip, hovered or clicked from a chat link (owner 2026-11-15). You first (your
  -- bags read live; the bank as last seen), then your other characters, with the total on the right. Also when only you have it.
  SC.Tip.AddItemProvider("bags-counts", function(tooltip, data, ctx)
    if not B:Get("counts") then return end
    local id = data and U.Num(data.id)
    if not id then return end
    local me = B.charKey()
    local list = B:Counts(id)
    local mine, others = nil, {}
    for _, c in ipairs(list) do if c.char == me then mine = c else others[#others + 1] = c end end
    -- your own bags, live (the snapshot can lag a loot); the bank as last seen
    local gc = (C_Item and C_Item.GetItemCount) or rawget(_G, "GetItemCount")
    local liveBags = gc and U.Num(U.Safe(gc, id, false))
    if liveBags then
      local bank = mine and mine.bank or 0
      if liveBags + bank > 0 then mine = { char = me, count = liveBags + bank, bags = liveBags, bank = bank } else mine = nil end
    end
    if not mine and #others == 0 then return end
    local bits, total = {}, 0
    if mine then
      total = total + mine.count
      bits[#bits + 1] = "You " .. mine.count .. (((mine.bank or 0) > 0 and (mine.bags or 0) > 0) and (" (bank " .. mine.bank .. ")") or ((mine.bank or 0) > 0 and " (bank)" or ""))
    end
    for i, c in ipairs(others) do
      total = total + c.count
      if i <= 4 then bits[#bits + 1] = SC:CharName(c.char) .. " " .. c.count end
    end
    if #others > 4 then bits[#bits + 1] = "+" .. (#others - 4) .. " more" end
    ctx:Line("Owned: " .. table.concat(bits, ", "), tostring(total), 0.53, 0.59, 0.67)
  end, 40)
end)

---------------------------------------------------------------------------
-- /h3z0ui bags
---------------------------------------------------------------------------
SC:RegisterSlash("bags", "bags: open, on|off, slots|sections|grid|list [compact|comfortable], compact on|off, probe [n], pin <name> <link>, unpin <link>", function(arg)
  local a, rest = (arg or ""):match("^(%S*)%s*(.-)$")
  a = a:lower()
  if a == "on" or a == "off" then B:Set("enabled", a == "on"); SC:Print("H3z0UISB Bags " .. (a == "on" and "replaces the default bags." or "is off; the default bags are back."))
  elseif a == "compact" and (rest == "on" or rest == "off") then
    B:SetCompact(rest == "on")
  elseif a == "grid" or a == "sections" or a == "list" or a == "slots" then
    B:Set("view", a)
    if a == "list" and (rest == "compact" or rest == "comfortable") then B:Set("listDensity", rest) end
    B:Show()
  elseif a == "probe" or a == "drops" then
    local n = tonumber(rest) or 10
    SC:Print("Bags: view=" .. tostring(B:Get("view")) .. " bank=" .. (B.bankOpen and "open" or "closed") .. " combat=" .. (InCombatLockdown() and "yes" or "no") .. " attempts=" .. #B.attempts .. " (newest last)")
    local lines = B:AttemptLines(n)
    if #lines == 0 then SC:Print("  no drop attempts recorded yet") end
    for _, l in ipairs(lines) do SC:Print("  " .. l) end
  elseif a == "pin" then
    local name, link = rest:match("^(.-)%s+(|c.+)$")
    local id = link and tonumber(link:match("item:(%d+)"))
    if id and name ~= "" then B:Pin(id, name); SC:Print("Pinned to \"" .. name .. "\".") else SC:Print("/h3z0ui bags pin <section name> <item link>") end
  elseif a == "unpin" then
    local id = tonumber(rest:match("item:(%d+)") or "")
    if id then B:Pin(id, nil); SC:Print("Unpinned.") end
  else
    B:Toggle()
  end
end)
