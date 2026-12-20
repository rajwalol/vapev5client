-- Script path: game:GetService("ReplicatedStorage").Shared.AutoJump
-- Decompile time: 23.94 ms

local Blocks = require(script.Parent.Blocks)
local PlayerPhysics = require(script.Parent.PlayerPhysics)
local u10 = {LOOKAHEAD = 3, REACH = 5, COOLDOWN = 8}
local u16 = PlayerPhysics.jumpHeight(0)
local u17 = {0.5, 1.5, 2.5}
local u21 = {0.5, 1.5, 2.5, 3.2}

function u10.wants(a1, a2, a3)
    -- Line: 40
    -- upvalues: Blocks (val), PlayerPhysics (val), u10 (val), u16 (val), u21 (val), u17 (val)
    if a1.onGround
        and not a1.inWater
        and not a3.sneak
        and not a3.using
        and not a3.jump then
        local v1 = a2.blockAt(math.floor(a1.x), math.floor(a1.y), (math.floor(a1.z)))
        local v2 = if not v1 then nil else Blocks.get(v1)

        if v2 and v2.climbable then
            return false
        end

        local facing = a3.facing
        local forward = a3.forward
        local strafe = a3.strafe
        local v3 = Vector3.new(facing.X * forward - facing.Z * strafe, 0, facing.Z * forward + facing.X * strafe)

        if v3.Magnitude < 0.3 then
            return false
        end

        local Unit = v3.Unit
        local v4 = math.clamp((math.max(0, a1.vx * Unit.X + a1.vz * Unit.Z) * 1.8315018315018314 + (if not a1.sprinting then 0 else PlayerPhysics.CONSTANTS.sprintJumpBoost)) * u10.LOOKAHEAD, 0.12, 1.3)

        local function blocked(a1_2, a2_2)
            -- Line: 61
            -- upvalues: a2 (val), PlayerPhysics (upval), a1 (val), Unit (ref)
            -- types: a1_2: number, a2_2: number
            return a2.collisions(PlayerPhysics.bodyBox(a1.x + Unit.X * a1_2, a1.y + a2_2, a1.z + Unit.Z * a1_2))
        end

        v2 = a2.collisions(PlayerPhysics.bodyBox(a1.x + Unit.X * v4, a1.y + 0, a1.z + Unit.Z * v4))

        if #v2 ~= 0 then
            local stepHeight = PlayerPhysics.CONSTANTS.stepHeight
            local collisions_2 = a2.collisions
            local bodyBox_2 = PlayerPhysics.bodyBox
            local v5 = a1.x + Unit.X * v4
            local v6 = a1.y + stepHeight

            if #collisions_2(bodyBox_2(v5, v6, a1.z + Unit.Z * v4)) ~= 0 then
                local collisions_3 = a2.collisions
                local bodyBox_3 = PlayerPhysics.bodyBox
                v5 = a1.x + Unit.X * 0

                if not (#collisions_3(bodyBox_3(v5, a1.y + u16, a1.z + Unit.Z * 0))
                    > 0) then
                    local collisions_4 = a2.collisions
                    local bodyBox_4 = PlayerPhysics.bodyBox
                    v5 = a1.x + Unit.X * v4

                    if not (#collisions_4(bodyBox_4(v5, a1.y + u16, a1.z + Unit.Z * v4))
                        > 0) then
                        local v7 = (1 / 0)
                        local v8 = nil
                        local v9 = nil

                        for i, j in v2, v8, v9 do
                            v4 = (-1 / 0)

                            if 0.001 < Unit.X then
                                v4 = math.max(v4, (j.minX - a1.x) / Unit.X)
                            elseif Unit.X < -0.001 then
                                v4 = math.max(v4, (j.maxX - a1.x) / Unit.X)
                            end

                            if 0.001 < Unit.Z then
                                v4 = math.max(v4, (j.minZ - a1.z) / Unit.Z)
                            elseif Unit.Z < -0.001 then
                                v4 = math.max(v4, (j.maxZ - a1.z) / Unit.Z)
                            end

                            v7 = math.min(v7, (math.max(v4, 0)))
                        end

                        v2 = a1.y + 1 + 0.05

                        for k, n in if not a1.sprinting then u17 else u21 do
                            v5 = a1.x + Unit.X * (v7 + n)
                            v6 = a1.z + Unit.Z * (v7 + n)

                            if #a2.collisions((PlayerPhysics.box(v5 - 0.1, a1.y - 1.5, v6 - 0.1, v5 + 0.1, v2, v6 + 0.1)))
                                == 0 then
                                return false
                            end
                        end

                        return true
                    end
                end

                return false
            end
        end

        return false
    end

    return false
end

return u10