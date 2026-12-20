-- Script path: game:GetService("ReplicatedStorage").Shared.Store
-- Decompile time: 11.34 ms

local Catalog = require(script.Parent.Catalog)
local Config = require(script.Parent.Config)
local Monetization = require(script.Parent.Monetization)
local u15 = {}

local function percent(a1) -- Line: 33; types: a1: number
    return (("%*x"):format(a1))
end

u15.PASSES = table.freeze({
    {
        key = "doubleCoins",
        name = "2x Coins",
        art = "shop_pass_coins",
        tint = "yellow",
        perks = {
            ("%* coins from every game, kill and win"):format((("%*x"):format(Config.passes.doubleCoins.coins))),
            "2x coins from quests, daily rewards and crates",
            "Stacks with VIP: 3x coins",
        },
    },
    {
        key = "vip",
        name = "VIP",
        art = "shop_pass_vip",
        tint = "purple",
        perks = {
            "[VIP] badge in chat",
            "1 free Save My Loot each day",
            "The Gold Trail, yours to keep",
            ("%* coins from every reward"):format((("%*x"):format(Config.passes.vip.coins))),
            (("+%*%% coins and pass XP while AFK"):format((math.round(Config.afk.vipBonus * 100)))),
        },
    },
})
u15.PASSES_V2 = table.freeze({
    u15.PASSES[1],
    u15.PASSES[2],
    {
        key = "mvp",
        name = "MVP",
        art = "shop_pass_vip",
        tint = "sky",
        perks = {
            "Everything in VIP",
            "1 free Revive + Save My Loot each day",
            "[MVP] badge in chat and over your head",
            ("%* coins from every reward (5x with 2x Coins)"):format((("%*x"):format(Config.passes.mvp.coins))),
            ("+%*%% season pass XP"):format((math.round(Config.passes.mvp.passXpBonus * 100))),
            ("+%*%% coins and pass XP while AFK"):format((math.round(Config.passes.mvp.afkBonus * 100))),
            "Golden Crown, Rainbow and Gold Trails",
        },
    },
})
u15.PASS_KEYS = table.freeze({"doubleCoins", "vip", "mvp"})

function u15.pass(a1) -- Line: 86; upvalues: u15 (val); types: a1: string
    for i, j in u15.PASSES_V2 do
        if j.key == a1 then
            return j
        end
    end

    return nil
end

function u15.multiplier(a1, a2, a3)
    -- Line: 98
    -- upvalues: Monetization (val)
    -- types: a1: boolean, a2: boolean, a3: boolean?
    return Monetization.passMultiplier(a1, a2, a3 == true)
end

local u118 = {}

for i, j in Catalog.SLOTS do
    u118[j.id] = true
end

function u15.cosmetic(a1) -- Line: 111; upvalues: u118 (val), Config (val)
    local v1 = false

    if u118[a1.slot] == true then
        v1 = not a1.free

        if v1 then
            v1 = not a1.source

            if v1 then
                if a1.coins ~= nil then
                    v1 = a1.id ~= Config.passes.vip.trail
                else
                    v1 = false

                    if a1.robux ~= nil then
                        v1 = a1.id ~= Config.passes.vip.trail
                    end
                end
            end
        end
    end

    return v1
end

function u15.giftable(a1) -- Line: 119; upvalues: u15 (val), Config (val)
    return u15.cosmetic(a1) and Config.gifts.cosmetics[a1.rarity] ~= nil
end

function u15.bundle(a1) -- Line: 132; upvalues: Config (val); types: a1: string
    for i, j in Config.shop.bundles do
        if j.id == a1 then
            return j
        end
    end

    return nil
end

function u15.gift(a1) -- Line: 141; upvalues: u15 (val), Config (val), Catalog (val); types: a1: string
    local v1, v2
    local v3, v4 = string.match(a1, "^(%a+):(.+)$")

    if v3 == "pass" and v4 then
        v1 = u15.pass(v4)
        v2 = Config.gifts.passes[v4]

        if v1 and v2 then
            return {
                kind = "pass",
                key = a1,
                id = v4,
                name = v1.name,
                product = v2.product,
                robux = v2.robux,
            }
        end

        return nil
    end

    if v3 == "bundle" and v4 then
        v1 = u15.bundle(v4)
        v2 = Config.gifts.bundles[v4]

        if v1 and v2 then
            return {
                kind = "bundle",
                key = a1,
                id = v4,
                name = v1.name,
                product = v2.product,
                robux = v2.robux,
            }
        end

        return nil
    end

    if v3 == "cosmetic" and v4 then
        v1 = Catalog.get(v4)

        if v1 and u15.giftable(v1) then
            v2 = Config.gifts.cosmetics[v1.rarity]
            return {
                kind = "cosmetic",
                key = a1,
                id = v4,
                name = v1.name,
                product = v2.product,
                robux = v2.robux,
            }
        end
    end

    return nil
end

function u15.fixedGifts(a1) -- Line: 179; upvalues: u15 (val), Config (val); types: a1: table?
    local v1
    local v2 = {}

    for i, j in a1 or u15.PASSES do
        v1 = u15.gift("pass:" .. j.key)

        if v1 then
            table.insert(v2, v1)
        end
    end

    for k, n in Config.shop.bundles do
        v1 = u15.gift("bundle:" .. n.id)

        if v1 then
            table.insert(v2, v1)
        end
    end

    return v2
end

function u15.giftProducts() -- Line: 198; upvalues: Config (val)
    local v1 = {}

    for i, j in Config.gifts.passes do
        if j.product ~= 0 then
            v1[j.product] = {kind = "pass", id = i}
        end
    end

    for k, n in Config.gifts.bundles do
        if n.product ~= 0 then
            v1[n.product] = {kind = "bundle", id = k}
        end
    end

    for m, i5 in Config.gifts.cosmetics do
        if i5.product ~= 0 then
            v1[i5.product] = {kind = "cosmetic", id = m}
        end
    end

    return v1
end

return table.freeze(u15)