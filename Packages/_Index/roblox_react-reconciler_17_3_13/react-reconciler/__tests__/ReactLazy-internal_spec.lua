-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactLazy-internal.spec"]
-- Decompile time: 71.73 ms

local u0 = nil
local u1 = nil
local u2 = nil
local u3 = nil
local u4 = nil
local u5 = nil
local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Error = LuauPolyfill.Error
local setTimeout = LuauPolyfill.setTimeout
local u21 = require(Parent.Promise)
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local xit = JestGlobals.xit
local jest = JestGlobals.jest

local function normalizeCodeLocInfo(a1) -- Line: 24
    if typeof(a1) ~= "string" then
        return a1
    end

    return (string.gsub(string.gsub(a1, "Check your code at .*:%d+", "Check your code at **"), "\n    in ([%w%-%._]+)[^\n]*", "\n    in %1 (at **)"))
end

describe(
    "ReactLazy",
    function()
        -- Line: 38
        -- upvalues: beforeEach (val), jest (val), u3 (ref), Parent (val), u0 (ref), u4 (ref), u5 (ref), u1 (ref)
        -- upvalues: u2 (ref), u21 (val), setTimeout (val), it (val), expect (val), Error (val), ReactGlobals (val)
        -- upvalues: xit (val)
        beforeEach(function()
            -- Line: 39
            -- upvalues: jest (upval), u3 (upval), Parent (upval), u0 (upval), u4 (upval), u5 (upval), u1 (upval)
            -- upvalues: u2 (upval)
            jest.resetModules()

            u3 = require(Parent.Shared).ReactFeatureFlags
            u3.replayFailedUnitOfWorkWithInvokeGuardedCallback = false
            u0 = require(Parent.React)
            u4 = u0.Suspense
            u5 = u0.lazy
            u1 = require(Parent.Dev.ReactTestRenderer)
            u2 = require(Parent.Scheduler)
        end)

        local function u3_2(a1) -- Line: 97; upvalues: u21 (upval)
            return (u21.delay(0)):andThen(function() -- Line: 100; upvalues: a1 (val)
                return {default = a1}
            end)
        end

        local function Text(a1) -- Line: 105; upvalues: u2 (upval)
            u2.unstable_yieldValue(a1.text)
            return a1.text
        end

        local function v1(a1) -- Line: 111; upvalues: u21 (upval), setTimeout (upval)
            return u21.new(function(a1_2) -- Line: 112; upvalues: setTimeout (upval), a1 (val)
                return setTimeout(
                    function() -- Line: 113; upvalues: a1_2 (val)
                        return a1_2()
                    end,
                    a1
                )
            end)
        end

        it(
            "suspends until module has loaded",
            function()
                -- Line: 119
                -- upvalues: u5 (upval), u3_2 (val), Text (val), u1 (upval), u0 (upval), u4 (upval), expect (upval)
                -- upvalues: u2 (upval), u21 (upval)
                local v1 = u5(function() -- Line: 120; upvalues: u3_2 (upval), Text (upval)
                    return u3_2(Text)
                end)
                local v2 = u1.create(
                    u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(
                            v1,
                            {text = "Hi"}
                        )
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u2)).toFlushAndYield({"Loading..."})
                expect(v2).never.toMatchRenderedOutput("Hi")
                u21.delay(0):await()
                ;(expect(u2)).toFlushAndYield({"Hi"})
                expect(v2).toMatchRenderedOutput("Hi")

                v2.update(
                    u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(
                            v1,
                            {text = "Hi again"}
                        )
                    )
                )

                ;(expect(u2)).toFlushAndYield({"Hi again"})
                expect(v2).toMatchRenderedOutput("Hi again")
            end
        )

        it(
            "can resolve synchronously without suspending",
            function()
                -- Line: 169
                -- upvalues: u5 (upval), Text (val), u1 (upval), u0 (upval), u4 (upval), expect (upval), u2 (upval)
                local v1 = u5(function() -- Line: 170; upvalues: Text (upval)
                    return {
                        andThen = function(a1, a2) -- Line: 172; upvalues: Text (upval)
                            a2({default = Text})
                        end,
                    }
                end)
                local v2 = u1.create(
                    u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(
                            v1,
                            {text = "Hi"}
                        )
                    )
                )

                ;(expect(u2)).toHaveYielded({"Hi"})
                expect(v2).toMatchRenderedOutput("Hi")
            end
        )

        it(
            "can reject synchronously without suspending",
            function()
                -- Line: 194
                -- upvalues: u5 (upval), Error (upval), u0 (upval), u1 (upval), u4 (upval), Text (val), expect (upval)
                -- upvalues: u2 (upval)
                local v1 = u5(function() -- Line: 195; upvalues: Error (upval)
                    return {
                        andThen = function(a1, a2, a3) -- Line: 197; upvalues: Error (upval)
                            a3(Error("oh no"))
                        end,
                    }
                end)
                local v2 = u0.Component:extend("ErrorBoundary")

                function v2.init(a1) -- Line: 204
                    a1.state = {}
                end

                function v2.getDerivedStateFromError(a1) -- Line: 207
                    return {message = a1.message}
                end

                function v2.render(a1) -- Line: 212
                    if a1.state.message then
                        return string.format("Error: %s", a1.state.message)
                    end

                    return a1.props.children
                end

                local v3 = u1.create(
                    u0.createElement(
                        v2,
                        nil,
                        u0.createElement(
                            u4,
                            {
                                fallback = u0.createElement(
                                    Text,
                                    {text = "Loading..."}
                                ),
                            },
                            u0.createElement(
                                v1,
                                {text = "Hi"}
                            )
                        )
                    )
                )

                expect(u2).toHaveYielded({})
                expect(v3).toMatchRenderedOutput("Error: oh no")
            end
        )

        it(
            "multiple lazy components",
            function()
                -- Line: 240
                -- upvalues: u0 (upval), Text (val), u21 (upval), setTimeout (upval), u3_2 (val), u5 (upval), u1 (upval)
                -- upvalues: u4 (upval), expect (upval), u2 (upval)
                local function Foo() -- Line: 241; upvalues: u0 (upval), Text (upval)
                    return u0.createElement(
                        Text,
                        {text = "Foo"}
                    )
                end

                local function Bar() -- Line: 246; upvalues: u0 (upval), Text (upval)
                    return u0.createElement(
                        Text,
                        {text = "Bar"}
                    )
                end

                local new = u21.new
                local u4_2 = 100
                local u10 = (new(function(a1) -- Line: 112; upvalues: setTimeout (upval), u4_2 (val)
                    return setTimeout(
                        function() -- Line: 113; upvalues: a1 (val)
                            return a1()
                        end,
                        u4_2
                    )
                end)):andThen(function() -- Line: 252; upvalues: u3_2 (upval), Foo (val)
                    return u3_2(Foo)
                end)
                local new_2 = u21.new
                local u13 = 500
                local u19 = (new_2(function(a1) -- Line: 112; upvalues: setTimeout (upval), u13 (val)
                    return setTimeout(
                        function() -- Line: 113; upvalues: a1 (val)
                            return a1()
                        end,
                        u13
                    )
                end)):andThen(function() -- Line: 255; upvalues: u3_2 (upval), Bar (val)
                    return u3_2(Bar)
                end)
                local v1 = u5(function() -- Line: 258; upvalues: u10 (val)
                    return u10
                end)
                local v2 = u5(function() -- Line: 261; upvalues: u19 (val)
                    return u19
                end)
                local v3 = u1.create(
                    u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(v1),
                        u0.createElement(v2)
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u2)).toFlushAndYield({"Loading..."})
                expect(v3).never.toMatchRenderedOutput("FooBar")
                u10:await()
                ;(expect(u2)).toFlushAndYield({"Foo"})
                expect(v3).never.toMatchRenderedOutput("FooBar")
                u19:await()
                ;(expect(u2)).toFlushAndYield({"Foo", "Bar"})
                expect(v3).toMatchRenderedOutput("FooBar")
            end
        )

        it(
            "throws if promise rejects",
            function()
                -- Line: 326
                -- upvalues: u21 (upval), Error (upval), u5 (upval), u1 (upval), u0 (upval), u4 (upval), Text (val)
                -- upvalues: expect (upval), u2 (upval)
                local v1 = u5(function() -- Line: 327; upvalues: u21 (upval), Error (upval)
                    return (u21.delay(0)):andThen(function() -- Line: 330; upvalues: Error (upval)
                        error(Error("Bad network"))
                    end)
                end)
                local v2 = u1.create(
                    u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(
                            v1,
                            {text = "Hi"}
                        )
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u2)).toFlushAndYield({"Loading..."})
                expect(v2).never.toMatchRenderedOutput("Hi")

                pcall(function() -- Line: 356; upvalues: u21 (upval)
                    u21.delay(0):await()
                end)

                expect(u2).toFlushAndThrow("Bad network")
            end
        )

        it(
            "mount and reorder",
            function()
                -- Line: 364
                -- upvalues: u0 (upval), u2 (upval), Text (val), u5 (upval), u3_2 (val), u4 (upval), u1 (upval)
                -- upvalues: expect (upval), u21 (upval)
                local u5_2 = u0.Component:extend("Child")

                function u5_2.componentDidMount(a1) -- Line: 367; upvalues: u2 (upval)
                    u2.unstable_yieldValue("Did mount: " .. a1.props.label)
                end

                function u5_2.componentDidUpdate(a1) -- Line: 370; upvalues: u2 (upval)
                    u2.unstable_yieldValue("Did update: " .. a1.props.label)
                end

                function u5_2.render(a1) -- Line: 373; upvalues: u0 (upval), Text (upval)
                    return u0.createElement(
                        Text,
                        {text = a1.props.label}
                    )
                end

                local u11 = u5(function() -- Line: 379; upvalues: u3_2 (upval), u5_2 (val)
                    return u3_2(u5_2)
                end)
                local u14 = u5(function() -- Line: 382; upvalues: u3_2 (upval), u5_2 (val)
                    return u3_2(u5_2)
                end)

                local function Parent(a1)
                    -- Line: 386
                    -- upvalues: u0 (upval), u14 (val), u11 (val), u4 (upval), Text (upval)
                    return u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        if not a1.swap then
                            {
                                u0.createElement(
                                    u11,
                                    {key = "A", label = "A"}
                                ),
                                u0.createElement(
                                    u14,
                                    {key = "B", label = "B"}
                                ),
                            }
                        else
                            {
                                u0.createElement(
                                    u14,
                                    {key = "B", label = "B"}
                                ),
                                u0.createElement(
                                    u11,
                                    {key = "A", label = "A"}
                                ),
                            }
                    )
                end

                local v1 = u1.create(
                    u0.createElement(
                        Parent,
                        {swap = false}
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u2)).toFlushAndYield({"Loading..."})
                expect(v1).never.toMatchRenderedOutput("AB")
                u21.delay(0):await()
                u21.delay(0):await()
                ;(expect(u2)).toFlushAndYield({"A", "B", "Did mount: A", "Did mount: B"})
                expect(v1).toMatchRenderedOutput("AB")

                v1.update(
                    u0.createElement(
                        Parent,
                        {swap = true}
                    )
                )

                ;(expect(u2)).toFlushAndYield({"B", "A", "Did update: B", "Did update: A"})
                expect(v1).toMatchRenderedOutput("BA")
            end
        )

        it(
            "throws with a useful error when wrapping invalid type with lazy()",
            function()
                -- Line: 883
                -- upvalues: u5 (upval), u3_2 (val), u1 (upval), u0 (upval), u4 (upval), Text (val), expect (upval)
                -- upvalues: u2 (upval), u21 (upval)
                local v1 = u5(function() -- Line: 884; upvalues: u3_2 (upval)
                    return u3_2(42)
                end)
                local v2 = u1.create(
                    u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(v1)
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u2)).toFlushAndYield({"Loading..."})
                u21.delay(0):await()

                v2.update(
                    u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(v1)
                    )
                )

                expect(u2).toFlushAndThrow("Element type is invalid. Received a promise that resolves to: 42. Lazy element type must resolve to a class or function.")
            end
        )

        it(
            "throws with a useful error when wrapping lazy() multiple times",
            function()
                -- Line: 912
                -- upvalues: u5 (upval), u3_2 (val), Text (val), u1 (upval), u0 (upval), u4 (upval), expect (upval)
                -- upvalues: u2 (upval), u21 (upval), ReactGlobals (upval)
                local u2_2 = u5(function() -- Line: 913; upvalues: u3_2 (upval), Text (upval)
                    return u3_2(Text)
                end)
                local v1 = u5(function() -- Line: 916; upvalues: u3_2 (upval), u2_2 (val)
                    return u3_2(u2_2)
                end)
                local v2 = u1.create(
                    u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(
                            v1,
                            {text = "Hello"}
                        )
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u2)).toFlushAndYield({"Loading..."})
                expect(v2).never.toMatchRenderedOutput("Hello")
                u21.delay(0):await()

                v2.update(
                    u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(
                            v1,
                            {text = "Hello"}
                        )
                    )
                )

                v2 = if not ReactGlobals.__DEV__ then
                    ""
                else
                    " Did you wrap a component in React.lazy() more than once?"
                expect(u2).toFlushAndThrow("Lazy element type must resolve to a class or function." .. v2)
            end
        )

        it(
            "warns about defining propTypes on the outer wrapper",
            function() -- Line: 965; upvalues: u5 (upval), u3_2 (val), Text (val), expect (upval)
                local u2 = u5(function() -- Line: 966; upvalues: u3_2 (upval), Text (upval)
                    return u3_2(Text)
                end)
                expect(function() -- Line: 970; upvalues: u2 (val)
                    u2.propTypes = {
                        hello = function() -- Line: 972
                        end,
                    }
                end).toErrorDev(
                    "React.lazy(...): It is not supported to assign `propTypes` to a lazy component import. Either specify them where the component is defined, or create a wrapping component around it.",
                    {withoutStack = true}
                )
            end
        )

        xit(
            "includes lazy-loaded component in warning stack",
            function()
                -- Line: 1172
                -- upvalues: u5 (upval), u2 (upval), u0 (upval), Text (val), u3_2 (val), u1 (upval), u4 (upval)
                -- upvalues: expect (upval), u21 (upval)
                local v1 = u5(function() -- Line: 1173; upvalues: u2 (upval), u0 (upval), Text (upval), u3_2 (upval)
                    u2.unstable_yieldValue("Started loading")
                    return u3_2(function(a1) -- Line: 1176; upvalues: u0 (upval), Text (upval)
                        return u0.createElement(
                            "div",
                            nil,
                            {
                                u0.createElement(
                                    Text,
                                    {text = "A"}
                                ),
                                u0.createElement(
                                    Text,
                                    {text = "B"}
                                ),
                            }
                        )
                    end)
                end)
                local v2 = u1.create(
                    u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(v1)
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u2)).toFlushAndYield({"Started loading", "Loading..."})
                expect(v2).never.toMatchRenderedOutput(u0.createElement("div", nil, "AB"))
                u21.delay(0):await()

                expect(function() -- Line: 1208; upvalues: expect (upval), u2 (upval)
                    (expect(u2)).toFlushAndYield({"A", "B"})
                end).toErrorDev("    in Text (at **)\n    in Foo (at **)")

                expect(v2).toMatchRenderedOutput(u0.createElement("div", nil, "AB"))
            end
        )

        it(
            "supports class and forwardRef components",
            function()
                -- Line: 1217
                -- upvalues: u5 (upval), u0 (upval), Text (val), u3_2 (val), u2 (upval), u1 (upval), u4 (upval)
                -- upvalues: expect (upval), u21 (upval)
                local v1 = u5(function() -- Line: 1218; upvalues: u0 (upval), Text (upval), u3_2 (upval)
                    local v1 = u0.Component:extend("Foo")

                    function v1.render(a1) -- Line: 1221; upvalues: u0 (upval), Text (upval)
                        return u0.createElement(
                            Text,
                            {text = "Foo"}
                        )
                    end

                    return u3_2(v1)
                end)
                local v2 = u5(function() -- Line: 1230; upvalues: u0 (upval), Text (upval), u3_2 (upval), u2 (upval)
                    local u5 = u0.Component:extend("Bar")

                    function u5.render(a1) -- Line: 1233; upvalues: u0 (upval), Text (upval)
                        return u0.createElement(
                            Text,
                            {text = "Bar"}
                        )
                    end

                    return u3_2(
                        u0.forwardRef(function(a1, a2) -- Line: 1239; upvalues: u2 (upval), u0 (upval), u5 (val)
                            u2.unstable_yieldValue("forwardRef")
                            return u0.createElement(
                                u5,
                                {ref = a2}
                            )
                        end)
                    )
                end)
                local v3 = u0.createRef()
                local v4 = u1.create(
                    u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(v1),
                        u0.createElement(
                            v2,
                            {ref = v3}
                        )
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u2)).toFlushAndYield({"Loading..."})
                expect(v4).never.toMatchRenderedOutput("FooBar")
                expect(v3.current).toBe(nil)
                u21.delay(0):await()
                ;(expect(u2)).toFlushAndYield({"Foo", "forwardRef", "Bar"})
                expect(v4).toMatchRenderedOutput("FooBar")
                expect(v3.current).never.toBe(nil)
            end
        )

        it(
            "warns about ref on functions for lazy-loaded components",
            function()
                -- Line: 1397
                -- upvalues: u5 (upval), u0 (upval), u3_2 (val), u1 (upval), u4 (upval), Text (val), expect (upval)
                -- upvalues: u2 (upval), u21 (upval)
                local v1 = u5(function() -- Line: 1398; upvalues: u0 (upval), u3_2 (upval)
                    return u3_2(function(a1) -- Line: 1399; upvalues: u0 (upval)
                        return u0.createElement("div")
                    end)
                end)
                local v2 = u0.createRef()

                u1.create(
                    u0.createElement(
                        u4,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(
                            v1,
                            {ref = v2}
                        )
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u2)).toFlushAndYield({"Loading..."})
                u21.delay(0):await()

                expect(function() -- Line: 1421; upvalues: expect (upval), u2 (upval)
                    expect(u2).toFlushAndYield({})
                end).toErrorDev("Function components cannot be given refs")
            end
        )

        xit(
            "should error with a component stack naming the resolved component",
            function()
                -- Line: 1426
                -- upvalues: u5 (upval), u3_2 (val), Error (upval), u0 (upval), u1 (upval), u4 (upval), Text (val)
                -- upvalues: expect (upval), u2 (upval), u21 (upval)
                local u0_2 = nil
                local v1 = u5(function() -- Line: 1428; upvalues: u3_2 (upval), Error (upval)
                    return u3_2(function() -- Line: 1429; upvalues: Error (upval)
                        error(Error("oh no"))
                    end)
                end)
                local v2 = u0.Component:extend("ErrorBoundary")

                function v2.init(a1) -- Line: 1435
                    a1.state = {}
                end

                function v2.componentDidCatch(a1, a2, a3) -- Line: 1438; upvalues: u0_2 (ref)
                    local componentStack = a3.componentStack
                    u0_2 = if typeof(componentStack) == "string" then
                        string.gsub(string.gsub(componentStack, "Check your code at .*:%d+", "Check your code at **"), "\n    in ([%w%-%._]+)[^\n]*", "\n    in %1 (at **)")
                    else
                        componentStack

                    a1:setState({error = a2})
                end

                function v2.render(a1) -- Line: 1443
                    if a1.state.error then
                        return nil
                    end

                    return a1.props.children
                end

                u1.create(
                    u0.createElement(
                        v2,
                        nil,
                        u0.createElement(
                            u4,
                            {
                                fallback = u0.createElement(
                                    Text,
                                    {text = "Loading..."}
                                ),
                            },
                            u0.createElement(
                                v1,
                                {text = "Hi"}
                            )
                        )
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u2)).toFlushAndYield({"Loading..."})

                _ = pcall(function() -- Line: 1473; upvalues: u21 (upval)
                    u21.delay(0):await()
                end)
                expect(u2).toFlushAndYield({})
                expect(u0_2).toContain("in ResolvedText")
            end
        )

        xit(
            "should error with a component stack containing Lazy if unresolved",
            function()
                -- Line: 1481
                -- upvalues: u5 (upval), Error (upval), u0 (upval), u1 (upval), u4 (upval), Text (val), expect (upval)
                -- upvalues: u2 (upval)
                local u0_2 = nil
                local v1 = u5(function() -- Line: 1483; upvalues: Error (upval)
                    return {
                        andThen = function(a1, a2) -- Line: 1485; upvalues: Error (upval)
                            a2(Error("oh no"))
                        end,
                    }
                end)
                local v2 = u0.Component:extend("ErrorBoundary")

                function v2.init(a1) -- Line: 1492
                    a1.state = {}
                end

                function v2.componentDidCatch(a1, a2, a3) -- Line: 1497; upvalues: u0_2 (ref)
                    local componentStack = a3.componentStack
                    u0_2 = if typeof(componentStack) == "string" then
                        string.gsub(string.gsub(componentStack, "Check your code at .*:%d+", "Check your code at **"), "\n    in ([%w%-%._]+)[^\n]*", "\n    in %1 (at **)")
                    else
                        componentStack

                    a1:setState({error_ = a2})
                end

                function v2.render(a1) -- Line: 1503
                    if a1.state.error_ then
                        return nil
                    end

                    return a1.props.children
                end

                u1.create(
                    u0.createElement(
                        v2,
                        nil,
                        u0.createElement(
                            u4,
                            {
                                fallback = u0.createElement(
                                    Text,
                                    {text = "Loading..."}
                                ),
                            },
                            u0.createElement(
                                v1,
                                {text = "Hi"}
                            )
                        )
                    )
                )

                expect(u2).toHaveYielded({})
                expect(u0_2).toContain("in Lazy")
            end
        )
    end
)