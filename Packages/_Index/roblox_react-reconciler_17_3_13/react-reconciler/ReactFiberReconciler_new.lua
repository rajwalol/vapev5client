-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"]["ReactFiberReconciler.new"]
-- Decompile time: 122.20 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)

require(Parent.Shared)

local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local __DEV__ = ReactGlobals.__DEV__
local console = require(Parent.Shared).console

require(script.Parent.ReactInternalTypes)

local ReactRootTags = require(script.Parent.ReactRootTags)
local ReactFiberFlags = require(script.Parent.ReactFiberFlags)

require(script.Parent.ReactFiberHostConfig)

local ReactWorkTags = require(script.Parent.ReactWorkTags)
local FundamentalComponent = ReactWorkTags.FundamentalComponent

require(Parent.Shared)

local ReactFiberLane = require(script.Parent.ReactFiberLane)
require(script.Parent["ReactFiberSuspenseComponent.new"])

local ReactFiberTreeReflection = require(script.Parent.ReactFiberTreeReflection)
local findCurrentHostFiber = ReactFiberTreeReflection.findCurrentHostFiber
local findCurrentHostFiberWithNoPortals = ReactFiberTreeReflection.findCurrentHostFiberWithNoPortals
local get = require(Parent.Shared).ReactInstanceMap.get
local HostComponent = ReactWorkTags.HostComponent
local ClassComponent = ReactWorkTags.ClassComponent
local HostRoot = ReactWorkTags.HostRoot
local SuspenseComponent = ReactWorkTags.SuspenseComponent
local getComponentName = require(Parent.Shared).getComponentName
local invariant = require(Parent.Shared).invariant
local describeError = require(Parent.Shared).describeError
local enableSchedulingProfiler = require(Parent.Shared).ReactFeatureFlags.enableSchedulingProfiler
local ReactSharedInternals = require(Parent.Shared).ReactSharedInternals
local getPublicInstance = require(script.Parent.ReactFiberHostConfig).getPublicInstance
local v1 = require(script.Parent["ReactFiberContext.new"])
local findCurrentUnmaskedContext = v1.findCurrentUnmaskedContext
local processChildContext = v1.processChildContext
local emptyContextObject = v1.emptyContextObject
local isContextProvider = v1.isContextProvider
local createFiberRoot = require(script.Parent["ReactFiberRoot.new"]).createFiberRoot
v1 = require(script.Parent["ReactFiberDevToolsHook.new"])
local injectInternals = v1.injectInternals
local onScheduleRoot = v1.onScheduleRoot
v1 = require(script.Parent["ReactFiberWorkLoop.new"])
local requestEventTime = v1.requestEventTime
local requestUpdateLane = v1.requestUpdateLane
local scheduleUpdateOnFiber = v1.scheduleUpdateOnFiber
local flushRoot = v1.flushRoot
local batchedEventUpdates = v1.batchedEventUpdates
local batchedUpdates = v1.batchedUpdates
local unbatchedUpdates = v1.unbatchedUpdates
local flushSync = v1.flushSync
local flushControlled = v1.flushControlled
local deferredUpdates = v1.deferredUpdates
local discreteUpdates = v1.discreteUpdates
local flushDiscreteUpdates = v1.flushDiscreteUpdates
local flushPassiveEffects = v1.flushPassiveEffects
local warnIfNotScopedWithMatchingAct = v1.warnIfNotScopedWithMatchingAct
local warnIfUnmockedScheduler = v1.warnIfUnmockedScheduler
local IsThisRendererActing = v1.IsThisRendererActing
local act = v1.act
v1 = require(script.Parent["ReactUpdateQueue.new"])
local createUpdate = v1.createUpdate
local enqueueUpdate = v1.enqueueUpdate
local u162 = require(script.Parent.ReactCurrentFiber)
local isRendering = u162.isRendering
local resetCurrentFiber = u162.resetCurrentFiber
local setCurrentFiber = u162.setCurrentFiber
local ReactTypeOfMode = require(script.Parent.ReactTypeOfMode)
local StrictMode = ReactTypeOfMode.StrictMode
local SyncLane = ReactFiberLane.SyncLane
local InputDiscreteHydrationLane = ReactFiberLane.InputDiscreteHydrationLane
local SelectiveHydrationLane = ReactFiberLane.SelectiveHydrationLane
local NoTimestamp = ReactFiberLane.NoTimestamp
local getHighestPriorityPendingLanes = ReactFiberLane.getHighestPriorityPendingLanes
local higherPriorityLane = ReactFiberLane.higherPriorityLane
local getCurrentUpdateLanePriority = ReactFiberLane.getCurrentUpdateLanePriority
local setCurrentUpdateLanePriority = ReactFiberLane.setCurrentUpdateLanePriority
local v2 = require(script.Parent["ReactFiberHotReloading.new"])
local scheduleRefresh = v2.scheduleRefresh
local scheduleRoot = v2.scheduleRoot
local setRefreshHandler = v2.setRefreshHandler
local findHostInstancesForRefresh = v2.findHostInstancesForRefresh
v2 = require(script.Parent.SchedulingProfiler)
local markRenderScheduled = v2.markRenderScheduled
local v3 = {
    ReactRootTags = ReactRootTags,
    ReactWorkTags = ReactWorkTags,
    ReactTypeOfMode = ReactTypeOfMode,
    ReactFiberFlags = ReactFiberFlags,
    getNearestMountedFiber = ReactFiberTreeReflection.getNearestMountedFiber,
    findCurrentFiberUsingSlowPath = ReactFiberTreeReflection.findCurrentFiberUsingSlowPath,
    createPortal = require(script.Parent.ReactPortal).createPortal,
}
local u208 = nil
local u209 = nil

if __DEV__ then
    u208 = false
    u209 = {}
end

local function getContextForSubtree(a1)
    -- Line: 181
    -- upvalues: emptyContextObject (val), get (val), findCurrentUnmaskedContext (val), ClassComponent (val)
    -- upvalues: isContextProvider (val), processChildContext (val)
    if not a1 then
        return emptyContextObject
    end

    local v1 = get(a1)
    local v2 = findCurrentUnmaskedContext(v1)

    if v1.tag == ClassComponent then
        local type = v1.type

        if isContextProvider(type) then
            return processChildContext(v1, type, v2)
        end
    end

    return v2
end

local function findHostInstance(a1)
    -- Line: 199
    -- upvalues: get (val), invariant (val), Object (val), findCurrentHostFiber (val)
    -- types: a1: table
    local v1 = get(a1)

    if v1 == nil then
        if typeof(a1.render) ~= "function" then
            invariant(false, "Argument appears to not be a ReactComponent. Keys: %s", table.concat(Object.keys(a1)))
        else
            invariant(false, "Unable to find node on an unmounted component.")
        end
    end

    local v2 = findCurrentHostFiber(v1)

    if v2 == nil then
        return nil
    end

    return v2.stateNode
end

function v3.createContainer(a1, a2, a3, a4) -- Line: 293; upvalues: createFiberRoot (val); types: a3: boolean
    return createFiberRoot(a1, a2, a3, a4)
end

function v3.updateContainer(a1, a2, a3, a4)
    -- Line: 302
    -- upvalues: __DEV__ (val), onScheduleRoot (val), requestEventTime (val), ReactGlobals (val)
    -- upvalues: warnIfUnmockedScheduler (val), warnIfNotScopedWithMatchingAct (val), requestUpdateLane (val)
    -- upvalues: enableSchedulingProfiler (val), markRenderScheduled (val), emptyContextObject (val), get (val)
    -- upvalues: findCurrentUnmaskedContext (val), ClassComponent (val), isContextProvider (val)
    -- upvalues: processChildContext (val), isRendering (val), u162 (val), u208 (ref), console (val)
    -- upvalues: getComponentName (val), createUpdate (val), Object (val), enqueueUpdate (val)
    -- upvalues: scheduleUpdateOnFiber (val)
    -- types: a4: function?
    local v1

    if __DEV__ then
        onScheduleRoot(a2, a1)
    end

    local current = a2.current
    local v2 = requestEventTime()

    if __DEV__ and ReactGlobals.__TESTEZ_RUNNING_TEST__ then
        warnIfUnmockedScheduler(current)
        warnIfNotScopedWithMatchingAct(current)
    end

    local v3 = requestUpdateLane(current)

    if enableSchedulingProfiler then
        markRenderScheduled(v3)
    end

    if a3 then
        local v4 = get(a3)
        local v5 = findCurrentUnmaskedContext(v4)

        if v4.tag ~= ClassComponent then
            v1 = v5
        else
            local type = v4.type
            v1 = if not isContextProvider(type) then v5 else processChildContext(v4, type, v5)
        end
    else
        v1 = emptyContextObject
    end

    if a2.context ~= nil then
        a2.pendingContext = v1
    else
        a2.context = v1
    end

    if __DEV__ and isRendering and u162.current ~= nil and not u208 then
        u208 = true
        console.error("Render methods should be a pure function of props and state; triggering nested component updates from render is not allowed. If necessary, trigger nested updates in componentDidUpdate.\n\nCheck the render method of %s.", getComponentName(u162.current.type) or "Unknown")
    end

    v1 = createUpdate(v2, v3)
    local None = if a1 ~= nil then a1 else Object.None
    v1.payload = {element = None}

    if a4 ~= nil then
        if __DEV__ and typeof(a4) ~= "function" then
            console.error("render(...): Expected the last optional `callback` argument to be a function. Instead received: %s.", (tostring(a4)))
        end

        v1.callback = a4
    end

    enqueueUpdate(current, v1)
    scheduleUpdateOnFiber(current, v3, v2)

    return v3
end

v3.batchedEventUpdates = batchedEventUpdates
v3.batchedUpdates = batchedUpdates
v3.unbatchedUpdates = unbatchedUpdates
v3.deferredUpdates = deferredUpdates
v3.discreteUpdates = discreteUpdates
v3.flushDiscreteUpdates = flushDiscreteUpdates
v3.flushControlled = flushControlled
v3.flushSync = flushSync
v3.flushPassiveEffects = flushPassiveEffects
v3.IsThisRendererActing = IsThisRendererActing
v3.act = act

function v3.getPublicRootInstance(a1) -- Line: 397; upvalues: HostComponent (val), getPublicInstance (val)
    local current = a1.current

    if not current.child then
        return nil
    end

    if current.child.tag == HostComponent then
        return getPublicInstance(current.child.stateNode)
    end

    return current.child.stateNode
end

local u262 = nil

function v3.attemptSynchronousHydration(a1)
    -- Line: 414
    -- upvalues: HostRoot (val), getHighestPriorityPendingLanes (val), flushRoot (val), SuspenseComponent (val)
    -- upvalues: requestEventTime (val), flushSync (val), scheduleUpdateOnFiber (val), SyncLane (val)
    -- upvalues: InputDiscreteHydrationLane (val), u262 (ref)
    if a1.tag == HostRoot then
        local stateNode = a1.stateNode

        if not stateNode.hydrate then
            return
        end

        flushRoot(stateNode, (getHighestPriorityPendingLanes(stateNode)))

        return
    end

    if a1.tag == SuspenseComponent then
        local u15 = requestEventTime()
        flushSync(function()
            -- Line: 424
            -- upvalues: scheduleUpdateOnFiber (upval), a1 (val), SyncLane (upval), u15 (val)
            return scheduleUpdateOnFiber(a1, SyncLane, u15)
        end)

        u262(a1, InputDiscreteHydrationLane)
    end
end

local function markRetryLaneImpl(a1, a2) -- Line: 435; upvalues: higherPriorityLane (val)
    local memoizedState = a1.memoizedState

    if memoizedState and memoizedState ~= nil and memoizedState.dehydrated ~= nil then
        memoizedState.retryLane = higherPriorityLane(memoizedState.retryLane, a2)
    end
end

function u262(a1, a2) -- Line: 446; upvalues: higherPriorityLane (val)
    local memoizedState = a1.memoizedState

    if memoizedState and memoizedState ~= nil and memoizedState.dehydrated ~= nil then
        memoizedState.retryLane = higherPriorityLane(memoizedState.retryLane, a2)
    end

    local alternate = a1.alternate

    if alternate then
        local memoizedState_2 = alternate.memoizedState

        if memoizedState_2 and memoizedState_2 ~= nil and memoizedState_2.dehydrated ~= nil then
            memoizedState_2.retryLane = higherPriorityLane(memoizedState_2.retryLane, a2)
        end
    end
end

function v3.attemptUserBlockingHydration(a1)
    -- Line: 455
    -- upvalues: SuspenseComponent (val), requestEventTime (val), InputDiscreteHydrationLane (val)
    -- upvalues: scheduleUpdateOnFiber (val), u262 (ref)
    if a1.tag ~= SuspenseComponent then
        return
    end

    scheduleUpdateOnFiber(a1, InputDiscreteHydrationLane, (requestEventTime()))
    u262(a1, InputDiscreteHydrationLane)
end

function v3.attemptContinuousHydration(a1)
    -- Line: 469
    -- upvalues: SuspenseComponent (val), requestEventTime (val), SelectiveHydrationLane (val)
    -- upvalues: scheduleUpdateOnFiber (val), u262 (ref)
    if a1.tag ~= SuspenseComponent then
        return
    end

    scheduleUpdateOnFiber(a1, SelectiveHydrationLane, (requestEventTime()))
    u262(a1, SelectiveHydrationLane)
end

function v3.attemptHydrationAtCurrentPriority(a1)
    -- Line: 483
    -- upvalues: SuspenseComponent (val), requestEventTime (val), requestUpdateLane (val), scheduleUpdateOnFiber (val)
    -- upvalues: u262 (ref)
    if a1.tag ~= SuspenseComponent then
        return
    end

    local v1 = requestEventTime()
    local v2 = requestUpdateLane(a1)

    scheduleUpdateOnFiber(a1, v2, v1)
    u262(a1, v2)
end

function v3.runWithPriority(a1, a2)
    -- Line: 495
    -- upvalues: getCurrentUpdateLanePriority (val), setCurrentUpdateLanePriority (val), describeError (val)
    -- types: a2: function
    local v1 = getCurrentUpdateLanePriority()
    setCurrentUpdateLanePriority(a1)

    local success, result = xpcall(a2, describeError)
    setCurrentUpdateLanePriority(v1)

    if not success then
        error(result)
    end

    return result
end

v3.getCurrentUpdateLanePriority = getCurrentUpdateLanePriority
v3.findHostInstance = findHostInstance

function v3.findHostInstanceWithWarning(a1, a2)
    -- Line: 220
    -- upvalues: __DEV__ (val), get (val), invariant (val), Object (val), findCurrentHostFiber (val), StrictMode (val)
    -- upvalues: getComponentName (val), u209 (ref), u162 (val), setCurrentFiber (val), console (val)
    -- upvalues: describeError (val), resetCurrentFiber (val), findHostInstance (val)
    -- types: a1: table, a2: string
    if not __DEV__ then
        return (findHostInstance(a1))
    end

    local u5 = get(a1)

    if u5 == nil then
        if typeof(a1.render) ~= "function" then
            invariant(false, "Argument appears to not be a ReactComponent. Keys: %s", table.concat(Object.keys(a1)))
        else
            invariant(false, "Unable to find node on an unmounted component.")
        end
    end

    local u26 = findCurrentHostFiber(u5)

    if u26 == nil then
        return nil
    end

    if bit32.band(u26.mode, StrictMode) ~= 0 then
        local u35 = getComponentName(u5.type) or "Component"

        if not u209[u35] then
            u209[u35] = true
            local current = u162.current
            local success, result = xpcall(
                function()
                    -- Line: 248
                    -- upvalues: setCurrentFiber (upval), u26 (val), u5 (val), StrictMode (upval), console (upval)
                    -- upvalues: a2 (val), u35 (val)
                    setCurrentFiber(u26)

                    if bit32.band(u5.mode, StrictMode) ~= 0 then
                        console.error("%s is deprecated in StrictMode. %s was passed an instance of %s which is inside StrictMode. Instead, add a ref directly to the element you want to reference. Learn more about using refs safely here: https://reactjs.org/link/strict-mode-find-node", a2, a2, u35)
                        return
                    end

                    console.error("%s is deprecated in StrictMode. %s was passed an instance of %s which renders StrictMode children. Instead, add a ref directly to the element you want to reference. Learn more about using refs safely here: https://reactjs.org/link/strict-mode-find-node", a2, a2, u35)
                end,
                describeError
            )

            if not current then
                resetCurrentFiber()
            else
                setCurrentFiber(current)
            end

            if not success then
                error(result)
            end
        end
    end

    return u26.stateNode
end

function v3.findHostInstanceWithNoPortals(a1)
    -- Line: 513
    -- upvalues: findCurrentHostFiberWithNoPortals (val), FundamentalComponent (val)
    local v1 = findCurrentHostFiberWithNoPortals(a1)

    if v1 == nil then
        return nil
    end

    if v1.tag == FundamentalComponent then
        return v1.stateNode.instance
    end

    return v1.stateNode
end

local function shouldSuspendImpl(a1) -- Line: 524
    return false
end

function v3.shouldSuspend(a1) -- Line: 528; upvalues: shouldSuspendImpl (ref)
    return shouldSuspendImpl(a1)
end

local u301 = nil
local u303 = nil
local u304 = nil
local u305 = nil
local u306 = nil
local u307 = nil
local u308 = nil
local u309 = nil

if __DEV__ then
    local copyWithDeleteImpl, copyWithRenameImpl, copyWithSetImpl

    function copyWithDeleteImpl(a1, a2, a3)
        -- Line: 543
        -- upvalues: Array (val), copyWithDeleteImpl (val)
        -- types: a1: table, a2: table, a3: number
        local v1 = a2[a3]
        local v2 = if not Array.isArray(a1) then
            table.clone(a1)
        else
            Array.slice(a1)

        if a3 + 1 ~= #a2 then
            v2[v1] = (copyWithDeleteImpl(a1[v1], a2, a3 + 1))
            return v2
        end

        if Array.isArray(v2) then
            Array.splice(v2, v1, 1)
            return v2
        end

        v2[v1] = nil

        return v2
    end

    local function copyWithDelete(a1, a2)
        -- Line: 571
        -- upvalues: copyWithDeleteImpl (val)
        -- types: a1: table, a2: table
        return (copyWithDeleteImpl(a1, a2, 0))
    end

    function copyWithRenameImpl(a1, a2, a3, a4)
        -- Line: 579
        -- upvalues: Array (val), copyWithRenameImpl (val)
        -- types: a1: table, a2: table, a3: table, a4: number
        local v1 = a2[a4]
        local v2 = if not Array.isArray(a1) then
            table.clone(a1)
        else
            Array.slice(a1)

        if a4 + 1 ~= #a2 then
            v2[v1] = (copyWithRenameImpl(a1[v1], a2, a3, a4 + 1))
            return v2
        end

        v2[a3[a4]] = v2[v1]

        if Array.isArray(v2) then
            Array.splice(v2, v1, 1)
            return v2
        end

        v2[v1] = nil

        return v2
    end

    local function copyWithRename(a1, a2, a3)
        -- Line: 615
        -- upvalues: console (val), copyWithRenameImpl (val)
        -- types: a1: table, a2: table, a3: table
        if #a2 ~= #a3 then
            console.warn("copyWithRename() expects paths of the same length")
            return nil
        end

        local v1 = #a3

        for i = 1, v1 do
            if a2[i] ~= a3[i] then
                console.warn("copyWithRename() expects paths to be the same except for the deepest key")
                return nil
            end
        end

        return (copyWithRenameImpl(a1, a2, a3, 0))
    end

    function copyWithSetImpl(a1, a2, a3, a4)
        -- Line: 637
        -- upvalues: Array (val), copyWithSetImpl (val)
        -- types: a1: table, a2: table, a3: number
        if #a2 + 1 <= a3 then
            return a4
        end

        local v1 = a2[a3]
        local v2 = if not Array.isArray(a1) then
            table.clone(a1)
        else
            Array.slice(a1)
        v2[v1] = (copyWithSetImpl(a1[v1], a2, a3 + 2, a4))

        return v2
    end

    local function copyWithSet(a1, a2, a3)
        -- Line: 659
        -- upvalues: copyWithSetImpl (val)
        -- types: a1: table, a2: table
        return (copyWithSetImpl(a1, a2, 1, a3))
    end

    local function findHook(a1, a2) -- Line: 667; types: a2: number
        local memoizedState = a1.memoizedState
        local v1 = a2

        while memoizedState ~= nil do
            if not (v1 > 1) then
                break
            end

            memoizedState = memoizedState.next
            v1 = v1 - 1
        end

        return memoizedState
    end

    function u301(a1, a2, a3, a4)
        -- Line: 679
        -- upvalues: copyWithSetImpl (val), scheduleUpdateOnFiber (val), SyncLane (val), NoTimestamp (val)
        -- types: a2: number, a3: table
        local v1 = a2
        local memoizedState = a1.memoizedState

        while memoizedState ~= nil do
            if not (v1 > 1) then
                break
            end

            memoizedState = memoizedState.next
            v1 = v1 - 1
        end

        if memoizedState ~= nil then
            v1 = copyWithSetImpl(memoizedState.memoizedState, a3, 1, a4)
            memoizedState.memoizedState = v1
            memoizedState.baseState = v1
            a1.memoizedProps = table.clone(a1.memoizedProps)

            scheduleUpdateOnFiber(a1, SyncLane, NoTimestamp)
        end
    end

    function u303(a1, a2, a3)
        -- Line: 701
        -- upvalues: copyWithDeleteImpl (val), scheduleUpdateOnFiber (val), SyncLane (val), NoTimestamp (val)
        -- types: a2: number, a3: table
        local v1 = a2
        local memoizedState = a1.memoizedState

        while memoizedState ~= nil do
            if not (v1 > 1) then
                break
            end

            memoizedState = memoizedState.next
            v1 = v1 - 1
        end

        if memoizedState ~= nil then
            v1 = copyWithDeleteImpl(memoizedState.memoizedState, a3, 0)
            memoizedState.memoizedState = v1
            memoizedState.baseState = v1
            a1.memoizedProps = table.clone(a1.memoizedProps)

            scheduleUpdateOnFiber(a1, SyncLane, NoTimestamp)
        end
    end

    function u304(a1, a2, a3, a4)
        -- Line: 722
        -- upvalues: copyWithRename (val), scheduleUpdateOnFiber (val), SyncLane (val), NoTimestamp (val)
        -- types: a2: number, a3: table, a4: table
        local v1 = a2
        local memoizedState = a1.memoizedState

        while memoizedState ~= nil do
            if not (v1 > 1) then
                break
            end

            memoizedState = memoizedState.next
            v1 = v1 - 1
        end

        if memoizedState ~= nil then
            v1 = copyWithRename(memoizedState.memoizedState, a3, a4)
            memoizedState.memoizedState = v1
            memoizedState.baseState = v1
            a1.memoizedProps = table.clone(a1.memoizedProps)

            scheduleUpdateOnFiber(a1, SyncLane, NoTimestamp)
        end
    end

    function u305(a1, a2, a3)
        -- Line: 746
        -- upvalues: copyWithSetImpl (val), scheduleUpdateOnFiber (val), SyncLane (val), NoTimestamp (val)
        -- types: a2: table
        a1.pendingProps = copyWithSetImpl(a1.memoizedProps, a2, 1, a3)
        local alternate = a1.alternate

        if alternate then
            alternate.pendingProps = a1.pendingProps
        end

        scheduleUpdateOnFiber(a1, SyncLane, NoTimestamp)
    end

    function u306(a1, a2)
        -- Line: 755
        -- upvalues: copyWithDeleteImpl (val), scheduleUpdateOnFiber (val), SyncLane (val), NoTimestamp (val)
        -- types: a2: table
        a1.pendingProps = copyWithDeleteImpl(a1.memoizedProps, a2, 0)
        local alternate = a1.alternate

        if alternate then
            alternate.pendingProps = a1.pendingProps
        end

        scheduleUpdateOnFiber(a1, SyncLane, NoTimestamp)
    end

    function u307(a1, a2, a3)
        -- Line: 764
        -- upvalues: copyWithRename (val), scheduleUpdateOnFiber (val), SyncLane (val), NoTimestamp (val)
        -- types: a2: table, a3: table
        a1.pendingProps = copyWithRename(a1.memoizedProps, a2, a3)
        local alternate = a1.alternate

        if alternate then
            alternate.pendingProps = a1.pendingProps
        end

        scheduleUpdateOnFiber(a1, SyncLane, NoTimestamp)
    end

    function u308(a1) -- Line: 778; upvalues: scheduleUpdateOnFiber (val), SyncLane (val), NoTimestamp (val)
        scheduleUpdateOnFiber(a1, SyncLane, NoTimestamp)
    end

    function u309(a1) -- Line: 782; upvalues: shouldSuspendImpl (ref); types: a1: function
        shouldSuspendImpl = a1
    end
end

function findHostInstanceByFiber(a1) -- Line: 787; upvalues: findCurrentHostFiber (val)
    local v1 = findCurrentHostFiber(a1)

    if v1 == nil then
        return nil
    end

    return v1.stateNode
end

function emptyFindFiberByHostInstance(a1) -- Line: 795
    return nil
end

function getCurrentFiberForDevTools() -- Line: 799; upvalues: u162 (val)
    return u162.current
end

function v3.injectIntoDevTools(a1)
    -- Line: 803
    -- upvalues: ReactSharedInternals (val), __DEV__ (val), injectInternals (val), u301 (ref), u303 (ref), u304 (ref)
    -- upvalues: u305 (ref), u306 (ref), u307 (ref), u309 (ref), u308 (ref), findHostInstancesForRefresh (val)
    -- upvalues: scheduleRefresh (val), scheduleRoot (val), setRefreshHandler (val)
    -- types: a1: table
    local findFiberByHostInstance = a1.findFiberByHostInstance
    local ReactCurrentDispatcher = ReactSharedInternals.ReactCurrentDispatcher
    local _getCurrentFiberForDevTools = nil

    if __DEV__ then
        _getCurrentFiberForDevTools = getCurrentFiberForDevTools
    end

    return injectInternals({
        bundleType = a1.bundleType,
        version = a1.version,
        rendererPackageName = a1.rendererPackageName,
        rendererConfig = a1.rendererConfig,
        overrideHookState = u301,
        overrideHookStateDeletePath = u303,
        overrideHookStateRenamePath = u304,
        overrideProps = u305,
        overridePropsDeletePath = u306,
        overridePropsRenamePath = u307,
        setSuspenseHandler = u309,
        scheduleUpdate = u308,
        currentDispatcherRef = ReactCurrentDispatcher,
        findHostInstanceByFiber = findHostInstanceByFiber,
        findFiberByHostInstance = findFiberByHostInstance or emptyFindFiberByHostInstance,
        findHostInstancesForRefresh = if not __DEV__ then nil else findHostInstancesForRefresh,
        scheduleRefresh = if not __DEV__ then nil else scheduleRefresh,
        scheduleRoot = if not __DEV__ then nil else scheduleRoot,
        setRefreshHandler = if not __DEV__ then nil else setRefreshHandler,
        getCurrentFiber = _getCurrentFiberForDevTools,
    })
end

v3.robloxReactProfiling = require(script.Parent.RobloxReactProfiling)
v3.schedulingProfiler = {
    profilerEventTypes = v2.profilerEventTypes,
    registerProfilerEventCallback = v2.registerProfilerEventCallback,
}

return v3