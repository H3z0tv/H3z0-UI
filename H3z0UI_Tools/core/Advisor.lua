-- Advisor: modules offer recommendations; the player sees one at a time.
--
-- A provider returns nil or { priority = 0-100, chip, color, text, why,
-- action = function() end, key = "unique" }. Higher priority wins. The
-- step card shows the winner as a single line; clicking it runs action.

local SC = H3z0UI_SB

local A = { providers = {}, top = nil, dismissed = {} }
SC.Advisor = A

function A:Register(name, fn)
  A.providers[name] = fn
end

function A:Compute()
  if not (SC.isReady and SC.settings.advisor) then A.top = nil return nil end
  -- The advisor line lives on the guide's step card: nothing to work out
  -- while the guide is hidden.
  if SC.Journey and SC.Journey.Visible and not SC.Journey:Visible() then
    A.top = nil
    SC:Fire("SC_ADVICE", nil)
    return nil
  end
  local best
  for name, fn in pairs(A.providers) do
    local ok, rec = pcall(fn)
    if ok and rec and rec.text and not A.dismissed[rec.key or rec.text] then
      rec.source = name
      if not best or (rec.priority or 0) > (best.priority or 0) then best = rec end
    elseif not ok then
      -- A broken provider drops out quietly for the player but shows in /h3z0ui errors.
      SC:RecordError("advisor:" .. name, rec)
    end
  end
  A.top = best
  SC:Fire("SC_ADVICE", best)
  return best
end

-- Every current recommendation, highest priority first (the Overview shows
-- a few). Read-only: no event, and the step card's choice is untouched.
function A:List(max)
  local out = {}
  if not SC.isReady then return out end
  for name, fn in pairs(A.providers) do
    local ok, rec = pcall(fn)
    if ok and rec and rec.text and not A.dismissed[rec.key or rec.text] then
      rec.source = name
      table.insert(out, rec)
    end
  end
  table.sort(out, function(x, y)
    if (x.priority or 0) ~= (y.priority or 0) then return (x.priority or 0) > (y.priority or 0) end
    return tostring(x.key or x.text) < tostring(y.key or y.text)
  end)
  while max and #out > max do table.remove(out) end
  return out
end

function A:Dismiss()
  if A.top then A.dismissed[A.top.key or A.top.text] = true end
  A:Compute()
end

local pending
local function queue()
  if pending then return end
  pending = true
  C_Timer.After(0.5, function() pending = false; A:Compute() end)
end

SC:Listen("SC_JOURNEY_UPDATE", queue)
SC:On("PLAYER_LEVEL_UP", queue)
SC:On("PLAYER_MONEY", queue)
SC:On("ZONE_CHANGED_NEW_AREA", queue)
SC:Listen("SC_TRAINING_CHANGED", queue)
-- Dismissals last for the session only.
SC:On("PLAYER_LEVEL_UP", function() wipe(A.dismissed) end)
