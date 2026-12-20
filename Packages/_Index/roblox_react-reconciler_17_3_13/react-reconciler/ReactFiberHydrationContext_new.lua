-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"]["ReactFiberHydrationContext.new"]
-- Decompile time: 27.55 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.Shared).console

local function unimplemented(a1) -- Line: 18; types: a1: string
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: " .. a1)
    error("FIXME (roblox): " .. a1 .. " is unimplemented", 2)
end

require(script.Parent.ReactInternalTypes)

local ReactFiberHostConfig = require(script.Parent.ReactFiberHostConfig)
require(script.Parent["ReactFiberSuspenseComponent.new"])

local ReactWorkTags = require(script.Parent.ReactWorkTags)
local HostComponent = ReactWorkTags.HostComponent
local HostText = ReactWorkTags.HostText
local HostRoot = ReactWorkTags.HostRoot
local SuspenseComponent = ReactWorkTags.SuspenseComponent
local v1 = require(script.Parent.ReactFiberFlags)
local Placement = v1.Placement
local Hydrating = v1.Hydrating
local invariant = require(Parent.Shared).invariant
local createFiberFromDehydratedFragment = require(script.Parent["ReactFiber.new"]).createFiberFromDehydratedFragment
local supportsHydration = ReactFiberHostConfig.supportsHydration
local getNextHydratableSibling = ReactFiberHostConfig.getNextHydratableSibling
local getFirstHydratableChild = ReactFiberHostConfig.getFirstHydratableChild
local canHydrateInstance = ReactFiberHostConfig.canHydrateInstance
local canHydrateTextInstance = ReactFiberHostConfig.canHydrateTextInstance
local canHydrateSuspenseInstance = ReactFiberHostConfig.canHydrateSuspenseInstance
local hydrateInstance = ReactFiberHostConfig.hydrateInstance
local hydrateTextInstance = ReactFiberHostConfig.hydrateTextInstance
local hydrateSuspenseInstance = ReactFiberHostConfig.hydrateSuspenseInstance
local getNextHydratableInstanceAfterSuspenseInstance = ReactFiberHostConfig.getNextHydratableInstanceAfterSuspenseInstance
local didNotMatchHydratedContainerTextInstance = ReactFiberHostConfig.didNotMatchHydratedContainerTextInstance
local didNotMatchHydratedTextInstance = ReactFiberHostConfig.didNotMatchHydratedTextInstance
local shouldSetTextContent = ReactFiberHostConfig.shouldSetTextContent
local enableSuspenseServerRenderer = require(Parent.Shared).ReactFeatureFlags.enableSuspenseServerRenderer
local OffscreenLane = (require(script.Parent.ReactFiberLane)).OffscreenLane
local u80 = nil
local u81 = nil
local u82 = false

function warnIfHydrating() -- Line: 92; upvalues: ReactGlobals (val), u82 (ref), console (val)
    if ReactGlobals.__DEV__ and u82 then
        console.error("We should not be hydrating here. This is a bug in React. Please file a bug.")
    end
end

function enterHydrationState(a1)
    -- Line: 102
    -- upvalues: supportsHydration (val), u81 (ref), getFirstHydratableChild (val), u80 (ref), u82 (ref)
    if not supportsHydration then
        return false
    end

    u81 = getFirstHydratableChild(a1.stateNode.containerInfo)
    u80 = a1
    u82 = true

    return true
end

function reenterHydrationStateFromDehydratedSuspenseInstance(a1, a2)
    -- Line: 114
    -- upvalues: supportsHydration (val), u81 (ref), getNextHydratableSibling (val), u82 (ref)
    if not supportsHydration then
        return false
    end

    u81 = getNextHydratableSibling(a2)
    popToNextHostParent(a1)

    u82 = true

    return true
end

function deleteHydratableInstance(a1, a2) -- Line: 128
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: deleteHydratableInstance")
    error("FIXME (roblox): deleteHydratableInstance is unimplemented", 2)
end

function insertNonHydratedInstance(a1, a2)
    -- Line: 163
    -- upvalues: Hydrating (val), Placement (val), ReactGlobals (val)
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: insertNonHydratedInstance")
    error("FIXME (roblox): insertNonHydratedInstance is unimplemented", 2)

    a2.flags = bit32.bor(bit32.band(a2.flags, (bit32.bnot(Hydrating))), Placement)
end

function tryHydrate(a1, a2)
    -- Line: 227
    -- upvalues: HostComponent (val), canHydrateInstance (val), HostText (val), canHydrateTextInstance (val)
    -- upvalues: SuspenseComponent (val), enableSuspenseServerRenderer (val), canHydrateSuspenseInstance (val)
    -- upvalues: OffscreenLane (val), createFiberFromDehydratedFragment (val)
    local v1

    if a1.tag == HostComponent then
        local v2 = canHydrateInstance(a2, a1.type, a1.pendingProps)

        if v2 == nil then
            return false
        end

        a1.stateNode = v2

        return true
    end

    if a1.tag == HostText then
        v1 = canHydrateTextInstance(a2, a1.pendingProps)

        if v1 == nil then
            return false
        end

        a1.stateNode = v1

        return true
    end

    if a1.tag ~= SuspenseComponent then
        return false
    end

    if enableSuspenseServerRenderer then
        local v3 = canHydrateSuspenseInstance(a2)

        if v3 ~= nil then
            a1.memoizedState = {dehydrated = v3, retryLane = OffscreenLane}
            v1 = createFiberFromDehydratedFragment(v3)
            v1.return_ = a1
            a1.child = v1

            return true
        end
    end

    return false
end

function tryToClaimNextHydratableInstance(a1)
    -- Line: 272
    -- upvalues: u82 (ref), u81 (ref), u80 (ref), getNextHydratableSibling (val), getFirstHydratableChild (val)
    if not u82 then
        return
    end

    local v1 = u81

    if not v1 then
        insertNonHydratedInstance(u80, a1)

        u82 = false
        u80 = a1

        return
    end

    local v2 = v1

    if tryHydrate(a1, v1) then
        u80 = a1
        u81 = getFirstHydratableChild(v1)

        return
    end

    v1 = getNextHydratableSibling(v2)

    if v1 and tryHydrate(a1, v1) then
        deleteHydratableInstance(u80, v2)

        u80 = a1
        u81 = getFirstHydratableChild(v1)

        return
    end

    insertNonHydratedInstance(u80, a1)

    u82 = false
    u80 = a1
end

function prepareToHydrateHostInstance(a1, a2, a3)
    -- Line: 308
    -- upvalues: supportsHydration (val), invariant (val), hydrateInstance (val)
    if not supportsHydration then
        invariant(false, "Expected prepareToHydrateHostInstance() to never be called. This error is likely caused by a bug in React. Please file an issue.")
    end

    local v1 = hydrateInstance(a1.stateNode, a1.type, a1.memoizedProps, a2, a3, a1)
    a1.updateQueue = v1

    if v1 ~= nil then
        return true
    end

    return false
end

function prepareToHydrateHostTextInstance(a1)
    -- Line: 340
    -- upvalues: supportsHydration (val), invariant (val), hydrateTextInstance (val), ReactGlobals (val), u80 (ref)
    -- upvalues: HostRoot (val), didNotMatchHydratedContainerTextInstance (val), HostComponent (val)
    -- upvalues: didNotMatchHydratedTextInstance (val)
    if not supportsHydration then
        invariant(false, "Expected prepareToHydrateHostTextInstance() to never be called. This error is likely caused by a bug in React. Please file an issue.")
    end

    local stateNode = a1.stateNode
    local memoizedProps = a1.memoizedProps
    local v1 = hydrateTextInstance(stateNode, memoizedProps, a1)

    if ReactGlobals.__DEV__ and v1 then
        local v2 = u80

        if v2 ~= nil then
            if v2.tag == HostRoot then
                didNotMatchHydratedContainerTextInstance(v2.stateNode.containerInfo, stateNode, memoizedProps)
                return v1
            end

            if v2.tag == HostComponent then
                didNotMatchHydratedTextInstance(v2.type, v2.memoizedProps, v2.stateNode, stateNode, memoizedProps)
            end
        end
    end

    return v1
end

function prepareToHydrateHostSuspenseInstance(a1)
    -- Line: 383
    -- upvalues: supportsHydration (val), invariant (val), hydrateSuspenseInstance (val)
    local dehydrated

    if not supportsHydration then
        invariant(false, "Expected prepareToHydrateHostSuspenseInstance() to never be called. This error is likely caused by a bug in React. Please file an issue.")
    end

    local memoizedState = a1.memoizedState
    invariant(if memoizedState == nil then nil else memoizedState.dehydrated, "Expected to have a hydrated suspense instance. This error is likely caused by a bug in React. Please file an issue.")
    hydrateSuspenseInstance(dehydrated, a1)
end

function skipPastDehydratedSuspenseInstance(a1)
    -- Line: 408
    -- upvalues: supportsHydration (val), invariant (val), getNextHydratableInstanceAfterSuspenseInstance (val)
    local dehydrated

    if not supportsHydration then
        invariant(false, "Expected skipPastDehydratedSuspenseInstance() to never be called. This error is likely caused by a bug in React. Please file an issue.")
    end

    local memoizedState = a1.memoizedState
    invariant(if memoizedState == nil then nil else memoizedState.dehydrated, "Expected to have a hydrated suspense instance. This error is likely caused by a bug in React. Please file an issue.")

    return getNextHydratableInstanceAfterSuspenseInstance(dehydrated)
end

function popToNextHostParent(a1)
    -- Line: 431
    -- upvalues: HostComponent (val), HostRoot (val), SuspenseComponent (val), u80 (ref)
    local return_ = a1.return_

    while return_ ~= nil do
        if return_.tag == HostComponent
            or return_.tag == HostRoot
            or return_.tag == SuspenseComponent then
            break
        end

        return_ = return_.return_
    end

    u80 = return_
end

function popHydrationState(a1)
    -- Line: 444
    -- upvalues: supportsHydration (val), u80 (ref), u82 (ref), HostComponent (val), shouldSetTextContent (val)
    -- upvalues: u81 (ref), getNextHydratableSibling (val), SuspenseComponent (val)
    if not supportsHydration or a1 ~= u80 then
        return false
    end

    if not u82 then
        popToNextHostParent(a1)

        u82 = true

        return false
    end

    local type = a1.type

    if a1.tag ~= HostComponent
        or type ~= "head"
            and type ~= "body" and not shouldSetTextContent(type, a1.memoizedProps) then
        local v1 = u81

        while v1 do
            deleteHydratableInstance(a1, v1)

            v1 = getNextHydratableSibling(v1)
        end
    end

    popToNextHostParent(a1)

    u81 = if a1.tag ~= SuspenseComponent then
        if not u80 then nil else getNextHydratableSibling(a1.stateNode)
    else
        skipPastDehydratedSuspenseInstance(a1)

    return true
end

function resetHydrationState() -- Line: 497; upvalues: supportsHydration (val), u80 (ref), u81 (ref), u82 (ref)
    if not supportsHydration then
        return
    end

    u80 = nil
    u81 = nil
    u82 = false
end

function getIsHydrating() -- Line: 507; upvalues: u82 (ref)
    return u82
end

return {
    warnIfHydrating = warnIfHydrating,
    enterHydrationState = enterHydrationState,
    getIsHydrating = getIsHydrating,
    reenterHydrationStateFromDehydratedSuspenseInstance = reenterHydrationStateFromDehydratedSuspenseInstance,
    resetHydrationState = resetHydrationState,
    tryToClaimNextHydratableInstance = tryToClaimNextHydratableInstance,
    prepareToHydrateHostInstance = prepareToHydrateHostInstance,
    prepareToHydrateHostTextInstance = prepareToHydrateHostTextInstance,
    prepareToHydrateHostSuspenseInstance = prepareToHydrateHostSuspenseInstance,
    popHydrationState = popHydrationState,
}