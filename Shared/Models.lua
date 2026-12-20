-- Script path: game:GetService("ReplicatedStorage").Shared.Models
-- Decompile time: 169.23 ms

local MaterialService = game:GetService("MaterialService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Assets = require(script.Parent.Assets)
local BlockColors = require(script.Parent.BlockColors)
local Blocks = require(script.Parent.Blocks)
local Grid = require(script.Parent.Grid)
local ItemShapes = require(script.Parent.ItemShapes)
local Items = require(script.Parent.Items)
local WeaponSkins = require(script.Parent.PixelArt.WeaponSkins)
local u46 = {}
local u47 = {}

local function variantOf(a1)
    -- Line: 30
    -- upvalues: MaterialService (val), ReplicatedStorage (val)
    -- types: a1: string
    local v1 = "RW_" .. a1
    local Shared = MaterialService:FindFirstChild(v1)
        or ReplicatedStorage:FindFirstChild("Shared")
            and ReplicatedStorage.Shared:FindFirstChild("Materials")
                and ReplicatedStorage.Shared.Materials:FindFirstChild(v1)

    if Shared and Shared:IsA("MaterialVariant") then
        return Shared
    end

    return nil
end

function u46.baseMaterial(a1) -- Line: 40; upvalues: u47 (val), variantOf (val); types: a1: string
    local v1 = u47[a1]

    if v1 then
        return v1
    end

    v1 = variantOf(a1)

    if not v1 then
        return Enum.Material.Plastic
    end

    u47[a1] = v1.BaseMaterial

    return v1.BaseMaterial
end

local u50 = {wool = "wool", bedcloth = "wool", clay = "clay"}

function u46.dyedTexture(a1, a2)
    -- Line: 62
    -- upvalues: u50 (val), Blocks (val), Assets (val), BlockColors (val)
    -- types: a1: string, a2: userdata?
    local v1 = u50[a1]

    if v1 and a2 then
        local v2 = Blocks.dye(a2)

        if not v2 then
            return nil
        end

        local v3 = ("%*_%*"):format(v1, v2)
        v2 = Assets.material(v3)

        if v2 ~= "" and v2 ~= "rbxassetid://0" and BlockColors[v3] then
            return v3
        end

        return nil
    end

    return nil
end

local u52 = {}
u52.chest_bottom = Color3.fromRGB(122, 100, 82)
u52.chest_side = Color3.fromRGB(122, 106, 102)
u52.chest_top = Color3.fromRGB(102, 80, 62)
u52.clay_blue = Color3.fromRGB(116, 128, 162)
u52.clay_gray = Color3.fromRGB(148, 138, 132)
u52.clay_light_blue = Color3.fromRGB(142, 162, 192)
u52.clay_lime = Color3.fromRGB(152, 158, 102)
u52.clay_pink = Color3.fromRGB(196, 120, 104)
u52.clay_red = Color3.fromRGB(176, 96, 78)
u52.clay_white = Color3.fromRGB(218, 200, 190)
u52.clay_yellow = Color3.fromRGB(208, 174, 106)
u52.cobble = Color3.fromRGB(162, 164, 168)
u52.dirt = Color3.fromRGB(144, 140, 132)
u52.grass = Color3.fromRGB(106, 150, 58)
u52.grass_side = Color3.fromRGB(146, 150, 134)
u52.ladder = Color3.fromRGB(128, 106, 84)
u52.leaves = Color3.fromRGB(98, 144, 54)
u52.log = Color3.fromRGB(154, 130, 102)
u52.log_top = Color3.fromRGB(166, 144, 116)
u52.obsidian = Color3.fromRGB(44, 56, 98)
u52.planks = Color3.fromRGB(164, 142, 112)
u52.slime = Color3.fromRGB(154, 184, 64)
u52.sponge = Color3.fromRGB(204, 182, 102)
u52.stone = Color3.fromRGB(148, 150, 154)
u52.stonebrick = Color3.fromRGB(164, 166, 170)
u52.wool_blue = Color3.fromRGB(68, 126, 208)
u52.wool_gray = Color3.fromRGB(116, 120, 124)
u52.wool_light_blue = Color3.fromRGB(84, 192, 218)
u52.wool_lime = Color3.fromRGB(142, 206, 74)
u52.wool_pink = Color3.fromRGB(238, 140, 212)
u52.wool_red = Color3.fromRGB(186, 52, 46)
u52.wool_yellow = Color3.fromRGB(238, 210, 62)

function u46.blockColor(a1) -- Line: 119; upvalues: u52 (val), BlockColors (val); types: a1: string
    return u52[a1] or BlockColors[a1]
end

local function look(a1, a2, a3) -- Line: 128; upvalues: u46 (val); types: a1: string, a2: userdata?, a3: boolean?
    local v1 = if not a3 then u46.dyedTexture(a1, a2) else nil

    if v1 then
        local v2 = u46.blockColor(v1) or Color3.new(1, 1, 1)
        return v1, v2
    end

    v1 = u46.blockColor(a1) or Color3.new(1, 1, 1)
    local v3 = a2 or Color3.new(1, 1, 1)

    return a1,
        Color3.new(v1.R * v3.R, v1.G * v3.G, v1.B * v3.B)
end

function u46.texture(a1, a2, a3, a4)
    -- Line: 138
    -- upvalues: look (val), u46 (val)
    -- types: a1: userdata, a2: string, a3: userdata?, a4: boolean?
    local v1, v2 = look(a2, a3, a4)
    a1.Material = u46.baseMaterial(v1)
    a1.MaterialVariant = "RW_" .. v1
    a1.Color = v2
end

local u216 = {
    [Enum.NormalId.Top] = "top",
    [Enum.NormalId.Bottom] = "bottom",
    [Enum.NormalId.Front] = "front",
}

function u46.faceTexture(a1, a2, a3) -- Line: 159; upvalues: u216 (val); types: a2: string
    local v1 = a1.side or a2
    local v2 = u216[a3]

    return (if not v2 then nil else a1[v2]) or v1
end

local function tileBlocks(a1) -- Line: 167; upvalues: variantOf (val), Grid (val); types: a1: string
    local v1 = variantOf(a1)

    if v1 then
        return (math.max(1, (math.round(v1.StudsPerTile / Grid.SIZE))))
    end

    return 1
end

local function faceTransparency(a1) -- Line: 174; types: a1: userdata
    if a1:GetAttribute("SeeThrough") == true then
        return a1:GetAttribute("Fade") or 0
    end

    return a1.Transparency
end

local function faceTextures(a1, a2, a3, a4, a5, a6)
    -- Line: 184
    -- upvalues: u46 (val), look (val), Assets (val), variantOf (val), Grid (val)
    -- types: a1: userdata, a3: string, a4: userdata?, a5: number, a6: boolean
    local Texture, v1, v2, v3
    local v4 = a2.side or a3
    local v5, v6, v7, v8, v9, v10 = a2, a3, a6, a4, a1, a5

    for i, j in Enum.NormalId:GetEnumItems() do
        v1 = u46.faceTexture(v5, v6, j)

        if v1 ~= v4 or v7 then
            v2, v3 = look(v1, v8)
            v1 = Assets.material(v2)

            if v1 ~= "" then
                Texture = Instance.new("Texture")
                Texture.Name = "Face" .. j.Name
                Texture.Face = j
                Texture.Texture = v1
                Texture.Color3 = v3
                Texture.Transparency = if v9:GetAttribute("SeeThrough") ~= true then
                    v9.Transparency
                else
                    v9:GetAttribute("Fade") or 0
                v3 = variantOf(v2)
                Texture.StudsPerTileU = (if not v3 then
                    1
                else
                    math.max(1, (math.round(v3.StudsPerTile / Grid.SIZE))))
                    * v10
                Texture.StudsPerTileV = Texture.StudsPerTileU
                Texture.Parent = v9
            end
        end
    end
end

local function followTransparency(a1) -- Line: 217; types: a1: userdata
    local u6 = a1:GetAttribute("SeeThrough") == true
    ;(a1:GetPropertyChangedSignal("Transparency")):Connect(function() -- Line: 219; upvalues: u6 (val), a1 (val)
        if u6 then
            if a1.Transparency == 1 then
                return
            end

            a1:SetAttribute("Fade", a1.Transparency)

            a1.Transparency = 1
        end

        local Transparency_2 = if a1:GetAttribute("SeeThrough") ~= true then
            a1.Transparency
        else
            a1:GetAttribute("Fade") or 0

        for i, j in a1:GetChildren() do
            if j:IsA("Texture") and j.Name:sub(1, 4) == "Face" then
                j.Transparency = Transparency_2
            end
        end
    end)
end

function u46.block(a1, a2, a3, a4)
    -- Line: 236
    -- upvalues: Blocks (val), u46 (val), Grid (val), faceTextures (val)
    -- types: a1: string, a2: vector, a3: vector, a4: userdata?
    local v1 = Blocks.get(a1)

    if v1.model == "chest" then
        local v2 = u46.chest(Grid.SIZE)
        v2.CFrame = CFrame.new(a3 + Vector3.new(0, -Grid.SIZE / 16, 0))
        v2.CanCollide = v1.solid

        v2:SetAttribute("Block", a1)

        return v2
    end

    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.Size = a2 * Grid.SIZE
    Part.Position = a3
    local faces = v1.faces

    u46.texture(Part, faces and faces.side or v1.texture, a4, v1.plainTint)

    Part.Transparency = v1.transparency or 0
    Part.CanCollide = v1.solid
    Part.CanTouch = false

    if v1.ghost then
        Part.CanQuery = false
        Part.CastShadow = false
    end

    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth

    Part:SetAttribute("Block", a1)

    if faces then
        faceTextures(Part, faces, v1.texture, a4, Grid.SIZE, false)

        local u89 = Part:GetAttribute("SeeThrough") == true
        ;(Part:GetPropertyChangedSignal("Transparency")):Connect(function()
            -- Line: 219
            -- upvalues: u89 (val), Part (val)
            if u89 then
                if Part.Transparency == 1 then
                    return
                end

                Part:SetAttribute("Fade", Part.Transparency)

                Part.Transparency = 1
            end

            local Transparency_2 = if Part:GetAttribute("SeeThrough") ~= true then
                Part.Transparency
            else
                Part:GetAttribute("Fade") or 0

            for i, j in Part:GetChildren() do
                if j:IsA("Texture") and j.Name:sub(1, 4) == "Face" then
                    j.Transparency = Transparency_2
                end
            end
        end)

        return Part
    end

    if v1.seeThrough then
        Part:SetAttribute("SeeThrough", true)
        Part:SetAttribute("Fade", v1.transparency or 0)

        Part.Transparency = 1
        Part.CastShadow = false

        faceTextures(
            Part,
            {},
            v1.texture,
            a4,
            Grid.SIZE,
            true
        )

        local u128 = Part:GetAttribute("SeeThrough") == true
        ;(Part:GetPropertyChangedSignal("Transparency")):Connect(function()
            -- Line: 219
            -- upvalues: u128 (val), Part (val)
            if u128 then
                if Part.Transparency == 1 then
                    return
                end

                Part:SetAttribute("Fade", Part.Transparency)

                Part.Transparency = 1
            end

            local Transparency_2 = if Part:GetAttribute("SeeThrough") ~= true then
                Part.Transparency
            else
                Part:GetAttribute("Fade") or 0

            for i, j in Part:GetChildren() do
                if j:IsA("Texture") and j.Name:sub(1, 4) == "Face" then
                    j.Transparency = Transparency_2
                end
            end
        end)
    end

    return Part
end

function u46.stair(a1, a2, a3, a4)
    -- Line: 282
    -- upvalues: Grid (val), Blocks (val), u46 (val)
    -- types: a1: string, a2: vector, a3: table, a4: userdata?
    local v1 = {}
    local v2 = a2 - Vector3.new(1, 1, 1) * (Grid.SIZE / 2)

    for i, j in Blocks.stairBoxes(a3) do
        table.insert(v1, (u46.block(a1, (j.max - j.min) / 16, v2 + (j.min + j.max) / 2 / 16 * Grid.SIZE, a4)))
    end

    return v1
end

function u46.pixelFaces(a1, a2, a3, a4, a5)
    -- Line: 299
    -- upvalues: u46 (val), Assets (val)
    -- types: a1: userdata, a3: string, a4: userdata?, a5: number
    local ImageLabel, v1, v2, v3
    local v4, v5, v6, v7, v8 = a2, a3, a4, a5, a1

    for i, j in Enum.NormalId:GetEnumItems() do
        v1 = u46.faceTexture(v4, v5, j)
        v2 = u46.dyedTexture(v1, v6)
        v3 = Assets.image("block_" .. (v2 or v1))

        if v3 ~= "" then
            v1 = Instance.new("SurfaceGui")
            v1.Name = "Pixels" .. j.Name
            v1.Face = j
            v1.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
            v1.CanvasSize = Vector2.new(16, 16)
            v1.LightInfluence = 1
            v1.MaxDistance = v7
            ImageLabel = Instance.new("ImageLabel")
            ImageLabel.BackgroundTransparency = 1
            ImageLabel.BorderSizePixel = 0
            ImageLabel.Size = UDim2.fromScale(1, 1)
            ImageLabel.Image = v3
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated
            ImageLabel.ImageColor3 = not v2 and v6 or Color3.new(1, 1, 1)
            ImageLabel.Parent = v1
            v1.Parent = v8
        end
    end
end

function u46.tnt(a1) -- Line: 329; upvalues: BlockColors (val), faceTextures (val), Blocks (val); types: a1: number
    local Part = Instance.new("Part")
    Part.Name = "TNT"
    Part.Anchored = true
    Part.Size = Vector3.new(1, 1, 1) * a1
    Part.Material = Enum.Material.SmoothPlastic
    local tnt_bottom = BlockColors.tnt_bottom or Color3.fromRGB(163, 63, 59)
    Part.Color = tnt_bottom
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth

    faceTextures(Part, Blocks.TNT_FACES, "tnt_side", nil, a1, true)

    local u35 = Part:GetAttribute("SeeThrough") == true
    ;(Part:GetPropertyChangedSignal("Transparency")):Connect(function() -- Line: 219; upvalues: u35 (val), Part (val)
        if u35 then
            if Part.Transparency == 1 then
                return
            end

            Part:SetAttribute("Fade", Part.Transparency)

            Part.Transparency = 1
        end

        local Transparency_2 = if Part:GetAttribute("SeeThrough") ~= true then
            Part.Transparency
        else
            Part:GetAttribute("Fade") or 0

        for i, j in Part:GetChildren() do
            if j:IsA("Texture") and j.Name:sub(1, 4) == "Face" then
                j.Transparency = Transparency_2
            end
        end
    end)

    return Part
end

local u232 = {}
local v1 = {right = Vector3.new(0, 0, -1), down = Vector3.new(1, 0, 0)}
u232[Enum.NormalId.Top] = v1
v1 = {right = Vector3.new(0, 0, -1), down = Vector3.new(-1, 0, 0)}
u232[Enum.NormalId.Bottom] = v1
v1 = {right = Vector3.new(-1, 0, 0), down = Vector3.new(0, -1, 0)}
u232[Enum.NormalId.Front] = v1
v1 = {right = Vector3.new(1, 0, 0), down = Vector3.new(0, -1, 0)}
u232[Enum.NormalId.Back] = v1
v1 = {right = Vector3.new(0, 0, -1), down = Vector3.new(0, -1, 0)}
u232[Enum.NormalId.Right] = v1
v1 = {right = Vector3.new(0, 0, 1), down = Vector3.new(0, -1, 0)}
u232[Enum.NormalId.Left] = v1

function u46.faceImage(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 358
    -- upvalues: u232 (val)
    -- types: a1: userdata, a3: string, a4: userdata, a5: userdata, a6: vector, a7: vector, a8: number
    local v1, v2, v3
    local v4 = u232[a2]
    local right = v4.right
    local down = v4.down
    v4 = {}
    local v5 = {down, -right}
    local v6 = {-right, -down}
    local v7 = {-down, right}
    v4[1] = {right, down}
    v4[2] = v5
    v4[3] = v6
    v4[4] = v7
    local v8 = 0
    v5 = false
    v6 = false
    v7 = (1 / 0)
    local v9 = nil
    local v10 = nil
    local v11, v12, v13, v14, v15, v16, v17, v18 = a1, a2, a8, a3, a5, a4, a6, a7

    for i, j in v4, v9, v10 do
        v1 = j[1]:Dot(v17)
        v2 = j[2]:Dot(v18)
        v3 = math.abs(v1)

        if v3 > 0.5 then
            v3 = math.abs(v2)

            if v3 > 0.5 then
                v3 = (if not (v1 < 0) then 0 else 1) + (if not (v2 < 0) then 0 else 1)

                if v3 < v7 then
                    v8 = (i - 1) * 90
                    v5 = v1 < 0
                    v6 = v2 < 0
                    v7 = v3
                end
            end
        end
    end

    local Size = v11.Size

    local function across(a1) -- Line: 383; upvalues: Size (val); types: a1: vector
        return (math.abs(a1.X)) * Size.X + (math.abs(a1.Y)) * Size.Y
            + (math.abs(a1.Z)) * Size.Z
    end

    local v19 = Vector2.new(math.max(1, (math.round(((math.abs(right.X)) * Size.X + (math.abs(right.Y)) * Size.Y + (math.abs(right.Z)) * Size.Z) * 48))), (math.max(1, (math.round(((math.abs(down.X)) * Size.X + (math.abs(down.Y)) * Size.Y + (math.abs(down.Z)) * Size.Z) * 48)))))
    local v20 = Instance.new("SurfaceGui")
    v20.Name = "Image" .. v12.Name
    v20.Face = v12
    v20.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
    v20.CanvasSize = v19
    v20.LightInfluence = 1
    v20.MaxDistance = v13
    v20.ClipsDescendants = true
    local v21 = Instance.new("ImageLabel")
    v21.BackgroundTransparency = 1
    v21.BorderSizePixel = 0
    v21.Image = v14
    local new_2 = Vector2.new
    v21.ImageRectOffset = v16
        + new_2(if not v5 then 0 else v15.X, if not v6 then 0 else v15.Y)
    v21.ImageRectSize = Vector2.new(if not v5 then v15.X else -v15.X, if not v6 then v15.Y else -v15.Y)
    v21.ResampleMode = Enum.ResamplerMode.Pixelated
    v21.AnchorPoint = Vector2.new(0.5, 0.5)
    v21.Position = UDim2.fromScale(0.5, 0.5)
    v9 = if v8 % 180 ~= 0 then
        UDim2.fromOffset(v19.Y, v19.X)
    else
        UDim2.fromScale(1, 1)
    v21.Size = v9
    v21.Rotation = v8
    v21.Parent = v20
    v20.Parent = v11

    return v21
end

local NormalId = Enum.NormalId

local function skin(a1, a2, a3, a4)
    -- Line: 426
    -- upvalues: u46 (val)
    -- types: a1: userdata, a2: string, a3: table, a4: userdata?
    local v1

    if a2 == "" then
        return
    end

    for i, j in a3 do
        v1 = u46.faceImage(a1, j.face, a2, j.at, j.size, j.right, j.down, 250)

        if a4 then
            v1.ImageColor3 = a4
        end
    end
end

local function boxUV(a1, a2, a3, a4, a5, a6)
    -- Line: 440
    -- upvalues: NormalId (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: table?
    local v1 = {
        {
            right = Vector3.new(-1, -0, -0),
            down = Vector3.new(-0, -0, -1),
            face = NormalId.Top,
            at = Vector2.new(a1 + a5, a2),
            size = Vector2.new(a3, a5),
        },
        {
            right = Vector3.new(-1, -0, -0),
            down = Vector3.new(-0, -0, -1),
            face = NormalId.Bottom,
            at = Vector2.new(a1 + a5 + a3, a2),
            size = Vector2.new(a3, a5),
        },
        {
            right = Vector3.new(-0, -0, -1),
            down = Vector3.new(-0, -1, -0),
            face = NormalId.Right,
            at = Vector2.new(a1, a2 + a5),
            size = Vector2.new(a5, a4),
        },
        {
            right = Vector3.new(-1, -0, -0),
            down = Vector3.new(-0, -1, -0),
            face = NormalId.Front,
            at = Vector2.new(a1 + a5, a2 + a5),
            size = Vector2.new(a3, a4),
        },
        {
            right = Vector3.new(0, 0, 1),
            down = Vector3.new(-0, -1, -0),
            face = NormalId.Left,
            at = Vector2.new(a1 + a5 + a3, a2 + a5),
            size = Vector2.new(a5, a4),
        },
        {
            right = Vector3.new(1, 0, 0),
            down = Vector3.new(-0, -1, -0),
            face = NormalId.Back,
            at = Vector2.new(a1 + a5 * 2 + a3, a2 + a5),
            size = Vector2.new(a3, a4),
        },
    }

    if a6 then
        for i = #v1, 1, -1 do
            if table.find(a6, v1[i].face) then
                table.remove(v1, i)
            end
        end
    end

    return v1
end

local function plainPart(a1, a2, a3) -- Line: 459; types: a1: string, a2: vector, a3: userdata
    local Part = Instance.new("Part")
    Part.Name = a1
    Part.Size = a2
    Part.Material = Enum.Material.SmoothPlastic
    Part.Color = a3
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.CanTouch = false

    return Part
end

local function attach(a1, a2, a3) -- Line: 473; types: a1: userdata, a2: userdata, a3: Vector2
    a2.Anchored = false
    a2.CanCollide = false
    a2.CanQuery = false
    a2.CanTouch = false
    a2.Massless = true
    a2.CFrame = a1.CFrame * a3
    local Weld = Instance.new("Weld")
    Weld.Part0 = a1
    Weld.Part1 = a2
    Weld.C0 = a3
    Weld.Parent = a2
    a2.Parent = a1
end

local function followFade(a1) -- Line: 489; types: a1: userdata
    (a1:GetPropertyChangedSignal("Transparency")):Connect(function() -- Line: 490; upvalues: a1 (val)
        local Transparency = a1.Transparency

        for i, j in a1:GetDescendants() do
            if j:IsA("ImageLabel") then
                j.ImageTransparency = Transparency
            elseif j:IsA("BasePart") then
                j.Transparency = Transparency
            end
        end
    end)
end

local u256 = Color3.fromRGB(84, 66, 52)
local u261 = Color3.fromRGB(22, 30, 32)
local u266 = Color3.fromRGB(150, 150, 150)
local u267 = {}
u267[NormalId.Front] = {Vector3.new(-1, -0, -0), (Vector3.new(-0, -1, -0))}
u267[NormalId.Back] = {Vector3.new(1, 0, 0), (Vector3.new(-0, -1, -0))}
u267[NormalId.Left] = {Vector3.new(0, 0, 1), (Vector3.new(-0, -1, -0))}
u267[NormalId.Right] = {Vector3.new(-0, -0, -1), (Vector3.new(-0, -1, -0))}
u267[NormalId.Top] = {Vector3.new(-1, -0, -0), (Vector3.new(-0, -0, -1))}
u267[NormalId.Bottom] = {Vector3.new(1, 0, 0), (Vector3.new(-0, -0, -1))}

function u46.chest(a1, a2, a3)
    -- Line: 520
    -- upvalues: Assets (val), u261 (val), u256 (val), u267 (val), u46 (val), skin (val), NormalId (val), u266 (val)
    -- types: a1: number, a2: string?, a3: boolean?
    local v1, v2
    local v3 = a1 / 16
    local entity_chest_faces = Assets.image("entity_chest_faces")
    local v4 = false

    if a2 == "ender" then
        local entity_ender_chest_faces = Assets.image("entity_ender_chest_faces")
        entity_chest_faces = if not (entity_ender_chest_faces == "") then entity_ender_chest_faces else ""
    end

    local v5 = if a2 ~= "ender" then u256 else u261
    local v6 = Vector3.new(14, 14, 14) * v3
    local u31 = Instance.new("Part")
    u31.Name = "Chest"
    u31.Size = v6
    u31.Material = Enum.Material.SmoothPlastic
    u31.Color = v5
    u31.TopSurface = Enum.SurfaceType.Smooth
    u31.BottomSurface = Enum.SurfaceType.Smooth
    u31.CanTouch = false
    u31.Anchored = true

    local function mark(a1, a2) -- Line: 533; upvalues: u267 (upval); types: a1: userdata, a2: table
        local v1, v2

        for i, j in a2 do
            v1 = u267[i]
            v2 = "Pixel" .. i.Name

            a1:SetAttribute(v2, j)
            a1:SetAttribute(v2 .. "Right", v1[1])
            a1:SetAttribute(v2 .. "Down", v1[2])
        end
    end

    local v7 = u31

    if not a3 then
        skin(
            u31,
            entity_chest_faces,
            {
                {
                    right = Vector3.new(-1, -0, -0),
                    down = Vector3.new(-0, -1, -0),
                    face = NormalId.Front,
                    at = Vector2.new(0, 0),
                    size = Vector2.new(14, 14),
                },
                {
                    right = Vector3.new(1, 0, 0),
                    down = Vector3.new(-0, -1, -0),
                    face = NormalId.Back,
                    at = Vector2.new(16, 0),
                    size = Vector2.new(14, 14),
                },
                {
                    right = Vector3.new(0, 0, 1),
                    down = Vector3.new(-0, -1, -0),
                    face = NormalId.Left,
                    at = Vector2.new(32, 0),
                    size = Vector2.new(14, 14),
                },
                {
                    right = Vector3.new(-0, -0, -1),
                    down = Vector3.new(-0, -1, -0),
                    face = NormalId.Right,
                    at = Vector2.new(48, 0),
                    size = Vector2.new(14, 14),
                },
                {
                    right = Vector3.new(-1, -0, -0),
                    down = Vector3.new(-0, -0, -1),
                    face = NormalId.Top,
                    at = Vector2.new(64, 0),
                    size = Vector2.new(14, 14),
                },
                {
                    right = Vector3.new(1, 0, 0),
                    down = Vector3.new(-0, -0, -1),
                    face = NormalId.Bottom,
                    at = Vector2.new(80, 0),
                    size = Vector2.new(14, 14),
                },
            }
        )

        if v4 then
            mark(
                u31,
                {
                    [NormalId.Front] = "ender_front",
                    [NormalId.Back] = "ender_back",
                    [NormalId.Left] = "ender_left",
                    [NormalId.Right] = "ender_right",
                    [NormalId.Top] = "ender_top",
                    [NormalId.Bottom] = "ender_bottom",
                }
            )
        end
    else
        u31.Transparency = 1
        v2 = Vector3.new(14, 9, 14) * v3
        v1 = Instance.new("Part")
        v1.Name = "Base"
        v1.Size = v2
        v1.Material = Enum.Material.SmoothPlastic
        v1.Color = v5
        v1.TopSurface = Enum.SurfaceType.Smooth
        v1.BottomSurface = Enum.SurfaceType.Smooth
        v1.CanTouch = false
        v2 = CFrame.new(0, v3 * -2.5, 0)
        v1.Anchored = false
        v1.CanCollide = false
        v1.CanQuery = false
        v1.CanTouch = false
        v1.Massless = true
        v1.CFrame = u31.CFrame * v2
        local Weld = Instance.new("Weld")
        Weld.Part0 = u31
        Weld.Part1 = v1
        Weld.C0 = v2
        Weld.Parent = v1
        v1.Parent = u31
        local v8 = Vector3.new(14, 5, 14) * v3
        v2 = Instance.new("Part")
        v2.Name = "Lid"
        v2.Size = v8
        v2.Material = Enum.Material.SmoothPlastic
        v2.Color = v5
        v2.TopSurface = Enum.SurfaceType.Smooth
        v2.BottomSurface = Enum.SurfaceType.Smooth
        v2.CanTouch = false
        v8 = u46.chestLid(v3, 0)
        v2.Anchored = false
        v2.CanCollide = false
        v2.CanQuery = false
        v2.CanTouch = false
        v2.Massless = true
        v2.CFrame = u31.CFrame * v8
        local Weld_2 = Instance.new("Weld")
        Weld_2.Part0 = u31
        Weld_2.Part1 = v2
        Weld_2.C0 = v8
        Weld_2.Parent = v2
        v2.Parent = u31
        v7 = v2

        skin(
            v1,
            entity_chest_faces,
            {
                {
                    right = Vector3.new(-1, -0, -0),
                    down = Vector3.new(-0, -1, -0),
                    face = NormalId.Front,
                    at = Vector2.new(0, 5),
                    size = Vector2.new(14, 9),
                },
                {
                    right = Vector3.new(1, 0, 0),
                    down = Vector3.new(-0, -1, -0),
                    face = NormalId.Back,
                    at = Vector2.new(16, 5),
                    size = Vector2.new(14, 9),
                },
                {
                    right = Vector3.new(0, 0, 1),
                    down = Vector3.new(-0, -1, -0),
                    face = NormalId.Left,
                    at = Vector2.new(32, 5),
                    size = Vector2.new(14, 9),
                },
                {
                    right = Vector3.new(-0, -0, -1),
                    down = Vector3.new(-0, -1, -0),
                    face = NormalId.Right,
                    at = Vector2.new(48, 5),
                    size = Vector2.new(14, 9),
                },
                {
                    right = Vector3.new(1, 0, 0),
                    down = Vector3.new(-0, -0, -1),
                    face = NormalId.Bottom,
                    at = Vector2.new(80, 0),
                    size = Vector2.new(14, 14),
                },
            }
        )

        skin(
            v2,
            entity_chest_faces,
            {
                {
                    right = Vector3.new(-1, -0, -0),
                    down = Vector3.new(-0, -1, -0),
                    face = NormalId.Front,
                    at = Vector2.new(0, 0),
                    size = Vector2.new(14, 5),
                },
                {
                    right = Vector3.new(1, 0, 0),
                    down = Vector3.new(-0, -1, -0),
                    face = NormalId.Back,
                    at = Vector2.new(16, 0),
                    size = Vector2.new(14, 5),
                },
                {
                    right = Vector3.new(0, 0, 1),
                    down = Vector3.new(-0, -1, -0),
                    face = NormalId.Left,
                    at = Vector2.new(32, 0),
                    size = Vector2.new(14, 5),
                },
                {
                    right = Vector3.new(-0, -0, -1),
                    down = Vector3.new(-0, -1, -0),
                    face = NormalId.Right,
                    at = Vector2.new(48, 0),
                    size = Vector2.new(14, 5),
                },
                {
                    right = Vector3.new(-1, -0, -0),
                    down = Vector3.new(-0, -0, -1),
                    face = NormalId.Top,
                    at = Vector2.new(64, 0),
                    size = Vector2.new(14, 14),
                },
            }
        )

        v1.Color = v5:Lerp(Color3.new(0, 0, 0), 0.55)

        if v4 then
            mark(
                v1,
                {
                    [NormalId.Front] = "ender_base_front",
                    [NormalId.Back] = "ender_base_back",
                    [NormalId.Left] = "ender_base_left",
                    [NormalId.Right] = "ender_base_right",
                    [NormalId.Bottom] = "ender_bottom",
                }
            )

            mark(
                v2,
                {
                    [NormalId.Front] = "ender_lid_front",
                    [NormalId.Back] = "ender_lid_back",
                    [NormalId.Left] = "ender_lid_left",
                    [NormalId.Right] = "ender_lid_right",
                    [NormalId.Top] = "ender_top",
                }
            )
        end
    end

    v1 = Vector3.new(2, 4, 1) * v3
    v5 = Instance.new("Part")
    v5.Name = "Latch"
    v5.Size = v1
    v5.Material = Enum.Material.SmoothPlastic
    v5.Color = u266
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.CanTouch = false
    v5.CastShadow = false

    skin(
        v5,
        entity_chest_faces,
        {
            {
                right = Vector3.new(-1, -0, -0),
                down = Vector3.new(-0, -1, -0),
                face = NormalId.Front,
                at = Vector2.new(96, 0),
                size = Vector2.new(2, 4),
            },
            {
                right = Vector3.new(0, 0, 1),
                down = Vector3.new(-0, -1, -0),
                face = NormalId.Left,
                at = Vector2.new(99, 0),
                size = Vector2.new(1, 4),
            },
            {
                right = Vector3.new(-0, -0, -1),
                down = Vector3.new(-0, -1, -0),
                face = NormalId.Right,
                at = Vector2.new(101, 0),
                size = Vector2.new(1, 4),
            },
            {
                right = Vector3.new(-1, -0, -0),
                down = Vector3.new(-0, -0, -1),
                face = NormalId.Top,
                at = Vector2.new(103, 0),
                size = Vector2.new(2, 1),
            },
            {
                right = Vector3.new(1, 0, 0),
                down = Vector3.new(-0, -0, -1),
                face = NormalId.Bottom,
                at = Vector2.new(106, 0),
                size = Vector2.new(2, 1),
            },
        }
    )

    if v4 then
        mark(
            v5,
            {
                [NormalId.Front] = "ender_latch_front",
                [NormalId.Left] = "ender_latch_left",
                [NormalId.Right] = "ender_latch_right",
                [NormalId.Top] = "ender_latch_top",
                [NormalId.Bottom] = "ender_latch_bottom",
            }
        )

        u31:AddTag("PixelChest")
    end

    v2 = if not a3 then
        CFrame.new(0, v3 * 2, v3 * -7.5)
    else
        CFrame.new(0, v3 * -2.5, v3 * -7.5)
    v5.Anchored = false
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CanTouch = false
    v5.Massless = true
    v5.CFrame = v7.CFrame * v2
    v6 = Instance.new("Weld")
    v6.Part0 = v7
    v6.Part1 = v5
    v6.C0 = v2
    v6.Parent = v5
    v5.Parent = v7

    if a3 then
        u31:SetAttribute("Px", v3)
        u31:AddTag("OpenableChest")
    end

    ;(u31:GetPropertyChangedSignal("Transparency")):Connect(function() -- Line: 490; upvalues: u31 (val)
        local Transparency = u31.Transparency

        for i, j in u31:GetDescendants() do
            if j:IsA("ImageLabel") then
                j.ImageTransparency = Transparency
            elseif j:IsA("BasePart") then
                j.Transparency = Transparency
            end
        end
    end)

    return u31
end

function u46.chestLid(a1, a2) -- Line: 637; types: a1: number, a2: number
    return (CFrame.new(0, a1 * 2, a1 * 7)) * CFrame.Angles(a2, 0, 0)
        * CFrame.new(0, a1 * 2.5, a1 * -7)
end

local u298 = Color3.fromRGB(82, 62, 48)

function u46.banner(a1, a2, a3)
    -- Line: 647
    -- upvalues: Assets (val), Blocks (val), u298 (val), skin (val), boxUV (val), NormalId (val)
    -- types: a1: userdata, a2: Vector2, a3: number
    local u3 = a3 / 16
    local entity_banner_base = Assets.image("entity_banner_base")
    local entity_banner_pattern_base = Assets.image("entity_banner_pattern_base")
    local v1 = Blocks.dye(a1)
    local color = a1

    if v1 then
        for i, j in Blocks.DYES do
            if j.name == v1 then
                color = j.color
            end
        end
    end

    local u34 = Instance.new("Model")
    u34.Name = "Banner"

    local function piece(a1, a2_2, a3, a4)
        -- Line: 663
        -- upvalues: u3 (val), a2 (val), u34 (val)
        -- types: a1: string, a2_2: vector, a3: vector, a4: userdata
        local v1 = a2_2 * 0.6666666666666666 * u3
        local v2 = Instance.new("Part")
        v2.Name = a1
        v2.Size = v1
        v2.Material = Enum.Material.SmoothPlastic
        v2.Color = a4
        v2.TopSurface = Enum.SurfaceType.Smooth
        v2.BottomSurface = Enum.SurfaceType.Smooth
        v2.CanTouch = false
        v2.Anchored = true
        v2.CanCollide = false
        v2.CanQuery = false
        v2.CFrame = a2 * CFrame.new(a3 * u3)
        v2.Parent = u34

        return v2
    end

    local v2 = Vector3.new(1.3333333730697632, 28, 1.3333333730697632) * u3
    local v3 = Instance.new("Part")
    v3.Name = "Pole"
    v3.Size = v2
    v3.Material = Enum.Material.SmoothPlastic
    v3.Color = u298
    v3.TopSurface = Enum.SurfaceType.Smooth
    v3.BottomSurface = Enum.SurfaceType.Smooth
    v3.CanTouch = false
    v3.Anchored = true
    v3.CanCollide = false
    v3.CanQuery = false
    v3.CFrame = a2 * CFrame.new(Vector3.new(0, 14, 0) * u3)
    v3.Parent = u34

    skin(
        v3,
        entity_banner_base,
        (boxUV(
            44,
            0,
            2,
            42,
            2,
            {NormalId.Bottom}
        ))
    )

    local v4 = Vector3.new(13.333333969116211, 1.3333333730697632, 1.3333333730697632) * u3
    local v5 = Instance.new("Part")
    v5.Name = "Bar"
    v5.Size = v4
    v5.Material = Enum.Material.SmoothPlastic
    v5.Color = u298
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.CanTouch = false
    v5.Anchored = true
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CFrame = a2 * CFrame.new(Vector3.new(0, 28.66666603088379, 0) * u3)
    v5.Parent = u34

    skin(v5, entity_banner_base, (boxUV(0, 42, 20, 2, 2)))

    v4 = Vector3.new(13.333333969116211, 26.666667938232422, 0.6666666865348816) * u3
    v5 = Instance.new("Part")
    v5.Name = "Flag"
    v5.Size = v4
    v5.Material = Enum.Material.SmoothPlastic
    v5.Color = color
    v5.TopSurface = Enum.SurfaceType.Smooth
    v5.BottomSurface = Enum.SurfaceType.Smooth
    v5.CanTouch = false
    v5.Anchored = true
    v5.CanCollide = false
    v5.CanQuery = false
    v5.CFrame = a2 * CFrame.new(Vector3.new(0, 16, -1) * u3)
    v5.Parent = u34

    skin(v5, entity_banner_pattern_base, boxUV(0, 0, 20, 40, 1), color)

    u34.PrimaryPart = v3

    return u34
end

local u300 = {}

local function extruded(a1, a2, a3) -- Line: 688; upvalues: u300 (val); types: a1: string, a2: number, a3: number?
    local Part_2, v1, v2, v3, v4, v5
    local v6 = a3 or 16
    local v7 = ("%*|%*|%*"):format(a2, v6, a1)
    local v8 = u300[v7]

    if v8 then
        return v8:Clone()
    end

    v8 = a2 / v6
    local Part = Instance.new("Part")
    Part.Size = Vector3.new(a2, a2, v8)
    Part.Transparency = 1

    for i, j, k, n, m in a1:gmatch("(%d+),(%d+),(%d+),(%d+),(%x+)") do
        v1 = tonumber(i)
        v2 = tonumber(j)
        v3 = tonumber(k)
        v4 = tonumber(n)
        Part_2 = Instance.new("Part")
        Part_2.Name = "Pixel"
        Part_2.Size = Vector3.new(v3 * v8, v4 * v8, v8)
        Part_2.Color = Color3.fromHex(m)
        Part_2.Material = Enum.Material.SmoothPlastic
        Part_2.TopSurface = Enum.SurfaceType.Smooth
        Part_2.BottomSurface = Enum.SurfaceType.Smooth
        Part_2.CastShadow = false
        Part_2.CanCollide = false
        Part_2.CanQuery = false
        Part_2.CanTouch = false
        Part_2.Massless = true
        v5 = CFrame.new((v1 + v3 / 2 - v6 / 2) * v8, (v6 / 2 - v2 - v4 / 2) * v8, 0)
        Part_2.CFrame = v5
        v4 = Instance.new("Weld")
        v4.Part0 = Part
        v4.Part1 = Part_2
        v4.C0 = v5
        v4.Parent = Part_2
        Part_2.Parent = Part
    end

    u300[v7] = Part

    return Part:Clone()
end

local function held(a1) -- Line: 729; types: a1: userdata
    a1.Anchored = false
    a1.CanCollide = false
    a1.CanQuery = false
    a1.CanTouch = false
    a1.Massless = true
    a1.Name = "Held"

    return a1
end

local u303 = {
    ladder = "2,0,1,3,5c4c3e 3,0,1,2,3b2b23 12,0,1,2,5c4c3e 13,0,1,4,3b2b23 1,1,1,1,524236 4,1,2,1,524236 6,1,3,1,5c4c3e 9,1,3,1,524236 14,1,1,1,524236 1,2,1,1,4a392d 3,2,1,4,4a392d 4,2,3,1,3b2b23 7,2,4,1,4a392d 11,2,1,1,3b2b23 12,2,1,3,524236 14,2,1,1,4a392d 2,3,1,1,524236 2,4,1,1,5c4c3e 13,4,1,2,4a392d 1,5,2,1,5c4c3e 4,5,3,1,524236 7,5,4,1,5c4c3e 11,5,2,1,524236 14,5,1,1,524236 1,6,1,1,4a392d 2,6,1,1,5c4c3e 3,6,3,1,3b2b23 6,6,4,1,4a392d 10,6,2,1,3b2b23 12,6,1,3,5c4c3e 13,6,2,1,4a392d 2,7,1,2,524236 3,7,1,2,3b2b23 13,7,1,1,4a392d 13,8,1,4,3b2b23 1,9,1,1,524236 2,9,1,3,5c4c3e 3,9,1,2,4a392d 4,9,2,1,524236 6,9,4,1,5c4c3e 10,9,3,1,524236 14,9,1,1,524236 1,10,1,1,4a392d 4,10,3,1,3b2b23 7,10,4,1,4a392d 11,10,1,1,3b2b23 12,10,1,1,524236 14,10,1,1,4a392d 3,11,1,3,3b2b23 12,11,1,2,5c4c3e 2,12,1,3,524236 13,12,1,2,4a392d 1,13,1,1,5c4c3e 4,13,4,1,524236 8,13,3,1,5c4c3e 11,13,2,1,524236 14,13,1,1,524236 1,14,1,1,4a392d 3,14,1,2,4a392d 4,14,2,1,3b2b23 6,14,4,1,4a392d 10,14,2,1,3b2b23 12,14,1,2,524236 13,14,1,2,3b2b23 14,14,1,1,4a392d 2,15,1,1,5c4c3e",
}
u46.FLAT_BLOCK_SCALE = 1.7

function u46.flatBlock(a1) -- Line: 748; upvalues: Items (val), Blocks (val), u303 (val); types: a1: string
    local v1 = Items.get(a1)
    local v2 = if not v1 then
        nil
    else
        if v1.kind ~= "block" then
            nil
        else
            if not v1.block then nil else Blocks.get(v1.block)

    if v1 and v2 and v2.thin then
        return u303[v2.id]
    end

    return nil
end

function u46.item(a1, a2, a3)
    -- Line: 758
    -- upvalues: Items (val), ItemShapes (val), Blocks (val), u46 (val), extruded (val), faceTextures (val)
    -- upvalues: Assets (val)
    -- types: a1: string, a2: userdata?, a3: number?
    local ImageLabel, SurfaceGui, u109, u214, v1, v2, v3
    local v4 = Items.get(a1)

    if not v4 then
        return nil
    end

    local v5 = ItemShapes[v4.icon:sub(6)]

    if v4.kind ~= "block" then
        if u46.flatBlock(a1) then
            u214 = extruded(u46.flatBlock(a1), (a3 or 1) * u46.FLAT_BLOCK_SCALE)
        elseif v4.kind ~= "block" then
            if not v5 then
                u214 = Instance.new("Part")
                u214.Size = Vector3.new(1.7999999523162842, 1.7999999523162842, 0.05000000074505806)
                u214.Transparency = 1
                v1 = {Enum.NormalId.Front, Enum.NormalId.Back}
                v2 = nil
                v3 = nil

                for i, j in v1, v2, v3 do
                    SurfaceGui = Instance.new("SurfaceGui")
                    SurfaceGui.Face = j
                    SurfaceGui.CanvasSize = Vector2.new(16, 16)
                    SurfaceGui.LightInfluence = 1
                    ImageLabel = Instance.new("ImageLabel")
                    ImageLabel.Size = UDim2.fromScale(1, 1)
                    ImageLabel.BackgroundTransparency = 1
                    ImageLabel.Image = Assets.image(v4.icon)
                    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated

                    if j == Enum.NormalId.Back then
                        ImageLabel.ImageRectOffset = Vector2.new(16, 0)
                        ImageLabel.ImageRectSize = Vector2.new(-16, 16)
                    end

                    ImageLabel.Parent = SurfaceGui
                    SurfaceGui.Parent = u214
                end
            else
                u214 = extruded(v5, a3 or 1.8)
            end
        elseif v4.block then
            v1 = Blocks.get(v4.block)
            v2 = if not v1.tinted then nil else a2
            u214 = u46.block(v4.block, Vector3.new(1, 1, 1), Vector3.new(0, 0, 0), v2)
            u214.Size = Vector3.new(1, 1, 1) * (a3 or 1)

            for m, i5 in u214:GetChildren() do
                if i5:IsA("Texture") then
                    i5:Destroy()
                end
            end

            faceTextures(
                u214,
                v1.faces or {},
                v1.texture,
                v2,
                a3 or 1,
                true
            )

            if not v1.faces and not v1.seeThrough then
                u109 = u214:GetAttribute("SeeThrough") == true
                ;(u214:GetPropertyChangedSignal("Transparency")):Connect(function()
                    -- Line: 219
                    -- upvalues: u109 (val), u214 (val)
                    if u109 then
                        if u214.Transparency == 1 then
                            return
                        end

                        u214:SetAttribute("Fade", u214.Transparency)

                        u214.Transparency = 1
                    end

                    local Transparency_2 = if u214:GetAttribute("SeeThrough") ~= true then
                        u214.Transparency
                    else
                        u214:GetAttribute("Fade") or 0

                    for i, j in u214:GetChildren() do
                        if j:IsA("Texture") and j.Name:sub(1, 4) == "Face" then
                            j.Transparency = Transparency_2
                        end
                    end
                end)
            end
        elseif not v5 then
            u214 = Instance.new("Part")
            u214.Size = Vector3.new(1.7999999523162842, 1.7999999523162842, 0.05000000074505806)
            u214.Transparency = 1
            v1 = {Enum.NormalId.Front, Enum.NormalId.Back}
            v2 = nil
            v3 = nil

            for k, n in v1, v2, v3 do
                SurfaceGui = Instance.new("SurfaceGui")
                SurfaceGui.Face = n
                SurfaceGui.CanvasSize = Vector2.new(16, 16)
                SurfaceGui.LightInfluence = 1
                ImageLabel = Instance.new("ImageLabel")
                ImageLabel.Size = UDim2.fromScale(1, 1)
                ImageLabel.BackgroundTransparency = 1
                ImageLabel.Image = Assets.image(v4.icon)
                ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated

                if n == Enum.NormalId.Back then
                    ImageLabel.ImageRectOffset = Vector2.new(16, 0)
                    ImageLabel.ImageRectSize = Vector2.new(-16, 16)
                end

                ImageLabel.Parent = SurfaceGui
                SurfaceGui.Parent = u214
            end
        else
            u214 = extruded(v5, a3 or 1.8)
        end
    elseif not v4.block then
        if u46.flatBlock(a1) then
            u214 = extruded(u46.flatBlock(a1), (a3 or 1) * u46.FLAT_BLOCK_SCALE)
        elseif v4.kind ~= "block" then
            if not v5 then
                u214 = Instance.new("Part")
                u214.Size = Vector3.new(1.7999999523162842, 1.7999999523162842, 0.05000000074505806)
                u214.Transparency = 1
                v1 = {Enum.NormalId.Front, Enum.NormalId.Back}
                v2 = nil
                v3 = nil

                for i6, i7 in v1, v2, v3 do
                    SurfaceGui = Instance.new("SurfaceGui")
                    SurfaceGui.Face = i7
                    SurfaceGui.CanvasSize = Vector2.new(16, 16)
                    SurfaceGui.LightInfluence = 1
                    ImageLabel = Instance.new("ImageLabel")
                    ImageLabel.Size = UDim2.fromScale(1, 1)
                    ImageLabel.BackgroundTransparency = 1
                    ImageLabel.Image = Assets.image(v4.icon)
                    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated

                    if i7 == Enum.NormalId.Back then
                        ImageLabel.ImageRectOffset = Vector2.new(16, 0)
                        ImageLabel.ImageRectSize = Vector2.new(-16, 16)
                    end

                    ImageLabel.Parent = SurfaceGui
                    SurfaceGui.Parent = u214
                end
            else
                u214 = extruded(v5, a3 or 1.8)
            end
        elseif v4.block then
            v1 = Blocks.get(v4.block)
            v2 = if not v1.tinted then nil else a2
            u214 = u46.block(v4.block, Vector3.new(1, 1, 1), Vector3.new(0, 0, 0), v2)
            u214.Size = Vector3.new(1, 1, 1) * (a3 or 1)

            for i10, i11 in u214:GetChildren() do
                if i11:IsA("Texture") then
                    i11:Destroy()
                end
            end

            faceTextures(
                u214,
                v1.faces or {},
                v1.texture,
                v2,
                a3 or 1,
                true
            )

            if not v1.faces and not v1.seeThrough then
                u109 = u214:GetAttribute("SeeThrough") == true
                ;(u214:GetPropertyChangedSignal("Transparency")):Connect(function()
                    -- Line: 219
                    -- upvalues: u109 (val), u214 (val)
                    if u109 then
                        if u214.Transparency == 1 then
                            return
                        end

                        u214:SetAttribute("Fade", u214.Transparency)

                        u214.Transparency = 1
                    end

                    local Transparency_2 = if u214:GetAttribute("SeeThrough") ~= true then
                        u214.Transparency
                    else
                        u214:GetAttribute("Fade") or 0

                    for i, j in u214:GetChildren() do
                        if j:IsA("Texture") and j.Name:sub(1, 4) == "Face" then
                            j.Transparency = Transparency_2
                        end
                    end
                end)
            end
        elseif not v5 then
            u214 = Instance.new("Part")
            u214.Size = Vector3.new(1.7999999523162842, 1.7999999523162842, 0.05000000074505806)
            u214.Transparency = 1
            v1 = {Enum.NormalId.Front, Enum.NormalId.Back}
            v2 = nil
            v3 = nil

            for i8, i9 in v1, v2, v3 do
                SurfaceGui = Instance.new("SurfaceGui")
                SurfaceGui.Face = i9
                SurfaceGui.CanvasSize = Vector2.new(16, 16)
                SurfaceGui.LightInfluence = 1
                ImageLabel = Instance.new("ImageLabel")
                ImageLabel.Size = UDim2.fromScale(1, 1)
                ImageLabel.BackgroundTransparency = 1
                ImageLabel.Image = Assets.image(v4.icon)
                ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated

                if i9 == Enum.NormalId.Back then
                    ImageLabel.ImageRectOffset = Vector2.new(16, 0)
                    ImageLabel.ImageRectSize = Vector2.new(-16, 16)
                end

                ImageLabel.Parent = SurfaceGui
                SurfaceGui.Parent = u214
            end
        else
            u214 = extruded(v5, a3 or 1.8)
        end
    elseif Blocks.get(v4.block).model == "chest" then
        u214 = u46.chest(a3 or 1)
    elseif u46.flatBlock(a1) then
        u214 = extruded(u46.flatBlock(a1), (a3 or 1) * u46.FLAT_BLOCK_SCALE)
    elseif v4.kind ~= "block" then
        if not v5 then
            u214 = Instance.new("Part")
            u214.Size = Vector3.new(1.7999999523162842, 1.7999999523162842, 0.05000000074505806)
            u214.Transparency = 1
            v1 = {Enum.NormalId.Front, Enum.NormalId.Back}
            v2 = nil
            v3 = nil

            for i12, i13 in v1, v2, v3 do
                SurfaceGui = Instance.new("SurfaceGui")
                SurfaceGui.Face = i13
                SurfaceGui.CanvasSize = Vector2.new(16, 16)
                SurfaceGui.LightInfluence = 1
                ImageLabel = Instance.new("ImageLabel")
                ImageLabel.Size = UDim2.fromScale(1, 1)
                ImageLabel.BackgroundTransparency = 1
                ImageLabel.Image = Assets.image(v4.icon)
                ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated

                if i13 == Enum.NormalId.Back then
                    ImageLabel.ImageRectOffset = Vector2.new(16, 0)
                    ImageLabel.ImageRectSize = Vector2.new(-16, 16)
                end

                ImageLabel.Parent = SurfaceGui
                SurfaceGui.Parent = u214
            end
        else
            u214 = extruded(v5, a3 or 1.8)
        end
    elseif v4.block then
        v1 = Blocks.get(v4.block)
        v2 = if not v1.tinted then nil else a2
        u214 = u46.block(v4.block, Vector3.new(1, 1, 1), Vector3.new(0, 0, 0), v2)
        u214.Size = Vector3.new(1, 1, 1) * (a3 or 1)

        for i16, i17 in u214:GetChildren() do
            if i17:IsA("Texture") then
                i17:Destroy()
            end
        end

        faceTextures(
            u214,
            v1.faces or {},
            v1.texture,
            v2,
            a3 or 1,
            true
        )

        if not v1.faces and not v1.seeThrough then
            u109 = u214:GetAttribute("SeeThrough") == true
            ;(u214:GetPropertyChangedSignal("Transparency")):Connect(function()
                -- Line: 219
                -- upvalues: u109 (val), u214 (val)
                if u109 then
                    if u214.Transparency == 1 then
                        return
                    end

                    u214:SetAttribute("Fade", u214.Transparency)

                    u214.Transparency = 1
                end

                local Transparency_2 = if u214:GetAttribute("SeeThrough") ~= true then
                    u214.Transparency
                else
                    u214:GetAttribute("Fade") or 0

                for i, j in u214:GetChildren() do
                    if j:IsA("Texture") and j.Name:sub(1, 4) == "Face" then
                        j.Transparency = Transparency_2
                    end
                end
            end)
        end
    elseif not v5 then
        u214 = Instance.new("Part")
        u214.Size = Vector3.new(1.7999999523162842, 1.7999999523162842, 0.05000000074505806)
        u214.Transparency = 1
        v1 = {Enum.NormalId.Front, Enum.NormalId.Back}
        v2 = nil
        v3 = nil

        for i14, i15 in v1, v2, v3 do
            SurfaceGui = Instance.new("SurfaceGui")
            SurfaceGui.Face = i15
            SurfaceGui.CanvasSize = Vector2.new(16, 16)
            SurfaceGui.LightInfluence = 1
            ImageLabel = Instance.new("ImageLabel")
            ImageLabel.Size = UDim2.fromScale(1, 1)
            ImageLabel.BackgroundTransparency = 1
            ImageLabel.Image = Assets.image(v4.icon)
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated

            if i15 == Enum.NormalId.Back then
                ImageLabel.ImageRectOffset = Vector2.new(16, 0)
                ImageLabel.ImageRectSize = Vector2.new(-16, 16)
            end

            ImageLabel.Parent = SurfaceGui
            SurfaceGui.Parent = u214
        end
    else
        u214 = extruded(v5, a3 or 1.8)
    end

    local kind = v4.kind

    if kind == "sword" or kind == "axe" or kind == "pickaxe" or kind == "stick" then
        u214:SetAttribute("HoldStyle", "handheld")
    elseif kind == "bow" then
        u214:SetAttribute("HoldStyle", "bow")
    end

    v1 = u214
    v1.Anchored = false
    v1.CanCollide = false
    v1.CanQuery = false
    v1.CanTouch = false
    v1.Massless = true
    v1.Name = "Held"

    return v1
end

function u46.itemFromIcon(a1, a2)
    -- Line: 824
    -- upvalues: ItemShapes (val), extruded (val)
    -- types: a1: string, a2: number?
    local v1 = ItemShapes[a1:sub(6)]

    if not v1 then
        return nil
    end

    local v2 = extruded(v1, a2 or 1.8)
    v2.Anchored = false
    v2.CanCollide = false
    v2.CanQuery = false
    v2.CanTouch = false
    v2.Massless = true
    v2.Name = "Held"

    return v2
end

function u46.fromShape(a1, a2, a3)
    -- Line: 833
    -- upvalues: extruded (val)
    -- types: a1: string, a2: number, a3: number?
    local v1 = extruded(a1, a2, a3)
    v1.Anchored = false
    v1.CanCollide = false
    v1.CanQuery = false
    v1.CanTouch = false
    v1.Massless = true
    v1.Name = "Held"

    return v1
end

local u309 = {
    weapon_crimson = {
        base = "sword_diamond",
        colors = {
            ["456673"] = "591019",
            ["263b4d"] = "33080e",
            ["6897a1"] = "b81d2c",
            b8d9d5 = "f04252",
            e4f0ec = "ffa3aa",
            ["4b4f4f"] = "5c3f14",
            ["303738"] = "3b2609",
            ["646464"] = "9c6f1e",
            ["858281"] = "cc9928",
            b5b1ac = "ffd65c",
        },
    },
    weapon_cobalt = {
        base = "sword_diamond",
        colors = {
            ["456673"] = "0f275c",
            ["263b4d"] = "081538",
            ["6897a1"] = "1d5fd6",
            b8d9d5 = "5ca4ff",
            e4f0ec = "c7e4ff",
            ["4b4f4f"] = "2c3b52",
            ["303738"] = "1a2333",
            ["646464"] = "566b8a",
            ["858281"] = "8aa4c7",
            b5b1ac = "d0e3fa",
        },
    },
    weapon_amethyst = {
        base = "sword_diamond",
        colors = {
            ["456673"] = "351459",
            ["263b4d"] = "1f0a38",
            ["6897a1"] = "7c3aed",
            b8d9d5 = "c084fc",
            e4f0ec = "f2d9ff",
            ["4b4f4f"] = "4b3d59",
            ["303738"] = "2d2338",
            ["646464"] = "7a688c",
            ["858281"] = "a997bd",
            b5b1ac = "e0d4ed",
        },
    },
    weapon_magma = {
        base = "sword_netherite",
        colors = {
            ["1f1d29"] = "240c08",
            ["0d0d14"] = "120504",
            ["2d2836"] = "3b1710",
            ["3c3340"] = "d93814",
            ["4d414c"] = "ff7b1a",
            ["665d62"] = "ffb833",
            ["80797c"] = "ffe680",
            ["4b4f4f"] = "361d19",
            ["303738"] = "1f100e",
            ["646464"] = "693124",
            ["858281"] = "a64b26",
            ["999491"] = "d96a26",
            b5b1ac = "ff9e3d",
        },
    },
    weapon_obsidian = {
        base = "sword_netherite",
        colors = {
            ["1f1d29"] = "140b24",
            ["0d0d14"] = "090512",
            ["2d2836"] = "1f1238",
            ["3c3340"] = "352059",
            ["4d414c"] = "4d2d80",
            ["665d62"] = "7c52b8",
            ["80797c"] = "b08ce6",
            ["4b4f4f"] = "231b30",
            ["303738"] = "130e1c",
            ["646464"] = "3f3254",
            ["858281"] = "624e80",
            ["999491"] = "7f67a3",
            b5b1ac = "a88fd1",
        },
    },
    weapon_master_gold = {
        base = "sword_diamond",
        colors = {
            ["456673"] = "664104",
            ["263b4d"] = "3d2502",
            ["6897a1"] = "d4940a",
            b8d9d5 = "ffd23f",
            e4f0ec = "fff5bd",
            ["4b4f4f"] = "59380c",
            ["303738"] = "362006",
            ["646464"] = "8f5e16",
            ["858281"] = "c48723",
            b5b1ac = "f2bd49",
        },
    },
    weapon_master_diamond = {
        base = "sword_diamond",
        colors = {
            ["456673"] = "0e546e",
            ["263b4d"] = "073042",
            ["6897a1"] = "18b0e0",
            b8d9d5 = "75f4ff",
            e4f0ec = "e6fdff",
            ["4b4f4f"] = "42525c",
            ["303738"] = "253038",
            ["646464"] = "708896",
            ["858281"] = "a8c2d1",
            b5b1ac = "e6f4fa",
        },
    },
    weapon_master_darkmatter = {
        base = "sword_netherite",
        colors = {
            ["1f1d29"] = "1a062b",
            ["0d0d14"] = "0b0214",
            ["2d2836"] = "2e0b4d",
            ["3c3340"] = "6e12a8",
            ["4d414c"] = "c824ff",
            ["665d62"] = "ff4dd2",
            ["80797c"] = "ffb8f2",
            ["4b4f4f"] = "2b0e40",
            ["303738"] = "150621",
            ["646464"] = "521d78",
            ["858281"] = "8a30ba",
            ["999491"] = "b84de6",
            b5b1ac = "f09eff",
        },
    },
}
local u415 = {}

function u46.weaponSkinShape(a1)
    -- Line: 975
    -- upvalues: WeaponSkins (val), u309 (val), u415 (val), ItemShapes (val)
    -- types: a1: string
    local v1 = WeaponSkins[a1]

    if v1 then
        return v1.shape, v1.size
    end

    local u6 = u309[a1]

    if not u6 then
        if a1 == "weapon_default" then
            return ItemShapes.sword_diamond, 16
        end

        return nil, 16
    end

    local v2 = u415[a1]

    if not v2 then
        local v3 = ItemShapes[u6.base]

        if not v3 then
            return nil, 16
        end

        u415[a1] = (v3:gsub(
            ",(%x%x%x%x%x%x)",
            function(a1) -- Line: 989; upvalues: u6 (val); types: a1: string
                return "," .. (u6.colors[a1] or a1)
            end
        ))
    end

    return v2, 16
end

function u46.hasWeaponSkin(a1) -- Line: 1004; upvalues: WeaponSkins (val), u309 (val)
    local v1 = false

    if type(a1) == "string" then
        v1 = true

        if WeaponSkins[a1] == nil then
            v1 = true

            if u309[a1] == nil then
                v1 = a1 == "weapon_default"
            end
        end
    end

    return v1
end

function u46.activeWeaponSkin(a1) -- Line: 1009; upvalues: u46 (val)
    if type(a1) == "string" and a1 ~= "" and a1 ~= "weapon_default" then
        if u46.hasWeaponSkin(a1) then
            return a1
        end

        return nil
    end

    return nil
end

function u46.weaponSkin(a1, a2) -- Line: 1018; upvalues: u46 (val), extruded (val); types: a1: string, a2: number?
    if a1 == "weapon_default" then
        return u46.item("sword_diamond", nil, a2 or 2)
    end

    local v1, v2 = u46.weaponSkinShape(a1)

    if not v1 then
        return nil
    end

    local v3 = extruded(v1, a2 or 2, v2)
    v3:SetAttribute("HoldStyle", "handheld")

    v3.Anchored = false
    v3.CanCollide = false
    v3.CanQuery = false
    v3.CanTouch = false
    v3.Massless = true
    v3.Name = "Held"

    return v3
end

function u46.bedModel(a1, a2, a3)
    -- Line: 1033
    -- upvalues: Grid (val)
    -- types: a1: string?, a2: userdata?, a3: number?
    local v1, v2, v3, v4, v5
    local v6 = a1 or "bed_default"
    local v7 = string.find(v6, "royal") ~= nil
    local v8 = string.find(v6, "diamond") ~= nil
    local v9 = string.find(v6, "void") ~= nil
    local v10 = true

    if string.find(v6, "gold") == nil then
        v10 = v7
    end

    local v11 = string.find(v6, "peppermint") ~= nil
    local u50 = Grid.SIZE * (a3 or 1) / 16
    local u566 = Instance.new("Model")
    u566.Name = "BedPreview_" .. v6
    v6 = if not v9 then
        if not v10 then Color3.fromRGB(142, 102, 62) else Color3.fromRGB(168, 120, 44)
    else
        Color3.fromRGB(36, 26, 52)
    local v12 = if not v10 then
        if not v8 then
            if not v9 then Color3.fromRGB(110, 76, 44) else Color3.fromRGB(132, 62, 224)
        else
            Color3.fromRGB(74, 212, 240)
    else
        Color3.fromRGB(238, 186, 44)
    local v13 = a2
        or (if not v7 then
            if not v8 then
                if not v9 then
                    if not v10 then Color3.fromRGB(196, 42, 42) else Color3.fromRGB(224, 168, 34)
                else
                    Color3.fromRGB(108, 46, 188)
            else
                Color3.fromRGB(48, 192, 228)
        else
            Color3.fromRGB(186, 30, 58))
    local v14 = v13:Lerp(Color3.new(0, 0, 0), 0.22)
    local v15 = if not v11 then Color3.fromRGB(242, 242, 246) else Color3.fromRGB(255, 255, 255)
    local v16 = if not v11 then Color3.fromRGB(228, 228, 234) else Color3.fromRGB(226, 238, 250)
    local v17 = if not v10 then
        if not v8 then
            if not v9 then nil else Color3.fromRGB(168, 86, 255)
        else
            Color3.fromRGB(94, 242, 255)
    else
        Color3.fromRGB(255, 206, 58)

    local function box(a1, a2, a3, a4, a5)
        -- Line: 1073
        -- upvalues: u50 (val), u566 (val)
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
        Part.Material = a5 or Enum.Material.SmoothPlastic
        Part.Color = a4
        Part.Size = (a3 - a2) * u50
        Part.CFrame = CFrame.new((a2 + a3) / 2 * u50)
        Part.Parent = u566

        return Part
    end

    local v18 = {-1, 1}
    local v19 = nil
    local v20 = nil

    for i, j in v18, v19, v20 do
        v1 = {-1, 1}
        v2 = nil
        v3 = nil

        for k, n in v1, v2, v3 do
            v5 = if not (n < 0) then 13 else -16
            box("Leg", Vector3.new(if not (j < 0) then 5 else -8, 0, v5), Vector3.new(v4 + 3, 3, v5 + 3), v12)
        end
    end

    box("Frame", Vector3.new(-8, 3, -16), Vector3.new(8, 6, 16), v6)
    box("HeadRim", Vector3.new(-8, 6, -16), Vector3.new(8, 9, -15), v6)
    box("Sheet", Vector3.new(-8, 6, -15), Vector3.new(8, 9, -5), v16)
    box("Pillow", Vector3.new(-6.800000190734863, 9, -14.199999809265137), Vector3.new(6.800000190734863, 9.899999618530273, -7.199999809265137), v15)
    box("Blanket", Vector3.new(-8, 6, -5), Vector3.new(8, 9.149999618530273, 16), v13)
    box("BlanketFold", Vector3.new(-8.119999885559082, 6.019999980926514, -5.199999809265137), Vector3.new(8.119999885559082, 9.300000190734863, -3.200000047683716), v14)

    if v11 then
        v16 = Color3.fromRGB(250, 250, 252)
        box("Stripe", Vector3.new(-8.0600004196167, 6.019999980926514, -1.2000000476837158), Vector3.new(8.0600004196167, 9.220000267028809, 1.100000023841858), v16)
        box("Stripe", Vector3.new(-8.0600004196167, 6.019999980926514, 3.4000000953674316), Vector3.new(8.0600004196167, 9.220000267028809, 5.699999809265137), v16)
        box("Stripe", Vector3.new(-8.0600004196167, 6.019999980926514, 8), Vector3.new(8.0600004196167, 9.220000267028809, 10.300000190734863), v16)
        box("Stripe", Vector3.new(-8.0600004196167, 6.019999980926514, 12.600000381469727), Vector3.new(8.0600004196167, 9.220000267028809, 14.899999618530273), v16)
        box("PillowTop", Vector3.new(-5.800000190734863, 9.899999618530273, -13.399999618530273), Vector3.new(5.800000190734863, 10.5, -8), v16)
    end

    if v17 then
        local SmoothPlastic = if v9 then
            Enum.Material.Neon
        else
            if not v8 then Enum.Material.SmoothPlastic else Enum.Material.Neon
        box("TrimL", Vector3.new(-8.199999809265137, 4.800000190734863, -15.800000190734863), Vector3.new(-7.800000190734863, 5.800000190734863, 15.800000190734863), v17, SmoothPlastic)
        box("TrimR", Vector3.new(7.800000190734863, 4.800000190734863, -15.800000190734863), Vector3.new(8.199999809265137, 5.800000190734863, 15.800000190734863), v17, SmoothPlastic)
        box("TrimF", Vector3.new(-8.199999809265137, 4.800000190734863, 15.800000190734863), Vector3.new(8.199999809265137, 5.800000190734863, 16.200000762939453), v17, SmoothPlastic)
        box("TrimB", Vector3.new(-8.199999809265137, 4.800000190734863, -16.200000762939453), Vector3.new(8.199999809265137, 5.800000190734863, -15.800000190734863), v17, SmoothPlastic)
    end

    if v7 then
        v17 = Color3.fromRGB(255, 206, 58)
        v14 = Color3.fromRGB(118, 36, 170)
        v18 = {-1, 1}
        v19 = nil
        v20 = nil

        for m, i5 in v18, v19, v20 do
            v1 = {-1, 1}
            v2 = nil
            v3 = nil

            for i6, i7 in v1, v2, v3 do
                v12 = if not (i7 < 0) then 14.68 else -16.18
                box("Post", Vector3.new(if not (i5 < 0) then 6.68 else -8.18, 5.8, v12), Vector3.new(v13 + 1.5, 21, v12 + 1.5), v17)
            end
        end

        box("CanopyTrim", Vector3.new(-8.699999809265137, 21, -16.700000762939453), Vector3.new(8.699999809265137, 22, 16.700000762939453), v17)
        box("Canopy", Vector3.new(-8.5, 22, -16.5), Vector3.new(8.5, 24.799999237060547, 16.5), v14)
    end

    return u566
end

return u46