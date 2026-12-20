-- Script path: game:GetService("ReplicatedStorage").Shared.PixelArt.ArmorSlots
-- Decompile time: 3.37 ms

local v1
require(script.Parent.ProjectileIcons)

local function image(a1) -- Line: 19; types: a1: string
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = {}

    for i = 1, 16 do
        v8[i] = (table.create(16, ""))
    end

    local v9 = {}

    for j, k, n, m, i5 in a1:gmatch("(%d+),(%d+),(%d+),(%d+),(%x+)") do
        v1 = tonumber(j)
        v2 = tonumber(k)
        v3 = tonumber(n)
        v4 = tonumber(m)
        v5 = v2 + v4 - 1

        for i6 = v2, v5 do
            v6 = v1 + v3 - 1

            for i7 = v1, v6 do
                v7 = v8[i6 + 1]
                v7[i7 + 1] = i5
            end
        end

        table.insert(
            v9,
            {v1, v2, v3, v4, i5}
        )
    end

    return {main = "", rows = v8, rects = v9}
end

local v2 = {}

for i, j in {
    armor_empty_helmet = "5,3,6,1,4f544c 4,4,1,2,4f544c 11,4,1,2,4f544c 3,6,1,4,4f544c 12,6,1,4,4f544c 5,7,2,1,4f544c 9,7,2,1,4f544c 4,10,1,1,4f544c 11,10,1,1,4f544c 5,11,1,1,4f544c 10,11,1,1,4f544c 6,12,4,1,4f544c",
    armor_empty_chest = "6,1,4,1,4f544c 4,2,2,1,4f544c 10,2,2,1,4f544c 3,3,2,1,4f544c 11,3,2,1,4f544c 2,4,1,2,4f544c 4,4,1,1,4f544c 11,4,1,1,4f544c 13,4,1,2,4f544c 5,5,1,1,4f544c 10,5,1,1,4f544c 1,6,1,2,4f544c 6,6,1,1,4f544c 9,6,1,1,4f544c 14,6,1,2,4f544c 3,7,1,1,4f544c 5,7,2,1,4f544c 9,7,2,1,4f544c 12,7,1,1,4f544c 2,8,2,1,4f544c 6,8,1,1,4f544c 9,8,1,1,4f544c 12,8,2,1,4f544c 3,9,1,3,4f544c 5,9,2,1,4f544c 9,9,2,1,4f544c 12,9,1,3,4f544c 6,10,1,1,4f544c 9,10,1,1,4f544c 5,11,1,1,4f544c 10,11,1,1,4f544c 2,12,1,2,4f544c 5,12,6,1,4f544c 13,12,1,2,4f544c 5,13,1,1,4f544c 10,13,1,1,4f544c 2,14,3,1,4f544c 11,14,3,1,4f544c",
    armor_empty_legs = "5,2,6,1,4f544c 4,3,1,1,4f544c 11,3,1,1,4f544c 4,4,8,1,4f544c 4,5,1,1,4f544c 11,5,1,1,4f544c 3,6,1,5,4f544c 6,6,4,1,4f544c 12,6,1,5,4f544c 7,7,2,2,4f544c 7,9,1,1,4f544c 9,9,1,2,4f544c 6,10,1,1,4f544c 3,11,4,1,4f544c 9,11,4,1,4f544c 3,12,1,1,4f544c 6,12,1,1,4f544c 9,12,1,1,4f544c 12,12,1,1,4f544c 3,13,3,1,4f544c 10,13,3,1,4f544c",
    armor_empty_boots = "3,4,4,1,4f544c 9,4,4,1,4f544c 3,5,1,1,4f544c 7,5,2,1,4f544c 12,5,1,1,4f544c 4,6,8,1,4f544c 4,7,1,1,4f544c 7,7,2,4,4f544c 11,7,1,1,4f544c 3,8,2,1,4f544c 11,8,2,1,4f544c 2,9,1,2,4f544c 5,9,1,1,4f544c 10,9,1,1,4f544c 13,9,1,2,4f544c 2,11,5,1,4f544c 9,11,5,1,4f544c",
} do
    v1 = "icon_" .. i
    v2[v1] = (image(j))
end

return table.freeze(v2)