-- Script path: game:GetService("ReplicatedStorage").Packages._Index["littensy_ripple@0.10.2"].ripple.tween
-- Decompile time: 24.09 ms

local u2 = require("./easing")
local u5 = require("./utils/interpolate")
local u8 = require("./utils/merge")
local v1 = require("./utils/scheduler")
local u14 = require("./utils/signal")

require("./types")

local u18 = {}
u18.__index = u18

local function getAlpha(a1, a2, a3) -- Line: 64; types: a1: number, a2: number, a3: boolean
    if a2 < 0 then
        a2 = (1 / 0)
    end

    if a2 > 1 and a1 >= 1 then
        if a3 then
            return (math.abs((a1 - 1) % 2 - 1))
        end

        if a1 < a2 then
            return a1 % 1
        end

        return 1
    end

    return a1
end

local u23 = v1(
    "Tween",
    function(a1, a2, a3) -- Line: 81; upvalues: u5 (val); types: a1: table
        if a1.complete then
            a3(a1)
            return a1.position
        end

        a1.elapsed = a1.elapsed + a2
        local repeats_2 = math.clamp(a1.elapsed / a1.duration, 0, a1.repeats)

        if repeats_2 ~= repeats_2 then
            repeats_2 = a1.repeats
        end

        local repeats_3 = a1.repeats
        local reverses = a1.reverses

        if repeats_3 < 0 then
            repeats_3 = (1 / 0)
        end

        local v1 = if not (repeats_3 > 1) or not (repeats_2 >= 1) then
            repeats_2
        else
            if not reverses then
                if not (repeats_2 < repeats_3) then 1 else repeats_2 % 1
            else
                math.abs((repeats_2 - 1) % 2 - 1)
        v1 = u5(a1.from, a1.goal, if not (v1 > 0) then v1 else if not (v1 < 1) then v1 else a1.easingFunction(v1))
        a1.position = v1

        a1.fireChange(v1, a2)

        if repeats_2 == a1.repeats then
            a3(a1)

            a1.complete = true
            a1.fireComplete(v1)
        end

        return v1
    end
)

function u18:resumeFromCurrentPosition() -- Line: 148; upvalues: u23 (val)
    local state = self.state
    state.complete = false
    state.elapsed = 0
    state.from = state.position

    if state.started then
        u23.add(state)
    end
end

function u18:start() -- Line: 160; upvalues: u23 (val)
    self.state.started = true

    if not self.state.complete then
        u23.add(self.state)
    end
end

function u18:stop() -- Line: 168; upvalues: u23 (val)
    self.state.started = false
    u23.remove(self.state)
end

function u18.idle(a1) -- Line: 173
    return a1.state.complete
end

function u18.step(a1, a2) -- Line: 177; upvalues: u23 (val); types: a1: table, a2: number
    return u23.update(a1.state, a2)
end

function u18:configure(a2) -- Line: 181; upvalues: u2 (val); types: self: table, a2: table
    local state = self.state
    local easingFunction = u2[a2.easing] or state.easingFunction
    state.easingFunction = easingFunction
    local duration = a2.duration or state.duration
    state.duration = duration
    local repeats = a2.repeats or state.repeats
    state.repeats = repeats
    local reverses = a2.reverses or state.reverses
    state.reverses = reverses

    if a2.position then
        self:setPosition(a2.position)
    end

    if not state.complete and state.elapsed ~= 0 then
        self:resumeFromCurrentPosition()
    end
end

function u18.getPosition(a1) -- Line: 198
    return a1.state.position
end

function u18.getFrom(a1) -- Line: 202
    return a1.state.from
end

function u18.getGoal(a1) -- Line: 206
    return a1.state.goal
end

function u18:setPosition(a2) -- Line: 210; upvalues: u8 (val)
    local v1 = if type(a2) ~= "table" then a2 else u8(self.state.position, a2)

    if self.state.position ~= v1 then
        self.state.position = v1
        self:resumeFromCurrentPosition()
        self.state.fireChange(v1, 0)
    end
end

function u18.setGoal(a1, a2, a3) -- Line: 220; upvalues: u8 (val); types: a1: table, a3: table?
    if a3 then
        a1:configure(a3)
    end

    local v1 = if type(a2) ~= "table" then a2 else u8(a1.state.goal, a2)

    if a1.state.goal ~= v1 then
        a1.state.goal = v1
        a1:resumeFromCurrentPosition()
    end
end

function u18.onChange(a1, a2) -- Line: 233; types: a1: table, a2: function
    return a1.state.onChange(a2)
end

function u18.onComplete(a1, a2) -- Line: 237; types: a1: table, a2: function
    return a1.state.onComplete(a2)
end

function u18.destroy(a1) -- Line: 241
    a1:stop()
end

return {
    scheduler = u23,
    createTween = function(a1, a2) -- Line: 111; upvalues: u14 (val), u2 (val), u18 (val); types: a2: table?
        local v1 = a2 or {}
        local v2 = v1.position or a1
        local v3, v4 = u14()
        local v5, v6 = u14()
        local v7 = {
            state = {
                duration = 1,
                repeats = 1,
                reverses = false,
                elapsed = 0,
                started = false,
                complete = true,
                position = v2,
                from = v2,
                goal = v2,
                easingFunction = u2.linear,
                onChange = v3,
                fireChange = v4,
                onComplete = v5,
                fireComplete = v6,
            },
        }
        v6 = setmetatable(v7, u18)

        v6:configure(v1)

        if v1.start then
            v6:start()
        end

        return v6
    end,
}