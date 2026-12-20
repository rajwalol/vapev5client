-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactUpdateQueue.roblox.spec"]
-- Decompile time: 19.73 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local jest = JestGlobals.jest
local describe = JestGlobals.describe
local u13 = nil
local u14 = nil
local u15 = nil
local u16 = nil
local u17 = nil
local u18 = nil
local u19 = nil
local u20 = nil
local u21 = nil
local u22 = nil
local u23 = {userName = "Dan"}
local u24 = {myVariable = 90210}

beforeEach(function()
    -- Line: 23
    -- upvalues: jest (val), u13 (ref), Parent (val), u14 (ref), u15 (ref), u16 (ref), u18 (ref), u17 (ref), u20 (ref)
    -- upvalues: u19 (ref), u21 (ref), u24 (val)
    jest.resetModules()

    u13 = require(Parent.React)
    u14 = require(script.Parent.Parent["ReactUpdateQueue.new"])
    u15 = require(script.Parent.Parent["ReactFiber.new"])
    u16 = require(script.Parent.Parent.ReactFiberLane)
    u18 = u13.Component:extend("fundamental")
    u17 = u15.createFiberFromFundamental(u18)
    u20 = u16.NoLane
    u19 = u14.createUpdate(0, u20)
    u21 = false
    u19.payload = u24

    function u19.callback() -- Line: 38; upvalues: u21 (upval)
        u21 = true
    end

    u19.lane = u20
end)

describe(
    "new ReactUpdateQueue",
    function() -- Line: 44; upvalues: it (val), expect (val), u14 (ref), u22 (ref), u15 (ref), u17 (ref), u19 (ref)
        it(
            "does not have force update",
            function() -- Line: 45; upvalues: expect (upval), u14 (upval)
                expect(u14.checkHasForceUpdateAfterProcessing()).toEqual(false)
            end
        )

        it(
            "enqueue before initialize is a no-op",
            function()
                -- Line: 49
                -- upvalues: u22 (upval), u15 (upval), u17 (upval), u14 (upval), u19 (upval), expect (upval)
                u22 = u15.createWorkInProgress(
                    u17,
                    {}
                )
                u14.enqueueUpdate(u22, u19)
                expect(u22.updateQueue).toEqual(nil)
            end
        )
    end
)

describe(
    "initialized ReactUpdateQueue",
    function() -- Line: 56; upvalues: beforeEach (val), u14 (ref), u22 (ref), it (val), expect (val), u19 (ref)
        beforeEach(function() -- Line: 57; upvalues: u14 (upval), u22 (upval)
            u14.initializeUpdateQueue(u22)
        end)

        it(
            "initializes fiber",
            function() -- Line: 61; upvalues: expect (upval), u22 (upval)
                expect(u22.updateQueue).toBeDefined()
            end
        )

        it(
            "enqueues first update",
            function() -- Line: 65; upvalues: expect (upval), u19 (upval), u14 (upval), u22 (upval)
                expect(u19.tag).toBe(0)
                u14.enqueueUpdate(u22, u19)
                expect(u19.next).toBe(u19)
                expect(u22.updateQueue.shared.pending).toBe(u19)
            end
        )

        it(
            "enqueues same update twice",
            function() -- Line: 73; upvalues: u14 (upval), u22 (upval), u19 (upval), expect (upval)
                u14.enqueueUpdate(u22, u19)
                u14.enqueueUpdate(u22, u19)
                expect(u19.next).toBe(u19)
                expect(u19.next.next).toBe(u19)
                expect(u22.updateQueue.shared.pending).toBe(u19)
            end
        )
    end
)

describe(
    "processUpdateQueue",
    function()
        -- Line: 83
        -- upvalues: beforeEach (val), u14 (ref), u17 (ref), u22 (ref), u15 (ref), u23 (val), it (val), u18 (ref)
        -- upvalues: u16 (ref), expect (val), u19 (ref), u21 (ref), u24 (val)
        beforeEach(function() -- Line: 84; upvalues: u14 (upval), u17 (upval), u22 (upval), u15 (upval), u23 (upval)
            u14.initializeUpdateQueue(u17)

            u22 = u15.createWorkInProgress(u17, u23)
        end)

        it(
            "with empty queue",
            function()
                -- Line: 89
                -- upvalues: u14 (upval), u22 (upval), u23 (upval), u18 (upval), u16 (upval), expect (upval)
                u14.processUpdateQueue(u22, u23, u18, u16.NoLanes)
                expect(u22.memoizedState).toBe(nil)
            end
        )

        it(
            "with non-empty queue",
            function()
                -- Line: 100
                -- upvalues: u14 (upval), u22 (upval), u19 (upval), expect (upval), u23 (upval), u18 (upval)
                -- upvalues: u16 (upval), u21 (upval), u24 (upval)
                u14.enqueueUpdate(u22, u19)
                expect(u22.memoizedState).toBe(nil)
                u14.processUpdateQueue(u22, u23, u18, u16.NoLanes)
                expect(u21).toBe(false)
                expect(u22.memoizedState).toEqual(u24)
            end
        )
    end
)

describe(
    "commitUpdateQueue",
    function()
        -- Line: 116
        -- upvalues: beforeEach (val), u20 (ref), u16 (ref), u19 (ref), u14 (ref), u21 (ref), u24 (val), u17 (ref)
        -- upvalues: u22 (ref), u15 (ref), u23 (val), it (val), expect (val), u18 (ref)
        beforeEach(function()
            -- Line: 117
            -- upvalues: u20 (upval), u16 (upval), u19 (upval), u14 (upval), u21 (upval), u24 (upval), u17 (upval)
            -- upvalues: u22 (upval), u15 (upval), u23 (upval)
            u20 = u16.SomeRetryLane
            u19 = u14.createUpdate(0, u20)
            u21 = false
            u19.payload = u24

            function u19.callback() -- Line: 122; upvalues: u21 (upval)
                u21 = true
            end

            u19.lane = u20

            u14.initializeUpdateQueue(u17)

            u22 = u15.createWorkInProgress(u17, u23)
        end)

        it(
            "with non-empty queue",
            function()
                -- Line: 130
                -- upvalues: u14 (upval), u22 (upval), u19 (upval), expect (upval), u23 (upval), u18 (upval)
                -- upvalues: u16 (upval), u17 (upval), u21 (upval)
                u14.enqueueUpdate(u22, u19)
                expect(u22.memoizedState).toBe(nil)
                u14.processUpdateQueue(u22, u23, u18, u16.RetryLanes)
                expect(u17.updateQueue.effects).never.toBe(nil)
                u14.commitUpdateQueue(u22, u17.updateQueue, u18)
                expect(u21).toBe(true)
            end
        )
    end
)

describe(
    "enqueueCapturedUpdate",
    function()
        -- Line: 154
        -- upvalues: beforeEach (val), u20 (ref), u16 (ref), u19 (ref), u14 (ref), u17 (ref), u22 (ref), u15 (ref)
        -- upvalues: u23 (val), it (val), expect (val)
        beforeEach(function()
            -- Line: 155
            -- upvalues: u20 (upval), u16 (upval), u19 (upval), u14 (upval), u17 (upval), u22 (upval), u15 (upval)
            -- upvalues: u23 (upval)
            u20 = u16.NoLane
            u19 = u14.createUpdate(0, u20)
            u19.tag = u14.CaptureUpdate
            u19.lane = u20

            u14.initializeUpdateQueue(u17)

            u22 = u15.createWorkInProgress(u17, u23)
            local ReactFiberFlags = require(script.Parent.Parent.ReactFiberFlags)
            u22.flags = bit32.bor(0, ReactFiberFlags.ShouldCapture)
        end)

        it(
            "sets lastBaseUpdate",
            function() -- Line: 166; upvalues: u14 (upval), u22 (upval), u19 (upval), expect (upval)
                u14.enqueueCapturedUpdate(u22, u19)
                expect(u22.updateQueue.lastBaseUpdate).toEqual(u19)
            end
        )
    end
)