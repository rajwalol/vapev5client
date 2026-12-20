-- Script path: game:GetService("ReplicatedStorage").Shared.Marketplace
-- Decompile time: 59.92 ms

local Catalog = require(script.Parent.Catalog)
local Config = require(script.Parent.Config)
local u10 = {}

local function cfg() -- Line: 97; upvalues: Config (val)
    return Config.marketplace
end

function u10.bounds(a1) -- Line: 103; upvalues: Catalog (val), Config (val); types: a1: string
    local v1 = Catalog.tradeValue(a1) or 0
    local marketplace = Config.marketplace
    local v2 = math.max(1, (math.ceil(v1 * marketplace.minPricePct)))

    return v2, (math.max(v2, (math.floor(v1 * marketplace.maxPricePct)))), v1
end

function u10.checkPrice(a1, a2) -- Line: 111; upvalues: Catalog (val), u10 (val); types: a1: string
    if type(a2) == "number" and a2 == a2 and a2 % 1 == 0 then
        if not Catalog.tradeValue(a1) then
            return false, "That can't be sold."
        end

        local v1, v2 = u10.bounds(a1)

        if a2 < v1 then
            return false, (("The lowest price for this is %*."):format(v1))
        end

        if v2 < a2 then
            return false, (("The highest price for this is %*."):format(v2))
        end

        return true, nil
    end

    return false, "Enter a whole number of coins."
end

function u10.tax(a1) -- Line: 127; upvalues: Config (val); types: a1: number
    if a1 <= 0 then
        return 0
    end

    return (math.min(a1, (math.ceil(a1 * Config.marketplace.taxRate))))
end

function u10.proceeds(a1) -- Line: 134; upvalues: u10 (val); types: a1: number
    return a1 - u10.tax(a1)
end

function u10.eligible(a1, a2) -- Line: 138; upvalues: Config (val); types: a1: number, a2: number
    local marketplace = Config.marketplace

    if not marketplace.enabled then
        return false, "The market is closed right now."
    end

    if a2 < marketplace.minAccountAgeDays then
        return false, (("The market opens once an account is %* days old."):format(marketplace.minAccountAgeDays))
    end

    if not (a1 < marketplace.minGames) then
        return true, nil
    end

    local v1 = marketplace.minGames - a1

    return false, (("Play %* more game%* to unlock the market."):format(v1, if v1 ~= 1 then "s" else ""))
end

function u10.canList(a1, a2, a3)
    -- Line: 155
    -- upvalues: Catalog (val), Config (val), u10 (val)
    -- types: a1: table, a2: string
    local v1 = Catalog.get(a2)

    if v1 and Catalog.tradeable(v1) then
        if a1.Owned[a2] ~= true then
            return false, (("You don't own %*."):format(v1.name))
        end

        if Config.marketplace.maxListings <= #a1.MarketListings then
            return false, (("You can have %* listings at once."):format(Config.marketplace.maxListings))
        end

        for i, j in a1.MarketListings do
            if j.item == a2 then
                return false, "That's already listed."
            end
        end

        return u10.checkPrice(a2, a3)
    end

    return false, "That can't be sold."
end

function u10.newListing(a1, a2, a3, a4, a5, a6)
    -- Line: 174
    -- upvalues: Config (val)
    -- types: a1: string, a2: number, a3: string, a4: string, a5: number, a6: number
    return {
        state = "active",
        id = a1,
        seller = a2,
        sellerName = a3,
        item = a4,
        price = a5,
        at = a6,
        expires = a6 + Config.marketplace.listingDays * 86400,
    }
end

function u10.escrow(a1, a2) -- Line: 196; upvalues: u10 (val), Catalog (val); types: a1: table, a2: table
    local v1, v2 = u10.canList(a1, a2.item, a2.price)

    if not v1 then
        return false, v2
    end

    a1.Owned[a2.item] = nil
    v2 = Catalog.get(a2.item)

    if a1.Equipped[v2.slot] == a2.item then
        a1.Equipped[v2.slot] = Catalog.DEFAULTS[v2.slot]
    end

    table.insert(
        a1.MarketListings,
        {
            id = a2.id,
            item = a2.item,
            price = a2.price,
            at = a2.at,
            expires = a2.expires,
        }
    )

    return true, nil
end

local function copy(a1) -- Line: 219; types: a1: table
    local v1 = table.clone(a1)

    if a1.voids then
        v1.voids = table.clone(a1.voids)
    end

    return v1
end

function u10.create(a1, a2) -- Line: 227; types: a1: table?, a2: table
    if a1 ~= nil then
        return nil, "exists"
    end

    local v1 = table.clone(a2)

    if a2.voids then
        v1.voids = table.clone(a2.voids)
    end

    return v1, "created"
end

function u10.claim(a1, a2, a3) -- Line: 238; types: a1: table?, a2: table, a3: number
    local v1

    if a1 == nil then
        return nil, "missing"
    end

    if a1.state == "sold" then
        v1 = nil

        if a1.buyId == a2.id then
            return v1, "claimed"
        end

        return v1, "sold"
    end

    if a1.state ~= "active" then
        return nil, "closed"
    end

    if a1.voids and table.find(a1.voids, a2.id) then
        return nil, "voided"
    end

    if a1.expires <= a3 then
        return nil, "expired"
    end

    if a1.seller == a2.buyer then
        return nil, "own"
    end

    if a1.price ~= a2.price then
        return nil, "price"
    end

    v1 = table.clone(a1)

    if a1.voids then
        v1.voids = table.clone(a1.voids)
    end

    v1.state = "sold"
    v1.buyer = a2.buyer
    v1.buyerName = a2.buyerName
    v1.buyId = a2.id
    v1.soldAt = a3
    v1.voids = nil

    return v1, "claimed"
end

function u10.close(a1, a2, a3) -- Line: 276; types: a1: table?, a2: string, a3: number
    if a1 == nil then
        return nil, nil
    end

    if a1.state ~= "active" then
        return nil, a1.state
    end

    if a2 == "expired" and a3 < a1.expires then
        return nil, "active"
    end

    local v1 = table.clone(a1)

    if a1.voids then
        v1.voids = table.clone(a1.voids)
    end

    v1.state = a2
    v1.closedAt = a3
    v1.voids = nil

    return v1, a2
end

function u10.void(a1, a2) -- Line: 295; types: a1: table?, a2: string
    if a1 == nil then
        return nil, "voided"
    end

    if a1.state == "sold" and a1.buyId == a2 then
        return nil, "ours"
    end

    if a1.state ~= "active" then
        return nil, "voided"
    end

    if a1.voids and table.find(a1.voids, a2) then
        return nil, "voided"
    end

    local v1 = table.clone(a1)

    if a1.voids then
        v1.voids = table.clone(a1.voids)
    end

    local voids = v1.voids or {}
    table.insert(voids, a2)

    while #voids > 20 do
        table.remove(voids, 1)
    end

    v1.voids = voids

    return v1, "voided"
end

function u10.abandon(a1, a2, a3, a4) -- Line: 320; types: a1: table?, a2: table, a3: number, a4: number
    if a1 ~= nil then
        return nil, a1
    end

    local v1 = {
        sellerName = "",
        state = "cancelled",
        aborted = true,
        id = a2.id,
        seller = a3,
        item = a2.item,
        price = a2.price,
        at = a2.at,
        expires = a2.expires,
        closedAt = a4,
    }

    return v1, v1
end

local function logged(a1, a2) -- Line: 341; types: a1: table, a2: string
    return table.find(a1.MarketLog, a2) ~= nil
end

local function log(a1, a2) -- Line: 345; upvalues: Config (val); types: a1: table, a2: string
    table.insert(a1.MarketLog, a2)

    while true do
        if not (Config.marketplace.logSize < #a1.MarketLog) then
            break
        end

        table.remove(a1.MarketLog, 1)
    end
end

local function buyOf(a1, a2) -- Line: 352; types: a1: table, a2: string
    for i, j in a1.MarketBuys do
        if j.id == a2 then
            return j, i
        end
    end

    return nil, nil
end

function u10.escrowOf(a1, a2) -- Line: 361; types: a1: table, a2: string
    for i, j in a1.MarketListings do
        if j.id == a2 then
            return j, i
        end
    end

    return nil, nil
end

function u10.holdBuy(a1, a2) -- Line: 372; upvalues: Catalog (val), Config (val); types: a1: table, a2: table
    local v1 = Catalog.get(a2.item)

    if v1 and Catalog.tradeable(v1) then
        if a1.Owned[a2.item] then
            return false, (("You already own %*."):format(v1.name))
        end

        for i, j in a1.MarketBuys do
            if j.item ~= a2.item and j.listing ~= a2.listing then
                continue
            end

            return false, "You're already buying that."
        end

        if Config.marketplace.maxPendingBuys <= #a1.MarketBuys then
            return false, "Wait for your last purchase to finish."
        end

        if type(a2.price) == "number" and not (a2.price <= 0) and a2.price % 1 == 0 then
            if a1.Coins < a2.price then
                return false, "Not enough coins."
            end

            a1.Coins = a1.Coins - a2.price
            table.insert(a1.MarketBuys, (table.clone(a2)))

            return true, nil
        end

        return false, "That isn't a price."
    end

    return false, "That can't be bought."
end

function u10.settleBuyer(a1, a2, a3)
    -- Line: 404
    -- upvalues: log (val), Catalog (val)
    -- types: a1: table, a2: string, a3: table?
    local v1, v2, v3

    for i, j in a1.MarketBuys do
        if j.id == a2 then
            v1 = j
            v2 = i

            if v1 then
                v3 = table.find(a1.MarketLog, "b:" .. a2) ~= nil

                if not v3 then
                    v3 = false

                    if a3 ~= nil then
                        v3 = false

                        if a3.state == "sold" then
                            v3 = a3.buyId == a2
                        end
                    end

                    if not v3 and a3 ~= nil and a3.state == "active" then
                        if a3.voids and table.find(a3.voids, a2) then
                            table.remove(a1.MarketBuys, v2)
                            log(a1, "b:" .. a2)

                            if v3
                                and not a1.Owned[v1.item]
                                and Catalog.get(v1.item) then
                                a1.Owned[v1.item] = true
                                return "granted"
                            end

                            a1.Coins = a1.Coins + v1.price

                            return "refunded"
                        end

                        return "pending"
                    end

                    table.remove(a1.MarketBuys, v2)
                    log(a1, "b:" .. a2)

                    if v3 and not a1.Owned[v1.item] and Catalog.get(v1.item) then
                        a1.Owned[v1.item] = true
                        return "granted"
                    end

                    a1.Coins = a1.Coins + v1.price

                    return "refunded"
                end
            end

            if v2 then
                table.remove(a1.MarketBuys, v2)
            end

            return "already"
        end
    end

    v1 = nil
    v2 = nil

    if v1 then
        v3 = table.find(a1.MarketLog, "b:" .. a2) ~= nil

        if not v3 then
            v3 = false

            if a3 ~= nil then
                v3 = false

                if a3.state == "sold" then
                    v3 = a3.buyId == a2
                end
            end

            if not v3 and a3 ~= nil and a3.state == "active" then
                if a3.voids and table.find(a3.voids, a2) then
                    table.remove(a1.MarketBuys, v2)
                    log(a1, "b:" .. a2)

                    if v3 and not a1.Owned[v1.item] and Catalog.get(v1.item) then
                        a1.Owned[v1.item] = true
                        return "granted"
                    end

                    a1.Coins = a1.Coins + v1.price

                    return "refunded"
                end

                return "pending"
            end

            table.remove(a1.MarketBuys, v2)
            log(a1, "b:" .. a2)

            if v3 and not a1.Owned[v1.item] and Catalog.get(v1.item) then
                a1.Owned[v1.item] = true
                return "granted"
            end

            a1.Coins = a1.Coins + v1.price

            return "refunded"
        end
    end

    if v2 then
        table.remove(a1.MarketBuys, v2)
    end

    return "already"
end

function u10.settleSeller(a1, a2, a3)
    -- Line: 436
    -- upvalues: u10 (val), log (val), Config (val), Catalog (val)
    -- types: a1: table, a2: string, a3: table?
    local v1, v2 = u10.escrowOf(a1, a2)

    if v1 and not (table.find(a1.MarketLog, "s:" .. a2) ~= nil) then
        if a3 ~= nil and a3.state ~= "active" then
            table.remove(a1.MarketListings, v2)
            log(a1, "s:" .. a2)

            if a3.state ~= "sold" then
                if a1.Owned[v1.item] then
                    a1.Coins = a1.Coins + (Catalog.tradeValue(v1.item) or 0)
                elseif Catalog.get(v1.item) then
                    a1.Owned[v1.item] = true
                end

                return "returned", 0
            end

            v2 = u10.proceeds(a3.price)
            a1.Coins = a1.Coins + v2
            local MarketSales = a1.MarketSales
            local v3 = {id = a2, item = v1.item, price = a3.price, proceeds = v2}
            local soldAt = a3.soldAt or a3.at
            v3.at = soldAt
            v3.buyerName = a3.buyerName or ""

            table.insert(MarketSales, v3)

            while true do
                if not (Config.marketplace.salesShown < #a1.MarketSales) then
                    break
                end

                table.remove(a1.MarketSales, 1)
            end

            return "paid", v2
        end

        return "pending", 0
    end

    if v2 then
        table.remove(a1.MarketListings, v2)
    end

    return "already", 0
end

function u10.pushHistory(a1, a2, a3) -- Line: 483; upvalues: Config (val); types: a1: table?, a2: number, a3: number
    local v1 = table.clone(
        a1 or {}
    )
    table.insert(
        v1,
        {p = a2, t = a3}
    )

    while true do
        if not (Config.marketplace.historySize < #v1) then
            break
        end

        table.remove(v1, 1)
    end

    return v1
end

function u10.stats(a1) -- Line: 492; types: a1: table?
    local v1 = a1 or {}

    if #v1 == 0 then
        return {count = 0}
    end

    local v2 = 0
    local v3 = (1 / 0)
    local v4 = 0

    for i, j in v1 do
        v2 = v2 + j.p
        v3 = math.min(v3, j.p)
        v4 = math.max(v4, j.p)
    end

    return {
        count = #v1,
        last = v1[#v1].p,
        avg = math.floor(v2 / #v1 + 0.5),
        low = v3,
        high = v4,
    }
end

function u10.summary(a1) -- Line: 514; types: a1: table
    return {
        id = a1.id,
        seller = a1.seller,
        sellerName = a1.sellerName,
        item = a1.item,
        price = a1.price,
        at = a1.at,
        expires = a1.expires,
    }
end

function u10.discount(a1) -- Line: 527; upvalues: Catalog (val); types: a1: table
    local v1 = Catalog.tradeValue(a1.item) or 0

    if v1 <= 0 then
        return 0
    end

    return (v1 - a1.price) / v1
end

function u10.isDeal(a1) -- Line: 535; upvalues: u10 (val); types: a1: table
    return 0 < (u10.discount(a1))
end

function u10.query(a1, a2, a3)
    -- Line: 540
    -- upvalues: Catalog (val), u10 (val)
    -- types: a1: table, a2: table, a3: number
    local v1
    local v2 = string.gsub(string.gsub(if type(a2.search) ~= "string" then "" else string.lower(a2.search), "^%s+", ""), "%s+$", "")
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6, v7 = a2, a3

    for i, j in a1, v4, v5 do
        v1 = Catalog.get(j.item)

        if v1 and not (j.expires <= v7) then
            if not v6.item or j.item == v6.item then
                if not v6.slot or v6.slot == "" or v1.slot == v6.slot then
                    if not v6.rarity or v6.rarity == "" or v1.rarity == v6.rarity then
                        if not v6.deals or u10.isDeal(j) then
                            if v2 == ""
                                or string.find(string.lower(v1.name), v2, 1, true) then
                                table.insert(v3, j)
                            end
                        end
                    end
                end
            end
        end
    end

    local u37 = v6.sort or "price"
    table.sort(
        v3,
        function(a1, a2) -- Line: 568; upvalues: u37 (val), u10 (upval)
            if u37 == "newest" then
                if a1.at ~= a2.at then
                    return a2.at < a1.at
                end

                return a1.id < a2.id
            end

            if u37 == "deal" then
                local v1 = u10.discount(a1)
                local v2 = u10.discount(a2)

                if v1 ~= v2 then
                    return v2 < v1
                end

                return a1.id < a2.id
            end

            if u37 == "price_desc" then
                if a1.price ~= a2.price then
                    return a2.price < a1.price
                end

                return a1.id < a2.id
            end

            if a1.price ~= a2.price then
                return a1.price < a2.price
            end

            return a1.id < a2.id
        end
    )

    return v3
end

function u10.cleanOptions(a1) -- Line: 593
    local v1 = {}

    if type(a1) ~= "table" then
        return v1
    end

    if type(a1.search) == "string" then
        v1.search = string.sub(a1.search, 1, 40)
    end

    for i, j in {"slot", "rarity", "item"} do
        if type(a1[j]) == "string" and #a1[j] <= 60 then
            v1[j] = a1[j]
        end
    end

    v1.deals = a1.deals == true

    if a1.sort == "price"
        or a1.sort == "price_desc"
        or a1.sort == "newest"
        or a1.sort == "deal" then
        v1.sort = a1.sort
    end

    return v1
end

return table.freeze(u10)