-- Duo sync: share guide step, level, rested, mana, bags and quest
-- progress with a party member running Stormcall.

local SC = H3z0UI_SB
local U = SC.U
local UI = SC.UI
local J = SC.Journey
local Comm = SC.Comm

J.partner = nil

local function myState()
  local g = J:Active()
  local maxXP = U.Num(UnitXPMax("player")) or 1
  local rested = U.Num(GetXPExhaustion()) or 0
  local mana = U.Num(UnitPower("player", 0))
  local manaMax = U.Num(UnitPowerMax("player", 0))
  local manaPct = (mana and manaMax and manaMax > 0) and math.floor(mana / manaMax * 100) or -1
  return {
    g and g.id or "", g and J:Pointer(g) or 0, UnitLevel("player"),
    math.floor(U.XPPercent() * 100), math.floor(rested / maxXP * 100),
    manaPct, U.FreeBagSlots(), (GetBindLocation and GetBindLocation()) or "",
  }
end

local lastSent, lastSentAt = "", 0
local function sendState(force)
  if not U.Safe(IsInGroup) then return end
  local st = myState()
  local key = table.concat(st, ",")
  if not force and key == lastSent and GetTime() - lastSentAt < 20 then return end
  lastSent, lastSentAt = key, GetTime()
  Comm:Send("ST", unpack(st))
end

-- Quest progress: "qid:c:a/b,a/b" entries joined by ";", chunked.
local function sendQuests()
  if not U.Safe(IsInGroup) then return end
  local entries = {}
  for qid, q in pairs(J.logByID) do
    local objs = {}
    for _, o in ipairs(q.objectives or {}) do
      table.insert(objs, (U.Num(o.numFulfilled) or 0) .. "/" .. (U.Num(o.numRequired) or 0))
    end
    table.insert(entries, qid .. ":" .. (q.complete and 1 or 0) .. ":" .. table.concat(objs, ","))
  end
  local chunks, cur = {}, ""
  for _, e in ipairs(entries) do
    if #cur + #e + 1 > 220 then table.insert(chunks, cur); cur = "" end
    cur = (cur == "" and e) or (cur .. ";" .. e)
  end
  table.insert(chunks, cur)
  for i, c in ipairs(chunks) do Comm:Send("QL", i, #chunks, c) end
end

local questTimer
local function queueQuests()
  if questTimer then return end
  questTimer = C_Timer.NewTimer(2, function() questTimer = nil; sendQuests() end)
end

local questsOf = {}       -- partner name -> their last quest list (kept if the partner record is rebuilt)

Comm:Handle("ST", function(name, guide, step, level, xp, rested, mana, bags, hearth)
  local p = J.partner
  if not p or p.name ~= name then
    p = { name = name, quests = questsOf[name] or {} }
    J.partner = p
    -- A partner we have just (re)found: ask for their quests again.
    if not questsOf[name] then Comm:Send("QR") end
  end
  p.online = true
  p.seen = time()
  p.guide, p.step = guide, tonumber(step)
  p.level, p.xp, p.rested = tonumber(level), tonumber(xp), tonumber(rested)
  p.mana, p.bags, p.hearth = tonumber(mana), tonumber(bags), hearth
  SC:Fire("SC_PARTNER_UPDATE", p)
  J:QueueUpdate()
end)

local incoming = {}
Comm:Handle("QL", function(name, idx, total, data)
  idx, total = tonumber(idx), tonumber(total)
  if idx == 1 then incoming[name] = {} end
  local buf = incoming[name]
  if not buf then return end
  for entry in (data or ""):gmatch("[^;]+") do
    local qid, c, objs = entry:match("^(%d+):(%d):?(.*)$")
    if qid then
      local list = {}
      for a, b in (objs or ""):gmatch("(%d+)/(%d+)") do table.insert(list, { tonumber(a), tonumber(b) }) end
      buf[tonumber(qid)] = { complete = c == "1", objs = list }
    end
  end
  if idx == total then
    questsOf[name] = buf
    if J.partner and J.partner.name == name then
      J.partner.quests = buf
      SC:Fire("SC_PARTNER_UPDATE", J.partner)
    end
    incoming[name] = nil
  end
end)

-- Asked for our quest list: send it.
Comm:Handle("QR", function() sendState(true); sendQuests() end)

SC:Listen("SC_PEER", function() sendState(true); sendQuests() end)
SC:On("GROUP_ROSTER_UPDATE", function()
  local p = J.partner
  if not p then return end
  -- They have left only if the game no longer lists them (checked by name, with
  -- or without a space) and we haven't heard from them for a while.
  local gone = not U.Safe(IsInGroup) or (not Comm:InGroup(p.name) and (not p.seen or time() - p.seen > 90))
  if gone then
    J.partner = nil
    SC:Fire("SC_PARTNER_UPDATE", nil)
  end
end)
SC:Listen("SC_JOURNEY_UPDATE", function() sendState(); queueQuests() end)

local beat, questBeat = 0, 0
local hb = CreateFrame("Frame")
hb:SetScript("OnUpdate", function(_, dt)
  beat = beat + dt
  if beat > 5 then
    beat = 0
    sendState()
    questBeat = (questBeat or 0) + 1
    if questBeat >= 12 and J.partner then questBeat = 0; sendQuests() end
    if J.partner and J.partner.seen and time() - J.partner.seen > 60 then
      J.partner.online = false
      SC:Fire("SC_PARTNER_UPDATE", J.partner)
    end
  end
end)

---------------------------------------------------------------------------
-- Quest diff for the Journey panel
---------------------------------------------------------------------------
function J:QuestDiff()
  local p = J.partner
  if not p or not p.quests then return {}, {} end
  local onlyMe, onlyThem = {}, {}
  for qid, q in pairs(J.logByID) do
    if not p.quests[qid] then table.insert(onlyMe, q.title) end
  end
  for qid in pairs(p.quests) do
    if not J.logByID[qid] then
      local ex = SC.db.explorer.quests[qid]
      local title = (ex and ex.t) or (C_QuestLog and U.Safe(C_QuestLog.GetTitleForQuestID, qid)) or ("quest " .. qid)
      table.insert(onlyThem, title)
    end
  end
  table.sort(onlyMe)
  table.sort(onlyThem)
  return onlyMe, onlyThem
end

function J:PartnerProgress(qid)
  local p = J.partner
  if not (p and p.quests and qid) then return nil end
  local q = p.quests[qid]
  if not q then return nil end
  if q.complete then return "done" end
  local parts = {}
  for _, o in ipairs(q.objs) do table.insert(parts, o[1] .. "/" .. o[2]) end
  return table.concat(parts, " ")
end

---------------------------------------------------------------------------
-- Duo chip HUD
---------------------------------------------------------------------------
local chip = CreateFrame("Frame", nil, UIParent)
chip:SetSize(222, 70)
chip:SetFrameStrata("LOW")
-- V11 HUD plate (SL.Plate, chamfer S, the step card's family): ink at .90, a slate rim, an inner top light, a 1-unit void outline outside it.
-- No now-edge: the step card is the focal plate; this one is secondary.
local DK = SC.Kit
local SL = SC.Stormlight
local SLC = SL.c
chip.sl = SL.Plate(chip, "S", nil, "journey")
chip.fill, chip.edge = chip.sl.fill, chip.sl.rim
DK.DesignAlpha(chip.fill, 0.90)
chip.outline = DK.Slice(chip, "CutSEdge", 9, "BACKGROUND", SLC.void, -6)
DK.DesignAlpha(chip.outline, 0.85)
chip.outline:SetPoint("TOPLEFT", -1, 1); chip.outline:SetPoint("BOTTOMRIGHT", 1, -1)
chip.kit = { body = chip.fill, shadow = chip.outline, edge = chip.edge }
chip.name = DK.Text(chip, "semi", 13.5, "tx")
chip.name:SetPoint("TOPLEFT", 14, -9)
chip.state = DK.Text(chip, "semi", 11.5, "pos", "RIGHT")
chip.state:SetPoint("TOPRIGHT", -14, -10)
chip.obj = DK.Text(chip, "text", 12, "tx2")
chip.obj:SetPoint("TOPLEFT", chip.name, "BOTTOMLEFT", 0, -3)
chip.obj:SetPoint("RIGHT", -14, 0)
chip.obj:SetWordWrap(false)
-- their XP: a gold bar (SL.Bar), the rested share in the tooltip's words below it (same SetValue(xp, rested) as the old UI.Bar)
chip.xp = SL.Bar(chip, 3, "gold"); chip.xp:SetSize(194, 3)
function chip.xp:SetValue(v) self:SetFrac(v or 0) end
chip.xp:SetPoint("TOPLEFT", chip.obj, "BOTTOMLEFT", 0, -5)
chip.foot = DK.Text(chip, "text", 11.5, "tx3")
chip.foot:SetPoint("TOPLEFT", chip.xp, "BOTTOMLEFT", 0, -5)
chip.foot:SetPoint("RIGHT", -14, 0)
chip:Hide()
UI.Movable(chip, "duo", { "TOPLEFT", UIParent, "TOPLEFT", 20, -490 }, { group = "guide" })
-- Right-click hides it (Settings: Duo partner chip brings it back).
chip:EnableMouse(true)
chip:SetScript("OnMouseUp", function(_, btn)
  if btn == "RightButton" then
    SC.settings.duoChip = false
    chip:Hide()
    SC:Print("Duo partner panel hidden. /h3z0ui duo on, or Settings > Duo partner chip, brings it back.")
  end
end)
chip:SetScript("OnEnter", function(self)
  if SC.Tip then SC.Tip.Show(self, { title = "Your duo partner", lines = { { "Where they are on the route, their XP and anything they're short of. Right-click to hide; Edit layout to move.", nil, 0.8, 0.85, 0.9 } }, sides = { "right", "left", "bottom" } }) end
end)
chip:SetScript("OnLeave", function(self) if SC.Tip then SC.Tip.Hide(self) end end)
SC.HUD:Register(chip, { dim = false })

local function updateChip()
  local p = J.partner
  if p and SC.Comm and SC.Comm.IsSelf and SC.Comm:IsSelf(p.name) then J.partner = nil; p = nil end
  if not (SC.settings.duoChip and p) then chip:Hide() return end
  chip:Show()
  chip.name:SetText(p.name .. "  " .. UI.C("muted", tostring(p.level or "?")))
  local g = J:Active()
  local mine = g and J:Pointer(g) or 0
  if not p.online then
    chip.state:SetText(UI.C("muted", "offline"))
  elseif g and p.guide == g.id then
    local d = (p.step or 0) - mine
    if d == 0 then chip.state:SetText(UI.C("ok", "same step"))
    elseif d > 0 then chip.state:SetText(UI.C("gold", d .. " ahead"))
    else chip.state:SetText(UI.C("gold", (-d) .. " behind")) end
  else
    chip.state:SetText(UI.C("muted", "other guide"))
  end
  -- Their progress on your quest, else the step they're on (live: this
  -- line showed your own step, so it looked like theirs was stuck).
  local t = J.target
  local prog = t and t.questID and J:PartnerProgress(t.questID)
  local pg = p.guide and J.guides[p.guide]
  local ps = pg and p.step and pg.steps[p.step]
  chip.obj:SetText(prog and ("On your quest: " .. prog) or (ps and ("Their step: " .. J:StepText(ps))) or "")
  chip.xp:SetValue((p.xp or 0) / 100, (p.rested or 0) / 100)
  local warn = {}
  table.insert(warn, (p.xp or 0) .. "% XP")
  if (p.rested or 0) > 0 then table.insert(warn, "rested +" .. p.rested .. "%") end
  if p.mana and p.mana >= 0 and p.mana < 35 then table.insert(warn, UI.C("gold", "mana " .. p.mana .. "%")) end
  if p.bags and p.bags <= 2 then table.insert(warn, UI.C("danger", p.bags .. " bag slots")) end
  chip.foot:SetText(table.concat(warn, " · "))
end

SC:Listen("SC_PARTNER_UPDATE", updateChip)
SC:Listen("SC_JOURNEY_UPDATE", updateChip)
SC:Listen("SC_SETTINGS_CHANGED", updateChip)

SC:RegisterSlash("duo", "duo partner panel: on|off", function(arg)
  local a = (arg or ""):lower():match("^%s*(%S*)")
  if a == "on" or a == "off" then
    SC.settings.duoChip = (a == "on")
    SC:Print("Duo partner panel " .. a .. ".")
    updateChip()
  else
    local p = J.partner
    SC:Print("Duo partner panel " .. (SC.settings.duoChip and "on" or "off") .. ". Partner: " .. (p and p.name or "none in your group with H3z0 UI") .. ".")
  end
end)
