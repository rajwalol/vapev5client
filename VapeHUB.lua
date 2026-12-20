local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VapeHUB = ReplicatedStorage:WaitForChild("VapeHUB")
local SettingsMenu = require(VapeHUB:WaitForChild("UI"):WaitForChild("SettingsMenu"))

local menu = SettingsMenu.mount()

return menu