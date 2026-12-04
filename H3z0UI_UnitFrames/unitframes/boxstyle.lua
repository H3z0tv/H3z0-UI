--[[
    H3z0 UI - "Box" look shared by the Modern v3 unit frames and party frames

    Flat bars in the unit's colour with a soft gradient, the name above the bar
    in capitals (first part white, the rest in the unit's colour), a big health
    number at the end of the bar, small values inside it, a class icon and the
    level. Only the look: the frames keep working exactly as before.

    Everything that can be a hidden (secret) value on Midnight is only handed to
    StatusBars and FontStrings (SetValue / SetFormattedText), never compared.
]]

local ADDON_NAME, ns = ...

local B = {}
ns.BoxStyle = B

local function IsSecret(v) return issecretvalue ~= nil and v ~= nil and issecretvalue(v) or false end
B.IsSecret = IsSecret

-- class colour for players, reaction colour for NPCs, H3z0 blue when unknown
function B.UnitColor(unit)
    if unit and UnitExists(unit) then
        local okP, isPlayer = pcall(UnitIsPlayer, unit)
        if okP and not IsSecret(isPlayer) then
            if isPlayer then
                local ok, _, class = pcall(UnitClass, unit)
                if ok and class and not IsSecret(class) then
                    local c = (CUSTOM_CLASS_COLORS or RAID_CLASS_COLORS)[class]
                    if c then return c.r, c.g, c.b end
                end
            else
                local okR, reaction = pcall(UnitReaction, unit, "player")
                if okR and reaction and not IsSecret(reaction) then
                    local c = FACTION_BAR_COLORS and FACTION_BAR_COLORS[reaction]
                    if c then return c.r, c.g, c.b end
                end
            end
        end
    end
    return 0.19, 0.82, 1.0
end

-- soft gradient on a bar's fill: darker at the start, full colour at the end
-- (mirrored = full colour on the left, for bars that grow toward the left side of the screen)
function B.Gradient(bar, r, g, b, mirrored)
    local t = bar and bar.GetStatusBarTexture and bar:GetStatusBarTexture()
    if not (t and t.SetGradient and CreateColor) then return false end
    if IsSecret(r) or IsSecret(g) or IsSecret(b) or type(r) ~= "number" then return false end
    local dark = CreateColor(r * 0.62, g * 0.62, b * 0.62, 1)
    local full = CreateColor(math.min(1, r * 1.05), math.min(1, g * 1.05), math.min(1, b * 1.05), 1)
    local ok
    if mirrored then
        ok = pcall(t.SetGradient, t, "HORIZONTAL", full, dark)
    else
        ok = pcall(t.SetGradient, t, "HORIZONTAL", dark, full)
    end
    return ok
end

-- keeps the gradient on a bar whose colour is set elsewhere (the unit frame code): every time
-- its colour is set, the gradient is laid over it in that colour
function B.KeepGradient(bar, mirrored)
    if not bar then return end
    bar.h3zBoxMirror = mirrored and true or false
    bar.h3zBoxOn = true
    if bar.h3zBoxHooked then return end
    bar.h3zBoxHooked = true
    hooksecurefunc(bar, "SetStatusBarColor", function(self, r, g, b)
        if self.h3zBoxOn and not self.h3zBoxBusy then
            self.h3zBoxBusy = true
            -- the Box look always shows the unit's own colour (class / reaction)
            if self.h3zBoxUnit then r, g, b = B.UnitColor(self.h3zBoxUnit) end
            B.Gradient(self, r, g, b, self.h3zBoxMirror)
            self.h3zBoxBusy = nil
        end
    end)
end
function B.DropGradient(bar)
    if bar then bar.h3zBoxOn = false end
end

-- UTF-8 characters of a string (names can have accented letters)
local function Chars(s)
    local out = {}
    for ch in s:gmatch("[%z\1-\127\194-\244][\128-\191]*") do out[#out + 1] = ch end
    return out
end

-- "Captain Garrick" -> "C. GARRICK", "Toxisorc" -> "TOXISORC"
function B.ShortName(name, short)
    if type(name) ~= "string" or IsSecret(name) then return nil end
    name = name:gsub("%-.*$", "")          -- no realm
    if short then
        local words = {}
        for w in name:gmatch("%S+") do words[#words + 1] = w end
        if #words > 1 then
            local parts = {}
            for i = 1, #words - 1 do
                local c = Chars(words[i])[1]
                if c then parts[#parts + 1] = c .. "." end
            end
            parts[#parts + 1] = words[#words]
            name = table.concat(parts, " ")
        end
    end
    return name:upper()
end

-- the name in two colours: the first part white, the rest in the unit's colour
function B.SetTwoTone(fs, name, r, g, b, short)
    local up = B.ShortName(name, short)
    if not up then
        -- a hidden name: shown as it is, in the unit's colour
        if not pcall(fs.SetText, fs, name) then fs:SetText("") end
        fs:SetTextColor(r, g, b)
        return
    end
    local chars = Chars(up)
    local cut = math.max(1, math.floor(#chars * 0.5 + 0.5))
    local first = table.concat(chars, "", 1, cut)
    local rest = (#chars > cut) and table.concat(chars, "", cut + 1, #chars) or ""
    fs:SetTextColor(1, 1, 1)
    fs:SetText(first .. string.format("|cff%02x%02x%02x", math.floor(r * 255), math.floor(g * 255), math.floor(b * 255)) .. rest .. "|r")
end

-- class icon for players (hidden for NPCs): the H3z0 class crests (the ones on the Escape menu),
-- no background; the game's class icons when a crest file is missing
local CREST = "Interface\\AddOns\\H3z0UI\\assets\\classcrest\\"
local CLASS_TEX = "Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES"
local CRESTS = { DEATHKNIGHT = 1, DEMONHUNTER = 1, DRUID = 1, EVOKER = 1, HUNTER = 1, MAGE = 1, MONK = 1,
    PALADIN = 1, PRIEST = 1, ROGUE = 1, SHAMAN = 1, WARLOCK = 1, WARRIOR = 1 }
function B.SetClassIcon(tex, unit)
    if not tex then return end
    local okP, isPlayer = pcall(UnitIsPlayer, unit)
    local ok, _, class = pcall(UnitClass, unit)
    if not (okP and isPlayer and not IsSecret(isPlayer) and ok and class and not IsSecret(class)) then
        tex:Hide()
        return
    end
    if CRESTS[class] then
        tex:SetTexture(CREST .. class)
        tex:SetTexCoord(0, 1, 0, 1)
        tex:Show()
        return
    end
    local coords = CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[class]
    if coords then
        tex:SetTexture(CLASS_TEX)
        tex:SetTexCoord(coords[1] + 0.015, coords[2] - 0.015, coords[3] + 0.015, coords[4] - 0.015)
        tex:Show()
    else
        tex:Hide()
    end
end

-- The frame's own texts are moved onto a hidden frame while the Box look is on, so nothing the
-- unit frames do to them (new text, Show, alpha) can flash on screen; they go back when it is off
local park = CreateFrame("Frame")
park:Hide()
function B.Park(region)
    if not region or region.h3zParkedFrom then return end
    local okP, parent = pcall(region.GetParent, region)
    if not okP or not parent or parent == park then return end
    if region.IsProtected and region:IsProtected() then return end
    if region.GetObjectType and region:GetObjectType() ~= "FontString" and region:GetObjectType() ~= "Texture"
        and InCombatLockdown() then return end
    if pcall(region.SetParent, region, park) then region.h3zParkedFrom = parent end
end
function B.Unpark(region)
    local from = region and region.h3zParkedFrom
    if not from then return end
    if region.GetObjectType and region:GetObjectType() ~= "FontString" and region:GetObjectType() ~= "Texture"
        and InCombatLockdown() then return end
    if pcall(region.SetParent, region, from) then region.h3zParkedFrom = nil end
end

-- "Lv 90" (?? for skull-level units)
function B.LevelText(unit)
    local ok, lvl = pcall(UnitLevel, unit)
    if not ok or lvl == nil or IsSecret(lvl) then return "" end
    if lvl <= 0 then return "Lv ??" end
    return "Lv " .. lvl
end

local function Abbrev(v)
    local fn = AbbreviateNumbers or AbbreviateLargeNumbers
    if fn then
        local ok, t = pcall(fn, v)
        if ok then return t end
    end
    return v
end
B.Abbrev = Abbrev

-- the big number: health percent without the % sign
function B.SetHealthPercent(fs, unit)
    if UnitHealthPercent then
        local curve = CurveConstants and CurveConstants.ScaleTo100
        local ok, pct = pcall(UnitHealthPercent, unit, true, curve)
        if ok and pct ~= nil and curve then
            if pcall(fs.SetFormattedText, fs, "%.0f", pct) then return end
        end
    end
    local okC, cur = pcall(UnitHealth, unit)
    local okM, max = pcall(UnitHealthMax, unit)
    if okC and okM and not IsSecret(cur) and not IsSecret(max) and max and max > 0 then
        fs:SetFormattedText("%d", math.floor(cur / max * 100 + 0.5))
    else
        fs:SetText("")
    end
end

-- "316.4K + 0": health and shields
function B.SetHealthValue(fs, unit)
    local okC, cur = pcall(UnitHealth, unit)
    if not okC then fs:SetText("") return end
    local abs = 0
    if UnitGetTotalAbsorbs then
        local okA, a = pcall(UnitGetTotalAbsorbs, unit)
        if okA and a ~= nil then abs = a end
    end
    if not pcall(fs.SetFormattedText, fs, "%s + %s", Abbrev(cur), Abbrev(abs)) then
        pcall(fs.SetText, fs, Abbrev(cur))
    end
end

-- the power number above the small power line
function B.SetPowerValue(fs, unit)
    local okT, pType = pcall(UnitPowerType, unit)
    if not okT then fs:SetText("") return end
    local ok, cur = pcall(UnitPower, unit, pType)
    if ok and cur ~= nil then
        if not pcall(fs.SetFormattedText, fs, "%s", Abbrev(cur)) then fs:SetText("") end
    else
        fs:SetText("")
    end
end

function B.PowerColor(unit)
    local ok, pType, pToken = pcall(UnitPowerType, unit)
    local c = ok and PowerBarColor and (PowerBarColor[pToken] or PowerBarColor[pType])
    if c then return c.r, c.g, c.b end
    return 0.1, 0.45, 1
end

-- font: the general H3z0 font (condensed fonts look best here)
function B.Font()
    local H = ns.Helpers
    if H and H.GetGeneralFont then
        local ok, f = pcall(H.GetGeneralFont)
        if ok and f then return f end
    end
    return STANDARD_TEXT_FONT
end

function B.Text(parent, size, justify, layer)
    local fs = parent:CreateFontString(nil, layer or "OVERLAY")
    fs:SetFont(B.Font(), size, "OUTLINE")
    fs:SetShadowOffset(1, -1)
    fs:SetShadowColor(0, 0, 0, 0.8)
    fs:SetJustifyH(justify or "LEFT")
    fs:SetWordWrap(false)
    return fs
end
