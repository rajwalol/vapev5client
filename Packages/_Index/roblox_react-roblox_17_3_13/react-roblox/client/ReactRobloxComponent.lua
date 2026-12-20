-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-roblox@17.3.13"]["react-roblox"].client.ReactRobloxComponent
-- Decompile time: 3.60 ms

local Parent_3 = script.Parent.Parent.Parent
local Object = require(Parent_3.LuauPolyfill).Object
local RobloxComponentProps = require(script.Parent.roblox.RobloxComponentProps)

require(script.Parent["ReactRobloxHostTypes.roblox"])

return {
    setInitialProperties = RobloxComponentProps.setInitialProperties,
    diffProperties = function(a1, a2, a3, a4, a5) -- Line: 32; upvalues: Object (val); types: a2: string, a3: table, a4: table
        local v1
        local v2 = nil
        local v3 = nil
        local v4 = nil
        local v5, v6 = a4, a3

        for i, j in a3, v3, v4 do
            if v5[i] == nil then
                v2 = v2 or table.create(2)
                table.insert(v2, i)
                table.insert(v2, Object.None)
            end
        end

        v3 = nil
        v4 = nil

        for k, n in v5, v3, v4 do
            v1 = if v6 == nil then nil else v6[k]

            if n ~= v1 then
                v2 = v2 or table.create(2)
                table.insert(v2, k)
                table.insert(v2, n)
            end
        end

        return v2
    end,
    updateProperties = RobloxComponentProps.updateProperties,
    cleanupHostComponent = RobloxComponentProps.cleanupHostComponent,
}