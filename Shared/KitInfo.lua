-- Script path: game:GetService("ReplicatedStorage").Shared.KitInfo
-- Decompile time: 56.19 ms

local Config = require(script.Parent.Config)
local Damage = require(script.Parent.Damage)
local Grid = require(script.Parent.Grid)
local Items = require(script.Parent.Items)
local KitAbilities = require(script.Parent.KitAbilities)
local KitTrial = require(script.Parent.KitTrial)
local Shop = require(script.Parent.Shop)
local u35 = {}
u35.ROLES = table.freeze({
    [KitAbilities.NONE] = "Classic",
    [KitAbilities.ARCHER] = "Ranged",
    [KitAbilities.BUILDER] = "Rusher",
    [KitAbilities.MINER] = "Economy",
    [KitAbilities.MEDIC] = "Support",
    [KitAbilities.REAPER] = "Assassin",
    [KitAbilities.BARBARIAN] = "Brawler",
    [KitAbilities.PYRO] = "Explosive",
    [KitAbilities.SCOUT] = "Rusher",
    [KitAbilities.TRAPPER] = "Defender",
    [KitAbilities.FROSTBITE] = "Control",
    [KitAbilities.VOLT] = "Striker",
    [KitAbilities.PHANTOM] = "Assassin",
    [KitAbilities.VANGUARD] = "Titan",
    [KitAbilities.DRAGONLORD] = "Warlord",
})
local u69 = {iron = "Iron", gold = "Gold", diamond = "Diamond", emerald = "Emerald"}

function u35.currencyName(a1) -- Line: 64; upvalues: u69 (val); types: a1: string
    return u69[a1] or a1
end

function u35.seconds(a1) -- Line: 69; types: a1: number
    return string.gsub(string.gsub(string.format("%.3f", a1), "0+$", ""), "%.$", "")
        .. "s"
end

function u35.percentLess(a1) -- Line: 77; types: a1: number
    return (math.round((1 - a1) * 100))
end

function u35.bowStats(a1)
    -- Line: 82
    -- upvalues: Items (val), Config (val), Shop (val), Damage (val)
    -- types: a1: string
    local v1 = Items.get(a1)

    if v1 and v1.kind == "bow" then
        local bow = Config.combat.bow
        local arrowSpeed = v1.arrowSpeed or bow.speed
        local v2 = Shop.offer(a1)
        local cost = if not v2 then nil else v2.cost
        local currency = if not v2 then nil else v2.currency
        local v3 = {damage = Damage.arrow(arrowSpeed, false, 0, 0, v1.arrowDamage)}
        local drawTime = v1.drawTime or bow.maxCharge
        v3.draw = drawTime
        v3.cost = cost
        v3.currency = currency

        return v3
    end

    return nil
end

local function bowDetail(a1) -- Line: 101; upvalues: u35 (val); types: a1: string
    local v1 = u35.bowStats(a1)

    if not v1 then
        return ""
    end

    return (("%* dmg · %* reload"):format(v1.damage, (u35.seconds(v1.draw))))
end

function u35.unlocks(a1)
    -- Line: 110
    -- upvalues: Shop (val), Items (val), KitAbilities (val), u35 (val)
    -- types: a1: string
    local icon, name, v1, v2, v3, v4, v5, v6, v7
    local v8 = {}
    local v9 = nil
    local v10 = nil
    local v11 = a1

    for i, j in Shop.CATEGORIES, v9, v10 do
        v6 = nil
        v7 = nil

        for k, n in j.offers, v6, v7 do
            v1 = if not n.item then nil else Items.get(n.item)
            name = n.name or (if not v1 then n.id else v1.name)
            icon = n.icon or (if not v1 then "icon_pane_gray" else v1.icon)
            v1 = n.count or 1

            if not n.kit then
                v2 = KitAbilities.offerCost(v11, n.id, n.cost)

                if v2 < n.cost then
                    table.insert(
                        v8,
                        {
                            offer = n.id,
                            item = n.item,
                            name = name,
                            icon = icon,
                            count = v1,
                            cost = v2,
                            currency = n.currency,
                            was = n.cost,
                            detail = ("%* for %* %* (was %*)"):format(v1, v2, u35.currencyName(n.currency), n.cost),
                            badge = ("-%*%%"):format((math.round((1 - v2 / n.cost) * 100))),
                        }
                    )
                end
            elseif KitAbilities.offerVisible(v11, n.kit) then
                v3 = {
                    badge = "KIT ONLY",
                    offer = n.id,
                    item = n.item,
                    name = name,
                    icon = icon,
                    count = v1,
                    cost = n.cost,
                    currency = n.currency,
                }

                if not n.item then
                    v4 = ""
                else
                    v5 = u35.bowStats(n.item)
                    v4 = if v5 then
                        ("%* dmg · %* reload"):format(v5.damage, (u35.seconds(v5.draw)))
                    else
                        ""
                end

                v3.detail = v4
                table.insert(v8, v3)
            end
        end
    end

    return v8
end

local function plusPercent(a1) -- Line: 155; types: a1: number
    return (("+%*%%"):format((math.round((a1 - 1) * 100))))
end

function u35.perks(a1)
    -- Line: 160
    -- upvalues: KitAbilities (val), Shop (val), u35 (val), Config (val), Grid (val)
    -- types: a1: string
    local v1, v2, v3, v4

    if a1 == KitAbilities.ARCHER then
        local arrow = Shop.offer("arrow")
        v2 = if not arrow then
            ""
        else
            (" Arrows cost %* %* for %* (was %*)."):format(KitAbilities.offerCost(a1, "arrow", arrow.cost), u35.currencyName(arrow.currency), arrow.count or 1, arrow.cost)
        v1 = 0

        for j, k in u35.unlocks(a1) do
            if k.was == nil then
                v1 = v1 + 1
            end
        end

        v3 = ("+%*%%"):format((math.round(((KitAbilities.arrowDamageScale(a1)) - 1) * 100)))

        return {
            {
                name = "Kit Crossbows",
                icon = "icon_bow",
                text = ("Light & Heavy Crossbows unlock in your item shop (Weapons).%*"):format(v2),
                pill = ("%* SHOP CROSSBOWS"):format(v1),
            },
            {
                name = "Sharpshooter",
                icon = "icon_arrow",
                text = ("Your arrows deal %* damage from every bow and crossbow."):format(v3),
                pill = ("%* ARROW DMG"):format(v3),
            },
        }
    end

    if a1 == KitAbilities.BUILDER then
        local cost_2
        local wool = Shop.offer("wool")
        v3 = KitAbilities.woolCost(a1, if not wool then 0 else wool.cost)
        local count = if not wool then 1 else if not wool.count then 1 else wool.count
        local placeCooldown = Config.building.placeCooldown
        v4 = KitAbilities.placeCooldownScale(a1)
        local v5 = u35.percentLess(v4)

        return {
            {
                name = "Cheap Wool",
                icon = "block_wool_yellow",
                text = ("%* Wool costs %* Iron instead of %* Iron (-%*%%)."):format(count, v3, cost_2, (math.round((1 - v3 / cost_2) * 100))),
                pill = ("WOOL %* IRON"):format(v3),
            },
            {
                name = "Fast Bridging",
                icon = "icon3d_wool_yellow",
                text = ("%*%% less time between blocks as you bridge and build (%* to %*)."):format(v5, u35.seconds(placeCooldown), (u35.seconds(placeCooldown * v4))),
                pill = ("-%*%% BUILD TIME"):format(v5),
            },
        }
    end

    if a1 == KitAbilities.MINER then
        v1 = u35.percentLess(KitAbilities.breakTimeScale(a1))
        v2 = math.round((KitAbilities.bonusChance(a1, "iron")) * 100)
        v3 = math.round((KitAbilities.bonusChance(a1, "gold")) * 100)

        return {
            {
                name = "Quick Mining",
                icon = "icon_pickaxe_diamond",
                text = ("Every block breaks in %*%% less time."):format(v1),
                pill = ("-%*%% MINE TIME"):format(v1),
            },
            {
                name = "Lucky Generator",
                icon = "icon_iron",
                text = ("Each generator pickup: %*%% chance of +1 Iron, %*%% chance of +1 Gold."):format(v2, v3),
                pill = ("+%*%% BONUS IRON"):format(v2),
            },
        }
    end

    if a1 == KitAbilities.MEDIC then
        v1 = KitAbilities.medicHeal(a1, false)
        v2 = KitAbilities.medicHeal(a1, true)

        return {
            {
                name = "Field Medic",
                icon = "icon_golden_apple",
                text = ("Heals hurt teammates within %* blocks for +%* HP every %*, even mid-fight. No teammate alive: you heal +%* HP every %*."):format(v1.radius / Grid.SIZE, v1.allyHeal, u35.seconds(v1.interval), v2.selfSoloHeal, (u35.seconds(v2.interval))),
                pill = ("+%* HP / %* AURA"):format(v1.allyHeal, (u35.seconds(v1.interval))),
            },
        }
    end

    if a1 == KitAbilities.REAPER then
        v1 = KitAbilities.soulHarvest(a1, 1)
        v2 = math.round(KitAbilities.REAPER_EMERALD_CHANCE * 100)

        return {
            {
                name = "Soul Harvest",
                icon = "ui_kill",
                text = ("Every kill, player or bot, heals you +%* HP and gives %* of Speed."):format(v1.heal, (u35.seconds(v1.speed))),
                pill = ("+%* HP PER KILL"):format(v1.heal),
            },
            {
                name = "Grave Robber",
                icon = "icon_emerald",
                text = ("Each kill drops +%* Gold into your inventory, with a %*%% chance of +1 Emerald."):format(v1.gold, v2),
                pill = ("+%* GOLD PER KILL"):format(v1.gold),
            },
        }
    end

    if a1 == KitAbilities.BARBARIAN then
        v1 = {}
        v2 = KitAbilities.RAGE_MAX_TIER - 1

        for i = 1, v2 do
            table.insert(v1, KitAbilities.RAGE_TIER_NAMES[i])
        end

        v2 = KitAbilities.RAGE_TIER_NAMES[KitAbilities.RAGE_MAX_TIER]

        return {
            {
                name = "Rage",
                icon = "icon_sword_diamond",
                text = ("Melee damage fills your Rage. Every %* damage upgrades your sword: %*, then the %*."):format(KitAbilities.RAGE_PER_TIER, table.concat(v1, ", "), v2),
                pill = ("SWORD UP / %* DMG"):format(KitAbilities.RAGE_PER_TIER),
            },
            {
                icon = "icon_axe_diamond",
                name = v2,
                text = ("At full Rage (%* damage) every sword hits +%* harder. A death costs one tier."):format(KitAbilities.RAGE_MAX, KitAbilities.RAGEBLADE_BONUS),
                pill = ("+%* DMG %*"):format(KitAbilities.RAGEBLADE_BONUS, (string.upper(v2))),
            },
        }
    end

    if a1 == KitAbilities.PYRO then
        local cost_3
        v1, v2 = KitAbilities.fireballScale(a1)
        local fireball = Shop.offer("fireball")
        v3 = KitAbilities.offerCost(a1, "fireball", if not fireball then 0 else fireball.cost)
        v4 = KitAbilities.startFireballs(a1)

        return {
            {
                name = "Pyromaniac",
                icon = "icon_fireball",
                text = ("Your fireballs blast for %* damage and %* knockback, and cost %* Iron instead of %*."):format(("+%*%%"):format((math.round((v1 - 1) * 100))), ("+%*%%"):format((math.round((v2 - 1) * 100))), v3, cost_3),
                pill = ("%* FIREBALL DMG"):format((("+%*%%"):format((math.round((v1 - 1) * 100))))),
            },
            {
                name = "Burning Blade",
                icon = "icon_sword_iron",
                pill = "BURNING HITS",
                text = ("Melee hits set players on fire for %* (burning ignores armour). Bots take +%* damage."):format(u35.seconds(KitAbilities.meleeBurn(a1)), KitAbilities.PYRO_SCORCH),
            },
            {
                name = "Fireproof",
                icon = "icon_armor_diamond",
                pill = "FIRE IMMUNE",
                text = ("Fire and burning never hurt you. Start every match with %* Fireball%*."):format(v4, if v4 ~= 1 then "s" else ""),
            },
        }
    end

    if a1 == KitAbilities.SCOUT then
        local cost_4
        v1 = KitAbilities.rushSpeed(a1)
        local ender_pearl = Shop.offer("ender_pearl")
        v2 = KitAbilities.offerCost(a1, "ender_pearl", if not ender_pearl then 0 else ender_pearl.cost)

        return {
            {
                name = "Head Start",
                icon = "icon_potion_speed",
                text = ("Every spawn and every kill gives you %* of Speed."):format((u35.seconds(v1))),
                pill = ("%* SPEED"):format((u35.seconds(v1))),
            },
            {
                name = "Pearl Runner",
                icon = "icon_emerald",
                text = ("Ender Pearls cost %* Emerald%* instead of %*."):format(v2, if v2 ~= 1 then "s" else "", cost_4),
                pill = ("PEARL %* EMERALD"):format(v2),
            },
        }
    end

    if a1 == KitAbilities.TRAPPER then
        v1 = u35.percentLess(KitAbilities.TRAPPER_DISCOUNT)
        v2 = KitAbilities.TRAPPER_RADIUS / Grid.SIZE
        v3 = math.round(KitAbilities.TRAPPER_DAMAGE * 100)

        return {
            {
                name = "Fortify",
                icon = "block_obsidian",
                text = ("Blast Stone, Blast-Proof Glass and Obsidian cost %*%% less in your item shop."):format(v1),
                pill = ("-%*%% BED BLOCKS"):format(v1),
            },
            {
                name = "Home Turf",
                icon = "ui_bed_break",
                text = ("While your bed stands, melee hits on enemies within %* blocks of it deal +%*%% damage, through armour."):format(v2, v3),
                pill = ("+%*%% DMG AT BED"):format(v3),
            },
        }
    end

    if a1 == KitAbilities.FROSTBITE then
        v1 = KitAbilities.hitProc(a1, KitAbilities.FROST_EVERY)
        return {
            {
                name = "Frostbite",
                icon = "icon_sword_diamond",
                text = ("Every %*rd melee hit on a player bites for +%* damage, through armour."):format(KitAbilities.FROST_EVERY, v1.damage),
                pill = ("+%* FROST DMG"):format(v1.damage),
            },
            {
                name = "Deep Chill",
                icon = "icon_potion_jump",
                text = ("That hit also slows them for %*: they can't run from you."):format((u35.seconds(v1.slow))),
                pill = ("%* SLOW"):format((u35.seconds(v1.slow))),
            },
        }
    end

    if a1 == KitAbilities.VOLT then
        local cost_5
        v1 = KitAbilities.hitProc(a1, KitAbilities.VOLT_EVERY)
        local tnt = Shop.offer("tnt")
        v2 = KitAbilities.offerCost(a1, "tnt", if not tnt then 0 else tnt.cost)

        return {
            {
                name = "Overcharge",
                icon = "icon_sword_iron",
                text = ("Every %*th melee hit on a player zaps for +%* damage, through armour, and gives you %* of Speed."):format(KitAbilities.VOLT_EVERY, v1.damage, (u35.seconds(v1.speed))),
                pill = ("+%* ZAP DMG"):format(v1.damage),
            },
            {
                name = "Demolition",
                icon = "icon_tnt",
                text = ("TNT costs %* Gold instead of %*."):format(v2, cost_5),
                pill = ("TNT %* GOLD"):format(v2),
            },
        }
    end

    if a1 == KitAbilities.PHANTOM then
        v1 = KitAbilities.shadowBoost(a1)
        v2 = u35.percentLess(KitAbilities.breakTimeScale(a1))

        return {
            {
                name = "Shadow Step",
                icon = "icon_potion_invisibility",
                text = ("Every kill and every bed you break gives you %* of Speed and Jump Boost."):format((u35.seconds(v1))),
                pill = ("%* SPEED + JUMP"):format((u35.seconds(v1))),
            },
            {
                name = "Bed Thief",
                icon = "ui_bed_break",
                text = ("Beds and blocks break in %*%% less time."):format(v2),
                pill = ("-%*%% BREAK TIME"):format(v2),
            },
        }
    end

    if a1 == KitAbilities.VANGUARD then
        v1 = KitAbilities.bonusHealth(a1)
        v2 = ("+%*%%"):format((math.round(((KitAbilities.coinMultiplier(a1)) - 1) * 100)))
        v3 = ("+%*%%"):format((math.round(((KitAbilities.xpMultiplier(a1)) - 1) * 100)))

        return {
            {
                name = "Bulwark",
                icon = "icon_armor_diamond",
                text = ("+%* max health: you spawn with %* HP every life."):format(v1, Config.health.max + v1),
                pill = ("%* HP"):format(Config.health.max + v1),
            },
            {
                name = "Veteran's Pay",
                icon = "ui_coin",
                text = ("Every match pays you %* Coins and %* Season Pass XP, for good."):format(v2, v3),
                pill = ("%* COINS & XP"):format(v2),
            },
        }
    end

    if a1 ~= KitAbilities.DRAGONLORD then
        return {}
    end

    v1 = KitAbilities.dragonFlame(a1)
    v2 = KitAbilities.startFireballs(a1)
    v3 = ("+%*%%"):format((math.round(((KitAbilities.coinMultiplier(a1)) - 1) * 100)))

    return {
        {
            name = "Dragon Flame",
            icon = "icon_fireball",
            text = ("Every kill, player or bot, heals you +%* HP, gives +%* Gold and sets enemies within %* blocks of you on fire for %*."):format(v1.heal, v1.gold, v1.radius / Grid.SIZE, (u35.seconds(v1.burn))),
            pill = ("+%* HP PER KILL"):format(v1.heal),
        },
        {
            name = "Hoard",
            icon = "ui_coin",
            text = ("Start every match with %* Fireball%*. Every match pays you %* Coins."):format(v2, if v2 ~= 1 then "s" else "", v3),
            pill = ("%* COINS"):format(v3),
        },
    }
end

function u35.pills(a1) -- Line: 449; upvalues: u35 (val); types: a1: string
    local v1 = {}

    for i, j in u35.perks(a1) do
        table.insert(v1, j.pill)
    end

    return v1
end

function u35.summary(a1) -- Line: 458; upvalues: u35 (val); types: a1: string
    local v1 = u35.perks(a1)

    if #v1 == 0 then
        return "No special perk: pure skill."
    end

    local v2 = {}

    for i, j in v1 do
        table.insert(v2, j.text)
    end

    return table.concat(v2, " ")
end

function u35.trialNext(a1, a2, a3, a4, a5)
    -- Line: 472
    -- upvalues: KitTrial (val)
    -- types: a1: string, a2: string?, a3: number?, a4: string?, a5: number?
    if a2 == "test" and KitTrial.eligible(a3, a4, true) then
        return KitTrial.pickTrialKit(a5) == a1
    end

    return false
end

return table.freeze(u35)