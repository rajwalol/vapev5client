-- Script path: game:GetService("ReplicatedStorage").Shared.Village
-- Decompile time: 6.14 ms

local KitWheel = require(script.Parent.KitWheel)
local Progress = require(script.Parent.Progress)

return {
    KEEPERS = table.freeze({
        shop = {
            name = "Pip",
            sign = "SHOP",
            title = "Shop",
            skin = "shopkeeper",
            color = Color3.fromRGB(125, 255, 164),
        },
        daily = {
            name = "Holly",
            sign = "DAILY",
            title = "Daily Rewards",
            skin = "snowfairy",
            color = Color3.fromRGB(255, 215, 94),
        },
        pass = {
            name = "Pine",
            sign = "PASS",
            title = "Season Pass",
            skin = "goldking",
            color = Color3.fromRGB(222, 167, 255),
        },
        crates = {
            name = "Frost",
            sign = "CRATES",
            title = "Crates",
            skin = "frostyclaus",
            color = Color3.fromRGB(110, 235, 255),
        },
    }),
    greeting = function(a1, a2, a3) -- Line: 42; upvalues: KitWheel (val), Progress (val); types: a1: string, a3: table
        local v1, v2

        if a1 == "shop" then
            return "See today's picks!", false
        end

        if not a2 then
            return "Welcome to Frost Fair!", false
        end

        if a1 == "kitwheel" then
            v1 = math.floor((workspace:GetServerTimeNow()) / 86400)

            if KitWheel.prize(a2, v1) ~= "" then
                return "See today's kit", false
            end

            if a2.kitWheel and #KitWheel.display(a2, v1) ~= 0 then
                return "Free spin today!", false
            end

            return "View kits", false
        end

        if a1 == "daily" then
            local daily = a2.daily

            if daily.claimed then
                return (("Day %* tomorrow!"):format((Progress.tomorrowDaily(daily.day)))), false
            end

            return (("Day %* is ready!"):format(daily.day)), true
        end

        if a1 ~= "crates" then
            if a1 == "pass" then
                local v3, v4
                v1, v3, v4 = Progress.passOverflowEarned(a2.passXP)
                local v5 = #Progress.passReady(a2.passXP, a2.passClaimed, a2.premium)

                if not (v5 > 0) and not ((a2.passOverflowClaimed or 0) < v1) then
                    local v6
                    v5, v6, v2 = Progress.passTier(a2.passXP)

                    if v5 == #Progress.PASS then
                        return (("%* XP to a bonus!"):format(v4 - v3)), false
                    end

                    return (("%* XP to tier %*!"):format(v2 - v6, v5 + 1)), false
                end

                return "Pass reward ready!", true
            end

            return "Happy holidays!", false
        end

        if 0 < a3.keys then
            return if a3.keys ~= 1 then ("%* keys to use!"):format(a3.keys) else "You have a key!", true
        end

        if 0 < a3.ready then
            return "Win reward ready!", true
        end

        for i, j in Progress.CRATES do
            v2 = j.wins - a2.crates.wins

            if v2 > 0 then
                return if v2 ~= 1 then ("%* wins to a reward!"):format(v2) else "One win to a reward!", false
            end
        end

        return "All rewards claimed!", false
    end,
}