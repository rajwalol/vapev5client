-- Script path: game:GetService("ReplicatedStorage").Shared.TradeMarketAb
-- Decompile time: 1.62 ms

local u0 = {TRADE_KEY = "x1_trading", MARKET_KEY = "x2_market", LISTED_ATTRIBUTE = "MarketListed"}

function u0.tradeOn(a1, a2) -- Line: 27; types: a1: string?, a2: boolean?
    local v1 = false

    if a1 == "test" then
        v1 = a2 ~= true
    end

    return v1
end

function u0.marketOn(a1, a2) -- Line: 32; types: a1: string?, a2: boolean?
    local v1 = false

    if a1 == "test" then
        v1 = a2 ~= true
    end

    return v1
end

function u0.marketAccess(a1, a2, a3) -- Line: 38; upvalues: u0 (val); types: a1: string?, a2: number?, a3: boolean?
    if u0.marketOn(a1, a3) then
        return "full"
    end

    if type(a2) == "number" and a2 > 0 then
        return "mine"
    end

    return "none"
end

function u0.marketAllows(a1, a2) -- Line: 49; types: a1: string, a2: string
    if a1 == "full" then
        return true
    end

    if a1 ~= "mine" then
        return false
    end

    local v1 = true

    if a2 ~= "mine" then
        v1 = a2 == "cancel"
    end

    return v1
end

u0.TRADE_OFF = "Trading isn't open for you yet."
u0.GIFT_OFF = "Gifting isn't open for you yet."
u0.MARKET_OFF = "The market isn't open for you yet."

return u0