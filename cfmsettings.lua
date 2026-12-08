local ADDON_NAME, _ = ...
local PH = LibStub("AceAddon-3.0"):GetAddon(ADDON_NAME)

local function T(text)
    return (CFM.LSettings and CFM.LSettings(text)) or text
end

local function RefreshCampfireRadial()
    local visuals = CFM and CFM.GetModule and CFM:GetModule("CFMVisuals")
    if visuals and visuals.Refresh then
        visuals:Refresh()
    end
end

local function RefreshLayering()
    local visuals = CFM and CFM.GetModule and CFM:GetModule("CFMVisuals")
    if visuals and visuals.Refresh then
        visuals:Refresh()
    end
end

function CFM:SetupOptions()
    local options = {
        name = T("Camp Fire Manager"),
        type = "group",
        childGroups = "tree",
        args = {
            general = {
                type = "group",
                name = T("Allgemein"),
                order = 1,
                args = {
                    lockFrames = {
                        name = T("Alle Frames fixieren"),
                        type = "toggle",
                        order = 1,
                        get = function()
                            return CFM.db.profile.locked == true
                        end,
                        set = function(_, value)
                            local visuals = CFM:GetModule("CFMVisuals")
                            if value then
                                visuals:Lock()
                            else
                                visuals:Unlock()
                            end
                        end,
                    },
                    requiredSkillFilter = {
                        name = T("Required-Skillfilter"),
                        type = "group",
                        inline = true,
                        order = 2,
                        args = {
                            description = {
                                name = T("Wenn aktiviert, werden Campfire-Stationen mit required-Wert nur angezeigt, wenn dein aktueller Berufsskill den benötigten Wert erreicht. Einträge ohne gültigen required-Wert bleiben sichtbar."),
                                type = "description", order = 1, width = "full",
                            },
                            enabled = {
                                name = T("Required-Skillfilter aktivieren"),
                                desc = T("Filtert Stationen anhand des aktuellen Skills des zugehörigen Berufs."),
                                type = "toggle", order = 2,
                                get = function()
                                    return (CFM.db.profile.requiredSkillFilterSettings or {}).enabled == true
                                end,
                                set = function(_, value)
                                    CFM.db.profile.requiredSkillFilterSettings = CFM.db.profile.requiredSkillFilterSettings or {}
                                    CFM.db.profile.requiredSkillFilterSettings.enabled = value
                                    RefreshCampfireRadial()
                                end,
                            },
                        },
                    },
                    itemCount = {
                        name = T("Bestandszählung"),
                        type = "group",
                        order = 3,
                        args = {
                            description = {
                                name = T("Lege fest, welche Lagerorte bei der Bestandszählung der Campfire-Stationen berücksichtigt werden. Das Inventar wird immer mitgezählt."),
                                type = "description", order = 1, width = "full",
                            },
                            includeBank = {
                                name = T("Character Bank"), type = "toggle", order = 2,
                                get = function() return (CFM.db.profile.itemCountSettings or {}).includeBank ~= false end,
                                set = function(_, value) CFM.db.profile.itemCountSettings = CFM.db.profile.itemCountSettings or {}; CFM.db.profile.itemCountSettings.includeBank = value; RefreshCampfireRadial() end,
                            },
                            includeUses = {
                                name = T("Uses"), type = "toggle", order = 3,
                                get = function() return (CFM.db.profile.itemCountSettings or {}).includeUses ~= false end,
                                set = function(_, value) CFM.db.profile.itemCountSettings = CFM.db.profile.itemCountSettings or {}; CFM.db.profile.itemCountSettings.includeUses = value; RefreshCampfireRadial() end,
                            },
                            includeReagentBank = {
                                name = T("Reagent Bank"), type = "toggle", order = 4,
                                get = function() return (CFM.db.profile.itemCountSettings or {}).includeReagentBank ~= false end,
                                set = function(_, value) CFM.db.profile.itemCountSettings = CFM.db.profile.itemCountSettings or {}; CFM.db.profile.itemCountSettings.includeReagentBank = value; RefreshCampfireRadial() end,
                            },
                            includeAccountBank = {
                                name = T("Warband Bank"), type = "toggle", order = 5,
                                get = function() return (CFM.db.profile.itemCountSettings or {}).includeAccountBank ~= false end,
                                set = function(_, value) CFM.db.profile.itemCountSettings = CFM.db.profile.itemCountSettings or {}; CFM.db.profile.itemCountSettings.includeAccountBank = value; RefreshCampfireRadial() end,
                            },
                            displayHeader = { name = T("Darstellung der Bestände"), type = "header", order = 10 },
                            displayMode = {
                                name = T("Anzeige-Modus"), type = "select", order = 11,
                                desc = T("Gesamt zeigt eine Summe. Getrennt zeigt die Bestände je Lagerort mit farbigen Kürzeln."),
                                values = { TOTAL = T("Gesamt"), SPLIT = T("Getrennt") },
                                get = function() return (CFM.db.profile.itemCountSettings or {}).displayMode or "TOTAL" end,
                                set = function(_, value) CFM.db.profile.itemCountSettings = CFM.db.profile.itemCountSettings or {}; CFM.db.profile.itemCountSettings.displayMode = value; RefreshCampfireRadial() end,
                            },
                            colorInfo = { name = T("Kürzel: I = Inventar, B = Bank, R = Reagenzienbank, W = Kriegsmeutenbank, U = Uses. Farben gelten für die getrennte Anzeige."), type = "description", order = 12, width = "full" },
                            colorInventory = {
                                name = T("Farbe: Inventar"), type = "color", order = 13, hasAlpha = false,
                                get = function() local c = (CFM.db.profile.itemCountSettings or {}).colorInventory or {r=0.35,g=1,b=0.35}; return c.r,c.g,c.b end,
                                set = function(_, r,g,b) CFM.db.profile.itemCountSettings = CFM.db.profile.itemCountSettings or {}; CFM.db.profile.itemCountSettings.colorInventory = {r=r,g=g,b=b}; RefreshCampfireRadial() end,
                            },
                            colorBank = {
                                name = T("Farbe: Character Bank"), type = "color", order = 14, hasAlpha = false,
                                get = function() local c = (CFM.db.profile.itemCountSettings or {}).colorBank or {r=0.35,g=0.75,b=1}; return c.r,c.g,c.b end,
                                set = function(_, r,g,b) CFM.db.profile.itemCountSettings = CFM.db.profile.itemCountSettings or {}; CFM.db.profile.itemCountSettings.colorBank = {r=r,g=g,b=b}; RefreshCampfireRadial() end,
                            },
                            colorReagentBank = {
                                name = T("Farbe: Reagent Bank"), type = "color", order = 15, hasAlpha = false,
                                get = function() local c = (CFM.db.profile.itemCountSettings or {}).colorReagentBank or {r=0.75,g=0.55,b=1}; return c.r,c.g,c.b end,
                                set = function(_, r,g,b) CFM.db.profile.itemCountSettings = CFM.db.profile.itemCountSettings or {}; CFM.db.profile.itemCountSettings.colorReagentBank = {r=r,g=g,b=b}; RefreshCampfireRadial() end,
                            },
                            colorAccountBank = {
                                name = T("Farbe: Warband Bank"), type = "color", order = 16, hasAlpha = false,
                                get = function() local c = (CFM.db.profile.itemCountSettings or {}).colorAccountBank or {r=1,g=0.75,b=0.25}; return c.r,c.g,c.b end,
                                set = function(_, r,g,b) CFM.db.profile.itemCountSettings = CFM.db.profile.itemCountSettings or {}; CFM.db.profile.itemCountSettings.colorAccountBank = {r=r,g=g,b=b}; RefreshCampfireRadial() end,
                            },
                            colorUses = {
                                name = T("Farbe: Uses"), type = "color", order = 17, hasAlpha = false,
                                get = function() local c = (CFM.db.profile.itemCountSettings or {}).colorUses or {r=1,g=0.55,b=0.55}; return c.r,c.g,c.b end,
                                set = function(_, r,g,b) CFM.db.profile.itemCountSettings = CFM.db.profile.itemCountSettings or {}; CFM.db.profile.itemCountSettings.colorUses = {r=r,g=g,b=b}; RefreshCampfireRadial() end,
                            },
                        },
                    },
                },
            },

            campfireRadial = {
                type = "group",
                name = T("Campfire-Radial"),
                order = 2,
                args = {
                    layoutHeader = {
                        name = T("Anordnung und Größe"),
                        type = "header",
                        order = 1,
                    },
                    centerIconSize = {
                        name = T("Größe des zentralen Icons"),
                        type = "range",
                        order = 2,
                        min = 40, max = 140, step = 2,
                        get = function()
                            local settings = CFM.db.profile.radialSettings or {}
                            return tonumber(settings.centerIconSize) or 82
                        end,
                        set = function(_, value)
                            CFM.db.profile.radialSettings = CFM.db.profile.radialSettings or {}
                            CFM.db.profile.radialSettings.centerIconSize = value
                            RefreshCampfireRadial()
                        end,
                    },
                    stationIconSize = {
                        name = T("Größe der Stations-Icons"),
                        type = "range",
                        order = 3,
                        min = 24, max = 90, step = 2,
                        get = function()
                            local settings = CFM.db.profile.radialSettings or {}
                            return tonumber(settings.stationIconSize) or 46
                        end,
                        set = function(_, value)
                            CFM.db.profile.radialSettings = CFM.db.profile.radialSettings or {}
                            CFM.db.profile.radialSettings.stationIconSize = value
                            RefreshCampfireRadial()
                        end,
                    },
                    radius = {
                        name = T("Radius / Abstand zum Zentrum"),
                        type = "range",
                        order = 4,
                        min = 70, max = 230, step = 1,
                        get = function()
                            local settings = CFM.db.profile.radialSettings or {}
                            return tonumber(settings.radius) or 137
                        end,
                        set = function(_, value)
                            CFM.db.profile.radialSettings = CFM.db.profile.radialSettings or {}
                            CFM.db.profile.radialSettings.radius = value
                            RefreshCampfireRadial()
                        end,
                    },
                    rotation = {
                        name = T("Startrotation (Grad)"),
                        desc = T("Dreht die gesamte Anordnung. 90 Grad platziert das erste Symbol oben."),
                        type = "range",
                        order = 5,
                        min = 0, max = 359, step = 1,
                        get = function()
                            local settings = CFM.db.profile.radialSettings or {}
                            return tonumber(settings.rotation) or 90
                        end,
                        set = function(_, value)
                            CFM.db.profile.radialSettings = CFM.db.profile.radialSettings or {}
                            CFM.db.profile.radialSettings.rotation = value
                            RefreshCampfireRadial()
                        end,
                    },
                    showOwnedStations = {
                        name = T("Nur Stationen im Besitz anzeigen"),
                        desc = T("Zeigt nur Stations-Slots, für die du mindestens einen entsprechenden Gegenstand besitzt."),
                        type = "toggle",
                        order = 7,
                        get = function()
                            return (CFM.db.profile.radialSettings or {}).showAllStations ~= true
                        end,
                        set = function(_, value)
                            CFM.db.profile.radialSettings = CFM.db.profile.radialSettings or {}
                            CFM.db.profile.radialSettings.showAllStations = not value
                            RefreshCampfireRadial()
                        end,
                    },
                    showAllStations = {
                        name = T("Alle Stations-Slots anzeigen"),
                        desc = T("Zeigt alle Stationen unabhängig davon, ob du die Gegenstände bereits besitzt."),
                        type = "toggle",
                        order = 8,
                        get = function()
                            return (CFM.db.profile.radialSettings or {}).showAllStations == true
                        end,
                        set = function(_, value)
                            CFM.db.profile.radialSettings = CFM.db.profile.radialSettings or {}
                            CFM.db.profile.radialSettings.showAllStations = value
                            RefreshCampfireRadial()
                        end,
                    },
                    previewTier = {
                        name = T("Vorschau des Lagerfeuer-Tiers"),
                        desc = T("Legt fest, welches Lagerfeuer-Tier bei Anzeige aller Stations-Slots dargestellt wird."),
                        type = "select",
                        order = 9,
                        disabled = function()
                            return (CFM.db.profile.radialSettings or {}).showAllStations ~= true
                        end,
                        values = {
                            [1] = T("Basic Campfire"),
                            [2] = T("Journeyman Campfire"),
                            [3] = T("Expert Campfire"),
                        },
                        get = function()
                            return tonumber((CFM.db.profile.radialSettings or {}).previewTier) or 1
                        end,
                        set = function(_, value)
                            CFM.db.profile.radialSettings = CFM.db.profile.radialSettings or {}
                            CFM.db.profile.radialSettings.previewTier = value
                            RefreshCampfireRadial()
                        end,
                    },
                    clockwise = {
                        name = T("Im Uhrzeigersinn anordnen"),
                        type = "toggle",
                        order = 6,
                        get = function()
                            local settings = CFM.db.profile.radialSettings or {}
                            return settings.clockwise ~= false
                        end,
                        set = function(_, value)
                            CFM.db.profile.radialSettings = CFM.db.profile.radialSettings or {}
                            CFM.db.profile.radialSettings.clockwise = value
                            RefreshCampfireRadial()
                        end,
                    },
                    textHeader = {
                        name = T("Textdarstellung"),
                        type = "header",
                        order = 10,
                    },
                    showName = {
                        name = T("Itemnamen anzeigen"),
                        type = "toggle",
                        order = 11,
                        get = function()
                            local settings = CFM.db.profile.radialSettings or {}
                            return settings.showName ~= false
                        end,
                        set = function(_, value)
                            CFM.db.profile.radialSettings = CFM.db.profile.radialSettings or {}
                            CFM.db.profile.radialSettings.showName = value
                            RefreshCampfireRadial()
                        end,
                    },
                    showCount = {
                        name = T("Inventarbestand anzeigen"),
                        type = "toggle",
                        order = 12,
                        get = function()
                            local settings = CFM.db.profile.radialSettings or {}
                            return settings.showCount ~= false
                        end,
                        set = function(_, value)
                            CFM.db.profile.radialSettings = CFM.db.profile.radialSettings or {}
                            CFM.db.profile.radialSettings.showCount = value
                            RefreshCampfireRadial()
                        end,
                    },
                    textSize = {
                        name = T("Schriftgröße"),
                        type = "range",
                        order = 13,
                        min = 6, max = 18, step = 1,
                        get = function()
                            local settings = CFM.db.profile.radialSettings or {}
                            return tonumber(settings.textSize) or 10
                        end,
                        set = function(_, value)
                            CFM.db.profile.radialSettings = CFM.db.profile.radialSettings or {}
                            CFM.db.profile.radialSettings.textSize = value
                            RefreshCampfireRadial()
                        end,
                    },
                    textColor = {
                        name = T("Textfarbe"),
                        type = "color",
                        order = 14,
                        hasAlpha = false,
                        get = function()
                            local color = (CFM.db.profile.radialSettings or {}).textColor or { r = 1, g = 1, b = 1 }
                            return color.r or 1, color.g or 1, color.b or 1
                        end,
                        set = function(_, r, g, b)
                            CFM.db.profile.radialSettings = CFM.db.profile.radialSettings or {}
                            CFM.db.profile.radialSettings.textColor = { r = r, g = g, b = b }
                            RefreshCampfireRadial()
                        end,
                    },
                },
            },

            layering = {
                type = "group",
                name = T("Layering"),
                order = 3,
                args = {
                    info = {
                        type = "description",
                        name = T("Das Layering gruppiert alle Campfire-Stationen im Radial anhand ihres required-Wertes. Die Layer werden anhand des required-Wertes gruppiert. Die Auswahl erfolgt über die Layer-Tabs am Radial und wird pro Charakter gespeichert. Bei fehlenden oder ungültigen required-Werten bleibt die vollständige Stationsansicht erhalten."),
                        order = 1,
                        width = "full",
                    },
                    rangeMode = {
                        type = "select",
                        name = T("Bereiche"),
                        order = 2,
                        width = "full",
                        values = { STANDARD = T("Standard"), CUSTOM = T("Benutzerdefiniert") },
                        get = function()
                            return CFM.db.profile.layeringSettings.rangeMode or "STANDARD"
                        end,
                        set = function(_, value)
                            CFM.db.profile.layeringSettings.rangeMode = value
                            RefreshLayering()
                        end,
                    },
                    customHeader = {
                        type = "header",
                        name = T("Benutzerdefinierte Bereiche"),
                        order = 11,
                    },
                },
            },
        },
    }

    -- Benutzerdefinierte Layer-Bereiche dynamisch als editierbare Zeilen ergänzen.
    local layeringSettings = CFM.db.profile.layeringSettings
    layeringSettings.customRanges = layeringSettings.customRanges or {}
    local layeringArgs = options.args.layering.args

    for index in ipairs(layeringSettings.customRanges) do
        local rangeIndex = index
        local rowOrder = 10 + rangeIndex

        layeringArgs["rangeMin" .. rangeIndex] = {
            type = "input",
            name = T("Layer ") .. rangeIndex .. " – Minimum",
            order = rowOrder,
            disabled = function()
                return CFM.db.profile.layeringSettings.rangeMode ~= "CUSTOM"
            end,
            get = function()
                return tostring(CFM.db.profile.layeringSettings.customRanges[rangeIndex].min)
            end,
            set = function(_, value)
                local number = tonumber(value)
                local ranges = CFM.db.profile.layeringSettings.customRanges
                local range = ranges[rangeIndex]
                local valid = number and number >= 0 and number == math.floor(number) and number <= range.max
                local previous = ranges[rangeIndex - 1]
                local following = ranges[rangeIndex + 1]
                if previous and number and previous.max >= number then valid = false end
                if following and following.min <= range.max then valid = false end
                for otherIndex, other in ipairs(ranges) do
                    if otherIndex ~= rangeIndex and number and number <= other.max and range.max >= other.min then
                        valid = false
                    end
                end
                if valid then
                    range.min = number
                    RefreshLayering()
                end
            end,
        }

        layeringArgs["rangeMax" .. rangeIndex] = {
            type = "input",
            name = T("Maximum"),
            order = rowOrder + 0.1,
            disabled = function()
                return CFM.db.profile.layeringSettings.rangeMode ~= "CUSTOM"
            end,
            get = function()
                return tostring(CFM.db.profile.layeringSettings.customRanges[rangeIndex].max)
            end,
            set = function(_, value)
                local number = tonumber(value)
                local ranges = CFM.db.profile.layeringSettings.customRanges
                local range = ranges[rangeIndex]
                local valid = number and number >= range.min and number == math.floor(number)
                local previous = ranges[rangeIndex - 1]
                local following = ranges[rangeIndex + 1]
                if previous and previous.max >= range.min then valid = false end
                if following and number and following.min <= number then valid = false end
                for otherIndex, other in ipairs(ranges) do
                    if otherIndex ~= rangeIndex and range.min <= other.max and number and number >= other.min then
                        valid = false
                    end
                end
                if valid then
                    range.max = number
                    RefreshLayering()
                end
            end,
        }
    end

    layeringArgs.addRange = {
        type = "execute",
        name = T("Layer hinzufügen"),
        order = 1000,
        disabled = function()
            return CFM.db.profile.layeringSettings.rangeMode ~= "CUSTOM"
        end,
        func = function()
            local ranges = CFM.db.profile.layeringSettings.customRanges
            local last = ranges[#ranges]
            local minValue = (tonumber(last and last.max) or -1) + 1
            table.insert(ranges, { min = minValue, max = minValue + 49 })
            CFM:SetupOptions()
            RefreshLayering()
        end,
    }

    layeringArgs.removeRange = {
        type = "execute",
        name = T("Letzten Layer entfernen"),
        order = 1001,
        disabled = function()
            local ranges = CFM.db.profile.layeringSettings.customRanges
            return CFM.db.profile.layeringSettings.rangeMode ~= "CUSTOM" or #ranges <= 1
        end,
        func = function()
            table.remove(CFM.db.profile.layeringSettings.customRanges)
            CFM:SetupOptions()
            RefreshLayering()
        end,
    }

    LibStub("AceConfig-3.0"):RegisterOptionsTable(ADDON_NAME, options)

    local AceConfigDialog = LibStub("AceConfigDialog-3.0")
    if not self.optionsFrame then
        self.optionsFrame = AceConfigDialog:AddToBlizOptions(ADDON_NAME, "Camp Fire Manager")
    end

    LibStub("AceConfigRegistry-3.0"):NotifyChange(ADDON_NAME)
end
