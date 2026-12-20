-- Script path: game:GetService("ReplicatedStorage").Shared.GeneratorGem
-- Decompile time: 15.16 ms

local v1 = {}
local new = Vector3.new

function v1.build(a1, a2) -- Line: 8; upvalues: new (val); types: a1: string, a2: boolean?
    local v1
    local Model = Instance.new("Model")
    Model.Name = if a1 ~= "diamond" then "EmeraldGem" else "DiamondGem"

    local function cut(a1, a2, a3, a4)
        -- Line: 12
        -- upvalues: Model (val)
        -- types: a1: string, a2: vector, a3: userdata, a4: string
        local Part = Instance.new("Part")
        Part.Name = a1
        Part.Size = a2 * 0.18
        Part.CFrame = a3.Rotation + a3.Position * 0.18
        Part.Anchored = true
        Part.CanTouch = false
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CastShadow = false
        Part.Color = Color3.fromHex(a4)
        Part.Material = Enum.Material.SmoothPlastic
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Parent = Model

        return Part
    end

    local function layer(a1, a2, a3, a4)
        -- Line: 30
        -- upvalues: cut (val), new (upval), Model (val)
        -- types: a1: number, a2: number, a3: number, a4: string
        local v1 = cut("Cut", new(a2, a3, a2), CFrame.new(0, a1, 0), a4)

        if a1 == 0 then
            Model.PrimaryPart = v1
        end
    end

    local function facets(a1, a2_2, a3, a4, a5, a6, a7)
        -- Line: 37
        -- upvalues: a2 (val), cut (val), new (upval)
        -- types: a1: number, a2_2: number, a3: number, a4: number, a5: number, a6: string, a7: boolean?
        local v1, v2

        if a2 then
            return
        end

        local v3, v4, v5, v6, v7, v8, v9 = a1, a2_2, a3, a4, a5, a6, a7

        for i = 0, 3 do
            v1 = (CFrame.Angles(0, i * 3.141592653589793 / 2, 0)) * CFrame.new(v3, v4, v5)
            v2 = cut("Facet", new(v6, v7, 0.16), v1, v8)

            if v9 then
                v2.Material = Enum.Material.Neon
            end
        end
    end

    if a1 ~= "diamond" then
        v1 = CFrame.new(0, -5.5, 0)
        cut("Cut", Vector3.new(4, 1, 4), v1, "05493D")

        v1 = CFrame.new(0, -4.5, 0)
        cut("Cut", Vector3.new(6, 1, 6), v1, "067453")

        v1 = CFrame.new(0, -3.5, 0)
        cut("Cut", Vector3.new(8, 1, 8), v1, "069D63")

        v1 = CFrame.new(0, 0, 0)
        Model.PrimaryPart = cut("Cut", Vector3.new(10, 6, 10), v1, "1FDC80")
        v1 = CFrame.new(0, 3.5, 0)

        cut("Cut", Vector3.new(8, 1, 8), v1, "52F59D")

        v1 = CFrame.new(0, 4.5, 0)
        cut("Cut", Vector3.new(6, 1, 6), v1, "86FFBB")

        v1 = CFrame.new(0, 5.5, 0)
        cut("Cut", Vector3.new(4, 1, 4), v1, "B7FFE1")
        facets(0, 0, 5, 6, 4, "0CA661")
        facets(-3.5, 1.5, 5, 1, 3, "B6FFDA")
        facets(-2, 3.5, 4, 2, 1, "D8FFF0", true)

        return Model
    end

    v1 = CFrame.new(0, -4.5, 0)
    cut("Cut", Vector3.new(2, 1, 2), v1, "134567")

    v1 = CFrame.new(0, -3.5, 0)
    cut("Cut", Vector3.new(4, 1, 4), v1, "105D82")

    v1 = CFrame.new(0, -2.5, 0)
    cut("Cut", Vector3.new(6, 1, 6), v1, "08769C")

    v1 = CFrame.new(0, -1.5, 0)
    cut("Cut", Vector3.new(9, 1, 9), v1, "0C91B3")

    v1 = CFrame.new(0, 0, 0)
    Model.PrimaryPart = cut("Cut", Vector3.new(12, 2, 12), v1, "24CBE1")
    v1 = CFrame.new(0, 1.5, 0)

    cut("Cut", Vector3.new(10, 1, 10), v1, "57E0EE")

    v1 = CFrame.new(0, 2.5, 0)
    cut("Cut", Vector3.new(10, 1, 10), v1, "75EFF4")

    v1 = CFrame.new(0, 3.5, 0)
    cut("Cut", Vector3.new(8, 1, 8), v1, "A3F8F8")

    v1 = CFrame.new(0, 4.5, 0)
    cut("Cut", Vector3.new(6, 1, 6), v1, "DBFFFB")
    facets(-2.5, 2, 5, 1, 2, "E1FFFF")
    facets(-1, 2.5, 5, 2, 1, "EEFFFF", true)
    facets(3, 0, 6, 3, 2, "139ABF")

    return Model
end

return table.freeze(v1)