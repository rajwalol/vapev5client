-- Script path: game:GetService("ReplicatedStorage").Shared.VictoryDragon
-- Decompile time: 26.20 ms

local u0 = {
    ALTITUDE = 44,
    STACK = 7,
    RADIUS = 46,
    SPEED = 21,
    TURN = 0.95,
    STEER_TURN = 1.15,
    LEASH = 78,
    LEAD = 0.42,
    MAX_BANK = 0.62,
    BANK_PER_TURN = 0.75,
    LAUNCH_TIME = 0.6,
    FIRE_MIN = 0.9,
    FIRE_MAX = 1.2,
    FIRE_SPEED = 62,
}

function u0.wrap(a1) -- Line: 42; types: a1: number
    return (a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

function u0.yawOf(a1) -- Line: 48; types: a1: vector
    return (math.atan2(-a1.X, -a1.Z))
end

function u0.forward(a1) -- Line: 52; types: a1: number
    return (Vector3.new(-math.sin(a1), 0, -(math.cos(a1))))
end

function u0.altitude(a1, a2) -- Line: 57; upvalues: u0 (val); types: a1: number, a2: number
    return u0.ALTITUDE + a1 * u0.STACK + math.sin(a2 * 0.7 + a1 * 1.9) * 2.5
end

function u0.figure8(a1, a2, a3) -- Line: 63; upvalues: u0 (val); types: a1: vector, a2: number, a3: number
    local RADIUS = u0.RADIUS
    local v1 = RADIUS * math.sin(a3)
    local v2 = RADIUS * 0.5 * math.sin(a3 * 2)
    local v3 = math.cos(a2)
    local v4 = math.sin(a2)

    return a1 + Vector3.new(v1 * v3 - v2 * v4, 0, v1 * v4 + v2 * v3)
end

local function arc(a1) -- Line: 71; upvalues: u0 (val); types: a1: number
    local v1 = math.cos(a1)
    local v2 = math.cos(a1 * 2)

    return u0.RADIUS * math.sqrt(v1 * v1 + v2 * v2)
end

function u0.nearestPhase(a1, a2, a3, a4)
    -- Line: 77
    -- upvalues: u0 (val)
    -- types: a1: vector, a2: number, a3: vector, a4: number?
    local Magnitude, v1
    local v2 = a4 or 96
    local v3 = 0
    local v4 = (1 / 0)
    local v5 = Vector3.new(a3.X, a1.Y, a3.Z)
    local v6 = v2 - 1
    local v7, v8 = a1, a2

    for i = 0, v6 do
        v1 = i / v2 * 6.283185307179586
        Magnitude = (u0.figure8(v7, v8, v1) - v5).Magnitude

        if Magnitude < v4 then
            v3 = v1
            v4 = Magnitude
        end
    end

    return v3
end

function u0.new(a1, a2, a3, a4)
    -- Line: 93
    -- upvalues: u0 (val)
    -- types: a1: vector, a2: number, a3: number, a4: vector?
    local v1
    local v2 = u0.figure8(a1, a2, if not a4 then a3 * 1.3 else u0.nearestPhase(a1, a2, a4))
    local v3 = u0.yawOf((u0.figure8(a1, a2, v1 + 0.05)) - v2)

    return {
        turn = 0,
        bank = 0,
        pitch = 0,
        time = 0,
        steering = false,
        center = a1,
        axis = a2,
        index = a3,
        phase = v1,
        position = v2 + Vector3.new(0, u0.altitude(a3, 0), 0),
        yaw = v3,
    }
end

function u0.step(a1, a2, a3) -- Line: 115; upvalues: u0 (val); types: a1: table, a2: number, a3: number
    if a2 <= 0 then
        return
    end

    a1.time = a1.time + a2
    local v1 = math.clamp(a3, -1, 1)
    local v2 = 0.05 < (math.abs(v1))

    if a1.steering and not v2 then
        a1.phase = u0.nearestPhase(a1.center, a1.axis, a1.position + u0.forward(a1.yaw) * 14)
    end

    a1.steering = v2
    local v3 = u0.figure8(a1.center, a1.axis, a1.phase)
    local v4 = math.clamp(1.4 - (Vector3.new(a1.position.X, a1.center.Y, a1.position.Z) - v3).Magnitude / 40, 0.25, 1.1)
    local phase = a1.phase
    local v5 = a2 * u0.SPEED
    local phase_2 = a1.phase
    local v6 = math.cos(phase_2)
    local v7 = math.cos(phase_2 * 2)
    a1.phase = (phase
        + v5 / math.max(u0.RADIUS * (math.sqrt(v6 * v6 + v7 * v7)), 4)
            * v4)
        % 6.283185307179586
    local v8 = (Vector3.new(a1.position.X, a1.center.Y, a1.position.Z))
        - a1.center

    if not v2 then
        local v9 = (u0.figure8(a1.center, a1.axis, a1.phase + u0.LEAD))
            - Vector3.new(a1.position.X, a1.center.Y, a1.position.Z)
        v4 = if not (0.5 < v9.Magnitude) then
            0
        else
            math.clamp((((u0.yawOf(v9)) - a1.yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * 1.6, -u0.TURN, u0.TURN)
    else
        v4 = -v1 * u0.STEER_TURN
    end

    if u0.LEASH < v8.Magnitude then
        v2 = ((u0.yawOf(-v8)) - a1.yaw + 3.141592653589793) % 6.283185307179586
            - 3.141592653589793

        if 0.15 < (math.abs(v2)) then
            v4 = (math.sign(v2)) * u0.STEER_TURN
        end
    end

    a1.turn = a1.turn + (v4 - a1.turn) * (1 - math.exp(a2 * -4))
    a1.yaw = (a1.yaw + a1.turn * a2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
    a1.bank = a1.bank
        + ((math.clamp(a1.turn * u0.BANK_PER_TURN, -u0.MAX_BANK, u0.MAX_BANK))
            - a1.bank)
            * (1 - math.exp(a2 * -3))
    v8 = math.clamp((a1.center.Y + u0.altitude(a1.index, a1.time) - a1.position.Y) * 1.5, -8, 8)
    a1.pitch = a1.pitch
        + ((math.atan2(v8, u0.SPEED)) - a1.pitch) * (1 - math.exp(a2 * -3))
    a1.position = a1.position
        + ((u0.forward(a1.yaw)) * u0.SPEED * a2 + Vector3.new(0, v8 * a2, 0))
end

function u0.cframe(a1) -- Line: 164; types: a1: table
    return (CFrame.new(a1.position)) * CFrame.Angles(0, a1.yaw, 0)
        * CFrame.Angles(a1.pitch, 0, 0)
        * CFrame.Angles(0, 0, a1.bank)
end

function u0.launch(a1, a2, a3) -- Line: 173; types: a1: userdata, a2: userdata, a3: number
    local v1 = 1 - (1 - math.clamp(a3, 0, 1)) ^ 3
    local Position = a1.Position
    local Position_2 = a2.Position
    local v2 = math.max(Position_2.Y - Position.Y, 0)
    v2 = (Position:Lerp(Position_2, 0.3)) + Vector3.new(0, v2 * 0.85 + 6, 0)

    return (CFrame.new(((Position:Lerp(v2, v1)):Lerp(v2:Lerp(Position_2, v1), v1))))
        * a1.Rotation:Lerp(a2.Rotation, v1)
end

u0.CHASE_BACK = 36
u0.CHASE_UP = 15
u0.CHASE_SIDE = 5
u0.CHASE_SWING = 10

function u0.chase(a1) -- Line: 191; upvalues: u0 (val); types: a1: userdata
    local Unit
    local LookVector = a1.LookVector
    local v1 = Vector3.new(LookVector.X, 0, LookVector.Z)
    local v2 = Vector3.new(-(if not (0.001 < v1.Magnitude) then Vector3.new(0, 0, -1) else v1.Unit).Z, 0, Unit.X)
    local v3 = u0.CHASE_SIDE
        - (math.clamp((math.asin((math.clamp(a1.RightVector.Y, -1, 1)))) / 0.35, -1, 1))
            * u0.CHASE_SWING

    return a1.Position - Unit * u0.CHASE_BACK + v2 * v3
        + Vector3.new(0, u0.CHASE_UP, 0), a1.Position + Unit * 6 + Vector3.new(0, 3, 0)
end

function u0.fireDelay(a1) -- Line: 206; upvalues: u0 (val); types: a1: number
    return u0.FIRE_MIN + (u0.FIRE_MAX - u0.FIRE_MIN) * math.clamp(a1, 0, 1)
end

function u0.fireAim(a1, a2, a3) -- Line: 212; upvalues: u0 (val); types: a1: table, a2: number, a3: number
    return (((Vector3.new(a1.position.X, a1.center.Y, a1.position.Z)) + (u0.forward(a1.yaw)) * 16):Lerp(a1.center, 0.35))
        + Vector3.new(a2 * 9, 0, a3 * 9)
end

return u0