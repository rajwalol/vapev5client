-- Script path: game:GetService("ReplicatedStorage").Shared.PixelDraw
-- Decompile time: 53.57 ms

local AssetService = game:GetService("AssetService")
local v1 = {}
local u6 = {}
local ChestInsides = require(script.Parent.PixelArt.ChestInsides)
local ChestOutsides = require(script.Parent.PixelArt.ChestOutsides)
local CrateOutsides = require(script.Parent.PixelArt.CrateOutsides)
u6[1] = ChestInsides
u6[2] = ChestOutsides
u6[3] = CrateOutsides
u6[4] = (require(script.Parent.PixelArt.EnderChest))
local u31 = nil
local u32 = {}
local u33 = {}

local function getEditable(a1, a2, a3, a4, a5, a6)
    -- Line: 33
    -- upvalues: u31 (ref), u32 (val), AssetService (val)
    -- types: a1: table, a2: number, a3: number, a4: number, a5: boolean, a6: boolean
    if u31 == false then
        return nil
    end

    local v1 = u32[a1]
    local v2 = ("%*_%*_%*_%*"):format(a3, a4, if not a5 then 0 else 1, if not a6 then 0 else 1)

    if v1 and v1[v2] then
        return v1[v2]
    end

    local u317 = if a4 == 90 then a3 else if a4 ~= 270 then a2 else a3
    local u318 = if a4 == 90 then a2 else if a4 ~= 270 then a3 else a2
    local success, err = pcall(function() -- Line: 51; upvalues: AssetService (upval), u317 (val), u318 (val)
        return AssetService:CreateEditableImage({Size = Vector2.new(u317, u318)})
    end)

    if success and err then
        local v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16
        u31 = true
        local v17 = buffer.create(u317 * u318 * 4)
        local rects = a1.rects
        local v18 = nil
        local v19 = nil
        local v20, v21, v22, v23, v24, v25 = a1, a3, a2, a4, a5, a6

        for i, j in rects, v18, v19 do
            v3 = j[1]
            v4 = j[2]
            v5 = j[3]
            v6 = math.min(j[4], v21 - v4)

            if not (v6 <= 0) then
                v7 = j[5]
                v8 = bit32.rshift(v7, 16)
                v9 = bit32.band(bit32.rshift(v7, 8), 255)
                v10 = bit32.band(v7, 255)
                v11 = v6 - 1

                for k = 0, v11 do
                    v7 = if not v25 then v4 + k else v21 - 1 - (v4 + k)
                    v12 = v5 - 1

                    for n = 0, v12 do
                        v13 = if not v24 then v3 + n else v22 - 1 - (v3 + n)

                        if v23 == 90 then
                            v14 = v21 - 1 - v7
                            v15 = v13
                        elseif v23 == 180 then
                            v14 = v22 - 1 - v13
                            v15 = v21 - 1 - v7
                        elseif v23 ~= 270 then
                            v14 = v13
                            v15 = v7
                        else
                            v14 = v7
                            v15 = v22 - 1 - v13
                        end

                        if v14 >= 0 and v14 < u317 and v15 >= 0 and v15 < u318 then
                            v13 = (v15 * u317 + v14) * 4
                            buffer.writeu8(v17, v13, v8)

                            v16 = v13 + 1
                            buffer.writeu8(v17, v16, v9)

                            v16 = v13 + 2
                            buffer.writeu8(v17, v16, v10)

                            v16 = v13 + 3
                            buffer.writeu8(v17, v16, 255)
                        end
                    end
                end
            end
        end

        err:WritePixelsBuffer(Vector2.zero, Vector2.new(u317, u318), v17)

        if not v1 then
            u32[v20] = {}
        end

        v1[v2] = err

        return err
    end

    u31 = false

    return nil
end

function v1.get(a1) -- Line: 103; upvalues: u6 (val); types: a1: string
    local v1

    for i, j in u6 do
        v1 = j[a1]

        if v1 then
            return v1
        end
    end

    return nil
end

local u36 = {}
local v2 = {right = Vector3.new(0, 0, -1), down = Vector3.new(1, 0, 0)}
u36[Enum.NormalId.Top] = v2
v2 = {right = Vector3.new(0, 0, -1), down = Vector3.new(-1, 0, 0)}
u36[Enum.NormalId.Bottom] = v2
v2 = {right = Vector3.new(-1, 0, 0), down = Vector3.new(0, -1, 0)}
u36[Enum.NormalId.Front] = v2
v2 = {right = Vector3.new(1, 0, 0), down = Vector3.new(0, -1, 0)}
u36[Enum.NormalId.Back] = v2
v2 = {right = Vector3.new(0, 0, -1), down = Vector3.new(0, -1, 0)}
u36[Enum.NormalId.Right] = v2
v2 = {right = Vector3.new(0, 0, 1), down = Vector3.new(0, -1, 0)}
u36[Enum.NormalId.Left] = v2

function v1.draw(a1, a2, a3, a4, a5, a6)
    -- Line: 124
    -- upvalues: u36 (val), getEditable (val), u33 (val)
    -- types: a1: userdata, a3: table, a4: vector, a5: vector, a6: table?
    local v1, v2, v3
    local v4 = a6 or {}
    local v5 = u36[a2]
    local right = v5.right
    local down = v5.down
    v5 = {}
    local v6 = {down, -right}
    local v7 = {-right, -down}
    local v8 = {-down, right}
    v5[1] = {right, down}
    v5[2] = v6
    v5[3] = v7
    v5[4] = v8
    local u503 = 0
    v6 = false
    v7 = false
    v8 = (1 / 0)
    local v9 = nil
    local v10 = nil
    local v11, v12, v13, v14, v15 = a1, a2, a3, a4, a5

    for i, j in v5, v9, v10 do
        v1 = j[1]:Dot(v14)
        v2 = j[2]:Dot(v15)
        v3 = math.abs(v1)

        if v3 > 0.5 then
            v3 = math.abs(v2)

            if v3 > 0.5 then
                v3 = (if not (v1 < 0) then 0 else 1) + (if not (v2 < 0) then 0 else 1)

                if v3 < v8 then
                    u503 = (i - 1) * 90
                    v6 = v1 < 0
                    v7 = v2 < 0
                    v8 = v3
                end
            end
        end
    end

    local Size = v11.Size

    local function across(a1) -- Line: 149; upvalues: Size (val); types: a1: vector
        return (math.abs(a1.X)) * Size.X + (math.abs(a1.Y)) * Size.Y
            + (math.abs(a1.Z)) * Size.Z
    end

    local v16 = Vector2.new(math.max(16, (math.round(((math.abs(right.X)) * Size.X + (math.abs(right.Y)) * Size.Y + (math.abs(right.Z)) * Size.Z) * 40))), (math.max(16, (math.round(((math.abs(down.X)) * Size.X + (math.abs(down.Y)) * Size.Y + (math.abs(down.Z)) * Size.Z) * 40)))))
    local v17 = Instance.new("SurfaceGui")
    v17.Name = "Pixels" .. v12.Name
    v17.Face = v12
    v17.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
    v17.CanvasSize = v16
    v17.LightInfluence = v4.lightInfluence or 1
    v17.Brightness = v4.brightness or 1
    v17.MaxDistance = v4.maxDistance or 250
    v17.ClipsDescendants = true
    v17.Active = false
    local w = v13.w
    local v18 = math.clamp(v4.rows or v13.h, 1, v13.h)
    v5 = getEditable(v13, w, v18, u503, v6, v7)

    if v5 then
        v4 = Instance.new("ImageLabel")
        v4.Name = "Art"
        v4.BackgroundTransparency = 1
        v4.BorderSizePixel = 0
        v4.Size = UDim2.fromScale(1, 1)
        v4.ResampleMode = Enum.ResamplerMode.Pixelated
        v4.Interactable = false
        v4.ImageContent = Content.fromObject(v5)
        v4.Parent = v17
        v17.Parent = v11

        return v17
    end

    v5 = u33[v13]
    v9 = ("%*_%*_%*_%*"):format(v18, u503, if not v6 then 0 else 1, if not v7 then 0 else 1)
    v10 = if not v5 then nil else v5[v9]

    if not v10 then
        local v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29
        local Frame = Instance.new("Frame")
        Frame.Name = "Art"
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        Frame.Size = UDim2.fromScale(1, 1)
        Frame.Interactable = false

        local function turned(a1, a2) -- Line: 196; upvalues: u503 (ref); types: a1: number, a2: number
            if u503 == 90 then
                return 1 - a2, a1
            end

            if u503 == 180 then
                return 1 - a1, 1 - a2
            end

            if u503 == 270 then
                return a2, 1 - a1
            end

            return a1, a2
        end

        v2 = nil
        v3 = nil

        for k, n in v13.rects, v2, v3 do
            v19 = n[1]
            v20 = n[2]
            v21 = n[3]
            v22 = math.min(n[4], v18 - v20)

            if not (v22 <= 0) then
                v23 = if not v6 then v19 else w - v19 - v21
                v19 = if not v7 then v20 else v18 - v20 - v22
                v26 = v23 / w
                v27 = v19 / v18

                if u503 == 90 then
                    v24 = 1 - v27
                    v25 = v26
                elseif u503 == 180 then
                    v24 = 1 - v26
                    v25 = 1 - v27
                elseif u503 ~= 270 then
                    v24 = v26
                    v25 = v27
                else
                    v24 = v27
                    v25 = 1 - v26
                end

                v28 = (v23 + v21) / w
                v29 = (v19 + v22) / v18

                if u503 == 90 then
                    v26 = 1 - v29
                    v27 = v28
                elseif u503 == 180 then
                    v26 = 1 - v28
                    v27 = 1 - v29
                elseif u503 ~= 270 then
                    v26 = v28
                    v27 = v29
                else
                    v26 = v29
                    v27 = 1 - v28
                end

                v23 = Instance.new("Frame")
                v23.BorderSizePixel = 0
                v23.Interactable = false
                v22 = n[5]
                v23.BackgroundColor3 = Color3.fromRGB(bit32.rshift(v22, 16), bit32.band(bit32.rshift(v22, 8), 255), (bit32.band(v22, 255)))
                v23.Position = UDim2.fromScale(math.min(v24, v26), (math.min(v25, v27)))
                v23.Size = UDim2.new(math.abs(v26 - v24), 1, math.abs(v27 - v25), 1)
                v23.Parent = Frame
            end
        end

        if not v5 then
            u33[v13] = {}
        end

        v5[v9] = Frame
        v10 = Frame
    end

    v10:Clone().Parent = v17
    v17.Parent = v11

    return v17
end

return v1