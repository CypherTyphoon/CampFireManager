-- Localization.lua - zentrale Sprachverwaltung für CampFireManager
local ADDON_NAME, addonTable = ...
local PH = LibStub("AceAddon-3.0"):GetAddon(ADDON_NAME)

local Localization = {}
local translations = {
    de = {
        WELCOME_TITLE = "Professions Helper",
        WELCOME_SUBTITLE = "Willkommen! Dein Helfer für Berufe, Materialien und herstellbare Gegenstände.",
        OVERVIEW_TITLE = "Was bietet Professions Helper?",
        OVERVIEW_TEXT = "Das Addon unterstützt dich bei der Übersicht deiner Berufsressourcen, Materialien, Skill-Anforderungen und herstellbaren Gegenstände. Die Anzeige lässt sich über die Einstellungen an deine Spielweise anpassen.",
        COMMANDS_TITLE = "Offizielle Chat-Befehle",
        CMD_MAIN = "/ph – Hauptmenü öffnen",
        CMD_MENU = "/ph menu oder /ph config – Einstellungen öffnen",
        CMD_MATRIX = "/ph matrix – PHMatrix öffnen",
        CMD_IDS = "/ph id oder /ph tooltip – Tooltip-ID-Verwaltung öffnen",
        CMD_LOCK = "/ph lock – alle Addon-Frames fixieren",
        CMD_UNLOCK = "/ph unlock – alle Addon-Frames beweglich machen",
        CMD_WELCOME = "/ph welcome – diesen Willkommensbildschirm erneut öffnen",
        DEVTOOLS_TITLE = "Entwicklungswerkzeuge",
        DEV_LANGUAGE = "/phlanguage de|en – Sprache für Tests umstellen",
        SETTINGS_TITLE = "Einstellungen",
        SETTINGS_TEXT = "Die Konfiguration erreichst du jederzeit über /ph, /ph menu oder /ph config. Dort findest du die allgemeinen Optionen sowie die Einstellungen für Anzeige-Kategorien, Berufe und weitere Addon-Funktionen.",
        DONT_SHOW = "Beim nächsten Spielstart nicht mehr anzeigen",
        OPEN_SETTINGS = "Einstellungen öffnen",
        CLOSE = "Schließen",
        LANGUAGE_CURRENT = "Aktuelle Sprache: %s",
        LANGUAGE_SET = "Sprache auf Deutsch umgestellt.",
        LANGUAGE_SET_EN = "Sprache auf Englisch umgestellt.",
        LANGUAGE_INVALID = "Unbekannte Sprache. Verwende /phlanguage de oder /phlanguage en.",
        LANGUAGE_HELP = "Verwendung: /phlanguage de|en",
    },
    en = {
        WELCOME_TITLE = "Professions Helper",
        WELCOME_SUBTITLE = "Welcome! Your companion for professions, materials, and craftable items.",
        OVERVIEW_TITLE = "What does Professions Helper do?",
        OVERVIEW_TEXT = "The addon helps you keep track of profession resources, materials, skill requirements, and craftable items. You can customize the display to suit your playstyle in the settings.",
        COMMANDS_TITLE = "Official chat commands",
        CMD_MAIN = "/ph – Open the main menu",
        CMD_MENU = "/ph menu or /ph config – Open settings",
        CMD_MATRIX = "/ph matrix – Open PHMatrix",
        CMD_IDS = "/ph id or /ph tooltip – Open Tooltip ID management",
        CMD_LOCK = "/ph lock – Lock all addon frames",
        CMD_UNLOCK = "/ph unlock – Unlock all addon frames",
        CMD_WELCOME = "/ph welcome – Reopen this welcome screen",
        DEVTOOLS_TITLE = "Development tools",
        DEV_LANGUAGE = "/phlanguage de|en – Switch language for testing",
        SETTINGS_TITLE = "Settings",
        SETTINGS_TEXT = "You can open the configuration at any time with /ph, /ph menu, or /ph config. It contains the general options as well as settings for display categories, professions, and other addon features.",
        DONT_SHOW = "Do not show again at next game start",
        OPEN_SETTINGS = "Open settings",
        CLOSE = "Close",
        LANGUAGE_CURRENT = "Current language: %s",
        LANGUAGE_SET = "Language set to German.",
        LANGUAGE_SET_EN = "Language set to English.",
        LANGUAGE_INVALID = "Unknown language. Use /phlanguage de or /phlanguage en.",
        LANGUAGE_HELP = "Usage: /phlanguage de|en",
    },
}


local settingsTranslations = {
    de = {},
    en = {
        ["Professions Helper"] = "Professions Helper",
        ["Allgemein"] = "General",
        ["Alle Frames fixieren"] = "Lock all frames",
        ["Required-Skillfilter"] = "Required Skill Filter",
        ["Aktiviere den Required-Skillfilter unabhängig für jede Display-Kategorie. Ist er aktiv, werden Einträge mit required-Wert nur angezeigt, wenn der aktuelle Berufsskill den benötigten Wert erreicht. Einträge ohne gültigen required-Wert bleiben sichtbar."] = "Enable the required skill filter independently for each display category. When active, entries with a required value are only shown when the current profession skill meets that requirement. Entries without a valid required value remain visible.",
        ["Cat 1 – Balken"] = "Cat 1 – Bars",
        ["Required-Skillfilter für Ressourcen-Balken verwenden."] = "Use the required skill filter for resource bars.",
        ["Cat 2 – Material-Icons"] = "Cat 2 – Material Icons",
        ["Required-Skillfilter für Material-Icons verwenden."] = "Use the required skill filter for material icons.",
        ["Cat 3 – Berufs-Icons"] = "Cat 3 – Profession Icons",
        ["Required-Skillfilter für Berufs-Icons verwenden."] = "Use the required skill filter for profession icons.",
        ["Cat 4 – Angel-Matrix"] = "Cat 4 – Fishing Matrix",
        ["Required-Skillfilter für Angel-Matrix verwenden."] = "Use the required skill filter for the fishing matrix.",
        ["Bestandszählung"] = "Inventory Counts",
        ["Lege fest, welche zusätzlichen Lagerorte und Gegenstandsarten bei der Bestandszählung berücksichtigt werden. Die Taschen des Charakters werden immer mitgezählt."] = "Choose which additional storage locations and item types are included in inventory counts. The character’s bags are always included.",
        ["Character Bank"] = "Character Bank",
        ["Bestände in der persönlichen Bank berücksichtigen."] = "Include items stored in the character bank.",
        ["Uses"] = "Uses",
        ["Gegenstände mit begrenzter Anzahl von Anwendungen berücksichtigen."] = "Include items with a limited number of uses.",
        ["Reagent Bank"] = "Reagent Bank",
        ["Bestände in der Reagenzienbank berücksichtigen."] = "Include items stored in the reagent bank.",
        ["Warband Bank"] = "Warband Bank",
        ["Bestände in der Kriegsmeutenbank berücksichtigen."] = "Include items stored in the Warband bank.",
        ["Darstellung der Bestände"] = "Inventory Count Display",
        ["Anzeige-Modus"] = "Display Mode",
        ["Gesamt zeigt wie bisher eine Summe. Getrennt zeigt jeden Lagerort einzeln. Gruppiert addiert Lagerorte anhand ihrer Gruppenzuordnung."] = "Total shows a combined sum. Separate shows each storage location individually. Grouped adds storage locations according to their assigned group.",
        ["Kürzel: I = Inventar, B = Bank, R = Reagenzienbank, W = Kriegsmeutenbank, U = Uses. Farben gelten für die getrennte Anzeige."] = "Abbreviations: I = Inventory, B = Bank, R = Reagent Bank, W = Warband Bank, U = Uses. Colors apply to the separate display mode.",
        ["Farbe: Inventar"] = "Color: Inventory",
        ["Farbe: Character Bank"] = "Color: Character Bank",
        ["Farbe: Reagent Bank"] = "Color: Reagent Bank",
        ["Farbe: Warband Bank"] = "Color: Warband Bank",
        ["Farbe: Uses"] = "Color: Uses",
        ["Schriftgröße je Kategorie"] = "Font Size per Category",
        ["Cat 1 – Ressourcen-Balken"] = "Cat 1 – Resource Bars",
        ["Schriftgröße Cat 1"] = "Cat 1 Font Size",
        ["Wert direkt eingeben (6–18)"] = "Enter value directly (6–18)",
        ["Schriftgröße Cat 2"] = "Cat 2 Font Size",
        ["Cat 3 – Berufe-Icons"] = "Cat 3 – Profession Icons",
        ["Schriftgröße Cat 3"] = "Cat 3 Font Size",
        ["Cat 4 – Angeln"] = "Cat 4 – Fishing",
        ["Schriftgröße Cat 4"] = "Cat 4 Font Size",
        ["Bestandskomponenten untereinander anzeigen"] = "Show inventory components on separate lines",
        ["Aktiviert Zeilenumbrüche zwischen Inventar, Bank und weiteren Bestandsorten."] = "Adds line breaks between inventory, bank, and other storage locations.",
        ["Item-Qualitäten"] = "Item Qualities",
        ["Qualitätsstufen werden je Item-ID getrennt angezeigt. Die Bestandsorte und deren Farben folgen weiterhin dem oben gewählten Anzeige-Modus."] = "Quality levels are displayed separately for each item ID. Storage locations and their colors continue to follow the display mode selected above.",
        ["Qualitätsfarben"] = "Quality Colors",
        ["Qualität 1 (Bronze)"] = "Quality 1 (Bronze)",
        ["Qualität 2 (Silber)"] = "Quality 2 (Silver)",
        ["Qualität 3 (Gold)"] = "Quality 3 (Gold)",
        ["Gruppenzuordnung"] = "Group Assignment",
        ["Im Modus 'Gruppiert' werden Bestände derselben Gruppe addiert. Gruppe 1–5 kann pro Lagerort frei gewählt werden."] = "In 'Grouped' mode, counts assigned to the same group are added together. Groups 1–5 can be selected independently for each storage location.",
        ["Inventar → Gruppe"] = "Inventory → Group",
        ["Character Bank → Gruppe"] = "Character Bank → Group",
        ["Reagent Bank → Gruppe"] = "Reagent Bank → Group",
        ["Warband Bank → Gruppe"] = "Warband Bank → Group",
        ["Uses → Gruppe"] = "Uses → Group",
        ["Gruppenfarben"] = "Group Colors",
        ["Farbe: Gruppe 1"] = "Color: Group 1",
        ["Farbe: Gruppe 2"] = "Color: Group 2",
        ["Farbe: Gruppe 3"] = "Color: Group 3",
        ["Farbe: Gruppe 4"] = "Color: Group 4",
        ["Farbe: Gruppe 5"] = "Color: Group 5",
        ["Layering"] = "Layering",
        ["Layer gruppieren Items nach ihrem vorhandenen required-Wert. Gruppen mit fehlenden oder ungültigen Werten bleiben in der bisherigen Darstellung."] = "Layering groups items by their existing required value. Groups with missing or invalid values remain in the existing display.",
        ["Bereiche"] = "Ranges",
        ["Layering für Kategorien"] = "Category Layering",
        ["Benutzerdefinierte Bereiche"] = "Custom Ranges",
        ["Ressourcen-Balken"] = "Resource Bars",
        ["Optik der Fortschrittsbalken"] = "Progress Bar Appearance",
        ["Balken-Textur"] = "Bar Texture",
        ["Schriftart (Balken)"] = "Font (Bars)",
        ["Textfarbe (Name)"] = "Text Color (Name)",
        ["Textfarbe (Gesamtwert)"] = "Text Color (Total Value)",
        ["Standard Balkenfarbe"] = "Default Bar Color",
        ["Wird genutzt, wenn das Item keine eigene Farbe definiert hat."] = "Used when the item does not define its own color.",
        ["Material-Icons"] = "Material Icons",
        ["Schriftart (Icons)"] = "Font (Icons)",
        ["Berufs-Icons"] = "Profession Icons",
        ["Schriftart (Berufe)"] = "Font (Professions)",
        ["Angel-Matrix"] = "Fishing Matrix",
        ["Schriftart (Angeln)"] = "Font (Fishing)",
        ["Berufs-Skills"] = "Profession Skills",
        ["Schriftart (Skills)"] = "Font (Skills)",
        ["Layer "] = "Layer ",
        ["– Minimum"] = "– Minimum",
        ["Maximum"] = "Maximum",
        ["Layer hinzufügen"] = "Add Layer",
        ["Letzten Layer entfernen"] = "Remove Last Layer",
        ["Anzeigen"] = "Show",
        ["Auto-Hide (Instanz)"] = "Auto-Hide (Instance)",
        ["Dungeons"] = "Dungeons",
        ["In Instanzen ausblenden"] = "Hide in instances",
        ["Raids"] = "Raids",
        ["In Schlachtzügen ausblenden"] = "Hide in raids",
        ["Delves"] = "Delves",
        ["In Tiefen (Delves) ausblenden"] = "Hide in Delves",
        ["Wuchsrichtung"] = "Growth Direction",
        ["Nach oben"] = "Upwards",
        ["Nach unten"] = "Downwards",
        ["Sortierung"] = "Sorting",
        ["ID aufsteigend"] = "ID (Ascending)",
        ["ID absteigend"] = "ID (Descending)",
        ["Menge (Viel)"] = "Quantity (Most)",
        ["Menge (Wenig)"] = "Quantity (Least)",
        ["Alphabetisch"] = "Alphabetical",
        ["Eigene Prio"] = "Custom Priority",
        ["Position"] = "Position",
        ["X"] = "X",
        ["Y"] = "Y",
        ["Symbole pro Zeile"] = "Icons per Row",
        ["Wie viele Icons nebeneinander angezeigt werden, bevor eine neue Zeile beginnt."] = "How many icons are displayed side by side before a new row begins.",
        ["Einzel-Filter & Customizing"] = "Individual Filters & Customization",
        ["Items verwalten"] = "Manage Items",
        ["Prio"] = "Priority",
        ["Gesamt"] = "Total",
        ["Getrennt"] = "Separate",
        ["Gruppiert"] = "Grouped",
        ["Standard"] = "Standard",
        ["Benutzerdefiniert"] = "Custom",
        ["Gruppe 1"] = "Group 1",
        ["Gruppe 2"] = "Group 2",
        ["Gruppe 3"] = "Group 3",
        ["Gruppe 4"] = "Group 4",
        ["Gruppe 5"] = "Group 5"
    },
}

local function DetectLanguage()
    local locale = (GetLocale and GetLocale()) or "enUS"
    if locale == "deDE" then
        return "de"
    end
    return "en"
end

function Localization:GetLanguage()
    local selected = PH.db and PH.db.profile and PH.db.profile.language
    if selected == "de" or selected == "en" then
        return selected
    end
    return DetectLanguage()
end

function Localization:Get(key)
    local language = self:GetLanguage()
    local active = translations[language] or translations.en
    return active[key] or translations.en[key] or key
end

function Localization:GetSettings(text)
    local language = self:GetLanguage()
    local active = settingsTranslations[language] or settingsTranslations.en
    return (active and active[text]) or text
end

function Localization:SetLanguage(language)
    language = type(language) == "string" and language:lower() or nil
    if language ~= "de" and language ~= "en" then
        return false
    end
    if not PH.db or not PH.db.profile then
        return false
    end
    PH.db.profile.language = language
    return true
end

PH.Localization = Localization
PH.L = function(key)
    return Localization:Get(key)
end
PH.LSettings = function(text)
    return Localization:GetSettings(text)
end
