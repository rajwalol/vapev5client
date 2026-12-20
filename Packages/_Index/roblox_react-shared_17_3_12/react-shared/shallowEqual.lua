-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].shallowEqual
-- Decompile time: 1.84 ms

local objectIs = require(script.Parent.objectIs)
return function(a1, a2) -- Line: 18; upvalues: objectIs (val)
    if objectIs(a1, a2) then
        return true
    end

    if typeof(a1) == "table" and a1 ~= nil and typeof(a2) == "table" and a2 ~= nil then
        for i, j in a1 do
            if not objectIs(a2[i], j) then
                return false
            end
        end

        for k, n in a2 do
            if not objectIs(a1[k], n) then
                return false
            end
        end

        return true
    end

    return false
end