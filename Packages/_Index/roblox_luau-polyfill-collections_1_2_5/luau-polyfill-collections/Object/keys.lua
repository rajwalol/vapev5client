-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Object.keys
-- Decompile time: 3.36 ms

local Parent = script.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent.Parent.Parent
local u8 = require(Parent_2.Set)

require(Parent_3.ES7Types)

local u16 = require(Parent_3.InstanceOf)

return function(a1) -- Line: 12; upvalues: u16 (val), u8 (val)
    if a1 == nil then
        error("cannot extract keys from a nil value")
    end

    local v1 = typeof(a1)
    local v2 = nil

    if v1 == "table" then
        v2 = {}

        if u16(a1, u8) then
            return v2
        end

        for k in pairs(a1) do
            table.insert(v2, k)
        end

        return v2
    end

    if v1 == "string" then
        local v3 = a1:len()
        v2 = table.create(v3)

        for i = 1, v3 do
            v2[i] = (tostring(i))
        end
    end

    return v2
end