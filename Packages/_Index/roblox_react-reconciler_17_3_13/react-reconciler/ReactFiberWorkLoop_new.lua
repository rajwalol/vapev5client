-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"]["ReactFiberWorkLoop.new"]
-- Decompile time: 511.50 ms

local flushPassiveUnmountEffects, flushWorkAndMicroTasks, u479
local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.Shared).console
local Set = require(Parent.LuauPolyfill).Set
local __DEV__ = ReactGlobals.__DEV__
local __YOLO__ = ReactGlobals.__YOLO__
local u16 = {}

require(Parent.Shared)
require(script.Parent.ReactInternalTypes)

local ReactFiberLane = require(script.Parent.ReactFiberLane)
local Scheduler = require(Parent.Scheduler)

require(script.Parent["ReactFiberSuspenseComponent.new"])

local v1 = require(script.Parent["ReactFiberStack.new"])
local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local enableDebugTracing = ReactFeatureFlags.enableDebugTracing
local enableSchedulingProfiler = ReactFeatureFlags.enableSchedulingProfiler
local skipUnmountedBoundaries = ReactFeatureFlags.skipUnmountedBoundaries
local enableDoubleInvokingEffects = ReactFeatureFlags.enableDoubleInvokingEffects
local deletedTreeCleanUpLevel = ReactFeatureFlags.deletedTreeCleanUpLevel
local enableNewTreeCleanupPath = ReactFeatureFlags.enableNewTreeCleanupPath
local v2 = require(Parent.Shared)
local describeError = require(Parent.Shared).describeError
local v3 = v2.ReactSharedInternals
local invariant = v2.invariant
v2 = require(script.Parent["SchedulerWithReactIntegration.new"])
local scheduleCallback = v2.scheduleCallback
local cancelCallback = v2.cancelCallback
local getCurrentPriorityLevel = v2.getCurrentPriorityLevel
local runWithPriority = v2.runWithPriority
local shouldYield = v2.shouldYield
local requestPaint = v2.requestPaint
local now = v2.now
local NoPriority = v2.NoPriority
local ImmediatePriority = v2.ImmediatePriority
local UserBlockingPriority = v2.UserBlockingPriority
local NormalPriority = v2.NormalPriority
local flushSyncCallbackQueue = v2.flushSyncCallbackQueue
local scheduleSyncCallback = v2.scheduleSyncCallback
local u86 = require(script.Parent.DebugTracing)
local SchedulingProfiler = require(script.Parent.SchedulingProfiler)
local v4 = require(Parent.Scheduler).tracing
local __interactionsRef = v4.__interactionsRef
local __subscriberRef = v4.__subscriberRef
local u103 = require(script.Parent.ReactFiberHostConfig)
local u108 = require(script.Parent["ReactFiber.new"])
local ReactTypeOfMode = require(script.Parent.ReactTypeOfMode)
local ReactWorkTags = require(script.Parent.ReactWorkTags)
local LegacyRoot = require(script.Parent.ReactRootTags).LegacyRoot
local ReactFiberFlags = require(script.Parent.ReactFiberFlags)
local SyncLane = ReactFiberLane.SyncLane
local SyncBatchedLane = ReactFiberLane.SyncBatchedLane
local NoTimestamp = ReactFiberLane.NoTimestamp
local findUpdateLane = ReactFiberLane.findUpdateLane
local findTransitionLane = ReactFiberLane.findTransitionLane
local findRetryLane = ReactFiberLane.findRetryLane
local includesSomeLane = ReactFiberLane.includesSomeLane
local isSubsetOfLanes = ReactFiberLane.isSubsetOfLanes
local mergeLanes = ReactFiberLane.mergeLanes
local removeLanes = ReactFiberLane.removeLanes
local pickArbitraryLane = ReactFiberLane.pickArbitraryLane
local hasDiscreteLanes = ReactFiberLane.hasDiscreteLanes
local includesNonIdleWork = ReactFiberLane.includesNonIdleWork
local includesOnlyRetries = ReactFiberLane.includesOnlyRetries
local includesOnlyTransitions = ReactFiberLane.includesOnlyTransitions
local getNextLanes = ReactFiberLane.getNextLanes
local returnNextLanesPriority = ReactFiberLane.returnNextLanesPriority
local setCurrentUpdateLanePriority = ReactFiberLane.setCurrentUpdateLanePriority
local getCurrentUpdateLanePriority = ReactFiberLane.getCurrentUpdateLanePriority
local markStarvedLanesAsExpired = ReactFiberLane.markStarvedLanesAsExpired
local getLanesToRetrySynchronouslyOnError = ReactFiberLane.getLanesToRetrySynchronouslyOnError
local markRootUpdated = ReactFiberLane.markRootUpdated
local markRootPinged = ReactFiberLane.markRootPinged
local markRootExpired = ReactFiberLane.markRootExpired
local markDiscreteUpdatesExpired = ReactFiberLane.markDiscreteUpdatesExpired
local markRootFinished = ReactFiberLane.markRootFinished
local schedulerPriorityToLanePriority = ReactFiberLane.schedulerPriorityToLanePriority
local lanePriorityToSchedulerPriority = ReactFiberLane.lanePriorityToSchedulerPriority
local ReactFiberTransition = require(script.Parent.ReactFiberTransition)
local v5 = require(script.Parent["ReactFiberUnwindWork.new"])
local unwindWork = v5.unwindWork
local unwindInterruptedWork = v5.unwindInterruptedWork
v5 = require(script.Parent["ReactFiberThrow.new"])
local throwException = v5.throwException
local createRootErrorUpdate = v5.createRootErrorUpdate
local createClassErrorUpdate = v5.createClassErrorUpdate
local u184 = require(script.Parent["ReactFiberCommitWork.new"])
local commitBeforeMutationLifeCycles = u184.commitBeforeMutationLifeCycles
local commitPlacement = u184.commitPlacement
local commitWork = u184.commitWork
local commitDeletion = u184.commitDeletion
local commitPassiveUnmount = u184.commitPassiveUnmount
local commitPassiveUnmountInsideDeletedTree = u184.commitPassiveUnmountInsideDeletedTree
local commitPassiveMount = u184.commitPassiveMount
local commitDetachRef = u184.commitDetachRef
local invokeLayoutEffectMountInDEV = u184.invokeLayoutEffectMountInDEV
local invokePassiveEffectMountInDEV = u184.invokePassiveEffectMountInDEV
local invokeLayoutEffectUnmountInDEV = u184.invokeLayoutEffectUnmountInDEV
local invokePassiveEffectUnmountInDEV = u184.invokePassiveEffectUnmountInDEV
local recursivelyCommitLayoutEffects = u184.recursivelyCommitLayoutEffects
local Promise = require(Parent.Promise)
local enqueueUpdate = require(script.Parent["ReactUpdateQueue.new"]).enqueueUpdate
local resetContextDependencies = require(script.Parent["ReactFiberNewContext.new"]).resetContextDependencies
local RobloxReactProfiling = require(script.Parent.RobloxReactProfiling)
local u218 = nil
local u219 = {}

local function u220(a1, a2, a3) -- Line: 246; upvalues: u219 (val)
    if not u219.originalBeginWorkRef then
        u219.originalBeginWorkRef = require(script.Parent["ReactFiberBeginWork.new"]).beginWork
    end

    return u219.originalBeginWorkRef(a1, a2, a3)
end

local function v6(a1, a2, a3) -- Line: 258; upvalues: u219 (val)
    if not u219.completeWorkRef then
        u219.completeWorkRef = require(script.Parent["ReactFiberCompleteWork.new"]).completeWork
    end

    return u219.completeWorkRef(a1, a2, a3)
end

local u222 = nil

local function initReactFiberHooks() -- Line: 272; upvalues: u222 (ref), u219 (val)
    u222 = require(script.Parent["ReactFiberHooks.new"])
    u219.resetHooksAfterThrowRef = u222.resetHooksAfterThrow
    u219.ContextOnlyDispatcherRef = u222.ContextOnlyDispatcher
    u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = u222.getIsUpdatingOpaqueValueInRenderPhaseInDEV
end

local function v7() -- Line: 281; upvalues: u219 (val), u222 (ref)
    if not u219.resetHooksAfterThrowRef then
        u222 = require(script.Parent["ReactFiberHooks.new"])
        u219.resetHooksAfterThrowRef = u222.resetHooksAfterThrow
        u219.ContextOnlyDispatcherRef = u222.ContextOnlyDispatcher
        u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = u222.getIsUpdatingOpaqueValueInRenderPhaseInDEV
    end

    return u219.resetHooksAfterThrowRef()
end

local function v8() -- Line: 289; upvalues: u219 (val), u222 (ref)
    if not u219.ContextOnlyDispatcherRef then
        u222 = require(script.Parent["ReactFiberHooks.new"])
        u219.resetHooksAfterThrowRef = u222.resetHooksAfterThrow
        u219.ContextOnlyDispatcherRef = u222.ContextOnlyDispatcher
        u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = u222.getIsUpdatingOpaqueValueInRenderPhaseInDEV
    end

    return u219.ContextOnlyDispatcherRef
end

local function v9() -- Line: 297; upvalues: u219 (val), u222 (ref)
    if not u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef then
        u222 = require(script.Parent["ReactFiberHooks.new"])
        u219.resetHooksAfterThrowRef = u222.resetHooksAfterThrow
        u219.ContextOnlyDispatcherRef = u222.ContextOnlyDispatcher
        u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = u222.getIsUpdatingOpaqueValueInRenderPhaseInDEV
    end

    return u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef()
end

local createCapturedValue = require(script.Parent.ReactCapturedValue).createCapturedValue
local push = v1.push
local pop = v1.pop
local v10 = v1.createCursor
local u241 = require(script.Parent["ReactProfilerTimer.new"])
local getComponentName = require(Parent.Shared).getComponentName
local u250 = require(script.Parent["ReactStrictModeWarnings.new"])
local ReactCurrentFiber = require(script.Parent.ReactCurrentFiber)
local current = ReactCurrentFiber.current
local resetCurrentFiber = ReactCurrentFiber.resetCurrentFiber
local setCurrentFiber = ReactCurrentFiber.setCurrentFiber
local v11 = require(Parent.Shared).ReactErrorUtils
local invokeGuardedCallback = v11.invokeGuardedCallback
local hasCaughtError = v11.hasCaughtError
local clearCaughtError = v11.clearCaughtError
local onCommitRoot = require(script.Parent["ReactFiberDevToolsHook.new"]).onCommitRoot
local onCommitRoot_2 = require(script.Parent.ReactTestSelectors).onCommitRoot
local enqueueTask = require(Parent.Shared).enqueueTask
local doesFiberContain = require(script.Parent.ReactFiberTreeReflection).doesFiberContain
local ReactCurrentDispatcher = v3.ReactCurrentDispatcher
local ReactCurrentOwner = v3.ReactCurrentOwner
local IsSomeRendererActing = v3.IsSomeRendererActing
local u293 = nil
local u295 = {}
u295.MutationWorkFlags = bit32.bor(ReactFiberFlags.Placement, ReactFiberFlags.Update, ReactFiberFlags.Ref, ReactFiberFlags.HostUpdate)
u16.NoContext = 0
u16.RetryAfterError = 64
local u305 = 0
local u306 = nil
local u307 = nil
local NoLanes = ReactFiberLane.NoLanes
u16.subtreeRenderLanes = ReactFiberLane.NoLanes
local u312 = v10(ReactFiberLane.NoLanes)
local u313 = 0
local u314 = nil
local NoLanes_2 = ReactFiberLane.NoLanes
local u321 = require(script.Parent.ReactFiberWorkInProgress)
local workInProgressRootSkippedLanes = u321.workInProgressRootSkippedLanes
local NoLanes_3 = ReactFiberLane.NoLanes
local NoLanes_4 = ReactFiberLane.NoLanes
local u325 = nil
local u326 = 0
local u327 = (1 / 0)
local u328 = nil

local function resetRenderTimer() -- Line: 443; upvalues: u327 (ref), now (val)
    u327 = now() + 500
end

function u16.getRenderTargetTime() -- Line: 447; upvalues: u327 (ref)
    return u327
end

local u331 = false
local u332 = nil
local u333 = nil
local u334 = false
local u335 = nil
local u336 = NoPriority
local NoLanes_5 = ReactFiberLane.NoLanes
local u338 = nil
local u339 = 0
local u340 = nil
local u341 = 0
local u342 = nil
local u343 = NoTimestamp
local NoLanes_6 = ReactFiberLane.NoLanes
local NoLanes_7 = ReactFiberLane.NoLanes
local u346 = nil
local u347 = false

function u16.getWorkInProgressRoot() -- Line: 487; upvalues: u306 (ref)
    return u306
end

function u16.requestEventTime() -- Line: 491; upvalues: u305 (ref), now (val), u343 (ref), NoTimestamp (val)
    if bit32.band(u305, 48) ~= 0 then
        return now()
    end

    if u343 ~= NoTimestamp then
        return u343
    end

    u343 = now()

    return u343
end

function u16.requestUpdateLane(a1)
    -- Line: 513
    -- upvalues: ReactTypeOfMode (val), SyncLane (val), getCurrentPriorityLevel (val), ImmediatePriority (val)
    -- upvalues: SyncBatchedLane (val), ReactFeatureFlags (val), u305 (ref), NoLanes (ref), ReactFiberLane (val)
    -- upvalues: pickArbitraryLane (val), NoLanes_6 (ref), NoLanes_2 (ref), ReactFiberTransition (val), NoLanes_7 (ref)
    -- upvalues: u325 (ref), findTransitionLane (val), UserBlockingPriority (val), findUpdateLane (val)
    -- upvalues: schedulerPriorityToLanePriority (val), getCurrentUpdateLanePriority (val), __DEV__ (val), console (val)
    local mode = a1.mode

    if (bit32.band(mode, ReactTypeOfMode.BlockingMode)) == ReactTypeOfMode.NoMode then
        return SyncLane
    end

    if (bit32.band(mode, ReactTypeOfMode.ConcurrentMode)) == ReactTypeOfMode.NoMode then
        if getCurrentPriorityLevel() == ImmediatePriority then
            return SyncLane
        end

        return SyncBatchedLane
    end

    if not ReactFeatureFlags.deferRenderPhaseUpdateToNextBatch
        and bit32.band(u305, 16) ~= 0
        and NoLanes ~= ReactFiberLane.NoLanes then
        return pickArbitraryLane(NoLanes)
    end

    if NoLanes_6 == ReactFiberLane.NoLanes then
        NoLanes_6 = NoLanes_2
    end

    if ReactFiberTransition.requestCurrentTransition() ~= ReactFiberTransition.NoTransition then
        if NoLanes_7 ~= ReactFiberLane.NoLanes then
            NoLanes_7 = if u325 == nil then ReactFiberLane.NoLanes else u325.pendingLanes
        end

        return findTransitionLane(NoLanes_6, NoLanes_7)
    end

    local v1 = getCurrentPriorityLevel()

    if bit32.band(u305, 4) ~= 0 and v1 == UserBlockingPriority then
        return (findUpdateLane(ReactFiberLane.InputDiscreteLanePriority, NoLanes_6))
    end

    local v2 = schedulerPriorityToLanePriority(v1)

    if ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
        local v3 = getCurrentUpdateLanePriority()

        if v2 ~= v3 and v3 ~= ReactFiberLane.NoLanePriority and __DEV__ then
            console.error("Expected current scheduler lane priority %s to match current update lane priority %s", tostring(v2), (tostring(v3)))
        end
    end

    return (findUpdateLane(v2, NoLanes_6))
end

function requestRetryLane(a1)
    -- Line: 617
    -- upvalues: ReactTypeOfMode (val), SyncLane (val), getCurrentPriorityLevel (val), ImmediatePriority (val)
    -- upvalues: SyncBatchedLane (val), NoLanes_6 (ref), ReactFiberLane (val), NoLanes_2 (ref), findRetryLane (val)
    local mode = a1.mode

    if (bit32.band(mode, ReactTypeOfMode.BlockingMode)) == ReactTypeOfMode.NoMode then
        return SyncLane
    end

    if (bit32.band(mode, ReactTypeOfMode.ConcurrentMode)) == ReactTypeOfMode.NoMode then
        if getCurrentPriorityLevel() == ImmediatePriority then
            return SyncLane
        end

        return SyncBatchedLane
    end

    if NoLanes_6 == ReactFiberLane.NoLanes then
        NoLanes_6 = NoLanes_2
    end

    return findRetryLane(NoLanes_6)
end

function u16.scheduleUpdateOnFiber(a1, a2, a3)
    -- Line: 639
    -- upvalues: u295 (val), markRootUpdated (val), u306 (ref), ReactFeatureFlags (val), u305 (ref), NoLanes_3 (ref)
    -- upvalues: mergeLanes (val), u313 (ref), NoLanes (ref), getCurrentPriorityLevel (val), SyncLane (val), u218 (ref)
    -- upvalues: u327 (ref), now (val), flushSyncCallbackQueue (val), UserBlockingPriority (val)
    -- upvalues: ImmediatePriority (val), u338 (ref), Set (val), u325 (ref)
    -- types: a3: number
    u295.checkForNestedUpdates()

    local v1 = u295.markUpdateLaneFromFiberToRoot(a1, a2)

    if v1 == nil then
        return nil
    end

    markRootUpdated(v1, a2, a3)

    if v1 == u306 then
        u295.warnAboutRenderPhaseUpdatesInDEV(a1)

        if ReactFeatureFlags.deferRenderPhaseUpdateToNextBatch or bit32.band(u305, 16) == 0 then
            NoLanes_3 = mergeLanes(NoLanes_3, a2)
        end

        if u313 == 4 then
            u295.markRootSuspended(v1, NoLanes)
        end
    end

    local v2 = getCurrentPriorityLevel()

    if a2 ~= SyncLane then
        if bit32.band(u305, 4) ~= 0 then
            if v2 == UserBlockingPriority or v2 == ImmediatePriority then
                if u338 ~= nil then
                    u338:add(v1)
                else
                    u338 = Set.new({v1})
                end
            end
        end

        u218(v1, a3)
        u295.schedulePendingInteractions(v1, a2)
    elseif bit32.band(u305, 8) == 0 or bit32.band(u305, 48) ~= 0 then
        u218(v1, a3)
        u295.schedulePendingInteractions(v1, a2)

        if u305 == 0 then
            u327 = now() + 500
            flushSyncCallbackQueue()
        end
    else
        u295.schedulePendingInteractions(v1, a2)
        u295.performSyncWorkOnRoot(v1)
    end

    u325 = v1

    return v1
end

function u295.markUpdateLaneFromFiberToRoot(a1, a2)
    -- Line: 749
    -- upvalues: mergeLanes (val), __DEV__ (val), ReactFiberFlags (val), u295 (val), ReactWorkTags (val)
    local alternate_2
    a1.lanes = mergeLanes(a1.lanes, a2)
    local alternate = a1.alternate

    if alternate ~= nil then
        alternate.lanes = mergeLanes(alternate.lanes, a2)
    end

    if __DEV__
        and alternate == nil
        and (bit32.band(a1.flags, (bit32.bor(ReactFiberFlags.Placement, ReactFiberFlags.Hydrating))))
            ~= ReactFiberFlags.NoFlags then
        u295.warnAboutUpdateOnNotYetMountedFiberInDEV(a1)
    end

    local v1 = a1
    local return_ = a1.return_
    local v2, v3 = a2, a1

    while return_ ~= nil do
        return_.childLanes = mergeLanes(return_.childLanes, v2)
        alternate_2 = return_.alternate

        if alternate_2 ~= nil then
            alternate_2.childLanes = mergeLanes(alternate_2.childLanes, v2)
        elseif __DEV__
            and (bit32.band(return_.flags, (bit32.bor(ReactFiberFlags.Placement, ReactFiberFlags.Hydrating))))
                ~= ReactFiberFlags.NoFlags then
            u295.warnAboutUpdateOnNotYetMountedFiberInDEV(v3)
        end

        v1 = return_
        return_ = return_.return_
    end

    if v1.tag == ReactWorkTags.HostRoot then
        return v1.stateNode
    end

    return nil
end

function u218(a1, a2)
    -- Line: 804
    -- upvalues: markStarvedLanesAsExpired (val), u306 (ref), NoLanes (ref), ReactFiberLane (val), getNextLanes (val)
    -- upvalues: returnNextLanesPriority (val), cancelCallback (val), scheduleSyncCallback (val)
    -- upvalues: RobloxReactProfiling (val), u295 (val), scheduleCallback (val), ImmediatePriority (val)
    -- upvalues: lanePriorityToSchedulerPriority (val)
    -- types: a2: number
    local callbackNode = a1.callbackNode
    markStarvedLanesAsExpired(a1, a2)

    local v1 = getNextLanes(a1, if a1 ~= u306 then ReactFiberLane.NoLanes else NoLanes)
    local v2 = returnNextLanesPriority()

    if v1 == ReactFiberLane.NoLanes then
        if callbackNode ~= nil then
            cancelCallback(callbackNode)

            a1.callbackNode = nil
            a1.callbackPriority = ReactFiberLane.NoLanePriority
        end

        return
    end

    if callbackNode ~= nil then
        if a1.callbackPriority == v2 then
            return
        end

        cancelCallback(callbackNode)
    end

    local v3 = if v2 == ReactFiberLane.SyncLanePriority then
        scheduleSyncCallback(function() -- Line: 849; upvalues: RobloxReactProfiling (upval), a1 (val), u295 (upval)
            local v1 = RobloxReactProfiling.profileRootBeforeUnitOfWork(a1)
            local v2 = u295.performSyncWorkOnRoot(a1)

            RobloxReactProfiling.profileRootAfterYielding(v1)

            return v2
        end)
    else
        if v2 ~= ReactFiberLane.SyncBatchedLanePriority then
            scheduleCallback(
                lanePriorityToSchedulerPriority(v2),
                function() -- Line: 867; upvalues: RobloxReactProfiling (upval), a1 (val), u295 (upval)
                    local v1 = RobloxReactProfiling.profileRootBeforeUnitOfWork(a1)
                    local v2 = u295.performConcurrentWorkOnRoot(a1)

                    RobloxReactProfiling.profileRootAfterYielding(v1)

                    return v2
                end
            )
        else
            scheduleCallback(
                ImmediatePriority,
                function() -- Line: 857; upvalues: RobloxReactProfiling (upval), a1 (val), u295 (upval)
                    local v1 = RobloxReactProfiling.profileRootBeforeUnitOfWork(a1)
                    local v2 = u295.performSyncWorkOnRoot(a1)

                    RobloxReactProfiling.profileRootAfterYielding(v1)

                    return v2
                end
            )
    a1.callbackPriority = v2
    a1.callbackNode = v3
end

function u295.performConcurrentWorkOnRoot(a1)
    -- Line: 883
    -- upvalues: u343 (ref), NoTimestamp (val), NoLanes_6 (ref), ReactFiberLane (val), NoLanes_7 (ref), invariant (val)
    -- upvalues: u305 (ref), u16 (val), getNextLanes (val), u306 (ref), NoLanes (ref), u295 (val)
    -- upvalues: includesSomeLane (val), NoLanes_2 (ref), NoLanes_3 (ref), u103 (val)
    -- upvalues: getLanesToRetrySynchronouslyOnError (val), u314 (ref), u218 (ref), now (val)
    -- upvalues: RobloxReactProfiling (val)
    u343 = NoTimestamp
    NoLanes_6 = ReactFiberLane.NoLanes
    NoLanes_7 = ReactFiberLane.NoLanes

    invariant(bit32.band(u305, 48) == 0, "Should not already be working.")

    local callbackNode = a1.callbackNode

    if u16.flushPassiveEffects() and a1.callbackNode ~= callbackNode then
        return nil
    end

    local v1 = getNextLanes(a1, if a1 ~= u306 then ReactFiberLane.NoLanes else NoLanes)

    if v1 == ReactFiberLane.NoLanes then
        return nil
    end

    local v2 = u295.renderRootConcurrent(a1, v1)

    if includesSomeLane(NoLanes_2, NoLanes_3) then
        u295.prepareFreshStack(a1, ReactFiberLane.NoLanes)
    elseif v2 ~= 0 then
        if v2 == 2 then
            u305 = bit32.bor(u305, 64)

            if a1.hydrate then
                a1.hydrate = false
                u103.clearContainer(a1.containerInfo)
            end

            v1 = getLanesToRetrySynchronouslyOnError(a1)

            if v1 ~= ReactFiberLane.NoLanes then
                v2 = u295.renderRootSync(a1, v1)
            end
        end

        if v2 == 1 then
            local v3 = u314
            u295.prepareFreshStack(a1, ReactFiberLane.NoLanes)
            u295.markRootSuspended(a1, v1)
            u218(a1, now())
            error(v3)
        end

        a1.finishedWork = a1.current.alternate
        a1.finishedLanes = v1

        u295.finishConcurrentRender(a1, v2, v1)
    end

    u218(a1, now())

    if a1.callbackNode == callbackNode then
        return function() -- Line: 978; upvalues: RobloxReactProfiling (upval), a1 (val), u295 (upval)
            local v1 = RobloxReactProfiling.profileRootBeforeUnitOfWork(a1)
            local v2 = u295.performConcurrentWorkOnRoot(a1)

            RobloxReactProfiling.profileRootAfterYielding(v1)

            return v2
        end
    end

    return nil
end

local u356 = 0
local u357 = false

function shouldForceFlushFallbacksInDEV() -- Line: 995; upvalues: __DEV__ (val), u356 (ref)
    return __DEV__ and u356 > 0
end

function u295.finishConcurrentRender(a1, a2, a3)
    -- Line: 1000
    -- upvalues: invariant (val), u295 (val), includesOnlyRetries (val), u326 (ref), now (val), getNextLanes (val)
    -- upvalues: ReactFiberLane (val), isSubsetOfLanes (val), u16 (val), markRootPinged (val), u103 (val)
    -- upvalues: includesOnlyTransitions (val)
    if a2 ~= 0 and a2 ~= 1 then
        local v1

        if a2 == 2 then
            u295.commitRoot(a1)
            return
        end

        if a2 == 3 then
            u295.markRootSuspended(a1, a3)

            if includesOnlyRetries(a3) and not shouldForceFlushFallbacksInDEV() then
                v1 = u326 + 500 - now()

                if v1 > 10 then
                    if (getNextLanes(a1, ReactFiberLane.NoLanes)) ~= ReactFiberLane.NoLanes then
                        return
                    end

                    local suspendedLanes = a1.suspendedLanes

                    if not isSubsetOfLanes(suspendedLanes, a3) then
                        markRootPinged(a1, suspendedLanes, (u16.requestEventTime()))
                        return
                    end

                    a1.timeoutHandle = u103.scheduleTimeout(
                        function() -- Line: 1049; upvalues: u295 (upval), a1 (val)
                            return u295.commitRoot(a1)
                        end,
                        v1
                    )

                    return
                end
            end

            u295.commitRoot(a1)

            return
        end

        if a2 ~= 4 then
            if a2 == 5 then
                u295.commitRoot(a1)
                return
            end

            invariant(false, "Unknown root exit status.")

            return
        end

        u295.markRootSuspended(a1, a3)

        if includesOnlyTransitions(a3) then
            return
        end

        if not shouldForceFlushFallbacksInDEV() then
            v1 = ReactFiberLane.getMostRecentEventTime(a1, a3)
            local v2 = now() - v1
            v1 = jnd(v2) - v2

            if v1 > 10 then
                a1.timeoutHandle = u103.scheduleTimeout(
                    function() -- Line: 1084; upvalues: u295 (upval), a1 (val)
                        return u295.commitRoot(a1)
                    end,
                    v1
                )
                return
            end
        end

        u295.commitRoot(a1)

        return
    end

    invariant(false, "Root did not complete. This is a bug in React.")
end

function u295.markRootSuspended(a1, a2)
    -- Line: 1100
    -- upvalues: removeLanes (val), NoLanes_4 (ref), NoLanes_3 (ref), ReactFiberLane (val)
    ReactFiberLane.markRootSuspended(a1, (removeLanes(removeLanes(a2, NoLanes_4), NoLanes_3)))
end

function u295.performSyncWorkOnRoot(a1)
    -- Line: 1112
    -- upvalues: invariant (val), u305 (ref), u16 (val), u306 (ref), includesSomeLane (val), NoLanes (ref), u295 (val)
    -- upvalues: NoLanes_2 (ref), NoLanes_3 (ref), getNextLanes (val), ReactFiberLane (val), LegacyRoot (val)
    -- upvalues: u103 (val), getLanesToRetrySynchronouslyOnError (val), u314 (ref), u218 (ref), now (val)
    local v1, v2
    invariant(bit32.band(u305, 48) == 0, "Should not already be working.")
    u16.flushPassiveEffects()

    if a1 ~= u306 or not includesSomeLane(a1.expiredLanes, NoLanes) then
        v2 = u295.renderRootSync(a1, (getNextLanes(a1, ReactFiberLane.NoLanes)))
    else
        v1 = NoLanes
        v2 = u295.renderRootSync(a1, v1)

        if includesSomeLane(NoLanes_2, NoLanes_3) then
            v1 = getNextLanes(a1, v1)
            v2 = u295.renderRootSync(a1, v1)
        end
    end

    if a1.tag ~= LegacyRoot and v2 == 2 then
        u305 = bit32.bor(u305, 64)

        if a1.hydrate then
            a1.hydrate = false
            u103.clearContainer(a1.containerInfo)
        end

        v1 = getLanesToRetrySynchronouslyOnError(a1)

        if v1 ~= ReactFiberLane.NoLanes then
            v2 = u295.renderRootSync(a1, v1)
        end
    end

    if v2 == 1 then
        local v3 = u314
        u295.prepareFreshStack(a1, ReactFiberLane.NoLanes)
        u295.markRootSuspended(a1, v1)
        u218(a1, now())
        error(v3)
    end

    a1.finishedWork = a1.current.alternate
    a1.finishedLanes = v1

    u295.commitRoot(a1)
    u218(a1, now())

    return nil
end

function u16.flushRoot(a1, a2)
    -- Line: 1194
    -- upvalues: markRootExpired (val), u218 (ref), now (val), u305 (ref), u327 (ref), flushSyncCallbackQueue (val)
    markRootExpired(a1, a2)
    u218(a1, now())

    if bit32.band(u305, 48) == 0 then
        u327 = now() + 500
        flushSyncCallbackQueue()
    end
end

function u16.getExecutionContext() -- Line: 1206; upvalues: u305 (ref)
    return u305
end

function u16.flushDiscreteUpdates()
    -- Line: 1210
    -- upvalues: u305 (ref), __DEV__ (val), console (val), u295 (val), u16 (val)
    if bit32.band(u305, 49) == 0 then
        u295.flushPendingDiscreteUpdates()
        u16.flushPassiveEffects()

        return
    end

    if __DEV__ and bit32.band(u305, 16) ~= 0 then
        console.error("unstable_flushDiscreteUpdates: Cannot flush updates when React is already rendering.")
    end
end

function u16.deferredUpdates(a1)
    -- Line: 1240
    -- upvalues: ReactFeatureFlags (val), getCurrentUpdateLanePriority (val), __YOLO__ (val)
    -- upvalues: setCurrentUpdateLanePriority (val), ReactFiberLane (val), runWithPriority (val), describeError (val)
    -- upvalues: NormalPriority (val)
    -- types: a1: function
    local v1, v2

    if not ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
        return runWithPriority(NormalPriority, a1)
    end

    local v3 = getCurrentUpdateLanePriority()

    if __YOLO__ then
        v1 = true
        setCurrentUpdateLanePriority(ReactFiberLane.DefaultLanePriority)

        v2 = runWithPriority(NormalPriority, a1)
    else
        setCurrentUpdateLanePriority(ReactFiberLane.DefaultLanePriority)

        local success, result = xpcall(runWithPriority, describeError, NormalPriority, a1)
        v1 = success
        v2 = result
    end

    setCurrentUpdateLanePriority(v3)

    if v1 then
        return v2
    end

    error(v2)
end

function u295.flushPendingDiscreteUpdates()
    -- Line: 1269
    -- upvalues: u338 (ref), markDiscreteUpdatesExpired (val), u218 (ref), now (val), flushSyncCallbackQueue (val)
    if u338 ~= nil then
        local v1 = u338
        u338 = nil

        v1:forEach(function(a1) -- Line: 1275; upvalues: markDiscreteUpdatesExpired (upval), u218 (upval), now (upval)
            markDiscreteUpdatesExpired(a1)
            u218(a1, now())
        end)
    end

    flushSyncCallbackQueue()
end

function u16.batchedUpdates(a1, a2)
    -- Line: 1284
    -- upvalues: u305 (ref), __YOLO__ (val), describeError (val), u327 (ref), now (val), flushSyncCallbackQueue (val)
    -- types: a1: function
    local v1, v2
    local v3 = u305
    u305 = bit32.bor(u305, 1)

    if __YOLO__ then
        v1 = true
        v2 = a1(a2)
    else
        local success, result = xpcall(a1, describeError, a2)
        v1 = success
        v2 = result
    end

    if v3 == 0 then
        u327 = now() + 500
        flushSyncCallbackQueue()
    end

    if v1 then
        return v2
    end

    error(v2)
end

function u16.batchedEventUpdates(a1, a2)
    -- Line: 1312
    -- upvalues: u305 (ref), __YOLO__ (val), describeError (val), u327 (ref), now (val), flushSyncCallbackQueue (val)
    -- types: a1: function
    local v1, v2
    local v3 = u305
    u305 = bit32.bor(u305, 2)

    if __YOLO__ then
        v1 = true
        v2 = a1(a2)
    else
        local success, result = xpcall(a1, describeError, a2)
        v1 = success
        v2 = result
    end

    if v3 == 0 then
        u327 = now() + 500
        flushSyncCallbackQueue()
    end

    if v1 then
        return v2
    end

    error(v2)
end

function u16.discreteUpdates(a1, a2, a3, a4, a5)
    -- Line: 1340
    -- upvalues: u305 (ref), ReactFeatureFlags (val), getCurrentUpdateLanePriority (val)
    -- upvalues: setCurrentUpdateLanePriority (val), ReactFiberLane (val), runWithPriority (val), describeError (val)
    -- upvalues: UserBlockingPriority (val), u327 (ref), now (val), flushSyncCallbackQueue (val)
    -- types: a1: function
    local v1 = u305
    u305 = bit32.bor(u305, 4)

    if not ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
        local success_2, result_2 = xpcall(
            runWithPriority,
            describeError,
            UserBlockingPriority,
            function() -- Line: 1376; upvalues: a1 (val), a2 (val), a3 (val), a4 (val), a5 (val)
                return a1(a2, a3, a4, a5)
            end
        )

        if v1 == 0 then
            u327 = now() + 500
            flushSyncCallbackQueue()
        end

        if success_2 then
            return result_2
        end

        error(result_2)

        return
    end

    local v2 = getCurrentUpdateLanePriority()
    setCurrentUpdateLanePriority(ReactFiberLane.InputDiscreteLanePriority)

    local success, result = xpcall(
        runWithPriority,
        describeError,
        UserBlockingPriority,
        function() -- Line: 1352; upvalues: a1 (val), a2 (val), a3 (val), a4 (val), a5 (val)
            return a1(a2, a3, a4, a5)
        end
    )
    setCurrentUpdateLanePriority(v2)

    if v1 == 0 then
        u327 = now() + 500
        flushSyncCallbackQueue()
    end

    if success then
        return result
    end

    error(result)
end

function u16.unbatchedUpdates(a1, a2)
    -- Line: 1397
    -- upvalues: u305 (ref), __YOLO__ (val), describeError (val), u327 (ref), now (val), flushSyncCallbackQueue (val)
    -- types: a1: function
    local v1, v2
    local v3 = u305
    u305 = bit32.band(u305, 4294967294)
    u305 = bit32.bor(u305, 8)

    if __YOLO__ then
        v1 = true
        v2 = a1(a2)
    else
        local success, result = xpcall(a1, describeError, a2)
        v1 = success
        v2 = result
    end

    if v3 == 0 then
        u327 = now() + 500
        flushSyncCallbackQueue()
    end

    if v1 then
        return v2
    end

    error(v2)
end

function u16.flushSync(a1, a2)
    -- Line: 1425
    -- upvalues: u305 (ref), __DEV__ (val), console (val), ReactFeatureFlags (val), getCurrentUpdateLanePriority (val)
    -- upvalues: setCurrentUpdateLanePriority (val), ReactFiberLane (val), __YOLO__ (val), runWithPriority (val)
    -- upvalues: describeError (val), ImmediatePriority (val), flushSyncCallbackQueue (val)
    -- types: a1: function
    local v1, v2, v3
    local v4 = u305

    if bit32.band(v4, 48) ~= 0 then
        if __DEV__ then
            console.error("flushSync was called from inside a lifecycle method. React cannot flush when React is already rendering. Consider moving this call to a scheduler task or micro task.")
        end

        return a1(a2)
    end

    u305 = bit32.bor(u305, 1)

    if not ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
        if __YOLO__ then
            v1 = true
            v2 = if not a1 then
                nil
            else
                runWithPriority(
                    ImmediatePriority,
                    function() -- Line: 1510; upvalues: a1 (val), a2 (val)
                        return a1(a2)
                    end
                )
        elseif not a1 then
            v1 = true
            v2 = nil
        else
            local success_2, result_2 = xpcall(
                runWithPriority,
                describeError,
                ImmediatePriority,
                function() -- Line: 1498; upvalues: a1 (val), a2 (val)
                    return a1(a2)
                end
            )
            v1 = success_2
            v2 = result_2
        end

        u305 = v4
        flushSyncCallbackQueue()

        if not v1 then
            error(v2)
        end

        return v2
    end

    v1 = getCurrentUpdateLanePriority()
    setCurrentUpdateLanePriority(ReactFiberLane.SyncLanePriority)

    if __YOLO__ then
        v2 = true
        setCurrentUpdateLanePriority(ReactFiberLane.SyncLanePriority)

        v3 = if not a1 then
            nil
        else
            runWithPriority(
                ImmediatePriority,
                function() -- Line: 1468; upvalues: a1 (val), a2 (val)
                    return a1(a2)
                end
            )
    elseif not a1 then
        v2 = true
        v3 = nil
    else
        local success, result = xpcall(
            runWithPriority,
            describeError,
            ImmediatePriority,
            function() -- Line: 1455; upvalues: a1 (val), a2 (val)
                return a1(a2)
            end
        )
        v2 = success
        v3 = result
    end

    setCurrentUpdateLanePriority(v1)

    u305 = v4
    flushSyncCallbackQueue()

    if not v2 then
        error(v3)
    end

    return v3
end

function u16.flushControlled(a1)
    -- Line: 1531
    -- upvalues: u305 (ref), ReactFeatureFlags (val), getCurrentUpdateLanePriority (val)
    -- upvalues: setCurrentUpdateLanePriority (val), ReactFiberLane (val), runWithPriority (val), describeError (val)
    -- upvalues: ImmediatePriority (val), u327 (ref), now (val), flushSyncCallbackQueue (val)
    -- types: a1: function
    local v1 = u305
    u305 = bit32.bor(u305, 1)

    if not ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
        local success_2, result_2 = xpcall(runWithPriority, describeError, ImmediatePriority, a1)

        if v1 == 0 then
            u327 = now() + 500
            flushSyncCallbackQueue()
        end

        if not success_2 then
            error(result_2)
        end

        return
    end

    local v2 = getCurrentUpdateLanePriority()
    setCurrentUpdateLanePriority(ReactFiberLane.SyncLanePriority)

    local success, result = xpcall(runWithPriority, describeError, ImmediatePriority, a1)
    setCurrentUpdateLanePriority(v2)

    if v1 == 0 then
        u327 = now() + 500
        flushSyncCallbackQueue()
    end

    if success then
        return
    end

    error(result)
end

function u16.pushRenderLanes(a1, a2)
    -- Line: 1571
    -- upvalues: push (val), u312 (val), u16 (val), mergeLanes (val), NoLanes_2 (ref)
    push(u312, u16.subtreeRenderLanes, a1)

    u16.subtreeRenderLanes = mergeLanes(u16.subtreeRenderLanes, a2)
    NoLanes_2 = mergeLanes(NoLanes_2, a2)
end

function u16.popRenderLanes(a1) -- Line: 1577; upvalues: u16 (val), u312 (val), pop (val)
    u16.subtreeRenderLanes = u312.current
    pop(u312, a1)
end

function u295.prepareFreshStack(a1, a2)
    -- Line: 1582
    -- upvalues: ReactFiberLane (val), u103 (val), u307 (ref), unwindInterruptedWork (val), u306 (ref), u108 (val)
    -- upvalues: NoLanes (ref), u16 (val), NoLanes_2 (ref), u313 (ref), u314 (ref), workInProgressRootSkippedLanes (val)
    -- upvalues: NoLanes_3 (ref), NoLanes_4 (ref), ReactFeatureFlags (val), u342 (ref), __DEV__ (val), u250 (val)
    a1.finishedWork = nil
    a1.finishedLanes = ReactFiberLane.NoLanes
    local timeoutHandle = a1.timeoutHandle

    if timeoutHandle ~= u103.noTimeout then
        a1.timeoutHandle = u103.noTimeout
        u103.cancelTimeout(timeoutHandle)
    end

    if u307 ~= nil then
        local return_ = u307.return_

        while return_ ~= nil do
            unwindInterruptedWork(return_)

            return_ = return_.return_
        end
    end

    u306 = a1
    u307 = u108.createWorkInProgress(a1.current, nil)
    NoLanes = a2
    u16.subtreeRenderLanes = a2
    NoLanes_2 = a2
    u313 = 0
    u314 = nil

    workInProgressRootSkippedLanes(ReactFiberLane.NoLanes)

    NoLanes_3 = ReactFiberLane.NoLanes
    NoLanes_4 = ReactFiberLane.NoLanes

    if ReactFeatureFlags.enableSchedulerTracing then
        u342 = nil
    end

    if __DEV__ then
        u250.discardPendingWarnings()
    end
end

function u295.handleError(a1, a2)
    -- Line: 1622
    -- upvalues: u307 (ref), resetContextDependencies (val), u219 (val), u222 (ref), resetCurrentFiber (val)
    -- upvalues: ReactCurrentOwner (val), u313 (ref), u314 (ref), ReactFeatureFlags (val), ReactTypeOfMode (val)
    -- upvalues: u241 (val), throwException (val), NoLanes (ref), u16 (val), u295 (val)
    local err, success

    while true do
        local return_ = u307
        success, err = pcall(function()
            -- Line: 1626
            -- upvalues: resetContextDependencies (upval), u219 (upval), u222 (upval), resetCurrentFiber (upval)
            -- upvalues: ReactCurrentOwner (upval), return_ (ref), u313 (upval), u314 (upval), a2 (ref), u307 (upval)
            -- upvalues: ReactFeatureFlags (upval), ReactTypeOfMode (upval), u241 (upval), throwException (upval)
            -- upvalues: a1 (val), NoLanes (upval), u16 (upval), u295 (upval)
            resetContextDependencies()

            if not u219.resetHooksAfterThrowRef then
                u222 = require(script.Parent["ReactFiberHooks.new"])
                u219.resetHooksAfterThrowRef = u222.resetHooksAfterThrow
                u219.ContextOnlyDispatcherRef = u222.ContextOnlyDispatcher
                u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = u222.getIsUpdatingOpaqueValueInRenderPhaseInDEV
            end

            u219.resetHooksAfterThrowRef()
            resetCurrentFiber()

            ReactCurrentOwner.current = nil

            if return_ ~= nil and return_.return_ ~= nil then
                if ReactFeatureFlags.enableProfilerTimer
                    and bit32.band(return_.mode, ReactTypeOfMode.ProfileMode) ~= 0 then
                    u241.stopProfilerTimerIfRunningAndRecordDelta(return_, true)
                end

                throwException(a1, return_.return_, return_, a2, NoLanes, u16.onUncaughtError, u16.renderDidError)
                u295.completeUnitOfWork(return_)

                return
            end

            u313 = 1
            u314 = a2
            u307 = nil
        end)

        if success then
            break
        end

        a2 = err

        if u307 ~= return_ or return_ == nil then
            return_ = u307
        else
            return_ = return_.return_
            u307 = return_
        end
    end
end

function u295.pushDispatcher() -- Line: 1701; upvalues: ReactCurrentDispatcher (val), u219 (val), u222 (ref)
    local current = ReactCurrentDispatcher.current

    if not u219.ContextOnlyDispatcherRef then
        u222 = require(script.Parent["ReactFiberHooks.new"])
        u219.resetHooksAfterThrowRef = u222.resetHooksAfterThrow
        u219.ContextOnlyDispatcherRef = u222.ContextOnlyDispatcher
        u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = u222.getIsUpdatingOpaqueValueInRenderPhaseInDEV
    end

    ReactCurrentDispatcher.current = u219.ContextOnlyDispatcherRef

    if current ~= nil then
        return current
    end

    if not u219.ContextOnlyDispatcherRef then
        u222 = require(script.Parent["ReactFiberHooks.new"])
        u219.resetHooksAfterThrowRef = u222.resetHooksAfterThrow
        u219.ContextOnlyDispatcherRef = u222.ContextOnlyDispatcher
        u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = u222.getIsUpdatingOpaqueValueInRenderPhaseInDEV
    end

    return u219.ContextOnlyDispatcherRef
end

function u295.popDispatcher(a1) -- Line: 1718; upvalues: ReactCurrentDispatcher (val)
    ReactCurrentDispatcher.current = a1
end

function u295.pushInteractions(a1) -- Line: 1722; upvalues: ReactFeatureFlags (val), __interactionsRef (val)
    if not ReactFeatureFlags.enableSchedulerTracing then
        return nil
    end

    local current = __interactionsRef.current
    __interactionsRef.current = a1.memoizedInteractions

    return current
end

function u295.popInteractions(a1) -- Line: 1731; upvalues: ReactFeatureFlags (val), __interactionsRef (val)
    if ReactFeatureFlags.enableSchedulerTracing then
        __interactionsRef.current = a1
    end
end

function u16.markCommitTimeOfFallback() -- Line: 1737; upvalues: u326 (ref), now (val)
    u326 = now()
end

function u16.markSkippedUpdateLanes(a1) -- Line: 1741; upvalues: u321 (val)
    u321.markSkippedUpdateLanes(a1)
end

function u16.renderDidSuspend() -- Line: 1745; upvalues: u313 (ref)
    if u313 == 0 then
        u313 = 3
    end
end

function u16.renderDidSuspendDelayIfPossible()
    -- Line: 1751
    -- upvalues: u313 (ref), u306 (ref), includesNonIdleWork (val), workInProgressRootSkippedLanes (val)
    -- upvalues: NoLanes_3 (ref), u295 (val), NoLanes (ref)
    if u313 == 0 or u313 == 3 then
        u313 = 4
    end

    if u306 ~= nil then
        if includesNonIdleWork(workInProgressRootSkippedLanes()) or includesNonIdleWork(NoLanes_3) then
            u295.markRootSuspended(u306, NoLanes)
        end
    end
end

function u16.renderDidError() -- Line: 1779; upvalues: u313 (ref)
    if u313 ~= 5 then
        u313 = 2
    end
end

function u16.renderHasNotSuspendedYet() -- Line: 1787; upvalues: u313 (ref)
    return u313 == 0
end

function u295.renderRootSync(a1, a2)
    -- Line: 1793
    -- upvalues: u305 (ref), u295 (val), u306 (ref), NoLanes (ref), __DEV__ (val), enableDebugTracing (val), u86 (val)
    -- upvalues: enableSchedulingProfiler (val), SchedulingProfiler (val), __YOLO__ (val), describeError (val)
    -- upvalues: resetContextDependencies (val), ReactFeatureFlags (val), u307 (ref), invariant (val)
    -- upvalues: ReactFiberLane (val), u313 (ref)
    local result, success, v1, v2
    local v3 = u305
    u305 = bit32.bor(u305, 16)
    local v4 = u295.pushDispatcher()

    if u306 ~= a1 or NoLanes ~= a2 then
        u295.prepareFreshStack(a1, a2)
        u295.startWorkOnPendingInteractions(a1, a2)
    end

    local v5 = u295.pushInteractions(a1)

    if __DEV__ and enableDebugTracing then
        u86.logRenderStarted(a2)
    end

    if enableSchedulingProfiler then
        SchedulingProfiler.markRenderStarted(a2)
    end

    while true do
        v2 = nil

        if __YOLO__ then
            v1 = true
            u295.workLoopSync()
        else
            success, result = xpcall(u295.workLoopSync, describeError)
            v1 = success
            v2 = result
        end

        if v1 then
            break
        end

        u295.handleError(a1, v2)
    end

    resetContextDependencies()

    if ReactFeatureFlags.enableSchedulerTracing then
        u295.popInteractions(v5)
    end

    u305 = v3
    u295.popDispatcher(v4)

    if u307 ~= nil then
        invariant(false, "Cannot commit an incomplete root. This error is likely caused by a bug in React. Please file an issue.")
    end

    if __DEV__ and enableDebugTracing then
        u86.logRenderStopped()
    end

    if enableSchedulingProfiler then
        SchedulingProfiler.markRenderStopped()
    end

    u306 = nil
    NoLanes = ReactFiberLane.NoLanes

    return u313
end

function u295.workLoopSync() -- Line: 1869; upvalues: u307 (ref), u295 (val)
    while u307 ~= nil do
        u295.performUnitOfWork(u307)
    end
end

function u295.renderRootConcurrent(a1, a2)
    -- Line: 1876
    -- upvalues: u305 (ref), u295 (val), u306 (ref), NoLanes (ref), u327 (ref), now (val), __DEV__ (val)
    -- upvalues: enableDebugTracing (val), u86 (val), enableSchedulingProfiler (val), SchedulingProfiler (val)
    -- upvalues: __YOLO__ (val), describeError (val), resetContextDependencies (val), ReactFeatureFlags (val)
    -- upvalues: u307 (ref), ReactFiberLane (val), u313 (ref)
    local result, success, v1, v2
    local v3 = u305
    u305 = bit32.bor(u305, 16)
    local v4 = u295.pushDispatcher()

    if u306 ~= a1 or NoLanes ~= a2 then
        u327 = now() + 500
        u295.prepareFreshStack(a1, a2)
        u295.startWorkOnPendingInteractions(a1, a2)
    end

    local v5 = u295.pushInteractions(a1)

    if __DEV__ and enableDebugTracing then
        u86.logRenderStarted(a2)
    end

    if enableSchedulingProfiler then
        SchedulingProfiler.markRenderStarted(a2)
    end

    while true do
        if __YOLO__ then
            v1 = true
            v2 = "break"

            u295.workLoopConcurrent()
        else
            success, result = xpcall(u295.workLoopConcurrent, describeError)
            v2 = result

            if success then
                v2 = "break"
            end
        end

        if v2 == "break" then
            break
        end

        if not v1 then
            u295.handleError(a1, v2)
        end
    end

    resetContextDependencies()

    if ReactFeatureFlags.enableSchedulerTracing then
        u295.popInteractions(v5)
    end

    u295.popDispatcher(v4)

    u305 = v3

    if __DEV__ and enableDebugTracing then
        u86.logRenderStopped()
    end

    if u307 ~= nil then
        if enableSchedulingProfiler then
            SchedulingProfiler.markRenderYielded()
        end

        return 0
    end

    if enableSchedulingProfiler then
        SchedulingProfiler.markRenderStopped()
    end

    u306 = nil
    NoLanes = ReactFiberLane.NoLanes

    return u313
end

function u295.workLoopConcurrent() -- Line: 1960; upvalues: u307 (ref), shouldYield (val), u295 (val)
    while u307 ~= nil do
        if shouldYield() then
            break
        end

        u295.performUnitOfWork(u307)
    end
end

if not ReactFeatureFlags.enableWorkLoopTrims then
    function u295.performUnitOfWork(a1)
        -- Line: 2016
        -- upvalues: RobloxReactProfiling (val), setCurrentFiber (val), ReactFeatureFlags (val), ReactTypeOfMode (val)
        -- upvalues: u241 (val), u295 (val), u16 (val), resetCurrentFiber (val), u307 (ref), ReactCurrentOwner (val)
        local v1
        local v2 = RobloxReactProfiling.profileUnitOfWorkBefore(a1)
        local alternate = a1.alternate

        setCurrentFiber(a1)

        if not ReactFeatureFlags.enableProfilerTimer
            or (bit32.band(a1.mode, ReactTypeOfMode.ProfileMode)) == ReactTypeOfMode.NoMode then
            v1 = u295.beginWork(alternate, a1, u16.subtreeRenderLanes)
        else
            u241.startProfilerTimer(a1)

            v1 = u295.beginWork(alternate, a1, u16.subtreeRenderLanes)
            u241.stopProfilerTimerIfRunningAndRecordDelta(a1, true)
        end

        resetCurrentFiber()

        a1.memoizedProps = a1.pendingProps

        if v1 ~= nil then
            u307 = v1
        else
            u295.completeUnitOfWork(a1)
        end

        ReactCurrentOwner.current = nil
        RobloxReactProfiling.profileUnitOfWorkAfter(v2)
    end
else
    function u295.performUnitOfWork(a1)
        -- Line: 1968
        -- upvalues: RobloxReactProfiling (val), __DEV__ (val), setCurrentFiber (val), ReactFeatureFlags (val)
        -- upvalues: ReactTypeOfMode (val), u241 (val), u295 (val), u16 (val), resetCurrentFiber (val), u307 (ref)
        -- upvalues: ReactCurrentOwner (val)
        local v1
        local enableUnitOfWorkProfiling = RobloxReactProfiling.enableUnitOfWorkProfiling
        local v2 = nil

        if enableUnitOfWorkProfiling then
            v2 = RobloxReactProfiling.profileUnitOfWorkBefore(a1)
        end

        local alternate = a1.alternate

        if __DEV__ then
            setCurrentFiber(a1)
        end

        if not ReactFeatureFlags.enableProfilerTimer
            or (bit32.band(a1.mode, ReactTypeOfMode.ProfileMode)) == ReactTypeOfMode.NoMode then
            v1 = u295.beginWork(alternate, a1, u16.subtreeRenderLanes)
        else
            u241.startProfilerTimer(a1)

            v1 = u295.beginWork(alternate, a1, u16.subtreeRenderLanes)
            u241.stopProfilerTimerIfRunningAndRecordDelta(a1, true)
        end

        if __DEV__ then
            resetCurrentFiber()
        end

        a1.memoizedProps = a1.pendingProps

        if v1 ~= nil then
            u307 = v1
        else
            u295.completeUnitOfWork(a1)
        end

        ReactCurrentOwner.current = nil

        if enableUnitOfWorkProfiling then
            RobloxReactProfiling.profileUnitOfWorkAfter(v2)
        end
    end
end

function u295.completeUnitOfWork(a1)
    -- Line: 2055
    -- upvalues: ReactFiberFlags (val), ReactFeatureFlags (val), __DEV__ (val), setCurrentFiber (val)
    -- upvalues: ReactTypeOfMode (val), u16 (val), u219 (val), u241 (val), resetCurrentFiber (val), u307 (ref)
    -- upvalues: unwindWork (val), u313 (ref)
    local alternate, child, return_, sibling, subtreeRenderLanes, subtreeRenderLanes_2, v1
    local v2 = a1

    repeat
        alternate = v2.alternate
        return_ = v2.return_
        v1 = bit32.band(v2.flags, ReactFiberFlags.Incomplete)

        if v1 ~= ReactFiberFlags.NoFlags then
            v1 = unwindWork(v2, u16.subtreeRenderLanes)

            if v1 ~= nil then
                v1.flags = bit32.band(v1.flags, ReactFiberFlags.HostEffectMask)
                u307 = v1

                return
            end

            if ReactFeatureFlags.enableProfilerTimer
                and (bit32.band(v2.mode, ReactTypeOfMode.ProfileMode))
                    ~= ReactTypeOfMode.NoMode then
                u241.stopProfilerTimerIfRunningAndRecordDelta(v2, false)

                v1 = v2.actualDuration or 0
                child = v2.child

                while child ~= nil do
                    v1 = v1 + (child.actualDuration or 0)
                    child = child.sibling
                end

                v2.actualDuration = v1
            end

            if return_ ~= nil then
                return_.flags = bit32.bor(return_.flags, ReactFiberFlags.Incomplete)
                return_.subtreeFlags = ReactFiberFlags.NoFlags
                return_.deletions = nil
            end
        else
            if not ReactFeatureFlags.enableWorkLoopTrims or __DEV__ then
                setCurrentFiber(v2)
            end

            if not ReactFeatureFlags.enableProfilerTimer then
                subtreeRenderLanes_2 = u16.subtreeRenderLanes

                if not u219.completeWorkRef then
                    u219.completeWorkRef = require(script.Parent["ReactFiberCompleteWork.new"]).completeWork
                end

                v1 = u219.completeWorkRef(alternate, v2, subtreeRenderLanes_2)
            elseif (bit32.band(v2.mode, ReactTypeOfMode.ProfileMode)) ~= ReactTypeOfMode.NoMode then
                u241.startProfilerTimer(v2)

                subtreeRenderLanes = u16.subtreeRenderLanes

                if not u219.completeWorkRef then
                    u219.completeWorkRef = require(script.Parent["ReactFiberCompleteWork.new"]).completeWork
                end

                v1 = u219.completeWorkRef(alternate, v2, subtreeRenderLanes)
                u241.stopProfilerTimerIfRunningAndRecordDelta(v2, false)
            else
                subtreeRenderLanes_2 = u16.subtreeRenderLanes

                if not u219.completeWorkRef then
                    u219.completeWorkRef = require(script.Parent["ReactFiberCompleteWork.new"]).completeWork
                end

                v1 = u219.completeWorkRef(alternate, v2, subtreeRenderLanes_2)
            end

            if not ReactFeatureFlags.enableWorkLoopTrims or __DEV__ then
                resetCurrentFiber()
            end

            if v1 ~= nil then
                u307 = v1
                return
            end
        end

        sibling = v2.sibling

        if sibling ~= nil then
            u307 = sibling
            return
        end

        u307 = return_
    until v2 == nil

    if u313 == 0 then
        u313 = 5
    end
end

function u295.commitRoot(a1)
    -- Line: 2176
    -- upvalues: getCurrentPriorityLevel (val), runWithPriority (val), ImmediatePriority (val)
    -- upvalues: RobloxReactProfiling (val), u295 (val)
    local u2 = getCurrentPriorityLevel()
    runWithPriority(
        ImmediatePriority,
        function() -- Line: 2178; upvalues: RobloxReactProfiling (upval), u295 (upval), a1 (val), u2 (val)
            RobloxReactProfiling.profileCommitBefore()

            local v1 = u295.commitRootImpl(a1, u2)
            RobloxReactProfiling.profileCommitAfter()

            return v1
        end
    )

    return nil
end

function u295.commitRootImpl(a1, a2)
    -- Line: 2189
    -- upvalues: u16 (val), u335 (ref), invariant (val), u305 (ref), __DEV__ (val), enableDebugTracing (val), u86 (val)
    -- upvalues: enableSchedulingProfiler (val), SchedulingProfiler (val), ReactFiberLane (val), mergeLanes (val)
    -- upvalues: markRootFinished (val), u338 (ref), hasDiscreteLanes (val), u306 (ref), u307 (ref), NoLanes (ref)
    -- upvalues: ReactFiberFlags (val), ReactFeatureFlags (val), getCurrentUpdateLanePriority (val)
    -- upvalues: setCurrentUpdateLanePriority (val), u295 (val), ReactCurrentOwner (val), u334 (ref)
    -- upvalues: scheduleCallback (val), NormalPriority (val), u346 (ref), u103 (val), u347 (ref), u241 (val)
    -- upvalues: setCurrentFiber (val), invokeGuardedCallback (val), recursivelyCommitLayoutEffects (val)
    -- upvalues: hasCaughtError (val), clearCaughtError (val), u293 (ref), resetCurrentFiber (val), __YOLO__ (val)
    -- upvalues: describeError (val), requestPaint (val), NoLanes_5 (ref), u336 (ref), u342 (ref), u333 (ref)
    -- upvalues: enableDoubleInvokingEffects (val), SyncLane (val), u340 (ref), u339 (ref), onCommitRoot (val)
    -- upvalues: onCommitRoot_2 (val), u218 (ref), now (val), u331 (ref), u332 (ref), flushSyncCallbackQueue (val)
    local result, success, v1, v2, v3, v4, v5

    repeat
        u16.flushPassiveEffects()
    until u335 == nil

    flushRenderPhaseStrictModeWarningsInDEV()
    invariant(bit32.band(u305, 48) == 0, "Should not already be working.")

    local finishedWork = a1.finishedWork
    local finishedLanes = a1.finishedLanes

    if __DEV__ and enableDebugTracing then
        u86.logCommitStarted(finishedLanes)
    end

    if enableSchedulingProfiler then
        SchedulingProfiler.markCommitStarted(finishedLanes)
    end

    if finishedWork == nil then
        if __DEV__ and enableDebugTracing then
            u86.logCommitStopped()
        end

        if enableSchedulingProfiler then
            SchedulingProfiler.markCommitStopped(a1)
        end

        return nil
    end

    a1.finishedWork = nil
    a1.finishedLanes = ReactFiberLane.NoLanes

    invariant(finishedWork ~= a1.current, "Cannot commit the same tree as before. This error is likely caused by a bug in React. Please file an issue.")

    a1.callbackNode = nil
    local v6 = mergeLanes(finishedWork.lanes, finishedWork.childLanes)

    markRootFinished(a1, v6)

    if u338 ~= nil and not hasDiscreteLanes(v6) and u338:has(a1) then
        u338:delete(a1)
    end

    if a1 == u306 then
        u306 = nil
        u307 = nil
        NoLanes = ReactFiberLane.NoLanes
    end

    local v7 = (bit32.band(finishedWork.subtreeFlags, (bit32.bor(ReactFiberFlags.BeforeMutationMask, ReactFiberFlags.MutationMask, ReactFiberFlags.LayoutMask, ReactFiberFlags.PassiveMask))))
        ~= ReactFiberFlags.NoFlags
    local v8 = (bit32.band(finishedWork.flags, (bit32.bor(ReactFiberFlags.BeforeMutationMask, ReactFiberFlags.MutationMask, ReactFiberFlags.LayoutMask, ReactFiberFlags.PassiveMask))))
        ~= ReactFiberFlags.NoFlags

    if v7 then
        v3 = nil

        if ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
            v3 = getCurrentUpdateLanePriority()
            setCurrentUpdateLanePriority(ReactFiberLane.SyncLanePriority)
        end

        v4 = u305
        u305 = bit32.bor(u305, 32)
        v5 = u295.pushInteractions(a1)
        ReactCurrentOwner.current = nil

        if ReactFeatureFlags.enableCommitTraversalTrims
            and (bit32.band(bit32.bor(finishedWork.subtreeFlags, finishedWork.flags), ReactFiberFlags.Passive))
                ~= ReactFiberFlags.NoFlags
            and not u334 then
            u334 = true
            scheduleCallback(
                NormalPriority,
                function() -- Line: 2326; upvalues: u16 (upval)
                    u16.flushPassiveEffects()
                    return nil
                end
            )
        end

        u346 = u103.prepareForCommit(a1.containerInfo)
        u347 = false

        u295.commitBeforeMutationEffects(finishedWork)

        u346 = nil

        if ReactFeatureFlags.enableProfilerTimer then
            u241.recordCommitTime()
        end

        u295.commitMutationEffects(finishedWork, a1, a2)

        if u347 then
            u103.afterActiveInstanceBlur()
        end

        u103.resetAfterCommit(a1.containerInfo)

        a1.current = finishedWork

        if __DEV__ and enableDebugTracing then
            u86.logLayoutEffectsStarted(finishedLanes)
        end

        if enableSchedulingProfiler then
            SchedulingProfiler.markLayoutEffectsStarted(finishedLanes)
        end

        if not __DEV__ then
            v2 = nil

            if __YOLO__ then
                v1 = true
                recursivelyCommitLayoutEffects(finishedWork, a1, u16.captureCommitPhaseError, u16.schedulePassiveEffectCallback)
            else
                success, result = xpcall(recursivelyCommitLayoutEffects, describeError, finishedWork, a1, u16.captureCommitPhaseError, u16.schedulePassiveEffectCallback)
                v1 = success
                v2 = result
            end

            if not v1 then
                u293(finishedWork, finishedWork, v2)
            end
        else
            setCurrentFiber(finishedWork)
            invokeGuardedCallback(nil, recursivelyCommitLayoutEffects, nil, finishedWork, a1, u16.captureCommitPhaseError, u16.schedulePassiveEffectCallback)

            if hasCaughtError() then
                v1 = clearCaughtError()
                u293(finishedWork, finishedWork, v1)
            end

            resetCurrentFiber()
        end

        if __DEV__ and enableDebugTracing then
            u86.logLayoutEffectsStopped()
        end

        if enableSchedulingProfiler then
            SchedulingProfiler.markLayoutEffectsStopped()
        end

        if (bit32.band(finishedWork.subtreeFlags, ReactFiberFlags.PassiveMask))
            ~= ReactFiberFlags.NoFlags then
            if not u334 then
                u334 = true
                scheduleCallback(
                    NormalPriority,
                    function() -- Line: 2443; upvalues: u16 (upval)
                        u16.flushPassiveEffects()
                        return nil
                    end
                )
            end
        elseif (bit32.band(finishedWork.flags, ReactFiberFlags.PassiveMask))
                ~= ReactFiberFlags.NoFlags
            and not u334 then
            u334 = true
            scheduleCallback(
                NormalPriority,
                function() -- Line: 2443; upvalues: u16 (upval)
                    u16.flushPassiveEffects()
                    return nil
                end
            )
        end

        requestPaint()

        if ReactFeatureFlags.enableSchedulerTracing then
            u295.popInteractions(v5)
        end

        u305 = v4

        if ReactFeatureFlags.decoupleUpdatePriorityFromScheduler and v3 ~= nil then
            setCurrentUpdateLanePriority(v3)
        end
    elseif not v8 then
        a1.current = finishedWork

        if ReactFeatureFlags.enableProfilerTimer then
            u241.recordCommitTime()
        end
    else
        v3 = nil

        if ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
            v3 = getCurrentUpdateLanePriority()
            setCurrentUpdateLanePriority(ReactFiberLane.SyncLanePriority)
        end

        v4 = u305
        u305 = bit32.bor(u305, 32)
        v5 = u295.pushInteractions(a1)
        ReactCurrentOwner.current = nil

        if ReactFeatureFlags.enableCommitTraversalTrims
            and (bit32.band(bit32.bor(finishedWork.subtreeFlags, finishedWork.flags), ReactFiberFlags.Passive))
                ~= ReactFiberFlags.NoFlags
            and not u334 then
            u334 = true
            scheduleCallback(
                NormalPriority,
                function() -- Line: 2326; upvalues: u16 (upval)
                    u16.flushPassiveEffects()
                    return nil
                end
            )
        end

        u346 = u103.prepareForCommit(a1.containerInfo)
        u347 = false

        u295.commitBeforeMutationEffects(finishedWork)

        u346 = nil

        if ReactFeatureFlags.enableProfilerTimer then
            u241.recordCommitTime()
        end

        u295.commitMutationEffects(finishedWork, a1, a2)

        if u347 then
            u103.afterActiveInstanceBlur()
        end

        u103.resetAfterCommit(a1.containerInfo)

        a1.current = finishedWork

        if __DEV__ and enableDebugTracing then
            u86.logLayoutEffectsStarted(finishedLanes)
        end

        if enableSchedulingProfiler then
            SchedulingProfiler.markLayoutEffectsStarted(finishedLanes)
        end

        if not __DEV__ then
            v2 = nil

            if __YOLO__ then
                v1 = true
                recursivelyCommitLayoutEffects(finishedWork, a1, u16.captureCommitPhaseError, u16.schedulePassiveEffectCallback)
            else
                success, result = xpcall(recursivelyCommitLayoutEffects, describeError, finishedWork, a1, u16.captureCommitPhaseError, u16.schedulePassiveEffectCallback)
                v1 = success
                v2 = result
            end

            if not v1 then
                u293(finishedWork, finishedWork, v2)
            end
        else
            setCurrentFiber(finishedWork)
            invokeGuardedCallback(nil, recursivelyCommitLayoutEffects, nil, finishedWork, a1, u16.captureCommitPhaseError, u16.schedulePassiveEffectCallback)

            if hasCaughtError() then
                v1 = clearCaughtError()
                u293(finishedWork, finishedWork, v1)
            end

            resetCurrentFiber()
        end

        if __DEV__ and enableDebugTracing then
            u86.logLayoutEffectsStopped()
        end

        if enableSchedulingProfiler then
            SchedulingProfiler.markLayoutEffectsStopped()
        end

        if (bit32.band(finishedWork.subtreeFlags, ReactFiberFlags.PassiveMask))
            ~= ReactFiberFlags.NoFlags then
            if not u334 then
                u334 = true
                scheduleCallback(
                    NormalPriority,
                    function() -- Line: 2443; upvalues: u16 (upval)
                        u16.flushPassiveEffects()
                        return nil
                    end
                )
            end
        elseif (bit32.band(finishedWork.flags, ReactFiberFlags.PassiveMask))
                ~= ReactFiberFlags.NoFlags
            and not u334 then
            u334 = true
            scheduleCallback(
                NormalPriority,
                function() -- Line: 2443; upvalues: u16 (upval)
                    u16.flushPassiveEffects()
                    return nil
                end
            )
        end

        requestPaint()

        if ReactFeatureFlags.enableSchedulerTracing then
            u295.popInteractions(v5)
        end

        u305 = v4

        if ReactFeatureFlags.decoupleUpdatePriorityFromScheduler and v3 ~= nil then
            setCurrentUpdateLanePriority(v3)
        end
    end

    v8 = u334

    if u334 then
        u334 = false
        u335 = a1
        NoLanes_5 = finishedLanes
        u336 = a2
    end

    local pendingLanes = a1.pendingLanes

    if pendingLanes == ReactFiberLane.NoLanes then
        u333 = nil
    elseif ReactFeatureFlags.enableSchedulerTracing then
        if u342 ~= nil then
            v7 = u342
            u342 = nil
            v3 = #v7

            for i = 1, v3 do
                scheduleInteractions(a1, v7[i], a1.memoizedInteractions)
            end
        end

        u295.schedulePendingInteractions(a1, pendingLanes)
    end

    if __DEV__ and enableDoubleInvokingEffects and not v8 then
        commitDoubleInvokeEffectsInDEV(a1.current, false)
    end

    if ReactFeatureFlags.enableSchedulerTracing and not v8 then
        u295.finishPendingInteractions(a1, finishedLanes)
    end

    if pendingLanes ~= SyncLane then
        u339 = 0
    elseif a1 ~= u340 then
        u339 = 0
        u340 = a1
    else
        u339 = u339 + 1
    end

    onCommitRoot(finishedWork.stateNode, a2)

    if __DEV__ then
        onCommitRoot_2()
    end

    u218(a1, now())

    if u331 then
        u331 = false
        v8 = u332
        u332 = nil

        error(v8)
    end

    if bit32.band(u305, 8) ~= 0 then
        if __DEV__ and enableDebugTracing then
            u86.logCommitStopped()
        end

        if enableSchedulingProfiler then
            SchedulingProfiler.markCommitStopped(a1)
        end

        return nil
    end

    flushSyncCallbackQueue()

    if __DEV__ and enableDebugTracing then
        u86.logCommitStopped()
    end

    if enableSchedulingProfiler then
        SchedulingProfiler.markCommitStopped(a1)
    end

    return nil
end

function u295.commitBeforeMutationEffects(a1)
    -- Line: 2596
    -- upvalues: u295 (val), ReactFiberFlags (val), ReactFeatureFlags (val), u346 (ref), __DEV__ (val)
    -- upvalues: setCurrentFiber (val), invokeGuardedCallback (val), hasCaughtError (val), clearCaughtError (val)
    -- upvalues: u16 (val), resetCurrentFiber (val), __YOLO__ (val), describeError (val)
    local result, result_2, success, success_2, v1, v2
    local sibling = a1

    while sibling ~= nil do
        if sibling.deletions ~= nil then
            u295.commitBeforeMutationEffectsDeletions(sibling.deletions)
        end

        if sibling.child ~= nil
            and (bit32.band(sibling.subtreeFlags, ReactFiberFlags.BeforeMutationMask))
                ~= ReactFiberFlags.NoFlags then
            u295.commitBeforeMutationEffects(sibling.child)
        end

        if not ReactFeatureFlags.enableCommitTraversalTrims then
            if not __DEV__ then
                v2 = nil

                if __YOLO__ then
                    v1 = true
                    u295.commitBeforeMutationEffectsImpl(sibling)
                else
                    success_2, result_2 = xpcall(u295.commitBeforeMutationEffectsImpl, describeError, sibling)
                    v1 = success_2
                    v2 = result_2
                end

                if not v1 then
                    u16.captureCommitPhaseError(sibling, sibling.return_, v2)
                end
            else
                setCurrentFiber(sibling)
                invokeGuardedCallback(nil, u295.commitBeforeMutationEffectsImpl, nil, sibling)

                if hasCaughtError() then
                    u16.captureCommitPhaseError(sibling, sibling.return_, (clearCaughtError()))
                end

                resetCurrentFiber()
            end
        elseif u346 == nil then
            v1 = bit32.band(sibling.flags, ReactFiberFlags.Snapshot)

            if v1 ~= ReactFiberFlags.NoFlags then
                if not __DEV__ then
                    v2 = nil

                    if __YOLO__ then
                        v1 = true
                        u295.commitBeforeMutationEffectsImpl(sibling)
                    else
                        success, result = xpcall(u295.commitBeforeMutationEffectsImpl, describeError, sibling)
                        v1 = success
                        v2 = result
                    end

                    if not v1 then
                        u16.captureCommitPhaseError(sibling, sibling.return_, v2)
                    end
                else
                    setCurrentFiber(sibling)
                    invokeGuardedCallback(nil, u295.commitBeforeMutationEffectsImpl, nil, sibling)

                    if hasCaughtError() then
                        u16.captureCommitPhaseError(sibling, sibling.return_, (clearCaughtError()))
                    end

                    resetCurrentFiber()
                end
            end
        elseif not __DEV__ then
            v2 = nil

            if __YOLO__ then
                v1 = true
                u295.commitBeforeMutationEffectsImpl(sibling)
            else
                success, result = xpcall(u295.commitBeforeMutationEffectsImpl, describeError, sibling)
                v1 = success
                v2 = result
            end

            if not v1 then
                u16.captureCommitPhaseError(sibling, sibling.return_, v2)
            end
        else
            setCurrentFiber(sibling)
            invokeGuardedCallback(nil, u295.commitBeforeMutationEffectsImpl, nil, sibling)

            if hasCaughtError() then
                u16.captureCommitPhaseError(sibling, sibling.return_, (clearCaughtError()))
            end

            resetCurrentFiber()
        end

        sibling = sibling.sibling
    end
end

function u295.commitBeforeMutationEffectsImpl(a1)
    -- Line: 2686
    -- upvalues: u347 (ref), u346 (ref), ReactWorkTags (val), u184 (val), doesFiberContain (val), u103 (val)
    -- upvalues: ReactFiberFlags (val), setCurrentFiber (val), commitBeforeMutationLifeCycles (val)
    -- upvalues: resetCurrentFiber (val), ReactFeatureFlags (val), u334 (ref), scheduleCallback (val)
    -- upvalues: NormalPriority (val), u16 (val)
    local alternate = a1.alternate
    local flags = a1.flags

    if not u347
        and u346 ~= nil
        and a1.tag == ReactWorkTags.SuspenseComponent
        and u184.isSuspenseBoundaryBeingHidden(alternate, a1)
        and doesFiberContain(a1, u346) then
        u347 = true
        u103.beforeActiveInstanceBlur()
    end

    if (bit32.band(flags, ReactFiberFlags.Snapshot)) ~= ReactFiberFlags.NoFlags then
        setCurrentFiber(a1)
        commitBeforeMutationLifeCycles(alternate, a1)
        resetCurrentFiber()
    end

    if not ReactFeatureFlags.enableCommitTraversalTrims
        and (bit32.band(flags, ReactFiberFlags.Passive)) ~= ReactFiberFlags.NoFlags
        and not u334 then
        u334 = true
        scheduleCallback(
            NormalPriority,
            function() -- Line: 2716; upvalues: u16 (upval)
                u16.flushPassiveEffects()
                return nil
            end
        )
    end
end

function u295.commitBeforeMutationEffectsDeletions(a1)
    -- Line: 2725
    -- upvalues: doesFiberContain (val), u346 (ref), u347 (ref), u103 (val)
    local v1 = #a1

    for i = 1, v1 do
        if doesFiberContain(a1[i], u346) then
            u347 = true
            u103.beforeActiveInstanceBlur()
        end
    end
end

function u295.commitMutationEffects(a1, a2, a3)
    -- Line: 2740
    -- upvalues: commitDeletion (val), describeError (val), u16 (val), ReactFiberFlags (val), u295 (val)
    -- upvalues: ReactFeatureFlags (val), __DEV__ (val), setCurrentFiber (val), invokeGuardedCallback (val)
    -- upvalues: hasCaughtError (val), clearCaughtError (val), resetCurrentFiber (val), __YOLO__ (val)
    local deletions, result, result_2, result_3, success, success_2, success_3, v1, v2
    local sibling = a1
    local v3, v4 = a2, a3

    while sibling ~= nil do
        deletions = sibling.deletions

        if deletions ~= nil then
            for i, j in deletions do
                success, result = xpcall(commitDeletion, describeError, v3, j, sibling, v4)

                if not success then
                    u16.captureCommitPhaseError(j, sibling, result)
                end
            end
        end

        if sibling.child ~= nil
            and (bit32.band(sibling.subtreeFlags, ReactFiberFlags.MutationMask))
                ~= ReactFiberFlags.NoFlags then
            u295.commitMutationEffects(sibling.child, v3, v4)
        end

        if ReactFeatureFlags.enableCommitTraversalTrims then
            v1 = bit32.band(sibling.flags, u295.MutationWorkFlags)

            if v1 ~= ReactFiberFlags.NoFlags then
                if not __DEV__ then
                    v2 = nil

                    if __YOLO__ then
                        v1 = true
                        u295.commitMutationEffectsImpl(sibling, v3, v4)
                    else
                        success_2, result_2 = xpcall(u295.commitMutationEffectsImpl, describeError, sibling, v3, v4)
                        v1 = success_2
                        v2 = result_2
                    end

                    if not v1 then
                        u16.captureCommitPhaseError(sibling, sibling.return_, v2)
                    end
                else
                    setCurrentFiber(sibling)
                    invokeGuardedCallback(nil, u295.commitMutationEffectsImpl, nil, sibling, v3, v4)

                    if hasCaughtError() then
                        u16.captureCommitPhaseError(sibling, sibling.return_, (clearCaughtError()))
                    end

                    resetCurrentFiber()
                end
            end
        elseif not __DEV__ then
            v2 = nil

            if __YOLO__ then
                v1 = true
                u295.commitMutationEffectsImpl(sibling, v3, v4)
            else
                success_3, result_3 = xpcall(u295.commitMutationEffectsImpl, describeError, sibling, v3, v4)
                v1 = success_3
                v2 = result_3
            end

            if not v1 then
                u16.captureCommitPhaseError(sibling, sibling.return_, v2)
            end
        else
            setCurrentFiber(sibling)
            invokeGuardedCallback(nil, u295.commitMutationEffectsImpl, nil, sibling, v3, v4)

            if hasCaughtError() then
                u16.captureCommitPhaseError(sibling, sibling.return_, (clearCaughtError()))
            end

            resetCurrentFiber()
        end

        sibling = sibling.sibling
    end
end

function u295.commitMutationEffectsImpl(a1, a2, a3)
    -- Line: 2855
    -- upvalues: ReactFiberFlags (val), commitDetachRef (val), ReactFeatureFlags (val), commitPlacement (val)
    -- upvalues: commitWork (val)
    local flags = a1.flags

    if bit32.band(flags, ReactFiberFlags.Ref) ~= 0 then
        local alternate = a1.alternate

        if alternate ~= nil then
            commitDetachRef(alternate)
        end
    end

    local v1 = bit32.band(flags, (bit32.bor(ReactFiberFlags.Placement, ReactFiberFlags.Update, ReactFiberFlags.Hydrating)))

    if ReactFeatureFlags.enableCommitTraversalTrims
        and (bit32.band(flags, ReactFiberFlags.HostUpdate)) ~= ReactFiberFlags.NoFlags then
        v1 = bit32.bor(v1, ReactFiberFlags.Update)
    end

    if v1 == ReactFiberFlags.Placement then
        commitPlacement(a1)

        a1.flags = bit32.band(a1.flags, (bit32.bnot(ReactFiberFlags.Placement)))

        return
    end

    if v1 ~= ReactFiberFlags.PlacementAndUpdate then
        if v1 == ReactFiberFlags.Update then
            commitWork(a1.alternate, a1)
        end

        return
    end

    commitPlacement(a1)

    a1.flags = bit32.band(a1.flags, (bit32.bnot(ReactFiberFlags.Placement)))
    commitWork(a1.alternate, a1)
end

function u295.commitMutationEffectsDeletions(a1, a2, a3, a4)
    -- Line: 2930
    -- upvalues: commitDeletion (val), describeError (val), u16 (val)
    local result, success

    for i, j in a1 do
        success, result = xpcall(commitDeletion, describeError, a3, j, a2, a4)

        if not success then
            u16.captureCommitPhaseError(j, a2, result)
        end
    end
end

function u16.schedulePassiveEffectCallback()
    -- Line: 2953
    -- upvalues: u334 (ref), scheduleCallback (val), NormalPriority (val), u16 (val)
    if not u334 then
        u334 = true
        scheduleCallback(
            NormalPriority,
            function() -- Line: 2956; upvalues: u16 (upval)
                u16.flushPassiveEffects()
                return nil
            end
        )
    end
end

local u475 = nil

function u16.flushPassiveEffects()
    -- Line: 2965
    -- upvalues: u336 (ref), NoPriority (val), NormalPriority (val), ReactFeatureFlags (val)
    -- upvalues: getCurrentUpdateLanePriority (val), setCurrentUpdateLanePriority (val)
    -- upvalues: schedulerPriorityToLanePriority (val), __YOLO__ (val), runWithPriority (val), describeError (val)
    -- upvalues: u475 (ref)
    local v1, v2

    if u336 == NoPriority then
        return false
    end

    local v3 = if not (NormalPriority < u336) then u336 else NormalPriority
    u336 = NoPriority

    if not ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
        return runWithPriority(v3, u475)
    end

    local v4 = getCurrentUpdateLanePriority()
    setCurrentUpdateLanePriority(schedulerPriorityToLanePriority(v3))

    if __YOLO__ then
        v1 = true
        setCurrentUpdateLanePriority(schedulerPriorityToLanePriority(v3))

        v2 = runWithPriority(v3, u475)
    else
        local success, result = xpcall(runWithPriority, describeError, v3, u475)
        v1 = success
        v2 = result
    end

    setCurrentUpdateLanePriority(v4)

    if not v1 then
        error(v2)
    end

    return v2
end

function u479(a1, a2)
    -- Line: 3009
    -- upvalues: ReactFeatureFlags (val), ReactWorkTags (val), u328 (ref), ReactFiberFlags (val), u479 (ref)
    -- upvalues: __DEV__ (val), setCurrentFiber (val), invokeGuardedCallback (val), commitPassiveMount (val)
    -- upvalues: hasCaughtError (val), clearCaughtError (val), u16 (val), resetCurrentFiber (val), __YOLO__ (val)
    -- upvalues: describeError (val)
    local result, stateNode, success, v1, v2, v3, v4, v5
    local sibling = a2

    while sibling ~= nil do
        v2 = nil

        if ReactFeatureFlags.enableProfilerTimer
            and ReactFeatureFlags.enableProfilerCommitHooks
            and sibling.tag == ReactWorkTags.Profiler then
            v2 = u328
            u328 = sibling
        end

        v3 = bit32.band(sibling.subtreeFlags, ReactFiberFlags.PassiveMask)

        if sibling.child ~= nil and v3 ~= ReactFiberFlags.NoFlags then
            u479(v1, sibling.child)
        end

        v4 = bit32.band(sibling.flags, ReactFiberFlags.Passive)

        if v4 ~= ReactFiberFlags.NoFlags then
            if not __DEV__ then
                v5 = nil

                if __YOLO__ then
                    v4 = true
                    commitPassiveMount(v1, sibling)
                else
                    success, result = xpcall(commitPassiveMount, describeError, v1, sibling)
                    v4 = success
                    v5 = result
                end

                if not v4 then
                    u16.captureCommitPhaseError(sibling, sibling.return_, v5)
                end
            else
                setCurrentFiber(sibling)
                invokeGuardedCallback(nil, commitPassiveMount, nil, v1, sibling)

                if hasCaughtError() then
                    u16.captureCommitPhaseError(sibling, sibling.return_, (clearCaughtError()))
                end

                resetCurrentFiber()
            end
        end

        if ReactFeatureFlags.enableProfilerTimer
            and ReactFeatureFlags.enableProfilerCommitHooks
            and sibling.tag == ReactWorkTags.Profiler then
            if v2 ~= nil then
                stateNode = v2.stateNode
                stateNode.passiveEffectDuration = stateNode.passiveEffectDuration
                    + sibling.stateNode.passiveEffectDuration
            end

            u328 = v2
        end

        sibling = sibling.sibling
    end
end

function u295.commitPassiveMountEffectsOnFibers(a1, a2)
    -- Line: 3078
    -- upvalues: __DEV__ (val), setCurrentFiber (val), invokeGuardedCallback (val), commitPassiveMount (val)
    -- upvalues: hasCaughtError (val), clearCaughtError (val), u16 (val), resetCurrentFiber (val), __YOLO__ (val)
    -- upvalues: describeError (val)
    local result, success, v1, v2, v3
    local v4 = #a2
    local v5, v6 = a2, a1

    for i = 1, v4 do
        v1 = v5[i]

        if not __DEV__ then
            v3 = nil

            if __YOLO__ then
                v2 = true
                commitPassiveMount(v6, v1)
            else
                success, result = xpcall(commitPassiveMount, describeError, v6, v1)
                v2 = success
                v3 = result
            end

            if not v2 then
                u16.captureCommitPhaseError(v1, v1.return_, v3)
            end
        else
            setCurrentFiber(v1)
            invokeGuardedCallback(nil, commitPassiveMount, nil, v6, v1)

            if hasCaughtError() then
                u16.captureCommitPhaseError(v1, v1.return_, (clearCaughtError()))
            end

            resetCurrentFiber()
        end
    end
end

function flushPassiveUnmountEffects(a1)
    -- Line: 3106
    -- upvalues: u295 (val), enableNewTreeCleanupPath (val), deletedTreeCleanUpLevel (val), ReactFiberFlags (val)
    -- upvalues: flushPassiveUnmountEffects (val), setCurrentFiber (val), commitPassiveUnmount (val)
    -- upvalues: resetCurrentFiber (val)
    local alternate, child, child_2, deletions, sibling, v1, v2
    local sibling_2 = a1

    while sibling_2 ~= nil do
        deletions = sibling_2.deletions

        if deletions ~= nil then
            v1 = #deletions

            for i = 1, v1 do
                v2 = deletions[i]
                u295.flushPassiveUnmountEffectsInsideOfDeletedTree(v2, sibling_2)

                if not enableNewTreeCleanupPath or not (deletedTreeCleanUpLevel >= 2) then
                    u295.detachFiberAfterEffects(v2)
                end
            end

            if enableNewTreeCleanupPath and deletedTreeCleanUpLevel >= 1 then
                alternate = sibling_2.alternate

                if alternate ~= nil then
                    child = alternate.child

                    if child ~= nil then
                        alternate.child = nil

                        repeat
                            sibling = child.sibling
                            child.sibling = nil
                        until sibling == nil
                    end
                end
            end
        end

        child_2 = sibling_2.child

        if child_2 ~= nil
            and (bit32.band(sibling_2.subtreeFlags, ReactFiberFlags.PassiveMask))
                ~= ReactFiberFlags.NoFlags then
            flushPassiveUnmountEffects(child_2)
        end

        if (bit32.band(sibling_2.flags, ReactFiberFlags.Passive)) ~= ReactFiberFlags.NoFlags then
            setCurrentFiber(sibling_2)
            commitPassiveUnmount(sibling_2)
            resetCurrentFiber()
        end

        sibling_2 = sibling_2.sibling
    end
end

function u295.flushPassiveUnmountEffectsCollecting(a1, a2)
    -- Line: 3177
    -- upvalues: u295 (val), enableNewTreeCleanupPath (val), deletedTreeCleanUpLevel (val), ReactFiberFlags (val)
    -- upvalues: setCurrentFiber (val), commitPassiveUnmount (val), resetCurrentFiber (val)
    local alternate, child, child_2, deletions, sibling, v1, v2
    local sibling_2 = a1
    local v3 = a2

    while sibling_2 ~= nil do
        deletions = sibling_2.deletions

        if deletions ~= nil then
            v1 = #deletions

            for i = 1, v1 do
                v2 = deletions[i]
                u295.flushPassiveUnmountEffectsInsideOfDeletedTree(v2, sibling_2)

                if not enableNewTreeCleanupPath or not (deletedTreeCleanUpLevel >= 2) then
                    u295.detachFiberAfterEffects(v2)
                end
            end

            if enableNewTreeCleanupPath and deletedTreeCleanUpLevel >= 1 then
                alternate = sibling_2.alternate

                if alternate ~= nil then
                    child = alternate.child

                    if child ~= nil then
                        alternate.child = nil

                        repeat
                            sibling = child.sibling
                            child.sibling = nil
                        until sibling == nil
                    end
                end
            end
        end

        child_2 = sibling_2.child

        if child_2 ~= nil
            and (bit32.band(sibling_2.subtreeFlags, ReactFiberFlags.PassiveMask))
                ~= ReactFiberFlags.NoFlags then
            u295.flushPassiveUnmountEffectsCollecting(child_2, v3)
        end

        if (bit32.band(sibling_2.flags, ReactFiberFlags.Passive)) ~= ReactFiberFlags.NoFlags then
            table.insert(v3, sibling_2)
            setCurrentFiber(sibling_2)
            commitPassiveUnmount(sibling_2)
            resetCurrentFiber()
        end

        sibling_2 = sibling_2.sibling
    end
end

function u295.flushPassiveUnmountEffectsInsideOfDeletedTree(a1, a2)
    -- Line: 3250
    -- upvalues: ReactFiberFlags (val), enableNewTreeCleanupPath (val), deletedTreeCleanUpLevel (val), u295 (val)
    -- upvalues: setCurrentFiber (val), commitPassiveUnmountInsideDeletedTree (val), resetCurrentFiber (val)
    if (bit32.band(a1.subtreeFlags, ReactFiberFlags.PassiveStatic))
            ~= ReactFiberFlags.NoFlags
        or enableNewTreeCleanupPath and deletedTreeCleanUpLevel >= 2 then
        local sibling
        local child = a1.child

        while child ~= nil do
            sibling = child.sibling
            u295.flushPassiveUnmountEffectsInsideOfDeletedTree(child, a2)

            child = sibling
        end
    end

    if (bit32.band(a1.flags, ReactFiberFlags.PassiveStatic)) ~= ReactFiberFlags.NoFlags then
        setCurrentFiber(a1)
        commitPassiveUnmountInsideDeletedTree(a1, a2)
        resetCurrentFiber()
    end

    if enableNewTreeCleanupPath and deletedTreeCleanUpLevel >= 2 then
        u295.detachFiberAfterEffects(a1)
    end
end

function u475()
    -- Line: 3291
    -- upvalues: u335 (ref), NoLanes_5 (ref), ReactFiberLane (val), invariant (val), u305 (ref), __DEV__ (val)
    -- upvalues: enableDebugTracing (val), u86 (val), enableSchedulingProfiler (val), SchedulingProfiler (val)
    -- upvalues: u295 (val), ReactFeatureFlags (val), flushPassiveUnmountEffects (val), u479 (ref)
    -- upvalues: enableDoubleInvokingEffects (val), flushSyncCallbackQueue (val), u341 (ref)
    if u335 == nil then
        return false
    end

    local v1 = u335
    local v2 = NoLanes_5
    u335 = nil
    NoLanes_5 = ReactFiberLane.NoLanes

    invariant(bit32.band(u305, 48) == 0, "Cannot flush passive effects while already rendering.")

    if __DEV__ and enableDebugTracing then
        u86.logPassiveEffectsStarted(v2)
    end

    if enableSchedulingProfiler then
        SchedulingProfiler.markPassiveEffectsStarted(v2)
    end

    local v3 = u305
    u305 = bit32.bor(u305, 32)
    local v4 = u295.pushInteractions(v1)

    if not ReactFeatureFlags.enableCommitTraversalTrims then
        flushPassiveUnmountEffects(v1.current)
        u479(v1, v1.current)
    else
        local passiveMountFibers

        if not ReactFeatureFlags.enableProfilerTimer then
            passiveMountFibers = u295.passiveMountFibers or {}
            u295.passiveMountFibers = nil

            u295.flushPassiveUnmountEffectsCollecting(v1.current, passiveMountFibers)
            u295.commitPassiveMountEffectsOnFibers(v1, passiveMountFibers)
            table.clear(passiveMountFibers)

            u295.passiveMountFibers = passiveMountFibers
        elseif ReactFeatureFlags.enableProfilerCommitHooks then
            flushPassiveUnmountEffects(v1.current)
            u479(v1, v1.current)
        else
            passiveMountFibers = u295.passiveMountFibers or {}
            u295.passiveMountFibers = nil

            u295.flushPassiveUnmountEffectsCollecting(v1.current, passiveMountFibers)
            u295.commitPassiveMountEffectsOnFibers(v1, passiveMountFibers)
            table.clear(passiveMountFibers)

            u295.passiveMountFibers = passiveMountFibers
        end
    end

    if __DEV__ and enableDebugTracing then
        u86.logPassiveEffectsStopped()
    end

    if enableSchedulingProfiler then
        SchedulingProfiler.markPassiveEffectsStopped(v1)
    end

    if __DEV__ and enableDoubleInvokingEffects then
        commitDoubleInvokeEffectsInDEV(v1.current, true)
    end

    if ReactFeatureFlags.enableSchedulerTracing then
        u295.popInteractions(v4)
        u295.finishPendingInteractions(v1, v2)
    end

    u305 = v3
    flushSyncCallbackQueue()

    u341 = if u335 ~= nil then u341 + 1 else 0

    return true
end

function u16.isAlreadyFailedLegacyErrorBoundary(a1) -- Line: 3386; upvalues: u333 (ref)
    local v1 = false

    if u333 ~= nil then
        v1 = u333:has(a1)
    end

    return v1
end

function u16.markLegacyErrorBoundaryAsFailed(a1) -- Line: 3391; upvalues: u333 (ref), Set (val)
    if u333 == nil then
        u333 = Set.new({a1})
        return
    end

    u333:add(a1)
end

function u16.onUncaughtError(a1) -- Line: 3400; upvalues: u331 (ref), u332 (ref)
    if not u331 then
        u331 = true
        u332 = a1
    end
end

function u293(a1, a2, a3)
    -- Line: 3408
    -- upvalues: createCapturedValue (val), createRootErrorUpdate (val), SyncLane (val), u16 (val), enqueueUpdate (val)
    -- upvalues: u295 (val), markRootUpdated (val), u218 (ref)
    enqueueUpdate(a1, (createRootErrorUpdate(a1, createCapturedValue(a3, a2), SyncLane, u16.onUncaughtError)))

    local v1 = u16.requestEventTime()
    local v2 = u295.markUpdateLaneFromFiberToRoot(a1, SyncLane)

    if v2 ~= nil then
        markRootUpdated(v2, SyncLane, v1)
        u218(v2, v1)
        u295.schedulePendingInteractions(v2, SyncLane)
    end
end

function u16.captureCommitPhaseError(a1, a2, a3)
    -- Line: 3428
    -- upvalues: ReactWorkTags (val), u293 (ref), skipUnmountedBoundaries (val), u16 (val), createCapturedValue (val)
    -- upvalues: createClassErrorUpdate (val), SyncLane (val), enqueueUpdate (val), u295 (val), markRootUpdated (val)
    -- upvalues: u218 (ref)
    local stateNode, type, v1, v2

    if a1.tag == ReactWorkTags.HostRoot then
        u293(a1, a1, a3)
        return
    end

    local return_ = if not skipUnmountedBoundaries then a1.return_ else a2
    local v3, v4 = a1, a3

    while return_ ~= nil do
        if return_.tag == ReactWorkTags.HostRoot then
            u293(return_, v3, v4)
            return
        end

        if return_.tag == ReactWorkTags.ClassComponent then
            type = return_.type
            stateNode = return_.stateNode

            if typeof(type.getDerivedStateFromError) == "function" then
                enqueueUpdate(return_, (createClassErrorUpdate(return_, createCapturedValue(v4, v3), SyncLane)))

                v2 = u16.requestEventTime()
                v1 = u295.markUpdateLaneFromFiberToRoot(return_, SyncLane)

                if v1 ~= nil then
                    markRootUpdated(v1, SyncLane, v2)
                    u218(v1, v2)
                    u295.schedulePendingInteractions(v1, SyncLane)
                end

                return
            end

            if typeof(stateNode.componentDidCatch) == "function"
                and not u16.isAlreadyFailedLegacyErrorBoundary(stateNode) then
                enqueueUpdate(return_, (createClassErrorUpdate(return_, createCapturedValue(v4, v3), SyncLane)))

                v2 = u16.requestEventTime()
                v1 = u295.markUpdateLaneFromFiberToRoot(return_, SyncLane)

                if v1 ~= nil then
                    markRootUpdated(v1, SyncLane, v2)
                    u218(v1, v2)
                    u295.schedulePendingInteractions(v1, SyncLane)
                end

                return
            end

            return_ = return_.return_
            continue
        end

        return_ = return_.return_
    end
end

function u16.pingSuspendedRoot(a1, a2, a3)
    -- Line: 3480
    -- upvalues: u16 (val), markRootPinged (val), u306 (ref), isSubsetOfLanes (val), NoLanes (ref), u313 (ref)
    -- upvalues: includesOnlyRetries (val), now (val), u326 (ref), u295 (val), ReactFiberLane (val), NoLanes_4 (ref)
    -- upvalues: mergeLanes (val), u218 (ref)
    local pingCache = a1.pingCache

    if pingCache ~= nil then
        pingCache[a2] = nil
    end

    local v1 = u16.requestEventTime()
    markRootPinged(a1, a3, v1)

    if u306 == a1 and isSubsetOfLanes(NoLanes, a3) then
        if u313 == 4 then
            u295.prepareFreshStack(a1, ReactFiberLane.NoLanes)
        elseif u313 ~= 3 or not includesOnlyRetries(NoLanes) or not (now() - u326 < 500) then
            NoLanes_4 = mergeLanes(NoLanes_4, a3)
        else
            u295.prepareFreshStack(a1, ReactFiberLane.NoLanes)
        end
    end

    u218(a1, v1)
    u295.schedulePendingInteractions(a1, a3)
end

function retryTimedOutBoundary(a1, a2)
    -- Line: 3528
    -- upvalues: ReactFiberLane (val), u16 (val), u295 (val), markRootUpdated (val), u218 (ref)
    if a2 == ReactFiberLane.NoLane then
        a2 = requestRetryLane(a1)
    end

    local v1 = u16.requestEventTime()
    local v2 = u295.markUpdateLaneFromFiberToRoot(a1, a2)

    if v2 ~= nil then
        markRootUpdated(v2, a2, v1)
        u218(v2, v1)
        u295.schedulePendingInteractions(v2, a2)
    end
end

function u16.resolveRetryWakeable(a1, a2) -- Line: 3555; upvalues: ReactFiberLane (val)
    local NoLane = ReactFiberLane.NoLane
    local stateNode = a1.stateNode

    if stateNode ~= nil then
        stateNode:delete(a2)
    end

    retryTimedOutBoundary(a1, NoLane)
end

function jnd(a1) -- Line: 3599; types: a1: number
    if a1 < 120 then
        return 120
    end

    if a1 < 480 then
        return 480
    end

    if a1 < 1080 then
        return 1080
    end

    if a1 < 1920 then
        return 1920
    end

    if a1 < 3000 then
        return 3000
    end

    if a1 < 4320 then
        return 4320
    end

    return math.ceil(a1 / 1960) * 1960
end

function u295.checkForNestedUpdates()
    -- Line: 3617
    -- upvalues: u339 (ref), u340 (ref), invariant (val), __DEV__ (val), u341 (ref), console (val)
    if u339 > 50 then
        u339 = 0
        u340 = nil

        invariant(false, "Maximum update depth exceeded. This can happen when a component repeatedly calls setState inside componentWillUpdate or componentDidUpdate. React limits the number of nested updates to prevent infinite loops.")
    end

    if __DEV__ and u341 > 50 then
        u341 = 0
        console.error("Maximum update depth exceeded. This can happen when a component calls setState inside useEffect, but useEffect either doesn't have a dependency array, or one of the dependencies changes on every render.")
    end
end

function flushRenderPhaseStrictModeWarningsInDEV()
    -- Line: 3643
    -- upvalues: __DEV__ (val), u250 (val), ReactFeatureFlags (val)
    if __DEV__ then
        u250.flushLegacyContextWarning()

        if ReactFeatureFlags.warnAboutDeprecatedLifecycles then
            u250.flushPendingUnsafeLifecycleWarnings()
        end
    end
end

function commitDoubleInvokeEffectsInDEV(a1, a2)
    -- Line: 3653
    -- upvalues: __DEV__ (val), enableDoubleInvokingEffects (val), setCurrentFiber (val), ReactFiberFlags (val)
    -- upvalues: invokeLayoutEffectUnmountInDEV (val), invokePassiveEffectUnmountInDEV (val)
    -- upvalues: invokeLayoutEffectMountInDEV (val), invokePassiveEffectMountInDEV (val), resetCurrentFiber (val)
    -- types: a2: boolean
    if __DEV__ and enableDoubleInvokingEffects then
        setCurrentFiber(a1)
        invokeEffectsInDev(a1, ReactFiberFlags.MountLayoutDev, invokeLayoutEffectUnmountInDEV)

        if a2 then
            invokeEffectsInDev(a1, ReactFiberFlags.MountPassiveDev, invokePassiveEffectUnmountInDEV)
        end

        invokeEffectsInDev(a1, ReactFiberFlags.MountLayoutDev, invokeLayoutEffectMountInDEV)

        if a2 then
            invokeEffectsInDev(a1, ReactFiberFlags.MountPassiveDev, invokePassiveEffectMountInDEV)
        end

        resetCurrentFiber()
    end
end

function invokeEffectsInDev(a1, a2, a3)
    -- Line: 3685
    -- upvalues: __DEV__ (val), enableDoubleInvokingEffects (val), ReactFiberFlags (val)
    -- types: a3: function
    if __DEV__ and enableDoubleInvokingEffects then
        local sibling = a1
        local v1, v2 = a2, a3

        while sibling ~= nil do
            if sibling.child ~= nil
                and (bit32.band(sibling.subtreeFlags, v1)) ~= ReactFiberFlags.NoFlags then
                invokeEffectsInDev(sibling.child, v1, v2)
            end

            if (bit32.band(sibling.flags, v1)) ~= ReactFiberFlags.NoFlags then
                v2(sibling)
            end

            sibling = sibling.sibling
        end
    end
end

local u523 = nil

function u295.warnAboutUpdateOnNotYetMountedFiberInDEV(a1)
    -- Line: 3711
    -- upvalues: __DEV__ (val), u305 (ref), ReactTypeOfMode (val), ReactWorkTags (val), getComponentName (val)
    -- upvalues: u523 (ref), ReactCurrentFiber (val), setCurrentFiber (val), console (val), resetCurrentFiber (val)
    if __DEV__ then
        if bit32.band(u305, 16) ~= 0
            or bit32.band(a1.mode, (bit32.bor(ReactTypeOfMode.BlockingMode, ReactTypeOfMode.ConcurrentMode)))
                == 0 then
            return
        end

        local tag = a1.tag

        if tag ~= ReactWorkTags.IndeterminateComponent
            and tag ~= ReactWorkTags.HostRoot
            and tag ~= ReactWorkTags.ClassComponent
            and tag ~= ReactWorkTags.FunctionComponent
            and tag ~= ReactWorkTags.ForwardRef
            and tag ~= ReactWorkTags.MemoComponent
            and tag ~= ReactWorkTags.SimpleMemoComponent
            and tag ~= ReactWorkTags.Block then
            return
        end

        local v1 = getComponentName(a1.type) or "ReactComponent"

        if u523 == nil then
            u523 = {[v1] = true}
        else
            if u523[v1] then
                return
            end

            u523[v1] = true
        end

        local current = ReactCurrentFiber.current
        local success, err = pcall(function()
            -- Line: 3756
            -- upvalues: setCurrentFiber (upval), a1 (val), console (upval)
            setCurrentFiber(a1)
            console.error("Can't perform a React state update on a component that hasn't mounted yet. This indicates that you have a side-effect in your render function that asynchronously later calls tries to update the component. Move this work to useEffect instead.")
        end)

        if not current then
            resetCurrentFiber()
        else
            setCurrentFiber(a1)
        end

        if not success then
            error(err)
        end
    end
end

if not __DEV__ or not ReactFeatureFlags.replayFailedUnitOfWorkWithInvokeGuardedCallback then
    u295.beginWork = u220
else
    function u295.beginWork(a1, a2, a3)
        -- Line: 3782
        -- upvalues: u108 (val), u220 (val), describeError (val), resetContextDependencies (val), u219 (val), u222 (ref)
        -- upvalues: unwindInterruptedWork (val), ReactFeatureFlags (val), ReactTypeOfMode (val), u241 (val)
        -- upvalues: invokeGuardedCallback (val), hasCaughtError (val), clearCaughtError (val)
        local v1 = u108.assignFiberPropertiesInDEV(nil, a2)
        local success, result = xpcall(u220, describeError, a1, a2, a3)

        if not success then
            if result ~= nil
                and typeof(result) == "table"
                and typeof(result.andThen) == "function" then
                error(result)
            end

            resetContextDependencies()

            if not u219.resetHooksAfterThrowRef then
                u222 = require(script.Parent["ReactFiberHooks.new"])
                u219.resetHooksAfterThrowRef = u222.resetHooksAfterThrow
                u219.ContextOnlyDispatcherRef = u222.ContextOnlyDispatcher
                u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = u222.getIsUpdatingOpaqueValueInRenderPhaseInDEV
            end

            u219.resetHooksAfterThrowRef()
            unwindInterruptedWork(a2)
            u108.assignFiberPropertiesInDEV(a2, v1)

            if ReactFeatureFlags.enableProfilerTimer
                and bit32.band(a2.mode, ReactTypeOfMode.ProfileMode) ~= 0 then
                u241.startProfilerTimer(a2)
            end

            invokeGuardedCallback(nil, u220, nil, a1, a2, a3)

            if hasCaughtError() then
                error((clearCaughtError()))
                return result
            end

            error(result)
        end

        return result
    end
end

local u536 = false
local u540 = nil

if __DEV__ then
    u540 = {}
end

function u295.warnAboutRenderPhaseUpdatesInDEV(a1)
    -- Line: 3852
    -- upvalues: __DEV__ (val), ReactCurrentFiber (val), u305 (ref), u219 (val), u222 (ref), ReactWorkTags (val)
    -- upvalues: u307 (ref), getComponentName (val), u540 (ref), console (val), u536 (ref)
    if __DEV__ and ReactCurrentFiber.isRendering and bit32.band(u305, 16) ~= 0 then
        if not u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef then
            u222 = require(script.Parent["ReactFiberHooks.new"])
            u219.resetHooksAfterThrowRef = u222.resetHooksAfterThrow
            u219.ContextOnlyDispatcherRef = u222.ContextOnlyDispatcher
            u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = u222.getIsUpdatingOpaqueValueInRenderPhaseInDEV
        end

        if not u219.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef() then
            if a1.tag ~= ReactWorkTags.FunctionComponent
                and a1.tag ~= ReactWorkTags.ForwardRef
                and a1.tag ~= ReactWorkTags.SimpleMemoComponent then
                if a1.tag == ReactWorkTags.ClassComponent and not u536 then
                    console.error("Cannot update during an existing state transition (such as within `render`). Render methods should be a pure function of props and state.")

                    u536 = true
                end

                return
            end

            local v1 = u307 and getComponentName(u307.type) or "Unknown"

            if u540[v1] == nil then
                u540[v1] = true
                console.error("Cannot update a component (`%s`) while rendering a different component (`%s`). To locate the bad setState() call inside `%s`, follow the stack trace as described in https://reactjs.org/link/setstate-in-render", getComponentName(a1.type) or "Unknown", v1, v1)
            end
        end
    end
end

u16.IsThisRendererActing = {current = false}

function u16.warnIfNotScopedWithMatchingAct(a1)
    -- Line: 3903
    -- upvalues: __DEV__ (val), u103 (val), IsSomeRendererActing (val), u16 (val), ReactCurrentFiber (val)
    -- upvalues: setCurrentFiber (val), console (val), resetCurrentFiber (val)
    if __DEV__
        and u103.warnsIfNotActing == true
        and IsSomeRendererActing.current == true
        and u16.IsThisRendererActing.current ~= true then
        local current = ReactCurrentFiber.current
        local success, err = pcall(function()
            -- Line: 3911
            -- upvalues: setCurrentFiber (upval), a1 (val), console (upval)
            setCurrentFiber(a1)
            console.error("It looks like you're using the wrong act() around your test interactions.\nBe sure to use the matching version of act() corresponding to your renderer:\n\n-- for react-roblox:\nlocal React = require(Packages.React)\n-- ...\nReact.TestUtils.act(function() ... end)\n\n-- for react-test-renderer:\nlocal TestRenderer = require(Packages.ReactTestRenderer)\n-- ...\nTestRenderer.act(function() ... end)")
        end)

        if not current then
            resetCurrentFiber()
        else
            setCurrentFiber(a1)
        end

        if not success then
            error(err)
        end
    end
end

function u16.warnIfNotCurrentlyActingEffectsInDEV(a1)
    -- Line: 3946
    -- upvalues: __DEV__ (val), u103 (val), ReactTypeOfMode (val), IsSomeRendererActing (val), u16 (val), console (val)
    -- upvalues: getComponentName (val)
    if __DEV__
        and u103.warnsIfNotActing == true
        and (bit32.band(a1.mode, ReactTypeOfMode.StrictMode)) ~= ReactTypeOfMode.NoMode
        and IsSomeRendererActing.current == false
        and u16.IsThisRendererActing.current == false then
        console.error("An update to %s ran an effect, but was not wrapped in act(...).\n\nWhen testing, code that causes React state updates should be wrapped into act(...):\n\nact(function()\n  --[[ fire events that update state ]]\nend)\n--[[ assert on the output ]]\n\nThis ensures that you're testing the behavior the user would see in the real client. Learn more at https://reactjs.org/link/wrap-tests-with-act", getComponentName(a1.type))
    end
end

function u16.warnIfNotCurrentlyActingUpdatesInDEV(a1)
    -- Line: 3972
    -- upvalues: __DEV__ (val), u103 (val), u305 (ref), IsSomeRendererActing (val), u16 (val), current (val)
    -- upvalues: setCurrentFiber (val), console (val), getComponentName (val), resetCurrentFiber (val)
    if __DEV__
        and u103.warnsIfNotActing == true
        and u305 == 0
        and IsSomeRendererActing.current == false
        and u16.IsThisRendererActing.current == false then
        local success, err = pcall(function()
            -- Line: 3981
            -- upvalues: setCurrentFiber (upval), a1 (val), console (upval), getComponentName (upval)
            setCurrentFiber(a1)
            console.error("An update to %s inside a test was not wrapped in act(...).\n\nWhen testing, code that causes React state updates should be wrapped into act(...):\n\nact(function()\n  --[[ fire events that update state ]]\nend)\n--[[ assert on the output ]]\n\nThis ensures that you're testing the behavior the user would see in the client application. Learn more at https://reactjs.org/link/wrap-tests-with-act", getComponentName(a1.type))
        end)

        if not current then
            resetCurrentFiber()
        else
            setCurrentFiber(a1)
        end

        if success then
            return err
        end
    end
end

local u598 = false

function u16.warnIfUnmockedScheduler(a1)
    -- Line: 4022
    -- upvalues: __DEV__ (val), u598 (ref), Scheduler (val), ReactTypeOfMode (val), console (val)
    -- upvalues: ReactFeatureFlags (val)
    if __DEV__ and u598 == false and Scheduler.unstable_flushAllWithoutAsserting == nil then
        if bit32.band(a1.mode, ReactTypeOfMode.BlockingMode) == 0
            and bit32.band(a1.mode, ReactTypeOfMode.ConcurrentMode) == 0 then
            if ReactFeatureFlags.warnAboutUnmockedScheduler == true then
                u598 = true
                console.error("Starting from React v18, the 'scheduler' module will need to be mocked to guarantee consistent behaviour across tests and client applications. For example, with Jest: \njest.mock('scheduler', function() return require(Packages.Scheduler).unstable_mock end)\n\nFor more info, visit https://reactjs.org/link/mock-scheduler")
            end

            return
        end

        u598 = true
        console.error("In Concurrent or Sync modes, the 'scheduler' module needs to be mocked to guarantee consistent behaviour across tests and client application. For example, with Jest: \njest.mock('scheduler', function() return require(Packages.Scheduler).unstable_mock end)\n\nFor more info, visit https://reactjs.org/link/mock-scheduler")
    end
end

function computeThreadID(a1, a2) -- Line: 4066
    return a2 * 1000 + a1.interactionThreadID
end

function u16.markSpawnedWork(a1) -- Line: 4074; upvalues: ReactFeatureFlags (val), u342 (ref)
    if not ReactFeatureFlags.enableSchedulerTracing then
        return
    end

    if u342 == nil then
        u342 = {a1}
        return
    end

    table.insert(u342, a1)
end

function scheduleInteractions(a1, a2, a3)
    -- Line: 4086
    -- upvalues: ReactFeatureFlags (val), Set (val), __subscriberRef (val)
    if not ReactFeatureFlags.enableSchedulerTracing then
        return
    end

    if 0 < a3.size then
        local pendingInteractionMap = a1.pendingInteractionMap
        local u11 = pendingInteractionMap:get(a2)

        if u11 == nil then
            pendingInteractionMap:set(a2, (Set.new(a3)))

            for i, j in a3 do
                j.__count = j.__count + 1
            end
        else
            a3:forEach(function(a1) -- Line: 4099; upvalues: u11 (val)
                if not u11:has(a1) then
                    a1.__count = a1.__count + 1
                end

                u11:add(a1)
            end)
        end

        local current = __subscriberRef.current

        if current ~= nil then
            current.onWorkScheduled(a3, (computeThreadID(a1, a2)))
        end
    end
end

function u295.schedulePendingInteractions(a1, a2)
    -- Line: 4124
    -- upvalues: ReactFeatureFlags (val), __interactionsRef (val)
    if not ReactFeatureFlags.enableSchedulerTracing then
        return
    end

    scheduleInteractions(a1, a2, __interactionsRef.current)
end

function u295.startWorkOnPendingInteractions(a1, a2)
    -- Line: 4135
    -- upvalues: ReactFeatureFlags (val), Set (val), includesSomeLane (val), __subscriberRef (val), describeError (val)
    -- upvalues: scheduleCallback (val), ImmediatePriority (val)
    if not ReactFeatureFlags.enableSchedulerTracing then
        return
    end

    local u6 = Set.new()
    a1.pendingInteractionMap:forEach(function(a1, a2_2)
        -- Line: 4145
        -- upvalues: includesSomeLane (upval), a2 (val), u6 (val)
        if includesSomeLane(a2, a2_2) then
            a1:forEach(function(a1) -- Line: 4147; upvalues: u6 (upval)
                u6:add(a1)
            end)
        end
    end)

    a1.memoizedInteractions = u6

    if 0 < u6.size then
        local current = __subscriberRef.current

        if current ~= nil then
            local success, result = xpcall(current.onWorkStarted, describeError, u6, (computeThreadID(a1, a2)))

            if not success then
                scheduleCallback(
                    ImmediatePriority,
                    function() -- Line: 4169; upvalues: result (val)
                        error(result)
                    end
                )
            end
        end
    end
end

function u295.finishPendingInteractions(a1, a2)
    -- Line: 4177
    -- upvalues: ReactFeatureFlags (val), __subscriberRef (val), describeError (val), includesSomeLane (val)
    -- upvalues: scheduleCallback (val), ImmediatePriority (val)
    if not ReactFeatureFlags.enableSchedulerTracing then
        return
    end

    local pendingLanes = a1.pendingLanes
    local current = nil
    local v1 = true
    local u25 = nil

    if current ~= nil and 0 < a1.memoizedInteractions.size then
        local v2 = computeThreadID(a1, a2)
        current = __subscriberRef.current
        local success, result = xpcall(current.onWorkStopped, describeError, a1.memoizedInteractions, v2)
        v1 = success
        u25 = result
    end

    local pendingInteractionMap = a1.pendingInteractionMap
    pendingInteractionMap:forEach(function(a1, a2)
        -- Line: 4208
        -- upvalues: includesSomeLane (upval), pendingLanes (val), pendingInteractionMap (val), current (ref)
        -- upvalues: describeError (upval), scheduleCallback (upval), ImmediatePriority (upval)
        if not includesSomeLane(pendingLanes, a2) then
            pendingInteractionMap:delete(a2)

            a1:forEach(function(a1)
                -- Line: 4214
                -- upvalues: current (upval), describeError (upval), scheduleCallback (upval), ImmediatePriority (upval)
                a1.__count = a1.__count - 1

                if current ~= nil and a1.__count == 0 then
                    local v1 = describeError
                    local success, result = xpcall(current.onInteractionScheduledWorkCompleted, v1, a1)

                    if not success then
                        scheduleCallback(
                            ImmediatePriority,
                            function() -- Line: 4225; upvalues: result (val)
                                error(result)
                            end
                        )
                    end
                end
            end)
        end
    end)

    if not v1 then
        scheduleCallback(
            ImmediatePriority,
            function() -- Line: 4237; upvalues: u25 (ref)
                error(u25)
            end
        )
    end
end

local u640 = false
local u641 = false
local unstable_flushAllWithoutAsserting = Scheduler.unstable_flushAllWithoutAsserting
local u647 = typeof(unstable_flushAllWithoutAsserting) == "function"

local function flushActWork()
    -- Line: 4256
    -- upvalues: unstable_flushAllWithoutAsserting (val), u640 (ref), describeError (val), u16 (val)
    local v1

    if unstable_flushAllWithoutAsserting ~= nil then
        v1 = u640
        u640 = true
        local success, result = xpcall(unstable_flushAllWithoutAsserting, describeError)
        u640 = v1

        if success then
            return result
        end

        error(result)

        return
    end

    v1 = u640
    u640 = true
    local success_2, result_2 = xpcall(
        function() -- Line: 4276; upvalues: u16 (upval)
            local v1 = false

            while u16.flushPassiveEffects() do
                v1 = true
            end

            return v1
        end,
        describeError
    )
    u640 = v1

    if success_2 then
        return result_2
    end

    error(result_2)
end

function flushWorkAndMicroTasks(a1)
    -- Line: 4295
    -- upvalues: flushActWork (val), describeError (val), enqueueTask (val), flushWorkAndMicroTasks (val)
    -- types: a1: function
    local success, result = xpcall(flushActWork, describeError)

    if success then
        local success_2, result_2 = xpcall(
            enqueueTask,
            describeError,
            function() -- Line: 4299; upvalues: flushActWork (upval), flushWorkAndMicroTasks (upval), a1 (val)
                if flushActWork() then
                    flushWorkAndMicroTasks(a1)
                    return
                end

                a1()
            end
        )
        success = success_2
        result = result_2
    end

    if not success then
        a1(result)
    end
end

function u16.act(a1)
    -- Line: 4313
    -- upvalues: __DEV__ (val), ReactGlobals (val), u357 (ref), console (val), u356 (ref), IsSomeRendererActing (val)
    -- upvalues: u16 (val), u641 (ref), describeError (val), Promise (val), u647 (val), flushWorkAndMicroTasks (val)
    -- upvalues: flushActWork (val)
    -- types: a1: function
    if not __DEV__ and not ReactGlobals.__ROACT_17_MOCK_SCHEDULER__ and u357 == false then
        u357 = true
        console.error("act(...) is not supported in production builds of React, and might not behave as expected.")
    end

    local u10 = u356
    u356 = u356 + 1
    local current = IsSomeRendererActing.current
    local current_2 = u16.IsThisRendererActing.current
    local u18 = u641
    IsSomeRendererActing.current = true
    u16.IsThisRendererActing.current = true
    u641 = true

    local function onDone()
        -- Line: 4338
        -- upvalues: u356 (upval), IsSomeRendererActing (upval), current (val), u16 (upval), current_2 (val)
        -- upvalues: u641 (upval), u18 (val), __DEV__ (upval), u10 (val), console (upval)
        u356 = u356 - 1
        IsSomeRendererActing.current = current
        u16.IsThisRendererActing.current = current_2
        u641 = u18

        if __DEV__ and u10 < u356 then
            console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
        end
    end

    local success, result = xpcall(u16.batchedUpdates, describeError, a1)

    if not success then
        u356 = u356 - 1
        IsSomeRendererActing.current = current
        u16.IsThisRendererActing.current = current_2
        u641 = u18

        if __DEV__ and u10 < u356 then
            console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
        end

        error(result)
    end

    if result ~= nil and typeof(result) == "table" and typeof(result.andThen) == "function" then
        local u56 = false

        if __DEV__ and typeof(Promise) ~= nil then
            (Promise.resolve():andThen(function() -- Line: 4371
            end)):andThen(function() -- Line: 4371; upvalues: u56 (ref), console (upval)
                if u56 == false then
                    console.error("You called act(Promise.new(function() --[[ ... ]] end)) without :await() or :expect(). This could lead to unexpected testing behaviour, interleaving multiple act calls and mixing their scopes. You should - act(function() Promise.new(function() --[[ ... ]] end):await() end);")
                end
            end)
        end

        return {
            andThen = function(a1, a2, a3)
                -- Line: 4390
                -- upvalues: u56 (ref), result (val), u356 (upval), u647 (upval), current (val)
                -- upvalues: IsSomeRendererActing (upval), u16 (upval), current_2 (val), u641 (upval), u18 (val)
                -- upvalues: __DEV__ (upval), u10 (val), console (upval), flushWorkAndMicroTasks (upval)
                u56 = true
                return result:andThen(
                    function()
                        -- Line: 4392
                        -- upvalues: u356 (upval), u647 (upval), current (upval), IsSomeRendererActing (upval)
                        -- upvalues: u16 (upval), current_2 (upval), u641 (upval), u18 (upval), __DEV__ (upval)
                        -- upvalues: u10 (upval), console (upval), a2 (val), flushWorkAndMicroTasks (upval), a3 (val)
                        if u356 > 1 then
                            u356 = u356 - 1
                            IsSomeRendererActing.current = current
                            u16.IsThisRendererActing.current = current_2
                            u641 = u18

                            if __DEV__ and u10 < u356 then
                                console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
                            end

                            a2()

                            return
                        end

                        if u647 == true and current == true then
                            u356 = u356 - 1
                            IsSomeRendererActing.current = current
                            u16.IsThisRendererActing.current = current_2
                            u641 = u18

                            if __DEV__ and u10 < u356 then
                                console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
                            end

                            a2()

                            return
                        end

                        flushWorkAndMicroTasks(function(a1)
                            -- Line: 4406
                            -- upvalues: u356 (upval), IsSomeRendererActing (upval), current (upval), u16 (upval)
                            -- upvalues: current_2 (upval), u641 (upval), u18 (upval), __DEV__ (upval), u10 (upval)
                            -- upvalues: console (upval), a3 (upval), a2 (upval)
                            u356 = u356 - 1
                            IsSomeRendererActing.current = current
                            u16.IsThisRendererActing.current = current_2
                            u641 = u18

                            if __DEV__ and u10 < u356 then
                                console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
                            end

                            if a1 then
                                a3(a1)
                                return
                            end

                            a2()
                        end)
                    end,
                    function(a1)
                        -- Line: 4414
                        -- upvalues: u356 (upval), IsSomeRendererActing (upval), current (upval), u16 (upval)
                        -- upvalues: current_2 (upval), u641 (upval), u18 (upval), __DEV__ (upval), u10 (upval)
                        -- upvalues: console (upval), a3 (val)
                        u356 = u356 - 1
                        IsSomeRendererActing.current = current
                        u16.IsThisRendererActing.current = current_2
                        u641 = u18

                        if __DEV__ and u10 < u356 then
                            console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
                        end

                        a3(a1)
                    end
                )
            end,
        }
    end

    if __DEV__ and result ~= nil then
        console.error("The callback passed to act(...) function must return nil, or a Promise. You returned %s", (tostring(result)))
    end

    local success_2, result_2 = xpcall(
        function()
            -- Line: 4433
            -- upvalues: u356 (upval), u647 (upval), current (val), flushActWork (upval), IsSomeRendererActing (upval)
            -- upvalues: u16 (upval), current_2 (val), u641 (upval), u18 (val), __DEV__ (upval), u10 (val)
            -- upvalues: console (upval)
            if u356 == 1 then
                if u647 == false or current == false then
                    flushActWork()
                end
            end

            u356 = u356 - 1
            IsSomeRendererActing.current = current
            u16.IsThisRendererActing.current = current_2
            u641 = u18

            if __DEV__ and u10 < u356 then
                console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
            end
        end,
        describeError
    )

    if not success_2 then
        u356 = u356 - 1
        IsSomeRendererActing.current = current
        u16.IsThisRendererActing.current = current_2
        u641 = u18

        if __DEV__ and u10 < u356 then
            console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
        end

        error(result_2)
    end

    return {
        andThen = function(a1, a2, a3) -- Line: 4453; upvalues: __DEV__ (upval), console (upval)
            if __DEV__ then
                console.error("Do not await the result of calling act(...) with sync logic, it is not a Promise.")
            end

            a2()
        end,
    }
end

function u295.detachFiberAfterEffects(a1)
    -- Line: 4465
    -- upvalues: enableNewTreeCleanupPath (val), u295 (val), deletedTreeCleanUpLevel (val), __DEV__ (val)
    if enableNewTreeCleanupPath then
        local alternate = a1.alternate

        if alternate ~= nil then
            a1.alternate = nil
            u295.detachFiberAfterEffects(alternate)
        end
    end

    if enableNewTreeCleanupPath and deletedTreeCleanUpLevel >= 2 then
        a1.child = nil
        a1.deletions = nil
        a1.sibling = nil

        if __DEV__ then
            a1._debugOwner = nil
        end

        if deletedTreeCleanUpLevel >= 3 then
            a1.return_ = nil
            a1.dependencies = nil
            a1.memoizedProps = nil
            a1.memoizedState = nil
            a1.pendingProps = nil
            a1.stateNode = nil
            a1.updateQueue = nil
        end

        return
    end

    a1.child = nil
    a1.deletions = nil
    a1.dependencies = nil
    a1.memoizedProps = nil
    a1.memoizedState = nil
    a1.pendingProps = nil
    a1.sibling = nil
    a1.stateNode = nil
    a1.updateQueue = nil

    if not __DEV__ then
        return
    end

    a1._debugOwner = nil
end

return u16