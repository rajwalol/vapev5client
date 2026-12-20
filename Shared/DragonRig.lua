-- Script path: game:GetService("ReplicatedStorage").Shared.DragonRig
-- Decompile time: 49.28 ms

local v1, v2, v3, v4, v5
local u557 = {}

local function rx(a1) -- Line: 38; types: a1: number
    return CFrame.Angles(a1, 0, 0)
end

local u367 = {}

local function add(a1, a2, a3, a4, a5, a6)
    -- Line: 43
    -- upvalues: u367 (val)
    -- types: a1: string, a2: string, a3: vector, a4: userdata, a5: string, a6: boolean?
    table.insert(
        u367,
        {
            name = a1,
            bone = a2,
            size = a3,
            offset = a4,
            paint = a5,
            saddle = a6,
        }
    )
end

table.insert(
    u367,
    {
        name = "Body",
        bone = "body",
        size = Vector3.new(7, 6, 14),
        paint = "scale",
        offset = CFrame.identity,
    }
)

local v6 = CFrame.new(0, -3.1, 0)
table.insert(
    u367,
    {
        name = "Belly",
        bone = "body",
        size = Vector3.new(5.599999904632568, 0.800000011920929, 12),
        paint = "belly",
        offset = v6,
    }
)

v6 = CFrame.new(0, -0.4, -7.6)
table.insert(
    u367,
    {
        name = "Chest",
        bone = "body",
        size = Vector3.new(6, 4.599999904632568, 2.4000000953674316),
        paint = "scale",
        offset = v6,
    }
)

for i, j in {-1, 1} do
    v5 = j * 2.6
    v2 = CFrame.new(v5, -4, -4.6)

    table.insert(
        u367,
        {
            name = "FrontLeg",
            bone = "body",
            size = Vector3.new(1.600000023841858, 3, 1.600000023841858),
            paint = "scale",
            offset = v2 * CFrame.Angles(0.5, 0, 0),
        }
    )

    v1 = CFrame.new(v5, -5.4, -5.6)
    table.insert(
        u367,
        {
            name = "FrontClaw",
            bone = "body",
            size = Vector3.new(1.7999999523162842, 0.699999988079071, 1.600000023841858),
            paint = "horn",
            offset = v1,
        }
    )

    v2 = CFrame.new(j * 2.8, -4, 4.4)
    table.insert(
        u367,
        {
            name = "HindLeg",
            bone = "body",
            size = Vector3.new(2.200000047683716, 3.4000000953674316, 2.5999999046325684),
            paint = "scale",
            offset = v2 * CFrame.Angles(-0.6, 0, 0),
        }
    )

    v1 = CFrame.new(j * 2.8, -5.4, 6.2)
    table.insert(
        u367,
        {
            name = "HindClaw",
            bone = "body",
            size = Vector3.new(2.200000047683716, 0.800000011920929, 1.7999999523162842),
            paint = "horn",
            offset = v1,
        }
    )
end

v6 = {-6, -4.4, 2.2, 4.2, 6.2}
local v7 = nil
local v8 = nil

for k, n in v6, v7, v8 do
    table.insert(
        u367,
        {
            name = "Spine",
            bone = "body",
            paint = "accent",
            size = Vector3.new(0.7, if not (k <= 2) then 1.8 - (k - 3) * 0.3 else 1.4, 1.3),
            offset = (CFrame.new(0, 3 + v5 / 2, n)) * (CFrame.Angles(-0.35, 0, 0)),
        }
    )
end

v6 = CFrame.new(0, 3.15, -1.1)
table.insert(
    u367,
    {
        name = "Blanket",
        bone = "body",
        size = Vector3.new(7.400000095367432, 0.3499999940395355, 5.400000095367432),
        paint = "blanket",
        saddle = true,
        offset = v6,
    }
)

v6 = CFrame.new(0, 3.1, 1.6)
table.insert(
    u367,
    {
        name = "BlanketTrim",
        bone = "body",
        size = Vector3.new(7.599999904632568, 0.30000001192092896, 0.5),
        paint = "gold",
        saddle = true,
        offset = v6,
    }
)

v6 = CFrame.new(0, 3.1, -3.8)
table.insert(
    u367,
    {
        name = "BlanketTrim",
        bone = "body",
        size = Vector3.new(7.599999904632568, 0.30000001192092896, 0.5),
        paint = "gold",
        saddle = true,
        offset = v6,
    }
)

v6 = CFrame.new(0, 3.6, -1.1)
table.insert(
    u367,
    {
        name = "Seat",
        bone = "body",
        size = Vector3.new(3.4000000953674316, 0.699999988079071, 3.799999952316284),
        paint = "leather",
        saddle = true,
        offset = v6,
    }
)

v6 = CFrame.new(0, 4.2, -3.2)
table.insert(
    u367,
    {
        name = "Pommel",
        bone = "body",
        size = Vector3.new(1.2000000476837158, 1.399999976158142, 0.800000011920929),
        paint = "leather",
        saddle = true,
        offset = v6,
    }
)

v6 = CFrame.new(0, 5, -3.2)
table.insert(
    u367,
    {
        name = "PommelCap",
        bone = "body",
        size = Vector3.new(1.399999976158142, 0.4000000059604645, 1),
        paint = "gold",
        saddle = true,
        offset = v6,
    }
)

v6 = CFrame.new(0, 4.3, 1.1)
table.insert(
    u367,
    {
        name = "Cantle",
        bone = "body",
        size = Vector3.new(3.4000000953674316, 1.2000000476837158, 0.699999988079071),
        paint = "leather",
        saddle = true,
        offset = v6,
    }
)

for m, i5 in {-1, 1} do
    v5 = CFrame.new(i5 * 3.65, 1.5, -1.1)
    table.insert(
        u367,
        {
            name = "Strap",
            bone = "body",
            size = Vector3.new(0.30000001192092896, 3.4000000953674316, 0.699999988079071),
            paint = "leather",
            saddle = true,
            offset = v5,
        }
    )

    v5 = CFrame.new(i5 * 3.85, -0.2, -1.4)
    table.insert(
        u367,
        {
            name = "Stirrup",
            bone = "body",
            size = Vector3.new(0.6000000238418579, 0.4000000059604645, 1.2000000476837158),
            paint = "gold",
            saddle = true,
            offset = v5,
        }
    )
end

v6 = CFrame.new(0, 0, -1.6)
table.insert(
    u367,
    {
        name = "Neck",
        bone = "neck1",
        size = Vector3.new(4, 3.799999952316284, 3.5999999046325684),
        paint = "scale",
        offset = v6,
    }
)

v6 = CFrame.new(0, 2.4, -1.6)
table.insert(
    u367,
    {
        name = "NeckSpine",
        bone = "neck1",
        size = Vector3.new(0.6000000238418579, 1.100000023841858, 1.2000000476837158),
        paint = "accent",
        offset = v6,
    }
)

v6 = CFrame.new(0, 0, -1.5)
table.insert(
    u367,
    {
        name = "Neck",
        bone = "neck2",
        size = Vector3.new(3.4000000953674316, 3.200000047683716, 3.4000000953674316),
        paint = "scale",
        offset = v6,
    }
)

v6 = CFrame.new(0, 2.1, -1.5)
table.insert(
    u367,
    {
        name = "NeckSpine",
        bone = "neck2",
        size = Vector3.new(0.6000000238418579, 1, 1.100000023841858),
        paint = "accent",
        offset = v6,
    }
)

v6 = CFrame.new(0, 0, -2)
table.insert(
    u367,
    {
        name = "Head",
        bone = "head",
        size = Vector3.new(4.599999904632568, 3.5999999046325684, 4.400000095367432),
        paint = "scale",
        offset = v6,
    }
)

v6 = CFrame.new(0, 1.6, -3.4)
table.insert(
    u367,
    {
        name = "Brow",
        bone = "head",
        size = Vector3.new(4.800000190734863, 0.699999988079071, 1.399999976158142),
        paint = "scale",
        offset = v6,
    }
)

v6 = CFrame.new(0, -0.5, -6.1)
table.insert(
    u367,
    {
        name = "Snout",
        bone = "head",
        size = Vector3.new(3.4000000953674316, 2, 4),
        paint = "scale",
        offset = v6,
    }
)

v6 = CFrame.new(0, 0.75, -5.9)
table.insert(
    u367,
    {
        name = "SnoutRidge",
        bone = "head",
        size = Vector3.new(1, 0.5, 3.4000000953674316),
        paint = "accent",
        offset = v6,
    }
)

for i6, i7 in {-1, 1} do
    v5 = CFrame.new(i7 * 2.32, 0.6, -3.1)
    table.insert(
        u367,
        {
            name = "Eye",
            bone = "head",
            size = Vector3.new(0.3499999940395355, 0.800000011920929, 1.2000000476837158),
            paint = "eye",
            offset = v5,
        }
    )

    v5 = CFrame.new(i7 * 1, 0.55, -7.9)
    table.insert(
        u367,
        {
            name = "Nostril",
            bone = "head",
            size = Vector3.new(0.550000011920929, 0.4000000059604645, 0.5),
            paint = "belly",
            offset = v5,
        }
    )

    v1 = CFrame.new(i7 * 1.5, 2.2, 0.6)
    table.insert(
        u367,
        {
            name = "Horn",
            bone = "head",
            size = Vector3.new(0.800000011920929, 0.800000011920929, 3.4000000953674316),
            paint = "horn",
            offset = v1 * CFrame.Angles(0.5, 0, 0),
        }
    )

    v1 = CFrame.new(i7 * 1.5, 3.3, 2.6)
    table.insert(
        u367,
        {
            name = "HornTip",
            bone = "head",
            size = Vector3.new(0.5, 0.5, 1.399999976158142),
            paint = "accent",
            offset = v1 * CFrame.Angles(0.85, 0, 0),
        }
    )

    v5 = CFrame.new(i7 * 1.3, -1.7, -7.5)
    table.insert(
        u367,
        {
            name = "Tooth",
            bone = "head",
            size = Vector3.new(0.4000000059604645, 0.6000000238418579, 0.4000000059604645),
            paint = "horn",
            offset = v5,
        }
    )
end

v7 = CFrame.new(0, 2.3, -0.8)
table.insert(
    u367,
    {
        name = "Crest",
        bone = "head",
        size = Vector3.new(0.6000000238418579, 1.2999999523162842, 2.4000000953674316),
        paint = "accent",
        offset = v7 * CFrame.Angles(-0.25, 0, 0),
    }
)

v6 = CFrame.new(0, -0.45, -2.3)
table.insert(
    u367,
    {
        name = "Jaw",
        bone = "jaw",
        size = Vector3.new(3.200000047683716, 0.8999999761581421, 4.599999904632568),
        paint = "scale",
        offset = v6,
    }
)

v6 = CFrame.new(0, 0.1, -2.2)
table.insert(
    u367,
    {
        name = "Tongue",
        bone = "jaw",
        size = Vector3.new(1.7999999523162842, 0.30000001192092896, 3),
        paint = "accent",
        offset = v6,
    }
)

v6 = {-1, 1}
v7 = nil
v8 = nil

for i8, i9 in v6, v7, v8 do
    v5 = if not (i9 < 0) then "wingR1" else "wingL1"
    v1 = if not (i9 < 0) then "wingR2" else "wingL2"
    v2 = CFrame.new(i9 * 10 / 2, 0.15, -2.6)

    table.insert(
        u367,
        {
            name = "WingSpar",
            size = Vector3.new(10, 1, 1),
            paint = "spar",
            bone = v5,
            offset = v2,
        }
    )

    v2 = CFrame.new(i9 * 10 / 2, 0, 1)
    table.insert(
        u367,
        {
            name = "Wing",
            size = Vector3.new(10, 0.4000000059604645, 7),
            paint = "membrane",
            bone = v5,
            offset = v2,
        }
    )

    v2 = CFrame.new(i9 * 9 / 2, 0.1, -2.4)
    table.insert(
        u367,
        {
            name = "WingSpar",
            size = Vector3.new(9, 0.800000011920929, 0.800000011920929),
            paint = "spar",
            bone = v1,
            offset = v2,
        }
    )

    v2 = CFrame.new(i9 * 9 / 2, 0, 0.6)
    table.insert(
        u367,
        {
            name = "Wing",
            size = Vector3.new(9, 0.3499999940395355, 5.599999904632568),
            paint = "membrane",
            bone = v1,
            offset = v2,
        }
    )

    v2 = CFrame.new(i9 * 9.2, 0.1, -2.6)
    v4 = {
        name = "WingClaw",
        size = Vector3.new(0.699999988079071, 0.699999988079071, 1.600000023841858),
        paint = "horn",
        bone = v1,
        offset = v2,
    }

    table.insert(u367, v4)

    for i10 = 1, 3 do
        v4 = CFrame.new(i9 * (i10 / 3.5 * 9), 0, 4.2)
        table.insert(
            u367,
            {
                name = "WingFinger",
                size = Vector3.new(0.5, 0.30000001192092896, 2.200000047683716),
                paint = "membrane",
                bone = v1,
                offset = v4,
            }
        )
    end
end

local u261 = {}
v7 = {size = Vector3.new(3.799999952316284, 3.4000000953674316, 4.199999809265137), fin = 1.3}
v8 = {size = Vector3.new(3, 2.700000047683716, 4), fin = 1.1}
local v9 = {size = Vector3.new(2.299999952316284, 2.0999999046325684, 3.799999952316284), fin = 0.95}
local v10 = {size = Vector3.new(1.7000000476837158, 1.5, 3.5999999046325684), fin = 0.8}
v5 = {size = Vector3.new(1.2000000476837158, 1.100000023841858, 3.4000000953674316), fin = 0.7}
u261[1] = v7
u261[2] = v8
u261[3] = v9
u261[4] = v10
u261[5] = v5
local u267 = {"tail1", "tail2", "tail3", "tail4", "tail5"}

for i11, i12 in u261 do
    v2 = u267[i11]
    v3 = i12.size.Z / 2

    table.insert(
        u367,
        {
            name = "Tail",
            paint = "scale",
            bone = v2,
            size = i12.size,
            offset = CFrame.new(0, 0, v3),
        }
    )

    table.insert(
        u367,
        {
            name = "TailFin",
            paint = "accent",
            bone = v2,
            size = Vector3.new(0.5, i12.fin, 1.6),
            offset = CFrame.new(0, i12.size.Y / 2 + i12.fin / 2, v3),
        }
    )
end

v8 = CFrame.new(0, 0, 4.1)
table.insert(
    u367,
    {
        name = "TailSpade",
        bone = "tail5",
        size = Vector3.new(2.5999999046325684, 0.3499999940395355, 1.7999999523162842),
        paint = "accent",
        offset = v8,
    }
)

u557.SPECS = u367
u557.TAIL_BONES = u267
u557.FLAP_SPEED = 4.6
u557.SEAT = CFrame.new(0, 5.15, -1.3)
u557.MOUTH = CFrame.new(0, 0.4, -4.8)

function u557.palette(a1) -- Line: 145; types: a1: CFrame
    local v1 = Color3.new(0, 0, 0)
    local v2 = (Color3.fromRGB(34, 31, 42)):Lerp(a1, 0.12)

    return {
        scale = v2,
        belly = (Color3.fromRGB(66, 60, 76)):Lerp(a1, 0.1),
        accent = a1,
        membrane = a1:Lerp(v1, 0.42),
        spar = v2:Lerp(Color3.new(1, 1, 1), 0.08),
        eye = a1:Lerp(Color3.new(1, 1, 1), 0.45),
        horn = Color3.fromRGB(226, 214, 190),
        leather = Color3.fromRGB(116, 68, 38),
        blanket = a1,
        gold = Color3.fromRGB(244, 196, 64),
    }
end

function u557.specs(a1) -- Line: 163; upvalues: u367 (val); types: a1: boolean
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in u367, v2, v3 do
        if a1 or not j.saddle then
            table.insert(v1, j)
        end
    end

    return v1
end

function u557.bones(a1, a2) -- Line: 174; upvalues: u267 (val), u261 (val); types: a1: table, a2: table
    local v1
    local time = a1.time
    local flap = a1.flap
    local v2 = math.sin(flap)
    local v3 = (CFrame.new(0, -v2 * 0.35, 0)) * CFrame.Angles(v2 * 0.025, 0, 0)
    a2.body = v3
    local v4 = math.sin(time * 1.7) * 0.05
    local v5 = v3 * CFrame.new(0, 0.9, -8.4) * CFrame.Angles(v4 + 0.32, 0, 0)
    local v6 = v5 * CFrame.new(0, 0, -3.2)
        * CFrame.Angles(math.sin(time * 1.7 - 0.6) * 0.05 + 0.12, 0, 0)
    local v7 = v6 * CFrame.new(0, 0, -3) * CFrame.Angles(-0.42 - v4 * 1.5, 0, 0)
    a2.neck1 = v5
    a2.neck2 = v6
    a2.head = v7
    a2.jaw = v7 * CFrame.new(0, -1.55, -3.6)
        * CFrame.Angles(math.clamp(a1.jaw, 0, 1) * -0.55, 0, 0)
    v7 = v2 * 0.6 + 0.12
    v6 = math.sin(flap - 0.9) * 0.5 + 0.18
    v5 = v3 * CFrame.new(-3.4, 2.2, -2.6) * CFrame.Angles(0, 0, -v7)
    v4 = v3 * CFrame.new(3.4, 2.2, -2.6) * CFrame.Angles(0, 0, v7)
    a2.wingL1 = v5
    a2.wingR1 = v4
    a2.wingL2 = v5 * CFrame.new(-10, 0, 0) * CFrame.Angles(0, 0.28, 0)
        * CFrame.Angles(0, 0, -v6)
    a2.wingR2 = v4 * CFrame.new(10, 0, 0) * CFrame.Angles(0, -0.28, 0)
        * CFrame.Angles(0, 0, v6)
    v7 = v3 * CFrame.new(0, 0.6, 7)
    local v8 = nil
    local v9 = nil
    local v10 = a2

    for i, j in u267, v8, v9 do
        v1 = v7
            * CFrame.Angles(0, (math.sin(time * 2.1 - i * 0.75)) * (i * 0.03 + 0.1), 0)
        v7 = v1
            * CFrame.Angles(if i ~= 1 then math.sin(time * 1.3 - i) * 0.03 + -0.03 else 0.06, 0, 0)
        v10[j] = v7
        v7 = v7 * CFrame.new(0, 0, u261[i].size.Z - 0.3)
    end

    return v10
end

function u557.pose(a1, a2, a3, a4, a5)
    -- Line: 211
    -- upvalues: u557 (val)
    -- types: a1: userdata, a2: table, a3: table, a4: table, a5: table
    local v1
    u557.bones(a3, a4)

    for i, j in a2 do
        v1 = a1 * a4[j.bone]
        a5[i] = v1 * j.offset
    end

    return a5
end

function u557.seat(a1, a2) -- Line: 220; upvalues: u557 (val); types: a1: userdata, a2: number
    local v1 = math.sin(a2)
    return a1 * CFrame.new(0, -v1 * 0.35, 0) * CFrame.Angles(v1 * 0.025, 0, 0)
        * u557.SEAT
end

function u557.mouth(a1, a2) -- Line: 226; upvalues: u557 (val); types: a1: userdata, a2: table
    return (a1 * u557.bones(
        a2,
        {}
    ).jaw * u557.MOUTH).Position
end

function u557.build(a1, a2, a3, a4, a5)
    -- Line: 243
    -- upvalues: u557 (val)
    -- types: a1: userdata?, a2: CFrame, a3: table, a4: string?, a5: userdata?
    local Part, WeldConstraint, v1
    local Model = Instance.new("Model")
    Model.Name = a4 or "Dragon"
    local v2 = u557.palette(a2)
    local v3 = u557.pose(
        a5 or CFrame.identity,
        a3,
        {time = 0, flap = 0, jaw = 0},
        {},
        {}
    )
    local v4 = {}
    local v5 = {}
    local v6 = {}
    local v7 = {}
    local v8 = nil
    local v9 = nil
    local v10 = a1

    for i, j in a3, v8, v9 do
        Part = Instance.new("Part")
        Part.Name = j.name
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Massless = true
        Part.Size = j.size
        Part.CFrame = v3[i]
        Part.Color = v2[j.paint]
        Part.Material = if j.paint ~= "eye" then
            Enum.Material.SmoothPlastic
        else
            Enum.Material.Neon
        Part.CastShadow = 40 < j.size.X * j.size.Y * j.size.Z
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        v1 = v7[j.bone]

        if not v1 then
            Part.Anchored = true
            v7[j.bone] = Part

            table.insert(v5, Part)
            table.insert(v6, j)
        else
            Part.Anchored = false
            WeldConstraint = Instance.new("WeldConstraint")
            WeldConstraint.Part0 = v1
            WeldConstraint.Part1 = Part
            WeldConstraint.Parent = Part
        end

        Part.Parent = Model
        table.insert(v4, Part)
    end

    Model.PrimaryPart = v4[1]

    if v10 then
        Model.Parent = v10
    end

    return {model = Model, parts = v4, movers = v5, moverSpecs = v6}
end

return u557