-- Script path: game:GetService("ReplicatedStorage").Packages._Index["littensy_ripple@0.10.2"].ripple
-- Decompile time: 2.01 ms

local v1 = require("@self/config")
local v2 = require("@self/easing")
local v3 = require("@self/motion")
local v4 = require("@self/spring")
local v5 = require("@self/tween")

require("@self/types")

return {
    config = v1,
    easing = v2,
    createMotion = v3.createMotion,
    motionScheduler = v3.scheduler,
    createSpring = v4.createSpring,
    springScheduler = v4.scheduler,
    createTween = v5.createTween,
    tweenScheduler = v5.scheduler,
}