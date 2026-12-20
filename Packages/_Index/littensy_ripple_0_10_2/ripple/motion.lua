-- Script path: game:GetService("ReplicatedStorage").Packages._Index["littensy_ripple@0.10.2"].ripple.motion
-- Decompile time: 26.33 ms

local v1 = require("./utils/scheduler")
local u5 = require("./utils/signal")
local u8 = require("./spring")
local u11 = require("./tween")

require("./types")

local u15 = {}
u15.__index = u15
local u19 = v1(
    "Motion",
    function(a1, a2, a3) -- Line: 69; types: a1: table
        if a1.complete then
            a3(a1)
            return a1.current:getPosition()
        end

        local v1 = a1.current:step(a2)

        if a1.current:idle() then
            a3(a1)

            a1.complete = true
            a1.fireComplete(v1)
        end

        return v1
    end
)

local function omitStartOption(a1) -- Line: 86
    if a1 ~= nil and a1.start == true then
        local v1 = table.clone(a1)
        v1.start = nil

        return v1
    end

    return a1
end

function u15:scheduleUpdate() -- Line: 141; upvalues: u19 (val)
    self.state.complete = false

    if self.state.started then
        u19.add(self.state)
    end
end

function u15:prepareSpring() -- Line: 149
    local state = self.state

    if state.current ~= state.spring then
        state.spring:setPosition((state.tween:getPosition()))

        state.current = state.spring
    end
end

function u15:prepareTween() -- Line: 158
    local state = self.state

    if state.current ~= state.tween then
        state.tween:setPosition((state.spring:getPosition()))
        state.spring:halt()

        state.current = state.tween
    end
end

function u15:start() -- Line: 168; upvalues: u19 (val)
    self.state.started = true

    if not self.state.complete then
        u19.add(self.state)
    end
end

function u15:stop() -- Line: 176; upvalues: u19 (val)
    self.state.started = false
    u19.remove(self.state)
end

function u15:idle() -- Line: 181
    return self.state.complete
end

function u15:step(a2) -- Line: 185; upvalues: u19 (val); types: self: table, a2: number
    return u19.update(self.state, a2)
end

function u15:configure(a2) -- Line: 189; types: self: table, a2: table
    if a2.spring then
        self.state.spring:configure(a2.spring)
    end

    if a2.tween then
        self.state.tween:configure(a2.tween)
    end

    if not self.state.current:idle() then
        self:scheduleUpdate()
    end
end

function u15:getPosition() -- Line: 203
    return self.state.current:getPosition()
end

function u15:getVelocity() -- Line: 207
    return self.state.spring:getVelocity()
end

function u15:getGoal() -- Line: 211
    return self.state.current:getGoal()
end

function u15:setPosition(a2) -- Line: 215
    self.state.current:setPosition(a2)

    if not self.state.current:idle() then
        self:scheduleUpdate()
    end
end

function u15:setVelocity(a2) -- Line: 223
    if self.state.current == self.state.spring then
        self.state.spring:setVelocity(a2)

        if not self.state.current:idle() then
            self:scheduleUpdate()
        end
    end
end

function u15:setGoal(a2, a3) -- Line: 233; types: self: table, a3: table?
    if a3 then
        if a3.spring then
            return self:spring(a2, a3.spring)
        end

        if a3.tween then
            return self:tween(a2, a3.tween)
        end
    end

    self.state.current:setGoal(a2)

    if not self.state.current:idle() then
        self:scheduleUpdate()
    end
end

function u15:spring(a2, a3) -- Line: 249
    self:prepareSpring()
    self.state.spring:setGoal(a2, a3)

    if not self.state.spring:idle() then
        self:scheduleUpdate()
    end
end

function u15:tween(a2, a3) -- Line: 258
    self:prepareTween()
    self.state.tween:setGoal(a2, a3)

    if not self.state.tween:idle() then
        self:scheduleUpdate()
    end
end

function u15:onChange(a2) -- Line: 267; types: self: table, a2: function
    return self.state.onChange(a2)
end

function u15.onComplete(a1, a2) -- Line: 271; types: a1: table, a2: function
    return a1.state.onComplete(a2)
end

function u15.destroy(a1) -- Line: 275
    a1:stop()
end

return {
    scheduler = u19,
    createMotion = function(a1, a2) -- Line: 98; upvalues: u8 (val), u11 (val), u5 (val), u15 (val); types: a2: table?
        local u55, v1, v2, v3, v4
        local v5 = a2 or {}
        local createSpring = u8.createSpring
        local spring = v5.spring

        if spring == nil then
            v1 = spring
        elseif spring.start == true then
            local v6 = table.clone(spring)
            v6.start = nil
            v1 = v6
        else
            v1 = spring
        end

        local u23 = createSpring(a1, v1)
        local createTween = u11.createTween
        local tween = v5.tween

        if tween == nil then
            v2 = tween
        elseif tween.start == true then
            v3 = table.clone(tween)
            v3.start = nil
            v2 = v3
        else
            v2 = tween
        end

        local u45 = createTween(a1, v2)
        v1 = if v5.tween then u45 else u23
        v2, u55 = u5()
        v3, v4 = u5()
        local u59 = {
            started = false,
            complete = true,
            spring = u23,
            tween = u45,
            current = v1,
            onChange = v2,
            onComplete = v3,
            fireComplete = v4,
        }
        local v7 = {state = u59}
        v4 = setmetatable(v7, u15)

        if v5.start then
            v4:start()
        end

        u23:onChange(function(a1, a2)
            -- Line: 126
            -- upvalues: u59 (val), u23 (val), u55 (val)
            -- types: a1: userdata, a2: number
            if u59.current == u23 then
                u55(a1, a2)
            end
        end)

        u45:onChange(function(a1, a2)
            -- Line: 132
            -- upvalues: u59 (val), u45 (val), u55 (val)
            -- types: a1: userdata, a2: number
            if u59.current == u45 then
                u55(a1, a2)
            end
        end)

        return v4
    end,
}