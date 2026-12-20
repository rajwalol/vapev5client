-- Script path: game:GetService("ReplicatedStorage").Shared.FirstRescue
-- Decompile time: 3.35 ms

local u0 = {KEY = "rescue_first", ATTR = "FirstRescueStep"}
u0.INDEX = table.freeze({forge = 1, shop = 2, bridge = 3})
u0.VISIT_AT = 60
u0.STOP_AT = 90

function u0.step(a1) -- Line: 22; upvalues: u0 (val); types: a1: table
    if not (u0.VISIT_AT <= a1.seconds)
        and not a1.placed
        and not a1.fought
        and not a1.away then
        if 0 < a1.wool then
            local seconds_2 = a1.seconds

            if (if not a1.boughtWool then 25 else 40) <= seconds_2 then
                return "bridge"
            end

            return nil
        end

        if a1.cost <= a1.iron then
            if 25 <= a1.seconds then
                return "shop"
            end

            return nil
        end

        if 15 <= a1.seconds then
            return "forge"
        end

        return nil
    end

    return nil
end

function u0.progressed(a1, a2) -- Line: 34; types: a1: string, a2: table
    if a1 == "forge" then
        return a2.cost <= a2.iron
    end

    if a1 == "shop" then
        return 0 < a2.wool
    end

    if a1 == "bridge" then
        return a2.placed
    end

    local fought = false

    if a1 == "visit" then
        fought = a2.fought
    end

    return fought
end

return table.freeze(u0)