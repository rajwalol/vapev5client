-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"]["ReactFiberHooks.new"]
-- Decompile time: 413.27 ms

local function unimplemented(a1) -- Line: 12; types: a1: string
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: " .. a1)
    error("FIXME (roblox): " .. a1 .. " is unimplemented")
end

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local Object = LuauPolyfill.Object
local __DEV__ = ReactGlobals.__DEV__
local createRef = require(Parent.React).createRef
local createBinding = require(Parent.React).createBinding
local console = require(Parent.Shared).console
local MemoValues = require(Parent.Shared).MemoValues

require(Parent.Shared)
require(script.Parent.ReactInternalTypes)

local ReactFiberLane = require(script.Parent.ReactFiberLane)
local ReactHookEffectTags = require(script.Parent.ReactHookEffectTags)
local ReactSharedInternals = require(Parent.Shared).ReactSharedInternals
local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local enableDebugTracing = ReactFeatureFlags.enableDebugTracing
local enableSchedulingProfiler = ReactFeatureFlags.enableSchedulingProfiler
local enableNewReconciler = ReactFeatureFlags.enableNewReconciler
local enableDoubleInvokingEffects = ReactFeatureFlags.enableDoubleInvokingEffects
local enableAllocationTrims = ReactFeatureFlags.enableAllocationTrims
local enableHookDoubleBuffering = ReactFeatureFlags.enableHookDoubleBuffering
local DebugTracingMode = require(script.Parent.ReactTypeOfMode).DebugTracingMode
local NoLane = ReactFiberLane.NoLane
local NoLanes = ReactFiberLane.NoLanes
local isSubsetOfLanes = ReactFiberLane.isSubsetOfLanes
local mergeLanes = ReactFiberLane.mergeLanes
local removeLanes = ReactFiberLane.removeLanes
local markRootEntangled = ReactFiberLane.markRootEntangled
local markRootMutableRead = ReactFiberLane.markRootMutableRead
local readContext = require(script.Parent["ReactFiberNewContext.new"]).readContext
local v1 = require(script.Parent.ReactFiberFlags)
local Update = v1.Update
local Passive = v1.Passive
local PassiveStatic = v1.PassiveStatic
local MountLayoutDev = v1.MountLayoutDev
local MountPassiveDev = v1.MountPassiveDev
local HasEffect = ReactHookEffectTags.HasEffect
local Layout = ReactHookEffectTags.Layout
local Passive_2 = ReactHookEffectTags.Passive
local v2 = require(script.Parent["ReactFiberWorkLoop.new"])
local warnIfNotCurrentlyActingUpdatesInDEV = v2.warnIfNotCurrentlyActingUpdatesInDEV
local scheduleUpdateOnFiber = v2.scheduleUpdateOnFiber
local warnIfNotScopedWithMatchingAct = v2.warnIfNotScopedWithMatchingAct
local requestEventTime = v2.requestEventTime
local requestUpdateLane = v2.requestUpdateLane
local markSkippedUpdateLanes = v2.markSkippedUpdateLanes
local getWorkInProgressRoot = v2.getWorkInProgressRoot
local warnIfNotCurrentlyActingEffectsInDEV = v2.warnIfNotCurrentlyActingEffectsInDEV
local invariant = require(Parent.Shared).invariant
local getComponentName = require(Parent.Shared).getComponentName

local function is(a1, a2) -- Line: 120
    local v1

    if a1 ~= a2 then
        v1 = false

        if a1 ~= a1 then
            v1 = a2 ~= a2
        end
    else
        v1 = true

        if a1 == 0 then
            v1 = true

            if 1 / a1 ~= 1 / a2 then
                v1 = false

                if a1 ~= a1 then
                    v1 = a2 ~= a2
                end
            end
        end
    end

    return v1
end

local markWorkInProgressReceivedUpdate = require(script.Parent["ReactFiberBeginWork.new"]).markWorkInProgressReceivedUpdate
local getIsHydrating = require(script.Parent["ReactFiberHydrationContext.new"]).getIsHydrating
local makeClientId = require(script.Parent.ReactFiberHostConfig).makeClientId
local v3 = require(script.Parent["ReactMutableSource.new"])
local warnAboutMultipleRenderersDEV = v3.warnAboutMultipleRenderersDEV
local getWorkInProgressVersion = v3.getWorkInProgressVersion
local setWorkInProgressVersion = v3.setWorkInProgressVersion
local markSourceAsDirty = v3.markSourceAsDirty
local logStateUpdateScheduled = require(script.Parent.DebugTracing).logStateUpdateScheduled
local markStateUpdateScheduled = require(script.Parent.SchedulingProfiler).markStateUpdateScheduled
local ReactCurrentDispatcher = ReactSharedInternals.ReactCurrentDispatcher
local u169 = require(Parent.SafeFlags).createGetFFlag("ReactCleanQueueOnUpdateBailout")()
local u173 = nil

if __DEV__ then
    u173 = {}
end

local u174 = {}
local u176 = NoLanes
local u177 = nil
local u178 = nil
local u179 = nil
local u180 = nil
local u181 = nil
local u182 = false
local u183 = false
local u184 = nil
local u185 = nil
local u186 = 0
local u348 = nil
local u364 = nil
local u380 = nil
local u396 = nil
local u191 = nil
local u192 = nil
local u193 = nil

local function getHighestIndex(a1) -- Line: 281; types: a1: table
    local v1 = 0

    for i, j in a1 do
        if v1 < i then
            v1 = i
        end
    end

    return v1
end

local function isArrayOrSparseArray(a1) -- Line: 291
    if type(a1) ~= "table" then
        return false
    end

    for i, j in a1 do
        if type(i) ~= "number" then
            return false
        end
    end

    return true
end

local function mountHookTypesDev() -- Line: 303; upvalues: __DEV__ (val), u184 (ref), u185 (ref)
    if __DEV__ then
        local v1 = u184

        if u185 == nil then
            u185 = {v1}
            return
        end

        table.insert(u185, v1)
    end
end

function updateHookTypesDev() -- Line: 316; upvalues: __DEV__ (val), u184 (ref), u185 (ref), u186 (ref)
    if __DEV__ then
        local v1 = u184

        if u185 ~= nil then
            u186 = u186 + 1

            if u185[u186] ~= v1 then
                warnOnHookMismatchInDev(v1)
            end
        end
    end
end

local function checkDepsAreArrayDev(a1) -- Line: 330; upvalues: __DEV__ (val), console (val), u184 (ref)
    if __DEV__ and a1 ~= nil then
        local v1

        if type(a1) == "table" then
            for i, j in a1 do
                if type(i) ~= "number" then
                    if true then
                        console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a1)))
                    end

                    return
                end
            end

            v1 = true
        else
            v1 = false
        end

        if not v1 then
            console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a1)))
        end
    end
end

function warnOnHookMismatchInDev(a1)
    -- Line: 345
    -- upvalues: __DEV__ (val), getComponentName (val), u177 (ref), u173 (ref), u185 (ref), u186 (ref), console (val)
    if __DEV__ then
        local v1 = getComponentName(u177.type) or "Component"

        if not u173[v1] then
            u173[v1] = true

            if u185 ~= nil then
                local v2, v3, v4
                local v5 = ""

                for i = 1, u186 do
                    v2 = u185[i]
                    v3 = if i ~= u186 then v2 else a1
                    v4 = (tostring(i)) .. ". " .. (v2 or "undefined")

                    while true do
                        if not ((string.len(v4)) < 30) then
                            break
                        end

                        v4 = v4 .. " "
                    end

                    v4 = v4 .. v3 .. "\n"
                    v5 = v5 .. v4
                end

                console.error("React has detected a change in the order of Hooks called by %s. This will lead to bugs and errors if not fixed. For more information, read the Rules of Hooks: https://reactjs.org/link/rules-of-hooks\n\n   Previous render            Next render\n   ------------------------------------------------------\n%s   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n", v1, v5)
            end
        end
    end
end

local function throwInvalidHookError() -- Line: 397; upvalues: Error (val)
    error(Error.new("Invalid hook call. Hooks can only be called inside of the body of a function component. This could happen for one of the following reasons:\n1. You might have mismatching versions of React and the renderer (such as React DOM)\n2. You might be breaking the Rules of Hooks\n3. You might have more than one copy of React in the same app\nSee https://reactjs.org/link/invalid-hook-call for tips about how to debug and fix this problem."))
end

local function areHookInputsEqual(a1, a2)
    -- Line: 412
    -- upvalues: __DEV__ (val), console (val), u184 (ref)
    -- types: a1: table, a2: table
    local v1, v2, v3

    if a2 == nil then
        if __DEV__ then
            console.error("%s received a final argument during this render, but not during the previous render. Even though the final argument is optional, its type cannot change between renders.", u184)
        end

        return false
    end

    local v4 = 0

    for i, j in a1 do
        if v4 < i then
            v4 = i
        end
    end

    local v5 = 0

    for k, n in a2 do
        if v5 < k then
            v5 = k
        end
    end

    if v4 ~= v5 then
        return false
    end

    local v6, v7 = a1, a2

    for m = 1, (math.min(v5, v4)) do
        v3 = v6[m]
        v1 = v7[m]

        if v3 ~= v1 then
            v2 = false

            if v3 ~= v3 then
                v2 = v1 ~= v1
            end
        else
            v2 = true

            if v3 == 0 then
                v2 = true

                if 1 / v3 ~= 1 / v1 then
                    v2 = false

                    if v3 ~= v3 then
                        v2 = v1 ~= v1
                    end
                end
            end
        end

        if not v2 then
            return false
        end
    end

    return true
end

function u174.bailoutHooks(a1, a2, a3)
    -- Line: 476
    -- upvalues: enableHookDoubleBuffering (val), __DEV__ (val), enableDoubleInvokingEffects (val)
    -- upvalues: MountPassiveDev (val), Passive (val), MountLayoutDev (val), Update (val), removeLanes (val)
    if enableHookDoubleBuffering and a1.updateQueue ~= nil then
        a1.updateQueue.alternate = nil
    end

    a2.updateQueue = a1.updateQueue

    if not __DEV__ or not enableDoubleInvokingEffects then
        a2.flags = bit32.band(a2.flags, (bit32.bnot((bit32.bor(Passive, Update)))))
    else
        a2.flags = bit32.band(a2.flags, (bit32.bnot((bit32.bor(MountPassiveDev, Passive, MountLayoutDev, Update)))))
    end

    a1.lanes = removeLanes(a1.lanes, a3)
end

local u215 = false

function u174.resetHooksAfterThrow()
    -- Line: 509
    -- upvalues: ReactCurrentDispatcher (val), u174 (val), u182 (ref), u177 (ref), u176 (ref), NoLanes (val), u178 (ref)
    -- upvalues: u179 (ref), enableHookDoubleBuffering (val), u180 (ref), u181 (ref), __DEV__ (val), u185 (ref)
    -- upvalues: u186 (ref), u184 (ref), u215 (ref), u183 (ref)
    ReactCurrentDispatcher.current = u174.ContextOnlyDispatcher

    if u182 then
        local queue
        local memoizedState = u177.memoizedState

        while memoizedState ~= nil do
            queue = memoizedState.queue

            if queue ~= nil then
                queue.pending = nil
            end

            memoizedState = memoizedState.next
        end

        u182 = false
    end

    u176 = NoLanes
    u177 = nil
    u178 = nil
    u179 = nil

    if enableHookDoubleBuffering then
        u180 = nil
        u181 = nil
    end

    if __DEV__ then
        u185 = nil
        u186 = 0
        u184 = nil
        u215 = false
    end

    u183 = false
end

local function mountWorkInProgressHook() -- Line: 558; upvalues: enableAllocationTrims (val), u179 (ref), u177 (ref)
    if not enableAllocationTrims then end

    local v1 = {}

    if u179 ~= nil then
        u179.next = v1
    else
        u177.memoizedState = v1
    end

    return v1
end

local function updateWorkInProgressHook()
    -- Line: 596
    -- upvalues: u178 (ref), u177 (ref), u179 (ref), Error (val), enableHookDoubleBuffering (val)
    -- upvalues: enableAllocationTrims (val)
    local memoizedState

    if u178 ~= nil then
        memoizedState = u178.next
    else
        local alternate = u177.alternate
        memoizedState = if alternate == nil then nil else alternate.memoizedState
    end

    local memoizedState_2 = if u179 ~= nil then u179.next else u177.memoizedState

    if memoizedState_2 == nil then
        local alternate_2

        if memoizedState == nil then
            error(Error.new("Rendered more hooks than during the previous render."))
        end

        u178 = memoizedState

        if enableHookDoubleBuffering then
            alternate_2 = u178.alternate

            if alternate_2 == nil then
                alternate_2 = {
                    memoizedState = u178.memoizedState,
                    baseState = u178.baseState,
                    baseQueue = u178.baseQueue,
                    queue = u178.queue,
                }
                alternate_2.alternate = u178
                u178.alternate = alternate_2
            else
                local memoizedState_3 = u178.memoizedState

                if memoizedState_3 ~= nil or alternate_2.memoizedState ~= nil then
                    alternate_2.memoizedState = memoizedState_3
                end

                local baseState = u178.baseState

                if baseState ~= nil or alternate_2.baseState ~= nil then
                    alternate_2.baseState = baseState
                end

                local baseQueue = u178.baseQueue

                if baseQueue ~= nil or alternate_2.baseQueue ~= nil then
                    alternate_2.baseQueue = baseQueue
                end

                local queue = u178.queue

                if queue ~= nil or alternate_2.queue ~= nil then
                    alternate_2.queue = queue
                end

                if alternate_2.next ~= nil then
                    alternate_2.next = nil
                end
            end
        elseif not enableAllocationTrims then
            alternate_2 = {
                memoizedState = u178.memoizedState,
                baseState = u178.baseState,
                baseQueue = u178.baseQueue,
                queue = u178.queue,
            }
        else
            local baseQueue_2 = u178.baseQueue
            alternate_2 = if baseQueue_2 ~= nil then
                {
                    memoizedState = u178.memoizedState,
                    baseState = u178.baseState,
                    baseQueue = baseQueue_2,
                    queue = u178.queue,
                }
            else
                {
                    memoizedState = u178.memoizedState,
                    baseState = u178.baseState,
                    queue = u178.queue,
                }
        end

        if u179 ~= nil then
            u179.next = alternate_2
            u179 = alternate_2
        else
            u179 = alternate_2
            u177.memoizedState = alternate_2
        end
    else
        local next = memoizedState_2.next
        u178 = memoizedState
    end

    return u179
end

function basicStateReducer(a1, a2) -- Line: 735
    if type(a2) == "function" then
        return a2(a1)
    end

    return a2
end

function mountReducer(a1, a2, a3)
    -- Line: 744
    -- upvalues: mountWorkInProgressHook (val), u177 (ref)
    -- types: a1: function, a3: function?
    local v1
    local v2 = mountWorkInProgressHook()
    v2.baseState = if a3 == nil then a2 else a3(a2)
    v2.memoizedState = v2.baseState
    local u14 = {lastRenderedReducer = a1, lastRenderedState = v1}
    v2.queue = u14
    local u16 = u177

    local function v3(a1, ...) -- Line: 771; upvalues: u16 (val), u14 (val)
        dispatchAction(u16, u14, a1, ...)
    end

    u14.dispatch = v3

    return v2.memoizedState, v3
end

function updateReducer(a1, a2, a3)
    -- Line: 781
    -- upvalues: updateWorkInProgressHook (val), u178 (ref), u176 (ref), u177 (ref), mergeLanes (val)
    -- upvalues: markSkippedUpdateLanes (val), NoLane (val), markWorkInProgressReceivedUpdate (val)
    -- types: a1: function, a3: function?
    local v1 = updateWorkInProgressHook()
    local queue = v1.queue

    assert(queue ~= nil, "Should have a queue. This is likely a bug in React. Please file an issue.")

    queue.lastRenderedReducer = a1
    local v2 = u178
    local baseQueue = v2.baseQueue
    local pending = queue.pending

    if pending ~= nil then
        if baseQueue ~= nil then
            local next = baseQueue.next
            baseQueue.next = pending.next
            pending.next = next
        end

        v2.baseQueue = pending
        queue.pending = nil
    end

    if baseQueue ~= nil then
        local lane, v3, v4, v5
        local next_2 = baseQueue.next
        local baseState = v2.baseState
        local v6 = nil
        local v7 = nil
        local next_3 = nil
        local next_4 = next_2

        repeat
            lane = next_4.lane

            if bit32.band(u176, lane) == lane then
                if next_3 ~= nil then
                    next_3.next = {
                        lane = NoLane,
                        action = next_4.action,
                        eagerReducer = next_4.eagerReducer,
                        eagerState = next_4.eagerState,
                    }
                    next_3 = next_3.next
                end

                baseState = if next_4.eagerReducer ~= v3 then
                    v3(baseState, next_4.action)
                else
                    next_4.eagerState
            else
                v5 = {
                    lane = lane,
                    action = next_4.action,
                    eagerReducer = next_4.eagerReducer,
                    eagerState = next_4.eagerState,
                }

                if next_3 ~= nil then
                    next_3.next = v5
                    next_3 = next_3.next
                else
                    v7 = v5
                    v6 = baseState
                end

                u177.lanes = mergeLanes(u177.lanes, lane)
                markSkippedUpdateLanes(lane)
            end

            next_4 = next_4.next
        until next_4 == nil or next_4 == next_2

        if next_3 ~= nil then
            next_3.next = v7
        else
            v6 = baseState
        end

        local memoizedState = v1.memoizedState

        if baseState ~= memoizedState then
            v4 = false

            if baseState ~= baseState then
                v4 = memoizedState ~= memoizedState
            end
        else
            v4 = true

            if baseState == 0 then
                v4 = true

                if 1 / baseState ~= 1 / memoizedState then
                    v4 = false

                    if baseState ~= baseState then
                        v4 = memoizedState ~= memoizedState
                    end
                end
            end
        end

        if not v4 then
            markWorkInProgressReceivedUpdate()
        end

        v1.memoizedState = baseState
        v1.baseState = v6
        v1.baseQueue = next_3
        queue.lastRenderedState = baseState
    end

    local dispatch = queue.dispatch

    return v1.memoizedState, dispatch
end

function rerenderReducer(a1, a2, a3)
    -- Line: 922
    -- upvalues: updateWorkInProgressHook (val), markWorkInProgressReceivedUpdate (val)
    -- types: a1: function, a3: function?
    local v1 = updateWorkInProgressHook()
    local queue = v1.queue

    assert(queue ~= nil, "Should have a queue. This is likely a bug in React. Please file an issue.")

    queue.lastRenderedReducer = a1
    local dispatch = queue.dispatch
    local pending = queue.pending
    local memoizedState = v1.memoizedState

    if pending ~= nil then
        local v2
        queue.pending = nil
        local next = pending.next
        local next_2 = next

        repeat
            memoizedState = a1(memoizedState, next_2.action)
            next_2 = next_2.next
        until next_2 == next

        local memoizedState_2 = v1.memoizedState

        if memoizedState ~= memoizedState_2 then
            v2 = false

            if memoizedState ~= memoizedState then
                v2 = memoizedState_2 ~= memoizedState_2
            end
        else
            v2 = true

            if memoizedState == 0 then
                v2 = true

                if 1 / memoizedState ~= 1 / memoizedState_2 then
                    v2 = false

                    if memoizedState ~= memoizedState then
                        v2 = memoizedState_2 ~= memoizedState_2
                    end
                end
            end
        end

        if not v2 then
            markWorkInProgressReceivedUpdate()
        end

        v1.memoizedState = memoizedState

        if v1.baseQueue == nil then
            v1.baseState = memoizedState
        end

        queue.lastRenderedState = memoizedState
    end

    return memoizedState, dispatch
end

function readFromUnsubcribedMutableSource(a1, a2, a3)
    -- Line: 987
    -- upvalues: __DEV__ (val), warnAboutMultipleRenderersDEV (val), getWorkInProgressVersion (val)
    -- upvalues: isSubsetOfLanes (val), u176 (ref), setWorkInProgressVersion (val), console (val)
    -- upvalues: markSourceAsDirty (val), Error (val)
    local v1

    if __DEV__ then
        warnAboutMultipleRenderersDEV(a2)
    end

    local v2 = a2._getVersion(a2._source)
    local v3 = getWorkInProgressVersion(a2)

    if v3 ~= nil then
        v1 = v3 == v2
    elseif (isSubsetOfLanes(u176, a1.mutableReadLanes)) then
        setWorkInProgressVersion(a2, v2)
    end

    if not v1 then
        markSourceAsDirty(a2)
        error(Error.new("Cannot read from mutable source during the current render without tearing. This is a bug in React. Please file an issue."))

        return
    end

    v3 = a3(a2._source)

    if __DEV__ and type(v3) == "function" then
        console.error("Mutable source should not return a function as the snapshot value. Functions may close over mutable values and cause tearing.")
    end

    return v3
end

function useMutableSource(a1, a2, a3, a4)
    -- Line: 1070
    -- upvalues: getWorkInProgressRoot (val), invariant (val), ReactCurrentDispatcher (val), u179 (ref), u177 (ref)
    -- upvalues: __DEV__ (val), console (val), requestUpdateLane (val), markRootMutableRead (val)
    -- upvalues: markRootEntangled (val)
    -- types: a1: table
    local u124, u133
    local u5 = getWorkInProgressRoot()

    invariant(u5 ~= nil, "Expected a work-in-progress root. This is a bug in React. Please file an issue.")

    local _getVersion = a2._getVersion
    local u17 = _getVersion(a2._source)
    local current = ReactCurrentDispatcher.current

    assert(current ~= nil, "dispatcher was nil, this is a bug in React")

    local v1, u35 = current.useState(function() -- Line: 1095; upvalues: u5 (val), a2 (val), a3 (val)
        return readFromUnsubcribedMutableSource(u5, a2, a3)
    end)
    local u166 = v1
    v1 = u179
    local memoizedState = a1.memoizedState

    if memoizedState.refs == nil then
        error((tostring((debug.traceback()))))
    end

    local refs = memoizedState.refs
    local getSnapshot = refs.getSnapshot
    local source = memoizedState.source
    local subscribe = memoizedState.subscribe
    local u53 = u177
    local v2 = {refs = refs, source = a2, subscribe = a4}
    a1.memoizedState = v2
    local v3 = {a3, a2, a4}

    current.useEffect(
        function()
            -- Line: 1124
            -- upvalues: refs (val), a3 (val), u35 (ref), _getVersion (val), a2 (val), u17 (val), __DEV__ (upval)
            -- upvalues: console (upval), u166 (ref), requestUpdateLane (upval), u53 (val), markRootMutableRead (upval)
            -- upvalues: u5 (val), markRootEntangled (upval)
            local v1
            refs.getSnapshot = a3
            refs.setSnapshot = u35
            local v2 = _getVersion(a2._source)
            local v3 = u17

            if v3 ~= v2 then
                v1 = false

                if v3 ~= v3 then
                    v1 = v2 ~= v2
                end
            else
                v1 = true

                if v3 == 0 then
                    v1 = true

                    if 1 / v3 ~= 1 / v2 then
                        v1 = false

                        if v3 ~= v3 then
                            v1 = v2 ~= v2
                        end
                    end
                end
            end

            if not v1 then
                v1 = a3(a2._source)

                if __DEV__ and type(v1) == "function" then
                    console.error("Mutable source should not return a function as the snapshot value. Functions may close over mutable values and cause tearing.")
                end

                local v4 = u166

                if v4 ~= v1 then
                    v3 = false

                    if v4 ~= v4 then
                        v3 = v1 ~= v1
                    end
                else
                    v3 = true

                    if v4 == 0 then
                        v3 = true

                        if 1 / v4 ~= 1 / v1 then
                            v3 = false

                            if v4 ~= v4 then
                                v3 = v1 ~= v1
                            end
                        end
                    end
                end

                if not v3 then
                    u35(v1)

                    v3 = requestUpdateLane(u53)
                    markRootMutableRead(u5, v3)
                end

                markRootEntangled(u5, u5.mutableReadLanes)
            end
        end,
        v3
    )

    v3 = {a2, a4}
    current.useEffect(
        function()
            -- Line: 1162
            -- upvalues: refs (val), a2 (val), requestUpdateLane (upval), u53 (val), markRootMutableRead (upval)
            -- upvalues: u5 (val), a4 (val), __DEV__ (upval), console (upval)
            local v1 = a4(
                a2._source,
                function()
                    -- Line: 1163
                    -- upvalues: refs (upval), a2 (upval), requestUpdateLane (upval), u53 (upval)
                    -- upvalues: markRootMutableRead (upval), u5 (upval)
                    local getSnapshot = refs.getSnapshot
                    local setSnapshot = refs.setSnapshot
                    local success, err = pcall(function()
                        -- Line: 1168
                        -- upvalues: setSnapshot (val), getSnapshot (val), a2 (upval), requestUpdateLane (upval)
                        -- upvalues: u53 (upval), markRootMutableRead (upval), u5 (upval)
                        setSnapshot(getSnapshot(a2._source))

                        local v1 = requestUpdateLane(u53)
                        markRootMutableRead(u5, v1)
                    end)

                    if not success then
                        setSnapshot(function() -- Line: 1182; upvalues: err (val)
                            error(err)
                        end)
                    end
                end
            )

            if __DEV__ and type(v1) ~= "function" then
                console.error("Mutable source subscribe function must return an unsubscribe function.")
            end

            return v1
        end,
        v3
    )

    if getSnapshot ~= a3 then
        v2 = false

        if getSnapshot ~= getSnapshot then
            v2 = a3 ~= a3
        end
    else
        v2 = true

        if getSnapshot == 0 then
            v2 = true

            if 1 / getSnapshot ~= 1 / a3 then
                v2 = false

                if getSnapshot ~= getSnapshot then
                    v2 = a3 ~= a3
                end
            end
        end
    end

    if not v2 then
        u124 = {}
        u124.lastRenderedReducer = basicStateReducer
        u124.lastRenderedState = u166
        u133 = u177

        function u35(...) -- Line: 1231; upvalues: u133 (val), u124 (val)
            dispatchAction(u133, u124, ...)
        end

        u124.dispatch = u35
        v1.queue = u124
        v1.baseQueue = nil
        u166 = readFromUnsubcribedMutableSource(u5, a2, a3)
        v1.baseState = u166
        v1.memoizedState = v1.baseState
    else
        if source ~= a2 then
            v2 = false

            if source ~= source then
                v2 = a2 ~= a2
            end
        else
            v2 = true

            if source == 0 then
                v2 = true

                if 1 / source ~= 1 / a2 then
                    v2 = false

                    if source ~= source then
                        v2 = a2 ~= a2
                    end
                end
            end
        end

        if not v2 then
            u124 = {}
            u124.lastRenderedReducer = basicStateReducer
            u124.lastRenderedState = u166
            u133 = u177

            function u35(...) -- Line: 1231; upvalues: u133 (val), u124 (val)
                dispatchAction(u133, u124, ...)
            end

            u124.dispatch = u35
            v1.queue = u124
            v1.baseQueue = nil
            u166 = readFromUnsubcribedMutableSource(u5, a2, a3)
            v1.baseState = u166
            v1.memoizedState = v1.baseState
        else
            if subscribe ~= a4 then
                v2 = false

                if subscribe ~= subscribe then
                    v2 = a4 ~= a4
                end
            else
                v2 = true

                if subscribe == 0 then
                    v2 = true

                    if 1 / subscribe ~= 1 / a4 then
                        v2 = false

                        if subscribe ~= subscribe then
                            v2 = a4 ~= a4
                        end
                    end
                end
            end

            if not v2 then
                u124 = {}
                u124.lastRenderedReducer = basicStateReducer
                u124.lastRenderedState = u166
                u133 = u177

                function u35(...) -- Line: 1231; upvalues: u133 (val), u124 (val)
                    dispatchAction(u133, u124, ...)
                end

                u124.dispatch = u35
                v1.queue = u124
                v1.baseQueue = nil
                u166 = readFromUnsubcribedMutableSource(u5, a2, a3)
                v1.baseState = u166
                v1.memoizedState = v1.baseState
            end
        end
    end

    return u166
end

function mountMutableSource(a1, a2, a3) -- Line: 1245; upvalues: mountWorkInProgressHook (val)
    local v1 = mountWorkInProgressHook()
    v1.memoizedState = {refs = {getSnapshot = a2}, source = a1, subscribe = a3}

    return useMutableSource(v1, a1, a2, a3)
end

function updateMutableSource(a1, a2, a3) -- Line: 1268; upvalues: updateWorkInProgressHook (val)
    return useMutableSource(updateWorkInProgressHook(), a1, a2, a3)
end

function mountState(a1) -- Line: 1283; upvalues: mountWorkInProgressHook (val), u177 (ref)
    local v1 = mountWorkInProgressHook()

    if type(a1) == "function" then
        a1 = a1()
    end

    v1.baseState = a1
    v1.memoizedState = v1.baseState
    local u13 = {lastRenderedState = a1}
    u13.lastRenderedReducer = basicStateReducer
    v1.queue = u13
    local u15 = u177

    local function v2(a1, ...) -- Line: 1305; upvalues: u15 (val), u13 (val)
        dispatchAction(u15, u13, a1, ...)
    end

    u13.dispatch = v2

    return v1.memoizedState, v2
end

function updateState(a1) -- Line: 1314
    return updateReducer(basicStateReducer, a1)
end

function rerenderState(a1) -- Line: 1318
    return rerenderReducer(basicStateReducer, a1)
end

local function reuseFunctionComponentUpdateQueue() -- Line: 1322; upvalues: u177 (ref), u181 (ref), u180 (ref)
    local alternate = u177.alternate
    local updateQueue = if alternate == nil then nil else alternate.updateQueue
    local alternate_2 = if updateQueue == nil then nil else updateQueue.alternate

    if alternate_2 ~= nil then
        local lastEffect = alternate_2.lastEffect
        u181 = lastEffect
        u180 = if lastEffect == nil then nil else lastEffect.next
        alternate_2.lastEffect = nil

        return alternate_2
    end

    u180 = nil
    u181 = nil

    if updateQueue == nil then
        return {}
    end

    local v1 = {alternate = updateQueue}
    updateQueue.alternate = v1

    return v1
end

local function pushEffect(a1, a2, a3, a4)
    -- Line: 1354
    -- upvalues: enableHookDoubleBuffering (val), u177 (ref), reuseFunctionComponentUpdateQueue (val), u180 (ref)
    -- upvalues: u181 (ref)
    local v1

    if not enableHookDoubleBuffering then
        local v2 = {tag = a1, create = a2, destroy = a3, deps = a4}
        local updateQueue_2 = u177.updateQueue

        if updateQueue_2 == nil then
            v1 = {}
            u177.updateQueue = v1
            v2.next = v2
            v1.lastEffect = v2

            return v2
        end

        local lastEffect_2 = updateQueue_2.lastEffect

        if lastEffect_2 == nil then
            updateQueue_2.lastEffect = v2
            v2.next = v2

            return v2
        end

        local next_2 = lastEffect_2.next
        lastEffect_2.next = v2
        v2.next = next_2
        updateQueue_2.lastEffect = v2

        return v2
    end

    local updateQueue = u177.updateQueue

    if updateQueue == nil then
        updateQueue = reuseFunctionComponentUpdateQueue()
        u177.updateQueue = updateQueue
    end

    v1 = u180

    if v1 == nil then
        v1 = {tag = a1, create = a2, destroy = a3, deps = a4}
    else
        u180 = if v1 ~= u181 then v1.next else nil
        v1.tag = a1
        v1.create = a2

        if a3 ~= nil or v1.destroy ~= nil then
            v1.destroy = a3
        end

        v1.deps = a4
    end

    local lastEffect = updateQueue.lastEffect

    if lastEffect ~= nil then
        v1.next = lastEffect.next
        lastEffect.next = v1
    else
        v1.next = v1
    end

    updateQueue.lastEffect = v1

    return v1
end

function mountBinding(a1)
    -- Line: 1428
    -- upvalues: mountWorkInProgressHook (val), createBinding (val), enableAllocationTrims (val)
    local v1 = mountWorkInProgressHook()
    local v2, v3 = createBinding(a1)

    if not enableAllocationTrims then
        v1.memoizedState = {v2, v3}
        return v2, v3
    end

    v1.memoizedState = v2
    v1.baseState = v3

    return v2, v3
end

function updateBinding(a1) -- Line: 1444; upvalues: updateWorkInProgressHook (val), enableAllocationTrims (val)
    local v1 = updateWorkInProgressHook()

    if enableAllocationTrims then
        return v1.memoizedState, v1.baseState
    end

    return unpack(v1.memoizedState)
end

function mountRef(a1) -- Line: 1452; upvalues: mountWorkInProgressHook (val), createRef (val)
    local v1 = mountWorkInProgressHook()
    local v2 = createRef()
    v2.current = a1
    v1.memoizedState = v2

    return v2
end

function updateRef(a1) -- Line: 1464; upvalues: updateWorkInProgressHook (val)
    return updateWorkInProgressHook().memoizedState
end

local function mountEffectImpl(a1, a2, a3, a4)
    -- Line: 1469
    -- upvalues: mountWorkInProgressHook (val), u177 (ref), pushEffect (val), HasEffect (val)
    local v1 = mountWorkInProgressHook()
    u177.flags = bit32.bor(u177.flags, a1)
    v1.memoizedState = pushEffect(bit32.bor(HasEffect, a2), a3, nil, a4)
end

function updateEffectImpl(a1, a2, a3, a4)
    -- Line: 1481
    -- upvalues: updateWorkInProgressHook (val), u178 (ref), areHookInputsEqual (val), pushEffect (val), u177 (ref)
    -- upvalues: HasEffect (val)
    -- types: a4: table?
    local v1 = updateWorkInProgressHook()
    local destroy = nil

    if u178 ~= nil then
        local memoizedState = u178.memoizedState
        destroy = memoizedState.destroy

        if a4 ~= nil and areHookInputsEqual(a4, memoizedState.deps) then
            v1.memoizedState = pushEffect(a2, a3, destroy, a4)
            return
        end
    end

    u177.flags = bit32.bor(u177.flags, a1)
    v1.memoizedState = pushEffect(bit32.bor(HasEffect, a2), a3, destroy, a4)
end

local function mountEffect(a1, a2)
    -- Line: 1507
    -- upvalues: __DEV__ (val), ReactGlobals (val), warnIfNotCurrentlyActingEffectsInDEV (val), u177 (ref)
    -- upvalues: enableDoubleInvokingEffects (val), MountPassiveDev (val), Passive (val), PassiveStatic (val)
    -- upvalues: Passive_2 (val), mountWorkInProgressHook (val), pushEffect (val), HasEffect (val)
    -- types: a1: function, a2: table?
    local v1, v2

    if __DEV__ then
        if type(_G.jest) ~= "nil" or ReactGlobals.__TESTEZ_RUNNING_TEST__ then
            warnIfNotCurrentlyActingEffectsInDEV(u177)
        end
    end

    if __DEV__ and enableDoubleInvokingEffects then
        v1 = bit32.bor(MountPassiveDev, Passive, PassiveStatic)
        v2 = mountWorkInProgressHook()
        u177.flags = bit32.bor(u177.flags, v1)
        v2.memoizedState = pushEffect(bit32.bor(HasEffect, Passive_2), a1, nil, a2)

        return
    end

    v1 = bit32.bor(Passive, PassiveStatic)
    v2 = mountWorkInProgressHook()
    u177.flags = bit32.bor(u177.flags, v1)
    v2.memoizedState = pushEffect(bit32.bor(HasEffect, Passive_2), a1, nil, a2)
end

local function updateEffect(a1, a2)
    -- Line: 1537
    -- upvalues: __DEV__ (val), ReactGlobals (val), warnIfNotCurrentlyActingEffectsInDEV (val), u177 (ref)
    -- upvalues: Passive (val), Passive_2 (val)
    -- types: a1: function, a2: table?
    if __DEV__ then
        if type(_G.jest) ~= "nil" or ReactGlobals.__TESTEZ_RUNNING_TEST__ then
            warnIfNotCurrentlyActingEffectsInDEV(u177)
        end
    end

    updateEffectImpl(Passive, Passive_2, a1, a2)
end

local function mountLayoutEffect(a1, a2)
    -- Line: 1552
    -- upvalues: __DEV__ (val), enableDoubleInvokingEffects (val), MountLayoutDev (val), Update (val), Layout (val)
    -- upvalues: mountWorkInProgressHook (val), u177 (ref), pushEffect (val), HasEffect (val)
    -- types: a1: function, a2: table?
    local v1

    if __DEV__ and enableDoubleInvokingEffects then
        local v2 = bit32.bor(MountLayoutDev, Update)
        v1 = mountWorkInProgressHook()
        u177.flags = bit32.bor(u177.flags, v2)
        v1.memoizedState = pushEffect(bit32.bor(HasEffect, Layout), a1, nil, a2)

        return
    end

    v1 = mountWorkInProgressHook()
    u177.flags = bit32.bor(u177.flags, Update)
    v1.memoizedState = pushEffect(bit32.bor(HasEffect, Layout), a1, nil, a2)
end

local function updateLayoutEffect(a1, a2)
    -- Line: 1569
    -- upvalues: Update (val), Layout (val)
    -- types: a1: function, a2: table?
    updateEffectImpl(Update, Layout, a1, a2)
end

function imperativeHandleEffect(a1, a2)
    -- Line: 1577
    -- upvalues: __DEV__ (val), Object (val), console (val), Array (val)
    -- types: a1: function
    if a2 ~= nil and type(a2) == "function" then
        a2((a1()))
        return function() -- Line: 1586; upvalues: a2 (val)
            return a2(nil)
        end
    end

    if a2 == nil then
        return nil
    end

    if __DEV__ then
        local v1 = false

        if getmetatable(a2) ~= nil then
            v1 = #Object.keys(a2) == 0
        end

        if not v1 then
            console.error("Expected useImperativeHandle() first argument to either be a ref callback or React.createRef() object. Instead received: %s.", "an object with keys {" .. (Array.join(Object.keys(a2), ", ")) .. "}")
        end
    end

    a2.current = a1()

    return function() -- Line: 1611; upvalues: a2 (val)
        a2.current = nil
    end
end

function mountImperativeHandle(a1, a2, a3)
    -- Line: 1620
    -- upvalues: __DEV__ (val), console (val), Array (val), enableDoubleInvokingEffects (val), mountEffectImpl (val)
    -- upvalues: MountLayoutDev (val), Update (val), Layout (val)
    -- types: a2: function, a3: table?
    if __DEV__ and type(a2) ~= "function" then
        console.error("Expected useImperativeHandle() second argument to be a function that creates a handle. Instead received: %s.", if a2 == nil then "nil" else type(a2))
    end

    local v1 = if a3 == nil then nil else Array.concat(
        a3,
        {a1}
    )

    if __DEV__ and enableDoubleInvokingEffects then
        return mountEffectImpl(
            bit32.bor(MountLayoutDev, Update),
            Layout,
            function() -- Line: 1643; upvalues: a2 (val), a1 (val)
                return imperativeHandleEffect(a2, a1)
            end,
            v1
        )
    end

    return mountEffectImpl(
        Update,
        Layout,
        function() -- Line: 1649; upvalues: a2 (val), a1 (val)
            return imperativeHandleEffect(a2, a1)
        end,
        v1
    )
end

function updateImperativeHandle(a1, a2, a3)
    -- Line: 1655
    -- upvalues: __DEV__ (val), console (val), Update (val), Layout (val)
    -- types: a2: function, a3: table?
    if __DEV__ and type(a2) ~= "function" then
        local v1 = "nil"

        if a2 then
            v1 = type(a2)
        end

        console.error("Expected useImperativeHandle() second argument to be a function that creates a handle. Instead received: %s.", v1)
    end

    if a3 ~= nil then
        table.insert(table.clone(a3), a1)
    end

    return updateEffectImpl(
        Update,
        Layout,
        function() -- Line: 1682; upvalues: a2 (val), a1 (val)
            return imperativeHandleEffect(a2, a1)
        end,
        nil
    )
end

function mountDebugValue(a1, a2) -- Line: 1687; types: a2: function?
end

local _mountDebugValue = mountDebugValue

function mountCallback(a1, a2)
    -- Line: 1698
    -- upvalues: mountWorkInProgressHook (val), enableAllocationTrims (val)
    -- types: a2: table?
    local v1 = mountWorkInProgressHook()

    if not enableAllocationTrims then
        v1.memoizedState = {a1, a2}
        return a1
    end

    v1.memoizedState = a1
    v1.baseState = a2

    return a1
end

function updateCallback(a1, a2)
    -- Line: 1711
    -- upvalues: updateWorkInProgressHook (val), enableAllocationTrims (val), areHookInputsEqual (val)
    -- types: a2: table?
    local v1 = updateWorkInProgressHook()

    if enableAllocationTrims then
        if a2 ~= nil and areHookInputsEqual(a2, v1.baseState) then
            return v1.memoizedState
        end

        v1.memoizedState = a1
        v1.baseState = a2

        return a1
    end

    local memoizedState = v1.memoizedState

    if memoizedState ~= nil and a2 ~= nil and areHookInputsEqual(a2, memoizedState[2]) then
        return memoizedState[1]
    end

    v1.memoizedState = {a1, a2}

    return a1
end

function mountMemo(a1, a2)
    -- Line: 1742
    -- upvalues: mountWorkInProgressHook (val), enableAllocationTrims (val), MemoValues (val)
    -- types: a1: function, a2: table?
    local v1
    local v2 = mountWorkInProgressHook()

    if not enableAllocationTrims then
        v1 = {a1()}
        v2.memoizedState = {v1, a2}

        return unpack(v1)
    end

    v1 = MemoValues.pack(a1())
    v2.memoizedState = v1
    v2.baseState = a2

    return MemoValues.unpack(v1)
end

function updateMemo(a1, a2)
    -- Line: 1761
    -- upvalues: updateWorkInProgressHook (val), enableAllocationTrims (val), areHookInputsEqual (val), MemoValues (val)
    -- types: a1: function, a2: table?
    local v1
    local v2 = updateWorkInProgressHook()

    if enableAllocationTrims then
        if a2 ~= nil and areHookInputsEqual(a2, v2.baseState) then
            return MemoValues.unpack(v2.memoizedState)
        end

        v1 = MemoValues.pack(a1())
        v2.memoizedState = v1
        v2.baseState = a2

        return MemoValues.unpack(v1)
    end

    local memoizedState = v2.memoizedState

    if memoizedState ~= nil and a2 ~= nil and areHookInputsEqual(a2, memoizedState[2]) then
        return unpack(memoizedState[1])
    end

    v1 = {a1()}
    v2.memoizedState = {v1, a2}

    return unpack(v1)
end

function u174.getIsUpdatingOpaqueValueInRenderPhaseInDEV() -- Line: 1925; upvalues: __DEV__ (val)
    if __DEV__ then
        return false
    end

    return nil
end

function mountOpaqueIdentifier()
    -- Line: 1947
    -- upvalues: __DEV__ (val), console (val), makeClientId (val), getIsHydrating (val)
    local v1 = nil

    if not __DEV__ then
        v1 = makeClientId
    else
        console.warn("!!! unimplemented: warnOnOpaqueIdentifierAccessInDEV")
    end

    if not getIsHydrating() then
        local v2 = v1()
        mountState(v2)

        return v2
    end

    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: ReactFiberHooks: getIsHydrating() true")
    error("FIXME (roblox): ReactFiberHooks: getIsHydrating() true is unimplemented")

    return nil
end

function updateOpaqueIdentifier() -- Line: 2014
    return (updateState(nil))
end

function rerenderOpaqueIdentifier() -- Line: 2019
    return (rerenderState(nil))
end

function dispatchAction(a1, a2, a3, ...)
    -- Line: 2024
    -- upvalues: __DEV__ (val), console (val), requestEventTime (val), requestUpdateLane (val), u177 (ref), u182 (ref)
    -- upvalues: u183 (ref), NoLanes (val), ReactCurrentDispatcher (val), u192 (ref), ReactFeatureFlags (val)
    -- upvalues: u169 (val), ReactGlobals (val), warnIfNotScopedWithMatchingAct (val)
    -- upvalues: warnIfNotCurrentlyActingUpdatesInDEV (val), scheduleUpdateOnFiber (val), enableDebugTracing (val)
    -- upvalues: DebugTracingMode (val), getComponentName (val), logStateUpdateScheduled (val)
    -- upvalues: enableSchedulingProfiler (val), markStateUpdateScheduled (val)
    -- types: a2: table
    local v1

    if __DEV__ then
        v1 = nil

        if (select("#", ...)) == 1 then
            v1 = select(1, ...)
        end

        if type(v1) == "function" then
            console.error("State updates from the useState() and useReducer() Hooks don't support the second callback argument. To execute a side effect after rendering, declare it in the component body with useEffect().")
        end
    end

    local v2 = requestEventTime()
    v1 = requestUpdateLane(a1)
    local v3 = {lane = v1, action = a3}
    local pending = a2.pending

    if pending ~= nil then
        v3.next = pending.next
        pending.next = v3
    else
        v3.next = v3
    end

    a2.pending = v3
    local alternate = a1.alternate

    if a1 == u177 then
        u182 = true
        u183 = true

        if __DEV__ and enableDebugTracing and bit32.band(a1.mode, DebugTracingMode) ~= 0 then
            logStateUpdateScheduled(getComponentName(a1.type) or "Unknown", v1, a3)
        end

        if enableSchedulingProfiler then
            markStateUpdateScheduled(a1, v1)
        end

        return
    end

    if alternate ~= nil and alternate == u177 then
        u182 = true
        u183 = true

        if __DEV__ and enableDebugTracing and bit32.band(a1.mode, DebugTracingMode) ~= 0 then
            logStateUpdateScheduled(getComponentName(a1.type) or "Unknown", v1, a3)
        end

        if enableSchedulingProfiler then
            markStateUpdateScheduled(a1, v1)
        end

        return
    end

    if a1.lanes == NoLanes then
        if alternate ~= nil and alternate.lanes ~= NoLanes then
            if __DEV__ then
                if type(_G.jest) ~= "nil" or ReactGlobals.__TESTEZ_RUNNING_TEST__ then
                    warnIfNotScopedWithMatchingAct(a1)
                    warnIfNotCurrentlyActingUpdatesInDEV(a1)
                end
            end

            scheduleUpdateOnFiber(a1, v1, v2)

            if __DEV__ and enableDebugTracing and bit32.band(a1.mode, DebugTracingMode) ~= 0 then
                logStateUpdateScheduled(getComponentName(a1.type) or "Unknown", v1, a3)
            end

            if enableSchedulingProfiler then
                markStateUpdateScheduled(a1, v1)
            end

            return
        end

        local lastRenderedReducer = a2.lastRenderedReducer

        if lastRenderedReducer ~= nil then
            local current = nil

            if __DEV__ then
                current = ReactCurrentDispatcher.current
                ReactCurrentDispatcher.current = u192
            end

            local lastRenderedState = a2.lastRenderedState
            local success, err = pcall(lastRenderedReducer, lastRenderedState, a3)

            if success then
                v3.eagerReducer = lastRenderedReducer
                v3.eagerState = err
            end

            if __DEV__ then
                ReactCurrentDispatcher.current = current
            end

            if not ReactFeatureFlags.fixEagerReducerError or success then
                local v4

                if err ~= lastRenderedState then
                    v4 = false

                    if err ~= err then
                        v4 = lastRenderedState ~= lastRenderedState
                    end
                else
                    v4 = true

                    if err == 0 then
                        v4 = true

                        if 1 / err ~= 1 / lastRenderedState then
                            v4 = false

                            if err ~= err then
                                v4 = lastRenderedState ~= lastRenderedState
                            end
                        end
                    end
                end

                if v4 then
                    if u169 then
                        if pending == nil then
                            a2.pending = nil
                            return
                        end

                        pending.next = v3.next
                        a2.pending = pending
                    end

                    return
                end
            end
        end
    end

    if __DEV__ then
        if type(_G.jest) ~= "nil" or ReactGlobals.__TESTEZ_RUNNING_TEST__ then
            warnIfNotScopedWithMatchingAct(a1)
            warnIfNotCurrentlyActingUpdatesInDEV(a1)
        end
    end

    scheduleUpdateOnFiber(a1, v1, v2)

    if __DEV__ and enableDebugTracing and bit32.band(a1.mode, DebugTracingMode) ~= 0 then
        logStateUpdateScheduled(getComponentName(a1.type) or "Unknown", v1, a3)
    end

    if enableSchedulingProfiler then
        markStateUpdateScheduled(a1, v1)
    end
end

local u296 = {
    readContext = readContext,
    useCallback = throwInvalidHookError,
    useContext = throwInvalidHookError,
    useEffect = throwInvalidHookError,
    useImperativeHandle = throwInvalidHookError,
    useLayoutEffect = throwInvalidHookError,
    useMemo = throwInvalidHookError,
    useReducer = throwInvalidHookError,
    useRef = throwInvalidHookError,
    useBinding = throwInvalidHookError,
    useState = throwInvalidHookError,
    useDebugValue = throwInvalidHookError,
    useMutableSource = throwInvalidHookError,
    useOpaqueIdentifier = throwInvalidHookError,
    unstable_isNewReconciler = enableNewReconciler,
}
u174.ContextOnlyDispatcher = u296
local u299 = {readContext = readContext}
u299.useCallback = mountCallback
u299.useContext = readContext
u299.useEffect = mountEffect
u299.useImperativeHandle = mountImperativeHandle
u299.useLayoutEffect = mountLayoutEffect
u299.useMemo = mountMemo
u299.useReducer = mountReducer
u299.useRef = mountRef
u299.useBinding = mountBinding
u299.useState = mountState
u299.useDebugValue = mountDebugValue
u299.useMutableSource = mountMutableSource
u299.useOpaqueIdentifier = mountOpaqueIdentifier
u299.unstable_isNewReconciler = enableNewReconciler
local u310 = {readContext = readContext}
u310.useCallback = updateCallback
u310.useContext = readContext
u310.useEffect = updateEffect
u310.useImperativeHandle = updateImperativeHandle
u310.useLayoutEffect = updateLayoutEffect
u310.useMemo = updateMemo
u310.useReducer = updateReducer
u310.useRef = updateRef
u310.useBinding = updateBinding
u310.useState = updateState
u310.useDebugValue = _mountDebugValue
u310.useMutableSource = updateMutableSource
u310.useOpaqueIdentifier = updateOpaqueIdentifier
u310.unstable_isNewReconciler = enableNewReconciler
local u320 = {readContext = readContext}
u320.useCallback = updateCallback
u320.useContext = readContext
u320.useEffect = updateEffect
u320.useImperativeHandle = updateImperativeHandle
u320.useLayoutEffect = updateLayoutEffect
u320.useMemo = updateMemo
u320.useReducer = rerenderReducer
u320.useRef = updateRef
u320.useBinding = updateBinding
u320.useState = rerenderState
u320.useDebugValue = _mountDebugValue
u320.useMutableSource = updateMutableSource
u320.useOpaqueIdentifier = rerenderOpaqueIdentifier
u320.unstable_isNewReconciler = enableNewReconciler

if __DEV__ then
    local function v4() -- Line: 2273; upvalues: console (val)
        console.error("Context can only be read while React is rendering. In classes, you can read it in the render method or getDerivedStateFromProps. In function components, you can read it directly in the function body, but not inside Hooks like useReducer() or useMemo().")
    end

    local function restoreDispatcherAndReturn(a1, a2, ...)
        -- Line: 2283
        -- upvalues: ReactCurrentDispatcher (val)
        -- types: a2: boolean
        ReactCurrentDispatcher.current = a1

        if not a2 then
            error((...))
        end

        return ...
    end

    local function v5() -- Line: 2291; upvalues: console (val)
        console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
    end

    u348 = {
        readContext = function(a1, a2) -- Line: 2301; upvalues: readContext (val)
            return readContext(a1, a2)
        end,
        useCallback = function(a1, a2)
            -- Line: 2307
            -- upvalues: u184 (ref), __DEV__ (val), u185 (ref), console (val)
            -- types: a2: table?
            local v1
            u184 = "useCallback"

            if __DEV__ then
                v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            if __DEV__ and a2 ~= nil then
                if type(a2) == "table" then
                    for i, j in a2 do
                        if type(i) ~= "number" then
                            if true then
                                console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a2)))
                            end

                            return mountCallback(a1, a2)
                        end
                    end

                    v1 = true
                else
                    v1 = false
                end

                if not v1 then
                    console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a2)))
                end
            end

            return mountCallback(a1, a2)
        end,
        useContext = function(a1, a2) -- Line: 2313; upvalues: u184 (ref), __DEV__ (val), u185 (ref), readContext (val)
            u184 = "useContext"

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return readContext(a1, a2)
        end,
        useEffect = function(a1, a2)
            -- Line: 2321
            -- upvalues: u184 (ref), __DEV__ (val), u185 (ref), console (val), mountEffect (val)
            -- types: a1: function, a2: table?
            local v1
            u184 = "useEffect"

            if __DEV__ then
                v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            if __DEV__ and a2 ~= nil then
                if type(a2) == "table" then
                    for i, j in a2 do
                        if type(i) ~= "number" then
                            if true then
                                console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a2)))
                            end

                            return mountEffect(a1, a2)
                        end
                    end

                    v1 = true
                else
                    v1 = false
                end

                if not v1 then
                    console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a2)))
                end
            end

            return mountEffect(a1, a2)
        end,
        useImperativeHandle = function(a1, a2, a3)
            -- Line: 2331
            -- upvalues: u184 (ref), __DEV__ (val), u185 (ref), console (val)
            -- types: a2: function, a3: table?
            local v1
            u184 = "useImperativeHandle"

            if __DEV__ then
                v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            if __DEV__ and a3 ~= nil then
                if type(a3) == "table" then
                    for i, j in a3 do
                        if type(i) ~= "number" then
                            if true then
                                console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a3)))
                            end

                            return mountImperativeHandle(a1, a2, a3)
                        end
                    end

                    v1 = true
                else
                    v1 = false
                end

                if not v1 then
                    console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a3)))
                end
            end

            return mountImperativeHandle(a1, a2, a3)
        end,
        useLayoutEffect = function(a1, a2)
            -- Line: 2341
            -- upvalues: u184 (ref), __DEV__ (val), u185 (ref), console (val), mountLayoutEffect (val)
            -- types: a1: function, a2: table?
            local v1
            u184 = "useLayoutEffect"

            if __DEV__ then
                v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            if __DEV__ and a2 ~= nil then
                if type(a2) == "table" then
                    for i, j in a2 do
                        if type(i) ~= "number" then
                            if true then
                                console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a2)))
                            end

                            return mountLayoutEffect(a1, a2)
                        end
                    end

                    v1 = true
                else
                    v1 = false
                end

                if not v1 then
                    console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a2)))
                end
            end

            return mountLayoutEffect(a1, a2)
        end,
        useMemo = function(a1, a2)
            -- Line: 2352
            -- upvalues: u184 (ref), __DEV__ (val), u185 (ref), console (val), ReactCurrentDispatcher (val), u191 (ref)
            -- upvalues: enableAllocationTrims (val), restoreDispatcherAndReturn (val)
            -- types: a1: function, a2: table?
            local current, v1, v2
            u184 = "useMemo"

            if __DEV__ then
                v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            if __DEV__ and a2 ~= nil then
                if type(a2) == "table" then
                    v2 = a2

                    for i, j in v2 do
                        if type(i) ~= "number" then
                            if true then
                                console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a2)))
                            end

                            current = ReactCurrentDispatcher.current
                            ReactCurrentDispatcher.current = u191

                            if enableAllocationTrims then
                                return restoreDispatcherAndReturn(current, pcall(mountMemo, a1, a2))
                            end

                            v2 = {(pcall(mountMemo, a1, a2))}
                            ReactCurrentDispatcher.current = current

                            if not v2[1] then
                                error(v2[2])
                            end

                            return unpack(v2, 2)
                        end
                    end

                    v1 = true
                else
                    v1 = false
                end

                if not v1 then
                    console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a2)))
                end
            end

            current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u191

            if enableAllocationTrims then
                return restoreDispatcherAndReturn(current, pcall(mountMemo, a1, a2))
            end

            v2 = {(pcall(mountMemo, a1, a2))}
            ReactCurrentDispatcher.current = current

            if not v2[1] then
                error(v2[2])
            end

            return unpack(v2, 2)
        end,
        useReducer = function(a1, a2, a3)
            -- Line: 2377
            -- upvalues: u184 (ref), __DEV__ (val), u185 (ref), ReactCurrentDispatcher (val), u191 (ref)
            -- types: a1: function, a3: function?
            u184 = "useReducer"

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u191
            local success, err, v2 = pcall(mountReducer, a1, a2, a3)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v2
        end,
        useRef = function(a1) -- Line: 2395; upvalues: u184 (ref), __DEV__ (val), u185 (ref)
            u184 = "useRef"

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountRef(a1)
        end,
        useBinding = function(a1) -- Line: 2401; upvalues: u184 (ref), __DEV__ (val), u185 (ref)
            u184 = "useBinding"

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountBinding(a1)
        end,
        useState = function(a1)
            -- Line: 2406
            -- upvalues: u184 (ref), __DEV__ (val), u185 (ref), ReactCurrentDispatcher (val), u191 (ref)
            u184 = "useState"

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u191
            local success, err, v2 = pcall(mountState, a1)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v2
        end,
        useDebugValue = function(a1, a2) -- Line: 2422; upvalues: u184 (ref), __DEV__ (val), u185 (ref); types: a2: function?
            u184 = "useDebugValue"

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountDebugValue(a1, a2)
        end,
        useMutableSource = function(a1, a2, a3) -- Line: 2437; upvalues: u184 (ref), __DEV__ (val), u185 (ref)
            u184 = "useMutableSource"

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountMutableSource(a1, a2, a3)
        end,
        useOpaqueIdentifier = function() -- Line: 2452; upvalues: u184 (ref), __DEV__ (val), u185 (ref)
            u184 = "useOpaqueIdentifier"

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountOpaqueIdentifier()
        end,
        unstable_isNewReconciler = enableNewReconciler,
    }
    u364 = {
        readContext = function(a1, a2) -- Line: 2462; upvalues: readContext (val)
            return readContext(a1, a2)
        end,
        useCallback = function(a1, a2) -- Line: 2468; upvalues: u184 (ref), __DEV__ (val), console (val); types: a2: table?
            u184 = "useCallback"
            updateHookTypesDev()

            if __DEV__ and a2 ~= nil then
                local v1

                if type(a2) == "table" then
                    for i, j in a2 do
                        if type(i) ~= "number" then
                            if true then
                                console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a2)))
                            end

                            return mountCallback(a1, a2)
                        end
                    end

                    v1 = true
                else
                    v1 = false
                end

                if not v1 then
                    console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", u184, (type(a2)))
                end
            end

            return mountCallback(a1, a2)
        end,
        useContext = function(a1, a2) -- Line: 2474; upvalues: u184 (ref), readContext (val)
            u184 = "useContext"
            updateHookTypesDev()

            return readContext(a1, a2)
        end,
        useEffect = function(a1, a2) -- Line: 2482; upvalues: u184 (ref), mountEffect (val); types: a1: function, a2: table?
            u184 = "useEffect"
            updateHookTypesDev()

            return mountEffect(a1, a2)
        end,
        useImperativeHandle = function(a1, a2, a3) -- Line: 2491; upvalues: u184 (ref); types: a2: function, a3: table?
            u184 = "useImperativeHandle"
            updateHookTypesDev()

            return mountImperativeHandle(a1, a2, a3)
        end,
        useLayoutEffect = function(a1, a2)
            -- Line: 2500
            -- upvalues: u184 (ref), mountLayoutEffect (val)
            -- types: a1: function, a2: table?
            u184 = "useLayoutEffect"
            updateHookTypesDev()

            return mountLayoutEffect(a1, a2)
        end,
        useMemo = function(a1, a2)
            -- Line: 2510
            -- upvalues: u184 (ref), ReactCurrentDispatcher (val), u191 (ref), enableAllocationTrims (val)
            -- upvalues: restoreDispatcherAndReturn (val)
            -- types: a1: function, a2: table?
            u184 = "useMemo"
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u191

            if enableAllocationTrims then
                return restoreDispatcherAndReturn(current, pcall(mountMemo, a1, a2))
            end

            local v1 = {(pcall(mountMemo, a1, a2))}
            ReactCurrentDispatcher.current = current

            if not v1[1] then
                error(v1[2])
            end

            return unpack(v1, 2)
        end,
        useReducer = function(a1, a2, a3)
            -- Line: 2533
            -- upvalues: u184 (ref), ReactCurrentDispatcher (val), u191 (ref)
            -- types: a1: function, a3: function?
            u184 = "useReducer"
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u191
            local success, err, v1 = pcall(mountReducer, a1, a2, a3)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v1
        end,
        useRef = function(a1) -- Line: 2551; upvalues: u184 (ref)
            u184 = "useRef"
            updateHookTypesDev()

            return mountRef(a1)
        end,
        useBinding = function(a1) -- Line: 2557; upvalues: u184 (ref)
            u184 = "useBinding"
            updateHookTypesDev()

            return mountBinding(a1)
        end,
        useState = function(a1) -- Line: 2562; upvalues: u184 (ref), ReactCurrentDispatcher (val), u191 (ref)
            u184 = "useState"
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u191
            local success, err, v1 = pcall(mountState, a1)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v1
        end,
        useDebugValue = function(a1, a2) -- Line: 2578; upvalues: u184 (ref); types: a2: function?
            u184 = "useDebugValue"
            updateHookTypesDev()

            return mountDebugValue(a1, a2)
        end,
        useMutableSource = function(a1, a2, a3) -- Line: 2593; upvalues: u184 (ref)
            u184 = "useMutableSource"
            updateHookTypesDev()

            return mountMutableSource(a1, a2, a3)
        end,
        useOpaqueIdentifier = function() -- Line: 2608; upvalues: u184 (ref)
            u184 = "useOpaqueIdentifier"
            updateHookTypesDev()

            return mountOpaqueIdentifier()
        end,
        unstable_isNewReconciler = enableNewReconciler,
    }
    u380 = {
        readContext = function(a1, a2) -- Line: 2618; upvalues: readContext (val)
            return readContext(a1, a2)
        end,
        useCallback = function(a1, a2) -- Line: 2624; upvalues: u184 (ref); types: a2: table?
            u184 = "useCallback"
            updateHookTypesDev()

            return updateCallback(a1, a2)
        end,
        useContext = function(a1, a2) -- Line: 2629; upvalues: u184 (ref), readContext (val)
            u184 = "useContext"
            updateHookTypesDev()

            return readContext(a1, a2)
        end,
        useEffect = function(a1, a2) -- Line: 2637; upvalues: u184 (ref), updateEffect (val); types: a1: function, a2: table?
            u184 = "useEffect"
            updateHookTypesDev()

            return updateEffect(a1, a2)
        end,
        useImperativeHandle = function(a1, a2, a3) -- Line: 2646; upvalues: u184 (ref); types: a2: function, a3: table?
            u184 = "useImperativeHandle"
            updateHookTypesDev()

            return updateImperativeHandle(a1, a2, a3)
        end,
        useLayoutEffect = function(a1, a2)
            -- Line: 2655
            -- upvalues: u184 (ref), updateLayoutEffect (val)
            -- types: a1: function, a2: table?
            u184 = "useLayoutEffect"
            updateHookTypesDev()

            return updateLayoutEffect(a1, a2)
        end,
        useMemo = function(a1, a2)
            -- Line: 2665
            -- upvalues: u184 (ref), ReactCurrentDispatcher (val), u192 (ref), enableAllocationTrims (val)
            -- upvalues: restoreDispatcherAndReturn (val)
            -- types: a1: function, a2: table?
            u184 = "useMemo"
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u192

            if enableAllocationTrims then
                return restoreDispatcherAndReturn(current, pcall(updateMemo, a1, a2))
            end

            local v1 = {(pcall(updateMemo, a1, a2))}
            ReactCurrentDispatcher.current = current

            if not v1[1] then
                error(v1[2])
            end

            return unpack(v1, 2)
        end,
        useReducer = function(a1, a2, a3)
            -- Line: 2688
            -- upvalues: u184 (ref), ReactCurrentDispatcher (val), u192 (ref)
            -- types: a1: function, a3: function?
            u184 = "useReducer"
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u192
            local success, err, v1 = pcall(updateReducer, a1, a2, a3)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v1
        end,
        useRef = function(a1) -- Line: 2706; upvalues: u184 (ref)
            u184 = "useRef"
            updateHookTypesDev()

            return updateRef(a1)
        end,
        useBinding = function(a1) -- Line: 2712; upvalues: u184 (ref)
            u184 = "useBinding"
            updateHookTypesDev()

            return updateBinding(a1)
        end,
        useState = function(a1) -- Line: 2717; upvalues: u184 (ref), ReactCurrentDispatcher (val), u192 (ref)
            u184 = "useState"
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u192
            local success, err, v1 = pcall(updateState, a1)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v1
        end,
        useDebugValue = function(a1, a2) -- Line: 2733; upvalues: u184 (ref), _mountDebugValue (val); types: a2: function?
            u184 = "useDebugValue"
            updateHookTypesDev()

            return _mountDebugValue(a1, a2)
        end,
        useMutableSource = function(a1, a2, a3) -- Line: 2748; upvalues: u184 (ref)
            u184 = "useMutableSource"
            updateHookTypesDev()

            return updateMutableSource(a1, a2, a3)
        end,
        useOpaqueIdentifier = function() -- Line: 2763; upvalues: u184 (ref)
            u184 = "useOpaqueIdentifier"
            updateHookTypesDev()

            return updateOpaqueIdentifier()
        end,
        unstable_isNewReconciler = enableNewReconciler,
    }
    u396 = {
        readContext = function(a1, a2) -- Line: 2773; upvalues: readContext (val)
            return readContext(a1, a2)
        end,
        useCallback = function(a1, a2) -- Line: 2779; upvalues: u184 (ref); types: a2: table?
            u184 = "useCallback"
            updateHookTypesDev()

            return updateCallback(a1, a2)
        end,
        useContext = function(a1, a2) -- Line: 2784; upvalues: u184 (ref), readContext (val)
            u184 = "useContext"
            updateHookTypesDev()

            return readContext(a1, a2)
        end,
        useEffect = function(a1, a2) -- Line: 2792; upvalues: u184 (ref), updateEffect (val); types: a1: function, a2: table?
            u184 = "useEffect"
            updateHookTypesDev()

            return updateEffect(a1, a2)
        end,
        useImperativeHandle = function(a1, a2, a3) -- Line: 2801; upvalues: u184 (ref); types: a2: function, a3: table?
            u184 = "useImperativeHandle"
            updateHookTypesDev()

            return updateImperativeHandle(a1, a2, a3)
        end,
        useLayoutEffect = function(a1, a2)
            -- Line: 2810
            -- upvalues: u184 (ref), updateLayoutEffect (val)
            -- types: a1: function, a2: table?
            u184 = "useLayoutEffect"
            updateHookTypesDev()

            return updateLayoutEffect(a1, a2)
        end,
        useMemo = function(a1, a2)
            -- Line: 2820
            -- upvalues: u184 (ref), ReactCurrentDispatcher (val), u193 (ref), enableAllocationTrims (val)
            -- upvalues: restoreDispatcherAndReturn (val)
            -- types: a1: function, a2: table?
            u184 = "useMemo"
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u193

            if enableAllocationTrims then
                return restoreDispatcherAndReturn(current, pcall(updateMemo, a1, a2))
            end

            local v1 = {(pcall(updateMemo, a1, a2))}
            ReactCurrentDispatcher.current = current

            if not v1[1] then
                error(v1[2])
            end

            return unpack(v1, 2)
        end,
        useReducer = function(a1, a2, a3)
            -- Line: 2843
            -- upvalues: u184 (ref), ReactCurrentDispatcher (val), u193 (ref)
            -- types: a1: function, a3: function?
            u184 = "useReducer"
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u193
            local success, err, v1 = pcall(rerenderReducer, a1, a2, a3)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v1
        end,
        useRef = function(a1) -- Line: 2862; upvalues: u184 (ref)
            u184 = "useRef"
            updateHookTypesDev()

            return updateRef(a1)
        end,
        useBinding = function(a1) -- Line: 2868; upvalues: u184 (ref)
            u184 = "useBinding"
            updateHookTypesDev()

            return updateBinding(a1)
        end,
        useState = function(a1) -- Line: 2873; upvalues: u184 (ref), ReactCurrentDispatcher (val), u193 (ref)
            u184 = "useState"
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u193
            local success, err, v1 = pcall(rerenderState, a1)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v1
        end,
        useDebugValue = function(a1, a2) -- Line: 2889; upvalues: u184 (ref), _mountDebugValue (val); types: a2: function?
            u184 = "useDebugValue"
            updateHookTypesDev()

            return _mountDebugValue(a1, a2)
        end,
        useMutableSource = function(a1, a2, a3) -- Line: 2904; upvalues: u184 (ref)
            u184 = "useMutableSource"
            updateHookTypesDev()

            return updateMutableSource(a1, a2, a3)
        end,
        useOpaqueIdentifier = function() -- Line: 2919; upvalues: u184 (ref)
            u184 = "useOpaqueIdentifier"
            updateHookTypesDev()

            return rerenderOpaqueIdentifier()
        end,
        unstable_isNewReconciler = enableNewReconciler,
    }
    u191 = {
        readContext = function(a1, a2) -- Line: 2929; upvalues: console (val), readContext (val)
            console.error("Context can only be read while React is rendering. In classes, you can read it in the render method or getDerivedStateFromProps. In function components, you can read it directly in the function body, but not inside Hooks like useReducer() or useMemo().")
            return readContext(a1, a2)
        end,
        useCallback = function(a1, a2)
            -- Line: 2936
            -- upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref)
            -- types: a2: table?
            u184 = "useCallback"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountCallback(a1, a2)
        end,
        useContext = function(a1, a2)
            -- Line: 2942
            -- upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref), readContext (val)
            u184 = "useContext"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return readContext(a1, a2)
        end,
        useEffect = function(a1, a2)
            -- Line: 2951
            -- upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref), mountEffect (val)
            -- types: a1: function, a2: table?
            u184 = "useEffect"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountEffect(a1, a2)
        end,
        useImperativeHandle = function(a1, a2, a3)
            -- Line: 2961
            -- upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref)
            -- types: a2: function, a3: table?
            u184 = "useImperativeHandle"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountImperativeHandle(a1, a2, a3)
        end,
        useLayoutEffect = function(a1, a2)
            -- Line: 2971
            -- upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref), mountLayoutEffect (val)
            -- types: a1: function, a2: table?
            u184 = "useLayoutEffect"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountLayoutEffect(a1, a2)
        end,
        useMemo = function(a1, a2)
            -- Line: 2982
            -- upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref), ReactCurrentDispatcher (val), u191 (ref)
            -- upvalues: enableAllocationTrims (val), restoreDispatcherAndReturn (val)
            -- types: a1: function, a2: table?
            u184 = "useMemo"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u191

            if enableAllocationTrims then
                return restoreDispatcherAndReturn(current, pcall(mountMemo, a1, a2))
            end

            local v2 = {(pcall(mountMemo, a1, a2))}
            ReactCurrentDispatcher.current = current

            if not v2[1] then
                error(v2[2])
            end

            return unpack(v2, 2)
        end,
        useReducer = function(a1, a2, a3)
            -- Line: 3006
            -- upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref), ReactCurrentDispatcher (val), u191 (ref)
            -- types: a1: function, a3: function?
            u184 = "useReducer"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u191
            local success, err, v2 = pcall(mountReducer, a1, a2, a3)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v2
        end,
        useRef = function(a1) -- Line: 3025; upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref)
            u184 = "useRef"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountRef(a1)
        end,
        useBinding = function(a1) -- Line: 3032; upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref)
            u184 = "useBinding"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountBinding(a1)
        end,
        useState = function(a1)
            -- Line: 3038
            -- upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref), ReactCurrentDispatcher (val), u191 (ref)
            u184 = "useState"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u191
            local success, err, v2 = pcall(mountState, a1)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v2
        end,
        useDebugValue = function(a1, a2)
            -- Line: 3055
            -- upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref)
            -- types: a2: function?
            u184 = "useDebugValue"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountDebugValue(a1, a2)
        end,
        useMutableSource = function(a1, a2, a3) -- Line: 3073; upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref)
            u184 = "useMutableSource"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountMutableSource(a1, a2, a3)
        end,
        useOpaqueIdentifier = function() -- Line: 3089; upvalues: u184 (ref), console (val), __DEV__ (val), u185 (ref)
            u184 = "useOpaqueIdentifier"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")

            if __DEV__ then
                local v1 = u184

                if u185 ~= nil then
                    table.insert(u185, v1)
                else
                    u185 = {v1}
                end
            end

            return mountOpaqueIdentifier()
        end,
        unstable_isNewReconciler = enableNewReconciler,
    }
    u192 = {
        readContext = function(a1, a2) -- Line: 3100; upvalues: console (val), readContext (val)
            console.error("Context can only be read while React is rendering. In classes, you can read it in the render method or getDerivedStateFromProps. In function components, you can read it directly in the function body, but not inside Hooks like useReducer() or useMemo().")
            return readContext(a1, a2)
        end,
        useCallback = function(a1, a2) -- Line: 3107; upvalues: u184 (ref), console (val); types: a2: table?
            u184 = "useCallback"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return mountCallback(a1, a2)
        end,
        useContext = function(a1, a2) -- Line: 3113; upvalues: u184 (ref), console (val), readContext (val)
            u184 = "useContext"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return readContext(a1, a2)
        end,
        useEffect = function(a1, a2)
            -- Line: 3122
            -- upvalues: u184 (ref), console (val), updateEffect (val)
            -- types: a1: function, a2: table?
            u184 = "useEffect"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateEffect(a1, a2)
        end,
        useImperativeHandle = function(a1, a2, a3) -- Line: 3132; upvalues: u184 (ref), console (val); types: a2: function, a3: table?
            u184 = "useImperativeHandle"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateImperativeHandle(a1, a2, a3)
        end,
        useLayoutEffect = function(a1, a2)
            -- Line: 3142
            -- upvalues: u184 (ref), console (val), updateLayoutEffect (val)
            -- types: a1: function, a2: table?
            u184 = "useLayoutEffect"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateLayoutEffect(a1, a2)
        end,
        useMemo = function(a1, a2)
            -- Line: 3153
            -- upvalues: u184 (ref), console (val), ReactCurrentDispatcher (val), u192 (ref)
            -- upvalues: enableAllocationTrims (val), restoreDispatcherAndReturn (val)
            -- types: a1: function, a2: table?
            u184 = "useMemo"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u192

            if enableAllocationTrims then
                return restoreDispatcherAndReturn(current, pcall(updateMemo, a1, a2))
            end

            local v1 = {(pcall(updateMemo, a1, a2))}
            ReactCurrentDispatcher.current = current

            if not v1[1] then
                error(v1[2])
            end

            return unpack(v1, 2)
        end,
        useReducer = function(a1, a2, a3)
            -- Line: 3177
            -- upvalues: u184 (ref), console (val), ReactCurrentDispatcher (val), u192 (ref)
            -- types: a1: function, a3: function?
            u184 = "useReducer"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u192
            local success, err, v1 = pcall(updateReducer, a1, a2, a3)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v1
        end,
        useRef = function(a1) -- Line: 3197; upvalues: u184 (ref), console (val)
            u184 = "useRef"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateRef(a1)
        end,
        useBinding = function(a1) -- Line: 3204; upvalues: u184 (ref), console (val)
            u184 = "useBinding"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateBinding(a1)
        end,
        useState = function(a1) -- Line: 3210; upvalues: u184 (ref), console (val), ReactCurrentDispatcher (val), u192 (ref)
            u184 = "useState"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u192
            local success, err, v1 = pcall(updateState, a1)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v1
        end,
        useDebugValue = function(a1, a2)
            -- Line: 3227
            -- upvalues: u184 (ref), console (val), _mountDebugValue (val)
            -- types: a2: function?
            u184 = "useDebugValue"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return _mountDebugValue(a1, a2)
        end,
        useMutableSource = function(a1, a2, a3) -- Line: 3245; upvalues: u184 (ref), console (val)
            u184 = "useMutableSource"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateMutableSource(a1, a2, a3)
        end,
        useOpaqueIdentifier = function() -- Line: 3261; upvalues: u184 (ref), console (val)
            u184 = "useOpaqueIdentifier"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateOpaqueIdentifier()
        end,
        unstable_isNewReconciler = enableNewReconciler,
    }
    u193 = {
        readContext = function(a1, a2) -- Line: 3272; upvalues: console (val), readContext (val)
            console.error("Context can only be read while React is rendering. In classes, you can read it in the render method or getDerivedStateFromProps. In function components, you can read it directly in the function body, but not inside Hooks like useReducer() or useMemo().")
            return readContext(a1, a2)
        end,
        useCallback = function(a1, a2) -- Line: 3279; upvalues: u184 (ref), console (val); types: a2: table?
            u184 = "useCallback"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateCallback(a1, a2)
        end,
        useContext = function(a1, a2) -- Line: 3285; upvalues: u184 (ref), console (val), readContext (val)
            u184 = "useContext"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return readContext(a1, a2)
        end,
        useEffect = function(a1, a2)
            -- Line: 3294
            -- upvalues: u184 (ref), console (val), updateEffect (val)
            -- types: a1: function, a2: table?
            u184 = "useEffect"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateEffect(a1, a2)
        end,
        useImperativeHandle = function(a1, a2, a3) -- Line: 3304; upvalues: u184 (ref), console (val); types: a2: function, a3: table?
            u184 = "useImperativeHandle"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateImperativeHandle(a1, a2, a3)
        end,
        useLayoutEffect = function(a1, a2)
            -- Line: 3314
            -- upvalues: u184 (ref), console (val), updateLayoutEffect (val)
            -- types: a1: function, a2: table?
            u184 = "useLayoutEffect"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateLayoutEffect(a1, a2)
        end,
        useMemo = function(a1, a2)
            -- Line: 3325
            -- upvalues: u184 (ref), console (val), ReactCurrentDispatcher (val), u192 (ref)
            -- upvalues: enableAllocationTrims (val), restoreDispatcherAndReturn (val)
            -- types: a1: function, a2: table?
            u184 = "useMemo"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u192

            if enableAllocationTrims then
                return restoreDispatcherAndReturn(current, pcall(updateMemo, a1, a2))
            end

            local v1 = {(pcall(updateMemo, a1, a2))}
            ReactCurrentDispatcher.current = current

            if not v1[1] then
                error(v1[2])
            end

            return unpack(v1, 2)
        end,
        useReducer = function(a1, a2, a3)
            -- Line: 3349
            -- upvalues: u184 (ref), console (val), ReactCurrentDispatcher (val), u192 (ref)
            -- types: a1: function, a3: function?
            u184 = "useReducer"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u192
            local success, err, v1 = pcall(rerenderReducer, a1, a2, a3)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v1
        end,
        useRef = function(a1) -- Line: 3369; upvalues: u184 (ref), console (val)
            u184 = "useRef"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateRef(a1)
        end,
        useBinding = function(a1) -- Line: 3376; upvalues: u184 (ref), console (val)
            u184 = "useBinding"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateBinding(a1)
        end,
        useState = function(a1) -- Line: 3382; upvalues: u184 (ref), console (val), ReactCurrentDispatcher (val), u192 (ref)
            u184 = "useState"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            local current = ReactCurrentDispatcher.current
            ReactCurrentDispatcher.current = u192
            local success, err, v1 = pcall(rerenderState, a1)
            ReactCurrentDispatcher.current = current

            if not success then
                error(err)
            end

            return err, v1
        end,
        useDebugValue = function(a1, a2)
            -- Line: 3399
            -- upvalues: u184 (ref), console (val), _mountDebugValue (val)
            -- types: a2: function?
            u184 = "useDebugValue"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return _mountDebugValue(a1, a2)
        end,
        useMutableSource = function(a1, a2, a3) -- Line: 3417; upvalues: u184 (ref), console (val)
            u184 = "useMutableSource"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return updateMutableSource(a1, a2, a3)
        end,
        useOpaqueIdentifier = function() -- Line: 3433; upvalues: u184 (ref), console (val)
            u184 = "useOpaqueIdentifier"
            console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
            updateHookTypesDev()

            return rerenderOpaqueIdentifier()
        end,
        unstable_isNewReconciler = enableNewReconciler,
    }
end

function u174.renderWithHooks(a1, a2, a3, a4, a5, a6)
    -- Line: 3444
    -- upvalues: u176 (ref), u177 (ref), __DEV__ (val), u185 (ref), u186 (ref), ReactFeatureFlags (val), NoLanes (val)
    -- upvalues: ReactCurrentDispatcher (val), u380 (ref), u364 (ref), u348 (ref), u299 (val), u310 (val), u183 (ref)
    -- upvalues: Error (val), u178 (ref), u179 (ref), u396 (ref), u320 (val), u296 (val)
    -- upvalues: enableHookDoubleBuffering (val), u180 (ref), u181 (ref), u184 (ref), u182 (ref), getComponentName (val)
    -- types: a3: function
    local v1
    u176 = a6
    u177 = a2

    if __DEV__ then
        u185 = if a1 == nil then nil else a1._debugHookTypes
        u186 = 0
    end

    if not ReactFeatureFlags.enableWorkLoopTrims then
        a2.memoizedState = nil
        a2.updateQueue = nil
    else
        if a2.memoizedState ~= nil then
            a2.memoizedState = nil
        end

        if a2.updateQueue ~= nil then
            a2.updateQueue = nil
        end
    end

    a2.lanes = NoLanes

    if not __DEV__ then
        ReactCurrentDispatcher.current = if a1 == nil then
            u299 or u310
        else
            not (a1.memoizedState ~= nil) and u299 or u310
    elseif a1 == nil then
        if u185 == nil then
            ReactCurrentDispatcher.current = u348
        else
            ReactCurrentDispatcher.current = u364
        end
    elseif a1.memoizedState ~= nil then
        ReactCurrentDispatcher.current = u380
    elseif u185 == nil then
        ReactCurrentDispatcher.current = u348
    else
        ReactCurrentDispatcher.current = u364
    end

    local v2 = a3(a4, a5)

    if u183 then
        v1 = 0

        repeat
            u183 = false

            if v1 >= 25 then
                error(Error.new("Too many re-renders. React limits the number of renders to prevent an infinite loop."))
            end

            v1 = v1 + 1
            u178 = nil
            u179 = nil
            a2.updateQueue = nil

            if __DEV__ then
                u186 = 0
            end

            ReactCurrentDispatcher.current = __DEV__ and u396 or u320
            v2 = a3(a4, a5)
        until not u183
    end

    ReactCurrentDispatcher.current = u296

    if __DEV__ then
        a2._debugHookTypes = u185
    end

    v1 = false

    if u178 ~= nil then
        v1 = u178.next ~= nil
    end

    u176 = NoLanes
    u177 = nil
    u178 = nil
    u179 = nil

    if enableHookDoubleBuffering then
        u180 = nil
        u181 = nil
    end

    if __DEV__ then
        u184 = nil
        u185 = nil
        u186 = 0
    end

    u182 = false

    if v1 then
        local v3 = "unknown"

        if v2 and v2.type then
            v3 = getComponentName(v2.type) or v3
        end

        error(Error.new("Rendered fewer hooks than expected. This may be caused by an accidental " .. "early return statement. Inside '" .. v3 .. "'"))
    end

    return v2
end

return u174