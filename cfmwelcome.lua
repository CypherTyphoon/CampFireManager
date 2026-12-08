local ADDON_NAME = ...
local PH = LibStub("AceAddon-3.0"):GetAddon(ADDON_NAME)

local Welcome = { labels = {}, commandLabels = {} }

local function L(key)
    return CFM.L and CFM.L(key) or key
end

local function CreateLabel(parent, key, size, color, x, y, width, height)
    local label = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    label:SetPoint("TOPLEFT", x, y)
    label:SetWidth(width or 620)
    label:SetHeight(height or 22)
    label:SetJustifyH("LEFT")
    label:SetJustifyV("TOP")
    if size then
        label:SetFont(label:GetFont(), size)
    end
    if color then
        label:SetTextColor(color[1], color[2], color[3])
    end
    label:SetText(L(key))
    Welcome.labels[key] = label
    return label
end

function Welcome:UpdateText()
    for key, label in pairs(self.labels) do
        if label and label.SetText then
            label:SetText(L(key))
        end
    end
    for index, label in ipairs(self.commandLabels) do
        local key = self.commandKeys and self.commandKeys[index]
        if key and label and label.SetText then
            label:SetText(L(key))
        end
    end
    if self.dontShowText then self.dontShowText:SetText(L("DONT_SHOW")) end
    if self.settingsButton then self.settingsButton:SetText(L("OPEN_SETTINGS")) end
    if self.closeButton then self.closeButton:SetText(L("CLOSE")) end
end

function Welcome:CreateFrame()
    if self.frame then return end

    local frame = CreateFrame("Frame", "CampFireManagerWelcomeFrame", UIParent, "BackdropTemplate")
    frame:SetSize(700, 590)
    frame:SetPoint("CENTER")
    frame:SetFrameStrata("DIALOG")
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
    frame:SetBackdrop({
        bgFile = "Interface/DialogFrame/UI-DialogBox-Background",
        edgeFile = "Interface/DialogFrame/UI-DialogBox-Border",
        tile = true, tileSize = 32, edgeSize = 32,
        insets = { left = 8, right = 8, top = 8, bottom = 8 },
    })

    self.labels = {}
    self.commandLabels = {}

    local title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOP", 0, -24)
    title:SetText(L("WELCOME_TITLE"))
    self.labels.WELCOME_TITLE = title

    local subtitle = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    subtitle:SetPoint("TOP", title, "BOTTOM", 0, -8)
    subtitle:SetText(L("WELCOME_SUBTITLE"))
    self.labels.WELCOME_SUBTITLE = subtitle

    local divider = frame:CreateTexture(nil, "ARTWORK")
    divider:SetColorTexture(0.65, 0.55, 0.3, 0.75)
    divider:SetSize(620, 1)
    divider:SetPoint("TOP", subtitle, "BOTTOM", 0, -15)

    local x, y, width = 38, -112, 620
    local gold = {1, 0.82, 0}
    CreateLabel(frame, "OVERVIEW_TITLE", 15, gold, x, y, width)
    y = y - 27
    CreateLabel(frame, "OVERVIEW_TEXT", 12, nil, x, y, width, 48)
    y = y - 67

    CreateLabel(frame, "COMMANDS_TITLE", 15, gold, x, y, width)
    y = y - 27
    local commandKeys = {"CMD_MAIN", "CMD_MENU", "CMD_CAMPFIRE", "CMD_LOCK", "CMD_UNLOCK", "CMD_WELCOME"}
    self.commandKeys = commandKeys
    for _, key in ipairs(commandKeys) do
        local label = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        label:SetPoint("TOPLEFT", x + 8, y)
        label:SetWidth(width - 8)
        label:SetHeight(20)
        label:SetJustifyH("LEFT")
        label:SetText(L(key))
        self.commandLabels[#self.commandLabels + 1] = label
        y = y - 22
    end

    y = y - 8
    CreateLabel(frame, "DEVTOOLS_TITLE", 15, gold, x, y, width)
    y = y - 25
    CreateLabel(frame, "DEV_LANGUAGE", 12, nil, x + 8, y, width - 8, 20)
    y = y - 30
    CreateLabel(frame, "SETTINGS_TITLE", 15, gold, x, y, width)
    y = y - 27
    CreateLabel(frame, "SETTINGS_TEXT", 12, nil, x, y, width, 48)

    local dontShow = CreateFrame("CheckButton", "CampFireManagerWelcomeDontShow", frame, "UICheckButtonTemplate")
    dontShow:SetPoint("BOTTOMLEFT", 38, 65)
    dontShow:SetSize(26, 26)
    self.dontShowText = _G["CampFireManagerWelcomeDontShowText"]
    if self.dontShowText then
        self.dontShowText:SetText(L("DONT_SHOW"))
        self.dontShowText:SetFontObject("GameFontHighlight")
    end
    dontShow:SetScript("OnShow", function(button)
        button:SetChecked(not CFM.db.profile.showWelcome)
    end)
    dontShow:SetScript("OnClick", function(button)
        CFM.db.profile.showWelcome = not button:GetChecked()
    end)

    local settingsButton = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
    settingsButton:SetSize(180, 28)
    settingsButton:SetPoint("BOTTOMRIGHT", -225, 28)
    settingsButton:SetText(L("OPEN_SETTINGS"))
    settingsButton:SetScript("OnClick", function()
        frame:Hide()
        PH:OpenMenu()
    end)
    self.settingsButton = settingsButton

    local closeButton = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
    closeButton:SetSize(120, 28)
    closeButton:SetPoint("LEFT", settingsButton, "RIGHT", 10, 0)
    closeButton:SetText(L("CLOSE"))
    closeButton:SetScript("OnClick", function() frame:Hide() end)
    self.closeButton = closeButton

    frame:SetScript("OnKeyDown", function(self, key)
        if key == "ESCAPE" then self:Hide() end
    end)
    frame:EnableKeyboard(true)
    frame:Hide()
    self.frame = frame
end

function Welcome:Show()
    self:CreateFrame()
    self:UpdateText()
    self.frame:Show()
end

function Welcome:RefreshLanguage()
    if self.frame then self:UpdateText() end
end

function Welcome:Init()
    self:CreateFrame()
    local eventFrame = CreateFrame("Frame")
    eventFrame:RegisterEvent("PLAYER_LOGIN")
    eventFrame:SetScript("OnEvent", function()
        if CFM.db.profile.showWelcome ~= false then Welcome:Show() end
        eventFrame:UnregisterEvent("PLAYER_LOGIN")
    end)
end

CampFireManager:RegisterModule("Welcome", Welcome)
