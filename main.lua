
-- RAVIX | AOTR UI Framework
-- Version 0.1

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "Ravix"
gui.ResetOnSpawn = false

local parent = player:WaitForChild("PlayerGui")
gui.Parent = parent

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(320, 240)
main.Position = UDim2.new(0.5, -160, 0.5, -120)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 23)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 48)
title.BackgroundColor3 = Color3.fromRGB(145, 25, 35)
title.Text = "RAVIX"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.Parent = main

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = title

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -20, 0, 70)
info.Position = UDim2.fromOffset(10, 65)
info.BackgroundTransparency = 1
info.Text = "AOTR UI Framework\nWelcome to Ravix!"
info.TextColor3 = Color3.fromRGB(230, 230, 230)
info.TextSize = 16
info.Font = Enum.Font.Gotham
info.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(110, 35)
close.Position = UDim2.new(0.5, -55, 1, -50)
close.BackgroundColor3 = Color3.fromRGB(145, 25, 35)
close.Text = "Close"
close.TextColor3 = Color3.new(1, 1, 1)
close.Font = Enum.Font.GothamBold
close.TextSize = 14
close.Parent = main

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)
