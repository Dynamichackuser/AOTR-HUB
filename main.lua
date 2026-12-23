--[[ RAVIX V0.8 Mobile Optimized UI Framework + Live Player Stats Read-only stats: Level, Gold, Gems ]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

local player = Players.LocalPlayer
local pg = player:WaitForChild("PlayerGui")

local old = pg:FindFirstChild("Ravix")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(12,13,18),
    panel = Color3.fromRGB(20,21,29),
    card = Color3.fromRGB(28,30,40),
    red = Color3.fromRGB(210,42,60),
    green = Color3.fromRGB(76,190,130),
    white = Color3.fromRGB(246,247,250),
    muted = Color3.fromRGB(150,155,170),
    line = Color3.fromRGB(54,57,70)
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
local gui = make("ScreenGui", {
    Name = "Ravix",
    ResetOnSpawn = false,
    IgnoreGuiInset = false,
    DisplayOrder = 10
}, pg)

-- Main window
local main = make("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(540,350),
    AnchorPoint = Vector2.new(.5,.5),
    Position = UDim2.fromScale(.5,.5),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0
}, gui)

make("UICorner", {CornerRadius = UDim.new(0,16)}, main)
make("UIStroke", {Color = C.line, Transparency = 0.12, Thickness = 1.2}, main)
make("UIGradient", {
    Color = ColorSequence.new(Color3.fromRGB(18,19,27), Color3.fromRGB(10,11,16)),
    Rotation = 90
}, main)

local scale = make("UIScale", {Scale = 1}, main)

-- Header
local header = make("Frame", {
    Size = UDim2.new(1,0,0,52),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)

make("UICorner", {CornerRadius = UDim.new(0,16)}, header)
make("UIGradient", {
    Color = ColorSequence.new(Color3.fromRGB(33,34,46), Color3.fromRGB(19,20,28)),
    Rotation = 0
}, header)
make("Frame", {
    Size = UDim2.new(1,-28,0,2),
    Position = UDim2.new(0,14,1,-2),
    BackgroundColor3 = C.red,
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0
}, header)

make("TextLabel", {
    Size = UDim2.new(0,180,1,0),
    Position = UDim2.fromOffset(18,0),
    BackgroundTransparency = 1,
    Text = "RAVIX",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBold,
    TextSize = 21,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

local minimize = make("TextButton", {
    Size = UDim2.fromOffset(28,28),
    Position = UDim2.new(1,-78,0,12),
    BackgroundColor3 = C.card,
    Text = "—",
    TextColor3 = C.white,
    TextSize = 18,
    Font = Enum.Font.GothamBold,
    BorderSizePixel = 0
}, header)

local close = make("TextButton", {
    Size = UDim2.fromOffset(32,32),
    Position = UDim2.new(1,-43,0,10),
    BackgroundColor3 = C.red,
    Text = "×",
    TextColor3 = C.white,
    TextSize = 22,
    Font = Enum.Font.GothamBold,
    BorderSizePixel = 0
}, header)

make("UICorner", {CornerRadius=UDim.new(0,8)}, minimize)
make("UICorner", {CornerRadius=UDim.new(0,8)}, close)

-- Sidebar
local sidebar = make("Frame", {
    Position = UDim2.fromOffset(10,62),
    Size = UDim2.new(0,125,1,-72),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)

make("UICorner", {CornerRadius = UDim.new(0,12)}, sidebar)
make("UIStroke", {Color = C.line, Transparency = 0.45, Thickness = 1}, sidebar)
make("UIListLayout", {
    Padding = UDim.new(0,7),
    SortOrder = Enum.SortOrder.LayoutOrder
}, sidebar)
make("UIPadding", {
    PaddingTop = UDim.new(0,12),
    PaddingLeft = UDim.new(0,8),
    PaddingRight = UDim.new(0,8)
}, sidebar)

-- Content
local content = make("Frame", {
    Position = UDim2.fromOffset(145,65),
    Size = UDim2.new(1,-155,1,-75),
    BackgroundTransparency = 1
}, main)

local title = make("TextLabel", {
    Size = UDim2.new(1,0,0,35),
    BackgroundTransparency = 1,
    Text = "HOME",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBold,
    TextSize = 19,
    TextXAlignment = Enum.TextXAlignment.Left
}, content)

local body = make("ScrollingFrame", {
    Position = UDim2.fromOffset(0,42),
    Size = UDim2.new(1,0,1,-42),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.red,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, content)

make("UIListLayout", {
    Padding = UDim.new(0,9),
    SortOrder = Enum.SortOrder.LayoutOrder
}, body)
make("UIPadding", {PaddingBottom = UDim.new(0,8)}, body)

local function clearBody()
    for _,v in ipairs(body:GetChildren()) do
        if not v:IsA("UIListLayout") and not v:IsA("UIPadding") then
            v:Destroy()
        end
    end
end

local function label(text, size, color)
    return make("TextLabel", {
        Size = UDim2.new(1,-8,0,30),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or C.white,
        Font = Enum.Font.Gotham,
        TextSize = size or 13,
        TextXAlignment = Enum.TextXAlignment.Left
    }, body)
end

-- Read-only live stats from confirmed AOTR lobby UI paths.
local statValueLabels = {}

local function findPath(root, path)
    local current = root
    for part in string.gmatch(path, "[^%.]+") do
        if not current then return nil end
        current = current:FindFirstChild(part)
    end
    return current
end

local STAT_PATHS = {
    Level = "Interface.Gear_Up.HUD.Level.Title",
    Gold = "Interface.Topbar.Main.Currencies.Gold.Amount",
    Gems = "Interface.Topbar.Main.Currencies.Gems.Amount"
}

local function readStat(path)
    local object = findPath(pg, path)
    if object and (object:IsA("TextLabel") or object:IsA("TextButton")) then
        local value = tostring(object.Text or "")
        if value ~= "" then return value end
    end
    return "Not visible"
end

local function createStatCard(name)
    local card = make("Frame", {
        Size = UDim2.new(1,-8,0,54),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    }, body)
    make("UICorner", {CornerRadius = UDim.new(0,11)}, card)
    make("UIStroke", {Color = C.line, Transparency = 0.35, Thickness = 1}, card)
    make("Frame", {
        Size = UDim2.new(0,3,1,-18),
        Position = UDim2.fromOffset(0,9),
        BackgroundColor3 = C.red,
        BorderSizePixel = 0
    }, card)

    make("TextLabel", {
        Position = UDim2.fromOffset(12,0),
        Size = UDim2.new(.42,0,1,0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C.muted,
        Font = Enum.Font.GothamSemibold,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    local valueLabel = make("TextLabel", {
        Position = UDim2.new(.42,0,0,0),
        Size = UDim2.new(.58,-12,1,0),
        BackgroundTransparency = 1,
        Text = "Reading...",
        TextColor3 = C.white,
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd
    }, card)

    statValueLabels[name] = valueLabel
end

local function updateStats()
    for name,path in pairs(STAT_PATHS) do
        local valueLabel = statValueLabels[name]
        if valueLabel and valueLabel.Parent then
            valueLabel.Text = readStat(path)
        end
    end
end

-- UI toggles (visual placeholders only)
local states = {}

local function toggle(name, description)
    local card = make("Frame", {
        Size = UDim2.new(1,-8,0,66),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    }, body)

    make("UICorner", {CornerRadius = UDim.new(0,8)}, card)

    make("TextLabel", {
        Position = UDim2.fromOffset(12,7),
        Size = UDim2.new(1,-95,0,25),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C.white,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    make("TextLabel", {
        Position = UDim2.fromOffset(12,32),
        Size = UDim2.new(1,-95,0,22),
        BackgroundTransparency = 1,
        Text = description,
        TextColor3 = C.muted,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    local button = make("TextButton", {
        Size = UDim2.fromOffset(55,27),
        Position = UDim2.new(1,-68,.5,-13),
        BackgroundColor3 = C.panel,
        Text = "OFF",
        TextColor3 = C.muted,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        BorderSizePixel = 0
    }, card)

    make("UICorner", {CornerRadius = UDim.new(1,0)}, button)
    states[name] = false

    button.Activated:Connect(function()
        states[name] = not states[name]
        button.BackgroundColor3 = states[name] and C.red or C.panel
        button.Text = states[name] and "ON" or "OFF"
        button.TextColor3 = C.white
    end)
end

-- Pages
local function homePage()
    clearBody()
    statValueLabels = {}

    label("Welcome to RAVIX",18)
    label("Your AOTR interface framework.",12,C.muted)
    label("LIVE PLAYER STATS",13,C.red)
    createStatCard("Level")
    createStatCard("Gold")
    createStatCard("Gems")
    label("Updates automatically • Read-only",11,C.muted)
    label("Framework status: READY",13,C.green)
    label("Version: 0.7",12,C.muted)
    updateStats()
end

local function farmPage()
    clearBody()
    statValueLabels = {}
    label("FARM SETTINGS",15)
    toggle("Auto Farm","UI demonstration only")
    toggle("Auto Collect","UI demonstration only")
    toggle("Auto Upgrade","UI demonstration only")
end

local function questPage()
    clearBody()
    statValueLabels = {}
    label("QUEST SETTINGS",15)
    toggle("Quest Alerts","UI demonstration only")
    toggle("Quest Tracker","UI demonstration only")
end

local function settingsPage()
    clearBody()
    statValueLabels = {}
    label("INTERFACE SETTINGS",15)
    label("Theme: Dark Red / Black",12,C.muted)
    label("Build: RAVIX 0.7",12,C.muted)
    label("Responsive layout: Enabled",12,C.green)
    label("Live stats: Level / Gold / Gems",12,C.muted)
end

local pages = {
    Home = homePage,
    Farm = farmPage,
    Quests = questPage,
    Settings = settingsPage
}

local nav = {}

local function showPage(name)
    title.Text = string.upper(name)
    pages[name]()
    for n,b in pairs(nav) do
        b.BackgroundColor3 = n == name and C.red or C.card
    end
end

for i,name in ipairs({"Home","Farm","Quests","Settings"}) do
    local b = make("TextButton", {
        Size = UDim2.new(1,0,0,37),
        BackgroundColor3 = C.card,
        Text = name,
        TextColor3 = C.white,
        Font = Enum.Font.GothamSemibold,
        TextSize = 12,
        BorderSizePixel = 0,
        LayoutOrder = i
    }, sidebar)

    make("UICorner", {CornerRadius = UDim.new(0,7)}, b)
    nav[name] = b
    b.Activated:Connect(function()
        showPage(name)
    end)
end

-- Floating restore icon
local mini = make("TextButton", {
    Size = UDim2.fromOffset(44,44),
    Position = UDim2.new(1,-60,.75,0),
    BackgroundColor3 = C.panel,
    Text = "R",
    TextColor3 = C.white,
    TextSize = 21,
    Font = Enum.Font.GothamBold,
    Visible = false,
    BorderSizePixel = 0,
    AutoButtonColor = true
}, gui)

make("UICorner", {CornerRadius = UDim.new(1,0)}, mini)
make("UIStroke", {Color = C.red, Thickness = 1.5}, mini)

-- Keep UI inside the usable viewport. Main uses a centered anchor so
-- UIScale changes cannot push its top-left corner off-screen.
local function safeBounds()
    local camera = workspace.CurrentCamera
    if not camera then return nil end
    local viewport = camera.ViewportSize
    local insetTL, insetBR = GuiService:GetGuiInset()
    local left = math.max(8, insetTL.X + 8)
    local top = math.max(8, insetTL.Y + 8)
    local right = math.max(left + 1, viewport.X - insetBR.X - 8)
    local bottom = math.max(top + 1, viewport.Y - insetBR.Y - 8)
    return left, top, right, bottom
end

local function clampPosition(object)
    local left, top, right, bottom = safeBounds()
    if not left then return end
    local size = object.AbsoluteSize
    local pos = object.AbsolutePosition
    object.Position = UDim2.fromOffset(
        math.clamp(pos.X, left, math.max(left, right - size.X)),
        math.clamp(pos.Y, top, math.max(top, bottom - size.Y))
    )
end

local function updateLayout()
    local left, top, right, bottom = safeBounds()
    if not left then return end
    local safeWidth, safeHeight = right-left, bottom-top
    scale.Scale = math.min(1, safeWidth/556, safeHeight/366)
    main.AnchorPoint = Vector2.new(.5,.5)
    main.Position = UDim2.fromOffset((left+right)/2, (top+bottom)/2)
    if mini.Visible then clampPosition(mini) end
end

-- Minimize and close
minimize.Activated:Connect(function()
    main.Visible = false
    mini.Visible = true
    updateLayout()
end)

close.Activated:Connect(function()
    gui:Destroy()
end)

-- Floating icon drag / tap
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
    if not miniDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position-miniStart
        if delta.Magnitude > 8 then miniMoved = true end

        if miniMoved then
            mini.Position = UDim2.new(
                miniPosition.X.Scale,miniPosition.X.Offset+delta.X,
                miniPosition.Y.Scale,miniPosition.Y.Offset+delta.Y
            )
            clampPosition(mini)
        end
    end
end)

UIS.InputEnded:Connect(function(input)
    if not miniDragging then return end
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        miniDragging = false
        if not miniMoved then
            main.Visible = true
            mini.Visible = false
            updateLayout()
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
        clampPosition(main)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Watch screen size changes
local cameraConnection

local function bindCamera()
    if cameraConnection then cameraConnection:Disconnect() end
    local camera = workspace.CurrentCamera
    if camera then
        updateLayout()
        cameraConnection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateLayout)
    end
end

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(bindCamera)

-- Refresh only the displayed live stats; no remotes or gameplay actions.
task.spawn(function()
    while gui.Parent do
        updateStats()
        task.wait(1)
    end
end)

bindCamera()
showPage("Home")

print("[RAVIX] V0.8 loaded")
