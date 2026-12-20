-- Script path: game:GetService("ReplicatedStorage").Shared.KitLooks
-- Decompile time: 13.78 ms

require(script.Parent.Avatar)

local Items = require(script.Parent.Items)
local v1 = {}
local fromRGB = Color3.fromRGB

local function leather(a1) -- Line: 19; types: a1: userdata
    local v1 = {set = "leather", color = a1}
    return {helmet = v1, chest = v1, legs = v1, boots = v1}
end

local function full(a1) -- Line: 23; types: a1: string
    local v1 = {set = a1}
    return {helmet = v1, chest = v1, legs = v1, boots = v1}
end

local u17 = {}
local v2 = {set = "leather", color = Items.ARMOR[1].color}
u17.kit_none = {helmet = v2, chest = v2, legs = v2, boots = v2}
local v3 = {set = "leather", color = fromRGB(70, 140, 60)}
u17.kit_archer = {helmet = v3, chest = v3, legs = v3, boots = v3}
v3 = {set = "leather", color = fromRGB(230, 190, 40)}
u17.kit_builder = {helmet = v3, chest = v3, legs = v3, boots = v3}
v2 = {set = "iron"}
u17.kit_miner = {helmet = v2, chest = v2, legs = v2, boots = v2}
v3 = {set = "leather", color = fromRGB(235, 235, 235)}
u17.kit_medic = {helmet = v3, chest = v3, legs = v3, boots = v3}
v3 = {set = "leather", color = fromRGB(232, 96, 24)}
u17.kit_pyro = {helmet = v3, chest = v3, legs = v3, boots = v3}
v3 = {set = "leather", color = fromRGB(34, 30, 44)}
u17.kit_reaper = {helmet = v3, chest = v3, legs = v3, boots = v3}
u17.kit_barbarian = {
    helmet = {set = "iron"},
    chest = {set = "leather", color = fromRGB(150, 52, 32)},
    legs = {set = "leather", color = fromRGB(150, 52, 32)},
    boots = {set = "iron"},
}
u17.kit_scout = {
    helmet = {set = "leather", color = fromRGB(64, 196, 172)},
    chest = {set = "leather", color = fromRGB(64, 196, 172)},
    legs = {set = "leather", color = fromRGB(46, 60, 78)},
    boots = {set = "leather", color = fromRGB(240, 240, 240)},
}
u17.kit_trapper = {
    helmet = {set = "chain"},
    chest = {set = "leather", color = fromRGB(96, 78, 48)},
    legs = {set = "leather", color = fromRGB(62, 84, 52)},
    boots = {set = "chain"},
}
u17.kit_frostblade = {
    helmet = {set = "diamond"},
    chest = {set = "leather", color = fromRGB(150, 214, 248)},
    legs = {set = "leather", color = fromRGB(232, 244, 255)},
    boots = {set = "diamond"},
}
u17.kit_volt = {
    helmet = {set = "leather", color = fromRGB(255, 222, 40)},
    chest = {set = "leather", color = fromRGB(34, 40, 64)},
    legs = {set = "leather", color = fromRGB(34, 40, 64)},
    boots = {set = "leather", color = fromRGB(255, 222, 40)},
}
u17.kit_phantom = {
    helmet = {set = "leather", color = fromRGB(84, 40, 150)},
    chest = {set = "leather", color = fromRGB(22, 18, 34)},
    legs = {set = "leather", color = fromRGB(22, 18, 34)},
    boots = {set = "leather", color = fromRGB(84, 40, 150)},
}
v2 = {set = "diamond"}
u17.kit_vanguard = {helmet = v2, chest = v2, legs = v2, boots = v2}
u17.kit_dragonlord = {
    helmet = {set = "diamond"},
    chest = {set = "leather", color = fromRGB(176, 24, 40)},
    legs = {set = "leather", color = fromRGB(60, 14, 22)},
    boots = {set = "diamond"},
}
v3 = {set = "leather", color = fromRGB(210, 60, 30)}
u17.skin_archer_fire = {helmet = v3, chest = v3, legs = v3, boots = v3}
v3 = {set = "leather", color = fromRGB(110, 200, 80)}
u17.skin_archer_elf = {helmet = v3, chest = v3, legs = v3, boots = v3}
local u208 = {
    kit_none = "Plain leather armour",
    kit_archer = "Green leather armour",
    kit_builder = "Yellow leather armour",
    kit_miner = "Full iron armour",
    kit_medic = "White leather armour",
    kit_pyro = "Flame orange leather armour",
    kit_reaper = "Shadow black leather armour",
    kit_barbarian = "Crimson leather, iron helm and boots",
    kit_scout = "Teal runner's leather, white boots",
    kit_trapper = "Hunter's leather, chain helm and boots",
    kit_frostblade = "Ice blue leather, diamond helm and boots",
    kit_volt = "Storm navy leather, yellow helm and boots",
    kit_phantom = "Midnight leather, violet hood and boots",
    kit_vanguard = "Full diamond armour",
    kit_dragonlord = "Dragon red leather, diamond helm and boots",
    skin_archer_fire = "Red leather armour",
    skin_archer_elf = "Bright green leather armour",
}
local u209 = {kit_none = {item = "sword_wood"}, kit_archer = {item = "bow"}}
u209.kit_builder = {item = "wool", color = fromRGB(230, 190, 40)}
u209.kit_miner = {item = "pickaxe_diamond"}
u209.kit_medic = {item = "golden_apple"}
u209.kit_pyro = {item = "fireball"}
u209.kit_reaper = {item = "sword_netherite"}
u209.kit_barbarian = {item = "axe_diamond"}
u209.kit_scout = {item = "potion_speed"}
u209.kit_trapper = {item = "obsidian"}
u209.kit_frostblade = {item = "sword_diamond"}
u209.kit_volt = {item = "tnt"}
u209.kit_phantom = {item = "ender_pearl"}
u209.kit_vanguard = {item = "sword_iron"}
u209.kit_dragonlord = {item = "axe_netherite"}

function v1.outfit(a1) -- Line: 121; upvalues: u17 (val); types: a1: string?
    return (if not a1 then nil else u17[a1]) or u17.kit_none
end

function v1.has(a1) -- Line: 125; upvalues: u17 (val); types: a1: string
    return u17[a1] ~= nil
end

function v1.held(a1) -- Line: 129; upvalues: u209 (val); types: a1: string
    return u209[a1] or u209.kit_none
end

function v1.armourName(a1) -- Line: 133; upvalues: u208 (val); types: a1: string?
    return (if not a1 then nil else u208[a1]) or "Plain leather armour"
end

function v1.color(a1) -- Line: 137; upvalues: u17 (val), fromRGB (val); types: a1: string
    local v1 = u17[a1]
    local chest = if not v1 then nil else v1.chest

    if chest and chest.color then
        return chest.color
    end

    return (fromRGB(170, 175, 180))
end

return v1