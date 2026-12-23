--[[
    RAVIX V1.0.1
    Fluent UI Edition
    AOTR read-only companion
]]

local VERSION = "V1.0.1"
local FluentURL =
	"https://github.com/dawid-scripts/Fluent/releases/download/1.1.0/main.lua"

local success, Fluent = pcall(function()
	return loadstring(game:HttpGet(FluentURL, true))()
end)

if not success or not Fluent then
	warn("[RAVIX] Failed to load Fluent UI: " .. tostring(Fluent))
	return
end

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Cleanup previous custom GUIs
for _, name in ipairs({ "Ravix", "RAVIX_MobileToggle" }) do
	local old = playerGui:FindFirstChild(name)
	if old then
		old:Destroy()
	end
end

-- Cleanup previous Fluent state safely
if getgenv then
	for _, key in ipairs({ "RAVIX_Window", "RAVIX_Fluent" }) do
		if getgenv()[key] then
			pcall(function()
				getgenv()[key]:Destroy()
			end)
			getgenv()[key] = nil
		end
	end
end

local Window = Fluent:CreateWindow({
	Title = "RAVIX",
	SubTitle = "AOTR Companion | " .. VERSION,
	TabWidth = 140,
	Size = UDim2.fromOffset(540, 430),
	Acrylic = false,
	Theme = "Dark",
	MinimizeKey = Enum.KeyCode.LeftControl,
})

if getgenv then
	getgenv().RAVIX_Window = Window
	getgenv().RAVIX_Fluent = Fluent
end

-- Compact draggable mobile toggle ("R")
local toggleGui = Instance.new("ScreenGui")
toggleGui.Name = "RAVIX_MobileToggle"
toggleGui.ResetOnSpawn = false
toggleGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
toggleGui.Parent = playerGui

local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "LogoButton"
toggleBtn.Size = UDim2.fromOffset(44, 44)
toggleBtn.Position = UDim2.new(0, 14, 0.5, -22)
toggleBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
toggleBtn.BorderSizePixel = 0
toggleBtn.Text = "R"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 20
toggleBtn.AutoButtonColor = true
toggleBtn.Active = true
toggleBtn.Draggable = true
toggleBtn.Parent = toggleGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = toggleBtn

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(90, 90, 105)
stroke.Thickness = 1.5
stroke.Parent = toggleBtn

toggleBtn.MouseButton1Click:Connect(function()
	if Window and Window.Minimize then
		pcall(function()
			Window:Minimize()
		end)
	end
end)

local Tabs = {
	Home = Window:AddTab({ Title = "Home", Icon = "home" }),
	Farm = Window:AddTab({ Title = "Farm", Icon = "layers" }),
	PlayerStats = Window:AddTab({ Title = "Player Stats", Icon = "bar-chart-2" }),
	Settings = Window:AddTab({ Title = "Settings", Icon = "settings" }),
}

local STAT_PATHS = {
	Level = "Interface.Gear_Up.HUD.Level.Title",
	Gold = "Interface.Topbar.Main.Currencies.Gold.Amount",
	Gems = "Interface.Topbar.Main.Currencies.Gems.Amount",
}

local function findPath(root, path)
	local current = root
	for segment in string.gmatch(path, "[^%.]+") do
		if not current then
			return nil
		end
		current = current:FindFirstChild(segment)
	end
	return current
end

local function readStat(path)
	local item = findPath(playerGui, path)
	if item and (item:IsA("TextLabel") or item:IsA("TextButton")) then
		local value = tostring(item.Text or "")
		if value ~= "" then
			return value
		end
	end
	return "Not visible"
end

local function getStats()
	return {
		Level = readStat(STAT_PATHS.Level),
		Gold = readStat(STAT_PATHS.Gold),
		Gems = readStat(STAT_PATHS.Gems),
	}
end

local StatsDisplay

local function formatStats(stats)
	return "Gold: " .. stats.Gold .. "\nGems: " .. stats.Gems .. "\nLevel: " .. stats.Level
end

local function showStats(notifyUser)
	local stats = getStats()
	if StatsDisplay then
		StatsDisplay:SetDesc(formatStats(stats))
	end
	if notifyUser then
		Fluent:Notify({
			Title = "RAVIX | Player Stats",
			Content =
				"Level: " .. stats.Level ..
				"\nGold: " .. stats.Gold ..
				"\nGems: " .. stats.Gems,
			Duration = 8,
		})
	end
end

Tabs.Home:AddParagraph({
	Title = "Welcome to RAVIX",
	Content = "AOTR companion interface.\nRead-only player information.",
})

Tabs.Home:AddParagraph({
	Title = "Build Information",
	Content = "RAVIX " .. VERSION .. " | Fluent UI Edition",
})

Tabs.Farm:AddParagraph({
	Title = "Farm Workspace",
	Content = "This section is reserved for future permitted interface tools.\n\nNo gameplay automation is included.",
})

StatsDisplay = Tabs.PlayerStats:AddParagraph({
	Title = "Balances & Level",
	Content = "Gold: Not checked\nGems: Not checked\nLevel: Not checked",
})

Tabs.PlayerStats:AddButton({
	Title = "Refresh Player Stats",
	Description = "Read current Level, Gold and Gems",
	Callback = function()
		showStats(true)
	end,
})

Tabs.Settings:AddParagraph({
	Title = "RAVIX Settings",
	Content = "Configure the companion interface.",
})

Tabs.Settings:AddParagraph({
	Title = "About",
	Content =
		"RAVIX " .. VERSION ..
		"\nInterface: Fluent UI 1.1.0" ..
		"\nGame: Attack on Titan Revolution",
})

Window:SelectTab(1)
showStats(false)

Fluent:Notify({
	Title = "RAVIX",
	Content = "RAVIX " .. VERSION .. " loaded successfully.",
	Duration = 5,
})

print("[RAVIX] " .. VERSION .. " Fluent UI loaded")
