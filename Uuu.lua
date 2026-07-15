-- COSMOSCRIPT MOBILE ULTRA-STABLE HUB
-- 100% Совместимость с мобильными инжекторами (No Drawing Library, No Heavy Hooks)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- [ СИСТЕМА ИСКЛЮЧЕНИЯ V6 ENTRENCHED ]
local success, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId) end)
if success and type(info) == "table" and info.Name then
    if info.Name:match("Entrenched") and info.Name:match("V6") then
        return -- Полностью блокирует работу на V6 Entrenched, на остальных режимах работает
    end
end

-- [ НАСТРОЙКИ ]
local Config = {
    Aimbot = { Enabled = false, FOV = 120, ShowFOV = false, TargetPart = "Head" },
    Visuals = { ChamsEnabled = false, NamesEnabled = false },
    Player = { Noclip = false },
    Language = "RU" -- RU / EN
}

-- [ ЛОКАЛИЗАЦИЯ UI ]
local Translations = {
    RU = {
        Title = "COSMOSCRIPT MOBILE",
        AimTab = "АИМ", VisTab = "ВИЗУАЛЫ", SettingsTab = "НАСТРОЙКИ",
        SilentAim = "Включить Сайлент Аим", ShowFOV = "Показать FOV круг", FOVSize = "Размер FOV: ",
        TargetHead = "Цель: Голова", TargetTorso = "Цель: Тело",
        Chams = "Подсветка игроков", Names = "Показывать ники игроков",
        Noclip = "Режим Noclip (Стены)", LangBtn = "Язык: RU"
    },
    EN = {
        Title = "COSMOSCRIPT MOBILE",
        AimTab = "AIM", VisTab = "VISUALS", SettingsTab = "SETTINGS",
        SilentAim = "Enable Silent Aim", ShowFOV = "Show FOV Circle", FOVSize = "FOV Size: ",
        TargetHead = "Target: Head", TargetTorso = "Target: Torso",
        Chams = "Enable Chams", Names = "Show Player Names",
        Noclip = "Enable Noclip", LangBtn = "Language: EN"
    }
}

-- [ СОЗДАНИЕ СТАБИЛЬНОГО UI ]
local CosmosUI = Instance.new("ScreenGui")
CosmosUI.Name = "CosmoScriptMobile_v2"
CosmosUI.Parent = CoreGui
CosmosUI.ResetOnSpawn = false

-- Стабильный FOV круг (через UI Frame вместо Drawing API)
local FOVFrame = Instance.new("Frame")
FOVFrame.Name = "FOVCircle"
FOVFrame.AnchorPoint = Vector2.new(0.5, 0.5)
FOVFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
FOVFrame.BackgroundTransparency = 1
FOVFrame.Size = UDim2.new(0, Config.Aimbot.FOV * 2, 0, Config.Aimbot.FOV * 2)
FOVFrame.Visible = false
FOVFrame.Parent = CosmosUI

local FOVStroke = Instance.new("UIStroke")
FOVStroke.Color = Color3.fromRGB(255, 80, 80)
FOVStroke.Thickness = 1.5
FOVStroke.Parent = FOVFrame

local FOVCorner = Instance.new("UICorner")
FOVCorner.CornerRadius = UDim.new(1, 0)
FOVCorner.Parent = FOVFrame

-- Плавающая круглая кнопка меню
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "MobileToggle"
ToggleButton.Size = UDim2.new(0, 55, 0, 55)
ToggleButton.Position = UDim2.new(0.1, 0, 0.1, 0)
ToggleButton.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
ToggleButton.Text = "COSMO"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 11
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Parent = CosmosUI

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleButton

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(100, 100, 255)
ToggleStroke.Thickness = 2
ToggleStroke.Parent = ToggleButton

-- Главное меню
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 420, 0, 280)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -140)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true -- Перемещение пальцем по экрану
MainFrame.Parent = CosmosUI

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(40, 40, 50)
MainStroke.Thickness = 1
MainStroke.Parent = MainFrame

-- Заголовок меню
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 10)
HeaderCorner.Parent = Header

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -90, 1, 0)
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "COSMOSCRIPT MOBILE"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 16
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

-- Кнопка закрытия внутри меню
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -40, 0.5, -17.5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 20, 20)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

-- Левый контейнер для вкладок
local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(0, 110, 1, -40)
TabContainer.Position = UDim2.new(0, 0, 0, 40)
TabContainer.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
TabContainer.Parent = MainFrame

local TabListLayout = Instance.new("UIListLayout")
TabListLayout.Padding = UDim.new(0, 5)
TabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabListLayout.Parent = TabContainer

-- Правый контейнер для контента
local ContentContainer = Instance.new("Frame")
ContentContainer.Size = UDim2.new(1, -120, 1, -50)
ContentContainer.Position = UDim2.new(0, 115, 0, 45)
ContentContainer.BackgroundTransparency = 1
ContentContainer.Parent = MainFrame

-- [ ЛОГИКА ПЕРЕКЛЮЧЕНИЯ ВКЛАДОК И СТРАНИЦ ]
local Pages = {}
local function CreatePage(name)
    local Page = Instance.new("ScrollingFrame")
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.CanvasSize = UDim2.new(0, 0, 1.5, 0)
    Page.ScrollBarThickness = 2
    Page.Visible = false
    Page.Parent = ContentContainer
    
    local ListLayout = Instance.new("UIListLayout")
    ListLayout.Padding = UDim.new(0, 8)
    ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    ListLayout.Parent = Page
    
    Pages[name] = Page
    return Page
end

local AimPage = CreatePage("Aim")
local VisPage = CreatePage("Visuals")
local SettPage = CreatePage("Settings")
AimPage.Visible = true

-- [ СОЗДАНИЕ КНОПОК И ПОЛЗУНКОВ ]
local function CreateToggleButton(parent, textKey, configTable, configKey, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0.95, 0, 0, 35)
    Btn.BackgroundColor3 = configTable[configKey] and Color3.fromRGB(50, 150, 50) or Color3.fromRGB(35, 35, 40)
    Btn.Text = Translations[Config.Language][textKey] or textKey
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.Gotham
    Btn.TextSize = 12
    Btn.Parent = parent
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Btn
    
    Btn.MouseButton1Click:Connect(function()
        configTable[configKey] = not configTable[configKey]
        Btn.BackgroundColor3 = configTable[configKey] and Color3.fromRGB(50, 150, 50) or Color3.fromRGB(35, 35, 40)
        if callback then callback(configTable[configKey]) end
    end)
    return Btn
end

local function CreateSlider(parent, textKey, min, max, configTable, configKey, callback)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Size = UDim2.new(0.95, 0, 0, 45)
    SliderFrame.BackgroundTransparency = 1
    SliderFrame.Parent = parent

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, 0, 0, 15)
    Label.BackgroundTransparency = 1
    Label.Text = (Translations[Config.Language][textKey] or textKey) .. tostring(configTable[configKey])
    Label.TextColor3 = Color3.fromRGB(200, 200, 200)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = SliderFrame

    local Bar = Instance.new("TextButton")
    Bar.Size = UDim2.new(1, 0, 0, 12)
    Bar.Position = UDim2.new(0, 0, 0, 20)
    Bar.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    Bar.Text = ""
    Bar.Parent = SliderFrame

    local BarCorner = Instance.new("UICorner")
    BarCorner.CornerRadius = UDim.new(0, 4)
    BarCorner.Parent = Bar

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((configTable[configKey] - min) / (max - min), 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(100, 100, 255)
    Fill.Parent = Bar

    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(0, 4)
    FillCorner.Parent = Fill

    local function UpdateSlider(input)
        local inputPosition = input.Position.X
        local barPosition = Bar.AbsolutePosition.X
        local barSize = Bar.AbsoluteSize.X
        local percentage = math.clamp((inputPosition - barPosition) / barSize, 0, 1)
        local value = math.round(min + (percentage * (max - min)))
        
        configTable[configKey] = value
        Fill.Size = UDim2.new(percentage, 0, 1, 0)
        Label.Text = (Translations[Config.Language][textKey] or textKey) .. tostring(value)
        if callback then callback(value) end
    end

    local dragging = false
    Bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            UpdateSlider(input)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            UpdateSlider(input)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- [ ПЕРЕТАСКИВАНИЕ КНОПКИ ДЛЯ МОБИЛЬНЫХ ]
local dragToggleActive = false
local dragStartPos, startGUIPos
ToggleButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragToggleActive = true
        dragStartPos = input.Position
        startGUIPos = ToggleButton.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragToggleActive and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStartPos
        ToggleButton.Position = UDim2.new(startGUIPos.X.Scale, startGUIPos.X.Offset + delta.X, startGUIPos.Y.Scale, startGUIPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragToggleActive = false
    end
end)

ToggleButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)
CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

-- [ НАПОЛНЕНИЕ ВКЛАДОК ]
-- Вкладка АИМ
CreateToggleButton(AimPage, "SilentAim", Config.Aimbot, "Enabled")
CreateToggleButton(AimPage, "ShowFOV", Config.Aimbot, "ShowFOV", function(val) FOVFrame.Visible = val end)
CreateSlider(AimPage, "FOVSize", 30, 300, Config.Aimbot, "FOV", function(val)
    FOVFrame.Size = UDim2.new(0, val * 2, 0, val * 2)
end)

local PartBtn = Instance.new("TextButton")
PartBtn.Size = UDim2.new(0.95, 0, 0, 35)
PartBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
PartBtn.Text = Translations[Config.Language].TargetHead
PartBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
PartBtn.Font = Enum.Font.Gotham
PartBtn.TextSize = 12
PartBtn.Parent = AimPage
PartBtn.MouseButton1Click:Connect(function()
    if Config.Aimbot.TargetPart == "Head" then
        Config.Aimbot.TargetPart = "HumanoidRootPart"
        PartBtn.Text = Translations[Config.Language].TargetTorso
    else
        Config.Aimbot.TargetPart = "Head"
        PartBtn.Text = Translations[Config.Language].TargetHead
    end
end)

-- Вкладка ВИЗУАЛЫ
CreateToggleButton(VisPage, "Chams", Config.Visuals, "ChamsEnabled")
CreateToggleButton(VisPage, "Names", Config.Visuals, "NamesEnabled")

-- Вкладка НАСТРОЙКИ
CreateToggleButton(SettPage, "Noclip", Config.Player, "Noclip")

local LangBtn = Instance.new("TextButton")
LangBtn.Size = UDim2.new(0.95, 0, 0, 35)
LangBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
LangBtn.Text = Translations[Config.Language].LangBtn
LangBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LangBtn.Font = Enum.Font.Gotham
LangBtn.TextSize = 12
LangBtn.Parent = SettPage
LangBtn.MouseButton1Click:Connect(function()
    if Config.Language == "RU" then
        Config.Language = "EN"
    else
        Config.Language = "RU"
    end
    LangBtn.Text = Translations[Config.Language].LangBtn
    PartBtn.Text = Config.Aimbot.TargetPart == "Head" and Translations[Config.Language].TargetHead or Translations[Config.Language].TargetTorso
    -- Тут можно обновить текст остальных динамических элементов при локализации
end)

-- Создание кнопок вкладок слева
local function QuickTab(name, pageRef, layoutOrder)
    local Tab = Instance.new("TextButton")
    Tab.Size = UDim2.new(0.9, 0, 0, 40)
    Tab.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    Tab.Text = name
    Tab.TextColor3 = Color3.fromRGB(200, 200, 200)
    Tab.Font = Enum.Font.GothamBold
    Tab.TextSize = 12
    Tab.LayoutOrder = layoutOrder
    Tab.Parent = TabContainer

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Tab

    Tab.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do p.Visible = false end
        pageRef.Visible = true
    end)
end

QuickTab("AIM", AimPage, 1)
QuickTab("VISUALS", VisPage, 2)
QuickTab("PLAYER", SettPage, 3)

-- [ РАБОЧИЙ АЛГОРИТМ САЙЛЕНТ АИМА (БЕЗОПАСНЫЙ И СТАБИЛЬНЫЙ) ]
local function GetClosestPlayerToCenter()
    local target = nil
    local maxDist = Config.Aimbot.FOV

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild(Config.Aimbot.TargetPart) then
            local root = player.Character[Config.Aimbot.TargetPart]
            local pos, onScreen = Camera:WorldToViewportPoint(root.Position)
            if onScreen then
                local dist = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                if dist < maxDist then
                    target = player
                    maxDist = dist
                end
            end
        end
    end
    return target
end

-- Прямой стабильный векторный выстрел/наводка
local oldIndex
oldIndex = hookmetamethod(game, "__index", function(self, key)
    if not checkcaller() and Config.Aimbot.Enabled and key == "Hit" and self == LocalPlayer:GetMouse() then
        local target = GetClosestPlayerToCenter()
        if target and target.Character and target.Character:FindFirstChild(Config.Aimbot.TargetPart) then
            return target.Character[Config.Aimbot.TargetPart].CFrame
        end
    end
    return oldIndex(self, key)
end)

-- [ ESP РЕНДЕРИНГ БЕЗ ВЫЛЕТОВ ]
local function ApplyESP(player)
    player.CharacterAdded:Connect(function(char)
        task.wait(0.5)
        -- Chams
        local highlight = Instance.new("Highlight")
        highlight.Name = "CosmoHighlight"
        highlight.FillColor = Color3.fromRGB(255, 0, 0)
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.FillTransparency = 0.5
        highlight.OutlineTransparency = 0
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.Enabled = Config.Visuals.ChamsEnabled
        highlight.Parent = char

        -- Billboard Name
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "CosmoBillboard"
        billboard.AlwaysOnTop = true
        billboard.Size = UDim2.new(0, 100, 0, 30)
        billboard.StudsOffset = Vector3.new(0, 3, 0)
        billboard.Enabled = Config.Visuals.NamesEnabled
        billboard.Parent = char

        local nameLabel = Instance.new("TextLabel")
        nameLabel.Size = UDim2.new(1, 0, 1, 0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.Text = player.Name
        nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        nameLabel.TextStrokeTransparency = 0.5
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.TextSize = 12
        nameLabel.Parent = billboard
    end)
end

for _, p in pairs(Players:GetPlayers()) do
    if p ~= LocalPlayer then
        ApplyESP(p)
    end
end
Players.PlayerAdded:Connect(ApplyESP)

-- [ ПОСТОЯННЫЙ СТАТУС ЦИКЛ (NOCLIP, FOV FRAME, ESP TOGGLE) ]
RunService.RenderStepped:Connect(function()
    -- Позиционирование FOV по центру экрана мобильного устройства
    if Config.Aimbot.ShowFOV then
        FOVFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
        FOVFrame.Visible = true
    else
        FOVFrame.Visible = false
    end

    -- Обновление видимости ESP элементов в реальном времени
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then
            local hl = p.Character:FindFirstChild("CosmoHighlight")
            local bb = p.Character:FindFirstChild("CosmoBillboard")
            if hl then hl.Enabled = Config.Visuals.ChamsEnabled end
            if bb then bb.Enabled = Config.Visuals.NamesEnabled end
        end
    end
end)

RunService.Stepped:Connect(function()
    if Config.Player.Noclip and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)
