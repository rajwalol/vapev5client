-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactComponentYielding.spec"]
-- Decompile time: 17.26 ms

local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local u7 = nil
local u8 = nil
local u9 = nil
local u10 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local jest = JestGlobals.jest

describe(
    "ReactComponentYielding",
    function()
        -- Line: 32
        -- upvalues: u7 (ref), ReactGlobals (val), describe (val), beforeEach (val), jest (val), u8 (ref), Parent (val)
        -- upvalues: u9 (ref), u10 (ref), it (val), expect (val)
        local function NoYieldingComponent() -- Line: 33; upvalues: u7 (upval)
            return u7.createElement("div")
        end

        local function YieldingComponent() -- Line: 37; upvalues: u7 (upval)
            task.wait()
            return u7.createElement("div")
        end

        local function NoYieldingHook() -- Line: 42; upvalues: u7 (upval)
            u7.useEffect(
                function() -- Line: 43
                end,
                {}
            )
            return u7.createElement("div")
        end

        local function YieldingHook() -- Line: 49; upvalues: u7 (upval)
            u7.useEffect(
                function() -- Line: 50
                    task.wait()
                end,
                {}
            )
            return u7.createElement("div")
        end

        if ReactGlobals.__DEV__ then
            describe(
                "when yield catching enabled",
                function()
                    -- Line: 58
                    -- upvalues: beforeEach (upval), jest (upval), u8 (upval), Parent (upval), u7 (upval), u9 (upval)
                    -- upvalues: u10 (upval), it (upval), YieldingComponent (val), expect (upval)
                    -- upvalues: NoYieldingComponent (val), YieldingHook (val), NoYieldingHook (val)
                    beforeEach(function()
                        -- Line: 59
                        -- upvalues: jest (upval), u8 (upval), Parent (upval), u7 (upval), u9 (upval), u10 (upval)
                        jest.resetModules()

                        u8 = require(Parent.Shared).ReactFeatureFlags
                        u8.catchYieldingInDEV = true
                        u7 = require(Parent.React)
                        u9 = require(Parent.Dev.ReactNoopRenderer)
                        u10 = require(Parent.Scheduler)
                    end)

                    it(
                        "throws if a component yields",
                        function()
                            -- Line: 70
                            -- upvalues: u9 (upval), u7 (upval), YieldingComponent (upval), expect (upval), u10 (upval)
                            u9.render(u7.createElement(YieldingComponent))

                            expect(function() -- Line: 72; upvalues: expect (upval), u10 (upval)
                                expect(u10).toFlushAndYield({})
                            end).toThrow("Yielding is not allowed inside components or hooks.")
                        end
                    )

                    it(
                        "does not throw if a component does not yield",
                        function()
                            -- Line: 77
                            -- upvalues: u9 (upval), u7 (upval), NoYieldingComponent (upval), expect (upval)
                            -- upvalues: u10 (upval)
                            u9.render(u7.createElement(NoYieldingComponent))

                            expect(function() -- Line: 79; upvalues: expect (upval), u10 (upval)
                                expect(u10).toFlushAndYield({})
                            end).never.toThrow()
                        end
                    )

                    it(
                        "throws if a hook yields",
                        function()
                            -- Line: 84
                            -- upvalues: u9 (upval), u7 (upval), YieldingHook (upval), expect (upval), u10 (upval)
                            u9.render(u7.createElement(YieldingHook))

                            expect(function() -- Line: 86; upvalues: expect (upval), u10 (upval)
                                expect(u10).toFlushAndYield({})
                            end).toThrow("Yielding is not allowed inside components or hooks.")
                        end
                    )

                    it(
                        "does not throw if a hook does not yield",
                        function()
                            -- Line: 91
                            -- upvalues: u9 (upval), u7 (upval), NoYieldingHook (upval), expect (upval), u10 (upval)
                            u9.render(u7.createElement(NoYieldingHook))

                            expect(function() -- Line: 93; upvalues: expect (upval), u10 (upval)
                                expect(u10).toFlushAndYield({})
                            end).never.toThrow()
                        end
                    )
                end
            )
        end

        describe(
            "when yield catching disabled",
            function()
                -- Line: 100
                -- upvalues: beforeEach (upval), jest (upval), u8 (upval), Parent (upval), u7 (upval), u9 (upval)
                -- upvalues: u10 (upval), it (upval), YieldingComponent (val), expect (upval), NoYieldingComponent (val)
                -- upvalues: YieldingHook (val), NoYieldingHook (val)
                beforeEach(function()
                    -- Line: 101
                    -- upvalues: jest (upval), u8 (upval), Parent (upval), u7 (upval), u9 (upval), u10 (upval)
                    jest.resetModules()

                    u8 = require(Parent.Shared).ReactFeatureFlags
                    u8.catchYieldingInDEV = false
                    u7 = require(Parent.React)
                    u9 = require(Parent.Dev.ReactNoopRenderer)
                    u10 = require(Parent.Scheduler)
                end)

                it(
                    "does not throw if a component yields",
                    function()
                        -- Line: 112
                        -- upvalues: u9 (upval), u7 (upval), YieldingComponent (upval), expect (upval), u10 (upval)
                        u9.render(u7.createElement(YieldingComponent))

                        expect(function() -- Line: 114; upvalues: expect (upval), u10 (upval)
                            expect(u10).toFlushAndYield({})
                        end).never.toThrow()
                    end
                )

                it(
                    "does not throw if a component does not yield",
                    function()
                        -- Line: 119
                        -- upvalues: u9 (upval), u7 (upval), NoYieldingComponent (upval), expect (upval), u10 (upval)
                        u9.render(u7.createElement(NoYieldingComponent))

                        expect(function() -- Line: 121; upvalues: expect (upval), u10 (upval)
                            expect(u10).toFlushAndYield({})
                        end).never.toThrow()
                    end
                )

                it(
                    "does not throw if a hook yields",
                    function()
                        -- Line: 126
                        -- upvalues: u9 (upval), u7 (upval), YieldingHook (upval), expect (upval), u10 (upval)
                        u9.render(u7.createElement(YieldingHook))

                        expect(function() -- Line: 128; upvalues: expect (upval), u10 (upval)
                            expect(u10).toFlushAndYield({})
                        end).never.toThrow()
                    end
                )

                it(
                    "does not throw if a hook does not yield",
                    function()
                        -- Line: 133
                        -- upvalues: u9 (upval), u7 (upval), NoYieldingHook (upval), expect (upval), u10 (upval)
                        u9.render(u7.createElement(NoYieldingHook))

                        expect(function() -- Line: 135; upvalues: expect (upval), u10 (upval)
                            expect(u10).toFlushAndYield({})
                        end).never.toThrow()
                    end
                )
            end
        )
    end
)