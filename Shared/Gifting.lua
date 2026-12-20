-- Script path: game:GetService("ReplicatedStorage").Shared.Gifting
-- Decompile time: 11.10 ms

local Catalog = require(script.Parent.Catalog)
local Config = require(script.Parent.Config)
local Store = require(script.Parent.Store)
local u15 = {}

function u15.methods(a1, a2, a3)
    -- Line: 45
    -- upvalues: Config (val), Store (val), Catalog (val)
    -- types: a2: boolean, a3: number
    local gifts = Config.gifts
    local v1 = nil

    if gifts.coinGifts and Store.cosmetic(a1) then
        v1 = Catalog.coinPrice(a1, a3)
    end

    local v2 = Store.gift("cosmetic:" .. a1.id)

    if v2 and v2.product == 0 then
        v2 = nil
    end

    local v3 = {coins = v1, robux = v2}
    local transfers = gifts.transfers and a2 and Catalog.tradeable(a1)
    v3.transfer = transfers

    return v3
end

function u15.cleanNote(a1) -- Line: 62; upvalues: Config (val)
    if type(a1) ~= "string" then
        return ""
    end

    local v1 = string.match(string.gsub(string.gsub(string.gsub(a1, "[%c]", " "), "[<>]", ""), "%s+", " "), "^%s*(.-)%s*$")
        or ""

    if utf8.len(v1) == nil then
        return ""
    end

    local noteMax = Config.gifts.noteMax

    if noteMax < utf8.len(v1) then
        v1 = string.sub(v1, 1, (utf8.offset(v1, noteMax + 1)) - 1)
    end

    return v1
end

function u15.worth(a1) -- Line: 80; upvalues: Catalog (val), Config (val); types: a1: string
    return Catalog.tradeValue(a1) or Config.shop.ownedCoins
end

function u15.take(a1, a2, a3, a4)
    -- Line: 86
    -- upvalues: Catalog (val), u15 (val), Config (val)
    -- types: a1: table, a2: string, a3: string, a4: number
    local v1 = Catalog.get(a2)

    if not v1 then
        return false, "That can't be gifted."
    end

    if a3 == "coins" then
        local methods = u15.methods
        local coins = methods(v1, a1.Owned[a2] == true, a4).coins

        if not coins then
            return false, "That isn't sold for coins."
        end

        if a1.Coins < coins then
            return false, "Not enough coins."
        end

        a1.Coins = a1.Coins - coins

        return true, nil
    end

    if a3 ~= "transfer" then
        return false, "Pick how to send it."
    end

    if Config.gifts.transfers and a1.Owned[a2] == true and Catalog.tradeable(v1) then
        a1.Owned[a2] = nil

        if a1.Equipped[v1.slot] == a2 then
            a1.Equipped[v1.slot] = Catalog.DEFAULTS[v1.slot]
        end

        return true, nil
    end

    local v2 = false

    if a1.Owned[a2] then
        return v2, "That one can't be given away."
    end

    return v2, "You don't own that."
end

function u15.receive(a1, a2)
    -- Line: 114
    -- upvalues: Catalog (val), Config (val), u15 (val)
    -- types: a1: table, a2: table
    local v1

    if table.find(a1.GiftsReceived, a2.id) then
        return nil
    end

    if not Catalog.get(a2.item) then
        a1.Coins = a1.Coins + Config.shop.ownedCoins
        v1 = "coins"
    elseif not a1.Owned[a2.item] then
        a1.Owned[a2.item] = true
        v1 = "item"
    else
        a1.Coins = a1.Coins + u15.worth(a2.item)
        v1 = "coins"
    end

    table.insert(a1.GiftsReceived, a2.id)

    while true do
        if not (#a1.GiftsReceived > 100) then
            break
        end

        table.remove(a1.GiftsReceived, 1)
    end

    return v1
end

return table.freeze(u15)