-- Script path: game:GetService("ReplicatedStorage").Shared.Trading
-- Decompile time: 27.86 ms

local Catalog = require(script.Parent.Catalog)
local Config = require(script.Parent.Config)
local u10 = {}

local function key(a1) -- Line: 57; types: a1: number
    return (tostring(a1))
end

local function emptyOffer() -- Line: 61
    return {coins = 0, items = {}}
end

function u10.new(a1, a2, a3, a4) -- Line: 65; types: a1: string, a2: number, a3: number, a4: number?
    return {
        phase = "offer",
        confirmAt = 0,
        version = 0,
        id = a1,
        a = a2,
        b = a3,
        offers = {[(tostring(a2))] = {coins = 0, items = {}}, [(tostring(a3))] = {coins = 0, items = {}}},
        ready = {},
        confirmed = {},
        started = a4 or 0,
    }
end

function u10.isIn(a1, a2) -- Line: 80; types: a1: table, a2: number
    local v1 = true

    if a2 ~= a1.a then
        v1 = a2 == a1.b
    end

    return v1
end

function u10.partnerOf(a1, a2) -- Line: 84; types: a1: table, a2: number
    if a2 == a1.a then
        return a1.b
    end

    return a1.a
end

function u10.offerOf(a1, a2) -- Line: 88; types: a1: table, a2: number
    return a1.offers[tostring(a2)] or {coins = 0, items = {}}
end

local function live(a1) -- Line: 92; types: a1: table
    local v1 = true

    if a1.phase ~= "offer" then
        v1 = a1.phase == "countdown"
    end

    return v1
end

local function unready(a1) -- Line: 97; types: a1: table
    a1.ready = {}
    a1.confirmed = {}
    a1.phase = "offer"
    a1.confirmAt = 0
    a1.version = a1.version + 1
end

function u10.value(a1) -- Line: 105; upvalues: Catalog (val); types: a1: table
    local v1 = math.max(0, a1.coins)

    for i, j in a1.items do
        v1 = v1 + (Catalog.tradeValue(j) or 0)
    end

    return v1
end

function u10.validateOffer(a1, a2) -- Line: 113; upvalues: Config (val), Catalog (val); types: a1: table, a2: table
    local v1
    local trading = Config.trading

    if trading.maxItems < #a1.items then
        return false, (("At most %* items a side."):format(trading.maxItems))
    end

    local v2 = {}

    for i, j in a1.items do
        v1 = Catalog.get(j)

        if v2[j] then
            return false, "That's already in the trade."
        end

        v2[j] = true

        if v1 and Catalog.tradeable(v1) then
            if a2.Owned[j] == true then
                continue
            end

            return false, (("You don't own %* any more."):format(v1.name))
        end

        return false, "That can't be traded."
    end

    local coins = a1.coins

    if type(coins) == "number" and coins == coins and not (coins < 0) and coins % 1 == 0 then
        if trading.maxCoins < coins then
            return false, (("At most %* coins a side."):format(trading.maxCoins))
        end

        if a2.Coins < coins then
            return false, "Not enough coins."
        end

        return true, nil
    end

    return false, "That isn't a coin amount."
end

function u10.eligible(a1, a2) -- Line: 145; upvalues: Config (val); types: a1: number, a2: number
    local trading = Config.trading

    if not trading.enabled then
        return false, "Trading is off right now."
    end

    if a2 < trading.minAccountAgeDays then
        return false, (("Trading opens once an account is %* days old."):format(trading.minAccountAgeDays))
    end

    if not (a1 < trading.minGames) then
        return true, nil
    end

    local v1 = trading.minGames - a1

    return false,
        (("Play %* more game%* to unlock trading."):format(v1, if trading.minGames - a1 ~= 1 then "s" else ""))
end

function u10.change(a1, a2, a3, a4, a5)
    -- Line: 160
    -- upvalues: u10 (val)
    -- types: a1: table, a2: number, a3: string, a5: table
    local v1 = true

    if a1.phase ~= "offer" then
        v1 = a1.phase == "countdown"
    end

    if v1 and u10.isIn(a1, a2) then
        local v2, v3
        v1 = u10.offerOf(a1, a2)
        local v4 = {items = table.clone(v1.items), coins = v1.coins}

        if a3 == "add" then
            if type(a4) ~= "string" then
                return false, "That can't be traded."
            end

            if table.find(v4.items, a4) then
                return false, "That's already in the trade."
            end

            table.insert(v4.items, a4)

            v2, v3 = u10.validateOffer(v4, a5)

            if not v2 then
                return false, v3
            end

            a1.offers[tostring(a2)] = v4
            a1.ready = {}
            a1.confirmed = {}
            a1.phase = "offer"
            a1.confirmAt = 0
            a1.version = a1.version + 1

            return true, nil
        end

        if a3 == "remove" then
            if not (if type(a4) ~= "string" then nil else table.find(v4.items, a4)) then
                return false, "That isn't in the trade."
            end

            table.remove(v4.items, v1)

            v2, v3 = u10.validateOffer(v4, a5)

            if not v2 then
                return false, v3
            end

            a1.offers[tostring(a2)] = v4
            a1.ready = {}
            a1.confirmed = {}
            a1.phase = "offer"
            a1.confirmAt = 0
            a1.version = a1.version + 1

            return true, nil
        end

        if a3 ~= "coins" then
            return false, "Unknown change."
        end

        if type(a4) == "number" and a4 == a4 and not (a4 < 0) then
            v4.coins = math.floor(a4)
            v2, v3 = u10.validateOffer(v4, a5)

            if not v2 then
                return false, v3
            end

            a1.offers[tostring(a2)] = v4
            a1.ready = {}
            a1.confirmed = {}
            a1.phase = "offer"
            a1.confirmAt = 0
            a1.version = a1.version + 1

            return true, nil
        end

        return false, "That isn't a coin amount."
    end

    return false, "This trade can't change now."
end

function u10.setReady(a1, a2, a3, a4)
    -- Line: 197
    -- upvalues: u10 (val), Config (val)
    -- types: a1: table, a2: number, a3: boolean, a4: number
    local v1 = true

    if a1.phase ~= "offer" then
        v1 = a1.phase == "countdown"
    end

    if v1 and u10.isIn(a1, a2) then
        if not a3 then
            a1.ready = {}
            a1.confirmed = {}
            a1.phase = "offer"
            a1.confirmAt = 0
            a1.version = a1.version + 1

            return true, nil
        end

        v1 = u10.offerOf(a1, a1.a)
        local v2 = u10.offerOf(a1, a1.b)

        if #v1.items == 0
            and v1.coins == 0
            and #v2.items == 0
            and v2.coins == 0 then
            return false, "Put something in the trade first."
        end

        a1.ready[(tostring(a2))] = true
        a1.version = a1.version + 1

        if a1.ready[tostring(a1.a)] and a1.ready[tostring(a1.b)] then
            a1.phase = "countdown"
            a1.confirmAt = a4 + Config.trading.confirmSeconds
            a1.confirmed = {}
        end

        return true, nil
    end

    return false, "This trade can't change now."
end

function u10.canConfirm(a1, a2) -- Line: 219; types: a1: table, a2: number
    local v1 = false

    if a1.phase == "countdown" then
        v1 = false

        if a1.ready[tostring(a1.a)] == true then
            v1 = false

            if a1.ready[tostring(a1.b)] == true then
                v1 = a1.confirmAt <= a2
            end
        end
    end

    return v1
end

function u10.confirm(a1, a2, a3) -- Line: 224; upvalues: u10 (val); types: a1: table, a2: number, a3: number
    if not u10.isIn(a1, a2) then
        return false, "This isn't your trade."
    end

    if not u10.canConfirm(a1, a3) then
        return false, "Both have to be ready first."
    end

    a1.confirmed[(tostring(a2))] = true
    a1.version = a1.version + 1

    if a1.confirmed[tostring(a1.a)] and a1.confirmed[tostring(a1.b)] then
        a1.phase = "executing"
    end

    return true, nil
end

function u10.cancel(a1, a2) -- Line: 239; types: a1: table, a2: string?
    if a1.phase ~= "done" then
        a1.phase = "cancelled"
        a1.why = a2
        a1.version = a1.version + 1
    end
end

local function copyOffer(a1) -- Line: 247; types: a1: table
    return {items = table.clone(a1.items), coins = a1.coins}
end

function u10.record(a1) -- Line: 251; upvalues: u10 (val); types: a1: table
    local v1 = {id = a1.id, a = a1.a, b = a1.b}
    local v2 = u10.offerOf(a1, a1.a)
    v1.aGives = {items = table.clone(v2.items), coins = v2.coins}
    v2 = u10.offerOf(a1, a1.b)
    v1.bGives = {items = table.clone(v2.items), coins = v2.coins}

    return v1
end

function u10.sideOf(a1, a2) -- Line: 261; types: a1: table, a2: number
    if a2 == a1.a then
        return a1.aGives, a1.bGives
    end

    return a1.bGives, a1.aGives
end

function u10.applySide(a1, a2, a3, a4)
    -- Line: 271
    -- upvalues: Catalog (val), Config (val)
    -- types: a1: table, a2: string, a3: table, a4: table
    local v1

    if table.find(a1.TradeLog, a2) then
        return false
    end

    for i, j in a3.items do
        a1.Owned[j] = nil
        v1 = Catalog.get(j)

        if v1 and a1.Equipped[v1.slot] == j then
            a1.Equipped[v1.slot] = Catalog.DEFAULTS[v1.slot]
        end
    end

    a1.Coins = (math.max(0, a1.Coins - (math.max(0, a3.coins))))
        + math.max(0, a4.coins)

    for k, n in a4.items do
        if Catalog.get(n) then
            a1.Owned[n] = true
        end
    end

    table.insert(a1.TradeLog, a2)

    while true do
        if not (Config.trading.logSize < #a1.TradeLog) then
            break
        end

        table.remove(a1.TradeLog, 1)
    end

    return true
end

function u10.execute(a1, a2, a3) -- Line: 297; upvalues: u10 (val); types: a1: table, a2: table, a3: table
    local v1, v2 = u10.validateOffer(a3.aGives, a1)

    if not v1 then
        return false, v2
    end

    local v3, v4 = u10.validateOffer(a3.bGives, a2)

    if not v3 then
        return false, v4
    end

    u10.applySide(a1, a3.id, a3.aGives, a3.bGives)
    u10.applySide(a2, a3.id, a3.bGives, a3.aGives)

    return true, nil
end

function u10.view(a1, a2, a3) -- Line: 314; upvalues: u10 (val); types: a1: table, a2: number, a3: number
    local v1 = u10.partnerOf(a1, a2)
    local v2 = u10.offerOf(a1, a2)
    local v3 = u10.offerOf(a1, v1)

    return {
        id = a1.id,
        partner = v1,
        phase = a1.phase,
        version = a1.version,
        mine = {items = table.clone(v2.items), coins = v2.coins},
        theirs = {items = table.clone(v3.items), coins = v3.coins},
        myValue = u10.value(v2),
        theirValue = u10.value(v3),
        myReady = a1.ready[tostring(a2)] == true,
        theirReady = a1.ready[tostring(v1)] == true,
        myConfirm = a1.confirmed[tostring(a2)] == true,
        theirConfirm = a1.confirmed[tostring(v1)] == true,
        confirmIn = if a1.phase ~= "countdown" then nil else math.max(0, a1.confirmAt - a3),
        why = a1.why,
    }
end

function u10.balance(a1, a2) -- Line: 337; types: a1: number, a2: number
    if a1 <= 0 and a2 <= 0 then
        return "even", 1
    end

    local v1 = if not (a1 > 0) then (1 / 0) else a2 / a1

    if v1 >= 0.9 and v1 <= 1.1 then
        return "even", v1
    end

    return if not (v1 > 1) then "down" else "up", v1
end

return table.freeze(u10)