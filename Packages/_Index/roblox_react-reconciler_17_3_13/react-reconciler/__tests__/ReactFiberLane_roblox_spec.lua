-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactFiberLane.roblox.spec"]
-- Decompile time: 30.22 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local Object = require(Parent.LuauPolyfill).Object
local v1 = require(script.Parent.Parent["ReactFiberSchedulerPriorities.roblox"])
local ImmediatePriority = v1.ImmediatePriority
local NormalPriority = v1.NormalPriority
local NoPriority = v1.NoPriority
local UserBlockingPriority = v1.UserBlockingPriority
local u29 = nil

beforeEach(function() -- Line: 31; upvalues: jest (val), u29 (ref)
    jest.resetModules()

    u29 = require(script.Parent.Parent.ReactFiberLane)
end)

describe(
    "lanePriorityToSchedulerPriority",
    function()
        -- Line: 36
        -- upvalues: ImmediatePriority (val), UserBlockingPriority (val), NormalPriority (val), NoPriority (val)
        -- upvalues: it (val), u29 (ref), expect (val)
        for i, j in {
            SyncLanePriority = ImmediatePriority,
            SyncBatchedLanePriority = ImmediatePriority,
            InputDiscreteLanePriority = UserBlockingPriority,
            InputContinuousLanePriority = UserBlockingPriority,
            DefaultLanePriority = NormalPriority,
            TransitionPriority = NormalPriority,
            NoLanePriority = NoPriority,
        } do
            it(
                string.format("returns the expected priority (%d) for lane %s", j, i),
                function() -- Line: 56; upvalues: u29 (upval), i (val), expect (upval), j (val)
                    local v1 = u29[i]
                    expect(v1).toBeDefined()
                    expect(u29.lanePriorityToSchedulerPriority(v1)).toBe(j)
                end
            )
        end

        it(
            "throws when giving an invalid lane priority",
            function() -- Line: 66; upvalues: expect (upval), u29 (upval)
                expect(function() -- Line: 67; upvalues: u29 (upval)
                    u29.lanePriorityToSchedulerPriority(999)
                end).toThrow(string.format("Invalid update priority: %s. This is a bug in React", (tostring(999))))
            end
        )
    end
)

describe(
    "getHighestPriorityPendingLanes",
    function() -- Line: 78; upvalues: it (val), u29 (ref), expect (val)
        it(
            "returns the Sync lane and sets the sync lane priority",
            function() -- Line: 79; upvalues: u29 (upval), expect (upval)
                local v1 = {pendingLanes = u29.SyncLane}
                local v2 = u29.getHighestPriorityPendingLanes(v1)

                expect(v2).toBe(u29.SyncLane)

                v2 = u29.returnNextLanesPriority()
                expect(v2).toBe(u29.SyncLanePriority)
            end
        )
    end
)

describe(
    "getNextLanes",
    function()
        -- Line: 89
        -- upvalues: describe (val), beforeEach (val), u29 (ref), it (val), expect (val), Object (val)
        describe(
            "given no pending lanes",
            function() -- Line: 90; upvalues: beforeEach (upval), u29 (upval), it (upval), expect (upval)
                local u0 = nil
                beforeEach(function() -- Line: 93; upvalues: u0 (ref), u29 (upval)
                    u0 = {pendingLanes = u29.NoLanes}
                end)

                it(
                    "returns no lanes",
                    function() -- Line: 97; upvalues: expect (upval), u29 (upval), u0 (ref)
                        expect(u29.getNextLanes(u0, u29.NoLanes)).toBe(u29.NoLanes)
                    end
                )

                it(
                    "sets the highest lane priority to no lane",
                    function() -- Line: 103; upvalues: u29 (upval), u0 (ref), expect (upval)
                        u29.getNextLanes(u0, u29.NoLanes)
                        expect(u29.returnNextLanesPriority()).toBe(u29.NoLanePriority)
                    end
                )
            end
        )

        describe(
            "given expired lanes",
            function()
                -- Line: 110
                -- upvalues: beforeEach (upval), u29 (upval), describe (upval), Object (upval), it (upval)
                -- upvalues: expect (upval)
                local u0 = nil
                beforeEach(function() -- Line: 113; upvalues: u0 (ref), u29 (upval)
                    u0 = {
                        pendingLanes = u29.SyncLane,
                        expiredLanes = u29.SyncLane,
                        suspendedLanes = u29.NoLanes,
                        pingedLanes = u29.NoLanes,
                        entangledLanes = u29.NoLanes,
                    }
                end)

                describe(
                    "no entangled lanes",
                    function()
                        -- Line: 123
                        -- upvalues: describe (upval), beforeEach (upval), u0 (ref), Object (upval), u29 (upval)
                        -- upvalues: it (upval), expect (upval)
                        describe(
                            "pending lanes with higher priority than expired lanes",
                            function()
                                -- Line: 124
                                -- upvalues: beforeEach (upval), u0 (upval), Object (upval), u29 (upval), it (upval)
                                -- upvalues: expect (upval)
                                beforeEach(function() -- Line: 125; upvalues: u0 (upval), Object (upval), u29 (upval)
                                    u0 = Object.assign(
                                        u0,
                                        {
                                            pendingLanes = u29.mergeLanes(u29.SomeRetryLane, u29.DefaultHydrationLane),
                                            expiredLanes = u29.DefaultLanes,
                                        }
                                    )
                                end)

                                it(
                                    "returns the lanes above or equal to the priority of the expired lanes",
                                    function() -- Line: 137; upvalues: u29 (upval), u0 (upval), expect (upval)
                                        local v1 = u29.getNextLanes(u0, u29.NoLanes)
                                        expect(v1).toBe(u29.DefaultHydrationLane)
                                    end
                                )

                                it(
                                    "sets the highest lane priority to sync lane",
                                    function() -- Line: 144; upvalues: u29 (upval), u0 (upval), expect (upval)
                                        u29.getNextLanes(u0, u29.NoLanes)
                                        expect(u29.returnNextLanesPriority()).toBe(u29.SyncLanePriority)
                                    end
                                )
                            end
                        )

                        describe(
                            "pending lanes with lower priority than expired lanes",
                            function()
                                -- Line: 152
                                -- upvalues: beforeEach (upval), u0 (upval), Object (upval), u29 (upval), it (upval)
                                -- upvalues: expect (upval)
                                beforeEach(function() -- Line: 153; upvalues: u0 (upval), Object (upval), u29 (upval)
                                    u0 = Object.assign(
                                        u0,
                                        {
                                            pendingLanes = u29.SyncBatchedLane,
                                            expiredLanes = u29.SyncLane,
                                        }
                                    )
                                end)

                                it(
                                    "returns no lanes",
                                    function() -- Line: 160; upvalues: u29 (upval), u0 (upval), expect (upval)
                                        local v1 = u29.getNextLanes(u0, u29.NoLanes)
                                        expect(v1).toBe(u29.NoLanes)
                                    end
                                )

                                it(
                                    "sets the highest lane priority to sync lane",
                                    function() -- Line: 166; upvalues: u29 (upval), u0 (upval), expect (upval)
                                        u29.getNextLanes(u0, u29.NoLanes)
                                        expect(u29.returnNextLanesPriority()).toBe(u29.SyncLanePriority)
                                    end
                                )
                            end
                        )
                    end
                )

                it(
                    "sets the highest lane priority to sync lane",
                    function() -- Line: 175; upvalues: u29 (upval), u0 (ref), expect (upval)
                        local v1 = u29.getNextLanes(u0, u29.NoLanes)
                        expect(v1).toBe(u29.SyncLane)
                        expect(u29.returnNextLanesPriority()).toBe(u29.SyncLanePriority)
                    end
                )

                it(
                    "sets the highest lane priority to sync lane 2",
                    function() -- Line: 183; upvalues: u0 (ref), Object (upval), u29 (upval), expect (upval)
                        u0 = Object.assign(
                            u0,
                            {expiredLanes = u29.SyncBatchedLane}
                        )
                        local v1 = u29.getNextLanes(u0, u29.NoLanes)

                        expect(v1).toBe(u29.SyncLane)
                        expect(u29.returnNextLanesPriority()).toBe(u29.SyncLanePriority)
                    end
                )
            end
        )
    end
)

describe(
    "includesNonIdleWork",
    function() -- Line: 197; upvalues: it (val), u29 (ref), expect (val)
        for i, j in {
            "SyncLane",
            "SyncBatchedLane",
            "InputDiscreteHydrationLane",
            "DefaultHydrationLane",
            "SomeRetryLane",
            "SelectiveHydrationLane",
        } do
            it(
                string.format("is true for %s", j),
                function() -- Line: 208; upvalues: u29 (upval), j (val), expect (upval)
                    local v1 = u29[j]
                    expect(v1).toBeDefined()
                    expect(u29.includesNonIdleWork(v1)).toBe(true)
                end
            )
        end

        for k, n in {"NoLane", "OffscreenLane", "IdleHydrationLane"} do
            it(
                string.format("is false for %s", n),
                function() -- Line: 223; upvalues: u29 (upval), n (val), expect (upval)
                    local v1 = u29[n]
                    expect(v1).toBeDefined()
                    expect(u29.includesNonIdleWork(v1)).toBe(false)
                end
            )
        end
    end
)

describe(
    "includesOnlyRetries",
    function() -- Line: 232; upvalues: it (val), expect (val), u29 (ref)
        it(
            "is true for a retry lane",
            function() -- Line: 233; upvalues: expect (upval), u29 (upval)
                expect(u29.includesOnlyRetries(u29.SomeRetryLane)).toBe(true)
            end
        )

        it(
            "is false for the sync lane",
            function() -- Line: 239; upvalues: expect (upval), u29 (upval)
                expect(u29.includesOnlyRetries(u29.SyncLane)).toBe(false)
            end
        )

        it(
            "is false for a retry lane merged with another lane",
            function() -- Line: 245; upvalues: u29 (upval), expect (upval)
                local v1 = u29.mergeLanes(u29.SyncLane, u29.SomeRetryLane)
                expect(u29.includesOnlyRetries(v1)).toBe(false)
            end
        )
    end
)

describe(
    "includesSomeLane",
    function() -- Line: 254; upvalues: it (val), u29 (ref), expect (val)
        it(
            "is true given the same lane",
            function() -- Line: 255; upvalues: u29 (upval), expect (upval)
                local SyncLane = u29.SyncLane
                expect(u29.includesSomeLane(SyncLane, SyncLane)).toBe(true)
            end
        )

        it(
            "is true given lanes that includes the other",
            function() -- Line: 260; upvalues: u29 (upval), expect (upval)
                local SyncLane = u29.SyncLane
                local v1 = u29.mergeLanes(SyncLane, u29.DefaultHydrationLane)

                expect(u29.includesSomeLane(v1, SyncLane)).toBe(true)
            end
        )

        it(
            "is false for two seperate lanes",
            function() -- Line: 268; upvalues: expect (upval), u29 (upval)
                expect(u29.includesSomeLane(u29.SyncLane, u29.DefaultHydrationLane)).toBe(false)
            end
        )
    end
)

describe(
    "isSubsetOfLanes",
    function() -- Line: 278; upvalues: it (val), u29 (ref), expect (val)
        it(
            "is true given the same lane",
            function() -- Line: 279; upvalues: u29 (upval), expect (upval)
                local SyncLane = u29.SyncLane
                expect(u29.isSubsetOfLanes(SyncLane, SyncLane)).toBe(true)
            end
        )

        it(
            "is true given lanes that includes the other",
            function() -- Line: 285; upvalues: u29 (upval), expect (upval)
                local v1 = u29.mergeLanes(u29.SyncLane, u29.DefaultHydrationLane)
                local v2 = u29.mergeLanes(v1, u29.SyncBatchedLane)

                expect(u29.includesSomeLane(v2, v1)).toBe(true)
            end
        )

        it(
            "is false for two seperate lanes",
            function() -- Line: 296; upvalues: expect (upval), u29 (upval)
                expect(u29.includesSomeLane(u29.SyncLane, u29.DefaultHydrationLane)).toBe(false)
            end
        )
    end
)

describe(
    "mergeLanes",
    function() -- Line: 306; upvalues: it (val), u29 (ref), expect (val)
        it(
            "returns a lane that includes both inputs",
            function() -- Line: 307; upvalues: u29 (upval), expect (upval)
                local SyncLane = u29.SyncLane
                local DefaultHydrationLane = u29.DefaultHydrationLane
                local v1 = u29.mergeLanes(SyncLane, DefaultHydrationLane)

                expect(u29.includesSomeLane(v1, SyncLane)).toBe(true)
                expect(u29.includesSomeLane(v1, DefaultHydrationLane)).toBe(true)
            end
        )

        it(
            "returns the same lane given two identical lanes",
            function() -- Line: 316; upvalues: u29 (upval), expect (upval)
                local SyncLane = u29.SyncLane
                expect(u29.mergeLanes(SyncLane, SyncLane)).toBe(SyncLane)
            end
        )
    end
)

describe(
    "removeLanes",
    function() -- Line: 322; upvalues: it (val), u29 (ref), expect (val)
        it(
            "returns the lanes without the given lane",
            function() -- Line: 323; upvalues: u29 (upval), expect (upval)
                local SyncLane = u29.SyncLane
                local DefaultHydrationLane = u29.DefaultHydrationLane
                local v1 = u29.mergeLanes(SyncLane, DefaultHydrationLane)

                expect(u29.removeLanes(v1, SyncLane)).toBe(DefaultHydrationLane)
                expect(u29.removeLanes(v1, DefaultHydrationLane)).toBe(SyncLane)
            end
        )

        it(
            "returns the same lane when removing a lane not included",
            function() -- Line: 332; upvalues: u29 (upval), expect (upval)
                local v1 = u29.mergeLanes(u29.SyncLane, u29.DefaultHydrationLane)
                expect(u29.removeLanes(v1, u29.SyncBatchedLane)).toBe(v1)
            end
        )
    end
)

describe(
    "higherPriorityLane",
    function() -- Line: 343; upvalues: it (val), u29 (ref), expect (val)
        it(
            "returns the other lane if one is NoLane",
            function() -- Line: 344; upvalues: u29 (upval), expect (upval)
                local SyncLane = u29.SyncLane
                expect(u29.higherPriorityLane(u29.NoLane, SyncLane)).toBe(SyncLane)
                expect(u29.higherPriorityLane(SyncLane, u29.NoLane)).toBe(SyncLane)
            end
        )

        it(
            "returns the higher priority lane",
            function() -- Line: 355; upvalues: u29 (upval), expect (upval)
                local SyncLane = u29.SyncLane
                local OffscreenLane = u29.OffscreenLane

                expect(u29.higherPriorityLane(SyncLane, OffscreenLane)).toBe(SyncLane)
                expect(u29.higherPriorityLane(OffscreenLane, SyncLane)).toBe(SyncLane)
            end
        )
    end
)

describe(
    "higherLanePriority",
    function() -- Line: 367; upvalues: it (val), u29 (ref), expect (val)
        it(
            "returns the other priority if one is NoLanePriority",
            function() -- Line: 368; upvalues: u29 (upval), expect (upval)
                local DefaultLanePriority = u29.DefaultLanePriority
                expect(u29.higherLanePriority(u29.NoLanePriority, DefaultLanePriority)).toBe(DefaultLanePriority)
                expect(u29.higherLanePriority(DefaultLanePriority, u29.NoLanePriority)).toBe(DefaultLanePriority)
            end
        )

        it(
            "returns the higher lane priority",
            function() -- Line: 378; upvalues: u29 (upval), expect (upval)
                local SyncLanePriority = u29.SyncLanePriority
                local TransitionPriority = u29.TransitionPriority

                expect(u29.higherLanePriority(SyncLanePriority, TransitionPriority)).toBe(SyncLanePriority)
                expect(u29.higherLanePriority(TransitionPriority, SyncLanePriority)).toBe(SyncLanePriority)
            end
        )
    end
)