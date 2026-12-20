-- Script path: game:GetService("ReplicatedStorage").Shared.Catalog
-- Decompile time: 96.98 ms

local id_2, v1
local Config = require(script.Parent.Config)
local RankedRelease = require(script.Parent.RankedRelease)
local SeasonTop = require(script.Parent.SeasonTop)
local u679 = {}
u679.RARITY = table.freeze({
    common = {name = "Common", color = Color3.fromRGB(150, 156, 170)},
    uncommon = {name = "Uncommon", color = Color3.fromRGB(56, 212, 72)},
    rare = {name = "Rare", color = Color3.fromRGB(40, 132, 236)},
    epic = {name = "Epic", color = Color3.fromRGB(146, 82, 222)},
    legendary = {name = "Legendary", color = Color3.fromRGB(255, 170, 20)},
    mythic = {name = "Mythic", color = Color3.fromRGB(240, 48, 86)},
})
u679.Rarity = u679.RARITY
u679.RANK = table.freeze({
    common = 1,
    uncommon = 2,
    rare = 3,
    epic = 4,
    legendary = 5,
    mythic = 6,
})
u679.SLOTS = table.freeze({
    {
        id = "playerSkin",
        name = "Skins",
        title = "Player Skins",
        icon = "icon_armor_diamond",
        art = "cat_skins",
    },
    {
        id = "weapon",
        name = "Weapons",
        title = "Weapon Skins",
        icon = "icon_sword_diamond",
        art = "cat_weapons",
    },
    {
        id = "killEffect",
        name = "Kills",
        title = "Kill Effects",
        icon = "ui_kill",
        art = "cat_kills",
    },
    {
        id = "bedBreak",
        name = "Beds",
        title = "Bed Break Effects",
        icon = "ui_bed_break",
        art = "cat_beds",
    },
    {
        id = "bed",
        name = "Bed Skins",
        title = "Bed Skins",
        icon = "icon3d_bed_red",
        art = "cat_bedskins",
    },
    {
        id = "shot",
        name = "Shots",
        title = "Projectile Trails",
        icon = "ui_gadget",
        art = "cat_shots",
    },
    {
        id = "winEffect",
        name = "Dances",
        title = "Victory Dances",
        icon = "ui_win",
        art = "cat_dances",
    },
    {
        id = "killMessage",
        name = "Messages",
        title = "Kill Messages",
        icon = "ui_kill",
        art = "cat_messages",
    },
    {
        id = "spray",
        name = "Sprays",
        title = "Sprays",
        icon = "ui_cosmetics",
        art = "cat_sprays",
    },
    {
        id = "title",
        name = "Titles",
        title = "Titles",
        icon = "ui_badges",
        art = "cat_titles",
    },
    {
        id = "trail",
        name = "Trails",
        title = "Trails",
        icon = "ui_gadget",
        art = "cat_trails",
    },
    {
        id = "cape",
        name = "Capes",
        title = "Capes",
        icon = "ui_cosmetics",
        art = "cat_capes",
    },
})
u679.LEGACY_SLOTS = table.freeze({
    {id = "hat", name = "Hats", icon = "icon_armor_iron"},
    {id = "balloon", name = "Balloons", icon = "ui_party"},
    {id = "emote", name = "Emotes", icon = "ui_emote"},
    {id = "gadget", name = "Lobby Gadgets", icon = "ui_gadget"},
})

function u679.slot(a1) -- Line: 110; upvalues: u679 (val); types: a1: string
    local v1 = {u679.SLOTS, u679.LEGACY_SLOTS}
    local v2 = nil
    local v3 = nil

    for i, j in v1, v2, v3 do
        for k, n in j do
            if n.id == v4 then
                return n
            end
        end
    end

    return nil
end

local function item(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 122
    -- types: a1: string, a2: string, a3: string, a4: string, a5: string, a6: string, a7: number
    return {
        id = a1,
        slot = a2,
        name = a3,
        description = a4,
        icon = a5,
        rarity = a6,
        coins = a7,
    }
end

local function earned(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 136
    -- types: a1: string, a2: string, a3: string, a4: string, a5: string, a6: string, a7: string
    return {
        id = a1,
        slot = a2,
        name = a3,
        description = a4,
        icon = a5,
        rarity = a6,
        source = a7,
    }
end

local function rankedItem(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 157
    -- types: a1: string, a2: string, a3: string, a4: string, a5: string, a6: string, a7: number, a8: string?
    -- types: a9: string?
    return {
        source = "ranked",
        id = a1,
        slot = a2,
        name = a3,
        description = a4,
        icon = a5,
        rarity = a6,
        rankedPoints = a7,
        minTier = a8,
        avatarSkin = a9,
    }
end

local function playerSkin(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 183
    -- types: a1: string, a2: string, a3: string, a4: string, a5: string, a6: number?, a7: number?
    return {
        slot = "playerSkin",
        icon = "icon_armor_diamond",
        id = a1,
        name = a3,
        description = a4,
        rarity = a5,
        coins = a6,
        robux = a7,
        avatarSkin = a2,
    }
end

local u689 = {
    {
        id = "kit_none",
        slot = "kit",
        name = "No Kit",
        description = "The usual armour.",
        icon = "icon_armor_iron",
        rarity = "common",
        free = true,
    },
    {
        id = "kit_archer",
        slot = "kit",
        name = "Archer",
        description = "Crossbows, cheap arrows, harder shots.",
        ability = "Kit crossbows, half-price arrows, +15% arrow damage.",
        icon = "ui_kit_archer",
        rarity = "rare",
        robux = 199,
        product = 3729738704,
    },
    {
        id = "kit_builder",
        slot = "kit",
        name = "Builder",
        description = "Cheaper wool, much faster bridging.",
        ability = "Wool 2 iron cheaper; 30% faster building; cheap towers.",
        icon = "block_wool_yellow",
        rarity = "rare",
        coins = 7500,
        robux = 199,
        product = 3729738710,
    },
    {
        id = "kit_miner",
        slot = "kit",
        name = "Miner",
        description = "Faster mining, bonus iron and gold.",
        ability = "30% faster mining; bonus generator iron and gold.",
        icon = "icon_pickaxe_diamond",
        rarity = "epic",
        robux = 299,
        product = 3729738723,
    },
    {
        id = "kit_medic",
        slot = "kit",
        name = "Medic",
        description = "Heals nearby teammates, cheap apples.",
        ability = "Heals nearby teammates every few seconds; cheaper golden apples.",
        icon = "icon_golden_apple",
        rarity = "epic",
        robux = 299,
        product = 3729738734,
    },
    {
        id = "kit_scout",
        slot = "kit",
        name = "Scout",
        description = "Speed off every spawn and kill.",
        ability = "Speed for 5s on every spawn and kill; cheaper ender pearls.",
        icon = "icon_potion_speed",
        rarity = "uncommon",
        source = "group",
    },
    {
        id = "kit_trapper",
        slot = "kit",
        name = "Trapper",
        description = "Cheap bed defence. Punishes bed rushers.",
        ability = "Blast Stone, Blast Glass and Obsidian 25% off; +15% melee damage near your bed.",
        icon = "block_obsidian",
        rarity = "uncommon",
        coins = 6000,
        robux = 79,
        product = 3742731423,
    },
    {
        id = "kit_frostblade",
        slot = "kit",
        name = "Frostbite",
        description = "Every 3rd hit chills and bites.",
        ability = "Every 3rd melee hit slows the enemy and deals +4 frost damage.",
        icon = "icon_sword_diamond",
        rarity = "rare",
        robux = 149,
        product = 3742731552,
    },
    {
        id = "kit_volt",
        slot = "kit",
        name = "Volt",
        description = "Cheap TNT. Every 4th hit zaps.",
        ability = "TNT 25% off; every 4th melee hit zaps for +6 damage and a burst of Speed.",
        icon = "icon_tnt",
        rarity = "epic",
        robux = 249,
        product = 3742731555,
    },
    {
        id = "kit_phantom",
        slot = "kit",
        name = "Phantom",
        description = "Tier 30. Season Pass only.",
        ability = "Kills and bed breaks give Speed and Jump Boost; 15% faster block breaking.",
        icon = "icon_potion_invisibility",
        rarity = "legendary",
        source = "pass",
    },
    {
        id = "kit_vanguard",
        slot = "kit",
        name = "Vanguard",
        description = "Starter Pack only. 120 HP every life.",
        ability = "+20 max health every life; +25% match coins and pass XP.",
        icon = "icon_armor_diamond",
        rarity = "mythic",
        source = "starter",
    },
    {
        id = "kit_dragonlord",
        slot = "kit",
        name = "Dragonlord",
        description = "Every kill erupts in dragon flame.",
        ability = "Kills heal 15 HP, pay gold and burn nearby enemies; a fireball at the start; +15% match coins.",
        icon = "icon_fireball",
        rarity = "mythic",
        robux = 399,
        product = 3742731577,
    },
    {
        id = "kit_pyro",
        slot = "kit",
        name = "Pyro",
        description = "Cheap, brutal fireballs. Burning hits.",
        ability = "Cheaper, stronger fireballs; melee hits burn; immune to fire.",
        icon = "icon_fireball",
        rarity = "epic",
        robux = 299,
        product = 3742731559,
    },
    {
        id = "kit_reaper",
        slot = "kit",
        name = "Reaper",
        description = "Every kill heals you and pays out.",
        ability = "Soul Harvest: each kill heals 25 HP, speeds you up and drops loot.",
        icon = "icon_sword_netherite",
        rarity = "legendary",
        robux = 399,
        product = 3742731565,
    },
    {
        id = "kit_barbarian",
        slot = "kit",
        name = "Barbarian",
        description = "Rage upgrades your sword as you fight.",
        ability = "Rage: melee damage upgrades your sword, up to the Rageblade.",
        icon = "icon_axe_diamond",
        rarity = "legendary",
        robux = 399,
        product = 3742731570,
    },
    {
        id = "skin_archer_fire",
        slot = "skin",
        kit = "kit_archer",
        name = "Fire Archer",
        description = "Red armour, flaming arrows.",
        icon = "ui_kit_archer",
        rarity = "epic",
        robux = 149,
        product = 3729738747,
    },
    {
        id = "skin_archer_elf",
        slot = "skin",
        kit = "kit_archer",
        name = "Elf Archer",
        description = "Green armour, pointed ears.",
        icon = "ui_kit_archer",
        rarity = "rare",
        coins = 2000,
        robux = 99,
        product = 3729738755,
    },
    {
        id = "skin_builder_gold",
        slot = "skin",
        kit = "kit_builder",
        name = "Gilded Builder",
        description = "Mastery Tier 3 golden architect look.",
        icon = "block_wool_yellow",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "skin_miner_gold",
        slot = "skin",
        kit = "kit_miner",
        name = "Gold Rush Miner",
        description = "Mastery Tier 3 golden prospector look.",
        icon = "icon_pickaxe_diamond",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "skin_medic_gold",
        slot = "skin",
        kit = "kit_medic",
        name = "Radiant Medic",
        description = "Mastery Tier 3 golden healer look.",
        icon = "icon_golden_apple",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "skin_pyro_gold",
        slot = "skin",
        kit = "kit_pyro",
        name = "Solar Pyro",
        description = "Mastery Tier 3 white-hot flame look.",
        icon = "icon_fireball",
        rarity = "legendary",
        source = "mastery",
    },
    {
        id = "weapon_default",
        slot = "weapon",
        name = "Classic",
        description = "Swords as they come.",
        icon = "icon_sword_diamond",
        rarity = "common",
        free = true,
    },
    {
        id = "weapon_flame",
        slot = "weapon",
        name = "Flame Blade",
        description = "Ember trail on your sword.",
        icon = "icon_sword_diamond",
        rarity = "epic",
        robux = 149,
        product = 3729738761,
    },
    {
        id = "weapon_frost",
        slot = "weapon",
        name = "Frost Edge",
        description = "Icy sparkles on every swing.",
        icon = "icon_sword_iron",
        rarity = "rare",
        coins = 1200,
    },
    {
        id = "weapon_copper",
        slot = "weapon",
        name = "Copper Blade",
        description = "Freshly forged copper.",
        icon = "icon_sword_iron",
        rarity = "rare",
        source = "pass",
    },
    {
        id = "weapon_emerald",
        slot = "weapon",
        name = "Emerald Edge",
        description = "Cut from one huge emerald.",
        icon = "icon_sword_diamond",
        rarity = "epic",
        source = "pass",
    },
    {
        id = "weapon_cherry",
        slot = "weapon",
        name = "Cherry Blossom",
        description = "Petals on a pink blade.",
        icon = "icon_sword_diamond",
        rarity = "epic",
        source = "pass",
    },
    {
        id = "weapon_void",
        slot = "weapon",
        name = "Void Blade",
        description = "Forged at the edge of the void.",
        icon = "icon_sword_netherite",
        rarity = "epic",
        source = "pass",
    },
    {
        id = "weapon_lucky",
        slot = "weapon",
        name = "Lucky Blade",
        description = "Gold and orange, very lucky.",
        icon = "icon_sword_diamond",
        rarity = "epic",
        source = "pass",
    },
    {
        id = "weapon_gold",
        slot = "weapon",
        name = "Golden Blade",
        description = "Polished gold, set with gems.",
        icon = "icon_sword_diamond",
        rarity = "legendary",
        source = "pass",
    },
    {
        id = "weapon_bone",
        slot = "weapon",
        name = "Bone Cleaver",
        description = "Carved from ancient fossils.",
        icon = "icon_sword_iron",
        rarity = "rare",
        coins = 900,
    },
    {
        id = "weapon_cactus",
        slot = "weapon",
        name = "Cactus Saber",
        description = "Prickly desert blade.",
        icon = "icon_sword_iron",
        rarity = "rare",
        coins = 1500,
    },
    {
        id = "weapon_candy",
        slot = "weapon",
        name = "Candy Cane",
        description = "Sweet mint-striped edge.",
        icon = "icon_sword_iron",
        rarity = "epic",
        coins = 2500,
    },
    {
        id = "weapon_crimson",
        slot = "weapon",
        name = "Crimson Edge",
        description = "Forged in ruby flame.",
        icon = "icon_sword_diamond",
        rarity = "rare",
        coins = 1800,
    },
    {
        id = "weapon_cobalt",
        slot = "weapon",
        name = "Cobalt Striker",
        description = "Deep electric-blue steel.",
        icon = "icon_sword_diamond",
        rarity = "epic",
        coins = 3200,
    },
    {
        id = "weapon_amethyst",
        slot = "weapon",
        name = "Amethyst Shard",
        description = "Crystalline purple gleam.",
        icon = "icon_sword_diamond",
        rarity = "epic",
        coins = 4500,
    },
    {
        id = "weapon_magma",
        slot = "weapon",
        name = "Magma Cleaver",
        description = "Molten cracks along the edge.",
        icon = "icon_sword_netherite",
        rarity = "legendary",
        coins = 8500,
    },
    {
        id = "weapon_obsidian",
        slot = "weapon",
        name = "Obsidian Fang",
        description = "Unbreakable volcanic glass.",
        icon = "icon_sword_netherite",
        rarity = "legendary",
        coins = 12000,
    },
    {
        id = "weapon_master_gold",
        slot = "weapon",
        name = "Mastery Gold",
        description = "Sword Mastery Tier 3 (Gold).",
        icon = "icon_sword_diamond",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "weapon_master_diamond",
        slot = "weapon",
        name = "Mastery Diamond",
        description = "Sword Mastery Tier 4 (Diamond).",
        icon = "icon_sword_diamond",
        rarity = "legendary",
        source = "mastery",
    },
    {
        id = "weapon_master_darkmatter",
        slot = "weapon",
        name = "Dark Matter",
        description = "Meta-Mastery: Master 3 tracks.",
        icon = "icon_sword_netherite",
        rarity = "legendary",
        source = "mastery",
    },
    {
        id = "kill_default",
        slot = "killEffect",
        name = "None",
        description = "No effect.",
        icon = "ui_kill",
        rarity = "common",
        free = true,
    },
    {
        id = "kill_firework",
        slot = "killEffect",
        name = "Firework",
        description = "A burst of fireworks.",
        icon = "ui_gadget",
        rarity = "rare",
        coins = 800,
    },
    {
        id = "kill_confetti",
        slot = "killEffect",
        name = "Confetti Pop",
        description = "Festive colour burst on kill.",
        icon = "ui_gadget",
        rarity = "common",
        coins = 600,
    },
    {
        id = "kill_frost",
        slot = "killEffect",
        name = "Frost Shatter",
        description = "Icy shards erupt on impact.",
        icon = "ui_kill",
        rarity = "rare",
        coins = 1400,
    },
    {
        id = "kill_coins",
        slot = "killEffect",
        name = "Coin Fountain",
        description = "Gold coins spray everywhere.",
        icon = "ui_coin",
        rarity = "rare",
        coins = 2000,
    },
    {
        id = "kill_shockwave",
        slot = "killEffect",
        name = "Shockwave",
        description = "Neon kinetic ring blasts outward.",
        icon = "ui_kill",
        rarity = "epic",
        coins = 3800,
    },
    {
        id = "kill_magma",
        slot = "killEffect",
        name = "Magma Eruption",
        description = "Molten embers shoot skyward.",
        icon = "icon_fireball",
        rarity = "epic",
        coins = 5500,
    },
    {
        id = "kill_sakura",
        slot = "killEffect",
        name = "Sakura Flurry",
        description = "Swirling pink blossoms on kill.",
        icon = "ui_kill",
        rarity = "legendary",
        coins = 9000,
    },
    {
        id = "kill_plasma",
        slot = "killEffect",
        name = "Plasma Surge",
        description = "Season Pass exclusive plasma burst.",
        icon = "ui_kill",
        rarity = "epic",
        source = "pass",
    },
    {
        id = "kill_supernova",
        slot = "killEffect",
        name = "Supernova",
        description = "Season Pass exclusive star collapse.",
        icon = "ui_win",
        rarity = "legendary",
        source = "pass",
    },
    {
        id = "kill_lightning",
        slot = "killEffect",
        name = "Lightning",
        description = "A bolt strikes the spot.",
        icon = "ui_kill",
        rarity = "legendary",
        robux = 249,
        product = 3729738768,
    },
    {
        id = "bedbreak_default",
        slot = "bedBreak",
        name = "None",
        description = "No effect.",
        icon = "ui_bed_break",
        rarity = "common",
        free = true,
    },
    {
        id = "bedbreak_tnt",
        slot = "bedBreak",
        name = "Kaboom",
        description = "A TNT blast on the bed.",
        icon = "icon_tnt",
        rarity = "rare",
        coins = 900,
    },
    {
        id = "bedbreak_confetti",
        slot = "bedBreak",
        name = "Party Pop",
        description = "Rainbow confetti erupts from the bed.",
        icon = "ui_gadget",
        rarity = "common",
        coins = 700,
    },
    {
        id = "bedbreak_frost",
        slot = "bedBreak",
        name = "Deep Freeze",
        description = "Shatters the bed into frost crystals.",
        icon = "ui_bed_break",
        rarity = "rare",
        coins = 1600,
    },
    {
        id = "bedbreak_magma",
        slot = "bedBreak",
        name = "Lava Burst",
        description = "Volcanic blast melts the bed away.",
        icon = "icon_fireball",
        rarity = "epic",
        coins = 3500,
    },
    {
        id = "bedbreak_void",
        slot = "bedBreak",
        name = "Void Rift",
        description = "Violet vortex swallows the bed.",
        icon = "ui_bed_break",
        rarity = "epic",
        coins = 5000,
    },
    {
        id = "bedbreak_shatter",
        slot = "bedBreak",
        name = "Prism Shatter",
        description = "Blinding rainbow shards fly out.",
        icon = "ui_bed_break",
        rarity = "legendary",
        coins = 9500,
    },
    {
        id = "bedbreak_feathers",
        slot = "bedBreak",
        name = "Pillow Fight",
        description = "A cloud of feathers.",
        icon = "ui_bed_break",
        rarity = "epic",
        source = "pass",
    },
    {
        id = "bedbreak_eclipse",
        slot = "bedBreak",
        name = "Solar Eclipse",
        description = "Season Pass dark-gold bed collapse.",
        icon = "ui_bed_break",
        rarity = "epic",
        source = "pass",
    },
    {
        id = "bedbreak_celestial",
        slot = "bedBreak",
        name = "Celestial Beam",
        description = "Season Pass golden sky beam.",
        icon = "ui_bed_break",
        rarity = "legendary",
        source = "pass",
    },
    {
        id = "bedbreak_lightning",
        slot = "bedBreak",
        name = "Lightning Strike",
        description = "A crackling lightning bolt shatters the bed.",
        icon = "ui_bed_break",
        rarity = "rare",
        coins = 1200,
    },
    {
        id = "bed_default",
        slot = "bed",
        name = "Classic Bed",
        description = "In your team's colour.",
        icon = "icon3d_bed_red",
        rarity = "common",
        free = true,
    },
    {
        id = "bed_frost",
        slot = "bed",
        name = "Frost Bed",
        description = "Frosted trim and icy pillows.",
        icon = "icon3d_bed_red",
        rarity = "rare",
        coins = 1500,
    },
    {
        id = "bed_sakura",
        slot = "bed",
        name = "Sakura Bed",
        description = "Blossom-draped timber frame.",
        icon = "icon3d_bed_red",
        rarity = "rare",
        coins = 2200,
    },
    {
        id = "bed_gold",
        slot = "bed",
        name = "Gilded Bed",
        description = "Solid gold headboard.",
        icon = "icon3d_bed_red",
        rarity = "epic",
        coins = 4000,
    },
    {
        id = "bed_neon",
        slot = "bed",
        name = "Cyber Neon Bed",
        description = "Glowing cyan circuit edges.",
        icon = "icon3d_bed_red",
        rarity = "epic",
        coins = 5500,
    },
    {
        id = "bed_obsidian",
        slot = "bed",
        name = "Obsidian Bed",
        description = "Volcanic stone & amethyst trim.",
        icon = "icon3d_bed_red",
        rarity = "legendary",
        coins = 9000,
    },
    {
        id = "bed_celestial",
        slot = "bed",
        name = "Celestial Bed",
        description = "Season Pass starry sanctuary.",
        icon = "icon3d_bed_red",
        rarity = "legendary",
        source = "pass",
    },
    {
        id = "bed_royal",
        slot = "bed",
        name = "Royal Bed",
        description = "Gold trim and a canopy.",
        icon = "icon3d_bed_red",
        rarity = "epic",
        robux = 99,
        product = 3729738773,
    },
    {
        id = "win_default",
        slot = "winEffect",
        name = "None",
        description = "No effect.",
        icon = "ui_win",
        rarity = "common",
        free = true,
    },
    {
        id = "win_fireworks",
        slot = "winEffect",
        name = "Fireworks Show",
        description = "Fireworks over your island.",
        icon = "ui_gadget",
        rarity = "rare",
        coins = 1000,
    },
    {
        id = "win_confetti",
        slot = "winEffect",
        name = "Victory Confetti",
        description = "Cascading party ribbons rain down.",
        icon = "ui_gadget",
        rarity = "common",
        coins = 800,
    },
    {
        id = "win_frost",
        slot = "winEffect",
        name = "Blizzard Finale",
        description = "Snowstorm sparkles swirl overhead.",
        icon = "ui_win",
        rarity = "rare",
        coins = 2000,
    },
    {
        id = "win_lightning",
        slot = "winEffect",
        name = "Sky Thunder",
        description = "Electric bolts celebrate your win.",
        icon = "ui_win",
        rarity = "epic",
        coins = 4200,
    },
    {
        id = "win_crown",
        slot = "winEffect",
        name = "Golden Crown",
        description = "Radiant gold sparks ring the island.",
        icon = "ui_win",
        rarity = "epic",
        coins = 6000,
    },
    {
        id = "win_dragon",
        slot = "winEffect",
        name = "Dragon's Roar",
        description = "Emerald & crimson embers light the sky.",
        icon = "ui_win",
        rarity = "legendary",
        coins = 11000,
    },
    {
        id = "win_star",
        slot = "winEffect",
        name = "Star Shower",
        description = "Stars rain on the winners.",
        icon = "ui_win",
        rarity = "legendary",
        source = "pass",
    },
    {
        id = "win_supernova",
        slot = "winEffect",
        name = "Supernova Finale",
        description = "Season Pass cosmic victory burst.",
        icon = "ui_win",
        rarity = "legendary",
        source = "pass",
    },
    {
        id = "win_eclipse",
        slot = "winEffect",
        name = "Eclipse Aura",
        description = "Collection Book 75% victory effect.",
        icon = "ui_win",
        rarity = "legendary",
        source = "collection",
    },
    {
        id = "emote_wave",
        slot = "emote",
        name = "Wave",
        description = "A friendly wave.",
        icon = "ui_emote",
        rarity = "common",
        free = true,
    },
    {
        id = "emote_dance",
        slot = "emote",
        name = "Block Dance",
        description = "Show off your moves.",
        icon = "ui_emote",
        rarity = "rare",
        coins = 600,
    },
    {
        id = "emote_gg",
        slot = "emote",
        name = "GG Salute",
        description = "Respectful post-duel salute.",
        icon = "ui_emote",
        rarity = "common",
        coins = 700,
    },
    {
        id = "emote_flex",
        slot = "emote",
        name = "Victory Flex",
        description = "Show off those muscles.",
        icon = "ui_emote",
        rarity = "rare",
        coins = 1400,
    },
    {
        id = "emote_laugh",
        slot = "emote",
        name = "Victory Laugh",
        description = "Celebrate a clutch play.",
        icon = "ui_emote",
        rarity = "epic",
        coins = 2500,
    },
    {
        id = "emote_salute",
        slot = "emote",
        name = "Knight's Bow",
        description = "A noble flourish.",
        icon = "ui_emote",
        rarity = "epic",
        coins = 3200,
    },
    {
        id = "emote_crown",
        slot = "emote",
        name = "Crown Flourish",
        description = "Season Pass exclusive royal emote.",
        icon = "ui_emote",
        rarity = "legendary",
        source = "pass",
    },
    {
        id = "gadget_none",
        slot = "gadget",
        name = "None",
        description = "No gadget.",
        icon = "ui_gadget",
        rarity = "common",
        free = true,
    },
    {
        id = "gadget_fireworks",
        slot = "gadget",
        name = "Firework Launcher",
        description = "Launch rockets in the lobby.",
        icon = "ui_gadget",
        rarity = "rare",
        coins = 700,
    },
    {
        id = "cape_none",
        slot = "cape",
        name = "No Cape",
        description = "Nothing on your back.",
        icon = "ui_cosmetics",
        rarity = "common",
        free = true,
    },
    {
        id = "cape_scarlet",
        slot = "cape",
        name = "Scarlet Cape",
        description = "Classic red with a dark trim.",
        icon = "ui_cosmetics",
        rarity = "common",
        source = "crate",
    },
    {
        id = "cape_ocean",
        slot = "cape",
        name = "Ocean Stripes",
        description = "Blue and white, like a sailor's.",
        icon = "ui_cosmetics",
        rarity = "common",
        source = "crate",
    },
    {
        id = "cape_checker",
        slot = "cape",
        name = "Checkered Cape",
        description = "Black and white checks.",
        icon = "ui_cosmetics",
        rarity = "common",
        source = "crate",
    },
    {
        id = "cape_honey",
        slot = "cape",
        name = "Honeycomb Cape",
        description = "Golden honeycomb, dripping.",
        icon = "ui_cosmetics",
        rarity = "rare",
        source = "crate",
    },
    {
        id = "cape_ender",
        slot = "cape",
        name = "Voidstar Cape",
        description = "A star in the violet void.",
        icon = "ui_cosmetics",
        rarity = "rare",
        source = "crate",
    },
    {
        id = "cape_frost",
        slot = "cape",
        name = "Frost Cape",
        description = "Icy blue frost.",
        icon = "ui_cosmetics",
        rarity = "epic",
        source = "crate",
    },
    {
        id = "cape_storm",
        slot = "cape",
        name = "Storm",
        description = "Dark storm clouds split by a golden bolt.",
        icon = "ui_cosmetics",
        rarity = "rare",
        source = "daily",
        art = "daily_storm_cape",
    },
    {
        id = "cape_forest",
        slot = "cape",
        name = "Forest Cape",
        description = "Leafy greens.",
        icon = "ui_cosmetics",
        rarity = "rare",
        source = "crate",
    },
    {
        id = "cape_creeper",
        slot = "cape",
        name = "Venom Cape",
        description = "Acid drips from the shoulders.",
        icon = "ui_cosmetics",
        rarity = "rare",
        source = "crate",
    },
    {
        id = "cape_flame",
        slot = "cape",
        name = "Flame Cape",
        description = "Fire rising from the hem.",
        icon = "ui_cosmetics",
        rarity = "epic",
        source = "crate",
    },
    {
        id = "cape_rainbow",
        slot = "cape",
        name = "Rainbow Cape",
        description = "Every colour, on a slant.",
        icon = "ui_cosmetics",
        rarity = "epic",
        source = "crate",
    },
    {
        id = "cape_galaxy",
        slot = "cape",
        name = "Galaxy Cape",
        description = "Deep space and stars.",
        icon = "ui_cosmetics",
        rarity = "legendary",
        source = "crate",
    },
    {
        id = "cape_royal",
        slot = "cape",
        name = "Royal Cape",
        description = "Purple and gold, ruby crown.",
        icon = "ui_cosmetics",
        rarity = "legendary",
        source = "crate",
    },
    {
        id = "cape_legend",
        slot = "cape",
        name = "Legend Cape",
        description = "Tier 29. Season Pass only.",
        icon = "ui_cosmetics",
        rarity = "legendary",
        source = "pass",
    },
    {
        id = "cape_inferno_limited",
        slot = "cape",
        name = "Inferno Cape",
        description = "Limited Blaze Pyro Bundle exclusive.",
        icon = "ui_cosmetics",
        rarity = "epic",
        source = "limited",
    },
    {
        id = "cape_eclipse_limited",
        slot = "cape",
        name = "Eclipse Cape",
        description = "Limited Shadow Reaper Bundle exclusive.",
        icon = "ui_cosmetics",
        rarity = "legendary",
        source = "limited",
    },
    {
        id = "hat_none",
        slot = "hat",
        name = "No Hat",
        description = "Nothing on your head.",
        icon = "icon_armor_iron",
        rarity = "common",
        free = true,
    },
    {
        id = "hat_top",
        slot = "hat",
        name = "Top Hat",
        description = "Tall, black, very proper.",
        icon = "icon_armor_iron",
        rarity = "common",
        coins = 600,
    },
    {
        id = "hat_beanie",
        slot = "hat",
        name = "Beanie",
        description = "A knitted bobble beanie.",
        icon = "icon_armor_iron",
        rarity = "common",
        coins = 150,
    },
    {
        id = "hat_cap",
        slot = "hat",
        name = "Baseball Cap",
        description = "A blue cap.",
        icon = "icon_armor_iron",
        rarity = "common",
        coins = 500,
    },
    {
        id = "hat_party",
        slot = "hat",
        name = "Party Hat",
        description = "A striped cone hat.",
        icon = "icon_armor_iron",
        rarity = "rare",
        coins = 900,
    },
    {
        id = "hat_cowboy",
        slot = "hat",
        name = "Cowboy Hat",
        description = "A wide brown brim. Yeehaw.",
        icon = "icon_armor_iron",
        rarity = "rare",
        coins = 1200,
    },
    {
        id = "hat_wizard",
        slot = "hat",
        name = "Wizard Hat",
        description = "Tall and starry.",
        icon = "icon_armor_iron",
        rarity = "epic",
        coins = 2000,
    },
    {
        id = "hat_halo",
        slot = "hat",
        name = "Halo",
        description = "A glowing golden ring.",
        icon = "icon_armor_iron",
        rarity = "epic",
        coins = 2200,
    },
    {
        id = "hat_lucky",
        slot = "hat",
        name = "Mystery Block Head",
        description = "A golden ? block head.",
        icon = "icon_armor_iron",
        rarity = "legendary",
        coins = 3500,
    },
    {
        id = "hat_propeller",
        slot = "hat",
        name = "Propeller Cap",
        description = "It spins. It doesn't fly.",
        icon = "icon_armor_iron",
        rarity = "rare",
        coins = 1000,
    },
    {
        id = "hat_pumpkin",
        slot = "hat",
        name = "Pumpkin Head",
        description = "A jack-o'-lantern head.",
        icon = "icon_armor_iron",
        rarity = "rare",
        coins = 1200,
    },
    {
        id = "hat_viking",
        slot = "hat",
        name = "Viking Helm",
        description = "Iron and horns.",
        icon = "icon_armor_iron",
        rarity = "epic",
        coins = 2000,
    },
    {
        id = "hat_crown",
        slot = "hat",
        name = "Golden Crown",
        description = "Gold, rubies and sapphires.",
        icon = "icon_armor_iron",
        rarity = "legendary",
        coins = 4000,
    },
    {
        id = "balloon_none",
        slot = "balloon",
        name = "No Balloon",
        description = "Hands free.",
        icon = "ui_party",
        rarity = "common",
        free = true,
    },
    {
        id = "balloon_red",
        slot = "balloon",
        name = "Red Balloon",
        description = "Red. Lobby only.",
        icon = "ui_party",
        rarity = "common",
        coins = 150,
    },
    {
        id = "balloon_sky",
        slot = "balloon",
        name = "Sky Balloon",
        description = "Sky blue. Lobby only.",
        icon = "ui_party",
        rarity = "common",
        coins = 400,
    },
    {
        id = "balloon_pig",
        slot = "balloon",
        name = "Pig Balloon",
        description = "A pig's head. Lobby only.",
        icon = "ui_party",
        rarity = "common",
        coins = 600,
    },
    {
        id = "balloon_heart",
        slot = "balloon",
        name = "Heart Balloon",
        description = "A pink heart. Lobby only.",
        icon = "ui_party",
        rarity = "common",
        coins = 700,
    },
    {
        id = "balloon_gold_heart",
        slot = "balloon",
        name = "Golden Heart Balloon",
        description = "For our supporters. Lobby only.",
        icon = "ui_party",
        rarity = "epic",
        source = "supporter",
    },
    {
        id = "balloon_slime",
        slot = "balloon",
        name = "Slime Balloon",
        description = "A slime cube. Lobby only.",
        icon = "ui_party",
        rarity = "rare",
        coins = 1000,
    },
    {
        id = "balloon_cake",
        slot = "balloon",
        name = "Cake Balloon",
        description = "A cherry cake. Lobby only.",
        icon = "ui_party",
        rarity = "rare",
        coins = 1100,
    },
    {
        id = "balloon_tnt",
        slot = "balloon",
        name = "TNT Balloon",
        description = "A TNT block. Lobby only.",
        icon = "ui_party",
        rarity = "rare",
        coins = 1200,
    },
    {
        id = "balloon_star",
        slot = "balloon",
        name = "Star Balloon",
        description = "A golden star. Lobby only.",
        icon = "ui_party",
        rarity = "rare",
        coins = 1200,
    },
    {
        id = "balloon_lucky",
        slot = "balloon",
        name = "Mystery Block Balloon",
        description = "A golden ? block. Lobby only.",
        icon = "ui_party",
        rarity = "epic",
        coins = 2000,
    },
    {
        id = "balloon_diamond",
        slot = "balloon",
        name = "Diamond Balloon",
        description = "A big diamond. Lobby only.",
        icon = "ui_party",
        rarity = "epic",
        coins = 2200,
    },
    {
        id = "balloon_creeper",
        slot = "balloon",
        name = "Knight Helm Balloon",
        description = "A plumed steel helm. Lobby only.",
        icon = "ui_party",
        rarity = "epic",
        coins = 2400,
    },
    {
        id = "balloon_ghast",
        slot = "balloon",
        name = "Ghostie Balloon",
        description = "A friendly little ghost. Lobby only.",
        icon = "ui_party",
        rarity = "legendary",
        coins = 3500,
    },
    {
        id = "balloon_house",
        slot = "balloon",
        name = "House Balloon",
        description = "A floating house. Lobby only.",
        icon = "ui_party",
        rarity = "legendary",
        coins = 4000,
        robux = 149,
        product = 3736260731,
    },
    {
        id = "trail_none",
        slot = "trail",
        name = "No Trail",
        description = "No particles.",
        icon = "ui_gadget",
        rarity = "common",
        free = true,
    },
    {
        id = "trail_bubbles",
        slot = "trail",
        name = "Bubbles",
        description = "Rising bubbles.",
        icon = "ui_gadget",
        rarity = "common",
        coins = 250,
    },
    {
        id = "trail_snow",
        slot = "trail",
        name = "Snowfall",
        description = "Falling snowflakes.",
        icon = "ui_gadget",
        rarity = "common",
        coins = 600,
    },
    {
        id = "trail_hearts",
        slot = "trail",
        name = "Hearts",
        description = "Love hearts.",
        icon = "ui_gadget",
        rarity = "common",
        coins = 700,
    },
    {
        id = "trail_cherry",
        slot = "trail",
        name = "Cherry Petals",
        description = "Pink petals.",
        icon = "ui_gadget",
        rarity = "rare",
        coins = 1000,
    },
    {
        id = "trail_angry",
        slot = "trail",
        name = "Storm Clouds",
        description = "Angry thunderclouds.",
        icon = "ui_gadget",
        rarity = "rare",
        coins = 1100,
    },
    {
        id = "trail_notes",
        slot = "trail",
        name = "Music Notes",
        description = "Colourful music notes.",
        icon = "ui_gadget",
        rarity = "rare",
        coins = 1200,
    },
    {
        id = "trail_happy",
        slot = "trail",
        name = "Happy Sparks",
        description = "Green sparkles.",
        icon = "ui_gadget",
        rarity = "common",
        coins = 800,
    },
    {
        id = "trail_flames",
        slot = "trail",
        name = "Flames",
        description = "Flames at your heels.",
        icon = "ui_gadget",
        rarity = "epic",
        coins = 2000,
    },
    {
        id = "trail_crit",
        slot = "trail",
        name = "Critical Hits",
        description = "Crit stars.",
        icon = "ui_gadget",
        rarity = "epic",
        coins = 2000,
    },
    {
        id = "trail_souls",
        slot = "trail",
        name = "Souls",
        description = "Rising souls.",
        icon = "ui_gadget",
        rarity = "rare",
        coins = 1400,
    },
    {
        id = "trail_enchant",
        slot = "trail",
        name = "Enchant Glyphs",
        description = "Enchanting runes.",
        icon = "ui_gadget",
        rarity = "epic",
        coins = 2400,
    },
    {
        id = "trail_rainbow",
        slot = "trail",
        name = "Rainbow",
        description = "Every colour in turn.",
        icon = "ui_gadget",
        rarity = "legendary",
        coins = 3500,
        robux = 149,
        product = 3736260836,
    },
    {
        id = "trail_gold",
        slot = "trail",
        name = "Gold Trail",
        description = "Gold sparkles. VIP only.",
        icon = "ui_gadget",
        rarity = "legendary",
        source = "vip",
    },
    {
        id = "trail_inferno_limited",
        slot = "trail",
        name = "Solar Embers",
        description = "Limited Blaze Pyro Bundle exclusive.",
        icon = "ui_gadget",
        rarity = "epic",
        source = "limited",
    },
    {
        id = "trail_eclipse_limited",
        slot = "trail",
        name = "Void Rift",
        description = "Limited Shadow Reaper Bundle exclusive.",
        icon = "ui_gadget",
        rarity = "legendary",
        source = "limited",
    },
    {
        id = "trail_starlight",
        slot = "trail",
        name = "Starlight",
        description = "Twinkling stars. Season Pass only.",
        icon = "ui_gadget",
        rarity = "epic",
        source = "pass",
    },
    {
        id = "shot_default",
        slot = "shot",
        name = "No Trail",
        description = "Shots as they come.",
        icon = "ui_gadget",
        rarity = "common",
        free = true,
    },
    {
        id = "shot_spark",
        slot = "shot",
        name = "Spark Trail",
        description = "A scatter of sparks off every shot.",
        icon = "ui_gadget",
        rarity = "common",
        coins = 400,
    },
    {
        id = "shot_ember",
        slot = "shot",
        name = "Ember Trail",
        description = "Glowing embers smoulder behind your arrows.",
        icon = "ui_gadget",
        rarity = "uncommon",
        coins = 800,
    },
    {
        id = "shot_bubble",
        slot = "shot",
        name = "Bubble Trail",
        description = "Bubbles swell and pop in your shot's wake.",
        icon = "ui_gadget",
        rarity = "uncommon",
        coins = 700,
    },
    {
        id = "shot_snow",
        slot = "shot",
        name = "Snowfall",
        description = "Soft snow drifts off everything you throw.",
        icon = "ui_gadget",
        rarity = "uncommon",
        coins = 700,
    },
    {
        id = "shot_emerald",
        slot = "shot",
        name = "Emerald Dust",
        description = "A dusting of emerald shards.",
        icon = "ui_gadget",
        rarity = "rare",
        coins = 1200,
    },
    {
        id = "shot_ender",
        slot = "shot",
        name = "Ender Trail",
        description = "Purple motes from somewhere else.",
        icon = "ui_gadget",
        rarity = "rare",
        coins = 1400,
    },
    {
        id = "shot_rainbow",
        slot = "shot",
        name = "Rainbow Trail",
        description = "Every colour, one block after another.",
        icon = "ui_gadget",
        rarity = "epic",
        coins = 2400,
    },
    {
        id = "shot_gold",
        slot = "shot",
        name = "Gold Rush",
        description = "Solid gold nuggets flung off every shot.",
        icon = "ui_gadget",
        rarity = "legendary",
        coins = 4000,
    },
    {
        id = "spray_default",
        slot = "spray",
        name = "No Spray",
        description = "Nothing in the can.",
        icon = "ui_cosmetics",
        rarity = "common",
        free = true,
    },
    {
        id = "spray_gg",
        slot = "spray",
        name = "GG",
        description = "Good game. Everyone starts with it.",
        icon = "ui_cosmetics",
        rarity = "common",
        free = true,
    },
    {
        id = "spray_heart",
        slot = "spray",
        name = "Heart",
        description = "Spread the love.",
        icon = "ui_cosmetics",
        rarity = "common",
        coins = 300,
    },
    {
        id = "spray_skull",
        slot = "spray",
        name = "Skull",
        description = "Mark the spot where they fell.",
        icon = "ui_cosmetics",
        rarity = "uncommon",
        coins = 600,
    },
    {
        id = "spray_flame",
        slot = "spray",
        name = "Flame",
        description = "This spot is on fire. So are you.",
        icon = "ui_cosmetics",
        rarity = "uncommon",
        coins = 700,
    },
    {
        id = "spray_sword",
        slot = "spray",
        name = "Sword",
        description = "En garde.",
        icon = "ui_cosmetics",
        rarity = "rare",
        coins = 1000,
    },
    {
        id = "spray_crown",
        slot = "spray",
        name = "Crown",
        description = "Royalty was here.",
        icon = "ui_cosmetics",
        rarity = "rare",
        coins = 1200,
    },
    {
        id = "spray_bolt",
        slot = "spray",
        name = "Bolt",
        description = "Struck by lightning. Twice.",
        icon = "ui_cosmetics",
        rarity = "rare",
        coins = 1300,
    },
    {
        id = "spray_cool",
        slot = "spray",
        name = "Cool Face",
        description = "Deal with it.",
        icon = "ui_cosmetics",
        rarity = "epic",
        coins = 2000,
    },
    {
        id = "title_none",
        slot = "title",
        name = "No Title",
        description = "Nothing over your head.",
        icon = "ui_badges",
        rarity = "common",
        free = true,
    },
    {
        id = "title_rookie",
        slot = "title",
        name = "Rookie",
        description = "Played your first game.",
        icon = "ui_badges",
        rarity = "common",
        source = "badge",
    },
    {
        id = "title_champion",
        slot = "title",
        name = "Champion",
        description = "Won 10 games.",
        icon = "ui_badges",
        rarity = "rare",
        source = "badge",
    },
    {
        id = "title_bedbreaker",
        slot = "title",
        name = "Bed Breaker",
        description = "Broke 25 beds.",
        icon = "ui_badges",
        rarity = "epic",
        source = "badge",
    },
    {
        id = "title_slayer",
        slot = "title",
        name = "Slayer",
        description = "100 final kills.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "badge",
    },
    {
        id = "title_duo",
        slot = "title",
        name = "Dynamic Duo",
        description = "Won 5 games with a friend.",
        icon = "ui_badges",
        rarity = "rare",
        source = "badge",
    },
    {
        id = "title_recruiter",
        slot = "title",
        name = "Recruiter",
        description = "Brought 3 new players into the game.",
        icon = "ui_badges",
        rarity = "epic",
        source = "badge",
    },
    {
        id = "title_grinder",
        slot = "title",
        name = "Grinder",
        description = "Season Pass tier 15.",
        icon = "ui_badges",
        rarity = "rare",
        source = "pass",
    },
    {
        id = "title_veteran",
        slot = "title",
        name = "Veteran",
        description = "Season Pass tier 30.",
        icon = "ui_badges",
        rarity = "epic",
        source = "pass",
    },
    {
        id = "title_elite",
        slot = "title",
        name = "Elite",
        description = "Premium Pass tier 12.",
        icon = "ui_badges",
        rarity = "epic",
        source = "pass",
    },
    {
        id = "title_legend",
        slot = "title",
        name = "Legend",
        description = "Premium Pass tier 28.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "pass",
    },
    {
        id = "title_season_hero",
        slot = "title",
        name = "Season Hero",
        description = "Free Season Pass tier 50.",
        icon = "ui_badges",
        rarity = "epic",
        source = "pass",
    },
    {
        id = "title_season_mythic",
        slot = "title",
        name = "Mythic Champion",
        description = "Premium Season Pass tier 50.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "pass",
    },
    {
        id = "title_prestige_gold",
        slot = "title",
        name = "Gold Prestige",
        description = "Reach Account Level 25.",
        icon = "ui_badges",
        rarity = "rare",
        source = "level",
    },
    {
        id = "title_prestige_diamond",
        slot = "title",
        name = "Diamond Prestige",
        description = "Reach Account Level 50.",
        icon = "ui_badges",
        rarity = "epic",
        source = "level",
    },
    {
        id = "title_prestige_emerald",
        slot = "title",
        name = "Emerald Prestige",
        description = "Reach Account Level 75.",
        icon = "ui_badges",
        rarity = "epic",
        source = "level",
    },
    {
        id = "title_prestige_sapphire",
        slot = "title",
        name = "Sapphire Prestige",
        description = "Reach Account Level 100.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "level",
    },
    {
        id = "title_prestige_ruby",
        slot = "title",
        name = "Ruby Prestige",
        description = "Reach Account Level 150.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "level",
    },
    {
        id = "title_prestige_obsidian",
        slot = "title",
        name = "Obsidian Prestige",
        description = "Reach Account Level 200.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "level",
    },
    {
        id = "title_master_archer",
        slot = "title",
        name = "Master Archer",
        description = "Reach Archer Mastery Tier 5.",
        icon = "ui_kit_archer",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "title_master_builder",
        slot = "title",
        name = "Grand Architect",
        description = "Reach Builder Mastery Tier 5.",
        icon = "block_wool_yellow",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "title_master_miner",
        slot = "title",
        name = "Diamond Baron",
        description = "Reach Miner Mastery Tier 5.",
        icon = "icon_pickaxe_diamond",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "title_master_medic",
        slot = "title",
        name = "Guardian Angel",
        description = "Reach Medic Mastery Tier 5.",
        icon = "icon_golden_apple",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "title_master_pyro",
        slot = "title",
        name = "Pyromancer",
        description = "Reach Pyro Mastery Tier 5.",
        icon = "icon_fireball",
        rarity = "legendary",
        source = "mastery",
    },
    {
        id = "title_master_reaper",
        slot = "title",
        name = "Soul Harvester",
        description = "Reach Reaper Mastery Tier 5.",
        icon = "icon_sword_netherite",
        rarity = "legendary",
        source = "mastery",
    },
    {
        id = "title_master_barbarian",
        slot = "title",
        name = "Warlord",
        description = "Reach Barbarian Mastery Tier 5.",
        icon = "icon_axe_diamond",
        rarity = "legendary",
        source = "mastery",
    },
    {
        id = "title_master_scout",
        slot = "title",
        name = "Trailblazer",
        description = "Reach Scout Mastery Tier 5.",
        icon = "icon_potion_speed",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "title_master_trapper",
        slot = "title",
        name = "Gatekeeper",
        description = "Reach Trapper Mastery Tier 5.",
        icon = "block_obsidian",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "title_master_frostblade",
        slot = "title",
        name = "Icebreaker",
        description = "Reach Frostbite Mastery Tier 5.",
        icon = "icon_sword_diamond",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "title_master_volt",
        slot = "title",
        name = "Thunderbolt",
        description = "Reach Volt Mastery Tier 5.",
        icon = "icon_tnt",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "title_master_phantom",
        slot = "title",
        name = "Nightwalker",
        description = "Reach Phantom Mastery Tier 5.",
        icon = "icon_potion_invisibility",
        rarity = "legendary",
        source = "mastery",
    },
    {
        id = "title_master_vanguard",
        slot = "title",
        name = "Iron Wall",
        description = "Reach Vanguard Mastery Tier 5.",
        icon = "icon_armor_diamond",
        rarity = "legendary",
        source = "mastery",
    },
    {
        id = "title_master_dragonlord",
        slot = "title",
        name = "Dragonheart",
        description = "Reach Dragonlord Mastery Tier 5.",
        icon = "icon_fireball",
        rarity = "legendary",
        source = "mastery",
    },
    {
        id = "title_master_sword",
        slot = "title",
        name = "Blademaster",
        description = "Reach Sword Mastery Tier 5.",
        icon = "icon_sword_diamond",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "title_master_bow",
        slot = "title",
        name = "Sharpshooter",
        description = "Reach Bow Mastery Tier 5.",
        icon = "icon_bow",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "title_master_fireball",
        slot = "title",
        name = "Inferno Lord",
        description = "Reach Fireball Mastery Tier 5.",
        icon = "icon_fireball",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "title_master_tnt",
        slot = "title",
        name = "Demolitionist",
        description = "Reach TNT Mastery Tier 5.",
        icon = "icon_tnt",
        rarity = "epic",
        source = "mastery",
    },
    {
        id = "title_grand_master",
        slot = "title",
        name = "Grand Master",
        description = "Master 6 Kits or Weapons.",
        icon = "ui_win",
        rarity = "legendary",
        source = "mastery",
    },
    {
        id = "title_collector",
        slot = "title",
        name = "Collector",
        description = "Unlock 50% of the Catalog.",
        icon = "ui_cosmetics",
        rarity = "epic",
        source = "collection",
    },
    {
        id = "title_completionist",
        slot = "title",
        name = "Completionist",
        description = "Unlock 100% of the Catalog.",
        icon = "ui_cosmetics",
        rarity = "legendary",
        source = "collection",
    },
    {
        id = "title_eos_gold",
        slot = "title",
        name = "Season Gold",
        description = "End a Ranked Season in Gold.",
        icon = "ui_badges",
        rarity = "rare",
        source = "ranked_eos",
    },
    {
        id = "title_eos_platinum",
        slot = "title",
        name = "Season Platinum",
        description = "End a Ranked Season in Platinum.",
        icon = "ui_badges",
        rarity = "epic",
        source = "ranked_eos",
    },
    {
        id = "title_eos_diamond",
        slot = "title",
        name = "Season Diamond",
        description = "End a Ranked Season in Diamond.",
        icon = "ui_badges",
        rarity = "epic",
        source = "ranked_eos",
    },
    {
        id = "title_eos_emerald",
        slot = "title",
        name = "Season Emerald",
        description = "End a Ranked Season in Emerald.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "ranked_eos",
    },
    {
        id = "title_eos_master",
        slot = "title",
        name = "Season Master",
        description = "End a Ranked Season in Master.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "ranked_eos",
    },
    {
        id = "title_eos_gm",
        slot = "title",
        name = "Season Grandmaster",
        description = "End a Ranked Season in Grandmaster.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "ranked_eos",
    },
    {
        id = "title_knockout_champ",
        slot = "title",
        name = "Knockout Champ",
        description = "Win an 8-player 1v1 Knockout tournament.",
        icon = "ui_badges_trophy",
        rarity = "legendary",
        source = "tournament",
    },
    {
        id = "killmsg_medieval",
        slot = "killMessage",
        name = "Medieval",
        description = "Knightly vanquish messages.",
        icon = "ui_kill",
        rarity = "common",
        coins = 900,
    },
    {
        id = "killmsg_meme",
        slot = "killMessage",
        name = "Brawler",
        description = "Playful bonk & nap-ruined lines.",
        icon = "ui_kill",
        rarity = "rare",
        coins = 1600,
    },
    {
        id = "killmsg_frost",
        slot = "killMessage",
        name = "Frostbite",
        description = "Icy shatter kill lines.",
        icon = "ui_kill",
        rarity = "rare",
        coins = 2400,
    },
    {
        id = "killmsg_cyber",
        slot = "killMessage",
        name = "Cyber",
        description = "Glitch & delete kill lines.",
        icon = "ui_kill",
        rarity = "epic",
        coins = 3800,
    },
    {
        id = "killmsg_dragon",
        slot = "killMessage",
        name = "Dragonborn",
        description = "Wyrmfire & fury kill lines.",
        icon = "ui_kill",
        rarity = "legendary",
        coins = 6500,
    },
    {
        id = "killmsg_mythic",
        slot = "killMessage",
        name = "Mythic",
        description = "Season Pass stat-tracking kill messages.",
        icon = "ui_win",
        rarity = "legendary",
        source = "pass",
    },
    {
        id = "pskin_default",
        slot = "playerSkin",
        name = "Classic",
        description = "The default voxel look.",
        icon = "icon_armor_iron",
        rarity = "common",
        free = true,
        avatarSkin = "player",
    },
    {
        id = "pskin_shopkeeper",
        slot = "playerSkin",
        name = "Merchant",
        description = "Golden trader attire.",
        icon = "icon_armor_diamond",
        rarity = "rare",
        coins = 3500,
        robux = 79,
        avatarSkin = "shopkeeper",
    },
    {
        id = "pskin_upgrader",
        slot = "playerSkin",
        name = "Arcanist",
        description = "Royal blue guild robes.",
        icon = "icon_armor_diamond",
        rarity = "rare",
        coins = 3500,
        robux = 79,
        avatarSkin = "upgrader",
    },
    {
        id = "pskin_guide",
        slot = "playerSkin",
        name = "Red Vanguard",
        description = "Crimson cloak & white sleeves.",
        icon = "icon_armor_diamond",
        rarity = "rare",
        coins = 4000,
        robux = 79,
        avatarSkin = "guide",
    },
    {
        id = "pskin_dummy",
        slot = "playerSkin",
        name = "Training Dummy",
        description = "Straw-stuffed wooden fighter.",
        icon = "icon_armor_diamond",
        rarity = "rare",
        coins = 4500,
        robux = 79,
        avatarSkin = "dummy",
    },
    {
        id = "pskin_chef",
        slot = "playerSkin",
        name = "Head Chef",
        description = "Toque, apron & a fine moustache.",
        icon = "icon_armor_diamond",
        rarity = "rare",
        coins = 4000,
        robux = 79,
        avatarSkin = "chef",
    },
    {
        id = "pskin_scarecrow",
        slot = "playerSkin",
        name = "Scarecrow",
        description = "Stitched sack face, straw hat.",
        icon = "icon_armor_diamond",
        rarity = "rare",
        coins = 4000,
        robux = 79,
        avatarSkin = "scarecrow",
    },
    {
        id = "pskin_lumberjack",
        slot = "playerSkin",
        name = "Lumberjack",
        description = "Buffalo check & a big beard.",
        icon = "icon_armor_diamond",
        rarity = "rare",
        coins = 4500,
        robux = 79,
        avatarSkin = "lumberjack",
    },
    {
        id = "pskin_sheriff",
        slot = "playerSkin",
        name = "Sheriff",
        description = "Star badge, vest & spurs.",
        icon = "icon_armor_diamond",
        rarity = "rare",
        coins = 4500,
        robux = 79,
        avatarSkin = "sheriff",
    },
    {
        id = "pskin_firefighter",
        slot = "playerSkin",
        name = "Firefighter",
        description = "Reflective coat & an air tank.",
        icon = "icon_armor_diamond",
        rarity = "rare",
        coins = 5000,
        robux = 79,
        avatarSkin = "firefighter",
    },
    {
        id = "pskin_mummy",
        slot = "playerSkin",
        name = "Mummy",
        description = "Wrapped tight, one eye glowing.",
        icon = "icon_armor_diamond",
        rarity = "rare",
        coins = 5000,
        robux = 79,
        avatarSkin = "mummy",
    },
    {
        id = "pskin_knight",
        slot = "playerSkin",
        name = "Steel Knight",
        description = "Great helm, plate & a tabard.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 6500,
        robux = 149,
        avatarSkin = "knight",
    },
    {
        id = "pskin_ninja",
        slot = "playerSkin",
        name = "Shadow Ninja",
        description = "Masked shinobi, sword on back.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 7500,
        robux = 149,
        avatarSkin = "ninja",
    },
    {
        id = "pskin_frost",
        slot = "playerSkin",
        name = "Frost Mage",
        description = "Icy hooded robe, glowing eyes.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 8000,
        robux = 149,
        avatarSkin = "frost",
    },
    {
        id = "pskin_inferno",
        slot = "playerSkin",
        name = "Inferno Striker",
        description = "Flame hair & burning fists.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 8500,
        robux = 149,
        avatarSkin = "inferno",
    },
    {
        id = "pskin_pirate",
        slot = "playerSkin",
        name = "Pirate Captain",
        description = "Tricorn, eyepatch & a hook.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 7000,
        robux = 149,
        avatarSkin = "pirate",
    },
    {
        id = "pskin_viking",
        slot = "playerSkin",
        name = "Viking Raider",
        description = "Nose-guard helm, braided beard.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 7000,
        robux = 149,
        avatarSkin = "viking",
    },
    {
        id = "pskin_diver",
        slot = "playerSkin",
        name = "Deep-Sea Diver",
        description = "Brass helmet & lead boots.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 7500,
        robux = 149,
        avatarSkin = "diver",
    },
    {
        id = "pskin_jester",
        slot = "playerSkin",
        name = "Jester",
        description = "Motley halves & jingling bells.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 7500,
        robux = 149,
        avatarSkin = "jester",
    },
    {
        id = "pskin_scientist",
        slot = "playerSkin",
        name = "Mad Scientist",
        description = "Goggles & a stained lab coat.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 8000,
        robux = 149,
        avatarSkin = "scientist",
    },
    {
        id = "pskin_shark",
        slot = "playerSkin",
        name = "Shark Hoodie",
        description = "Peeking out of the jaws.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 8000,
        robux = 149,
        avatarSkin = "shark",
    },
    {
        id = "pskin_robot",
        slot = "playerSkin",
        name = "Robot",
        description = "LED eyes & a chest display.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 8500,
        robux = 149,
        avatarSkin = "robot",
    },
    {
        id = "pskin_hacker",
        slot = "playerSkin",
        name = "Cyber Hacker",
        description = "Neon circuits in the dark.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 9000,
        robux = 149,
        avatarSkin = "hacker",
    },
    {
        id = "pskin_emerald",
        slot = "playerSkin",
        name = "Emerald Warden",
        description = "Hooded ranger with a quiver.",
        icon = "icon_armor_diamond",
        rarity = "legendary",
        coins = 12000,
        robux = 249,
        avatarSkin = "emerald",
    },
    {
        id = "pskin_reaper",
        slot = "playerSkin",
        name = "Crimson Reaper",
        description = "A skull in a crimson hood.",
        icon = "icon_armor_diamond",
        rarity = "legendary",
        coins = 14000,
        robux = 249,
        avatarSkin = "reaper",
    },
    {
        id = "pskin_void",
        slot = "playerSkin",
        name = "Void Walker",
        description = "A starry, cloaked phantom.",
        icon = "icon_armor_diamond",
        rarity = "legendary",
        robux = 249,
        avatarSkin = "void",
    },
    {
        id = "pskin_goldking",
        slot = "playerSkin",
        name = "Golden Monarch",
        description = "Crown, ermine & gold plate.",
        icon = "icon_armor_diamond",
        rarity = "legendary",
        robux = 299,
        avatarSkin = "goldking",
    },
    {
        id = "pskin_astronaut",
        slot = "playerSkin",
        name = "Astronaut",
        description = "Gold visor & life support.",
        icon = "icon_armor_diamond",
        rarity = "legendary",
        coins = 13000,
        robux = 249,
        avatarSkin = "astronaut",
    },
    {
        id = "pskin_samurai",
        slot = "playerSkin",
        name = "Samurai",
        description = "Crescent kabuto, red plates.",
        icon = "icon_armor_diamond",
        rarity = "legendary",
        coins = 13000,
        robux = 249,
        avatarSkin = "samurai",
    },
    {
        id = "pskin_wizard",
        slot = "playerSkin",
        name = "Archwizard",
        description = "Starry robes & a long beard.",
        icon = "icon_armor_diamond",
        rarity = "legendary",
        coins = 15000,
        robux = 249,
        avatarSkin = "wizard",
    },
    {
        id = "pskin_pharaoh",
        slot = "playerSkin",
        name = "Pharaoh",
        description = "Striped headdress, gold collar.",
        icon = "icon_armor_diamond",
        rarity = "legendary",
        coins = 16000,
        robux = 249,
        avatarSkin = "pharaoh",
    },
    {
        id = "pskin_sunny",
        slot = "playerSkin",
        name = "Sunny",
        description = "Golden hair & a sky-blue tee.",
        icon = "icon_armor_diamond",
        rarity = "rare",
        coins = 4000,
        robux = 79,
        avatarSkin = "sunny",
    },
    {
        id = "pskin_kitty",
        slot = "playerSkin",
        name = "Kitty Cardigan",
        description = "Cat ears & a cosy sweater.",
        icon = "icon_armor_diamond",
        rarity = "rare",
        coins = 4500,
        robux = 79,
        avatarSkin = "kitty",
    },
    {
        id = "pskin_blossom",
        slot = "playerSkin",
        name = "Cherry Blossom",
        description = "Pink hair & a blossom blouse.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        coins = 7500,
        robux = 149,
        avatarSkin = "blossom",
    },
    {
        id = "pskin_snowfairy",
        slot = "playerSkin",
        name = "Snow Fairy",
        description = "Snow-white hair, icy hoodie.",
        icon = "icon_armor_diamond",
        rarity = "legendary",
        coins = 13000,
        robux = 249,
        avatarSkin = "snowfairy",
    },
    {
        id = "pskin_ranked_champion",
        slot = "playerSkin",
        name = "Ranked Champion",
        description = "Sapphire & gold winged helm. Gold+.",
        icon = "icon_armor_diamond",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 650,
        minTier = "gold",
        avatarSkin = "ranked_champion",
    },
    {
        id = "pskin_grandmaster",
        slot = "playerSkin",
        name = "Grandmaster",
        description = "Masked crimson-violet sage. Master+.",
        icon = "icon_armor_diamond",
        rarity = "legendary",
        source = "ranked",
        rankedPoints = 1600,
        minTier = "master",
        avatarSkin = "grandmaster",
    },
    {
        id = "killmsg_default",
        slot = "killMessage",
        name = "Classic",
        description = "Standard Bedbrawl kill messages.",
        icon = "ui_kill",
        rarity = "common",
        free = true,
    },
    {
        id = "killmsg_pirate",
        slot = "killMessage",
        name = "Pirate",
        description = "Send rivals to Davy Jones in the kill feed.",
        icon = "ui_kill",
        rarity = "rare",
        coins = 1600,
    },
    {
        id = "killmsg_champion",
        slot = "killMessage",
        name = "Champion",
        description = "Competitive ranked-themed kill & bed messages.",
        icon = "ui_kill",
        rarity = "rare",
        source = "ranked",
        rankedPoints = 200,
    },
    {
        id = "killmsg_inferno",
        slot = "killMessage",
        name = "Inferno",
        description = "Scorching fire kill & bed destruction lines.",
        icon = "ui_kill",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 350,
    },
    {
        id = "killmsg_void",
        slot = "killMessage",
        name = "Void",
        description = "Banish enemies into oblivion in the feed.",
        icon = "ui_kill",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 400,
    },
    {
        id = "killmsg_royal",
        slot = "killMessage",
        name = "Royal",
        description = "Make opponents bend the knee. Silver+.",
        icon = "ui_kill",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 450,
        minTier = "silver",
    },
    {
        id = "killmsg_glorious",
        slot = "killMessage",
        name = "Glorious",
        description = "Tracks your live #Final Kill & #Bed Break count! Gold+.",
        icon = "ui_win",
        rarity = "legendary",
        source = "ranked",
        rankedPoints = 900,
        minTier = "gold",
    },
    {
        id = "kill_crimson",
        slot = "killEffect",
        name = "Crimson Shatter",
        description = "Explosive crimson & gold crystal burst on kills.",
        icon = "ui_kill",
        rarity = "rare",
        source = "ranked",
        rankedPoints = 250,
    },
    {
        id = "kill_void",
        slot = "killEffect",
        name = "Void Implosion",
        description = "Dark violet vortex pulls inward then bursts.",
        icon = "ui_kill",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 450,
    },
    {
        id = "kill_trophy",
        slot = "killEffect",
        name = "Trophy Burst",
        description = "Golden coins & stars erupt from defeated rivals. Gold+.",
        icon = "ui_win",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 600,
        minTier = "gold",
    },
    {
        id = "kill_soul",
        slot = "killEffect",
        name = "Soul Harvest",
        description = "Glowing spirits rise from final kills. Diamond+.",
        icon = "ui_kill",
        rarity = "legendary",
        source = "ranked",
        rankedPoints = 1000,
        minTier = "diamond",
    },
    {
        id = "bedbreak_thunder",
        slot = "bedBreak",
        name = "Thunderstrike",
        description = "A massive lightning bolt & shockwave slams the bed.",
        icon = "ui_bed_break",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 400,
    },
    {
        id = "bedbreak_diamond",
        slot = "bedBreak",
        name = "Diamond Shatter",
        description = "Sparkling cyan & gold shards explode from the bed. Platinum+.",
        icon = "ui_bed_break",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 650,
        minTier = "platinum",
    },
    {
        id = "bedbreak_ranked_pillar",
        slot = "bedBreak",
        name = "Ranked Pillar",
        description = "A sky-high light beam in your Rank Tier's color! Diamond+.",
        icon = "ui_bed_break",
        rarity = "legendary",
        source = "ranked",
        rankedPoints = 1100,
        minTier = "diamond",
    },
    {
        id = "win_fountain",
        slot = "winEffect",
        name = "Golden Fountain",
        description = "Continuous geyser of gold & emerald sparks on victory.",
        icon = "ui_win",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 500,
    },
    {
        id = "win_storm",
        slot = "winEffect",
        name = "Storm Caller",
        description = "Dramatic lightning bolts strike around your island. Platinum+.",
        icon = "ui_win",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 750,
        minTier = "platinum",
    },
    {
        id = "win_meteor",
        slot = "winEffect",
        name = "Meteor Rain",
        description = "Fiery meteors streak across the sky over the map! Master+.",
        icon = "ui_win",
        rarity = "legendary",
        source = "ranked",
        rankedPoints = 1500,
        minTier = "master",
    },
    {
        id = "cape_ranked_champion",
        slot = "cape",
        name = "Champion Cape",
        description = "Sapphire & gold chevron Ranked cape. Gold+.",
        icon = "ui_cosmetics",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 550,
        minTier = "gold",
    },
    {
        id = "cape_grandmaster",
        slot = "cape",
        name = "Grandmaster Cape",
        description = "Obsidian & crimson prestige cape. Master+.",
        icon = "ui_cosmetics",
        rarity = "legendary",
        source = "ranked",
        rankedPoints = 1400,
        minTier = "master",
    },
    {
        id = "hat_grandmaster_crown",
        slot = "hat",
        name = "Grandmaster Crown",
        description = "Obsidian & gold floating-gem crown. Master+.",
        icon = "icon_armor_iron",
        rarity = "legendary",
        source = "ranked",
        rankedPoints = 1500,
        minTier = "master",
    },
    {
        id = "trail_ranked_aura",
        slot = "trail",
        name = "Champion Aura",
        description = "Sparkling cyan & gold ranked footsteps. Platinum+.",
        icon = "ui_gadget",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 500,
        minTier = "platinum",
    },
    {
        id = "trail_grandmaster_flame",
        slot = "trail",
        name = "Grandmaster Flame",
        description = "Crimson-violet prestige flame trail. Emerald+.",
        icon = "ui_gadget",
        rarity = "legendary",
        source = "ranked",
        rankedPoints = 1200,
        minTier = "emerald",
    },
    {
        id = "title_ranked_gladiator",
        slot = "title",
        name = "Gold Gladiator",
        description = "Animated gold Ranked title. Gold+.",
        icon = "ui_badges",
        rarity = "rare",
        source = "ranked",
        rankedPoints = 250,
        minTier = "gold",
    },
    {
        id = "title_ranked_striker",
        slot = "title",
        name = "Platinum Striker",
        description = "Animated cyan Ranked title. Platinum+.",
        icon = "ui_badges",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 400,
        minTier = "platinum",
    },
    {
        id = "title_ranked_duelist",
        slot = "title",
        name = "Diamond Duelist",
        description = "Shimmering diamond Ranked title. Diamond+.",
        icon = "ui_badges",
        rarity = "epic",
        source = "ranked",
        rankedPoints = 650,
        minTier = "diamond",
    },
    {
        id = "title_ranked_emerald",
        slot = "title",
        name = "Emerald Elite",
        description = "Radiant emerald Ranked title. Emerald+.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "ranked",
        rankedPoints = 950,
        minTier = "emerald",
    },
    {
        id = "title_ranked_master",
        slot = "title",
        name = "Ranked Master",
        description = "Animated violet Master title. Master+.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "ranked",
        rankedPoints = 1300,
        minTier = "master",
    },
    {
        id = "title_ranked_gm",
        slot = "title",
        name = "Grandmaster",
        description = "Rainbow Grandmaster title. Top 50 Master.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "ranked",
        rankedPoints = 2000,
        minTier = "grandmaster",
    },
    {
        id = "title_lb_ranked_10",
        slot = "title",
        name = "Top 10 Ranked",
        description = "Reach Top 10 on the Ranked RP leaderboard.",
        icon = "ui_badges",
        rarity = "legendary",
        source = "leaderboard",
    },
    {
        id = "title_lb_finals_10",
        slot = "title",
        name = "Finals Legend",
        description = "Reach Top 10 on the Top Finals leaderboard.",
        icon = "ui_badges",
        rarity = "epic",
        source = "leaderboard",
    },
    {
        id = "title_lb_beds_10",
        slot = "title",
        name = "Bed Reaper",
        description = "Reach Top 10 on the Top Bed Breaks leaderboard.",
        icon = "ui_badges",
        rarity = "epic",
        source = "leaderboard",
    },
    {
        id = "title_lb_wins_10",
        slot = "title",
        name = "Win Titan",
        description = "Reach Top 10 on the Top Wins leaderboard.",
        icon = "ui_badges",
        rarity = "epic",
        source = "leaderboard",
    },
    {
        id = "title_lb_streak_10",
        slot = "title",
        name = "Streak King",
        description = "Reach Top 10 on the Daily Win Streak leaderboard.",
        icon = "ui_badges",
        rarity = "epic",
        source = "leaderboard",
    },
    {
        id = "spray_gingerbread",
        slot = "spray",
        name = "Gingerbread GG",
        description = "A cookie with a sword. 25 Days of Christmas.",
        icon = "ui_cosmetics",
        rarity = "uncommon",
        source = "advent",
    },
    {
        id = "cape_giftwrap",
        slot = "cape",
        name = "Giftwrap Cape",
        description = "Tied with a gold bow. 25 Days of Christmas.",
        icon = "ui_cosmetics",
        rarity = "rare",
        source = "advent",
    },
    {
        id = "title_nicelist",
        slot = "title",
        name = "Nice List",
        description = "Candy-cane title. 25 Days of Christmas.",
        icon = "ui_badges",
        rarity = "rare",
        source = "advent",
    },
    {
        id = "killmsg_naughty",
        slot = "killMessage",
        name = "Naughty List",
        description = "Coal-worthy kill lines. 25 Days of Christmas.",
        icon = "ui_kill",
        rarity = "epic",
        source = "advent",
    },
    {
        id = "bed_peppermint",
        slot = "bed",
        name = "Peppermint Bed",
        description = "Candy stripes, snowy pillow. 25 Days of Christmas.",
        icon = "icon3d_bed_red",
        rarity = "epic",
        source = "advent",
    },
    {
        id = "kill_giftpop",
        slot = "killEffect",
        name = "Gift Pop",
        description = "They burst into presents. 25 Days of Christmas.",
        icon = "ui_kill",
        rarity = "epic",
        source = "advent",
    },
    {
        id = "pskin_frostyclaus",
        slot = "playerSkin",
        name = "Frosty Claus Knight",
        description = "Crimson armour, icy visor. 25 Days of Christmas.",
        icon = "icon_armor_diamond",
        rarity = "legendary",
        avatarSkin = "frostyclaus",
        source = "advent",
    },
    {
        id = "win_holidayfireworks",
        slot = "winEffect",
        name = "Holiday Fireworks",
        description = "Festive bursts and snow. 25 Days of Christmas.",
        icon = "ui_win",
        rarity = "legendary",
        source = "advent",
    },
}

for i, j in SeasonTop.SEASONS do
    table.insert(
        u689,
        {
            slot = "balloon",
            icon = "ui_party",
            rarity = "legendary",
            source = "leaderboard",
            exclusive = true,
            id = j.item,
            name = j.name,
            description = ("Finished Top %* in Ranked Season %*. Lobby only."):format(j.top, j.season),
            season = j.season,
        }
    )
end

local v2 = {
    kill_default = "cat_kills",
    kill_firework = "locker_kill_firework",
    kill_confetti = "locker_kill_confetti",
    kill_frost = "locker_kill_snow",
    kill_coins = "locker_kill_coin",
    kill_shockwave = "locker_kill_tornado",
    kill_magma = "locker_kill_lava",
    kill_sakura = "locker_kill_hearts",
    kill_plasma = "locker_kill_slime",
    kill_supernova = "locker_kill_diamond",
    kill_lightning = "locker_kill_lightning",
    kill_crimson = "locker_kill_pixel",
    kill_void = "locker_kill_rift",
    kill_trophy = "locker_kill_coin",
    kill_soul = "locker_kill_soul",
    kill_giftpop = "locker_kill_giftpop",
    bedbreak_default = "cat_beds",
    bedbreak_tnt = "locker_bed_tnt",
    bedbreak_confetti = "locker_bed_confetti",
    bedbreak_frost = "locker_bed_frost",
    bedbreak_magma = "locker_bed_magma",
    bedbreak_void = "locker_bed_void",
    bedbreak_shatter = "locker_bed_shatter",
    bedbreak_feathers = "locker_bed_feathers",
    bedbreak_eclipse = "locker_bed_eclipse",
    bedbreak_celestial = "locker_bed_celestial",
    bedbreak_lightning = "locker_bed_lightning",
    bed_default = "locker_bedskin_default",
    bed_frost = "locker_bedskin_frost",
    bed_sakura = "locker_bedskin_sakura",
    bed_gold = "locker_bedskin_gold",
    bed_neon = "locker_bedskin_neon",
    bed_obsidian = "locker_bedskin_obsidian",
    bed_celestial = "locker_bedskin_celestial",
    bed_royal = "locker_bedskin_royal",
    bed_peppermint = "locker_bedskin_peppermint",
    win_default = "cat_dances",
    win_fireworks = "locker_dance_fireworks",
    win_confetti = "locker_dance_confetti",
    win_frost = "locker_dance_frost",
    win_lightning = "locker_dance_lightning",
    win_crown = "locker_dance_crown",
    win_dragon = "locker_dance_dragon",
    win_star = "locker_dance_star",
    win_supernova = "locker_dance_supernova",
    win_eclipse = "locker_dance_eclipse",
    win_holidayfireworks = "locker_dance_holiday",
    shot_default = "cat_shots",
    spray_default = "cat_sprays",
    title_none = "cat_titles",
    title_rookie = "locker_title_rookie",
    title_champion = "locker_title_champion",
    title_slayer = "locker_title_slayer",
    title_knockout_champ = "locker_title_victor",
    title_grand_master = "locker_title_legend",
}
local v3 = {shot = true, spray = true}
local u653 = {}
local u656 = {}
local v4 = nil
local v5 = nil

for k, n in u689, v4, v5 do
    assert(not u653[n.id], (("duplicate catalog id %*"):format(n.id)))

    if not n.art then
        id_2 = v2[n.id]
            or (if n.slot == "kit" then
                n.id
            else
                if not v3[n.slot] then nil else ("locker_%*"):format(n.id))
        n.art = id_2
    end

    u653[n.id] = (table.freeze(n))
    v1 = u656[n.slot]

    if not v1 then
        u656[n.slot] = {}
    end

    table.insert(v1, n)
end

function u679.get(a1) -- Line: 2351; upvalues: u653 (val); types: a1: string
    return u653[a1]
end

function u679.all() -- Line: 2355; upvalues: u689 (val)
    return u689
end

function u679.inSlot(a1) -- Line: 2359; upvalues: u656 (val); types: a1: string
    return u656[a1] or {}
end

function u679.listedInSlot(a1) -- Line: 2365; upvalues: RankedRelease (val), u679 (val); types: a1: string
    if RankedRelease.live() then
        return u679.inSlot(a1)
    end

    local v1 = {}

    for i, j in u679.inSlot(a1) do
        if j.source ~= "ranked" then
            table.insert(v1, j)
        end
    end

    return v1
end

function u679.skinsOf(a1) -- Line: 2378; upvalues: u679 (val); types: a1: string
    local v1 = {}

    for i, j in u679.inSlot("skin") do
        if j.kit == a1 then
            table.insert(v1, j)
        end
    end

    return v1
end

function u679.skinSlot(a1) -- Line: 2388; types: a1: string
    return "skin_" .. string.gsub(a1, "^kit_", "")
end

local u480 = {}

for m, i5 in u689 do
    if i5.source == "ranked" then
        table.insert(u480, i5)
    end
end

table.sort(
    u480,
    function(a1, a2) -- Line: 2399
        local v1 = a1.rankedPoints or 0
        local v2 = a2.rankedPoints or 0

        if v1 ~= v2 then
            return v1 < v2
        end

        return a1.id < a2.id
    end
)

function u679.rankedVault() -- Line: 2407; upvalues: u480 (val)
    return u480
end

local coinPacks = Config.shop.coinPacks

local function pack(a1, a2, a3, a4, a5)
    -- Line: 2426
    -- upvalues: coinPacks (val)
    -- types: a1: string, a2: string, a3: number, a4: string, a5: string?
    return {
        id = a1,
        name = a2,
        coins = a3,
        robux = coinPacks[a1].robux,
        product = coinPacks[a1].product,
        tint = a4,
        ribbon = a5,
    }
end

u679.COIN_PACKS = table.freeze({
    {
        id = "coins_1",
        name = "Handful",
        coins = 500,
        tint = "sky",
        robux = coinPacks.coins_1.robux,
        product = coinPacks.coins_1.product,
    },
    {
        id = "coins_2",
        name = "Pouch",
        coins = 1200,
        tint = "teal",
        robux = coinPacks.coins_2.robux,
        product = coinPacks.coins_2.product,
    },
    {
        id = "coins_3",
        name = "Sack",
        coins = 2600,
        tint = "green",
        ribbon = "Popular",
        robux = coinPacks.coins_3.robux,
        product = coinPacks.coins_3.product,
    },
    {
        id = "coins_4",
        name = "Chest",
        coins = 5500,
        tint = "blue",
        robux = coinPacks.coins_4.robux,
        product = coinPacks.coins_4.product,
    },
    {
        id = "coins_5",
        name = "Vault",
        coins = 12000,
        tint = "purple",
        robux = coinPacks.coins_5.robux,
        product = coinPacks.coins_5.product,
    },
    {
        id = "coins_6",
        name = "Hoard",
        coins = 26000,
        tint = "orange",
        ribbon = "Best value",
        robux = coinPacks.coins_6.robux,
        product = coinPacks.coins_6.product,
    },
})

local function pick(a1, a2) -- Line: 2452; types: a1: table, a2: userdata
    local v1 = table.clone(a1)
    local v2 = {}

    while #v2 < 2 do
        if not (#v1 > 0) then
            break
        end

        table.insert(v2, (table.remove(v1, (a2:NextInteger(1, #v1)))))
    end

    return v2
end

local function forSale(a1) -- Line: 2461; types: a1: table
    local v1 = not a1.free

    if v1 then
        v1 = not a1.source

        if v1 then
            v1 = true

            if a1.coins == nil then
                v1 = a1.robux ~= nil
            end
        end
    end

    return v1
end

function u679.sale(a1) -- Line: 2465; upvalues: u689 (val), pick (val); types: a1: number
    local v1
    local v2 = {}
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in u689, v4, v5 do
        v1 = not j.free

        if v1 then
            v1 = not j.source

            if v1 then
                v1 = true

                if j.coins == nil then
                    v1 = j.robux ~= nil
                end
            end
        end

        if not v1 or j.slot ~= "kit" then
            v1 = not j.free

            if v1 then
                v1 = not j.source

                if v1 then
                    v1 = true

                    if j.coins == nil then
                        v1 = j.robux ~= nil
                    end
                end
            end

            if v1 then
                if j.slot == "skin" or j.slot == "weapon" then
                    table.insert(v3, j)
                end
            end
        else
            table.insert(v2, j)
        end
    end

    local v6 = Random.new(a1 * 7919)

    return {kits = pick(v2, v6), skins = pick(v3, v6)}
end

function u679.onSale(a1, a2) -- Line: 2478; upvalues: u679 (val); types: a1: string, a2: number
    local v1 = u679.sale(a2)
    local v2 = {v1.kits, v1.skins}
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        for k, n in j do
            if n.id == v5 then
                return true
            end
        end
    end

    return false
end

function u679.coinPrice(a1, a2) -- Line: 2491; upvalues: u679 (val), Config (val); types: a1: table, a2: number
    local coins = a1.coins

    if coins and u679.onSale(a1.id, a2) then
        return math.floor(coins * (1 - Config.lobby.saleDiscount) / 10 + 0.5) * 10
    end

    return coins
end

local u542 = {
    tournament = true,
    vip = true,
    pass = true,
    supporter = true,
    ranked = true,
    leaderboard = true,
    mastery = true,
    level = true,
    collection = true,
    badge = true,
    monthly = true,
    ranked_eos = true,
    advent = true,
}

function u679.robuxOffer(a1) -- Line: 2521; upvalues: u542 (val), Config (val); types: a1: table
    if a1.free ~= true and a1.slot ~= "kit" and not u542[a1.source or ""] then
        if a1.robux and a1.product and a1.product ~= 0 then
            return a1.robux, a1.product, false
        end

        local v1 = Config.shop.cosmeticTierProducts[a1.rarity]

        if not v1 then
            return nil, nil, false
        end

        return v1.robux, v1.product, true
    end

    return nil, nil, false
end

function u679.kitRobux(a1) -- Line: 2539; types: a1: table
    if a1.slot == "kit" and a1.free ~= true and a1.robux then
        local product = a1.product

        if type(product) == "number" and not (product <= 0) then
            return a1.robux, product
        end

        return nil, nil
    end

    return nil, nil
end

local u607 = {}
local v6 = {u679.SLOTS, u679.LEGACY_SLOTS}
v1 = nil
local v7 = nil

for i6, i7 in v6, v1, v7 do
    for i8, i9 in i7 do
        u607[i9.id] = true
    end
end

local u558 = {[Config.passes.vip.trail] = true}

for i10, i11 in Config.passes.mvp.items do
    u558[i11] = true
end

function u679.tradeable(a1)
    -- Line: 2569
    -- upvalues: Config (val), u607 (val), u558 (val), u679 (val)
    -- types: a1: table
    local trading = Config.trading

    if not a1.free
        and a1.exclusive ~= true
        and u607[a1.slot]
        and not u558[a1.id]
        and not trading.untradeable[a1.id] then
        if u679.DEFAULTS[a1.slot] == a1.id then
            return false
        end

        if a1.source then
            return trading.sources[a1.source] == true
        end

        if a1.coins ~= nil then
            return true
        end

        local robuxOnly = false

        if a1.robux ~= nil then
            robuxOnly = trading.robuxOnly
        end

        return robuxOnly
    end

    return false
end

function u679.tradeValue(a1) -- Line: 2594; upvalues: u653 (val), u679 (val), Config (val); types: a1: string
    local v1 = u653[a1]

    if v1 and u679.tradeable(v1) then
        local trading = Config.trading

        if v1.coins then
            return v1.coins
        end

        if v1.robux then
            return math.floor(v1.robux * trading.coinsPerRobux / 50 + 0.5) * 50
        end

        return trading.rarityValue[v1.rarity] or trading.rarityValue.common
    end

    return nil
end

u679.DEFAULTS = table.freeze({
    kit = "kit_none",
    playerSkin = "pskin_default",
    weapon = "weapon_default",
    killMessage = "killmsg_default",
    killEffect = "kill_default",
    bedBreak = "bedbreak_default",
    shot = "shot_default",
    spray = "spray_default",
    bed = "bed_default",
    winEffect = "win_default",
    emote = "emote_wave",
    gadget = "gadget_none",
    title = "title_none",
    cape = "cape_none",
    hat = "hat_none",
    balloon = "balloon_none",
    trail = "trail_none",
})

return table.freeze(u679)