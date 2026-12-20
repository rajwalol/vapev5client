-- Script path: game:GetService("ReplicatedStorage").Shared.PartySlots
-- Decompile time: 4.03 ms

local u0 = {MAX = 4}

function u0.build(a1, a2, a3, a4)
    -- Line: 23
    -- upvalues: u0 (val)
    -- types: a1: table?, a2: number?, a3: number, a4: number?
    local v1 = math.max(1, a4 or u0.MAX)
    local v2 = {}
    local v3 = if not a1 or not (#a1 > 0) then {a3} else a1
    local v4 = false

    if a1 ~= nil then
        v4 = #a1 > 1
    end

    local v5 = nil
    local v6 = nil

    for i, j in v3, v5, v6 do
        if v1 <= #v2 then
            break
        end

        table.insert(
            v2,
            {kind = "member", userId = j, leader = v4 and j == a2, me = j == v7}
        )
    end

    while #v2 < v1 do
        table.insert(
            v2,
            {kind = "open", leader = false, me = false}
        )
    end

    return v2
end

function u0.headshot(a1) -- Line: 46; types: a1: number?
    if type(a1) == "number" and not (a1 <= 0) then
        return (("rbxthumb://type=AvatarHeadShot&id=%*&w=150&h=150"):format(a1))
    end

    return ""
end

return table.freeze(u0)