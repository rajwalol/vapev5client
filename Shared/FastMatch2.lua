-- Script path: game:GetService("ReplicatedStorage").Shared.FastMatch2
-- Decompile time: 2.41 ms

local u0 = {KEY = "f1_fast_m2", FLAG = "ab-f1-fast-m2", TARGET_GAMES = 1}
u0.TEAMS = table.freeze({"Red", "Blue", "Green", "Yellow"})
u0.BOT_DECAY_AT = 240

function u0.isEligible(a1, a2, a3, a4) -- Line: 15; upvalues: u0 (val)
    local v1 = false

    if a1 == u0.TARGET_GAMES then
        if a2 == "solo" then
            v1 = false

            if a3 == 1 then
                v1 = a4 == true
            end
        else
            v1 = false

            if a2 == "quick" then
                v1 = false

                if a3 == 1 then
                    v1 = a4 == true
                end
            end
        end
    end

    return v1
end

function u0.shouldUse(a1, a2, a3, a4, a5) -- Line: 23; upvalues: u0 (val)
    return u0.isEligible(a1, a3, a4, a5) and a2 == "test"
end

return table.freeze(u0)