-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactSuspense-internal.spec"]
-- Decompile time: 99.48 ms

local u0 = nil
local u1 = nil
local u2 = nil
local u3 = nil
local u4 = nil
local u5 = nil
local u6 = nil
local u7 = nil
local u8 = nil
local u9 = nil
local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach
local it = JestGlobals.it
local xit = JestGlobals.xit
local describe = JestGlobals.describe
local jest = JestGlobals.jest
local jest_2 = require(Parent.Dev.JestGlobals).jest
local Promise = require(Parent.Promise)
local LuauPolyfill = require(Parent.LuauPolyfill)
local setTimeout = LuauPolyfill.setTimeout
local Error = LuauPolyfill.Error

describe(
    "ReactSuspense",
    function()
        -- Line: 39
        -- upvalues: afterEach (val), jest (val), beforeEach (val), u2 (ref), Parent (val), u0 (ref), u1 (ref), u7 (ref)
        -- upvalues: u3 (ref), u4 (ref), u5 (ref), u6 (ref), u8 (ref), setTimeout (val), u9 (ref), Error (val), it (val)
        -- upvalues: expect (val), xit (val), Promise (val), jest_2 (val)
        afterEach(function() -- Line: 41; upvalues: jest (upval)
            jest.useRealTimers()
        end)

        beforeEach(function()
            -- Line: 46
            -- upvalues: jest (upval), u2 (upval), Parent (upval), u0 (upval), u1 (upval), u7 (upval), u3 (upval)
            -- upvalues: u4 (upval), u5 (upval), u6 (upval), u8 (upval), setTimeout (upval), u9 (upval), Error (upval)
            jest.resetModules()

            u2 = require(Parent.Shared).ReactFeatureFlags
            u2.replayFailedUnitOfWorkWithInvokeGuardedCallback = false
            u2.enableSchedulerTracing = true
            u0 = require(Parent.React)
            u1 = require(Parent.Dev.ReactTestRenderer)
            u7 = u1.unstable_concurrentAct
            u3 = require(Parent.Scheduler)
            u4 = u3.tracing
            u5 = require(Parent.Dev.ReactCache)
            u6 = u0.Suspense
            u8 = u5.unstable_createResource(
                function(a1) -- Line: 59; upvalues: setTimeout (upval), u9 (upval), u3 (upval), Error (upval)
                    local u1 = a1[1]
                    local u3_2 = a1[2] or 0
                    local u4 = nil
                    local u5 = "pending"
                    local u6 = nil

                    return {
                        andThen = function(a1, a2, a3)
                            -- Line: 66
                            -- upvalues: u5 (ref), u4 (ref), setTimeout (upval), u9 (upval), u3 (upval), u1 (val)
                            -- upvalues: u6 (ref), Error (upval), u3_2 (val)
                            if u5 == "pending" then
                                if u4 ~= nil then
                                    table.insert(
                                        u4,
                                        {resolve = a2, reject = a3}
                                    )
                                    return
                                end

                                u4 = {{resolve = a2, reject = a3}}
                                setTimeout(
                                    function()
                                        -- Line: 71
                                        -- upvalues: u9 (upval), u3 (upval), u1 (upval), u5 (upval), u6 (upval)
                                        -- upvalues: Error (upval), u4 (upval)
                                        if not u9 then
                                            u3.unstable_yieldValue(string.format("Promise resolved [%s]", u1))

                                            u5 = "resolved"

                                            for i, j in u4 do
                                                j.resolve(u1)
                                            end

                                            return
                                        end

                                        u3.unstable_yieldValue(string.format("Promise rejected [%s]", u1))

                                        u5 = "rejected"
                                        u6 = Error.new("Failed to load: " .. u1)

                                        for k, n in u4 do
                                            n.reject(u6)
                                        end
                                    end,
                                    u3_2
                                )

                                return
                            end

                            if u5 == "resolved" then
                                a2(u6)
                                return
                            end

                            if u5 == "rejected" then
                                a3(u6)
                            end
                        end,
                    }
                end,
                function(a1) -- Line: 105
                    return a1[1]
                end
            )
            u9 = false
        end)

        local function Text(a1) -- Line: 111; upvalues: u3 (upval)
            u3.unstable_yieldValue(a1.text)
            return a1.text
        end

        local function AsyncText(a1) -- Line: 116; upvalues: u8 (upval), u3 (upval)
            local text = a1.text
            local success, err = pcall(function() -- Line: 118; upvalues: u8 (upval), a1 (val), u3 (upval), text (val)
                u8.read({a1.text, a1.ms})
                u3.unstable_yieldValue(text)

                return text
            end)

            if not success then
                if typeof(err.andThen) ~= "function" then
                    u3.unstable_yieldValue(string.format("Error! [%s]", text))
                else
                    u3.unstable_yieldValue(string.format("Suspend! [%s]", text))
                end

                error(err)
            end

            return err
        end

        it(
            "suspends rendering and continues later",
            function()
                -- Line: 135
                -- upvalues: jest (upval), u3 (upval), u0 (upval), u6 (upval), Text (val), AsyncText (val), u1 (upval)
                -- upvalues: expect (upval)
                jest.useFakeTimers()

                local function Bar(a1) -- Line: 139; upvalues: u3 (upval)
                    u3.unstable_yieldValue("Bar")
                    return a1.children
                end

                local function Foo(a1)
                    -- Line: 144
                    -- upvalues: u3 (upval), u0 (upval), u6 (upval), Text (upval), Bar (val), AsyncText (upval)
                    local renderBar = a1.renderBar
                    u3.unstable_yieldValue("Foo")

                    return u0.createElement(
                        u6,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        if not renderBar then
                            nil
                        else
                            u0.createElement(
                                Bar,
                                nil,
                                u0.createElement(
                                    AsyncText,
                                    {text = "A", ms = 100}
                                ),
                                u0.createElement(
                                    Text,
                                    {text = "B"}
                                )
                            )
                    )
                end

                local v1 = u1.create(
                    u0.createElement(Foo),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u3)).toFlushAndYield({"Foo"})
                expect(v1).toMatchRenderedOutput(nil)

                v1.update(
                    u0.createElement(
                        Foo,
                        {renderBar = true}
                    )
                )

                ;(expect(u3)).toFlushAndYield({"Foo", "Bar", "Suspend! [A]", "B", "Loading..."})
                expect(v1).toMatchRenderedOutput(nil)
                jest.advanceTimersByTime(50)
                expect(u3).toFlushWithoutYielding()
                expect(v1).toMatchRenderedOutput(nil)
                jest.advanceTimersByTime(50)
                ;(expect(u3)).toHaveYielded({"Promise resolved [A]"})
                ;(expect(u3)).toFlushAndYield({"Foo", "Bar", "A", "B"})
                expect(v1).toMatchRenderedOutput("AB")
            end
        )

        it(
            "suspends siblings and later recovers each independently",
            function()
                -- Line: 215
                -- upvalues: jest (upval), u1 (upval), u0 (upval), u6 (upval), Text (val), AsyncText (val)
                -- upvalues: expect (upval), u3 (upval)
                jest.useFakeTimers()

                local v1 = u1.create(
                    u0.createElement(
                        u0.Fragment,
                        nil,
                        u0.createElement(
                            u6,
                            {
                                fallback = u0.createElement(
                                    Text,
                                    {text = "Loading A..."}
                                ),
                            },
                            u0.createElement(
                                AsyncText,
                                {text = "A", ms = 5000}
                            )
                        ),
                        u0.createElement(
                            u6,
                            {
                                fallback = u0.createElement(
                                    Text,
                                    {text = "Loading B..."}
                                ),
                            },
                            u0.createElement(
                                AsyncText,
                                {text = "B", ms = 6000}
                            )
                        )
                    ),
                    {unstable_isConcurrent = true}
                )
                ;(expect(u3)).toFlushAndYield({"Suspend! [A]", "Loading A...", "Suspend! [B]", "Loading B..."})
                u3.unstable_flushAll()
                expect(v1).toMatchRenderedOutput("Loading A...Loading B...")
                jest.advanceTimersByTime(5000)
                ;(expect(u3)).toHaveYielded({"Promise resolved [A]"})
                ;(expect(u3)).toFlushAndYield({"A"})
                expect(v1).toMatchRenderedOutput("ALoading B...")
                jest.advanceTimersByTime(1000)
                ;(expect(u3)).toHaveYielded({"Promise resolved [B]"})
                ;(expect(u3)).toFlushAndYield({"B"})
                expect(v1).toMatchRenderedOutput("AB")
            end
        )

        it(
            "interrupts current render if promise resolves before current render phase",
            function()
                -- Line: 286
                -- upvalues: u3 (upval), u1 (upval), u0 (upval), u6 (upval), Text (val), expect (upval)
                local u0_2 = false
                local u1_2 = {}
                local u2 = {}

                function u2.andThen(a1, a2) -- Line: 290; upvalues: u0_2 (ref), u1_2 (val)
                    if not u0_2 then
                        table.insert(u1_2, a2)
                        return
                    end

                    a2()
                end

                local function resolveThenable() -- Line: 299; upvalues: u0_2 (ref), u1_2 (val)
                    u0_2 = true

                    for i, j in u1_2 do
                        j()
                    end
                end

                local v1 = u1.create(
                    u0.createElement(
                        u0.Fragment,
                        nil,
                        u0.createElement(
                            u6,
                            {
                                fallback = u0.createElement(
                                    Text,
                                    {text = "Loading..."}
                                ),
                            }
                        ),
                        u0.createElement(
                            Text,
                            {text = "Initial"}
                        )
                    ),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u3)).toFlushAndYield({"Initial"})
                expect(v1).toMatchRenderedOutput("Initial")

                v1.update(
                    u0.createElement(
                        u0.Fragment,
                        nil,
                        u0.createElement(
                            u6,
                            {
                                fallback = u0.createElement(
                                    Text,
                                    {text = "Loading..."}
                                ),
                            },
                            u0.createElement(function() -- Line: 307; upvalues: u0_2 (ref), u3 (upval), u2 (val)
                                if not u0_2 then
                                    u3.unstable_yieldValue("Suspend!")
                                    error(u2)
                                end

                                u3.unstable_yieldValue("Async")

                                return "Async"
                            end)
                        ),
                        u0.createElement(
                            Text,
                            {text = "After Suspense"}
                        ),
                        u0.createElement(
                            Text,
                            {text = "Sibling"}
                        )
                    )
                )

                ;(expect(u3)).toFlushAndYieldThrough({"Suspend!", "Loading...", "After Suspense"})

                u0_2 = true

                for i, j in u1_2 do
                    j()
                end

                expect(u3).toHaveYielded({})
                expect(v1).toMatchRenderedOutput("Initial")
                ;(expect(u3)).toFlushAndYield({"Async", "After Suspense", "Sibling"})
                expect(v1).toMatchRenderedOutput("AsyncAfter SuspenseSibling")
            end
        )

        it(
            "interrupts current render if something already suspended with a delay, and then subsequently there's a lower priority update",
            function()
                -- Line: 383
                -- upvalues: u1 (upval), u0 (upval), u6 (upval), Text (val), expect (upval), u3 (upval), AsyncText (val)
                local v1 = u1.create(
                    u0.createElement(
                        u0.Fragment,
                        nil,
                        u0.createElement(
                            u6,
                            {
                                fallback = u0.createElement(
                                    Text,
                                    {text = "Loading..."}
                                ),
                            }
                        ),
                        u0.createElement(
                            Text,
                            {text = "Initial"}
                        )
                    ),
                    {unstable_isConcurrent = true}
                )
                ;(expect(u3)).toFlushAndYield({"Initial"})
                expect(v1).toMatchRenderedOutput("Initial")

                v1.update(
                    u0.createElement(
                        u0.Fragment,
                        nil,
                        u0.createElement(
                            u6,
                            {
                                fallback = u0.createElement(
                                    Text,
                                    {text = "Loading..."}
                                ),
                            },
                            u0.createElement(
                                AsyncText,
                                {text = "Async", ms = 2000}
                            )
                        ),
                        u0.createElement(
                            Text,
                            {text = "After Suspense"}
                        ),
                        u0.createElement(
                            Text,
                            {text = "Sibling"}
                        )
                    )
                )

                ;(expect(u3)).toFlushAndYieldThrough({"Suspend! [Async]", "Loading...", "After Suspense"})
                u3.unstable_advanceTime(1000)

                v1.update(
                    u0.createElement(
                        u0.Fragment,
                        nil,
                        u0.createElement(
                            u6,
                            {
                                fallback = u0.createElement(
                                    Text,
                                    {text = "Loading..."}
                                ),
                            }
                        ),
                        u0.createElement(
                            Text,
                            {text = "Updated"}
                        )
                    )
                )

                expect(u3).toHaveYielded({})
                expect(v1).toMatchRenderedOutput("Initial")
                ;(expect(u3)).toFlushAndYield({"Updated"})
                expect(v1).toMatchRenderedOutput("Updated")
            end
        )

        xit(
            "interrupts current render when something suspends with a delay, and a parent received an update after it completed",
            function()
                -- Line: 673
                -- upvalues: u0 (upval), Text (val), u6 (upval), AsyncText (val), u1 (upval), expect (upval), u3 (upval)
                local function App(a1) -- Line: 674; upvalues: u0 (upval), Text (upval), u6 (upval), AsyncText (upval)
                    local shouldSuspend = a1.shouldSuspend
                    local step = a1.step

                    return u0.createElement(
                        u0.Fragment,
                        nil,
                        {
                            u0.createElement(
                                Text,
                                {text = string.format("A%s", step)}
                            ),
                            u0.createElement(
                                u6,
                                {
                                    fallback = u0.createElement(
                                        Text,
                                        {text = "Loading..."}
                                    ),
                                },
                                (function() -- Line: 686; upvalues: shouldSuspend (val), u0 (upval), AsyncText (upval)
                                    if shouldSuspend then
                                        return u0.createElement(
                                            AsyncText,
                                            {text = "Async", ms = 2000}
                                        )
                                    end

                                    return nil
                                end)()
                            ),
                            u0.createElement(
                                Text,
                                {text = string.format("B%s", step)}
                            ),
                            (u0.createElement(
                                Text,
                                {text = string.format("C%s", step)}
                            )),
                        }
                    )
                end

                local v1 = u1.create(
                    nil,
                    {unstable_isConcurrent = true}
                )

                v1.update(
                    u0.createElement(
                        App,
                        {shouldSuspend = false, step = 0}
                    )
                )

                ;(expect(u3)).toFlushAndYield({"A0", "B0", "C0"})
                expect(v1).toMatchRenderedOutput("A0B0C0")

                v1.update(
                    u0.createElement(
                        App,
                        {shouldSuspend = true, step = 1}
                    )
                )

                ;(expect(u3)).toFlushAndYieldThrough({"A1"})

                v1.update(
                    u0.createElement(
                        App,
                        {shouldSuspend = false, step = 2}
                    )
                )

                ;(expect(u3)).toFlushAndYieldThrough({"Suspend! [Async]", "Loading...", "B1"})
                expect(v1).toMatchRenderedOutput("A0B0C0")
                ;(expect(u3)).toFlushAndYield({"A2", "B2", "C2"})
                expect(v1).toMatchRenderedOutput("A2B2C2")
            end
        )

        it(
            "mounts a lazy class component in non-concurrent mode",
            function()
                -- Line: 754
                -- upvalues: jest (upval), Promise (upval), u0 (upval), u3 (upval), Text (val), u1 (upval), u6 (upval)
                -- upvalues: expect (upval)
                jest.useRealTimers()

                local function u3_2(a1) -- Line: 756; upvalues: Promise (upval)
                    return (Promise.delay(0)):andThen(function() -- Line: 759; upvalues: a1 (val)
                        return {default = a1}
                    end)
                end

                local u9 = u0.Component:extend("Class")

                function u9.componentDidMount(a1) -- Line: 765; upvalues: u3 (upval)
                    u3.unstable_yieldValue("Did mount: " .. a1.props.label)
                end

                function u9.componentDidUpdate(a1) -- Line: 768; upvalues: u3 (upval)
                    u3.unstable_yieldValue("Did update: " .. a1.props.label)
                end

                function u9.render(a1) -- Line: 771; upvalues: u0 (upval), Text (upval)
                    return u0.createElement(
                        Text,
                        {text = a1.props.label}
                    )
                end

                local v1 = u0.lazy(function() -- Line: 777; upvalues: u3_2 (val), u9 (val)
                    return u3_2(u9)
                end)
                local v2 = u1.create(
                    u0.createElement(
                        u6,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(
                            v1,
                            {label = "Hi"}
                        )
                    )
                )

                ;(expect(u3)).toHaveYielded({"Loading..."})
                expect(v2).toMatchRenderedOutput("Loading...")
                Promise.delay(0):await()
                ;(expect(u3)).toFlushExpired({"Hi", "Did mount: Hi"})
                expect(v2).toMatchRenderedOutput("Hi")
            end
        )

        it(
            "only captures if `fallback` is defined",
            function()
                -- Line: 807
                -- upvalues: jest (upval), u1 (upval), u0 (upval), u6 (upval), Text (val), AsyncText (val)
                -- upvalues: expect (upval), u3 (upval)
                jest.useFakeTimers()

                local v1 = u1.create(
                    u0.createElement(
                        u6,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(
                            u6,
                            nil,
                            u0.createElement(
                                AsyncText,
                                {text = "Hi", ms = 5000}
                            )
                        )
                    ),
                    {unstable_isConcurrent = true}
                )
                ;(expect(u3)).toFlushAndYield({"Suspend! [Hi]", "Loading..."})
                jest.advanceTimersByTime(1000)
                expect(u3).toHaveYielded({})
                expect(u3).toFlushAndYield({})
                expect(v1).toMatchRenderedOutput("Loading...")
                jest.advanceTimersByTime(5000)
                ;(expect(u3)).toHaveYielded({"Promise resolved [Hi]"})
                ;(expect(u3)).toFlushAndYield({"Hi"})
                expect(v1).toMatchRenderedOutput("Hi")
            end
        )

        it(
            "throws if tree suspends and none of the Suspense ancestors have a fallback",
            function()
                -- Line: 852
                -- upvalues: u1 (upval), u0 (upval), u6 (upval), AsyncText (val), expect (upval), u3 (upval)
                u1.create(
                    u0.createElement(
                        u6,
                        nil,
                        u0.createElement(
                            AsyncText,
                            {text = "Hi", ms = 1000}
                        )
                    ),
                    {unstable_isConcurrent = true}
                )

                expect(u3).toFlushAndThrow("AsyncText suspended while rendering, but no fallback UI was specified.")
                ;(expect(u3)).toHaveYielded({"Suspend! [Hi]", "Suspend! [Hi]"})
            end
        )

        it(
            "updates memoized child of suspense component when context updates (simple memo)",
            function()
                -- Line: 878
                -- upvalues: jest (upval), u0 (upval), u8 (upval), u3 (upval), u6 (upval), Text (val), u1 (upval)
                -- upvalues: expect (upval)
                jest.useFakeTimers()

                local useContext = u0.useContext
                local createContext = u0.createContext
                local useState = u0.useState
                local memo = u0.memo
                local u13 = createContext(nil)
                local u17 = memo(function()
                    -- Line: 885
                    -- upvalues: useContext (val), u13 (val), u8 (upval), u3 (upval)
                    local u2 = useContext(u13)
                    local success, err = pcall(function() -- Line: 887; upvalues: u8 (upval), u2 (val), u3 (upval)
                        u8.read({u2, 1000})
                        u3.unstable_yieldValue(u2)
                    end)

                    if not success then
                        if typeof(err.andThen) ~= "function" then
                            u3.unstable_yieldValue(string.format("Error! [%s]", u2))
                        else
                            u3.unstable_yieldValue(string.format("Suspend! [%s]", u2))
                        end

                        error(err)
                    end

                    return u2
                end)
                local u18 = nil
                local u19 = nil
                local v1 = u1.create(
                    u0.createElement(function()
                        -- Line: 905
                        -- upvalues: u18 (ref), u19 (ref), useState (val), u0 (upval), u13 (val), u6 (upval)
                        -- upvalues: Text (upval), u17 (val)
                        local default, default_2 = useState("default")
                        u19 = default_2

                        return u0.createElement(
                            u13.Provider,
                            {value = default},
                            u0.createElement(
                                u6,
                                {
                                    fallback = u0.createElement(
                                        Text,
                                        {text = "Loading..."}
                                    ),
                                },
                                u0.createElement(u17)
                            )
                        )
                    end),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u3)).toFlushAndYield({"Suspend! [default]", "Loading..."})
                jest.advanceTimersByTime(1000)
                ;(expect(u3)).toHaveYielded({"Promise resolved [default]"})
                ;(expect(u3)).toFlushAndYield({"default"})
                expect(v1).toMatchRenderedOutput("default")

                u1.act(function() -- Line: 936; upvalues: u19 (ref)
                    return u19("new value")
                end)

                ;(expect(u3)).toHaveYielded({"Suspend! [new value]", "Loading..."})
                jest.advanceTimersByTime(1000)
                ;(expect(u3)).toHaveYielded({"Promise resolved [new value]"})
                ;(expect(u3)).toFlushAndYield({"new value"})
                expect(v1).toMatchRenderedOutput("new value")
            end
        )

        it(
            "when updating a timed-out tree, always retries the suspended component",
            function()
                -- Line: 1301
                -- upvalues: jest (upval), u0 (upval), Text (val), u6 (upval), AsyncText (val), u1 (upval)
                -- upvalues: expect (upval), u3 (upval)
                jest.useFakeTimers()

                local u3_2 = nil
                local u9 = u0.Component:extend("Stateful")

                function u9.init(a1) -- Line: 1307
                    a1.state = {step = 1}
                end

                function u9.render(a1) -- Line: 1310; upvalues: u3_2 (ref), u0 (upval), Text (upval)
                    u3_2 = a1
                    return u0.createElement(
                        Text,
                        {text = string.format("Stateful: %s", a1.state.step)}
                    )
                end

                local Fragment = u0.Fragment

                local function App(a1)
                    -- Line: 1320
                    -- upvalues: u0 (upval), u6 (upval), Text (upval), u9 (val), Fragment (val), AsyncText (upval)
                    return u0.createElement(
                        u6,
                        {
                            fallback = u0.createElement(
                                Text,
                                {text = "Loading..."}
                            ),
                        },
                        u0.createElement(u9),
                        u0.createElement(
                            Fragment,
                            nil,
                            u0.createElement(
                                Fragment,
                                nil,
                                u0.createElement(
                                    Fragment,
                                    nil,
                                    u0.createElement(
                                        AsyncText,
                                        {ms = 1000, text = a1.text}
                                    )
                                )
                            )
                        )
                    )
                end

                local v1 = u1.create(
                    u0.createElement(
                        App,
                        {text = "A"}
                    )
                )

                ;(expect(u3)).toHaveYielded({"Stateful: 1", "Suspend! [A]", "Loading..."})
                jest.advanceTimersByTime(1000)
                ;(expect(u3)).toHaveYielded({"Promise resolved [A]"})
                ;(expect(u3)).toFlushExpired({"A"})
                expect(v1).toMatchRenderedOutput("Stateful: 1A")

                v1.update(
                    u0.createElement(
                        App,
                        {text = "B"}
                    )
                )

                ;(expect(u3)).toHaveYielded({"Stateful: 1", "Suspend! [B]", "Loading..."})
                expect(v1).toMatchRenderedOutput("Loading...")
                u3_2:setState({step = 2})
                ;(expect(u3)).toHaveYielded({"Stateful: 2", "Suspend! [B]"})
                expect(v1).toMatchRenderedOutput("Loading...")
                jest.advanceTimersByTime(1000)
                ;(expect(u3)).toHaveYielded({"Promise resolved [B]"})
                ;(expect(u3)).toFlushExpired({"B"})
                expect(v1).toMatchRenderedOutput("Stateful: 2B")
            end
        )

        it(
            "suspends in a class that has componentWillUnmount and is then deleted",
            function()
                -- Line: 1391
                -- upvalues: u0 (upval), u3 (upval), u8 (upval), u6 (upval), Text (val), u1 (upval), expect (upval)
                local u5 = u0.Component:extend("AsyncTextWithUnmount")

                function u5.componentWillUnmount(a1) -- Line: 1393; upvalues: u3 (upval)
                    u3.unstable_yieldValue("will unmount")
                end

                function u5.render(a1) -- Line: 1396; upvalues: u8 (upval), u3 (upval)
                    local text = a1.props.text
                    local ms = a1.props.ms
                    local success, err = pcall(function()
                        -- Line: 1399
                        -- upvalues: u8 (upval), text (val), ms (val), u3 (upval)
                        u8.read({text, ms})
                        u3.unstable_yieldValue(text)

                        return text
                    end)

                    if not success then
                        if typeof(err.andThen) ~= "function" then
                            u3.unstable_yieldValue(string.format("Error! [%s]", text))
                        else
                            u3.unstable_yieldValue(string.format("Suspend! [%s]", text))
                        end

                        error(err)
                    end

                    return err
                end

                local v1 = u1.create(
                    u0.createElement(
                        function(a1) -- Line: 1416; upvalues: u0 (upval), u6 (upval), Text (upval), u5 (val)
                            return u0.createElement(
                                u6,
                                {
                                    fallback = u0.createElement(
                                        Text,
                                        {text = "Loading..."}
                                    ),
                                },
                                u0.createElement(
                                    u5,
                                    {ms = 100, text = a1.text}
                                )
                            )
                        end,
                        {text = "A"}
                    )
                )

                ;(expect(u3)).toHaveYielded({"Suspend! [A]", "Loading..."})

                v1.update(
                    u0.createElement(
                        Text,
                        {text = "B"}
                    )
                )

                ;(expect(u3)).toHaveYielded({"B"})
                expect(v1).toMatchRenderedOutput("B")
            end
        )

        it(
            "suspends in a component that also contains useEffect",
            function()
                -- Line: 1450
                -- upvalues: jest (upval), u0 (upval), u3 (upval), u8 (upval), u6 (upval), Text (val), u1 (upval)
                -- upvalues: expect (upval)
                jest.useFakeTimers()

                local useLayoutEffect = u0.useLayoutEffect

                local function AsyncTextWithEffect(a1)
                    -- Line: 1456
                    -- upvalues: useLayoutEffect (val), u3 (upval), u8 (upval)
                    local text = a1.text
                    local v1 = {text}

                    useLayoutEffect(
                        function() -- Line: 1459; upvalues: u3 (upval), text (val)
                            u3.unstable_yieldValue("Did commit: " .. text)
                        end,
                        v1
                    )

                    local success, err = pcall(function()
                        -- Line: 1463
                        -- upvalues: u8 (upval), a1 (val), u3 (upval), text (val)
                        u8.read({a1.text, a1.ms})
                        u3.unstable_yieldValue(text)

                        return text
                    end)

                    if not success then
                        if typeof(err.andThen) ~= "function" then
                            u3.unstable_yieldValue(string.format("Error! [%s]", text))
                        else
                            u3.unstable_yieldValue(string.format("Suspend! [%s]", text))
                        end

                        error(err)
                    end

                    return err
                end

                u1.create(
                    u0.createElement(
                        function(a1)
                            -- Line: 1480
                            -- upvalues: u0 (upval), u6 (upval), Text (upval), AsyncTextWithEffect (val)
                            return u0.createElement(
                                u6,
                                {
                                    fallback = u0.createElement(
                                        Text,
                                        {text = "Loading..."}
                                    ),
                                },
                                u0.createElement(
                                    AsyncTextWithEffect,
                                    {ms = 100, text = a1.text}
                                )
                            )
                        end,
                        {text = "A"}
                    )
                )

                ;(expect(u3)).toHaveYielded({"Suspend! [A]", "Loading..."})
                jest.advanceTimersByTime(500)
                ;(expect(u3)).toHaveYielded({"Promise resolved [A]"})
                ;(expect(u3)).toFlushExpired({"A", "Did commit: A"})
            end
        )

        it(
            "retries when an update is scheduled on a timed out tree",
            function()
                -- Line: 1514
                -- upvalues: jest (upval), u0 (upval), AsyncText (val), u6 (upval), Text (val), u1 (upval)
                -- upvalues: expect (upval), u3 (upval)
                jest.useFakeTimers()

                local u3_2 = nil
                local u9 = u0.Component:extend("Stateful")

                function u9.init(a1) -- Line: 1521
                    a1.state = {step = 1}
                end

                function u9.render(a1) -- Line: 1525; upvalues: u3_2 (ref), u0 (upval), AsyncText (upval)
                    u3_2 = a1
                    return u0.createElement(
                        AsyncText,
                        {
                            ms = 1000,
                            text = string.format("Step: %s", a1.state.step),
                        }
                    )
                end

                local v1 = u1.create(
                    u0.createElement(function(a1)
                        -- Line: 1534
                        -- upvalues: u0 (upval), u6 (upval), Text (upval), u9 (val)
                        return u0.createElement(
                            u6,
                            {
                                fallback = u0.createElement(
                                    Text,
                                    {text = "Loading..."}
                                ),
                            },
                            u0.createElement(u9)
                        )
                    end),
                    {unstable_isConcurrent = true}
                )

                ;(expect(u3)).toFlushAndYield({"Suspend! [Step: 1]", "Loading..."})
                jest.advanceTimersByTime(1000)
                ;(expect(u3)).toHaveYielded({"Promise resolved [Step: 1]"})
                ;(expect(u3)).toFlushAndYield({"Step: 1"})
                expect(v1).toMatchRenderedOutput("Step: 1")
                u3_2:setState({step = 2})
                ;(expect(u3)).toFlushAndYield({"Suspend! [Step: 2]", "Loading..."})
                jest.advanceTimersByTime(500)
                expect(v1).toMatchRenderedOutput("Loading...")
                u3_2:setState({step = 3})
                ;(expect(u3)).toFlushAndYield({"Suspend! [Step: 3]"})
                expect(v1).toMatchRenderedOutput("Loading...")
                jest.advanceTimersByTime(1000)
                ;(expect(u3)).toHaveYielded({"Promise resolved [Step: 2]", "Promise resolved [Step: 3]"})
                ;(expect(u3)).toFlushAndYield({"Step: 3"})
                expect(v1).toMatchRenderedOutput("Step: 3")
            end
        )

        it(
            "should call onInteractionScheduledWorkCompleted after suspending",
            function()
                -- Line: 1884
                -- upvalues: jest (upval), jest_2 (upval), u4 (upval), u0 (upval), Text (val), AsyncText (val)
                -- upvalues: u1 (upval), expect (upval), u3 (upval)
                jest.useFakeTimers()

                local u3_2 = 0
                local __G = _G
                __G.performance = {
                    now = function() -- Line: 1891; upvalues: u3_2 (ref)
                        u3_2 = u3_2 + 1
                        return u3_2
                    end,
                    mark = function() -- Line: 1895
                    end,
                }
                local v1 = {
                    onInteractionScheduledWorkCompleted = jest_2.fn(),
                    onInteractionTraced = jest_2.fn(),
                    onWorkCanceled = jest_2.fn(),
                    onWorkScheduled = jest_2.fn(),
                    onWorkStarted = jest_2.fn(),
                    onWorkStopped = jest_2.fn(),
                }

                u4.unstable_subscribe(v1)

                u4.unstable_trace(
                    "test",
                    _G.performance.now(),
                    function()
                        -- Line: 1907
                        -- upvalues: u0 (upval), Text (upval), AsyncText (upval), u1 (upval), expect (upval), u3 (upval)
                        -- upvalues: jest (upval)
                        u1.create().update(
                            u0.createElement(function()
                                -- Line: 1908
                                -- upvalues: u0 (upval), Text (upval), AsyncText (upval)
                                return u0.createElement(
                                    u0.Suspense,
                                    {
                                        fallback = u0.createElement(
                                            Text,
                                            {text = "Loading..."}
                                        ),
                                    },
                                    u0.createElement(
                                        AsyncText,
                                        {text = "A", ms = 1000}
                                    ),
                                    u0.createElement(
                                        AsyncText,
                                        {text = "B", ms = 2000}
                                    ),
                                    u0.createElement(
                                        AsyncText,
                                        {text = "C", ms = 3000}
                                    )
                                )
                            end)
                        )

                        ;(expect(u3)).toHaveYielded({"Suspend! [A]", "Suspend! [B]", "Suspend! [C]", "Loading..."})
                        jest.advanceTimersByTime(1000)
                        ;(expect(u3)).toHaveYielded({"Promise resolved [A]"})
                        ;(expect(u3)).toFlushExpired({"A", "Suspend! [B]", "Suspend! [C]"})
                        jest.advanceTimersByTime(1000)
                        ;(expect(u3)).toHaveYielded({"Promise resolved [B]"})
                        ;(expect(u3)).toFlushExpired({"B", "Suspend! [C]"})
                        jest.advanceTimersByTime(1000)
                        ;(expect(u3)).toHaveYielded({"Promise resolved [C]"})
                        ;(expect(u3)).toFlushAndYield({"C"})
                    end
                )

                expect(v1.onInteractionScheduledWorkCompleted).toHaveBeenCalledTimes(1)
            end
        )
    end
)