-- Script path: game:GetService("ReplicatedStorage").Shared.KitTrial
-- Decompile time: 8.93 ms

local KitAbilities = require(script.Parent.KitAbilities)
local u5 = {KEY = "e1_kit_trial", MIN_GAMES = 1, MAX_GAMES = 2}
u5.TRIAL_KITS = table.freeze({KitAbilities.BUILDER, KitAbilities.ARCHER})
local u14 = {
    [KitAbilities.BUILDER] = "BUILDER",
    [KitAbilities.ARCHER] = "ARCHER",
    [KitAbilities.MINER] = "MINER",
    [KitAbilities.PYRO] = "PYRO",
    [KitAbilities.REAPER] = "REAPER",
}
local u25 = {
    [KitAbilities.PYRO] = "Fire immunity and stronger fireballs this match!",
    [KitAbilities.REAPER] = "Heal and gain speed on kills this match!",
}
u25[KitAbilities.BUILDER] = (("Cheaper wool & %*%% faster building this match!"):format((math.round((1 - KitAbilities.BUILDER_PLACE_SCALE) * 100))))
u25[KitAbilities.ARCHER] = "Crossbows unlocked in the item shop this match!"
u25[KitAbilities.MINER] = "Starts with a Stone Pickaxe & faster mining!"

function u5.pickTrialKit(a1) -- Line: 35; upvalues: u5 (val); types: a1: number?
    return u5.TRIAL_KITS[(if type(a1) ~= "number" then 0 else math.abs((math.floor(a1)))) % #u5.TRIAL_KITS + 1]
end

function u5.eligible(a1, a2, a3)
    -- Line: 43
    -- upvalues: u5 (val), KitAbilities (val)
    -- types: a1: number?, a2: string?, a3: boolean?
    if a3 ~= true then
        return false
    end

    if type(a1) == "number" and a1 == a1 then
        if not (a1 < u5.MIN_GAMES) and not (u5.MAX_GAMES < a1) then
            if a2 ~= nil and a2 ~= "" and a2 ~= KitAbilities.NONE then
                return false
            end

            return true
        end

        return false
    end

    return false
end

function u5.activeKit(a1, a2, a3) -- Line: 61; upvalues: u5 (val); types: a1: string?, a2: boolean, a3: number?
    if a2 and a1 == "test" then
        return u5.pickTrialKit(a3)
    end

    return nil
end

function u5.displayName(a1) -- Line: 69; upvalues: u14 (val); types: a1: string
    return u14[a1] or string.upper(a1)
end

function u5.announceText(a1) -- Line: 74; upvalues: u5 (val), u25 (val); types: a1: string
    local v1 = u5.displayName(a1)
    local v2 = u25[a1]

    if v2 then
        return (("&6&lFREE KIT TRIAL: &e&l%*! &7%*"):format(v1, v2))
    end

    return (("&6&lFREE KIT TRIAL: &e&l%*!"):format(v1))
end

return table.freeze(u5)