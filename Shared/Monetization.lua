-- Script path: game:GetService("ReplicatedStorage").Shared.Monetization
-- Decompile time: 38.27 ms

local v1
local Config = require(script.Parent.Config)
local u5 = {}
u5.PRODUCT_KEYS = table.freeze({
    "globalCoinBoost30m",
    "globalCoinBoost1h",
    "coinBoost30m",
    "coinBoost1h",
    "luckySpin3",
    "revivePack3",
    "coinRain",
    "mythicKey",
    "passTierSkip5",
})

function u5.product(a1) -- Line: 45; upvalues: u5 (val), Config (val); types: a1: string
    if not table.find(u5.PRODUCT_KEYS, a1) then
        return nil
    end

    return Config.products[a1]
end

function u5.productKey(a1) -- Line: 52; upvalues: u5 (val); types: a1: number
    local v1

    if a1 == 0 then
        return nil
    end

    for i, j in u5.PRODUCT_KEYS do
        v1 = u5.product(j)

        if v1 and v1.product == a1 then
            return j
        end
    end

    return nil
end

function u5.passMultiplier(a1, a2, a3)
    -- Line: 66
    -- upvalues: Config (val)
    -- types: a1: boolean, a2: boolean, a3: boolean
    local coins = if not a1 then 1 else Config.passes.doubleCoins.coins
    local v1 = 1

    if a2 then
        v1 = math.max(v1, Config.passes.vip.coins)
    end

    if a3 then
        v1 = math.max(v1, Config.passes.mvp.coins)
    end

    return coins * v1
end

function u5.coinMultiplier(a1) -- Line: 89; upvalues: u5 (val), Config (val); types: a1: table
    local v1 = u5.passMultiplier(a1.doubleCoins, a1.vip, a1.mvp)

    if a1.coinBoost then
        v1 = v1 * Config.products.coinBoost30m.multiplier
    end

    if a1.coinRain then
        v1 = v1 * (1 + Config.products.coinRain.bonus)
    end

    if a1.globalCoinBoost then
        v1 = v1 * Config.products.globalCoinBoost30m.multiplier
    end

    return v1
end

function u5.rewardCoins(a1, a2, a3, a4)
    -- Line: 104
    -- upvalues: u5 (val)
    -- types: a1: number, a2: table, a3: number, a4: boolean?
    local v1 = math.max(a1, (math.floor(a1 * ((u5.coinMultiplier(a2)) * a3))))

    if a4 and not a2.vip and not a2.mvp then
        local v2 = table.clone(a2)
        v2.vip = true
        local v3 = math.floor(a1 * ((u5.coinMultiplier(v2)) * a3))
        local v4 = v1

        if v1 < v3 then
            return v4, v3
        end

        return v4, nil
    end

    return v1, nil
end

u5.XP_BOOST = 2

function u5.passXpMultiplier(a1, a2) -- Line: 123; upvalues: Config (val), u5 (val); types: a1: boolean, a2: boolean
    local v1 = if not a1 then 1 else 1 + Config.passes.mvp.passXpBonus

    if a2 then
        v1 = v1 * u5.XP_BOOST
    end

    return v1
end

function u5.afkBonus(a1, a2) -- Line: 131; upvalues: Config (val); types: a1: boolean, a2: boolean
    local v1 = 0

    if a1 then
        v1 = math.max(v1, Config.afk.vipBonus)
    end

    if a2 then
        v1 = math.max(v1, Config.passes.mvp.afkBonus)
    end

    return v1
end

function u5.active(a1, a2) -- Line: 142; types: a1: number?, a2: number
    local v1 = false

    if type(a1) == "number" then
        v1 = a2 < a1
    end

    return v1
end

function u5.extend(a1, a2, a3) -- Line: 146; types: a1: number?, a2: number, a3: number
    return (if type(a1) ~= "number" then a2 else if not (a2 < a1) then a2 else a1) + a3
end

function u5.spendRevive(a1, a2) -- Line: 153; types: a1: number, a2: number
    if a1 > 0 then
        return "stored", a1 - 1, a2
    end

    if a2 > 0 then
        return "token", a1, a2 - 1
    end

    return nil, a1, a2
end

function u5.applyDailyPassPerks(a1, a2, a3, a4) -- Line: 182; types: a1: table, a2: boolean, a3: boolean, a4: number
    local v1 = a1.vipDay or 0
    local v2 = a1.mvpDay or 0
    local v3 = math.max(0, a1.savedSaveLoot or 0)
    local v4 = math.max(0, a1.reviveTokens or 0)
    local v5 = 0
    local v6 = 0
    local v7 = false

    if a2 then
        if v1 < a4 then
            v1 = a4
            v7 = true

            if v3 < 1 then
                v5 = 1 - v3
                v3 = 1
            end
        end
    elseif a3 and v1 < a4 then
        v1 = a4
        v7 = true

        if v3 < 1 then
            v5 = 1 - v3
            v3 = 1
        end
    end

    if a3 and v2 < a4 then
        v2 = a4
        v7 = true

        if v4 < 1 then
            v6 = 1 - v4
            v4 = 1
        end
    end

    return {
        changed = v7,
        vipDay = v1,
        mvpDay = v2,
        savedSaveLoot = v3,
        reviveTokens = v4,
        saveLootAdded = v5,
        reviveAdded = v6,
    }
end

function u5.cosmeticPool(a1, a2, a3) -- Line: 225; types: a1: table, a2: table, a3: table?
    local v1 = {}
    local v2 = nil
    local v3 = nil
    local v4, v5 = a2, a3

    for i, j in a1, v2, v3 do
        if not v4[j.id] then
            if v5 == nil or v5[j.rarity] ~= nil then
                table.insert(v1, j)
            end
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 236
            return a1.id < a2.id
        end
    )

    return v1
end

function u5.draw(a1, a2, a3, a4) -- Line: 244; types: a1: table, a2: table, a3: number, a4: userdata
    local rarity, rarity_2, v1, v2
    local v3 = table.clone(a1)
    local v4 = {}

    while #v4 < a3 do
        v1 = 0

        for i, j in v3 do
            rarity_2 = j.rarity
            v1 = v1 + math.max(0, v5[rarity_2] or 0)
        end

        if v1 <= 0 then
            break
        end

        v2 = v6:NextNumber() * v1
        v1 = #v3

        for k, n in v3 do
            rarity = n.rarity
            v2 = v2 - math.max(0, v5[rarity] or 0)

            if v2 < 0 then
                v1 = k
                break
            end
        end

        while v1 > 1 do
            if not ((v5[v3[v1].rarity] or 0) <= 0) then
                break
            end

            v1 = v1 - 1
        end

        table.insert(v4, v3[v1].id)
        table.remove(v3, v1)
    end

    return v4
end

function u5.drawChances(a1, a2, a3) -- Line: 277; types: a1: table, a2: table, a3: number
    local id, rarity_3, v1, walk

    local function weight(a1) -- Line: 282; upvalues: a2 (val); types: a1: string
        return (math.max(0, a2[a1] or 0))
    end

    local u109 = {}
    local u103 = {}
    local v2 = nil
    local v3 = nil
    local v4, v5 = a1, a3

    for i, j in a1, v2, v3 do
        if 0 < math.max(0, a2[j.rarity] or 0) then
            if not u103[j.rarity] then
                table.insert(u109, j.rarity)

                u103[j.rarity] = 0
            end

            rarity_3 = j.rarity
            u103[rarity_3] = u103[rarity_3] + 1
        end
    end

    local v6 = table.clone(u103)
    local u74 = {}

    for k, n in u109 do
        u74[n] = 0
    end

    function walk(a1, a2_2)
        -- Line: 301
        -- upvalues: u109 (val), u103 (val), a2 (val), u74 (val), walk (val)
        -- types: a1: number, a2_2: number
        if not (a1 <= 0) and not (a2_2 <= 0) then
            local v1
            local v2 = 0

            for i, j in u109 do
                v2 = v2 + u103[j] * math.max(0, a2[j] or 0)
            end

            if v2 <= 0 then
                return
            end

            for k, n in u109 do
                v1 = u103[n]

                if v1 > 0 then
                    v1 = a2_2 * u103[n] * math.max(0, a2[n] or 0) / v2
                    u74[n] = u74[n] + v1
                    u103[n] = u103[n] - 1

                    walk(a1 - 1, v1)

                    u103[n] = u103[n] + 1
                end
            end
        end
    end

    walk(v5, 1)

    local v7 = {}
    local v8 = nil
    local v9 = nil

    for m, i5 in v4, v8, v9 do
        v1 = v6[i5.rarity]
        id = i5.id
        v7[id] = if not v1 then 0 else if not (v1 > 0) then 0 else u74[i5.rarity] / v1
    end

    return v7
end

local u33 = {luckySpin3 = true, mythicKey = true}

function u5.paidRandom(a1) -- Line: 335; upvalues: u33 (val); types: a1: string
    return u33[a1] == true
end

function u5.draws(a1) -- Line: 339; upvalues: u33 (val), u5 (val); types: a1: string
    if not u33[a1] then
        return 0
    end

    local v1 = u5.product(a1)

    if v1 and type(v1.spins) == "number" then
        return v1.spins
    end

    return 1
end

function u5.restrictedCoins(a1) -- Line: 347; upvalues: u5 (val), u33 (val); types: a1: string
    local v1 = u5.product(a1)

    if u33[a1] and v1 then
        return (u5.draws(a1)) * (v1.fallbackCoins or 0)
    end

    return 0
end

function u5.coinRainBanner(a1, a2, a3) -- Line: 357; upvalues: u5 (val), Config (val); types: a3: number
    if type(a1) == "number" and u5.active(a1, a3) then
        local v1 = math.max(0, (math.ceil(a1 - a3)))
        local v2 = string.format("%d:%02d", v1 // 60, v1 % 60)
        local v3 = ("+%*%% COINS"):format((math.round(Config.products.coinRain.bonus * 100)))

        return "COIN RAIN ACTIVE",
            (("%*%* - %*"):format(v3, if type(a2) ~= "string" then "" else if a2 == "" then "" else (" - by %*"):format(a2), v2)),
            v1
    end

    return nil, nil, 0
end

function u5.globalCoinBoostBanner(a1, a2, a3, a4) -- Line: 370; upvalues: u5 (val), Config (val); types: a4: number
    if type(a1) == "number" and u5.active(a1, a4) then
        local v1 = math.max(0, (math.ceil(a1 - a4)))
        local v2 = if not (v1 >= 3600) then
            string.format("%d:%02d", v1 // 60, v1 % 60)
        else
            string.format("%d:%02d:%02d", v1 // 3600, v1 % 3600 // 60, v1 % 60)

        return (("GLOBAL %*X COINS ACTIVE"):format(if type(a3) ~= "number" then Config.products.globalCoinBoost30m.multiplier else if not (a3 > 1) then Config.products.globalCoinBoost30m.multiplier else a3)),
            (("%*ALL SERVERS - %*"):format(if type(a2) ~= "string" then "" else if a2 == "" then "" else ("by %* - "):format(a2), v2)),
            v1
    end

    return nil, nil, 0
end

return table.freeze(u5)