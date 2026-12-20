-- Script path: game:GetService("ReplicatedStorage").Shared.KeyCrates
-- Decompile time: 79.64 ms

local tierOutcomes
local u0 = {BRAWL_COINS = 1500, BOOST_SECONDS = 900}
u0.RESTRICTED_COINS = table.freeze({brawl = 750, mythic = 2000})
u0.RANK = table.freeze({
    common = 1,
    uncommon = 2,
    rare = 3,
    epic = 4,
    legendary = 5,
    mythic = 6,
})
local RANK = u0.RANK
u0.REFUND = table.freeze({
    cosmetic = table.freeze({
        common = 100,
        uncommon = 175,
        rare = 300,
        epic = 600,
        legendary = 1200,
        mythic = 2500,
    }),
    kit = table.freeze({
        common = 600,
        uncommon = 600,
        rare = 1000,
        epic = 2000,
        legendary = 4000,
        mythic = 4000,
    }),
})
u0.FALLBACK = table.freeze({
    rare = {coins = 600, tickets = 0},
    epic = {coins = 1200, tickets = 0},
    legendary = {coins = 2500, tickets = 0},
    mythic = {coins = 4000, tickets = 3},
})
u0.PITY = table.freeze({brawl = 10, mythicEpic = 3, mythicLeg = 10, mythicTop = 40})
u0.TOP_ITEM = "kit_dragonlord"
local v1 = {
    id = "brawl",
    name = "Brawl Crate",
    unownedFirst = false,
    robux = true,
    tiers = {
        {
            rarity = "common",
            chance = 38,
            groups = {
                {
                    share = 38,
                    items = {
                        "cape_scarlet",
                        "cape_ocean",
                        "cape_checker",
                        "trail_bubbles",
                        "trail_snow",
                        "trail_hearts",
                        "trail_happy",
                        "kill_confetti",
                        "bedbreak_confetti",
                        "win_confetti",
                        "shot_spark",
                        "spray_heart",
                        "killmsg_medieval",
                    },
                },
            },
        },
        {
            rarity = "uncommon",
            chance = 24,
            groups = {
                {
                    share = 10,
                    items = {"shot_ember", "shot_bubble", "shot_snow", "spray_skull", "spray_flame"},
                },
                {share = 1, items = {"kit_trapper"}},
                {share = 9, special = "ticket"},
                {share = 4, special = "boost"},
            },
        },
        {
            rarity = "rare",
            chance = 27,
            groups = {
                {
                    share = 25.4,
                    items = {
                        "weapon_bone",
                        "weapon_cactus",
                        "weapon_crimson",
                        "weapon_frost",
                        "kill_firework",
                        "kill_frost",
                        "kill_coins",
                        "bedbreak_tnt",
                        "bedbreak_frost",
                        "bedbreak_lightning",
                        "bed_frost",
                        "bed_sakura",
                        "win_fireworks",
                        "win_frost",
                        "shot_emerald",
                        "shot_ender",
                        "spray_sword",
                        "spray_crown",
                        "spray_bolt",
                        "killmsg_meme",
                        "killmsg_frost",
                        "killmsg_pirate",
                        "cape_honey",
                        "cape_ender",
                        "cape_forest",
                        "cape_creeper",
                        "trail_cherry",
                        "trail_angry",
                        "trail_notes",
                        "trail_souls",
                        "skin_archer_elf",
                        "pskin_shopkeeper",
                        "pskin_upgrader",
                        "pskin_guide",
                        "pskin_dummy",
                        "pskin_chef",
                        "pskin_scarecrow",
                        "pskin_lumberjack",
                        "pskin_sheriff",
                        "pskin_firefighter",
                        "pskin_mummy",
                        "pskin_sunny",
                        "pskin_kitty",
                    },
                },
                {share = 1.6, items = {"kit_archer", "kit_builder", "kit_frostblade"}},
            },
        },
        {
            rarity = "epic",
            chance = 9.5,
            groups = {
                {
                    share = 9.1,
                    items = {
                        "weapon_candy",
                        "weapon_cobalt",
                        "weapon_amethyst",
                        "kill_shockwave",
                        "kill_magma",
                        "bedbreak_magma",
                        "bedbreak_void",
                        "win_lightning",
                        "win_crown",
                        "bed_gold",
                        "bed_neon",
                        "shot_rainbow",
                        "spray_cool",
                        "killmsg_cyber",
                        "cape_frost",
                        "cape_flame",
                        "cape_rainbow",
                        "trail_flames",
                        "trail_crit",
                        "trail_enchant",
                        "pskin_knight",
                        "pskin_pirate",
                        "pskin_viking",
                        "pskin_diver",
                        "pskin_jester",
                    },
                },
                {share = 0.4, items = {"kit_miner", "kit_medic", "kit_volt", "kit_pyro"}},
            },
        },
        {
            rarity = "legendary",
            chance = 1.5,
            groups = {
                {
                    share = 1.5,
                    items = {
                        "weapon_magma",
                        "kill_sakura",
                        "bedbreak_shatter",
                        "bed_obsidian",
                        "win_dragon",
                        "shot_gold",
                        "killmsg_dragon",
                        "cape_galaxy",
                        "cape_royal",
                        "trail_rainbow",
                    },
                },
            },
        },
    },
}
local v2 = {
    id = "mythic",
    name = "Mythic Crate",
    unownedFirst = true,
    robux = true,
    tiers = {
        {
            rarity = "rare",
            chance = 55,
            groups = {
                {
                    share = 50,
                    items = {
                        "pskin_shopkeeper",
                        "pskin_upgrader",
                        "pskin_guide",
                        "pskin_dummy",
                        "pskin_chef",
                        "pskin_scarecrow",
                        "pskin_lumberjack",
                        "pskin_sheriff",
                        "pskin_firefighter",
                        "pskin_mummy",
                        "pskin_sunny",
                        "pskin_kitty",
                        "weapon_crimson",
                        "weapon_frost",
                        "weapon_cactus",
                        "skin_archer_elf",
                    },
                },
                {share = 5, items = {"kit_archer", "kit_builder", "kit_frostblade"}},
            },
        },
        {
            rarity = "epic",
            chance = 32,
            groups = {
                {
                    share = 27.5,
                    items = {
                        "weapon_flame",
                        "skin_archer_fire",
                        "bed_royal",
                        "pskin_knight",
                        "pskin_ninja",
                        "pskin_frost",
                        "pskin_inferno",
                        "pskin_pirate",
                        "pskin_viking",
                        "pskin_diver",
                        "pskin_jester",
                        "pskin_scientist",
                        "pskin_shark",
                        "pskin_robot",
                        "pskin_hacker",
                        "pskin_blossom",
                        "weapon_cobalt",
                        "weapon_amethyst",
                        "kill_shockwave",
                        "kill_magma",
                        "bedbreak_magma",
                        "bedbreak_void",
                        "bed_gold",
                        "bed_neon",
                        "win_lightning",
                        "win_crown",
                        "cape_flame",
                        "cape_rainbow",
                        "cape_frost",
                    },
                },
                {share = 4.5, items = {"kit_miner", "kit_medic", "kit_volt", "kit_pyro"}},
            },
        },
        {
            rarity = "legendary",
            chance = 11.5,
            groups = {
                {
                    share = 9.5,
                    items = {
                        "pskin_goldking",
                        "pskin_void",
                        "kill_lightning",
                        "pskin_emerald",
                        "pskin_reaper",
                        "pskin_astronaut",
                        "pskin_samurai",
                        "pskin_wizard",
                        "pskin_pharaoh",
                        "pskin_snowfairy",
                        "weapon_magma",
                        "weapon_obsidian",
                        "kill_sakura",
                        "bedbreak_shatter",
                        "bed_obsidian",
                        "win_dragon",
                        "shot_gold",
                        "killmsg_dragon",
                        "cape_galaxy",
                        "cape_royal",
                        "trail_rainbow",
                    },
                },
                {share = 2, items = {"kit_reaper", "kit_barbarian"}},
            },
        },
        {rarity = "mythic", chance = 1.5, groups = {{share = 1.5, items = {"kit_dragonlord"}}}},
    },
}
u0.IDS = table.freeze({"brawl", "mythic"})

function u0.isKit(a1) -- Line: 360; types: a1: string
    return string.sub(a1, 1, 4) == "kit_"
end

local function earnedPool(a1) -- Line: 366; upvalues: RANK (val), u0 (val); types: a1: table
    local v1, v2, v3, v4
    local v5 = table.clone(a1)
    v5.robux = false
    v5.tiers = {}
    local v6 = nil
    local v7 = nil

    for i, j in a1.tiers, v6, v7 do
        v3 = {}
        v4 = nil
        v1 = nil

        for k, n in j.groups, v4, v1 do
            if not n.items then
                table.insert(v3, n)
            else
                v2 = RANK[j.rarity]

                if not (RANK.epic <= v2) then
                    table.insert(v3, n)
                else
                    v2 = {}

                    for m, i5 in n.items do
                        if not u0.isKit(i5) then
                            table.insert(v2, i5)
                        end
                    end

                    if #v2 > 0 then
                        table.insert(
                            v3,
                            {share = n.share, items = v2}
                        )
                    end
                end
            end
        end

        table.insert(
            v5.tiers,
            {rarity = j.rarity, chance = j.chance, groups = v3}
        )
    end

    return v5
end

local u271 = {brawl = v1, mythic = v2}
local u272 = {}
u272.brawl = earnedPool(v1)
u272.mythic = earnedPool(v2)

function u0.get(a1, a2) -- Line: 395; upvalues: u271 (val), u272 (val); types: a1: string, a2: string?
    if a2 == "robux" then
        return u271[a1]
    end

    return u272[a1]
end

function u0.addPaid(a1, a2, a3) -- Line: 400; types: a1: table, a2: string, a3: number
    a1.BonusCrates[a2] = (a1.BonusCrates[a2] or 0) + a3
    a1.CratePaidKeys[a2] = (a1.CratePaidKeys[a2] or 0) + a3
end

function u0.classifyLegacy(a1) -- Line: 411; upvalues: u0 (val); types: a1: table
    local v1, v2

    if 2 <= a1.CrateVersion then
        return
    end

    for i, j in u0.IDS do
        v1 = math.max(0, a1.BonusCrates[j] or 0)
        v2 = math.clamp(a1.CratePaidKeys[j] or 0, 0, v1)

        if v2 < v1 then
            a1.CrateLegacyKeys[j] = v1 - v2
            a1.CratePaidKeys[j] = v1
        end
    end

    a1.CrateVersion = 2
end

function u0.keyBatch(a1, a2, a3, a4) -- Line: 432; types: a1: number, a2: number, a3: boolean, a4: number?
    local v1 = math.max(0, a1)
    local v2 = math.clamp(a2, 0, v1)
    local v3 = math.clamp(a4 or 0, 0, v2)

    if not a3 and v3 < v2 then
        return v2 - v3, true, false
    end

    if not a3 and v3 > 0 then
        return v3, false, true
    end

    return v1 - v2, false, false
end

function u0.percent(a1) -- Line: 450; types: a1: number
    if a1 <= 0 then
        return "0%"
    end

    if a1 >= 1 then
        return "100%"
    end

    local v1 = a1 * 100

    return ((string.format("%." .. (tostring((math.max(4, 4 - (math.floor((math.log10(v1)))))))) .. "f", v1):gsub("0+$", "")):gsub("%.$", ""))
        .. "%"
end

function u0.emptyPity() -- Line: 463
    return {brawl = 0, mythicEpic = 0, mythicLeg = 0, mythicTop = 0}
end

function u0.items(a1) -- Line: 468; types: a1: table
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1.tiers, v4, v5 do
        v1 = nil
        v2 = nil

        for k, n in j.groups, v1, v2 do
            for m, i5 in n.items or {} do
                table.insert(v3, i5)
            end
        end
    end

    return v3
end

function u0.tierOdds(a1) -- Line: 481; types: a1: table
    local v1
    local v2 = {}

    for i = #a1.tiers, 1, -1 do
        v1 = a1.tiers[i]
        table.insert(
            v2,
            {rarity = v1.rarity, chance = v1.chance / 100}
        )
    end

    return v2
end

function u0.refund(a1, a2) -- Line: 490; upvalues: u0 (val); types: a1: string, a2: boolean
    local kit = if not a2 then u0.REFUND.cosmetic else u0.REFUND.kit
    return kit[a1] or 0
end

function tierOutcomes(a1, a2, a3, a4)
    -- Line: 499
    -- upvalues: tierOutcomes (val), u0 (val)
    -- types: a1: table, a2: table, a3: table, a4: boolean
    local special, v1, v2, v3, v4
    local v5 = {}
    local v6 = a2.chance / 100
    local v7 = a1.unownedFirst or a4
    local v8 = {}
    local v9 = 0
    local groups = a2.groups
    local v10 = nil
    local v11 = nil
    local v12, v13, v14 = a1, a2, a3

    for i, j in groups, v10, v11 do
        if not j.special then
            v1 = {}
            v2 = j.items or {}
            v3 = nil
            v4 = nil

            for k, n in v2, v3, v4 do
                if not v7 or not v14[n] then
                    table.insert(v1, n)
                end
            end

            if #v1 > 0 then
                table.insert(
                    v8,
                    {group = j, items = v1}
                )

                v9 = v9 + j.share
            end
        else
            table.insert(
                v8,
                {group = j, items = {}}
            )

            v9 = v9 + j.share
        end
    end

    if v9 <= 0 then
        if v7 and not v12.unownedFirst then
            return tierOutcomes(v12, v13, v14, false)
        end

        table.insert(
            v5,
            {
                kind = "coins",
                owned = false,
                kit = false,
                key = "coins_" .. v13.rarity,
                rarity = v13.rarity,
                chance = v6,
            }
        )

        return v5
    end

    v10 = nil
    v11 = nil

    for m, i5 in v8, v10, v11 do
        v7 = v6 * i5.group.share / v9
        special = i5.group.special

        if not special then
            v2 = nil
            v3 = nil

            for i6, i7 in i5.items, v2, v3 do
                table.insert(
                    v5,
                    {
                        kind = "item",
                        key = i7,
                        item = i7,
                        rarity = v13.rarity,
                        chance = v7 / #i5.items,
                        owned = v14[i7] == true,
                        kit = u0.isKit(i7),
                    }
                )
            end
        else
            table.insert(
                v5,
                {
                    owned = false,
                    kit = false,
                    key = special,
                    kind = special,
                    rarity = v13.rarity,
                    chance = v7,
                }
            )
        end
    end

    return v5
end

function u0.odds(a1, a2) -- Line: 568; upvalues: tierOutcomes (val), u0 (val); types: a1: table, a2: table
    local v1
    local v2 = {}
    local tiers = a1.tiers
    local v3 = nil
    local v4 = nil
    local v5, v6 = a1, a2

    for i, j in tiers, v3, v4 do
        v1 = v5.guaranteed == true

        for k, n in tierOutcomes(v5, j, v6, v1) do
            table.insert(v2, n)
        end
    end

    if v5.unownedFirst then
        local v7, v8
        v3 = nil
        v4 = nil

        for m, i5 in v5.tiers, v3, v4 do
            v8 = nil
            v7 = nil

            for i6, i7 in i5.groups, v8, v7 do
                for i8, i9 in i7.items or {} do
                    if v6[i9] then
                        table.insert(
                            v2,
                            {
                                kind = "item",
                                chance = 0,
                                owned = true,
                                key = i9,
                                item = i9,
                                rarity = i5.rarity,
                                kit = u0.isKit(i9),
                            }
                        )
                    end
                end
            end
        end
    end

    return v2
end

function u0.quote(a1, a2, a3) -- Line: 601; upvalues: u0 (val); types: a1: table, a2: table, a3: table
    local v1 = {
        a1.id,
        if not a1.robux then "standard" else "paid",
        if a1.id ~= "brawl" then
            ("%*/%*/%*"):format(a3.mythicEpic, a3.mythicLeg, a3.mythicTop)
        else
            tostring(a3.brawl),
    }

    for i, j in u0.items(a1) do
        table.insert(v1, if not a2[j] then "0" else "1")
    end

    return table.concat(v1, "|")
end

local function floorOf(a1, a2, a3)
    -- Line: 614
    -- upvalues: u0 (val), RANK (val)
    -- types: a1: table, a2: table, a3: table
    local PITY = u0.PITY

    if a1.id == "brawl" then
        local brawl = a2.brawl

        if PITY.brawl - 1 <= brawl then
            return RANK.epic, true, nil
        end

        return 0, false, nil
    end

    if a1.robux and not a3[u0.TOP_ITEM] then
        local mythicTop = a2.mythicTop

        if PITY.mythicTop - 1 <= mythicTop then
            return RANK.mythic, true, u0.TOP_ITEM
        end
    end

    local mythicLeg = a2.mythicLeg

    if PITY.mythicLeg - 1 <= mythicLeg then
        return RANK.legendary, true, nil
    end

    local mythicEpic = a2.mythicEpic

    if PITY.mythicEpic - 1 <= mythicEpic then
        return RANK.epic, true, nil
    end

    return 0, false, nil
end

function u0.nextOpen(a1, a2, a3)
    -- Line: 633
    -- upvalues: floorOf (val), RANK (val)
    -- types: a1: table, a2: table, a3: table?
    if not a3 then
        return a1
    end

    local v1, v2, v3 = floorOf(a1, a3, a2)

    if not v2 then
        return a1
    end

    v2 = table.clone(a1)
    v2.tiers = {}
    v2.guaranteed = true

    if v3 then
        v2.tiers = {{rarity = "mythic", chance = 100, groups = {{share = 100, items = {v3}}}}}
        return v2
    end

    v3 = 0

    for i, j in a1.tiers do
        if v1 <= RANK[j.rarity] then
            table.insert(v2.tiers, (table.clone(j)))

            v3 = v3 + j.chance
        end
    end

    for k, n in v2.tiers do
        n.chance = n.chance * (100 / v3)
    end

    return v2
end

local function pick(a1, a2) -- Line: 661; types: a1: table, a2: number
    local v1 = 0

    for i, j in a1 do
        v1 = v1 + j.chance
    end

    local v2 = a2 * v1

    for k, n in a1 do
        v2 = v2 - n.chance

        if v2 < 0 then
            return n
        end
    end

    return a1[#a1]
end

function u0.roll(a1, a2, a3, a4)
    -- Line: 676
    -- upvalues: u0 (val), tierOutcomes (val), RANK (val)
    -- types: a1: table, a2: table, a3: table, a4: userdata?
    local v1
    local v2 = a4 or Random.new()
    local v3 = u0.nextOpen(a1, a2, a3)
    local v4 = v3.guaranteed == true
    local tiers = v3.tiers
    v3 = v2:NextNumber() * 100
    local v5 = tiers[#tiers]

    for i, j in tiers do
        v3 = v3 - j.chance

        if v3 < 0 then
            v5 = j
            break
        end
    end

    local v6 = tierOutcomes(a1, v5, a2, v4)
    local v7 = v2:NextNumber()
    v3 = 0

    for k, n in v6 do
        v3 = v3 + n.chance
    end

    local v8 = v7 * v3

    for m, i5 in v6 do
        v8 = v8 - i5.chance

        if v8 < 0 then
            v1 = i5
            v5 = {
                duplicate = false,
                coins = 0,
                tickets = 0,
                crate = a1.id,
                kind = v1.kind,
                item = v1.item,
                rarity = v1.rarity,
                pity = v4,
            }

            if v1.kind ~= "item" or not v1.item then
                if v1.kind == "coins" then
                    v4 = u0.FALLBACK[v1.rarity] or {coins = 0, tickets = 0}
                    v5.coins = v4.coins
                    v5.tickets = v4.tickets
                elseif v1.kind == "ticket" then
                    v5.tickets = 1
                end
            elseif a2[v1.item] then
                v5.duplicate = true
                v5.coins = u0.refund(v1.rarity, v1.kit)
            elseif v1.kind == "coins" then
                v4 = u0.FALLBACK[v1.rarity] or {coins = 0, tickets = 0}
                v5.coins = v4.coins
                v5.tickets = v4.tickets
            elseif v1.kind == "ticket" then
                v5.tickets = 1
            end

            v1 = RANK[v5.rarity]
            v2 = table.clone(a3)

            if a1.id ~= "brawl" then
                v2.mythicEpic = if not (RANK.epic <= v1) then a3.mythicEpic + 1 else 0
                v2.mythicLeg = if not (RANK.legendary <= v1) then a3.mythicLeg + 1 else 0

                if a1.robux then
                    v2.mythicTop = if v5.item ~= u0.TOP_ITEM then a3.mythicTop + 1 else 0
                end
            else
                v2.brawl = if not (RANK.epic <= v1) then a3.brawl + 1 else 0
            end

            return v5, v2
        end
    end

    v1 = v6[#v6]
    v5 = {duplicate = false, coins = 0, tickets = 0}
    v5.crate = a1.id
    v5.kind = v1.kind
    v5.item = v1.item
    v5.rarity = v1.rarity
    v5.pity = v4

    if v1.kind ~= "item" or not v1.item then
        if v1.kind == "coins" then
            v4 = u0.FALLBACK[v1.rarity] or {coins = 0, tickets = 0}
            v5.coins = v4.coins
            v5.tickets = v4.tickets
        elseif v1.kind == "ticket" then
            v5.tickets = 1
        end
    elseif a2[v1.item] then
        v5.duplicate = true
        v5.coins = u0.refund(v1.rarity, v1.kit)
    elseif v1.kind == "coins" then
        v4 = u0.FALLBACK[v1.rarity] or {coins = 0, tickets = 0}
        v5.coins = v4.coins
        v5.tickets = v4.tickets
    elseif v1.kind == "ticket" then
        v5.tickets = 1
    end

    v1 = RANK[v5.rarity]
    v2 = table.clone(a3)

    if a1.id ~= "brawl" then
        v2.mythicEpic = if not (RANK.epic <= v1) then a3.mythicEpic + 1 else 0
        v2.mythicLeg = if not (RANK.legendary <= v1) then a3.mythicLeg + 1 else 0

        if a1.robux then
            v2.mythicTop = if v5.item ~= u0.TOP_ITEM then a3.mythicTop + 1 else 0
        end
    else
        v2.brawl = if not (RANK.epic <= v1) then a3.brawl + 1 else 0
    end

    return v5, v2
end

function u0.pityLeft(a1, a2, a3) -- Line: 728; upvalues: u0 (val); types: a1: table, a2: table, a3: table
    local PITY = u0.PITY

    if a1.id == "brawl" then
        return {{label = "EPIC+", left = PITY.brawl - a2.brawl, every = PITY.brawl}}
    end

    local v1 = {
        {
            label = "EPIC+",
            left = PITY.mythicEpic - a2.mythicEpic,
            every = PITY.mythicEpic,
        },
        {
            label = "LEGENDARY+",
            left = PITY.mythicLeg - a2.mythicLeg,
            every = PITY.mythicLeg,
        },
    }

    if a1.robux and not a3[u0.TOP_ITEM] then
        table.insert(
            v1,
            {
                label = "DRAGONLORD",
                left = PITY.mythicTop - a2.mythicTop,
                every = PITY.mythicTop,
            }
        )
    end

    return v1
end

u0.MIGRATE = table.freeze({
    wood = {crate = "brawl", n = 1},
    iron = {crate = "brawl", n = 1},
    gold = {crate = "brawl", n = 2},
    diamond = {crate = "mythic", n = 1},
})

function u0.migrate(a1) -- Line: 758; upvalues: u0 (val); types: a1: table
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in u0.MIGRATE, v4, v5 do
        v1 = math.max(0, (math.floor(v6[i] or 0)))

        if v6[i] ~= nil then
            v6[i] = nil
        end

        if v1 > 0 then
            v2 = v1 * j.n
            v6[j.crate] = (v6[j.crate] or 0) + v2
            v3[j.crate] = (v3[j.crate] or 0) + v2
        end
    end

    return v3
end

function u0.remap(a1, a2) -- Line: 775; types: a1: string, a2: number
    if a1 ~= "wood" and a1 ~= "iron" and a1 ~= "gold" then
        if a1 == "diamond" then
            return "mythic", (math.min(a2, 2))
        end

        return a1, a2
    end

    return "brawl", a2
end

return table.freeze(u0)