-- ==========================================
-- TR4DICTVERS - LYNX CLONE UI
-- ==========================================

local player = game.Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

-- GANTI LINK LOGO LU DI SINI
local LOGO_URL = "https://files.catbox.moe/nqangg.png" 

-- Hapus UI lama
if game.CoreGui:FindFirstChild("Tr4dictVerse_UI") then
    game.CoreGui:FindFirstChild("Tr4dictVerse_UI"):Destroy()
end

-- Warna Tema (Mirip LynX: Gelap kecoklatan/elegan)
local Theme = {
    Background = Color3.fromRGB(20, 15, 10), -- Coklat gelap
    Sidebar = Color3.fromRGB(15, 10, 5),     -- Lebih gelap
    Accent = Color3.fromRGB(255, 120, 0),    -- Oranye LynX (bisa lu ganti biru)
    Text = Color3.fromRGB(255, 255, 255),
    TextDim = Color3.fromRGB(150, 150, 150)
}

-- 1. SCREEN GUI UTAMA
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Tr4dictVerse_UI"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

-- 2. MAIN FRAME
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 520, 0, 300)
MainFrame.Position = UDim2.new(0.5, -260, 0.5, -150) 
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

-- 3. HEADER (Top Bar)
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 35)
Header.BackgroundColor3 = Theme.Sidebar
Header.Parent = MainFrame
local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 6)
HeaderCorner.Parent = Header

-- Garis bawah header (buat nutupin sudut bawah yg melengkung)
local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, 15)
HeaderFix.Position = UDim2.new(0, 0, 1, -15)
HeaderFix.BackgroundColor3 = Theme.Sidebar
HeaderFix.BorderSizePixel = 0
HeaderFix.Parent = Header

-- Judul Header (Tr4dictVerse)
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

-- Tombol Minimize & Close
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 30, 0, 35)
MinBtn.Position = UDim2.new(1, -60, 0, 0)
MinBtn.BackgroundTransparency = 1
MinBtn.Text = "—"
MinBtn.TextColor3 = Theme.Text
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
MinBtn.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 35)
CloseBtn.Position = UDim2.new(1, -30, 0, 0)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "x"
CloseBtn.TextColor3 = Theme.Text
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.Parent = Header

-- 4. SIDEBAR (Menu Kiri)
local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 140, 1, -35)
Sidebar.Position = UDim2.new(0, 0, 0, 35)
Sidebar.BackgroundColor3 = Theme.Background
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

-- Search Box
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

-- Tombol Sidebar (Menu)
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
local BtnFav = createSidebarBtn("Favorite", 85, "⭐")
local BtnTel = createSidebarBtn("Teleport", 120, "🌐")
local BtnShop = createSidebarBtn("Shop", 155, "🛒")
local BtnAuto = createSidebarBtn("Automation", 190, "▶")
local BtnTrade = createSidebarBtn("Trade", 225, "🔄")

-- 5. CONTENT AREA (Kanan)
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

-- Garis pemisah
local Divider = Instance.new("Frame")
Divider.Size = UDim2.new(1, -20, 0, 1)
Divider.Position = UDim2.new(0, 10, 0, 40)
Divider.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
Divider.BorderSizePixel = 0
Divider.Parent = ContentFrame

-- Fungsi Bikin Fitur Dropdown
local function createDropdownFeature(text, yPos)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.95, 0, 0, 35)
    frame.Position = UDim2.new(0.025, 0, 0, yPos)
    frame.BackgroundColor3 = Theme.Background
    frame.Parent = ContentFrame
    local fCorner = Instance.new("UICorner")
    fCorner.CornerRadius = UDim.new(0, 4)
    fCorner.Parent = frame
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = "  " .. text
    btn.TextColor3 = Theme.Text
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = frame
    
    -- Panah kanan
    local arrow = Instance.new("TextLabel")
    arrow.Size = UDim2.new(0, 20, 1, 0)
    arrow.Position = UDim2.new(1, -25, 0, 0)
    arrow.BackgroundTransparency = 1
    arrow.Text = "▶"
    arrow.TextColor3 = Theme.TextDim
    arrow.Font = Enum.Font.Gotham
    arrow.TextSize = 12
    arrow.Parent = frame
    
    return btn
end

local F_Support = createDropdownFeature("Support Features", 50)
local F_Stable = createDropdownFeature("Stable Result Good/Perfection", 90)
local F_Skip = createDropdownFeature("Skip Rarity", 130)
local F_Legit = createDropdownFeature("Legit Fishing", 170)
local F_Instant = createDropdownFeature("Instant Fishing", 210)

-- 6. TOMBOL BUKA MENU (PAKAI LOGO)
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

-- 7. ANIMASI BUKA/TUTUP
local isOpen = false
OpenBtn.MouseButton1Click:Connect(function()
    isOpen = not isOpen
    if isOpen then
        MainFrame.Visible = true
        MainFrame.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, 520, 0, 300)}):Play()
    else
        local tween = TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)})
        tween:Play()
        tween.Completed:Wait()
        MainFrame.Visible = false
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    isOpen = false
    MainFrame.Visible = false
end)