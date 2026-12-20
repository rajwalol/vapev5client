-- Script path: game:GetService("ReplicatedStorage").Shared.QuickCallouts
-- Decompile time: 6.18 ms

local Teams = require(script.Parent.Teams)
local u98 = {COOLDOWN = 10, FLAG = "ab-team-chat"}
u98.EXPIRES = DateTime.fromUniversalTime(2027, 5, 1).UnixTimestamp

local function choice(a1, a2, a3, a4, a5)
    -- Line: 12
    -- types: a1: string, a2: string, a3: string, a4: string, a5: string?
    return table.freeze({
        id = a1,
        text = a2,
        icon = a3,
        color = a4,
        target = a5,
    })
end

local v1 = table.freeze({id = "defend", text = "Defend the bed", icon = "icon3d_bed_red", color = "&c"})
local v2 = table.freeze({id = "bridge", text = "I'll bridge", icon = "icon3d_wool_red", color = "&a"})
local v3 = table.freeze({id = "incoming", text = "Incoming", icon = "ui_icon_bell", color = "&6"})
local u99 = table.freeze({id = "rush", text = "Rush", icon = "icon_sword_iron", color = "&6"})
u98.LIST = table.freeze({v1, u99, v2, v3})
u98.CHAT = table.freeze({v1, v2, v3, choice("attack", "Attack", "icon_sword_iron", "&6")})
local u76 = {}
local v4 = nil
local v5 = nil

for i, j in Teams.ALL, v4, v5 do
    v2 = string.lower(j.id)
    v1 = if v2 ~= "green" then if v2 ~= "aqua" then v2 else "light_blue" else "lime"

    table.insert(u76, (choice("attack_" .. v2, "Attack " .. j.id, "icon3d_wool_" .. v1, "&e", j.id)))
end

u98.TARGETS = table.freeze(u76)

function u98.get(a1, a2) -- Line: 30; upvalues: u98 (val), u99 (val), u76 (val); types: a2: boolean?
    if type(a1) == "string" and not (#a1 > 20) then
        for i, j in u98.LIST do
            if j.id == a1 then
                if a2 and j == u99 then
                    continue
                end

                return j
            end
        end

        if a2 then
            for k, n in u76 do
                if n.id == a1 then
                    return n
                end
            end
        end

        return nil
    end

    return nil
end

function u98.available(a1, a2) -- Line: 49; types: a1: number?, a2: number?
    local v1 = false

    if 1 < (a1 or 1) then
        v1 = 1 <= (a2 or 0)
    end

    return v1
end

function u98.swapKeys(a1, a2) -- Line: 54; types: a1: boolean, a2: table
    if a1 and a2.callouts == "G" then
        for i, j in a2 do
            if j == "B" then
                return false
            end
        end

        return true
    end

    return false
end

return table.freeze(u98)