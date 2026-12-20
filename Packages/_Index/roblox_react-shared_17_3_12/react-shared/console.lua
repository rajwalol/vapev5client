-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].console
-- Decompile time: 1.28 ms

local Parent = script.Parent
local Parent_2 = Parent.Parent
local ReactGlobals = require(Parent_2.ReactGlobals)
local console = require(Parent_2.LuauPolyfill).console
local consoleWithStackDev = require(Parent.consoleWithStackDev)

if ReactGlobals.__DEV__ then
    return (setmetatable(
        {warn = consoleWithStackDev.warn, error = consoleWithStackDev.error},
        {__index = console}
    ))
end

return console