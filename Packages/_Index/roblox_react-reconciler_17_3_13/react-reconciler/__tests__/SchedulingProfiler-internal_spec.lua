-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["SchedulingProfiler-internal.spec"]
-- Decompile time: 59.54 ms

local Parent = script.Parent.Parent.Parent
local ReactVersion = require(Parent.Shared).ReactVersion
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach
local it = JestGlobals.it
local xit = JestGlobals.xit
local jest = JestGlobals.jest
local describe = JestGlobals.describe
local v1 = require(Parent.LuauPolyfill)
local Array = v1.Array
local Error = v1.Error
local u28 = require(Parent.Promise)

describe(
    "SchedulingProfiler",
    function()
        -- Line: 26
        -- upvalues: beforeEach (val), jest (val), Parent (val), afterEach (val), xit (val), expect (val), it (val)
        -- upvalues: ReactVersion (val), Array (val), u28 (val), Error (val)
        local u0 = nil
        local u1 = nil
        local u2 = nil
        local u3 = nil
        local u4 = nil

        local function createUserTimingPolyfill() -- Line: 34; upvalues: u4 (ref)
            return {
                mark = function(a1) -- Line: 38; upvalues: u4 (upval)
                    table.insert(u4, a1)
                end,
            }
        end

        beforeEach(function()
            -- Line: 44
            -- upvalues: jest (upval), u4 (ref), Parent (upval), u0 (ref), u1 (ref), u2 (ref), u3 (ref)
            jest.resetModules()

            local __G = _G
            __G.performance = {
                mark = function(a1) -- Line: 38; upvalues: u4 (upval)
                    table.insert(u4, a1)
                end,
            }
            u4 = {}
            local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
            ReactFeatureFlags.enableSchedulingProfiler = true
            ReactFeatureFlags.enableProfilerTimer = true
            ReactFeatureFlags.replayFailedUnitOfWorkWithInvokeGuardedCallback = true
            ReactFeatureFlags.enableSuspenseServerRenderer = true
            ReactFeatureFlags.decoupleUpdatePriorityFromScheduler = true
            ReactFeatureFlags.debugRenderPhaseSideEffectsForStrictMode = false
            ReactFeatureFlags.enableDebugTracing = false
            ReactFeatureFlags.warnAboutDeprecatedLifecycles = true
            ReactFeatureFlags.enableProfilerCommitHooks = false
            ReactFeatureFlags.enableBlocksAPI = false
            ReactFeatureFlags.enableLazyElements = false
            ReactFeatureFlags.enableSchedulerDebugging = false
            ReactFeatureFlags.enableFundamentalAPI = false
            ReactFeatureFlags.enableScopeAPI = false
            ReactFeatureFlags.enableCreateEventHandleAPI = false
            ReactFeatureFlags.warnAboutUnmockedScheduler = false
            ReactFeatureFlags.enableSuspenseCallback = false
            ReactFeatureFlags.warnAboutDefaultPropsOnFunctionComponents = false
            ReactFeatureFlags.warnAboutStringRefs = false
            ReactFeatureFlags.disableLegacyContext = false
            ReactFeatureFlags.disableModulePatternComponents = false
            ReactFeatureFlags.warnUnstableRenderSubtreeIntoContainer = false
            ReactFeatureFlags.warnAboutSpreadingKeyToJSX = false
            ReactFeatureFlags.enableComponentStackLocations = true
            ReactFeatureFlags.skipUnmountedBoundaries = false
            ReactFeatureFlags.enableNewReconciler = false
            ReactFeatureFlags.deferRenderPhaseUpdateToNextBatch = true
            ReactFeatureFlags.enableEagerRootListeners = true
            ReactFeatureFlags.enableDoubleInvokingEffects = false
            u0 = require(Parent.React)
            u1 = require(Parent.Dev.ReactTestRenderer)
            u2 = require(Parent.Dev.ReactNoopRenderer)
            u3 = require(Parent.Scheduler)
        end)

        afterEach(function() -- Line: 92
            _G.performance = nil
        end)

        xit(
            "should not mark if enableSchedulingProfiler is false",
            function() -- Line: 97; upvalues: u1 (ref), u0 (ref), expect (upval), u4 (ref)
                u1.create(u0.createElement("div"))
                expect(u4).toEqual({})
            end
        )

        it(
            "should log React version on initialization",
            function() -- Line: 103; upvalues: expect (upval), u4 (ref), ReactVersion (upval)
                (expect(u4)).toEqual({"--react-init-" .. tostring(ReactVersion)})
            end
        )

        it(
            "should mark sync render without suspends or state updates",
            function() -- Line: 110; upvalues: u1 (ref), u0 (ref), expect (upval), u4 (ref), ReactVersion (upval)
                u1.create(u0.createElement("div"))

                ;(expect(u4)).toEqual({
                    "--react-init-" .. tostring(ReactVersion),
                    "--schedule-render-1",
                    "--render-start-1",
                    "--render-stop",
                    "--commit-start-1",
                    "--layout-effects-start-1",
                    "--layout-effects-stop",
                    "--commit-stop",
                })
            end
        )

        it(
            "should mark concurrent render without suspends or state updates",
            function()
                -- Line: 126
                -- upvalues: u1 (ref), u0 (ref), expect (upval), u4 (ref), ReactVersion (upval), Array (upval), u3 (ref)
                u1.create(
                    u0.createElement("div"),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u4)).toEqual({"--react-init-" .. tostring(ReactVersion), "--schedule-render-512"})
                Array.splice(u4, 1)
                expect(u3).toFlushUntilNextPaint({})

                ;(expect(u4)).toEqual({
                    "--render-start-512",
                    "--render-stop",
                    "--commit-start-512",
                    "--layout-effects-start-512",
                    "--layout-effects-stop",
                    "--commit-stop",
                })
            end
        )

        it(
            "should mark render yields",
            function()
                -- Line: 152
                -- upvalues: u3 (ref), u0 (ref), u2 (ref), expect (upval), u4 (ref), ReactVersion (upval)
                local function Bar() -- Line: 153; upvalues: u3 (upval)
                    u3.unstable_yieldValue("Bar")
                    return nil
                end

                u2.render(
                    u0.createElement(function() -- Line: 158; upvalues: u3 (upval), u0 (upval), Bar (val)
                        u3.unstable_yieldValue("Foo")
                        return u0.createElement(Bar)
                    end)
                )

                ;(expect((u2.flushNextYield()))).toEqual({"Foo"})

                ;(expect(u4)).toEqual({
                    "--react-init-" .. tostring(ReactVersion),
                    "--schedule-render-512",
                    "--render-start-512",
                    "--render-yield",
                })
            end
        )

        it(
            "should mark sync render with suspense that resolves",
            function()
                -- Line: 176
                -- upvalues: u28 (upval), u1 (ref), u0 (ref), expect (upval), u4 (ref), ReactVersion (upval)
                -- upvalues: Array (upval)
                local u7 = u28.delay(0):andThen(function() -- Line: 178
                    return true
                end)
                u1.create(
                    u0.createElement(
                        u0.Suspense,
                        {fallback = {}},
                        u0.createElement(function() -- Line: 181; upvalues: u7 (val)
                            error(u7)
                        end)
                    )
                )

                ;(expect(u4)).toEqual({
                    "--react-init-" .. tostring(ReactVersion),
                    "--schedule-render-1",
                    "--render-start-1",
                    "--suspense-suspend-0-Example",
                    "--render-stop",
                    "--commit-start-1",
                    "--layout-effects-start-1",
                    "--layout-effects-stop",
                    "--commit-stop",
                })

                Array.splice(u4, 1)
                u7:await()
                ;(expect(u4)).toEqual({"--suspense-resolved-0-Example"})
            end
        )

        it(
            "should mark sync render with suspense that rejects",
            function()
                -- Line: 211
                -- upvalues: u28 (upval), Error (upval), u1 (ref), u0 (ref), expect (upval), u4 (ref)
                -- upvalues: ReactVersion (upval), Array (upval)
                local u7 = (u28.delay(0)):andThen(function() -- Line: 213; upvalues: Error (upval)
                    error(Error.new("error"))
                end)
                u1.create(
                    u0.createElement(
                        u0.Suspense,
                        {fallback = {}},
                        u0.createElement(function() -- Line: 216; upvalues: u7 (val)
                            error(u7)
                        end)
                    )
                )

                ;(expect(u4)).toEqual({
                    "--react-init-" .. tostring(ReactVersion),
                    "--schedule-render-1",
                    "--render-start-1",
                    "--suspense-suspend-0-Example",
                    "--render-stop",
                    "--commit-start-1",
                    "--layout-effects-start-1",
                    "--layout-effects-stop",
                    "--commit-stop",
                })

                Array.splice(u4, 1)

                expect(function() -- Line: 243; upvalues: u7 (val)
                    u7:expect()
                end).toThrow()

                ;(expect(u4)).toEqual({"--suspense-rejected-0-Example"})
            end
        )

        it(
            "should mark concurrent render with suspense that resolves",
            function()
                -- Line: 251
                -- upvalues: u28 (upval), u1 (ref), u0 (ref), expect (upval), u4 (ref), ReactVersion (upval)
                -- upvalues: Array (upval), u3 (ref)
                local u7 = u28.delay(0):andThen(function() -- Line: 253
                    return true
                end)
                u1.create(
                    u0.createElement(
                        u0.Suspense,
                        {fallback = {}},
                        u0.createElement(function() -- Line: 256; upvalues: u7 (val)
                            error(u7)
                        end)
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u4)).toEqual({"--react-init-" .. tostring(ReactVersion), "--schedule-render-512"})
                Array.splice(u4, 1)
                expect(u3).toFlushUntilNextPaint({})

                ;(expect(u4)).toEqual({
                    "--render-start-512",
                    "--suspense-suspend-0-Example",
                    "--render-stop",
                    "--commit-start-512",
                    "--layout-effects-start-512",
                    "--layout-effects-stop",
                    "--commit-stop",
                })

                Array.splice(u4, 1)
                u7:expect()
                ;(expect(u4)).toEqual({"--suspense-resolved-0-Example"})
            end
        )

        it(
            "should mark concurrent render with suspense that rejects",
            function()
                -- Line: 297
                -- upvalues: u28 (upval), Error (upval), u1 (ref), u0 (ref), expect (upval), u4 (ref)
                -- upvalues: ReactVersion (upval), Array (upval), u3 (ref)
                local u7 = (u28.delay(0)):andThen(function() -- Line: 299; upvalues: Error (upval)
                    error(Error.new("error"))
                end)
                u1.create(
                    u0.createElement(
                        u0.Suspense,
                        {fallback = {}},
                        u0.createElement(function() -- Line: 303; upvalues: u7 (val)
                            error(u7)
                        end)
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u4)).toEqual({"--react-init-" .. tostring(ReactVersion), "--schedule-render-512"})
                Array.splice(u4, 1)
                expect(u3).toFlushUntilNextPaint({})

                ;(expect(u4)).toEqual({
                    "--render-start-512",
                    "--suspense-suspend-0-Example",
                    "--render-stop",
                    "--commit-start-512",
                    "--layout-effects-start-512",
                    "--layout-effects-stop",
                    "--commit-stop",
                })

                Array.splice(u4, 1)

                expect(function() -- Line: 340; upvalues: u7 (val)
                    u7:expect()
                end).toThrow()

                ;(expect(u4)).toEqual({"--suspense-rejected-0-Example"})
            end
        )

        it(
            "should mark cascading class component state updates",
            function()
                -- Line: 347
                -- upvalues: u0 (ref), u1 (ref), expect (upval), u4 (ref), ReactVersion (upval), Array (upval), u3 (ref)
                local v1 = u0.Component:extend("Example")

                function v1.init(a1) -- Line: 349
                    a1.state = {didMount = false}
                end

                function v1.componentDidMount(a1) -- Line: 352
                    a1:setState({didMount = true})
                end

                function v1.render(a1) -- Line: 355
                    return nil
                end

                u1.create(
                    u0.createElement(v1),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u4)).toEqual({"--react-init-" .. tostring(ReactVersion), "--schedule-render-512"})
                Array.splice(u4, 1)
                expect(u3).toFlushUntilNextPaint({})

                ;(expect(u4)).toEqual({
                    "--render-start-512",
                    "--render-stop",
                    "--commit-start-512",
                    "--layout-effects-start-512",
                    "--schedule-state-update-1-Example",
                    "--layout-effects-stop",
                    "--render-start-1",
                    "--render-stop",
                    "--commit-start-1",
                    "--commit-stop",
                    "--commit-stop",
                })
            end
        )

        it(
            "should mark cascading class component force updates",
            function()
                -- Line: 389
                -- upvalues: u0 (ref), u1 (ref), expect (upval), u4 (ref), ReactVersion (upval), Array (upval), u3 (ref)
                local v1 = u0.Component:extend("Example")

                function v1.componentDidMount(a1) -- Line: 391
                    a1:forceUpdate()
                end

                function v1.render(a1) -- Line: 394
                    return nil
                end

                u1.create(
                    u0.createElement(v1),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u4)).toEqual({"--react-init-" .. tostring(ReactVersion), "--schedule-render-512"})
                Array.splice(u4, 1)
                expect(u3).toFlushUntilNextPaint({})

                ;(expect(u4)).toEqual({
                    "--render-start-512",
                    "--render-stop",
                    "--commit-start-512",
                    "--layout-effects-start-512",
                    "--schedule-forced-update-1-Example",
                    "--layout-effects-stop",
                    "--render-start-1",
                    "--render-stop",
                    "--commit-start-1",
                    "--commit-stop",
                    "--commit-stop",
                })
            end
        )

        it(
            "should mark render phase state updates for class component",
            function()
                -- Line: 428
                -- upvalues: u0 (ref), u1 (ref), expect (upval), u4 (ref), ReactVersion (upval), Array (upval), u3 (ref)
                local v1 = u0.Component:extend("Example")

                function v1.init(a1) -- Line: 430
                    a1.state = {didRender = false}
                end

                function v1.render(a1) -- Line: 433
                    if a1.state.didRender == false then
                        a1:setState({didRender = true})
                    end

                    return nil
                end

                u1.create(
                    u0.createElement(v1),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u4)).toEqual({"--react-init-" .. tostring(ReactVersion), "--schedule-render-512"})
                Array.splice(u4, 1)

                expect(function() -- Line: 452; upvalues: expect (upval), u3 (upval)
                    expect(u3).toFlushUntilNextPaint({})
                end).toErrorDev("Cannot update during an existing state transition")

                expect(u4).toContain("--schedule-state-update-1024-Example")
            end
        )

        it(
            "should mark render phase force updates for class component",
            function()
                -- Line: 465
                -- upvalues: u0 (ref), u1 (ref), expect (upval), u4 (ref), ReactVersion (upval), Array (upval), u3 (ref)
                local v1 = u0.Component:extend("Example")

                function v1.init(a1) -- Line: 467
                    a1.state = {didRender = false}
                end

                function v1.render(a1) -- Line: 470
                    if a1.state.didRender == false then
                        a1:forceUpdate(function() -- Line: 472; upvalues: a1 (val)
                            a1:setState({didRender = true})
                        end)
                    end

                    return nil
                end

                u1.create(
                    u0.createElement(v1),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u4)).toEqual({"--react-init-" .. tostring(ReactVersion), "--schedule-render-512"})
                Array.splice(u4, 1)

                expect(function() -- Line: 491; upvalues: expect (upval), u3 (upval)
                    expect(u3).toFlushUntilNextPaint({})
                end).toErrorDev("Cannot update during an existing state transition")

                expect(u4).toContain("--schedule-forced-update-1024-Example")
            end
        )

        it(
            "should mark cascading layout updates",
            function()
                -- Line: 504
                -- upvalues: u0 (ref), u1 (ref), expect (upval), u4 (ref), ReactVersion (upval), Array (upval), u3 (ref)
                u1.create(
                    u0.createElement(function() -- Line: 505; upvalues: u0 (upval)
                        local v1, u4 = u0.useState(false)
                        u0.useLayoutEffect(
                            function() -- Line: 507; upvalues: u4 (val)
                                u4(true)
                            end,
                            {}
                        )

                        return v1
                    end),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u4)).toEqual({"--react-init-" .. tostring(ReactVersion), "--schedule-render-512"})
                Array.splice(u4, 1)
                expect(u3).toFlushUntilNextPaint({})

                ;(expect(u4)).toEqual({
                    "--render-start-512",
                    "--render-stop",
                    "--commit-start-512",
                    "--layout-effects-start-512",
                    "--schedule-state-update-1-Example",
                    "--layout-effects-stop",
                    "--render-start-1",
                    "--render-stop",
                    "--commit-start-1",
                    "--commit-stop",
                    "--commit-stop",
                })
            end
        )

        it(
            "should mark cascading passive updates",
            function() -- Line: 543; upvalues: u0 (ref), u1 (ref), expect (upval), u4 (ref), ReactVersion (upval)
                local function Example() -- Line: 544; upvalues: u0 (upval)
                    local v1, u4 = u0.useState(false)
                    u0.useEffect(
                        function() -- Line: 546; upvalues: u4 (val)
                            u4(true)
                        end,
                        {}
                    )

                    return v1
                end

                u1.unstable_concurrentAct(function() -- Line: 552; upvalues: u1 (upval), u0 (upval), Example (val)
                    u1.create(
                        u0.createElement(Example),
                        {unstable_isConcurrent = true}
                    )
                end)

                ;(expect(u4)).toEqual({
                    "--react-init-" .. tostring(ReactVersion),
                    "--schedule-render-512",
                    "--render-start-512",
                    "--render-stop",
                    "--commit-start-512",
                    "--layout-effects-start-512",
                    "--layout-effects-stop",
                    "--commit-stop",
                    "--passive-effects-start-512",
                    "--schedule-state-update-1024-Example",
                    "--passive-effects-stop",
                    "--render-start-1024",
                    "--render-stop",
                    "--commit-start-1024",
                    "--commit-stop",
                })
            end
        )

        it(
            "should mark render phase updates",
            function() -- Line: 579; upvalues: u0 (ref), u1 (ref), expect (upval), u4 (ref)
                local function Example() -- Line: 580; upvalues: u0 (upval)
                    local v1, v2 = u0.useState(false)

                    if not v1 then
                        v2(true)
                    end

                    return v1
                end

                u1.unstable_concurrentAct(function() -- Line: 588; upvalues: u1 (upval), u0 (upval), Example (val)
                    u1.create(
                        u0.createElement(Example),
                        {unstable_isConcurrent = true}
                    )
                end)

                expect(u4).toContain("--schedule-state-update-1024-Example")
            end
        )
    end
)