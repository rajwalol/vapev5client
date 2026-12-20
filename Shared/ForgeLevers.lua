-- Script path: game:GetService("ReplicatedStorage").Shared.ForgeLevers
-- Decompile time: 4.34 ms

local v1 = {KEY = "forge_levers", RANGE = 10, ORDER = table.freeze({"autoCollect", "forgeOverdrive"})}
local u8 = {}
u8[1] = (Vector3.new(2, 1, 1))
u8[2] = (Vector3.new(2, 1, 2))
u8[3] = (Vector3.new(2, 0, 0))
u8[4] = (Vector3.new(1, 0, 0))
u8[5] = (Vector3.new(1, 0, -1))

function v1.sites(a1, a2, a3) -- Line: 22; upvalues: u8 (val); types: a1: vector, a2: vector, a3: function
    local v1, v2, v3
    local v4 = Vector3.new(a2.Z, 0, -a2.X)

    for i, j in u8 do
        v3 = a1 + a2 * j.Z + Vector3.new(0, 1, 0) * j.Y
        v1 = a3(v3 + v4 * j.X)
        v2 = a3(v3 - v4 * j.X)

        if v1 and v2 and v1.Y == v2.Y then
            return v1, v2
        end
    end

    return nil, nil
end

function v1.remoteShare(a1, a2) -- Line: 36; types: a1: vector, a2: number
    local v1 = true

    if not (a1.Y <= -2) then
        v1 = true

        if not (5 <= a1.Y) then
            local v2 = a1.X * a1.X + a1.Z * a1.Z
            v1 = a2 * a2 < v2
        end
    end

    return v1
end

function v1.localShare(a1, a2) -- Line: 42; types: a1: number, a2: number?
    return (math.max(0, a1 - (a2 or 0)))
end

return table.freeze(v1)