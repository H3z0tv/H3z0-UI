--[[
    H3z0UI Options - Hit Numbers tab (H3z0 Features)
    Font, size and flight of the damage / healing numbers over units
]]

local ADDON_NAME, ns = ...
local H3z0UI = H3z0UI
local GUI = H3z0UI.GUI
local C = GUI.Colors

local Shared = ns.H3z0UI_Options

local function BuildHitNumbersTab(tabContent)
    local y = -10
    local FORM_ROW = 32
    local PADDING = Shared.PADDING

    GUI:SetSearchContext({ tabIndex = 3, tabName = "H3z0 Features", subTabName = "Hit Numbers" })

    local HN = ns.H3z0HitNumbers
    local s = HN and HN.DB and HN.DB()
    if not s then return end

    local function Refresh()
        if _G.H3z0UI_RefreshHitNumbers then _G.H3z0UI_RefreshHitNumbers() end
    end

    local function Section(title)
        GUI:SetSearchSection(title)
        local header = GUI:CreateSectionHeader(tabContent, title)
        header:SetPoint("TOPLEFT", PADDING, y)
        y = y - header.gap
    end

    local function Place(widget)
        widget:SetPoint("TOPLEFT", PADDING, y)
        widget:SetPoint("RIGHT", tabContent, "RIGHT", -PADDING, 0)
        y = y - FORM_ROW
    end

    local function Info(text, height, color)
        local label = GUI:CreateLabel(tabContent, text, 10, color or C.textMuted)
        label:SetPoint("TOPLEFT", PADDING, y)
        label:SetPoint("RIGHT", tabContent, "RIGHT", -PADDING, 0)
        label:SetJustifyH("LEFT")
        label:SetWordWrap(true)
        y = y - (height or 20)
    end

    local fonts = (Shared.GetFontList and Shared.GetFontList()) or {}

    Section("Hit Numbers")
    Place(GUI:CreateFormCheckbox(tabContent, "Hit Numbers", "enabled", s, Refresh))
    Info("Your own font, size and flight for the damage and healing numbers that pop up over units.", 22)
    Info("A new font shows after you log out and back in (a /reload is not enough). Size and flight change right away.", 28, { 1, 0.6, 0.2, 1 })

    Section("Damage Numbers Over Units")
    Place(GUI:CreateFormCheckbox(tabContent, "Change the Damage Numbers", "worldText", s, Refresh))
    Place(GUI:CreateFormDropdown(tabContent, "Font", fonts, "font", s, Refresh))
    Place(GUI:CreateFormSlider(tabContent, "Size", 0.5, 2.5, 0.05, "scale", s, Refresh))
    Place(GUI:CreateFormSlider(tabContent, "Fall Speed", 0, 2, 0.05, "gravity", s, Refresh))
    Place(GUI:CreateFormSlider(tabContent, "Time on Screen", 0.3, 3, 0.05, "duration", s, Refresh))

    Section("Scrolling Combat Text On You")
    Place(GUI:CreateFormCheckbox(tabContent, "Change the Scrolling Combat Text", "uiText", s, Refresh))
    Place(GUI:CreateFormDropdown(tabContent, "Font", fonts, "uiFont", s, Refresh))
    Place(GUI:CreateFormDropdown(tabContent, "Outline", {
        { value = "", text = "None" },
        { value = "OUTLINE", text = "Outline" },
        { value = "THICKOUTLINE", text = "Thick Outline" },
        { value = "MONOCHROME", text = "Monochrome" },
    }, "uiOutline", s, Refresh))
    Place(GUI:CreateFormSlider(tabContent, "Shadow", 0, 3, 1, "uiShadow", s, Refresh))

    tabContent:SetHeight(math.abs(y) + 20)
end

ns.H3z0UI_HitNumbersOptions = {
    BuildHitNumbersTab = BuildHitNumbersTab,
}
