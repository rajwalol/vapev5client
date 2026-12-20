-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].WeakMap
-- Decompile time: 1.91 ms

local Parent_2 = script.Parent.Parent
require(Parent_2.ES7Types)

local u7 = {}
u7.__index = u7

function u7.new() -- Line: 23; upvalues: u7 (val)
    return (setmetatable(
        {
            _weakMap = setmetatable(
                {},
                {__mode = "k"}
            ),
        },
        u7
    ))
end

function u7.get(a1, a2) -- Line: 28
    return a1._weakMap[a2]
end

function u7.set(a1, a2, a3) -- Line: 32
    a1._weakMap[a2] = a3
    return a1
end

function u7.has(a1, a2) -- Line: 37
    return a1._weakMap[a2] ~= nil
end

return u7