-- Script path: game:GetService("ReplicatedStorage").Shared.ChatText
-- Decompile time: 8.27 ms

local McText = require(script.Parent.McText)
local Prestige = require(script.Parent.Prestige)
local u10 = {MAX_LENGTH = 200}

function u10.clean(a1) -- Line: 29; upvalues: u10 (val); types: a1: string
    local v1 = string.match(string.gsub(a1, "%c", " "), "^%s*(.-)%s*$") or ""
    local success, err = pcall(utf8.len, v1)

    if success and typeof(err) == "number" and u10.MAX_LENGTH < err then
        local v2 = utf8.offset(v1, u10.MAX_LENGTH + 1)

        if v2 then
            return (string.sub(v1, 1, v2 - 1))
        end

        return v1
    end

    if not success or err == nil then
        v1 = string.sub(v1, 1, u10.MAX_LENGTH)
    end

    return v1
end

local u13 = {
    lt = "<",
    gt = ">",
    quot = "\"",
    apos = "'",
    amp = "&",
}

function u10.unescape(a1) -- Line: 49; upvalues: u13 (val); types: a1: string
    return (string.gsub(
        string.gsub(a1, "<[^>]*>", ""),
        "&(%a+);",
        function(a1) -- Line: 52; upvalues: u13 (upval); types: a1: string
            return u13[a1]
        end
    ))
end

u10.VIP_BADGE = "&6&l[VIP]"
u10.MVP_BADGE = "&b&l[MVP]"
u10.VIP_COLOR = Color3.fromRGB(255, 170, 0)
u10.MVP_COLOR = Color3.fromRGB(85, 255, 255)

function u10.line(a1, a2, a3, a4, a5, a6)
    -- Line: 63
    -- upvalues: Prestige (val), McText (val)
    -- types: a1: string, a2: string, a3: number?, a4: string?, a5: string?, a6: string?
    local v1 = Prestige.chatTag(a3)
    local v2 = if not a5 then "" else if a5 == "" then "" else " " .. a5
    local v3 = if not a6 then "" else if a6 == "" then "" else " " .. a6
    local v4 = if not a4 then "" else if a4 == "" then "" else " " .. a4

    return (("%*%*%* &f%*%*&7: &f%*"):format(v1, v2, v3, McText.literal(a1), v4, (McText.literal(a2))))
end

function u10.badge(a1, a2) -- Line: 78; upvalues: u10 (val); types: a1: boolean, a2: boolean?
    if a2 then
        return u10.MVP_BADGE
    end

    if a1 then
        return u10.VIP_BADGE
    end

    return nil
end

function u10.mark(a1, a2) -- Line: 85; upvalues: u10 (val); types: a1: boolean, a2: boolean?
    if a2 then
        return "[MVP]", u10.MVP_COLOR
    end

    if a1 then
        return "[VIP]", u10.VIP_COLOR
    end

    return nil, nil
end

function u10.command(a1) -- Line: 94; types: a1: string
    if string.sub(a1, 1, 1) ~= "/" then
        return nil, {}
    end

    local v1 = {}

    for i in string.gmatch(string.sub(a1, 2), "%S+") do
        table.insert(v1, i)
    end

    local v2 = table.remove(v1, 1)

    return if not v2 then "" else string.lower(v2), v1
end

return u10