if H3z0UI_SB.libs["Surface"] then return end
H3z0UI_SB.libs["Surface"] = true
--[[
    H3z0 UI window look for the Modern windows (bags, bank): the same background as the H3z0 UI options
    window - a deep slate field, light falling from the top in your theme colour, a fine diamond pattern,
    soft dark edges and a lit seam along the top - in the window's own cut-corner shape.

    Setting: profile.modernStyle.windowLook = "h3z0" (default) | "original" (the windows' own ink look).
]]

local SC = H3z0UI_SB
local K = SC.Kit
if not K then return end

local HUB = "Interface\\AddOns\\H3z0UI\\assets\\hub\\"
local function H(h)
    h = h:gsub("#", "")
    return { tonumber(h:sub(1, 2), 16) / 255, tonumber(h:sub(3, 4), 16) / 255, tonumber(h:sub(5, 6), 16) / 255 }
end
local PAGE_TOP, PAGE_BOT = H("#131C27"), H("#0A0F16")

local S = {}
SC.Surface = S
S.frames = setmetatable({}, { __mode = "k" })

function S.On()
    return SC.settings.windowLook ~= "original"
end

local function Accent()
    local UIKit = _G.H3z0UI and _G.H3z0UI._ns and _G.H3z0UI._ns.UIKit
    if UIKit and UIKit.GetAccentColor then
        local ok, r, g, b = pcall(UIKit.GetAccentColor)
        if ok and type(r) == "number" then return { r, g, b } end
    end
    return { 0.19, 0.82, 1.0 }
end
local function Lighter(c, k) return { c[1] + (1 - c[1]) * k, c[2] + (1 - c[2]) * k, c[3] + (1 - c[3]) * k } end

local function Tex(f, file, layer, sub, blend)
    local t = f:CreateTexture(nil, layer, nil, sub)
    t:SetTexture(file and (HUB .. file) or "Interface\\Buttons\\WHITE8x8")
    if blend and t.SetBlendMode then t:SetBlendMode(blend) end
    return t
end

local function Build(f)
    local x = {}
    -- the field, in the window's own shape (the kit's panel texture)
    x.body = K.Slice(f, "Panel", 20, "BACKGROUND", nil, -7)
    x.body:SetAllPoints()
    if x.body.SetGradient and CreateColor then
        x.body:SetVertexColor(1, 1, 1, 1)
        x.body:SetGradient("VERTICAL", CreateColor(PAGE_BOT[1], PAGE_BOT[2], PAGE_BOT[3], 1), CreateColor(PAGE_TOP[1], PAGE_TOP[2], PAGE_TOP[3], 1))
    else
        x.body:SetVertexColor(PAGE_BOT[1], PAGE_BOT[2], PAGE_BOT[3], 1)
    end
    -- light from the top: a broad glow on the left, a cooler one on the right, falling beams
    x.glowL = Tex(f, "H3_Glow", "BACKGROUND", -4, "ADD")
    x.glowL:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
    x.glowR = Tex(f, "H3_Glow", "BACKGROUND", -4, "ADD")
    x.glowR:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, 0)
    x.beams = Tex(f, "H3_Beams", "BACKGROUND", -3, "ADD")
    x.beams:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
    x.beams:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, 0)
    -- the diamond pattern
    x.lattice = f:CreateTexture(nil, "BACKGROUND", nil, -2)
    x.lattice:SetTexture(HUB .. "H3_Lattice", "REPEAT", "REPEAT")
    if x.lattice.SetHorizTile then x.lattice:SetHorizTile(true); x.lattice:SetVertTile(true) end
    x.lattice:SetAllPoints()
    -- soft dark edges
    x.vig = Tex(f, "H3_Vignette", "BACKGROUND", -1)
    x.vig:SetAllPoints()
    x.vig:SetVertexColor(0, 0, 0, 1)
    x.vig:SetAlpha(0.5)
    -- the lit seam along the top (on the window's rim frame, above the content)
    local trim = f.kit and f.kit.trim
    if trim then
        x.seam = trim:CreateTexture(nil, "OVERLAY", nil, 3)
        x.seam:SetTexture(HUB .. "H3_Seam")
        if x.seam.SetBlendMode then x.seam:SetBlendMode("ADD") end
        x.seam:SetHeight(3)
        x.seam:SetPoint("TOPLEFT", trim, "TOPLEFT", 24, 1)
        x.seam:SetPoint("TOPRIGHT", trim, "TOPRIGHT", -24, 1)
    end
    x.all = { x.body, x.glowL, x.glowR, x.beams, x.lattice, x.vig }
    K.CutCorners(f, { x.glowL, x.glowR, x.beams, x.lattice, x.vig })
    if f.HookScript then
        f:HookScript("OnSizeChanged", function() S.Size(f) end)
        f:HookScript("OnShow", function() S.Paint(f) end)
    end
    return x
end

function S.Size(f)
    local x = f.h3zSurface
    if not x then return end
    local w, h = tonumber(f:GetWidth()) or 400, tonumber(f:GetHeight()) or 400
    x.glowL:SetSize(math.min(700, w * 0.85), math.min(300, h * 0.6))
    x.glowR:SetSize(math.min(520, w * 0.6), math.min(220, h * 0.45))
    x.beams:SetHeight(math.max(8, math.min(260, h * 0.5)))
end

-- the theme colour, again (it can change while the window is open)
function S.Paint(f)
    local x = f and f.h3zSurface
    local on = S.On()
    local kit = f and f.kit
    if kit then
        -- the window's own ink field and storm atmosphere step aside while ours is on
        for _, k in ipairs({ "body", "floor", "aurora", "aurora2", "vig" }) do
            local t = kit[k]
            if t and t.SetShown then t:SetShown(not on) end
        end
        local light = kit.trim and kit.trim.lightL
        if light and light.SetShown then light:SetShown(not on) end
    end
    if not x then return end
    for _, t in ipairs(x.all) do t:SetShown(on) end
    if x.seam then x.seam:SetShown(on) end
    if not on then return end
    local acc = Accent()
    local light = Lighter(acc, 0.3)
    x.glowL:SetVertexColor(acc[1], acc[2], acc[3], 1); x.glowL:SetAlpha(0.26)
    x.glowR:SetVertexColor(light[1], light[2], light[3], 1); x.glowR:SetAlpha(0.11)
    x.beams:SetVertexColor(light[1], light[2], light[3], 1); x.beams:SetAlpha(0.12)
    x.lattice:SetVertexColor(light[1], light[2], light[3], 1); x.lattice:SetAlpha(0.035)
    if x.seam then x.seam:SetVertexColor(light[1], light[2], light[3], 1); x.seam:SetAlpha(0.9) end
end

function S.Apply(f)
    if not f then return end
    if not f.h3zSurface then f.h3zSurface = Build(f) end
    S.frames[f] = true
    S.Size(f)
    S.Paint(f)
end

-- The same look for a small strip (the auction house strip): the slate field, the theme light from the left, the diamond
-- pattern, a fine rim and the lit seam along the top. Always on (a strip has no look of its own to fall back to).
S.strips = setmetatable({}, { __mode = "k" })
function S.PaintStrip(f)
    local x = f and f.h3zStrip
    if not x then return end
    local acc = Accent()
    local light = Lighter(acc, 0.3)
    x.glow:SetVertexColor(acc[1], acc[2], acc[3], 1); x.glow:SetAlpha(0.30)
    x.lattice:SetVertexColor(light[1], light[2], light[3], 1); x.lattice:SetAlpha(0.04)
    x.seam:SetVertexColor(light[1], light[2], light[3], 1); x.seam:SetAlpha(0.85)
    for _, t in ipairs(x.rim) do t:SetVertexColor(acc[1], acc[2], acc[3], 1); t:SetAlpha(0.22) end
end
function S.Strip(f)
    if not f or f.h3zStrip then return f and f.h3zStrip end
    local x = {}
    x.body = Tex(f, nil, "BACKGROUND", -7)
    x.body:SetAllPoints()
    if x.body.SetGradient and CreateColor then
        x.body:SetVertexColor(1, 1, 1, 1)
        x.body:SetGradient("VERTICAL", CreateColor(PAGE_BOT[1], PAGE_BOT[2], PAGE_BOT[3], 0.97), CreateColor(PAGE_TOP[1], PAGE_TOP[2], PAGE_TOP[3], 0.97))
    else
        x.body:SetVertexColor(PAGE_BOT[1], PAGE_BOT[2], PAGE_BOT[3], 0.97)
    end
    x.glow = Tex(f, "H3_Glow", "BACKGROUND", -4, "ADD")
    x.glow:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
    x.glow:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 0, 0)
    x.glow:SetWidth(220)
    x.lattice = f:CreateTexture(nil, "BACKGROUND", nil, -2)
    x.lattice:SetTexture(HUB .. "H3_Lattice", "REPEAT", "REPEAT")
    if x.lattice.SetHorizTile then x.lattice:SetHorizTile(true); x.lattice:SetVertTile(true) end
    x.lattice:SetAllPoints()
    x.vig = Tex(f, "H3_Vignette", "BACKGROUND", -1)
    x.vig:SetAllPoints(); x.vig:SetVertexColor(0, 0, 0, 1); x.vig:SetAlpha(0.35)
    -- a 1-unit rim in the theme colour, soft
    x.rim = {}
    for i, side in ipairs({ { "TOPLEFT", "TOPRIGHT", true }, { "BOTTOMLEFT", "BOTTOMRIGHT", true }, { "TOPLEFT", "BOTTOMLEFT" }, { "TOPRIGHT", "BOTTOMRIGHT" } }) do
        local t = Tex(f, nil, "BORDER", 1)
        t:SetPoint(side[1], f, side[1], 0, 0); t:SetPoint(side[2], f, side[2], 0, 0)
        if side[3] then t:SetHeight(1) else t:SetWidth(1) end
        x.rim[i] = t
    end
    x.seam = Tex(f, "H3_Seam", "BORDER", 3, "ADD")
    x.seam:SetHeight(3)
    x.seam:SetPoint("TOPLEFT", f, "TOPLEFT", 10, 1)
    x.seam:SetPoint("TOPRIGHT", f, "TOPRIGHT", -10, 1)
    f.h3zStrip = x
    S.strips[f] = true
    if f.HookScript then f:HookScript("OnShow", function() S.PaintStrip(f) end) end
    S.PaintStrip(f)
    return x
end

-- every window drawn after this (bags, bank) takes it
function S.RefreshAll()
    for f in pairs(S.frames) do pcall(S.Paint, f) end
    for f in pairs(S.strips) do pcall(S.PaintStrip, f) end
end

local frameFn = K.Frame
if frameFn then
    function K.Frame(f, opts)
        local r = frameFn(f, opts)
        -- main windows only (a strip, card or menu has a trim value and stays plain)
        if not (opts and opts.trim ~= nil) then pcall(S.Apply, f) end
        return r
    end
end
