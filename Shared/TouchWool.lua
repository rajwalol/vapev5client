-- Script path: game:GetService("ReplicatedStorage").Shared.TouchWool
-- Decompile time: 8.35 ms

local Inventory = require(script.Parent.Inventory)
local Items = require(script.Parent.Items)
local Shop = require(script.Parent.Shop)
local u15 = {KEY = "a2_touch_wool"}
u15.ARMS = table.freeze({"control", "spawn_wool", "shop_button", "tap_wool", "auto_wool"})
local wool = Shop.offer("wool")
u15.OFFER = wool.id
u15.WOOL = wool.count or 16
u15.COST = wool.cost
u15.CURRENCY = wool.currency
u15.ITEM = wool.item
local u34 = {
    sword = true,
    bow = true,
    pickaxe = true,
    axe = true,
    shears = true,
}

function u15.realMode(a1) -- Line: 37; types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1 ~= "tutorial" then
            v1 = false

            if a1 ~= "pvp" then
                v1 = false

                if a1 ~= "practice" then
                    v1 = false

                    if a1 ~= "bridge_1v1" then
                        v1 = a1 ~= "bridge_2v2"
                    end
                end
            end
        end
    end

    return v1
end

function u15.woolHeld(a1, a2) -- Line: 47; upvalues: Inventory (val), u15 (val)
    if a2 and a2.id == "endless_wool" then
        return (1 / 0)
    end

    if Inventory.find(a1, "endless_wool") then
        return (1 / 0)
    end

    local v1 = Inventory.count(a1, u15.ITEM)

    if a2 and a2.id == u15.ITEM then
        v1 = v1 + a2.count
    end

    return v1
end

function u15.wants(a1, a2) -- Line: 60; upvalues: u15 (val), Inventory (val)
    local v1 = false

    if u15.woolHeld(a1, a2) == 0 then
        v1 = u15.COST <= (Inventory.count(a1, u15.CURRENCY))
    end

    return v1
end

function u15.canBuy(a1, a2) -- Line: 65; upvalues: u15 (val), Inventory (val)
    if not u15.wants(a1, a2) then
        return false
    end

    local v1 = Inventory.copy(a1)
    Inventory.remove(v1, u15.CURRENCY, u15.COST)

    return Inventory.fits(v1, u15.ITEM, u15.WOOL)
end

function u15.spawnGrant(a1, a2) -- Line: 75; upvalues: u15 (val)
    if u15.woolHeld(a1, a2) == 0 then
        return u15.WOOL
    end

    return 0
end

function u15.selectAfter(a1, a2, a3)
    -- Line: 81
    -- upvalues: Inventory (val), u15 (val), Items (val), u34 (val)
    -- types: a2: number, a3: boolean
    local v1 = Inventory.find(a1, u15.ITEM)

    if v1 and not (Inventory.HOTBAR < v1) then
        if a3 then
            local v2 = a1[a2]
            local v3 = if not v2 then nil else Items.get(v2.id)

            if v3 and u34[v3.kind] then
                return nil
            end
        end

        return v1
    end

    return nil
end

return table.freeze(u15)