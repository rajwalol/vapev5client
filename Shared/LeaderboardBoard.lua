-- Script path: game:GetService("ReplicatedStorage").Shared.LeaderboardBoard
-- Decompile time: 61.20 ms

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Assets = require(ReplicatedStorage.Shared.Assets)
local FontMetrics = require(ReplicatedStorage.Shared.FontMetrics)
local Leaderboard = require(ReplicatedStorage.Shared.Leaderboard)
local Progress = require(ReplicatedStorage.Shared.Progress)
local Ranked = require(ReplicatedStorage.Shared.Ranked)
local u30 = {W = 440, H = 680, STUDS_HIGH = 15}
local u38 = Color3.fromRGB(12, 16, 36)
local u43 = Color3.fromRGB(20, 26, 52)
local u48 = Color3.fromRGB(255, 255, 255)
local u53 = Color3.fromRGB(150, 158, 182)
local u58 = Color3.fromRGB(82, 90, 122)
local u63 = Color3.fromRGB(186, 198, 228)
local u68 = Color3.fromRGB(255, 224, 64)
local u73 = Color3.fromRGB(255, 214, 60)
local u78 = Color3.fromRGB(96, 232, 96)
local u79 = {}
local v1 = {
    bg = Color3.fromRGB(96, 72, 20),
    edge = Color3.fromRGB(255, 204, 44),
    name = Color3.fromRGB(255, 226, 120),
}
local v2 = {bg = Color3.fromRGB(56, 64, 92), edge = Color3.fromRGB(206, 214, 234), name = u48}
local v3 = {bg = Color3.fromRGB(84, 46, 24), edge = Color3.fromRGB(220, 132, 66), name = u48}
u79[1] = v1
u79[2] = v2
u79[3] = v3
local u160 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 0.85, 1)),
    ColorSequenceKeypoint.new(0.25, Color3.fromHSV(0.25, 0.85, 1)),
    ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.5, 0.85, 1)),
    ColorSequenceKeypoint.new(0.75, Color3.fromHSV(0.75, 0.85, 1)),
    (ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 0.85, 1))),
})
local glyphs = FontMetrics.seven.glyphs

local function hasGlyph(a1) -- Line: 56; upvalues: glyphs (val); types: a1: number
    return glyphs[a1] ~= nil
end

local function box(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 60
    -- types: a1: userdata, a2: string, a3: number, a4: number, a5: number, a6: number, a7: userdata
    local Frame = Instance.new("Frame")
    Frame.Name = a2
    Frame.BorderSizePixel = 0
    Frame.BackgroundColor3 = a7
    Frame.Position = UDim2.fromOffset(a3, a4)
    Frame.Size = UDim2.fromOffset(a5, a6)
    Frame.Parent = a1

    return Frame
end

local function corner(a1, a2) -- Line: 71; types: a1: userdata, a2: number
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, a2)
    UICorner.Parent = a1
end

local function label(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 78
    -- upvalues: FontMetrics (val)
    -- types: a1: userdata, a2: string, a3: string, a4: number, a5: number, a6: number, a7: number, a8: userdata
    -- types: a10: boolean, a11: number
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = a2
    TextLabel.BackgroundTransparency = 1
    TextLabel.Position = UDim2.fromOffset(a4, a5)
    TextLabel.Size = UDim2.fromOffset(a6, a7)
    local TITLE_FACE = if not a10 then FontMetrics.BODY_FACE else FontMetrics.TITLE_FACE
    TextLabel.FontFace = TITLE_FACE

    if not (a11 > 0) then
        TextLabel.TextScaled = true
    else
        TextLabel.TextSize = a11
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
    end

    TextLabel.TextColor3 = a8
    TextLabel.TextStrokeTransparency = 1
    TextLabel.TextXAlignment = a9
    TextLabel.Text = a3

    TextLabel:SetAttribute("PixelFont", if not a10 then "Seven" else "Ten")

    TextLabel.Parent = a1

    return TextLabel
end

local function head(a1, a2, a3, a4, a5)
    -- Line: 112
    -- types: a1: userdata, a2: number, a3: number, a4: number, a5: userdata
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "Head"
    ImageLabel.BorderSizePixel = 0
    ImageLabel.BackgroundColor3 = Color3.fromRGB(40, 46, 74)
    ImageLabel.Position = UDim2.fromOffset(a2, a3)
    ImageLabel.Size = UDim2.fromOffset(a4, a4)
    ImageLabel.Visible = false
    ImageLabel.Parent = a1
    local UIStroke = Instance.new("UIStroke")
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Color = a5
    UIStroke.Thickness = 2
    UIStroke.Parent = ImageLabel

    return ImageLabel
end

local function icon(a1, a2, a3, a4, a5)
    -- Line: 129
    -- upvalues: Assets (val)
    -- types: a1: userdata, a2: string, a3: string, a4: number, a5: number
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = a2
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = Assets.image(a3)
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated
    ImageLabel.Position = UDim2.fromOffset(a4, 18)
    ImageLabel.Size = UDim2.fromOffset(36, 36)
    ImageLabel.Rotation = a5
    ImageLabel.Parent = a1
end

local function headshot(a1) -- Line: 141; types: a1: number
    if a1 <= 0 then
        return ""
    end

    return (("rbxthumb://type=AvatarHeadShot&id=%*&w=150&h=150"):format(a1))
end

function u30.build(a1, a2, a3)
    -- Line: 148
    -- upvalues: u48 (val), u160 (val), CollectionService (val), u38 (val), icon (val), label (val), Ranked (val)
    -- upvalues: Leaderboard (val), Progress (val), u79 (val), head (val), u53 (val), u68 (val), u43 (val), u63 (val)
    -- upvalues: u78 (val)
    -- types: a1: userdata, a3: boolean?
    local UICorner_3, bg, v1, v2, v3, v4
    local v5 = a3 ~= false
    local v6 = Instance.new("Frame")
    v6.Name = "Border"
    v6.BorderSizePixel = 0
    v6.BackgroundColor3 = u48
    v6.Position = UDim2.fromOffset(0, 0)
    v6.Size = UDim2.fromOffset(440, 680)
    v6.Parent = a1
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 14)
    UICorner.Parent = v6
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Color = u160
    UIGradient.Rotation = 60
    UIGradient.Parent = v6

    if v5 then
        CollectionService:AddTag(UIGradient, "RainbowBorder")
    end

    local v7 = Instance.new("Frame")
    v7.Name = "Panel"
    v7.BorderSizePixel = 0
    v7.BackgroundColor3 = u38
    v7.Position = UDim2.fromOffset(10, 10)
    v7.Size = UDim2.fromOffset(420, 660)
    v7.Parent = v6
    v6 = Instance.new("UICorner")
    v6.CornerRadius = UDim.new(0, 8)
    v6.Parent = v7

    icon(v7, "IconL", a2.icon, 16, 0)
    icon(v7, "IconR", a2.icon, 368, if not a2.mirror then 0 else -90)
    ;(label(v7, "Title", a2.title, 58, 14, 304, 44, a2.color, Enum.TextXAlignment.Center, true, 0)):SetAttribute("PixelShadow", true)

    local v8 = (420
        - (if a2.weekly then
            260
        else
            if a2.daily then 260 else if not a2.seasonal then 150 else 260))
        // 2
    local v9 = a2.color:Lerp(Color3.new(0, 0, 0), 0.15)
    local v10 = Instance.new("Frame")
    v10.Name = "Pill"
    v10.BorderSizePixel = 0
    v10.BackgroundColor3 = v9
    v10.Position = UDim2.fromOffset(v8, 64)
    v10.Size = UDim2.fromOffset(v4, 28)
    v10.Parent = v7
    local UICorner_2 = Instance.new("UICorner")
    UICorner_2.CornerRadius = UDim.new(0, 6)
    UICorner_2.Parent = v10
    v8 = os.time()
    v9 = Ranked.season(v8)

    ;(label(v10, "Text", Leaderboard.boardPill(a2, v8, Progress.weekEnds(Progress.week()), v9, Ranked.seasonEnds(v9)), 8, 4, v4 - 16, 20, u48, Enum.TextXAlignment.Center, true, 0)):SetAttribute("PixelShadow", true)

    local v11 = a2.color:Lerp(u38, 0.3)
    local v12 = Instance.new("Frame")
    v12.Name = "Rule"
    v12.BorderSizePixel = 0
    v12.BackgroundColor3 = v11
    v12.Position = UDim2.fromOffset(14, 102)
    v12.Size = UDim2.fromOffset(392, 4)
    v12.Parent = v7

    for i = 1, 3 do
        v9 = u79[i]
        v2 = "Row" .. i
        v3 = (i - 1) * 62 + 114
        bg = v9.bg
        v8 = Instance.new("Frame")
        v8.Name = v2
        v8.BorderSizePixel = 0
        v8.BackgroundColor3 = bg
        v8.Position = UDim2.fromOffset(12, v3)
        v8.Size = UDim2.fromOffset(396, 56)
        v8.Parent = v7
        v8.Visible = false
        v10 = Instance.new("UICorner")
        v10.CornerRadius = UDim.new(0, 4)
        v10.Parent = v8

        ;(label(v8, "Rank", tostring(i), 6, 6, 34, 44, v9.edge, Enum.TextXAlignment.Center, true, 0)):SetAttribute("PixelShadow", true)
        head(v8, 46, 6, 44, v9.edge)
        label(v8, "Name", "---", 100, 6, 178, 24, v9.name, Enum.TextXAlignment.Left, false, 22)
        label(v8, "User", "", 100, 33, 178, 16, u53, Enum.TextXAlignment.Left, false, 14)
        label(v8, "Value", "", 282, 14, 106, 28, u68, Enum.TextXAlignment.Right, true, 0)
    end

    local ROWS = Leaderboard.ROWS

    for j = 4, ROWS do
        v2 = "Row" .. j
        v3 = (j - 4) * 38 + 302
        v4 = Instance.new("Frame")
        v4.Name = v2
        v4.BorderSizePixel = 0
        v4.BackgroundColor3 = u43
        v4.Position = UDim2.fromOffset(12, v3)
        v4.Size = UDim2.fromOffset(396, 35)
        v4.Parent = v7
        v4.BackgroundTransparency = if j % 2 ~= 0 then 0.5 else 0
        v4.Visible = false
        UICorner_3 = Instance.new("UICorner")
        UICorner_3.CornerRadius = UDim.new(0, 3)
        UICorner_3.Parent = v4

        label(v4, "Rank", tostring(j), 6, 5, 32, 26, u53, Enum.TextXAlignment.Center, true, 0)
        head(v4, 42, 4, 27, Color3.fromRGB(70, 78, 110))
        label(v4, "Name", "---", 78, 7, 200, 22, u48, Enum.TextXAlignment.Left, false, 20)
        label(v4, "Value", "", 282, 5, 106, 26, u68, Enum.TextXAlignment.Right, true, 0)
    end

    v11 = Instance.new("Frame")
    v11.Name = "Notice"
    v11.BorderSizePixel = 0
    v11.BackgroundColor3 = u43
    v11.Position = UDim2.fromOffset(12, 114)
    v11.Size = UDim2.fromOffset(396, 452)
    v11.Parent = v7
    v11.BackgroundTransparency = 0.55
    local UICorner_4 = Instance.new("UICorner")
    UICorner_4.CornerRadius = UDim.new(0, 6)
    UICorner_4.Parent = v11

    ;(label(v11, "Heading", "LOADING...", 20, 174, 356, 38, u63, Enum.TextXAlignment.Center, true, 0)):SetAttribute("PixelShadow", true)
    label(v11, "Sub", "Fetching rankings...", 20, 222, 356, 28, u53, Enum.TextXAlignment.Center, false, 20)

    local v13 = u78:Lerp(u38, 0.25)
    local v14 = Instance.new("Frame")
    v14.Name = "Rule2"
    v14.BorderSizePixel = 0
    v14.BackgroundColor3 = v13
    v14.Position = UDim2.fromOffset(14, 574)
    v14.Size = UDim2.fromOffset(392, 4)
    v14.Parent = v7
    v11 = Instance.new("Frame")
    v11.Name = "You"
    v11.BorderSizePixel = 0
    v11.BackgroundColor3 = u43
    v11.Position = UDim2.fromOffset(12, 586)
    v11.Size = UDim2.fromOffset(396, 54)
    v11.Parent = v7
    local UICorner_5 = Instance.new("UICorner")
    UICorner_5.CornerRadius = UDim.new(0, 4)
    UICorner_5.Parent = v11

    v11:SetAttribute("Board", v1.id)
    v11:SetAttribute("Stat", v1.stat)
    v11:SetAttribute("Hours", v1.hours == true)
    ;(label(v11, "Tag", "YOU", 12, 13, 66, 28, u78, Enum.TextXAlignment.Left, true, 0)):SetAttribute("PixelShadow", true)
    label(v11, "Status", "loading...", 86, 16, 186, 22, u53, Enum.TextXAlignment.Left, false, 20)
    label(v11, "Value", "--", 282, 13, 106, 28, u68, Enum.TextXAlignment.Right, true, 0)

    if v5 then
        CollectionService:AddTag(v11, "LeaderboardYou")
    end

    return v7
end

function u30.makePart(a1, a2) -- Line: 250; upvalues: u38 (val), u30 (val); types: a1: table
    local Part = Instance.new("Part")
    Part.Name = "Leaderboard_" .. a2.id
    Part.Anchored = true
    Part.CanCollide = true
    Part.CanQuery = true
    Part.CanTouch = false
    Part.Material = Enum.Material.SmoothPlastic
    Part.Color = u38
    Part.Size = Vector3.new(9.70588207244873, 15, 0.30000001192092896)
    Part.CFrame = a1.cframe

    Part:SetAttribute("Board", a2.id)

    Part.Parent = a1.folder
    local SurfaceGui = Instance.new("SurfaceGui")
    SurfaceGui.Face = Enum.NormalId.Front
    SurfaceGui.CanvasSize = Vector2.new(440, 680)
    SurfaceGui.LightInfluence = 0
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    SurfaceGui.Parent = Part

    return u30.build(SurfaceGui, a2, true)
end

function u30.draw(a1, a2, a3, a4, a5, a6)
    -- Line: 275
    -- upvalues: Ranked (val), Leaderboard (val), Progress (val), u48 (val), u63 (val), u79 (val), u53 (val)
    -- upvalues: hasGlyph (val), u58 (val)
    -- types: a1: userdata, a3: table, a4: boolean, a5: number?, a6: number?
    local Head, Name, Rank, User, Value, userId, v1, v2, v3, v4
    local Pill = a1:FindFirstChild("Pill")
    local Text = if not Pill then nil else Pill:FindFirstChild("Text")

    if Text then
        local v5 = a5 or os.time()
        v4 = Ranked.season(v5)
        Text.Text = Leaderboard.boardPill(a2, v5, a6 or Progress.weekEnds(Progress.week()), v4, Ranked.seasonEnds(v4))
    end

    local Notice = a1:FindFirstChild("Notice")
    v4 = #a3 == 0

    if Notice then
        Notice.Visible = v4

        if v4 then
            local Heading = Notice:FindFirstChild("Heading")
            local Sub = Notice:FindFirstChild("Sub")

            if not a4 then
                if Heading then
                    Heading.Text = "LOADING..."
                    Heading.TextColor3 = u63
                end

                if Sub then
                    Sub.Text = "Fetching rankings..."
                end
            else
                if Heading then
                    Heading.Text = "NO ONE YET"
                    Heading.TextColor3 = a2.color:Lerp(u48, 0.25)
                end

                if Sub then
                    Sub.Text = a2.hint
                end
            end
        end
    end

    local ROWS = Leaderboard.ROWS
    local v6, v7, v8 = a1, a3, a2

    for i = 1, ROWS do
        v3 = v6:FindFirstChild("Row" .. i)

        if v3 then
            if not v4 then
                v3.Visible = true
                v1 = v7[i]
                Rank = v3:FindFirstChild("Rank")
                Name = v3:FindFirstChild("Name")
                Value = v3:FindFirstChild("Value")
                User = v3:FindFirstChild("User")
                Head = v3:FindFirstChild("Head")

                if not v1 then
                    v3.BackgroundTransparency = if i > 3 then 0.78 else 0.65

                    if Rank then
                        Rank.TextColor3 = u58
                    end

                    if Name then
                        Name.Text = "---"
                        Name.TextColor3 = u58
                    end

                    if Value then
                        Value.Text = ""
                    end

                    if User then
                        User.Text = ""
                    end

                    if Head then
                        Head.Image = ""
                        Head.Visible = false
                    end
                else
                    v2 = u79[i]
                    v3.BackgroundTransparency = if not v2 then if i % 2 ~= 0 then 0.5 else 0 else 0

                    if Rank then
                        Rank.TextColor3 = if not v2 then u53 else v2.edge
                    end

                    if Name then
                        Name.Text = Leaderboard.shownName(v1.displayName, v1.name, hasGlyph)
                        Name.TextColor3 = if not v2 then u48 else v2.name
                    end

                    if Value then
                        Value.Text = Leaderboard.formatValue(v1.value, v8.hours)
                    end

                    if User then
                        User.Text = if v1.name == "" then "" else "@" .. v1.name
                    end

                    if Head then
                        userId = v1.userId
                        Head.Image = if not (userId <= 0) then
                            ("rbxthumb://type=AvatarHeadShot&id=%*&w=150&h=150"):format(userId)
                        else
                            ""
                        Head.Visible = true
                    end
                end
            else
                v3.Visible = false
            end
        end
    end
end

function u30.fillYou(a1, a2, a3, a4, a5)
    -- Line: 379
    -- upvalues: u53 (val), u73 (val), Leaderboard (val)
    -- types: a1: userdata, a2: number?, a3: number?, a4: boolean, a5: boolean
    local Status = a1:FindFirstChild("Status")
    local Value = a1:FindFirstChild("Value")

    if Status and Value then
        if not a5 and a3 == nil then
            Status.Text = "loading..."
            Status.TextColor3 = u53
            Value.Text = "--"

            return
        end

        if not a2 then
            Status.Text = "not ranked"
            Status.TextColor3 = u53
        else
            Status.Text = ("#%*"):format(a2)
            Status.TextColor3 = u73
        end

        Value.Text = Leaderboard.formatValue(a3 or 0, a4)
    end
end

return u30