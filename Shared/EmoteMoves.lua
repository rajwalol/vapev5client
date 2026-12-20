-- Script path: game:GetService("ReplicatedStorage").Shared.EmoteMoves
-- Decompile time: 37.00 ms

local Avatar = require(script.Parent.Avatar)
local u5 = {}
local u11 = Vector3.new(-Avatar.PIXEL, 0.75, 0)
local u13 = -Avatar.LEG_FROM_HIP
local u19 = CFrame.new(0, -Avatar.ROOT_TO_FEET, 0)
local u22 = u19:Inverse()
u5.LOOP_PAUSE = 0.35

local function envelope(a1, a2, a3, a4) -- Line: 43; types: a1: number, a2: number, a3: number, a4: number
    local v1 = math.min(math.clamp(a1 / a3, 0, 1), (math.clamp((a2 - a1) / a4, 0, 1)))
    return v1 * v1 * (3 - v1 * 2)
end

local function between(a1, a2, a3) -- Line: 51; types: a1: number, a2: number, a3: number
    local v1 = math.clamp((a1 - a2) / (a3 - a2), 0, 1)
    return v1 * v1 * (3 - v1 * 2)
end

local u26 = {}
u26.emote_wave = {
    length = 2.2,
    moves = function(a1) -- Line: 62; types: a1: number
        local v1 = math.min(math.clamp(a1 / 0.3, 0, 1), (math.clamp((2.2 - a1) / 0.35, 0, 1)))
        local v2 = v1 * v1 * (3 - v1 * 2)

        return {
            rightArm = Vector3.new(2.75, 0, math.sin(a1 * 11) * 0.45 + 0.3) * v2,
            leftArm = Vector3.new(0, 0, 0.07999999821186066) * v2,
            headPitch = v2 * 0.12,
            headYaw = v2 * -0.18,
            sway = math.sin(a1 * 5.5) * 0.03 * v2,
        }
    end,
}
u26.emote_dance = {
    length = 3.2,
    moves = function(a1) -- Line: 77; types: a1: number
        local v1 = math.min(math.clamp(a1 / 0.25, 0, 1), (math.clamp((3.2 - a1) / 0.3, 0, 1)))
        local v2 = v1 * v1 * (3 - v1 * 2)
        local v3 = a1 * 6.283185307179586 * 1.25
        local v4 = math.sin(v3)

        return {
            rightArm = Vector3.new(v4 * 1.25 + 1.55, -0.2, 0.55) * v2,
            leftArm = Vector3.new(1.55 - v4 * 1.25, -0.2, 0.55) * v2,
            rightLeg = Vector2.new(math.max(v4, 0) * 0.55, 0.12) * v2,
            leftLeg = Vector2.new(math.max(-v4, 0) * 0.55, 0.12) * v2,
            hop = math.abs((math.sin(v3))) * 0.55 * v2,
            bodyYaw = math.sin(v3 * 0.5) * 0.45 * v2,
            headPitch = math.sin(v3 * 2) * 0.12 * v2,
            sway = v4 * 0.08 * v2,
        }
    end,
}
u26.emote_gg = {
    length = 2.4,
    moves = function(a1) -- Line: 96; types: a1: number
        local v1 = math.clamp((a1 - 0) / 0.25, 0, 1)
        local v2 = v1 * v1 * (3 - v1 * 2)
        local v3 = math.clamp((a1 - 1.5) / 0.3500000000000001, 0, 1)
        v1 = v3 * v3 * (3 - v3 * 2)
        local v4 = math.clamp((a1 - 2) / 0.3999999999999999, 0, 1)
        v3 = 1 - v4 * v4 * (3 - v4 * 2)

        return {
            rightArm = Vector3.new(2.5, 1.0499999523162842, 0.10000000149011612):Lerp(Vector3.new(1.5499999523162842, -0.25, 0.20000000298023224), v1)
                * v2
                * v3,
            headPitch = math.sin((math.clamp((a1 - 0.35) / 0.6, 0, 1)) * 3.141592653589793) * -0.35
                + v2 * 0.05 * v3,
            crouch = math.sin((math.clamp((a1 - 0.35) / 0.6, 0, 1)) * 3.141592653589793) * 0.25,
            bend = math.sin((math.clamp((a1 - 0.35) / 0.6, 0, 1)) * 3.141592653589793) * 0.12,
        }
    end,
}
u26.emote_flex = {
    length = 2.8,
    moves = function(a1) -- Line: 115; types: a1: number
        local v1 = math.min(math.clamp(a1 / 0.3, 0, 1), (math.clamp((2.8 - a1) / 0.35, 0, 1)))
        local v2 = v1 * v1 * (3 - v1 * 2)
        v1 = math.max(0, (math.sin((a1 - 0.3) * 6.283185307179586 * 1.4)))
        local v3 = math.clamp((a1 - 0.3) / 0.2, 0, 1)
        local v4 = v1 * (v3 * v3 * (3 - v3 * 2))
        v3 = math.clamp((a1 - 2.3) / 0.20000000000000018, 0, 1)
        local v5 = v4 * (1 - v3 * v3 * (3 - v3 * 2))
        v4 = Vector3.new(0.35, 0.2, 2.1 - v5 * 0.45) * v2

        return {
            rightArm = v4,
            leftArm = v4,
            rightLeg = Vector2.new(0, 0.22) * v2,
            leftLeg = Vector2.new(0, 0.22) * v2,
            bend = (-0.14 - v5 * 0.06) * v2,
            crouch = (v5 * 0.25 + 0.2) * v2,
            headPitch = v2 * 0.25,
        }
    end,
}
u26.emote_laugh = {
    length = 3,
    moves = function(a1) -- Line: 135; types: a1: number
        local v1 = math.min(math.clamp(a1 / 0.25, 0, 1), (math.clamp((3 - a1) / 0.35, 0, 1)))
        local v2 = v1 * v1 * (3 - v1 * 2)
        local v3 = math.clamp((a1 - 1.35) / 0.25, 0, 1)
        local v4 = v3 * v3 * (3 - v3 * 2)
        v3 = math.abs((math.sin(a1 * 19))) * 0.07
        local v5 = Vector3.new(math.max(0, (math.sin((a1 - 1.6) * 6.283185307179586 * 2.6))) * v4 * 0.5 + 0.15, 0.25, 0.1)

        return {
            rightArm = Vector3.new(0.550000011920929, 0.75, 0.05000000074505806):Lerp(v5, v4) * v2,
            leftArm = Vector3.new(0.550000011920929, 0.75, 0.05000000074505806):Lerp(Vector3.new(0.3499999940395355, 0.44999998807907104, 0.05000000074505806), v4)
                * v2,
            bend = ((1 - v4) * -0.28 + v4 * 0.4) * v2,
            headPitch = ((1 - v4) * 0.5 - v4 * 0.2 + math.sin(a1 * 19) * 0.06) * v2,
            hop = v3 * v2,
            sway = math.sin(a1 * 9.5) * 0.04 * v2,
        }
    end,
}
u26.emote_salute = {
    length = 2.8,
    moves = function(a1) -- Line: 155; types: a1: number
        local v1 = math.clamp((a1 - 0.15) / 0.6, 0, 1)
        local v2 = v1 * v1 * (3 - v1 * 2)
        local v3 = math.clamp((a1 - 1.9) / 0.6000000000000001, 0, 1)
        v1 = 1 - v3 * v3 * (3 - v3 * 2)
        local v4 = v2 * v1
        local v5 = math.clamp((a1 - 0) / 0.45, 0, 1)
        v2 = v5 * v5 * (3 - v5 * 2) * v1

        return {
            rightArm = Vector3.new(1.25, 1.149999976158142, 0) * v2,
            leftArm = Vector3.new(-0.550000011920929, 0, 0.75) * v2,
            rightLeg = Vector2.new(-0.4, 0) * v4,
            leftLeg = Vector2.new(0.12, 0) * v4,
            bend = v4 * 0.75,
            headPitch = v4 * -0.35,
            crouch = v4 * 0.25,
        }
    end,
}
u26.emote_crown = {
    length = 3.2,
    moves = function(a1) -- Line: 174; types: a1: number
        local v1 = math.clamp((a1 - 0.1) / 0.5, 0, 1)
        local v2 = v1 * v1 * (3 - v1 * 2)
        local v3 = math.clamp((a1 - 2.7) / 0.44999999999999973, 0, 1)
        local v4 = v2 * (1 - v3 * v3 * (3 - v3 * 2))
        v1 = math.clamp((a1 - 0.8) / 0.8999999999999999, 0, 1)
        v2 = v1 * v1 * (3 - v1 * 2)
        v1 = math.sin((math.clamp((a1 - 0.8) / 0.9, 0, 1)) * 3.141592653589793) * 0.9
        local v5 = math.sin((math.clamp((a1 - 1.9) / 0.7, 0, 1)) * 3.141592653589793)
        v3 = Vector3.new(2.95, 0, (math.sin(a1 * 7)) * 0.1 + -0.3) * v4

        return {
            rightArm = v3,
            leftArm = v3,
            spin = v2 * 6.283185307179586,
            hop = v1,
            rightLeg = Vector2.new(v1 * 0.2, v1 * 0.15),
            leftLeg = Vector2.new(v1 * -0.1, v1 * 0.15),
            headPitch = v4 * 0.3 - v5 * 0.35,
            crouch = v5 * 0.3,
        }
    end,
}
u5.LENGTH = {}

for i, j in u26 do
    u5.LENGTH[i] = j.length
end

function u5.has(a1) -- Line: 199; upvalues: u26 (val)
    local v1 = false

    if type(a1) == "string" then
        v1 = u26[a1] ~= nil
    end

    return v1
end

function u5.sample(a1, a2) -- Line: 203; upvalues: u26 (val); types: a1: string, a2: number
    local v1 = u26[a1]

    if not v1 then
        return nil
    end

    if not (a2 < 0) and not (v1.length < a2) then
        return v1.moves(a2)
    end

    return {}
end

function u5.loopTime(a1, a2) -- Line: 216; upvalues: u26 (val), u5 (val); types: a1: string, a2: number
    local v1 = u26[a1]

    if not v1 then
        return nil
    end

    local v2 = v1.length + u5.LOOP_PAUSE
    local v3 = math.max(0, a2) % v2

    if v3 <= v1.length then
        return v3
    end

    return -1
end

local function turnLimb(a1, a2, a3, a4, a5)
    -- Line: 227
    -- types: a1: Vector2, a2: vector, a3: number, a4: number, a5: number
    return a1 * CFrame.new(a2) * CFrame.Angles(0, 0, a5)
        * CFrame.Angles(0, a4, 0)
        * CFrame.Angles(a3, 0, 0)
        * CFrame.new(-a2)
end

local u58 = {"Torso", "Skull", "Right Arm", "Left Arm"}

function u5.apply(a1, a2, a3, a4)
    -- Line: 241
    -- upvalues: turnLimb (val), u11 (val), u13 (val), Avatar (val), u58 (val), u19 (val), u22 (val)
    -- types: a1: table, a2: table, a3: number?, a4: number?
    local v1, v2, v3

    if (if a3 == nil then 1 else a3) <= 0 then
        return a1
    end

    local v4 = math.clamp(a4 or 0, 0, 1)
    local v5 = 1 - v4
    local rightArm = a2.rightArm
    local leftArm = a2.leftArm

    if rightArm then
        v3 = rightArm * v2
        a1["Right Arm"] = turnLimb(a1["Right Arm"], u11, v3.X, v3.Y, v3.Z * math.cos(v3.X))
    end

    if leftArm then
        local v6 = leftArm * v2
        a1["Left Arm"] = turnLimb(a1["Left Arm"], u11 * Vector3.new(-1, 1, 1), v6.X, -v6.Y, -v6.Z * math.cos(v6.X))
    end

    if v5 > 0 then
        local rightLeg = a2.rightLeg
        local leftLeg = a2.leftLeg

        if rightLeg then
            local v7 = rightLeg * (v2 * v5)
            a1["Right Leg"] = turnLimb(a1["Right Leg"], u13, v7.X, 0, v7.Y)
        end

        if leftLeg then
            v3 = leftLeg * (v2 * v5)
            a1["Left Leg"] = turnLimb(a1["Left Leg"], u13, v3.X, 0, -v3.Y)
        end
    end

    v3 = (a2.bend or 0) * v2

    if v3 ~= 0 then
        local Torso = a1.Torso
        local Position = (Torso * CFrame.new(Avatar.TORSO_FROM_NECK)).Position
        local Rotation = Torso.Rotation
        v1 = CFrame.new(Position) * Rotation * CFrame.Angles(-v3, 0, 0)
            * Rotation:Inverse()
            * CFrame.new(-Position)

        for i, j in u58 do
            a1[j] = v1 * a1[j]
        end
    end

    v3 = (a2.hop or 0) * v2 * v5
    v1 = (a2.spin or 0) * v2 * v5
    v5 = (a2.sway or 0) * v2 * (1 - v4 * 0.5)

    if v3 ~= 0 then
        v4 = (CFrame.new(0, v3, 0)) * u19 * CFrame.Angles(0, v1, v5) * u22

        for k, n in a1 do
            a1[k] = v4 * n
        end
    elseif v1 ~= 0 then
        v4 = (CFrame.new(0, v3, 0)) * u19 * CFrame.Angles(0, v1, v5) * u22

        for m, i5 in a1 do
            a1[m] = v4 * i5
        end
    elseif v5 ~= 0 then
        v4 = (CFrame.new(0, v3, 0)) * u19 * CFrame.Angles(0, v1, v5) * u22

        for i6, i7 in a1 do
            a1[i6] = v4 * i7
        end
    end

    return a1
end

return u5