-- =========================================================
-- INK GAME SCRIPT - CATEGORIZED DARK HUB (DELTA MOBILE)
-- =========================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

local SavedStartPosition = nil
local NoclipEnabled = false
local GodmodeEnabled = false
local InfJumpEnabled = false
local WalkSpeedValue = 16

-- Удаление старой версии GUI
local existingGui = LocalPlayer.PlayerGui:FindFirstChild("InkGameDarkHub") or (game:GetService("CoreGui"):FindFirstChild("InkGameDarkHub"))
if existingGui then
    existingGui:Destroy()
end

-- ---------------------------------------------------------
-- 1. СЕРЬЕЗНЫЙ ТЕМНЫЙ ИНТЕРФЕЙС
-- ---------------------------------------------------------
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "InkGameDarkHub"
ScreenGui.ResetOnSpawn = false

if syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
    ScreenGui.Parent = game:GetService("CoreGui")
else
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 260, 0, 380)
MainFrame.Position = UDim2.new(0.05, 0, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(11, 11, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(40, 40, 50)
MainStroke.Thickness = 1
MainStroke.Parent = MainFrame

-- Шапка
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 38)
TopBar.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame

local TopBarCorner = Instance.new("UICorner")
TopBarCorner.CornerRadius = UDim.new(0, 8)
TopBarCorner.Parent = TopBar

local AccentLine = Instance.new("Frame")
AccentLine.Size = UDim2.new(1, 0, 0, 2)
AccentLine.Position = UDim2.new(0, 0, 1, -2)
AccentLine.BackgroundColor3 = Color3.fromRGB(220, 30, 70)
AccentLine.BorderSizePixel = 0
AccentLine.Parent = TopBar

local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(1, -40, 1, 0)
TitleText.Position = UDim2.new(0, 10, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "INK GAME // DARK HUB"
TitleText.TextColor3 = Color3.fromRGB(235, 235, 240)
TitleText.TextSize = 12
TitleText.Font = Enum.Font.GothamBold
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TopBar

local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 26, 0, 26)
MinimizeBtn.Position = UDim2.new(1, -31, 0.5, -13)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
MinimizeBtn.TextSize = 16
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.Parent = TopBar

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 6)
MinCorner.Parent = MinimizeBtn

local ContentContainer = Instance.new("ScrollingFrame")
ContentContainer.Name = "ContentContainer"
ContentContainer.Size = UDim2.new(1, -10, 1, -48)
ContentContainer.Position = UDim2.new(0, 5, 0, 42)
ContentContainer.BackgroundTransparency = 1
ContentContainer.BorderSizePixel = 0
ContentContainer.CanvasSize = UDim2.new(0, 0, 0, 520)
ContentContainer.ScrollBarThickness = 3
ContentContainer.Parent = MainFrame

local UIList = Instance.new("UIListLayout")
UIList.Parent = ContentContainer
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Padding = UDim.new(0, 6)

-- Вспомогательные функции UI
local function CreateHeader(titleText, order)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, 0, 0, 20)
    Label.BackgroundTransparency = 1
    Label.Text = "--- " .. titleText:upper() .. " ---"
    Label.TextColor3 = Color3.fromRGB(150, 150, 160)
    Label.Font = Enum.Font.GothamBold
    Label.TextSize = 10
    Label.LayoutOrder = order
    Label.Parent = ContentContainer
end

local function CreateButton(text, order, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 32)
    Btn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(210, 210, 220)
    Btn.Font = Enum.Font.GothamSemibold
    Btn.TextSize = 11
    Btn.LayoutOrder = order
    Btn.Parent = ContentContainer

    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 6)
    BtnCorner.Parent = Btn

    local BtnStroke = Instance.new("UIStroke")
    BtnStroke.Color = Color3.fromRGB(45, 45, 55)
    BtnStroke.Thickness = 1
    BtnStroke.Parent = Btn

    Btn.MouseButton1Click:Connect(function()
        callback(Btn)
    end)
    return Btn
end

-- ---------------------------------------------------------
-- 2. СИСТЕМНЫЕ ОБРАБОТЧИКИ (Noclip, Jump, Anti-Cheat)
-- ---------------------------------------------------------
local function GetHRP()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

RunService.Stepped:Connect(function()
    if NoclipEnabled and LocalPlayer.Character then
        for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

UserInputService.JumpRequest:Connect(function()
    if InfJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

-- ---------------------------------------------------------
-- 3. НАПОЛНЕНИЕ КАТЕГОРИЙ И ИГР
-- ---------------------------------------------------------

-- [ КАТЕГОРИЯ 1: ОБЩЕЕ И ЗАЩИТА ]
CreateHeader("Общее & Защита", 1)

CreateButton("🛡️ Godmode + Anti-Kick", 2, function(btn)
    GodmodeEnabled = not GodmodeEnabled
    btn.BackgroundColor3 = GodmodeEnabled and Color3.fromRGB(35, 60, 40) or Color3.fromRGB(22, 22, 28)
    
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        local hum = char.Humanoid
        if GodmodeEnabled then
            hum.MaxHealth = 1e6
            hum.Health = 1e6
            
            if getrawmetatable then
                local rm = getrawmetatable(game)
                setreadonly(rm, false)
                local oldNamecall = rm.__namecall
                rm.__namecall = newcclosure(function(self, ...)
                    local method = getnamecallmethod()
                    if method == "Kick" or method == "Destroy" and self == LocalPlayer then
                        return nil
                    end
                    return oldNamecall(self, ...)
                end)
            end
        else
            hum.MaxHealth = 100
            hum.Health = 100
        end
    end
end)

CreateButton("👻 Noclip (Сквозь стены)", 3, function(btn)
    NoclipEnabled = not NoclipEnabled
    btn.BackgroundColor3 = NoclipEnabled and Color3.fromRGB(50, 40, 70) or Color3.fromRGB(22, 22, 28)
end)

CreateButton("⚡ Скорость Бега (Toggle x2)", 4, function(btn)
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        if char.Humanoid.WalkSpeed == 16 then
            char.Humanoid.WalkSpeed = 32
            btn.BackgroundColor3 = Color3.fromRGB(40, 60, 80)
        else
            char.Humanoid.WalkSpeed = 16
            btn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
        end
    end
end)

CreateButton("🦘 Бесконечный Прыжок", 5, function(btn)
    InfJumpEnabled = not InfJumpEnabled
    btn.BackgroundColor3 = InfJumpEnabled and Color3.fromRGB(40, 60, 80) or Color3.fromRGB(22, 22, 28)
end)

-- [ КАТЕГОРИЯ 2: ИГРА 1 - КРАСНЫЙ / ЗЕЛЕНЫЙ (КУКЛА) ]
CreateHeader("Игра 1: Кукла", 6)

CreateButton("🎯 ТП к Кукле (Из ringta.lua)", 7, function()
    local hrp = GetHRP()
    if not hrp then return end
    
    SavedStartPosition = hrp.CFrame

    local target = workspace:FindFirstChild("Finish") 
        or workspace:FindFirstChild("FinishLine")
        or (workspace:FindFirstChild("Doll") and workspace.Doll:FindFirstChild("Head"))
        or (workspace:FindFirstChild("RedLightGreenLight") and workspace.RedLightGreenLight:FindFirstChild("Finish"))

    if target then
        hrp.CFrame = target.CFrame * CFrame.new(0, 3, -5)
    else
        hrp.CFrame = CFrame.new(-12.5, 4, -415.5)
    end
end)

CreateButton("↩️ ТП Назад в Старт", 8, function()
    local hrp = GetHRP()
    if not hrp then return end

    if SavedStartPosition then
        hrp.CFrame = SavedStartPosition
    else
        local startTarget = workspace:FindFirstChild("Start") 
            or workspace:FindFirstChild("StartLine")
            or (workspace:FindFirstChild("RedLightGreenLight") and workspace.RedLightGreenLight:FindFirstChild("Start"))

        if startTarget then
            hrp.CFrame = startTarget.CFrame * CFrame.new(0, 3, 0)
        else
            hrp.CFrame = CFrame.new(-12.5, 4, 150.5)
        end
    end
end)

-- [ КАТЕГОРИЯ 3: ИГРА 2 - ПЕЧЕНЬКИ (DALGONA) ]
CreateHeader("Игра 2: Печенька", 9)

CreateButton("🍪 Авто-Вырезание Печеньки", 10, function()
    local remotes = game:GetService("ReplicatedStorage"):GetDescendants()
    for _, obj in ipairs(remotes) do
        if obj:IsA("RemoteEvent") and (obj.Name:lower():find("honeycomb") or obj.Name:lower():find("dalgona") or obj.Name:lower():find("cut")) then
            obj:FireServer(true)
        end
    end
    
    local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
    if playerGui then
        local dalgonaGui = playerGui:FindFirstChild("Honeycomb", true) or playerGui:FindFirstChild("Dalgona", true)
        if dalgonaGui then
            dalgonaGui.Enabled = false
        end
    end
end)

-- [ КАТЕГОРИЯ 4: ИГРА 3 - СТЕКЛЯННЫЙ МОСТ ]
CreateHeader("Игра 3: Стеклянный Мост", 11)

CreateButton("🔍 Подсветить Настоящее Стекло", 12, function()
    local glassBridge = workspace:FindFirstChild("GlassBridge") or workspace:FindFirstChild("SteppingStones")
    if glassBridge then
        for _, part in ipairs(glassBridge:GetDescendants()) do
            if part:IsA("BasePart") then
                if part.Name:lower():find("real") or part:GetAttribute("Steppable") == true then
                    part.Color = Color3.fromRGB(0, 255, 100)
                    part.Material = Enum.Material.Neon
                elseif part.Name:lower():find("fake") then
                    part.Color = Color3.fromRGB(255, 0, 50)
                    part.Transparency = 0.8
                end
            end
        end
    end
end)

-- Сворачивание UI
MinimizeBtn.MouseButton1Click:Connect(function()
    local isOpen = ContentContainer.Visible
    ContentContainer.Visible = not isOpen
    if not isOpen then
        MainFrame:TweenSize(UDim2.new(0, 260, 0, 380), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
        MinimizeBtn.Text = "-"
    else
        MainFrame:TweenSize(UDim2.new(0, 260, 0, 38), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
        MinimizeBtn.Text = "+"
    end
end)
