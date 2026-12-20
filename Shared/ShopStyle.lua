-- Script path: game:GetService("ReplicatedStorage").Shared.ShopStyle
-- Decompile time: 10.21 ms

local u0 = {KEY = "s1_shop_style"}
u0.STYLES = table.freeze({"a", "b", "c"})
local u10 = table.freeze({tutorial = true, tutorial_short = true, tutorial_micro = true})

function u0.eligible(a1) -- Line: 30; upvalues: u10 (val); types: a1: table
    if type(a1.mode) == "string"
        and a1.mode ~= "tutorial"
        and a1.mode ~= "practice"
        and a1.pvp ~= true
        and a1.showcase ~= true then
        local v1 = false

        if a1.action ~= true then
            local v2 = false

            if a1.list ~= nil then
                v2 = u10[a1.list] == true
            end

            v1 = not v2
        end

        return v1
    end

    return false
end

function u0.styleFor(a1, a2) -- Line: 44; upvalues: u0 (val); types: a1: string?, a2: boolean
    if a2 and a1 and table.find(u0.STYLES, a1) then
        return a1
    end

    return "control"
end

function u0.shown(a1, a2) -- Line: 52; upvalues: u0 (val); types: a1: string?, a2: table
    return u0.styleFor(a1, u0.eligible(a2))
end

function u0.canDouble(a1, a2) -- Line: 59; types: a1: string, a2: number?
    local v1 = false

    if a1 == "item" then
        v1 = 1 < (a2 or 1)
    end

    return v1
end

function u0.shortfall(a1, a2) -- Line: 64; types: a1: number, a2: number
    return (math.max(0, a2 - a1))
end

function u0.progress(a1, a2) -- Line: 69; types: a1: number, a2: number
    if a2 <= 0 then
        return 1
    end

    return (math.clamp(a1 / a2, 0, 1))
end

function u0.leftAfter(a1, a2) -- Line: 77; types: a1: number, a2: number
    return (math.max(0, a1 - a2))
end

function u0.buyCount(a1, a2, a3) -- Line: 83; types: a1: number, a2: number, a3: number
    if not (a3 <= 1) and not (a2 <= 0) then
        return (math.max(1, (math.min(a3, a1 // a2))))
    end

    return 1
end

local u19 = {iron = "iron", gold = "gold", diamond = "diamond", emerald = "emerald"}

function u0.amount(a1, a2) -- Line: 92; upvalues: u19 (val); types: a1: number, a2: string
    local v1 = u19[a2] or a2

    if a2 == "diamond" then
        if a1 ~= 1 then
            v1 = v1 .. "s"
        end
    elseif a2 == "emerald" and a1 ~= 1 then
        v1 = v1 .. "s"
    end

    return (("%* %*"):format(a1, v1))
end

function u0.bubble(a1, a2, a3, a4, a5)
    -- Line: 102
    -- upvalues: u0 (val)
    -- types: a1: string, a2: number, a3: number, a4: string, a5: string?
    if a5 == "MAXED OUT!" then
        return "", a1, " is as good as it gets."
    end

    if a5 then
        return "You already have ", a1, "."
    end

    local v1 = u0.shortfall(a2, a3)

    if v1 > 0 then
        return "Bring me ", (string.gsub(u0.amount(v1, a4), "^(%d+) ", "%1 more ")), " for that one."
    end

    return "Good pick! ", a1, " it is."
end

function u0.greeting() -- Line: 123
    return "Welcome! ", "What'll it be", "?"
end

local u23 = {
    iron = "Iron comes from your island's forge",
    gold = "Gold comes from your island's forge",
    diamond = "Diamonds spawn out on the map",
    emerald = "Emeralds spawn out on the map",
}

function u0.hint(a1) -- Line: 134; upvalues: u23 (val); types: a1: string
    return u23[a1] or "Collect it at the generators"
end

function u0.pages(a1, a2) -- Line: 139; types: a1: number, a2: number
    if not (a2 <= 0) and not (a1 <= a2 + 1) then
        return (math.ceil(a1 / a2 - 0.01))
    end

    return 1
end

function u0.page(a1, a2, a3) -- Line: 146; upvalues: u0 (val); types: a1: number, a2: number, a3: number
    local v1 = u0.pages(a2, a3)

    if v1 <= 1 then
        return 1
    end

    return (math.clamp(math.floor(a1 / (a2 - a3) * (v1 - 1) + 0.5) + 1, 1, v1))
end

u0.PHONE_H = 500
u0.PHONE_TOUCH_H = 620
u0.PHONE_DESIGN_H = 390

function u0.isPhone(a1, a2) -- Line: 162; upvalues: u0 (val); types: a1: userdata, a2: boolean?
    local Y = a1.Y
    local PHONE_TOUCH_H = if not a2 then u0.PHONE_H else u0.PHONE_TOUCH_H

    return Y <= PHONE_TOUCH_H
end

function u0.unit(a1, a2, a3) -- Line: 168; upvalues: u0 (val); types: a1: userdata, a2: number, a3: boolean?
    if u0.isPhone(a1, a3) then
        return a1.Y / u0.PHONE_DESIGN_H
    end

    return a2
end

return u0