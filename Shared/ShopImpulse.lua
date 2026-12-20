-- Script path: game:GetService("ReplicatedStorage").Shared.ShopImpulse
-- Decompile time: 7.44 ms

local Catalog = require(script.Parent.Catalog)
local Config = require(script.Parent.Config)
local FirstOffer = require(script.Parent.FirstOffer)
local KitAbilities = require(script.Parent.KitAbilities)
local Progress = require(script.Parent.Progress)
local v1 = {KEY = "m3_shop_strip"}
local u27 = {
    [KitAbilities.PYRO] = {
        title = "PYRO KIT: CHEAP FIREBALLS + BURNING HITS",
        subtitle = "Chase Kit  ·  Immune to Fire  ·  Keep Forever",
        icon = "icon_fireball",
        source = "match_shop_pyro",
    },
}
u27[KitAbilities.REAPER] = {
    title = "REAPER KIT: EVERY KILL HEALS + PAYS",
    subtitle = "Legendary Chase Kit  ·  Keep Forever",
    icon = "icon_sword_netherite",
    source = "match_shop_reaper",
}
u27[KitAbilities.BARBARIAN] = {
    title = "BARBARIAN KIT: RAGE UPGRADES YOUR SWORD",
    subtitle = "Legendary Chase Kit  ·  Keep Forever",
    icon = "icon_axe_diamond",
    source = "match_shop_barbarian",
}
u27[KitAbilities.BUILDER] = {
    title = "BUILDER KIT: 2-IRON WOOL + FAST BRIDGE",
    subtitle = "Permanent Kit  ·  Every Match",
    icon = "block_wool_yellow",
    source = "match_shop_builder",
}
u27[KitAbilities.ARCHER] = {
    title = "ARCHER KIT: CROSSBOWS + HALF-PRICE ARROWS",
    subtitle = "Permanent Kit  ·  Every Match",
    icon = "icon_bow",
    source = "match_shop_archer",
}

local function kitOffer(a1, a2, a3)
    -- Line: 70
    -- upvalues: Catalog (val), u27 (val)
    -- types: a1: string, a2: table?, a3: table?
    local v1 = Catalog.get(a1)
    local v2 = u27[a1]

    if v1 and v2 then
        if a2 and a2[a1] then
            return nil
        end

        local product = (if not a3 then nil else a3[a1]) or v1.product or 0

        if product <= 0 then
            return nil
        end

        return {
            id = v1.id,
            title = v2.title,
            subtitle = v2.subtitle,
            product = product,
            robux = v1.robux or 199,
            icon = v2.icon,
            source = v2.source,
        }
    end

    return nil
end

local u39 = {
    limited_pyro = {
        title = "LIMITED: PYRO KIT + INFERNO CAPE & TRAIL",
        subtitle = "Limited Bundle  ·  +1,000 Coins  ·  Keep Forever",
        icon = "icon_fireball",
        source = "match_shop_limited_pyro",
    },
    limited_reaper = {
        title = "LIMITED: REAPER KIT + ECLIPSE CAPE & TRAIL",
        subtitle = "Limited Bundle  ·  +1,500 Coins  ·  Keep Forever",
        icon = "icon_sword_netherite",
        source = "match_shop_limited_reaper",
    },
}

local function limitedOffer(a1, a2)
    -- Line: 106
    -- upvalues: FirstOffer (val), u39 (val)
    -- types: a1: table?, a2: number?
    local v1 = FirstOffer.activeLimited(a1, a2 or FirstOffer.MIN_GAMES)

    if not v1 then
        return nil
    end

    local v2 = FirstOffer.spec(v1)
    local v3 = u39[v1]

    if v2 and v3 and not (v2.product <= 0) then
        return {
            id = v1,
            title = v3.title,
            subtitle = v3.subtitle,
            product = v2.product,
            robux = v2.robux,
            icon = v3.icon,
            source = v3.source,
        }
    end

    return nil
end

local function nextOffer(a1, a2, a3, a4)
    -- Line: 127
    -- upvalues: FirstOffer (val), limitedOffer (val), Config (val), Catalog (val), Progress (val), KitAbilities (val)
    -- upvalues: kitOffer (val)
    -- types: a1: table?, a2: table?, a3: string?, a4: number?
    local v1

    if a3 == "test" and FirstOffer.limitedGate(a1, a4) then
        v1 = limitedOffer(a1, a4)

        if v1 then
            return v1
        end
    end

    v1 = Config.shop.bundles[1]

    if v1 and 0 < v1.product and not FirstOffer.ownsStarter(a1) then
        local v2 = Catalog.get(v1.items[1])
        local v3 = Progress.comma(v1.coins)

        return {
            subtitle = "Permanent Kit  ·  Every Match",
            source = "match_shop_starter",
            id = v1.id,
            title = ("%* + %* COINS"):format(if not v2 then "STARTER BUNDLE" else (string.upper(v2.name)) .. " KIT", v3),
            product = v1.product,
            robux = v1.robux,
            icon = if not v2 then "ui_coin" else v2.icon,
        }
    end

    for i, j in KitAbilities.CHASE do
        v1 = kitOffer(j, a1, a2)

        if v1 then
            return v1
        end
    end

    return kitOffer(KitAbilities.BUILDER, a1, a2)
        or kitOffer(KitAbilities.ARCHER, a1, a2)
end

function v1.pickOffer(a1, a2, a3, a4, a5, a6)
    -- Line: 163
    -- upvalues: nextOffer (val)
    -- types: a1: string?, a2: boolean, a3: table?, a4: table?, a5: string?, a6: number?
    if a1 == "test" and a2 then
        return (nextOffer(a3, a4, a5, a6))
    end

    return nil
end

function v1.shouldExpose(a1, a2, a3, a4, a5)
    -- Line: 178
    -- upvalues: nextOffer (val)
    -- types: a1: boolean, a2: table?, a3: table?, a4: string?, a5: number?
    if not a1 then
        return false
    end

    return nextOffer(a2, a3, a4, a5) ~= nil
end

return table.freeze(v1)