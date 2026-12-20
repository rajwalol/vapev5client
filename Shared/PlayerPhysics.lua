-- Script path: game:GetService("ReplicatedStorage").Shared.PlayerPhysics
-- Decompile time: 152.37 ms

local Blocks = require(script.Parent.Blocks)
local Config = require(script.Parent.Config)
local Grid = require(script.Parent.Grid)
local u15 = {TICK = 0.05, HALF_WIDTH = 0.3, HEIGHT = 1.8}
u15.VOID_FLOOR = Config.VOID_Y / Grid.SIZE + 0.5
local u26 = table.freeze({
    gravity = 0.08,
    airdrag = 0.98,
    playerSpeed = 0.1,
    sprintSpeed = 0.3,
    sneakSpeed = 0.3,
    useSpeed = 0.2,
    stepHeight = 0.6,
    negligibleVelocity = 0.005,
    ladderMaxSpeed = 0.15,
    ladderClimbSpeed = 0.2,
    waterInertia = 0.8,
    liquidAcceleration = 0.02,
    waterGravity = 0.02,
    waterJump = 0.04,
    waterCurrent = 0.014,
    airborneInertia = 0.91,
    airborneAcceleration = 0.02,
    defaultSlipperiness = 0.6,
    outOfLiquidImpulse = 0.3,
    autojumpCooldown = 10,
    jumpSpeed = 0.42,
    sprintJumpBoost = 0.2,
    sneakEdgeStep = 0.05,
    sprintForward = 0.8,
})
u15.CONSTANTS = u26

function u15.box(a1, a2, a3, a4, a5, a6)
    -- Line: 75
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number
    return {
        minX = a1,
        minY = a2,
        minZ = a3,
        maxX = a4,
        maxY = a5,
        maxZ = a6,
    }
end

local box = u15.box

local function clone(a1) -- Line: 80; upvalues: box (val); types: a1: table
    return box(a1.minX, a1.minY, a1.minZ, a1.maxX, a1.maxY, a1.maxZ)
end

local function offset(a1, a2, a3, a4) -- Line: 84; types: a1: table, a2: number, a3: number, a4: number
    a1.minX = a1.minX + a2
    a1.minY = a1.minY + a3
    a1.minZ = a1.minZ + a4
    a1.maxX = a1.maxX + a2
    a1.maxY = a1.maxY + a3
    a1.maxZ = a1.maxZ + a4

    return a1
end

local function extend(a1, a2, a3, a4) -- Line: 95; types: a1: table, a2: number, a3: number, a4: number
    if not (a2 < 0) then
        a1.maxX = a1.maxX + a2
    else
        a1.minX = a1.minX + a2
    end

    if not (a3 < 0) then
        a1.maxY = a1.maxY + a3
    else
        a1.minY = a1.minY + a3
    end

    if a4 < 0 then
        a1.minZ = a1.minZ + a4
        return a1
    end

    a1.maxZ = a1.maxZ + a4

    return a1
end

local function contract(a1, a2, a3, a4) -- Line: 114; types: a1: table, a2: number, a3: number, a4: number
    a1.minX = a1.minX + a2
    a1.minY = a1.minY + a3
    a1.minZ = a1.minZ + a4
    a1.maxX = a1.maxX - a2
    a1.maxY = a1.maxY - a3
    a1.maxZ = a1.maxZ - a4

    return a1
end

function u15.intersects(a1, a2) -- Line: 125; types: a1: table, a2: table
    local v1 = false

    if a1.minX < a2.maxX then
        v1 = false

        if a2.minX < a1.maxX then
            v1 = false

            if a1.minY < a2.maxY then
                v1 = false

                if a2.minY < a1.maxY then
                    v1 = false

                    if a1.minZ < a2.maxZ then
                        v1 = a2.minZ < a1.maxZ
                    end
                end
            end
        end
    end

    return v1
end

local function offsetX(a1, a2, a3) -- Line: 135; types: a1: table, a2: table, a3: number
    if a1.minY < a2.maxY
        and a2.minY < a1.maxY
        and a1.minZ < a2.maxZ
        and a2.minZ < a1.maxZ then
        if a3 > 0 and a2.maxX <= a1.minX then
            return (math.min(a1.minX - a2.maxX, a3))
        end

        if a3 < 0 and a1.maxX <= a2.minX then
            a3 = math.max(a1.maxX - a2.minX, a3)
        end
    end

    return a3
end

local function offsetY(a1, a2, a3) -- Line: 146; types: a1: table, a2: table, a3: number
    if a1.minX < a2.maxX
        and a2.minX < a1.maxX
        and a1.minZ < a2.maxZ
        and a2.minZ < a1.maxZ then
        if a3 > 0 and a2.maxY <= a1.minY then
            return (math.min(a1.minY - a2.maxY, a3))
        end

        if a3 < 0 and a1.maxY <= a2.minY then
            a3 = math.max(a1.maxY - a2.minY, a3)
        end
    end

    return a3
end

local function offsetZ(a1, a2, a3) -- Line: 157; types: a1: table, a2: table, a3: number
    if a1.minX < a2.maxX
        and a2.minX < a1.maxX
        and a1.minY < a2.maxY
        and a2.minY < a1.maxY then
        if a3 > 0 and a2.maxZ <= a1.minZ then
            return (math.min(a1.minZ - a2.maxZ, a3))
        end

        if a3 < 0 and a1.maxZ <= a2.minZ then
            a3 = math.max(a1.maxZ - a2.minZ, a3)
        end
    end

    return a3
end

u15.NO_EFFECTS = table.freeze({speed = 1, jumpBoost = 0})
u15.NO_INPUT = table.freeze({
    forward = 0,
    strafe = 0,
    facing = Vector3.new(0, 0, -1),
    jump = false,
    sprint = false,
    sneak = false,
    using = false,
})

function u15.new(a1, a2, a3) -- Line: 233; types: a1: number, a2: number, a3: number
    return {
        vx = 0,
        vy = 0,
        vz = 0,
        onGround = false,
        inWater = false,
        collidedHorizontally = false,
        collidedVertically = false,
        sprinting = false,
        jumpTicks = 0,
        x = a1,
        y = a2,
        z = a3,
    }
end

function u15.bodyBox(a1, a2, a3)
    -- Line: 250
    -- upvalues: u15 (val), box (val)
    -- types: a1: number, a2: number, a3: number
    local HALF_WIDTH = u15.HALF_WIDTH
    return box(a1 - HALF_WIDTH, a2, a3 - HALF_WIDTH, a1 + HALF_WIDTH, a2 + u15.HEIGHT, a3 + HALF_WIDTH)
end

local bodyBox = u15.bodyBox

local function blockAt(a1, a2, a3, a4)
    -- Line: 256
    -- upvalues: Blocks (val)
    -- types: a1: table, a2: number, a3: number, a4: number
    local v1 = a1.blockAt(math.floor(a2), math.floor(a3), (math.floor(a4)))

    if v1 then
        return (Blocks.get(v1))
    end

    return nil
end

local function isBouncy(a1) -- Line: 261
    local v1 = false

    if a1 ~= nil then
        v1 = a1.bouncy == true
    end

    return v1
end

local function slipperiness(a1) -- Line: 265; upvalues: u26 (val)
    local v1 = false

    if a1 ~= nil then
        v1 = a1.bouncy == true
    end

    if v1 then
        return 0.8
    end

    return u26.defaultSlipperiness
end

local function onLadder(a1, a2) -- Line: 269; upvalues: Blocks (val); types: a1: table, a2: table
    local x = a2.x
    local y = a2.y
    local z = a2.z
    local v1 = a1.blockAt(math.floor(x), math.floor(y), (math.floor(z)))
    local v2 = if not v1 then nil else Blocks.get(v1)
    local v3 = false

    if v2 ~= nil then
        v3 = v2.climbable == true
    end

    return v3
end

local function doesNotCollide(a1, a2, a3, a4)
    -- Line: 274
    -- upvalues: bodyBox (val)
    -- types: a1: table, a2: number, a3: number, a4: number
    local v1 = bodyBox(a2, a3, a4)
    local v2 = false

    if #a1.collisions(v1) == 0 then
        v2 = not a1.water(v1)
    end

    return v2
end

local function moveEntity(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 283
    -- upvalues: u26 (val), bodyBox (val), u15 (val), box (val), offsetY (val), offsetX (val), offsetZ (val)
    -- upvalues: Blocks (val)
    -- types: a1: table, a2: table, a3: boolean, a4: boolean, a5: number, a6: number, a7: number
    local clear, collidedVertically, collisions, collisions_2, shorten, sneakEdgeStep, solidBelow, stepHeight, v1, v2,
        v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, x, z
    local dispatch = 0

    while true do
        if dispatch < 65 then
            if dispatch < 29 then
                if dispatch < 14 then
                    if dispatch < 7 then
                        if dispatch < 3 then
                            if dispatch < 1 then
                                v21 = a5
                                v22 = a6
                                v23 = a7
                                dispatch = if a3 then 2 else 1
                            else
                                dispatch = if dispatch < 2 then
                                    if not a4 then 38 else 2
                                else
                                    if not a1.onGround then 38 else 3
                            end
                        elseif dispatch < 5 then
                            if dispatch < 4 then
                                sneakEdgeStep = u26.sneakEdgeStep
                                solidBelow = a2.solidBelow

                                function clear(a1_2, a2_2)
                                    -- Line: 292
                                    -- upvalues: bodyBox (upval), a1 (val), a3 (val), a2 (val), u15 (upval)
                                    -- upvalues: solidBelow (val)
                                    -- types: a1_2: number, a2_2: number
                                    local v1 = bodyBox(a1.x, a1.y, a1.z)
                                    v1.minX = v1.minX + a1_2
                                    v1.minY = v1.minY + -1
                                    v1.minZ = v1.minZ + a2_2
                                    v1.maxX = v1.maxX + a1_2
                                    v1.maxY = v1.maxY + -1
                                    v1.maxZ = v1.maxZ + a2_2

                                    if a3 then
                                        return #a2.collisions(v1) == 0
                                    end

                                    v1.minY = math.min(u15.VOID_FLOOR, v1.minY)

                                    return not (if not solidBelow then
                                        #a2.collisions(v1) > 0
                                    else
                                        solidBelow(v1))
                                end

                                function shorten(a1) -- Line: 300; upvalues: sneakEdgeStep (val); types: a1: number
                                    if a1 < sneakEdgeStep and -sneakEdgeStep <= a1 then
                                        return 0
                                    end

                                    if a1 > 0 then
                                        return a1 - sneakEdgeStep
                                    end

                                    return a1 + sneakEdgeStep
                                end

                                dispatch = 4
                            else
                                dispatch = if a5 == 0 then 13 else 5
                            end
                        elseif dispatch < 6 then
                            dispatch = if not clear(a5, 0) then 13 else 6
                        else
                            v5 = a5
                            dispatch = if not (v5 < sneakEdgeStep) then 9 else 7
                        end
                    elseif dispatch < 10 then
                        if dispatch < 8 then
                            dispatch = if not (-sneakEdgeStep <= v5) then 9 else 8
                        elseif dispatch < 9 then
                            a5 = 0
                            dispatch = 12
                        else
                            dispatch = if not (v5 > 0) then 11 else 10
                        end
                    elseif dispatch < 12 then
                        a5 = if dispatch < 11 then v5 - sneakEdgeStep else v5 + sneakEdgeStep
                        dispatch = 12
                    elseif dispatch < 13 then
                        v21 = a5
                        dispatch = 4
                    else
                        dispatch = if a7 == 0 then 22 else 14
                    end
                elseif dispatch < 21 then
                    if dispatch < 17 then
                        if dispatch < 15 then
                            dispatch = if not clear(0, a7) then 22 else 15
                        elseif dispatch < 16 then
                            v5 = a7
                            dispatch = if not (v5 < sneakEdgeStep) then 18 else 16
                        else
                            dispatch = if not (-sneakEdgeStep <= v5) then 18 else 17
                        end
                    elseif dispatch < 19 then
                        if dispatch < 18 then
                            a7 = 0
                            dispatch = 21
                        else
                            dispatch = if not (v5 > 0) then 20 else 19
                        end
                    else
                        a7 = if dispatch < 20 then v5 - sneakEdgeStep else v5 + sneakEdgeStep
                        dispatch = 21
                    end
                elseif dispatch < 25 then
                    if not (dispatch < 23) then
                        dispatch = if dispatch < 24 then
                            if a7 == 0 then 38 else 24
                        else
                            if not clear(a5, a7) then 38 else 25
                    elseif dispatch < 22 then
                        v23 = a7
                        dispatch = 13
                    else
                        dispatch = if a5 == 0 then 38 else 23
                    end
                elseif dispatch < 27 then
                    if dispatch < 26 then
                        v5 = a5
                        dispatch = if not (v5 < sneakEdgeStep) then 28 else 26
                    else
                        dispatch = if not (-sneakEdgeStep <= v5) then 28 else 27
                    end
                elseif dispatch < 28 then
                    a5 = 0
                    dispatch = 31
                else
                    dispatch = if not (v5 > 0) then 30 else 29
                end
            elseif dispatch < 44 then
                if dispatch < 36 then
                    if dispatch < 32 then
                        if dispatch < 30 then
                            a5 = v5 - sneakEdgeStep
                            dispatch = 31
                        elseif dispatch < 31 then
                            a5 = v5 + sneakEdgeStep
                            dispatch = 31
                        else
                            v5 = a7
                            dispatch = if not (v5 < sneakEdgeStep) then 34 else 32
                        end
                    elseif dispatch < 34 then
                        if dispatch < 33 then
                            dispatch = if not (-sneakEdgeStep <= v5) then 34 else 33
                        else
                            a7 = 0
                            dispatch = 37
                        end
                    elseif dispatch < 35 then
                        dispatch = if not (v5 > 0) then 36 else 35
                    else
                        a7 = v5 - sneakEdgeStep
                        dispatch = 37
                    end
                elseif dispatch < 40 then
                    if dispatch < 38 then
                        if dispatch < 37 then
                            a7 = v5 + sneakEdgeStep
                            dispatch = 37
                        else
                            v21 = a5
                            v23 = a7
                            dispatch = 22
                        end
                    elseif dispatch < 39 then
                        v1 = bodyBox(a1.x, a1.y, a1.z)
                        collisions = a2.collisions
                        v3 = box(v1.minX, v1.minY, v1.minZ, v1.maxX, v1.maxY, v1.maxZ)
                        dispatch = if not (a5 < 0) then 40 else 39
                    else
                        v3.minX = v3.minX + a5
                        dispatch = 41
                    end
                elseif dispatch < 42 then
                    if dispatch < 41 then
                        v3.maxX = v3.maxX + a5
                        dispatch = 41
                    else
                        dispatch = if not (a6 < 0) then 43 else 42
                    end
                else
                    if dispatch < 43 then
                        v3.minY = v3.minY + a6
                    else
                        v3.maxY = v3.maxY + a6
                    end

                    dispatch = 44
                end
            elseif dispatch < 57 then
                if dispatch < 47 then
                    if dispatch < 45 then
                        dispatch = if not (a7 < 0) then 46 else 45
                    else
                        if dispatch < 46 then
                            v3.minZ = v3.minZ + a7
                        else
                            v3.maxZ = v3.maxZ + a7
                        end

                        dispatch = 47
                    end
                elseif dispatch < 53 then
                    if dispatch < 50 then
                        v2 = collisions(v3)
                        v3 = box(v1.minX, v1.minY, v1.minZ, v1.maxX, v1.maxY, v1.maxZ)
                        v4 = v2
                        v5 = nil
                        v6 = nil
                        local dispatchExit = nil

                        for i38, i39 in v4, v5, v6 do
                            local dispatch2 = 48

                            while true do
                                a6 = offsetY(i39, v1, a6)
                                break
                            end

                            if dispatchExit then
                                break
                            end
                        end

                        dispatch = 50
                    else
                        v1.minX = v1.minX + 0
                        v1.minY = v1.minY + a6
                        v1.minZ = v1.minZ + 0
                        v1.maxX = v1.maxX + 0
                        v1.maxY = v1.maxY + a6
                        v1.maxZ = v1.maxZ + 0
                        v4 = v2
                        v5 = nil
                        v6 = nil
                        local dispatchExit2 = nil

                        for i40, i41 in v4, v5, v6 do
                            local dispatch3 = 51

                            while true do
                                a5 = offsetX(i41, v1, a5)
                                break
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        dispatch = 53
                    end
                elseif dispatch < 56 then
                    v1.minX = v1.minX + a5
                    v1.minY = v1.minY + 0
                    v1.minZ = v1.minZ + 0
                    v1.maxX = v1.maxX + a5
                    v1.maxY = v1.maxY + 0
                    v1.maxZ = v1.maxZ + 0
                    v4 = v2
                    v5 = nil
                    v6 = nil
                    local dispatchExit3 = nil

                    for i42, i43 in v4, v5, v6 do
                        local dispatch4 = 54

                        while true do
                            a7 = offsetZ(i43, v1, a7)
                            break
                        end

                        if dispatchExit3 then
                            break
                        end
                    end

                    dispatch = 56
                else
                    v1.minX = v1.minX + 0
                    v1.minY = v1.minY + 0
                    v1.minZ = v1.minZ + a7
                    v1.maxX = v1.maxX + 0
                    v1.maxY = v1.maxY + 0
                    v1.maxZ = v1.maxZ + a7
                    dispatch = if not (0 < u26.stepHeight) then 94 else 57
                end
            elseif dispatch < 61 then
                dispatch = if dispatch < 59 then
                    if dispatch < 58 then
                        if a1.onGround then 60 else 58
                    else
                        if a6 == v22 then 94 else 59
                else
                    if dispatch < 60 then
                        if not (v22 < 0) then 94 else 60
                    else
                        if a5 ~= v21 then 62 else 61
            elseif dispatch < 63 then
                if dispatch < 62 then
                    dispatch = if a7 == v23 then 94 else 62
                else
                    v4 = a5
                    v5 = a6
                    v6 = a7
                    v7 = box(v1.minX, v1.minY, v1.minZ, v1.maxX, v1.maxY, v1.maxZ)
                    stepHeight = u26.stepHeight
                    collisions_2 = a2.collisions
                    v9 = box(v3.minX, v3.minY, v3.minZ, v3.maxX, v3.maxY, v3.maxZ)
                    dispatch = if not (v21 < 0) then 64 else 63
                end
            else
                if dispatch < 64 then
                    v9.minX = v9.minX + v21
                else
                    v9.maxX = v9.maxX + v21
                end

                dispatch = 65
            end
        elseif dispatch < 102 then
            if dispatch < 83 then
                if dispatch < 72 then
                    if dispatch < 68 then
                        if dispatch < 66 then
                            dispatch = if not (stepHeight < 0) then 67 else 66
                        else
                            if dispatch < 67 then
                                v9.minY = v9.minY + stepHeight
                            else
                                v9.maxY = v9.maxY + stepHeight
                            end

                            dispatch = 68
                        end
                    elseif dispatch < 70 then
                        if dispatch < 69 then
                            dispatch = if not (v23 < 0) then 70 else 69
                        else
                            v9.minZ = v9.minZ + v23
                            dispatch = 71
                        end
                    elseif dispatch < 71 then
                        v9.maxZ = v9.maxZ + v23
                        dispatch = 71
                    else
                        v8 = collisions_2(v9)
                        v9 = box(v3.minX, v3.minY, v3.minZ, v3.maxX, v3.maxY, v3.maxZ)
                        v10 = box(v3.minX, v3.minY, v3.minZ, v3.maxX, v3.maxY, v3.maxZ)
                        v11 = box(v9.minX, v9.minY, v9.minZ, v9.maxX, v9.maxY, v9.maxZ)
                        dispatch = if not (v21 < 0) then 73 else 72
                    end
                elseif dispatch < 75 then
                    if dispatch < 73 then
                        v11.minX = v11.minX + v21
                        dispatch = 74
                    elseif dispatch < 74 then
                        v11.maxX = v11.maxX + v21
                        dispatch = 74
                    else
                        v11.maxY = v11.maxY + 0
                        dispatch = if not (v23 < 0) then 76 else 75
                    end
                elseif dispatch < 77 then
                    if dispatch < 76 then
                        v11.minZ = v11.minZ + v23
                    else
                        v11.maxZ = v11.maxZ + v23
                    end

                    dispatch = 77
                elseif dispatch < 80 then
                    v12 = stepHeight
                    v13 = stepHeight
                    v14 = v8
                    v15 = nil
                    v16 = nil
                    local dispatchExit4 = nil

                    for i44, i45 in v14, v15, v16 do
                        local dispatch5 = 78

                        while true do
                            v12 = offsetY(i45, v11, v12)
                            v13 = offsetY(i45, v10, v13)
                            break
                        end

                        if dispatchExit4 then
                            break
                        end
                    end

                    dispatch = 80
                else
                    v9.minX = v9.minX + 0
                    v9.minY = v9.minY + v12
                    v9.minZ = v9.minZ + 0
                    v9.maxX = v9.maxX + 0
                    v9.maxY = v9.maxY + v12
                    v9.maxZ = v9.maxZ + 0
                    v10.minX = v10.minX + 0
                    v10.minY = v10.minY + v13
                    v10.minZ = v10.minZ + 0
                    v10.maxX = v10.maxX + 0
                    v10.maxY = v10.maxY + v13
                    v10.maxZ = v10.maxZ + 0
                    v14 = v21
                    v15 = v21
                    v16 = v8
                    v17 = nil
                    v18 = nil
                    local dispatchExit5 = nil

                    for i46, i47 in v16, v17, v18 do
                        local dispatch6 = 81

                        while true do
                            v14 = offsetX(i47, v9, v14)
                            v15 = offsetX(i47, v10, v15)
                            break
                        end

                        if dispatchExit5 then
                            break
                        end
                    end

                    dispatch = 83
                end
            elseif dispatch < 94 then
                if dispatch < 88 then
                    if dispatch < 86 then
                        v9.minX = v9.minX + v14
                        v9.minY = v9.minY + 0
                        v9.minZ = v9.minZ + 0
                        v9.maxX = v9.maxX + v14
                        v9.maxY = v9.maxY + 0
                        v9.maxZ = v9.maxZ + 0
                        v10.minX = v10.minX + v15
                        v10.minY = v10.minY + 0
                        v10.minZ = v10.minZ + 0
                        v10.maxX = v10.maxX + v15
                        v10.maxY = v10.maxY + 0
                        v10.maxZ = v10.maxZ + 0
                        v16 = v23
                        v17 = v23
                        v18 = v8
                        v19 = nil
                        v20 = nil
                        local dispatchExit6 = nil

                        for i48, i49 in v18, v19, v20 do
                            local dispatch7 = 84

                            while true do
                                v16 = offsetZ(i49, v9, v16)
                                v17 = offsetZ(i49, v10, v17)
                                break
                            end

                            if dispatchExit6 then
                                break
                            end
                        end

                        dispatch = 86
                    elseif dispatch < 87 then
                        v9.minX = v9.minX + 0
                        v9.minY = v9.minY + 0
                        v9.minZ = v9.minZ + v16
                        v9.maxX = v9.maxX + 0
                        v9.maxY = v9.maxY + 0
                        v9.maxZ = v9.maxZ + v16
                        v10.minX = v10.minX + 0
                        v10.minY = v10.minY + 0
                        v10.minZ = v10.minZ + v17
                        v10.maxX = v10.maxX + 0
                        v10.maxY = v10.maxY + 0
                        v10.maxZ = v10.maxZ + v17
                        v18 = v14 * v14 + v16 * v16
                        dispatch = if not (v15 * v15 + v17 * v17 < v18) then 88 else 87
                    else
                        a5 = v14
                        a6 = -v12
                        a7 = v16
                        v1 = v9
                        dispatch = 89
                    end
                elseif dispatch < 92 then
                    if dispatch < 89 then
                        a5 = v15
                        a6 = -v13
                        a7 = v17
                        v1 = v10
                        dispatch = 89
                    else
                        v18 = v8
                        v19 = nil
                        v20 = nil
                        local dispatchExit7 = nil

                        for i50, i51 in v18, v19, v20 do
                            local dispatch8 = 90

                            while true do
                                a6 = offsetY(i51, v1, a6)
                                break
                            end

                            if dispatchExit7 then
                                break
                            end
                        end

                        dispatch = 92
                    end
                elseif dispatch < 93 then
                    v1.minX = v1.minX + 0
                    v1.minY = v1.minY + a6
                    v1.minZ = v1.minZ + 0
                    v1.maxX = v1.maxX + 0
                    v1.maxY = v1.maxY + a6
                    v1.maxZ = v1.maxZ + 0
                    v18 = v4 * v4 + v6 * v6
                    dispatch = if not (a5 * a5 + a7 * a7 <= v18) then 94 else 93
                else
                    a5 = v4
                    a6 = v5
                    a7 = v6
                    v1 = v7
                    dispatch = 94
                end
            elseif dispatch < 98 then
                if dispatch < 96 then
                    if dispatch < 95 then
                        a1.x = v1.minX + u15.HALF_WIDTH
                        a1.y = v1.minY
                        a1.z = v1.minZ + u15.HALF_WIDTH
                        v4 = true
                        dispatch = if a5 ~= v21 then 98 else 95
                    else
                        dispatch = if a7 ~= v23 then 97 else 96
                    end
                else
                    v4 = not (dispatch < 97)
                    dispatch = 98
                end
            elseif dispatch < 100 then
                if dispatch < 99 then
                    a1.collidedHorizontally = v4
                    dispatch = if a6 ~= v22 then 100 else 99
                else
                    v4 = false
                    dispatch = 101
                end
            elseif dispatch < 101 then
                v4 = true
                dispatch = 101
            else
                a1.collidedVertically = v4
                collidedVertically = a1.collidedVertically
                dispatch = if not collidedVertically then 105 else 102
            end
        elseif dispatch < 117 then
            if dispatch < 109 then
                if dispatch < 105 then
                    if dispatch < 103 then
                        dispatch = if v22 < 0 then 104 else 103
                    else
                        collidedVertically = not (dispatch < 104)
                        dispatch = 105
                    end
                elseif dispatch < 107 then
                    if dispatch < 106 then
                        a1.onGround = collidedVertically
                        x = a1.x
                        v5 = a1.y - 0.2
                        z = a1.z
                        v1 = a2.blockAt(math.floor(x), math.floor(v5), (math.floor(z)))
                        dispatch = if not v1 then 107 else 106
                    else
                        v3 = Blocks.get(v1)
                        dispatch = 108
                    end
                elseif dispatch < 108 then
                    v3 = nil
                    dispatch = 108
                else
                    dispatch = if a5 == v21 then 110 else 109
                end
            elseif dispatch < 113 then
                if dispatch < 111 then
                    if dispatch < 110 then
                        a1.vx = 0
                        dispatch = 110
                    else
                        dispatch = if a7 == v23 then 112 else 111
                    end
                elseif dispatch < 112 then
                    a1.vz = 0
                    dispatch = 112
                else
                    dispatch = if a6 == v22 then 122 else 113
                end
            elseif dispatch < 115 then
                if dispatch < 114 then
                    v4 = false
                    dispatch = if v3 == nil then 117 else 114
                else
                    dispatch = if v3.bouncy == true then 116 else 115
                end
            else
                v4 = not (dispatch < 116)
                dispatch = 117
            end
        elseif dispatch < 124 then
            if dispatch < 120 then
                dispatch = if dispatch < 118 then
                    if not v4 then 121 else 118
                else
                    if dispatch < 119 then
                        if a3 then 121 else 119
                    else
                        if not (a1.vy < 0) then 122 else 120
            elseif dispatch < 122 then
                if dispatch < 121 then
                    a1.vy = -a1.vy
                else
                    a1.vy = 0
                end

                dispatch = 122
            elseif dispatch < 123 then
                dispatch = if not a1.onGround then 131 else 123
            else
                v4 = false
                dispatch = if v3 == nil then 127 else 124
            end
        elseif dispatch < 128 then
            if dispatch < 126 then
                if dispatch < 125 then
                    dispatch = if v3.bouncy == true then 126 else 125
                else
                    v4 = false
                    dispatch = 127
                end
            elseif dispatch < 127 then
                v4 = true
                dispatch = 127
            else
                dispatch = if not v4 then 131 else 128
            end
        elseif not (dispatch < 130) then
            if not (dispatch < 131) then
                return
            end

            v23 = math.abs(a1.vy) * 0.2 + 0.4
            a1.vx = a1.vx * v23
            a1.vz = a1.vz * v23
            dispatch = 131
        else
            dispatch = if dispatch < 129 then
                if a3 then 131 else 129
            else
                if not ((math.abs(a1.vy)) < 0.1) then 131 else 130
        end
    end
end

local function applyHeading(a1, a2, a3, a4, a5)
    -- Line: 422
    -- types: a1: table, a2: vector, a3: number, a4: number, a5: number
    local v1 = math.sqrt(a3 * a3 + a4 * a4)

    if v1 < 0.01 then
        return
    end

    v1 = a5 / math.max(v1, 1)
    local v2 = a3 * v1
    local v3 = a4 * v1
    a1.vx = a1.vx + (a2.X * v3 - a2.Z * v2)
    a1.vz = a1.vz + (a2.Z * v3 + a2.X * v2)
end

local function moveEntityWithHeading(a1, a2, a3, a4, a5, a6)
    -- Line: 435
    -- upvalues: applyHeading (val), u26 (val), moveEntity (val), bodyBox (val), Blocks (val)
    -- types: a1: table, a2: table, a3: table, a4: table, a5: number, a6: number
    local airborneInertia, v1, v2
    local sneak = a3.sneak
    local v3 = a3.guard == true

    if a1.inWater then
        local y = a1.y
        applyHeading(a1, a3.facing, a5, a6, u26.liquidAcceleration)
        moveEntity(a1, a2, sneak, v3, a1.vx, a1.vy, a1.vz)

        a1.vy = a1.vy * u26.waterInertia - u26.waterGravity
        a1.vx = a1.vx * u26.waterInertia
        a1.vz = a1.vz * u26.waterInertia

        if a1.collidedHorizontally then
            v1 = bodyBox(a1.x + a1.vx, y + a1.vy + 0.6, a1.z + a1.vz)
            local v4 = false

            if #a2.collisions(v1) == 0 then
                v4 = not a2.water(v1)
            end

            if v4 then
                a1.vy = u26.outOfLiquidImpulse
            end
        end

        return
    end

    if not a1.onGround then
        local airborneAcceleration = u26.airborneAcceleration
        v2 = airborneAcceleration
            + (if not a1.sprinting then 0 else u26.airborneAcceleration * 0.3)
        airborneInertia = u26.airborneInertia
    else
        local x = a1.x
        v1 = a1.y - 1
        local z = a1.z
        local v5 = a2.blockAt(math.floor(x), math.floor(v1), (math.floor(z)))
        local v6 = if not v5 then nil else Blocks.get(v5)
        local v7 = false

        if v6 ~= nil then
            v7 = v6.bouncy == true
        end

        airborneInertia = (if not v7 then u26.defaultSlipperiness else 0.8) * 0.91
        v2 = math.max(0, u26.playerSpeed * (if not a1.sprinting then 1 else 1 + u26.sprintSpeed) * a4.speed * (0.1627714 / (airborneInertia * airborneInertia * airborneInertia)))
    end

    applyHeading(a1, a3.facing, a5, a6, v2)

    local x_2 = a1.x
    local y_2 = a1.y
    local z_2 = a1.z
    local v8 = a2.blockAt(math.floor(x_2), math.floor(y_2), (math.floor(z_2)))
    v2 = if not v8 then nil else Blocks.get(v8)
    local v9 = false

    if v2 ~= nil then
        v9 = v2.climbable == true
    end

    if v9 then
        local ladderMaxSpeed = u26.ladderMaxSpeed
        a1.vx = math.clamp(a1.vx, -ladderMaxSpeed, ladderMaxSpeed)
        a1.vz = math.clamp(a1.vz, -ladderMaxSpeed, ladderMaxSpeed)
        a1.vy = math.max(a1.vy, if not sneak then -ladderMaxSpeed else 0)
    end

    moveEntity(a1, a2, sneak, v3, a1.vx, a1.vy, a1.vz)

    local x_3 = a1.x
    local y_3 = a1.y
    local z_3 = a1.z
    local v10 = a2.blockAt(math.floor(x_3), math.floor(y_3), (math.floor(z_3)))
    v3 = if not v10 then nil else Blocks.get(v10)
    v9 = false

    if v3 ~= nil then
        v9 = v3.climbable == true
    end

    if v9 then
        if a1.collidedHorizontally or a3.jump then
            a1.vy = u26.ladderClimbSpeed
        end
    end

    a1.vy = a1.vy - u26.gravity
    a1.vy = a1.vy * u26.airdrag
    a1.vx = a1.vx * airborneInertia
    a1.vz = a1.vz * airborneInertia
end

local function updateSprinting(a1, a2, a3, a4, a5)
    -- Line: 491
    -- upvalues: u26 (val)
    -- types: a1: table, a2: table, a3: number, a4: number, a5: boolean
    if not a2.sprint then
        a1.sprinting = false
        return
    end

    local v1 = true

    if not (u26.sprintForward <= a3) then
        v1 = false

        if a3 >= 0 then
            v1 = u26.sprintForward <= (math.abs(a4))
        end
    end

    local v2 = v1 and not a2.sneak and not a2.using

    if not a1.sprinting and v2 and not a5 then
        a1.sprinting = true
    end

    if a1.sprinting then
        if not v2 or a1.collidedHorizontally then
            a1.sprinting = false
        end
    end
end

local function pushOut(a1, a2) -- Line: 510; upvalues: bodyBox (val); types: a1: table, a2: table
    local v1, y_2
    local y = a1.y
    local v2, v3 = a2, a1

    for i = 1, 4 do
        v1 = v2.collisions(bodyBox(v3.x, v3.y, v3.z))

        if #v1 == 0 then
            return
        end

        y_2 = v3.y

        for j, k in v1 do
            y_2 = math.max(y_2, k.maxY)
        end

        if 1.5 < y_2 - y then
            v3.y = y
            return
        end

        v3.y = y_2
        v3.vy = math.max(v3.vy, 0)
    end
end

function u15.step(a1, a2, a3, a4)
    -- Line: 531
    -- upvalues: u15 (val), pushOut (val), bodyBox (val), u26 (val), updateSprinting (val), moveEntityWithHeading (val)
    -- types: a1: table, a2: table, a3: table, a4: table?
    local v1
    local NO_EFFECTS = a4 or u15.NO_EFFECTS

    pushOut(a1, a2)

    local v2 = bodyBox(a1.x, a1.y, a1.z)
    v2.minX = v2.minX + 0.001
    v2.minY = v2.minY + 0.401
    v2.minZ = v2.minZ + 0.001
    v2.maxX = v2.maxX - 0.001
    v2.maxY = v2.maxY - 0.401
    v2.maxZ = v2.maxZ - 0.001
    a1.inWater = a2.water(v2)
    local waterFlow = a2.waterFlow

    if a1.inWater and waterFlow then
        v1 = waterFlow(v2)

        if 1e-06 < v1.Magnitude then
            local v3 = v1.Unit * u26.waterCurrent
            a1.vx = a1.vx + v3.X
            a1.vy = a1.vy + v3.Y
            a1.vz = a1.vz + v3.Z
        end
    end

    if (math.abs(a1.vx)) < u26.negligibleVelocity then
        a1.vx = 0
    end

    if (math.abs(a1.vy)) < u26.negligibleVelocity then
        a1.vy = 0
    end

    if (math.abs(a1.vz)) < u26.negligibleVelocity then
        a1.vz = 0
    end

    local v4 = (if not a3.sneak then 1 else u26.sneakSpeed)
        * (if not a3.using then 1 else u26.useSpeed)
    v2 = math.clamp(a3.strafe, -1, 1) * v4
    v1 = math.clamp(a3.forward, -1, 1) * v4

    updateSprinting(a1, a3, v1, v2, NO_EFFECTS.noSprint == true)

    if not a3.jump then
        a1.jumpTicks = 0
    else
        if 0 < a1.jumpTicks then
            a1.jumpTicks = a1.jumpTicks - 1
        end

        if a1.inWater then
            a1.vy = a1.vy + u26.waterJump
        elseif a1.onGround and a1.jumpTicks == 0 then
            a1.vy = u26.jumpSpeed + NO_EFFECTS.jumpBoost

            if a1.sprinting then
                local facing = a3.facing

                if v1 < u26.sprintForward then
                    local facing_2 = a3.facing
                    local v5 = Vector3.new(facing_2.X * v1 - facing_2.Z * v2, 0, facing_2.Z * v1 + facing_2.X * v2)
                    facing = if not (1e-06 < v5.Magnitude) then facing_2 else v5.Unit
                end

                a1.vx = a1.vx + facing.X * u26.sprintJumpBoost
                a1.vz = a1.vz + facing.Z * u26.sprintJumpBoost
            end

            a1.jumpTicks = u26.autojumpCooldown
        end
    end

    moveEntityWithHeading(a1, a2, a3, NO_EFFECTS, v2 * 0.98, v1 * 0.98)
end

local function capFlat(a1, a2) -- Line: 595; types: a1: table, a2: number
    local v1 = math.sqrt(a1.vx * a1.vx + a1.vz * a1.vz)

    if a2 < v1 and v1 > 1e-06 then
        local v2 = a2 / v1
        a1.vx = a1.vx * v2
        a1.vz = a1.vz * v2
    end
end

local u61 = -u26.gravity * u26.airdrag

function u15.knockback(a1, a2, a3, a4)
    -- Line: 617
    -- upvalues: u61 (val)
    -- types: a1: table, a2: vector?, a3: vector?, a4: vector?
    local v1, v2, v3

    if a2 then
        a1.vx = a2.X
        a1.vz = a2.Z
        a1.vy = a1.vy / 2 + a2.Y

        if 0 < a2.Y then
            a1.vy = math.min(a1.vy, u61 / 2 + a2.Y)
        end

        if a3 then
            a1.vx = a1.vx + a3.X
            a1.vy = a1.vy + a3.Y
            a1.vz = a1.vz + a3.Z
        end
    elseif a3 then
        v1 = math.sqrt(a1.vx * a1.vx + a1.vz * a1.vz)
        a1.vx = a1.vx + a3.X
        a1.vy = a1.vy + a3.Y
        a1.vz = a1.vz + a3.Z
        local v4 = math.max(v1, (Vector3.new(a3.X, 0, a3.Z)).Magnitude)
        v2 = math.sqrt(a1.vx * a1.vx + a1.vz * a1.vz)

        if v4 < v2 and v2 > 1e-06 then
            v3 = v4 / v2
            a1.vx = a1.vx * v3
            a1.vz = a1.vz * v3
        end
    end

    if a4 then
        v1 = math.sqrt(a1.vx * a1.vx + a1.vz * a1.vz)
        local vy_2 = a1.vy
        a1.vx = a1.vx + a4.X
        a1.vy = a1.vy + a4.Y
        a1.vz = a1.vz + a4.Z
        v2 = math.max(v1, (Vector3.new(a4.X, 0, a4.Z)).Magnitude)
        v3 = math.sqrt(a1.vx * a1.vx + a1.vz * a1.vz)

        if v2 < v3 and v3 > 1e-06 then
            local v5 = v2 / v3
            a1.vx = a1.vx * v5
            a1.vz = a1.vz * v5
        end

        v1 = math.max(vy_2, a4.Y)

        if 0 < a4.Y and v1 < a1.vy then
            a1.vy = v1
        end
    end
end

function u15.jumpHeight(a1) -- Line: 653; upvalues: u26 (val); types: a1: number
    local v1 = u26.jumpSpeed + a1
    local v2 = 0

    while u26.negligibleVelocity <= v1 do
        v2 = v2 + v1
        v1 = (v1 - u26.gravity) * u26.airdrag
    end

    return v2
end

function u15.toBlocks(a1) -- Line: 665; upvalues: Grid (val); types: a1: vector
    return a1 / Grid.SIZE + Vector3.new(0.5, 0.5, 0.5)
end

function u15.toStuds(a1) -- Line: 669; upvalues: Grid (val); types: a1: vector
    return (a1 - Vector3.new(0.5, 0.5, 0.5)) * Grid.SIZE
end

u15.SPEED_TO_STUDS = Grid.SIZE * 20

return table.freeze(u15)