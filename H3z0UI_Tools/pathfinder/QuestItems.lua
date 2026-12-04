-- Quest items on the step card: the item a quest gives you to use (Foreman's
-- Blackjack for Lazy Peons, a bottle to fill, a totem to plant) as a button
-- beside that quest on the card, so you click it there instead of opening
-- your bags. The game says which quests have one: GetQuestLogSpecialItemInfo.
--
-- Using an item needs the game's secure button (SecureActionButtonTemplate,
-- type "item"): your click uses it, exactly like clicking it in your bags.
-- Stormcall never clicks it for you. The game forbids creating, moving,
-- showing or changing such buttons in combat, so they're set up out of
-- combat; in combat they keep what they had, and a change waits until
-- combat ends. They're parented to UIParent (not the card), so the card
-- itself stays free to move and hide in combat.
-- 0.4.51 (audit): parenting alone was not enough: a secure button ANCHORED to
-- the card (or its title or rows) makes the card protected too, and the card
-- lays itself out in fights (quest progress, the distance line), which the
-- game then blocked ("Interface action failed"). The buttons now hang from
-- UIParent at the card's place on screen, worked out out of combat, and are
-- re-placed (out of combat) when the card moves or relays out.

local SC = H3z0UI_SB
local U = SC.U
local K = SC.Kit
local J = SC.Journey
local card = J.card

local Q = {}
J.QuestItems = Q
Q.SIZE = 28
Q.MAX = 4
Q.buttons = {}
Q.pending = false

local function inCombat() return InCombatLockdown and InCombatLockdown() end

-- Quest log index for a quest id (modern and classic-style logs).
function Q:LogIndex(qid)
  if not qid then return nil end
  if C_QuestLog and C_QuestLog.GetLogIndexForQuestID then
    local i = U.Num(U.Safe(C_QuestLog.GetLogIndexForQuestID, qid))
    if i and i > 0 then return i end
  end
  if GetNumQuestLogEntries and GetQuestLogTitle then
    for i = 1, (U.Num(U.Safe(GetNumQuestLogEntries)) or 0) do
      local _, _, _, isHeader, _, _, _, id = U.Safe(GetQuestLogTitle, i)
      if not isHeader and U.Num(id) == qid then return i end
    end
  end
  return nil
end

-- -> { link, icon, itemID, index } or nil
function Q:ItemFor(qid)
  local i = Q:LogIndex(qid)
  if not i or not GetQuestLogSpecialItemInfo then return nil end
  local link, icon = U.Safe(GetQuestLogSpecialItemInfo, i)
  if type(link) ~= "string" or link == "" then return nil end
  local id = tonumber(link:match("item:(%d+)"))
  if not id then return nil end
  return { link = link, icon = icon, itemID = id, index = i }
end

local function button(n)
  local b = Q.buttons[n]
  if b then return b end
  b = CreateFrame("Button", "H3z0UISBQuestItem" .. n, UIParent, "SecureActionButtonTemplate")
  b:SetSize(Q.SIZE, Q.SIZE)
  b:SetFrameStrata("MEDIUM")
  b:RegisterForClicks("AnyUp", "AnyDown")
  -- 0.4.15 blackout: textures only (the secure button's attributes, parent and anchors are untouched); placed out of combat
  if SC.Blackout and SC.Blackout.Ink then SC.Blackout:Ink(b, "slot", { area = "journey", shape = "cuts", margin = 9 }) end
  -- V11 slot (ART_DIRECTION sections 5 and 7; textures only, attributes, parent and anchors are untouched): a void chamfer-S well, the icon
  -- cropped and masked to the chamfer, a slate rim (frost on hover, gold while pressed), the highlight masked to the same shape.
  local SC_ = SC.Stormlight and SC.Stormlight.c or {}
  local RIM, HOV, PRS = SC_.slate or K.c.steel, SC_.frost or K.c.tx, SC_.gold or K.c.brass
  b.well = K.Slice(b, "CutS", 9, "BACKGROUND", { 0.012, 0.016, 0.024, 0.92 }, -2); b.well:SetAllPoints()
  b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetPoint("TOPLEFT", 2.5, -2.5); b.icon:SetPoint("BOTTOMRIGHT", -2.5, 2.5)
  b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
  if b.CreateMaskTexture and b.icon.AddMaskTexture then
    b.mask = b:CreateMaskTexture()
    b.mask:SetTexture(K.tex("CutS"), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE"); b.mask:SetAllPoints(b.icon)
    b.icon:AddMaskTexture(b.mask)
  end
  b.edge = K.Slice(b, "CutSEdge", 9, "OVERLAY", { RIM[1], RIM[2], RIM[3], 0.55 }); b.edge:SetAllPoints()
  b.hl = b:CreateTexture(nil, "HIGHLIGHT"); b.hl:SetPoint("TOPLEFT", 2.5, -2.5); b.hl:SetPoint("BOTTOMRIGHT", -2.5, 2.5); b.hl:SetColorTexture(1, 1, 1, 0.15)
  if b.mask and b.hl.AddMaskTexture then b.hl:AddMaskTexture(b.mask) end
  b.cd = CreateFrame("Cooldown", nil, b, "CooldownFrameTemplate"); b.cd:SetAllPoints()
  b:SetScript("OnEnter", function(self)
    if not self.link then return end
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    if GameTooltip.SetHyperlink then GameTooltip:SetHyperlink(self.link) end
    GameTooltip:AddLine("Click to use it (" .. (self.quest or "quest") .. ").", 0.55, 0.75, 1, true)
    GameTooltip:Show()
  end)
  b:SetScript("OnLeave", function() GameTooltip:Hide() end)
  b:HookScript("OnEnter", function(self) self.edge:SetVertexColor(HOV[1], HOV[2], HOV[3], 0.85) end)
  b:HookScript("OnLeave", function(self) self.edge:SetVertexColor(RIM[1], RIM[2], RIM[3], 0.55) end)
  b:HookScript("OnMouseDown", function(self) self.edge:SetVertexColor(PRS[1], PRS[2], PRS[3], 1); self.icon:SetAlpha(0.8) end)
  b:HookScript("OnMouseUp", function(self) self.icon:SetAlpha(1) end)
  b:Hide()
  Q.buttons[n] = b
  return b
end

-- What the card shows, top to bottom: the step's quest (beside the title),
-- then each "Also here" row, then each TRACKED quest.
-- 0.4.68 (owner 2026-11-20: "the quest items that are required to be used are not showing up next to the quest tracking location ... its
-- now gone again"): the card's tracker (card.trk, the TRACKED section) replaced "Also here" as the place quests are listed, and this list
-- never read it, so a tracked quest's item (Winterhoof Cleansing's water bottle) got no button. Tracked rows are read now too.
function Q:Wanted()
  local out = {}
  if not (card and card:IsShown()) or SC.settings.cardQuestItems == false then return out end
  local seen = {}
  local function add(qid, anchor, quest)
    if #out >= Q.MAX or not qid or seen[qid] or not (anchor and anchor:IsShown()) then return end
    local it = Q:ItemFor(qid)
    if it then seen[qid] = true; it.anchor = anchor; it.qid = qid; it.quest = quest; table.insert(out, it) end
  end
  add(rawget(card, "questID"), card.title, card.title:GetText())
  for _, r in ipairs(card.also or {}) do add(rawget(r, "qid"), r, r.title and r.title:GetText()) end
  for _, r in ipairs(card.trk or {}) do add(rawget(r, "qid"), r, rawget(r, "fullTitle") or (r.title and r.title:GetText())) end
  return out
end

-- Where a button goes: just left of the card, level with its quest line, in UIParent units (never anchored to the card: see the top).
-- Readable numbers only; an unreadable answer leaves the button where it was. Out of combat only.
function Q.Place(b, anchor)
  if inCombat() then return false end
  b.placedFor = anchor
  local us = U.Num(UIParent:GetEffectiveScale())
  local cs, l = U.Num(card:GetEffectiveScale()), U.Num(card:GetLeft())
  local as, t = U.Num(anchor and anchor:GetEffectiveScale()), U.Num(anchor and anchor:GetTop())
  if not (us and us > 0 and cs and l and as and t) then return false end
  local x, y = l * cs / us - 4, t * as / us + 2
  local key = string.format("%.1f,%.1f", x, y)
  if b.placedAt == key then return true end
  b:ClearAllPoints()
  b:SetPoint("TOPRIGHT", UIParent, "BOTTOMLEFT", x, y)
  b.placedAt = key
  return true
end
-- The card moved or relaid out (out of combat): its buttons follow. A light check twice a second while a button is up.
function Q:Follow()
  if inCombat() then return end
  for _, b in ipairs(Q.buttons) do
    if b:IsShown() and b.placedFor and b.itemAttr then
      -- (a button whose place was not readable yet waits unseen, then appears once placed)
      if Q.Place(b, b.placedFor) and (U.Num(b:GetAlpha()) or 1) < 1 then b:SetAlpha(1) end
    end
  end
end
if C_Timer and C_Timer.NewTicker then C_Timer.NewTicker(0.5, function() pcall(Q.Follow, Q) end) end

function Q:Update()
  if inCombat() then Q.pending = true; return end
  Q.pending = false
  local want = Q:Wanted()
  for n = 1, Q.MAX do
    local it = want[n]
    local b = (it or Q.buttons[n]) and button(n)
    if b then
      if it then
        b:SetAttribute("type", "item")
        b:SetAttribute("item", "item:" .. it.itemID)
        b.itemAttr = "item:" .. it.itemID
        b.link, b.quest, b.index = it.link, it.quest, it.index
        b.icon:SetTexture(it.icon or select(5, U.Safe((C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant, it.itemID)) or 134400)
        b:SetAlpha(Q.Place(b, it.anchor) and 1 or 0)
        b:Show()
      else
        b:SetAttribute("type", nil); b:SetAttribute("item", nil); b.itemAttr = nil
        b.link, b.index = nil, nil
        b:Hide()
      end
    end
  end
  Q:Cooldowns()
end

function Q:Cooldowns()
  for _, b in ipairs(Q.buttons) do
    if b:IsShown() and b.index and GetQuestLogSpecialItemCooldown then
      local start, dur, enable = U.Safe(GetQuestLogSpecialItemCooldown, b.index)
      if U.Num(start) and U.Num(dur) and U.Num(dur) > 0 and b.cd.SetCooldown then b.cd:SetCooldown(start, dur) end
    end
  end
end

-- In combat a hidden card can't take its secure buttons with it: they go
-- see-through until combat ends, then hide properly.
local function cardHidden()
  if inCombat() then
    for _, b in ipairs(Q.buttons) do b:SetAlpha(0) end
    Q.pending = true
  else
    Q:Update()
  end
end
if card then
  card:HookScript("OnHide", cardHidden)
  card:HookScript("OnShow", function() C_Timer.After(0, function() Q:Update() end) end)
end

local queued
local function soon()
  if queued then return end
  queued = true
  C_Timer.After(0.2, function() queued = nil; Q:Update() end)
end
SC:Listen("SC_CARD_DRAWN", soon)
SC:On("QUEST_LOG_UPDATE", soon)
SC:On("BAG_UPDATE_DELAYED", soon)
SC:On("PLAYER_REGEN_ENABLED", function() if Q.pending then Q:Update() end end)
SC:On("BAG_UPDATE_COOLDOWN", function() Q:Cooldowns() end)
