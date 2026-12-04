--[[
    H3z0UI Options - live preview for the Unit Frames pages (0.30.0)

    The real frame of the page you are on (Player, Target, Target of Target,
    Pet, Focus) is shown inside the preview at the top of the page, so every
    change is seen right away on the frame itself. Frames with no unit (no
    target, no pet) show their sample data while they are in the preview.

    The frame is only borrowed: it goes back to its own place when you leave
    the page, close the window, open Layout Mode, or the moment a fight starts
    (before the game locks frames), and it is never moved during a fight.
]]

local ADDON_NAME, ns = ...
local H3z0UI = H3z0UI
local GUI = H3z0UI and H3z0UI.GUI

local P = {}
ns.H3z0UI_UFLivePreview = P

local PAGE_UNIT = {
    General = "player", Player = "player", Target = "target", ToT = "targettarget",
    Pet = "pet", Focus = "focus", ["Version Settings"] = "player",
}
local UNIT_LABEL = {
    player = "Player", target = "Target", targettarget = "Target of Target", pet = "Pet", focus = "Focus",
}

local function UF() return ns.H3z0UI_UnitFrames end

local borrowed      -- { key, frame, parent, points, scale, strata, level, preview }
local host, note    -- the preview area and its message line

-- Pieces that belong to the frame but are frames of their own (druid form bars, shift icons,
-- the separate power box, cast bar, ...) are anchored to it, not inside it: they followed it into
-- the preview but stayed under the options window, so their settings seemed to do nothing. They
-- are lifted to the preview's layer while the frame is borrowed, and put back with it.
local lifted = {}   -- frame -> { strata, level }

local function Unlift()
    for fr, old in pairs(lifted) do
        if not (fr.IsProtected and fr:IsProtected() and InCombatLockdown()) then
            pcall(fr.SetFrameStrata, fr, old[1])
            pcall(fr.SetFrameLevel, fr, old[2])
        end
    end
    wipe(lifted)
end

local function Lift()
    local b = borrowed
    if not (b and host) or InCombatLockdown() or not EnumerateFrames then return end
    local root = b.frame
    local set = { [root] = true }
    local all = {}
    local f = EnumerateFrames()
    local n = 0
    while f and n < 40000 do
        n = n + 1
        if f ~= root and not (f.IsForbidden and f:IsForbidden()) and f.GetNumPoints then all[#all + 1] = f end
        f = EnumerateFrames(f)
    end
    local function Owner(rel)
        if not rel then return false end
        if set[rel] then return true end
        local ok, parent = pcall(function() return rel.GetParent and rel:GetParent() end)
        return ok and parent and set[parent] or false
    end
    for _ = 1, 4 do
        local changed = false
        for _, fr in ipairs(all) do
            if not set[fr] then
                local okN, np = pcall(fr.GetNumPoints, fr)
                for i = 1, (okN and np or 0) do
                    local ok, _, rel = pcall(fr.GetPoint, fr, i)
                    if ok and Owner(rel) then set[fr] = true changed = true break end
                end
            end
        end
        if not changed then break end
    end
    local strata, level = host:GetFrameStrata(), (host:GetFrameLevel() or 1) + 8
    for fr in pairs(set) do
        if fr ~= root and not lifted[fr] and fr:GetParent() ~= root then
            lifted[fr] = { fr:GetFrameStrata(), fr:GetFrameLevel() }
            pcall(fr.SetFrameStrata, fr, strata)
            pcall(fr.SetFrameLevel, fr, level)
        end
    end
end

local liftQueued = false
local function QueueLift()
    if liftQueued then return end
    liftQueued = true
    C_Timer.After(0.4, function()
        liftQueued = false
        pcall(Lift)
    end)
end

---------------------------------------------------------------------------
-- click a part of the frame in the preview: the page scrolls to its settings
---------------------------------------------------------------------------
local PARTS = {     -- field on the frame, settings section on the page, name in the tooltip
    { "healthBar", "Health Bar Colors", "Health bar", 30 },
    { "powerBar", "Power Bar", "Power bar", 30 },
    { "portrait", "Portrait", "Portrait", 34 },
    { "nameText", "Name Text", "Name", 40 },
    { "healthText", "Health Text", "Health text", 40 },
    { "powerText", "Power Text", "Power text", 40 },
    { "stanceText", "Stance / Form Text", "Stance / form text", 40 },
    { "targetMarker", "Target Marker", "Target marker", 42 },
    { "leaderIcon", "Leader/Assistant Icon", "Leader icon", 42 },
    { "restedIndicator", "Status Indicators", "Rested", 42 },
    { "combatIndicator", "Status Indicators", "In combat", 42 },
}
local hits = {}

local flash
local function FlashRegion(region)
    if not region then return end
    if not flash then
        flash = CreateFrame("Frame", nil, UIParent)
        flash:SetFrameStrata("TOOLTIP")
        flash.tex = flash:CreateTexture(nil, "OVERLAY")
        flash.tex:SetAllPoints()
        flash.tex:SetColorTexture(0.2, 0.8, 1, 0.3)
        flash:SetScript("OnUpdate", function(self, el)
            self.t = (self.t or 0) + el
            if self.t > 1.4 then self:Hide() return end
            self.tex:SetAlpha(0.5 * (1 - self.t / 1.4))
        end)
    end
    flash:ClearAllPoints()
    flash:SetPoint("TOPLEFT", region, "TOPLEFT", -6, 4)
    flash:SetPoint("BOTTOMRIGHT", region, "BOTTOMRIGHT", 6, -4)
    flash.t = 0
    flash:Show()
end

-- find the section header on the open page and scroll it to the top
local function JumpToSection(pageRoot, header)
    if not (pageRoot and header) then return false end
    local found
    local function Walk(fr, depth)
        if found or depth > 14 or not fr:IsVisible() then return end
        for _, r in ipairs({ fr:GetRegions() }) do
            if r.GetObjectType and r:GetObjectType() == "FontString" and r:IsVisible() then
                local t = r:GetText()
                if t and not (issecretvalue and issecretvalue(t)) and t == header then found = r return end
            end
        end
        for _, c in ipairs({ fr:GetChildren() }) do
            if c ~= host then Walk(c, depth + 1) end
            if found then return end
        end
    end
    Walk(pageRoot, 0)
    if not found then return false end
    -- the scroll frame that holds it
    local scroll, child
    local p = found:GetParent()
    for _ = 1, 16 do
        if not p then break end
        if p.GetObjectType and p:GetObjectType() == "ScrollFrame" then scroll = p break end
        p = p:GetParent()
    end
    child = scroll and scroll.GetScrollChild and scroll:GetScrollChild()
    if scroll and child and child:GetTop() and found:GetTop() then
        local offset = math.max(0, (child:GetTop() - found:GetTop()) - 12)
        local UK = ns.UIKit
        local ctl = UK and UK.GetSmoothScroll and UK.GetSmoothScroll(scroll)
        if ctl and ctl.ScrollTo then pcall(ctl.ScrollTo, ctl, offset, false)
        else pcall(scroll.SetVerticalScroll, scroll, offset) end
    end
    C_Timer.After(0.3, function() FlashRegion(found) end)
    return true
end

local function HideHits()
    for _, h in ipairs(hits) do h:Hide() end
end

local function ShowHits(frame, pageRoot)
    HideHits()
    if not (host and frame) then return end
    local n = 0
    for _, part in ipairs(PARTS) do
        local region = frame[part[1]]
        if region and region.IsShown and region:IsShown() then
            n = n + 1
            local h = hits[n]
            if not h then
                h = CreateFrame("Button", nil, host)
                h.hl = h:CreateTexture(nil, "OVERLAY")
                h.hl:SetAllPoints()
                h.hl:SetColorTexture(0.2, 0.8, 1, 0.22)
                h.hl:Hide()
                h:SetScript("OnEnter", function(self)
                    self.hl:Show()
                    GameTooltip:SetOwner(self, "ANCHOR_TOP")
                    GameTooltip:SetText(self.label or "", 1, 1, 1)
                    GameTooltip:AddLine("Click: open its settings", 0.8, 0.8, 0.8)
                    GameTooltip:Show()
                end)
                h:SetScript("OnLeave", function(self) self.hl:Hide() GameTooltip:Hide() end)
                h:SetScript("OnClick", function(self)
                    if not JumpToSection(self.pageRoot, self.section) and note then
                        note:SetText("That setting is on another page (" .. (self.section or "") .. ").")
                        C_Timer.After(3, function() if note then note:SetText("") end end)
                    end
                end)
                hits[n] = h
            end
            h.label, h.section, h.pageRoot = part[3], part[2], pageRoot
            h:ClearAllPoints()
            h:SetAllPoints(region)
            h:SetFrameStrata(host:GetFrameStrata())
            h:SetFrameLevel((host:GetFrameLevel() or 1) + part[4])
            h:Show()
        end
    end
end

local function Restore()
    HideHits()
    local b = borrowed
    if not b then return end
    if InCombatLockdown() then return end   -- PLAYER_REGEN_DISABLED gives it back before the lock
    borrowed = nil
    Unlift()
    local f = b.frame
    pcall(f.SetParent, f, b.parent or UIParent)
    pcall(f.SetScale, f, b.scale or 1)
    if b.strata then pcall(f.SetFrameStrata, f, b.strata) end
    if b.level then pcall(f.SetFrameLevel, f, b.level) end
    f:ClearAllPoints()
    for _, pt in ipairs(b.points or {}) do pcall(f.SetPoint, f, unpack(pt)) end
    local uf = UF()
    if uf then
        if b.preview and uf.HidePreview then pcall(uf.HidePreview, uf, b.key) end
        -- its own settings put it back exactly where it belongs
        if uf.RefreshFrame then pcall(uf.RefreshFrame, uf, b.key) end
    end
end
P.Restore = Restore

-- place the borrowed frame in the middle of the preview, as big as fits (up to 1.6x)
local function Place()
    local b = borrowed
    if not (b and host) or InCombatLockdown() then return end
    local f = b.frame
    if f:GetParent() ~= host then pcall(f.SetParent, f, host) end
    local w, h = f:GetWidth() or 0, f:GetHeight() or 0
    local hw, hh = host:GetWidth() or 0, host:GetHeight() or 0
    local s = 1
    if w > 0 and h > 0 and hw > 0 and hh > 0 then
        s = math.min(1.6, (hw * 0.8) / w, (hh * 0.62) / h)
    end
    if s <= 0 then s = 1 end
    pcall(f.SetScale, f, s)
    f:ClearAllPoints()
    f:SetPoint("CENTER", host, "CENTER", 0, -4)
    pcall(f.SetFrameStrata, f, host:GetFrameStrata())
    pcall(f.SetFrameLevel, f, (host:GetFrameLevel() or 1) + 5)
    QueueLift()
end

local function Say(text)
    if note then note:SetText(text or "") end
end

local function Borrow(key)
    if borrowed and borrowed.key == key then Place() return end
    Restore()
    if borrowed then return end
    if not key then Say("Boss frames: use Preview in Layout Mode to see all five.") return end
    if InCombatLockdown() then Say("The preview shows after the fight.") return end
    local uf = UF()
    local f = uf and uf.frames and uf.frames[key]
    if not f then
        Say((UNIT_LABEL[key] or key) .. " frame is not in use (the Unit Frames module is off or another frame version is used).")
        return
    end
    local b = { key = key, frame = f, parent = f:GetParent(), scale = f:GetScale(),
        strata = f:GetFrameStrata(), level = f:GetFrameLevel(), points = {} }
    for i = 1, (f:GetNumPoints() or 0) do
        local ok, p1, rel, p2, x, y = pcall(f.GetPoint, f, i)
        if ok and p1 then b.points[#b.points + 1] = { p1, rel or UIParent, p2 or p1, x or 0, y or 0 } end
    end
    borrowed = b
    if key ~= "player" and uf.ShowPreview then
        b.preview = true
        pcall(uf.ShowPreview, uf, key)
    end
    Place()
    f:Show()
    Say("")
    C_Timer.After(0.1, function()
        if borrowed and borrowed.frame == f then ShowHits(f, P.pageRoot) end
    end)
end

-- which unit the open page is about
local function ActiveKey(tile)
    local pages = tile and tile.config and tile.config.subPages
    local page = pages and pages[tile._activeSubPageIndex or 1]
    local name = page and page.name
    if name == "Boss" then return nil, true end
    return PAGE_UNIT[name] or "player"
end

local function FindTile(frame)
    local f = frame
    for _ = 1, 20 do
        if not f then return nil end
        if f._h3z0uiOptionsTile then return f._h3z0uiOptionsTile end
        f = f.GetParent and f:GetParent()
    end
end

-- the unit frames redraw themselves on every settings change: keep the borrowed one in the preview
local hooked = false
local function HookFrames()
    local uf = UF()
    if hooked or not uf then return end
    hooked = true
    if uf.RefreshFrame then
        hooksecurefunc(uf, "RefreshFrame", function(_, key)
            if borrowed and borrowed.key == key then
                Place()
                local f = borrowed.frame
                C_Timer.After(0.1, function()
                    if borrowed and borrowed.frame == f then ShowHits(f, P.pageRoot) end
                end)
            end
        end)
    end
    if uf.RefreshAll then hooksecurefunc(uf, "RefreshAll", function() if borrowed then Place() end end) end
    if uf.EnableEditMode then hooksecurefunc(uf, "EnableEditMode", function() Restore() end) end
end

local resync = false
local combat = CreateFrame("Frame")
combat:RegisterEvent("PLAYER_REGEN_DISABLED")
combat:RegisterEvent("PLAYER_REGEN_ENABLED")
combat:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_REGEN_DISABLED" then
        -- still allowed here: give the frame back before the game locks frames for the fight
        Restore()
        Say("The preview shows after the fight.")
    else
        resync = true   -- fight over: the open page borrows its frame again
    end
end)

function P.Build(pv)
    local FS = ns.Settings and ns.Settings.FullSurface
    local built = FS and FS.BuildDropdownPreviewBlock and FS.BuildDropdownPreviewBlock(pv, {
        gui = GUI, showDropdown = false, headerHeight = 22, headerTopOffset = -4,
        previewFillAlpha = 0, clipPreviewChildren = false,
    })
    host = (built and built.previewHost) or pv
    P.pageRoot = pv:GetParent()
    if built then pv._h3z0uiPreviewFixedViewport = true end
    note = host:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    note:SetPoint("CENTER", host, "CENTER", 0, 0)
    note:SetWidth(420)
    note:SetTextColor(0.75, 0.75, 0.75, 1)
    local hint = host:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    hint:SetPoint("BOTTOM", host, "BOTTOM", 0, 6)
    hint:SetTextColor(0.6, 0.6, 0.6, 1)
    hint:SetText("Your real frame, live. Click a part to go to its settings. Position and scale show on the frame in its own place.")
    HookFrames()

    local current, wait = nil, 0
    host:HookScript("OnShow", function() current = nil end)
    host:HookScript("OnHide", function() current = nil Restore() end)
    host:HookScript("OnUpdate", function(_, el)
        wait = wait + el
        if wait < 0.2 then return end
        wait = 0
        if not host:IsVisible() then return end
        local tile = FindTile(pv)
        local key, boss = ActiveKey(tile)
        local want = boss and "boss" or key
        if resync then resync = false current = nil end
        if want ~= current then
            current = want
            Borrow(key)
        elseif borrowed and not InCombatLockdown() and borrowed.frame:GetParent() ~= host then
            Place()
        end
    end)
end

P.PREVIEW_HEIGHT = 190

-- 0.30.0: other previews use the same jump (click a part: go to its settings)
P.JumpToSection = JumpToSection
P.FlashRegion = FlashRegion
