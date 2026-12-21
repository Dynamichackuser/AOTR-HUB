
--[[
    RAVIX V0.4
    Mobile UI Framework
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local pg = player:WaitForChild("PlayerGui")

local old = pg:FindFirstChild("Ravix")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(15,15,19),
    panel = Color3.fromRGB(24,24,30),
    card = Color3.fromRGB(34,34,42),
    red = Color3.fromRGB(180,30,44),
    green = Color3.fromRGB(50,170,100),
    white = Color3.fromRGB(245,245,248),
    muted = Color3.fromRGB(145,145,155)
}

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

-- Screen GUI
local gui = make("ScreenGui",{
    Name = "Ravix",
    ResetOnSpawn = false,
    IgnoreGuiInset = false,
    DisplayOrder = 10
},pg)

-- Main window
local main = make("Frame",{
    Name = "Main",
    Size = UDim2.fromOffset(540,350),
    Position = UDim2.new(.5,-270,.5,-175),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0
},gui)

make("UICorner",{CornerRadius=UDim.new(0,12)},main)
make("UIStroke",{
    Color=Color3.fromRGB(55,55,65),
    Thickness=1
},main)

-- Header
local header = make("Frame",{
    Size=UDim2.new(1,0,0,52),
    BackgroundColor3=C.panel,
    BorderSizePixel=0
},main)

make("UICorner",{CornerRadius=UDim.new(0,12)},header)

make("TextLabel",{
    Size=UDim2.new(0,180,1,0),
    Position=UDim2.fromOffset(18,0),
    BackgroundTransparency=1,
    Text="RAVIX",
    TextColor3=C.white,
    Font=Enum.Font.GothamBold,
    TextSize=21,
    TextXAlignment=Enum.TextXAlignment.Left
},header)

local minimize = make("TextButton",{
    Size=UDim2.fromOffset(28,28),
    Position=UDim2.new(1,-78,0,12),
    BackgroundColor3=C.card,
    Text="—",
    TextColor3=C.white,
    TextSize=18,
    Font=Enum.Font.GothamBold,
    BorderSizePixel=0
},header)

local close = make("TextButton",{
    Size=UDim2.fromOffset(32,32),
    Position=UDim2.new(1,-43,0,10),
    BackgroundColor3=C.red,
    Text="×",
    TextColor3=C.white,
    TextSize=22,
    Font=Enum.Font.GothamBold,
    BorderSizePixel=0
},header)

make("UICorner",{CornerRadius=UDim.new(0,8)},minimize)
make("UICorner",{CornerRadius=UDim.new(0,8)},close)

-- Sidebar
local sidebar = make("Frame",{
    Position=UDim2.fromOffset(10,62),
    Size=UDim2.new(0,125,1,-72),
    BackgroundColor3=C.panel,
    BorderSizePixel=0
},main)

make("UICorner",{CornerRadius=UDim.new(0,9)},sidebar)

make("UIListLayout",{
    Padding=UDim.new(0,7),
    SortOrder=Enum.SortOrder.LayoutOrder
},sidebar)

make("UIPadding",{
    PaddingTop=UDim.new(0,12),
    PaddingLeft=UDim.new(0,8),
    PaddingRight=UDim.new(0,8)
},sidebar)

-- Content
local content = make("Frame",{
    Position=UDim2.fromOffset(145,65),
    Size=UDim2.new(1,-155,1,-75),
    BackgroundTransparency=1
},main)

local title = make("TextLabel",{
    Size=UDim2.new(1,0,0,35),
    BackgroundTransparency=1,
    Text="HOME",
    TextColor3=C.white,
    Font=Enum.Font.GothamBold,
    TextSize=19,
    TextXAlignment=Enum.TextXAlignment.Left
},content)

local body = make("ScrollingFrame",{
    Position=UDim2.fromOffset(0,42),
    Size=UDim2.new(1,0,1,-42),
    BackgroundTransparency=1,
    BorderSizePixel=0,
    ScrollBarThickness=3,
    ScrollBarImageColor3=C.red,
    CanvasSize=UDim2.new()
},content)

local layout = make("UIListLayout",{
    Padding=UDim.new(0,9),
    SortOrder=Enum.SortOrder.LayoutOrder
},body)

make("UIPadding",{
    PaddingBottom=UDim.new(0,8)
},body)

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    body.CanvasSize = UDim2.fromOffset(
        0,layout.AbsoluteContentSize.Y+12
    )
end)

local function clearBody()
    for _,v in ipairs(body:GetChildren()) do
        if not v:IsA("UIListLayout")
        and not v:IsA("UIPadding") then
            v:Destroy()
        end
    end
end

local function label(text,size,color)
    return make("TextLabel",{
        Size=UDim2.new(1,-8,0,30),
        BackgroundTransparency=1,
        Text=text,
        TextColor3=color or C.white,
        Font=Enum.Font.Gotham,
        TextSize=size or 13,
        TextXAlignment=Enum.TextXAlignment.Left
    },body)
end

-- UI toggle system
local states = {}

local function toggle(name,description)
    local card = make("Frame",{
        Size=UDim2.new(1,-8,0,66),
        BackgroundColor3=C.card,
        BorderSizePixel=0
    },body)

    make("UICorner",{CornerRadius=UDim.new(0,8)},card)

    make("TextLabel",{
        Position=UDim2.fromOffset(12,7),
        Size=UDim2.new(1,-95,0,25),
        BackgroundTransparency=1,
        Text=name,
        TextColor3=C.white,
        Font=Enum.Font.GothamBold,
        TextSize=13,
        TextXAlignment=Enum.TextXAlignment.Left
    },card)

    make("TextLabel",{
        Position=UDim2.fromOffset(12,32),
        Size=UDim2.new(1,-95,0,22),
        BackgroundTransparency=1,
        Text=description,
        TextColor3=C.muted,
        Font=Enum.Font.Gotham,
        TextSize=10,
        TextXAlignment=Enum.TextXAlignment.Left
    },card)

    local button = make("TextButton",{
        Size=UDim2.fromOffset(55,27),
        Position=UDim2.new(1,-68,.5,-13),
        BackgroundColor3=C.panel,
        Text="OFF",
        TextColor3=C.muted,
        Font=Enum.Font.GothamBold,
        TextSize=11,
        BorderSizePixel=0
    },card)

    make("UICorner",{CornerRadius=UDim.new(1,0)},button)

    states[name] = false

    button.MouseButton1Click:Connect(function()
        states[name] = not states[name]
        button.BackgroundColor3 =
            states[name] and C.red or C.panel
        button.Text = states[name] and "ON" or "OFF"
        button.TextColor3 = C.white
    end)
end

-- Pages
local function homePage()
    clearBody()
    label("Welcome to RAVIX",18)
    label("Your AOTR interface framework.",12,C.muted)
    label("Framework status: READY",13,C.green)
    label("Version: 0.4",12,C.muted)
end

local function farmPage()
    clearBody()
    label("FARM SETTINGS",15)
    toggle("Auto Farm","UI demonstration only")
    toggle("Auto Collect","UI demonstration only")
    toggle("Auto Upgrade","UI demonstration only")
end

local function questPage()
    clearBody()
    label("QUEST SETTINGS",15)
    toggle("Quest Alerts","UI demonstration only")
    toggle("Quest Tracker","UI demonstration only")
end

local function settingsPage()
    clearBody()
    label("INTERFACE SETTINGS",15)
    label("Theme: Dark Red / Black",12,C.muted)
    label("Build: RAVIX 0.4",12,C.muted)
    label("Mobile layout: Enabled",12,C.green)
end

local pages = {
    Home=homePage,
    Farm=farmPage,
    Quests=questPage,
    Settings=settingsPage
}

local nav = {}

local function showPage(name)
    title.Text = string.upper(name)
    pages[name]()

    for n,b in pairs(nav) do
        b.BackgroundColor3 =
            n == name and C.red or C.card
    end
end

for i,name in ipairs({"Home","Farm","Quests","Settings"}) do
    local b = make("TextButton",{
        Size=UDim2.new(1,0,0,37),
        BackgroundColor3=C.card,
        Text=name,
        TextColor3=C.white,
        Font=Enum.Font.GothamSemibold,
        TextSize=12,
        BorderSizePixel=0,
        LayoutOrder=i
    },sidebar)

    make("UICorner",{CornerRadius=UDim.new(0,7)},b)
    nav[name] = b

    b.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

-- Floating restore icon
local mini = make("TextButton",{
    Size=UDim2.fromOffset(44,44),
    Position=UDim2.new(1,-60,0.75,0),
    BackgroundColor3=C.red,
    Text="R",
    TextColor3=C.white,
    TextSize=22,
    Font=Enum.Font.GothamBold,
    Visible=false,
    BorderSizePixel=0
},gui)

make("UICorner",{CornerRadius=UDim.new(1,0)},mini)

-- Minimize
minimize.MouseButton1Click:Connect(function()
    main.Visible = false
    mini.Visible = true
end)

-- Close
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- Floating icon drag and restore
local miniDragging = false
local miniMoved = false
local miniStart
local miniPosition

mini.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        miniDragging = true
        miniMoved = false
        miniStart = input.Position
        miniPosition = mini.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if miniDragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position-miniStart

        if delta.Magnitude > 8 then
            miniMoved = true
        end

        mini.Position = UDim2.new(
            miniPosition.X.Scale,
            miniPosition.X.Offset+delta.X,
            miniPosition.Y.Scale,
            miniPosition.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if miniDragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1
    ) then
        miniDragging = false

        if not miniMoved then
            main.Visible = true
            mini.Visible = false
        end
    end
end)

-- Main window dragging
local dragging = false
local dragStart
local startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position-dragStart

        main.Position = UDim2.new(
            startPos.X.Scale,startPos.X.Offset+delta.X,
            startPos.Y.Scale,startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

showPage("Home")

print("[RAVIX] Version 0.4 loaded")
