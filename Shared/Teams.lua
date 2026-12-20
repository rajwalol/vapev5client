-- Script path: game:GetService("ReplicatedStorage").Shared.Teams
-- Decompile time: 3.32 ms

local u0 = {}
local v1 = {id = "Red", name = "Red", letter = "R", color = Color3.fromRGB(224, 52, 52)}
local v2 = {id = "Blue", name = "Blue", letter = "B", color = Color3.fromRGB(52, 84, 230)}
local v3 = {id = "Green", name = "Green", letter = "G", color = Color3.fromRGB(74, 196, 60)}
local v4 = {id = "Yellow", name = "Yellow", letter = "Y", color = Color3.fromRGB(246, 214, 52)}
local v5 = {id = "Aqua", name = "Aqua", letter = "A", color = Color3.fromRGB(56, 210, 220)}
local v6 = {id = "White", name = "White", letter = "W", color = Color3.fromRGB(238, 238, 238)}
local v7 = {id = "Pink", name = "Pink", letter = "P", color = Color3.fromRGB(246, 128, 196)}
local v8 = {id = "Gray", name = "Gray", letter = "S", color = Color3.fromRGB(110, 110, 116)}
u0[1] = v1
u0[2] = v2
u0[3] = v3
u0[4] = v4
u0[5] = v5
u0[6] = v6
u0[7] = v7
u0[8] = v8
local u49 = {}

for i, j in u0 do
    table.freeze(j)

    u49[j.id] = j
end

return table.freeze({
    ALL = table.freeze(u0),
    get = function(a1) -- Line: 32; upvalues: u49 (val); types: a1: string
        return u49[a1]
    end,
    first = function(a1) -- Line: 37; upvalues: u0 (val); types: a1: number
        return table.move(
            u0,
            1,
            a1,
            1,
            {}
        )
    end,
})