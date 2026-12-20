-- Script path: game:GetService("ReplicatedStorage").Shared.KitAbilities
-- Decompile time: 22.25 ms

local u0 = {
    NONE = "kit_none",
    ARCHER = "kit_archer",
    BUILDER = "kit_builder",
    MINER = "kit_miner",
    MEDIC = "kit_medic",
    REAPER = "kit_reaper",
    BARBARIAN = "kit_barbarian",
    PYRO = "kit_pyro",
    SCOUT = "kit_scout",
    TRAPPER = "kit_trapper",
    FROSTBITE = "kit_frostblade",
    VOLT = "kit_volt",
    PHANTOM = "kit_phantom",
    VANGUARD = "kit_vanguard",
    DRAGONLORD = "kit_dragonlord",
}
u0.CHASE = table.freeze({u0.REAPER, u0.BARBARIAN, u0.PYRO})
u0.ARCHER_ARROW_DISCOUNT = 0.5
u0.ARCHER_ARROW_DAMAGE = 1.15
u0.BUILDER_WOOL_DISCOUNT = 2
u0.BUILDER_PLACE_SCALE = 0.7
u0.BUILDER_TOWER_DISCOUNT = 8
u0.MINER_BREAK_SCALE = 0.7
u0.MINER_BONUS_IRON_CHANCE = 0.35
u0.MINER_BONUS_GOLD_CHANCE = 0.2
u0.MEDIC_APPLE_DISCOUNT = 1
u0.REAPER_HEAL = 25
u0.REAPER_SPEED = 3
u0.REAPER_GOLD = 2
u0.REAPER_EMERALD_CHANCE = 0.25
u0.RAGE_PER_TIER = 100
u0.RAGE_SWORDS = table.freeze({"sword_stone", "sword_iron", "sword_diamond", "sword_diamond"})
u0.RAGE_MAX_TIER = #u0.RAGE_SWORDS
u0.RAGE_MAX = u0.RAGE_PER_TIER * u0.RAGE_MAX_TIER
u0.RAGEBLADE_BONUS = 5
u0.RAGE_TIER_NAMES = table.freeze({"Stone", "Iron", "Diamond", "Rageblade"})
u0.PYRO_FIREBALL_DISCOUNT = 16
u0.PYRO_FIREBALL_DAMAGE = 1.35
u0.PYRO_FIREBALL_KNOCKBACK = 1.2
u0.PYRO_BURN_SECONDS = 2
u0.PYRO_SCORCH = 4
u0.PYRO_START_FIREBALLS = 1
u0.SCOUT_SPEED = 5
u0.SCOUT_PEARL_DISCOUNT = 1
u0.TRAPPER_DISCOUNT = 0.75
u0.TRAPPER_OFFERS = table.freeze({endstone = true, blastglass = true, obsidian = true})
u0.TRAPPER_RADIUS = 18
u0.TRAPPER_DAMAGE = 0.15
u0.FROST_EVERY = 3
u0.FROST_DAMAGE = 4
u0.FROST_SLOW = 2
u0.VOLT_TNT_DISCOUNT = 0.75
u0.VOLT_EVERY = 4
u0.VOLT_DAMAGE = 6
u0.VOLT_SPEED = 2
u0.PHANTOM_BOOST = 3
u0.PHANTOM_BREAK_SCALE = 0.85
u0.VANGUARD_HEALTH = 20
u0.VANGUARD_COINS = 1.25
u0.VANGUARD_XP = 1.25
u0.DRAGON_HEAL = 15
u0.DRAGON_GOLD = 1
u0.DRAGON_RADIUS = 12
u0.DRAGON_BURN = 2
u0.DRAGON_START_FIREBALLS = 1
u0.DRAGON_COINS = 1.15
local u90 = table.freeze({
    interval = 3,
    soloInterval = 3,
    radius = 18,
    allyHeal = 3,
    selfSoloHeal = 2,
})
local u93 = table.freeze({
    interval = 3,
    soloInterval = 3,
    radius = 18,
    allyHeal = 3,
    selfSoloHeal = 2,
})

function u0.of(a1) -- Line: 151; upvalues: u0 (val); types: a1: userdata?
    if a1 and a1:GetAttribute("RankedMatch") ~= true and a1:GetAttribute("BridgeGoals") == nil then
        local Attribute = a1:GetAttribute("Kit")

        if type(Attribute) == "string" and Attribute ~= "" then
            return Attribute
        end

        return u0.NONE
    end

    return u0.NONE
end

function u0.isChase(a1) -- Line: 160; upvalues: u0 (val); types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = table.find(u0.CHASE, a1) ~= nil
    end

    return v1
end

function u0.woolCost(a1, a2) -- Line: 165; upvalues: u0 (val); types: a1: string?, a2: number
    if a1 == u0.BUILDER then
        return (math.max(1, a2 - u0.BUILDER_WOOL_DISCOUNT))
    end

    return a2
end

function u0.offerCost(a1, a2, a3) -- Line: 173; upvalues: u0 (val); types: a1: string?, a2: string, a3: number
    if a2 == "wool" then
        return u0.woolCost(a1, a3)
    end

    if a2 == "popup_tower" and a1 == u0.BUILDER then
        return (math.max(1, a3 - u0.BUILDER_TOWER_DISCOUNT))
    end

    if a2 == "arrow" and a1 == u0.ARCHER then
        return (math.max(1, (math.floor(a3 * u0.ARCHER_ARROW_DISCOUNT))))
    end

    if a2 == "golden_apple" and a1 == u0.MEDIC then
        return (math.max(1, a3 - u0.MEDIC_APPLE_DISCOUNT))
    end

    if a2 == "fireball" and a1 == u0.PYRO then
        return (math.max(1, a3 - u0.PYRO_FIREBALL_DISCOUNT))
    end

    if a2 == "ender_pearl" and a1 == u0.SCOUT then
        return (math.max(1, a3 - u0.SCOUT_PEARL_DISCOUNT))
    end

    if a1 == u0.TRAPPER and u0.TRAPPER_OFFERS[a2] then
        return (math.max(1, (math.round(a3 * u0.TRAPPER_DISCOUNT))))
    end

    if a2 == "tnt" and a1 == u0.VOLT then
        return (math.max(1, (math.round(a3 * u0.VOLT_TNT_DISCOUNT))))
    end

    return a3
end

function u0.placeCooldownScale(a1) -- Line: 195; upvalues: u0 (val); types: a1: string?
    if a1 == u0.BUILDER then
        return u0.BUILDER_PLACE_SCALE
    end

    return 1
end

function u0.breakTimeScale(a1) -- Line: 203; upvalues: u0 (val); types: a1: string?
    if a1 == u0.MINER then
        return u0.MINER_BREAK_SCALE
    end

    if a1 == u0.PHANTOM then
        return u0.PHANTOM_BREAK_SCALE
    end

    return 1
end

function u0.bonusIronChance(a1) -- Line: 213; upvalues: u0 (val); types: a1: string?
    if a1 == u0.MINER then
        return u0.MINER_BONUS_IRON_CHANCE
    end

    return 0
end

function u0.bonusChance(a1, a2) -- Line: 221; upvalues: u0 (val); types: a1: string?, a2: string
    if a1 ~= u0.MINER then
        return 0
    end

    if a2 == "iron" then
        return u0.MINER_BONUS_IRON_CHANCE
    end

    if a2 == "gold" then
        return u0.MINER_BONUS_GOLD_CHANCE
    end

    return 0
end

function u0.medicHeal(a1, a2)
    -- Line: 233
    -- upvalues: u0 (val), u93 (val), u90 (val)
    -- types: a1: string?, a2: boolean?
    if a1 ~= u0.MEDIC then
        return nil
    end

    if a2 then
        return u93
    end

    return u90
end

function u0.hasCrossbows(a1) -- Line: 241; upvalues: u0 (val); types: a1: string?
    return a1 == u0.ARCHER
end

function u0.arrowDamageScale(a1) -- Line: 246; upvalues: u0 (val); types: a1: string?
    if a1 == u0.ARCHER then
        return u0.ARCHER_ARROW_DAMAGE
    end

    return 1
end

function u0.offerVisible(a1, a2) -- Line: 251; upvalues: u0 (val); types: a1: string?, a2: string?
    if not a2 then
        return true
    end

    if a2 == u0.ARCHER then
        return u0.hasCrossbows(a1)
    end

    return a1 == a2
end

function u0.soulHarvest(a1, a2) -- Line: 266; upvalues: u0 (val); types: a1: string?, a2: number
    if a1 ~= u0.REAPER then
        return nil
    end

    return {
        heal = u0.REAPER_HEAL,
        speed = u0.REAPER_SPEED,
        gold = u0.REAPER_GOLD,
        emerald = a2 < u0.REAPER_EMERALD_CHANCE,
    }
end

function u0.rageTier(a1) -- Line: 281; upvalues: u0 (val); types: a1: number
    return (math.clamp(math.floor(a1 / u0.RAGE_PER_TIER), 0, u0.RAGE_MAX_TIER))
end

function u0.addRage(a1, a2, a3) -- Line: 286; upvalues: u0 (val); types: a1: string?, a2: number, a3: number
    if a1 == u0.BARBARIAN and not (a3 <= 0) then
        return (math.min(u0.RAGE_MAX, a2 + a3))
    end

    return a2
end

function u0.rageAfterDeath(a1) -- Line: 294; upvalues: u0 (val); types: a1: number
    return (math.max(0, (u0.rageTier(a1)) - 1)) * u0.RAGE_PER_TIER
end

function u0.rageSword(a1) -- Line: 300; upvalues: u0 (val); types: a1: number
    return u0.RAGE_SWORDS[a1]
end

function u0.rageBonus(a1, a2) -- Line: 305; upvalues: u0 (val); types: a1: string?, a2: number
    if a1 == u0.BARBARIAN and u0.RAGE_MAX_TIER <= (u0.rageTier(a2)) then
        return u0.RAGEBLADE_BONUS
    end

    return 0
end

function u0.fireballScale(a1) -- Line: 315; upvalues: u0 (val); types: a1: string?
    if a1 == u0.PYRO then
        return u0.PYRO_FIREBALL_DAMAGE, u0.PYRO_FIREBALL_KNOCKBACK
    end

    return 1, 1
end

function u0.meleeBurn(a1) -- Line: 323; upvalues: u0 (val); types: a1: string?
    if a1 == u0.PYRO then
        return u0.PYRO_BURN_SECONDS
    end

    return 0
end

function u0.fireImmune(a1) -- Line: 328; upvalues: u0 (val); types: a1: string?
    return a1 == u0.PYRO
end

function u0.startFireballs(a1) -- Line: 333; upvalues: u0 (val); types: a1: string?
    if a1 == u0.PYRO then
        return u0.PYRO_START_FIREBALLS
    end

    if a1 == u0.DRAGONLORD then
        return u0.DRAGON_START_FIREBALLS
    end

    return 0
end

function u0.rushSpeed(a1) -- Line: 345; upvalues: u0 (val); types: a1: string?
    if a1 == u0.SCOUT then
        return u0.SCOUT_SPEED
    end

    return 0
end

function u0.bedGuardDamage(a1, a2, a3) -- Line: 351; upvalues: u0 (val); types: a1: string?, a2: number, a3: number?
    if a1 == u0.TRAPPER and a3 and not (u0.TRAPPER_RADIUS < a3) and not (a2 <= 0) then
        return a2 * u0.TRAPPER_DAMAGE
    end

    return 0
end

local u122 = table.freeze({ability = "frostbite", speed = 0, damage = u0.FROST_DAMAGE, slow = u0.FROST_SLOW})
local u127 = table.freeze({ability = "volt_zap", slow = 0, damage = u0.VOLT_DAMAGE, speed = u0.VOLT_SPEED})

function u0.hitProc(a1, a2) -- Line: 374; upvalues: u0 (val), u122 (val), u127 (val); types: a1: string?, a2: number
    if a2 <= 0 then
        return nil
    end

    if a1 == u0.FROSTBITE and a2 % u0.FROST_EVERY == 0 then
        return u122
    end

    if a1 == u0.VOLT and a2 % u0.VOLT_EVERY == 0 then
        return u127
    end

    return nil
end

function u0.shadowBoost(a1) -- Line: 386; upvalues: u0 (val); types: a1: string?
    if a1 == u0.PHANTOM then
        return u0.PHANTOM_BOOST
    end

    return 0
end

function u0.bonusHealth(a1) -- Line: 391; upvalues: u0 (val); types: a1: string?
    if a1 == u0.VANGUARD then
        return u0.VANGUARD_HEALTH
    end

    return 0
end

local u137 = table.freeze({
    heal = u0.DRAGON_HEAL,
    gold = u0.DRAGON_GOLD,
    radius = u0.DRAGON_RADIUS,
    burn = u0.DRAGON_BURN,
})

function u0.dragonFlame(a1) -- Line: 405; upvalues: u0 (val), u137 (val); types: a1: string?
    if a1 == u0.DRAGONLORD then
        return u137
    end

    return nil
end

function u0.coinMultiplier(a1) -- Line: 410; upvalues: u0 (val); types: a1: string?
    if a1 == u0.VANGUARD then
        return u0.VANGUARD_COINS
    end

    if a1 == u0.DRAGONLORD then
        return u0.DRAGON_COINS
    end

    return 1
end

function u0.xpMultiplier(a1) -- Line: 420; upvalues: u0 (val); types: a1: string?
    if a1 == u0.VANGUARD then
        return u0.VANGUARD_XP
    end

    return 1
end

return table.freeze(u0)