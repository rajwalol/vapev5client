-- Script path: game:GetService("ReplicatedStorage").Shared.MatchBoosts
-- Decompile time: 77.57 ms

local u0 = {KEY = "m5_match_boosts", ARM = "test", M12_KEY = "m12_death_prices"}
u0.M12_ARMS = table.freeze({"control", "tuned"})
u0.M13_KEY = "m13_whale_visibility"
u0.M13_ARMS = table.freeze({"control", "test"})
u0.DIAMOND_NUDGE_AFTER = 180
u0.DIAMOND_NUDGE_DEATHS = 2
u0.DIAMOND_NUDGE_COOLDOWN = 1200

local function def(a1) -- Line: 93; types: a1: table
    return table.freeze(a1)
end

u0.DEFS = table.freeze({
    voidTotem = table.freeze({
        key = "voidTotem",
        title = "Void Totem",
        benefit = "Saves you from your next void fall, even off knockback",
        badge = "SAVE YOURSELF",
        art = "ui_boost_void_totem",
        unlockAfter = 0,
    }),
    golemSquad = table.freeze({
        key = "golemSquad",
        title = "Golem Squad",
        benefit = "2 Dream Defenders + 3 Bedbugs",
        badge = "POPULAR",
        art = "ui_boost_golem_squad",
        unlockAfter = 60,
        perPlayer = 2,
    }),
    ironPack = table.freeze({
        key = "ironPack",
        title = "Iron Stack",
        benefit = "+48 Iron, right now",
        badge = "QUICK BUY",
        art = "icon_iron",
        unlockAfter = 0,
        perPlayer = 6,
        contextual = true,
    }),
    goldPack = table.freeze({
        key = "goldPack",
        title = "Gold Stack",
        benefit = "+16 Gold, right now",
        badge = "QUICK BUY",
        art = "icon_gold",
        unlockAfter = 0,
        perPlayer = 6,
        contextual = true,
    }),
    starterPack = table.freeze({
        key = "starterPack",
        title = "Starter Pack",
        benefit = "Iron Armor, Stone Sword, 64 Wool and the Miner Kit this match",
        badge = "ONE TIME",
        art = "ui_boost_starter_pack",
        unlockAfter = 0,
        perPlayer = 1,
        contextual = true,
    }),
    emeraldPouch4 = table.freeze({
        key = "emeraldPouch4",
        title = "Emerald Pouch",
        benefit = "+4 Emeralds, right now",
        badge = "MOST BOUGHT",
        art = "ui_boost_emerald_pouch",
        unlockAfter = 60,
        perPlayer = 3,
        group = "emeraldPouch",
    }),
    emeraldPouch8 = table.freeze({
        key = "emeraldPouch8",
        title = "Emerald Sack",
        benefit = "+8 Emeralds, right now",
        badge = "BEST VALUE",
        art = "ui_boost_emerald_pouch",
        unlockAfter = 60,
        perPlayer = 3,
        group = "emeraldPouch",
    }),
    bedFortress = table.freeze({
        key = "bedFortress",
        title = "Bed Fortress",
        benefit = "Blast stone + blast glass round your bed, and a trap",
        badge = "TEAM BUFF",
        art = "ui_boost_bed_fortress",
        unlockAfter = 0,
        perTeam = 1,
    }),
    saveLoot = table.freeze({
        key = "saveLoot",
        title = "Keep Loot",
        benefit = "Respawn now with everything you dropped",
        badge = "SAVE YOURSELF",
        art = "ui_boost_save_loot",
        unlockAfter = 0,
        contextual = true,
    }),
    combatRevive = table.freeze({
        key = "combatRevive",
        title = "Combat Revive",
        benefit = "Iron Armor + Iron Sword + 2 Gapples + 32 Wool",
        badge = "BEST CHANCE",
        art = "ui_boost_combat_revive",
        unlockAfter = 0,
        contextual = true,
    }),
    raidPack = table.freeze({
        key = "raidPack",
        title = "Raid Pack",
        benefit = "2 Fireballs, TNT, Bridge Egg, Gapple, 16 Wool",
        badge = "POPULAR",
        art = "ui_boost_raid_pack",
        unlockAfter = 60,
        perPlayer = 3,
    }),
    autoCollect = table.freeze({
        key = "autoCollect",
        title = "Auto-Collect",
        benefit = "Iron and gold from your forge, anywhere this match",
        badge = "THIS MATCH",
        art = "icon_gold",
        unlockAfter = 0,
        contextual = true,
        perPlayer = 1,
    }),
    endlessWool = table.freeze({
        key = "endlessWool",
        title = "Endless Wool",
        benefit = "Unlimited wool for this match",
        badge = "THIS MATCH",
        art = "block_wool_pink",
        unlockAfter = 0,
        contextual = true,
        perPlayer = 1,
    }),
    diamondTools = table.freeze({
        key = "diamondTools",
        title = "Diamond Tools",
        benefit = "Diamond pickaxe and axe, kept on respawn this match",
        badge = "THIS MATCH",
        art = "icon_pickaxe_diamond",
        unlockAfter = 0,
        contextual = true,
        perPlayer = 1,
    }),
    forgeOverdrive = table.freeze({
        key = "forgeOverdrive",
        title = "Forge Overdrive",
        benefit = "3x team forge + Emeralds for 3 minutes",
        badge = "TEAM BUFF",
        art = "ui_boost_forge_overdrive",
        unlockAfter = 0,
    }),
    supplyDrop = table.freeze({
        key = "supplyDrop",
        title = "Supply Drop",
        benefit = "Loot crates for everyone + a golden one for you",
        badge = "SERVER EVENT",
        art = "ui_boost_supply_drop",
        unlockAfter = 60,
    }),
    diamondGear = table.freeze({
        key = "diamondGear",
        title = "Diamond Loadout",
        benefit = "Full Diamond Armor + Diamond Sword",
        badge = "MYTHIC",
        art = "ui_boost_diamond_gear",
        unlockAfter = 0,
        perPlayer = 1,
        whale = true,
    }),
    bedRestore = table.freeze({
        key = "bedRestore",
        title = "Rebuild Bed",
        benefit = "Your bed back in blast stone: respawn again",
        badge = "CLUTCH",
        art = "ui_boost_bed_restore",
        unlockAfter = 0,
        perTeam = 1,
        whale = true,
    }),
    matchCoinRain = table.freeze({
        key = "matchCoinRain",
        title = "Coin Storm",
        benefit = "2x coins for all + a Mega Drop in your name",
        badge = "SERVER FLEX",
        art = "ui_boost_match_coin_rain",
        unlockAfter = 30,
        perMatch = 1,
        whale = true,
    }),
})
u0.KEYS = table.freeze({
    "autoCollect",
    "endlessWool",
    "diamondTools",
    "ironPack",
    "goldPack",
    "starterPack",
    "voidTotem",
    "golemSquad",
    "emeraldPouch4",
    "emeraldPouch8",
    "bedFortress",
    "saveLoot",
    "combatRevive",
    "raidPack",
    "forgeOverdrive",
    "supplyDrop",
    "diamondGear",
    "bedRestore",
    "matchCoinRain",
})
u0.WHALE_KEYS = table.freeze({"diamondGear", "bedRestore", "matchCoinRain"})
u0.SHOP_KEYS = table.freeze({
    "emeraldPouch4",
    "forgeOverdrive",
    "voidTotem",
    "bedFortress",
    "raidPack",
    "golemSquad",
    "supplyDrop",
    "emeraldPouch8",
})
u0.MAX_TOTEMS = 2
u0.TOTEM_GRACE = 2
u0.OVERDRIVE_SECONDS = 180
u0.OVERDRIVE_MULTIPLIER = 3
u0.SUPPLY_COOLDOWN = 90
u0.LOOT_WINDOW = 20
u0.LOOT_THRESHOLD = 6
u0.RECOVER_SECONDS = 8
u0.TOTEM_RECOVER_SECONDS = 6

function u0.eligible(a1) -- Line: 338; types: a1: table
    local v1 = false

    if type(a1.mode) == "string" then
        v1 = false

        if a1.mode ~= "tutorial" then
            v1 = false

            if a1.mode ~= "practice" then
                v1 = false

                if a1.mode ~= "ranked_solo" then
                    v1 = false

                    if a1.mode ~= "ranked_doubles" then
                        v1 = false

                        if a1.mode ~= "duels_1v1" then
                            v1 = false

                            if a1.mode ~= "duels_2v2" then
                                v1 = false

                                if a1.mode ~= "bridge_1v1" then
                                    v1 = false

                                    if a1.mode ~= "bridge_2v2" then
                                        v1 = false

                                        if a1.practice ~= true then
                                            v1 = false

                                            if a1.showcase ~= true then
                                                v1 = true

                                                if a1.guided ~= nil then
                                                    v1 = a1.guided == ""
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

function u0.active(a1, a2) -- Line: 355; upvalues: u0 (val); types: a1: string?, a2: boolean
    return a2 and a1 == u0.ARM
end

function u0.lockLeft(a1, a2) -- Line: 413; upvalues: u0 (val); types: a1: string, a2: number
    local v1 = u0.DEFS[a1]

    if not v1 then
        return 0
    end

    return (math.max(0, v1.unlockAfter - a2))
end

local function boughtOf(a1, a2) -- Line: 421; upvalues: u0 (val); types: a1: table, a2: table
    local bought = a1.bought or {}

    if not a2.group then
        return bought[a2.key] or 0
    end

    local v1 = 0

    for i, j in u0.KEYS do
        if u0.DEFS[j].group == a2.group then
            v1 = v1 + (bought[j] or 0)
        end
    end

    return v1
end

function u0.check(a1, a2) -- Line: 438; upvalues: u0 (val), boughtOf (val); types: a1: string, a2: table
    local v1, v2
    local v3 = u0.DEFS[a1]

    if not v3 then
        return "unknown", nil
    end

    if a2.running == false then
        return "ended", nil
    end

    if a1 == "saveLoot" then
        return if a2.lootPending ~= true then "no_loot" else "ok", nil
    end

    if a1 == "combatRevive" then
        return if a2.revivable ~= true then "not_out" else "ok", nil
    end

    if a2.eliminated == true then
        return "dead", nil
    end

    local v4 = u0.lockLeft(a1, a2.matchTime)

    if v4 > 0 then
        return "locked", (math.ceil(v4))
    end

    if v3.perPlayer and v3.perPlayer <= (boughtOf(a2, v3)) then
        return "cap", v3.perPlayer
    end

    if v3.perTeam then
        local teamBought = a2.teamBought or {}

        if v3.perTeam <= (teamBought[a1] or 0) then
            return "team_cap", v3.perTeam
        end
    end

    if v3.perMatch then
        local matchBought = a2.matchBought or {}

        if v3.perMatch <= (matchBought[a1] or 0) then
            return "match_cap", v3.perMatch
        end
    end

    if a1 ~= "autoCollect" and a1 ~= "endlessWool" and a1 ~= "diamondTools" then
        if a1 == "bedRestore" then
            if a2.bedAlive == true then
                return "bed_up", nil
            end

            if a2.teamOut == true then
                return "dead", nil
            end

            v1, v2 = a1, a2

            if v1 == "bedFortress" and v2.bedAlive ~= true then
                return "no_bed", nil
            end

            if v1 == "voidTotem" and u0.MAX_TOTEMS <= (v2.totems or 0) then
                return "full", u0.MAX_TOTEMS
            end

            if v1 == "forgeOverdrive" and 0 < (v2.overdriveLeft or 0) then
                return "active", (math.ceil(v2.overdriveLeft))
            end

            if v1 == "supplyDrop" and 0 < (v2.dropLeft or 0) then
                return "cooldown", (math.ceil(v2.dropLeft))
            end

            return "ok", nil
        end

        if a1 == "diamondGear" and a2.alive == false then
            return "respawning", nil
        end

        if a1 == "starterPack" then
            if a2.starterOwned == true then
                return "cap", 1
            end

            if a2.alive == false then
                return "respawning", nil
            end
        end

        v1, v2 = a1, a2

        if v1 == "bedFortress" and v2.bedAlive ~= true then
            return "no_bed", nil
        end

        if v1 == "voidTotem" and u0.MAX_TOTEMS <= (v2.totems or 0) then
            return "full", u0.MAX_TOTEMS
        end

        if v1 == "forgeOverdrive" and 0 < (v2.overdriveLeft or 0) then
            return "active", (math.ceil(v2.overdriveLeft))
        end

        if v1 == "supplyDrop" and 0 < (v2.dropLeft or 0) then
            return "cooldown", (math.ceil(v2.dropLeft))
        end

        return "ok", nil
    end

    if not a2.restrictedPerks and not a2.teamOut then
        if a2.alive ~= true then
            return "respawning", nil
        end

        if a1 == "diamondTools" and a2.diamondToolsOwned then
            return "active", nil
        end

        if a1 == "bedRestore" then
            if a2.bedAlive == true then
                return "bed_up", nil
            end

            if a2.teamOut == true then
                return "dead", nil
            end

            v1, v2 = a1, a2

            if v1 == "bedFortress" and v2.bedAlive ~= true then
                return "no_bed", nil
            end

            if v1 == "voidTotem" and u0.MAX_TOTEMS <= (v2.totems or 0) then
                return "full", u0.MAX_TOTEMS
            end

            if v1 == "forgeOverdrive" and 0 < (v2.overdriveLeft or 0) then
                return "active", (math.ceil(v2.overdriveLeft))
            end

            if v1 == "supplyDrop" and 0 < (v2.dropLeft or 0) then
                return "cooldown", (math.ceil(v2.dropLeft))
            end

            return "ok", nil
        end

        if a1 == "diamondGear" and a2.alive == false then
            return "respawning", nil
        end

        if a1 == "starterPack" then
            if a2.starterOwned == true then
                return "cap", 1
            end

            if a2.alive == false then
                return "respawning", nil
            end
        end

        v1, v2 = a1, a2

        if v1 == "bedFortress" and v2.bedAlive ~= true then
            return "no_bed", nil
        end

        if v1 == "voidTotem" and u0.MAX_TOTEMS <= (v2.totems or 0) then
            return "full", u0.MAX_TOTEMS
        end

        if v1 == "forgeOverdrive" and 0 < (v2.overdriveLeft or 0) then
            return "active", (math.ceil(v2.overdriveLeft))
        end

        if v1 == "supplyDrop" and 0 < (v2.dropLeft or 0) then
            return "cooldown", (math.ceil(v2.dropLeft))
        end

        return "ok", nil
    end

    return "ended", nil
end

function u0.receipt(a1, a2) -- Line: 506; upvalues: u0 (val); types: a1: string, a2: table
    local v1 = table.clone(a2)
    v1.matchTime = (1 / 0)

    if u0.check(a1, v1) == "ok" then
        return "grant"
    end

    return "save"
end

function u0.clock(a1) -- Line: 514; types: a1: number
    local v1 = math.max(0, (math.ceil(a1)))
    return string.format("%d:%02d", v1 // 60, v1 % 60)
end

function u0.blockedLabel(a1, a2) -- Line: 520; upvalues: u0 (val); types: a1: string, a2: number?
    if a1 == "ok" then
        return nil
    end

    if a1 == "locked" then
        return (("Unlocks in %*"):format((u0.clock(a2 or 0))))
    end

    if a1 ~= "cap" and a1 ~= "team_cap" and a1 ~= "match_cap" then
        if a1 == "bed_up" then
            return "Bed still standing"
        end

        if a1 == "respawning" then
            return "After you respawn"
        end

        if a1 == "no_bed" then
            return "Bed destroyed"
        end

        if a1 == "full" then
            return (("%*/%* held"):format(u0.MAX_TOTEMS, u0.MAX_TOTEMS))
        end

        if a1 == "active" then
            if a2 then
                return (("Active %*"):format((u0.clock(a2))))
            end

            return "Active"
        end

        if a1 == "cooldown" then
            return (("Ready in %*"):format((u0.clock(a2 or 0))))
        end

        if a1 == "dead" then
            return "Eliminated"
        end

        if a1 == "ended" then
            return "Match over"
        end

        return "Unavailable"
    end

    return "Limit reached"
end

u0.LOOT_VALUE = table.freeze({
    sword_stone = 0.5,
    sword_iron = 3,
    sword_diamond = 6,
    sword_netherite = 8,
    bow = 3,
    bow_power = 4,
    bow_punch = 5,
    crossbow_light = 4,
    crossbow_heavy = 5,
    stick_knockback = 2,
    arrow = 0.05,
    ender_pearl = 4,
    golden_apple = 1.5,
    fireball = 1,
    tnt = 1.5,
    bridge_egg = 1.5,
    popup_tower = 2,
    dream_defender = 3,
    bedbug = 1,
    potion_speed = 1.5,
    potion_jump = 1.5,
    potion_invisibility = 2,
    water_bucket = 0.5,
    obsidian = 0.5,
    emerald = 1.5,
    diamond = 0.75,
    gold = 0.25,
    iron = 0.02,
    wool = 0.02,
})
local u176 = {sword_iron = true, sword_diamond = true, sword_netherite = true}
local u177 = {
    bow = true,
    bow_power = true,
    bow_punch = true,
    crossbow_light = true,
    crossbow_heavy = true,
}

function u0.qualifies(a1) -- Line: 590; upvalues: u176 (val), u177 (val); types: a1: table
    if not (2 <= (a1.emerald or 0))
        and not (8 <= (a1.gold or 0))
        and not (1 <= (a1.ender_pearl or 0)) then
        if 2 <= (a1.golden_apple or 0) then
            return true
        end

        for i, j in a1 do
            if j > 0 then
                if not u176[i] and not u177[i] then
                    continue
                end

                return true
            end
        end

        return false
    end

    return true
end

function u0.lootSummary(a1) -- Line: 607; upvalues: u0 (val); types: a1: table
    local v1
    local v2 = {}
    local v3 = 0

    for i, j in a1 do
        if j > 0 then
            v1 = (u0.LOOT_VALUE[i] or 0.05) * j
            v3 = v3 + v1

            table.insert(
                v2,
                {id = i, count = j, value = v1}
            )
        end
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 617
            if a1.value ~= a2.value then
                return a2.value < a1.value
            end

            return a1.id < a2.id
        end
    )

    local v4 = {}

    for k = 1, (math.min(4, #v2)) do
        v4[k] = v2[k]
    end

    v3 = math.floor(v3 * 100 + 0.5) / 100
    local v5 = {value = v3, top = v4, lines = v2}
    local v6 = u0.qualifies(a1) or u0.LOOT_THRESHOLD <= v3
    v5.qualifies = v6

    return v5
end

function u0.encodeLoot(a1) -- Line: 637; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (("%*:%*"):format(j.id, j.count)))
    end

    return table.concat(v1, ",")
end

function u0.decodeLoot(a1) -- Line: 645; types: a1: string?
    local v1 = {}

    if type(a1) ~= "string" then
        return v1
    end

    for i, j in string.gmatch(a1, "([%w_]+):(%d+)") do
        table.insert(
            v1,
            {id = i, count = tonumber(j)}
        )
    end

    return v1
end

function u0.deathOffer(a1) -- Line: 660; upvalues: u0 (val); types: a1: table
    if a1.active and not a1.final then
        if a1.lootQualifies then
            return "saveLoot"
        end

        if a1.cause == "void" and a1.totems < u0.MAX_TOTEMS then
            return "voidTotem"
        end

        return nil
    end

    return nil
end

function u0.lootDeadline(a1, a2) -- Line: 681; upvalues: u0 (val); types: a1: number, a2: number
    return (math.max(a1, a2 + u0.LOOT_WINDOW))
end

function u0.recoverOffer(a1) -- Line: 690; upvalues: u0 (val); types: a1: table
    if not a1.active then
        return nil, 0
    end

    if a1.offer == "saveLoot" and a1.lootPending then
        return "loot", u0.RECOVER_SECONDS
    end

    if a1.cause == "void" and a1.totems <= 0 then
        return "totem", u0.TOTEM_RECOVER_SECONDS
    end

    return nil, 0
end

function u0.restoreNudge(a1) -- Line: 713; types: a1: table
    return a1.active and not a1.eliminated and not a1.teamOut and a1.bought <= 0
end

function u0.recovery(a1) -- Line: 719; types: a1: string?
    local v1 = true

    if a1 ~= "card" then
        v1 = a1 == "both"
    end

    local v2 = true

    if a1 ~= "clock" then
        v2 = a1 == "both"
    end

    return v1, v2
end

function u0.revivePackSaves(a1, a2, a3) -- Line: 725; types: a1: number, a2: number, a3: number
    local v1 = false

    if a1 > 0 then
        v1 = false

        if a2 > 0 then
            v1 = a2 < a1 * a3
        end
    end

    return v1
end

function u0.repeatPack(a1, a2, a3, a4) -- Line: 730; types: a1: string?, a2: boolean, a3: boolean, a4: boolean
    local v1 = a2

    if v1 then
        v1 = a3

        if v1 then
            v1 = a4

            if v1 then
                v1 = true

                if a1 ~= "control" then
                    v1 = a1 == "pack"
                end
            end
        end
    end

    local v2 = v1

    if a1 == nil then
        return v2, a4
    end

    return v2, v1 and a1 == "pack"
end

function u0.deathProduct(a1, a2, a3, a4, a5)
    -- Line: 742
    -- types: a1: string, a2: string?, a3: table, a4: table?, a5: table?
    if a1 == "revive" and a5 then
        if a2 == "tuned" and a5.revive19 and 0 < a5.revive19.product then
            return a5.revive19
        end

        return a5.revive
    end

    return a3[a1]
end

function u0.diamondNudgeEligible(a1) -- Line: 763; upvalues: u0 (val); types: a1: table
    if a1.lastNudgeAt
        and a1.now
        and a1.now - a1.lastNudgeAt < u0.DIAMOND_NUDGE_COOLDOWN then
        return false
    end

    local active = a1.active

    if active then
        active = not a1.shown

        if active then
            active = a1.alive

            if active then
                active = false

                if u0.DIAMOND_NUDGE_AFTER <= a1.matchTime then
                    active = false

                    if u0.DIAMOND_NUDGE_DEATHS <= a1.deaths then
                        active = false

                        if a1.armor < 4 then
                            active = a1.bought <= 0
                        end
                    end
                end
            end
        end
    end

    return active
end

function u0.fortressLayout(a1, a2) -- Line: 794; types: a1: table, a2: table
    local X_2, Y_2, v1, v2, v3, v4
    local v5 = #a2
    local v6 = {}
    local v7 = {}

    for i, j in a1 do
        X_2 = j.X
        Y_2 = j.Y
        v7[(("%*,%*,%*"):format(X_2, Y_2, j.Z))] = true
    end

    local v8 = nil
    local v9 = nil

    for k, n in a1, v8, v9 do
        for m = -v5, v5 do
            for i5 = -v5, v5 do
                for i6 = 0, v5 do
                    v1 = (math.abs(m)) + math.abs(i5) + i6

                    if v1 >= 1 and v1 <= v5 then
                        v2 = n + Vector3.new(m, i6, i5)
                        v3 = ("%*,%*,%*"):format(v2.X, v2.Y, v2.Z)

                        if not v7[v3] then
                            v4 = v6[v3]

                            if not v4 or v1 < v4.layer then
                                v6[v3] = {cell = v2, layer = v1}
                            end
                        end
                    end
                end
            end
        end
    end

    v7 = {}

    for i7, i8 in v6 do
        table.insert(
            v7,
            {cell = i8.cell, block = a2[i8.layer], layer = i8.layer}
        )
    end

    table.sort(
        v7,
        function(a1, a2) -- Line: 824
            if a1.layer ~= a2.layer then
                return a1.layer < a2.layer
            end

            if a1.cell.Y ~= a2.cell.Y then
                return a1.cell.Y < a2.cell.Y
            end

            if a1.cell.X ~= a2.cell.X then
                return a1.cell.X < a2.cell.X
            end

            return a1.cell.Z < a2.cell.Z
        end
    )

    return v7
end

function u0.coverCount(a1, a2) -- Line: 840; upvalues: u0 (val); types: a1: table, a2: function
    local v1 = 0

    for i, j in u0.fortressLayout(
        a1,
        {"x"}
    ) do
        if a2(j.cell) then
            v1 = v1 + 1
        end
    end

    return v1
end

function u0.overdriveLeft(a1, a2) -- Line: 852; types: a2: number
    if type(a1) == "number" then
        return (math.max(0, a1 - a2))
    end

    return 0
end

function u0.forgeMultiplier(a1, a2) -- Line: 857; upvalues: u0 (val); types: a2: number
    if 0 < (u0.overdriveLeft(a1, a2)) then
        return u0.OVERDRIVE_MULTIPLIER
    end

    return 1
end

function u0.baseEmeraldOn(a1, a2, a3) -- Line: 862; upvalues: u0 (val); types: a1: number, a3: number
    local v1 = true

    if not (a1 >= 3) then
        v1 = 0 < (u0.overdriveLeft(a2, a3))
    end

    return v1
end

local u196 = {
    {w = 20, id = "gold", min = 6, max = 10},
    {w = 12, id = "emerald", min = 1, max = 2},
    {w = 14, id = "fireball", min = 1, max = 2},
    {w = 6, id = "ender_pearl", min = 1, max = 1},
    {w = 8, id = "potion_speed", min = 1, max = 1},
    {w = 6, id = "potion_jump", min = 1, max = 1},
    {w = 14, id = "golden_apple", min = 1, max = 2},
    {w = 12, id = "iron", min = 16, max = 24},
    {w = 8, id = "tnt", min = 1, max = 1},
}
u0.CRATE_TABLE = table.freeze(u196)
u0.VIP_BONUS = table.freeze({"stick_knockback", "dream_defender", "bridge_egg"})

function u0.rollCrate(a1, a2) -- Line: 887; upvalues: u0 (val), u196 (val); types: a1: function, a2: boolean
    local v1, v2

    if a2 then
        return {
            {id = "emerald", count = 4},
            {id = "fireball", count = 2},
            {id = "golden_apple", count = 2},
            {
                count = 1,
                id = u0.VIP_BONUS[math.clamp(math.floor((a1()) * #u0.VIP_BONUS) + 1, 1, 3)],
            },
        }
    end

    local v3 = {}
    local v4 = {}

    for i = 1, 2 do
        v1 = 0

        for j, k in u196 do
            if not v4[j] then
                v1 = v1 + k.w
            end
        end

        v2 = v5() * v1

        for n, m in u196 do
            if not v4[n] then
                v2 = v2 - m.w

                if v2 < 0 then
                    v4[n] = true
                    v1 = m.min + (math.floor((v5()) * (m.max - m.min + 1)))

                    table.insert(
                        v3,
                        {
                            id = m.id,
                            count = math.clamp(v1, m.min, m.max),
                        }
                    )
                    break
                end
            end
        end
    end

    return v3
end

u0.FORGE_DWELL = 2.5
u0.FORGE_AFTER = 35
u0.FORGE_GAP = 90
u0.FORGE_DISMISS_GAP = 180
u0.FORGE_MAX = 3
u0.FORGE_MAX_TOUCH = 1
u0.FORGE_NEAR = 10
u0.ISLAND_RADIUS = 36
u0.BED_NUDGE_AFTER = 45
u0.INTRUDER_SECONDS = 8

function u0.forgePrompt(a1) -- Line: 937; upvalues: u0 (val); types: a1: table
    if a1.active and not a1.overdrive and a1.locked ~= true then
        if a1.matchTime ~= nil and a1.matchTime < u0.FORGE_AFTER then
            return false
        end

        if a1.touch == true and a1.dismissed then
            return false
        end

        local FORGE_MAX_TOUCH = if a1.touch ~= true then u0.FORGE_MAX else u0.FORGE_MAX_TOUCH

        if not (FORGE_MAX_TOUCH <= a1.shown) and not (a1.dwell < u0.FORGE_DWELL) then
            if a1.lastAt then
                local FORGE_DISMISS_GAP = if not a1.dismissed then
                    u0.FORGE_GAP
                else
                    u0.FORGE_DISMISS_GAP

                if a1.now - a1.lastAt < FORGE_DISMISS_GAP then
                    return false
                end
            end

            return true
        end

        return false
    end

    return false
end

function u0.bedNudge(a1) -- Line: 975; upvalues: u0 (val); types: a1: table
    local active = a1.active

    if active then
        active = not a1.shown

        if active then
            active = not a1.fortress

            if active then
                active = a1.bedAlive

                if active then
                    active = a1.onIsland

                    if active then
                        active = false

                        if a1.cover == 0 then
                            active = u0.BED_NUDGE_AFTER <= a1.matchTime
                        end
                    end
                end
            end
        end
    end

    return active
end

u0.NEED_MORE_KEY = "m9_need_more"
u0.PACK_AMOUNT = table.freeze({ironPack = 48, goldPack = 16, emeraldPouch4 = 4, emeraldPouch8 = 8})

function u0.needMoreKey(a1, a2, a3, a4, a5)
    -- Line: 1000
    -- upvalues: u0 (val)
    -- types: a1: string, a2: number, a3: number, a4: function, a5: boolean
    if a3 <= a2 then
        return nil
    end

    if a1 == "emerald" then
        return u0.emeraldCta(a1, a2, a3, a4("emeraldPouch4"), a4("emeraldPouch8"))
    end

    if a5 and a1 == "iron" and a4("ironPack") then
        return "ironPack"
    end

    if a5 and a1 == "gold" and a4("goldPack") then
        return "goldPack"
    end

    return nil
end

u0.STARTER_KEY = "m8_starter_float"
u0.STARTER_SHOP_KEY = "starter_shop"

function u0.starterInShop(a1, a2) -- Line: 1027; types: a1: string?, a2: string?
    local v1 = false

    if a1 == "test" then
        v1 = a2 == "a"
    end

    return v1
end

function u0.shelfTrial(a1, a2, a3, a4) -- Line: 1033; types: a1: string?, a2: number, a3: number, a4: boolean
    if a2 > 0 then
        return nil
    end

    if a1 == "loot" and a4 then
        return "loot_shelf"
    end

    if a1 == "totem" and a3 == 0 then
        return "void_shelf"
    end

    return nil
end

function u0.shopRecovery(a1, a2, a3) -- Line: 1047; types: a1: boolean, a2: table, a3: string?
    local v1 = a1

    if v1 then
        v1 = false

        if a2.alive == true then
            v1 = false

            if a2.running == true then
                v1 = false

                if a2.eliminated ~= true then
                    v1 = false

                    if a3 == "loot" then
                        v1 = a2.lootPending == true
                    end
                end
            end
        end
    end

    return v1
end

function u0.shopStarter(a1, a2, a3, a4)
    -- Line: 1058
    -- upvalues: u0 (val)
    -- types: a1: boolean, a2: table, a3: number, a4: boolean
    local v1 = a1

    if v1 then
        v1 = false

        if a2.alive == true then
            v1 = false

            if a2.running == true then
                v1 = false

                if u0.check("starterPack", a2) == "ok" then
                    v1 = true

                    if not (a3 > 0) then
                        v1 = not a4
                    end
                end
            end
        end
    end

    return v1
end

u0.FLOAT_AFTER = 20

function u0.showStarterFloat(a1, a2, a3)
    -- Line: 1067
    -- upvalues: u0 (val)
    -- types: a1: string?, a2: boolean, a3: table
    local v1 = a2

    if v1 then
        v1 = false

        if a1 == "test" then
            v1 = false

            if a3.starterOwned ~= true then
                v1 = false

                if a3.running ~= false then
                    v1 = false

                    if a3.eliminated ~= true then
                        v1 = u0.FLOAT_AFTER <= a3.matchTime
                    end
                end
            end
        end
    end

    return v1
end

function u0.emeraldCta(a1, a2, a3, a4, a5)
    -- Line: 1076
    -- types: a1: string, a2: number, a3: number, a4: boolean, a5: boolean
    if a1 == "emerald" and not (a3 <= a2) then
        if 4 < a3 - a2 and a5 then
            return "emeraldPouch8"
        end

        if a4 then
            return "emeraldPouch4"
        end

        if a5 then
            return "emeraldPouch8"
        end

        return nil
    end

    return nil
end

function u0.addSaved(a1, a2) -- Line: 1092; types: a1: table?, a2: string
    local v1 = if not a1 then {} else table.clone(a1)
    v1[a2] = (v1[a2] or 0) + 1

    return v1
end

function u0.takeSaved(a1, a2) -- Line: 1099; types: a1: table?, a2: string
    local v1
    local v2 = (if not a1 then {} else table.clone(a1))[a2] or 0

    if v2 <= 0 then
        return false, v1
    end

    v1[a2] = if not (v2 > 1) then nil else v2 - 1

    return true, v1
end

return table.freeze(u0)