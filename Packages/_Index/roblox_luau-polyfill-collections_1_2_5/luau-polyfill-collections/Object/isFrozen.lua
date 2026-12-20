-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Object.isFrozen
-- Decompile time: 1.49 ms

local __DEV__ = _G.__DEV__
local Parent_3 = script.Parent.Parent.Parent

require(Parent_3.ES7Types)

return function(a1) -- Line: 10; upvalues: __DEV__ (val)
    if __DEV__ then
        print("Luau now has a direct table.isfrozen call that can save the overhead of this library function call")
    end

    return table.isfrozen(a1)
end