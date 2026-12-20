-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"]["ConsolePatchingDev.roblox"]
-- Decompile time: 4.70 ms

local Parent_2 = script.Parent.Parent
local ReactGlobals = require(Parent_2.ReactGlobals)
local u11 = require(script.Parent.console)
local u12 = 0
local u13 = nil
local u14 = nil
local u15 = nil
local u16 = nil
local u17 = nil
local u18 = nil
local u19 = nil

local function u20() -- Line: 34
end

return {
    disabledLog = u20,
    disableLogs = function()
        -- Line: 43
        -- upvalues: ReactGlobals (val), u12 (ref), u13 (ref), u11 (val), u14 (ref), u15 (ref), u16 (ref), u17 (ref)
        -- upvalues: u18 (ref), u19 (ref), u20 (val)
        if ReactGlobals.__DEV__ then
            if u12 == 0 then
                u13 = u11.log
                u14 = u11.info
                u15 = u11.warn
                u16 = u11.error
                u17 = u11.group
                u18 = u11.groupCollapsed
                u19 = u11.groupEnd
                u11.info = u20
                u11.log = u20
                u11.warn = u20
                u11.error = u20
                u11.group = u20
                u11.groupCollapsed = u20
                u11.groupEnd = u20
            end

            u12 = u12 + 1
        end
    end,
    reenableLogs = function()
        -- Line: 67
        -- upvalues: ReactGlobals (val), u12 (ref), u11 (val), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u17 (ref)
        -- upvalues: u18 (ref), u19 (ref)
        if ReactGlobals.__DEV__ then
            u12 = u12 - 1

            if u12 == 0 then
                u11.log = u13
                u11.info = u14
                u11.warn = u15
                u11.error = u16
                u11.group = u17
                u11.groupCollapsed = u18
                u11.groupEnd = u19
            end

            if u12 < 0 then
                u11.error("disabledDepth fell below zero. This is a bug in React. Please file an issue.")
            end
        end
    end,
}