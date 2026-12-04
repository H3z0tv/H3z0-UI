-- Market: session gold and XP rates, bag triage, savings goals,
-- junk selling and auto repair.

local SC = H3z0UI_SB
local U = SC.U
local UI = SC.UI

local M = {}
SC.Market = M

---------------------------------------------------------------------------
-- Session tracking
---------------------------------------------------------------------------
local session = {}

SC:OnReady(function()
  session.start = time()
  session.money = U.Num(GetMoney()) or 0
  session.xpGained = 0
  session.lastXP = U.Num(UnitXP("player")) or 0
  session.lastMax = U.Num(UnitXPMax("player")) or 1
  session.looted = 0
  session.vendored = 0
  session.quests = 0
end)

SC:On("PLAYER_XP_UPDATE", function()
  local xp, max = U.Num(UnitXP("player")), U.Num(UnitXPMax("player"))
  if not xp or not session.lastXP then return end
  local gained = xp - session.lastXP
  if gained < 0 then gained = gained + (session.lastMax or 0) end   -- leveled up
  if gained > 0 then session.xpGained = session.xpGained + gained end
  session.lastXP, session.lastMax = xp, max
end)

SC:Listen("SC_QUEST_TURNED_IN", function() session.quests = (session.quests or 0) + 1 end)

function M:Session()
  local hours = math.max(1 / 60, (time() - (session.start or time())) / 3600)
  local money = (U.Num(GetMoney()) or 0) - (session.money or 0)
  local xpPerHour = (session.xpGained or 0) / hours
  local maxXP = U.Num(UnitXPMax("player")) or 0
  local remaining = maxXP - (U.Num(UnitXP("player")) or 0)
  return {
    hours = hours,
    money = money,
    goldPerHour = money / hours,
    xpPerHour = xpPerHour,
    levelPerHour = maxXP > 0 and xpPerHour / maxXP or 0,
    toLevel = xpPerHour > 0 and (remaining / xpPerHour * 3600) or nil,
    quests = session.quests or 0,
    vendored = session.vendored or 0,
  }
end

---------------------------------------------------------------------------
-- Merchant: sell junk, repair
---------------------------------------------------------------------------
M.merchantOpen = false
SC:On("MERCHANT_CLOSED", function() M.merchantOpen = false end)

-- Never auto-sold, even when grey: profession tools, quest items, keys, the hearthstone, equipment-set items, profession gear
-- and anything you marked Keep (SC.Items, the one rule every selling path uses).
function M:NeverAutoSell(itemID)
  local it = U.ItemInfo(itemID)
  if SC.Items then return SC.Items:NeverSell(itemID, it and it.classID) end
  return (it and (it.classID == 12 or it.classID == 13)) and true or false
end

function M:SellIfStillJunk(bag, slot, itemID)
  if not M.merchantOpen or IsShiftKeyDown() then return false end
  if MerchantFrame and MerchantFrame.IsShown and not MerchantFrame:IsShown() then return false end
  local now = U.Safe(C_Container.GetContainerItemInfo, bag, slot)
  if not now or now.itemID ~= itemID or now.quality ~= 0 or SC.cdb.keepItems[itemID] then return false end
  if M:NeverAutoSell(itemID) then return false end
  U.Safe(C_Container.UseContainerItem, bag, slot)
  return true
end

SC:On("MERCHANT_SHOW", function()
  M.merchantOpen = true
  if SC.settings.autoRepair and CanMerchantRepair and U.Safe(CanMerchantRepair) then
    local cost, can = U.Safe(GetRepairAllCost)
    cost = U.Num(cost)
    if can and cost and cost > 0 and cost <= (U.Num(GetMoney()) or 0) then
      U.Safe(RepairAllItems)
      SC:Print("Repaired for " .. U.Money(cost))
    end
  end
  if SC.settings.autoSellJunk and not IsShiftKeyDown() then
    local total, count = 0, 0
    local delay = 0
    U.ForEachBagItem(function(bag, slot, info)
      if info.quality == 0 and not info.hasNoValue and not SC.cdb.keepItems[info.itemID] and not info.isQuestItem and not M:NeverAutoSell(info.itemID) then
        local item = U.ItemInfo(info.itemID)
        local price = item and item.sellPrice or 0
        if price > 0 then
          total = total + price * (info.stackCount or 1)
          count = count + 1
          -- Spread sales out so the vendor accepts them all. Each delayed
          -- sale re-checks: vendor still open, Shift not pressed, and the
          -- same junk item still in that slot.
          local itemID = info.itemID
          C_Timer.After(delay, function() M:SellIfStillJunk(bag, slot, itemID) end)
          delay = delay + 0.15
        end
      end
    end)
    if count > 0 then
      session.vendored = (session.vendored or 0) + total
      SC:Print("Sold " .. count .. " junk items for " .. U.Money(total))
    end
  end
end)

-- Bag triage, item advice and alt routing live in Advisor.lua.

---------------------------------------------------------------------------
-- Mailbox helper: pick a destination, preview what goes and why, then
-- attach. You still check the mail and press Send yourself.
---------------------------------------------------------------------------
local mailPanel, mailDest

function M:MailPlan()
  local plan, order = {}, {}
  for _, it in ipairs(M:Triage()) do
    if M.transfer[it.action] and it.to and not (it.rec and it.rec.bound) then
      if not plan[it.to] then plan[it.to] = {}; table.insert(order, it.to) end
      table.insert(plan[it.to], it)
    end
  end
  return plan, order
end

-- Each delayed attach re-checks: send form open, same recipient, Shift not
-- pressed, and the same item still in that slot.
function M:AttachIfStillValid(name, bag, slot, itemID)
  if IsShiftKeyDown() then return false end
  if not (SendMailFrame and SendMailFrame:IsShown()) then return false end
  if SendMailNameEditBox and not SC:SameName(SendMailNameEditBox:GetText(), name) then return false end
  local now = U.Safe(C_Container.GetContainerItemInfo, bag, slot)
  if not now or now.itemID ~= itemID or now.isBound then return false end
  U.Safe(C_Container.UseContainerItem, bag, slot)
  return true
end

local function fillMail(name, items)
  if not (SendMailFrame and SendMailNameEditBox) then return end
  if MailFrameTab_OnClick then pcall(MailFrameTab_OnClick, MailFrame, 2) end
  C_Timer.After(0.2, function()
    SendMailNameEditBox:SetText(name)
    if SendMailSubjectEditBox then SendMailSubjectEditBox:SetText("H3z0 UI: items for " .. name) end
    local max = ATTACHMENTS_MAX_SEND or 12
    local n = 0
    for _, it in ipairs(items) do
      if n >= max then break end
      n = n + 1
      local bag, slot, itemID = it.bag, it.slot, it.info.itemID
      C_Timer.After(0.1 * n, function() M:AttachIfStillValid(name, bag, slot, itemID) end)
    end
    SC:Print(string.format("Attached up to %d item%s for %s. Check the mail and press Send.%s", n, n == 1 and "" or "s", name,
      #items > max and (" " .. (#items - max) .. " more after this one.") or ""))
  end)
end

-- 0.4.14 (owner: the mailbox panel's text and box overhang): one place for the panel's geometry. The alt tabs wrap onto further rows when
-- they do not fit (any number of characters), the list starts under the last tab row, the panel grows by the extra rows (never taller than
-- the screen), and the rows keep a gutter for the scroll bar.
local MAIL_W, MAIL_BASE_H, MAIL_PAD, MAIL_TAB_H, MAIL_TAB_GAP = 320, 372, 12, 22, 4
local MAIL_LIST_TOP, MAIL_TABS_TOP = 96, 66
M.MAIL = { W = MAIL_W, PAD = MAIL_PAD }
function M.MailTabLayout(widths, inner)
  -- returns { {x, row}, ... } and the number of rows; a tab wider than a row is cut to the row
  local out, x, row = {}, 0, 0
  for i, w in ipairs(widths) do
    if w > inner then w = inner end
    if x > 0 and x + w > inner then x = 0; row = row + 1 end
    out[i] = { x = x, row = row, w = w }
    x = x + w + MAIL_TAB_GAP
  end
  return out, (#widths > 0) and (row + 1) or 1
end
local function plural(n, one, many) return n == 1 and one or many end
M.Plural = plural

local function placeMailPanel()
  if not mailPanel then return end
  -- beside the game's mail window on the right; on the left when the right side would leave the screen
  local sw = UIParent and UIParent.GetWidth and UIParent:GetWidth()
  local mr = MailFrame and MailFrame.GetRight and MailFrame:GetRight()
  mailPanel:ClearAllPoints()
  if type(sw) == "number" and type(mr) == "number" and mr + 6 + MAIL_W > sw then
    mailPanel:SetPoint("TOPRIGHT", MailFrame, "TOPLEFT", -6, 0)
  else
    mailPanel:SetPoint("TOPLEFT", MailFrame, "TOPRIGHT", 6, 0)
  end
end

local function updateMailPanel()
  if not mailPanel then return end
  local plan, order = M:MailPlan()
  for _, b in ipairs(mailPanel.dests) do b:Hide() end
  if not (mailDest and plan[mailDest]) then mailDest = order[1] end
  local btns, widths = {}, {}
  for i, name in ipairs(order) do
    local b = mailPanel.dests[i] or UI.Button(mailPanel, "", 80, MAIL_TAB_H)
    mailPanel.dests[i] = b
    b:SetLabel(name .. " " .. #plan[name])
    btns[i] = b
    widths[i] = b.text:GetStringWidth() + 18
  end
  local inner = MAIL_W - 2 * MAIL_PAD
  local pos, rows = M.MailTabLayout(widths, inner)
  for i, name in ipairs(order) do
    local b = btns[i]
    b:SetWidth(pos[i].w)
    b:SetScript("OnClick", function() mailDest = name; updateMailPanel() end)
    b:ClearAllPoints()
    b:SetPoint("TOPLEFT", MAIL_PAD + pos[i].x, -(MAIL_TABS_TOP + pos[i].row * (MAIL_TAB_H + MAIL_TAB_GAP)))
    if b.SetSelected then b:SetSelected(name == mailDest) end
    b:Show()
  end
  local extra = (rows - 1) * (MAIL_TAB_H + MAIL_TAB_GAP)
  local maxH = (UIParent and UIParent.GetHeight and tonumber(UIParent:GetHeight()) or 800) - 40
  local h = math.min(MAIL_BASE_H + extra, math.max(MAIL_BASE_H, maxH))
  mailPanel:SetHeight(h)
  mailPanel.list:ClearAllPoints()
  mailPanel.list:SetPoint("TOPLEFT", 6, -(MAIL_LIST_TOP + extra))
  mailPanel.list:SetPoint("BOTTOMRIGHT", -32, 84)
  mailPanel.tabRows = rows
  local items = mailDest and plan[mailDest] or {}
  mailPanel.list:SetItems(items)
  local total = 0
  for _, it in ipairs(items) do total = total + (it.value or 0) end
  mailPanel.total:SetText(#items > 0 and (#items .. plural(#items, " item", " items") .. SC.Kit.col(SC.Kit.c.tx3, " · about ") .. M.MoneyFigure(total)) or "Nothing to send. Items for your enchanter, crafters or bank alt show up here.")
  mailPanel.attach:SetShown(#items > 0)
  local recipient = SendMailNameEditBox and SendMailNameEditBox:GetText() or ""
  mailPanel.verify:SetText(recipient ~= "" and ("Send form: to " .. recipient .. (SC:SameName(recipient, mailDest) and UI.C("ok", " (matches)") or UI.C("gold", " (different destination)"))) or "")
end

SC:On("MAIL_SHOW", function()
  if not MailFrame then return end
  if not mailPanel then
    -- Stormcall's own panel beside the mail window (the mail window itself is untouched; the attach point and the parent are unchanged).
    -- V11 Stormlight (W7): an SL.Plate (chamfer M, ink, slate rim, inner top light) beside the game's window, the storm atmosphere only at its
    -- head, the Market glyph and the title for identity (no module colour), the items as SL.Row rows with SL.Slot icons, one gold action.
    local K, SL = SC.Kit, SC.Stormlight
    mailPanel = CreateFrame("Frame", "H3z0UISBMailPanel", MailFrame)
    mailPanel:SetSize(MAIL_W, MAIL_BASE_H)
    SL.Plate(mailPanel, "M"); mailPanel.sl:SetFillAlpha(0.96)
    placeMailPanel()
    mailPanel.light = K.Tex(mailPanel, "V11_Storm", "BACKGROUND", K.p.stormLo, -3)
    mailPanel.light:SetPoint("TOPLEFT", 2, -2); mailPanel.light:SetPoint("TOPRIGHT", -2, -2); mailPanel.light:SetHeight(84)
    if mailPanel.light.SetBlendMode then mailPanel.light:SetBlendMode("ADD") end
    if mailPanel.light.SetTexCoord then mailPanel.light:SetTexCoord(0.1, 0.8, 0, 0.45) end
    K.DesignAlpha(mailPanel.light, 0.26)
    mailPanel.mark = SL.Glyph(mailPanel, "market", 22, "idle"); mailPanel.mark:SetPoint("TOPLEFT", 16, -16)
    local kick = SL.Label(mailPanel, "H3z0 UI · Mailbox", "tertiary", 11.5); kick:SetPoint("TOPLEFT", 48, -11)
    local t = K.Text(mailPanel, "semi", 17, "tx")
    t:SetPoint("TOPLEFT", 48, -26)
    t:SetText("Send to alts")
    mailPanel.rule = SL.Hairline(mailPanel, 0.16)
    mailPanel.rule:SetPoint("TOPLEFT", 14, -54); mailPanel.rule:SetPoint("TOPRIGHT", -14, -54)
    mailPanel.dests = {}
    mailPanel.list = UI.List(mailPanel, 44, function(row)
      M.SLListRow(row)
      row.tile = SL.Slot(CreateFrame("Frame", nil, row), 30); row.tile:SetPoint("LEFT", 8, 0)
      row.name = K.Text(row, "semi", 13, "tx"); row.name:SetPoint("TOPLEFT", 46, -6); row.name:SetWidth(156); row.name:SetWordWrap(false)
      row.why = K.Text(row, "text", 11.5, "tx3"); row.why:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -3); row.why:SetWidth(156); row.why:SetWordWrap(false)
      row.value = K.Text(row, "semi", 13, "tx", "RIGHT"); row.value:SetPoint("RIGHT", -10, 0); row.value:SetWidth(64)
    end, function(row, it)
      row.tile:SetIcon(it.info.iconFileID); row.tile:SetQuality(it.info.quality)
      local nm = (it.info.hyperlink and it.info.hyperlink:match("%[(.-)%]")) or "?"
      local qc = K.qText[it.info.quality or 1] or K.qText[1]
      row.name:SetText(nm .. ((it.info.stackCount or 1) > 1 and (" x" .. it.info.stackCount) or "")); row.name:SetTextColor(qc[1], qc[2], qc[3])
      local why = tostring(it.why or ""); why = why:match("^(.-%.)%s") or why
      if #why > 28 then why = why:sub(1, 25):gsub("%s+%S*$", "") .. "..." end
      row.why:SetText(why)
      row.value:SetText((it.value or 0) > 0 and M.MoneyFigure(it.value) or "")
    end)
    mailPanel.list:SetPoint("TOPLEFT", 6, -MAIL_LIST_TOP)
    mailPanel.list:SetPoint("BOTTOMRIGHT", -32, 84)
    mailPanel.footRule = SL.Hairline(mailPanel, 0.14)
    mailPanel.footRule:SetPoint("BOTTOMLEFT", 14, 86); mailPanel.footRule:SetPoint("BOTTOMRIGHT", -14, 86)
    mailPanel.total = K.Text(mailPanel, "semi", 13, "tx")
    mailPanel.total:SetPoint("BOTTOMLEFT", 16, 66)
    mailPanel.total:SetPoint("RIGHT", -14, 0)
    mailPanel.verify = K.Text(mailPanel, "text", 11.5, "tx3")
    mailPanel.verify:SetPoint("BOTTOMLEFT", 16, 50)
    mailPanel.verify:SetPoint("RIGHT", -14, 0)
    mailPanel.attach = K.Action(mailPanel, "Attach to mail", function()
      local plan = M:MailPlan()
      if mailDest and plan[mailDest] then fillMail(mailDest, plan[mailDest]) end
      C_Timer.After(1.5, updateMailPanel)
    end)
    mailPanel.attach:SetPoint("BOTTOMLEFT", 14, 10)
    mailPanel.attach:HookScript("OnEnter", function(b) SC.Tip.Label(b, "Fills the recipient and attaches these items. Nothing is sent until you press Send. Hold Shift to stop attaching.", "left") end)
    mailPanel.attach:HookScript("OnLeave", function(b) SC.Tip.Hide(b) end)
  end
  placeMailPanel()
  mailPanel:Show()
  SC:Mark("mailbox")
  updateMailPanel()
end)
SC:On("BAG_UPDATE_DELAYED", function() if mailPanel and mailPanel:IsShown() then updateMailPanel() end end)
SC:On("MAIL_SEND_SUCCESS", function() if mailPanel and mailPanel:IsShown() then C_Timer.After(0.5, updateMailPanel) end end)

---------------------------------------------------------------------------
-- Market tab (V11 Stormlight, W7; the V4 "Triage desk" logic unchanged): what the bags are worth and where it goes, then one row per item
-- and decision (stacks merged), grouped send, sell, keep, review; plain keepers fold into a strip. Beside it the purse: gold, this session,
-- goals, opportunities.
-- Composition (docs/v11/ART_DIRECTION.md): content on the window field. The head is a figure (the bags' worth, Display numerals through the
-- Kit money formatter) over a thin split bar and the decision lanes as tabs on the field (gold foot = the chosen lane). The ONE focal object
-- (SL.Focus) is the item worth moving first, with the page's one gold action (show its lane). Rows are SL.Row on hairlines with SL.Slot
-- items; verdicts are quiet signal words. The purse column has no card: figures under tracked-caps sections.
---------------------------------------------------------------------------
local page, bagList, filter = nil, nil, "all"

local filters = {
  { id = "all", label = "All" },
  { id = "send", label = "Send to alts", actions = { bank = true, enchanter = true, crafter = true } },
  { id = "sell", label = "Sell", actions = { vendor = true, auction = true } },
  { id = "keep", label = "Keep", actions = { equip = true, spec = true, profession = true, hold = true, quest = true, keep = true } },
  { id = "review", label = "Review", actions = { unknown = true } },
}
local GROUP_OF = {}
for _, f in ipairs(filters) do for a in pairs(f.actions or {}) do GROUP_OF[a] = f end end
-- Each decision has a quiet signal colour (the Sell list's verdict palette, Eligible.CAT_COLOR): a 6-unit mark, a split of the bar, never a
-- surface. Gold stays for selection and the one action.
local K0 = SC.Kit
local LANE = {
  send = { glyph = "send", color = K0.p.violet },
  sell = { glyph = "coin", color = K0.p.emerald },
  keep = { glyph = "keep", color = K0.p.tide },
  review = { glyph = "review", color = K0.p.steel },
}
local DECISION_COLOR = { equip = "ok", profession = "ok", auction = "gold", vendor = "muted", bank = "void", enchanter = "void", crafter = "void",
  spec = "storm", hold = "text", quest = "text", keep = "text", unknown = "dim" }
local SW, HEAD_H, ROW_H, SEP_H, LEAD_H = 300, 128, 48, 36, 128
local CONF_STEPS = { high = 3, medium = 2, low = 1, stale = 1, unknown = 0 }

-- Money as figures: the Kit formatter (white numerals, the g / s / c letters in their coin colours); negatives keep their sign; a whole
-- number of gold reads "418g", not "418g 0s".
local function money(c)
  c = math.floor(tonumber(c) or 0)
  local neg = c < 0
  if neg then c = -c end
  local t = SC.Kit.Money(c)
  if c >= 10000 and math.floor(c / 100) % 100 == 0 then t = t:gsub(" 0|c%x%x%x%x%x%x%x%xs|r$", "") end
  if c < 10000 and c >= 100 and c % 100 == 0 then t = t:gsub(" 0|c%x%x%x%x%x%x%x%xc|r$", "") end
  return (neg and "-" or "") .. t
end
M.MoneyFigure = money

-- One row per item and decision: stacks of the same item merge.
local function merge(list)
  local out, byKey = {}, {}
  for _, it in ipairs(list) do
    local key = tostring(it.info.itemID) .. ":" .. tostring(it.action) .. ":" .. tostring(it.to)
    local m = byKey[key]
    if m then
      m.qty = m.qty + (it.info.stackCount or 1); m.value = m.value + (it.value or 0); m.stacks = m.stacks + 1
      table.insert(m.slots, it)
    else
      m = { info = it.info, action = it.action, why = it.why, value = it.value or 0, to = it.to, conf = it.conf, rec = it.rec,
        qty = it.info.stackCount or 1, stacks = 1, slots = { it }, pos = it.pos }
      byKey[key] = m
      table.insert(out, m)
    end
  end
  return out
end

-- The reason, per unit when stacks merged (the advisor's sentence is per stack).
local function reason(it)
  local d = it.rec and it.rec.details or {}
  local tail = it.stacks > 1 and (" · " .. it.stacks .. " stacks") or ""
  if d.auction and it.value > 0 and (it.action == "bank" or it.action == "auction") then
    local each = it.qty > 1 and (money(math.floor(it.value / it.qty)) .. " each after fees") or "after fees"
    return "Auction " .. each .. (it.to and (" · to " .. it.to) or "") .. tail
  end
  if it.stacks > 1 and it.why and it.why:find("%d+[gsc]") then return (it.why:match("^(.-)%.") or it.why) .. tail end
  return (it.why or "") .. tail
end

-- The row's one short line (V11 review: no sub-line that repeats the chip, the value or the confidence ticks): the reason's first clause;
-- an auction reason (its figure) stays whole. The full reason is the first line of the item's tooltip.
local function shortReason(it)
  local r = reason(it)
  local d = it.rec and it.rec.details or {}
  if d.auction and it.value > 0 and (it.action == "bank" or it.action == "auction") then return r end
  local s = r:match("^(.-)[%.;]%s") or r
  s = s:gsub("%.$", "")
  if it.stacks > 1 and not s:find("stacks", 1, true) then s = s .. " · " .. it.stacks .. " stacks" end
  return s
end

local function nameOf(info) return (info.hyperlink and info.hyperlink:match("%[(.-)%]")) or "?" end

-- The item tooltip for a decision (the row and the lead plate show the same one), through Stormcall.Tip. The row already shows the verdict.
local function showItemTip(owner, it, anchor)
  if not it.info then return end
  local K = SC.Kit
  local d = it.rec and it.rec.details or {}
  local function L(t, c) return { t, nil, c[1], c[2], c[3] } end
  local lines = {}
  local full = reason(it)
  if full ~= "" and full ~= shortReason(it) then lines[1] = L(full, K.c.tx2) end
  lines[#lines + 1] = L(string.format("Vendor %s · Auction %s · Disenchant %s", U.Money(d.vendor or 0, true),
    d.auction and U.Money(d.auction, true) or "?", d.de and U.Money(d.de, true) or "-"), K.c.tx2)
  if d.auctionSource then lines[#lines + 1] = L(SC.Price:Describe(d.auctionSource), K.c.tx3) end
  if d.deNote then lines[#lines + 1] = L(d.deNote, K.c.cau) end
  if it.stacks and it.stacks > 1 then lines[#lines + 1] = L(it.stacks .. " stacks, " .. it.qty .. " in all", K.c.tx3) end
  -- (V11: the row shows how sure the price is as three ticks; the words moved here)
  local conf = d.auction == nil and "Vendor price: certain" or ("Auction price: " .. ((SC.Price.confidence[it.conf or "unknown"] or SC.Price.confidence.unknown)[1]:lower()) .. " confidence")
  lines[#lines + 1] = L(conf, K.c.tx3)
  lines[#lines + 1] = L("Right-click: always keep / stop keeping", K.c.tx3)
  SC.Tip.Show(owner, { kind = "item", link = it.info.hyperlink, title = nameOf(it.info), lines = lines, sides = { "left", "right" }, suppressVerdict = true })
end

-- The one-word answer of a decision row: List | Vendor | Alt | Keep | Check, with its colour (the Sell list's verdict palette).
local function verdictOf(it)
  local cat = M.Eligible and M.Eligible.CATEGORY[it.action] or "review"
  return M.Eligible:Verdict({ cat = cat, action = it.action, vendorIt = it.action == "vendor" })
end

-- How many times the vendor price the auction price is, as a mark ("x7"), when both are known and it is worth saying.
local function vendorMultiple(it)
  local d = it.rec and it.rec.details or {}
  if d.auction and d.vendor and d.vendor > 0 and it.value > 0 and it.qty and it.qty > 0 then
    local each = it.value / it.qty
    local m = each / d.vendor
    if m >= 1.5 then return string.format("x%d vendor", math.floor(m + 0.5)) end
  end
  return nil
end

-- How sure the price is: three 3-unit dots (gold lit, slate unlit); the words are in the tooltip.
local function pips(parent)
  local t = {}
  for i = 1, 3 do
    local p = SC.Kit.Tex(parent, nil, "ARTWORK"); p:SetSize(3, 3)
    t[i] = p
  end
  return t
end
local function paintPips(row, steps)
  local K = SC.Kit
  for i, p2 in ipairs(row.pips) do
    if i <= steps then p2:SetVertexColor(K.p.gold[1], K.p.gold[2], K.p.gold[3], 0.95) else p2:SetVertexColor(K.p.steel[1], K.p.steel[2], K.p.steel[3], 0.28) end
    p2:Show()
  end
end

-- A count on a slot: a numeral at its foot-right, on a host above the slot (a child frame draws over its parent's text).
local function countOn(slot, size)
  local K = SC.Kit
  local host = CreateFrame("Frame", nil, slot:GetParent()); host:SetAllPoints(slot); host:EnableMouse(false)
  host:SetFrameLevel((slot:GetFrameLevel() or 1) + 3)
  local fs = K.Text(host, "bold", size or 11, "tx", "RIGHT"); fs:SetPoint("BOTTOMRIGHT", slot, "BOTTOMRIGHT", -2, 2)
  if fs.SetShadowColor then fs:SetShadowColor(0, 0, 0, 1) end
  return fs
end

-- A UI.List row as an SL.Row: the list's own rounded hover plate is retired (SL.Row draws the hairline, the frost lift and the gold mark).
local function slRow(row)
  local SL = SC.Stormlight
  if row.hl then row.hl:Hide(); row.hl.Show = function() end; row.hl.SetShown = function() end end
  if row.mark then row.mark:Hide() end
  SL.Row(nil, { button = row })
  row.selColor = SC.Kit.p.gold
  return row
end
M.SLListRow = slRow

-- A lane: a tab on the field. Line 1 the decision's mark, its name and count (tracked capitals); line 2 its worth as a figure.
-- Chosen: goldHi words over a 3-unit gold foot; hover: a frost lift.
local function laneTab(parent, f)
  local K, SL = SC.Kit, SC.Stormlight
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(46)
  b.lift = K.Tex(b, nil, "BACKGROUND", K.p.frost); b.lift:SetAllPoints(); b.lift:SetAlpha(0)
  b.foot = K.Tex(b, nil, "ARTWORK", K.p.gold); b.foot:SetHeight(3); b.foot:SetPoint("BOTTOMLEFT", 0, 0); b.foot:SetPoint("BOTTOMRIGHT", 0, 0); b.foot:Hide()
  b.dot = K.Tex(b, nil, "ARTWORK"); b.dot:SetSize(6, 6); b.dot:SetPoint("TOPLEFT", 10, -10)
  b.title = SL.Label(b, f.label, "tertiary", 11.5); b.title:SetPoint("TOPLEFT", 22, -7)
  b.count = K.Text(b, "semi", 11.5, "tx3"); b.count:SetPoint("LEFT", b.title, "RIGHT", 6, 0)
  b.sub = K.Text(b, "semi", 13.5, "tx"); b.sub:SetPoint("TOPLEFT", 10, -24)
  b.filterID = f.id
  function b:Paint()
    local on, hv = filter == self.filterID, rawget(self, "hover") == true
    self.foot:SetShown(on)
    self.lift:SetAlpha(hv and 0.05 or 0)
    local c = on and K.p.goldHi or (hv and K.c.tx or K.c.tx2)
    self.title:SetTextColor(c[1], c[2], c[3])
  end
  function b:SetHover(on) self.hover = on and true or false; self:Paint() end   -- (callers before V11 lit the chosen lane with SetHover)
  b:SetScript("OnClick", function() filter = f.id; SC:RefreshTab("market") end)
  b:SetScript("OnEnter", function(self) self.hover = true; self:Paint() end)
  b:SetScript("OnLeave", function(self) self.hover = false; self:Paint() end)
  return b
end

-- A figure on the field: a tracked label over a numeral (the purse's Session / Hourly / Played).
local function figure(parent, label, w)
  local K, SL = SC.Kit, SC.Stormlight
  local s = CreateFrame("Frame", nil, parent)
  s:SetSize(w, 44)
  s.label = SL.Label(s, label, "tertiary", 11.5); s.label:SetPoint("TOPLEFT", 0, 0)
  s.value = K.Text(s, "semi", 16, "tx"); s.value:SetPoint("TOPLEFT", 0, -17); s.value:SetWidth(w - 4)
  s.sub = s.value   -- (the pre-V11 tile's sub line: the label now says what the figure is)
  function s:Set(v, sub, c)
    local size = 16
    K.SetFont(self.value, "semi", size); self.value:SetText(tostring(v or ""))
    -- the figure steps down (16 to 12.5) until it fits with room to spare, so a long purse reads whole instead of ending in "..."
    while size > 12.5 and (tonumber(self.value:GetStringWidth()) or 0) * 1.1 > w - 4 do
      size = math.max(12.5, size - 0.5); K.SetFont(self.value, "semi", size); self.value:SetText(tostring(v or ""))
    end
    local col = UI.color[c or "text"] or UI.color.text
    self.value:SetTextColor(col[1], col[2], col[3])
    if sub == "to next level" then self.label:SetLabel("To level") elseif sub == "played" then self.label:SetLabel("Played") end
  end
  return s
end

-- A goal: the name and its share, a gold SL.Bar, the amount under it, and a quiet remove glyph.
local function goalRow(parent, w)
  local K, SL = SC.Kit, SC.Stormlight
  local r = CreateFrame("Frame", nil, parent)
  r:SetSize(w, 46)
  r.title = K.Text(r, "semi", 13.5, "tx"); r.title:SetPoint("TOPLEFT", 0, -2); r.title:SetWidth(w - 90)
  r.meta = K.Text(r, "semi", 13, "tx2", "RIGHT"); r.meta:SetPoint("TOPRIGHT", -24, -2); r.meta:SetWidth(60)
  r.bar = SL.Bar(r, 4, "gold"); r.bar:SetPoint("TOPLEFT", 0, -22); r.bar:SetPoint("TOPRIGHT", -24, -22)
  r.sub = K.Text(r, "text", 12, "tx3"); r.sub:SetPoint("TOPLEFT", 0, -31); r.sub:SetWidth(w - 24)
  r.del = SC.Kit.IconButton(r, "close", 18, nil); r.del:SetPoint("TOPRIGHT", 2, 2)
  function r:Set(o)
    self.title:SetText(o.title or ""); self.sub:SetText(o.sub or ""); self.meta:SetText(o.meta or "")
    self.bar:SetKind(o.state == "done" and "pos" or "gold"); self.bar:SetFrac(o.frac or 0)
    local c = o.state == "done" and K.c.pos or K.c.tx2
    self.meta:SetTextColor(c[1], c[2], c[3])
  end
  return r
end

-- An opportunity: an SL.Row with the title (up to three lines), the amount right, one quiet line under it.
local function oppRow(parent, w)
  local K, SL = SC.Kit, SC.Stormlight
  local o = CreateFrame("Button", nil, parent)
  o:SetSize(w, 52)
  SL.Row(nil, { button = o })
  o.title = K.Text(o, "semi", 13.5, "tx"); o.title:SetPoint("TOPLEFT", 0, -8); o.title:SetWidth(w - 70); o.title:SetWordWrap(true)
  o.sub = K.Text(o, "text", 12, "tx3"); o.sub:SetPoint("TOPLEFT", o.title, "BOTTOMLEFT", 0, -3); o.sub:SetWidth(w - 4); o.sub:SetWordWrap(true)
  o.meta = K.Text(o, "semi", 13, "tx", "RIGHT"); o.meta:SetPoint("TOPRIGHT", -2, -8); o.meta:SetWidth(66)
  function o:Set(spec)
    self.title:SetText(spec.title or ""); self.sub:SetText(spec.sub or ""); self.meta:SetText(spec.meta or "")
  end
  return o
end

local function build(p)
  local K, SL = SC.Kit, SC.Stormlight
  page = p
  -- Main: the bags' worth and where it goes, then one row per decision.
  local main = CreateFrame("Frame", nil, p)
  main:SetPoint("TOPLEFT", 0, 0); main:SetPoint("BOTTOMRIGHT", -SW - 28, 0)
  page.main = main

  -- The head, on the field: the bags' worth as a figure, a thin split bar, the decisions as lanes (they are the filters).
  local hero = CreateFrame("Frame", nil, main)
  hero:SetPoint("TOPLEFT", 4, -6); hero:SetPoint("TOPRIGHT", -6, -6); hero:SetHeight(HEAD_H)
  hero.kick = SL.Label(hero, "Your bags", "tertiary", 11.5); hero.kick:SetPoint("TOPLEFT", 0, -2)
  hero.big = SL.Display(hero, 32, K.c.tx); hero.big:SetPoint("TOPLEFT", -1, -18)
  hero.bigSub = K.Text(hero, "text", 13.5, "tx2"); hero.bigSub:SetPoint("BOTTOMLEFT", hero.big, "BOTTOMRIGHT", 12, 5)
  hero.meta = K.Text(hero, "text", 12, "tx3", "RIGHT"); hero.meta:SetPoint("TOPRIGHT", 0, -2)
  -- Where the bags go: a 4-unit split in the decisions' quiet colours on a void trough.
  hero.track = K.Tex(hero, nil, "BACKGROUND", K.p.abyss); hero.track:SetHeight(4)
  hero.track:SetPoint("TOPLEFT", 0, -64); hero.track:SetPoint("TOPRIGHT", 0, -64)
  hero.segs = {}
  for i = 1, 4 do local s = K.Tex(hero, nil, "ARTWORK"); s:SetHeight(4); hero.segs[i] = s end
  page.lanes = {}
  for i, f in ipairs(filters) do page.lanes[i] = laneTab(hero, f) end
  hero.rule = SL.Hairline(hero, 0.14); hero.rule:SetPoint("BOTTOMLEFT", 0, 0); hero.rule:SetPoint("BOTTOMRIGHT", 0, 0)
  page.hero = hero
  -- The bar and the lanes are sized from the head's width, so they are laid out again whenever it changes (the window resized, a different
  -- UI scale): live report, they ran out past the column into the next one.
  hero:HookScript("OnSizeChanged", function(_, w)
    w = tonumber(hero:GetWidth())
    if not w or w <= 0 or w == page.lastHeroW then return end
    page.lastHeroW = w
    if C_Timer and C_Timer.After then C_Timer.After(0, function() SC:RefreshTab("market") end) end
  end)

  -- The focal object: the one item worth moving first (SL.Focus), its worth as a figure, and the page's one gold action.
  local lead = CreateFrame("Button", nil, main)
  lead:SetHeight(LEAD_H)
  SL.Focus(lead)
  lead.socket = SL.Slot(CreateFrame("Frame", nil, lead), 56); lead.socket:SetPoint("TOPLEFT", 24, -20)
  lead.qty = countOn(lead.socket, 12)
  lead.kick = SL.Label(lead, "", SL.c.storm, 11.5); lead.kick:SetPoint("TOPLEFT", 98, -18)
  lead.verdict = M.VerdictChip(lead, 16); lead.verdict:SetPoint("LEFT", lead.kick, "RIGHT", 10, 0)
  lead.name = SL.Display(lead, 24, K.c.tx); lead.name:SetPoint("TOPLEFT", 97, -34)
  lead.why = K.Text(lead, "text", 13, "tx2"); lead.why:SetPoint("TOPLEFT", 98, -66)
  lead.value = SL.Display(lead, 26, K.c.tx); lead.value:SetJustifyH("RIGHT"); lead.value:SetPoint("TOPRIGHT", -22, -18); lead.value:SetWidth(220)
  lead.conf = K.Text(lead, "text", 12, "tx3", "RIGHT"); lead.conf:SetPoint("TOPRIGHT", -40, -52); lead.conf:SetWidth(220)
  lead.pips = pips(lead)
  for i, p2 in ipairs(lead.pips) do p2:SetPoint("TOPRIGHT", lead, "TOPRIGHT", -22 - (3 - i) * 6, -56) end
  lead.go = SL.Button(lead, "primary", "Show all", function(self)
    filter = (filter == rawget(self, "lane")) and "all" or (rawget(self, "lane") or "all"); SC:RefreshTab("market")
  end, 28)
  lead.go:SetPoint("BOTTOMLEFT", 98, 16)
  lead.go.tipText = "Shows only this decision's items (the lanes above do the same). Nothing is sold, sent or moved."
  lead:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  lead:SetScript("OnEnter", function(self) if self.it then showItemTip(self, self.it, "ANCHOR_LEFT") end end)
  lead:SetScript("OnLeave", function(self) SC.Tip.Hide(self) end)
  lead:SetScript("OnClick", function(self, btn)
    if btn == "RightButton" and self.it and self.it.info then
      local id = self.it.info.itemID
      SC.cdb.keepItems[id] = not SC.cdb.keepItems[id] or nil
      SC:RefreshTab("market")
    end
  end)
  function lead:SetHover() end   -- (the pre-V11 card's hover; the focal plate keeps its stormlight rim)
  lead:Hide()
  page.lead = lead

  bagList = UI.List(main, ROW_H, function(row)
    slRow(row)
    -- Item rows: the slot with its count, the name in its quality, why, and the value with how sure the price is. Section rows reuse the frame.
    row.tile = SL.Slot(CreateFrame("Frame", nil, row), 34); row.tile:SetPoint("LEFT", 8, 0)
    row.tile.SetEdge = function() end   -- (the pre-V11 socket's hover edge: the row's lift says it now)
    row.qtyText = countOn(row.tile, 10.5)
    row.qty = { text = row.qtyText, Show = function() row.qtyText:Show() end, Hide = function() row.qtyText:Hide() end, SetWidth = function() end }
    row.name = K.Text(row, "semi", 14, "tx"); row.name:SetPoint("TOPLEFT", 54, -8)
    row.why = K.Text(row, "text", 12, "tx3"); row.why:SetPoint("TOPLEFT", 54, -27)
    row.value = K.Text(row, "semi", 14, "tx", "RIGHT"); row.value:SetPoint("TOPRIGHT", -14, -8); row.value:SetWidth(150)
    row.verdict = M.VerdictChip(row, 16); row.verdict:SetPoint("TOPRIGHT", row, "TOPRIGHT", -(14 + 150 + 10), -7)
    row.conf = K.Text(row, "text", 11.5, "tx3", "RIGHT"); row.conf:SetPoint("TOPRIGHT", -36, -28); row.conf:SetWidth(170)
    row.pips = pips(row)
    for i, p2 in ipairs(row.pips) do p2:SetPoint("TOPRIGHT", row, "TOPRIGHT", -14 - (3 - i) * 6, -32) end
    -- Section rows: the decision's mark, its name in tracked capitals, the count, its worth and what happens next (a quiet stormlight word).
    row.disc = K.Tex(row, nil, "ARTWORK"); row.disc:SetSize(6, 6); row.disc:SetPoint("LEFT", 10, -2)
    row.head = SL.Label(row, "", "secondary", 12); row.head:SetPoint("LEFT", 24, -2)
    row.count = K.Text(row, "semi", 12, "tx3"); row.count:SetPoint("LEFT", row.head, "RIGHT", 8, 0)
    row.next = K.Text(row, "text", 12, "blue", "RIGHT"); row.next:SetPoint("RIGHT", -14, -2)
    row.worth = K.Text(row, "semi", 13.5, "tx", "RIGHT"); row.worth:SetPoint("RIGHT", row.next, "LEFT", -16, 0)
    -- The kept items, folded into a strip of slots.
    row.strip = {}
    for i = 1, 14 do local t = SL.Slot(CreateFrame("Frame", nil, row), 28); t:SetPoint("LEFT", 10 + (i - 1) * 33, 0); row.strip[i] = t end
    row.more = K.Text(row, "semi", 13, "tx2"); row.more:SetPoint("LEFT", 10 + 14 * 33 + 6, 0)
    row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    row:SetScript("OnClick", function(r, btn)
      if r.item.fold then filter = "keep"; SC:RefreshTab("market") return end
      if btn == "RightButton" and r.item.info then
        local id = r.item.info.itemID
        SC.cdb.keepItems[id] = not SC.cdb.keepItems[id] or nil
        SC:RefreshTab("market")
      end
    end)
    row.OnEnterRow = function(r)
      if r.item.fold then
        SC.Tip.Label(r, "Show every kept item", "left") return
      end
      if not r.item.info then return end
      showItemTip(r, r.item, "ANCHOR_LEFT")
    end
  end, function(row, it)
    local isSep, isFold = it.sep ~= nil, it.fold ~= nil
    row:EnableMouse(not isSep)
    for _, r in ipairs({ row.disc, row.head, row.count, row.next, row.worth }) do r:SetShown(isSep) end
    for _, r in ipairs({ row.tile, row.name, row.why, row.value, row.conf, row.verdict }) do r:SetShown(not isSep and not isFold) end
    for i, t in ipairs(row.strip) do t:SetShown(isFold and it.fold[i] ~= nil) end
    row.more:SetShown(isFold)
    for _, p2 in ipairs(row.pips) do p2:Hide() end
    row.qty:Hide()
    row.selected = false
    row.sep:SetAlpha(isSep and 0.16 or 0.08)
    if isSep then
      row.rowH = SEP_H
      local lane = LANE[it.lane]
      local c = lane.color
      row.disc:SetVertexColor(c[1], c[2], c[3], 0.9)
      row.head:SetLabel(it.sep); row.count:SetText(it.n and tostring(it.n) or "")
      row.worth:SetText(it.metaCopper and money(it.metaCopper) or (it.meta or "")); row.next:SetText(it.hint or "")
      -- a heading too long for its line (a long bank-alt name) says the short form instead ("Send to bank alt"; the name is on every row)
      local rw = (tonumber(row:GetWidth()) or 0) > 100 and row:GetWidth() or 600
      local used = 24 + 8 + (tonumber(row.count:GetStringWidth()) or 12) + 16 + (tonumber(row.worth:GetStringWidth()) or 60) + 16 + (tonumber(row.next:GetStringWidth()) or 100) + 14
      local function need() return math.ceil((tonumber(row.head:GetStringWidth()) or 100) * 1.07) + 2 end
      if need() > rw - used and it.sepShort then row.head:SetLabel(it.sepShort) end
      row.head:SetWidth(math.max(60, math.min(need(), rw - used)))
      local hc = it.hintTone == "dim" and K.c.tx3 or K.c.blue
      row.next:SetTextColor(hc[1], hc[2], hc[3])
      row.hover = false; row:PaintRow()
      return
    end
    row.rowH = isFold and 44 or nil
    row:PaintRow()
    if isFold then
      for i, t in ipairs(row.strip) do local f = it.fold[i]; if f then t:SetIcon(f.iconFileID); t:SetQuality(f.quality) end end
      row.more:SetText((it.extra > 0 and ("+" .. it.extra .. "  ") or "") .. K.col(K.c.blue, "Show all  ›"))
      return
    end
    row.tile:SetIcon(it.info.iconFileID); row.tile:SetQuality(it.info.quality)
    local vWord, vCol = verdictOf(it)
    row.verdict:Set(vWord, vCol)
    if it.qty > 1 then row.qty.text:SetText(it.qty); row.qty:Show() end
    local qc = K.qText[it.info.quality or 1] or K.qText[1]
    row.name:SetText(nameOf(it.info)); row.name:SetTextColor(qc[1], qc[2], qc[3])
    row.why:SetText(shortReason(it))
    local d = it.rec and it.rec.details or {}
    if it.value > 0 then
      row.value:SetText(money(it.value)); row.value:SetTextColor(K.c.tx[1], K.c.tx[2], K.c.tx[3])
      local steps = (d.auction == nil) and 3 or (CONF_STEPS[it.conf or "unknown"] or 0)
      local mult = vendorMultiple(it)
      row.conf:SetText(mult and K.col(K.c.tx3, mult) or "")
      paintPips(row, steps)
    else
      -- No value to show: the decision itself, in its colour.
      local label = it.rec and M:ActionLabel(it.rec) or (M.actions[it.action] or M.actions.keep)[1]
      row.value:SetText(UI.Sentence(label))
      local c = UI.color[DECISION_COLOR[it.action] or "text"]; row.value:SetTextColor(c[1], c[2], c[3])
      row.conf:SetText("")
    end
    if it.listNote then
      -- Listable only maybe: said in amber where the confidence line sits.
      row.conf:SetText(K.col(K.c.cau, it.listNote)); for _, p2 in ipairs(row.pips) do p2:Hide() end
    end
    -- the name shares its line with the chip and the value; the reason shares its line only with the confidence mark
    local rw = (tonumber(row:GetWidth()) or 600)
    local tw = math.max(160, rw - 54 - 250)
    local cw = math.max(24, math.ceil((tonumber(row.conf:GetStringWidth()) or 0) * 1.07) + 30)
    row.name:SetWidth(tw); row.why:SetWidth(math.max(tw, rw - 54 - 14 - cw - 12))
  end)
  bagList:SetEmpty("")
  -- Empty: the Market glyph, one line, one hint, on the field.
  page.empty = CreateFrame("Frame", nil, main)
  page.empty:SetSize(320, 120)
  page.empty.icon = SL.Glyph(page.empty, "market", 32, "idle"); page.empty.icon:SetPoint("TOP", 0, 0)
  page.empty.title = K.Text(page.empty, "semi", 16, "tx", "CENTER"); page.empty.title:SetPoint("TOP", page.empty.icon, "BOTTOM", 0, -12); page.empty.title:SetWidth(320)
  page.empty.hint = K.Text(page.empty, "text", 13, "tx3", "CENTER"); page.empty.hint:SetPoint("TOP", page.empty.title, "BOTTOM", 0, -6); page.empty.hint:SetWidth(320)
  page.empty:Hide()
  lead:SetPoint("TOPLEFT", hero, "BOTTOMLEFT", 0, -16); lead:SetPoint("TOPRIGHT", hero, "BOTTOMRIGHT", 0, -16)
  bagList:SetPoint("TOPLEFT", hero, "BOTTOMLEFT", 0, -8)
  bagList:SetPoint("BOTTOMRIGHT", -14, 8)

  -- The purse, on the field: gold as a figure, this session, goals, opportunities --------------------------------------------------------
  local side = CreateFrame("Frame", nil, p)
  side:SetPoint("TOPLEFT", main, "TOPRIGHT", 24, -6); side:SetPoint("BOTTOMRIGHT", -6, 4)
  local function section(text)
    local s = SL.Section(side, text, "tertiary", 11.5)
    s:SetWidth(SW - 4)
    return s
  end
  page.purseKick = SL.Label(side, "Purse", "tertiary", 11.5); page.purseKick:SetPoint("TOPLEFT", 0, -2)
  page.gold = SL.Display(side, 30, K.c.tx); page.gold:SetPoint("TOPLEFT", -1, -18)
  page.goldSub = K.Text(side, "text", 12, "tx3"); page.goldSub:SetPoint("TOPLEFT", 0, -56); page.goldSub:SetWidth(SW - 4)
  -- This session: three figures on the field (no tiles).
  page.stats = {}
  local fw = math.floor((SW - 8) / 3)
  local statNames = { "Session", "Hourly", "Played" }
  for i = 1, 3 do
    local t = figure(side, statNames[i], fw)
    t:SetPoint("TOPLEFT", (i - 1) * (fw + 4), -84)
    page.stats[i] = t
  end

  -- Goals: the name and share, a gold bar, the amount; a quiet remove glyph.
  page.goalLabel = section("Goals")
  page.goals = {}
  for i = 1, 4 do
    local row = goalRow(side, SW - 4)
    row.del:SetScript("OnClick", function() M:RemoveGoal(row.index); SC:RefreshTab("market") end)
    page.goals[i] = row
  end
  page.goalName = UI.Input(side, 146, 26)
  page.goalGold = UI.Input(side, 70, 26)
  page.goalGold:SetNumeric(true)
  page.goalName.hint = UI.Text(page.goalName, 12, "dim"); page.goalName.hint:SetPoint("LEFT", 8, 0); page.goalName.hint:SetText("New goal")
  page.goalGold.hint = UI.Text(page.goalGold, 12, "dim"); page.goalGold.hint:SetPoint("LEFT", 8, 0); page.goalGold.hint:SetText("Gold")
  for _, e in ipairs({ page.goalName, page.goalGold }) do
    e:HookScript("OnTextChanged", function(self) self.hint:SetShown((self:GetText() or "") == "") end)
  end
  page.reserve = false
  page.goalReserve = UI.Check(side, "Reserve it", function() return page.reserve end, function(v) page.reserve = v end,
    "Reserved gold is subtracted from what H3z0 UI says you can spend on training.")
  page.goalAdd = UI.Button(side, "Add", 62, 26, function()
    M:AddGoal(page.goalName:GetText() ~= "" and page.goalName:GetText() or "Goal", tonumber(page.goalGold:GetText()), page.reserve)
    page.goalName:SetText(""); page.goalGold:SetText("")
    SC:RefreshTab("market")
  end)

  -- Opportunities: rows on hairlines that grow with their wrapped title and carry the amount on the right; the full text is the tooltip.
  page.oppLabel = section("Opportunities")
  page.opps = {}
  for i = 1, 3 do
    local o = oppRow(side, SW - 4)
    o:HookScript("OnEnter", function(self) if self.fullText then SC.Tip.Show(self, { title = self.fullTitle, lines = { { self.fullText, nil, 0.75, 0.78, 0.82 } }, sides = { "left", "right" } }) end end)
    o:HookScript("OnLeave", function(self) SC.Tip.Hide(self) end)
    page.opps[i] = o
  end

  page.prices = UI.Text(side, 11.5, "dim")
  page.prices:SetPoint("BOTTOMLEFT", 0, 44); page.prices:SetWidth(SW - 4); page.prices:SetWordWrap(false)
  page.pricesHit = CreateFrame("Frame", nil, side)
  page.pricesHit:SetPoint("TOPLEFT", page.prices, "TOPLEFT", 0, 2); page.pricesHit:SetPoint("BOTTOMRIGHT", page.prices, "BOTTOMRIGHT", 0, -2)
  page.pricesHit:EnableMouse(true)
  page.pricesHit:SetScript("OnEnter", function(self) if rawget(page, "pricesTip") and (page.prices:GetText() or "") ~= "" then SC.Tip.Label(self, page.pricesTip, "top") end end)
  page.pricesHit:SetScript("OnLeave", function(self) SC.Tip.Hide(self) end)
  page.bankBtn = UI.Button(side, "", 176, 26, function() M:ToggleBankRole(); SC:RefreshTab("market") end)
  page.bankBtn.tooltip = "Mark this character as your bank alt. Other roles (enchanter, tailor, auctions...) are in the Roster."
  page.bankBtn:SetPoint("BOTTOMLEFT", 0, 8)
  page.side = side
end

local function refresh()
  if not page then return end
  local K = SC.Kit
  -- The purse.
  local money0 = U.Num(GetMoney()) or 0
  page.gold:SetText(money(money0))
  local chars = SC.Ledger and SC.Ledger:Characters() or {}
  page.goldSub:SetText("on " .. tostring(SC.player.name) .. (#chars > 1 and (" · " .. money(SC.Ledger:TotalGold(true)) .. " across " .. #chars .. " characters") or ""))
  local s = M:Session()
  page.stats[1]:Set((s.money >= 0 and "+" or "") .. money(s.money), "this session", s.money > 0 and "ok" or "text")
  page.stats[2]:Set(money(math.max(0, s.goldPerHour)), "per hour")
  if s.toLevel then page.stats[3]:Set(U.Duration(s.toLevel), "to next level")
  else page.stats[3]:Set(U.Duration(s.hours * 3600), "played") end

  local prog = M:GoalProgress()
  local y = -150
  page.goalLabel:ClearAllPoints(); page.goalLabel:SetPoint("TOPLEFT", 0, y)
  y = y - 28
  local activeSet = false
  for i, row in ipairs(page.goals) do
    local pgi = prog[i]
    row:ClearAllPoints(); row:SetPoint("TOPLEFT", 0, y)
    if pgi then
      row.index = i
      local done = pgi.frac >= 1
      local st = done and "done" or ((not activeSet) and "active" or "todo")
      if not done then activeSet = true end
      row:Set({ state = st, number = i, accent = K.p.gold, title = pgi.goal.name,
        sub = money(pgi.funded) .. " of " .. money(pgi.target) .. (pgi.goal.reserve and "  · reserved" or ""),
        meta = math.floor(math.min(1, pgi.frac) * 100 + 0.5) .. "%", frac = math.min(1, pgi.frac) })
      row:Show(); y = y - 54
    else
      row:Hide()
    end
  end
  page.goalName:ClearAllPoints(); page.goalName:SetPoint("TOPLEFT", 0, y - 2)
  page.goalGold:ClearAllPoints(); page.goalGold:SetPoint("LEFT", page.goalName, "RIGHT", 6, 0)
  page.goalAdd:ClearAllPoints(); page.goalAdd:SetPoint("LEFT", page.goalGold, "RIGHT", 6, 0)
  page.goalReserve:ClearAllPoints(); page.goalReserve:SetPoint("TOPLEFT", page.goalName, "BOTTOMLEFT", -2, -8)
  y = y - 78

  page.oppLabel:ClearAllPoints(); page.oppLabel:SetPoint("TOPLEFT", 0, y)
  y = y - 22
  local opps = M:Opportunities()
  local function short(t, n) t = tostring(t or ""); if #t <= n then return t end return (t:sub(1, n):gsub("%s+%S*$", "")) .. "..." end
  local full = false
  for i, o in ipairs(page.opps) do
    local op = opps[i]
    if op and not full then
      local c = SC.Price.confidence[op.conf or "unknown"] or SC.Price.confidence.unknown
      local conf = c[1]:sub(1, 1) .. c[1]:sub(2):lower() .. " confidence"
      local how = (op.how and op.how ~= "") and (op.how .. " ") or ""
      local fullText = how .. conf .. "."
      local hasGold = (op.gold or 0) > 0
      o.fullTitle, o.fullText = op.title, fullText
      -- the amount takes its measured width (a very large rate stays whole); the title has the rest (widths before the text, so it wraps there)
      local metaText = hasGold and (money(op.gold) .. (op.perHour and "/h" or "")) or ""
      o.meta:SetText(metaText)
      local mw = hasGold and math.min(150, math.ceil((tonumber(o.meta:GetStringWidth()) or 60) * 1.07) + 4) or 0
      o.meta:SetWidth(math.max(1, mw))
      -- (x 0.93: a client font up to 7 percent wider than the measured one still wraps where the height was worked out)
      o.title:SetWidth(math.floor((hasGold and (SW - 4 - mw - 10) or (SW - 4)) * 0.93))
      -- (V11 review: the sub-line is the confidence alone; how it is done is the row's tooltip)
      o:Set({ title = op.title, sub = conf, meta = metaText })
      local titleH = math.max(16, math.min(tonumber(o.title:GetStringHeight()) or 16, 48))
      local subH = math.max(14, math.min(tonumber(o.sub:GetStringHeight()) or 14, 30))
      local h = 8 + titleH + 3 + subH + 10
      -- Only what fits above the price note and the bank alt button.
      local sideH = (tonumber(page.side:GetHeight()) or 0) > 0 and page.side:GetHeight() or 600
      if -(y - h) > sideH - 84 then o:Hide(); full = true else
        o:ClearAllPoints(); o:SetPoint("TOPLEFT", 0, y); o:Show()
        o:SetHeight(h); y = y - h
      end
    else
      o:Hide()
    end
  end
  if #opps == 0 then
    local o = page.opps[1]
    o.fullText = nil
    o.title:SetWidth(SW - 4)
    o:Set({ title = M.launchNotes[1], sub = "", meta = "" })
    o:SetHeight(8 + math.max(16, math.min(tonumber(o.title:GetStringHeight()) or 16, 48)) + 12)
    o:ClearAllPoints(); o:SetPoint("TOPLEFT", 0, y); o:Show()
  end

  local store = SC.Price:Store()
  local hasAH = SC.Price.adapters[1].available() or store.lastScan
  local src = SC.Price.adapters[1].available() and "Auctionator" or
    (store.lastScan and ("H3z0 UI scan " .. U.Duration(time() - store.lastScan) .. " ago, " .. (store.lastScanItems or 0) .. " items") or "no auction data yet")
  -- (V11 review: one short line, shown only with auction data: with none, the head already says "vendor values only". The caveat is its tooltip.)
  -- (REFINEMENT R7: the visible line drops the "Prices:" prefix and the faction, which the tooltip keeps, so it fits at meta 12 in the narrowest window)
  page.prices:SetText(hasAH and src or "")
  page.pricesTip = "Prices: " .. src .. " · " .. SC.player.faction .. ". Listing prices, not sale prices."
  local me = SC.Ledger:Me()
  page.bankBtn:SetLabel(M:HasRole(me, "bank") and "Bank alt: this character" or "Make this my bank alt")

  -- Decisions: grouped (send, sell, keep, review), stacks merged.
  local all = M:Triage()
  local slots = #all
  for i, it in ipairs(all) do it.pos = i end
  local rank = { send = 1, sell = 2, keep = 3, review = 4 }
  table.sort(all, function(a, b)
    local ga, gb = rank[(GROUP_OF[a.action] or {}).id] or 9, rank[(GROUP_OF[b.action] or {}).id] or 9
    if ga ~= gb then return ga < gb end
    if (a.value or 0) ~= (b.value or 0) and ga <= 2 then return (a.value or 0) > (b.value or 0) end
    return a.pos < b.pos
  end)
  local rows = merge(all)
  table.sort(rows, function(a, b)
    local ga, gb = rank[(GROUP_OF[a.action] or {}).id] or 9, rank[(GROUP_OF[b.action] or {}).id] or 9
    if ga ~= gb then return ga < gb end
    if ga <= 2 and a.value ~= b.value then return a.value > b.value end
    return a.pos < b.pos
  end)
  local count, worth = {}, {}
  for _, it in ipairs(rows) do
    local g = GROUP_OF[it.action]
    if g then count[g.id] = (count[g.id] or 0) + 1; worth[g.id] = (worth[g.id] or 0) + (it.value or 0) end
  end
  local moving = (worth.send or 0) + (worth.sell or 0)

  -- The head: what the bags are worth, and where they go.
  local hero = page.hero
  hero.big:SetText(moving > 0 and money(moving) or (#rows .. " items"))
  hero.bigSub:SetText(moving > 0 and "ready to sell or send" or "")
  hero.meta:SetText(slots .. " slots · " .. (hasAH and ("priced from " .. src:gsub("^H3z0 UI ", "your ")) or "vendor values only"))
  local mc = hasAH and K.c.tx3 or K.c.cau
  hero.meta:SetTextColor(mc[1], mc[2], mc[3])
  local hw = (tonumber(hero:GetWidth()) or 0) > 0 and hero:GetWidth() or 560
  hero.meta:SetWidth(math.max(80, hw - 110))
  local trackW = hw
  local x, order = 0, { "send", "sell", "keep", "review" }
  local total = math.max(1, #rows)
  for i, id in ipairs(order) do
    local sgm = hero.segs[i]
    local w = math.floor(trackW * (count[id] or 0) / total + 0.5)
    local c = LANE[id].color
    sgm:SetVertexColor(c[1], c[2], c[3], id == "review" and 0.45 or 0.75)
    sgm:ClearAllPoints(); sgm:SetPoint("TOPLEFT", hero.track, "TOPLEFT", x, 0); sgm:SetWidth(math.max(0.01, w - (w > 2 and 1 or 0)))
    sgm:SetShown(w > 0)
    x = x + w
  end
  local lw = math.floor(trackW / #page.lanes)
  for i, b in ipairs(page.lanes) do
    b:ClearAllPoints(); b:SetPoint("TOPLEFT", hero.track, "BOTTOMLEFT", (i - 1) * lw, -12); b:SetWidth(i == #page.lanes and (trackW - (i - 1) * lw) or lw)
    local id = b.filterID
    local n = id == "all" and #rows or (count[id] or 0)
    local v = id == "all" and moving or (worth[id] or 0)
    b.count:SetText(tostring(n))
    b.sub:SetText((v > 0 and id ~= "keep") and money(v) or K.col(K.c.tx3, n == 1 and "1 item" or (n .. " items")))
    b.sub:SetWidth(lw - 16)
    local c = id == "all" and K.c.tx2 or LANE[id].color
    b.dot:SetVertexColor(c[1], c[2], c[3], id == "all" and 0.6 or 0.9)
    b:Paint()
  end

  -- The lead: the most valuable item to send or sell (not in the keep or review lanes).
  local leadRow
  for _, it in ipairs(rows) do
    local g = GROUP_OF[it.action]
    if g and (g.id == "send" or g.id == "sell") and (it.value or 0) > 0 and (filter == "all" or filter == g.id) then
      if not leadRow or it.value > leadRow.value then leadRow = it end
    end
  end
  local lead = page.lead
  if leadRow then
    lead.it = leadRow
    lead:Show()
    local g = GROUP_OF[leadRow.action]
    lead.kick:SetLabel(g.id == "send" and "Worth sending first" or "Worth selling first")
    lead.verdict:Set(verdictOf(leadRow))
    lead.socket:SetIcon(leadRow.info.iconFileID); lead.socket:SetQuality(leadRow.info.quality)
    local qc = K.qText[leadRow.info.quality or 1] or K.qText[1]
    lead.name:SetText(nameOf(leadRow.info)); lead.name:SetTextColor(qc[1], qc[2], qc[3])
    -- a long name steps down (24, 21, 18) before it is cut, and is then cut with "..." (the full name is the plate's tooltip)
    local nw = math.max(160, (tonumber(lead:GetWidth()) or 600) - 98 - 250)
    local full = nameOf(leadRow.info)
    for _, sz in ipairs({ 24, 21, 18 }) do
      SC.Kit.SetFont(lead.name, "title", sz); lead.name:SetText(full)
      if (tonumber(lead.name:GetStringWidth()) or 0) * 1.07 <= nw then break end
    end
    if (tonumber(lead.name:GetStringWidth()) or 0) * 1.07 > nw then
      local cut = full
      while #cut > 4 and (tonumber(lead.name:GetStringWidth()) or 0) * 1.07 > nw do
        cut = cut:sub(1, -2):gsub("%s+$", ""); lead.name:SetText(cut .. "...")
      end
    end
    lead.qty:SetText(leadRow.qty > 1 and tostring(leadRow.qty) or "")
    lead.why:SetText(shortReason(leadRow))
    lead.value:SetText(money(leadRow.value))
    local d = leadRow.rec and leadRow.rec.details or {}
    local mult = vendorMultiple(leadRow)
    lead.conf:SetText(mult or "")
    paintPips(lead, (d.auction == nil) and 3 or (CONF_STEPS[leadRow.conf or "unknown"] or 0))
    lead.go.lane = g.id
    lead.go:SetLabel(filter == g.id and "Show everything" or ((g.id == "send" and "Show all to send" or "Show all to sell") .. " (" .. (count[g.id] or 0) .. ")"))
    local tw = math.max(160, (tonumber(lead:GetWidth()) or 600) - 98 - 250)
    lead.name:SetWidth(tw); lead.why:SetWidth(tw)
    bagList:SetPoint("TOPLEFT", lead, "BOTTOMLEFT", 0, -10)
  else
    lead.it = nil; lead:Hide()
    bagList:SetPoint("TOPLEFT", hero, "BOTTOMLEFT", 0, -8)
  end

  -- The list: section rows, item rows, and the folded keepers.
  local bank = M:BankAlt()
  local items, last = {}, nil
  local fold = {}
  for idx, it in ipairs(rows) do
    local g = GROUP_OF[it.action]
    if g and (filter == "all" or g.id == filter) then
      if filter == "all" and g ~= last then
        local title, hint, tone = g.label, nil, nil
        if g.id == "send" then
          title = bank and ("Send to " .. bank.name) or "Send to alts"; hint = "Attach at a mailbox"
        elseif g.id == "sell" then hint = SC.settings.autoSellJunk and "Junk sells at the next vendor" or nil; tone = "dim"
        elseif g.id == "review" then hint = "Check the auction house"; tone = "dim" end
        local wc = ((worth[g.id] or 0) > 0 and g.id ~= "keep") and worth[g.id] or nil
        table.insert(items, { sep = title, sepShort = (g.id == "send" and bank) and "Send to bank alt" or nil, lane = g.id, n = count[g.id], meta = wc and U.Money(wc, true) or nil, metaCopper = wc, hint = hint, hintTone = tone })
        last = g
      end
      -- Plain keepers (consumables, soulbound) fold into one strip in the
      -- overview; decisions (equip, keep for spec, quest) stay rows.
      if it == leadRow then
        -- shown as the lead plate above
      elseif filter == "all" and it.action == "keep" then table.insert(fold, it)
      else table.insert(items, it) end
    end
    if filter == "all" and g and g.id == "keep" and #fold > 0 then
      local nextRow = rows[idx + 1]
      local nextG = nextRow and GROUP_OF[nextRow.action]
      if not nextG or nextG.id ~= "keep" then
        local icons = {}
        for i = 1, math.min(14, #fold) do icons[i] = fold[i].info end
        table.insert(items, { fold = icons, extra = #fold - #icons })
        fold = {}
      end
    end
  end
  -- The Sell lane is inclusive: after what Stormcall recommends selling come the items you could ALSO list, with their own
  -- recommendation (send to an alt, keep, review) kept visible as the section they sit in. Listing stays your call.
  if filter == "sell" then
    local extra, lastG = {}, nil
    for _, it in ipairs(rows) do
      local g = GROUP_OF[it.action]
      if g and g.id ~= "sell" then
        local st, short = M.Eligible:RowState(it)
        if st ~= "no" then
          local c = setmetatable({ listNote = (st == "maybe") and ("may not be listable: " .. tostring(short or "not confirmed")) or nil }, { __index = it })
          if g ~= lastG then
            table.insert(extra, { sep = "Also listable: " .. (g.id == "send" and "advised for alts" or (g.id == "keep" and "advised to keep" or "to review")),
              lane = g.id, hint = "Your call", hintTone = "dim" })
            lastG = g
          end
          table.insert(extra, c)
        end
      end
    end
    if #extra > 0 then
      local ws = (worth.sell or 0) > 0 and worth.sell or nil
      table.insert(items, 1, { sep = "Recommended to sell", lane = "sell", n = count.sell, meta = ws and U.Money(ws, true) or nil, metaCopper = ws })
      for _, x in ipairs(extra) do table.insert(items, x) end
    end
  end
  bagList:SetItems(items)
  local none = #items == 0 and not leadRow
  page.empty:SetShown(none)
  if none then
    page.empty:ClearAllPoints(); page.empty:SetPoint("TOP", hero, "BOTTOM", 0, -48)
    page.empty.title:SetText(#rows == 0 and "Your bags are empty" or "Nothing matches this filter")
    page.empty.hint:SetText(#rows == 0 and "Items worth selling, sending or keeping show up here." or "Pick another lane above.")
  end
end

SC:RegisterTab({ id = "market", title = "Gold Desk", order = 38, build = build, refresh = refresh, size = { 1100, 640 } })
SC:On("BAG_UPDATE_DELAYED", function() SC:RefreshTab("market") end)
SC:On("PLAYER_MONEY", function() SC:RefreshTab("market") end)
