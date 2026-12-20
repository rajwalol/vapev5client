-- Script path: game:GetService("ReplicatedStorage").Shared.WinBoostOffer
-- Decompile time: 5.90 ms

local Config = require(script.Parent.Config)
local u5 = {VIP_KEY = "win_vip"}

function u5.vipQualifies(a1, a2, a3, a4) -- Line: 29; upvalues: Config (val); types: a3: string?, a4: boolean
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.won == true then
            v1 = false

            if a1.counted ~= false then
                v1 = false

                if a1.mode ~= "tutorial" then
                    v1 = false

                    if a1.journeyStep ~= Config.vipTrial.afterGames then
                        v1 = false

                        if a1.victoryMaps == nil then
                            v1 = not a4

                            if v1 then
                                v1 = false

                                if a3 ~= nil then
                                    v1 = false

                                    if a2 ~= nil then
                                        v1 = false

                                        if a2.matchId == a3 then
                                            v1 = false

                                            if 0 < a2.paid then
                                                v1 = a2.paid < a2.withVip
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

u5.KEY = "m7_win_boost_offer"
u5.ARM = "test"
u5.ATTRIBUTE = "WinBoostOffered"
u5.SOURCE = "win_boost_offer"
u5.PRODUCT = "coinBoost30m"

function u5.boostActive(a1, a2) -- Line: 54; types: a2: number
    local v1 = false

    if type(a1) == "number" then
        v1 = a2 < a1
    end

    return v1
end

function u5.qualifies(a1, a2, a3, a4) -- Line: 58; types: a1: boolean, a2: boolean, a3: boolean, a4: boolean
    local v1 = false

    if a1 == true then
        v1 = false

        if a2 == true then
            v1 = not a3 and not a4
        end
    end

    return v1
end

function u5.shows(a1, a2) -- Line: 62; upvalues: u5 (val); types: a1: string?, a2: boolean
    local v1 = false

    if a1 == u5.ARM then
        v1 = a2 == true
    end

    return v1
end

function u5.multiplier() -- Line: 67; upvalues: Config (val)
    return Config.products.coinBoost30m.multiplier
end

function u5.doubled(a1) -- Line: 71; upvalues: u5 (val); types: a1: number
    return (math.floor((math.max(0, a1)) * (u5.multiplier())))
end

function u5.earnedLine(a1) -- Line: 75; upvalues: u5 (val); types: a1: number
    local v1 = math.max(0, (math.floor(a1)))
    return (("&7You earned &e%* coins &7- with %*x: &a%*"):format(v1, u5.multiplier(), (u5.doubled(v1))))
end

function u5.earnedLines(a1) -- Line: 80; upvalues: u5 (val); types: a1: number
    local v1 = math.max(0, (math.floor(a1)))
    return {
        ("&7You earned &e%* coins"):format(v1),
        (("&7With %*x: &a%* coins"):format(u5.multiplier(), (u5.doubled(v1)))),
    }
end

function u5.resumed(a1, a2, a3) -- Line: 90; types: a1: number, a2: number?, a3: number
    if a2 and not (a3 <= a2) then
        return a1 + (a3 - a2)
    end

    return a1
end

return u5