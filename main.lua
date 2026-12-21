
-- RAVIX | UI FRAMEWORK V0.2
-- UI-only foundation

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local pg = player:WaitForChild("PlayerGui")

local old = pg:FindFirstChild("Ravix")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "Ravix"
gui.ResetOnSpawn = false
gui.Parent = pg

local function create(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local C = {
    bg = Color3.fromRGB(15,15,19),
    panel = Color3.fromRGB(23,23,29),
    card = Color3.fromRGB(31,31,39),
    red = Color3.fromRGB(174,30,42),
    bright = Color3.fromRGB(225,45,58),
    white = Color3.fromRGB(245,245,248),
    muted = Color3.fromRGB(145,145,155)
}

local main = create("Frame", {
    Size = UDim2.new(0,540,0,350),
    Position = UDim2.new(.5,-270,.5,-175),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0
},gui)

create("UICorner",{CornerRadius=UDim.new(0,12)},main)
create("UIStroke",{Color=Color3.fromRGB(55,55,65),Thickness=1},main)

-- Top bar
local top = create("Frame",{
    Size=UDim2.new(1,0,0,52),
    BackgroundColor3=C.panel,
    BorderSizePixel=0
},main)
create("UICorner",{CornerRadius=UDim.new(0,12)},top)

create("TextLabel",{
    Size=UDim2.new(0,150,1,0),
    Position=UDim2.fromOffset(18,0),
    BackgroundTransparency=1,
    Text="RAVIX",
    TextColor3=C.white,
    Font=Enum.Font.GothamBold,
    TextSize=21,
    TextXAlignment=Enum.TextXAlignment.Left
},top)

create("TextLabel",{
    Size=UDim2.new(0,150,1,0),
    Position=UDim2.new(1,-175,0,0),
    BackgroundTransparency=1,
    Text="AOTR  •  V0.2",
    TextColor3=C.muted,
    Font=Enum.Font.Gotham,
    TextSize=11,
    TextXAlignment=Enum.TextXAlignment.Right
},top)

local close = create("TextButton",{
    Size=UDim2.fromOffset(32,32),
    Position=UDim2.new(1,-43,0,10),
    BackgroundColor3=C.red,
    Text="×",
    TextColor3=C.white,
    TextSize=22,
    Font=Enum.Font.GothamBold,
    BorderSizePixel=0
},top)
create("UICorner",{CornerRadius=UDim.new(0,8)},close)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- Sidebar
local sidebar = create("Frame",{
    Position=UDim2.fromOffset(10,65),
    Size=UDim2.new(0,125,1,-75),
    BackgroundColor3=C.panel,
    BorderSizePixel=0
},main)
create("UICorner",{CornerRadius=UDim.new(0,9)},sidebar)

local navLayout = create("UIListLayout",{
    Padding=UDim.new(0,7),
    SortOrder=Enum.SortOrder.LayoutOrder
},sidebar)

create("UIPadding",{
    PaddingTop=UDim.new(0,12),
    PaddingLeft=UDim.new(0,8),
    PaddingRight=UDim.new(0,8)
},sidebar)

-- Content area
local content = create("Frame",{
    Position=UDim2.fromOffset(145,65),
    Size=UDim2.new(1,-155,1,-75),
    BackgroundTransparency=1
},main)

local pageTitle = create("TextLabel",{
    Size=UDim2.new(1,0,0,35),
    BackgroundTransparency=1,
    Text="HOME",
    TextColor3=C.white,
    Font=Enum.Font.GothamBold,
    TextSize=19,
    TextXAlignment=Enum.TextXAlignment.Left
},content)

local pageBody = create("Frame",{
    Position=UDim2.fromOffset(0,42),
    Size=UDim2.new(1,0,1,-42),
    BackgroundTransparency=1
},content)

local function clearBody()
    for _,v in ipairs(pageBody:GetChildren()) do
        v:Destroy()
    end
end

local function addLabel(text, y, size, color)
    return create("TextLabel",{
        Position=UDim2.fromOffset(12,y),
        Size=UDim2.new(1,-24,0,28),
        BackgroundTransparency=1,
        Text=text,
        TextColor3=color or C.white,
        Font=Enum.Font.Gotham,
        TextSize=size or 13,
        TextXAlignment=Enum.TextXAlignment.Left
    },pageBody)
end

local function addCard(text, description, y)
    local card = create("Frame",{
        Position=UDim2.fromOffset(0,y),
        Size=UDim2.new(1,0,0,65),
        BackgroundColor3=C.card,
        BorderSizePixel=0
    },pageBody)
    create("UICorner",{CornerRadius=UDim.new(0,8)},card)

    create("TextLabel",{
        Position=UDim2.fromOffset(12,8),
        Size=UDim2.new(1,-24,0,23),
        BackgroundTransparency=1,
        Text=text,
        TextColor3=C.white,
        Font=Enum.Font.GothamBold,
        TextSize=13,
        TextXAlignment=Enum.TextXAlignment.Left
    },card)

    create("TextLabel",{
        Position=UDim2.fromOffset(12,32),
        Size=UDim2.new(1,-24,0,20),
        BackgroundTransparency=1,
        Text=description,
        TextColor3=C.muted,
        Font=Enum.Font.Gotham,
        TextSize=11,
        TextXAlignment=Enum.TextXAlignment.Left
    },card)
end

local pages = {
    Home = function()
        clearBody()
        addLabel("Welcome back.",4,16)
        addLabel("RAVIX UI framework is running.",32,12,C.muted)
        addCard("Framework status","Interface loaded successfully",65)
        addCard("Version","RAVIX 0.2",140)
    end,

    Farm = function()
        clearBody()
        addLabel("Farming options",4,14)
        addCard("Automation slots","Game-specific features not configured",38)
        addLabel("No automation is active.",120,12,C.muted)
    end,

    Quests = function()
        clearBody()
        addLabel("Quest tools",4,14)
        addCard("Quest panel","Quest integration not configured",38)
    end,

    Settings = function()
        clearBody()
        addLabel("Interface settings",4,14)
        addCard("Theme","Dark red / black",38)
        addCard("Build","RAVIX 0.2",113)
    end
}

local current = "Home"
local buttons = {}

local function showPage(name)
    current = name
    pageTitle.Text = string.upper(name)
    pages[name]()

    for n,b in pairs(buttons) do
        b.BackgroundColor3 = n == name and C.red or C.card
    end
end

for i,name in ipairs({"Home","Farm","Quests","Settings"}) do
    local b = create("TextButton",{
        Size=UDim2.new(1,0,0,37),
        BackgroundColor3=C.card,
        Text=name,
        TextColor3=C.white,
        Font=Enum.Font.GothamSemibold,
        TextSize=12,
        BorderSizePixel=0,
        LayoutOrder=i
    },sidebar)

    create("UICorner",{CornerRadius=UDim.new(0,7)},b)
    buttons[name] = b
    b.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

showPage("Home")

-- Drag window
local dragging = false
local dragStart, startPos

top.InputBegan:Connect(function(input)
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
        local delta = input.Position - dragStart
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

-- Mobile scaling
local scale = Instance.new("UIScale")
scale.Parent = main

local function resize()
    local camera = workspace.CurrentCamera
    if camera then
        local viewport = camera.ViewportSize
        scale.Scale = math.min(1, viewport.X/570, viewport.Y/380)
    end
end

resize()
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(resize)
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(resize)
end

print("[RAVIX] UI V0.2 loaded")
