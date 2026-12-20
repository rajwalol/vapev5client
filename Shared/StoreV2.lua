-- Script path: game:GetService("ReplicatedStorage").Shared.StoreV2
-- Decompile time: 46.18 ms

local Catalog = require(script.Parent.Catalog)
local Config = require(script.Parent.Config)
local FirstOffer = require(script.Parent.FirstOffer)
local Monetization = require(script.Parent.Monetization)
local Progress = require(script.Parent.Progress)
local u25 = {}
u25.TABS = table.freeze({
    {id = "featured", name = "Featured", icon = "ui_win"},
    {id = "passes", name = "Passes", icon = "ui_kill"},
    {id = "bundles", name = "Bundles", icon = "ui_chest_cosmetic"},
    {id = "boosts", name = "Boosts", icon = "ui_pass"},
    {id = "coins", name = "Coins", icon = "ui_coin"},
    {id = "gifts", name = "Gifts", icon = "ui_party"},
})
local u35 = {other = "coins", chests = "coins", cosmetics = "bundles"}

function u25.tabIndex(a1) -- Line: 71; upvalues: u35 (val), u25 (val); types: a1: string?
    local v1 = if not a1 then "featured" else u35[a1] or a1

    for i, j in u25.TABS do
        if j.id == v1 then
            return i
        end
    end

    return 1
end

local function x(a1) -- Line: 81; types: a1: number
    return (("%*x"):format(a1))
end

local function pct(a1) -- Line: 85; types: a1: number
    return (("+%*%%"):format((math.round(a1 * 100))))
end

local passes = Config.passes
local products = Config.products
u25.PASSES = table.freeze({
    {
        key = "vip",
        offer = "vip",
        name = "VIP",
        preset = "green",
        sub = "[VIP] in chat",
        subColor = "GREEN",
        art = "ui_bundle_pro",
        tint = {85, 220, 85},
        ribbon = {text = "POPULAR", look = "red"},
        perks = {
            {
                text = ("%* Coins forever"):format((("%*x"):format(passes.vip.coins))),
                short = ("%* Coins"):format((("%*x"):format(passes.vip.coins))),
            },
            {text = "1 Free Save Loot / day", short = "Free Save Loot/day", color = "GREEN"},
            {text = "Gold Trail + [VIP] tag", short = "Gold Trail + [VIP]"},
            {
                text = ("%* AFK Coins"):format((("+%*%%"):format((math.round(Config.afk.vipBonus * 100))))),
            },
        },
    },
    {
        key = "mvp",
        offer = "mvp",
        name = "MVP",
        preset = "aqua",
        sub = "Everything in VIP, plus:",
        subColor = "GOLD",
        art = "ui_bundle_mega",
        hero = true,
        tint = {255, 200, 50},
        ribbon = {text = "BEST VALUE", look = "gold"},
        perks = {
            {
                text = ("%* Coins · %* XP"):format(("%*x"):format(passes.mvp.coins), (("+%*%%"):format((math.round(passes.mvp.passXpBonus * 100))))),
                short = ("%* Coins +XP"):format((("%*x"):format(passes.mvp.coins))),
            },
            {text = "Free Revive + Save Loot/day", short = "Free Revive+Loot", color = "GOLD"},
            {text = "Crown + Rainbow Trail", short = "Crown + Trails"},
            {
                text = ("%* AFK Coins"):format((("+%*%%"):format((math.round(passes.mvp.afkBonus * 100))))),
            },
        },
    },
    {
        key = "doubleCoins",
        offer = "double_coins",
        name = "2X COINS",
        preset = "gold",
        sub = "Stacks with VIP and MVP",
        art = "ui_coin",
        artScale = 1.5,
        badge = "2X",
        tint = {255, 190, 40},
        perks = {
            {
                text = ("%* Coins from games"):format((("%*x"):format(passes.doubleCoins.coins))),
                short = ("%* all Coins"):format((("%*x"):format(passes.doubleCoins.coins))),
            },
            {
                text = ("%* quests and dailies"):format((("%*x"):format(passes.doubleCoins.coins))),
                short = ("%* quests"):format((("%*x"):format(passes.doubleCoins.coins))),
            },
            {
                color = "GOLD",
                text = ("With MVP: %* Coins"):format((("%*x"):format(passes.doubleCoins.coins * passes.mvp.coins))),
            },
        },
    },
})
u25.BOOSTS = table.freeze({
    {
        key = "globalCoinBoost30m",
        offer = "global_boost_half",
        name = "GLOBAL 2X",
        preset = "aqua",
        sub = "All servers, 30 min",
        subColor = "GOLD",
        art = "ui_daily_ultra",
        badge = "30M",
        tint = {85, 230, 255},
        ribbon = {text = "GLOBAL", look = "aqua"},
        perks = {
            {text = "2x Coins for ALL servers", short = "2x ALL servers"},
            {text = "Name in every lobby", short = "Lobby banner"},
        },
    },
    {
        key = "globalCoinBoost1h",
        offer = "global_boost_hour",
        name = "GLOBAL 2X",
        preset = "gold",
        sub = "All servers, 1 hour",
        subColor = "GOLD",
        art = "ui_daily_ultra",
        hero = true,
        badge = "1H",
        tint = {255, 200, 50},
        ribbon = {text = "BEST VALUE", look = "gold"},
        perks = {
            {text = "2x Coins for ALL servers", short = "2x ALL servers"},
            {text = "1 full hour + global shout", short = "1H + shoutout"},
        },
    },
    {
        key = "coinBoost30m",
        offer = "coin_boost",
        name = "PERSONAL 2X",
        preset = "gold",
        sub = "Just you, 30 min",
        art = "ui_coin",
        artScale = 1.4,
        tint = {255, 190, 40},
        ribbon = {text = "25% OFF", look = "gold"},
        perks = {
            {text = "2x all coins for 30 min", short = "2x Coins (30m)"},
            {text = "25% cheaper · Stacks", short = "25% off · Stacks"},
        },
        badge = ("%*M"):format(products.coinBoost30m.duration // 60),
    },
    {
        key = "coinBoost1h",
        offer = "coin_boost_hour",
        name = "PERSONAL 2X",
        preset = "gold",
        sub = "Just you, 1 hour",
        subColor = "GOLD",
        art = "ui_coin",
        artScale = 1.4,
        hero = true,
        badge = "1H",
        tint = {255, 200, 50},
        ribbon = {text = "BEST VALUE", look = "gold"},
        perks = {
            {text = "2x all coins for 1 hour", short = "2x Coins (1h)"},
            {text = "25% cheaper · Stacks", short = "25% off · Stacks"},
        },
    },
    {
        key = "luckySpin3",
        offer = "lucky_spin",
        name = "LUCKY SPIN",
        preset = "purple",
        sub = "Cosmetics wheel",
        art = "ui_chest_cosmetic",
        tint = {190, 110, 255},
        perks = {
            {
                text = ("%* spins, no repeats"):format(products.luckySpin3.spins),
                short = ("%* spins"):format(products.luckySpin3.spins),
            },
            {text = "Legendary: 1 in 50"},
        },
        badge = ("x%*"):format(products.luckySpin3.spins),
    },
    {
        key = "revivePack3",
        offer = "revive_pack",
        name = "REVIVE PACK",
        preset = "red",
        sub = "Your own revives",
        art = "icon_golden_apple",
        tint = {255, 90, 90},
        perks = {
            {text = ("%* revives, kept"):format(products.revivePack3.revives)},
            {text = "Use after a final kill", short = "After final kill"},
        },
        badge = ("x%*"):format(products.revivePack3.revives),
    },
    {
        key = "coinRain",
        offer = "coin_rain",
        name = "COIN RAIN",
        preset = "green",
        art = "ui_daily_ultra",
        sub = ("Whole server, %* min"):format(products.coinRain.duration // 60),
        tint = {85, 230, 120},
        ribbon = {text = "SERVER", look = "green"},
        perks = {
            {
                text = ("%* Coins for all"):format((("+%*%%"):format((math.round(products.coinRain.bonus * 100))))),
                short = ("%* for all"):format((("+%*%%"):format((math.round(products.coinRain.bonus * 100))))),
            },
            {text = "Your name on the HUD", short = "Name on the HUD"},
        },
    },
    {
        key = "mythicKey",
        offer = "mythic_key",
        name = "MYTHIC KEY",
        preset = "aqua",
        sub = "Epic or Legendary",
        art = "ui_chest_epic",
        tint = {85, 230, 255},
        perks = {{text = "1 rare cosmetic"}, {text = "Never a duplicate"}},
    },
    {
        key = "passTierSkip5",
        offer = "pass_skip",
        name = "TIER SKIP",
        preset = "purple",
        sub = "Season pass",
        art = "ui_pass",
        tint = {170, 100, 255},
        perks = {
            {
                text = ("+%* tiers at once"):format(products.passTierSkip5.tiers),
                short = ("+%* tiers"):format(products.passTierSkip5.tiers),
            },
        },
        badge = ("+%*"):format(products.passTierSkip5.tiers),
    },
})

local function withPrice(a1, a2, a3, a4, a5, a6)
    -- Line: 279
    -- types: a1: table, a2: string, a3: number, a4: number, a5: number?, a6: string?
    local v1 = table.clone(a1)
    v1.kind = a2
    v1.id = a3
    v1.robux = a4
    v1.was = a5
    v1.gift = a6

    return v1
end

function u25.passes() -- Line: 297; upvalues: u25 (val), passes (val), Config (val)
    local anchorRobux, pass, v1, v2, v2Robux, v3, v4
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in u25.PASSES, v6, v7 do
        v3 = passes[j.key]
        v4 = Config.gifts.passes[j.key]
        pass = v3.pass
        v2Robux = v3.v2Robux or v3.robux
        anchorRobux = v3.anchorRobux
        v2 = if not v4 then nil else ("pass:%*"):format(j.key)
        v1 = table.clone(j)
        v1.kind = "pass"
        v1.id = pass
        v1.robux = v2Robux
        v1.was = anchorRobux
        v1.gift = v2

        table.insert(v5, v1)
    end

    return v5
end

function u25.boosts(a1) -- Line: 318; upvalues: u25 (val), Monetization (val); types: a1: boolean?
    local anchorRobux, product, robux, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in u25.BOOSTS, v4, v5 do
        v2 = Monetization.product(j.key)

        if v2 then
            if not a1 or not Monetization.paidRandom(j.key) then
                product = v2.product
                robux = v2.robux
                anchorRobux = v2.anchorRobux
                v1 = table.clone(j)
                v1.kind = "product"
                v1.id = product
                v1.robux = robux
                v1.was = anchorRobux
                v1.gift = nil

                table.insert(v3, v1)
            end
        end
    end

    return v3
end

local u396 = {
    starter = {art = "ui_bundle_starter", preset = "gold", look = "red", tint = {255, 190, 60}},
    pro = {art = "ui_bundle_pro", preset = "aqua", look = "red", tint = {120, 200, 255}},
    mega = {art = "ui_bundle_mega", preset = "gold", look = "gold", tint = {255, 200, 50}},
}

local function itemName(a1) -- Line: 335; upvalues: Catalog (val); types: a1: string
    local v1 = Catalog.get(a1)

    if v1 then
        return v1.name
    end

    return a1
end

function u25.comma(a1) -- Line: 340; types: a1: number
    return (tostring((math.floor(a1))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

function u25.bundles(a1)
    -- Line: 349
    -- upvalues: Config (val), FirstOffer (val), u396 (val), Catalog (val)
    -- types: a1: table?
    local pro, product, robux, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = {}
    local v10 = nil
    local v11 = nil
    local v12 = a1

    for i, j in Config.shop.bundles, v10, v11 do
        if not v12 then
            pro = u396[j.id] or u396.pro
            v7 = {
                {
                    color = "GOLD",
                    text = ("+%* Coins"):format((tostring((math.floor(j.coins))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))),
                },
            }
            v1 = nil
            v2 = nil

            for k, n in j.items, v1, v2 do
                v5 = {}
                v6 = Catalog.get(n)
                v5.text = if not v6 then n else v6.name

                table.insert(v7, v5)
            end

            v8 = Config.gifts.bundles[j.id]
            v4 = {
                sub = "Keep forever",
                key = j.id,
                offer = ("bundle_%*"):format(j.id),
                name = string.upper(j.name),
                preset = pro.preset,
                art = pro.art,
                tint = pro.tint,
                ribbon = if not j.ribbon then
                    nil
                else
                    {text = string.upper(j.ribbon), look = pro.look},
                perks = v7,
                hero = j.id == "mega",
            }
            product = j.product
            robux = j.robux
            v5 = if not v8 then nil else ("bundle:%*"):format(j.id)
            v3 = table.clone(v4)
            v3.kind = "product"
            v3.id = product
            v3.robux = robux
            v3.was = nil
            v3.gift = v5

            table.insert(v9, v3)
        elseif FirstOffer.canBuyBundle(j.id, v12) then
            pro = u396[j.id] or u396.pro
            v7 = {
                {
                    color = "GOLD",
                    text = ("+%* Coins"):format((tostring((math.floor(j.coins))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))),
                },
            }
            v1 = nil
            v2 = nil

            for m, i5 in j.items, v1, v2 do
                v5 = {}
                v6 = Catalog.get(i5)
                v5.text = if not v6 then i5 else v6.name

                table.insert(v7, v5)
            end

            v8 = Config.gifts.bundles[j.id]
            v4 = {
                sub = "Keep forever",
                key = j.id,
                offer = ("bundle_%*"):format(j.id),
                name = string.upper(j.name),
                preset = pro.preset,
                art = pro.art,
                tint = pro.tint,
                ribbon = if not j.ribbon then
                    nil
                else
                    {text = string.upper(j.ribbon), look = pro.look},
                perks = v7,
                hero = j.id == "mega",
            }
            product = j.product
            robux = j.robux
            v5 = if not v8 then nil else ("bundle:%*"):format(j.id)
            v3 = table.clone(v4)
            v3.kind = "product"
            v3.id = product
            v3.robux = robux
            v3.was = nil
            v3.gift = v5

            table.insert(v9, v3)
        end
    end

    return v9
end

function u25.coinPacks() -- Line: 381; upvalues: Catalog (val)
    local product, robux_2, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in Catalog.COIN_PACKS, v4, v5 do
        v2 = {
            preset = "gold",
            art = "ui_coin",
            key = j.id,
            offer = ("coins_%*"):format((string.lower(j.name))),
            name = tostring((math.floor(j.coins))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""),
            sub = ("%* of coins"):format(j.name),
            artScale = 1 + 0.08 * i,
            tint = {255, 190, 40},
            ribbon = if not j.ribbon then nil else {look = "red", text = string.upper(j.ribbon)},
            perks = {
                {
                    color = "GOLD",
                    text = ("%* coins per R$"):format((math.floor(j.coins / j.robux * 10)) / 10),
                },
                {text = "Kits, skins, cosmetics", short = "Kits and skins"},
                {text = "Coins never expire", short = "Never expire"},
            },
            hero = i == #Catalog.COIN_PACKS,
        }
        product = j.product
        robux_2 = j.robux
        v1 = table.clone(v2)
        v1.kind = "product"
        v1.id = product
        v1.robux = robux_2
        v1.was = nil
        v1.gift = nil

        table.insert(v3, v1)
    end

    return v3
end

function u25.starter(a1) -- Line: 425; upvalues: FirstOffer (val), Catalog (val), Progress (val); types: a1: string?
    local name_2, v1
    local v2 = FirstOffer.starterSpec(a1)
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = nil

    for i, j in v2.items, v5, v6 do
        v1 = Catalog.get(j)
        name_2 = if not v1 then j else v1.name

        if v1 and v1.slot == "kit" then
            name_2 = name_2 .. " Kit"
            v4 = if not v1.ability then nil else ("%*: %*"):format(name_2, v1.ability)
        end

        table.insert(
            v3,
            {
                art = if not v1 then "ui_win" else v1.icon,
                text = name_2,
                short = name_2,
                color = if i ~= 1 then "AQUA" else "GREEN",
            }
        )
    end

    table.insert(
        v3,
        {
            art = "ui_coin",
            color = "GOLD",
            text = ("+%* Coins"):format((tostring((math.floor(v2.coins))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))),
            short = tostring((math.floor(v2.coins))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""),
        }
    )

    v5 = nil
    v6 = nil

    for k, n in Progress.CRATES, v5, v6 do
        v1 = v2.crates and v2.crates[n.id] or 0

        if v1 > 0 then
            table.insert(
                v3,
                {
                    art = "icon3d_chest",
                    color = "LIGHT",
                    text = ("+%* %*"):format(v1, n.name),
                    short = n.name,
                }
            )
        end
    end

    local anchorRobux = v2.anchorRobux
    v5 = {
        offer = "starter_pack",
        arm = v2.arm,
        name = v2.headline,
        product = v2.product,
        robux = v2.robux,
        was = anchorRobux,
    }
    v5.off = if not anchorRobux or not (v2.robux < anchorRobux) then
        nil
    else
        math.floor((1 - v2.robux / anchorRobux) * 100)
    v5.badge = v2.badge
    v5.contents = v3
    v5.items = v2.items
    v5.blurb = v4

    return v5
end

function u25.ownsStarter(a1, a2) -- Line: 476; upvalues: FirstOffer (val); types: a1: table, a2: table?
    if not a2 then
        return false
    end

    if FirstOffer.ownsStarter(a2) then
        return true
    end

    if #a1.items == 0 then
        return false
    end

    for i, j in a1.items do
        if not a2[j] then
            return false
        end
    end

    return true
end

function u25.analyticsName(a1) -- Line: 494; types: a1: table
    return a1.offer
end

return table.freeze(u25)