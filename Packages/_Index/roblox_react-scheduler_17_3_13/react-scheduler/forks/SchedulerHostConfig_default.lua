-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-scheduler@17.3.13"]["react-scheduler"].forks["SchedulerHostConfig.default"]
-- Decompile time: 35.40 ms

local performWorkUntilDeadline
local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Object = LuauPolyfill.Object
local Shared = require(Parent.Shared)
local console = Shared.console
local errorToString = Shared.errorToString
local describeError = Shared.describeError
local v1 = require(Parent.SafeFlags)

local function v2() -- Line: 22
    return os.clock() * 1000
end

local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout
local u24 = false
local u25 = nil
local None = Object.None
local v3 = v1.createGetFInt("ReactSchedulerYieldInterval2", 15)
local u36 = v1.createGetFInt("ReactSchedulerDesiredFrameRate", 60)()
local u41 = v1.createGetFInt("ReactSchedulerMinFrameRate", 30)()
local u45 = v1.createGetFFlag("ReactSchedulerEnableDeferredWork")()
local u49 = v1.createGetFFlag("ReactSchedulerSetFrameMarkerOnHeartbeatEnd")()
local u53 = v1.createGetFFlag("ReactSchedulerSetTargetMsByHeartbeatDelta")()
local u58 = v1.createGetFInt("ReactSchedulerNumberOfLookbackFrames", 1)()
local u62 = v1.createGetFFlag("ReactSchedulerLookbackUseRingBuffer")()
local u63 = false
local u64 = 0
local u65 = 1000 / u36
local u66 = 1000 / u41
local u67 = u65
local u68 = u67
local u110 = nil
local u74 = if not u62 then nil else table.create(u58)
local u75 = 1

local function resetFrameBudgets()
    -- Line: 71
    -- upvalues: u65 (ref), u36 (ref), u66 (ref), u41 (ref), u67 (ref), u68 (ref)
    u65 = 1000 / u36
    u66 = 1000 / u41
    u67 = u65
    u68 = u67
end

local function createHeartbeatConnection()
    -- Line: 78
    -- upvalues: u110 (ref), u58 (ref), u62 (ref), u74 (val), u75 (ref), u68 (ref), u67 (ref), u65 (ref), u66 (ref)
    if u110 then
        u110:Disconnect()
    end

    u110 = (game:GetService("RunService")).Heartbeat:Connect(function(a1)
        -- Line: 83
        -- upvalues: u58 (upval), u62 (upval), u74 (upval), u75 (upval), u68 (upval), u67 (upval), u65 (upval)
        -- upvalues: u66 (upval)
        -- types: a1: number
        local v1

        if not (u58 > 1) then
            u67 = math.clamp(a1 * 1000, u65, u66)
            return
        end

        if not u62 then
            v1 = u58
            u68 = (u68 * (v1 - 1) + a1 * 1000) / v1
        else
            u74[u75] = a1 * 1000
            u75 = u75 % u58 + 1
            v1 = 0
            local v2 = u58

            for i = 1, v2 do
                if u74[i] == nil then
                    v2 = i - 1
                    break
                end

                v1 = v1 + u74[i]
            end

            u68 = v1 / v2
        end

        u67 = math.clamp(u68, u65, u66)
    end)
end

if u53 then
    if u110 then
        u110:Disconnect()
    end

    u110 = (game:GetService("RunService")).Heartbeat:Connect(function(a1)
        -- Line: 83
        -- upvalues: u58 (ref), u62 (ref), u74 (val), u75 (ref), u68 (ref), u67 (ref), u65 (ref), u66 (ref)
        -- types: a1: number
        local v1

        if not (u58 > 1) then
            u67 = math.clamp(a1 * 1000, u65, u66)
            return
        end

        if not u62 then
            v1 = u58
            u68 = (u68 * (v1 - 1) + a1 * 1000) / v1
        else
            u74[u75] = a1 * 1000
            u75 = u75 % u58 + 1
            v1 = 0
            local v2 = u58

            for i = 1, v2 do
                if u74[i] == nil then
                    v2 = i - 1
                    break
                end

                v1 = v1 + u74[i]
            end

            u68 = v1 / v2
        end

        u67 = math.clamp(u68, u65, u66)
    end)
end

local function setFrameMarker() -- Line: 125; upvalues: u64 (ref)
    u64 = os.clock() * 1000
end

local u119 = v3()
local u120 = 0

local function doesBudgetRemain() -- Line: 198; upvalues: u64 (ref), u67 (ref), u119 (ref)
    local v1 = os.clock() * 1000 - u64
    local v2 = u67 - v1

    return u119 < v2
end

function performWorkUntilDeadline()
    -- Line: 229
    -- upvalues: u25 (ref), u120 (ref), u119 (ref), u45 (ref), u49 (ref), u63 (ref), u64 (ref), u67 (ref), u24 (ref)
    -- upvalues: performWorkUntilDeadline (ref), setFrameMarker (val), ReactGlobals (val), describeError (val)
    -- upvalues: errorToString (val)
    local v1, v2

    if u25 == nil then
        u24 = false
        return
    end

    local u3 = os.clock() * 1000
    u120 = u3 + u119
    local u23 = true

    if u45 and not u49 and not u63 then
        u64 = u3
    end

    if u49 and u63 then
        v2 = os.clock() * 1000 - u64
        local v3 = u67 - v2

        if not (u119 < v3) then
            u23 = false
        end
    end

    local function doWork()
        -- Line: 259
        -- upvalues: u25 (upval), u23 (ref), u3 (val), u24 (upval), u45 (upval), u64 (upval), u67 (upval), u119 (upval)
        -- upvalues: u63 (upval), performWorkUntilDeadline (upval), u49 (upval), setFrameMarker (upval)
        if not u25(u23, u3) then
            u24 = false
            u25 = nil
        elseif not u45 then
            task.delay(0, performWorkUntilDeadline)
        else
            local v1 = os.clock() * 1000 - u64
            local v2 = u67 - v1

            if not (u119 < v2) then
                u63 = false
                task.delay(0, performWorkUntilDeadline)

                if u49 then
                    task.defer(setFrameMarker)
                end
            else
                u63 = true
                task.defer(performWorkUntilDeadline)
            end
        end

        return nil
    end

    if ReactGlobals.__YOLO__ then
        v2 = doWork()
        v1 = true
    else
        local success, result = xpcall(doWork, describeError)
        v1 = success
        v2 = result
    end

    if not v1 then
        task.delay(0, performWorkUntilDeadline)

        if u49 then
            task.defer(setFrameMarker)
        end

        error(errorToString(v2))
    end
end

local function wrapPerformWorkWithCoroutine(a1) -- Line: 320
    local u3 = coroutine.create(function() -- Line: 321; upvalues: a1 (val)
        local err, success

        while true do
            success, err = pcall((coroutine.wrap(a1)))
            coroutine.yield(success, err)
        end
    end)
    return function() -- Line: 331; upvalues: u3 (val)
        local v1, v2
        _, v1, v2 = coroutine.resume(u3)

        if not v1 then
            error(v2)
        end
    end
end

local u171 = performWorkUntilDeadline
local u174 = coroutine.create(function() -- Line: 321; upvalues: u171 (val)
    local err, success

    while true do
        success, err = pcall((coroutine.wrap(u171)))
        coroutine.yield(success, err)
    end
end)

function performWorkUntilDeadline() -- Line: 331; upvalues: u174 (val)
    local v1, v2
    _, v1, v2 = coroutine.resume(u174)

    if not v1 then
        error(v2)
    end
end

return {
    requestHostCallback = function(a1)
        -- Line: 341
        -- upvalues: u25 (ref), u24 (ref), performWorkUntilDeadline (ref), u49 (ref), setFrameMarker (val)
        u25 = a1

        if not u24 then
            u24 = true
            task.delay(0, performWorkUntilDeadline)

            if u49 then
                task.defer(setFrameMarker)
            end
        end
    end,
    cancelHostCallback = function() -- Line: 353; upvalues: u25 (ref)
        u25 = nil
    end,
    requestHostTimeout = function(a1, a2) -- Line: 357; upvalues: None (ref), setTimeout (val)
        None = setTimeout(
            function() -- Line: 358; upvalues: a1 (val)
                a1(os.clock() * 1000)
            end,
            a2
        )
    end,
    cancelHostTimeout = function() -- Line: 363; upvalues: clearTimeout (val), None (ref), Object (val)
        clearTimeout(None)

        None = Object.None
    end,
    shouldYieldToHost = function() -- Line: 206; upvalues: u120 (ref)
        local v1 = os.clock() * 1000
        return u120 <= v1
    end,
    requestPaint = function() -- Line: 211
    end,
    getCurrentTime = v2,
    forceFrameRate = function(a1) -- Line: 213; upvalues: console (val), u119 (ref)
        if not (a1 < 0) and not (a1 > 125) then
            if a1 > 0 then
                u119 = math.floor(1000 / a1)
                return
            end

            u119 = 5

            return
        end

        console.warn("forceFrameRate takes a positive int between 0 and 125, forcing frame rates higher than 125 fps is not supported")
    end,
    setSchedulerFlags = function(a1)
        -- Line: 147
        -- upvalues: u119 (ref), u36 (ref), u65 (ref), u66 (ref), u41 (ref), u67 (ref), u68 (ref), u45 (ref), u49 (ref)
        -- upvalues: u53 (ref), u110 (ref), u58 (ref), u62 (ref), u74 (val), u75 (ref)
        -- types: a1: table
        if a1.yieldInterval ~= nil then
            u119 = a1.yieldInterval
        end

        if a1.desiredFrameRate ~= nil then
            u36 = a1.desiredFrameRate
            u65 = 1000 / u36
            u66 = 1000 / u41
            u67 = u65
            u68 = u67
        end

        if a1.minimumFrameRate ~= nil then
            u41 = a1.minimumFrameRate
            u65 = 1000 / u36
            u66 = 1000 / u41
            u67 = u65
            u68 = u67
        end

        if a1.deferredWork ~= nil then
            u45 = a1.deferredWork
        end

        if a1.heartbeatFrameMarker ~= nil then
            u49 = a1.heartbeatFrameMarker
        end

        if a1.targetMsByHeartbeatDelta ~= nil then
            u53 = a1.targetMsByHeartbeatDelta

            if a1.targetMsByHeartbeatDelta then
                if u110 then
                    u110:Disconnect()
                end

                u110 = (game:GetService("RunService")).Heartbeat:Connect(function(a1)
                    -- Line: 83
                    -- upvalues: u58 (upval), u62 (upval), u74 (upval), u75 (upval), u68 (upval), u67 (upval)
                    -- upvalues: u65 (upval), u66 (upval)
                    -- types: a1: number
                    local v1

                    if not (u58 > 1) then
                        u67 = math.clamp(a1 * 1000, u65, u66)
                        return
                    end

                    if not u62 then
                        v1 = u58
                        u68 = (u68 * (v1 - 1) + a1 * 1000) / v1
                    else
                        u74[u75] = a1 * 1000
                        u75 = u75 % u58 + 1
                        v1 = 0
                        local v2 = u58

                        for i = 1, v2 do
                            if u74[i] == nil then
                                v2 = i - 1
                                break
                            end

                            v1 = v1 + u74[i]
                        end

                        u68 = v1 / v2
                    end

                    u67 = math.clamp(u68, u65, u66)
                end)
            elseif u110 then
                u110:Disconnect()

                u110 = nil
                u67 = u65
            end
        end

        if a1.numberOfLookbackFrames ~= nil then
            u58 = a1.numberOfLookbackFrames
        end

        if a1.lookbackUseRingBuffer ~= nil then
            u62 = a1.lookbackUseRingBuffer
        end
    end,
    getSchedulerFlags = function()
        -- Line: 185
        -- upvalues: u119 (ref), u36 (ref), u41 (ref), u45 (ref), u49 (ref), u53 (ref), u58 (ref), u62 (ref)
        return {
            yieldInterval = u119,
            desiredFrameRate = u36,
            minimumFrameRate = u41,
            deferredWork = u45,
            heartbeatFrameMarker = u49,
            targetMsByHeartbeatDelta = u53,
            numberOfLookbackFrames = u58,
            lookbackUseRingBuffer = u62,
        }
    end,
}