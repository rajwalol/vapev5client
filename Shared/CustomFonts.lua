-- Script path: game:GetService("ReplicatedStorage").Shared.CustomFonts
-- Decompile time: 77.40 ms

local BungeeRegular = require(script.BungeeRegular)
local u4 = {ACTIVE = BungeeRegular, BUNGEE = BungeeRegular}
local u5 = {
    lt = "<",
    gt = ">",
    amp = "&",
    quot = "\"",
    apos = "'",
}

local function parseHexOrRgb(a1) -- Line: 50; types: a1: string
    local v1 = string.match(a1, "^#?(%x%x%x%x%x%x)$")

    if v1 then
        return Color3.fromHex(v1)
    end

    local v2, v3, v4 = string.match(a1, "^rgb%(%s*(%d+)%s*,%s*(%d+)%s*,%s*(%d+)%s*%)$")

    if v2 and v3 and v4 then
        return Color3.fromRGB(tonumber(v2) or 255, tonumber(v3) or 255, tonumber(v4) or 255)
    end

    return nil
end

local function appendPlain(a1, a2, a3, a4) -- Line: 62; types: a1: table, a2: string, a3: userdata?, a4: boolean
    local v1, v2, v3

    if #a2 == 0 then
        return
    end

    if a4 then
        a2 = string.upper(a2)
    end

    if utf8.len(a2) then
        v1, v2 = a1, a3

        for k, n in utf8.codes(a2) do
            if n == 9 then
                for m = 1, 4 do
                    table.insert(
                        v1,
                        {cp = 32, color = v2}
                    )
                end
            elseif n ~= 13 then
                table.insert(
                    v1,
                    {cp = n, color = v2}
                )
            end
        end

        return
    end

    local v4 = #a2
    v1, v2 = a1, a3

    for i = 1, v4 do
        v3 = string.byte(a2, i)

        if v3 == 9 then
            for j = 1, 4 do
                table.insert(
                    v1,
                    {cp = 32, color = v2}
                )
            end
        elseif v3 ~= 13 then
            table.insert(
                v1,
                {cp = v3, color = v2}
            )
        end
    end
end

local function parseChars(a1, a2)
    -- Line: 93
    -- upvalues: appendPlain (val), u5 (val), parseHexOrRgb (val)
    -- types: a1: string, a2: boolean
    local v1, v2, v3, v4, v5
    local u190 = {}

    if #a1 == 0 then
        return u190
    end

    if not a2 then
        appendPlain(u190, a1, nil, false)
        return u190
    end

    local v6 = {}
    local u158 = nil
    local u162 = 0

    local function pushPlain(a1)
        -- Line: 105
        -- upvalues: u5 (upval), appendPlain (upval), u190 (val), u158 (ref), u162 (ref)
        -- types: a1: string
        if #a1 == 0 then
            return
        end

        if string.find(a1, "&", 1, true) then
            a1 = string.gsub(a1, "&(%a+);", u5)
        end

        local v1 = appendPlain
        local v2 = u162 > 0

        v1(u190, a1, u158, v2)
    end

    local v7 = 1
    local v8 = #a1
    local v9 = a1

    while v7 <= v8 do
        v5 = string.find(v9, "<", v7, true)
        v1 = v5 and string.find(v9, ">", v5, true)

        if v5 and v1 then
            if v7 < v5 then
                pushPlain((string.sub(v9, v7, v5 - 1)))
            end

            v2 = string.sub(v9, v5 + 1, v1 - 1)
            v5 = string.byte(v2, 1) == 47
            v3 = string.lower(string.match(v2, "^/?%s*(%a+)") or "")

            if v3 ~= "font" then
                if v3 == "uppercase" or v3 == "uc" or v3 == "smallcaps" or v3 == "sc" then
                    u162 = math.max(0, u162 + (if not v5 then 1 else -1))
                elseif v3 == "br" then
                    table.insert(
                        u190,
                        {cp = 10}
                    )
                end
            elseif not v5 then
                v4 = string.match(v2, "color%s*=%s*\"([^\"]*)\"")
                    or string.match(v2, "color%s*=%s*'([^']*)'")
                v4 = (if not v4 then nil else parseHexOrRgb(v4)) or u158

                table.insert(v6, v4)

                u158 = v4
            else
                if #v6 > 0 then
                    table.remove(v6)
                end

                u158 = v6[#v6]
            end

            v7 = v1 + 1
            continue
        end

        pushPlain((string.sub(v9, v7)))
        break
    end

    return u190
end

function u4.supports(a1, a2, a3) -- Line: 154; upvalues: parseChars (val); types: a2: string, a3: boolean?
    if #a2 == 0 then
        return true
    end

    for i, j in (parseChars(a2, a3 == true)) do
        if j.cp ~= 10 and j.cp ~= 32 and a1.glyphs[j.cp] == nil then
            return false
        end
    end

    return true
end

local function kernOf(a1, a2, a3) -- Line: 168; types: a2: number?, a3: number
    if a2 and a2 ~= 32 and a2 ~= 10 and a3 ~= 32 and a3 ~= 10 then
        if not (a2 > 126) and not (a3 > 126) then
            return a1.kerning[string.char(a2, a3)] or 0
        end

        return 0
    end

    return 0
end

local function layoutLineChars(a1, a2, a3) -- Line: 179; types: a2: table, a3: number
    local cp, v1
    local glyphs = a1.glyphs
    local v2 = {}
    local v3 = 0
    local cp_2 = nil
    local v4 = nil
    local v5 = nil
    local v6, v7 = a1, a3

    for i, j in a2, v4, v5 do
        v1 = glyphs[j.cp]

        if not v1 then
            v3 = v3 + v6.fallbackAdv * v7
            cp_2 = nil
        else
            cp = j.cp
            v3 = v3
                + (cp_2
                    and not (cp_2 == 32)
                        and not (cp_2 == 10)
                            and not (cp == 32)
                                and cp ~= 10
                                    and not (cp_2 > 126)
                                        and not (cp > 126)
                                            and v6.kerning[string.char(cp_2, cp)]
                    or 0)
                    * v7

            if 0 < v1.w and 0 < v1.h then
                table.insert(
                    v2,
                    {
                        cp = j.cp,
                        glyph = v1,
                        x = v3 + v1.xo * v7,
                        color = j.color,
                    }
                )
            end

            v3 = v3 + v1.adv * v7
            cp_2 = j.cp
        end
    end

    return {width = v3, chars = v2}
end

local function trimTrailingSpaces(a1) -- Line: 206; types: a1: table
    while #a1 > 0 do
        if a1[#a1].cp ~= 32 then
            break
        end

        table.remove(a1)
    end
end

local u13 = {}
local u14 = 0

function u4.layout(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 217
    -- upvalues: u13 (val), parseChars (val), trimTrailingSpaces (val), layoutLineChars (val), u14 (ref)
    -- types: a2: string, a3: number, a4: number?, a5: boolean?, a6: number?, a7: number?
    local v1
    local v2 = ("%*\000%*\000%*\000%*\000%*\000%*\000%*"):format(a1.id, a2, a3, a4 or "", if not a5 then 0 else 1, a6 or "", a7 or "")
    local v3 = u13[v2]

    if v3 then
        return v3
    end

    v3 = a3 * a1.capRatio
    local v4 = a3 * (a6 or 1)
    local v5 = parseChars(a2, a5 == true)
    local glyphs = a1.glyphs
    local v6 = table.create(#v5)
    local v7 = nil
    local v8 = nil
    local v9, v10, v11, v12 = a3, a1, a4, a7

    for i, j in v5, v7, v8 do
        v1 = if j.cp ~= 10 then utf8.char(j.cp) else " "
        v6[i] = v1
    end

    local v13 = table.concat(v6)

    if #v5 ~= 0 and not (v9 <= 0) then
        local adv_3, adv_4, cp_4, cp_5, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23
        local u861 = {}
        local u523 = {}
        local u667 = 0
        local cp = nil
        local u696 = nil
        local u697 = false

        local function flushLine()
            -- Line: 256
            -- upvalues: trimTrailingSpaces (upval), u523 (ref), u861 (val), u667 (ref), cp (ref), u696 (ref)
            -- upvalues: u697 (ref)
            trimTrailingSpaces(u523)
            table.insert(u861, u523)

            u523 = {}
            u667 = 0
            cp = nil
            u696 = nil
            u697 = false
        end

        local v24 = v5
        local v25 = nil
        local v26 = nil

        for k, n in v24, v25, v26 do
            cp_4 = n.cp

            if cp_4 ~= 10 then
                v14 = glyphs[cp_4]
                v17 = cp
                v15 = (v17
                    and not (v17 == 32)
                        and not (v17 == 10)
                            and not (cp_4 == 32)
                                and cp_4 ~= 10
                                    and not (v17 > 126)
                                        and not (cp_4 > 126)
                                            and v10.kerning[string.char(v17, cp_4)]
                    or 0)
                    * v3
                adv_3 = if not v14 then v10.fallbackAdv else v14.adv
                v16 = adv_3 * v3

                if not v11 or not (v11 > 0) or not u697 or not (v11 < u667 + v15 + v16) then
                    if cp_4 ~= 32 then
                        u697 = true
                        table.insert(u523, n)

                        u667 = u667 + (v15 + v16)
                        cp = cp_4
                    elseif #u523 ~= 0 or not v11 then
                        u696 = #u523 + 1
                        table.insert(u523, n)

                        u667 = u667 + (v15 + v16)
                        cp = cp_4
                    end
                elseif cp_4 ~= 32 then
                    if not u696 then
                        trimTrailingSpaces(u523)
                        table.insert(u861, u523)

                        u523 = {}
                        u667 = 0
                        cp = nil
                        u696 = nil
                        u697 = false
                        v15 = 0
                    else
                        v14 = {}
                        v19 = u696 + 1
                        v17 = #u523

                        for m = v19, v17 do
                            table.insert(v14, u523[m])
                        end

                        v19 = #u523
                        v17 = u696

                        for i5 = v19, v17, -1 do
                            table.remove(u523, i5)
                        end

                        trimTrailingSpaces(u523)
                        table.insert(u861, u523)

                        u523 = {}
                        u667 = 0
                        cp = nil
                        u696 = nil
                        u697 = false
                        v18 = nil
                        v19 = nil

                        for i6, i7 in v14, v18, v19 do
                            v20 = glyphs[i7.cp]
                            v23 = cp
                            cp_5 = i7.cp
                            v21 = (v23
                                and not (v23 == 32)
                                    and not (v23 == 10)
                                        and not (cp_5 == 32)
                                            and cp_5 ~= 10
                                                and not (v23 > 126)
                                                    and not (cp_5 > 126)
                                                        and v10.kerning[string.char(v23, cp_5)]
                                or 0)
                                * v3
                            adv_4 = if not v20 then v10.fallbackAdv else v20.adv
                            v22 = adv_4 * v3

                            table.insert(u523, i7)

                            u667 = u667 + (v21 + v22)
                            cp = i7.cp
                            u697 = true
                        end

                        v18 = cp
                        v15 = (v18
                            and not (v18 == 32)
                                and not (v18 == 10)
                                    and not (cp_4 == 32)
                                        and cp_4 ~= 10
                                            and not (v18 > 126)
                                                and not (cp_4 > 126)
                                                    and v10.kerning[string.char(v18, cp_4)]
                            or 0)
                            * v3
                    end

                    if cp_4 ~= 32 then
                        u697 = true
                        table.insert(u523, n)

                        u667 = u667 + (v15 + v16)
                        cp = cp_4
                    elseif #u523 ~= 0 or not v11 then
                        u696 = #u523 + 1
                        table.insert(u523, n)

                        u667 = u667 + (v15 + v16)
                        cp = cp_4
                    end
                else
                    trimTrailingSpaces(u523)
                    table.insert(u861, u523)

                    u523 = {}
                    u667 = 0
                    cp = nil
                    u696 = nil
                    u697 = false
                end
            else
                trimTrailingSpaces(u523)
                table.insert(u861, u523)

                u523 = {}
                u667 = 0
                cp = nil
                u696 = nil
                u697 = false
            end
        end

        if #u523 > 0 or #u861 == 0 then
            trimTrailingSpaces(u523)
            table.insert(u861, u523)

            u523 = {}
            u667 = 0
            cp = nil
            u696 = nil
            u697 = false
        end

        if v12 and v12 > 0 and not v11 and #u861 == 1 then
            local v27 = u861[1]

            if v12 < layoutLineChars(v10, v27, v3).width then
                local adv_2, cp_2, v28
                v24 = glyphs[8230]
                v26 = math.max(0, v12 - (if not v24 then v10.fallbackAdv else v24.adv) * v3)
                v25 = {}
                local v29 = 0
                local cp_3 = nil
                v14 = nil
                v15 = nil

                for i8, i9 in v27, v14, v15 do
                    v18 = glyphs[i9.cp]
                    cp_2 = i9.cp
                    v19 = (cp_3
                        and not (cp_3 == 32)
                            and not (cp_3 == 10)
                                and not (cp_2 == 32)
                                    and cp_2 ~= 10
                                        and not (cp_3 > 126)
                                            and not (cp_2 > 126)
                                                and v10.kerning[string.char(cp_3, cp_2)]
                        or 0)
                        * v3
                    adv_2 = if not v18 then v10.fallbackAdv else v18.adv
                    v28 = adv_2 * v3

                    if v26 < v29 + v19 + v28 then
                        break
                    end

                    table.insert(v25, i9)

                    v29 = v29 + (v19 + v28)
                    cp_3 = i9.cp
                end

                trimTrailingSpaces(v25)

                if v24 then
                    table.insert(
                        v25,
                        {
                            cp = 8230,
                            color = if not (#v25 > 0) then nil else v25[#v25].color,
                        }
                    )
                end

                u861[1] = v25
            end
        end

        local v30 = table.create(#u861)
        local width = 0

        for i10, i11 in u861 do
            v14 = layoutLineChars(v10, i11, v3)
            v30[i10] = v14

            if width < v14.width then
                width = v14.width
            end
        end

        v25 = {
            lines = v30,
            width = width,
            height = if #v30 ~= 1 then (#v30 - 1) * v4 + v9 else v9,
            lineStep = v4,
            plain = v13,
        }

        if u14 >= 600 then
            table.clear(u13)

            u14 = 0
        end

        u13[v2] = v25
        u14 = u14 + 1

        return v25
    end

    return {
        width = 0,
        height = 0,
        lines = {},
        lineStep = v4,
        plain = v13,
    }
end

function u4.measure(a1, a2, a3, a4, a5, a6)
    -- Line: 378
    -- upvalues: u4 (val)
    -- types: a2: string, a3: number, a4: number?, a5: boolean?, a6: number?
    local v1 = u4.layout(a1, a2, a3, a4, a5, a6)
    return Vector2.new(v1.width, v1.height)
end

function u4.capHeight(a1, a2, a3) -- Line: 391; types: a2: number, a3: number?
    local v1 = a3 or 1

    if not (a2 <= 0) and not (v1 <= 0) then
        return a2 * v1 * a1.capRatio
    end

    return 0
end

function u4.minTextSize(a1, a2, a3) -- Line: 400; types: a2: number, a3: number?
    local v1 = a3 or 1

    if v1 <= 0 then
        return (math.ceil(a2 / a1.capRatio))
    end

    return (math.max(1, (math.ceil(a2 / (v1 * a1.capRatio)))))
end

return u4