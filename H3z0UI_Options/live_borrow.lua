--[[
    H3z0UI Options - live previews that show the real frames (0.30.0)

    Used by pages whose frames can't be drawn twice: the real frame is borrowed
    into the preview at the top of the page while the page is open, so every
    change shows on it right away, and given back to its own place when you
    leave the page, close the window, open Layout Mode, or the moment a fight
    starts (before the game locks frames). It is never moved during a fight.

    ns.H3z0UI_LiveBorrow.New({
        getFrame  = function(key) return frame end,    -- the frame to borrow (nil: not in use)
        getKey    = function(tile) return "party" end, -- optional: which frame the open page wants
        missing   = "text when there is no frame",
        onBorrow  = function(frame) end,                -- e.g. switch on a test / sample mode
        onRestore = function(frame) end,                -- switch it off again, put it back
        refreshGlobals = { "H3z0UI_RefreshPartyFrames" }, -- redraw functions: keep the frame in the preview
        maxScale  = 1.4, fill = 0.85,
        hint      = "text under the preview",
    }) -> { Build = function(pv) end, PREVIEW_HEIGHT = n }
]]

local ADDON_NAME, ns = ...
local H3z0UI = H3z0UI
local GUI = H3z0UI and H3z0UI.GUI

local LB = {}
ns.H3z0UI_LiveBorrow = LB

local all = {}   -- every preview made, so a fight gives all their frames back

local combat = CreateFrame("Frame")
combat:RegisterEvent("PLAYER_REGEN_DISABLED")
combat:RegisterEvent("PLAYER_REGEN_ENABLED")
combat:SetScript("OnEvent", function(_, event)
    for _, p in ipairs(all) do
        if event == "PLAYER_REGEN_DISABLED" then
            p.Restore()
            p.Say("The preview shows after the fight.")
        else
            p.resync = true
        end
    end
end)

function LB.New(opts)
    local P = { PREVIEW_HEIGHT = opts.height or 260 }
    local host, note, borrowed

    function P.Say(text) if note then note:SetText(text or "") end end

    local function Place()
        local b = borrowed
        if not (b and host) or InCombatLockdown() then return end
        local f = b.frame
        if f:GetParent() ~= host then pcall(f.SetParent, f, host) end
        pcall(f.SetScale, f, 1)
        local w, h = f:GetWidth() or 0, f:GetHeight() or 0
        local hw, hh = host:GetWidth() or 0, host:GetHeight() or 0
        local s = 1
        if w > 0 and h > 0 and hw > 0 and hh > 0 then
            s = math.min(opts.maxScale or 1.4, (hw * (opts.fill or 0.85)) / w, (hh * 0.8) / h)
        end
        if s <= 0 then s = 1 end
        pcall(f.SetScale, f, s)
        f:ClearAllPoints()
        f:SetPoint("CENTER", host, "CENTER", 0, 4)
        pcall(f.SetFrameStrata, f, host:GetFrameStrata())
        pcall(f.SetFrameLevel, f, (host:GetFrameLevel() or 1) + 5)
    end
    P.Place = Place

    function P.Restore()
        local b = borrowed
        if not b or InCombatLockdown() then return end
        borrowed = nil
        local f = b.frame
        pcall(f.SetParent, f, b.parent or UIParent)
        pcall(f.SetScale, f, b.scale or 1)
        if b.strata then pcall(f.SetFrameStrata, f, b.strata) end
        if b.level then pcall(f.SetFrameLevel, f, b.level) end
        f:ClearAllPoints()
        for _, pt in ipairs(b.points or {}) do pcall(f.SetPoint, f, unpack(pt)) end
        if opts.onRestore then pcall(opts.onRestore, f, b.key) end
    end

    local function Borrow()
        if borrowed then Place() return end
        if InCombatLockdown() then P.Say("The preview shows after the fight.") return end
        local f = opts.getFrame and opts.getFrame(P.key)
        if not f then P.Say(opts.missing or "Not in use.") return end
        local b = { frame = f, parent = f:GetParent(), scale = f:GetScale(), strata = f:GetFrameStrata(),
            level = f:GetFrameLevel(), points = {} }
        for i = 1, (f:GetNumPoints() or 0) do
            local ok, p1, rel, p2, x, y = pcall(f.GetPoint, f, i)
            if ok and p1 then b.points[#b.points + 1] = { p1, rel or UIParent, p2 or p1, x or 0, y or 0 } end
        end
        borrowed = b
        b.key = P.key
        if opts.onBorrow then pcall(opts.onBorrow, f, P.key) end
        Place()
        P.Say("")
    end

    -- the frames redraw themselves on every settings change: keep the borrowed one in the preview
    local hooked = false
    local function HookRefresh()
        if hooked then return end
        hooked = true
        for _, name in ipairs(opts.refreshGlobals or {}) do
            if type(_G[name]) == "function" then
                hooksecurefunc(_G, name, function()
                    if borrowed then C_Timer.After(0, Place) end
                end)
            end
        end
    end

    function P.Build(pv)
        local FS = ns.Settings and ns.Settings.FullSurface
        local built = FS and FS.BuildDropdownPreviewBlock and FS.BuildDropdownPreviewBlock(pv, {
            gui = GUI, showDropdown = false, headerHeight = 22, headerTopOffset = -4,
            previewFillAlpha = 0, clipPreviewChildren = false,
        })
        host = (built and built.previewHost) or pv
        if built then pv._h3z0uiPreviewFixedViewport = true end
        note = host:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        note:SetPoint("CENTER", host, "CENTER", 0, 0)
        note:SetWidth(420)
        note:SetTextColor(0.75, 0.75, 0.75, 1)
        local hint = host:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        hint:SetPoint("BOTTOM", host, "BOTTOM", 0, 6)
        hint:SetTextColor(0.6, 0.6, 0.6, 1)
        hint:SetText(opts.hint or "Your real frames, live: every change shows here right away.")
        HookRefresh()
        host:HookScript("OnShow", function()
            C_Timer.After(0.05, function() if host:IsVisible() then Borrow() end end)
        end)
        host:HookScript("OnHide", function() P.Restore() end)
        local wait = 0
        host:HookScript("OnUpdate", function(_, el)
            wait = wait + el
            if wait < 0.3 then return end
            wait = 0
            if not host:IsVisible() then return end
            -- another page of the same tile can want another frame
            if opts.getKey then
                local tile
                local fr = pv
                for _ = 1, 20 do
                    if not fr then break end
                    if fr._h3z0uiOptionsTile then tile = fr._h3z0uiOptionsTile break end
                    fr = fr.GetParent and fr:GetParent()
                end
                local key = opts.getKey(tile)
                if key ~= P.key then
                    P.Restore()
                    P.key = key
                    if not InCombatLockdown() then Borrow() end
                end
            end
            if P.resync and not InCombatLockdown() then P.resync = false Borrow() end
            if borrowed and not InCombatLockdown() and borrowed.frame:GetParent() ~= host then Place() end
        end)
        if host:IsVisible() then C_Timer.After(0.05, Borrow) end
    end

    all[#all + 1] = P
    return P
end

-- Layout Mode takes every frame to its own place: give them all back first
local lmHooked = false
local function HookLayoutMode()
    if lmHooked or type(_G.H3z0UI_ToggleLayoutMode) ~= "function" then return end
    lmHooked = true
    hooksecurefunc(_G, "H3z0UI_ToggleLayoutMode", function() for _, p in ipairs(all) do p.Restore() end end)
end
local lm = CreateFrame("Frame")
lm:RegisterEvent("PLAYER_LOGIN")
lm:SetScript("OnEvent", function() C_Timer.After(1, HookLayoutMode) end)
