-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-scheduler@17.3.13"]["react-scheduler"]
-- Decompile time: 9.13 ms

local ReactGlobals = require(script.Parent.ReactGlobals)
local v1 = require(script.Scheduler)

local function onlyInTestError(a1) -- Line: 17; types: a1: string
    return function() -- Line: 18; upvalues: a1 (val)
        error(a1 .. " is only available in tests, not in production")
    end
end

local v2 = v1(nil)
v1 = require(script.Tracing)
local TracingSubscriptions = require(script.TracingSubscriptions)

if ReactGlobals.__ROACT_17_MOCK_SCHEDULER__ then
    return require(script.unstable_mock)
end

local v3 = {
    unstable_ImmediatePriority = v2.unstable_ImmediatePriority,
    unstable_UserBlockingPriority = v2.unstable_UserBlockingPriority,
    unstable_NormalPriority = v2.unstable_NormalPriority,
    unstable_IdlePriority = v2.unstable_IdlePriority,
    unstable_LowPriority = v2.unstable_LowPriority,
    unstable_runWithPriority = v2.unstable_runWithPriority,
    unstable_next = v2.unstable_next,
    unstable_scheduleCallback = v2.unstable_scheduleCallback,
    unstable_cancelCallback = v2.unstable_cancelCallback,
    unstable_wrapCallback = v2.unstable_wrapCallback,
    unstable_getCurrentPriorityLevel = v2.unstable_getCurrentPriorityLevel,
    unstable_shouldYield = v2.unstable_shouldYield,
    unstable_requestPaint = v2.unstable_requestPaint,
    unstable_continueExecution = v2.unstable_continueExecution,
    unstable_pauseExecution = v2.unstable_pauseExecution,
    unstable_getFirstCallbackNode = v2.unstable_getFirstCallbackNode,
    unstable_now = v2.unstable_now,
    unstable_forceFrameRate = v2.unstable_forceFrameRate,
    unstable_setSchedulerFlags = v2.unstable_setSchedulerFlags,
    unstable_getSchedulerFlags = v2.unstable_getSchedulerFlags,
}
local u49 = "unstable_flushAllWithoutAsserting"

function v3.unstable_flushAllWithoutAsserting() -- Line: 18; upvalues: u49 (val)
    error(u49 .. " is only available in tests, not in production")
end

local u51 = "unstable_flushAll"

function v3.unstable_flushAll() -- Line: 18; upvalues: u51 (val)
    error(u51 .. " is only available in tests, not in production")
end

local u53 = "unstable_flushNumberOfYields"

function v3.unstable_flushNumberOfYields() -- Line: 18; upvalues: u53 (val)
    error(u53 .. " is only available in tests, not in production")
end

local u55 = "unstable_clearYields"

function v3.unstable_clearYields() -- Line: 18; upvalues: u55 (val)
    error(u55 .. " is only available in tests, not in production")
end

local u57 = "unstable_clearYields"

function v3.unstable_flushUntilNextPaint() -- Line: 18; upvalues: u57 (val)
    error(u57 .. " is only available in tests, not in production")
end

local u59 = "unstable_advanceTime"

function v3.unstable_advanceTime() -- Line: 18; upvalues: u59 (val)
    error(u59 .. " is only available in tests, not in production")
end

local u61 = "unstable_flushExpired"

function v3.unstable_flushExpired() -- Line: 18; upvalues: u61 (val)
    error(u61 .. " is only available in tests, not in production")
end

local u63 = "unstable_yieldValue"

function v3.unstable_yieldValue() -- Line: 18; upvalues: u63 (val)
    error(u63 .. " is only available in tests, not in production")
end

local v4 = {}
local u66 = "unstable_wrap"

function v4.unstable_wrap() -- Line: 18; upvalues: u66 (val)
    error(u66 .. " is only available in tests, not in production")
end

v4.__interactionsRef = {}
v4.__subscriberRef = {}
v3.tracing = v4

for i, j in v1 do
    v3.tracing[i] = j
end

for k, n in TracingSubscriptions do
    v3.tracing[k] = n
end

return v3