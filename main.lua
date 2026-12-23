--[[
    RAVIX V1.0.0
    Fluent UI Edition
    AOTR read-only companion
    Original Lua source: MahmutHub
]]

-- Load pinned Fluent UI 1.1.0
local FluentURL =
	"https://github.com/dawid-scripts/Fluent/releases/download/1.1.0/main.lua"

local success, Fluent = pcall(function()
	return loadstring(game:HttpGet(FluentURL))()
end)

if not success or not Fluent then
	warn("[RAVIX] Failed to load Fluent UI: " .. tostring(Fluent))
	return
end

-- Services
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove previous RAVIX custom UI
local oldUI = playerGui:FindFirstChild("Ravix")
if oldUI then
	oldUI:Destroy()
end

-- Remove previous Fluent instance, if present
if getgenv then
	if getgenv().RAVIX_Window then
		pcall(function()
			getgenv().RAVIX_Window:Destroy()
		end)
		getgenv().RAVIX_Window = nil
	elseif getgenv().RAVIX_Fluent then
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

local Tabs = {
	Home = Window:AddTab({
		Title = "Home",
		Icon = "home",
	}),
	Farm = Window:AddTab({
		Title = "Farm",
		Icon = "layers",
	}),
	Quests = Window:AddTab({
		Title = "Quests",
		Icon = "scroll",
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

	if item and (
		item:IsA("TextLabel")
		or item:IsA("TextButton")
	) then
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

local LiveStatsEnabled = true
local HomeCurrenciesDisplay

local function formatHomeBalances(stats)
	return "Gold: " .. stats.Gold .. "\nGems: " .. stats.Gems .. "\nLevel: " .. stats.Level
end

local function showStats(notifyUser)
	if not LiveStatsEnabled then
		if notifyUser then
			Fluent:Notify({
				Title = "RAVIX",
				Content = "Live stats are disabled in Settings.",
				Duration = 4,
			})
		end
		return
	end

	local stats = getStats()
	local homeText = formatHomeBalances(stats)

	if HomeCurrenciesDisplay then
		HomeCurrenciesDisplay:SetDesc(homeText)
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

HomeCurrenciesDisplay = Tabs.Home:AddParagraph({
	Title = "Balances & Level",
	Content = "Gold: Not checked\nGems: Not checked\nLevel: Not checked",
})

Tabs.Home:AddButton({
	Title = "Refresh Player Stats",
	Description = "Read current Level, Gold and Gems",
	Callback = function()
		showStats(true)
	end,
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

-- QUESTS
Tabs.Quests:AddParagraph({
	Title = "Quest Workspace",
	Content =
		"Quest information workspace.\n\n" ..
		"No quest actions or gameplay inputs are triggered.",
})

-- SETTINGS
Tabs.Settings:AddParagraph({
	Title = "RAVIX Settings",
	Content = "Configure the companion interface.",
})

Tabs.Settings:AddToggle("LiveStats", {
	Title = "Live Stats",
	Description = "Allow player stat readings",
	Default = true,
	Callback = function(value)
		LiveStatsEnabled = value
	end,
})

Tabs.Settings:AddButton({
	Title = "Refresh Stats",
	Description = "Read Level, Gold and Gems",
	Callback = function()
		showStats(true)
	end,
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
