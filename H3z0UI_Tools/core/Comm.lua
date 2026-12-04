-- Party sync over addon messages. Messages are "TYPE|field|field...".
-- Sends are queued and retried, because the client can block addon
-- messages during combat in some content.

local SC = H3z0UI_SB
local U = SC.U
local Comm = {}
SC.Comm = Comm

Comm.prefix = "STORMCALL"
Comm.handlers = {}
Comm.peers = {}        -- sender name -> { last = time, version }

local queue = {}
local registered = false

SC:OnReady(function()
  if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
    registered = pcall(C_ChatInfo.RegisterAddonMessagePrefix, Comm.prefix)
  end
end)

function Comm:Handle(msgType, fn)
  Comm.handlers[msgType] = fn
end

local function channel()
  if U.Safe(IsInGroup, LE_PARTY_CATEGORY_INSTANCE) then return "INSTANCE_CHAT" end
  if U.Safe(IsInRaid) then return "RAID" end
  if U.Safe(IsInGroup) then return "PARTY" end
  return nil
end

function Comm:Send(msgType, ...)
  local parts = { msgType }
  for i = 1, select("#", ...) do
    local v = select(i, ...)
    parts[#parts + 1] = tostring(v == nil and "" or v):gsub("|", "/")
  end
  local msg = table.concat(parts, "|")
  if #msg > 250 then msg = msg:sub(1, 250) end
  table.insert(queue, msg)
  if #queue > 30 then table.remove(queue, 1) end
end

local function flush()
  if not registered or #queue == 0 then return end
  local ch = channel()
  if not ch then wipe(queue) return end
  local msg = queue[1]
  local ok, result = pcall(C_ChatInfo.SendAddonMessage, Comm.prefix, msg, ch)
  -- Newer clients return a result code; anything but success means retry later.
  if ok and (result == nil or result == true or result == 0 or (Enum and Enum.SendAddonMessageResult and result == Enum.SendAddonMessageResult.Success)) then
    table.remove(queue, 1)
  end
end

local ticker = CreateFrame("Frame")
local elapsed = 0
ticker:SetScript("OnUpdate", function(_, dt)
  elapsed = elapsed + dt
  if elapsed > 0.25 then
    elapsed = 0
    flush()
  end
end)

-- Is a sender you? Live: Forever names can have a space (a first and
-- last name) and your own group messages come back to you; the plain name
-- check missed them, so you showed up as your own duo partner. Checked
-- several ways; a secret or odd value counts as "not sure", never as you.
local function norm(s)
  if type(s) ~= "string" or U.IsSecret(s) then return nil end
  return (s:gsub("%-.*$", ""):gsub("%s+", ""):lower())
end
function Comm:IsSelf(sender)
  if not sender then return false end
  if UnitIsUnit then
    local ok, same = pcall(UnitIsUnit, sender, "player")
    if ok and same == true then return true end
  end
  local me = norm(U.Safe(UnitName, "player")) or norm(SC.player and SC.player.name)
  local who = norm(sender)
  if me and who and me == who then return true end
  local short = Ambiguate and U.Safe(Ambiguate, sender, "short")
  return (me and norm(short) == me) or false
end

SC:On("CHAT_MSG_ADDON", function(_, prefix, msg, _, sender)
  if prefix ~= Comm.prefix or not msg then return end
  local name = Ambiguate and Ambiguate(sender, "short") or sender
  if Comm:IsSelf(sender) or Comm:IsSelf(name) then return end
  local fields = { strsplit("|", msg) }
  local msgType = table.remove(fields, 1)
  Comm.peers[name] = Comm.peers[name] or {}
  Comm.peers[name].last = time()
  local fn = Comm.handlers[msgType]
  if fn then fn(name, unpack(fields)) end
end)

-- Hello on group join so partners discover each other.
local function hello() Comm:Send("HI", SC.version) end
SC:On("GROUP_ROSTER_UPDATE", hello)
SC:OnReady(function() C_Timer.After(5, hello) end)
Comm:Handle("HI", function(name, version)
  local first = not Comm.peers[name].version
  Comm.peers[name].version = version
  if first then
    SC:Mark("duo")
    SC:Print(name .. " is running H3z0 UI " .. tostring(version) .. ". Duo sync on.")
    Comm:Send("HI", SC.version)
    SC:Fire("SC_PEER", name)
  end
end)

-- Is this name in your group? The game's own check (UnitInParty) misses names
-- with a space in them (Forever characters can have a first and last name), so
-- the party and raid units are also compared by name with spaces dropped. A
-- name that can't be read (secret) is never treated as "left".
function Comm:InGroup(name)
  if type(name) ~= "string" then return false end
  local ok, a = pcall(UnitInParty, name)
  if ok and a then return true end
  ok, a = pcall(UnitInRaid, name)
  if ok and a then return true end
  local who = norm(name)
  if not who then return false end
  local function check(unit)
    if UnitExists and UnitExists(unit) then
      local n = norm(U.Safe(UnitName, unit))
      return n ~= nil and n == who
    end
    return false
  end
  for i = 1, 4 do if check("party" .. i) then return true end end
  for i = 1, 40 do if check("raid" .. i) then return true end end
  return false
end

function Comm:Partner()
  -- The first party member with Stormcall who is still in the group.
  for name, info in pairs(Comm.peers) do
    if info.version and Comm:InGroup(name) then return name, info end
  end
  return nil
end
