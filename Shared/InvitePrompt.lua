-- Script path: game:GetService("ReplicatedStorage").Shared.InvitePrompt
-- Decompile time: 3.28 ms

local Config = require(script.Parent.Config)
local u5 = {KEY = "invite_prompt"}

function u5.shouldExpose(a1, a2) -- Line: 14; types: a1: boolean, a2: boolean
    local v1 = false

    if a1 == true then
        v1 = not a2
    end

    return v1
end

function u5.shouldShow(a1, a2, a3) -- Line: 19; upvalues: u5 (val); types: a1: string?, a2: boolean, a3: boolean
    local v1 = false

    if a1 == "test" then
        v1 = u5.shouldExpose(a2, a3)
    end

    return v1
end

function u5.label(a1) -- Line: 24; upvalues: Config (val); types: a1: boolean?
    local inviterCoins = Config.friends.inviterCoins
    local v1 = math.floor(Config.friends.friendBonus * 100 + 0.5)

    if a1 == true then
        return (("INVITE FRIENDS (+%*c & +%*%%!)"):format(inviterCoins, v1))
    end

    return (("INVITE FRIENDS (+%* COINS & +%*%% BONUS!)"):format(inviterCoins, v1))
end

return u5