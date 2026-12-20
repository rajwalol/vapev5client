-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"]["SchedulerWithReactIntegration.new"]
-- Decompile time: 27.69 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local Array = require(Parent.LuauPolyfill).Array

require(script.Parent.ReactInternalTypes)

local v1 = require(Parent.Scheduler)
local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local decoupleUpdatePriorityFromScheduler = ReactFeatureFlags.decoupleUpdatePriorityFromScheduler
local invariant = require(Parent.Shared).invariant
local describeError = require(Parent.Shared).describeError
local v2 = require(script.Parent.ReactFiberLane)
local SyncLanePriority = v2.SyncLanePriority
local getCurrentUpdateLanePriority = v2.getCurrentUpdateLanePriority
local setCurrentUpdateLanePriority = v2.setCurrentUpdateLanePriority
local unstable_runWithPriority = v1.unstable_runWithPriority
local unstable_scheduleCallback = v1.unstable_scheduleCallback
local unstable_cancelCallback = v1.unstable_cancelCallback
local unstable_shouldYield = v1.unstable_shouldYield
local unstable_requestPaint = v1.unstable_requestPaint
local unstable_now = v1.unstable_now
local unstable_getCurrentPriorityLevel = v1.unstable_getCurrentPriorityLevel
local unstable_ImmediatePriority = v1.unstable_ImmediatePriority
local unstable_UserBlockingPriority = v1.unstable_UserBlockingPriority
local unstable_NormalPriority = v1.unstable_NormalPriority
local unstable_LowPriority = v1.unstable_LowPriority
local unstable_IdlePriority = v1.unstable_IdlePriority
v1 = require(script.Parent["ReactFiberSchedulerPriorities.roblox"])
local ImmediatePriority = v1.ImmediatePriority
local UserBlockingPriority = v1.UserBlockingPriority
local NormalPriority = v1.NormalPriority
local LowPriority = v1.LowPriority
local IdlePriority = v1.IdlePriority
local NoPriority = v1.NoPriority
local u66 = nil
local u67 = {}
local v3 = if unstable_requestPaint == nil then
    function() -- Line: 94
    end
else
    unstable_requestPaint
local u71 = nil
local u72 = nil
local u73 = false
local u77 = unstable_now()

function reactPriorityToSchedulerPriority(a1)
    -- Line: 141
    -- upvalues: ImmediatePriority (val), unstable_ImmediatePriority (val), UserBlockingPriority (val)
    -- upvalues: unstable_UserBlockingPriority (val), NormalPriority (val), unstable_NormalPriority (val)
    -- upvalues: LowPriority (val), unstable_LowPriority (val), IdlePriority (val), unstable_IdlePriority (val)
    -- upvalues: invariant (val)
    if a1 == ImmediatePriority then
        return unstable_ImmediatePriority
    end

    if a1 == UserBlockingPriority then
        return unstable_UserBlockingPriority
    end

    if a1 == NormalPriority then
        return unstable_NormalPriority
    end

    if a1 == LowPriority then
        return unstable_LowPriority
    end

    if a1 == IdlePriority then
        return unstable_IdlePriority
    end

    invariant(false, "Unknown priority level.")

    return nil
end

local function runWithPriority(a1, a2) -- Line: 160; upvalues: unstable_runWithPriority (val); types: a2: function
    return unstable_runWithPriority(reactPriorityToSchedulerPriority(a1), a2)
end

local function flushSyncCallbackQueue() -- Line: 202; upvalues: u72 (ref), unstable_cancelCallback (val), u66 (ref)
    if u72 ~= nil then
        local v1 = u72
        u72 = nil

        unstable_cancelCallback(v1)
    end

    return u66()
end

function u66()
    -- Line: 211
    -- upvalues: u73 (ref), u71 (ref), decoupleUpdatePriorityFromScheduler (val), getCurrentUpdateLanePriority (val)
    -- upvalues: ReactGlobals (val), setCurrentUpdateLanePriority (val), SyncLanePriority (val), runWithPriority (val)
    -- upvalues: describeError (val), ImmediatePriority (val), ReactFeatureFlags (val), unstable_runWithPriority (val)
    -- upvalues: Array (val), unstable_scheduleCallback (val), unstable_ImmediatePriority (val)
    -- upvalues: flushSyncCallbackQueue (val)
    if not u73 and u71 ~= nil then
        local v1, v2
        u73 = true
        local u3 = 1

        if not decoupleUpdatePriorityFromScheduler then
            v2 = nil

            if ReactGlobals.__YOLO__ then
                v1 = true
                local u84 = u71

                unstable_runWithPriority(
                    reactPriorityToSchedulerPriority(ImmediatePriority),
                    function() -- Line: 324; upvalues: u84 (val), u3 (ref)
                        local v1 = nil
                        local v2 = nil

                        for i, j in u84, v1, v2 do
                            u3 = i

                            repeat
                                j = j(true)
                            until j == nil
                        end
                    end
                )

                u71 = nil
            else
                local u69 = u71
                local success_2, result_2 = xpcall(
                    runWithPriority,
                    describeError,
                    ImmediatePriority,
                    function() -- Line: 300; upvalues: u69 (val), u3 (ref)
                        local v1 = nil
                        local v2 = nil

                        for i, j in u69, v1, v2 do
                            u3 = i

                            repeat
                                j = j(true)
                            until j == nil
                        end
                    end
                )
                v2 = result_2

                if not ReactFeatureFlags.keepSyncQueueOnError or success_2 then
                    u71 = nil
                end
            end

            u73 = false

            if not v1 then
                if u71 ~= nil then
                    u71 = Array.slice(u71, u3 + 1)
                end

                unstable_scheduleCallback(unstable_ImmediatePriority, flushSyncCallbackQueue)
                error(v2)
            end
        else
            v1 = getCurrentUpdateLanePriority()
            local v3 = nil

            if ReactGlobals.__YOLO__ then
                v2 = true
                local u29 = u71

                setCurrentUpdateLanePriority(SyncLanePriority)

                unstable_runWithPriority(
                    reactPriorityToSchedulerPriority(ImmediatePriority),
                    function() -- Line: 258; upvalues: u29 (val), u3 (ref)
                        local v1 = nil
                        local v2 = nil

                        for i, j in u29, v1, v2 do
                            u3 = i

                            repeat
                                j = j(true)
                            until j == nil

                            u3 = u3 + 1
                        end
                    end
                )

                u71 = nil
            else
                local u11 = u71
                setCurrentUpdateLanePriority(SyncLanePriority)

                local success, result = xpcall(
                    runWithPriority,
                    describeError,
                    ImmediatePriority,
                    function() -- Line: 232; upvalues: u11 (val), u3 (ref)
                        local v1 = nil
                        local v2 = nil

                        for i, j in u11, v1, v2 do
                            u3 = i

                            repeat
                                j = j(true)
                            until j == nil
                        end
                    end
                )
                v3 = result

                if not ReactFeatureFlags.keepSyncQueueOnError or success then
                    u71 = nil
                end
            end

            setCurrentUpdateLanePriority(v1)

            u73 = false

            if not v2 then
                if u71 ~= nil then
                    u71 = Array.slice(u71, u3 + 1)
                end

                unstable_scheduleCallback(unstable_ImmediatePriority, flushSyncCallbackQueue)
                error(v3)
            end
        end

        return true
    end

    return false
end

return {
    ImmediatePriority = ImmediatePriority,
    UserBlockingPriority = UserBlockingPriority,
    NormalPriority = NormalPriority,
    LowPriority = LowPriority,
    IdlePriority = IdlePriority,
    NoPriority = NoPriority,
    getCurrentPriorityLevel = function()
        -- Line: 122
        -- upvalues: unstable_getCurrentPriorityLevel (val), unstable_ImmediatePriority (val), ImmediatePriority (val)
        -- upvalues: unstable_UserBlockingPriority (val), UserBlockingPriority (val), unstable_NormalPriority (val)
        -- upvalues: NormalPriority (val), unstable_LowPriority (val), LowPriority (val), unstable_IdlePriority (val)
        -- upvalues: IdlePriority (val), invariant (val), NoPriority (val)
        local v1 = unstable_getCurrentPriorityLevel()

        if v1 == unstable_ImmediatePriority then
            return ImmediatePriority
        end

        if v1 == unstable_UserBlockingPriority then
            return UserBlockingPriority
        end

        if v1 == unstable_NormalPriority then
            return NormalPriority
        end

        if v1 == unstable_LowPriority then
            return LowPriority
        end

        if v1 == unstable_IdlePriority then
            return IdlePriority
        end

        invariant(false, "Unknown priority level.")

        return NoPriority
    end,
    flushSyncCallbackQueue = flushSyncCallbackQueue,
    runWithPriority = runWithPriority,
    scheduleCallback = function(a1, a2, a3) -- Line: 168; upvalues: unstable_scheduleCallback (val); types: a2: function, a3: table?
        return unstable_scheduleCallback(reactPriorityToSchedulerPriority(a1), a2, a3)
    end,
    scheduleSyncCallback = function(a1)
        -- Line: 177
        -- upvalues: u71 (ref), u72 (ref), unstable_scheduleCallback (val), unstable_ImmediatePriority (val), u66 (ref)
        -- upvalues: u67 (val)
        -- types: a1: function
        if u71 ~= nil then
            table.insert(u71, a1)
        else
            u71 = {a1}
            u72 = unstable_scheduleCallback(unstable_ImmediatePriority, u66)
        end

        return u67
    end,
    cancelCallback = function(a1) -- Line: 196; upvalues: u67 (val), unstable_cancelCallback (val)
        if a1 ~= u67 then
            unstable_cancelCallback(a1)
        end
    end,
    now = function() -- Line: 118; upvalues: unstable_now (val), u77 (val)
        return unstable_now() - u77
    end,
    requestPaint = v3,
    shouldYield = unstable_shouldYield,
}