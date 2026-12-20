-- Script path: game:GetService("ReplicatedStorage").Shared.ChestModel
-- Decompile time: 330.21 ms

local Assets = require(script.Parent.Assets)
local Models = require(script.Parent.Models)
local PixelDraw = require(script.Parent.PixelDraw)
local v1 = {
    LOOKS = table.freeze({
        brawl = {
            art = "cosmetic",
            kind = "brawl",
            tint = Color3.fromRGB(68, 35, 26),
            inside = Color3.fromRGB(255, 190, 65),
        },
        mythic = {
            art = "epic",
            kind = "mythic",
            tint = Color3.fromRGB(40, 18, 68),
            inside = Color3.fromRGB(182, 110, 255),
        },
        cape_chest = {
            art = "cosmetic",
            tint = Color3.fromRGB(255, 226, 170),
            inside = Color3.fromRGB(255, 214, 90),
        },
        epic_cape_chest = {
            art = "epic",
            kind = "fire",
            tint = Color3.fromRGB(255, 110, 60),
            inside = Color3.fromRGB(255, 120, 40),
        },
        group_rewards = {
            art = "group",
            kind = "moss",
            tint = Color3.fromRGB(140, 200, 100),
            inside = Color3.fromRGB(130, 255, 90),
        },
        wood = {
            art = "cosmetic",
            kind = "wood",
            tint = Color3.fromRGB(238, 198, 138),
            inside = Color3.fromRGB(255, 200, 95),
        },
        iron = {
            art = "cosmetic",
            kind = "iron",
            tint = Color3.fromRGB(198, 214, 232),
            inside = Color3.fromRGB(150, 210, 255),
        },
        gold = {
            art = "cosmetic",
            kind = "gold",
            tint = Color3.fromRGB(255, 214, 92),
            inside = Color3.fromRGB(255, 210, 75),
        },
        diamond = {
            art = "cosmetic",
            kind = "diamond",
            tint = Color3.fromRGB(130, 232, 255),
            inside = Color3.fromRGB(100, 240, 255),
        },
    }),
    plain = function(a1) -- Line: 109; types: a1: userdata
        return {art = "cosmetic", tint = a1, inside = a1:Lerp(Color3.new(1, 1, 1), 0.3)}
    end,
    INSIDE_DEPTH = 6,
}
local INSIDE_DEPTH = v1.INSIDE_DEPTH
local NormalId = Enum.NormalId
local u122 = {
    NormalId.Top,
    NormalId.Bottom,
    NormalId.Front,
    NormalId.Back,
    NormalId.Left,
    NormalId.Right,
}

local function mark(a1, a2, a3, a4, a5, a6)
    -- Line: 120
    -- types: a1: userdata, a3: string, a4: vector, a5: vector, a6: number
    local v1 = "Pixel" .. a2.Name
    a1:SetAttribute(v1, a3)
    a1:SetAttribute(v1 .. "Right", a4)
    a1:SetAttribute(v1 .. "Down", a5)
    a1:SetAttribute(v1 .. "Light", a6)
end

local function insideFace(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 135
    -- upvalues: Assets (val), Models (val), PixelDraw (val)
    -- types: a1: userdata, a3: string, a4: string, a5: string?, a6: vector, a7: vector, a8: number?, a9: number?
    local v1
    local v2 = if not a8 then 1 else if not a9 then 1 else a8 / a9
    local v3 = Assets.image((("%*_%*"):format(a3, a4)))

    if v3 ~= "" then
        v1 = Models.faceImage(a1, a2, v3, Vector2.zero, Vector2.new(256, (math.round(256 * v2))), a6, a7, 250)
        local Parent = v1.Parent

        if Parent and Parent:IsA("SurfaceGui") then
            Parent.ClipsDescendants = false
        end

        v1:SetAttribute("OwnArt", true)

        return
    end

    v3 = PixelDraw.get((("%*_%*"):format(a3, a4)))

    if not v3 then
        v3 = if not a5 then "" else Assets.image(a5)

        if v3 ~= "" then
            local Parent_2 = Models.faceImage(a1, a2, v3, Vector2.zero, Vector2.new(224, (math.round(224 * v2))), a6, a7, 250).Parent

            if Parent_2 and Parent_2:IsA("SurfaceGui") then
                Parent_2.ClipsDescendants = false
            end
        end

        return
    end

    v1 = ("%*_%*"):format(a3, a4)
    local v4 = "Pixel" .. a2.Name

    a1:SetAttribute(v4, v1)
    a1:SetAttribute(v4 .. "Right", a6)
    a1:SetAttribute(v4 .. "Down", a7)
    a1:SetAttribute(v4 .. "Light", 0.7)
    a1:SetAttribute(("Pixel%*Rows"):format(a2.Name), (math.round(v3.h * v2)))
end

local function deco(a1, a2, a3, a4, a5, a6)
    -- Line: 183
    -- types: a1: string, a2: vector, a3: userdata, a4: userdata, a6: userdata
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
    Part.CFrame = a3
    Part.Color = a4
    Part.Material = a5
    Part.Parent = a6

    return Part
end

local function halves(a1, a2, a3, a4)
    -- Line: 213
    -- upvalues: Assets (val), PixelDraw (val), Models (val), NormalId (val), INSIDE_DEPTH (val), insideFace (val)
    -- types: a1: number, a2: userdata, a3: userdata, a4: table
    local u4 = a1 / 16
    local art = a4.art
    local entity_chest_faces = Assets.image("entity_chest_faces")
    local u19 = PixelDraw.get((("chest_ext_top_%*"):format(art))) ~= nil
    local u26 = a3:GetAttribute("Voxel") == true
    local u31 = if a4.kind ~= "fire" then 1 else 0.6
    local u37 = true

    if a4.kind ~= "brawl" then
        u37 = a4.kind == "mythic"
    end

    local u47 = if not u37 then Models.chest(a1) else nil

    local function piece(a1, a2_2, a3_2)
        -- Line: 222
        -- upvalues: u47 (val), a4 (val), u4 (val), a2 (val), a3 (val)
        -- types: a1: string, a2_2: vector, a3_2: vector
        local Part = Instance.new("Part")
        Part.Name = a1
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanTouch = false
        Part.CastShadow = true
        Part.Material = Enum.Material.SmoothPlastic
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        local Color = if not u47 then a4.tint else u47.Color
        Part.Color = Color
        Part.Size = a2_2 * u4
        Part.CFrame = a2 * CFrame.new(a3_2 * u4)
        Part.Parent = a3

        return Part
    end

    local function skin(a1, a2, a3, a4, a5, a6, a7, a8, a9)
        -- Line: 239
        -- upvalues: u37 (val), u19 (val), art (val), u31 (val), u26 (val), entity_chest_faces (val), Models (upval)
        -- types: a1: userdata, a3: string, a4: number, a5: number, a6: number, a7: number, a8: vector, a9: vector
        local v1

        if u37 then
            return
        end

        if u19 then
            v1 = ("chest_ext_%*_%*"):format(a3, art)
            local v2 = "Pixel" .. a2.Name

            a1:SetAttribute(v2, v1)
            a1:SetAttribute(v2 .. "Right", a8)
            a1:SetAttribute(v2 .. "Down", a9)
            a1:SetAttribute(v2 .. "Light", u31)

            return
        end

        if not u26 then
            if entity_chest_faces ~= "" then
                local Parent = Models.faceImage(a1, a2, entity_chest_faces, Vector2.new(a4, a5), Vector2.new(a6, a7), a8, a9, 250).Parent

                if Parent and Parent:IsA("SurfaceGui") then
                    Parent.ClipsDescendants = false
                end
            end

            return
        end

        v1 = "Pixel" .. a2.Name
        a1:SetAttribute(v1, "chest_faces")
        a1:SetAttribute(v1 .. "Right", a8)
        a1:SetAttribute(v1 .. "Down", a9)
        a1:SetAttribute(v1 .. "Light", 1)
        a1:SetAttribute(("Pixel%*Rect"):format(a2.Name), (Rect.new(a4, a5, a4 + a6, a5 + a7)))
    end

    local v1 = piece("BaseFront", Vector3.new(14, 9, 1), (Vector3.new(0, -2.5, -6.5)))

    skin(v1, NormalId.Front, "base_front", 0, 5, 14, 9, Vector3.new(-1, -0, -0), (Vector3.new(-0, -1, -0)))
    skin(v1, NormalId.Left, "base_edge_a", 32, 5, 1, 9, Vector3.new(0, 0, 1), (Vector3.new(-0, -1, -0)))
    skin(v1, NormalId.Right, "base_edge_b", 61, 5, 1, 9, Vector3.new(-0, -0, -1), (Vector3.new(-0, -1, -0)))

    local v2 = piece("BaseBack", Vector3.new(14, 9, 1), (Vector3.new(0, -2.5, 6.5)))
    skin(v2, NormalId.Back, "base_back", 16, 5, 14, 9, Vector3.new(1, 0, 0), (Vector3.new(-0, -1, -0)))
    skin(v2, NormalId.Left, "base_edge_b", 45, 5, 1, 9, Vector3.new(0, 0, 1), (Vector3.new(-0, -1, -0)))
    skin(v2, NormalId.Right, "base_edge_a", 48, 5, 1, 9, Vector3.new(-0, -0, -1), (Vector3.new(-0, -1, -0)))

    local v3 = piece("BaseLeft", Vector3.new(1, 9, 12), (Vector3.new(-6.5, -2.5, 0)))
    skin(v3, NormalId.Left, "base_side", 33, 5, 12, 9, Vector3.new(0, 0, 1), (Vector3.new(-0, -1, -0)))

    local v4 = piece("BaseRight", Vector3.new(1, 9, 12), (Vector3.new(6.5, -2.5, 0)))
    skin(v4, NormalId.Right, "base_side", 49, 5, 12, 9, Vector3.new(-0, -0, -1), (Vector3.new(-0, -1, -0)))

    local v5 = 2 - INSIDE_DEPTH
    local v6 = piece("BaseFloor", Vector3.new(12, v5 + 7, 12), (Vector3.new(0, (v5 - 7) / 2, 0)))

    skin(v6, NormalId.Bottom, "bottom", 81, 1, 12, 12, Vector3.new(1, 0, 0), (Vector3.new(-0, -0, -1)))

    v5 = piece("Lid", Vector3.new(14, 5, 14), (Vector3.new(0, 4.5, 0)))
    skin(v5, NormalId.Front, "lid_front", 0, 0, 14, 5, Vector3.new(-1, -0, -0), (Vector3.new(-0, -1, -0)))
    skin(v5, NormalId.Back, "lid_back", 16, 0, 14, 5, Vector3.new(1, 0, 0), (Vector3.new(-0, -1, -0)))
    skin(v5, NormalId.Left, "lid_side", 32, 0, 14, 5, Vector3.new(0, 0, 1), (Vector3.new(-0, -1, -0)))
    skin(v5, NormalId.Right, "lid_side", 48, 0, 14, 5, Vector3.new(-0, -0, -1), (Vector3.new(-0, -1, -0)))
    skin(v5, NormalId.Top, "top", 64, 0, 14, 14, Vector3.new(-1, -0, -0), (Vector3.new(-0, -0, -1)))

    if not u37 then
        for i, j in {
            {wide = 14, right = Vector3.new(1, 0, 0), part = v1, face = NormalId.Back},
            {
                wide = 14,
                right = Vector3.new(-1, -0, -0),
                part = v2,
                face = NormalId.Front,
            },
            {
                wide = 12,
                right = Vector3.new(-0, -0, -1),
                part = v3,
                face = NormalId.Right,
            },
            {wide = 12, right = Vector3.new(0, 0, 1), part = v4, face = NormalId.Left},
        } do
            insideFace(j.part, j.face, "chest_inside_wall", art, "chest_inside_floor", j.right, Vector3.new(-0, -1, -0), 9, j.wide)
        end

        insideFace(v6, NormalId.Top, "chest_inside_floor", art, "chest_inside_floor", Vector3.new(-1, -0, -0), (Vector3.new(-0, -0, -1)))
        insideFace(v5, NormalId.Bottom, "chest_lid_inside", art, "chest_lid_inside", Vector3.new(-1, -0, -0), (Vector3.new(0, 0, 1)))
    end

    v5:SetAttribute("Lid", true)

    local v7 = u47 and u47:FindFirstChild("Latch")
    local v8 = u47

    if v8 then
        v8 = u19

        if not v8 then
            v8 = true

            if a4.kind ~= "iron" then
                v8 = true

                if a4.kind ~= "gold" then
                    v8 = a4.kind == "diamond"
                end
            end
        end
    end

    if v8 then
        local v9 = if a4.kind ~= "iron" then
            if a4.kind ~= "diamond" then
                Color3.fromRGB(240, 186, 52)
            else
                Color3.fromRGB(190, 240, 255)
        else
            Color3.fromRGB(168, 182, 200)
        local v10 = a2 * CFrame.new(0, u4 * 2, u4 * -7.55)
        local v11 = Vector3.new(2.0999999046325684, 3.799999952316284, 1) * u4
        local Metal = Enum.Material.Metal
        local v12 = Instance.new("Part")
        v12.Name = "Latch"
        v12.Anchored = true
        v12.CanCollide = false
        v12.CanQuery = false
        v12.CanTouch = false
        v12.CastShadow = false
        v12.TopSurface = Enum.SurfaceType.Smooth
        v12.BottomSurface = Enum.SurfaceType.Smooth
        v12.Size = v11
        v12.CFrame = v10
        v12.Color = v9
        v12.Material = Metal
        v12.Parent = a3
        v12.Reflectance = 0.2

        v12:SetAttribute("Lid", true)

        v12 = if a4.kind ~= "fire" then
            if a4.kind ~= "iron" then
                if a4.kind ~= "gold" then
                    if a4.kind ~= "diamond" then
                        Color3.fromRGB(40, 220, 110)
                    else
                        Color3.fromRGB(95, 245, 255)
                else
                    Color3.fromRGB(255, 92, 52)
            else
                Color3.fromRGB(120, 205, 255)
        else
            Color3.fromRGB(255, 120, 30)
        v11 = Vector3.new(1, 1, 0.3199999928474426) * u4
        local v13 = v10 * CFrame.new(0, u4 * -0.55, u4 * -0.62)
        local Neon = Enum.Material.Neon
        v9 = Instance.new("Part")
        v9.Name = "LatchGem"
        v9.Anchored = true
        v9.CanCollide = false
        v9.CanQuery = false
        v9.CanTouch = false
        v9.CastShadow = false
        v9.TopSurface = Enum.SurfaceType.Smooth
        v9.BottomSurface = Enum.SurfaceType.Smooth
        v9.Size = v11
        v9.CFrame = v13
        v9.Color = v12
        v9.Material = Neon
        v9.Parent = a3

        v9:SetAttribute("Lid", true)
    elseif v7 and v7:IsA("BasePart") then
        local Weld = v7:FindFirstChildOfClass("Weld")

        if Weld then
            Weld:Destroy()
        end

        v7.Anchored = true
        v7.CFrame = a2 * CFrame.new(0, u4 * 2, u4 * -7.55)
        v7.Parent = v5

        v7:SetAttribute("Lid", true)
    end

    if u47 then
        u47:Destroy()
    end

    return {v1, v2, v3, v4, v6}, v5, Vector3.new(14, 9, 14) * u4, a2 * CFrame.new(0, u4 * -2.5, 0)
end

local function addFeet(a1, a2, a3, a4, a5)
    -- Line: 354
    -- types: a1: number, a2: userdata, a3: userdata, a4: userdata, a5: number
    local Metal, v1, v2, v3

    for i, j in {
        Vector2.new(-1, -1),
        Vector2.new(1, -1),
        Vector2.new(-1, 1),
        (Vector2.new(1, 1)),
    } do
        v2 = Vector3.new(2.4000000953674316, 0.699999988079071, 2.4000000953674316) * a1
        v3 = a2 * CFrame.new(j.X * 5.9 * a1, a1 * -7.35, j.Y * 5.9 * a1)
        Metal = Enum.Material.Metal
        v1 = Instance.new("Part")
        v1.Name = "Foot"
        v1.Anchored = true
        v1.CanCollide = false
        v1.CanQuery = false
        v1.CanTouch = false
        v1.CastShadow = false
        v1.TopSurface = Enum.SurfaceType.Smooth
        v1.BottomSurface = Enum.SurfaceType.Smooth
        v1.Size = v2
        v1.CFrame = v3
        v1.Color = a4
        v1.Material = Metal
        v1.Parent = a3
        v1.Reflectance = a5
    end
end

local function addTrim(a1, a2, a3, a4, a5, a6)
    -- Line: 369
    -- types: a1: number, a2: userdata, a3: userdata, a4: userdata, a5: userdata, a6: number
    local Metal, Metal_2, Metal_3, v1, v2, v3

    for i, j in {
        Vector2.new(-1, -1),
        Vector2.new(1, -1),
        Vector2.new(-1, 1),
        (Vector2.new(1, 1)),
    } do
        v2 = Vector3.new(1.2999999523162842, 8.600000381469727, 1.2999999523162842) * a1
        v3 = a2 * CFrame.new(j.X * 6.55 * a1, a1 * -2.5, j.Y * 6.55 * a1)
        Metal_2 = Enum.Material.Metal
        v1 = Instance.new("Part")
        v1.Name = "CornerTrim"
        v1.Anchored = true
        v1.CanCollide = false
        v1.CanQuery = false
        v1.CanTouch = false
        v1.CastShadow = false
        v1.TopSurface = Enum.SurfaceType.Smooth
        v1.BottomSurface = Enum.SurfaceType.Smooth
        v1.Size = v2
        v1.CFrame = v3
        v1.Color = a4
        v1.Material = Metal_2
        v1.Parent = a3
        v1.Reflectance = a6
        v2 = Vector3.new(1.2999999523162842, 4.599999904632568, 1.2999999523162842) * a1
        v3 = a2 * CFrame.new(j.X * 6.55 * a1, a1 * 4.55, j.Y * 6.55 * a1)
        Metal_3 = Enum.Material.Metal
        v1 = Instance.new("Part")
        v1.Name = "LidCornerTrim"
        v1.Anchored = true
        v1.CanCollide = false
        v1.CanQuery = false
        v1.CanTouch = false
        v1.CastShadow = false
        v1.TopSurface = Enum.SurfaceType.Smooth
        v1.BottomSurface = Enum.SurfaceType.Smooth
        v1.Size = v2
        v1.CFrame = v3
        v1.Color = a4
        v1.Material = Metal_3
        v1.Parent = a3
        v1.Reflectance = a6

        v1:SetAttribute("Lid", true)
    end

    for k, n in {-3.8, 3.8} do
        v2 = Vector3.new(1.2000000476837158, 0.4000000059604645, 14.300000190734863) * a1
        v3 = a2 * CFrame.new(n * a1, a1 * 7.22, 0)
        Metal = Enum.Material.Metal
        v1 = Instance.new("Part")
        v1.Name = "LidStrap"
        v1.Anchored = true
        v1.CanCollide = false
        v1.CanQuery = false
        v1.CanTouch = false
        v1.CastShadow = false
        v1.TopSurface = Enum.SurfaceType.Smooth
        v1.BottomSurface = Enum.SurfaceType.Smooth
        v1.Size = v2
        v1.CFrame = v3
        v1.Color = a5
        v1.Material = Metal
        v1.Parent = a3
        v1.Reflectance = a6

        v1:SetAttribute("Lid", true)
    end
end

local function fireExtras(a1, a2, a3)
    -- Line: 414
    -- upvalues: addFeet (val)
    -- types: a1: table, a2: userdata, a3: userdata
    local Metal, SmoothPlastic_2, v1, v2
    local px = a1.px
    local v3 = Color3.new()
    local SmoothPlastic = Enum.Material.SmoothPlastic
    local v4 = Instance.new("Part")
    v4.Name = "Glow"
    v4.Anchored = true
    v4.CanCollide = false
    v4.CanQuery = false
    v4.CanTouch = false
    v4.CastShadow = false
    v4.TopSurface = Enum.SurfaceType.Smooth
    v4.BottomSurface = Enum.SurfaceType.Smooth
    v4.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
    v4.CFrame = a2
    v4.Color = v3
    v4.Material = SmoothPlastic
    v4.Parent = a3
    v4.Transparency = 1
    local PointLight = Instance.new("PointLight")
    PointLight.Name = "Light"
    PointLight.Color = Color3.fromRGB(255, 120, 50)
    PointLight.Range = 8
    PointLight.Brightness = 0.6
    PointLight.Parent = v4
    local v5 = Color3.fromRGB(240, 186, 52)
    local v6 = Color3.fromRGB(70, 16, 18)

    addFeet(px, a2, a3, v5, 0.15)

    for i, j in {-1, 1} do
        v3 = a2 * CFrame.new(j * 5.5 * px, px * 7, px * 4.5)
            * CFrame.Angles(-0.20943951023931956, 0, (math.rad(-j * 28)))
        v1 = Vector3.new(2, 3, 2) * px
        v2 = v3 * CFrame.new(0, px * 1.5, 0)
        SmoothPlastic_2 = Enum.Material.SmoothPlastic
        v4 = Instance.new("Part")
        v4.Name = "Horn"
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.Size = v1
        v4.CFrame = v2
        v4.Color = v6
        v4.Material = SmoothPlastic_2
        v4.Parent = a3

        v4:SetAttribute("Lid", true)

        v1 = Vector3.new(1.2000000476837158, 2.4000000953674316, 1.2000000476837158) * px
        v2 = v3 * CFrame.new(j * 0.3 * px, px * 4, 0)
            * CFrame.Angles(0, 0, (math.rad(-j * 18)))
        Metal = Enum.Material.Metal
        v4 = Instance.new("Part")
        v4.Name = "HornTip"
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.Size = v1
        v4.CFrame = v2
        v4.Color = v5
        v4.Material = Metal
        v4.Parent = a3

        v4:SetAttribute("Lid", true)
    end
end

local function mossExtras(a1, a2, a3) -- Line: 459; types: a1: table, a2: userdata, a3: userdata
    local Grass, Grass_2, Part, SmoothPlastic, SmoothPlastic_2, face_3, new, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10,
        v11, v12, v13, v14, v15
    local px = a1.px
    local top = a1.top
    local u493 = Random.new(42)
    local u484 = {}
    local v16 = Color3.fromRGB(70, 130, 40)
    local v17 = Color3.fromRGB(96, 160, 50)
    u484[1] = v16
    u484[2] = v17
    u484[3] = Color3.fromRGB(56, 104, 34)

    local function green() -- Line: 463; upvalues: u484 (val), u493 (val)
        return u484[u493:NextInteger(1, #u484)]
    end

    v17 = {}

    for i = 1, 12 do
        v1 = nil
        v2 = nil

        if i > 4 then
            v3 = false

            for j = 1, 12 do
                v7 = u493:NextInteger(2, 4)
                v8 = u493:NextInteger(2, 4)
                v9 = u493:NextInteger(-5, 5)
                v10 = if not ((u493:NextNumber()) < 0.5) then 1 else -1
                v11 = if i % 2 ~= 0 then v8 else v7
                v12 = if i % 2 ~= 0 then v7 else v8
                v15 = 14 - v11
                v8 = math.clamp(if i % 2 ~= 0 then if not (v10 < 0) then 14 - v11 else 0 else v9 - v11 // 2 + 7, 0, v15)
                v15 = 14 - v12
                v7 = math.clamp(if i % 2 ~= 0 then v9 - v12 // 2 + 7 else if not (v10 < 0) then 14 - v12 else 0, 0, v15)
                v10 = true
                v13 = v8 + v11 - 1

                for k = v8, v13 do
                    v15 = v7 + v12 - 1

                    for n = v7, v15 do
                        if v17[("%*,%*"):format(k, n)] then
                            v10 = false
                        end
                    end
                end

                if v10 then
                    v13 = v8 + v11 - 1

                    for m = v8, v13 do
                        v15 = v7 + v12 - 1

                        for i5 = v7, v15 do
                            v17[(("%*,%*"):format(m, i5))] = true
                        end
                    end

                    v1 = Vector3.new(v11 * px, px * 0.6, v12 * px)
                    v2 = CFrame.new((v8 + v11 / 2 - 7) * px, top + px * 0.3, (v7 + v12 / 2 - 7) * px)
                    v3 = true
                    break
                end
            end

            if v3 then
                v5 = a2 * v2
                v6 = u484[u493:NextInteger(1, #u484)]
                Grass = Enum.Material.Grass
                v3 = Instance.new("Part")
                v3.Name = "Moss"
                v3.Anchored = true
                v3.CanCollide = false
                v3.CanQuery = false
                v3.CanTouch = false
                v3.CastShadow = false
                v3.TopSurface = Enum.SurfaceType.Smooth
                v3.BottomSurface = Enum.SurfaceType.Smooth
                v3.Size = v1
                v3.CFrame = v5
                v3.Color = v6
                v3.Material = Grass
                v3.Parent = a3

                v3:SetAttribute("Lid", true)
            end
        else
            v3 = u493:NextInteger(3, 5)
            v4 = u493:NextInteger(2, 5)
            v5 = u493:NextInteger(-6 + v4 // 2, 6 - (v4 + 1) // 2)
            v7 = px * 7 + 0.04 + 0.06
            v6 = v7 + (if i <= 2 then 0 else 0.16)
            v1 = Vector3.new(0.12, v3 * px, v4 * px)
            new = CFrame.new
            v9 = top - v3 * px / 2
            v5 = a2 * (new(if i % 2 ~= 0 then -v6 else v6, v9, v5 * px))
            v6 = u484[u493:NextInteger(1, #u484)]
            Grass = Enum.Material.Grass
            v3 = Instance.new("Part")
            v3.Name = "Moss"
            v3.Anchored = true
            v3.CanCollide = false
            v3.CanQuery = false
            v3.CanTouch = false
            v3.CastShadow = false
            v3.TopSurface = Enum.SurfaceType.Smooth
            v3.BottomSurface = Enum.SurfaceType.Smooth
            v3.Size = v1
            v3.CFrame = v5
            v3.Color = v6
            v3.Material = Grass
            v3.Parent = a3

            v3:SetAttribute("Lid", true)
        end
    end

    local v18 = {
        {face = Vector3.new(-0, -0, -1), along = Vector3.new(1, 0, 0), at = -4.5},
        {face = Vector3.new(-0, -0, -1), along = Vector3.new(1, 0, 0), at = 3.5},
        {face = Vector3.new(-0, -0, -1), along = Vector3.new(1, 0, 0), at = 5.5},
        {face = Vector3.new(-1, -0, -0), along = Vector3.new(0, 0, 1), at = -2.5},
        {face = Vector3.new(-1, -0, -0), along = Vector3.new(0, 0, 1), at = 4},
        {face = Vector3.new(1, 0, 0), along = Vector3.new(0, 0, 1), at = -4},
        {face = Vector3.new(1, 0, 0), along = Vector3.new(0, 0, 1), at = 1.5},
    }

    for i6, i7 in v18 do
        face_3 = i7.face
        v17[(("%*:%*"):format(face_3, i7.at))] = true
    end

    local v19 = nil
    v1 = nil

    for i8, i9 in v18, v19, v1 do
        v4 = u493:NextInteger(3, 7)
        v5 = i9.face * (px * 7 + 0.04 + 0.03)
        v6 = v5 + i9.along * i9.at * px
            + Vector3.new(0, 1, 0) * (2 - v4 / 2) * px
        v7 = (i9.along * 1 + Vector3.new(0, 1, 0) * v4) * px
            + i9.face:Abs() * 0.06
        v8 = a2 * CFrame.new(v6)
        v9 = Color3.fromRGB(64, 124, 36)
        SmoothPlastic = Enum.Material.SmoothPlastic
        Part = Instance.new("Part")
        Part.Name = "Vine"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Size = v7
        Part.CFrame = v8
        Part.Color = v9
        Part.Material = SmoothPlastic
        Part.Parent = a3

        for i10 = 1, 2 do
            v11 = u493:NextNumber()

            if v11 < 0.7 then
                v7 = 2 - u493:NextInteger(1, v4 - 1)
                v6 = if i10 ~= 1 then 1 else -1
                v11 = ("%*:%*:%*"):format(i9.face, i9.at + v6, v7)

                if not v17[v11] and not v17[("%*:%*"):format(i9.face, i9.at + v6)] then
                    v17[v11] = true
                    v11 = v5 + i9.along * (i9.at + v6) * px
                        + Vector3.new(0, 1, 0) * (v7 - 0.5) * px
                        + i9.face * 0.01
                    v12 = (i9.along * 1 + Vector3.new(0, 1, 0)) * px
                        + i9.face:Abs() * 0.05
                    v13 = a2 * CFrame.new(v11)
                    v14 = u484[u493:NextInteger(1, #u484)]
                    SmoothPlastic_2 = Enum.Material.SmoothPlastic
                    v7 = Instance.new("Part")
                    v7.Name = "Leaf"
                    v7.Anchored = true
                    v7.CanCollide = false
                    v7.CanQuery = false
                    v7.CanTouch = false
                    v7.CastShadow = false
                    v7.TopSurface = Enum.SurfaceType.Smooth
                    v7.BottomSurface = Enum.SurfaceType.Smooth
                    v7.Size = v12
                    v7.CFrame = v13
                    v7.Color = v14
                    v7.Material = SmoothPlastic_2
                    v7.Parent = a3
                end
            end
        end
    end

    local v20 = {-1, 1}
    v19 = nil
    v1 = nil

    for i11, i12 in v20, v19, v1 do
        for i13 = 1, 3 do
            v18 = Vector3.new(u493:NextInteger(2, 3), u493:NextInteger(1, 2), (u493:NextInteger(2, 3)))
                * px
            v8 = a2
                * ((CFrame.new((i12 * 5.6 + u493:NextNumber(-0.8, 0.8)) * px, top + v18.Y / 2 + (i13 - 1) * 0.3 * px, (5.4 + u493:NextNumber(-0.8, 0.6)) * px))
                    * (CFrame.Angles(0, u493:NextNumber(-0.6, 0.6), 0)))
            v9 = u484[u493:NextInteger(1, #u484)]
            Grass_2 = Enum.Material.Grass
            v7 = Instance.new("Part")
            v7.Name = "Tuft"
            v7.Anchored = true
            v7.CanCollide = false
            v7.CanQuery = false
            v7.CanTouch = false
            v7.CastShadow = false
            v7.TopSurface = Enum.SurfaceType.Smooth
            v7.BottomSurface = Enum.SurfaceType.Smooth
            v7.Size = v18
            v7.CFrame = v8
            v7.Color = v9
            v7.Material = Grass_2
            v7.Parent = a3

            v7:SetAttribute("Lid", true)
        end
    end
end

local function woodExtras(a1, a2, a3)
    -- Line: 575
    -- upvalues: addFeet (val)
    -- types: a1: table, a2: userdata, a3: userdata
    addFeet(a1.px, a2, a3, Color3.fromRGB(72, 62, 54), 0.1)
end

local function keyExtras(a1, a2, a3, a4)
    -- Line: 581
    -- upvalues: addFeet (val)
    -- types: a1: table, a2: userdata, a3: userdata, a4: boolean
    local SmoothPlastic, SmoothPlastic_2, SmoothPlastic_28, SmoothPlastic_29, SmoothPlastic_3, SmoothPlastic_30,
        SmoothPlastic_31, SmoothPlastic_32, SmoothPlastic_33, SmoothPlastic_34, SmoothPlastic_4, SmoothPlastic_5,
        SmoothPlastic_6, SmoothPlastic_7, SmoothPlastic_8, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    local px = a1.px
    local fromRGB = Color3.fromRGB
    local v15 = if not a4 then fromRGB(192, 109, 52) else fromRGB(128, 62, 205)
    local v16 = if not a4 then fromRGB(239, 157, 77) else fromRGB(177, 94, 244)
    local v17 = if not a4 then fromRGB(148, 73, 36) else fromRGB(81, 40, 145)
    local v18 = if not a4 then fromRGB(112, 118, 135) else fromRGB(255, 185, 45)
    local v19 = if not a4 then fromRGB(200, 210, 222) else fromRGB(255, 233, 121)

    local function box(a1, a2_2, a3_2, a4, a5)
        -- Line: 590
        -- upvalues: px (val), a2 (val), a3 (val)
        -- types: a1: string, a2_2: vector, a3_2: userdata, a4: userdata, a5: boolean
        local v1 = a2_2 * px
        local v2 = a2 * a3_2
        local SmoothPlastic = Enum.Material.SmoothPlastic
        local v3 = Instance.new("Part")
        v3.Name = a1
        v3.Anchored = true
        v3.CanCollide = false
        v3.CanQuery = false
        v3.CanTouch = false
        v3.CastShadow = false
        v3.TopSurface = Enum.SurfaceType.Smooth
        v3.BottomSurface = Enum.SurfaceType.Smooth
        v3.Size = v1
        v3.CFrame = v2
        v3.Color = a4
        v3.Material = SmoothPlastic
        v3.Parent = a3

        if a5 then
            v3:SetAttribute("Lid", true)
        end
    end

    local function at(a1, a2, a3) -- Line: 596; upvalues: px (val); types: a1: number, a2: number, a3: number
        return CFrame.new(a1 * px, a2 * px, a3 * px)
    end

    local new = Vector3.new

    addFeet(px, a2, a3, if not a4 then fromRGB(57, 54, 65) else fromRGB(145, 70, 29), 0.08)

    for i = 0, 3 do
        v2 = CFrame.Angles(0, i * 3.141592653589793 / 2, 0)
        v3 = v2 * (CFrame.new(px * 0, px * -6.4, px * -7.25))
        v5 = Vector3.new(12, 1.100000023841858, 0.6000000238418579) * px
        v6 = a2 * v3
        SmoothPlastic = Enum.Material.SmoothPlastic
        v4 = Instance.new("Part")
        v4.Name = "Sill"
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.Size = v5
        v4.CFrame = v6
        v4.Color = v18
        v4.Material = SmoothPlastic
        v4.Parent = a3

        for j, k in {v17, v15, v16} do
            v10 = -4.8 + (j - 1) * 2.15
            v8 = v2 * (CFrame.new(px * 0, v10 * px, px * -7.1))
            v10 = Vector3.new(12, 1.899999976158142, 0.3400000035762787) * px
            v11 = a2 * v8
            SmoothPlastic_8 = Enum.Material.SmoothPlastic
            v9 = Instance.new("Part")
            v9.Name = "Board"
            v9.Anchored = true
            v9.CanCollide = false
            v9.CanQuery = false
            v9.CanTouch = false
            v9.CastShadow = false
            v9.TopSurface = Enum.SurfaceType.Smooth
            v9.BottomSurface = Enum.SurfaceType.Smooth
            v9.Size = v10
            v9.CFrame = v11
            v9.Color = k
            v9.Material = SmoothPlastic_8
            v9.Parent = a3
        end

        v3 = v2 * (CFrame.new(px * 0, px * 1.1, px * -7.25))
        v5 = Vector3.new(12, 1, 0.6000000238418579) * px
        v6 = a2 * v3
        SmoothPlastic_2 = Enum.Material.SmoothPlastic
        v4 = Instance.new("Part")
        v4.Name = "Rim"
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.Size = v5
        v4.CFrame = v6
        v4.Color = v1
        v4.Material = SmoothPlastic_2
        v4.Parent = a3
        v3 = v2 * (CFrame.new(px * 0, px * 2.85, px * -7.25))
        v5 = Vector3.new(12, 1, 0.6000000238418579) * px
        v6 = a2 * v3
        SmoothPlastic_3 = Enum.Material.SmoothPlastic
        v4 = Instance.new("Part")
        v4.Name = "LidRim"
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.Size = v5
        v4.CFrame = v6
        v4.Color = v18
        v4.Material = SmoothPlastic_3
        v4.Parent = a3

        v4:SetAttribute("Lid", true)

        v3 = v2 * (CFrame.new(px * 0, px * 4.65, px * -7.1))
        v5 = Vector3.new(12, 2.4000000953674316, 0.3400000035762787) * px
        v6 = a2 * v3
        SmoothPlastic_4 = Enum.Material.SmoothPlastic
        v4 = Instance.new("Part")
        v4.Name = "LidBoard"
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.Size = v5
        v4.CFrame = v6
        v4.Color = v15
        v4.Material = SmoothPlastic_4
        v4.Parent = a3

        v4:SetAttribute("Lid", true)

        v3 = v2 * (CFrame.new(px * 0, px * 6.45, px * -7.25))
        v5 = Vector3.new(12, 1, 0.6000000238418579) * px
        v6 = a2 * v3
        SmoothPlastic_5 = Enum.Material.SmoothPlastic
        v4 = Instance.new("Part")
        v4.Name = "LidEdge"
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.Size = v5
        v4.CFrame = v6
        v4.Color = v19
        v4.Material = SmoothPlastic_5
        v4.Parent = a3

        v4:SetAttribute("Lid", true)

        v3 = v2 * (CFrame.new(px * 6.65, px * -2.6, px * -6.65))
        v5 = Vector3.new(2, 8.800000190734863, 2) * px
        v6 = a2 * v3
        SmoothPlastic_6 = Enum.Material.SmoothPlastic
        v4 = Instance.new("Part")
        v4.Name = "Post"
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.Size = v5
        v4.CFrame = v6
        v4.Color = v18
        v4.Material = SmoothPlastic_6
        v4.Parent = a3
        v3 = v2 * (CFrame.new(px * 6.65, px * 4.7, px * -6.65))
        v5 = Vector3.new(2, 4.949999809265137, 2) * px
        v6 = a2 * v3
        SmoothPlastic_7 = Enum.Material.SmoothPlastic
        v4 = Instance.new("Part")
        v4.Name = "Cap"
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.Size = v5
        v4.CFrame = v6
        v4.Color = v18
        v4.Material = SmoothPlastic_7
        v4.Parent = a3

        v4:SetAttribute("Lid", true)
    end

    local v20 = {-1, 1}
    local v21 = nil
    local v22 = nil

    for n, m in v20, v21, v22 do
        v4 = m * 6.65
        v5 = CFrame.new(v4 * px, px * -5.5, px * -7.75)
        v7 = Vector3.new(0.9200000166893005, 0.9200000166893005, 0.30000001192092896) * px
        v8 = a2 * v5
        SmoothPlastic_29 = Enum.Material.SmoothPlastic
        v6 = Instance.new("Part")
        v6.Name = "Stud"
        v6.Anchored = true
        v6.CanCollide = false
        v6.CanQuery = false
        v6.CanTouch = false
        v6.CastShadow = false
        v6.TopSurface = Enum.SurfaceType.Smooth
        v6.BottomSurface = Enum.SurfaceType.Smooth
        v6.Size = v7
        v6.CFrame = v8
        v6.Color = v19
        v6.Material = SmoothPlastic_29
        v6.Parent = a3
        v5 = CFrame.new(v4 * px, px * 5.5, px * -7.75)
        v7 = Vector3.new(0.9200000166893005, 0.9200000166893005, 0.30000001192092896) * px
        v8 = a2 * v5
        SmoothPlastic_30 = Enum.Material.SmoothPlastic
        v6 = Instance.new("Part")
        v6.Name = "Stud"
        v6.Anchored = true
        v6.CanCollide = false
        v6.CanQuery = false
        v6.CanTouch = false
        v6.CastShadow = false
        v6.TopSurface = Enum.SurfaceType.Smooth
        v6.BottomSurface = Enum.SurfaceType.Smooth
        v6.Size = v7
        v6.CFrame = v8
        v6.Color = v19
        v6.Material = SmoothPlastic_30
        v6.Parent = a3

        v6:SetAttribute("Lid", true)

        v5 = CFrame.new(v4 * px, px * 7.3, px * 0)
        v7 = Vector3.new(1.9500000476837158, 0.8500000238418579, 15.199999809265137) * px
        v8 = a2 * v5
        SmoothPlastic_31 = Enum.Material.SmoothPlastic
        v6 = Instance.new("Part")
        v6.Name = "Strap"
        v6.Anchored = true
        v6.CanCollide = false
        v6.CanQuery = false
        v6.CanTouch = false
        v6.CastShadow = false
        v6.TopSurface = Enum.SurfaceType.Smooth
        v6.BottomSurface = Enum.SurfaceType.Smooth
        v6.Size = v7
        v6.CFrame = v8
        v6.Color = v18
        v6.Material = SmoothPlastic_31
        v6.Parent = a3

        v6:SetAttribute("Lid", true)

        v5 = CFrame.new((v4 - m * 0.6) * px, px * 7.73, px * 0)
        v7 = Vector3.new(0.41999998688697815, 0.23999999463558197, 15.100000381469727) * px
        v8 = a2 * v5
        SmoothPlastic_32 = Enum.Material.SmoothPlastic
        v6 = Instance.new("Part")
        v6.Name = "StrapEdge"
        v6.Anchored = true
        v6.CanCollide = false
        v6.CanQuery = false
        v6.CanTouch = false
        v6.CastShadow = false
        v6.TopSurface = Enum.SurfaceType.Smooth
        v6.BottomSurface = Enum.SurfaceType.Smooth
        v6.Size = v7
        v6.CFrame = v8
        v6.Color = v19
        v6.Material = SmoothPlastic_32
        v6.Parent = a3

        v6:SetAttribute("Lid", true)

        v5 = CFrame.new(8.38 * m * px, px * -2.7, px * 0)
        v6 = Vector3.new(0.8999999761581421, 0.8999999761581421, 5.400000095367432) * px
        v7 = a2 * v5
        SmoothPlastic_33 = Enum.Material.SmoothPlastic
        v4 = Instance.new("Part")
        v4.Name = "Handle"
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.Size = v6
        v4.CFrame = v7
        v4.Color = v1
        v4.Material = SmoothPlastic_33
        v4.Parent = a3

        for i5, i6 in {-2.3, 2.3} do
            v10 = CFrame.new(8.05 * m * px, px * -2.7, i6 * px)
            v12 = Vector3.new(1.649999976158142, 1.4500000476837158, 1.25) * px
            v13 = a2 * v10
            SmoothPlastic_34 = Enum.Material.SmoothPlastic
            v11 = Instance.new("Part")
            v11.Name = "HandleEnd"
            v11.Anchored = true
            v11.CanCollide = false
            v11.CanQuery = false
            v11.CanTouch = false
            v11.CastShadow = false
            v11.TopSurface = Enum.SurfaceType.Smooth
            v11.BottomSurface = Enum.SurfaceType.Smooth
            v11.Size = v12
            v11.CFrame = v13
            v11.Color = v18
            v11.Material = SmoothPlastic_34
            v11.Parent = a3
        end
    end

    v20 = {v16, v15, v16, v15}
    v21 = nil
    v22 = nil

    for i7, i8 in v20, v21, v22 do
        v5 = -5.4 + (i7 - 1) * 3.6
        v4 = CFrame.new(px * 0, px * 7.16, v5 * px)
        v6 = Vector3.new(11.4399995803833, 0.44999998807907104, 3.4000000953674316) * px
        v7 = a2 * v4
        SmoothPlastic_28 = Enum.Material.SmoothPlastic
        v5 = Instance.new("Part")
        v5.Name = "LidPlank"
        v5.Anchored = true
        v5.CanCollide = false
        v5.CanQuery = false
        v5.CanTouch = false
        v5.CastShadow = false
        v5.TopSurface = Enum.SurfaceType.Smooth
        v5.BottomSurface = Enum.SurfaceType.Smooth
        v5.Size = v6
        v5.CFrame = v7
        v5.Color = i8
        v5.Material = SmoothPlastic_28
        v5.Parent = a3

        v5:SetAttribute("Lid", true)
    end

    if not a3:GetAttribute("Voxel") then
        v20 = if not v14 then fromRGB(85, 46, 27) else fromRGB(42, 23, 79)
        v21 = CFrame.new(px * 0, px * 1.9, px * 0)
        v2 = Vector3.new(11.699999809265137, 0.30000001192092896, 11.699999809265137) * px
        v3 = a2 * v21
        local SmoothPlastic_9 = Enum.Material.SmoothPlastic
        v22 = Instance.new("Part")
        v22.Name = "LiningTrim"
        v22.Anchored = true
        v22.CanCollide = false
        v22.CanQuery = false
        v22.CanTouch = false
        v22.CastShadow = false
        v22.TopSurface = Enum.SurfaceType.Smooth
        v22.BottomSurface = Enum.SurfaceType.Smooth
        v22.Size = v2
        v22.CFrame = v3
        v22.Color = v1
        v22.Material = SmoothPlastic_9
        v22.Parent = a3

        v22:SetAttribute("Lid", true)

        v21 = CFrame.new(px * 0, px * 1.7, px * 0)
        v2 = Vector3.new(10.600000381469727, 0.25999999046325684, 10.600000381469727) * px
        v3 = a2 * v21
        local SmoothPlastic_10 = Enum.Material.SmoothPlastic
        v22 = Instance.new("Part")
        v22.Name = "Lining"
        v22.Anchored = true
        v22.CanCollide = false
        v22.CanQuery = false
        v22.CanTouch = false
        v22.CastShadow = false
        v22.TopSurface = Enum.SurfaceType.Smooth
        v22.BottomSurface = Enum.SurfaceType.Smooth
        v22.Size = v2
        v22.CFrame = v3
        v22.Color = v20
        v22.Material = SmoothPlastic_10
        v22.Parent = a3

        v22:SetAttribute("Lid", true)

        v21 = (CFrame.new(px * 0, px * 1.53, px * 0))
            * CFrame.Angles(0, 0.7853981633974483, 0)
        v2 = Vector3.new(4.199999809265137, 0.23999999463558197, 4.199999809265137) * px
        v3 = a2 * v21
        local SmoothPlastic_11 = Enum.Material.SmoothPlastic
        v22 = Instance.new("Part")
        v22.Name = "Inlay"
        v22.Anchored = true
        v22.CanCollide = false
        v22.CanQuery = false
        v22.CanTouch = false
        v22.CastShadow = false
        v22.TopSurface = Enum.SurfaceType.Smooth
        v22.BottomSurface = Enum.SurfaceType.Smooth
        v22.Size = v2
        v22.CFrame = v3
        v22.Color = v17
        v22.Material = SmoothPlastic_11
        v22.Parent = a3

        v22:SetAttribute("Lid", true)

        v21 = (CFrame.new(px * 0, px * 1.38, px * 0))
            * CFrame.Angles(0, 0.7853981633974483, 0)
        v2 = Vector3.new(3.0999999046325684, 0.23999999463558197, 3.0999999046325684) * px
        v3 = a2 * v21
        local SmoothPlastic_12 = Enum.Material.SmoothPlastic
        v22 = Instance.new("Part")
        v22.Name = "InlayFace"
        v22.Anchored = true
        v22.CanCollide = false
        v22.CanQuery = false
        v22.CanTouch = false
        v22.CastShadow = false
        v22.TopSurface = Enum.SurfaceType.Smooth
        v22.BottomSurface = Enum.SurfaceType.Smooth
        v22.Size = v2
        v22.CFrame = v3
        v22.Color = v20
        v22.Material = SmoothPlastic_12
        v22.Parent = a3

        v22:SetAttribute("Lid", true)
    end

    if v14 then
        v20 = fromRGB(44, 217, 252)
        v21 = fromRGB(193, 252, 255)
        v22 = CFrame.new(px * 0, px * 7.72, px * 0)
        v3 = Vector3.new(8, 0.800000011920929, 11) * px
        v4 = a2 * v22
        local SmoothPlastic_13 = Enum.Material.SmoothPlastic
        v2 = Instance.new("Part")
        v2.Name = "Crown"
        v2.Anchored = true
        v2.CanCollide = false
        v2.CanQuery = false
        v2.CanTouch = false
        v2.CastShadow = false
        v2.TopSurface = Enum.SurfaceType.Smooth
        v2.BottomSurface = Enum.SurfaceType.Smooth
        v2.Size = v3
        v2.CFrame = v4
        v2.Color = v17
        v2.Material = SmoothPlastic_13
        v2.Parent = a3

        v2:SetAttribute("Lid", true)

        v22 = CFrame.new(px * 0, px * 8, px * 0)
        v3 = Vector3.new(3.5999999046325684, 1.100000023841858, 12) * px
        v4 = a2 * v22
        local SmoothPlastic_14 = Enum.Material.SmoothPlastic
        v2 = Instance.new("Part")
        v2.Name = "CrownBand"
        v2.Anchored = true
        v2.CanCollide = false
        v2.CanQuery = false
        v2.CanTouch = false
        v2.CastShadow = false
        v2.TopSurface = Enum.SurfaceType.Smooth
        v2.BottomSurface = Enum.SurfaceType.Smooth
        v2.Size = v3
        v2.CFrame = v4
        v2.Color = v18
        v2.Material = SmoothPlastic_14
        v2.Parent = a3

        v2:SetAttribute("Lid", true)

        v22 = (CFrame.new(px * 0, px * 8.65, px * 0))
            * CFrame.Angles(0, 0.7853981633974483, 0)
        v3 = Vector3.new(2, 0.5199999809265137, 2) * px
        v4 = a2 * v22
        local SmoothPlastic_15 = Enum.Material.SmoothPlastic
        v2 = Instance.new("Part")
        v2.Name = "CrownStone"
        v2.Anchored = true
        v2.CanCollide = false
        v2.CanQuery = false
        v2.CanTouch = false
        v2.CastShadow = false
        v2.TopSurface = Enum.SurfaceType.Smooth
        v2.BottomSurface = Enum.SurfaceType.Smooth
        v2.Size = v3
        v2.CFrame = v4
        v2.Color = v20
        v2.Material = SmoothPlastic_15
        v2.Parent = a3

        v2:SetAttribute("Lid", true)

        v22 = CFrame.Angles(0, 0, 0.7853981633974483)
        v2 = (CFrame.new(px * 0, px * 1.65, px * -7.94)) * v22
        v4 = Vector3.new(5.099999904632568, 5.099999904632568, 0.8500000238418579) * px
        v5 = a2 * v2
        local SmoothPlastic_16 = Enum.Material.SmoothPlastic
        v3 = Instance.new("Part")
        v3.Name = "Bezel"
        v3.Anchored = true
        v3.CanCollide = false
        v3.CanQuery = false
        v3.CanTouch = false
        v3.CastShadow = false
        v3.TopSurface = Enum.SurfaceType.Smooth
        v3.BottomSurface = Enum.SurfaceType.Smooth
        v3.Size = v4
        v3.CFrame = v5
        v3.Color = v1
        v3.Material = SmoothPlastic_16
        v3.Parent = a3

        v3:SetAttribute("Lid", true)

        v2 = (CFrame.new(px * 0, px * 1.65, px * -8.54)) * v22
        v4 = Vector3.new(4.5, 4.5, 0.44999998807907104) * px
        v5 = a2 * v2
        local SmoothPlastic_17 = Enum.Material.SmoothPlastic
        v3 = Instance.new("Part")
        v3.Name = "Setting"
        v3.Anchored = true
        v3.CanCollide = false
        v3.CanQuery = false
        v3.CanTouch = false
        v3.CastShadow = false
        v3.TopSurface = Enum.SurfaceType.Smooth
        v3.BottomSurface = Enum.SurfaceType.Smooth
        v3.Size = v4
        v3.CFrame = v5
        v3.Color = v19
        v3.Material = SmoothPlastic_17
        v3.Parent = a3

        v3:SetAttribute("Lid", true)

        v2 = (CFrame.new(px * 0, px * 1.65, px * -9)) * v22
        v4 = Vector3.new(3.25, 3.25, 0.699999988079071) * px
        v5 = a2 * v2
        local SmoothPlastic_18 = Enum.Material.SmoothPlastic
        v3 = Instance.new("Part")
        v3.Name = "Crystal"
        v3.Anchored = true
        v3.CanCollide = false
        v3.CanQuery = false
        v3.CanTouch = false
        v3.CastShadow = false
        v3.TopSurface = Enum.SurfaceType.Smooth
        v3.BottomSurface = Enum.SurfaceType.Smooth
        v3.Size = v4
        v3.CFrame = v5
        v3.Color = v20
        v3.Material = SmoothPlastic_18
        v3.Parent = a3

        v3:SetAttribute("Lid", true)

        v2 = CFrame.new(px * 0, px * 2.45, px * -9.42) * v22
        v3 = Vector3.new(1.2999999523162842, 1.2999999523162842, 0.23999999463558197) * px
        v4 = a2 * v2
        local SmoothPlastic_19 = Enum.Material.SmoothPlastic
        v20 = Instance.new("Part")
        v20.Name = "Facet"
        v20.Anchored = true
        v20.CanCollide = false
        v20.CanQuery = false
        v20.CanTouch = false
        v20.CastShadow = false
        v20.TopSurface = Enum.SurfaceType.Smooth
        v20.BottomSurface = Enum.SurfaceType.Smooth
        v20.Size = v3
        v20.CFrame = v4
        v20.Color = v21
        v20.Material = SmoothPlastic_19
        v20.Parent = a3

        v20:SetAttribute("Lid", true)

        return
    end

    v20 = CFrame.new(px * -4.35, px * -2.18, px * -7.31)
    v22 = Vector3.new(2.3499999046325684, 0.4300000071525574, 0.2199999988079071) * px
    v2 = a2 * v20
    local SmoothPlastic_20 = Enum.Material.SmoothPlastic
    v21 = Instance.new("Part")
    v21.Name = "Grain"
    v21.Anchored = true
    v21.CanCollide = false
    v21.CanQuery = false
    v21.CanTouch = false
    v21.CastShadow = false
    v21.TopSurface = Enum.SurfaceType.Smooth
    v21.BottomSurface = Enum.SurfaceType.Smooth
    v21.Size = v22
    v21.CFrame = v2
    v21.Color = v17
    v21.Material = SmoothPlastic_20
    v21.Parent = a3
    v20 = CFrame.new(px * 3.6, px * -5.1, px * -7.31)
    v22 = Vector3.new(3.25, 0.4300000071525574, 0.2199999988079071) * px
    v2 = a2 * v20
    local SmoothPlastic_21 = Enum.Material.SmoothPlastic
    v21 = Instance.new("Part")
    v21.Name = "Grain"
    v21.Anchored = true
    v21.CanCollide = false
    v21.CanQuery = false
    v21.CanTouch = false
    v21.CastShadow = false
    v21.TopSurface = Enum.SurfaceType.Smooth
    v21.BottomSurface = Enum.SurfaceType.Smooth
    v21.Size = v22
    v21.CFrame = v2
    v21.Color = v15
    v21.Material = SmoothPlastic_21
    v21.Parent = a3
    v20 = CFrame.new(px * 3.9, px * 5.41, px * -7.31)
    v22 = Vector3.new(2.5999999046325684, 0.44999998807907104, 0.2199999988079071) * px
    v2 = a2 * v20
    local SmoothPlastic_22 = Enum.Material.SmoothPlastic
    v21 = Instance.new("Part")
    v21.Name = "Grain"
    v21.Anchored = true
    v21.CanCollide = false
    v21.CanQuery = false
    v21.CanTouch = false
    v21.CastShadow = false
    v21.TopSurface = Enum.SurfaceType.Smooth
    v21.BottomSurface = Enum.SurfaceType.Smooth
    v21.Size = v22
    v21.CFrame = v2
    v21.Color = v16
    v21.Material = SmoothPlastic_22
    v21.Parent = a3

    v21:SetAttribute("Lid", true)

    v20 = CFrame.new(px * 0, px * 1.6, px * -7.91)
    v22 = Vector3.new(4.5, 5.099999904632568, 0.800000011920929) * px
    v2 = a2 * v20
    local SmoothPlastic_23 = Enum.Material.SmoothPlastic
    v21 = Instance.new("Part")
    v21.Name = "Latch"
    v21.Anchored = true
    v21.CanCollide = false
    v21.CanQuery = false
    v21.CanTouch = false
    v21.CastShadow = false
    v21.TopSurface = Enum.SurfaceType.Smooth
    v21.BottomSurface = Enum.SurfaceType.Smooth
    v21.Size = v22
    v21.CFrame = v2
    v21.Color = v1
    v21.Material = SmoothPlastic_23
    v21.Parent = a3

    v21:SetAttribute("Lid", true)

    v20 = CFrame.new(px * 0, px * 1.6, px * -8.48)
    v21 = fromRGB(255, 182, 44)
    v2 = Vector3.new(3.5999999046325684, 4.199999809265137, 0.4399999976158142) * px
    v3 = a2 * v20
    local SmoothPlastic_24 = Enum.Material.SmoothPlastic
    v22 = Instance.new("Part")
    v22.Name = "Lock"
    v22.Anchored = true
    v22.CanCollide = false
    v22.CanQuery = false
    v22.CanTouch = false
    v22.CastShadow = false
    v22.TopSurface = Enum.SurfaceType.Smooth
    v22.BottomSurface = Enum.SurfaceType.Smooth
    v22.Size = v2
    v22.CFrame = v3
    v22.Color = v21
    v22.Material = SmoothPlastic_24
    v22.Parent = a3

    v22:SetAttribute("Lid", true)

    v20 = CFrame.new(px * 0, px * 3.43, px * -8.71)
    v21 = fromRGB(255, 225, 116)
    v2 = Vector3.new(3.450000047683716, 0.47999998927116394, 0.20999999344348907) * px
    v3 = a2 * v20
    local SmoothPlastic_25 = Enum.Material.SmoothPlastic
    v22 = Instance.new("Part")
    v22.Name = "LockEdge"
    v22.Anchored = true
    v22.CanCollide = false
    v22.CanQuery = false
    v22.CanTouch = false
    v22.CastShadow = false
    v22.TopSurface = Enum.SurfaceType.Smooth
    v22.BottomSurface = Enum.SurfaceType.Smooth
    v22.Size = v2
    v22.CFrame = v3
    v22.Color = v21
    v22.Material = SmoothPlastic_25
    v22.Parent = a3

    v22:SetAttribute("Lid", true)

    v20 = CFrame.new(px * 0, px * 2.1, px * -8.8)
    v22 = Vector3.new(1.5499999523162842, 1.399999976158142, 0.2800000011920929) * px
    v2 = a2 * v20
    local SmoothPlastic_26 = Enum.Material.SmoothPlastic
    v21 = Instance.new("Part")
    v21.Name = "Keyhole"
    v21.Anchored = true
    v21.CanCollide = false
    v21.CanQuery = false
    v21.CanTouch = false
    v21.CastShadow = false
    v21.TopSurface = Enum.SurfaceType.Smooth
    v21.BottomSurface = Enum.SurfaceType.Smooth
    v21.Size = v22
    v21.CFrame = v2
    v21.Color = v1
    v21.Material = SmoothPlastic_26
    v21.Parent = a3

    v21:SetAttribute("Lid", true)

    v20 = CFrame.new(px * 0, px * 0.825, px * -8.8)
    v22 = Vector3.new(0.7799999713897705, 1.149999976158142, 0.2800000011920929) * px
    v2 = a2 * v20
    local SmoothPlastic_27 = Enum.Material.SmoothPlastic
    v21 = Instance.new("Part")
    v21.Name = "Keyslot"
    v21.Anchored = true
    v21.CanCollide = false
    v21.CanQuery = false
    v21.CanTouch = false
    v21.CastShadow = false
    v21.TopSurface = Enum.SurfaceType.Smooth
    v21.BottomSurface = Enum.SurfaceType.Smooth
    v21.Size = v22
    v21.CFrame = v2
    v21.Color = v1
    v21.Material = SmoothPlastic_27
    v21.Parent = a3

    v21:SetAttribute("Lid", true)
end

local function ironExtras(a1, a2, a3)
    -- Line: 660
    -- upvalues: addFeet (val), addTrim (val)
    -- types: a1: table, a2: userdata, a3: userdata
    local px = a1.px
    local v1 = Color3.fromRGB(142, 158, 178)
    local v2 = Color3.fromRGB(74, 84, 98)

    addFeet(px, a2, a3, v2, 0.25)
    addTrim(px, a2, a3, v1, v2, 0.22)
end

local function goldExtras(a1, a2, a3)
    -- Line: 669
    -- upvalues: addFeet (val), addTrim (val)
    -- types: a1: table, a2: userdata, a3: userdata
    local px = a1.px
    local v1 = Color3.fromRGB(245, 192, 54)
    local v2 = Color3.fromRGB(162, 114, 28)

    addFeet(px, a2, a3, v2, 0.2)
    addTrim(px, a2, a3, v1, v2, 0.22)
end

local function diamondExtras(a1, a2, a3)
    -- Line: 679
    -- upvalues: addFeet (val), addTrim (val)
    -- types: a1: table, a2: userdata, a3: userdata
    local px = a1.px
    local v1 = Color3.fromRGB(36, 92, 138)
    local v2 = Color3.fromRGB(175, 240, 255)
    local v3 = Color3.fromRGB(108, 242, 255)

    addFeet(px, a2, a3, v1, 0.3)
    addTrim(px, a2, a3, v1, v2, 0.28)

    local v4 = Vector3.new(3.4000000953674316, 0.2800000011920929, 3.4000000953674316) * px
    local v5 = a2 * CFrame.new(0, px * 7.16, 0) * CFrame.Angles(0, 0.7853981633974483, 0)
    local Metal = Enum.Material.Metal
    v2 = Instance.new("Part")
    v2.Name = "DiamondBezel"
    v2.Anchored = true
    v2.CanCollide = false
    v2.CanQuery = false
    v2.CanTouch = false
    v2.CastShadow = false
    v2.TopSurface = Enum.SurfaceType.Smooth
    v2.BottomSurface = Enum.SurfaceType.Smooth
    v2.Size = v4
    v2.CFrame = v5
    v2.Color = v1
    v2.Material = Metal
    v2.Parent = a3
    v2.Reflectance = 0.25

    v2:SetAttribute("Lid", true)

    v4 = Vector3.new(2.200000047683716, 0.3199999928474426, 2.200000047683716) * px
    v5 = a2 * CFrame.new(0, px * 7.36, 0) * CFrame.Angles(0, 0.7853981633974483, 0)
    local SmoothPlastic = Enum.Material.SmoothPlastic
    v2 = Instance.new("Part")
    v2.Name = "DiamondJewel"
    v2.Anchored = true
    v2.CanCollide = false
    v2.CanQuery = false
    v2.CanTouch = false
    v2.CastShadow = false
    v2.TopSurface = Enum.SurfaceType.Smooth
    v2.BottomSurface = Enum.SurfaceType.Smooth
    v2.Size = v4
    v2.CFrame = v5
    v2.Color = v3
    v2.Material = SmoothPlastic
    v2.Parent = a3
    v2.Reflectance = 0.25

    v2:SetAttribute("Lid", true)
end

function v1.build(a1, a2, a3, a4)
    -- Line: 709
    -- upvalues: halves (val), INSIDE_DEPTH (val), keyExtras (val), fireExtras (val), mossExtras (val), addFeet (val)
    -- upvalues: ironExtras (val), goldExtras (val), diamondExtras (val)
    -- types: a1: table, a2: number, a3: userdata, a4: userdata
    local v1 = a2 / 16
    local v2, v3, v4, v5 = halves(a2, a3, a4, a1)
    local v6 = table.clone(v2)

    table.insert(v6, v3)

    local v7 = nil
    local v8 = nil
    local v9, v10, v11 = a3, a1, a4

    for i, j in v6, v7, v8 do
        j.Color = v10.tint:Lerp(j.Color, 0.5)

        for k, n in j:GetDescendants() do
            if n:IsA("ImageLabel") and n:GetAttribute("OwnArt") ~= true then
                n.ImageColor3 = v10.tint
            end
        end
    end

    local v12 = Vector3.new(v1 * 11, 0.1, v1 * 11)
    v7 = v9 * CFrame.new(0, (2 - INSIDE_DEPTH) * v1 + 0.1, 0)
    local inside = v10.inside
    local SmoothPlastic = Enum.Material.SmoothPlastic
    v6 = Instance.new("Part")
    v6.Name = "Inside"
    v6.Anchored = true
    v6.CanCollide = false
    v6.CanQuery = false
    v6.CanTouch = false
    v6.CastShadow = false
    v6.TopSurface = Enum.SurfaceType.Smooth
    v6.BottomSurface = Enum.SurfaceType.Smooth
    v6.Size = v12
    v6.CFrame = v7
    v6.Color = inside
    v6.Material = SmoothPlastic
    v6.Parent = v11
    v6.Transparency = 1
    local PointLight = Instance.new("PointLight")
    PointLight.Name = "OpenLight"
    PointLight.Color = v10.inside
    PointLight.Range = 7
    PointLight.Brightness = 0.45
    PointLight.Enabled = false
    PointLight.Parent = v6
    v12 = {
        base = v2,
        lid = v3,
        baseSize = v4,
        baseCFrame = v5,
        inside = v6,
        px = v1,
        top = v1 * 7,
    }

    if v10.kind == "brawl" or v10.kind == "mythic" then
        keyExtras(v12, v9, v11, v10.kind == "mythic")
    elseif v10.kind == "fire" then
        fireExtras(v12, v9, v11)
    elseif v10.kind == "moss" then
        mossExtras(v12, v9, v11)
    elseif v10.kind == "wood" then
        addFeet(v12.px, v9, v11, Color3.fromRGB(72, 62, 54), 0.1)
    elseif v10.kind == "iron" then
        ironExtras(v12, v9, v11)
    elseif v10.kind == "gold" then
        goldExtras(v12, v9, v11)
    elseif v10.kind == "diamond" then
        diamondExtras(v12, v9, v11)
    end

    v11:SetAttribute("Hinge", v9 * (CFrame.new(0, v1 * 2, v1 * 7)))
    v11:SetAttribute("Px", v1)

    return v12
end

function v1.drawPixels(a1, a2) -- Line: 774; upvalues: u122 (val), PixelDraw (val); types: a1: userdata, a2: number
    local Attribute, Attribute_2, Attribute_3, draw, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local Descendants = a1:GetDescendants()

    table.insert(Descendants, a1)

    local v12 = nil
    local v13 = nil

    for i, j in Descendants, v12, v13 do
        if j:IsA("BasePart") then
            v11 = nil
            v1 = nil

            for k, n in u122, v11, v1 do
                v2 = "Pixel" .. n.Name
                Attribute = j:GetAttribute(v2)

                if type(Attribute) == "string" then
                    v5 = "Pixels" .. n.Name

                    if not j:FindFirstChild(v5) and not j:FindFirstChild(v2) then
                        v7 = v2 .. "Right"
                        v4 = j:GetAttribute(v7)
                        v6 = v2 .. "Down"
                        Attribute_2 = j:GetAttribute(v6)
                        v9 = v2 .. "Rows"
                        v5 = j:GetAttribute(v9)
                        v8 = v2 .. "Light"
                        Attribute_3 = j:GetAttribute(v8)
                        v2 = PixelDraw.get(Attribute)

                        if v2 and typeof(v4) == "Vector3" and typeof(Attribute_2) == "Vector3" then
                            v3 = if type(Attribute_3) ~= "number" then 1 else Attribute_3
                            draw = PixelDraw.draw
                            v10 = {
                                brightness = 1,
                                rows = if type(v5) ~= "number" then nil else v5,
                                maxDistance = a2,
                                lightInfluence = v3,
                            }

                            draw(j, n, v2, v4, Attribute_2, v10)
                        end
                    end
                end
            end
        end
    end
end

local function emitter(a1, a2, a3) -- Line: 804; upvalues: Assets (val); types: a1: string, a2: string, a3: userdata
    local ParticleEmitter = Instance.new("ParticleEmitter")
    ParticleEmitter.Name = a1
    ParticleEmitter.Texture = Assets.crisp(a2)
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.Parent = a3

    return ParticleEmitter
end

local function seq(a1) -- Line: 814; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (NumberSequenceKeypoint.new(j[1], j[2])))
    end

    return NumberSequence.new(v1)
end

function v1.ambient(a1, a2) -- Line: 824; upvalues: Assets (val), seq (val); types: a1: table, a2: userdata
    local v1 = a2:GetAttribute("Hinge")
    local Attribute = a2:GetAttribute("Px")

    if typeof(v1) == "CFrame" and type(Attribute) == "number" and a1.kind then
        local v2 = {emitters = {}, lights = {}, bursts = {}}
        local v3 = v1 * CFrame.new(0, -2 * Attribute, -7 * Attribute)
        local v4 = Vector3.new(14, 2, 14) * Attribute
        local v5 = v3 * CFrame.new(0, 8 * Attribute, 0)
        local v6 = Color3.new()
        local SmoothPlastic = Enum.Material.SmoothPlastic
        v1 = Instance.new("Part")
        v1.Name = "AmbientFx"
        v1.Anchored = true
        v1.CanCollide = false
        v1.CanQuery = false
        v1.CanTouch = false
        v1.CastShadow = false
        v1.TopSurface = Enum.SurfaceType.Smooth
        v1.BottomSurface = Enum.SurfaceType.Smooth
        v1.Size = v4
        v1.CFrame = v5
        v1.Color = v6
        v1.Material = SmoothPlastic
        v1.Parent = a2
        v1.Transparency = 1
        v5 = Vector3.new(20, 12, 20) * Attribute
        v6 = Color3.new()
        local SmoothPlastic_2 = Enum.Material.SmoothPlastic
        v4 = Instance.new("Part")
        v4.Name = "AmbientAround"
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.Size = v5
        v4.CFrame = v3
        v4.Color = v6
        v4.Material = SmoothPlastic_2
        v4.Parent = a2
        v4.Transparency = 1

        if a1.kind == "fire" then
            v3 = Instance.new("ParticleEmitter")
            v3.Name = "Flames"
            v3.Texture = Assets.crisp("particle_flame")
            v3.LightInfluence = 0
            v3.Enabled = false
            v3.Parent = v1
            v3.Color = ColorSequence.new(Color3.fromRGB(255, 210, 100), Color3.fromRGB(255, 60, 20))
            v3.LightEmission = 1
            v3.Size = seq({{0, 0.35}, {0.4, 0.55}, {1, 0}})
            v3.Speed = NumberRange.new(1.5, 3)
            v3.SpreadAngle = Vector2.new(15, 15)
            v3.Lifetime = NumberRange.new(0.4, 0.8)
            v3.Rate = 12
            v3.RotSpeed = NumberRange.new(-60, 60)
            v3.EmissionDirection = Enum.NormalId.Top
            v3.Shape = Enum.ParticleEmitterShape.Box
            v3.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
            local v7 = Instance.new("ParticleEmitter")
            v7.Name = "Embers"
            v7.Texture = Assets.crisp("particle_spark")
            v7.LightInfluence = 0
            v7.Enabled = false
            v7.Parent = v4
            v7.Color = ColorSequence.new(Color3.fromRGB(255, 220, 120), Color3.fromRGB(255, 80, 20))
            v7.LightEmission = 1
            v7.Size = seq({{0, 0.22}, {0.7, 0.14}, {1, 0}})
            v7.Speed = NumberRange.new(0.6, 1.6)
            v7.Acceleration = Vector3.new(0, 2.200000047683716, 0)
            v7.Drag = 0.6
            v7.SpreadAngle = Vector2.new(180, 180)
            v7.Lifetime = NumberRange.new(1.6, 2.8)
            v7.Rate = 9
            v7.RotSpeed = NumberRange.new(-120, 120)
            v7.Shape = Enum.ParticleEmitterShape.Box
            v7.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
            local ParticleEmitter = Instance.new("ParticleEmitter")
            ParticleEmitter.Name = "Haze"
            ParticleEmitter.Texture = Assets.crisp("particle_generic")
            ParticleEmitter.LightInfluence = 0
            ParticleEmitter.Enabled = false
            ParticleEmitter.Parent = v1
            ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 150, 70), Color3.fromRGB(255, 90, 40))
            ParticleEmitter.LightEmission = 0.6
            ParticleEmitter.Transparency = seq({{0, 1}, {0.3, 0.86}, {1, 1}})
            ParticleEmitter.Size = seq({{0, 1.2}, {1, 3.2}})
            ParticleEmitter.Speed = NumberRange.new(1, 1.8)
            ParticleEmitter.SpreadAngle = Vector2.new(10, 10)
            ParticleEmitter.Lifetime = NumberRange.new(1.4, 2)
            ParticleEmitter.Rate = 4
            ParticleEmitter.RotSpeed = NumberRange.new(-20, 20)
            ParticleEmitter.EmissionDirection = Enum.NormalId.Top
            ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box
            ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
            local ParticleEmitter_2 = Instance.new("ParticleEmitter")
            ParticleEmitter_2.Name = "EmberBurst"
            ParticleEmitter_2.Texture = Assets.crisp("particle_spark")
            ParticleEmitter_2.LightInfluence = 0
            ParticleEmitter_2.Enabled = false
            ParticleEmitter_2.Parent = v1
            ParticleEmitter_2.Color = v7.Color
            ParticleEmitter_2.LightEmission = 1
            ParticleEmitter_2.Size = seq({{0, 0.35}, {1, 0}})
            ParticleEmitter_2.Speed = NumberRange.new(10, 20)
            ParticleEmitter_2.SpreadAngle = Vector2.new(60, 60)
            ParticleEmitter_2.Acceleration = Vector3.new(0, -14, 0)
            ParticleEmitter_2.Drag = 1.5
            ParticleEmitter_2.Lifetime = NumberRange.new(0.8, 1.5)
            ParticleEmitter_2.EmissionDirection = Enum.NormalId.Top
            local PointLight = Instance.new("PointLight")
            PointLight.Name = "HeatLight"
            PointLight.Color = Color3.fromRGB(255, 130, 60)
            PointLight.Range = 8
            PointLight.Brightness = 0.5
            PointLight.Enabled = false
            PointLight.Parent = v1
            v2.emitters = {v3, v7, ParticleEmitter}
            v2.lights = {PointLight}
            v2.bursts = {{n = 40, e = ParticleEmitter_2}, {n = 25, e = v3}, {n = 30, e = v7}}

            return v2
        end

        if a1.kind ~= "wood" and a1.kind ~= "brawl" then
            if a1.kind == "iron" then
                local ParticleEmitter_3 = Instance.new("ParticleEmitter")
                ParticleEmitter_3.Name = "IronSparks"
                ParticleEmitter_3.Texture = Assets.crisp("particle_glint")
                ParticleEmitter_3.LightInfluence = 0
                ParticleEmitter_3.Enabled = false
                ParticleEmitter_3.Parent = v4
                ParticleEmitter_3.Color = ColorSequence.new(Color3.fromRGB(225, 240, 255), Color3.fromRGB(130, 195, 255))
                ParticleEmitter_3.LightEmission = 1
                ParticleEmitter_3.Size = seq({{0, 0}, {0.45, 0.26}, {1, 0}})
                ParticleEmitter_3.Speed = NumberRange.new(0.3, 0.8)
                ParticleEmitter_3.Acceleration = Vector3.new(0, 0.8999999761581421, 0)
                ParticleEmitter_3.Drag = 0.8
                ParticleEmitter_3.SpreadAngle = Vector2.new(180, 180)
                ParticleEmitter_3.Lifetime = NumberRange.new(1.1, 1.9)
                ParticleEmitter_3.Rate = 4
                ParticleEmitter_3.Shape = Enum.ParticleEmitterShape.Box
                ParticleEmitter_3.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
                local ParticleEmitter_4 = Instance.new("ParticleEmitter")
                ParticleEmitter_4.Name = "IronBurst"
                ParticleEmitter_4.Texture = Assets.crisp("particle_spark")
                ParticleEmitter_4.LightInfluence = 0
                ParticleEmitter_4.Enabled = false
                ParticleEmitter_4.Parent = v1
                ParticleEmitter_4.Color = ParticleEmitter_3.Color
                ParticleEmitter_4.LightEmission = 1
                ParticleEmitter_4.Size = seq({{0, 0.3}, {1, 0}})
                ParticleEmitter_4.Speed = NumberRange.new(8, 15)
                ParticleEmitter_4.SpreadAngle = Vector2.new(55, 55)
                ParticleEmitter_4.Acceleration = Vector3.new(0, -12, 0)
                ParticleEmitter_4.Drag = 1.6
                ParticleEmitter_4.Lifetime = NumberRange.new(0.6, 1.2)
                ParticleEmitter_4.EmissionDirection = Enum.NormalId.Top
                local PointLight_2 = Instance.new("PointLight")
                PointLight_2.Name = "IronLight"
                PointLight_2.Color = Color3.fromRGB(150, 210, 255)
                PointLight_2.Range = 5.5
                PointLight_2.Brightness = 0.22
                PointLight_2.Enabled = false
                PointLight_2.Parent = v4
                v2.emitters = {ParticleEmitter_3}
                v2.lights = {PointLight_2}
                v2.bursts = {{n = 22, e = ParticleEmitter_4}, {n = 16, e = ParticleEmitter_3}}

                return v2
            end

            if a1.kind == "gold" then
                local ParticleEmitter_5 = Instance.new("ParticleEmitter")
                ParticleEmitter_5.Name = "GoldGlints"
                ParticleEmitter_5.Texture = Assets.crisp("particle_glint")
                ParticleEmitter_5.LightInfluence = 0
                ParticleEmitter_5.Enabled = false
                ParticleEmitter_5.Parent = v4
                ParticleEmitter_5.Color = ColorSequence.new(Color3.fromRGB(255, 240, 150), Color3.fromRGB(255, 188, 52))
                ParticleEmitter_5.LightEmission = 1
                ParticleEmitter_5.Size = seq({{0, 0}, {0.45, 0.32}, {1, 0}})
                ParticleEmitter_5.Speed = NumberRange.new(0.3, 0.8)
                ParticleEmitter_5.Acceleration = Vector3.new(0, 1, 0)
                ParticleEmitter_5.SpreadAngle = Vector2.new(180, 180)
                ParticleEmitter_5.Lifetime = NumberRange.new(1, 1.7)
                ParticleEmitter_5.Rate = 5
                ParticleEmitter_5.Shape = Enum.ParticleEmitterShape.Box
                ParticleEmitter_5.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
                local ParticleEmitter_6 = Instance.new("ParticleEmitter")
                ParticleEmitter_6.Name = "GoldBurst"
                ParticleEmitter_6.Texture = Assets.crisp("particle_spark")
                ParticleEmitter_6.LightInfluence = 0
                ParticleEmitter_6.Enabled = false
                ParticleEmitter_6.Parent = v1
                ParticleEmitter_6.Color = ParticleEmitter_5.Color
                ParticleEmitter_6.LightEmission = 1
                ParticleEmitter_6.Size = seq({{0, 0.34}, {1, 0}})
                ParticleEmitter_6.Speed = NumberRange.new(9, 16)
                ParticleEmitter_6.SpreadAngle = Vector2.new(55, 55)
                ParticleEmitter_6.Acceleration = Vector3.new(0, -12, 0)
                ParticleEmitter_6.Drag = 1.6
                ParticleEmitter_6.Lifetime = NumberRange.new(0.7, 1.3)
                ParticleEmitter_6.EmissionDirection = Enum.NormalId.Top
                local PointLight_3 = Instance.new("PointLight")
                PointLight_3.Name = "GoldLight"
                PointLight_3.Color = Color3.fromRGB(255, 204, 84)
                PointLight_3.Range = 6
                PointLight_3.Brightness = 0.26
                PointLight_3.Enabled = false
                PointLight_3.Parent = v1
                v2.emitters = {ParticleEmitter_5}
                v2.lights = {PointLight_3}
                v2.bursts = {{n = 26, e = ParticleEmitter_6}, {n = 20, e = ParticleEmitter_5}}

                return v2
            end

            if a1.kind ~= "diamond" and a1.kind ~= "mythic" then
                local ParticleEmitter_7 = Instance.new("ParticleEmitter")
                ParticleEmitter_7.Name = "Leaves"
                ParticleEmitter_7.Texture = Assets.crisp("block_leaves")
                ParticleEmitter_7.LightInfluence = 0
                ParticleEmitter_7.Enabled = false
                ParticleEmitter_7.Parent = v4
                ParticleEmitter_7.Color = ColorSequence.new(Color3.fromRGB(230, 255, 210), Color3.fromRGB(190, 230, 160))
                ParticleEmitter_7.LightInfluence = 0.6
                ParticleEmitter_7.Size = NumberSequence.new(0.28)
                ParticleEmitter_7.Transparency = seq({{0, 1}, {0.12, 0}, {0.85, 0}, {1, 1}})
                ParticleEmitter_7.Speed = NumberRange.new(0.3, 0.8)
                ParticleEmitter_7.Acceleration = Vector3.new(0.4000000059604645, -0.8999999761581421, 0.20000000298023224)
                ParticleEmitter_7.Drag = 0.8
                ParticleEmitter_7.SpreadAngle = Vector2.new(180, 180)
                ParticleEmitter_7.Lifetime = NumberRange.new(2.5, 4)
                ParticleEmitter_7.Rate = 3
                ParticleEmitter_7.Rotation = NumberRange.new(0, 360)
                ParticleEmitter_7.RotSpeed = NumberRange.new(-90, 90)
                ParticleEmitter_7.Shape = Enum.ParticleEmitterShape.Box
                ParticleEmitter_7.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
                local ParticleEmitter_8 = Instance.new("ParticleEmitter")
                ParticleEmitter_8.Name = "Glints"
                ParticleEmitter_8.Texture = Assets.crisp("particle_glint")
                ParticleEmitter_8.LightInfluence = 0
                ParticleEmitter_8.Enabled = false
                ParticleEmitter_8.Parent = v4
                ParticleEmitter_8.Color = ColorSequence.new(Color3.fromRGB(140, 255, 170), Color3.fromRGB(40, 220, 110))
                ParticleEmitter_8.LightEmission = 1
                ParticleEmitter_8.Size = seq({{0, 0}, {0.5, 0.32}, {1, 0}})
                ParticleEmitter_8.Speed = NumberRange.new(0.2, 0.6)
                ParticleEmitter_8.Acceleration = Vector3.new(0, 0.6000000238418579, 0)
                ParticleEmitter_8.SpreadAngle = Vector2.new(180, 180)
                ParticleEmitter_8.Lifetime = NumberRange.new(0.8, 1.4)
                ParticleEmitter_8.Rate = 5
                ParticleEmitter_8.Shape = Enum.ParticleEmitterShape.Box
                ParticleEmitter_8.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
                local ParticleEmitter_9 = Instance.new("ParticleEmitter")
                ParticleEmitter_9.Name = "LeafBurst"
                ParticleEmitter_9.Texture = Assets.crisp("block_leaves")
                ParticleEmitter_9.LightInfluence = 0
                ParticleEmitter_9.Enabled = false
                ParticleEmitter_9.Parent = v1
                ParticleEmitter_9.Color = ParticleEmitter_7.Color
                ParticleEmitter_9.LightInfluence = 0.6
                ParticleEmitter_9.Size = NumberSequence.new(0.35)
                ParticleEmitter_9.Speed = NumberRange.new(8, 15)
                ParticleEmitter_9.SpreadAngle = Vector2.new(55, 55)
                ParticleEmitter_9.Acceleration = Vector3.new(0, -9, 0)
                ParticleEmitter_9.Drag = 2
                ParticleEmitter_9.Lifetime = NumberRange.new(1.2, 2)
                ParticleEmitter_9.Rotation = NumberRange.new(0, 360)
                ParticleEmitter_9.RotSpeed = NumberRange.new(-240, 240)
                ParticleEmitter_9.EmissionDirection = Enum.NormalId.Top
                local PointLight_4 = Instance.new("PointLight")
                PointLight_4.Name = "GlowLight"
                PointLight_4.Color = Color3.fromRGB(110, 255, 130)
                PointLight_4.Range = 7
                PointLight_4.Brightness = 0.35
                PointLight_4.Enabled = false
                PointLight_4.Parent = v4
                v2.emitters = {ParticleEmitter_7, ParticleEmitter_8}
                v2.lights = {PointLight_4}
                v2.bursts = {{n = 30, e = ParticleEmitter_9}, {n = 30, e = ParticleEmitter_8}}

                return v2
            end

            local ParticleEmitter_10 = Instance.new("ParticleEmitter")
            ParticleEmitter_10.Name = "DiamondGlints"
            ParticleEmitter_10.Texture = Assets.crisp("particle_glint")
            ParticleEmitter_10.LightInfluence = 0
            ParticleEmitter_10.Enabled = false
            ParticleEmitter_10.Parent = v4
            ParticleEmitter_10.Color = ColorSequence.new(Color3.fromRGB(230, 255, 255), Color3.fromRGB(85, 232, 255))
            ParticleEmitter_10.LightEmission = 1
            ParticleEmitter_10.Size = seq({{0, 0}, {0.45, 0.36}, {1, 0}})
            ParticleEmitter_10.Speed = NumberRange.new(0.35, 0.9)
            ParticleEmitter_10.Acceleration = Vector3.new(0, 1.2000000476837158, 0)
            ParticleEmitter_10.SpreadAngle = Vector2.new(180, 180)
            ParticleEmitter_10.Lifetime = NumberRange.new(1, 1.7)
            ParticleEmitter_10.Rate = 6
            ParticleEmitter_10.Shape = Enum.ParticleEmitterShape.Box
            ParticleEmitter_10.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
            local ParticleEmitter_11 = Instance.new("ParticleEmitter")
            ParticleEmitter_11.Name = "CrystalMotes"
            ParticleEmitter_11.Texture = Assets.crisp("particle_spark")
            ParticleEmitter_11.LightInfluence = 0
            ParticleEmitter_11.Enabled = false
            ParticleEmitter_11.Parent = v1
            ParticleEmitter_11.Color = ColorSequence.new(Color3.fromRGB(165, 250, 255), Color3.fromRGB(120, 210, 255))
            ParticleEmitter_11.LightEmission = 1
            ParticleEmitter_11.Size = seq({{0, 0.24}, {0.6, 0.14}, {1, 0}})
            ParticleEmitter_11.Speed = NumberRange.new(1, 2)
            ParticleEmitter_11.SpreadAngle = Vector2.new(25, 25)
            ParticleEmitter_11.Lifetime = NumberRange.new(0.8, 1.3)
            ParticleEmitter_11.Rate = 4
            ParticleEmitter_11.RotSpeed = NumberRange.new(-100, 100)
            ParticleEmitter_11.EmissionDirection = Enum.NormalId.Top
            ParticleEmitter_11.Shape = Enum.ParticleEmitterShape.Box
            ParticleEmitter_11.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
            local ParticleEmitter_12 = Instance.new("ParticleEmitter")
            ParticleEmitter_12.Name = "CrystalBurst"
            ParticleEmitter_12.Texture = Assets.crisp("particle_glint")
            ParticleEmitter_12.LightInfluence = 0
            ParticleEmitter_12.Enabled = false
            ParticleEmitter_12.Parent = v1
            ParticleEmitter_12.Color = ParticleEmitter_10.Color
            ParticleEmitter_12.LightEmission = 1
            ParticleEmitter_12.Size = seq({{0, 0.44}, {1, 0}})
            ParticleEmitter_12.Speed = NumberRange.new(9, 16)
            ParticleEmitter_12.SpreadAngle = Vector2.new(58, 58)
            ParticleEmitter_12.Acceleration = Vector3.new(0, -10, 0)
            ParticleEmitter_12.Drag = 1.5
            ParticleEmitter_12.Lifetime = NumberRange.new(0.7, 1.4)
            ParticleEmitter_12.EmissionDirection = Enum.NormalId.Top
            local PointLight_5 = Instance.new("PointLight")
            PointLight_5.Name = "CrystalLight"
            PointLight_5.Color = Color3.fromRGB(105, 240, 255)
            PointLight_5.Range = 6.5
            PointLight_5.Brightness = 0.3
            PointLight_5.Enabled = false
            PointLight_5.Parent = v1
            v2.emitters = {ParticleEmitter_10, ParticleEmitter_11}
            v2.lights = {PointLight_5}
            v2.bursts = {
                {n = 30, e = ParticleEmitter_12},
                {n = 22, e = ParticleEmitter_10},
                {n = 18, e = ParticleEmitter_11},
            }

            return v2
        end

        local ParticleEmitter_13 = Instance.new("ParticleEmitter")
        ParticleEmitter_13.Name = "WoodMotes"
        ParticleEmitter_13.Texture = Assets.crisp("particle_glint")
        ParticleEmitter_13.LightInfluence = 0
        ParticleEmitter_13.Enabled = false
        ParticleEmitter_13.Parent = v4
        ParticleEmitter_13.Color = ColorSequence.new(Color3.fromRGB(255, 226, 150), Color3.fromRGB(220, 165, 80))
        ParticleEmitter_13.LightEmission = 0.8
        ParticleEmitter_13.Size = seq({{0, 0}, {0.5, 0.22}, {1, 0}})
        ParticleEmitter_13.Speed = NumberRange.new(0.2, 0.5)
        ParticleEmitter_13.Acceleration = Vector3.new(0, 0.5, 0)
        ParticleEmitter_13.SpreadAngle = Vector2.new(180, 180)
        ParticleEmitter_13.Lifetime = NumberRange.new(1.2, 2)
        ParticleEmitter_13.Rate = 3
        ParticleEmitter_13.Shape = Enum.ParticleEmitterShape.Box
        ParticleEmitter_13.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
        local PointLight_6 = Instance.new("PointLight")
        PointLight_6.Name = "WoodLight"
        PointLight_6.Color = Color3.fromRGB(255, 200, 115)
        PointLight_6.Range = 5
        PointLight_6.Brightness = 0.18
        PointLight_6.Enabled = false
        PointLight_6.Parent = v4
        v2.emitters = {ParticleEmitter_13}
        v2.lights = {PointLight_6}
        v2.bursts = {{n = 18, e = ParticleEmitter_13}}

        return v2
    end

    return nil
end

function v1.burst(a1, a2) -- Line: 1092; types: a1: table, a2: number
    for i, j in a1.bursts do
        j.e:Emit((math.round(j.n * a2)))
    end
end

return v1