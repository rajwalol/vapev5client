-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactFiberTreeReflection.roblox.spec"]
-- Decompile time: 90.48 ms

local Parent = script.Parent.Parent
local Parent_2 = script.Parent.Parent.Parent
local JestGlobals = require(Parent_2.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local Object = require(Parent_2.LuauPolyfill).Object
local set = require(Parent_2.Shared).ReactInstanceMap.set
local v1 = require(Parent.ReactWorkTags)
local ClassComponent = v1.ClassComponent
local HostRoot = v1.HostRoot
local FunctionComponent = v1.FunctionComponent
local SuspenseComponent = v1.SuspenseComponent
v1 = require(Parent.ReactFiberFlags)
local NoFlags = v1.NoFlags
local Placement = v1.Placement
local Hydrating = v1.Hydrating
local u45 = require(Parent.ReactFiberLane)
local u46 = nil

describe(
    "ReactFiberTreeReflection",
    function()
        -- Line: 27
        -- upvalues: beforeEach (val), jest (val), u46 (ref), Parent (val), describe (val), Object (val)
        -- upvalues: SuspenseComponent (val), it (val), expect (val), FunctionComponent (val), HostRoot (val)
        -- upvalues: NoFlags (val), u45 (val), set (val), Placement (val), Hydrating (val), ClassComponent (val)
        beforeEach(function() -- Line: 28; upvalues: jest (upval), u46 (upval), Parent (upval)
            jest.resetModules()

            u46 = require(Parent.ReactFiberTreeReflection)
        end)

        describe(
            "getSuspenseInstanceFromFiber",
            function()
                -- Line: 34
                -- upvalues: beforeEach (upval), u46 (upval), Object (upval), SuspenseComponent (upval), it (upval)
                -- upvalues: expect (upval), FunctionComponent (upval)
                local u0 = nil
                beforeEach(function() -- Line: 37; upvalues: u0 (ref), u46 (upval)
                    u0 = u46.getSuspenseInstanceFromFiber
                end)

                local function mockFiber(a1) -- Line: 42; upvalues: Object (upval), SuspenseComponent (upval)
                    return Object.assign(
                        {tag = SuspenseComponent},
                        a1
                    )
                end

                it(
                    "returns the dehydrated memoized state from the fiber",
                    function()
                        -- Line: 50
                        -- upvalues: Object (upval), SuspenseComponent (upval), expect (upval), u0 (ref)
                        local v1 = {}
                        local v2 = Object.assign(
                            {tag = SuspenseComponent},
                            {memoizedState = {dehydrated = v1}}
                        )

                        expect(u0(v2)).toBe(v1)
                    end
                )

                it(
                    "returns the dehydrated memoized state from the alternate fiber",
                    function()
                        -- Line: 58
                        -- upvalues: Object (upval), SuspenseComponent (upval), expect (upval), u0 (ref)
                        local v1 = {}
                        local v2 = {
                            alternate = Object.assign(
                                {tag = SuspenseComponent},
                                {memoizedState = {dehydrated = v1}}
                            ),
                        }
                        local v3 = Object.assign(
                            {tag = SuspenseComponent},
                            v2
                        )

                        expect(u0(v3)).toBe(v1)
                    end
                )

                it(
                    "returns null if the fiber does not have the SuspenseComponent tag",
                    function()
                        -- Line: 68
                        -- upvalues: FunctionComponent (upval), Object (upval), SuspenseComponent (upval)
                        -- upvalues: expect (upval), u0 (ref)
                        local v1 = Object.assign(
                            {tag = SuspenseComponent},
                            {tag = FunctionComponent}
                        )
                        expect(u0(v1)).toBe(nil)
                    end
                )
            end
        )

        describe(
            "getContainerFromFiber",
            function()
                -- Line: 74
                -- upvalues: beforeEach (upval), u46 (upval), Object (upval), HostRoot (upval), it (upval)
                -- upvalues: expect (upval), FunctionComponent (upval)
                local u0 = nil
                beforeEach(function() -- Line: 77; upvalues: u0 (ref), u46 (upval)
                    u0 = u46.getContainerFromFiber
                end)

                local function mockFiber(a1) -- Line: 81; upvalues: Object (upval), HostRoot (upval)
                    return Object.assign(
                        {tag = HostRoot},
                        a1
                    )
                end

                it(
                    "returns a container if fiber is a host root",
                    function() -- Line: 87; upvalues: Object (upval), HostRoot (upval), expect (upval), u0 (ref)
                        local v1 = {}
                        local v2 = Object.assign(
                            {tag = HostRoot},
                            {stateNode = {containerInfo = v1}}
                        )

                        expect(u0(v2)).toBe(v1)
                    end
                )

                it(
                    "returns null if the fiber is not a host root",
                    function()
                        -- Line: 95
                        -- upvalues: FunctionComponent (upval), Object (upval), HostRoot (upval), expect (upval)
                        -- upvalues: u0 (ref)
                        local v1 = Object.assign(
                            {tag = HostRoot},
                            {tag = FunctionComponent}
                        )
                        expect(u0(v1)).toBe(nil)
                    end
                )
            end
        )

        describe(
            "different fiber states",
            function()
                -- Line: 101
                -- upvalues: Object (upval), FunctionComponent (upval), NoFlags (upval), u45 (upval), it (upval)
                -- upvalues: expect (upval), u46 (upval), set (upval), describe (upval), beforeEach (upval)
                -- upvalues: HostRoot (upval), Placement (upval), Hydrating (upval)
                local function mockFiber(a1)
                    -- Line: 102
                    -- upvalues: Object (upval), FunctionComponent (upval), NoFlags (upval), u45 (upval)
                    return Object.assign(
                        {
                            tag = FunctionComponent,
                            flags = NoFlags,
                            subtreeFlags = NoFlags,
                            lanes = u45.NoLanes,
                            childLanes = u45.NoLanes,
                        },
                        a1
                    )
                end

                local u1 = nil

                local function generateIsFiberMounted(a1)
                    -- Line: 115
                    -- upvalues: it (upval), expect (upval), u46 (upval), u1 (ref)
                    it(
                        string.format("isFiberMounted() is %s", (tostring(a1))),
                        function() -- Line: 116; upvalues: expect (upval), u46 (upval), u1 (upval), a1 (val)
                            expect(u46.isFiberMounted(u1)).toBe(a1)
                        end
                    )
                end

                local function generateIsMounted(a1)
                    -- Line: 121
                    -- upvalues: it (upval), set (upval), u1 (ref), expect (upval), u46 (upval)
                    it(
                        string.format("isMounted() is %s", (tostring(a1))),
                        function()
                            -- Line: 122
                            -- upvalues: set (upval), u1 (upval), expect (upval), u46 (upval), a1 (val)
                            local v1 = {}
                            set(v1, u1)
                            expect(u46.isMounted(v1)).toBe(a1)
                        end
                    )
                end

                describe(
                    "with an alternate fiber",
                    function()
                        -- Line: 129
                        -- upvalues: describe (upval), beforeEach (upval), HostRoot (upval), Object (upval)
                        -- upvalues: FunctionComponent (upval), NoFlags (upval), u45 (upval), u1 (ref), it (upval)
                        -- upvalues: expect (upval), u46 (upval), set (upval)
                        describe(
                            "last return node has the HostRoot tag",
                            function()
                                -- Line: 130
                                -- upvalues: beforeEach (upval), HostRoot (upval), Object (upval)
                                -- upvalues: FunctionComponent (upval), NoFlags (upval), u45 (upval), u1 (upval)
                                -- upvalues: it (upval), expect (upval), u46 (upval), set (upval)
                                beforeEach(function()
                                    -- Line: 131
                                    -- upvalues: HostRoot (upval), Object (upval), FunctionComponent (upval)
                                    -- upvalues: NoFlags (upval), u45 (upval), u1 (upval)
                                    local v1 = {
                                        return_ = Object.assign(
                                            {
                                                tag = FunctionComponent,
                                                flags = NoFlags,
                                                subtreeFlags = NoFlags,
                                                lanes = u45.NoLanes,
                                                childLanes = u45.NoLanes,
                                            },
                                            {tag = HostRoot}
                                        ),
                                    }
                                    local v2 = Object.assign(
                                        {
                                            tag = FunctionComponent,
                                            flags = NoFlags,
                                            subtreeFlags = NoFlags,
                                            lanes = u45.NoLanes,
                                            childLanes = u45.NoLanes,
                                        },
                                        v1
                                    )
                                    local v3 = {
                                        alternate = Object.assign(
                                            {
                                                tag = FunctionComponent,
                                                flags = NoFlags,
                                                subtreeFlags = NoFlags,
                                                lanes = u45.NoLanes,
                                                childLanes = u45.NoLanes,
                                            },
                                            nil
                                        ),
                                        return_ = v2,
                                    }
                                    u1 = Object.assign(
                                        {
                                            tag = FunctionComponent,
                                            flags = NoFlags,
                                            subtreeFlags = NoFlags,
                                            lanes = u45.NoLanes,
                                            childLanes = u45.NoLanes,
                                        },
                                        v3
                                    )
                                end)

                                local v1 = it
                                local v2 = string.format("isFiberMounted() is %s", (tostring(true)))
                                local u10 = true

                                v1(
                                    v2,
                                    function()
                                        -- Line: 116
                                        -- upvalues: expect (upval), u46 (upval), u1 (upval), u10 (val)
                                        expect(u46.isFiberMounted(u1)).toBe(u10)
                                    end
                                )

                                v1 = it
                                v2 = string.format("isMounted() is %s", (tostring(true)))
                                local u20 = true

                                v1(
                                    v2,
                                    function()
                                        -- Line: 122
                                        -- upvalues: set (upval), u1 (upval), expect (upval), u46 (upval), u20 (val)
                                        local v1 = {}
                                        set(v1, u1)
                                        expect(u46.isMounted(v1)).toBe(u20)
                                    end
                                )

                                it(
                                    "getNearestMountedFiber() returns the same fiber",
                                    function() -- Line: 143; upvalues: expect (upval), u46 (upval), u1 (upval)
                                        expect(u46.getNearestMountedFiber(u1)).toBe(u1)
                                    end
                                )
                            end
                        )

                        describe(
                            "last return node does not have the HostRoot tag",
                            function()
                                -- Line: 150
                                -- upvalues: beforeEach (upval), Object (upval), FunctionComponent (upval)
                                -- upvalues: NoFlags (upval), u45 (upval), u1 (upval), it (upval), expect (upval)
                                -- upvalues: u46 (upval), set (upval)
                                beforeEach(function()
                                    -- Line: 151
                                    -- upvalues: Object (upval), FunctionComponent (upval), NoFlags (upval), u45 (upval)
                                    -- upvalues: u1 (upval)
                                    local v1 = Object.assign(
                                        {
                                            tag = FunctionComponent,
                                            flags = NoFlags,
                                            subtreeFlags = NoFlags,
                                            lanes = u45.NoLanes,
                                            childLanes = u45.NoLanes,
                                        },
                                        nil
                                    )
                                    local v2 = {
                                        alternate = Object.assign(
                                            {
                                                tag = FunctionComponent,
                                                flags = NoFlags,
                                                subtreeFlags = NoFlags,
                                                lanes = u45.NoLanes,
                                                childLanes = u45.NoLanes,
                                            },
                                            nil
                                        ),
                                        return_ = v1,
                                    }
                                    u1 = Object.assign(
                                        {
                                            tag = FunctionComponent,
                                            flags = NoFlags,
                                            subtreeFlags = NoFlags,
                                            lanes = u45.NoLanes,
                                            childLanes = u45.NoLanes,
                                        },
                                        v2
                                    )
                                end)

                                it(
                                    "getNearestMountedFiber() returns null",
                                    function() -- Line: 160; upvalues: expect (upval), u46 (upval), u1 (upval)
                                        expect(u46.getNearestMountedFiber(u1)).toBe(nil)
                                    end
                                )

                                it(
                                    "findCurrentFiberUsingSlowPath() throws",
                                    function() -- Line: 166; upvalues: expect (upval), u46 (upval), u1 (upval)
                                        expect(function() -- Line: 167; upvalues: u46 (upval), u1 (upval)
                                            u46.findCurrentFiberUsingSlowPath(u1)
                                        end).toThrow("Unable to find node on an unmounted component")
                                    end
                                )

                                local v1 = it
                                local v2 = string.format("isFiberMounted() is %s", (tostring(false)))
                                local u18 = false

                                v1(
                                    v2,
                                    function()
                                        -- Line: 116
                                        -- upvalues: expect (upval), u46 (upval), u1 (upval), u18 (val)
                                        expect(u46.isFiberMounted(u1)).toBe(u18)
                                    end
                                )

                                v1 = it
                                v2 = string.format("isMounted() is %s", (tostring(false)))
                                local u28 = false

                                v1(
                                    v2,
                                    function()
                                        -- Line: 122
                                        -- upvalues: set (upval), u1 (upval), expect (upval), u46 (upval), u28 (val)
                                        local v1 = {}
                                        set(v1, u1)
                                        expect(u46.isMounted(v1)).toBe(u28)
                                    end
                                )
                            end
                        )

                        describe(
                            "fiber has the RootHost tag",
                            function()
                                -- Line: 176
                                -- upvalues: beforeEach (upval), u1 (upval), Object (upval), FunctionComponent (upval)
                                -- upvalues: NoFlags (upval), u45 (upval), HostRoot (upval), it (upval), expect (upval)
                                -- upvalues: u46 (upval), set (upval)
                                beforeEach(function()
                                    -- Line: 177
                                    -- upvalues: u1 (upval), Object (upval), FunctionComponent (upval), NoFlags (upval)
                                    -- upvalues: u45 (upval), HostRoot (upval)
                                    local v1 = {
                                        alternate = Object.assign(
                                            {
                                                tag = FunctionComponent,
                                                flags = NoFlags,
                                                subtreeFlags = NoFlags,
                                                lanes = u45.NoLanes,
                                                childLanes = u45.NoLanes,
                                            },
                                            nil
                                        ),
                                        tag = HostRoot,
                                    }
                                    u1 = Object.assign(
                                        {
                                            tag = FunctionComponent,
                                            flags = NoFlags,
                                            subtreeFlags = NoFlags,
                                            lanes = u45.NoLanes,
                                            childLanes = u45.NoLanes,
                                        },
                                        v1
                                    )
                                end)

                                it(
                                    "getNearestMountedFiber() returns the same fiber",
                                    function() -- Line: 184; upvalues: expect (upval), u46 (upval), u1 (upval)
                                        expect(u46.getNearestMountedFiber(u1)).toBe(u1)
                                    end
                                )

                                it(
                                    "findCurrentFiberUsingSlowPath() returns the same fiber if the stateNode.current is the fiber",
                                    function() -- Line: 193; upvalues: u1 (upval), expect (upval), u46 (upval)
                                        u1.stateNode = {current = u1}
                                        expect(u46.findCurrentFiberUsingSlowPath(u1)).toBe(u1)
                                    end
                                )

                                it(
                                    "findCurrentFiberUsingSlowPath() returns the alternate fiber if the stateNode.current is not the given fiber",
                                    function() -- Line: 205; upvalues: u1 (upval), expect (upval), u46 (upval)
                                        u1.stateNode = {}
                                        expect(u46.findCurrentFiberUsingSlowPath(u1)).toBe(u1.alternate)
                                    end
                                )

                                local v1 = it
                                local v2 = string.format("isFiberMounted() is %s", (tostring(true)))
                                local u22 = true

                                v1(
                                    v2,
                                    function()
                                        -- Line: 116
                                        -- upvalues: expect (upval), u46 (upval), u1 (upval), u22 (val)
                                        expect(u46.isFiberMounted(u1)).toBe(u22)
                                    end
                                )

                                v1 = it
                                v2 = string.format("isMounted() is %s", (tostring(true)))
                                local u32 = true

                                v1(
                                    v2,
                                    function()
                                        -- Line: 122
                                        -- upvalues: set (upval), u1 (upval), expect (upval), u46 (upval), u32 (val)
                                        local v1 = {}
                                        set(v1, u1)
                                        expect(u46.isMounted(v1)).toBe(u32)
                                    end
                                )
                            end
                        )
                    end
                )

                describe(
                    "without an alternate fiber",
                    function()
                        -- Line: 219
                        -- upvalues: describe (upval), beforeEach (upval), HostRoot (upval), Object (upval)
                        -- upvalues: FunctionComponent (upval), NoFlags (upval), u45 (upval), u1 (ref), it (upval)
                        -- upvalues: expect (upval), u46 (upval), set (upval), Placement (upval), Hydrating (upval)
                        describe(
                            "all its return nodes do not have the placement or hydrating flag",
                            function()
                                -- Line: 222
                                -- upvalues: beforeEach (upval), HostRoot (upval), Object (upval)
                                -- upvalues: FunctionComponent (upval), NoFlags (upval), u45 (upval), u1 (upval)
                                -- upvalues: it (upval), expect (upval), u46 (upval), set (upval)
                                beforeEach(function()
                                    -- Line: 223
                                    -- upvalues: HostRoot (upval), Object (upval), FunctionComponent (upval)
                                    -- upvalues: NoFlags (upval), u45 (upval), u1 (upval)
                                    local v1 = {
                                        return_ = Object.assign(
                                            {
                                                tag = FunctionComponent,
                                                flags = NoFlags,
                                                subtreeFlags = NoFlags,
                                                lanes = u45.NoLanes,
                                                childLanes = u45.NoLanes,
                                            },
                                            {tag = HostRoot}
                                        ),
                                    }
                                    local v2 = {
                                        return_ = Object.assign(
                                            {
                                                tag = FunctionComponent,
                                                flags = NoFlags,
                                                subtreeFlags = NoFlags,
                                                lanes = u45.NoLanes,
                                                childLanes = u45.NoLanes,
                                            },
                                            v1
                                        ),
                                    }
                                    u1 = Object.assign(
                                        {
                                            tag = FunctionComponent,
                                            flags = NoFlags,
                                            subtreeFlags = NoFlags,
                                            lanes = u45.NoLanes,
                                            childLanes = u45.NoLanes,
                                        },
                                        v2
                                    )
                                end)

                                it(
                                    "getNearestMountedFiber() returns the same fiber",
                                    function() -- Line: 230; upvalues: expect (upval), u46 (upval), u1 (upval)
                                        expect(u46.getNearestMountedFiber(u1)).toBe(u1)
                                    end
                                )

                                it(
                                    "findCurrentFiberUsingSlowPath() returns the same fiber",
                                    function() -- Line: 238; upvalues: expect (upval), u46 (upval), u1 (upval)
                                        expect(u46.findCurrentFiberUsingSlowPath(u1)).toBe(u1)
                                    end
                                )

                                local v1 = it
                                local v2 = string.format("isFiberMounted() is %s", (tostring(true)))
                                local u18 = true

                                v1(
                                    v2,
                                    function()
                                        -- Line: 116
                                        -- upvalues: expect (upval), u46 (upval), u1 (upval), u18 (val)
                                        expect(u46.isFiberMounted(u1)).toBe(u18)
                                    end
                                )

                                v1 = it
                                v2 = string.format("isMounted() is %s", (tostring(true)))
                                local u28 = true

                                v1(
                                    v2,
                                    function()
                                        -- Line: 122
                                        -- upvalues: set (upval), u1 (upval), expect (upval), u46 (upval), u28 (val)
                                        local v1 = {}
                                        set(v1, u1)
                                        expect(u46.isMounted(v1)).toBe(u28)
                                    end
                                )
                            end
                        )

                        for i, j in {placement = Placement, hydrating = Hydrating} do
                            describe(
                                string.format("one of the return node has the %s flag", i),
                                function()
                                    -- Line: 260
                                    -- upvalues: beforeEach (upval), HostRoot (upval), Object (upval)
                                    -- upvalues: FunctionComponent (upval), NoFlags (upval), u45 (upval), j (val)
                                    -- upvalues: u1 (upval), it (upval), expect (upval), u46 (upval), set (upval)
                                    local u0 = nil
                                    beforeEach(function()
                                        -- Line: 263
                                        -- upvalues: u0 (ref), HostRoot (upval), Object (upval)
                                        -- upvalues: FunctionComponent (upval), NoFlags (upval), u45 (upval), j (upval)
                                        -- upvalues: u1 (upval)
                                        u0 = Object.assign(
                                            {
                                                tag = FunctionComponent,
                                                flags = NoFlags,
                                                subtreeFlags = NoFlags,
                                                lanes = u45.NoLanes,
                                                childLanes = u45.NoLanes,
                                            },
                                            {tag = HostRoot}
                                        )
                                        local v1 = {
                                            return_ = Object.assign(
                                                {
                                                    tag = FunctionComponent,
                                                    flags = NoFlags,
                                                    subtreeFlags = NoFlags,
                                                    lanes = u45.NoLanes,
                                                    childLanes = u45.NoLanes,
                                                },
                                                {return_ = u0, flags = j}
                                            ),
                                        }
                                        u1 = Object.assign(
                                            {
                                                tag = FunctionComponent,
                                                flags = NoFlags,
                                                subtreeFlags = NoFlags,
                                                lanes = u45.NoLanes,
                                                childLanes = u45.NoLanes,
                                            },
                                            v1
                                        )
                                    end)

                                    it(
                                        "getNearestMountedFiber() returns the parent fiber",
                                        function()
                                            -- Line: 274
                                            -- upvalues: expect (upval), u46 (upval), u1 (upval), u0 (ref)
                                            expect(u46.getNearestMountedFiber(u1)).toBe(u0)
                                        end
                                    )

                                    it(
                                        "findCurrentFiberUsingSlowPath() returns null",
                                        function() -- Line: 280; upvalues: expect (upval), u46 (upval), u1 (upval)
                                            expect(u46.findCurrentFiberUsingSlowPath(u1)).toBe(nil)
                                        end
                                    )

                                    local v1 = it
                                    local v2 = string.format("isFiberMounted() is %s", (tostring(false)))
                                    local u19 = false

                                    v1(
                                        v2,
                                        function()
                                            -- Line: 116
                                            -- upvalues: expect (upval), u46 (upval), u1 (upval), u19 (val)
                                            expect(u46.isFiberMounted(u1)).toBe(u19)
                                        end
                                    )

                                    v1 = it
                                    v2 = string.format("isMounted() is %s", (tostring(false)))
                                    local u29 = false

                                    v1(
                                        v2,
                                        function()
                                            -- Line: 122
                                            -- upvalues: set (upval), u1 (upval), expect (upval), u46 (upval), u29 (val)
                                            local v1 = {}
                                            set(v1, u1)
                                            expect(u46.isMounted(v1)).toBe(u29)
                                        end
                                    )
                                end
                            )

                            describe(
                                (string.format("the return node of the fiber where it has the %s ", i)) .. "flag does not have the HostRoot tags",
                                function()
                                    -- Line: 298
                                    -- upvalues: beforeEach (upval), Object (upval), FunctionComponent (upval)
                                    -- upvalues: NoFlags (upval), u45 (upval), j (val), u1 (upval), it (upval)
                                    -- upvalues: expect (upval), u46 (upval), set (upval)
                                    beforeEach(function()
                                        -- Line: 299
                                        -- upvalues: Object (upval), FunctionComponent (upval), NoFlags (upval)
                                        -- upvalues: u45 (upval), j (upval), u1 (upval)
                                        local v1 = {
                                            return_ = Object.assign(
                                                {
                                                    tag = FunctionComponent,
                                                    flags = NoFlags,
                                                    subtreeFlags = NoFlags,
                                                    lanes = u45.NoLanes,
                                                    childLanes = u45.NoLanes,
                                                },
                                                nil
                                            ),
                                            flags = j,
                                        }
                                        local v2 = {
                                            return_ = Object.assign(
                                                {
                                                    tag = FunctionComponent,
                                                    flags = NoFlags,
                                                    subtreeFlags = NoFlags,
                                                    lanes = u45.NoLanes,
                                                    childLanes = u45.NoLanes,
                                                },
                                                v1
                                            ),
                                        }
                                        u1 = Object.assign(
                                            {
                                                tag = FunctionComponent,
                                                flags = NoFlags,
                                                subtreeFlags = NoFlags,
                                                lanes = u45.NoLanes,
                                                childLanes = u45.NoLanes,
                                            },
                                            v2
                                        )
                                    end)

                                    it(
                                        "getNearestMountedFiber() returns null",
                                        function() -- Line: 309; upvalues: expect (upval), u46 (upval), u1 (upval)
                                            expect(u46.getNearestMountedFiber(u1)).toBe(nil)
                                        end
                                    )

                                    it(
                                        "findCurrentFiberUsingSlowPath() throws",
                                        function() -- Line: 315; upvalues: expect (upval), u46 (upval), u1 (upval)
                                            expect(function() -- Line: 316; upvalues: u46 (upval), u1 (upval)
                                                u46.findCurrentFiberUsingSlowPath(u1)
                                            end).toThrow("Unable to find node on an unmounted component")
                                        end
                                    )

                                    local v1 = it
                                    local v2 = string.format("isFiberMounted() is %s", (tostring(false)))
                                    local u18 = false

                                    v1(
                                        v2,
                                        function()
                                            -- Line: 116
                                            -- upvalues: expect (upval), u46 (upval), u1 (upval), u18 (val)
                                            expect(u46.isFiberMounted(u1)).toBe(u18)
                                        end
                                    )

                                    v1 = it
                                    v2 = string.format("isMounted() is %s", (tostring(false)))
                                    local u28 = false

                                    v1(
                                        v2,
                                        function()
                                            -- Line: 122
                                            -- upvalues: set (upval), u1 (upval), expect (upval), u46 (upval), u28 (val)
                                            local v1 = {}
                                            set(v1, u1)
                                            expect(u46.isMounted(v1)).toBe(u28)
                                        end
                                    )
                                end
                            )
                        end
                    end
                )
            end
        )

        describe(
            "isFiberSuspenseAndTimedOut",
            function()
                -- Line: 333
                -- upvalues: beforeEach (upval), u46 (upval), it (upval), SuspenseComponent (upval), expect (upval)
                -- upvalues: ClassComponent (upval)
                local u0 = nil
                beforeEach(function() -- Line: 335; upvalues: u0 (ref), u46 (upval)
                    u0 = u46.isFiberSuspenseAndTimedOut
                end)

                it(
                    "is true for a SuspenseComponent fiber when memoizedState.dehydrated is null",
                    function() -- Line: 342; upvalues: SuspenseComponent (upval), expect (upval), u0 (ref)
                        expect(
                            u0({tag = SuspenseComponent, memoizedState = {}})
                        ).toBe(true)
                    end
                )

                it(
                    "is false if the fiber is not tagged as SuspenseComponent",
                    function() -- Line: 351; upvalues: ClassComponent (upval), expect (upval), u0 (ref)
                        expect(
                            u0({tag = ClassComponent, memoizedState = {}})
                        ).toBe(false)
                    end
                )

                it(
                    "is false if the fiber does not have memoizedState",
                    function() -- Line: 359; upvalues: SuspenseComponent (upval), expect (upval), u0 (ref)
                        expect(
                            u0({tag = SuspenseComponent})
                        ).toBe(false)
                    end
                )

                it(
                    "is false if the fiber memoizedState.dehydrated is not null",
                    function() -- Line: 367; upvalues: SuspenseComponent (upval), expect (upval), u0 (ref)
                        expect(
                            u0({tag = SuspenseComponent, memoizedState = {dehydrated = "foo"}})
                        ).toBe(false)
                    end
                )
            end
        )

        describe(
            "doesFiberContain",
            function()
                -- Line: 378
                -- upvalues: beforeEach (upval), u46 (upval), Object (upval), it (upval), expect (upval)
                local u0 = nil
                beforeEach(function() -- Line: 380; upvalues: u0 (ref), u46 (upval)
                    u0 = u46.doesFiberContain
                end)

                local function mockFiber(a1) -- Line: 384; upvalues: Object (upval)
                    return Object.assign(
                        {},
                        a1 or {}
                    )
                end

                it(
                    "is true if the parent and the child are the same fiber",
                    function() -- Line: 391; upvalues: Object (upval), expect (upval), u0 (ref)
                        local v1 = Object.assign(
                            {},
                            {}
                        )
                        expect(u0(v1, v1)).toBe(true)
                    end
                )

                it(
                    "is true if the parent alternate and the child are the same fiber",
                    function() -- Line: 396; upvalues: Object (upval), expect (upval), u0 (ref)
                        local v1 = Object.assign(
                            {},
                            {}
                        )
                        local v2 = Object.assign(
                            {},
                            {alternate = v1} or {}
                        )

                        expect(u0(v2, v1)).toBe(true)
                    end
                )

                it(
                    "is true if the child return node and the parent are the same fiber",
                    function() -- Line: 404; upvalues: Object (upval), expect (upval), u0 (ref)
                        local v1 = Object.assign(
                            {},
                            {}
                        )
                        local v2 = Object.assign(
                            {},
                            {return_ = v1} or {}
                        )

                        expect(u0(v1, v2)).toBe(true)
                    end
                )

                it(
                    "is true if the child return node and the parent alternate are the same fiber",
                    function() -- Line: 413; upvalues: Object (upval), expect (upval), u0 (ref)
                        local v1 = Object.assign(
                            {},
                            {}
                        )
                        local v2 = Object.assign(
                            {},
                            {alternate = v1} or {}
                        )
                        local v3 = Object.assign(
                            {},
                            {return_ = v1} or {}
                        )

                        expect(u0(v2, v3)).toBe(true)
                    end
                )

                it(
                    "is false if none of the child parents are the parent fiber",
                    function() -- Line: 421; upvalues: Object (upval), expect (upval), u0 (ref)
                        local v1 = Object.assign(
                            {},
                            {}
                        )
                        local v2 = Object.assign(
                            {},
                            {}
                        )

                        expect(u0(v1, v2)).toBe(false)
                    end
                )
            end
        )
    end
)