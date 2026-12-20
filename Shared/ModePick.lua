-- Script path: game:GetService("ReplicatedStorage").Shared.ModePick
-- Decompile time: 1.56 ms

local u0 = {QUICK = "quick", SOLO = "solo"}

function u0.padMode(a1, a2, a3, a4)
    -- Line: 14
    -- upvalues: u0 (val)
    -- types: a1: string, a2: boolean, a3: boolean, a4: boolean
    if a1 == "bridge_1v1" and not a2 then
        return "bridge_2v2"
    end

    if a1 == u0.SOLO and a2 and not a3 and a4 then
        return u0.QUICK
    end

    return a1
end

function u0.offerMode(a1, a2) -- Line: 26; upvalues: u0 (val); types: a2: function
    if type(a1) == "string" and a1 ~= "" and a2(a1) then
        return a1
    end

    return u0.SOLO
end

return table.freeze(u0)