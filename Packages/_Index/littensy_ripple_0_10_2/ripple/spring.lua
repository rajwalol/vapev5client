-- Script path: game:GetService("ReplicatedStorage").Packages._Index["littensy_ripple@0.10.2"].ripple.spring
-- Decompile time: 61.13 ms

local u2 = require("./utils/intermediate")
local v1 = require("./utils/scheduler")
local u8 = require("./utils/signal")

require("./types")

local getValue = u2.getValue
local recomputeValue = u2.recomputeValue
local u14 = {}
u14.__index = u14

local function belowThreshold(a1, a2) -- Line: 75; types: a2: number
    if type(a1) == "number" then
        return math.abs(a1) <= a2
    end

    local v1 = vector.abs(a1)

    return math.max(v1.x, v1.y, v1.z) <= a2
end

local u19 = v1(
    "Spring",
    function(a1, a2, a3) -- Line: 84; upvalues: getValue (val), recomputeValue (val), u2 (val); types: a1: table
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11

        if a1.complete then
            a3(a1)
            return getValue(a1.position)
        end

        local position = a1.position
        local velocity = a1.velocity
        local goal = a1.goal
        local restPosition = a1.restPosition
        local restVelocity = a1.restVelocity
        local dampingRatio = a1.dampingRatio
        local v12 = a1.frequency * 2 * 3.141592653589793
        local v13 = math.exp(-a2 * dampingRatio * v12)
        local v14 = true
        local components = position.components
        local components_2 = velocity.components
        local components_3 = goal.components

        if dampingRatio == 1 then
            local v15, v16
            v4 = nil
            v5 = nil
            v2, v1, v6 = a2, a1, a3

            for m, i5 in components, v4, v5 do
                v7 = components_2[m]
                v8 = components_3[m]
                v9 = i5 - v8
                v15 = (v7 * v2 + v9 * (v12 * v2 + 1)) * v13 + v8
                v16 = (v7 - v12 * v2 * (v9 * v12 + v7)) * v13

                if v14 then
                    v11 = v15 - v8

                    if type(v11) ~= "number" then
                        v9 = vector.abs(v11)
                        v10 = math.max(v9.x, v9.y, v9.z) <= restPosition
                    else
                        v10 = math.abs(v11) <= restPosition
                    end

                    if v10 then
                        if type(v16) ~= "number" then
                            v7 = vector.abs(v16)
                            v10 = math.max(v7.x, v7.y, v7.z) <= restVelocity
                        else
                            v10 = math.abs(v16) <= restVelocity
                        end
                    end

                    v14 = v10
                end

                components[m] = v15
                components_2[m] = v16
            end
        else
            local v17, v18, v19, v20, v21, v22

            if not (dampingRatio < 1) then
                local v23, v24
                v17 = math.sqrt(dampingRatio * dampingRatio - 1)
                v4 = -v12 * (dampingRatio - v17)
                v5 = -v12 * (dampingRatio + v17)
                v18 = math.exp(v4 * a2)
                v19 = math.exp(v5 * a2)
                v8 = nil
                v9 = nil
                v1, v2, v6 = a1, a2, a3

                for i, j in components, v8, v9 do
                    v10 = components_2[i]
                    v11 = components_3[i]
                    v20 = j - v11
                    v21 = (v10 - v20 * v4) / (2 * v12 * v17)
                    v10 = v18 * (v20 - v21)
                    v20 = v10 + v21 * v19 + v11
                    v22 = v10 * v4 + v21 * v19 * v5

                    if v14 then
                        v24 = v20 - v11

                        if type(v24) ~= "number" then
                            v21 = vector.abs(v24)
                            v23 = math.max(v21.x, v21.y, v21.z) <= restPosition
                        else
                            v23 = math.abs(v24) <= restPosition
                        end

                        if v23 then
                            if type(v22) ~= "number" then
                                v10 = vector.abs(v22)
                                v23 = math.max(v10.x, v10.y, v10.z) <= restVelocity
                            else
                                v23 = math.abs(v22) <= restVelocity
                            end
                        end

                        v14 = v23
                    end

                    components[i] = v20
                    components_2[i] = v22
                end
            else
                v17 = (1 - dampingRatio * dampingRatio) ^ 0.5
                v4 = math.cos(v12 * v17 * a2)
                v5 = math.sin(v12 * v17 * a2)

                if not (v17 > 0.0001) then
                    v19 = a2 * v12
                    v18 = v19
                        + (v19 * v19 * (v17 * v17) * (v17 * v17) / 20 - v17 * v17)
                            * (v19 * v19 * v19)
                            / 6
                else
                    v18 = v5 / v17
                end

                if not (0.0001 < v12 * v17) then
                    v7 = v12 * v17
                    v19 = a2
                        + (a2 * a2 * (v7 * v7) * (v7 * v7) / 20 - v7 * v7)
                            * (a2 * a2 * a2)
                            / 6
                else
                    v19 = v5 / (v12 * v17)
                end

                v8 = nil
                v9 = nil
                v1, v2, v6 = a1, a2, a3

                for k, n in components, v8, v9 do
                    v5 = components_2[k]
                    v17 = components_3[k]
                    v10 = n - v17
                    v11 = (v10 * (v4 + dampingRatio * v18) + v5 * v19) * v13 + v17
                    v20 = (v5 * (v4 - v18 * dampingRatio) - v10 * (v18 * v12)) * v13

                    if v14 then
                        v22 = v11 - v17

                        if type(v22) ~= "number" then
                            v10 = vector.abs(v22)
                            v21 = math.max(v10.x, v10.y, v10.z) <= restPosition
                        else
                            v21 = math.abs(v22) <= restPosition
                        end

                        if v21 then
                            if type(v20) ~= "number" then
                                v5 = vector.abs(v20)
                                v21 = math.max(v5.x, v5.y, v5.z) <= restVelocity
                            else
                                v21 = math.abs(v20) <= restVelocity
                            end
                        end

                        v14 = v21
                    end

                    components[k] = v11
                    components_2[k] = v20
                end
            end
        end

        velocity.dirty = true
        v1.complete = v14

        v1.fireChange(if v14 then getValue(goal) else recomputeValue(position), v2)

        if v14 then
            v6(v1)
            u2.assign(position, goal)
            u2.zero(velocity)
            v1.fireComplete(v3)
        end

        return v3
    end
)

function u14:scheduleUpdate() -- Line: 240; upvalues: u19 (val)
    self.state.complete = false

    if self.state.started then
        u19.add(self.state)
    end
end

function u14:start() -- Line: 248; upvalues: u19 (val)
    self.state.started = true

    if not self.state.complete then
        u19.add(self.state)
    end
end

function u14:stop() -- Line: 256; upvalues: u19 (val)
    self.state.started = false
    u19.remove(self.state)
end

function u14.idle(a1) -- Line: 261
    return a1.state.complete
end

function u14.step(a1, a2) -- Line: 265; upvalues: u19 (val); types: a1: table, a2: number
    return u19.update(a1.state, a2)
end

function u14:configure(a2) -- Line: 269; types: self: table, a2: table
    local dampingRatio, frequency
    local state = self.state
    local precision = a2.precision or state.restPosition
    state.restPosition = precision
    local restVelocity = a2.restVelocity or state.restPosition * 62.5
    state.restVelocity = restVelocity

    if a2.dampingRatio then
        dampingRatio = a2.dampingRatio or state.dampingRatio
        state.dampingRatio = dampingRatio
        frequency = a2.frequency or state.frequency
        state.frequency = frequency
    elseif not a2.frequency then
        local v1 = a2.tension or 170
        local v2 = a2.friction or 26
        local v3 = a2.mass or 1
        state.dampingRatio = v2 / (2 * (v3 * v1) ^ 0.5)
        state.frequency = (v1 / v3) ^ 0.5 / 2 / 3.141592653589793
    else
        dampingRatio = a2.dampingRatio or state.dampingRatio
        state.dampingRatio = dampingRatio
        frequency = a2.frequency or state.frequency
        state.frequency = frequency
    end

    if a2.velocity then
        self:setVelocity(a2.velocity)
    end

    if a2.impulse then
        self:impulse(a2.impulse)
    end

    if a2.position then
        self:setPosition(a2.position)
    end
end

function u14.getPosition(a1) -- Line: 300; upvalues: u2 (val)
    return u2.getValue(a1.state.position)
end

function u14.getVelocity(a1) -- Line: 304; upvalues: u2 (val)
    return u2.getValue(a1.state.velocity)
end

function u14.getGoal(a1) -- Line: 308; upvalues: u2 (val)
    return u2.getValue(a1.state.goal)
end

function u14:setPosition(a2) -- Line: 312; upvalues: u2 (val)
    if u2.setValue(self.state.position, a2) then
        self:scheduleUpdate()
        self.state.fireChange(u2.getValue(self.state.position), 0)
    end
end

function u14:setVelocity(a2) -- Line: 319; upvalues: u2 (val)
    if u2.setValue(self.state.velocity, a2) then
        self:scheduleUpdate()
    end
end

function u14.setGoal(a1, a2, a3) -- Line: 325; upvalues: u2 (val); types: a1: table, a3: table?
    if a3 then
        a1:configure(a3)
    end

    if u2.setValue(a1.state.goal, a2) then
        a1:scheduleUpdate()
    end
end

function u14:impulse(a2) -- Line: 335; upvalues: u2 (val)
    u2.addValue(self.state.velocity, a2)
    self:scheduleUpdate()
end

function u14.halt(a1) -- Line: 340; upvalues: u2 (val)
    u2.zero(a1.state.velocity)
end

function u14.onChange(a1, a2) -- Line: 344; types: a1: table, a2: function
    return a1.state.onChange(a2)
end

function u14.onComplete(a1, a2) -- Line: 348; types: a1: table, a2: function
    return a1.state.onComplete(a2)
end

function u14.destroy(a1) -- Line: 352
    a1:stop()
end

return {
    scheduler = u19,
    createSpring = function(a1, a2) -- Line: 204; upvalues: u2 (val), u8 (val), u14 (val); types: a2: table?
        local v1 = a2 or {}
        local v2 = u2.create(v1.position or a1)
        local v3, v4 = u8()
        local v5, v6 = u8()
        local v7 = {
            state = {
                dampingRatio = 1,
                frequency = 1,
                restPosition = 0.001,
                restVelocity = 0.0625,
                started = false,
                complete = true,
                position = v2,
                velocity = u2.zero(u2.copy(v2)),
                goal = u2.copy(v2),
                onChange = v3,
                fireChange = v4,
                onComplete = v5,
                fireComplete = v6,
            },
        }
        v6 = setmetatable(v7, u14)

        v6:configure(v1)

        if v1.start then
            v6:start()
        end

        return v6
    end,
}