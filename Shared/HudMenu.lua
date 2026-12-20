-- Script path: game:GetService("ReplicatedStorage").Shared.HudMenu
-- Decompile time: 10.73 ms

local u0 = {KEY = "h1_hud_menu", ARM = "test", CORNER = "corner"}
u0.ARMS = table.freeze({test = true, corner = true})

function u0.shows(a1) -- Line: 31; upvalues: u0 (val)
    local v1 = false

    if type(a1) == "string" then
        v1 = u0.ARMS[a1] == true
    end

    return v1
end

u0.BUTTONS = table.freeze({
    table.freeze({id = "inventory", label = "Inventory", action = "inventory", icon = "icon3d_chest"}),
    table.freeze({id = "menu", label = "Menu", action = "menu", icon = "glyph_menu"}),
})
u0.PLAYERS = table.freeze({id = "players", label = "Players", action = "players", icon = "face"})

function u0.buttons(a1) -- Line: 53; upvalues: u0 (val); types: a1: boolean
    local v1 = table.clone(u0.BUTTONS)

    if a1 then
        table.insert(v1, u0.PLAYERS)
    end

    return v1
end

function u0.applies(a1, a2, a3, a4) -- Line: 63; types: a4: string
    local v1 = false

    if type(a1) == "string" then
        v1 = false

        if a1 ~= "tutorial" then
            v1 = false

            if a1 ~= "practice" then
                v1 = false

                if a2 ~= true then
                    v1 = a3 ~= a4
                end
            end
        end
    end

    return v1
end

u0.MENUS = table.freeze({inventory = true, menu = true, players = true})
u0.INPUTS = table.freeze({key = true, click = true, tap = true, pad = true})
u0.MAX_EVENTS = 80

function u0.inputOf(a1) -- Line: 78; types: a1: string
    if a1 == "Touch" then
        return "tap"
    end

    if string.sub(a1, 1, 5) == "Mouse" then
        return "click"
    end

    if string.sub(a1, 1, 7) == "Gamepad" then
        return "pad"
    end

    return "key"
end

function u0.teamState(a1, a2) -- Line: 94; types: a1: boolean, a2: boolean
    if a2 then
        return "out"
    end

    if a1 then
        return "alive"
    end

    return "broken"
end

function u0.leftCount(a1) -- Line: 102; types: a1: number
    return (math.ceil(a1 / 2))
end

function u0.tagOf(a1, a2) -- Line: 109; types: a1: boolean, a2: string
    if a2 == "out" then
        return "out"
    end

    if a2 == "respawn" then
        return "respawn"
    end

    if a1 then
        return "you"
    end

    return "none"
end

function u0.eventParts(a1) -- Line: 122; types: a1: string
    local v1, v2 = string.match(a1, "^(.-) in (%d+:%d%d)$")
    local v3 = v1 or a1

    return v3, v2,
        if not string.find(v3, "Diamond", 1, true) then
            if not string.find(v3, "Emerald", 1, true) then nil else "icon_emerald"
        else
            "icon_diamond"
end

return u0