-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].consoleWithStackDev
-- Decompile time: 4.32 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local console = LuauPolyfill.console
local Array = LuauPolyfill.Array
local u16 = require(script.Parent.ReactSharedInternals)
local printWarning = nil
local v1 = {
    warn = function(a1, ...) -- Line: 26; upvalues: ReactGlobals (val), printWarning (ref)
        if ReactGlobals.__DEV__ then
            printWarning(
                "warn",
                a1,
                {...}
            )
        end
    end,
    error = function(a1, ...) -- Line: 31; upvalues: ReactGlobals (val), printWarning (ref)
        if ReactGlobals.__DEV__ then
            printWarning(
                "error",
                a1,
                {...}
            )
        end
    end,
}

function printWarning(a1, a2, a3) -- Line: 37; upvalues: ReactGlobals (val), u16 (val), Array (val), console (val)
    if ReactGlobals.__DEV__ then
        local v1 = u16.ReactDebugCurrentFrame.getStackAddendum()

        if v1 ~= "" then
            a2 = a2 .. "%s"
            a3 = Array.slice(a3, 1)

            table.insert(a3, v1)
        end

        v1 = Array.map(a3, tostring)
        table.insert(v1, 1, "Warning: " .. a2)
        console[a1](unpack(v1))
    end
end

return v1