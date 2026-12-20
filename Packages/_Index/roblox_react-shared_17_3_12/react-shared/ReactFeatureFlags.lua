-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].ReactFeatureFlags
-- Decompile time: 4.35 ms

local Parent = script.Parent.Parent
local v1 = require(Parent.ReactGlobals)
local SafeFlags = require(Parent.SafeFlags)
local v2 = SafeFlags.createGetFFlag("ReactEnableSchedulingProfiler")
local ReactCatchYieldingInDEV = SafeFlags.createGetFFlag("ReactCatchYieldingInDEV")
local ReactFilterInternalStackFrames = SafeFlags.createGetFFlag("ReactFilterInternalStackFrames")
local v3 = {enableDebugTracing = false}
local __PROFILE__ = v2() or v1.__PROFILE__ and v1.__EXPERIMENTAL__
v3.enableSchedulingProfiler = __PROFILE__
local __DEV__ = v1.__DEV__ and ReactCatchYieldingInDEV()
v3.catchYieldingInDEV = __DEV__
v3.debugRenderPhaseSideEffectsForStrictMode = v1.__DEV__
v3.replayFailedUnitOfWorkWithInvokeGuardedCallback = v1.__DEV__
v3.warnAboutDeprecatedLifecycles = true
v3.enableProfilerTimer = v1.__PROFILE__
v3.enableProfilerCommitHooks = v1.__PROFILE__
v3.enableSchedulerTracing = v1.__PROFILE__
v3.enableSuspenseServerRenderer = v1.__EXPERIMENTAL__
v3.enableBlocksAPI = v1.__EXPERIMENTAL__
v3.enableLazyElements = v1.__EXPERIMENTAL__
v3.enableSchedulerDebugging = false
v3.enableFundamentalAPI = false
v3.enableScopeAPI = false
v3.enableCreateEventHandleAPI = false
v3.warnAboutUnmockedScheduler = false
v3.enableSuspenseCallback = false
v3.warnAboutDefaultPropsOnFunctionComponents = false
v3.warnAboutSpreadingKeyToJSX = true
v3.enableComponentStackLocations = true
v3.enableNewReconciler = true
v3.skipUnmountedBoundaries = true
v3.deletedTreeCleanUpLevel = SafeFlags.createGetFInt("ReactDeletedTreeCleanUpLevel", 1)()
v3.enableNewTreeCleanupPath = SafeFlags.createGetFFlag("ReactEnableNewTreeCleanupPath", false)()
local __DEV___2 = v1.__DEV__ and ReactFilterInternalStackFrames()
v3.filterInternalStackFrames = __DEV___2
v3.warnAboutStringRefs = false
v3.disableLegacyContext = false
v3.disableModulePatternComponents = false
v3.warnUnstableRenderSubtreeIntoContainer = false
v3.deferRenderPhaseUpdateToNextBatch = false
v3.decoupleUpdatePriorityFromScheduler = true
v3.enableEagerRootListeners = false
v3.enableDoubleInvokingEffects = false

return v3