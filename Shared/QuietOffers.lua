-- Script path: game:GetService("ReplicatedStorage").Shared.QuietOffers
-- Decompile time: 5.04 ms

local u0 = {KEY = "quiet_offers", ATTRIBUTE = "Exp_quiet_offers"}

function u0.reduced(a1) -- Line: 6
    local v1 = true

    if a1 ~= "test" then
        v1 = a1 == "compact"
    end

    return v1
end

function u0.allow(a1, a2) -- Line: 10; upvalues: u0 (val)
    local v1 = not u0.reduced(a1)

    if not v1 then
        v1 = false

        if type(a2) == "number" then
            v1 = a2 > 0
        end
    end

    return v1
end

u0.cards = table.freeze({
    forge = {title = "3X TEAM FORGE", detail = "3 MINUTES"},
    bed = {title = "FORTIFY BED", detail = "STONE + GLASS"},
    intruder = {title = "GOLEM SQUAD", detail = "GUARD THE BED"},
    restore = {title = "REBUILD BED", detail = "RESPAWN AGAIN"},
    diamond = {title = "DIAMOND GEAR", detail = "ARMOR + SWORD"},
    loot = {title = "RECOVER LOOT", detail = "DROPPED ITEMS"},
    totem = {title = "VOID TOTEM", detail = "SAVE ONE FALL"},
})

function u0.shopOnly(a1, a2, a3) -- Line: 25; types: a2: string
    local v1 = false

    if a1 == "test" then
        local v2

        if a2 == "forge" or a2 == "bed" or a2 == "intruder" then
            v2 = false

            if type(a3) == "number" then
                v2 = a3 > 0
            end

            v1 = not v2
        else
            v1 = false

            if a2 == "diamond" then
                v2 = false

                if type(a3) == "number" then
                    v2 = a3 > 0
                end

                v1 = not v2
            end
        end
    end

    return v1
end

function u0.nudge(a1, a2, a3) -- Line: 31; upvalues: u0 (val); types: a2: string
    local v1

    if a1 ~= "compact" then
        v1 = u0.allow(a1, a3)
    else
        v1 = true

        if u0.cards[a2] == nil then
            v1 = u0.allow(a1, a3)
        end
    end

    return v1
end

function u0.slotFree(a1, a2, a3, a4) -- Line: 36; types: a1: boolean, a2: boolean, a3: boolean, a4: boolean?
    return not a1 and not a2 and not a3 and not a4
end

function u0.revive(a1, a2, a3, a4) -- Line: 40; upvalues: u0 (val); types: a2: boolean, a3: number
    local v1 = a2

    if not v1 then
        v1 = true

        if not (a3 > 0) then
            v1 = u0.allow(a1, a4)
        end
    end

    return v1
end

return table.freeze(u0)