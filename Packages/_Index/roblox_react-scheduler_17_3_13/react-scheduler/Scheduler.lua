-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-scheduler@17.3.13"]["react-scheduler"].Scheduler
-- Decompile time: 59.91 ms

return function(a1) -- Line: 12
    local u92
    local Parent = script.Parent.Parent
    local ReactGlobals = require(Parent.ReactGlobals)
    local Shared = require(Parent.Shared)
    local describeError = Shared.describeError
    local ReactFeatureFlags = Shared.ReactFeatureFlags
    local v1 = require(script.Parent.SchedulerFeatureFlags)
    local enableSchedulerDebugging = v1.enableSchedulerDebugging
    local enableProfiling = v1.enableProfiling
    v1 = a1 or require(script.Parent.SchedulerHostConfig)
    local requestHostCallback = v1.requestHostCallback
    local requestHostTimeout = v1.requestHostTimeout
    local cancelHostTimeout = v1.cancelHostTimeout
    local shouldYieldToHost = v1.shouldYieldToHost
    local getCurrentTime = v1.getCurrentTime
    local forceFrameRate = v1.forceFrameRate
    local requestPaint = v1.requestPaint
    local setSchedulerFlags = v1.setSchedulerFlags
    local getSchedulerFlags = v1.getSchedulerFlags
    local u42 = require(script.Parent.NoYield)
    local u43 = nil
    local u44 = nil
    local u45 = nil

    local function v2(a1, a2) -- Line: 51; upvalues: u44 (ref); types: a1: table, a2: table
        local v1 = #a1 + 1
        a1[v1] = a2

        u44(a1, a2, v1)
    end

    local function v3(a1) -- Line: 58; types: a1: table
        return a1[1]
    end

    local function v4(a1) -- Line: 62; upvalues: u45 (ref); types: a1: table
        local v1 = a1[1]

        if v1 == nil then
            return nil
        end

        local v2 = a1[#a1]
        a1[#a1] = nil

        if v2 ~= v1 then
            a1[1] = v2
            u45(a1, v2, 1)
        end

        return v1
    end

    function u44(a1, a2, a3) -- Line: 78; upvalues: u43 (ref); types: a1: table, a2: table, a3: number
        local v1, v2

        while true do
            v1 = math.floor(a3 / 2)
            v2 = a1[v1]

            if v2 == nil or not (0 < (u43(v2, a2))) then
                break
            end

            a1[v1] = a2
            a1[a3] = v2
        end
    end

    function u45(a1, a2, a3) -- Line: 94; upvalues: u43 (ref); types: a1: table, a2: table, a3: number
        local v1, v2, v3, v4
        local v5 = #a1
        local v6, v7, v8 = a3, a1, a2

        while v6 < v5 do
            v1 = v6 * 2
            v2 = v7[v1]
            v3 = v1 + 1
            v4 = v7[v3]

            if v2 ~= nil and (u43(v2, v8)) < 0 then
                if v4 == nil or not ((u43(v4, v2)) < 0) then
                    v7[v6] = v2
                    v7[v1] = v8
                    v6 = v1
                else
                    v7[v6] = v4
                    v7[v3] = v8
                    v6 = v3
                end

                continue
            end

            if v4 ~= nil and (u43(v4, v8)) < 0 then
                v7[v6] = v4
                v7[v3] = v8
                v6 = v3
                continue
            end

            return
        end
    end

    function u43(a1, a2) -- Line: 124; types: a1: table, a2: table
        local v1 = a1.sortIndex - a2.sortIndex

        if v1 == 0 then
            return a1.id - a2.id
        end

        return v1
    end

    local SchedulerPriorities = require(script.Parent.SchedulerPriorities)
    local ImmediatePriority = SchedulerPriorities.ImmediatePriority
    local UserBlockingPriority = SchedulerPriorities.UserBlockingPriority
    local NormalPriority = SchedulerPriorities.NormalPriority
    local LowPriority = SchedulerPriorities.LowPriority
    local IdlePriority = SchedulerPriorities.IdlePriority
    local v5 = require(script.Parent.SchedulerProfiling)
    local markTaskRun = v5.markTaskRun
    local markTaskYield = v5.markTaskYield
    local markTaskCompleted = v5.markTaskCompleted
    local markTaskCanceled = v5.markTaskCanceled
    local markTaskErrored = v5.markTaskErrored
    local markSchedulerSuspended = v5.markSchedulerSuspended
    local markSchedulerUnsuspended = v5.markSchedulerUnsuspended
    local markTaskStart = v5.markTaskStart
    local stopLoggingProfilingEvents = v5.stopLoggingProfilingEvents
    local startLoggingProfilingEvents = v5.startLoggingProfilingEvents
    local u78 = {}
    local u79 = {}
    local u80 = 1
    local u81 = false
    local u82 = nil
    local u83 = NormalPriority
    local u84 = false
    local u85 = false
    local u86 = false
    local u88 = nil
    local u89 = nil

    local function advanceTimers(a1)
        -- Line: 191
        -- upvalues: u79 (val), u45 (ref), u78 (val), u44 (ref), enableProfiling (val), markTaskStart (val)
        local v1, v2
        local v3 = u79[1]
        local v4 = a1

        while v3 ~= nil do
            if v3.callback == nil then
                v1 = u79[1]

                if v1 ~= nil then
                    v2 = u79[#u79]
                    u79[#u79] = nil

                    if v2 ~= v1 then
                        u79[1] = v2
                        u45(u79, v2, 1)
                    end
                end

                v3 = u79[1]
            elseif not (v3.startTime <= v4) then
                return
            else
                v1 = u79[1]

                if v1 ~= nil then
                    v2 = u79[#u79]
                    u79[#u79] = nil

                    if v2 ~= v1 then
                        u79[1] = v2
                        u45(u79, v2, 1)
                    end
                end

                v3.sortIndex = v3.expirationTime
                v2 = #u78 + 1
                u78[v2] = v3

                u44(u78, v3, v2)

                if enableProfiling then
                    markTaskStart(v3, v4)

                    v3.isQueued = true
                end

                v3 = u79[1]
            end
        end
    end

    function u92(a1)
        -- Line: 217
        -- upvalues: u86 (ref), advanceTimers (val), u85 (ref), u78 (val), requestHostCallback (val), u88 (ref)
        -- upvalues: u79 (val), requestHostTimeout (val), u92 (ref)
        u86 = false
        advanceTimers(a1)

        if not u85 then
            if u78[1] ~= nil then
                u85 = true
                requestHostCallback(u88)

                return
            end

            local v1 = u79[1]

            if v1 ~= nil then
                requestHostTimeout(u92, v1.startTime - a1)
            end
        end
    end

    function u88(a1, a2)
        -- Line: 234
        -- upvalues: enableProfiling (val), markSchedulerUnsuspended (val), u85 (ref), u86 (ref)
        -- upvalues: cancelHostTimeout (val), u84 (ref), u83 (ref), ReactGlobals (val), u89 (ref), describeError (val)
        -- upvalues: u82 (ref), getCurrentTime (val), markTaskErrored (val), markSchedulerSuspended (val)
        local v1, v2

        if enableProfiling then
            markSchedulerUnsuspended(a2)
        end

        u85 = false

        if u86 then
            u86 = false
            cancelHostTimeout()
        end

        u84 = true
        local v3 = u83

        if ReactGlobals.__YOLO__ or not enableProfiling then
            v1 = true
            v2 = u89(a1, a2)
        else
            local success, result = xpcall(u89, describeError, a1, a2)
            v2 = result

            if not success and u82 ~= nil then
                local v4 = getCurrentTime()
                markTaskErrored(u82, v4)

                u82.isQueued = false
            end
        end

        u82 = nil
        u83 = v3
        u84 = false

        if enableProfiling then
            markSchedulerSuspended((getCurrentTime()))
        end

        if not v1 then
            error(v2)
        end

        return v2
    end

    function u89(a1, a2)
        -- Line: 291
        -- upvalues: ReactGlobals (val), ReactFeatureFlags (val), advanceTimers (val), u82 (ref), u78 (val)
        -- upvalues: enableSchedulerDebugging (val), u81 (ref), shouldYieldToHost (val), u83 (ref), markTaskRun (val)
        -- upvalues: u42 (val), getCurrentTime (val), markTaskYield (val), enableProfiling (val)
        -- upvalues: markTaskCompleted (val), u45 (ref), u79 (val), requestHostTimeout (val), u92 (ref)
        local callback, v1, v2, v3, v4, v5
        local __DEV__ = ReactGlobals.__DEV__ and ReactFeatureFlags.catchYieldingInDEV
        local v6 = a2

        advanceTimers(v6)

        u82 = u78[1]

        while u82 ~= nil do
            if enableSchedulerDebugging and u81 then
                break
            end

            if v6 < u82.expirationTime and (not v1 or shouldYieldToHost()) then
                break
            end

            callback = u82.callback

            if typeof(callback) ~= "function" then
                v3 = u78[1]

                if v3 ~= nil then
                    v4 = u78[#u78]
                    u78[#u78] = nil

                    if v4 ~= v3 then
                        u78[1] = v4
                        u45(u78, v4, 1)
                    end
                end
            else
                u82.callback = nil
                u83 = u82.priorityLevel
                v2 = u82.expirationTime <= v6

                markTaskRun(u82, v6)

                v3 = if not __DEV__ then callback(v2) else u42(callback, v2)
                v6 = getCurrentTime()

                if typeof(v3) ~= "function" then
                    if enableProfiling then
                        markTaskCompleted(u82, v6)

                        u82.isQueued = false
                    end

                    if u82 == u78[1] then
                        v2 = u78[1]

                        if v2 ~= nil then
                            v5 = u78[#u78]
                            u78[#u78] = nil

                            if v5 ~= v2 then
                                u78[1] = v5
                                u45(u78, v5, 1)
                            end
                        end
                    end
                else
                    u82.callback = v3
                    markTaskYield(u82, v6)
                end

                advanceTimers(v6)
            end

            u82 = u78[1]
        end

        if u82 ~= nil then
            return true
        end

        local v7 = u79[1]

        if v7 ~= nil then
            requestHostTimeout(u92, v7.startTime - v6)
        end

        return false
    end

    return {
        unstable_ImmediatePriority = ImmediatePriority,
        unstable_UserBlockingPriority = UserBlockingPriority,
        unstable_NormalPriority = NormalPriority,
        unstable_IdlePriority = IdlePriority,
        unstable_LowPriority = LowPriority,
        unstable_runWithPriority = function(a1, a2)
            -- Line: 358
            -- upvalues: ImmediatePriority (val), UserBlockingPriority (val), NormalPriority (val), LowPriority (val)
            -- upvalues: IdlePriority (val), u83 (ref), ReactGlobals (val), describeError (val)
            local v1, v2

            if a1 ~= ImmediatePriority
                and a1 ~= UserBlockingPriority
                and a1 ~= NormalPriority
                and a1 ~= LowPriority
                and a1 ~= IdlePriority then
                a1 = NormalPriority
            end

            local v3 = u83
            u83 = a1

            if ReactGlobals.__YOLO__ then
                v1 = true
                v2 = a2()
            else
                local success, result = xpcall(a2, describeError)
                v1 = success
                v2 = result
            end

            u83 = v3

            if not v1 then
                error(v2)
            end

            return v2
        end,
        unstable_next = function(a1)
            -- Line: 393
            -- upvalues: u83 (ref), ImmediatePriority (val), UserBlockingPriority (val), NormalPriority (val)
            -- upvalues: ReactGlobals (val), describeError (val)
            local v1, v2
            local v3 = if u83 == ImmediatePriority then
                NormalPriority
            else
                if u83 == UserBlockingPriority then
                    NormalPriority
                else
                    if u83 ~= NormalPriority then u83 else NormalPriority
            local v4 = u83
            u83 = v3

            if ReactGlobals.__YOLO__ then
                v1 = true
                v2 = a1()
            else
                local success, result = xpcall(a1, describeError)
                v1 = success
                v2 = result
            end

            u83 = v4

            if not v1 then
                error(v2)
            end

            return v2
        end,
        unstable_scheduleCallback = function(a1, a2, a3)
            -- Line: 457
            -- upvalues: getCurrentTime (val), ImmediatePriority (val), UserBlockingPriority (val), IdlePriority (val)
            -- upvalues: LowPriority (val), u80 (ref), enableProfiling (val), u79 (val), u44 (ref), u78 (val), u86 (ref)
            -- upvalues: cancelHostTimeout (val), requestHostTimeout (val), u92 (ref), markTaskStart (val), u85 (ref)
            -- upvalues: u84 (ref), requestHostCallback (val), u88 (ref)
            local v1, v2
            local v3 = getCurrentTime()

            if typeof(a3) ~= "table" then
                v1 = v3
            else
                local delay = a3.delay
                v1 = if typeof(delay) ~= "number" then
                    v3
                else
                    if not (delay > 0) then v3 else v3 + delay
            end

            local v4 = v1
                + (if a1 ~= ImmediatePriority then
                    if a1 ~= UserBlockingPriority then
                        if a1 ~= IdlePriority then
                            if a1 ~= LowPriority then 5000 else 10000
                        else
                            1073741823
                    else
                        250
                else
                    -1)
            local v5 = {
                sortIndex = -1,
                id = u80,
                callback = a2,
                priorityLevel = a1,
                startTime = v1,
                expirationTime = v4,
            }
            u80 = u80 + 1

            if enableProfiling then
                v5.isQueued = false
            end

            if v3 < v1 then
                v5.sortIndex = v1
                v2 = #u79 + 1
                u79[v2] = v5

                u44(u79, v5, v2)

                if #u78 == 0 and v5 == u79[1] then
                    if not u86 then
                        u86 = true
                    else
                        cancelHostTimeout()
                    end

                    requestHostTimeout(u92, v1 - v3)

                    return v5
                end

                return v5
            end

            v5.sortIndex = v4
            v2 = #u78 + 1
            u78[v2] = v5

            u44(u78, v5, v2)

            if enableProfiling then
                markTaskStart(v5, v3)

                v5.isQueued = true
            end

            if not u85 and not u84 then
                u85 = true
                requestHostCallback(u88)
            end

            return v5
        end,
        unstable_cancelCallback = function(a1) -- Line: 553; upvalues: enableProfiling (val), getCurrentTime (val), markTaskCanceled (val)
            if enableProfiling and a1.isQueued then
                markTaskCanceled(a1, (getCurrentTime()))

                a1.isQueued = false
            end

            a1.callback = nil
        end,
        unstable_wrapCallback = function(a1) -- Line: 429; upvalues: u83 (ref), ReactGlobals (val), describeError (val)
            local u1 = u83
            return function(...)
                -- Line: 432
                -- upvalues: u83 (upval), u1 (val), ReactGlobals (upval), a1 (val), describeError (upval)
                local v1, v2
                local v3 = u83
                u83 = u1

                if ReactGlobals.__YOLO__ then
                    v1 = true
                    v2 = a1(...)
                else
                    local success, result = xpcall(a1, describeError, ...)
                    v1 = success
                    v2 = result
                end

                u83 = v3

                if not v1 then
                    error(v2)
                end

                return v2
            end
        end,
        unstable_getCurrentPriorityLevel = function() -- Line: 568; upvalues: u83 (ref)
            return u83
        end,
        unstable_shouldYield = shouldYieldToHost,
        unstable_requestPaint = requestPaint,
        unstable_continueExecution = function() -- Line: 541; upvalues: u81 (ref), u85 (ref), u84 (ref), requestHostCallback (val), u88 (ref)
            u81 = false

            if not u85 and not u84 then
                u85 = true
                requestHostCallback(u88)
            end
        end,
        unstable_pauseExecution = function() -- Line: 537; upvalues: u81 (ref)
            u81 = true
        end,
        unstable_getFirstCallbackNode = function() -- Line: 549; upvalues: u78 (val)
            return u78[1]
        end,
        unstable_now = getCurrentTime,
        unstable_forceFrameRate = forceFrameRate,
        unstable_setSchedulerFlags = setSchedulerFlags,
        unstable_getSchedulerFlags = getSchedulerFlags,
        unstable_Profiling = if not enableProfiling then
            nil
        else
            {
                startLoggingProfilingEvents = startLoggingProfilingEvents,
                stopLoggingProfilingEvents = stopLoggingProfilingEvents,
            },
    }
end