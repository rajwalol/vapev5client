-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"]["Symbol.roblox"]
-- Decompile time: 1.67 ms

return {
    named = function(a1) -- Line: 30
        assert(type(a1) == "string", "Symbols must be created using a string name!")

        local v1 = newproxy(true)
        local u17 = string.format("Symbol(%s)", a1)
        local v2 = getmetatable(v1)

        function v2.__tostring() -- Line: 37; upvalues: u17 (val)
            return u17
        end

        return v1
    end,
}