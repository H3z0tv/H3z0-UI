--[[
    H3z0UI Options - motion (0.30.0)

    Small animations for the options window. All of them follow the
    "Animate Options" switch (General > Quality of Life): with it off,
    everything shows at once like before.

      - a page slides up and fades in when you open it or change its tab
      - the cards on the page come in one after another
      - sidebar items lean to the right under the mouse, the active marker grows in
      - dropdown lists and the new cards of older pages fade in
]]

local ADDON_NAME, ns = ...
local H3z0UI = H3z0UI
local GUI = H3z0UI and H3z0UI.GUI
if not GUI then return end
local UIKit = ns.UIKit

local function On()
    if not (UIKit and UIKit.AnimateValue) then return false end
    return not GUI.IsOptionsMotionEnabled or GUI:IsOptionsMotionEnabled()
end

local function Ease(p) return 1 - (1 - p) ^ 3 end

-- fade a frame in to the alpha it has now
function GUI:MotionFadeIn(f, duration, key)
    if not f or not On() then return end
    key = key or "h3z-fade"
    if f._h3z0uiFadeTarget == nil then f._h3z0uiFadeTarget = f:GetAlpha() end
    local target = f._h3z0uiFadeTarget
    UIKit.AnimateValue(f, key, {
        fromValue = 0, toValue = 1, duration = duration or 0.16,
        onUpdate = function(o, _, p) o:SetAlpha(target * Ease(p)) end,
        onFinish = function(o) o:SetAlpha(target) o._h3z0uiFadeTarget = nil end,
    })
end

---------------------------------------------------------------------------
-- page in: slide up + fade; cards one after another
---------------------------------------------------------------------------
local function CollectCards(root, out, depth)
    if depth > 3 or not root then return end
    for _, c in ipairs({ root:GetChildren() }) do
        if c:IsShown() and (c._h3z0uiCardGroup or c._h3z0uiAutoCard) then
            out[#out + 1] = c
        elseif c:IsShown() then
            CollectCards(c, out, depth + 1)
        end
    end
end

-- 0.30.0 build 20: the page animations run on the game's animation system (alpha and an offset
-- drawn by the renderer). The page is never moved point by point, so nothing has to be laid out
-- again while it plays: the old way moved the whole page every frame, which made changing tabs stutter.
local function StaggerCards(container)
    local body = container._contentBody or container
    local cards = {}
    CollectCards(body, cards, 0)
    if #cards == 0 then return end
    table.sort(cards, function(a, b) return (a:GetTop() or 0) > (b:GetTop() or 0) end)
    local bottom = container:GetBottom() or -math.huge
    local n = 0
    for _, card in ipairs(cards) do
        local top = card:GetTop()
        if top and top >= bottom and n < 8 and card.CreateAnimationGroup then
            n = n + 1
            local ag = card._h3zStaggerAG
            if not ag then
                ag = card:CreateAnimationGroup()
                if not ag then return end
                local wait = ag:CreateAnimation("Alpha")
                wait:SetFromAlpha(0); wait:SetToAlpha(0); wait:SetOrder(1)
                local fade = ag:CreateAnimation("Alpha")
                fade:SetFromAlpha(0); fade:SetToAlpha(1); fade:SetDuration(0.18); fade:SetOrder(2)
                if fade.SetSmoothing then fade:SetSmoothing("OUT") end
                ag.wait = wait
                card._h3zStaggerAG = ag
            end
            ag:Stop()
            ag.wait:SetDuration(0.02 + (n - 1) * 0.03)
            ag:Play()
        end
    end
end

local function SlideIn(container)
    if not container.CreateAnimationGroup then return end
    local ag = container._h3zSlideAG
    if not ag then
        ag = container:CreateAnimationGroup()
        if not ag then return end
        local fade = ag:CreateAnimation("Alpha")
        fade:SetFromAlpha(0.2); fade:SetToAlpha(1); fade:SetDuration(0.18); fade:SetOrder(1)
        if fade.SetSmoothing then fade:SetSmoothing("OUT") end
        -- start 8 lower at once, then come up to the page's own place
        local down = ag:CreateAnimation("Translation")
        down:SetOffset(0, -8); down:SetDuration(0.001); down:SetOrder(1)
        local up = ag:CreateAnimation("Translation")
        up:SetOffset(0, 8); up:SetDuration(0.18); up:SetOrder(1)
        if up.SetSmoothing then up:SetSmoothing("OUT") end
        container._h3zSlideAG = ag
    end
    ag:Stop()
    ag:Play()
end

local function FadePreview(tile)
    local pv = tile and tile._preview
    if pv and pv:IsShown() then GUI:MotionFadeIn(pv, 0.22, "h3z-preview") end
end

GUI._h3zMotionPages = true

hooksecurefunc(GUI, "SelectFeatureTile", function(_, frame, index)
    if not On() or not frame or not frame._tiles then return end
    local tile = frame._tiles[index]
    if not tile then return end
    local i = tile._activeSubPageIndex or 1
    local container = tile._subPageBodies and tile._subPageBodies[i]
    local tileChanged = frame._h3z0uiMotionTile ~= tile
    if tileChanged then
        frame._h3z0uiMotionTile = tile
        FadePreview(tile)
        if tile._header then GUI:MotionFadeIn(tile._header, 0.18, "h3z-header") end
    end
    if container and container ~= frame._h3z0uiMotionBody then
        frame._h3z0uiMotionBody = container
        SlideIn(container)
        -- cards after the page has laid itself out
        C_Timer.After(0, function()
            if container:IsVisible() then StaggerCards(container) end
        end)
    end
end)

---------------------------------------------------------------------------
-- sidebar: lean on hover, marker grows in
---------------------------------------------------------------------------
local function DecorateTile(tile)
    if tile._h3z0uiMotion then return end
    tile._h3z0uiMotion = true
    local text = tile.text
    local _, rel, relPoint, x0, y0
    if text and text.GetPoint then
        local p
        p, rel, relPoint, x0, y0 = text:GetPoint(1)
        if p ~= "LEFT" then x0 = nil end
    end
    local function Lean(to)
        -- the list may have moved the text since (Shell v4): read its place again while it rests
        if text and (tile._h3z0uiLean or 0) == 0 and to == 1 then
            local p
            p, rel, relPoint, x0, y0 = text:GetPoint(1)
            if p ~= "LEFT" then x0 = nil end
        end
        if not x0 or not On() then return end
        local from = tile._h3z0uiLean or 0
        UIKit.AnimateValue(tile, "h3z-lean", {
            fromValue = from, toValue = to, duration = 0.14,
            onUpdate = function(o, v)
                o._h3z0uiLean = v
                text:SetPoint("LEFT", rel, relPoint, x0 + 3 * v, y0 or 0)
                if o.hoverBg and not o._isActive and not o._hub then o.hoverBg:SetAlpha(v) end
            end,
            onFinish = function(o, v)
                o._h3z0uiLean = v
                text:SetPoint("LEFT", rel, relPoint, x0 + 3 * v, y0 or 0)
                if o.hoverBg and not o._hub then o.hoverBg:SetAlpha(1) end
            end,
        })
    end
    tile:HookScript("OnEnter", function() Lean(1) end)
    tile:HookScript("OnLeave", function() Lean(0) end)
end

local function GrowMarker(tile)
    local ind = tile and tile.indicator
    if not (ind and ind:IsShown() and On()) then return end
    UIKit.AnimateValue(ind, "h3z-marker", {
        fromValue = 0, toValue = 1, duration = 0.2,
        onUpdate = function(o, _, p)
            local h = tile:GetHeight() or 30
            local inset = (h / 2) * (1 - Ease(p))
            o:ClearAllPoints()
            o:SetPoint("TOPLEFT", tile, "TOPLEFT", 0, -inset)
            o:SetPoint("BOTTOMLEFT", tile, "BOTTOMLEFT", 0, inset)
        end,
        onFinish = function(o)
            o:ClearAllPoints()
            o:SetPoint("TOPLEFT", tile, "TOPLEFT", 0, 0)
            o:SetPoint("BOTTOMLEFT", tile, "BOTTOMLEFT", 0, 0)
        end,
    })
end

hooksecurefunc(GUI, "AddFeatureTile", function(_, frame)
    local tiles = frame and frame._tiles
    local tile = tiles and tiles[#tiles]
    if tile then DecorateTile(tile) end
end)

hooksecurefunc(GUI, "SelectFeatureTile", function(_, frame, index)
    local tile = frame and frame._tiles and frame._tiles[index]
    if tile and frame._h3z0uiMarkerTile ~= tile then
        frame._h3z0uiMarkerTile = tile
        GrowMarker(tile)
    end
end)

---------------------------------------------------------------------------
-- /h3z0ui menuperf: how long a change of tab takes, and the slowest frame just after it
---------------------------------------------------------------------------
local watch = CreateFrame("Frame")
watch:Hide()
watch:SetScript("OnUpdate", function(self, el)
    self.t = (self.t or 0) + el
    local r = GUI._h3zSwitchFrames
    if r then
        r.frames = r.frames + 1
        if el > r.worst then r.worst = el end
    end
    if self.t > 0.6 then self:Hide() end
end)
hooksecurefunc(GUI, "SelectFeatureTile", function()
    if not GUI._settingsPerformanceEnabled then return end
    GUI._h3zSwitchFrames = { frames = 0, worst = 0 }
    watch.t = 0
    watch:Show()
end)

_G.H3z0UI_MenuPerf = function(say)
    if not GUI._settingsPerformanceEnabled then
        if GUI.SetSettingsPerformanceProfiling then GUI:SetSettingsPerformanceProfiling(true) end
        say("Measuring is on. Open the options, change tabs a few times, then type /h3z0ui menuperf again.")
        return
    end
    local rep = GUI.GetSettingsPerformanceReport and GUI:GetSettingsPerformanceReport() or {}
    local function Top(group, label)
        local list = {}
        for key, r in pairs(group or {}) do list[#list + 1] = { key = key, r = r } end
        table.sort(list, function(a, b) return a.r.maxMs > b.r.maxMs end)
        if #list == 0 then return end
        say(label)
        for i = 1, math.min(6, #list) do
            local e = list[i]
            say(string.format("  %s: slowest %.0f ms, last %.0f ms (%d times)", e.key, e.r.maxMs, e.r.lastMs or 0, e.r.count))
        end
    end
    Top(rep.builds, "Page builds (first time a page opens):")
    Top(rep.navigation, "Tab changes:")
    local f = GUI._h3zSwitchFrames
    if f then
        say(string.format("Last change of tab: %d frames in 0.6 s after it, the slowest %.0f ms.", f.frames, f.worst * 1000))
    end
    if GUI.SetSettingsPerformanceProfiling then GUI:SetSettingsPerformanceProfiling(false) end
    say("Measuring is off again.")
end
