-- Bag slots (owner report 2026-11-15: "there is currently no way to actually view the bags sections, where you add new bags ...
-- This currently requires disabling the addon"). The header's bag button opens a slim strip under the window:
--   Bags window: your four bag slots and the reagent bag slot. Drop a bag on a slot (or click with one on the cursor) to equip or swap
--     it; pick one up to take it off. The game's own calls, as its bag bar makes them (PutItemInBag / PickupBagFromSlot on the slot's
--     inventory id, Blizzard_MainMenuBarBagButtons/Shared).
--   Bank window (at a banker): Forever's bank bag sockets, tabs 2 and up (tab 1 is the free 48 slots). A bought socket takes a bag the
--     way the game's bank does (C_Container.PickupContainerItem(Enum.BagIndex.Characterbanktab, socket), Camelot/BankFrame.lua). The next
--     socket is bought with the game's own purchase button (BankPanelPurchaseButtonScriptTemplate: the game's confirmation, with the
--     price; buying is protected, so Stormcall never calls it itself).
-- Nothing here runs in combat. Read-only away from a banker (a bank you are not at can't be changed).
local SC = H3z0UI_SB
local U, K = SC.U, SC.Kit
local B = SC.Bags
local S = B.S or {}

local BI = function() return (rawget(_G, "Enum") and Enum.BagIndex) or {} end
local function inCombat() return InCombatLockdown and InCombatLockdown() end

-- Your bag slots: bags 1-4 and the reagent bag. -> { { bag, inv, reagent } }
function B:BagSlots()
  local out = {}
  local toInv = C_Container and C_Container.ContainerIDToInventoryID
  local bags = { 1, 2, 3, 4 }
  if BI().ReagentBag then bags[#bags + 1] = BI().ReagentBag end
  for _, bag in ipairs(bags) do
    local inv = toInv and U.Safe(toInv, bag)
    if inv then out[#out + 1] = { bag = bag, inv = inv, reagent = bag == BI().ReagentBag } end
  end
  return out
end

-- Forever's bank bag sockets (tabs 2..max). -> list of { socket, tabBag, bought }, or nil when the client has none
function B:BankSockets()
  local C = rawget(_G, "C_Bank")
  local BT = rawget(_G, "Enum") and Enum.BankType
  if not (C and BT and C.FetchMaxNumBankTabs and BI().Characterbanktab) then return nil end
  local max = U.Num(U.Safe(C.FetchMaxNumBankTabs, BT.Character)) or 0
  local data = U.Safe(C.FetchPurchasedBankTabData, BT.Character) or {}
  local out = {}
  for socket = 2, max do
    out[#out + 1] = { socket = socket, tabBag = (BI().CharacterBankTab_1 or 6) + socket - 1, bought = data[socket] ~= nil }
  end
  return out
end

-- -> cost (copper) of the next socket, or nil
function B:NextSocketCost()
  local C = rawget(_G, "C_Bank")
  local BT = rawget(_G, "Enum") and Enum.BankType
  if not (C and BT and C.FetchNextPurchasableBankTabData) then return nil end
  local d = U.Safe(C.FetchNextPurchasableBankTabData, BT.Character)
  return type(d) == "table" and U.Num(d.tabCost) or nil
end

local function say(msg) SC:Print(msg) end

-- One slot of the strip (the windows' slot material, SL.Slot).
local SIZE = 34
local function slotButton(parent)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(SIZE, SIZE)
  if SC.Stormlight and SC.Stormlight.Slot then SC.Stormlight.Slot(b, SIZE) end
  b.count = K.Text(b, "bold", 11, "tx", "RIGHT"); b.count:SetPoint("BOTTOMRIGHT", -3, 3)
  b.plus = K.Text(b, "semi", 15, "tx3", "CENTER"); b.plus:SetPoint("CENTER", 0, 0); b.plus:SetText("+")
  b.lockIcon = K.Tex(b, "I_lock", "OVERLAY", K.c.tx3); b.lockIcon:SetSize(12, 12); b.lockIcon:SetPoint("CENTER"); b.lockIcon:Hide()
  if b.RegisterForDrag then b:RegisterForDrag("LeftButton") end
  if b.RegisterForClicks then b:RegisterForClicks("LeftButtonUp", "RightButtonUp") end
  b:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
  return b
end

local function paintSlot(b, icon, slots, quality, locked)
  if b.SetIcon then b:SetIcon(icon) end
  if b.SetQuality then b:SetQuality(icon and quality or nil) end
  if b.SetState then b:SetState(icon and "ready" or "empty") end
  b.count:SetText(icon and slots and slots > 0 and tostring(slots) or "")
  b.plus:SetShown(not icon and not locked)
  b.lockIcon:SetShown(locked and true or false)
  b:SetAlpha(locked and 0.55 or 1)
end

-- The strip of one window.
local function build(w)
  local f = CreateFrame("Frame", nil, w)
  f:SetHeight(SIZE + 28)
  if K.Panel then K.Panel(f) end
  if SC.Blackout and SC.Blackout.Ink then SC.Blackout:Ink(f, "window", { area = "bags" }) end   -- 0.4.15 blackout
  f:SetFrameLevel((tonumber(w:GetFrameLevel()) or 1) + 30)
  f.title = K.Text(f, "semi", 12, "tx2", "LEFT"); f.title:SetPoint("TOPLEFT", 14, -8)
  -- fold it away here (or with the bag button in the header); the choice is remembered per window
  f.fold = K.IconButton(f, "collapse", 22, function() B:ToggleSlotBar(w) end)
  f.fold:SetPoint("TOPRIGHT", -6, -3)
  f.fold:HookScript("OnEnter", function(self) if SC.Tip then SC.Tip.Label(self, "Hide the bag slots (the bag button brings them back)", "top") end end)
  f.fold:HookScript("OnLeave", function(self) if SC.Tip then SC.Tip.Hide(self) end end)
  f.note = K.Text(f, "text", 11.5, "tx3", "RIGHT"); f.note:SetPoint("TOPRIGHT", -32, -8); f.note:SetWordWrap(false)
  f.slots = {}
  f:Hide()
  w.slotBar = f
  return f
end

local function place(w, f)
  f:ClearAllPoints()
  -- under the window when there is room, else over it
  local bottom = U.Num(U.Safe(w.GetBottom, w))
  if bottom and bottom < (SIZE + 40) then
    f:SetPoint("BOTTOMLEFT", w, "TOPLEFT", 0, 4); f:SetPoint("BOTTOMRIGHT", w, "TOPRIGHT", 0, 4)
  else
    f:SetPoint("TOPLEFT", w, "BOTTOMLEFT", 0, -4); f:SetPoint("TOPRIGHT", w, "BOTTOMRIGHT", 0, -4)
  end
end

local function tip(b, fn)
  b:SetScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    fn(self)
    GameTooltip:Show()
  end)
end

function B:PaintSlotBar(w)
  local f = w and rawget(w, "slotBar")
  if not (f and f:IsShown()) then return end
  local list, x = {}, 14
  if w.kind == "bags" then
    f.title:SetText("Bag slots")
    f.note:SetText("Drop a bag on a slot to equip or swap it")
    for i, s in ipairs(B:BagSlots()) do
      local b = f.slots[i] or slotButton(f); f.slots[i] = b
      b.kindOf, b.data = "bag", s
      local icon = GetInventoryItemTexture and GetInventoryItemTexture("player", s.inv)
      local q = GetInventoryItemQuality and GetInventoryItemQuality("player", s.inv)
      paintSlot(b, icon, icon and (U.Num(U.Safe(C_Container.GetContainerNumSlots, s.bag)) or 0), q, false)
      list[#list + 1] = b
    end
  else
    local sockets = B:BankSockets()
    f.title:SetText("Bank bag slots")
    if not sockets then
      f.note:SetText("This game version has no bank bag slots")
    elseif not B.bankOpen then
      f.note:SetText("At a banker you can fill and buy them here")
    else
      local cost = B:NextSocketCost()
      f.note:SetText(cost and ("Next slot: " .. K.Money(cost, true)) or "Drop a bag on a slot to fill it")
    end
    local firstLocked
    for i, s in ipairs(sockets or {}) do
      local b = f.slots[i] or slotButton(f); f.slots[i] = b
      b.kindOf, b.data = "socket", s
      local info = s.bought and C_Container and U.Safe(C_Container.GetContainerItemInfo, BI().Characterbanktab, s.socket)
      local icon = type(info) == "table" and info.iconFileID or nil
      paintSlot(b, icon, icon and (U.Num(U.Safe(C_Container.GetContainerNumSlots, s.tabBag)) or 0), type(info) == "table" and info.quality, not s.bought)
      if not s.bought and not firstLocked then firstLocked = b end
      list[#list + 1] = b
    end
    B:PlaceBuyButton(f, firstLocked)
  end
  for i, b in ipairs(f.slots) do
    if list[i] then
      b:ClearAllPoints(); b:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", x, 8); b:Show()
      x = x + SIZE + 6
    else b:Hide() end
  end
end

-- The game's purchase button, over the first locked socket (its click opens the game's own confirmation, with the price).
function B:PlaceBuyButton(f, over)
  if not rawget(f, "buy") and not rawget(f, "buyTried") then
    f.buyTried = true
    local ok, btn = pcall(CreateFrame, "Button", nil, f, "BankPanelPurchaseButtonScriptTemplate")
    if ok and btn and btn.SetAttribute and rawget(_G, "Enum") and Enum.BankType then
      btn:SetAttribute("overrideBankType", Enum.BankType.Character)
      btn.label = K.Text(btn, "semi", 11, K.p.gold, "CENTER"); btn.label:SetPoint("BOTTOM", btn, "BOTTOM", 0, -1)
      f.buy = btn
    end
  end
  local b = rawget(f, "buy")
  if not b then return end
  if over and B.bankOpen and not inCombat() then
    b:ClearAllPoints(); b:SetAllPoints(over); b:SetFrameLevel((tonumber(over:GetFrameLevel()) or 1) + 2); b:Show()
    b:SetScript("OnEnter", function(self)
      local cost = B:NextSocketCost()
      SC.Tip.Show(self, { title = "Buy this bank bag slot" .. (cost and (": " .. K.Money(cost, true)) or ""), lines = { "The game asks you to confirm. Then drop a bag on it." }, sides = "top" })
    end)
    b:SetScript("OnLeave", function(self) SC.Tip.Hide(self) end)
  elseif not inCombat() then
    b:Hide()
  end
end

-- What a click or a drop does on a slot.
local function act(b, picking)
  if inCombat() then say("Bags can't be changed in combat.") return end
  local s = rawget(b, "data")
  if not s then return end
  if b.kindOf == "bag" then
    if CursorHasItem and CursorHasItem() then
      if PutItemInBag then PutItemInBag(s.inv) end
    elseif PickupBagFromSlot and GetInventoryItemTexture and GetInventoryItemTexture("player", s.inv) then
      PickupBagFromSlot(s.inv)   -- a bag with items in it: the game refuses and says so itself
    end
  else
    if not B.bankOpen then say("Bank bag slots can be changed at a banker.") return end
    if not s.bought then say("Buy this slot first (click it at the banker).") return end
    if C_Container and C_Container.PickupContainerItem then C_Container.PickupContainerItem(BI().Characterbanktab, s.socket) end
  end
  C_Timer.After(0.2, function() for _, w in pairs(B.windows or {}) do B:PaintSlotBar(w) end end)
end

local function wire(f)
  for _, b in ipairs(f.slots) do
    if not rawget(b, "wired") then
      b.wired = true
      b:SetScript("OnClick", function(self) act(self, false) end)
      b:SetScript("OnDragStart", function(self) act(self, true) end)
      b:SetScript("OnReceiveDrag", function(self) act(self, false) end)
      tip(b, function(self)
        local s = rawget(self, "data") or {}
        if self.kindOf == "bag" then
          if not (GameTooltip.SetInventoryItem and GameTooltip:SetInventoryItem("player", s.inv)) then
            GameTooltip:SetText(s.reagent and "Reagent bag slot" or "Empty bag slot")
            GameTooltip:AddLine(s.reagent and "Drop a reagent bag here." or "Drop a bag here to equip it.", 0.75, 0.78, 0.82, true)
          end
        else
          local ok = s.bought and GameTooltip.SetBagItem and GameTooltip:SetBagItem(BI().Characterbanktab, s.socket)
          if not ok then
            GameTooltip:SetText(s.bought and ("Bank tab " .. tostring(s.socket) .. ": empty") or ("Bank tab " .. tostring(s.socket) .. ": not bought yet"))
            GameTooltip:AddLine(s.bought and "Drop a bag here: its slots become this bank tab." or "Buy the next slot at a banker.", 0.75, 0.78, 0.82, true)
          end
        end
      end)
    end
  end
end

local function remember(w, open)
  SC.db.bags = type(SC.db.bags) == "table" and SC.db.bags or {}
  SC.db.bags[w.kind == "bank" and "slotBarBank" or "slotBarBags"] = open and true or false   -- (no settings event: nothing else depends on it)
end
function B:SlotBarWanted(w) return B:Get(w.kind == "bank" and "slotBarBank" or "slotBarBags") == true end

-- open: true / false to set, nil to flip. quiet: no combat message (the window opening by itself).
function B:ToggleSlotBar(w, open, quiet)
  if not w then return end
  if inCombat() then if not quiet then say("Bag slots open after combat.") end return end
  local f = rawget(w, "slotBar") or build(w)
  if open == nil then open = not f:IsShown() end
  if not open then f:Hide()
  else
    place(w, f); f:Show()
    B:PaintSlotBar(w); wire(f)
  end
  if not quiet then remember(w, open) end
  if w.slotsBtn and w.slotsBtn.glyph then w.slotsBtn.glyph:SetState(f:IsShown() and "selected" or "idle") end
end

-- A window opening brings its strip back when you left it open.
local show = B.ShowWindow
function B:ShowWindow(kind, ...)
  local w = show(self, kind, ...)
  if w and B:SlotBarWanted(w) and not (rawget(w, "slotBar") and w.slotBar:IsShown()) then
    C_Timer.After(0, function() if w:IsShown() then B:ToggleSlotBar(w, true, true) end end)
  end
  return w
end

local function repaint()
  if inCombat() then return end
  for _, w in pairs(B.windows or {}) do if rawget(w, "slotBar") and w.slotBar:IsShown() then B:PaintSlotBar(w); wire(w.slotBar) end end
end
for _, ev in ipairs({ "BAG_CONTAINER_UPDATE", "UNIT_INVENTORY_CHANGED", "PLAYERBANKSLOTS_CHANGED", "BANK_TABS_CHANGED", "BAG_UPDATE_DELAYED", "BANKFRAME_OPENED", "BANKFRAME_CLOSED", "PLAYER_MONEY" }) do
  SC:On(ev, function() C_Timer.After(0.1, repaint) end)
end
