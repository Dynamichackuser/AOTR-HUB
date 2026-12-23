--[[
    RAVIX V0.9.1 - UI REBUILD
    AOTR companion interface | read-only player stats
    Live values: Level, Gold, Gems

    This build replaces the previous fixed-size layout with a safe-area-aware,
    responsive interface. Farm/Quest pages are UI placeholders only; no gameplay
    automation, remote calls, or protected-gameplay manipulation is performed.
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local previous = playerGui:FindFirstChild("Ravix")
if previous then previous:Destroy() end

local COLORS = {
    base = Color3.fromRGB(10, 11, 16),
    surface = Color3.fromRGB(17, 19, 27),
    raised = Color3.fromRGB(24, 27, 37),
    raised2 = Color3.fromRGB(31, 35, 47),
    stroke = Color3.fromRGB(53, 59, 74),
    red = Color3.fromRGB(204, 39, 59),
    redDark = Color3.fromRGB(120, 25, 40),
    white = Color3.fromRGB(245, 247, 251),
    muted = Color3.fromRGB(151, 159, 176),
    green = Color3.fromRGB(81, 194, 137),
    amber = Color3.fromRGB(231, 177, 83),
}

local function create(className, properties, parent)
    local object = Instance.new(className)
    for key, value in pairs(properties) do object[key] = value end
    object.Parent = parent
    return object
end

local function corner(parent, radius)
    return create("UICorner", {CornerRadius = UDim.new(0, radius)}, parent)
end

local function stroke(parent, color, transparency, thickness)
    return create("UIStroke", {
        Color = color or COLORS.stroke,
        Transparency = transparency or 0,
        Thickness = thickness or 1,
    }, parent)
end

local function text(parent, value, size, color, font, xAlign)
    return create("TextLabel", {
        BackgroundTransparency = 1,
        Text = value,
        TextColor3 = color or COLORS.white,
        Font = font or Enum.Font.Gotham,
        TextSize = size or 14,
        TextXAlignment = xAlign or Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextWrapped = false,
    }, parent)
end

local gui = create("ScreenGui", {
    Name = "Ravix",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 40,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, playerGui)

-- Root layer fills the full viewport. Insets are applied exactly once below.
local root = create("Frame", {
    Name = "Root",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
}, gui)

local main = create("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(760, 500),
    BackgroundColor3 = COLORS.base,
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, root)
corner(main, 18)
stroke(main, COLORS.stroke, 0.08, 1.2)

local mainScale = create("UIScale", {Scale = 1}, main)

-- Thin red top accent gives the window a clear identity without crowding it.
local topAccent = create("Frame", {
    Name = "TopAccent",
    Size = UDim2.new(1, 0, 0, 3),
    BackgroundColor3 = COLORS.red,
    BorderSizePixel = 0,
    ZIndex = 5,
}, main)

-- Header / drag handle (buttons are separate siblings, never part of drag target).
local header = create("Frame", {
    Name = "Header",
    Position = UDim2.fromOffset(0, 3),
    Size = UDim2.new(1, 0, 0, 62),
    BackgroundColor3 = COLORS.surface,
    BorderSizePixel = 0,
}, main)

-- Dedicated drag zone leaves the minimize and close controls untouched.
local dragHandle = create("Frame", {
    Name = "DragHandle",
    Position = UDim2.fromOffset(0, 0),
    Size = UDim2.new(1, -96, 1, 0),
    BackgroundTransparency = 1,
    Active = true,
}, header)

local brandMark = create("Frame", {
    Position = UDim2.fromOffset(18, 13),
    Size = UDim2.fromOffset(36, 36),
    BackgroundColor3 = COLORS.red,
    BorderSizePixel = 0,
}, header)
corner(brandMark, 11)
local brandLetter = text(brandMark, "R", 22, COLORS.white, Enum.Font.GothamBlack, Enum.TextXAlignment.Center)
brandLetter.Size = UDim2.fromScale(1, 1)

local brand = text(header, "RAVIX", 19, COLORS.white, Enum.Font.GothamBold)
brand.Position = UDim2.fromOffset(65, 8)
brand.Size = UDim2.new(0, 150, 0, 25)
local subBrand = text(header, "AOTR COMPANION", 9, COLORS.muted, Enum.Font.GothamSemibold)
subBrand.Position = UDim2.fromOffset(66, 33)
subBrand.Size = UDim2.new(0, 160, 0, 16)

local liveDot = create("Frame", {
    Position = UDim2.new(1, -164, 0, 24),
    Size = UDim2.fromOffset(7, 7),
    BackgroundColor3 = COLORS.green,
    BorderSizePixel = 0,
}, header)
corner(liveDot, 10)
local liveText = text(header, "LOCAL UI ACTIVE", 9, COLORS.muted, Enum.Font.GothamSemibold)
liveText.Position = UDim2.new(1, -151, 0, 17)
liveText.Size = UDim2.fromOffset(105, 20)

local minimize = create("TextButton", {
    Name = "Minimize",
    Position = UDim2.new(1, -83, 0, 15),
    Size = UDim2.fromOffset(29, 30),
    BackgroundColor3 = COLORS.raised2,
    Text = "–",
    TextColor3 = COLORS.white,
    TextSize = 20,
    Font = Enum.Font.GothamBold,
    BorderSizePixel = 0,
    AutoButtonColor = true,
}, header)
corner(minimize, 8)

local close = create("TextButton", {
    Name = "Close",
    Position = UDim2.new(1, -45, 0, 15),
    Size = UDim2.fromOffset(29, 30),
    BackgroundColor3 = COLORS.red,
    Text = "×",
    TextColor3 = COLORS.white,
    TextSize = 21,
    Font = Enum.Font.GothamBold,
    BorderSizePixel = 0,
    AutoButtonColor = true,
}, header)
corner(close, 8)

-- Main content region.
local body = create("Frame", {
    Name = "Body",
    Position = UDim2.fromOffset(0, 65),
    Size = UDim2.new(1, 0, 1, -65),
    BackgroundTransparency = 1,
}, main)

local sidebar = create("Frame", {
    Name = "Sidebar",
    Position = UDim2.fromOffset(14, 14),
    Size = UDim2.new(0, 158, 1, -28),
    BackgroundColor3 = COLORS.surface,
    BorderSizePixel = 0,
}, body)
corner(sidebar, 14)

local sideCaption = text(sidebar, "WORKSPACE", 9, COLORS.muted, Enum.Font.GothamBold)
sideCaption.Position = UDim2.fromOffset(15, 14)
sideCaption.Size = UDim2.new(1, -30, 0, 20)

local navHolder = create("Frame", {
    Name = "Navigation",
    Position = UDim2.fromOffset(9, 43),
    Size = UDim2.new(1, -18, 0, 184),
    BackgroundTransparency = 1,
}, sidebar)
local navLayout = create("UIListLayout", {
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, navHolder)

local sideFoot = create("Frame", {
    Position = UDim2.new(0, 10, 1, -57),
    Size = UDim2.new(1, -20, 0, 42),
    BackgroundColor3 = COLORS.raised,
    BorderSizePixel = 0,
}, sidebar)
corner(sideFoot, 10)
local sideFootText = text(sideFoot, "V0.9.1  •  RESPONSIVE UI", 9, COLORS.muted, Enum.Font.GothamSemibold, Enum.TextXAlignment.Center)
sideFootText.Size = UDim2.fromScale(1, 1)

local content = create("Frame", {
    Name = "Content",
    Position = UDim2.fromOffset(188, 14),
    Size = UDim2.new(1, -202, 1, -28),
    BackgroundTransparency = 1,
}, body)

local pageTitle = text(content, "OVERVIEW", 21, COLORS.white, Enum.Font.GothamBold)
pageTitle.Position = UDim2.fromOffset(2, 0)
pageTitle.Size = UDim2.new(1, -4, 0, 30)
local pageSubtitle = text(content, "Your player information at a glance.", 11, COLORS.muted)
pageSubtitle.Position = UDim2.fromOffset(3, 31)
pageSubtitle.Size = UDim2.new(1, -6, 0, 22)

local pageArea = create("ScrollingFrame", {
    Name = "PageArea",
    Position = UDim2.fromOffset(0, 62),
    Size = UDim2.new(1, 0, 1, -62),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = COLORS.red,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
}, content)
create("UIPadding", {
    PaddingTop = UDim.new(0, 2),
    PaddingBottom = UDim.new(0, 12),
    PaddingRight = UDim.new(0, 8),
}, pageArea)
create("UIListLayout", {
    Padding = UDim.new(0, 11),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, pageArea)

local applyLayout
local pages = {}
local navButtons = {}
local activePage = "Home"
local statLabels = {}
local liveStatsEnabled = true
local compactMode = false

local function clearPage()
    for _, child in ipairs(pageArea:GetChildren()) do
        if not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
            child:Destroy()
        end
    end
    statLabels = {}
end

local function addInfoCard(titleText, detailText, accentColor)
    local card = create("Frame", {
        Size = UDim2.new(1, -5, 0, 72),
        BackgroundColor3 = COLORS.raised,
        BorderSizePixel = 0,
    }, pageArea)
    corner(card, 12)
    stroke(card, COLORS.stroke, 0.55, 1)
    local stripe = create("Frame", {
        Position = UDim2.fromOffset(0, 13),
        Size = UDim2.new(0, 3, 1, -26),
        BackgroundColor3 = accentColor or COLORS.red,
        BorderSizePixel = 0,
    }, card)
    corner(stripe, 3)
    local heading = text(card, titleText, 13, COLORS.white, Enum.Font.GothamBold)
    heading.Position = UDim2.fromOffset(15, 10)
    heading.Size = UDim2.new(1, -28, 0, 23)
    local detail = text(card, detailText, 10, COLORS.muted, Enum.Font.Gotham)
    detail.Position = UDim2.fromOffset(15, 36)
    detail.Size = UDim2.new(1, -28, 0, 22)
    return card
end

local function findPath(rootObject, path)
    local current = rootObject
    for segment in string.gmatch(path, "[^%.]+") do
        if not current then return nil end
        current = current:FindFirstChild(segment)
    end
    return current
end

local STAT_PATHS = {
    Level = "Interface.Gear_Up.HUD.Level.Title",
    Gold = "Interface.Topbar.Main.Currencies.Gold.Amount",
    Gems = "Interface.Topbar.Main.Currencies.Gems.Amount",
}

local function readStat(path)
    local item = findPath(playerGui, path)
    if item and (item:IsA("TextLabel") or item:IsA("TextButton")) then
        local value = tostring(item.Text or "")
        if value ~= "" then return value end
    end
    return "Not visible"
end

local function refreshStats()
    for statName, path in pairs(STAT_PATHS) do
        local valueObject = statLabels[statName]
        if valueObject and valueObject.Parent then
            valueObject.Text = liveStatsEnabled and readStat(path) or "Hidden"
        end
    end
end

local function addStatCard(statName, description, order)
    local card = create("Frame", {
        LayoutOrder = order,
        Size = UDim2.new(1, -5, 0, 82),
        BackgroundColor3 = COLORS.raised,
        BorderSizePixel = 0,
    }, pageArea)
    corner(card, 13)
    stroke(card, COLORS.stroke, 0.5, 1)

    local icon = create("Frame", {
        Position = UDim2.fromOffset(13, 17),
        Size = UDim2.fromOffset(46, 46),
        BackgroundColor3 = COLORS.raised2,
        BorderSizePixel = 0,
    }, card)
    corner(icon, 12)
    local iconText = text(icon, string.sub(statName, 1, 1), 18, COLORS.red, Enum.Font.GothamBlack, Enum.TextXAlignment.Center)
    iconText.Size = UDim2.fromScale(1, 1)

    local nameLabel = text(card, statName:upper(), 9, COLORS.muted, Enum.Font.GothamBold)
    nameLabel.Position = UDim2.fromOffset(72, 13)
    nameLabel.Size = UDim2.new(1, -88, 0, 17)

    local valueLabel = text(card, "Reading...", 19, COLORS.white, Enum.Font.GothamBold)
    valueLabel.Position = UDim2.fromOffset(72, 30)
    valueLabel.Size = UDim2.new(1, -88, 0, 27)
    valueLabel.TextTruncate = Enum.TextTruncate.AtEnd
    statLabels[statName] = valueLabel

    local desc = text(card, description, 9, COLORS.muted, Enum.Font.Gotham)
    desc.Position = UDim2.fromOffset(72, 57)
    desc.Size = UDim2.new(1, -88, 0, 15)
end

local function makeHome()
    clearPage()
    addInfoCard("Welcome back", "RAVIX is connected to your local player interface.", COLORS.red)

    local section = text(pageArea, "PLAYER SNAPSHOT", 10, COLORS.red, Enum.Font.GothamBold)
    section.Size = UDim2.new(1, -5, 0, 18)
    section.LayoutOrder = 2

    addStatCard("Level", "Current level shown by the game", 3)
    addStatCard("Gold", "Current gold balance", 4)
    addStatCard("Gems", "Current gems balance", 5)

    local note = text(pageArea, "Values are read from visible game UI. No remote requests.", 9, COLORS.muted, Enum.Font.Gotham)
    note.Size = UDim2.new(1, -5, 0, 25)
    note.LayoutOrder = 6
    refreshStats()
end

local function makeFarm()
    clearPage()
    addInfoCard("FARM WORKSPACE", "A clean space for future, permitted UI tools.", COLORS.amber)
    addInfoCard("No automation enabled", "This page currently contains interface placeholders only.", COLORS.amber)
end

local function makeQuests()
    clearPage()
    addInfoCard("QUEST WORKSPACE", "Quest information can be displayed here when visible in-game.", COLORS.amber)
    addInfoCard("Read-only design", "No quest actions or gameplay inputs are triggered by this page.", COLORS.amber)
end

local function addSettingRow(titleText, description, initialValue, callback)
    local row = create("Frame", {
        Size = UDim2.new(1, -5, 0, 76),
        BackgroundColor3 = COLORS.raised,
        BorderSizePixel = 0,
    }, pageArea)
    corner(row, 12)
    stroke(row, COLORS.stroke, 0.55, 1)

    local heading = text(row, titleText, 12, COLORS.white, Enum.Font.GothamBold)
    heading.Position = UDim2.fromOffset(14, 11)
    heading.Size = UDim2.new(1, -105, 0, 22)
    local detail = text(row, description, 9, COLORS.muted, Enum.Font.Gotham)
    detail.Position = UDim2.fromOffset(14, 36)
    detail.Size = UDim2.new(1, -105, 0, 24)
    detail.TextWrapped = true

    local button = create("TextButton", {
        Position = UDim2.new(1, -78, 0.5, -14),
        Size = UDim2.fromOffset(64, 28),
        BackgroundColor3 = initialValue and COLORS.red or COLORS.raised2,
        Text = initialValue and "ON" or "OFF",
        TextColor3 = COLORS.white,
        TextSize = 10,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0,
    }, row)
    corner(button, 9)
    local value = initialValue
    button.Activated:Connect(function()
        value = not value
        button.Text = value and "ON" or "OFF"
        button.BackgroundColor3 = value and COLORS.red or COLORS.raised2
        callback(value)
    end)
end

local function makeSettings()
    clearPage()
    addInfoCard("APPEARANCE", "Tune the RAVIX interface to your screen.", COLORS.red)
    addSettingRow("Live player stats", "Show or hide Level, Gold and Gems values.", liveStatsEnabled, function(value)
        liveStatsEnabled = value
        refreshStats()
    end)
    addSettingRow("Compact layout", "Use a tighter layout with smaller spacing.", compactMode, function(value)
        compactMode = value
        -- Compact mode changes the main window's preferred size; responsive sizing still clamps it.
        applyLayout()
    end)
    addInfoCard("BUILD INFORMATION", "RAVIX V0.9.1  •  Responsive UI rebuild", COLORS.green)
end

pages.Home = makeHome
pages.Farm = makeFarm
pages.Quests = makeQuests
pages.Settings = makeSettings

local function setPage(name)
    if not pages[name] then return end
    activePage = name
    pageTitle.Text = name == "Home" and "OVERVIEW" or string.upper(name)
    pageSubtitle.Text = ({
        Home = "Your player information at a glance.",
        Farm = "A dedicated workspace for interface tools.",
        Quests = "Quest information and tracking workspace.",
        Settings = "Adjust the RAVIX interface.",
    })[name]
    pages[name]()
    for navName, button in pairs(navButtons) do
        local selected = navName == name
        button.BackgroundColor3 = selected and COLORS.red or COLORS.raised
        button.TextColor3 = selected and COLORS.white or COLORS.muted
    end
end

for index, name in ipairs({"Home", "Farm", "Quests", "Settings"}) do
    local button = create("TextButton", {
        Name = name .. "Button",
        Size = UDim2.new(1, 0, 0, 39),
        BackgroundColor3 = COLORS.raised,
        Text = "   " .. name,
        TextColor3 = COLORS.muted,
        TextSize = 11,
        Font = Enum.Font.GothamSemibold,
        TextXAlignment = Enum.TextXAlignment.Left,
        BorderSizePixel = 0,
        LayoutOrder = index,
        AutoButtonColor = true,
    }, navHolder)
    corner(button, 9)
    navButtons[name] = button
    button.Activated:Connect(function() setPage(name) end)
end

-- Floating restore button, positioned and clamped in the safe area.
local mini = create("TextButton", {
    Name = "RestoreButton",
    AnchorPoint = Vector2.new(0, 0),
    Position = UDim2.new(1, -72, 1, -72),
    Size = UDim2.fromOffset(50, 50),
    BackgroundColor3 = COLORS.surface,
    Text = "R",
    TextColor3 = COLORS.white,
    TextSize = 22,
    Font = Enum.Font.GothamBlack,
    BorderSizePixel = 0,
    Visible = false,
    AutoButtonColor = true,
}, root)
corner(mini, 16)
stroke(mini, COLORS.red, 0.05, 1.6)

-- Safe-area geometry. IgnoreGuiInset=true means inset is applied once here only.
local safeLeft, safeTop, safeRight, safeBottom = 8, 8, 1000, 700
local compactViewport = false

applyLayout = function()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    local topInset, bottomInset = GuiService:GetGuiInset()

    safeLeft = math.max(10, topInset.X + 8)
    safeTop = math.max(10, topInset.Y + 8)
    safeRight = math.max(safeLeft + 1, viewport.X - bottomInset.X - 10)
    safeBottom = math.max(safeTop + 1, viewport.Y - bottomInset.Y - 10)

    local usableWidth = safeRight - safeLeft
    local usableHeight = safeBottom - safeTop
    compactViewport = usableWidth < 650 or usableHeight < 430

    local preferredWidth = compactMode and 650 or 760
    local preferredHeight = compactMode and 430 or 500
    local targetWidth = math.min(preferredWidth, usableWidth)
    local targetHeight = math.min(preferredHeight, usableHeight)
    
    -- Avoid microscopic scaling: use viewport-sized dimensions instead of repeatedly scaling a fixed frame.
    mainScale.Scale = 1
    main.Size = UDim2.fromOffset(math.max(300, targetWidth), math.max(260, targetHeight))
    main.Position = UDim2.fromOffset((safeLeft + safeRight) / 2, (safeTop + safeBottom) / 2)

    if compactViewport then
        -- On narrow/short screens use a top navigation strip and full-width content.
        sidebar.Position = UDim2.fromOffset(10, 10)
        sidebar.Size = UDim2.new(1, -20, 0, 48)
        sideCaption.Visible = false
        navHolder.Position = UDim2.fromOffset(7, 6)
        navHolder.Size = UDim2.new(1, -14, 1, -12)
        navLayout.FillDirection = Enum.FillDirection.Horizontal
        navLayout.Padding = UDim.new(0, 5)
        for _, button in pairs(navButtons) do
            button.Size = UDim2.new(0.25, -4, 1, 0)
            button.TextXAlignment = Enum.TextXAlignment.Center
            button.Text = button.Name:gsub("Button", "")
        end
        sideFoot.Visible = false
        content.Position = UDim2.fromOffset(10, 68)
        content.Size = UDim2.new(1, -20, 1, -78)
        pageTitle.TextSize = 17
        pageArea.Position = UDim2.fromOffset(0, 54)
        pageArea.Size = UDim2.new(1, 0, 1, -54)
        liveDot.Visible = false
        liveText.Visible = false
    else
        sidebar.Position = UDim2.fromOffset(14, 14)
        sidebar.Size = UDim2.new(0, 158, 1, -28)
        sideCaption.Visible = true
        navHolder.Position = UDim2.fromOffset(9, 43)
        navHolder.Size = UDim2.new(1, -18, 0, 184)
        navLayout.FillDirection = Enum.FillDirection.Vertical
        navLayout.Padding = UDim.new(0, 7)
        for _, button in pairs(navButtons) do
            button.Size = UDim2.new(1, 0, 0, 39)
            button.TextXAlignment = Enum.TextXAlignment.Left
            button.Text = "   " .. button.Name:gsub("Button", "")
        end
        sideFoot.Visible = true
        content.Position = UDim2.fromOffset(188, 14)
        content.Size = UDim2.new(1, -202, 1, -28)
        pageTitle.TextSize = 21
        pageArea.Position = UDim2.fromOffset(0, 62)
        pageArea.Size = UDim2.new(1, 0, 1, -62)
        liveDot.Visible = true
        liveText.Visible = true
    end

    -- If the screen is exceptionally small, let the window fit rather than overflow.
    if targetWidth < 300 or targetHeight < 260 then
        main.Size = UDim2.fromOffset(math.max(240, targetWidth), math.max(220, targetHeight))
    end

    if mini.Visible then
        local mSize = mini.AbsoluteSize
        local p = mini.AbsolutePosition
        local x = math.clamp(p.X, safeLeft, math.max(safeLeft, safeRight - mSize.X))
        local y = math.clamp(p.Y, safeTop, math.max(safeTop, safeBottom - mSize.Y))
        mini.Position = UDim2.fromOffset(x, y)
    end
end

local function clampMain()
    local size = main.AbsoluteSize
    local pos = main.AbsolutePosition
    local x = math.clamp(pos.X, safeLeft, math.max(safeLeft, safeRight - size.X))
    local y = math.clamp(pos.Y, safeTop, math.max(safeTop, safeBottom - size.Y))
    main.Position = UDim2.fromOffset(x + size.X / 2, y + size.Y / 2)
end

-- Drag only from the dedicated header surface; button touches cannot drag the window.
local dragging = false
local dragInput = nil
local dragStart = nil
local startPosition = nil
local dragMoved = false

dragHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragMoved = false
        dragInput = input
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if not dragging then return end
    local isMouseMove = dragInput and dragInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement
    local isTouchMove = dragInput and dragInput.UserInputType == Enum.UserInputType.Touch and input == dragInput
    if isMouseMove or isTouchMove then
        local delta = input.Position - dragStart
        if delta.Magnitude > 3 then dragMoved = true end
        if dragMoved then
            main.Position = UDim2.fromOffset(startPosition.X.Offset + delta.X, startPosition.Y.Offset + delta.Y)
            clampMain()
        end
    end
end)

local function finishDrag(input)
    if not dragging then return end
    if input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
        dragInput = nil
    end
end

UIS.InputEnded:Connect(finishDrag)

-- Mini icon drag/tap uses its own input object; unrelated touches do not cancel it.
local miniDragging = false
local miniInput = nil
local miniStart = nil
local miniStartPosition = nil
local miniMoved = false

mini.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        miniDragging = true
        miniInput = input
        miniStart = input.Position
        miniStartPosition = mini.Position
        miniMoved = false
    end
end)

UIS.InputChanged:Connect(function(input)
    if not miniDragging then return end
    local mouseMove = miniInput and miniInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement
    local touchMove = miniInput and miniInput.UserInputType == Enum.UserInputType.Touch and input == miniInput
    if mouseMove or touchMove then
        local delta = input.Position - miniStart
        if delta.Magnitude > 6 then miniMoved = true end
        if miniMoved then
            mini.Position = UDim2.fromOffset(miniStartPosition.X.Offset + delta.X, miniStartPosition.Y.Offset + delta.Y)
            local size = mini.AbsoluteSize
            local p = mini.AbsolutePosition
            local x = math.clamp(p.X, safeLeft, math.max(safeLeft, safeRight - size.X))
            local y = math.clamp(p.Y, safeTop, math.max(safeTop, safeBottom - size.Y))
            mini.Position = UDim2.fromOffset(x, y)
        end
    end
end)

UIS.InputEnded:Connect(function(input)
    if miniDragging and (input == miniInput or input.UserInputType == Enum.UserInputType.MouseButton1) then
        miniDragging = false
        miniInput = nil
        if not miniMoved then
            mini.Visible = false
            main.Visible = true
            applyLayout()
        end
    end
end)

minimize.Activated:Connect(function()
    main.Visible = false
    mini.Visible = true
    applyLayout()
end)

close.Activated:Connect(function()
    gui:Destroy()
end)

-- Rebind viewport listener when Roblox replaces CurrentCamera.
local viewportConnection
local function bindCamera()
    if viewportConnection then viewportConnection:Disconnect() end
    local camera = workspace.CurrentCamera
    if camera then
        applyLayout()
        viewportConnection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(applyLayout)
    end
end
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(bindCamera)

-- Refresh visible stat values only. No remote calls or gameplay actions.
task.spawn(function()
    while gui.Parent do
        if activePage == "Home" then refreshStats() end
        task.wait(1)
    end
end)

bindCamera()
setPage("Home")
applyLayout()

print("[RAVIX] V0.9.1 UI rebuild loaded")

-- Loader integrity marker: keep this as the final source line.
-- RAVIX_BUILD_END_V09_1
