if H3z0UI_SB.libs["Secret"] then return end
H3z0UI_SB.libs["Secret"] = true
-- Secret-safe helpers (from the original's Caps.lua): what Lua may read of a game value.
local SC = H3z0UI_SB
local U = SC.U

function U.IsSecret(v)
  if v == nil then return false end
  if issecretvalue then
    local ok, r = pcall(issecretvalue, v)
    if ok and r then return true end
  end
  if canaccessvalue then
    local ok, r = pcall(canaccessvalue, v)
    if ok and r == false then return true end
  end
  return false
end

function U.Readable(v)
  if U.IsSecret(v) then return nil end
  return v
end

function U.ReadableNum(v)
  v = U.Readable(v)
  return type(v) == "number" and v or nil
end
