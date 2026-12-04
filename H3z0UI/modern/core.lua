--[[
    H3z0 UI Bags - Modern bags: the small core the Modern bag windows run on.

    The Modern bags and their UI kit (lib\, bags\) are GPL-3.0 code adapted for H3z0 UI. They expect a
    small framework around them: game events, messages between the parts, saved settings, window
    positions, player info. This file gives them exactly that, inside H3z0 UI:

      - settings live in the H3z0 UI profile (profile.bags.modern, profile.bags.modernStyle)
      - saved inventories, item names and window positions in H3z0 UI's account data
      - the game events of the bag windows only run while the Modern bags are in use
        (Bags > General > Bags Version), so the Legacy bags pay nothing for them
]]

local ADDON_NAME, ns = ...

-- shared by the Bags and Action Bars modules: whichever loads first sets it up
if H3z0UI_SB then return end

local SC = {}
H3z0UI_SB = SC
ns.ModernBags = SC
SC.libs = {}
-- set while a part's files load (a function: is that part in use?); game events registered then only run while it is
SC.gate = nil

SC.version = "h3z0"
SC.modules, SC.tabs, SC.slash = {}, {}, {}
SC.isReady = false
SC.errors = {}

---------------------------------------------------------------------------
-- In use? (Bags module on and the Modern version picked)
---------------------------------------------------------------------------
local function Profile()
    local core = ns.Addon
    local db = core and core.db
    return db and db.profile
end

function SC.BagsSettings()
    local p = Profile()
    return p and p.bags
end

function SC.Live()
    local s = SC.BagsSettings()
    if not (s and s.enabled) then return false end
    return (s.version or "modern") == "modern"
end
SC.BagsLive = SC.Live

-- the Modern action bars: Action Bars > General > Action Bars Version
function SC.BarsSettings()
    local p = Profile()
    if not p then return nil end
    p.actionBars = type(p.actionBars) == "table" and p.actionBars or {}
    return p.actionBars
end

function SC.BarsLive()
    local s = SC.BarsSettings()
    -- (beta: Legacy stays the default until the Modern bars are finished)
    return s ~= nil and s.version == "modern"
end

---------------------------------------------------------------------------
-- Events and messages
---------------------------------------------------------------------------
local eventFrame = CreateFrame("Frame")
local handlers = {}
local callbacks = {}
local readyQueue = {}
-- game events every part needs whatever the version (a change made in combat waits for it to end)
local UNGATED = { PLAYER_REGEN_ENABLED = true, PLAYER_REGEN_DISABLED = true, UI_SCALE_CHANGED = true, DISPLAY_SIZE_CHANGED = true }

function SC:On(event, fn)
    if not handlers[event] then
        handlers[event] = {}
        pcall(eventFrame.RegisterEvent, eventFrame, event)
    end
    table.insert(handlers[event], { fn = fn, gate = (not UNGATED[event]) and SC.gate or nil })
end

eventFrame:SetScript("OnEvent", function(_, event, ...)
    local list = handlers[event]
    if not list then return end
    local seen = {}
    for i = 1, #list do
        local h = list[i]
        local ok = true
        if h.gate then
            ok = seen[h.gate]
            if ok == nil then ok = h.gate() and true or false; seen[h.gate] = ok end
        end
        if ok then
            local ok, err = pcall(h.fn, event, ...)
            if not ok then SC:RecordError(event, err) end
        end
    end
end)

function SC:Listen(name, fn)
    callbacks[name] = callbacks[name] or {}
    table.insert(callbacks[name], fn)
end

function SC:Fire(name, ...)
    local list = callbacks[name]
    if not list then return end
    for i = 1, #list do
        local ok, err = pcall(list[i], ...)
        if not ok then SC:RecordError(name, err) end
    end
end

function SC:OnReady(fn)
    local gate = SC.gate
    if SC.isReady then
        if gate and not gate() then return end
        local ok, err = pcall(fn)
        if not ok then SC:RecordError("startup", err) end
    else
        table.insert(readyQueue, { fn = fn, gate = gate })
    end
end

function SC:RecordError(where, err)
    local msg = tostring(err)
    for _, e in ipairs(SC.errors) do
        if e.where == where and e.msg == msg then e.count = e.count + 1 return end
    end
    table.insert(SC.errors, { where = where, msg = msg, count = 1 })
    if #SC.errors > 25 then table.remove(SC.errors, 1) end
    -- shown once per kind, like any other error of the game
    if not SC.errorShown and geterrorhandler then
        SC.errorShown = true
        pcall(geterrorhandler(), "H3z0 UI Modern bags (" .. tostring(where) .. "): " .. msg)
    end
end

function SC:Print(msg) print("|cFF30D1FFH3z0 UI:|r " .. tostring(msg)) end
function SC:Debug() end

-- the parts that are not part of H3z0 UI (other modules of the original suite) are simply absent
function SC:ModuleSuspended() return false end
function SC:ModuleLoaded() return true end
function SC:ModuleEnabled() return true end
function SC:RegisterModule(name, mod) SC.modules[name] = mod end
function SC:RegisterSlash(word, help, fn) SC.slash[word] = { help = help, fn = fn } end
function SC:RegisterTab(tab) SC.tabs[tab.id or #SC.tabs + 1] = tab end
function SC:ViewingAlt() return false end

-- the gear button on the window: the Bags page of the H3z0 UI options
function SC:ShowTab()
    local A = _G.H3z0UI
    if A and A.EnsureOptionsLoaded then pcall(A.EnsureOptionsLoaded, A) end
    local G = A and A.GUI
    if not G then return end
    if G.Show then pcall(G.Show, G) end
    local frame = G.MainFrame
    if not (frame and frame._tiles and G.SelectFeatureTile) then return end
    for i, t in ipairs(frame._tiles) do
        if t.id == "bags" then pcall(G.SelectFeatureTile, G, frame, i) break end
    end
end

-- switches of the original's diagnostics: only the bag frame takeover is used here
SC.Diag = {
    Allowed = function(_, name)
        return name == "bagsReparent" or name == "precisionButtonHooks" or name == "precisionEditCallback"
    end,
    Registered = function() end,
    NoteError = function() end,
}

---------------------------------------------------------------------------
-- Saved data
---------------------------------------------------------------------------
local function Global()
    local core = ns.Addon
    local g = core and core.db and core.db.global
    if not g then return nil end
    g.modernBags = type(g.modernBags) == "table" and g.modernBags or {}
    return g.modernBags
end

local function Char()
    local core = ns.Addon
    local c = core and core.db and core.db.char
    if not c then return nil end
    c.modernBags = type(c.modernBags) == "table" and c.modernBags or {}
    return c.modernBags
end

-- the Modern bars' Edit Mode backup (the layouts as they were before "Apply and reload"): account data
function SC.BarsEditStore()
    local g = Global()
    if not g then return {} end
    g.bars = type(g.bars) == "table" and g.bars or {}
    return g.bars
end

-- SC.db.bags: the profile's Modern bag settings; everything else (inventories, item names,
-- positions) is account data
SC.db = setmetatable({}, {
    __index = function(_, k)
        if k == "bags" then
            local s = SC.BagsSettings()
            if not s then return nil end
            s.modern = type(s.modern) == "table" and s.modern or {}
            return s.modern
        end
        local g = Global()
        return g and g[k]
    end,
    __newindex = function(_, k, v)
        if k == "bags" then
            local s = SC.BagsSettings()
            if s then s.modern = v end
            return
        end
        local g = Global()
        if g then g[k] = v end
    end,
})

SC.cdb = setmetatable({}, {
    __index = function(_, k)
        local c = Char()
        local v = c and c[k]
        if v == nil and k == "keepItems" and c then
            c.keepItems = {}
            v = c.keepItems
        end
        return v
    end,
    __newindex = function(_, k, v)
        local c = Char()
        if c then c[k] = v end
    end,
})

-- the look switches shared by the Modern bags and bars (black borders, window look, lock): profile.modernStyle
local function Style()
    local p = Profile()
    if not p then return nil end
    if type(p.modernStyle) ~= "table" then
        -- build 21 kept them with the bags
        local old = type(p.bags) == "table" and p.bags.modernStyle
        p.modernStyle = type(old) == "table" and old or {}
        if type(p.bags) == "table" then p.bags.modernStyle = nil end
    end
    return p.modernStyle
end
SC.Style = Style
-- defaults for settings nobody has set yet (the Tools set theirs: SC.settingsDefaults); a table default is
-- copied into the profile the first time, so changes to it are kept
SC.settingsDefaults = {}
SC.settings = setmetatable({}, {
    __index = function(_, k)
        local st = Style()
        local v = st and st[k]
        if v == nil then
            local d = SC.settingsDefaults[k]
            if type(d) == "table" and st then
                local copy = {}
                for kk, vv in pairs(d) do copy[kk] = vv end
                st[k] = copy
                return copy
            end
            return d
        end
        return v
    end,
    __newindex = function(_, k, v)
        local st = Style()
        if st then st[k] = v end
    end,
})

---------------------------------------------------------------------------
-- Player and names
---------------------------------------------------------------------------
local function readable(v) return type(v) == "string" and v ~= "" and not (issecretvalue and issecretvalue(v)) end

function SC:FullName(unit)
    unit = unit or "player"
    local best
    local function take(n)
        if not readable(n) then return end
        n = n:gsub("%-.*$", ""):gsub("^%s+", ""):gsub("%s+$", "")
        if n ~= "" and (not best or #n > #best) then best = n end
    end
    if UnitName then local ok, n = pcall(UnitName, unit); if ok then take(n) end end
    if UnitFullName then local ok, n = pcall(UnitFullName, unit); if ok then take(n) end end
    if GetUnitName then
        local ok, n = pcall(GetUnitName, unit, false); if ok then take(n) end
        local ok2, n2 = pcall(GetUnitName, unit, true); if ok2 then take(n2) end
    end
    return best
end

function SC:SurnameSeparator()
    local c = Constants and Constants.CharacterNameSeparatorConsts
    local s = c and c.CHARACTERNAME_SURNAME_SEPARATOR
    if readable(s) then return s end
    return " "
end

function SC:SetUnitName(fs, unit)
    local ok, first = pcall(UnitName, unit)
    if not ok then return nil end
    fs:SetText(first)
    return readable(first) and first or nil
end

function SC:SameName(a, b)
    if not (readable(a) and readable(b)) then return false end
    local function norm(s) return (s:gsub("%-.*$", ""):gsub("%s+", ""):lower()) end
    return norm(a) == norm(b)
end

function SC:CharName(key)
    if type(key) ~= "string" then return "?" end
    return key:match("^([^-#]+)") or key
end

local function ReadPlayer()
    local _, class = UnitClass("player")
    local _, race = UnitRace and UnitRace("player")
    SC.player = {
        name = SC:FullName("player") or UnitName("player") or "?",
        realm = (GetRealmName and GetRealmName()) or "?",
        class = class, race = race,
        guid = UnitGUID and UnitGUID("player"),
        level = UnitLevel and UnitLevel("player"),
        faction = UnitFactionGroup and UnitFactionGroup("player") or nil,
        className = UnitClass("player"),
        raceName = UnitRace and UnitRace("player") or nil,
        sex = UnitSex and UnitSex("player") or nil,
    }
    SC.charKey = SC.player.name .. "-" .. SC.player.realm
end

---------------------------------------------------------------------------
-- Window positions and sizes (the original's Layout, cut down to what the bag windows use)
---------------------------------------------------------------------------
local L = { widgets = {}, builders = {} }
SC.Layout = L

local function Positions()
    local g = Global()
    if not g then return {} end
    g.layout = type(g.layout) == "table" and g.layout or {}
    return g.layout
end

function L:Get(key)
    local all = Positions()
    local e = all[key]
    if type(e) ~= "table" then e = {}; all[key] = e end
    if e.scale == nil then e.scale = 1 end
    if e.alpha == nil then e.alpha = 1 end
    return e
end

function L:Set(key, field, value)
    local e = L:Get(key)
    e[field] = value
    local w = L.widgets[key]
    if w and w.frame and not InCombatLockdown() then
        if field == "scale" and w.frame.SetScale then w.frame:SetScale(math.max(0.5, math.min(2, tonumber(value) or 1))) end
        if field == "alpha" and w.frame.SetAlpha then w.frame:SetAlpha(math.max(0.2, math.min(1, tonumber(value) or 1))) end
    end
    SC:Fire("SC_LAYOUT_WIDGET", key, field)
end

function L:Locked(key) return L:Get(key).locked == true or SC.settings.lockFrames == true end

function L:Profile()
    local points = {}
    for k, e in pairs(Positions()) do if e.point then points[k] = e.point end end
    return { points = points }
end

function L:SavePoint(key)
    local w = L.widgets[key]
    local f = w and w.frame
    if not (f and f.GetPoint) then return end
    local p, _, rp, x, y = f:GetPoint(1)
    if not p then return end
    L:Get(key).point = { p, rp, x, y }
end

function L:Place(key)
    local w = L.widgets[key]
    local f = w and w.frame
    if not f or InCombatLockdown() then return end
    local e = L:Get(key)
    f:ClearAllPoints()
    if type(e.point) == "table" and e.point[1] then
        f:SetPoint(e.point[1], UIParent, e.point[2] or e.point[1], tonumber(e.point[3]) or 0, tonumber(e.point[4]) or 0)
    elseif type(w.default) == "table" then
        local d = w.default
        f:SetPoint(d[1], d[2] or UIParent, d[3] or d[1], d[4] or 0, d[5] or 0)
    else
        f:SetPoint("CENTER")
    end
end

function L:Apply(key)
    local w = L.widgets[key]
    local f = w and w.frame
    if not f or InCombatLockdown() then return end
    local e = L:Get(key)
    if f.SetScale and tonumber(e.scale) then f:SetScale(math.max(0.5, math.min(2, e.scale))) end
end

function L:Register(frame, key, default, opts)
    opts = opts or {}
    if type(default) == "table" and type(default[2]) == "string" and default[2]:match("^[A-Z]+$") then
        default = { default[1], UIParent, default[2], default[3] or 0, default[4] or 0 }
    end
    if L.widgets[key] then L.widgets[key].frame = frame return end
    L.widgets[key] = { frame = frame, default = default, opts = opts }
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetClampedToScreen(true)
    frame:SetScript("OnDragStart", function(self)
        if L:Locked(key) and not IsAltKeyDown() then return end
        if InCombatLockdown() and self.IsProtected and self:IsProtected() then return end
        self:StartMoving()
    end)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        L:SavePoint(key)
    end)
    if SC.isReady then L:Place(key); L:Apply(key) end
end

function L:Builder(key, fn) L.builders[key] = fn end

-- (the original's docking and lane system is not part of H3z0 UI: windows keep their own or saved place)
L.editing, L.moving, L.order = false, {}, {}
function L:ScaleFor(key) return tonumber(L:Get(key).scale) or 1 end
function L:AlphaFor(key) return tonumber(L:Get(key).alpha) or 1 end
function L:Dock() return false, "no docking" end
function L:Redock() end
function L:ReleaseDocks() end
function L:Obstacles() return {} end
function L:BlizzardRects() return {} end
function L:ContextAllows(show)
    if show == "never" then return false end
    if show == "combat" then return InCombatLockdown() end
    if show == "nocombat" then return not InCombatLockdown() end
    return true
end

local HXd = { LEFT = 0, CENTER = 0.5, RIGHT = 1 }
local VYd = { BOTTOM = 0, CENTER = 0.5, TOP = 1 }
local function splitDock(p)
    p = tostring(p or "CENTER")
    local v = p:find("TOP", 1, true) and "TOP" or (p:find("BOTTOM", 1, true) and "BOTTOM" or "CENTER")
    local h = p:find("LEFT", 1, true) and "LEFT" or (p:find("RIGHT", 1, true) and "RIGHT" or "CENTER")
    return v, h
end
-- the rect { l, b, r, t } of a w x h frame whose point is at (x, y) from relPoint of a W x H screen
function L.RectAt(point, relPoint, x, y, w, h, W, H)
    local rv, rh = splitDock(relPoint)
    local pv, ph = splitDock(point)
    local ax, ay = HXd[rh] * W + x, VYd[rv] * H + y
    local l, b = ax - HXd[ph] * w, ay - VYd[pv] * h
    return { l, b, l + w, b + h }
end
function L.RectsHit(a, b, gap)
    gap = gap or 0
    return a[1] < b[3] + gap and b[1] < a[3] + gap and a[2] < b[4] + gap and b[2] < a[4] + gap
end

function L:SavedPoint(key)
    local e = Positions()[key]
    return type(e) == "table" and e.point or nil
end

function L:ResetWidget(key)
    local e = L:Get(key)
    e.point = nil
    L:Place(key)
end

---------------------------------------------------------------------------
-- Ready (saved data and the player are known)
---------------------------------------------------------------------------
function SC:Ready()
    if SC.isReady then return end
    if not (ns.Addon and ns.Addon.db) then return end
    if SC.BeforeReady then for _, fn in ipairs(SC.BeforeReady) do pcall(fn) end end
    ReadPlayer()
    SC.isReady = true
    for key in pairs(L.widgets) do L:Place(key); L:Apply(key) end
    local q = readyQueue
    readyQueue = {}
    for _, e in ipairs(q) do
        if not e.gate or e.gate() then
            local ok, err = pcall(e.fn)
            if not ok then SC:RecordError("startup", err) end
        end
    end
end
