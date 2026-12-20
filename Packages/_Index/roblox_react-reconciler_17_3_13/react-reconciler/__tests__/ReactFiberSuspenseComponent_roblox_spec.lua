-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactFiberSuspenseComponent.roblox.spec"]
-- Decompile time: 14.18 ms

local Parent = script.Parent.Parent
local Parent_4 = script.Parent.Parent.Parent
local JestGlobals = require(Parent_4.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local u16 = nil

describe(
    "ReactFiberSuspenseComponent",
    function()
        -- Line: 12
        -- upvalues: beforeEach (val), jest (val), u16 (ref), Parent (val), describe (val), it (val), expect (val)
        beforeEach(function() -- Line: 13; upvalues: jest (upval), u16 (upval), Parent (upval)
            jest.resetModules()

            u16 = require(Parent["ReactFiberSuspenseComponent.new"])
        end)

        describe(
            "shouldCaptureSuspense",
            function()
                -- Line: 20
                -- upvalues: beforeEach (upval), u16 (upval), it (upval), expect (upval), describe (upval)
                local generateTest
                local u0 = nil
                local u1 = nil

                beforeEach(function() -- Line: 24; upvalues: u0 (ref), u16 (upval), u1 (ref)
                    u0 = u16.shouldCaptureSuspense
                    u1 = {memoizedProps = {}}
                end)

                function generateTest(a1, a2)
                    -- Line: 32
                    -- upvalues: generateTest (val), it (upval), expect (upval), u0 (ref), u1 (ref)
                    if a2 == nil then
                        generateTest(a1, true)
                        generateTest(a1, false)

                        return
                    end

                    local format = string.format
                    local v1 = if not a2 then "has" else "does not have"
                    local v2 = format("is %s if it %s invisible parent", tostring(a1), v1)

                    it(
                        v2,
                        function() -- Line: 42; upvalues: expect (upval), u0 (upval), u1 (upval), a2 (val), a1 (val)
                            expect(u0(u1, a2)).toBe(a1)
                        end
                    )
                end

                describe(
                    "with a memoizedState",
                    function()
                        -- Line: 50
                        -- upvalues: beforeEach (upval), u1 (ref), describe (upval), generateTest (val)
                        beforeEach(function() -- Line: 51; upvalues: u1 (upval)
                            u1.memoizedState = {}
                        end)

                        describe(
                            "memoizedState.dehydrated is not null",
                            function() -- Line: 54; upvalues: beforeEach (upval), u1 (upval), generateTest (upval)
                                beforeEach(function() -- Line: 55; upvalues: u1 (upval)
                                    u1.memoizedState.dehydrated = {}
                                end)

                                generateTest(true, true)
                                generateTest(true, false)
                            end
                        )

                        describe(
                            "memoizedState.dehydrated is null",
                            function() -- Line: 61; upvalues: generateTest (upval)
                                generateTest(false, true)
                                generateTest(false, false)
                            end
                        )
                    end
                )

                describe(
                    "with no memoizedState",
                    function()
                        -- Line: 66
                        -- upvalues: describe (upval), generateTest (val), beforeEach (upval), u1 (ref), it (upval)
                        -- upvalues: expect (upval), u0 (ref)
                        describe(
                            "without fallback prop",
                            function() -- Line: 67; upvalues: generateTest (upval)
                                generateTest(false, true)
                                generateTest(false, false)
                            end
                        )

                        describe(
                            "with fallback prop",
                            function()
                                -- Line: 71
                                -- upvalues: beforeEach (upval), u1 (upval), describe (upval), generateTest (upval)
                                -- upvalues: it (upval), expect (upval), u0 (upval)
                                beforeEach(function() -- Line: 72; upvalues: u1 (upval)
                                    u1.memoizedProps.fallback = {}
                                end)

                                describe(
                                    "without flag unstable_avoidThisFallback",
                                    function() -- Line: 76; upvalues: generateTest (upval)
                                        generateTest(true, true)
                                        generateTest(true, false)
                                    end
                                )

                                describe(
                                    "with flag unstable_avoidThisFallback",
                                    function()
                                        -- Line: 80
                                        -- upvalues: beforeEach (upval), u1 (upval), it (upval), expect (upval)
                                        -- upvalues: u0 (upval)
                                        beforeEach(function() -- Line: 81; upvalues: u1 (upval)
                                            u1.memoizedProps.unstable_avoidThisFallback = true
                                        end)

                                        local v1 = string.format("is %s if it %s invisible parent", tostring(false), "does not have")
                                        local v2 = it
                                        local u12 = true
                                        local u13 = false

                                        v2(
                                            v1,
                                            function()
                                                -- Line: 42
                                                -- upvalues: expect (upval), u0 (upval), u1 (upval), u12 (val)
                                                -- upvalues: u13 (val)
                                                expect(u0(u1, u12)).toBe(u13)
                                            end
                                        )

                                        v1 = string.format("is %s if it %s invisible parent", tostring(true), "has")
                                        v2 = it
                                        local u25 = false
                                        local u26 = true

                                        v2(
                                            v1,
                                            function()
                                                -- Line: 42
                                                -- upvalues: expect (upval), u0 (upval), u1 (upval), u25 (val)
                                                -- upvalues: u26 (val)
                                                expect(u0(u1, u25)).toBe(u26)
                                            end
                                        )
                                    end
                                )
                            end
                        )
                    end
                )
            end
        )
    end
)