-- =============================================
-- PANEL TÉLÉPORTATION + ÉCRAN DE CHARGEMENT
-- Delta Executor
-- =============================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local selectedPlayer = nil

-- ==================== SCREEN GUI ====================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TpPanelDelta"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- ==================== ÉCRAN DE CHARGEMENT ====================
local LoadingFrame = Instance.new("Frame")
LoadingFrame.Size = UDim2.new(0, 400, 0, 250)
LoadingFrame.Position = UDim2.new(0.5, -200, 0.5, -125)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
LoadingFrame.BorderSizePixel = 0
LoadingFrame.Parent = ScreenGui

local LoadingTitle = Instance.new("TextLabel")
LoadingTitle.Size = UDim2.new(1, 0, 0, 60)
LoadingTitle.BackgroundTransparency = 1
LoadingTitle.Text = "Chargement du Panel"
LoadingTitle.TextColor3 = Color3.fromRGB(0, 255, 136)
LoadingTitle.TextScaled = true
LoadingTitle.Font = Enum.Font.GothamBold
LoadingTitle.Parent = LoadingFrame

local LoadingText = Instance.new("TextLabel")
LoadingText.Size = UDim2.new(1, 0, 0, 80)
LoadingText.Position = UDim2.new(0, 0, 0, 70)
LoadingText.BackgroundTransparency = 1
LoadingText.Text = "Merci d’avoir choisi mon script"
LoadingText.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadingText.TextScaled = true
LoadingText.Font = Enum.Font.Gotham
LoadingText.Parent = LoadingFrame

local LoadingBarBG = Instance.new("Frame")
LoadingBarBG.Size = UDim2.new(0.8, 0, 0, 20)
LoadingBarBG.Position = UDim2.new(0.1, 0, 0.75, 0)
LoadingBarBG.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
LoadingBarBG.Parent = LoadingFrame

local LoadingBar = Instance.new("Frame")
LoadingBar.Size = UDim2.new(0, 0, 1, 0)
LoadingBar.BackgroundColor3 = Color3.fromRGB(0, 255, 136)
LoadingBar.Parent = LoadingBarBG

-- Animation de chargement
spawn(function()
    TweenService:Create(LoadingBar, TweenInfo.new(1.8, Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 1, 0)}):Play()
    wait(2)
    
    -- Transition vers le panel principal
    TweenService:Create(LoadingFrame, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
    for _, obj in pairs(LoadingFrame:GetChildren()) do
        if obj:IsA("TextLabel") then
            TweenService:Create(obj, TweenInfo.new(0.6), {TextTransparency = 1}):Play()
        end
    end
    wait(0.7)
    LoadingFrame:Destroy()
    
    -- Affichage du panel principal
    MainFrame.Visible = true
end)

-- ==================== PANEL PRINCIPAL ====================
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 420, 0, 500)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -250)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(0, 255, 136)
Title.Text = "Panel Téléportation"
Title.TextColor3 = Color3.new(0,0,0)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

local Scrolling = Instance.new("ScrollingFrame")
Scrolling.Size = UDim2.new(1, -20, 0, 300)
Scrolling.Position = UDim2.new(0, 10, 0, 60)
Scrolling.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Scrolling.ScrollBarThickness = 8
Scrolling.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 5)
UIListLayout.Parent = Scrolling

-- Boutons
local BtnTpTo = Instance.new("TextButton")
BtnTpTo.Size = UDim2.new(0.48, 0, 0, 50)
BtnTpTo.Position = UDim2.new(0, 10, 0, 370)
BtnTpTo.BackgroundColor3 = Color3.fromRGB(0, 102, 255)
BtnTpTo.Text = "Se téléporter à lui"
BtnTpTo.TextColor3 = Color3.new(1,1,1)
BtnTpTo.TextScaled = true
BtnTpTo.Font = Enum.Font.GothamSemibold
BtnTpTo.Parent = MainFrame

local BtnBring = Instance.new("TextButton")
BtnBring.Size = UDim2.new(0.48, 0, 0, 50)
BtnBring.Position = UDim2.new(0.5, 0, 0, 370)
BtnBring.BackgroundColor3 = Color3.fromRGB(255, 136, 0)
BtnBring.Text = "Il se téléporte à moi"
BtnBring.TextColor3 = Color3.new(1,1,1)
BtnBring.TextScaled = true
BtnBring.Font = Enum.Font.GothamSemibold
BtnBring.Parent = MainFrame

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(1, -20, 0, 40)
CloseBtn.Position = UDim2.new(0, 10, 0, 430)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseBtn.Text = "Fermer"
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.TextScaled = true
CloseBtn.Parent = MainFrame

-- Mise à jour liste joueurs
local function UpdatePlayerList()
    for _, child in pairs(Scrolling:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local PlayerBtn = Instance.new("TextButton")
            PlayerBtn.Size = UDim2.new(1, -10, 0, 50)
            PlayerBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            PlayerBtn.Text = player.Name .. " (" .. player.UserId .. ")"
            PlayerBtn.TextColor3 = Color3.new(1,1,1)
            PlayerBtn.TextScaled = true
            PlayerBtn.Font = Enum.Font.Gotham
            PlayerBtn.Parent = Scrolling
            
            PlayerBtn.MouseButton1Click:Connect(function()
                for _, b in pairs(Scrolling:GetChildren()) do
                    if b:IsA("TextButton") then
                        b.BackgroundColor3 = Color3.fromRGB(50,50,50)
                    end
                end
                PlayerBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 136)
                selectedPlayer = player
            end)
        end
    end
    Scrolling.CanvasSize = UDim2.new(0,0,0, UIListLayout.AbsoluteContentSize.Y)
end

Players.PlayerAdded:Connect(UpdatePlayerList)
Players.PlayerRemoving:Connect(UpdatePlayerList)
UpdatePlayerList()

-- Actions boutons
BtnTpTo.MouseButton1Click:Connect(function()
    if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = selectedPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
        end
    end
end)

BtnBring.MouseButton1Click:Connect(function()
    if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local myHrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if myHrp then
            selectedPlayer.Character.HumanoidRootPart.CFrame = myHrp.CFrame + Vector3.new(0, 3, 0)
        end
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

print("Panel TP avec chargement chargé !")
