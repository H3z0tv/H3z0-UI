--[[
    H3z0 UI Action Bars - the Modern bars' settings pages (Action Bars tile, Modern version).

    Every page has the same two choices at its top: which bar the settings below are for (All bars, or
    one bar), and whether a change is kept for the whole account or for this character only. The Version
    page (also the last tab of the Legacy version) switches between Modern and Legacy.
]]

local ADDON_NAME, ns = ...

local Settings = ns.Settings
local Registry = Settings and Settings.Registry
local Schema = Settings and Settings.Schema
if not Registry or type(Registry.RegisterFeature) ~= "function" or not Schema then return end

local H3 = _G.H3z0UI
local GUI = H3 and H3.GUI
if not GUI then return end
local C = GUI.Colors
local FORM_ROW = 32

local function SB() return _G.H3z0UI_SB end
local function Bars() local s = SB() return s and s.Bars end
local function Bridge() return ns.ModernBarsBridge end

local function BarsDB()
    local core = ns.Addon
    local p = core and core.db and core.db.profile
    if not p then return nil end
    p.actionBars = type(p.actionBars) == "table" and p.actionBars or {}
    return p.actionBars
end

local function Reload()
    if GUI.ShowConfirmation then
        GUI:ShowConfirmation({
            reload = true,
            title = "Reload UI?",
            message = "The other action bars take over after a reload.",
            acceptText = "Reload",
            cancelText = "Later",
            onAccept = function() if H3 and H3.SafeReload then H3:SafeReload() else ReloadUI() end end,
        })
    end
end

---------------------------------------------------------------------------
-- a small form builder on a holder frame that can be built again (bar / scope changed)
---------------------------------------------------------------------------
local function Builder(holder)
    local b = { y = -10, PAD = 10 }
    function b.Place(widget, h)
        widget:SetPoint("TOPLEFT", b.PAD, b.y)
        widget:SetPoint("RIGHT", holder, "RIGHT", -b.PAD, 0)
        b.y = b.y - (h or FORM_ROW)
        return widget
    end
    function b.Section(title)
        b.y = b.y - 6
        if GUI.SetSearchSection then GUI:SetSearchSection(title) end
        local header = GUI:CreateSectionHeader(holder, title)
        header:SetPoint("TOPLEFT", b.PAD, b.y)
        b.y = b.y - (header.gap or 30)
    end
    function b.Info(text, h)
        local label = GUI:CreateLabel(holder, text, 11, C.textMuted)
        label:SetPoint("TOPLEFT", b.PAD, b.y)
        label:SetPoint("RIGHT", holder, "RIGHT", -b.PAD, 0)
        label:SetJustifyH("LEFT")
        b.y = b.y - (h or 22)
    end
    function b.Check(label, key, tbl, onChange) return b.Place(GUI:CreateFormCheckbox(holder, label, key, tbl, onChange)) end
    function b.Slider(label, min, max, step, key, tbl, onChange) return b.Place(GUI:CreateFormSlider(holder, label, min, max, step, key, tbl, onChange)) end
    function b.Drop(label, options, key, tbl, onChange) return b.Place(GUI:CreateFormDropdown(holder, label, options, key, tbl, onChange)) end
    function b.Color(label, key, tbl, onChange) return b.Place(GUI:CreateFormColorPicker(holder, label, key, tbl, onChange, { noAlpha = true })) end
    function b.Button(label, text, onClick)
        local row = CreateFrame("Frame", nil, holder)
        row:SetHeight(FORM_ROW)
        local l = row:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        l:SetPoint("LEFT", 0, 0)
        if GUI.FitFormLabel then GUI.FitFormLabel(l) end
        l:SetText(label)
        l:SetTextColor(C.text[1], C.text[2], C.text[3], 1)
        local btn = GUI:CreateButton(row, text, 160, 24, onClick)
        btn:SetPoint("LEFT", row, "LEFT", (GUI.FORM_CONTROL_X or 232), 0)
        b.Place(row)
        return btn
    end
    return b
end

-- one page: built into a holder that is made again when the bar or scope changes
local function Page(host, fill)
    local holder
    local function Rebuild()
        if holder then holder:Hide(); holder:SetParent(nil) end
        holder = CreateFrame("Frame", nil, host)
        holder:SetPoint("TOPLEFT", 0, 0)
        holder:SetPoint("TOPRIGHT", 0, 0)
        local b = Builder(holder)
        -- (these pages are not in the search: their bar and scope choices make one setting many)
        local was = GUI._suppressSearchRegistration
        GUI._suppressSearchRegistration = true
        local ok, err = pcall(fill, b, Rebuild)
        GUI._suppressSearchRegistration = was
        if not ok and geterrorhandler then geterrorhandler()(err) end
        local h = math.abs(b.y) + 40
        holder:SetHeight(h)
        host:SetHeight(h)
        return h
    end
    return Rebuild()
end

---------------------------------------------------------------------------
-- which bar, which scope (shared by the pages)
---------------------------------------------------------------------------
local state = { bar = "all", charOnly = false }

local function BarOptions()
    local out = { { value = "all", text = "All bars" } }
    local B = Bars()
    for _, d in ipairs(B and B.BARS or {}) do out[#out + 1] = { value = d.id, text = d.name } end
    return out
end

local function Target(b, rebuild)
    b.Drop("Settings For", BarOptions(), "bar", state, function() rebuild() end)
    b.Drop("Keep the Change For", {
        { value = "account", text = "The whole account" },
        { value = "char", text = "This character only" },
    }, "scope", setmetatable({}, {
        __index = function(_, k) if k == "scope" then return state.charOnly and "char" or "account" end end,
        __newindex = function(_, k, v) if k == "scope" then state.charOnly = (v == "char"); rebuild() end end,
    }), nil)
end

-- a Modern bar setting for the chosen bar and scope
local function Opt(rebuildOnChange)
    return setmetatable({}, {
        __index = function(_, k)
            local B = Bars()
            if not B then return nil end
            local id = state.bar ~= "all" and state.bar or nil
            return B:Get(k, id)
        end,
        __newindex = function(_, k, v)
            local B = Bars()
            if not B then return end
            local id = state.bar ~= "all" and state.bar or nil
            local perBar = B.perBar and B.perBar[k]
            if state.charOnly and perBar then
                B:Set(k, v, id or "all", true)
            elseif id and perBar then
                B:Set(k, v, id)
            else
                B:Set(k, v)
            end
            local br = Bridge()
            if br and br.Changed then br.Changed(k) end
        end,
    })
end

local function NotLoaded(b)
    b.Info("The Modern bars load with H3z0 UI's Action Bars module.", 22)
end

local function Live() local br = Bridge() return br and br.IsLive and br.IsLive() end

---------------------------------------------------------------------------
-- Version (Modern General page and the Legacy version's last tab)
---------------------------------------------------------------------------
local function VersionBlock(b)
    local db = BarsDB()
    if not db then return end
    local proxy = setmetatable({}, {
        __index = function(_, k) if k == "version" then return db.version or "legacy" end end,
        __newindex = function(_, k, v)
            if k ~= "version" or v == (db.version or "legacy") then return end
            db.version = v
            Reload()
        end,
    })
    b.Section("Action Bars Version")
    b.Drop("Action Bars Version", {
        { value = "legacy", text = "Legacy" },
        { value = "modern", text = "Modern (beta, work in progress)" },
    }, "version", proxy, nil)
    b.Info("Modern is a beta and still has known problems: Legacy is the one to use for now. Modern: the game's own action bars with a cut-corner frame, state colours on the rim, proc light, panels, fading, and arrangements kept in the game's Edit Mode. Legacy: H3z0 UI's own bars and all their settings. Each version keeps its own settings; the tabs of this page show the version in use. A change takes effect after a reload.", 58)
end

---------------------------------------------------------------------------
-- the pages
---------------------------------------------------------------------------
local function GeneralPage(b, rebuild)
    VersionBlock(b)
    local B = Bars()
    if not B then return NotLoaded(b) end
    b.Section("Modern Bars")
    if not Live() then
        b.Info("Pick Modern above and reload to use these bars.", 22)
    end
    local o = Opt()
    b.Check("Frame: Well, Rim, Cut Corners", "skin", o)
    b.Drop("Button Shape", {
        { value = "chamfer", text = "Cut corners" },
        { value = "bevel", text = "Bevel" },
        { value = "square", text = "Square" },
        { value = "rounded", text = "Rounded" },
        { value = "circle", text = "Circle" },
        { value = "hex", text = "Hexagon" },
    }, "btnShape", o)
    b.Check("Proc Look (light edge, sweep and halo)", "proc", o)
    b.Check("Hide the Game's Own Proc Glow", "hideBlizzProc", o)
    b.Check("Hide Gryphons (main bar)", "hideArt", o)
    b.Check("Hide Bar Frame Art and Dividers (main bar)", "hideFrame", o)
    b.Info("Settings For picks All bars or a single bar on every tab. The buttons stay the game's own: key bindings, macros, dragging, paging and casting are exactly the game's.", 34)
    b.Button("Start Again", "Reset All Bars", function()
        if GUI.ShowConfirmation then
            GUI:ShowConfirmation({
                title = "Reset the Modern bars?",
                message = "Every Modern bar setting goes back to its default, for all bars.",
                acceptText = "Reset", cancelText = "Cancel", isDestructive = true,
                onAccept = function() if B.ResetAll then B:ResetAll() end rebuild() end,
            })
        end
    end)
end

local function LookPage(b, rebuild)
    local B = Bars()
    if not B then return NotLoaded(b) end
    Target(b, rebuild)
    local o = Opt()
    b.Section("Buttons")
    b.Check("Lit Corner Mark", "marks", o)
    b.Check("Lit Corner Mark on Empty Slots", "marksEmpty", o)
    b.Check("State Strip Under the Picture", "strip", o)
    b.Slider("Icon Crop (%)", 0, 15, 1, "crop", o)
    b.Section("Panel")
    b.Check("Panel Behind the Bar", "panel", o)
    b.Check("Panel Light Line", "energyLine", o)
    b.Section("Black Borders")
    local st = SB() and SB().settings
    if st then
        if st.blackoutPx == nil then st.blackoutPx = 4 end
        local function Look()
            local br = Bridge()
            if br and br.Changed then br.Changed("blackout") end
        end
        b.Check("Black Borders (bars and Modern windows)", "blackout", st, Look)
        b.Slider("Border Thickness", 1, 8, 1, "blackoutPx", st, Look)
    end
end

local function ColoursPage(b, rebuild)
    local B = Bars()
    if not B then return NotLoaded(b) end
    Target(b, rebuild)
    local o = Opt()
    b.Section("Colours")
    b.Color("Slot Fill", "wellColor", o)
    b.Slider("Slot Fill Opacity", 0, 1, 0.05, "wellAlpha", o)
    b.Color("Frame (rim at rest)", "bezelColor", o)
    b.Color("Panel", "panelColor", o)
    b.Slider("Panel Opacity", 0, 1, 0.05, "panelAlpha", o)
    b.Info("The rim keeps its own colours for a state: light for a proc, gold when checked, green when equipped, red out of range.", 34)
end

local function TextPage(b, rebuild)
    local B = Bars()
    if not B then return NotLoaded(b) end
    Target(b, rebuild)
    local o = Opt()
    b.Section("Key Labels")
    b.Check("Show Key Labels", "showKeys", o)
    b.Check("Short Names (S, C, M3)", "keyAbbrev", o)
    b.Slider("Key Size", 8, 16, 1, "keySize", o)
    local own = setmetatable({}, {
        __index = function(_, k) if k == "own" then return o.keyColor ~= false end end,
        __newindex = function(_, k, v) if k == "own" then o.keyColor = v and { 1, 1, 1 } or false; rebuild() end end,
    })
    b.Check("Own Key Colour", "own", own)
    if o.keyColor then b.Color("Key Colour", "keyColor", o) end
    b.Section("Cooldowns")
    b.Check("Cooldown Numbers", "cdNumbers", o)
    b.Slider("Cooldown Number Size", 10, 32, 2, "cdSize", o)
    b.Section("Counts and Macros")
    b.Check("Show Stack Counts", "showCount", o)
    b.Slider("Count Size", 8, 18, 1, "countSize", o)
    b.Check("Show Macro Names", "showMacro", o)
    b.Slider("Macro Name Size", 7, 14, 1, "macroSize", o)
end

local function VisibilityPage(b, rebuild)
    local B = Bars()
    if not B then return NotLoaded(b) end
    Target(b, rebuild)
    local o = Opt()
    b.Section("Fade")
    b.Drop("Fade", {
        { value = "off", text = "Off" },
        { value = "rest", text = "At rest (until you point at it or fight)" },
        { value = "mouseover", text = "Until you point at it" },
    }, "fade", o, function() rebuild() end)
    if o.fade ~= "off" then b.Slider("Faded Opacity", 0.2, 1, 0.05, "fadeAlpha", o) end
end

local function LayoutPage(b, rebuild)
    local B = Bars()
    if not B then return NotLoaded(b) end
    local EW = SB() and SB().BarsEditMode
    b.Section("Arrangement")
    if not (C_EditMode and C_EditMode.SaveLayouts) or not EW then
        b.Info("Arrangements are saved into the game's Edit Mode, which this game version does not have. The bars keep the game's own places and rows.", 34)
        return
    end
    b.Info("Pick a bar and how its buttons are arranged. Apply and Reload writes it into the game's Edit Mode (a copy of a preset layout if one is in use) and the game lays the bars out itself. Bar places never change; a bar left on Game's Own is not touched.", 58)
    local pick = setmetatable({}, {
        __index = function(_, k) if k == "bar" then return state.bar ~= "all" and state.bar or "main" end end,
        __newindex = function(_, k, v) if k == "bar" then state.bar = v; rebuild() end end,
    })
    local opts = {}
    for _, d in ipairs(B.BARS or {}) do opts[#opts + 1] = { value = d.id, text = d.name } end
    b.Drop("Bar", opts, "bar", pick)
    local id = pick.bar
    local o = setmetatable({}, {
        __index = function(_, k) return B:Get(k, id) end,
        __newindex = function(_, k, v)
            B:Set(k, v, id)
            local br = Bridge()
            if br and br.Changed then br.Changed(k) end
        end,
    })
    b.Drop("Arrangement", {
        { value = "game", text = "Game's own" },
        { value = "custom", text = "My own (below)" },
    }, "layout", o, function() rebuild() end)
    if o.layout == "custom" then
        b.Drop("Direction", {
            { value = "h", text = "Rows: across, then down" },
            { value = "v", text = "Columns: down, then across" },
        }, "orient", o)
        b.Slider("Buttons per Line", 1, 12, 1, "perLine", o)
        b.Slider("Button Size", 24, 64, 1, "btnSize", o)
        b.Slider("Spacing", 0, 24, 1, "spacing", o)
    end
    b.Button("Save Into Edit Mode", "Apply and Reload", function()
        local ok, why = EW:Apply()
        if not ok and why then print("|cFF30D1FFH3z0 UI:|r " .. tostring(why)) end
    end)
    b.Button("Before the Last Apply", "Undo and Reload", function()
        local ok, why = EW:Undo()
        if not ok and why then print("|cFF30D1FFH3z0 UI:|r " .. tostring(why)) end
    end)
end

---------------------------------------------------------------------------
-- registration
---------------------------------------------------------------------------
local PAGES = {
    { id = "actionBarsModernGeneral", fill = GeneralPage, index = 1 },
    { id = "actionBarsModernLook", fill = LookPage, index = 2 },
    { id = "actionBarsModernColours", fill = ColoursPage, index = 3 },
    { id = "actionBarsModernText", fill = TextPage, index = 4 },
    { id = "actionBarsModernVisibility", fill = VisibilityPage, index = 5 },
    { id = "actionBarsModernLayout", fill = LayoutPage, index = 6 },
}
for _, p in ipairs(PAGES) do
    Registry:RegisterFeature(Schema.Feature({
        id = p.id,
        category = "frames",
        nav = { tileId = "action_bars", subPageIndex = p.index },
        sections = {
            Schema.Section({
                id = "settings",
                kind = "page",
                minHeight = 80,
                build = function(host) return Page(host, p.fill) end,
            }),
        },
    }))
end

-- the Legacy version's last tab: the version switch alone
Registry:RegisterFeature(Schema.Feature({
    id = "actionBarsVersion",
    category = "frames",
    nav = { tileId = "action_bars", subPageIndex = 9 },
    sections = {
        Schema.Section({
            id = "settings",
            kind = "page",
            minHeight = 80,
            build = function(host) return Page(host, function(b) VersionBlock(b) end) end,
        }),
    },
}))
