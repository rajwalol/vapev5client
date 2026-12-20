-- Script path: game:GetService("ReplicatedStorage").Shared.PaidRandom
-- Decompile time: 2.93 ms

local u0 = {
    ATTRIBUTE = "PaidRandomRestricted",
    TRADING_ATTRIBUTE = "PaidItemTradingRestricted",
    TRADING_RESTRICTED_MESSAGE = "Item trading isn't available in your region.",
}

function u0.isRestricted(a1) -- Line: 16
    return a1 ~= false
end

function u0.restricted(a1) -- Line: 20; upvalues: u0 (val); types: a1: userdata
    return u0.isRestricted(a1:GetAttribute(u0.ATTRIBUTE))
end

function u0.isTradingRestricted(a1) -- Line: 24
    return a1 ~= false
end

function u0.tradingRestricted(a1) -- Line: 28; upvalues: u0 (val); types: a1: userdata
    return u0.isTradingRestricted(a1:GetAttribute(u0.TRADING_ATTRIBUTE))
end

return u0