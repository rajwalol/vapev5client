-- Script path: game:GetService("ReplicatedStorage").Shared.PortalTextModels
-- Decompile time: 42.52 ms

local CollectionService = game:GetService("CollectionService")
local u5 = {LETTER_STUDS = 3, TAG = "PortalText3D"}
local u8 = {
    A = {"#######", "#######", "###.###", "#######", "#######", "###.###", "###.###", "###.###", "###.###"},
    B = {"######.", "#######", "###.###", "######.", "######.", "###.###", "###.###", "#######", "######."},
    C = {"#######", "#######", "###....", "###....", "###....", "###....", "###....", "#######", "#######"},
    D = {"#####..", "######.", "###.###", "###.###", "###.###", "###.###", "###.###", "######.", "#####.."},
    E = {"#######", "#######", "###....", "######.", "######.", "###....", "###....", "#######", "#######"},
    F = {"#######", "#######", "###....", "######.", "######.", "###....", "###....", "###....", "###...."},
    G = {"#######", "#######", "###....", "###....", "###.###", "###.###", "###.###", "#######", "#######"},
    H = {"###.###", "###.###", "###.###", "#######", "#######", "###.###", "###.###", "###.###", "###.###"},
    I = {"#######", "#######", "..###..", "..###..", "..###..", "..###..", "..###..", "#######", "#######"},
    J = {"....###", "....###", "....###", "....###", "....###", "....###", "###.###", "#######", "#######"},
    K = {"###.###", "###.###", "###.###", "######.", "#####..", "######.", "###.###", "###.###", "###.###"},
    L = {"###....", "###....", "###....", "###....", "###....", "###....", "###....", "#######", "#######"},
    M = {"#######", "#######", "##.#.##", "##.#.##", "##.#.##", "##.#.##", "##.#.##", "##.#.##", "##.#.##"},
    N = {"##...##", "###..##", "####.##", "#######", "##.####", "##..###", "##...##", "##...##", "##...##"},
    O = {"#######", "#######", "###.###", "###.###", "###.###", "###.###", "###.###", "#######", "#######"},
    P = {"#######", "#######", "###.###", "#######", "#######", "###....", "###....", "###....", "###...."},
    Q = {"#######", "#######", "###.###", "###.###", "###.###", "###.###", "###..##", "#####.#", "######."},
    R = {"#######", "#######", "###.###", "#######", "######.", "#####..", "######.", "###.###", "###.###"},
    S = {"#######", "#######", "###....", "#######", "#######", "#######", "....###", "#######", "#######"},
    T = {"#######", "#######", "..###..", "..###..", "..###..", "..###..", "..###..", "..###..", "..###.."},
    U = {"###.###", "###.###", "###.###", "###.###", "###.###", "###.###", "###.###", "#######", "#######"},
    V = {"###.###", "###.###", "###.###", "###.###", "###.###", "###.###", ".##.##.", ".#####.", "..###.."},
    W = {"##.#.##", "##.#.##", "##.#.##", "##.#.##", "##.#.##", "##.#.##", "##.#.##", "#######", "#######"},
    X = {"###.###", "###.###", ".##.##.", "..###..", "..###..", "..###..", ".##.##.", "###.###", "###.###"},
    Y = {"###.###", "###.###", "###.###", ".#####.", "..###..", "..###..", "..###..", "..###..", "..###.."},
    Z = {"#######", "#######", "....###", "...###.", "..###..", ".###...", "###....", "#######", "#######"},
    ["0"] = {"#######", "#######", "###.###", "###.###", "##...##", "###.###", "###.###", "#######", "#######"},
    ["1"] = {".####..", "#####..", "..###..", "..###..", "..###..", "..###..", "..###..", "#######", "#######"},
    ["2"] = {"#######", "#######", "....###", "#######", "#######", "#######", "###....", "#######", "#######"},
    ["3"] = {"#######", "#######", "....###", ".######", ".######", "....###", "....###", "#######", "#######"},
    ["4"] = {"###.###", "###.###", "###.###", "#######", "#######", "....###", "....###", "....###", "....###"},
    ["5"] = {"#######", "#######", "###....", "######.", "#######", "....###", "....###", "#######", "######."},
    ["6"] = {"#######", "#######", "###....", "#######", "#######", "###.###", "###.###", "#######", "#######"},
    ["7"] = {"#######", "#######", "....###", "....###", "...###.", "..###..", "..###..", "..###..", "..###.."},
    ["8"] = {"#######", "#######", "###.###", "#######", "#######", "###.###", "###.###", "#######", "#######"},
    ["9"] = {"#######", "#######", "###.###", "#######", "#######", "....###", "....###", "#######", "#######"},
}

local function cellsAcross(a1) -- Line: 88; upvalues: u8 (val); types: a1: string
    local v1 = 0
    local v2 = #a1

    for i = 1, v2 do
        v1 = v1
            + ((if not u8[string.sub(a1, i, i)] then 3 else 7) + (if i <= 1 then 0 else 1))
    end

    return v1
end

local function raster(a1) -- Line: 98; upvalues: cellsAcross (val), u8 (val); types: a1: string
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = cellsAcross(a1) * 4 + 4
    local v9 = table.create(v8 * 40, false)
    local v10 = 0
    local v11 = #a1

    for i = 1, v11 do
        if i > 1 then
            v10 = v10 + 1
        end

        v7 = u8[string.sub(v1, i, i)]

        if not v7 then
            v10 = v10 + 3
        else
            for j = 1, 9 do
                v2 = v7[j]

                for k = 1, 7 do
                    if string.sub(v2, k, k) == "#" then
                        v3 = (v10 + k - 1) * 4 + 2
                        v4 = (j - 1) * 4 + 2
                        v5 = v4 + 4 - 1

                        for n = v4, v5 do
                            v6 = v3 + 4 - 1

                            for m = v3, v6 do
                                v9[n * v8 + m + 1] = true
                            end
                        end
                    end
                end
            end

            v10 = v10 + 7
        end
    end

    return {h = 40, w = v8, on = v9}
end

local function grow(a1, a2) -- Line: 132; types: a1: table, a2: number
    local v1
    local w = a1.w
    local h = a1.h
    local v2 = table.create(w * h, false)
    local v3 = h - 1
    local v4, v5 = a1, a2

    for i = 0, v3 do
        v1 = w - 1

        for j = 0, v1 do
            if v4.on[i * w + j + 1] then
                for k = (math.max(0, i - v5)), (math.min(h - 1, i + v5)) do
                    for n = (math.max(0, j - v5)), (math.min(w - 1, j + v5)) do
                        v2[k * w + n + 1] = true
                    end
                end
            end
        end
    end

    return {w = w, h = h, on = v2}
end

local function shrink(a1, a2) -- Line: 150; upvalues: grow (val); types: a1: table, a2: number
    local w = a1.w
    local h = a1.h
    local v1 = table.create(w * h, false)
    local v2 = w * h

    for i = 1, v2 do
        v1[i] = not a1.on[i]
    end

    v2 = grow(
        {w = w, h = h, on = v1},
        a2
    )
    v1 = table.create(w * h, false)
    local v3 = w * h

    for j = 1, v3 do
        v1[j] = not v2.on[j]
    end

    return {w = w, h = h, on = v1}
end

local function merge(a1) -- Line: 166; types: a1: table
    local v1, v2, v3, v4, v5, v6, v7, v8
    local w = a1.w
    local h = a1.h
    local on = a1.on
    local v9 = table.create(w * h, false)
    local v10 = {}
    local v11 = h - 1

    for i = 0, v11 do
        v8 = 0

        while v8 < w do
            v1 = i * w + v8 + 1

            if not on[v1] or v9[v1] then
                v8 = v8 + 1
            else
                v2 = 1

                while v8 + v2 < w do
                    if not on[v1 + v2] or v9[v1 + v2] then
                        break
                    end

                    v2 = v2 + 1
                end

                v3 = 1

                while i + v3 < h do
                    v4 = (i + v3) * w + v8 + 1
                    v5 = true
                    v6 = v2 - 1

                    for j = 0, v6 do
                        if on[v4 + j] and not v9[v4 + j] then
                            continue
                        end

                        v5 = false
                        break
                    end

                    if not v5 then
                        break
                    end

                    v3 = v3 + 1
                end

                v4 = i + v3 - 1

                for k = i, v4 do
                    v7 = v8 + v2 - 1

                    for n = v8, v7 do
                        v9[k * w + n + 1] = true
                    end
                end

                table.insert(
                    v10,
                    {x = v8, y = i, w = v2, h = v3}
                )

                v8 = v8 + v2
            end
        end
    end

    return v10
end

local function clean(a1) -- Line: 209; types: a1: string
    return string.upper(a1)
end

local function neonFaceColor(a1) -- Line: 216; types: a1: userdata
    local v1 = math.max(a1.R, a1.G, a1.B)
    local v2 = if not (v1 > 0) then 1 else math.min(1, 0.5800000000000001 / v1)
    v1 = 0.2126 * a1.R ^ 2.2 + 0.7152 * a1.G ^ 2.2 + 0.0722 * a1.B ^ 2.2

    if v1 > 0.2 then
        v2 = math.min(v2, (0.2 / v1) ^ 0.45454545454545453)
    end

    return Color3.new(a1.R * v2, a1.G * v2, a1.B * v2)
end

function u5.size(a1, a2) -- Line: 227; upvalues: cellsAcross (val), clean (val); types: a1: string, a2: number?
    local v1 = (a2 or 1) * 3 / 9 / 4
    return (Vector3.new((cellsAcross(clean(a1)) * 4 + 4) * v1, 40 * v1, 0.75 * (a2 or 1)))
end

function u5.fit(a1, a2, a3) -- Line: 237; upvalues: u5 (val); types: a1: string, a2: number, a3: number
    local v1 = a2 / 3
    return (math.min(v1, v1 * a3 / (u5.size(a1, v1)).X))
end

function u5.build(a1, a2, a3)
    -- Line: 244
    -- upvalues: raster (val), u5 (val), merge (val), grow (val), shrink (val), neonFaceColor (val)
    -- upvalues: CollectionService (val)
    -- types: a1: string, a2: userdata, a3: number?
    local v1 = string.upper(a1)
    local v2 = a3 or 1
    local u11 = v2 * 3 / 9 / 4
    local v3 = raster(v1)
    local v4 = Color3.new(0, 0, 0)
    local Model = Instance.new("Model")
    Model.Name = "PortalText_" .. v1

    Model:SetAttribute("Word", v1)

    local function part(a1, a2, a3, a4, a5)
        -- Line: 255
        -- upvalues: Model (val)
        -- types: a1: string, a2: vector, a3: vector, a4: userdata
        local Part = Instance.new("Part")
        Part.Name = a1
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Size = a2
        Part.CFrame = CFrame.new(a3)
        Part.Color = a4
        Part.Material = a5
        Part.Parent = Model

        return Part
    end

    local v5 = part("Root", u5.size(v1, v2), Vector3.new(0, 0, 0), a2, Enum.Material.SmoothPlastic)
    v5.Transparency = 1
    Model.PrimaryPart = v5

    local function layer(a1, a2, a3, a4, a5, a6)
        -- Line: 280
        -- upvalues: merge (upval), part (val), u11 (val)
        -- types: a1: string, a2: table, a3: number, a4: number, a5: userdata
        for i, j in merge(a2) do
            part(a1, Vector3.new(j.w * u11, j.h * u11, a4), Vector3.new((a2.w / 2 - (j.x + j.w / 2)) * u11, (a2.h / 2 - (j.y + j.h / 2)) * u11, -(a3 + a4 / 2)), a5, a6)
        end
    end

    local v6 = 0.75 * v2
    local v7 = 0.14 * v2
    local v8 = 0.09 * v2

    layer("Shell", grow(v3, 2), -v6 / 2, v6, a2:Lerp(v4, 0.84), Enum.Material.SmoothPlastic)
    layer("Rim", v3, v6 / 2, v7, a2:Lerp(v4, 0.48), Enum.Material.SmoothPlastic)
    layer("Face", shrink(v3, 1), v6 / 2 + v7, v8, neonFaceColor(a2), Enum.Material.Neon)

    local SurfaceLight = Instance.new("SurfaceLight")
    SurfaceLight.Name = "Aura"
    SurfaceLight.Face = Enum.NormalId.Front
    SurfaceLight.Color = a2
    SurfaceLight.Angle = 120
    SurfaceLight.Range = 5 + 1.5 * v2
    SurfaceLight.Brightness = 0.2
    SurfaceLight.Shadows = false
    SurfaceLight.Parent = v5

    CollectionService:AddTag(Model, u5.TAG)

    return Model
end

return u5