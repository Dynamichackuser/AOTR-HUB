--[[
    RAVIX V1.0.0
    Fluent UI Edition
    AOTR read-only companion
]]

-- Load pinned Fluent UI 1.1.0
local FluentURL =
	"https://github.com/dawid-scripts/Fluent/releases/download/1.1.0/main.lua"

local success, Fluent = pcall(function()
	return loadstring(game:HttpGet(FluentURL, true))()
end)

if not success or not Fluent then
	warn("[RAVIX] Failed to load Fluent UI: " .. tostring(Fluent))
	return
end

-- Services
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove previous RAVIX custom UI and mobile toggle button
for _, name in ipairs({ "Ravix", "RAVIX_MobileToggle" }) do
	local old = playerGui:FindFirstChild(name)
	if old then
		old:Destroy()
	end
end

-- Safe cleanup of previous Fluent window/instance
if getgenv then
	if getgenv().RAVIX_Window then
		pcall(function()
			getgenv().RAVIX_Window:Destroy()
		end)
		getgenv().RAVIX_Window = nil
	end
	if getgenv().RAVIX_Fluent then
		pcall(function()
			getgenv().RAVIX_Fluent:Destroy()
		end)
		getgenv().RAVIX_Fluent = nil
	end
end

-- Window
local Window = Fluent:CreateWindow({
	Title = "RAVIX",
	SubTitle = "AOTR Companion | V1.0.0",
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

-- Compact draggable mobile toggle button ("R")
local toggleGui = Instance.new("ScreenGui")
toggleGui.Name = "RAVIX_MobileToggle"
toggleGui.ResetOnSpawn = false
toggleGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
toggleGui.Parent = playerGui

local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "LogoButton"
toggleBtn.Size = UDim2.fromOffset(42, 42)
toggleBtn.Position = UDim2.new(0, 14, 0.5, -21)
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
	Home = Window:AddTab({
		Title = "Home",
		Icon = "home",
	}),
	Farm = Window:AddTab({
		Title = "Farm",
		Icon = "layers",
	}),
	PlayerStats = Window:AddTab({
		Title = "Player Stats",
		Icon = "bar-chart-2",
	}),
	Settings = Window:AddTab({
		Title = "Settings",
		Icon = "settings",
	}),
}

-- Read-only stat paths confirmed from the working V0.9.1 build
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
	local formatted = formatStats(stats)

	if StatsDisplay then
		StatsDisplay:SetDesc(formatted)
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

-- HOME
Tabs.Home:AddParagraph({
	Title = "Welcome to RAVIX",
	Content =
		"AOTR companion interface.\n" ..
		"Read-only player information.",
})

Tabs.Home:AddParagraph({
	Title = "Build Information",
	Content = "RAVIX V1.0.0 | Fluent UI Edition",
})

-- FARM
Tabs.Farm:AddParagraph({
	Title = "Farm Workspace",
	Content =
		"This section is reserved for future permitted " ..
		"interface tools.\n\nNo gameplay automation is included.",
})

-- PLAYER STATS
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

-- SETTINGS
Tabs.Settings:AddParagraph({
	Title = "RAVIX Settings",
	Content = "Configure the companion interface.",
})

Tabs.Settings:AddParagraph({
	Title = "About",
	Content =
		"RAVIX V1.0.0\n" ..
		"Interface: Fluent UI 1.1.0\n" ..
		"Game: Attack on Titan Revolution",
})

-- Select Home
Window:SelectTab(1)
showStats(false)

Fluent:Notify({
	Title = "RAVIX",
	Content = "RAVIX V1.0.0 loaded successfully.",
	Duration = 5,
})

print("[RAVIX] V1.0.0 Fluent UI loaded")
