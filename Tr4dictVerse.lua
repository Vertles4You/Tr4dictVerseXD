local player = game.Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LOGO_URL = "https://files.catbox.moe/nqangg.png" 

if game.CoreGui:FindFirstChild("Tr4dictVerse_UI") then
    game.CoreGui:FindFirstChild("Tr4dictVerse_UI"):Destroy()
end

local Theme = {
    Background = Color3.fromRGB(20, 15, 10), 
    Sidebar = Color3.fromRGB(15, 10, 5),     
    Accent = Color3.fromRGB(255, 120, 0),
    Text = Color3.fromRGB(255, 255, 255),
    TextDim = Color3.fromRGB(150, 150, 150)
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Tr4dictVerse_UI"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 520, 0, 350)
MainFrame.Position = UDim2.new(0.5, -260, 0.5, -175) 
MainFrame.BackgroundColor3 = Theme.Background
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
MainFrame.Visible = false

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Theme.Accent
UIStroke.Thickness = 1
UIStroke.Parent = MainFrame

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 6)
UICorner.Parent = MainFrame

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 35)
Header.BackgroundColor3 = Theme.Sidebar
Header.Parent = MainFrame
local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 6)
HeaderCorner.Parent = Header

local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, 15)
HeaderFix.Position = UDim2.new(0, 0, 1, -15)
HeaderFix.BackgroundColor3 = Theme.Sidebar
HeaderFix.BorderSizePixel = 0
HeaderFix.Parent = Header

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Size = UDim2.new(0, 150, 1, 0)
HeaderTitle.Position = UDim2.new(0, 10, 0, 0)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Text = "Tr4dictVerse"
HeaderTitle.TextColor3 = Theme.Accent
HeaderTitle.Font = Enum.Font.GothamBold
HeaderTitle.TextSize = 16
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 35)
CloseBtn.Position = UDim2.new(1, -30, 0, 0)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "x"
CloseBtn.TextColor3 = Theme.Text
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.Parent = Header

local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 140, 1, -35)
Sidebar.Position = UDim2.new(0, 0, 0, 35)
Sidebar.BackgroundColor3 = Theme.Background
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local SearchFrame = Instance.new("Frame")
SearchFrame.Size = UDim2.new(0.9, 0, 0, 25)
SearchFrame.Position = UDim2.new(0.05, 0, 0, 10)
SearchFrame.BackgroundColor3 = Theme.Sidebar
SearchFrame.Parent = Sidebar
local SearchCorner = Instance.new("UICorner")
SearchCorner.CornerRadius = UDim.new(0, 4)
SearchCorner.Parent = SearchFrame

local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(1, 0, 1, 0)
SearchBox.BackgroundTransparency = 1
SearchBox.PlaceholderText = "Search feature..."
SearchBox.Text = ""
SearchBox.TextColor3 = Theme.Text
SearchBox.PlaceholderColor3 = Theme.TextDim
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 12
SearchBox.TextXAlignment = Enum.TextXAlignment.Left
SearchBox.Parent = SearchFrame

local SearchPadding = Instance.new("UIPadding")
SearchPadding.PaddingLeft = UDim.new(0, 5)
SearchPadding.Parent = SearchBox

local function createSidebarBtn(text, yPos, icon)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 30)
    btn.Position = UDim2.new(0.05, 0, 0, yPos)
    btn.BackgroundColor3 = Theme.Background
    btn.Text = "  " .. icon .. "  " .. text
    btn.TextColor3 = Theme.Text
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = Sidebar
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 4)
    btnCorner.Parent = btn
    return btn
end

local BtnMain = createSidebarBtn("Main", 50, "🏠")
local BtnAuto = createSidebarBtn("Automation", 85, "▶")

local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, -140, 1, -35)
ContentFrame.Position = UDim2.new(0, 140, 0, 35)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

local ContentHeader = Instance.new("TextLabel")
ContentHeader.Size = UDim2.new(1, -20, 0, 30)
ContentHeader.Position = UDim2.new(0, 20, 0, 10)
ContentHeader.BackgroundTransparency = 1
ContentHeader.Text = "Main"
ContentHeader.TextColor3 = Theme.Text
ContentHeader.Font = Enum.Font.GothamBold
ContentHeader.TextSize = 14
ContentHeader.TextXAlignment = Enum.TextXAlignment.Left
ContentHeader.Parent = ContentFrame

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, -20, 1, -50)
ScrollFrame.Position = UDim2.new(0, 10, 0, 45)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 4
ScrollFrame.ScrollBarImageColor3 = Theme.Accent
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollFrame.Parent = ContentFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 5)
UIListLayout.Parent = ScrollFrame

local function createDropdown(text, layoutOrder)
    local MainDropFrame = Instance.new("Frame")
    MainDropFrame.Size = UDim2.new(0.95, 0, 0, 35)
    MainDropFrame.BackgroundColor3 = Theme.Sidebar
    MainDropFrame.LayoutOrder = layoutOrder
    MainDropFrame.Parent = ScrollFrame
    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 4)
    MainCorner.Parent = MainDropFrame

    local HeaderBtn = Instance.new("TextButton")
    HeaderBtn.Size = UDim2.new(1, 0, 0, 35)
    HeaderBtn.BackgroundTransparency = 1
    HeaderBtn.Text = "  " .. text
    HeaderBtn.TextColor3 = Theme.Text
    HeaderBtn.Font = Enum.Font.GothamBold
    HeaderBtn.TextSize = 13
    HeaderBtn.TextXAlignment = Enum.TextXAlignment.Left
    HeaderBtn.Parent = MainDropFrame

    local Arrow = Instance.new("TextLabel")
    Arrow.Size = UDim2.new(0, 20, 1, 0)
    Arrow.Position = UDim2.new(1, -25, 0, 0)
    Arrow.BackgroundTransparency = 1
    Arrow.Text = "▼"
    Arrow.TextColor3 = Theme.TextDim
    Arrow.Font = Enum.Font.Gotham
    Arrow.TextSize = 10
    Arrow.Parent = MainDropFrame

    local ContentBox = Instance.new("Frame")
    ContentBox.Size = UDim2.new(1, 0, 0, 0)
    ContentBox.Position = UDim2.new(0, 0, 0, 35)
    ContentBox.BackgroundColor3 = Theme.Background
    ContentBox.ClipsDescendants = true
    ContentBox.Visible = false
    ContentBox.Parent = MainDropFrame
    local ContentCorner = Instance.new("UICorner")
    ContentCorner.CornerRadius = UDim.new(0, 4)
    ContentCorner.Parent = ContentBox

    local ContentLayout = Instance.new("UIListLayout")
    ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
    ContentLayout.Padding = UDim.new(0, 2)
    ContentLayout.Parent = ContentBox
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, 5)
    Padding.Parent = ContentBox

    local isOpen = false
    HeaderBtn.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        if isOpen then
            ContentBox.Visible = true
            Arrow.Text = "▲"
            local targetSize = UDim2.new(1, 0, 0, ContentLayout.AbsoluteContentSize.Y + 10)
            TweenService:Create(ContentBox, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {Size = targetSize}):Play()
            TweenService:Create(MainDropFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {Size = UDim2.new(0.95, 0, 0, 35 + targetSize.Y.Offset)}):Play()
        else
            Arrow.Text = "▼"
            local targetSize = UDim2.new(1, 0, 0, 0)
            TweenService:Create(ContentBox, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {Size = targetSize}):Play()
            TweenService:Create(MainDropFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {Size = UDim2.new(0.95, 0, 0, 35)}):Play()
            task.wait(0.3)
            ContentBox.Visible = false
        end
    end)

    local function addToggle(name)
        local ToggleFrame = Instance.new("Frame")
        ToggleFrame.Size = UDim2.new(1, -10, 0, 30)
        ToggleFrame.BackgroundTransparency = 1
        ToggleFrame.Parent = ContentBox
        
        local Txt = Instance.new("TextLabel")
        Txt.Size = UDim2.new(1, -40, 1, 0)
        Txt.Position = UDim2.new(0, 10, 0, 0)
        Txt.BackgroundTransparency = 1
        Txt.Text = name
        Txt.TextColor3 = Theme.TextDim
        Txt.Font = Enum.Font.Gotham
        Txt.TextSize = 12
        Txt.TextXAlignment = Enum.TextXAlignment.Left
        Txt.Parent = ToggleFrame

        local Btn = Instance.new("TextButton")
        Btn.Size = UDim2.new(0, 30, 0, 15)
        Btn.Position = UDim2.new(1, -40, 0.5, -7.5)
        Btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        Btn.Text = ""
        Btn.Parent = ToggleFrame
        local BtnCorner = Instance.new("UICorner")
        BtnCorner.CornerRadius = UDim.new(0, 10)
        BtnCorner.Parent = Btn

        local state = false
        Btn.MouseButton1Click:Connect(function()
            state = not state
            if state then
                TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Accent}):Play()
            else
                TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 50)}):Play()
            end
        end)
        
        return Btn, function() return state end
    end

    local function addSettingToggle(name, defaultDelay)
        local ToggleFrame = Instance.new("Frame")
        ToggleFrame.Size = UDim2.new(1, -10, 0, 30)
        ToggleFrame.BackgroundTransparency = 1
        ToggleFrame.Parent = ContentBox
        
        local Txt = Instance.new("TextLabel")
        Txt.Size = UDim2.new(1, -100, 1, 0)
        Txt.Position = UDim2.new(0, 10, 0, 0)
        Txt.BackgroundTransparency = 1
        Txt.Text = name
        Txt.TextColor3 = Theme.TextDim
        Txt.Font = Enum.Font.Gotham
        Txt.TextSize = 12
        Txt.TextXAlignment = Enum.TextXAlignment.Left
        Txt.Parent = ToggleFrame

        local DelayBox = Instance.new("TextBox")
        DelayBox.Size = UDim2.new(0, 35, 0, 18)
        DelayBox.Position = UDim2.new(1, -75, 0.5, -9)
        DelayBox.BackgroundColor3 = Theme.Sidebar
        DelayBox.Text = tostring(defaultDelay)
        DelayBox.TextColor3 = Theme.Accent
        DelayBox.Font = Enum.Font.GothamBold
        DelayBox.TextSize = 11
        DelayBox.Parent = ToggleFrame
        local BoxCorner = Instance.new("UICorner")
        BoxCorner.CornerRadius = UDim.new(0, 4)
        BoxCorner.Parent = DelayBox

        local Btn = Instance.new("TextButton")
        Btn.Size = UDim2.new(0, 30, 0, 15)
        Btn.Position = UDim2.new(1, -35, 0.5, -7.5)
        Btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        Btn.Text = ""
        Btn.Parent = ToggleFrame
        local BtnCorner = Instance.new("UICorner")
        BtnCorner.CornerRadius = UDim.new(0, 10)
        BtnCorner.Parent = Btn

        local state = false
        Btn.MouseButton1Click:Connect(function()
            state = not state
            if state then
                TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Accent}):Play()
            else
                TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 50)}):Play()
            end
        end)
        
        return Btn, DelayBox, function() return state end
    end

    return addToggle, addSettingToggle
end

local SupportAddToggle, _ = createDropdown("Support Features", 1)
local AntiAFKBtn, GetAntiAFKState = SupportAddToggle("Anti AFK")
local EquipRodBtn, GetEquipRodState = SupportAddToggle("Auto Equip Rod")
local LockPosBtn, GetLockPosState = SupportAddToggle("Lock Position")
local NoAnimBtn, GetNoAnimState = SupportAddToggle("No Animation")
local LowPerfBtn, GetLowPerfState = SupportAddToggle("Low Performance")

local AutoAddToggle, AutoAddSetting = createDropdown("Automation", 2)
local InstantFishBtn, GetInstantFishState = AutoAddToggle("Instant Fishing")
local AutoSellBtn, GetAutoSellState = AutoAddToggle("Auto Sell")
local BlatantBtn, GetBlatantState = AutoAddToggle("Blatant Mode")

local FastReelBtn, DelayInput, GetFastReelState = AutoAddSetting("Instant Fast Reel [BETA]", 0.5)

game:GetService("Players").LocalPlayer.Idled:Connect(function()
    game:GetService("VirtualUser"):ClickButton2(Vector2.new())
    game:GetService("VirtualUser"):CaptureController()
end)

task.spawn(function()
    while task.wait(1) do
        if GetEquipRodState() then
            local backpack = player:FindFirstChild("Backpack")
            local char = player.Character
            local humanoid = char and char:FindFirstChildOfClass("Humanoid")
            if backpack and humanoid then
                for _, tool in pairs(backpack:GetChildren()) do
                    if tool:IsA("Tool") and (string.find(tool.Name, "Rod") or string.find(tool.Name, "Batang")) then
                        pcall(function() humanoid:EquipTool(tool) end)
                        break
                    end
                end
            end
        end
    end
end)

local net = ReplicatedStorage:WaitForChild("Packages"):WaitForChild("_Index"):WaitForChild("sleitnick_net@0.2.0").net
local equipRemote = net:WaitForChild("RE/EquipToolFromHotbar")
local chargeRemote = net:WaitForChild("RF/ChargeFishingRod")
local startRemote = net:WaitForChild("RF/RequestFishingMinigameStarted")
local completeRemote = net:WaitForChild("RE/FishingCompleted")

task.spawn(function()
    while task.wait(0.1) do
        if GetFastReelState() then
            local delayValue = tonumber(DelayInput.Text) or 0.3
            pcall(function()
                completeRemote:FireServer()
            end)
            task.wait(delayValue)
        end
    end
end)

task.spawn(function()
    while task.wait(0.1) do
        if GetBlatantState() then
            pcall(function()
                equipRemote:FireServer()
                task.wait(0.05)
                chargeRemote:InvokeServer(1)
                task.wait(0.05)
                startRemote:InvokeServer(1, 1)
                task.wait(0.05)
                completeRemote:FireServer()
                task.wait(0.05)
                completeRemote:FireServer()
            end)
            task.wait(0.3)
        end
    end
end)

local OpenBtn = Instance.new("ImageButton")
OpenBtn.Size = UDim2.new(0, 50, 0, 50)
OpenBtn.Position = UDim2.new(0, 20, 0.5, -25) 
OpenBtn.BackgroundColor3 = Theme.Background
OpenBtn.Image = LOGO_URL 
OpenBtn.ScaleType = Enum.ScaleType.Fit
OpenBtn.Parent = ScreenGui
OpenBtn.Draggable = true

local OpenCorner = Instance.new("UICorner")
OpenCorner.CornerRadius = UDim.new(0, 25) 
OpenCorner.Parent = OpenBtn

local OpenStroke = Instance.new("UIStroke")
OpenStroke.Color = Theme.Accent
OpenStroke.Thickness = 2
OpenStroke.Parent = OpenBtn

local isOpen = false
OpenBtn.MouseButton1Click:Connect(function()
    isOpen = not isOpen
    if isOpen then
        MainFrame.Visible = true
        MainFrame.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 520, 0, 350)}):Play()
    else
        local tween = TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 0, 0, 0)})
        tween:Play()
        tween.Completed:Wait()
        MainFrame.Visible = false
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    isOpen = false
    MainFrame.Visible = false
end)