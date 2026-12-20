-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["DebugTracing-test.internal.spec"]
-- Decompile time: 45.80 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local jest = JestGlobals.jest
local it = JestGlobals.it
local xit = JestGlobals.xit
local expect = JestGlobals.expect
local console = require(Parent.Shared).console
local Promise = require(Parent.Promise)

describe(
    "DebugTracing",
    function()
        -- Line: 44
        -- upvalues: beforeEach (val), jest (val), Parent (val), it (val), expect (val), xit (val), Promise (val)
        -- upvalues: console (val)
        local u0 = nil
        local u1 = nil
        local u2 = nil

        beforeEach(function() -- Line: 48; upvalues: jest (upval), Parent (upval), u0 (ref), u1 (ref), u2 (ref)
            jest.resetModules()

            local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
            ReactFeatureFlags.enableDebugTracing = true
            ReactFeatureFlags.enableSchedulingProfiler = true
            ReactFeatureFlags.enableProfilerTimer = true
            ReactFeatureFlags.replayFailedUnitOfWorkWithInvokeGuardedCallback = true
            ReactFeatureFlags.enableSuspenseServerRenderer = true
            ReactFeatureFlags.decoupleUpdatePriorityFromScheduler = true
            u0 = require(Parent.React)
            u1 = require(Parent.Dev.ReactTestRenderer)
            u2 = require(Parent.Scheduler)
        end)

        it(
            "should not log anything for sync render without suspends or state updates",
            function() -- Line: 84; upvalues: expect (upval), u1 (ref), u0 (ref)
                expect(function() -- Line: 85; upvalues: u1 (upval), u0 (upval)
                    u1.create(u0.createElement(u0.unstable_DebugTracingMode, nil, u0.createElement("div")))
                end).toLogDev({})
            end
        )

        it(
            "should not log anything for concurrent render without suspends or state updates",
            function() -- Line: 100; upvalues: expect (upval), u1 (ref), u0 (ref), u2 (ref)
                expect(function() -- Line: 101; upvalues: u1 (upval), u0 (upval)
                    u1.create(
                        u0.createElement(u0.unstable_DebugTracingMode, nil, u0.createElement("div")),
                        {unstable_isConcurrent = true}
                    )
                end).toLogDev({})

                expect(function() -- Line: 112; upvalues: expect (upval), u2 (upval)
                    expect(u2).toFlushUntilNextPaint({})
                end).toLogDev({})
            end
        )

        xit(
            "should log sync render with suspense",
            function() -- Line: 120; upvalues: Promise (upval), expect (upval), u1 (ref), u0 (ref)
                local u7 = Promise.delay(0):andThen(function() -- Line: 122
                    return true
                end)

                local function Example() -- Line: 125; upvalues: u7 (val)
                    error(u7)
                end

                ;(expect(function() -- Line: 129; upvalues: u1 (upval), u0 (upval), Example (val)
                    u1.create(
                        u0.createElement(
                            u0.unstable_DebugTracingMode,
                            nil,
                            u0.createElement(
                                u0.Suspense,
                                {fallback = {}},
                                u0.createElement(Example)
                            )
                        )
                    )
                end)).toLogDev(
                    {"* Example suspended"},
                    {withoutStack = true}
                )

                ;(expect(function() -- Line: 147; upvalues: u7 (val)
                    u7:await()
                end)).toLogDev(
                    {"* Example resolved"},
                    {withoutStack = true}
                )
            end
        )

        it.skip(
            "should log sync render with CPU suspense",
            function() -- Line: 155; upvalues: console (upval), expect (upval), u1 (ref), u0 (ref), u2 (ref)
                local function Example() -- Line: 156; upvalues: console (upval)
                    console.log("<Example/>")
                    return nil
                end

                local function Wrapper(a1) -- Line: 161; upvalues: console (upval)
                    local children = a1.children
                    console.log("<Wrapper/>")

                    return children
                end

                ;(expect(function()
                    -- Line: 167
                    -- upvalues: u1 (upval), u0 (upval), Wrapper (val), Example (val)
                    u1.create(
                        u0.createElement(
                            u0.unstable_DebugTracingMode,
                            nil,
                            u0.createElement(
                                Wrapper,
                                nil,
                                u0.createElement(
                                    u0.Suspense,
                                    {unstable_expectedLoadTime = 1, fallback = {}},
                                    u0.createElement(Example)
                                )
                            )
                        )
                    )
                end)).toLogDev(
                    {"<Wrapper/>"},
                    {withoutStack = true}
                )

                ;(expect(function() -- Line: 189; upvalues: expect (upval), u2 (upval)
                    expect(u2).toFlushUntilNextPaint({})
                end)).toLogDev(
                    {"<Example/>"},
                    {withoutStack = true}
                )
            end
        )

        xit(
            "should log concurrent render with suspense",
            function() -- Line: 199; upvalues: Promise (upval), expect (upval), u1 (ref), u0 (ref), u2 (ref)
                local u7 = Promise.delay(0):andThen(function() -- Line: 201
                    return true
                end)

                local function Example() -- Line: 204; upvalues: u7 (val)
                    error(u7)
                end

                expect(function() -- Line: 208; upvalues: u1 (upval), u0 (upval), Example (val)
                    u1.create(
                        u0.createElement(
                            u0.unstable_DebugTracingMode,
                            nil,
                            u0.createElement(
                                u0.Suspense,
                                {fallback = {}},
                                u0.createElement(Example)
                            )
                        ),
                        {unstable_isConcurrent = true}
                    )
                end).toLogDev({})

                ;(expect(function() -- Line: 223; upvalues: expect (upval), u2 (upval)
                    expect(u2).toFlushUntilNextPaint({})
                end)).toLogDev(
                    {"* Example suspended"},
                    {withoutStack = true}
                )

                ;(expect(function() -- Line: 231; upvalues: u7 (val)
                    u7:await()
                end)).toLogDev(
                    {"* Example resolved"},
                    {withoutStack = true}
                )
            end
        )

        xit(
            "should log concurrent render with CPU suspense",
            function() -- Line: 237; upvalues: console (upval), expect (upval), u1 (ref), u0 (ref), u2 (ref)
                local function Example() -- Line: 238; upvalues: console (upval)
                    console.log("<Example/>")
                    return nil
                end

                local function Wrapper(a1) -- Line: 243; upvalues: console (upval)
                    local children = a1.children
                    console.log("<Wrapper/>")

                    return children
                end

                expect(function()
                    -- Line: 249
                    -- upvalues: u1 (upval), u0 (upval), Wrapper (val), Example (val)
                    u1.create(
                        u0.createElement(
                            u0.unstable_DebugTracingMode,
                            nil,
                            u0.createElement(
                                Wrapper,
                                nil,
                                u0.createElement(
                                    u0.Suspense,
                                    {unstable_expectedLoadTime = 1, fallback = {}},
                                    u0.createElement(Example)
                                )
                            )
                        ),
                        {unstable_isConcurrent = true}
                    )
                end).toLogDev({})

                ;(expect(function() -- Line: 268; upvalues: expect (upval), u2 (upval)
                    expect(u2).toFlushUntilNextPaint({})
                end)).toLogDev(
                    {"<Wrapper/>"},
                    {withoutStack = true}
                )

                ;(expect(function() -- Line: 276; upvalues: expect (upval), u2 (upval)
                    expect(u2).toFlushUntilNextPaint({})
                end)).toLogDev(
                    {"<Example/>"},
                    {withoutStack = true}
                )
            end
        )

        it(
            "should log cascading class component updates",
            function() -- Line: 286; upvalues: u0 (ref), expect (upval), u1 (ref), u2 (ref)
                local u5 = u0.Component:extend("Example")

                function u5.init(a1) -- Line: 288
                    a1.state = {didMount = false}
                end

                function u5.componentDidMount(a1) -- Line: 291
                    a1:setState({didMount = true})
                end

                function u5.render(a1) -- Line: 294
                    return nil
                end

                expect(function() -- Line: 298; upvalues: u1 (upval), u0 (upval), u5 (val)
                    u1.create(
                        u0.createElement(u0.unstable_DebugTracingMode, nil, u0.createElement(u5)),
                        {unstable_isConcurrent = true}
                    )
                end).toLogDev({})

                ;(expect(function() -- Line: 309; upvalues: expect (upval), u2 (upval)
                    expect(u2).toFlushUntilNextPaint({})
                end)).toLogDev(
                    {"* Example updated state (0b0000000000000000000000000000001)"},
                    {withoutStack = true}
                )
            end
        )

        it(
            "should log render phase state updates for class component",
            function() -- Line: 321; upvalues: u0 (ref), expect (upval), u1 (ref), u2 (ref)
                local u5 = u0.Component:extend("Example")

                function u5.init(a1) -- Line: 323
                    a1.state = {didRender = false}
                end

                function u5.render(a1) -- Line: 326
                    if a1.state.didRender == false then
                        a1:setState({didRender = true})
                    end

                    return nil
                end

                expect(function() -- Line: 333; upvalues: u1 (upval), u0 (upval), u5 (val)
                    u1.create(
                        u0.createElement(u0.unstable_DebugTracingMode, nil, u0.createElement(u5)),
                        {unstable_isConcurrent = true}
                    )
                end).toLogDev({})

                ;(expect(function() -- Line: 344; upvalues: expect (upval), u2 (upval)
                    expect(function() -- Line: 345; upvalues: expect (upval), u2 (upval)
                        expect(u2).toFlushUntilNextPaint({})
                    end).toErrorDev("Cannot update during an existing state transition")
                end)).toLogDev(
                    {
                        "* Example updated state (0b0000000000000000000001000000000)",
                        "* Example updated state (0b0000000000000000000001000000000)",
                    },
                    {withoutStack = true}
                )
            end
        )

        it(
            "should log cascading layout updates",
            function() -- Line: 356; upvalues: u0 (ref), expect (upval), u1 (ref), u2 (ref)
                local function Example() -- Line: 357; upvalues: u0 (upval)
                    local v1, u4 = u0.useState(false)
                    u0.useLayoutEffect(
                        function() -- Line: 359; upvalues: u4 (val)
                            u4(true)
                        end,
                        {}
                    )

                    return v1
                end

                expect(function() -- Line: 365; upvalues: u1 (upval), u0 (upval), Example (val)
                    u1.create(
                        u0.createElement(u0.unstable_DebugTracingMode, nil, u0.createElement(Example)),
                        {unstable_isConcurrent = true}
                    )
                end).toLogDev({})

                ;(expect(function() -- Line: 376; upvalues: expect (upval), u2 (upval)
                    expect(u2).toFlushUntilNextPaint({})
                end)).toLogDev(
                    {"* Example updated state (0b0000000000000000000000000000001)"},
                    {withoutStack = true}
                )
            end
        )

        it(
            "should log cascading passive updates",
            function() -- Line: 388; upvalues: u0 (ref), expect (upval), u1 (ref)
                local function Example() -- Line: 389; upvalues: u0 (upval)
                    local v1, u4 = u0.useState(false)
                    u0.useEffect(
                        function() -- Line: 391; upvalues: u4 (val)
                            u4(true)
                        end,
                        {}
                    )

                    return v1
                end

                ;(expect(function() -- Line: 397; upvalues: u1 (upval), u0 (upval), Example (val)
                    u1.act(function() -- Line: 398; upvalues: u1 (upval), u0 (upval), Example (upval)
                        u1.create(
                            u0.createElement(u0.unstable_DebugTracingMode, nil, u0.createElement(Example)),
                            {unstable_isConcurrent = true}
                        )
                    end)
                end)).toLogDev(
                    {"* Example updated state (0b0000000000000000000010000000000)"},
                    {withoutStack = true}
                )
            end
        )

        it(
            "should log render phase updates",
            function() -- Line: 416; upvalues: u0 (ref), expect (upval), u1 (ref)
                local function Example() -- Line: 417; upvalues: u0 (upval)
                    local v1, v2 = u0.useState(false)

                    if not v1 then
                        v2(true)
                    end

                    return v1
                end

                ;(expect(function() -- Line: 425; upvalues: u1 (upval), u0 (upval), Example (val)
                    u1.act(function() -- Line: 426; upvalues: u1 (upval), u0 (upval), Example (upval)
                        u1.create(
                            u0.createElement(u0.unstable_DebugTracingMode, nil, u0.createElement(Example)),
                            {unstable_isConcurrent = true}
                        )
                    end)
                end)).toLogDev(
                    {
                        "* Example updated state (0b0000000000000000000001000000000)",
                        "* Example updated state (0b0000000000000000000001000000000)",
                    },
                    {withoutStack = true}
                )
            end
        )

        xit(
            "should log when user code logs",
            function() -- Line: 460; upvalues: console (upval), expect (upval), u1 (ref), u0 (ref), u2 (ref)
                local function Example() -- Line: 461; upvalues: console (upval)
                    console.log("Hello from user code")
                    return nil
                end

                expect(function() -- Line: 466; upvalues: u1 (upval), u0 (upval), Example (val)
                    u1.create(
                        u0.createElement(u0.unstable_DebugTracingMode, nil, u0.createElement(Example)),
                        {unstable_isConcurrent = true}
                    )
                end).toLogDev({})

                ;(expect(function() -- Line: 477; upvalues: expect (upval), u2 (upval)
                    expect(u2).toFlushUntilNextPaint({})
                end)).toLogDev({"Hello from user code"})
            end
        )

        it(
            "should not log anything outside of a unstable_DebugTracingMode subtree",
            function() -- Line: 489; upvalues: u0 (ref), Promise (upval), expect (upval), u1 (ref)
                local function ExampleThatCascades() -- Line: 490; upvalues: u0 (upval)
                    local v1, u4 = u0.useState(false)
                    u0.useLayoutEffect(
                        function() -- Line: 492; upvalues: u4 (val)
                            u4(true)
                        end,
                        {}
                    )

                    return v1
                end

                local u4 = Promise.new(function() -- Line: 498
                    return {}
                end)

                local function ExampleThatSuspends() -- Line: 501; upvalues: u4 (val)
                    error(u4)
                end

                local function Example() -- Line: 505
                    return nil
                end

                expect(function()
                    -- Line: 509
                    -- upvalues: u1 (upval), u0 (upval), ExampleThatCascades (val), ExampleThatSuspends (val)
                    -- upvalues: Example (val)
                    u1.create(
                        u0.createElement(
                            u0.Fragment,
                            nil,
                            u0.createElement(ExampleThatCascades),
                            u0.createElement(
                                u0.Suspense,
                                {fallback = {}},
                                nil,
                                u0.createElement(ExampleThatSuspends)
                            ),
                            u0.createElement(u0.unstable_DebugTracingMode, nil, u0.createElement(Example))
                        )
                    )
                end).toLogDev({})
            end
        )
    end
)