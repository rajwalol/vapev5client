-- Script path: game:GetService("ReplicatedStorage").Shared.KitGoal
-- Decompile time: 3.09 ms

local u0 = {MATCHES = 30}
u0.OPTIONS = table.freeze({"kit_archer", "kit_builder", "kit_trapper"})

function u0.eligible(a1) -- Line: 7; upvalues: u0 (val); types: a1: string
    return table.find(u0.OPTIONS, a1) ~= nil
end

function u0.current(a1) -- Line: 14; upvalues: u0 (val); types: a1: table
    local KitGoal = a1.KitGoal

    if a1.KitGoalClaimed then
        return KitGoal
    end

    if u0.eligible(KitGoal) and not a1.Owned[KitGoal] then
        return KitGoal
    end

    return ""
end

function u0.lock(a1, a2) -- Line: 19; upvalues: u0 (val); types: a1: table, a2: string
    if not a1.KitGoalClaimed
        and u0.current(a1) == ""
        and not a1.Owned[a2]
        and u0.eligible(a2) then
        a1.KitGoal = a2
        return true
    end

    return false
end

function u0.finish(a1) -- Line: 28; upvalues: u0 (val); types: a1: table
    if not a1.KitGoalClaimed and u0.current(a1) ~= "" then
        a1.KitGoalMatches = a1.KitGoalMatches + 1

        if a1.KitGoalMatches < u0.MATCHES then
            return nil
        end

        a1.KitGoalClaimed = true

        return a1.KitGoal
    end

    return nil
end

return table.freeze(u0)