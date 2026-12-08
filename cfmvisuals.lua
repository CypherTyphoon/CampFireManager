-- ============================================================
-- cfmvisuals.lua
-- Eigenständiger, datengetriebener Radial-Renderer für CFM.
-- Kein PH-Kategorien-Rendering.
-- ============================================================
local ADDON_NAME, addonTable = ...
local CFMVisuals = {}
CFMVisuals.__index = CFMVisuals

CFMVisuals.Tiers = {
    { key = "BasicCampfireTier1", name = "Basic Campfire", itemID = 279981, slots = 3 },
    { key = "JourneymanCampfireTier2", name = "Journeyman Campfire", itemID = 279961, slots = 5 },
    { key = "ExpertCampfireTier3", name = "Expert Campfire", itemID = 279974, slots = 10 },
}

CFMVisuals.Config = {
    width = 390, height = 390, centerSize = 82,
    slotSize = 72, iconSize = 46, radius = 137, previewSlots = 10,
}

local TIER_IDS = { [279981] = true, [279961] = true, [279974] = true }
local UNKNOWN_ICON = "Interface/Icons/INV_Misc_QuestionMark"

local function GetItemCountSettings()
    return CFM and CFM.db and CFM.db.profile and CFM.db.profile.itemCountSettings or {}
end

local function ItemCount(itemID)
    local settings = GetItemCountSettings()
    if C_Item and C_Item.GetItemCount then
        local ok, count = pcall(C_Item.GetItemCount, itemID,
            settings.includeBank ~= false,
            settings.includeUses ~= false,
            settings.includeReagentBank ~= false,
            settings.includeAccountBank ~= false)
        if ok and count then return count end
    end
    if GetItemCount then return GetItemCount(itemID) or 0 end
    return 0
end

local requestedItemData = {}

local function ItemInfo(itemID, fallbackName)
    local name, icon
    if GetItemInfo then
        local itemName, _, _, _, _, _, _, _, _, itemIcon = GetItemInfo(itemID)
        name, icon = itemName, itemIcon
    end
    if not name and C_Item and C_Item.GetItemNameByID then
        local ok, itemName = pcall(C_Item.GetItemNameByID, itemID)
        if ok then name = itemName end
    end
    if not icon and C_Item and C_Item.GetItemIconByID then
        local ok, itemIcon = pcall(C_Item.GetItemIconByID, itemID)
        if ok then icon = itemIcon end
    end
    -- Item data is loaded asynchronously by WoW. Refresh when the response arrives.
    if not name and C_Item and C_Item.RequestLoadItemDataByID and not requestedItemData[itemID] then
        requestedItemData[itemID] = true
        pcall(C_Item.RequestLoadItemDataByID, itemID)
    end
    return name or fallbackName or "Unbekanntes Item", icon or UNKNOWN_ICON
end

function CFMVisuals:GetProfile()
    return CFM and CFM.db and CFM.db.profile or {}
end

function CFMVisuals:GetRadialSettings()
    local profile = self:GetProfile()
    local settings = profile.radialSettings or {}
    return {
        centerIconSize = math.max(40, math.min(140, tonumber(settings.centerIconSize) or self.Config.centerSize)),
        stationIconSize = math.max(24, math.min(90, tonumber(settings.stationIconSize) or self.Config.iconSize)),
        radius = math.max(70, math.min(230, tonumber(settings.radius) or self.Config.radius)),
        rotation = (tonumber(settings.rotation) or 90) % 360,
        clockwise = settings.clockwise ~= false,
        showName = settings.showName ~= false,
        showCount = settings.showCount ~= false,
        textSize = math.max(6, math.min(18, tonumber(settings.textSize) or 10)),
        textColor = settings.textColor or { r = 1, g = 1, b = 1 },
        showAllStations = settings.showAllStations == true,
        previewTier = math.max(1, math.min(#self.Tiers, tonumber(settings.previewTier) or 1)),
    }
end

function CFMVisuals:BuildLabel(name, count, settings)
    local lines = {}
    if settings.showName and name and name ~= "" then lines[#lines + 1] = name end
    if settings.showCount then
        if type(count) == "string" then
            lines[#lines + 1] = count
        else
            lines[#lines + 1] = "×" .. tostring(count or 0)
        end
    end
    return table.concat(lines, "\n")
end

function CFMVisuals:ApplyLabelStyle(fontString, settings)
    local color = settings.textColor or {}
    fontString:SetTextColor(color.r or 1, color.g or 1, color.b or 1, 1)
    local font, _, flags = fontString:GetFont()
    if font then fontString:SetFont(font, settings.textSize, flags) end
end

-- Only these CFM data groups contain actual Campfire stations. We deliberately
-- do not inspect displayCategory or unrelated profession/material tables.
CFMVisuals.StationGroups = {
    { key = "Herbalism", profession = "Herbalism" },
    { key = "Skinning", profession = "Skinning" },
    { key = "MiningCampfireItems", profession = "Mining" },
    { key = "EnchantingCampfire", profession = "Enchanting" },
    { key = "TailoringCampfire", profession = "Tailoring" },
    { key = "BlacksmithingCampfire", profession = "Blacksmithing" },
    { key = "LeatherworkingCampfireItems", profession = "Leatherworking" },
    { key = "AlchemyCampfire", profession = "Alchemy" },
    { key = "EngineeringCampfireItems", profession = "Engineering" },
    { key = "FirstAidCampfireItems", profession = "First Aid" },
    { key = "FishingCampfireItems", profession = "Fishing" },
    { key = "Cooking", profession = "Cooking" },
}

local COOKING_STATION_IDS = { [279957] = true } -- Cookie's Feast; other Cooking IDs are fire tiers/oven.

local SKILL_LINE_TO_PROFESSION = {
    [171] = "Alchemy", [164] = "Blacksmithing", [185] = "Cooking",
    [333] = "Enchanting", [202] = "Engineering", [356] = "Fishing",
    [182] = "Herbalism", [165] = "Leatherworking", [186] = "Mining",
    [393] = "Skinning", [197] = "Tailoring", [129] = "First Aid",
}

function CFMVisuals:GetProfessionSkillLevels()
    local levels = {}
    if not GetProfessions or not GetProfessionInfo then return levels end
    for _, professionIndex in pairs({ GetProfessions() }) do
        if professionIndex then
            local _, _, skillLevel, _, _, _, skillLine = GetProfessionInfo(professionIndex)
            local profession = SKILL_LINE_TO_PROFESSION[skillLine]
            if profession and type(skillLevel) == "number" then
                levels[profession] = skillLevel
            end
        end
    end
    return levels
end

function CFMVisuals:FilterStationsByRequiredSkill(stations)
    local profile = self:GetProfile()
    local settings = profile.requiredSkillFilterSettings or {}
    if settings.enabled ~= true then return stations end

    local skillLevels = self:GetProfessionSkillLevels()
    local filtered = {}
    for _, station in ipairs(stations) do
        local required = tonumber(station.required)
        local profession = station.profession
        if not required or required < 0 or required ~= math.floor(required) then
            filtered[#filtered + 1] = station
        elseif type(skillLevels[profession]) ~= "number" or skillLevels[profession] >= required then
            if type(skillLevels[profession]) == "number" then
                filtered[#filtered + 1] = station
            end
        end
    end
    return filtered
end

function CFMVisuals:GetItemCountDisplay(itemID)
    local settings = GetItemCountSettings()
    local inventory = C_Item.GetItemCount(itemID, false, false, false, false) or 0
    local totals = {
        inventory = inventory,
        bank = math.max(0, (C_Item.GetItemCount(itemID, true, false, false, false) or inventory) - inventory),
        uses = math.max(0, (C_Item.GetItemCount(itemID, false, true, false, false) or inventory) - inventory),
        reagentBank = math.max(0, (C_Item.GetItemCount(itemID, false, false, true, false) or inventory) - inventory),
        accountBank = math.max(0, (C_Item.GetItemCount(itemID, false, false, false, true) or inventory) - inventory),
    }
    local total = inventory
    if settings.includeBank ~= false then total = total + totals.bank end
    if settings.includeUses ~= false then total = total + totals.uses end
    if settings.includeReagentBank ~= false then total = total + totals.reagentBank end
    if settings.includeAccountBank ~= false then total = total + totals.accountBank end

    if settings.displayMode ~= "SPLIT" then return total end
    local components = {
        { key = "inventory", label = "I", color = settings.colorInventory or {r=0.35,g=1,b=0.35}, enabled = true },
        { key = "bank", label = "B", color = settings.colorBank or {r=0.35,g=0.75,b=1}, enabled = settings.includeBank ~= false },
        { key = "reagentBank", label = "R", color = settings.colorReagentBank or {r=0.75,g=0.55,b=1}, enabled = settings.includeReagentBank ~= false },
        { key = "accountBank", label = "W", color = settings.colorAccountBank or {r=1,g=0.75,b=0.25}, enabled = settings.includeAccountBank ~= false },
        { key = "uses", label = "U", color = settings.colorUses or {r=1,g=0.55,b=0.55}, enabled = settings.includeUses ~= false },
    }
    local parts = {}
    for _, component in ipairs(components) do
        local value = component.enabled and totals[component.key] or 0
        if value > 0 then
            local c = component.color
            local hex = string.format("%02x%02x%02x", math.floor((c.r or 1)*255), math.floor((c.g or 1)*255), math.floor((c.b or 1)*255))
            parts[#parts + 1] = "|cff" .. hex .. component.label .. value .. "|r"
        end
    end
    return table.concat(parts, " ")
end

function CFMVisuals:BuildStationRegistry()
    local data = CampFireManagerData and CampFireManagerData.Forever
    local stations, seen = {}, {}
    if type(data) ~= "table" then
        self.Stations = stations
        return stations
    end

    local faction = UnitFactionGroup and UnitFactionGroup("player") or nil
    for _, groupInfo in ipairs(self.StationGroups) do
        local group = data[groupInfo.key]
        if type(group) == "table" then
            for entryKey, entry in pairs(group) do
                if type(entry) == "table" and type(entry.IDs) == "table" then
                    for _, itemID in ipairs(entry.IDs) do
                        local allowed = groupInfo.key ~= "Cooking" or COOKING_STATION_IDS[itemID]
                        if allowed and type(itemID) == "number" and not TIER_IDS[itemID] and not seen[itemID] then
                            local factionAllowed = true
                            if itemID == 279973 then factionAllowed = faction == "Alliance" end
                            if itemID == 279972 then factionAllowed = faction == "Horde" end
                            if factionAllowed then
                                seen[itemID] = true
                                stations[#stations + 1] = {
                                    id = itemID,
                                    key = entryKey,
                                    name = ItemInfo(itemID),
                                    profession = groupInfo.profession,
                                    required = entry.required,
                                }
                            end
                        end
                    end
                end
            end
        end
    end

    table.sort(stations, function(a, b)
        if a.profession == b.profession then
            local requiredA, requiredB = tonumber(a.required) or math.huge, tonumber(b.required) or math.huge
            if requiredA == requiredB then return a.id < b.id end
            return requiredA < requiredB
        end
        return a.profession < b.profession
    end)
    self.Stations = stations
    return stations
end

function CFMVisuals:IsStationEnabled(station)
    local profile = self:GetProfile()
    if profile.radialStationsConfigured ~= true then return true end
    return (profile.radialStations or {})[station.id] == true
end

function CFMVisuals:GetHighestOwnedTier()
    for i = #self.Tiers, 1, -1 do
        if ItemCount(self.Tiers[i].itemID) > 0 then return self.Tiers[i] end
    end
    return nil
end

function CFMVisuals:GetVisibleStations()
    local result = {}
    for _, station in ipairs(self.Stations or {}) do
        local count = ItemCount(station.id)
        local selected = self:IsStationEnabled(station)
        if selected and (count > 0 or self:GetProfile().radialStationsConfigured == true) then
            result[#result + 1] = {
                id = station.id, key = station.key, name = station.name,
                profession = station.profession, required = station.required, count = count,
            }
        end
    end
    return result
end

-- Layering follows the PH required-value system, adapted to the single CFM radial.
function CFMVisuals:GetLayerRanges()
    local config = self:GetProfile().layeringSettings or {}
    if config.rangeMode == "CUSTOM" then
        local custom = config.customRanges
        if type(custom) ~= "table" or #custom == 0 then return nil end
        local ranges, previousMax = {}, -1
        for _, range in ipairs(custom) do
            if type(range) ~= "table" then return nil end
            local minValue, maxValue = tonumber(range.min), tonumber(range.max)
            if not minValue or not maxValue
                or minValue < 0 or minValue ~= math.floor(minValue)
                or maxValue < minValue or maxValue ~= math.floor(maxValue)
                or minValue <= previousMax then
                return nil
            end
            ranges[#ranges + 1] = { min = minValue, max = maxValue }
            previousMax = maxValue
        end
        return ranges
    end

    return {
        { min = 0, max = 50 },
        { min = 51, max = 100 },
        { min = 101, max = 150 },
        { min = 151, max = 200 },
        { min = 201, max = 250 },
        { min = 251, max = 300 },
        { min = 301, max = math.huge },
    }
end

function CFMVisuals:GetLayerIndex(required, ranges)
    required = tonumber(required)
    if not required or required < 0 or required ~= math.floor(required) then return nil end
    for index, range in ipairs(ranges) do
        if required >= range.min and required <= range.max then
            return index
        end
    end
    return nil
end

function CFMVisuals:ApplyRadialLayering(stations)
    if type(stations) ~= "table" or #stations == 0 then return stations, nil end
    local config = self:GetProfile().layeringSettings or {}
    if config.enabled == false then return stations, nil end
    local ranges = self:GetLayerRanges()
    if not ranges then return stations, nil end

    local layerByStation, counts = {}, {}
    for index = 1, #ranges do counts[index] = 0 end

    -- Match PH fallback semantics: if any displayed station has no valid
    -- required value / range assignment, do not hide part of the radial.
    for _, station in ipairs(stations) do
        local layer = self:GetLayerIndex(station.required, ranges)
        if not layer then return stations, nil end
        layerByStation[station] = layer
        counts[layer] = counts[layer] + 1
    end

    local selected = tonumber(config.selectedLayer)
    if not selected or not counts[selected] or counts[selected] == 0 then
        selected = nil
        for index = 1, #ranges do
            if counts[index] > 0 then selected = index; break end
        end
    end

    local filtered = {}
    for _, station in ipairs(stations) do
        if layerByStation[station] == selected then
            filtered[#filtered + 1] = station
        end
    end
    return filtered, { ranges = ranges, counts = counts, selected = selected }
end

function CFMVisuals:CreateLayerTabs(layering)
    local frame = self.frame
    if not frame then return end
    if not layering then
        if frame.layerTabs then frame.layerTabs:Hide() end
        return
    end

    local tabWidth, tabHeight, tabGap = 30, 24, 2
    local totalWidth = (#layering.ranges * tabWidth) + ((#layering.ranges - 1) * tabGap)
    local bar = frame.layerTabs
    if not bar or #bar.buttons ~= #layering.ranges then
        if bar then bar:Hide() end
        bar = CreateFrame("Frame", nil, frame)
        bar.buttons = {}
        for index = 1, #layering.ranges do
            local button = CreateFrame("Button", nil, bar)
            button:SetSize(tabWidth, tabHeight)
            button:SetPoint("LEFT", bar, "LEFT", (index - 1) * (tabWidth + tabGap), 0)
            button.bg = button:CreateTexture(nil, "BACKGROUND")
            button.bg:SetAllPoints()
            button.label = button:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            button.label:SetPoint("CENTER")
            bar.buttons[index] = button
        end
        frame.layerTabs = bar
    end
    bar:SetSize(totalWidth, tabHeight)
    bar:ClearAllPoints()
    bar:SetPoint("BOTTOM", frame, "TOP", 0, -8)
    bar:Show()

    for index, range in ipairs(layering.ranges) do
        local count = layering.counts[index] or 0
        local button = bar.buttons[index]
        button:SetSize(tabWidth, tabHeight)
        button:ClearAllPoints()
        button:SetPoint("LEFT", bar, "LEFT", (index - 1) * (tabWidth + tabGap), 0)
        button.label:SetText(index)
        button:EnableMouse(count > 0)

        if index == layering.selected then
            button.bg:SetColorTexture(0.16, 0.38, 0.68, 1)
            button.label:SetTextColor(1, 1, 1, 1)
        elseif count > 0 then
            button.bg:SetColorTexture(0.20, 0.20, 0.20, 0.95)
            button.label:SetTextColor(0.85, 0.85, 0.85, 1)
        else
            button.bg:SetColorTexture(0.08, 0.08, 0.08, 0.55)
            button.label:SetTextColor(0.40, 0.40, 0.40, 0.8)
        end

        button:SetScript("OnEnter", function(selfButton)
            GameTooltip:SetOwner(selfButton, "ANCHOR_TOP")
            GameTooltip:AddLine("Layer " .. index, 1, 1, 1)
            local maxLabel = range.max == math.huge and "∞" or tostring(range.max)
            GameTooltip:AddLine("Required: " .. tostring(range.min) .. "–" .. maxLabel, 0.8, 0.8, 0.8)
            GameTooltip:AddLine("Stationen: " .. tostring(count), 0.7, 0.7, 0.7)
            GameTooltip:Show()
        end)
        button:SetScript("OnLeave", function() GameTooltip:Hide() end)

        if count > 0 then
            button:SetScript("OnClick", function()
                local profile = self:GetProfile()
                profile.layeringSettings = profile.layeringSettings or {}
                profile.layeringSettings.selectedLayer = index
                self:Refresh()
            end)
        else
            button:SetScript("OnClick", nil)
        end
    end

    frame.layerTabs = bar
end

function CFMVisuals:CreateMainFrame()
    if self.frame then return self.frame end
    local f = CreateFrame("Frame", "CampFireManagerRadialFrame", UIParent)
    f:SetSize(self.Config.width, self.Config.height)
    f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", function(frame)
        if not self:GetProfile().locked then frame:StartMoving() end
    end)
    f:SetScript("OnDragStop", function(frame) frame:StopMovingOrSizing() end)

    -- Center item: icon with its item name directly underneath.
    local center = CreateFrame("Button", nil, f)
    center:SetSize(self.Config.centerSize, self.Config.centerSize + 34)
    center:SetPoint("CENTER", f, "CENTER", 0, 0)
    center.icon = center:CreateTexture(nil, "ARTWORK")
    center.icon:SetSize(self.Config.centerSize, self.Config.centerSize)
    center.icon:SetPoint("TOP", center, "TOP", 0, 0)
    center.label = center:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    center.label:SetPoint("TOP", center.icon, "BOTTOM", 0, -3)
    center.label:SetWidth(124)
    center.label:SetJustifyH("CENTER")
    center:SetScript("OnEnter", function(button)
        if self.activeTier then
            GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
            GameTooltip:SetItemByID(self.activeTier.itemID)
            GameTooltip:Show()
        end
    end)
    center:SetScript("OnLeave", function() GameTooltip:Hide() end)
    f.center = center

    f.slots = {}
    self.frame = f
    return f
end

function CFMVisuals:ClearSlots()
    if not self.frame then return end
    for _, slot in ipairs(self.frame.slots) do slot:Hide() end
    wipe(self.frame.slots)
end

function CFMVisuals:CreateSlot(station, index, total)
    if not station then return end
    local frame = self.frame
    local slot = CreateFrame("Button", nil, frame)
    local settings = self.ActiveRadialSettings or self:GetRadialSettings()
    local iconSize = settings.stationIconSize
    slot:SetSize(math.max(self.Config.slotSize, iconSize + 18), iconSize + 38)
    slot:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    local direction = settings.clockwise and -1 or 1
    local angle = math.rad(settings.rotation + direction * ((index - 1) * (360 / math.max(total, 1))))
    slot:SetPoint("CENTER", frame, "CENTER", math.cos(angle) * settings.radius, math.sin(angle) * settings.radius)

    slot.icon = slot:CreateTexture(nil, "ARTWORK")
    slot.icon:SetSize(iconSize, iconSize)
    slot.icon:SetPoint("TOP", slot, "TOP", 0, 0)
    local fallbackName = (station.key or "Lagerfeuerstation"):gsub("(%l)(%u)", "%1 %2"):gsub("Tier%d+", "")
    local name, icon = ItemInfo(station.id, fallbackName)
    slot.icon:SetTexture(icon)
    station.count = ItemCount(station.id)
    if station.count <= 0 and not settings.showAllStations then
        slot.icon:SetDesaturated(true)
        slot.icon:SetVertexColor(0.48, 0.48, 0.48, 0.78)
    end

    slot.label = slot:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    slot.label:SetPoint("TOP", slot.icon, "BOTTOM", 0, -2)
    slot.label:SetWidth(math.max(self.Config.slotSize, iconSize + 18) + 18)
    slot.label:SetJustifyH("CENTER")
    slot.label:SetWordWrap(true)
    slot.label:SetText(self:BuildLabel(name, self:GetItemCountDisplay(station.id), settings))
    self:ApplyLabelStyle(slot.label, settings)

    slot:SetScript("OnEnter", function(button)
        GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
        GameTooltip:SetItemByID(station.id)
        GameTooltip:Show()
    end)
    slot:SetScript("OnLeave", function() GameTooltip:Hide() end)
    slot:SetScript("OnClick", function(_, button)
        if button == "RightButton" then self:OpenConfig() end
    end)
    slot.station = station
    slot:Show()
    frame.slots[#frame.slots + 1] = slot
end

function CFMVisuals:Refresh()
    local settings = self:GetRadialSettings()
    self.ActiveRadialSettings = settings
    self.Config.centerSize = settings.centerIconSize
    self.Config.iconSize = settings.stationIconSize
    self.Config.radius = settings.radius
    local frame = self:CreateMainFrame()
    local frameExtent = math.max(390, settings.radius * 2 + settings.stationIconSize + 54)
    frame:SetSize(frameExtent, frameExtent)
    frame.center:SetSize(settings.centerIconSize, settings.centerIconSize + 34)
    frame.center.icon:SetSize(settings.centerIconSize, settings.centerIconSize)
    frame.center.label:SetWidth(math.max(124, settings.centerIconSize + 42))
    self:BuildStationRegistry()
    self:ClearSlots()

    local tier = self:GetHighestOwnedTier()
    if settings.showAllStations then
        local previewIndex = math.max(1, math.min(#self.Tiers, settings.previewTier))
        tier = self.Tiers[previewIndex]
    end
    self.activeTier = tier
    local slotCount = tier and tier.slots or self.Config.previewSlots
    local centerName, centerIcon
    if tier then
        centerName, centerIcon = ItemInfo(tier.itemID, tier.name)
    end
    frame.center.icon:SetTexture(centerIcon or "Interface/Icons/Spell_Fire_Fire")
    local centerCount = tier and ItemCount(tier.itemID) or 0
    local centerText = tier and self:BuildLabel(centerName, self:GetItemCountDisplay(tier.itemID), settings) or (settings.showName and "Kein Lagerfeuer" or "")
    if settings.showAllStations then
        centerText = (settings.showName and centerName or "") .. (settings.showCount and "\nVorschau" or "")
    end
    frame.center.label:SetText(centerText)
    self:ApplyLabelStyle(frame.center.label, settings)

    local stations
    if settings.showAllStations then
        -- Preview ignores inventory ownership and manual station visibility so
        -- users can arrange the full station set before collecting any items.
        stations = {}
        for _, station in ipairs(self.Stations or {}) do
            stations[#stations + 1] = {
                id = station.id, key = station.key, name = station.name,
                profession = station.profession, required = station.required,
                count = ItemCount(station.id),
            }
        end
    else
        stations = self:GetVisibleStations()
        stations = self:FilterStationsByRequiredSkill(stations)
    end
    local layeredStations, layering = self:ApplyRadialLayering(stations)
    self:CreateLayerTabs(layering)
    stations = layeredStations
    local visibleCount = math.min(#stations, slotCount)
    for index = 1, visibleCount do
        self:CreateSlot(stations[index], index, slotCount)
    end

    if self.forceVisible == true then
        frame:Show()
    elseif self.forceVisible == false then
        frame:Hide()
    elseif self:GetProfile().showRadial ~= false then
        frame:Show()
    else
        frame:Hide()
    end
end

function CFMVisuals:CreateConfigFrame()
    if self.configFrame then return self.configFrame end
    local f = CreateFrame("Frame", "CampFireManagerConfigFrame", UIParent, "BackdropTemplate")
    f:SetSize(440, 520)
    f:SetPoint("CENTER", UIParent, "CENTER", 260, 0)
    f:SetFrameStrata("DIALOG")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:SetBackdrop({ bgFile = "Interface/Tooltips/UI-Tooltip-Background", edgeFile = "Interface/Tooltips/UI-Tooltip-Border", tile = true, tileSize = 16, edgeSize = 14, insets = { left = 4, right = 4, top = 4, bottom = 4 } })
    f:SetBackdropColor(0.035, 0.025, 0.018, 0.97)
    f:SetBackdropBorderColor(0.72, 0.48, 0.20, 1)

    local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOP", f, "TOP", 0, -15)
    title:SetText("CampFireManager – Konfiguration")
    local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", f, "TOPRIGHT", -3, -3)
    close:SetScript("OnClick", function() self.configOpen = false; f:Hide() end)

    local hint = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hint:SetPoint("TOPLEFT", f, "TOPLEFT", 18, -48)
    hint:SetWidth(400)
    hint:SetJustifyH("LEFT")
    hint:SetText("Wähle die Stationen, die im Ring erscheinen sollen. Ohne eigene Auswahl werden vorhandene Stationen automatisch berücksichtigt.")

    local scroll = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", f, "TOPLEFT", 18, -112)
    scroll:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -38, 58)
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(370, 1)
    scroll:SetScrollChild(content)
    f.rows, f.content = {}, content

    local auto = CreateFrame("CheckButton", nil, f, "UICheckButtonTemplate")
    auto:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 14, 12)
    auto.text:SetText("Radialansicht nach dem Einloggen anzeigen")
    auto:SetScript("OnClick", function(button)
        self:GetProfile().showRadial = button:GetChecked() and true or false
        self.forceVisible = nil -- return control to the automatic preference
        self:Refresh()
    end)
    f.auto = auto
    self.configFrame = f
    f:Hide() -- The configuration is opened only by an explicit user command.
    return f
end

function CFMVisuals:RefreshConfig()
    local f = self:CreateConfigFrame()
    for _, row in ipairs(f.rows) do row:Hide() end
    wipe(f.rows)
    self:BuildStationRegistry()

    local profile = self:GetProfile()
    profile.radialStations = profile.radialStations or {}
    local hasSelection = profile.radialStationsConfigured == true
    local y = 0
    for _, station in ipairs(self.Stations) do
        local row = CreateFrame("CheckButton", nil, f.content, "UICheckButtonTemplate")
        row:SetPoint("TOPLEFT", f.content, "TOPLEFT", 0, -y)
        row:SetSize(360, 28)
        local name = ItemInfo(station.id)
        row.text:SetText(name .. "  |cffc9a77a(" .. station.profession .. ", Required " .. tostring(station.required or "?") .. ")|r  |cffffffff×" .. ItemCount(station.id) .. "|r")
        row:SetChecked(hasSelection and profile.radialStations[station.id] == true or (not hasSelection and ItemCount(station.id) > 0))
        row:SetScript("OnClick", function(button)
            if not hasSelection then
                profile.radialStations = {}
                for _, current in ipairs(self.Stations) do
                    if ItemCount(current.id) > 0 then profile.radialStations[current.id] = true end
                end
                profile.radialStationsConfigured = true
                hasSelection = true
            end
            profile.radialStations[station.id] = button:GetChecked() and true or nil
            self:Refresh()
        end)
        row:Show()
        f.rows[#f.rows + 1] = row
        y = y + 29
    end
    f.content:SetHeight(math.max(y, 1))
    f.auto:SetChecked(profile.showRadial ~= false)
    f:Show()
end

function CFMVisuals:OpenConfig()
    self.configOpen = true
    self:RefreshConfig()
end

function CFMVisuals:Show()
    self.forceVisible = true
    self:Refresh()
    if self.frame then
        self.frame:SetParent(UIParent)
        self.frame:Raise()
        self.frame:Show()
    end
end

function CFMVisuals:Hide()
    self.forceVisible = false
    if self.frame then self.frame:Hide() end
end

function CFMVisuals:Toggle()
    if self.frame and self.frame:IsShown() then self:Hide() else self:Show() end
end

function CFMVisuals:Unlock()
    local profile = self:GetProfile()
    profile.locked = false
    if self.frame then self.frame:SetMovable(true) end
end

function CFMVisuals:Lock()
    local profile = self:GetProfile()
    profile.locked = true
    if self.frame then self.frame:SetMovable(false) end
end

function CFMVisuals:Init()
    self:BuildStationRegistry()
    self:CreateMainFrame()
    self.frame:SetMovable(not self:GetProfile().locked)
    if not self.eventFrame then
        local eventFrame = CreateFrame("Frame")
        eventFrame:RegisterEvent("BAG_UPDATE_DELAYED")
        eventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
        eventFrame:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
        eventFrame:RegisterEvent("GET_ITEM_INFO_RECEIVED")
        eventFrame:SetScript("OnEvent", function(_, event, itemID, success)
            if event == "GET_ITEM_INFO_RECEIVED" and itemID then
                requestedItemData[itemID] = nil
            end
            CFMVisuals:Refresh()
        end)
        self.eventFrame = eventFrame
    end
    -- Initial visibility is explicit and independent of item-cache timing.
    if self:GetProfile().showRadial ~= false then
        self.forceVisible = true
        self:Refresh()
    else
        self:Refresh()
        self.frame:Hide()
    end
end

CampFireManager:RegisterModule("CFMVisuals", CFMVisuals)
