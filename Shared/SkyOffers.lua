-- Script path: game:GetService("ReplicatedStorage").Shared.SkyOffers
-- Decompile time: 7.36 ms

local FirstOffer = require(script.Parent.FirstOffer)
local MatchBoosts = require(script.Parent.MatchBoosts)
local u10 = {}
u10.CHASE = table.freeze({"kit_barbarian", "kit_reaper", "kit_pyro"})
u10.FALLBACK = table.freeze({"kit_miner", "kit_builder"})
u10.MAX = 3

function u10.featuredKit(a1, a2) -- Line: 41; upvalues: u10 (val); types: a1: table?, a2: function?
    local v1
    local u55 = a1

    if not u55 then
        u55 = {}
    end

    local function ok(a1) -- Line: 43; upvalues: u55 (val), a2 (val); types: a1: string
        local v1 = not u55[a1]

        if v1 then
            v1 = true

            if a2 ~= nil then
                v1 = a2(a1)
            end
        end

        return v1
    end

    local v2 = nil
    local v3 = nil

    for i, j in u10.CHASE, v2, v3 do
        v1 = not u55[j]

        if v1 then
            v1 = true

            if a2 ~= nil then
                v1 = a2(j)
            end
        end

        if v1 then
            return j
        end
    end

    v2 = nil
    v3 = nil

    for k, n in u10.FALLBACK, v2, v3 do
        v1 = not u55[n]

        if v1 then
            v1 = true

            if a2 ~= nil then
                v1 = a2(n)
            end
        end

        if v1 then
            return n
        end
    end

    return nil
end

function u10.whaleSlotEligible(a1) -- Line: 60; types: a1: table
    local boosts = a1.boosts

    if boosts then
        boosts = true

        if not (1 <= (a1.gamesPlayed or 0)) then
            boosts = 1 <= a1.totems
        end
    end

    return boosts
end

function u10.pick(a1) -- Line: 64; upvalues: FirstOffer (val), u10 (val), MatchBoosts (val); types: a1: table
    local v1
    local v2 = {}
    local v3 = if a1.limitedArm ~= "test" then
        nil
    else
        if a1.ownsStarter then
            FirstOffer.activeLimited(a1.owned, a1.gamesPlayed)
        else
            if not FirstOffer.limitedGate(a1.owned, a1.gamesPlayed) then
                nil
            else
                FirstOffer.activeLimited(a1.owned, a1.gamesPlayed)

    if v3 then
        table.insert(
            v2,
            {kind = "limited", id = v3}
        )
    elseif a1.ownsStarter then
        v1 = u10.featuredKit(a1.owned, a1.sellable)

        if v1 then
            table.insert(
                v2,
                {kind = "kit", id = v1}
            )
        end
    else
        table.insert(
            v2,
            {kind = "starter", id = "starter"}
        )
    end

    if a1.boosts then
        local armed = a1.armed or {}
        table.insert(
            v2,
            {kind = "boost", id = "forgeOverdrive", armed = armed.forgeOverdrive or 0}
        )

        v1 = true

        if not (MatchBoosts.MAX_TOTEMS <= a1.totems) then
            v1 = false

            if a1.whaleArm == "test" then
                v1 = u10.whaleSlotEligible(a1)
            end
        end

        if not v1 then
            table.insert(
                v2,
                {kind = "boost", id = "voidTotem", armed = a1.totems}
            )
        else
            table.insert(
                v2,
                {kind = "boost", id = "diamondGear", armed = armed.diamondGear or 0}
            )
        end
    end

    while true do
        if not (u10.MAX < #v2) then
            break
        end

        table.remove(v2)
    end

    return v2
end

function u10.readyCards(a1, a2) -- Line: 98; types: a1: table, a2: number?
    local v1 = {}
    local v2 = false
    local v3 = nil
    local v4 = nil
    local v5 = a2

    for i, j in a1, v3, v4 do
        if 0 < (j.armed or 0) then
            table.insert(v1, j)

            v2 = v2 or j.id == "voidTotem"
        end
    end

    if not v2 and v5 and v5 > 0 then
        table.insert(
            v1,
            {kind = "boost", id = "voidTotem", armed = v5}
        )
    end

    return v1
end

u10.ARMABLE = table.freeze({forgeOverdrive = true, diamondGear = true})

return table.freeze(u10)