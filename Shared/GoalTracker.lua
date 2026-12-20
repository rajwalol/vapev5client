-- Script path: game:GetService("ReplicatedStorage").Shared.GoalTracker
-- Decompile time: 22.60 ms

local Catalog = require(script.Parent.Catalog)
local Mastery = require(script.Parent.Mastery)
local Progress = require(script.Parent.Progress)

return table.freeze({
    resolve = function(a1, a2, a3) -- Line: 24; upvalues: Catalog (val), Progress (val), Mastery (val)
        if a1 and a2 then
            local v1, v2, v3, v4

            if a1.kind ~= "kit" and a1.kind ~= "cosmetic" then
                local v5

                if a1.kind == "mastery" then
                    local xp
                    v1 = Mastery.get(a1.id)

                    if not v1 then
                        return nil
                    end

                    v2 = if not a3 then
                        nil
                    else
                        if not a3.tracks then nil else a3.tracks[v1.id]
                    v3, v4 = Mastery.tierOf(if not v2 then 0 else v2.xp)

                    if not v4 then
                        return {
                            kind = "mastery",
                            subtitle = "Master Tier Complete!",
                            unit = "XP",
                            percent = 1,
                            done = true,
                            id = v1.id,
                            title = ("%* Mastery"):format(v1.name),
                            current = Mastery.MAX_XP,
                            target = Mastery.MAX_XP,
                            icon = v1.icon,
                        }
                    end

                    v2 = math.max(0, v4.xp - xp)

                    return {
                        kind = "mastery",
                        unit = "XP",
                        done = false,
                        id = v1.id,
                        title = ("%* -> %*"):format(v1.name, v4.name),
                        subtitle = ("%* Mastery XP left (Tier %*/5)"):format(Progress.comma(v2), v3 + 1),
                        current = xp,
                        target = v4.xp,
                        percent = math.clamp(xp / math.max(1, v4.xp), 0, 1),
                        icon = v1.icon,
                    }
                end

                if a1.kind == "pass" then
                    local premium
                    v1 = math.clamp(tonumber(a1.id) or #Progress.PASS, 1, #Progress.PASS)
                    v2 = Progress.passTierTotal(v1)
                    v5 = math.min(v2, a2.passXP)
                    v3 = math.max(0, v2 - a2.passXP)
                    v4 = Progress.PASS[v1]
                    v4 = Progress.rewardHeadline(if not a2.premium then v4.free else v4.premium)

                    return {
                        kind = "pass",
                        unit = "XP",
                        id = tostring(v1),
                        title = ("Pass Tier %*: %*"):format(v1, v4.name),
                        subtitle = if v3 ~= 0 then
                            ("%* Pass XP to go"):format((Progress.comma(v3)))
                        else
                            "Unlocked! Claim in Pass",
                        current = v5,
                        target = v2,
                        percent = math.clamp(v5 / math.max(1, v2), 0, 1),
                        icon = Progress.rewardIcon(premium),
                        done = v3 == 0,
                    }
                end

                if a1.kind ~= "badge" then
                    return nil
                end

                v1 = Progress.badge(a1.id)

                if not v1 then
                    return nil
                end

                v2 = a2.badges[v1.id] or 0
                v5 = Progress.badgeTierReached(v1, v2)
                v3 = v1.tiers[math.min(#v1.tiers, v5 + 1)]
                v4 = #v1.tiers <= v5
                v5 = math.max(0, v3.goal - v2)

                return {
                    kind = "badge",
                    unit = "",
                    id = v1.id,
                    title = ("%* Tier %*"):format(v1.name, v3.tier),
                    subtitle = if not v4 then
                        ("%* more to Tier %*"):format(Progress.comma(v5), v3.tier)
                    else
                        "Max tier complete!",
                    current = math.min(v3.goal, v2),
                    target = v3.goal,
                    percent = math.clamp(v2 / math.max(1, v3.goal), 0, 1),
                    icon = v1.icon,
                    done = v4,
                }
            end

            v1 = Catalog.get(a1.id)

            if not v1 then
                return nil
            end

            v2 = a2.owned[v1.id] == true
            local coins = Catalog.coinPrice(v1, a2.saleDay) or v1.coins or 0

            if coins <= 0 then
                return nil
            end

            v3 = if not v2 then math.min(coins, a2.coins) else coins
            v4 = math.max(0, coins - a2.coins)

            return {
                unit = "coins",
                kind = a1.kind,
                id = v1.id,
                title = v1.name,
                subtitle = if not v2 then
                    ("%* coins to go"):format((Progress.comma(v4)))
                else
                    "Owned! Ready to equip",
                current = v3,
                target = coins,
                percent = math.clamp(v3 / math.max(1, coins), 0, 1),
                icon = v1.icon,
                done = v2 or coins <= a2.coins,
            }
        end

        return nil
    end,
})