-- Script path: game:GetService("ReplicatedStorage").Shared.KitRotation
-- Decompile time: 5.95 ms

local u0 = {}
u0.POOL = table.freeze({"kit_archer", "kit_builder", "kit_miner", "kit_medic", "kit_pyro", "kit_reaper"})
u0.WEEKLY_COUNT = 2
u0.RENTAL_MATCHES = 3
u0.LEGACY_TS_CUTOFF = 1000000

function u0.weeklyKits(a1) -- Line: 24; upvalues: u0 (val); types: a1: number
    local v1 = table.clone(u0.POOL)
    local v2 = Random.new(a1 * 4099 + 17)
    local v3 = {}

    for i = 1, (math.min(u0.WEEKLY_COUNT, #v1)) do
        table.insert(v3, (table.remove(v1, (v2:NextInteger(1, #v1)))))
    end

    return v3
end

function u0.isWeeklyFree(a1, a2) -- Line: 35; upvalues: u0 (val); types: a1: string, a2: number
    for i, j in u0.weeklyKits(a2) do
        if j == a1 then
            return true
        end
    end

    return false
end

function u0.rentalLeft(a1, a2, a3) -- Line: 46; upvalues: u0 (val); types: a1: string, a2: table?, a3: number?
    if not a2 then
        return 0
    end

    local v1 = a2[a1]

    if type(v1) == "number" and not (v1 <= 0) then
        if not (u0.LEGACY_TS_CUTOFF <= v1) then
            return (math.floor(v1))
        end

        if (a3 or os.time()) < v1 then
            return u0.RENTAL_MATCHES
        end

        return 0
    end

    return 0
end

function u0.consumeMatch(a1, a2, a3) -- Line: 62; upvalues: u0 (val); types: a1: string, a2: table?, a3: number?
    if not a2 then
        return 0, false
    end

    local v1 = u0.rentalLeft(a1, a2, a3)

    if v1 <= 0 then
        a2[a1] = nil
        return 0, false
    end

    local v2 = v1 - 1

    if v2 <= 0 then
        a2[a1] = nil
        return 0, true
    end

    a2[a1] = v2

    return v2, false
end

function u0.isUsable(a1, a2, a3, a4, a5)
    -- Line: 81
    -- upvalues: u0 (val)
    -- types: a1: string, a2: table?, a3: table?, a4: number, a5: number?
    if a1 == "kit_none" then
        return true, "free"
    end

    if a2 and a2[a1] then
        return true, "owned"
    end

    if 0 < (u0.rentalLeft(a1, a3, a5)) then
        return true, "rented"
    end

    if u0.isWeeklyFree(a1, a4) then
        return true, "rotation"
    end

    return false, "locked"
end

return table.freeze(u0)