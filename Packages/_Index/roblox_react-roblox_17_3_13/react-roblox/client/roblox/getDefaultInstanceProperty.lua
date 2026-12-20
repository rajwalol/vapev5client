-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-roblox@17.3.13"]["react-roblox"].client.roblox.getDefaultInstanceProperty
-- Decompile time: 5.67 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local u12 = require(Parent_4.Shared).Symbol.named("Nil")
local u13 = {}

local function tryPropertyName(a1, a2) -- Line: 33
    return a1[a2]
end

return function(a1, a2) -- Line: 37; upvalues: u13 (val), u12 (val), tryPropertyName (val)
    local err, success, v1
    local v2 = u13[a1]

    if not v2 then
        v2 = {}
        u13[a1] = v2
        v1 = Instance.new(a1)
        success, err = pcall(tryPropertyName, v1, a2)

        v1:Destroy()

        if success then
            if err == nil then
                v2[a2] = u12
                return success, err
            end

            v2[a2] = err
        end

        return success, err
    end

    v1 = v2[a2]

    if v1 == u12 then
        return true, nil
    end

    if v1 ~= nil then
        return true, v1
    end

    v1 = Instance.new(a1)
    success, err = pcall(tryPropertyName, v1, a2)

    v1:Destroy()

    if success then
        if err == nil then
            v2[a2] = u12
            return success, err
        end

        v2[a2] = err
    end

    return success, err
end