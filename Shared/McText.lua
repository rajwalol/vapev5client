-- Script path: game:GetService("ReplicatedStorage").Shared.McText
-- Decompile time: 75.88 ms

local v1, v2, v3, v4
local FontMetrics = require(script.Parent.FontMetrics)
local u125 = {}

local function hex(a1) -- Line: 35; types: a1: string
    return Color3.fromHex(a1)
end

u125.COLORS = table.freeze({
    ["0"] = Color3.fromHex("000000"),
    ["1"] = Color3.fromHex("0000AA"),
    ["2"] = Color3.fromHex("00AA00"),
    ["3"] = Color3.fromHex("00AAAA"),
    ["4"] = Color3.fromHex("AA0000"),
    ["5"] = Color3.fromHex("AA00AA"),
    ["6"] = Color3.fromHex("FFAA00"),
    ["7"] = Color3.fromHex("AAAAAA"),
    ["8"] = Color3.fromHex("555555"),
    ["9"] = Color3.fromHex("5555FF"),
    a = Color3.fromHex("55FF55"),
    b = Color3.fromHex("55FFFF"),
    c = Color3.fromHex("FF5555"),
    d = Color3.fromHex("FF55FF"),
    e = Color3.fromHex("FFFF55"),
    f = Color3.fromHex("FFFFFF"),
})
local u58 = {
    l = true,
    m = true,
    o = true,
    n = true,
    k = true,
    r = true,
}
local u59 = {rainbow = true, shimmer = true, pulse = true}

local function escape(a1) -- Line: 68; types: a1: string
    return (((a1:gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"))
end

local function styleAt(a1, a2) -- Line: 86; upvalues: u59 (val), u125 (val); types: a1: string, a2: number
    local v1, v2, v3 = string.match(a1, "^&{(%a+):?(%w*)}()", a2)

    if v1 and u59[string.lower(v1)] then
        local v4 = v2 or ""
        local f = u125.COLORS[string.lower((string.sub(v4, 1, 1)))]
            or u125.COLORS.f
        local f_2 = u125.COLORS[string.lower((string.sub(v4, 2, 2)))]
            or u125.COLORS.f

        return {name = string.lower(v1), a = f, b = f_2}, (tonumber(v3))
    end

    return nil, a2
end

local function spans(a1, a2)
    -- Line: 98
    -- upvalues: styleAt (val), u125 (val), u58 (val)
    -- types: a1: string, a2: userdata
    local v1, v2, v3, v4
    local u190 = {}
    local u191 = {
        text = "",
        bold = false,
        strike = false,
        italic = false,
        underline = false,
        magic = false,
        color = a2,
    }
    local u163 = {}

    local function flush() -- Line: 111; upvalues: u163 (val), u191 (ref), u190 (val)
        if #u163 > 0 then
            u191.text = table.concat(u163)
            table.insert(u190, u191)

            u191 = table.clone(u191)
            table.clear(u163)
        end
    end

    local function noFormat() -- Line: 119; upvalues: u191 (ref)
        local v1 = u191
        local v2 = u191
        local v3 = u191
        local v4 = u191
        u191.bold = false
        v1.strike = false
        v2.italic = false
        v3.underline = false
        v4.magic = false
    end

    local v5 = 1
    local v6 = #a1
    local v7, v8 = a1, a2

    while v5 <= v6 do
        v4 = string.sub(v7, v5, v5)

        if v4 ~= "&" or not (v5 < v6) then
            table.insert(u163, v4)

            v5 = v5 + 1
        else
            v1 = string.lower((string.sub(v7, v5 + 1, v5 + 1)))

            if v1 == "&" then
                table.insert(u163, "&")

                v5 = v5 + 2
            elseif v1 == "{" then
                v2, v3 = styleAt(v7, v5)

                if not v2 then
                    table.insert(u163, v4)

                    v5 = v5 + 1
                else
                    if #u163 > 0 then
                        u191.text = table.concat(u163)
                        table.insert(u190, u191)

                        u191 = table.clone(u191)
                        table.clear(u163)
                    end

                    u191.style = v2
                    u191.color = v2.a
                    u191.bold = false
                    u191.strike = false
                    u191.italic = false
                    u191.underline = false
                    u191.magic = false
                    v5 = v3
                end
            elseif u125.COLORS[v1] then
                if #u163 > 0 then
                    u191.text = table.concat(u163)
                    table.insert(u190, u191)

                    u191 = table.clone(u191)
                    table.clear(u163)
                end

                u191.color = u125.COLORS[v1]
                u191.style = nil
                u191.bold = false
                u191.strike = false
                u191.italic = false
                u191.underline = false
                u191.magic = false
                v5 = v5 + 2
            elseif not u58[v1] then
                table.insert(u163, v4)

                v5 = v5 + 1
            else
                if #u163 > 0 then
                    u191.text = table.concat(u163)
                    table.insert(u190, u191)

                    u191 = table.clone(u191)
                    table.clear(u163)
                end

                if v1 == "l" then
                    u191.bold = true
                elseif v1 == "m" then
                    u191.strike = true
                elseif v1 == "o" then
                    u191.italic = true
                elseif v1 == "n" then
                    u191.underline = true
                elseif v1 == "k" then
                    u191.magic = true
                elseif v1 == "r" then
                    u191.color = v8
                    u191.style = nil
                    u191.bold = false
                    u191.strike = false
                    u191.italic = false
                    u191.underline = false
                    u191.magic = false
                end

                v5 = v5 + 2
            end
        end
    end

    if #u163 > 0 then
        u191.text = table.concat(u163)
        table.insert(u190, u191)

        u191 = (table.clone(u191))
        table.clear(u163)
    end

    return u190
end

local u105 = {}
local u106 = {}
local glyphs = FontMetrics.seven.glyphs

for i = 33, 126 do
    v1 = glyphs[i]
    v2 = string.char(i)

    if v1 and v2 ~= "&" and v2 ~= "<" and v2 ~= ">" then
        v3 = math.floor(v1.advance + 0.5)
        v4 = u105[v3] or {}
        u105[v3] = v4

        table.insert(u105[v3], v2)

        u106[v2] = v3
    end
end

local function scramble(a1, a2) -- Line: 196; upvalues: u106 (val), u105 (val); types: a1: string, a2: number
    local v1
    local v2 = u106[a1]

    if not (if not v2 then nil else u105[v2]) then
        return a1
    end

    v2 = a2 * 2654435761 % 4294967296

    return v1[bit32.bxor(v2, (bit32.rshift(v2, 15))) % #v1 + 1]
end

local function styled(a1, a2, a3, a4) -- Line: 208; types: a1: table, a2: number, a3: number, a4: number
    if a1.name == "rainbow" then
        return Color3.fromHSV((a2 * 0.08 - a4 * 0.45) % 1, 0.62, 1)
    end

    if a1.name ~= "shimmer" then
        return a1.a:Lerp(a1.b, ((math.sin(a4 * 4.2)) + 1) / 2)
    end

    local v1 = math.clamp(1 - math.abs(a2 - (a4 * 9 % (a3 + 8) - 4)) / 2.6, 0, 1)

    return a1.a:Lerp(a1.b, v1 * v1 * (3 - v1 * 2))
end

local function wrap(a1, a2) -- Line: 220; types: a1: string, a2: table
    if a2.bold then
        a1 = ("<b>%*</b>"):format(a1)
    end

    if a2.strike then
        a1 = ("<s>%*</s>"):format(a1)
    end

    if a2.italic then
        a1 = ("<i>%*</i>"):format(a1)
    end

    if a2.underline then
        a1 = ("<u>%*</u>"):format(a1)
    end

    return a1
end

local function letters(a1) -- Line: 236; types: a1: string
    local v1 = {}

    if utf8.len(a1) then
        for j, k in utf8.codes(a1) do
            table.insert(v1, (utf8.char(k)))
        end

        return v1
    end

    local v2 = #a1

    for i = 1, v2 do
        table.insert(v1, (string.sub(a1, i, i)))
    end

    return v1
end

local function font(a1, a2) -- Line: 250; types: a1: userdata, a2: string
    return (("<font color=\"#%*\">%*</font>"):format(a1:ToHex(), a2))
end

local function draw(a1, a2, a3)
    -- Line: 255
    -- upvalues: letters (val), u106 (val), u105 (val), styled (val)
    -- types: a1: table, a2: number, a3: number
    local color, color_2, style_2, style_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local v14 = math.floor(a2 * 30) % 1024
    local v15 = {}
    local v16 = nil
    local v17 = nil
    local v18, v19, v20 = a1, a2, a3

    for i, j in a1, v16, v17 do
        if j.style then
            style_3 = j.style
            v1 = v15[j.style] or 0
            v2 = utf8.len(j.text) or #j.text
            v15[style_3] = v1 + v2
        end
    end

    local v21 = {}
    local style = nil
    v17 = 0
    local v22 = 0
    local v23 = nil
    local v24 = nil

    for k, n in v18, v23, v24 do
        if n.style ~= style then
            style = n.style
            v17 = 0
        end

        if n.style then
            v3 = letters(n.text)

            if n.magic then
                v4 = nil
                v5 = nil

                for m, i5 in v3, v4, v5 do
                    v22 = v22 + 1
                    v9 = v14 * 1031 + v22 % 64 * 7919 + v20 * 2053
                    v10 = u106[i5]
                    v11 = if not v10 then nil else u105[v10]

                    if v11 then
                        v10 = v9 * 2654435761 % 4294967296
                        v8 = v11[bit32.bxor(v10, (bit32.rshift(v10, 15))) % #v11 + 1]
                    else
                        v8 = i5
                    end

                    v3[m] = v8
                end
            end

            style_2 = n.style

            if not style_2 then
                color_2 = n.color
                v8 = ((table.concat(v3):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")

                if n.bold then
                    v8 = ("<b>%*</b>"):format(v8)
                end

                if n.strike then
                    v8 = ("<s>%*</s>"):format(v8)
                end

                if n.italic then
                    v8 = ("<i>%*</i>"):format(v8)
                end

                if n.underline then
                    v8 = ("<u>%*</u>"):format(v8)
                end

                table.insert(v21, (("<font color=\"#%*\">%*</font>"):format(color_2:ToHex(), v8)))
            elseif style_2.name ~= "pulse" then
                v4 = v15[style_2] or #v3
                v6 = nil
                v7 = nil

                for i6, i7 in v3, v6, v7 do
                    v17 = v17 + 1
                    v12 = styled(style_2, v17, v4, v19)
                    v13 = ((i7:gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")

                    if n.bold then
                        v13 = ("<b>%*</b>"):format(v13)
                    end

                    if n.strike then
                        v13 = ("<s>%*</s>"):format(v13)
                    end

                    if n.italic then
                        v13 = ("<i>%*</i>"):format(v13)
                    end

                    if n.underline then
                        v13 = ("<u>%*</u>"):format(v13)
                    end

                    table.insert(v21, (("<font color=\"#%*\">%*</font>"):format(v12:ToHex(), v13)))
                end
            else
                v7 = styled(style_2, 0, 0, v19)
                v8 = ((table.concat(v3):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")

                if n.bold then
                    v8 = ("<b>%*</b>"):format(v8)
                end

                if n.strike then
                    v8 = ("<s>%*</s>"):format(v8)
                end

                if n.italic then
                    v8 = ("<i>%*</i>"):format(v8)
                end

                if n.underline then
                    v8 = ("<u>%*</u>"):format(v8)
                end

                table.insert(v21, (("<font color=\"#%*\">%*</font>"):format(v7:ToHex(), v8)))
            end
        elseif n.magic then
            v3 = letters(n.text)

            if n.magic then
                v4 = nil
                v5 = nil

                for i8, i9 in v3, v4, v5 do
                    v22 = v22 + 1
                    v9 = v14 * 1031 + v22 % 64 * 7919 + v20 * 2053
                    v10 = u106[i9]
                    v11 = if not v10 then nil else u105[v10]

                    if v11 then
                        v10 = v9 * 2654435761 % 4294967296
                        v8 = v11[bit32.bxor(v10, (bit32.rshift(v10, 15))) % #v11 + 1]
                    else
                        v8 = i9
                    end

                    v3[i8] = v8
                end
            end

            style_2 = n.style

            if not style_2 then
                color_2 = n.color
                v8 = ((table.concat(v3):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")

                if n.bold then
                    v8 = ("<b>%*</b>"):format(v8)
                end

                if n.strike then
                    v8 = ("<s>%*</s>"):format(v8)
                end

                if n.italic then
                    v8 = ("<i>%*</i>"):format(v8)
                end

                if n.underline then
                    v8 = ("<u>%*</u>"):format(v8)
                end

                table.insert(v21, (("<font color=\"#%*\">%*</font>"):format(color_2:ToHex(), v8)))
            elseif style_2.name ~= "pulse" then
                v4 = v15[style_2] or #v3
                v6 = nil
                v7 = nil

                for i10, i11 in v3, v6, v7 do
                    v17 = v17 + 1
                    v12 = styled(style_2, v17, v4, v19)
                    v13 = ((i11:gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")

                    if n.bold then
                        v13 = ("<b>%*</b>"):format(v13)
                    end

                    if n.strike then
                        v13 = ("<s>%*</s>"):format(v13)
                    end

                    if n.italic then
                        v13 = ("<i>%*</i>"):format(v13)
                    end

                    if n.underline then
                        v13 = ("<u>%*</u>"):format(v13)
                    end

                    table.insert(v21, (("<font color=\"#%*\">%*</font>"):format(v12:ToHex(), v13)))
                end
            else
                v7 = styled(style_2, 0, 0, v19)
                v8 = ((table.concat(v3):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")

                if n.bold then
                    v8 = ("<b>%*</b>"):format(v8)
                end

                if n.strike then
                    v8 = ("<s>%*</s>"):format(v8)
                end

                if n.italic then
                    v8 = ("<i>%*</i>"):format(v8)
                end

                if n.underline then
                    v8 = ("<u>%*</u>"):format(v8)
                end

                table.insert(v21, (("<font color=\"#%*\">%*</font>"):format(v7:ToHex(), v8)))
            end
        else
            color = n.color
            v6 = ((n.text:gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")

            if n.bold then
                v6 = ("<b>%*</b>"):format(v6)
            end

            if n.strike then
                v6 = ("<s>%*</s>"):format(v6)
            end

            if n.italic then
                v6 = ("<i>%*</i>"):format(v6)
            end

            if n.underline then
                v6 = ("<u>%*</u>"):format(v6)
            end

            table.insert(v21, (("<font color=\"#%*\">%*</font>"):format(color:ToHex(), v6)))
        end
    end

    return table.concat(v21)
end

function u125.rich(a1, a2, a3)
    -- Line: 302
    -- upvalues: draw (val), spans (val)
    -- types: a1: string, a2: userdata?, a3: number?
    return draw(spans(a1, a2 or Color3.new(1, 1, 1)), a3 or 0, 0)
end

function u125.plain(a1) -- Line: 307; upvalues: spans (val); types: a1: string
    local v1 = {}

    for i, j in spans(a1, Color3.new(1, 1, 1)) do
        table.insert(v1, j.text)
    end

    return table.concat(v1)
end

function u125.literal(a1) -- Line: 316; types: a1: string
    return (string.gsub(a1, "&", "&&"))
end

local function motion(a1) -- Line: 321; types: a1: table
    local v1 = false
    local v2 = false
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if j.magic then
            if string.find(j.text, "%S") then
                v1 = true
                v2 = v2 or j.magic
            end
        elseif j.style ~= nil and string.find(j.text, "%S") then
            v1 = true
            v2 = v2 or j.magic
        end
    end

    return v1, v2
end

function u125.animated(a1) -- Line: 332; upvalues: motion (val), spans (val); types: a1: string
    return (motion((spans(a1, Color3.new(1, 1, 1)))))
end

local u133 = setmetatable(
    {},
    {__mode = "k"}
)
local u134 = false
local u136 = Random.new()

local function billboardAt(a1) -- Line: 362; types: a1: userdata
    local Adornee = a1.Adornee or a1.Parent

    if not Adornee then
        return nil
    end

    if Adornee:IsA("BasePart") then
        return Adornee.Position
    end

    if Adornee:IsA("Attachment") then
        return Adornee.WorldPosition
    end

    if Adornee:IsA("Model") then
        return Adornee:GetPivot().Position
    end

    return nil
end

local function shown(a1) -- Line: 379; upvalues: billboardAt (val); types: a1: userdata
    if a1.Visible and a1:IsDescendantOf(game) then
        local v1 = a1:FindFirstAncestorWhichIsA("LayerCollector")

        if v1 == nil then
            return true
        end

        if not v1.Enabled then
            return false
        end

        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera and v1:IsA("BillboardGui") then
            local v2 = billboardAt(v1)

            if v2 then
                local v3 = CurrentCamera:WorldToViewportPoint(v2)

                if not (v3.Z <= 0) and not (v1.MaxDistance < v3.Z) then
                    local ViewportSize = CurrentCamera.ViewportSize

                    if not (v3.X < -300) and not (v3.Y < -300) then
                        local X = v3.X

                        if not (ViewportSize.X + 300 < X) then
                            local Y = v3.Y

                            if not (ViewportSize.Y + 300 < Y) then
                                return true
                            end
                        end
                    end

                    return false
                end

                return false
            end
        end

        return true
    end

    return false
end

local function redraw(a1, a2, a3) -- Line: 411; upvalues: draw (val); types: a1: userdata, a2: table, a3: number
    a2.step = math.floor(a3 * 30)
    a2.base = math.floor(a3 * 15 + a2.phase)
    a1.Text = draw(a2.spans, a3, a2.salt)
end

local function start() -- Line: 417; upvalues: u134 (ref), u133 (val), shown (val), draw (val)
    if u134 then
        return
    end

    u134 = true
    local u2 = {}
    local u3 = -1
    local u4 = 0

    ;(game:GetService("RunService")).Heartbeat:Connect(function()
        -- Line: 425
        -- upvalues: u3 (ref), u4 (ref), u2 (val), u133 (upval), shown (upval), draw (upval)
        local v1, v2, v3, v4
        local v5 = os.clock()
        local v6 = math.floor(v5 * 30)

        if v6 ~= u3 then
            u3 = v6
            u4 = 0
        end

        table.clear(u2)

        local v7 = nil
        local v8 = nil

        for i, j in u133, v7, v8 do
            if not (v5 < j.hidden) then
                if not j.magic then
                    v3 = (math.floor(v5 * 15 + j.phase)) ~= j.base

                    if v3 then
                        if j.seen == v6 then
                            if not v3 then
                                table.insert(u2, i)
                            else
                                v4 = v5 * 30
                                j.step = math.floor(v4)
                                v4 = v5 * 15 + j.phase
                                j.base = math.floor(v4)
                                i.Text = draw(j.spans, v5, j.salt)
                            end
                        elseif shown(i) then
                            j.seen = v6

                            if not v3 then
                                table.insert(u2, i)
                            else
                                v4 = v5 * 30
                                j.step = math.floor(v4)
                                v4 = v5 * 15 + j.phase
                                j.base = math.floor(v4)
                                i.Text = draw(j.spans, v5, j.salt)
                            end
                        else
                            j.hidden = v5 + 0.06666666666666667
                        end
                    end
                elseif v6 ~= j.step then
                    v3 = 2 <= v6 - j.step

                    if j.seen == v6 then
                        if not v3 then
                            table.insert(u2, i)
                        else
                            v4 = v5 * 30
                            j.step = math.floor(v4)
                            v4 = v5 * 15 + j.phase
                            j.base = math.floor(v4)
                            i.Text = draw(j.spans, v5, j.salt)
                        end
                    elseif shown(i) then
                        j.seen = v6

                        if not v3 then
                            table.insert(u2, i)
                        else
                            v4 = v5 * 30
                            j.step = math.floor(v4)
                            v4 = v5 * 15 + j.phase
                            j.base = math.floor(v4)
                            i.Text = draw(j.spans, v5, j.salt)
                        end
                    else
                        j.hidden = v5 + 0.06666666666666667
                    end
                end
            end
        end

        v6 = math.max(0, (math.min(#u2, 4, 8 - u4)))

        if v6 < #u2 then
            table.sort(
                u2,
                function(a1, a2) -- Line: 466; upvalues: u133 (upval)
                    local v1 = u133[a1]
                    local v2 = u133[a2]

                    if v1.step ~= v2.step then
                        return v1.step < v2.step
                    end

                    return v1.extra < v2.extra
                end
            )
        end

        u4 = u4 + v6

        for k = 1, v6 do
            v1 = u2[k]
            v2 = u133[v1]
            v2.extra = v5
            v2.step = math.floor(v5 * 30)
            v2.base = math.floor(v5 * 15 + v2.phase)
            v1.Text = draw(v2.spans, v5, v2.salt)
        end
    end)
end

function u125.bind(a1, a2, a3)
    -- Line: 484
    -- upvalues: u133 (val), spans (val), motion (val), u136 (val), draw (val), start (val)
    -- types: a1: userdata, a2: string?, a3: userdata?
    if not a2 then
        u133[a1] = nil
        a1.Text = ""

        return
    end

    local v1 = spans(a2, a3 or Color3.new(1, 1, 1))
    local v2, v3 = motion(v1)
    local v4 = os.clock()
    local v5 = u136:NextInteger(0, 255)
    local v6 = {
        step = -1,
        base = -1,
        extra = 0,
        seen = -1,
        hidden = 0,
        spans = v1,
        magic = v3,
        salt = v5,
        phase = v5 / 256,
    }
    v6.step = math.floor(v4 * 30)
    v6.base = math.floor(v4 * 15 + v6.phase)
    a1.Text = draw(v6.spans, v4, v6.salt)

    if v2 and game:GetService("RunService"):IsClient() then
        u133[a1] = v6
        start()

        return
    end

    u133[a1] = nil
end

return u125