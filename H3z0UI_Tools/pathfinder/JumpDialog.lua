-- The skip-ahead preview. Opens whenever moving the guide ahead would leave something consequential behind (see JumpPlan.lua).
-- "Stay here" is the default and the Esc key: nothing changes. "Show me" lists the steps. "Skip anyway" moves the saved place only
-- (nothing is marked done or skipped) and a toast, the advisor line and /h3z0ui undojump put it back in one click.
-- Built from the shared Flow primitives (docs/v7/LAYOUT_API.md); registered with Layout so it can be moved and locked.

local SC = H3z0UI_SB
local J = SC.Journey
local D, F, K, UI = SC.Design, SC.Flow, SC.Kit, SC.UI

local W = 392
local SHOW_MAX = 12     -- steps listed under "Show me"

-- V11 (F7 dialog): the Flow card as a section (no M9 card surface) on the shared dialog surface (K.DialogSurface: ink field, chamfer L, the storm
-- in the head under the horizon seam, slate rim); the head is a tracked-caps kicker over the Marcellus title; what would be left behind is a
-- labelled group; "Stay here" stays the one gold action (the safe default), "Skip anyway" the danger button.
local dlg = F.Card(UIParent, { flat = true, padding = 22 })
dlg:SetWidth(W)
if K.DialogSurface then K.DialogSurface(dlg, { head = 64 }) end
do
  local head = CreateFrame("Frame", nil, dlg.body)
  head:SetSize(10, 50)
  head.kicker, head.title = K.DialogHead(head, "Pathfinder", "Skip ahead?", { x = 0, y = 0, size = 24 })
  function head:Fit(width) self:SetWidth(width); self:SetHeight(50); return 50 end
  dlg.head = head
  dlg:Add(head)
end
dlg:SetFrameStrata("DIALOG")
dlg:SetPoint("CENTER", UIParent, "CENTER", 0, 60)
dlg:Hide()
dlg.plan = false
_G.H3z0UISBJumpDialog = dlg
if UISpecialFrames then table.insert(UISpecialFrames, "H3z0UISBJumpDialog") end

dlg.headline = F.TextBlock(dlg.body, { style = "body", color = "primary", maxLines = 3 })
dlg:Add(dlg.headline)
dlg.sub = F.TextBlock(dlg.body, { style = "small", color = "secondary", maxLines = 4 })
dlg:Add(dlg.sub, { gap = D.space.xs })
dlg.rows = {}
local ROWS = {
  { "class", "Class quests" },
  { "handin", "Quests in your log" },
  { "accept", "Quests to pick up" },
  { "trainer", "Trainer visits" },
  { "home", "Hearthstone" },
  { "chain", "Later quests held up" },
}
dlg.leaveHead = F.SectionTitle(dlg.body, "Left behind")
dlg:Add(dlg.leaveHead, { gap = D.space.md })
for _, r in ipairs(ROWS) do
  local row = F.LabelValue(dlg.body, { label = r[2], value = "", labelWidth = 190, valueStyle = "body" })
  dlg:Add(row, { gap = D.space.sm })
  dlg.rows[r[1]] = row
end
dlg.band = F.TextBlock(dlg.body, { style = "small", color = "tertiary", maxLines = 2 })
dlg:Add(dlg.band, { gap = D.space.sm })
dlg.list = F.TextBlock(dlg.body, { style = "small", color = "secondary", maxLines = SHOW_MAX + 2 })
dlg:Add(dlg.list, { gap = D.space.sm })
dlg.list:Hide()

dlg.actions = F.Actions(dlg.body)
dlg.stay = dlg.actions:Add(K.Action(dlg.actions, "Stay here", function() dlg:Close() end))
dlg.stay:SetWidth(112)
dlg.show = dlg.actions:Add(K.Secondary(dlg.actions, "Show me", function() dlg:ToggleList() end, D.control.lg))
dlg.show:SetWidth(100)
dlg.skip = dlg.actions:Add(UI.Button(dlg.actions, "Skip anyway", 112, D.control.lg, function() dlg:SkipAnyway() end, "danger"))
dlg:Add(dlg.actions, { gap = D.space.md })
dlg.stay.tooltip = "Nothing changes. You keep your place in the guide."
dlg.skip.tooltip = "Moves the guide ahead. Nothing is marked done or skipped, and Undo puts it back."

function dlg:Close()
  self.plan = false
  self:Hide()
end

function dlg:ToggleList()
  if type(rawget(self, "plan")) ~= "table" then return end
  local on = not self.list:IsShown()
  self.list:SetShown(on)
  self.show:SetLabel(on and "Hide list" or "Show me")
  self:Refill()
end

-- The steps left behind, in order, a dozen at most (the rest as a count).
function dlg:Refill()
  local plan = rawget(self, "plan")
  if type(plan) ~= "table" then return end
  local lines = {}
  for i, o in ipairs(plan.open) do
    if i > SHOW_MAX then lines[#lines + 1] = "and " .. (#plan.open - SHOW_MAX) .. " more"; break end
    lines[#lines + 1] = o.index .. "  " .. (o.text or "")
  end
  self.list:SetText(table.concat(lines, "\n"))
  F.Invalidate(self)
end

function dlg:Fill(plan)
  self.plan = plan
  local c = plan.counts
  local where = "step " .. plan.landing .. (plan.landingText and (", " .. plan.landingText) or "")
  self.headline:SetText(plan.summary ~= "" and ("This skips " .. plan.summary .. ".") or "This moves the guide past steps that are still open.")
  self.sub:SetText("The guide would move to " .. where .. ". Nothing is marked done or skipped; quests stay in the hand-in planner as missed. You can undo it.")
  for key, row in pairs(self.rows) do
    local n = c[key] or 0
    row:SetShown(n > 0)
    row:SetValue(tostring(n))
  end
  self.band:SetText(plan.bounded and ("Stops at the edge of your level band (" .. tostring(plan.bandReason) .. "), not where your quest history ends.") or "")
  self:Refill()
end

function dlg:Open(plan)
  if InCombatLockdown and InCombatLockdown() then
    SC:Print("Skip ahead is for out of combat. Nothing changed.")
    return
  end
  self:Fill(plan)
  self.list:Hide()
  self.show:SetLabel("Show me")
  self:Show()
  F.Refit(self, W)
end

-- Skip anyway: work the plan out again (things may have changed since it opened) and move; the dialog closes either way.
function dlg:SkipAnyway()
  local plan = rawget(self, "plan")
  if type(plan) ~= "table" then self:Close() return end
  local g = J.guides[plan.guide]
  self:Close()
  if not g or J:Active() ~= g then return end
  local fresh = J:JumpPlan(g, plan.requested)
  if fresh then J:ApplyJumpPlan(fresh) end
end

J.JumpDialog = dlg

if SC.Layout and SC.Layout.Register then
  SC.Layout:Register(dlg, "journeyJump", { "CENTER", "CENTER", 0, 60 }, { group = "journey", title = "Pathfinder: skip-ahead preview" })
end
