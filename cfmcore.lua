-- ==========================================
-- Core.lua - CampFireManager (Charakter-Fix)
-- ==========================================
local ADDON_NAME, addonTable = ...

-- 1. Ace3 Addon-Objekt erstellen
CampFireManager = LibStub("AceAddon-3.0"):NewAddon(ADDON_NAME, "AceConsole-3.0", "AceEvent-3.0")
-- Shared global alias used by the CFM localization and UI modules.
CFM = CampFireManager
CampFireManager.modules = CampFireManager.modules or {}

-- 2. Standardwerte (Defaults)
-- Wir packen alles in 'profile', da AceDB bei SavedVariablesPerCharacter 
-- technisch gesehen nur ein "Profil" pro Datei sieht.
local defaults = {
    profile = {
        locked = false,
        -- Persisted per-character settings for the CampFire radial renderer.
        radialSettings = {
            centerIconSize = 82,
            stationIconSize = 46,
            radius = 137,
            rotation = 90,
            clockwise = true,
            showName = true,
            showCount = true,
            textSize = 10,
            textColor = { r = 1, g = 1, b = 1 },
            showAllStations = false,
            previewTier = 1,
        },
        showWelcome = true,
        requiredSkillFilterSettings = {
            enabled = false,
        },
        itemCountSettings = {
            includeBank = true,
            includeUses = true,
            includeReagentBank = true,
            includeAccountBank = true,
            displayMode = "TOTAL",
            colorInventory = { r = 0.35, g = 1, b = 0.35 },
            colorBank = { r = 0.35, g = 0.75, b = 1 },
            colorReagentBank = { r = 0.75, g = 0.55, b = 1 },
            colorAccountBank = { r = 1, g = 0.75, b = 0.25 },
            colorUses = { r = 1, g = 0.55, b = 0.55 },
        },
        learnedProfessions = {},
        professionSkillFilterCategories = { [1] = false, [2] = false, [3] = false, [4] = false },
        fontSize = 10,
        
        -- Design (hier im Profil, damit pro Char anpassbar)
        barTexture = "Cilo",
        fontName = "Friz Quadrata TT",
        backgroundColor = {r=0, g=0, b=0, a=0.5},
        
        enabledExpansions = { ["Forever"] = true },
        enabledResources = { ["Ore"] = true, ["Herbs"] = true },
        itemFilters = {},
        itemCategoryOverrides = {},
        itemDisplayModeOverrides = {},
        
        catSettings = {
            [1] = { scale = 1.0, enabled = true, name = "Balken", fontSize = 10 },
            [2] = { scale = 1.0, enabled = true, name = "Material-Icons", fontSize = 12, textAlign = "BOTTOM" },
            [3] = { scale = 1.0, enabled = true, name = "Berufs-Icons", fontSize = 12 },
            [4] = { scale = 1.0, enabled = true, name = "Angeln", textAlign = "BOTTOM", fontSize = 12 },
            [5] = { scale = 1.0, enabled = true, name = "Berufs-Skills", fontSize = 12 },
        },
        
        barSettings = {
            ["Mining"]      = { enabled = true, width = 30, height = 100, growUp = true, fontSize = 10 },
            ["Herbalism"]   = { enabled = true, width = 30, height = 100, growUp = true, fontSize = 10 },
            ["Skinning"]    = { enabled = true, width = 30, height = 100, growUp = true, fontSize = 10 },
            ["Inscription"] = { enabled = true, width = 30, height = 100, growUp = true, fontSize = 10 },
            ["Tailoring"]   = { enabled = true, width = 30, height = 100, growUp = true, fontSize = 10 },
            ["Other"]       = { enabled = true, width = 30, height = 100, growUp = true, fontSize = 10 },
        },

        positions = {
            ["Mining_Bar"]      = { x = -450, y = 150 },
            ["Herbalism_Bar"]   = { x = -400, y = 150 },
            ["Skinning_Bar"]    = { x = -350, y = 150 },
            ["Inscription_Bar"] = { x = -300, y = 150 },
            ["Tailoring_Bar"]   = { x = -250, y = 150 },
        },
        profSubSettings = {}, 
        itemSortOrder = {},
        layeringSettings = {
            enabledCategories = { [1] = false, [2] = false, [3] = true, [4] = false },
            rangeMode = "STANDARD",
            customRanges = {
                { min = 0, max = 50 }, { min = 51, max = 100 },
                { min = 101, max = 150 }, { min = 151, max = 200 },
                { min = 201, max = 250 }, { min = 251, max = 300 },
                { min = 301, max = 450 },
            },
            selectedLayers = {},
        },
    }
}

------------------------------------------------------------
-- Initialisierung
------------------------------------------------------------
function CampFireManager:OnInitialize()
    self.db = LibStub("AceDB-3.0"):New("CampFireManagerDB_Char", defaults, "Default")

    -- Offizieller Einstiegspunkt: alle Nutzerbefehle laufen über /cfm <Befehl>.
    self:RegisterChatCommand("cfm", "ChatCommand")
    -- Dev-Tool: /cfmlanguage de|en
    self:RegisterChatCommand("cfmlanguage", "LanguageCommand")

    -- Menü initialisieren
    if type(self.SetupOptions) == "function" then
        self:SetupOptions()
    end

    self:Print("|cff33ff99geladen!|r (Charakter-Speichermodus aktiv)")

    -- Module starten
    for name, module in pairs(self.modules) do
        if type(module.Init) == "function" then
            module:Init()
        end
    end
end

function CampFireManager:LanguageCommand(input)
    input = (input or ""):trim():lower()
    local localization = self.Localization
    if not localization then
        self:Print("Localization system is not available.")
        return
    end

    if input == "" then
        local current = localization:GetLanguage()
        self:Print(string.format(self.L("LANGUAGE_CURRENT"), current))
        self:Print(self.L("LANGUAGE_HELP"))
        return
    end

    if not localization:SetLanguage(input) then
        self:Print(self.L("LANGUAGE_INVALID"))
        return
    end

    -- Rebuild the AceConfig tree so every Settings.lua label uses the new language.
    if type(self.SetupOptions) == "function" then
        self:SetupOptions()
    end
    LibStub("AceConfigRegistry-3.0"):NotifyChange(ADDON_NAME)

    local welcome = self:GetModule("Welcome")
    if welcome and welcome.RefreshLanguage then
        welcome:RefreshLanguage()
    end

    self:Print(self.L(input == "de" and "LANGUAGE_SET" or "LANGUAGE_SET_EN"))
end

function CampFireManager:OpenMenu()
    if self.optionsFrame then
        if Settings and Settings.OpenToCategory then
            Settings.OpenToCategory(self.optionsFrame.name)
        else
            InterfaceOptionsFrame_OpenToCategory(self.optionsFrame)
        end
    end
end

function CampFireManager:ChatCommand(input)
    input = (input or ""):trim():lower()

    if input == "" or input == "menu" or input == "config" then
        self:OpenMenu()

    elseif input == "campfire" or input == "campfire config" then
        local module = self:GetModule("CFMVisuals")
        if module and module.OpenConfig then
            module:OpenConfig()
        else
            self:Print("Die Campfire-Konfiguration ist momentan nicht verfügbar.")
        end

    elseif input == "campfire show" then
        local module = self:GetModule("CFMVisuals")
        if module and module.Show then
            module:Show()
        else
            self:Print("Die Campfire-Visualisierung ist momentan nicht verfügbar.")
        end

    elseif input == "campfire hide" then
        local module = self:GetModule("CFMVisuals")
        if module and module.Hide then
            module:Hide()
        else
            self:Print("Die Campfire-Visualisierung ist momentan nicht verfügbar.")
        end

    elseif input == "campfire toggle" then
        local module = self:GetModule("CFMVisuals")
        if module and module.Toggle then
            module:Toggle()
        else
            self:Print("Die Campfire-Visualisierung ist momentan nicht verfügbar.")
        end

    elseif input == "lock" or input == "unlock" then
        local newState = (input == "lock")
        self.db.profile.locked = newState
        local visuals = self:GetModule("CFMVisuals")
        if visuals then
            if newState and visuals.Lock then
                visuals:Lock()
            elseif not newState and visuals.Unlock then
                visuals:Unlock()
            end
        end
        local status = newState and "|cff00ff00fixiert (locked)|r" or "|cffff0000gelöst (unlocked)|r"
        self:Print("Die CampFireManager-Radialansicht ist nun " .. status)
        LibStub("AceConfigRegistry-3.0"):NotifyChange(ADDON_NAME)

    elseif input == "id" or input == "tooltip" then
        if self.OpenTooltipIDSettings then
            self:OpenTooltipIDSettings()
        else
            self:Print("Die Tooltip-ID-Verwaltung ist momentan nicht verfügbar.")
        end

    elseif input == "welcome" then
        local module = self:GetModule("Welcome")
        if module and module.Show then
            module:Show()
        else
            self:Print("Der Willkommensbildschirm ist momentan nicht verfügbar.")
        end

    else
        self:Print("|cffffff00Offizielle Befehle:|r")
        self:Print("|cff66bbff/cfm|r oder |cff66bbff/cfm menu|r - Hauptmenü öffnen.")
        self:Print("|cff66bbff/cfm config|r - Einstellungen öffnen.")
        self:Print("|cff66bbff/cfm campfire|r - Campfire-Konfiguration öffnen.")
        self:Print("|cff66bbff/cfm campfire show|r - Radialansicht öffnen.")
        self:Print("|cff66bbff/cfm campfire hide|r - Campfire-Ansicht schließen.")
        self:Print("|cff66bbff/cfm campfire toggle|r - Campfire-Ansicht umschalten.")
        self:Print("|cff66bbff/cfm lock|r / |cff66bbff/cfm unlock|r - Frames fixieren/lösen.")
        self:Print("|cff66bbff/cfm welcome|r - Willkommensbildschirm öffnen.")
    end
end

function CampFireManager:RegisterModule(name, module)
    self.modules[name] = module
    if self.db and type(module.Init) == "function" then
        module:Init()
    end
end

function CampFireManager:GetModule(name)
    -- Compatibility for the still-loaded legacy Settings.lua callbacks.
    -- They request "Visuals"; until those settings are rebuilt, route the
    -- refresh calls to the new CFM visual module instead of returning nil.
    if name == "Visuals" then
        return self.modules.CFMVisuals or self.modules.Visuals
    end

    return self.modules[name]
end

-- Shared grouping key used by the retained settings system.
-- Previously this helper lived in the legacy Visuals.lua, which is no longer
-- loaded by the CFM bootstrap TOC. Keep the data-key logic in Core so
-- cfmsettings.lua can build its options without depending on the old UI.
function CampFireManager:GetGlobalBucketKey(itemData, catID)
    local targetGroup = "DroporVendor"
    local profPriority = { "Herbalism", "Mining", "Skinning", "Wood", "Fishing" }

    if type(itemData) ~= "table" then
        return targetGroup .. "_c" .. tostring(catID or 0)
    end

    if itemData.bucketName == "Wood" then
        targetGroup = "Wood"
    else
        local profs = itemData.gatheringProf
        if type(profs) == "table" then
            for _, profession in ipairs(profPriority) do
                for _, itemProfession in ipairs(profs) do
                    if itemProfession == profession then
                        targetGroup = profession
                        break
                    end
                end
                if targetGroup ~= "DroporVendor" then
                    break
                end
            end
        elseif type(profs) == "string" and profs ~= "" then
            targetGroup = profs
        end
    end

    if targetGroup == "Woodcutting" then
        targetGroup = "Wood"
    elseif targetGroup == "AllProf" then
        targetGroup = "DroporVendor"
    end

    return targetGroup .. "_c" .. tostring(catID or 0)
end

CampFireManager.Data = CampFireManager.Data or {}
