-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["ReactProfilerDevToolsIntegration-internal.spec"]
-- Decompile time: 15.17 ms

local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local u7 = nil
local u8 = nil
local Set = require(Parent.LuauPolyfill).Set
local u17 = require(Parent.Dev.JestGlobals)

u17.describe(
    "ReactProfiler DevTools integration",
    function() -- Line: 11; upvalues: u17 (val), ReactGlobals (val), Parent (val), u8 (ref), u7 (ref), Set (val)
        local expect = u17.expect
        local jest = u17.jest
        local it = u17.it
        local beforeEach = u17.beforeEach
        local afterEach = u17.afterEach
        local u10 = nil
        local u11 = nil
        local u12 = nil
        local u13 = nil
        local u14 = nil
        local u15 = nil

        beforeEach(function()
            -- Line: 24
            -- upvalues: u14 (ref), jest (val), u15 (ref), ReactGlobals (upval), u10 (ref), Parent (upval), u8 (upval)
            -- upvalues: u12 (ref), u7 (upval), u11 (ref), u13 (ref)
            u14 = {
                supportsFiber = true,
                inject = function() -- Line: 26
                end,
                onCommitFiberRoot = jest.fn(function(a1, a2) -- Line: 27
                end),
                onCommitFiberUnmount = function() -- Line: 28
                end,
            }
            u15 = ReactGlobals.__REACT_DEVTOOLS_GLOBAL_HOOK__
            ReactGlobals.__REACT_DEVTOOLS_GLOBAL_HOOK__ = u14

            jest.resetModules()

            u10 = require(Parent.Shared).ReactFeatureFlags
            u10.enableProfilerTimer = true
            u10.enableSchedulerTracing = true
            u8 = require(Parent.Dev.Scheduler)
            u12 = u8.tracing
            u7 = require(Parent.React)
            u11 = require(Parent.Dev.ReactTestRenderer)
            u13 = u7.Component:extend("AdvanceTime")
            u13.defaultProps = {byAmount = 10, shouldComponentUpdate = true}

            function u13.shouldComponentUpdate(a1, a2) -- Line: 50
                return a2.shouldComponentUpdate
            end

            function u13.render(a1) -- Line: 53; upvalues: u8 (upval)
                u8.unstable_advanceTime(a1.props.byAmount)
                return a1.props.children or nil
            end
        end)

        afterEach(function() -- Line: 60; upvalues: ReactGlobals (upval), u15 (ref)
            ReactGlobals.__REACT_DEVTOOLS_GLOBAL_HOOK__ = u15
        end)

        it(
            "should auto-Profile all fibers if the DevTools hook is detected",
            function()
                -- Line: 64
                -- upvalues: jest (val), u8 (upval), u7 (upval), u13 (ref), u11 (ref), expect (val), u14 (ref)
                -- upvalues: Set (upval)
                local u3 = jest.fn(function() -- Line: 66
                end)

                local function v1(a1) -- Line: 67; upvalues: u8 (upval), u7 (upval), u3 (val), u13 (upval)
                    local multiplier = a1.multiplier
                    u8.unstable_advanceTime(2)

                    return u7.createElement(
                        u7.Profiler,
                        {id = "Profiler", onRender = u3},
                        u7.createElement(
                            u13,
                            {shouldComponentUpdate = true, byAmount = 3 * multiplier}
                        ),
                        u7.createElement(
                            u13,
                            {shouldComponentUpdate = false, byAmount = 7 * multiplier}
                        )
                    )
                end

                local v2 = u11.create(
                    u7.createElement(
                        v1,
                        {multiplier = 1}
                    )
                )

                expect(u14.onCommitFiberRoot).toHaveBeenCalledTimes(1)
                expect(u3).toHaveBeenCalledTimes(1)
                expect(u3).toHaveBeenCalledWith("Profiler", "mount", 10, 10, 2, 12, Set.new())
                u3.mockClear()
                expect(v2.root:findByType(v1):_currentFiber().treeBaseDuration).toBe(12)

                v2.update(
                    u7.createElement(
                        v1,
                        {multiplier = 2}
                    )
                )

                expect(u3).toHaveBeenCalledTimes(1)
                expect(u3).toHaveBeenCalledWith("Profiler", "update", 6, 13, 14, 20, Set.new())
                expect(v2.root:findByType(v1):_currentFiber().treeBaseDuration).toBe(15)
            end
        )

        it(
            "should reset the fiber stack correctly after an error when profiling host roots",
            function() -- Line: 144; upvalues: u8 (upval), u11 (ref), u7 (upval), u13 (ref), expect (val)
                u8.unstable_advanceTime(20)

                local u16 = u11.create(
                    u7.createElement(
                        "div",
                        nil,
                        u7.createElement(
                            u13,
                            {byAmount = 2}
                        )
                    )
                )
                u8.unstable_advanceTime(20)

                expect(function() -- Line: 157; upvalues: u16 (val), u7 (upval), u13 (upval)
                    u16.update(
                        u7.createElement(
                            "div",
                            {ref = "this-will-cause-an-error"},
                            u7.createElement(
                                u13,
                                {byAmount = 3}
                            )
                        )
                    )
                end).toThrow()

                u8.unstable_advanceTime(20)

                u16.update(
                    u7.createElement(
                        "div",
                        nil,
                        u7.createElement(
                            u13,
                            {byAmount = 7}
                        )
                    )
                )

                expect(u16.root:findByType("div"):_currentFiber().treeBaseDuration).toBe(7)
            end
        )

        it(
            "should store traced interactions on the HostNode so DevTools can access them",
            function() -- Line: 186; upvalues: u11 (ref), u7 (upval), expect (val), u8 (upval), u12 (ref)
                local u6 = u11.create(u7.createElement("div"))
                local return_ = u6.root:_currentFiber().return_

                expect(return_.stateNode.memoizedInteractions).toContainNoInteractions()
                u8.unstable_advanceTime(10)

                local v1 = u8.unstable_now()
                u12.unstable_trace(
                    "some event",
                    v1,
                    function() -- Line: 198; upvalues: u6 (val), u7 (upval)
                        u6.update(u7.createElement("div"))
                    end
                )

                ;(expect(return_.stateNode.memoizedInteractions)).toMatchInteractions({{name = "some event", timestamp = v1}})
            end
        )

        it(
            "regression test: #17159",
            function() -- Line: 211; upvalues: u8 (upval), u11 (ref), u7 (upval), expect (val)
                local function Text(a1) -- Line: 212; upvalues: u8 (upval)
                    local text = a1.text
                    u8.unstable_yieldValue(text)

                    return text
                end

                local v1 = u11.create(
                    nil,
                    {unstable_isConcurrent = true}
                )

                v1.update(
                    u7.createElement(
                        Text,
                        {text = "A"}
                    )
                )

                ;(expect(u8)).toFlushAndYield({"A"})
                expect(v1).toMatchRenderedOutput("A")
                u8.unstable_advanceTime(10000)

                v1.update(
                    u7.createElement(
                        Text,
                        {text = "B"}
                    )
                )

                expect(u8).toFlushExpired({})
                ;(expect(u8)).toFlushAndYield({"B"})
                expect(v1).toMatchRenderedOutput("B")
            end
        )
    end
)