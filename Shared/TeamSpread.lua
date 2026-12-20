-- Script path: game:GetService("ReplicatedStorage").Shared.TeamSpread
-- Decompile time: 1.75 ms

local v1 = {}
local u1 = {[8] = {1, 5, 3, 7, 2, 6, 4, 8}, [4] = {1, 3, 2, 4}, [2] = {1, 2}, {1}}

function v1.order(a1, a2) -- Line: 20; upvalues: u1 (val); types: a1: number, a2: number
    local v1 = u1[a1]

    if not v1 then
        return {}
    end

    return table.move(
        v1,
        1,
        math.min(#v1, (math.max(0, a2))),
        1,
        {}
    )
end

return table.freeze(v1)