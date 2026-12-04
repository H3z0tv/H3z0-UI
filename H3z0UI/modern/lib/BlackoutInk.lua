if H3z0UI_SB.libs["BlackoutInk"] then return end
H3z0UI_SB.libs["BlackoutInk"] = true
-- Black borders for the Modern bag windows' own surfaces (part 1 of the original BlackoutSurfaces.lua; the part that
-- drew borders round the game's own windows, tooltips and icons is left out).
local SC = H3z0UI_SB
local U = SC.U
local BO = SC.Blackout
-- 1. Stormcall's own surfaces
---------------------------------------------------------------------------
-- kind -> Border options. cap = the most physical pixels (controls and icons stay slim at any thickness).
-- A SHAPED border is a black shape UNDER the component's own picture (the picture covers its middle), so it is only for a surface that draws an
-- opaque picture (a card with its surface, a dialog). A button or a field is transparent in the V11 look (a hairline, no fill), so it gets the hollow
-- frame (four edges, nothing under it).
-- 0.4.78 (owner 2026-11-22: the border "isn't following the curves/edges of any of the windows ... should ENHANCE the window and give it
-- that emphasis"): a window and a card take their OWN shape (Blackout.lua: panel, card), a window, dialog and tooltip draw one pixel
-- heavier than the set thickness (boost), and a window's soft drop shadow is lightened under the ring (lift) so the black edge is crisp.
local function lift(f, on)
  local sh = type(f) == "table" and type(rawget(f, "kit")) == "table" and f.kit.shadow or nil
  if not (sh and sh.SetAlpha) then return end
  if on then
    if rawget(sh, "boA") == nil then rawset(sh, "boA", rawget(sh, "scA") or (sh.GetAlpha and sh:GetAlpha()) or 1) end
    local a = rawget(sh, "boA") * BO.LIFT
    rawset(sh, "scA", a); sh:SetAlpha(a)
  elseif rawget(sh, "boA") ~= nil then
    local a = rawget(sh, "boA"); rawset(sh, "boA", nil)
    rawset(sh, "scA", a < 1 and a or nil); sh:SetAlpha(a)
  end
end
BO.LIFT = 0.45   -- the drop shadow's share kept under a blacked-out window
BO.Lift = lift
-- 0.4.81 (owner 2026-11-22: "make the black border way more thick/prominent ... make the windows pop"): the floating surfaces (windows,
-- dialogs, tooltips, HUD plates, unit frames) take the full thickness and the soft outer shadow (pop, Blackout.lua BO.PlaceHalo); what sits
-- inside them (cards, buttons, fields) stays one step slimmer (cap 3 px) so the surface's own edge leads. Buff, debuff and aura icons
-- and item tiles (owner: "this needs to be on the buffs, player buffs, debuffs, everything") take the full thickness, kept under an eighth of
-- the icon so a small aura never turns into a black square.
BO.KINDS = {
  window  = { area = "windows", shape = "panel", margin = 20, boost = 1, lift = lift, pop = true },
  dialog  = { area = "windows", shape = "square", boost = 1, pop = true },
  card    = { area = "windows", shape = "card", margin = 12, cap = 3 },
  button  = { area = "windows", shape = "square", cap = 3 },
  field   = { area = "windows", shape = "square", cap = 3 },
  plate   = { area = "windows", shape = "square", cap = 3 },
  -- 0.4.18: an icon's border TRACES its picture (the texture's own silhouette, Blackout.lua); a picture that cannot be read falls back to the square
  icon    = { area = "icons", shape = "trace", fallback = "square" },   -- (0.4.81: full thickness; Blackout.lua keeps it under 1/8 of the icon)
  tooltip = { area = "tips", shape = "cutM", margin = 15, boost = 1, pop = true },   -- (0.4.78) Stormcall's tooltip is a CutM plate (Tip.lua)
  frame   = { area = "frames", shape = "square", pop = true },
  -- 0.4.15: the on-screen plates and tiles (area chosen by BO.HudArea or passed in): a cut shape under SL.Plate's fill, a chamfer under SL.Slot's well
  hudS    = { area = "panels", shape = "cuts", margin = 9, pop = true },
  hudM    = { area = "panels", shape = "cutM", margin = 15, pop = true },
  slot    = { area = "slots", shape = "chamfer" },
}

function BO:Ink(frame, kind, extra)
  local def = BO.KINDS[kind]
  if not def or type(frame) ~= "table" then return nil end
  local o = {}
  for k, v in pairs(def) do o[k] = v end
  for k, v in pairs(extra or {}) do o[k] = v end
  return BO:Border(frame, o)
end
