-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"]["ReactFiberNewContext.new"]
-- Decompile time: 34.07 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Number = LuauPolyfill.Number
local Error = LuauPolyfill.Error
local console = require(Parent.Shared).console
local enableAllocationTrims = require(Parent.Shared).ReactFeatureFlags.enableAllocationTrims

require(Parent.Shared)
require(script.Parent.ReactInternalTypes)

local v1 = require(script.Parent["ReactFiberStack.new"])
local ReactFiberLane = require(script.Parent.ReactFiberLane)
local v2 = require(script.Parent["ReactUpdateQueue.new"])
local isPrimaryRenderer = require(script.Parent.ReactFiberHostConfig).isPrimaryRenderer
local createCursor = v1.createCursor
local push = v1.push
local pop = v1.pop
local MAX_SIGNED_31_BIT_INT = require(script.Parent.MaxInts).MAX_SIGNED_31_BIT_INT
local ReactWorkTags = require(script.Parent.ReactWorkTags)
local ContextProvider = ReactWorkTags.ContextProvider
local ClassComponent = ReactWorkTags.ClassComponent
local NoLanes = ReactFiberLane.NoLanes
local NoTimestamp = ReactFiberLane.NoTimestamp
local isSubsetOfLanes = ReactFiberLane.isSubsetOfLanes
local includesSomeLane = ReactFiberLane.includesSomeLane
local mergeLanes = ReactFiberLane.mergeLanes
local pickArbitraryLane = ReactFiberLane.pickArbitraryLane
local objectIs = require(Parent.Shared).objectIs
local createUpdate = v2.createUpdate
local ForceUpdate = v2.ForceUpdate
local u80 = {}
local u83 = createCursor(nil)
local u86 = nil

if ReactGlobals.__DEV__ then
    u86 = {}
end

local u87 = nil
local u88 = nil
local u89 = nil
local u90 = false

function u80.resetContextDependencies()
    -- Line: 76
    -- upvalues: u87 (ref), u88 (ref), u89 (ref), ReactGlobals (val), u90 (ref)
    u87 = nil
    u88 = nil
    u89 = nil

    if ReactGlobals.__DEV__ then
        u90 = false
    end
end

function u80.enterDisallowedContextReadInDEV() -- Line: 87; upvalues: ReactGlobals (val), u90 (ref)
    if ReactGlobals.__DEV__ then
        u90 = true
    end
end

function u80.exitDisallowedContextReadInDEV() -- Line: 93; upvalues: ReactGlobals (val), u90 (ref)
    if ReactGlobals.__DEV__ then
        u90 = false
    end
end

function u80.pushProvider(a1, a2)
    -- Line: 99
    -- upvalues: isPrimaryRenderer (val), push (val), u83 (val), ReactGlobals (val), u86 (ref), console (val)
    local _context = a1.type._context

    if not isPrimaryRenderer then
        push(u83, _context._currentValue2, a1)

        _context._currentValue2 = a2

        if ReactGlobals.__DEV__ then
            if _context._currentRenderer2 ~= nil and _context._currentRenderer2 ~= u86 then
                console.error("Detected multiple renderers concurrently rendering the same context provider. This is currently unsupported.")
            end

            _context._currentRenderer2 = u86
        end

        return
    end

    push(u83, _context._currentValue, a1)

    _context._currentValue = a2

    if not ReactGlobals.__DEV__ then
        return
    end

    if _context._currentRenderer ~= nil and _context._currentRenderer ~= u86 then
        console.error("Detected multiple renderers concurrently rendering the same context provider. This is currently unsupported.")
    end

    _context._currentRenderer = u86
end

function u80.popProvider(a1) -- Line: 137; upvalues: u83 (val), pop (val), isPrimaryRenderer (val)
    local current = u83.current
    pop(u83, a1)

    local _context = a1.type._context

    if isPrimaryRenderer then
        _context._currentValue = current
        return
    end

    _context._currentValue2 = current
end

function u80.calculateChangedBits(a1, a2, a3) -- Line: 150; upvalues: objectIs (val), MAX_SIGNED_31_BIT_INT (val)
    if objectIs(a3, a2) then
        return 0
    end

    local v1 = MAX_SIGNED_31_BIT_INT

    if typeof(a1._calculateChangedBits) == "function" then
        v1 = a1._calculateChangedBits(a3, a2)
    end

    return (math.floor(v1))
end

function u80.scheduleWorkOnParentPath(a1, a2) -- Line: 181; upvalues: isSubsetOfLanes (val), mergeLanes (val)
    local alternate
    local return_ = a1
    local v1 = a2

    while return_ ~= nil do
        alternate = return_.alternate

        if isSubsetOfLanes(return_.childLanes, v1) then
            if alternate == nil or isSubsetOfLanes(alternate.childLanes, v1) then
                break
            end

            alternate.childLanes = mergeLanes(alternate.childLanes, v1)
        else
            return_.childLanes = mergeLanes(return_.childLanes, v1)

            if alternate ~= nil then
                alternate.childLanes = mergeLanes(alternate.childLanes, v1)
            end
        end

        return_ = return_.return_
    end
end

function u80.propagateContextChange(a1, a2, a3, a4)
    -- Line: 204
    -- upvalues: ClassComponent (val), createUpdate (val), NoTimestamp (val), pickArbitraryLane (val), ForceUpdate (val)
    -- upvalues: u80 (val), ContextProvider (val)
    -- types: a3: number
    local alternate, child_2, dependencies, firstContext, pending, shared, sibling, updateQueue, v1
    local child = a1.child

    if child ~= nil then
        child.return_ = a1
    end

    local v2, v3, v4, v5 = a2, a3, a4, a1

    while child ~= nil do
        dependencies = child.dependencies

        if dependencies == nil then
            child_2 = if child.tag ~= ContextProvider then
                child.child
            else
                if child.type ~= v5.type then child.child else nil
        else
            child_2 = child.child
            firstContext = dependencies.firstContext

            while firstContext ~= nil do
                if firstContext.context == v2
                    and bit32.band(firstContext.observedBits, v3) ~= 0 then
                    if child.tag == ClassComponent then
                        v1 = createUpdate(NoTimestamp, pickArbitraryLane(v4))
                        v1.tag = ForceUpdate
                        updateQueue = child.updateQueue

                        if updateQueue ~= nil then
                            shared = updateQueue.shared
                            pending = shared.pending

                            if pending ~= nil then
                                v1.next = pending.next
                                pending.next = v1
                            else
                                v1.next = v1
                            end

                            shared.pending = v1
                        end
                    end

                    child.lanes = bit32.bor(child.lanes, v4)
                    alternate = child.alternate

                    if alternate ~= nil then
                        alternate.lanes = bit32.bor(alternate.lanes, v4)
                    end

                    u80.scheduleWorkOnParentPath(child.return_, v4)

                    dependencies.lanes = bit32.bor(dependencies.lanes, v4)
                    break
                end

                firstContext = firstContext.next
            end
        end

        if child_2 == nil then
            child_2 = child

            while child_2 ~= nil do
                if child_2 == v5 then
                    child_2 = nil
                    break
                end

                sibling = child_2.sibling

                if sibling ~= nil then
                    sibling.return_ = child_2.return_
                    child_2 = sibling
                    break
                end

                child_2 = child_2.return_
            end
        else
            child_2.return_ = child
        end

        child = child_2
    end
end

function u80.prepareToReadContext(a1, a2, a3)
    -- Line: 343
    -- upvalues: u87 (ref), u88 (ref), u89 (ref), includesSomeLane (val)
    -- types: a3: function
    u87 = a1
    u88 = nil
    u89 = nil
    local dependencies = a1.dependencies

    if dependencies ~= nil and dependencies.firstContext ~= nil then
        if includesSomeLane(dependencies.lanes, a2) then
            a3()
        end

        dependencies.firstContext = nil
    end
end

function u80.readContext(a1, a2)
    -- Line: 366
    -- upvalues: ReactGlobals (val), u90 (ref), console (val), u89 (ref), Number (val), enableAllocationTrims (val)
    -- upvalues: u88 (ref), u87 (ref), Error (val), NoLanes (val), isPrimaryRenderer (val)
    if ReactGlobals.__DEV__ and u90 then
        console.error("Context can only be read while React is rendering. In classes, you can read it in the render method or getDerivedStateFromProps. In function components, you can read it directly in the function body, but not inside Hooks like useReducer() or useMemo().")
    end

    if u89 ~= a1 and a2 ~= false and a2 ~= 0 then
        local MAX_SAFE_INTEGER

        if typeof(a2) ~= "number" then
            u89 = a1
            MAX_SAFE_INTEGER = Number.MAX_SAFE_INTEGER
        elseif a2 ~= Number.MAX_SAFE_INTEGER then
            MAX_SAFE_INTEGER = a2
        else
            u89 = a1
            MAX_SAFE_INTEGER = Number.MAX_SAFE_INTEGER
        end

        if not enableAllocationTrims then end

        local v1 = {context = a1, observedBits = MAX_SAFE_INTEGER}

        if u88 ~= nil then
            u88.next = v1
            u88 = v1
        else
            if u87 == nil then
                error(Error.new("Context can only be read while React is rendering. In classes, you can read it in the render method or getDerivedStateFromProps. In function components, you can read it directly in the function body, but not inside Hooks like useReducer() or useMemo()."))
            end

            u88 = v1

            if not enableAllocationTrims then
                u87.dependencies = {lanes = NoLanes, firstContext = v1}
            else
                local dependencies = u87.dependencies

                if dependencies == nil then
                    u87.dependencies = {lanes = NoLanes, firstContext = v1}
                else
                    dependencies.lanes = NoLanes
                    dependencies.firstContext = v1
                end
            end
        end
    end

    if isPrimaryRenderer then
        return a1._currentValue
    end

    return a1._currentValue2
end

return u80