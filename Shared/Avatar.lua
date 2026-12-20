-- Script path: game:GetService("ReplicatedStorage").Shared.Avatar
-- Decompile time: 140.80 ms

local v1, v2, v3, v4, v5
local CollectionService = game:GetService("CollectionService")
local PhysicsService = game:GetService("PhysicsService")
local RunService = game:GetService("RunService")
local Assets = require(script.Parent.Assets)
local AvatarAssets = require(script.Parent.AvatarAssets)
local Grid = require(script.Parent.Grid)
local PlayerSkins = require(script.Parent.PlayerSkins)
local u566 = {COLLISION_GROUP = "Characters"}

if RunService:IsServer() then
    pcall(function() -- Line: 41; upvalues: PhysicsService (val), u566 (val)
        PhysicsService:RegisterCollisionGroup(u566.COLLISION_GROUP)
        PhysicsService:CollisionGroupSetCollidable(u566.COLLISION_GROUP, u566.COLLISION_GROUP, false)
    end)
end

u566.TAG = "VoxelRig"
u566.FIGURE_TAG = "LobbyFigure"
u566.CONVERT_TAG = "VoxelAvatar"
local u552 = Grid.SIZE / 16
u566.PIXEL = u552
u566.ROOT_TO_FEET = 3
u566.NECK = Vector3.new(0, 1.5, 0)
u566.SHOULDER = Vector3.new(1.125, 1.125, 0)
u566.HIP = Vector3.new(0.375, -0.75, 0)
u566.TORSO_FROM_NECK = Vector3.new(0, -1.125, 0)
u566.SKULL_FROM_NECK = Vector3.new(0, 0.75, 0)
u566.ARM_FROM_SHOULDER = Vector3.new(0, -0.75, 0)
u566.LEG_FROM_HIP = Vector3.new(0, -1.125, 0)
u566.HEAD_FROM_SKULL = Vector3.new(0, -0.30000001192092896, 0)
local u561 = Vector3.new(8, 8, 8) * u552
local u569 = Vector3.new(8, 12, 4) * u552
local u572 = Vector3.new(4, 12, 4) * u552
local v6 = CFrame.Angles(0, 1.5707963267948966, 0)
local v7 = CFrame.Angles(0, -1.5707963267948966, 0)
u566.JOINTS = table.freeze({
    RootJoint = {
        part0 = "HumanoidRootPart",
        part1 = "Torso",
        c0 = CFrame.new(u566.NECK),
        c1 = CFrame.new(-u566.TORSO_FROM_NECK),
    },
    Neck = {
        part0 = "Torso",
        part1 = "Head",
        c0 = CFrame.new(-u566.TORSO_FROM_NECK),
        c1 = CFrame.new(-(u566.SKULL_FROM_NECK + u566.HEAD_FROM_SKULL)),
    },
    ["Right Shoulder"] = {
        part0 = "Torso",
        part1 = "Right Arm",
        c0 = CFrame.new(u566.SHOULDER - u566.NECK - u566.TORSO_FROM_NECK) * v6,
        c1 = CFrame.new(-u566.ARM_FROM_SHOULDER) * v6,
    },
    ["Left Shoulder"] = {
        part0 = "Torso",
        part1 = "Left Arm",
        c0 = CFrame.new(u566.SHOULDER * Vector3.new(-1, 1, 1) - u566.NECK - u566.TORSO_FROM_NECK)
            * v7,
        c1 = CFrame.new(-u566.ARM_FROM_SHOULDER) * v7,
    },
    ["Right Hip"] = {
        part0 = "Torso",
        part1 = "Right Leg",
        c0 = CFrame.new(u566.HIP - u566.NECK - u566.TORSO_FROM_NECK) * v6,
        c1 = CFrame.new(-u566.LEG_FROM_HIP) * v6,
    },
    ["Left Hip"] = {
        part0 = "Torso",
        part1 = "Left Leg",
        c0 = CFrame.new(u566.HIP * Vector3.new(-1, 1, 1) - u566.NECK - u566.TORSO_FROM_NECK)
            * v7,
        c1 = CFrame.new(-u566.LEG_FROM_HIP) * v7,
    },
})
local u544 = {}
u544.player = {
    sheet = "skin_player",
    head = Color3.fromRGB(196, 140, 104),
    torso = Color3.fromRGB(170, 172, 178),
    arms = Color3.fromRGB(196, 140, 104),
    legs = Color3.fromRGB(44, 52, 92),
}
u544.shopkeeper = {
    sheet = "skin_shopkeeper",
    head = Color3.fromRGB(214, 158, 118),
    torso = Color3.fromRGB(214, 170, 52),
    arms = Color3.fromRGB(214, 170, 52),
    legs = Color3.fromRGB(96, 98, 50),
}
u544.upgrader = {
    sheet = "skin_upgrader",
    head = Color3.fromRGB(204, 150, 112),
    torso = Color3.fromRGB(40, 70, 170),
    arms = Color3.fromRGB(40, 70, 170),
    legs = Color3.fromRGB(62, 62, 70),
}
u544.guide = {
    sheet = "skin_guide",
    head = Color3.fromRGB(206, 152, 114),
    torso = Color3.fromRGB(190, 40, 40),
    arms = Color3.fromRGB(236, 236, 236),
    legs = Color3.fromRGB(30, 30, 34),
}
u544.dummy = {
    sheet = "skin_dummy",
    head = Color3.fromRGB(196, 164, 110),
    torso = Color3.fromRGB(184, 150, 96),
    arms = Color3.fromRGB(184, 150, 96),
    legs = Color3.fromRGB(140, 110, 70),
}
u566.STYLE_SUFFIX = "_f"

local function uploaded(a1) -- Line: 178; upvalues: AvatarAssets (val); types: a1: string
    local v1 = AvatarAssets[a1]
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if v1 ~= "" then
            v2 = v1 ~= "rbxassetid://0"
        end
    end

    return v2
end

for i, j in PlayerSkins do
    v3 = -#u566.STYLE_SUFFIX

    if (string.sub(i, v3)) ~= u566.STYLE_SUFFIX then
        u544[i] = j
    end
end

local v8 = nil
local v9 = nil

for k, n in PlayerSkins, v8, v9 do
    v4 = -#u566.STYLE_SUFFIX - 1
    v1 = string.sub(k, 1, v4)
    v4 = -#u566.STYLE_SUFFIX
    v2 = string.sub(k, v4)

    if v2 == u566.STYLE_SUFFIX and u544[v1] then
        v5 = AvatarAssets[n.sheet]
        v3 = false

        if v5 ~= nil then
            v3 = false

            if v5 ~= "" then
                v3 = v5 ~= "rbxassetid://0"
            end
        end

        v2 = if not v3 then u544[v1] else n
        u544[k] = v2
    end
end

u566.SKINS = table.freeze(u544)
u566.DEFAULT_SKIN = "player"

function u566.styled(a1, a2) -- Line: 199; upvalues: u544 (val), u566 (val); types: a1: string, a2: string?
    if a2 == "female" and u544[a1 .. u566.STYLE_SUFFIX] then
        return a1 .. u566.STYLE_SUFFIX
    end

    return a1
end

function u566.hasStyles(a1)
    -- Line: 207
    -- upvalues: PlayerSkins (val), u566 (val), AvatarAssets (val)
    -- types: a1: string
    local v1 = PlayerSkins[a1 .. u566.STYLE_SUFFIX]
    local v2 = false

    if v1 ~= nil then
        local v3 = AvatarAssets[v1.sheet]
        v2 = false

        if v3 ~= nil then
            v2 = false

            if v3 ~= "" then
                v2 = v3 ~= "rbxassetid://0"
            end
        end
    end

    return v2
end

u566.ARMOR = table.freeze({
    leather = {sheet = "armor_leather", tinted = true, color = Color3.fromRGB(150, 96, 56)},
    chain = {sheet = "armor_chain", tinted = false, color = Color3.fromRGB(96, 100, 110)},
    iron = {sheet = "armor_iron", tinted = false, color = Color3.fromRGB(206, 210, 216)},
    diamond = {sheet = "armor_diamond", tinted = false, color = Color3.fromRGB(50, 200, 190)},
})

local function box(a1, a2, a3, a4, a5) -- Line: 240; types: a1: number, a2: number, a3: number, a4: number, a5: number
    return {
        u = a1,
        v = a2,
        w = a3,
        h = a4,
        d = a5,
    }
end

v8 = {
    u = 0,
    v = 0,
    w = 8,
    h = 8,
    d = 8,
}
v9 = {
    u = 16,
    v = 16,
    w = 8,
    h = 12,
    d = 4,
}
local u328 = {Skull = v8, Torso = v9}
u328["Right Arm"] = {
    u = 40,
    v = 16,
    w = 4,
    h = 12,
    d = 4,
}
u328["Left Arm"] = {
    u = 32,
    v = 48,
    w = 4,
    h = 12,
    d = 4,
}
u328["Right Leg"] = {
    u = 0,
    v = 16,
    w = 4,
    h = 12,
    d = 4,
}
u328["Left Leg"] = {
    u = 16,
    v = 48,
    w = 4,
    h = 12,
    d = 4,
}
local Top = Enum.NormalId.Top
local Bottom = Enum.NormalId.Bottom
local u335 = {
    {
        piece = "helmet",
        part = "Skull",
        inflate = 1.25,
        box = v8,
        skip = {Bottom},
        rows = {0, 3},
    },
    {
        piece = "chest",
        part = "Torso",
        inflate = 1,
        box = v9,
        skip = {Bottom},
        rows = {0, 12},
    },
    {
        piece = "chest",
        part = "Right Arm",
        inflate = 1.25,
        box = {
            u = 40,
            v = 16,
            w = 4,
            h = 12,
            d = 4,
        },
        skip = {Bottom},
        rows = {0, 5},
    },
    {
        piece = "chest",
        part = "Left Arm",
        inflate = 1.25,
        box = {
            u = 32,
            v = 48,
            w = 4,
            h = 12,
            d = 4,
        },
        skip = {Bottom},
        rows = {0, 5},
    },
    {
        piece = "legs",
        part = "Right Leg",
        inflate = 0.5,
        box = {
            u = 0,
            v = 16,
            w = 4,
            h = 12,
            d = 4,
        },
        skip = {Top, Bottom},
        rows = {0, 9},
    },
    {
        piece = "legs",
        part = "Left Leg",
        inflate = 0.625,
        box = {
            u = 16,
            v = 48,
            w = 4,
            h = 12,
            d = 4,
        },
        skip = {Top, Bottom},
        rows = {0, 9},
    },
    {
        piece = "boots",
        part = "Right Leg",
        inflate = 0.875,
        box = {
            u = 0,
            v = 32,
            w = 4,
            h = 12,
            d = 4,
        },
        skip = {Top},
        rows = {8, 12},
    },
    {
        piece = "boots",
        part = "Left Leg",
        inflate = 1.125,
        box = {
            u = 48,
            v = 48,
            w = 4,
            h = 12,
            d = 4,
        },
        skip = {Top},
        rows = {8, 12},
    },
}
u566.FACE_FLIP = {
    [Enum.NormalId.Top] = {x = false, y = false},
    [Enum.NormalId.Bottom] = {x = false, y = false},
    [Enum.NormalId.Front] = {x = false, y = false},
    [Enum.NormalId.Back] = {x = false, y = false},
    [Enum.NormalId.Left] = {x = false, y = false},
    [Enum.NormalId.Right] = {x = false, y = false},
}
local u405 = {
    Enum.NormalId.Top,
    Enum.NormalId.Bottom,
    Enum.NormalId.Right,
    Enum.NormalId.Front,
    Enum.NormalId.Left,
    Enum.NormalId.Back,
}

local function faceRect(a1, a2) -- Line: 339; upvalues: u566 (val); types: a2: table
    local v1, v2
    local u = a2.u
    local v = a2.v
    local w = a2.w
    local h = a2.h
    local d = a2.d

    if a1 == Enum.NormalId.Top then
        v1 = Vector2.new(u + d, v)
        v2 = Vector2.new(w, d)
    elseif a1 == Enum.NormalId.Bottom then
        v1 = Vector2.new(u + d + w, v)
        v2 = Vector2.new(w, d)
    elseif a1 == Enum.NormalId.Right then
        v1 = Vector2.new(u, v + d)
        v2 = Vector2.new(d, h)
    elseif a1 == Enum.NormalId.Front then
        v1 = Vector2.new(u + d, v + d)
        v2 = Vector2.new(w, h)
    elseif a1 ~= Enum.NormalId.Left then
        v1 = Vector2.new(u + d * 2 + w, v + d)
        v2 = Vector2.new(w, h)
    else
        v1 = Vector2.new(u + d + w, v + d)
        v2 = Vector2.new(d, h)
    end

    local v3 = u566.FACE_FLIP[a1]

    if v3 and v3.x then
        v1 = Vector2.new(v1.X + v2.X, v1.Y)
        v2 = Vector2.new(-v2.X, v2.Y)
    end

    if v3 and v3.y then
        v1 = Vector2.new(v1.X, v1.Y + v2.Y)
        v2 = Vector2.new(v2.X, -v2.Y)
    end

    return v1, v2
end

function u566.image(a1) -- Line: 365; upvalues: AvatarAssets (val); types: a1: string
    local v1 = AvatarAssets[a1]

    if v1 and v1 ~= "" and v1 ~= "rbxassetid://0" then
        return v1
    end

    return nil
end

function u566.crisp(a1) -- Line: 382; upvalues: Assets (val); types: a1: string
    local v1 = Assets.image(a1 .. "_x8")

    if v1 ~= "" then
        return v1
    end

    return nil
end

local function faceSize(a1, a2) -- Line: 388; types: a2: vector
    if a1 ~= Enum.NormalId.Front and a1 ~= Enum.NormalId.Back then
        if a1 ~= Enum.NormalId.Left and a1 ~= Enum.NormalId.Right then
            return a2.X, a2.Z
        end

        return a2.Z, a2.Y
    end

    return a2.X, a2.Y
end

local function texture(a1, a2, a3, a4, a5, a6)
    -- Line: 399
    -- upvalues: u405 (val), faceRect (val)
    -- types: a1: userdata, a2: string, a3: string?, a4: table, a5: boolean, a6: userdata?
    local ImageLabel, Size, SurfaceGui, Texture, X, Z, v1, v2, v3, v4
    local v5 = a6 or Color3.new(1, 1, 1)
    local v6 = nil
    local v7 = nil
    local v8, v9, v10, v11, v12 = a4, a3, a1, a5, a2

    for i, j in u405, v6, v7 do
        v1, v2 = faceRect(j, v8)

        if not v9 then
            SurfaceGui = Instance.new("SurfaceGui")
            SurfaceGui.Name = "Skin" .. j.Name
            SurfaceGui.Face = j
            SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
            SurfaceGui.CanvasSize = Vector2.new(math.abs(v2.X), (math.abs(v2.Y)))
                * 8
            SurfaceGui.LightInfluence = 1
            SurfaceGui.MaxDistance = 600
            SurfaceGui.ClipsDescendants = true
            SurfaceGui.Enabled = not v11
            ImageLabel = Instance.new("ImageLabel")
            ImageLabel.Size = UDim2.fromScale(1, 1)
            ImageLabel.BackgroundTransparency = 1
            ImageLabel.BorderSizePixel = 0
            ImageLabel.Image = v12
            ImageLabel.ImageColor3 = v5
            ImageLabel.ImageRectOffset = v1
            ImageLabel.ImageRectSize = v2
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated
            ImageLabel.Parent = SurfaceGui
            SurfaceGui.Parent = v10
        else
            Size = v10.Size

            if j == Enum.NormalId.Front or j == Enum.NormalId.Back then
                X = Size.X
                Z = Size.Y
            elseif j == Enum.NormalId.Left then
                X = Size.Z
                Z = Size.Y
            elseif j ~= Enum.NormalId.Right then
                X = Size.X
                Z = Size.Z
            else
                X = Size.Z
                Z = Size.Y
            end

            v3 = math.abs(v2.X)
            v4 = math.abs(v2.Y)
            Texture = Instance.new("Texture")
            Texture.Name = "Skin" .. j.Name
            Texture.Texture = v9
            Texture.Face = j
            Texture.Color3 = v5
            Texture.StudsPerTileU = X * 64 / v3
            Texture.StudsPerTileV = 64 * Z / v4
            Texture.OffsetStudsU = (v1.X + math.min(v2.X, 0)) * X / v3
            Texture.OffsetStudsV = (v1.Y + math.min(v2.Y, 0)) * Z / v4
            Texture.Transparency = if not v11 then 0 else 1
            Texture.Parent = v10
        end
    end
end

local function clearTexture(a1) -- Line: 442; types: a1: userdata
    for i, j in a1:GetChildren() do
        if j:IsA("SurfaceGui") then
            if j.Name:sub(1, 4) == "Skin" then
                j:Destroy()
            end
        elseif j:IsA("Texture") and j.Name:sub(1, 4) == "Skin" then
            j:Destroy()
        end
    end
end

local function newPart(a1, a2, a3, a4, a5)
    -- Line: 452
    -- types: a1: string, a2: vector, a3: Vector2, a4: userdata, a5: userdata
    local Part = Instance.new("Part")
    Part.Name = a1
    Part.Size = a2
    Part.CFrame = a3
    Part.Color = a4
    Part.Material = Enum.Material.SmoothPlastic
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.CanCollide = false
    Part.CanTouch = false
    Part.Parent = a5

    return Part
end

local function weld(a1, a2, a3) -- Line: 467; types: a1: userdata, a2: userdata, a3: Vector2
    local Weld = Instance.new("Weld")
    Weld.Name = "AvatarWeld"
    Weld.Part0 = a1
    Weld.Part1 = a2
    Weld.C0 = a3
    Weld.Parent = a2
end

u566.REST = table.freeze(
    ((function() -- Line: 477; upvalues: u566 (val)
        local v1 = CFrame.new(u566.NECK)
        local v2 = v1 * CFrame.new(u566.SKULL_FROM_NECK)

        return {
            Torso = v1 * CFrame.new(u566.TORSO_FROM_NECK),
            Skull = v2,
            Head = v2 * CFrame.new(u566.HEAD_FROM_SKULL),
            ["Right Arm"] = CFrame.new(u566.SHOULDER + u566.ARM_FROM_SHOULDER),
            ["Left Arm"] = CFrame.new(u566.SHOULDER * Vector3.new(-1, 1, 1) + u566.ARM_FROM_SHOULDER),
            ["Right Leg"] = CFrame.new(u566.HIP + u566.LEG_FROM_HIP),
            ["Left Leg"] = CFrame.new(u566.HIP * Vector3.new(-1, 1, 1) + u566.LEG_FROM_HIP),
        }
    end)())
)
local u426 = {"Head", "Skull", "Torso", "Right Arm", "Left Arm", "Right Leg", "Left Leg"}
local u434 = {"Head", "Torso", "Right Arm", "Left Arm", "Right Leg", "Left Leg"}

local function skinColor(a1, a2) -- Line: 496; types: a1: table, a2: string
    if a2 == "Skull" then
        return a1.head
    end

    if a2 == "Torso" then
        return a1.torso
    end

    if a2:find("Arm") then
        return a1.arms
    end

    return a1.legs
end

local function skinTint(a1, a2) -- Line: 504; types: a1: table, a2: string
    if a2 == "Skull" then
        return a1.headTint
    end

    if a2 == "Torso" then
        return a1.torsoTint
    end

    if a2:find("Arm") then
        return a1.armsTint
    end

    return a1.legsTint
end

local function farColors(a1) -- Line: 515; types: a1: userdata
    local v1 = {}
    local Armor = a1:FindFirstChild("Armor")

    if Armor then
        local Attribute, v2

        for i, j in Armor:GetChildren() do
            v2 = j:GetAttribute("Limb")
            Attribute = j:GetAttribute("FarColor")

            if type(v2) == "string" and typeof(Attribute) == "Color3" then
                v1[v2] = Attribute
            end
        end
    end

    return v1
end

function u566.applySkin(a1, a2)
    -- Line: 531
    -- upvalues: u566 (val), farColors (val), u328 (val), clearTexture (val), texture (val)
    -- types: a1: userdata, a2: string?
    local head, headTint, v1, v2
    local v3 = u566.SKINS[a2 or ""] or u566.SKINS[u566.DEFAULT_SKIN]

    a1:SetAttribute("AvatarSkin", a2 or u566.DEFAULT_SKIN)

    local v4 = u566.image(v3.sheet)
    local v5 = if not v4 then nil else u566.crisp(v3.sheet)
    local v6 = a1:GetAttribute("Invisible") == true
    local v7 = farColors(a1)
    local v8 = nil
    local v9 = nil

    for i, j in u328, v8, v9 do
        v1 = a1:FindFirstChild(i)

        if v1 then
            clearTexture(v1)

            head = v7[i]
                or (if i ~= "Skull" then
                    if i ~= "Torso" then
                        if not i:find("Arm") then v3.legs else v3.arms
                    else
                        v3.torso
                else
                    v3.head)
            v1.Color = head

            if v4 then
                v2 = if not v7[i] then v5 else nil
                headTint = if i ~= "Skull" then
                    if i ~= "Torso" then
                        if not i:find("Arm") then v3.legsTint else v3.armsTint
                    else
                        v3.torsoTint
                else
                    v3.headTint

                texture(v1, v4, v2, j, v6, headTint)
            end
        end
    end
end

function u566.build(a1, a2)
    -- Line: 552
    -- upvalues: u434 (val), u566 (val), u426 (val), u561 (val), u569 (val), u572 (val), CollectionService (val)
    -- types: a1: userdata, a2: string?
    local v1, v2, v3, v4, v5, v6
    local v7, v8 = a1, a2

    for i, j in a1:GetChildren() do
        if j:IsA("Accessory")
            or j:IsA("Clothing")
            or j:IsA("BodyColors")
            or j:IsA("CharacterMesh")
            or j:IsA("ShirtGraphic") then
            j:Destroy()
        elseif not j:IsA("BasePart") then
            if j:IsA("Folder") and j.Name == "Armor" then
                j:Destroy()
            end
        elseif table.find(u434, j.Name)
            or j.Name == "Skull"
            or j:IsA("Folder") and j.Name == "Armor" then
            j:Destroy()
        end
    end

    local HumanoidRootPart = v7:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        local v9 = CFrame.new()
        v5 = Color3.new(1, 1, 1)
        v4 = Instance.new("Part")
        v4.Name = "HumanoidRootPart"
        v4.Size = Vector3.new(1.5, 1.5, 0.75)
        v4.CFrame = v9
        v4.Color = v5
        v4.Material = Enum.Material.SmoothPlastic
        v4.TopSurface = Enum.SurfaceType.Smooth
        v4.BottomSurface = Enum.SurfaceType.Smooth
        v4.CanCollide = false
        v4.CanTouch = false
        v4.Parent = v7
        v4.CFrame = (v7:GetPivot()) * CFrame.new(0, u566.ROOT_TO_FEET, 0)
        v4.Anchored = true
        HumanoidRootPart = v4
    else
        for k, n in HumanoidRootPart:GetChildren() do
            if n:IsA("Motor6D") then
                n:Destroy()
            end
        end
    end

    v4 = HumanoidRootPart
    v4.Size = Vector3.new(1.5, 1.5, 0.75)
    v4.Transparency = 1
    v4.CanCollide = true
    v4.CollisionGroup = u566.COLLISION_GROUP
    v7.PrimaryPart = v4
    local v10 = {HumanoidRootPart = v4}
    v5 = nil
    local v11 = nil

    for m, i5 in u426, v5, v11 do
        v6 = if i5 ~= "Head" then
            if i5 ~= "Skull" then if i5 ~= "Torso" then u572 else u569 else u561
        else
            Vector3.new(1.5, 0.8999999761581421, 1.5)
        v2 = v4.CFrame * u566.REST[i5]
        v3 = Color3.new(1, 1, 1)
        v1 = Instance.new("Part")
        v1.Name = i5
        v1.Size = v6
        v1.CFrame = v2
        v1.Color = v3
        v1.Material = Enum.Material.SmoothPlastic
        v1.TopSurface = Enum.SurfaceType.Smooth
        v1.BottomSurface = Enum.SurfaceType.Smooth
        v1.CanCollide = false
        v1.CanTouch = false
        v1.Parent = v7
        v1.CollisionGroup = u566.COLLISION_GROUP

        if i5 == "Head" then
            v1.Transparency = 1
            v1.CanCollide = true
        elseif i5 ~= "Torso" then
            v1.Massless = true
        else
            v1.CanCollide = true
        end

        v10[i5] = v1
    end

    for i6, i7 in u566.JOINTS do
        v4 = Instance.new("Motor6D")
        v4.Name = i6
        v4.Part0 = v10[i7.part0]
        v4.Part1 = v10[i7.part1]
        v4.C0 = i7.c0
        v4.C1 = i7.c1
        v4.Parent = v10[i7.part0]
    end

    local Head = v10.Head
    local Skull = v10.Skull
    v11 = CFrame.new(-u566.HEAD_FROM_SKULL)
    local Weld = Instance.new("Weld")
    Weld.Name = "AvatarWeld"
    Weld.Part0 = Head
    Weld.Part1 = Skull
    Weld.C0 = v11
    Weld.Parent = Skull
    v10 = v7:FindFirstChildOfClass("Humanoid")

    if v10 then
        v10.RigType = Enum.HumanoidRigType.R6
        v10.HipHeight = 0
        v10.RequiresNeck = false
    end

    u566.applySkin(v7, v8)
    CollectionService:AddTag(v7, u566.TAG)

    if not v7:IsA("WorldModel") and v7.ModelStreamingMode == Enum.ModelStreamingMode.Default then
        v7.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
    end

    return v7
end

function u566.newRig(a1) -- Line: 632; upvalues: u566 (val); types: a1: string?
    local Model = Instance.new("Model")
    Model.Name = "VoxelRig"
    local Humanoid = Instance.new("Humanoid")
    Humanoid.RigType = Enum.HumanoidRigType.R6
    Humanoid.Parent = Model

    Model:PivotTo((CFrame.new()))

    local v1 = CFrame.new(0, u566.ROOT_TO_FEET, 0)
    local v2 = Color3.new(1, 1, 1)
    local v3 = Instance.new("Part")
    v3.Name = "HumanoidRootPart"
    v3.Size = Vector3.new(1.5, 1.5, 0.75)
    v3.CFrame = v1
    v3.Color = v2
    v3.Material = Enum.Material.SmoothPlastic
    v3.TopSurface = Enum.SurfaceType.Smooth
    v3.BottomSurface = Enum.SurfaceType.Smooth
    v3.CanCollide = false
    v3.CanTouch = false
    v3.Parent = Model
    v3.Transparency = 1
    local Attachment = Instance.new("Attachment")
    Attachment.Name = "RootAttachment"
    Attachment.Parent = v3

    return u566.build(Model, a1)
end

local function outfitKey(a1) -- Line: 649; types: a1: table
    local color, set, v1, v2
    local v3 = {}
    local v4 = {"helmet", "chest", "legs", "boots"}
    local v5 = nil
    local v6 = nil

    for i, j in v4, v5, v6 do
        v2 = a1[j]
        color = v2 and v2.color

        if not v2 then
            v1 = "-"
        else
            set = v2.set
            v1 = set .. (if not color then "" else "#" .. color:ToHex())
        end

        table.insert(v3, v1)
    end

    return table.concat(v3, ",")
end

local function along(a1, a2) -- Line: 660; types: a1: vector, a2: vector
    return (math.abs(a2.X)) * a1.X + (math.abs(a2.Y)) * a1.Y
        + (math.abs(a2.Z)) * a1.Z
end

local u453 = {}
u453[Enum.NormalId.Top] = Enum.NormalId.Bottom
u453[Enum.NormalId.Bottom] = Enum.NormalId.Top
u453[Enum.NormalId.Front] = Enum.NormalId.Back
u453[Enum.NormalId.Back] = Enum.NormalId.Front
u453[Enum.NormalId.Right] = Enum.NormalId.Left
u453[Enum.NormalId.Left] = Enum.NormalId.Right
local u466 = {
    [Enum.NormalId.Top] = false,
    [Enum.NormalId.Bottom] = false,
    [Enum.NormalId.Front] = true,
    [Enum.NormalId.Back] = true,
    [Enum.NormalId.Right] = true,
    [Enum.NormalId.Left] = true,
}

local function layerLabel(a1, a2, a3, a4)
    -- Line: 692
    -- upvalues: faceRect (val), u466 (val)
    -- types: a1: table, a3: number, a4: boolean
    local v1, v2 = faceRect(a2, a1.shell.box)

    if a4 then
        if not u466[a2] then
            v1 = Vector2.new(v1.X, v1.Y + v2.Y)
            v2 = Vector2.new(v2.X, -v2.Y)
        else
            v1 = Vector2.new(v1.X + v2.X, v1.Y)
            v2 = Vector2.new(-v2.X, v2.Y)
        end
    end

    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "Armor" .. a3
    ImageLabel.Size = UDim2.fromScale(1, 1)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BorderSizePixel = 0
    ImageLabel.Image = a1.image
    ImageLabel.ImageRectOffset = v1
    ImageLabel.ImageRectSize = v2
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated
    local tint = a1.tint or Color3.new(1, 1, 1)
    ImageLabel.ImageColor3 = tint
    ImageLabel.ZIndex = a3 + 1

    return ImageLabel
end

function u566.setArmor(a1, a2)
    -- Line: 719
    -- upvalues: outfitKey (val), u335 (val), u566 (val), u552 (val), u405 (val), faceRect (val), u453 (val)
    -- upvalues: layerLabel (val)
    -- types: a1: userdata, a2: table
    local Weld, color, color_2, color_4, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17,
        v18
    local v19 = outfitKey(a2)
    local Armor = a1:FindFirstChild("Armor")

    if Armor and Armor:GetAttribute("Outfit") == v19 then
        return
    end

    if Armor then
        Armor:Destroy()
    end

    local Folder = Instance.new("Folder")
    Folder.Name = "Armor"

    Folder:SetAttribute("Outfit", v19)

    v19 = a1:GetAttribute("Invisible") == true
    local v20 = {}
    local v21 = {}
    local v22 = nil
    local v23 = nil
    local v24, v25 = a1, a2

    for i, j in u335, v22, v23 do
        v1 = v25[j.piece]
        v2 = v1 and u566.ARMOR[v1.set]
        v3 = v24:FindFirstChild(j.part)

        if v1 and v2 and v3 then
            color_2 = if not v2.tinted then nil else v1.color
            v1 = u566.image(v2.sheet)

            if not v1 then
                v1 = j.inflate * u552 * 2
                v5 = j.rows[1]
                v6 = j.rows[2]
                v8 = CFrame.new(0, (j.box.h / 2 - (v5 + v6) / 2) * u552, 0)
                v7 = Vector3.new(v3.Size.X + v1, (v6 - v5) * u552 + v1, v3.Size.Z + v1)
                color_4 = if not color_2 then v2.color else color_2
                v9 = v3.CFrame * v8
                v5 = Instance.new("Part")
                v5.Name = "ArmorPiece"
                v5.Size = v7
                v5.CFrame = v9
                v5.Color = color_4
                v5.Material = Enum.Material.SmoothPlastic
                v5.TopSurface = Enum.SurfaceType.Smooth
                v5.BottomSurface = Enum.SurfaceType.Smooth
                v5.CanCollide = false
                v5.CanTouch = false
                v5.Parent = Folder
                v5.Transparency = if not v19 then 0 else 1

                if v19 then
                    v5:SetAttribute("VisibleTransparency", 0)
                end

                v5:SetAttribute("Piece", j.piece)

                v5.Massless = true
                v9 = v3.CFrame:ToObjectSpace(v5.CFrame)
                v8 = Instance.new("Weld")
                v8.Name = "AvatarWeld"
                v8.Part0 = v3
                v8.Part1 = v5
                v8.C0 = v9
                v8.Parent = v5
            else
                if not v20[j.part] then
                    v20[j.part] = {}
                    table.insert(v21, j.part)
                end

                table.insert(
                    v20[j.part],
                    {
                        shell = j,
                        image = v1,
                        tint = color_2,
                        color = if not color_2 then v2.color else color_2,
                    }
                )
            end
        end
    end

    v22 = nil
    v23 = nil

    for k, n in v21, v22, v23 do
        v1 = v24:FindFirstChild(n)
        v2 = v20[n]
        v3 = 0
        v4 = {}
        color = nil
        v6 = 0

        for m, i5 in v2 do
            v3 = math.max(v3, i5.shell.inflate)
            table.insert(v4, i5.shell.piece)

            v10 = i5.shell.rows[2] - i5.shell.rows[1]

            if v6 < v10 then
                v11 = v10 * 2

                if i5.shell.box.h <= v11 then
                    color = i5.color
                    v6 = v10
                end
            end
        end

        v6 = v3 * u552 * 2
        v3 = v1.Size + Vector3.new(v6, v6, v6)
        v8 = nil
        v9 = nil

        for i6, i7 in u405, v8, v9 do
            v6 = {}
            v10 = v2
            v11 = nil
            v12 = nil

            for i8, i9 in v10, v11, v12 do
                if not table.find(i9.shell.skip, i7) then
                    table.insert(
                        v6,
                        {layer = i9, i = i8}
                    )
                end
            end

            if #v6 ~= 0 then
                v10 = Vector3.FromNormalId(i7)
                v11 = Vector3.new(math.abs(v10.X), math.abs(v10.Y), (math.abs(v10.Z)))
                v12 = v3 * (Vector3.new(1, 1, 1) - v11) + v11 * 0.01
                v13 = CFrame.new(v10 * ((math.abs(v11.X)) * v3.X + (math.abs(v11.Y)) * v3.Y + (math.abs(v11.Z)) * v3.Z - 0.01) / 2)
                v14 = v1.CFrame * v13
                v15 = Color3.new(1, 1, 1)
                v11 = Instance.new("Part")
                v11.Name = "ArmorPiece"
                v11.Size = v12
                v11.CFrame = v14
                v11.Color = v15
                v11.Material = Enum.Material.SmoothPlastic
                v11.TopSurface = Enum.SurfaceType.Smooth
                v11.BottomSurface = Enum.SurfaceType.Smooth
                v11.CanCollide = false
                v11.CanTouch = false
                v11.Parent = Folder
                v11.Transparency = 1
                v11.CastShadow = false
                _, v15 = faceRect(i7, v2[#v2].shell.box)
                v16 = {false, true}
                v17 = nil
                v18 = nil

                for i10, i11 in v16, v17, v18 do
                    v14 = Instance.new("SurfaceGui")
                    v14.Name = "Skin" .. (if not i11 then i7 else u453[i7]).Name
                    v14.Face = v12
                    v14.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
                    v14.CanvasSize = Vector2.new(math.abs(v15.X), (math.abs(v15.Y)))
                        * 8
                    v14.LightInfluence = 1
                    v14.MaxDistance = 600
                    v14.ClipsDescendants = true
                    v14.Enabled = not v19

                    for i12, i13 in v6 do
                        layerLabel(i13.layer, i7, i13.i, i11).Parent = v14
                    end

                    v14.Parent = v11
                end

                v11:SetAttribute("Piece", (table.concat(v4, ",")))
                v11:SetAttribute("Limb", n)

                if color then
                    v11:SetAttribute("FarColor", color)
                end

                v11.Massless = true
                Weld = Instance.new("Weld")
                Weld.Name = "AvatarWeld"
                Weld.Part0 = v1
                Weld.Part1 = v11
                Weld.C0 = v13
                Weld.Parent = v11
            end
        end
    end

    Folder.Parent = v24
    u566.applySkin(v24, (v24:GetAttribute("AvatarSkin")))
end

function u566.hand(a1) -- Line: 840; upvalues: u552 (val); types: a1: vector
    return CFrame.new(0, -a1.Y / 2 + 2 * u552, -a1.Z / 2 + 1 * u552)
end

local u483 = {}
u483.handheld = {
    rotation = Vector3.new(0, 90, -35),
    translation = Vector3.new(0, 1.25, -3.5),
    scale = 0.85,
    grip = 5,
}
u483.bow = {
    rotation = Vector3.new(5, 80, -45),
    translation = Vector3.new(0.75, 0, 0.25),
    scale = 1,
    grip = 0,
}
u483.generated = {
    rotation = Vector3.new(-90, 0, 0),
    translation = Vector3.new(0, 1, -3),
    scale = 0.55,
    grip = 0,
}
local u491 = CFrame.Angles(0, 0, 3.141592653589793)

function u566.hold(a1, a2, a3)
    -- Line: 860
    -- upvalues: u566 (val), u483 (val), u552 (val), u491 (val)
    -- types: a1: userdata, a2: userdata?, a3: boolean
    local Held = a1:FindFirstChild("Held")

    if Held then
        Held:Destroy()
    end

    local v1 = a1:FindFirstChild("Right Arm")

    if a2 and v1 then
        local v2
        local v3 = u566.hand(v1.Size)

        if not a3 then
            local generated = u483[a2:GetAttribute("HoldStyle") or "generated"] or u483.generated
            local rotation = generated.rotation
            local translation = generated.translation
            local v4 = (Vector3.new(0, -v1.Size.Y / 2 + 9 * u552, u552))
                + translation * u552
            local v5 = generated.grip * (a2.Size.X - generated.scale * 8 * u552)
                / 16
            v2 = u491 * CFrame.new(v4)
                * CFrame.Angles(0, math.rad(rotation.Y), 0)
                * CFrame.Angles(math.rad(rotation.X), 0, 0)
                * CFrame.Angles(0, 0, (math.rad(rotation.Z)))
                * CFrame.new(v5, v5, 0)
        else
            v2 = v3 * CFrame.new(0, -a2.Size.Y * 0.3, -a2.Size.Z * 0.35)
                * CFrame.Angles(0, 0.7853981633974483, 0)
        end

        a2.Name = "Held"
        a2.CFrame = v1.CFrame * v2
        v3 = Instance.new("Weld")
        v3.Name = "AvatarWeld"
        v3.Part0 = v1
        v3.Part1 = a2
        v3.C0 = v2
        v3.Parent = a2
        a2.Parent = a1
    end
end

local u493 = {}

for m, i5 in u566.JOINTS do
    u493[m] = (i5.c0:Inverse())
end

local u507 = CFrame.new(u566.HEAD_FROM_SKULL)

function u566.transformsInto(a1, a2)
    -- Line: 902
    -- upvalues: u507 (val), u566 (val), u493 (val)
    -- types: a1: table, a2: table
    local identity, v1, v2
    local v3 = a1.Skull * u507
    local v4 = a1.Torso:Inverse()
    local JOINTS = u566.JOINTS
    local v5 = nil
    local v6 = nil
    local v7, v8 = a2, a1

    for i, j in JOINTS, v5, v6 do
        v2 = if j.part1 ~= "Head" then v8[j.part1] else v3
        identity = if j.part0 ~= "HumanoidRootPart" then
            if j.part0 ~= "Torso" then v8[j.part0]:Inverse() else v4
        else
            CFrame.identity
        v1 = u493[i] * identity * v2
        v7[i] = v1 * j.c1
    end

    return v7
end

function u566.transforms(a1) -- Line: 916; upvalues: u566 (val); types: a1: table
    return u566.transformsInto(
        a1,
        {}
    )
end

return u566