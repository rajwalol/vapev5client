-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactHooks-internal.spec"]
-- Decompile time: 275.13 ms

local u0 = nil
local u1 = nil
local u2 = nil
local u3 = nil
local u4 = nil
local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local jest = JestGlobals.jest
local it = JestGlobals.it
local xit = JestGlobals.xit
local describe = JestGlobals.describe

describe(
    "ReactHooks",
    function()
        -- Line: 27
        -- upvalues: Parent (val), beforeEach (val), jest (val), u1 (ref), u0 (ref), u2 (ref), u3 (ref), u4 (ref)
        -- upvalues: ReactGlobals (val), it (val), expect (val), xit (val), describe (val)
        local Promise = require(Parent.Promise)
        local LuauPolyfill = require(Parent.LuauPolyfill)
        local Array = LuauPolyfill.Array
        local Error = LuauPolyfill.Error

        beforeEach(function()
            -- Line: 35
            -- upvalues: jest (upval), u1 (upval), Parent (upval), u0 (upval), u2 (upval), u3 (upval), u4 (upval)
            jest.resetModules()

            u1 = require(Parent.Shared).ReactFeatureFlags
            u0 = require(Parent.React)
            u2 = require(Parent.Dev.ReactTestRenderer)
            u3 = require(Parent.Scheduler)
            u4 = u2.unstable_concurrentAct
        end)

        if ReactGlobals.__DEV__ then
            it(
                "useDebugValue throws when used in a class component",
                function() -- Line: 45; upvalues: u0 (upval), expect (upval), u2 (upval)
                    local u5 = u0.Component:extend("Example")

                    function u5.render(a1) -- Line: 48; upvalues: u0 (upval)
                        u0.useDebugValue("abc")
                        return nil
                    end

                    expect(function() -- Line: 54; upvalues: u2 (upval), u0 (upval), u5 (val)
                        u2.create(u0.createElement(u5))
                    end).toThrow("Invalid hook call. Hooks can only be called inside of the body of a function component. This could happen for one of the following reasons:\n1. You might have mismatching versions of React and the renderer (such as React DOM)\n2. You might be breaking the Rules of Hooks\n3. You might have more than one copy of React in the same app\nSee https://reactjs.org/link/invalid-hook-call for tips about how to debug and fix this problem.")
                end
            )
        end

        it(
            "bails out in the render phase if all of the state is the same",
            function() -- Line: 66; upvalues: u0 (upval), u3 (upval), u2 (upval), expect (upval), u4 (upval)
                local useState = u0.useState
                local useLayoutEffect = u0.useLayoutEffect

                local function Child(a1) -- Line: 68; upvalues: u3 (upval)
                    local text = a1.text
                    u3.unstable_yieldValue("Child: " .. tostring(text))

                    return text
                end

                local u5 = nil
                local u6 = nil
                local v1 = u2.create(
                    nil,
                    {unstable_isConcurrent = true}
                )

                v1.update(
                    u0.createElement(function()
                        -- Line: 75
                        -- upvalues: useState (val), u5 (ref), u6 (ref), u3 (upval), useLayoutEffect (val), u0 (upval)
                        -- upvalues: Child (val)
                        local v1, v2 = useState(0)
                        u5 = v2
                        local v3, v4 = useState(0)
                        u6 = v4
                        local u16 = string.format("%s, %s", tostring(v1), (tostring(v3)))

                        u3.unstable_yieldValue(string.format("Parent: %s", u16))

                        useLayoutEffect(function() -- Line: 82; upvalues: u3 (upval), u16 (val)
                            u3.unstable_yieldValue(string.format("Effect: %s", u16))
                        end)

                        return u0.createElement(
                            Child,
                            {text = u16}
                        )
                    end)
                )

                ;(expect(u3)).toFlushAndYield({"Parent: 0, 0", "Child: 0, 0", "Effect: 0, 0"})
                expect(v1).toMatchRenderedOutput("0, 0")

                u4(function() -- Line: 96; upvalues: u5 (ref), u6 (ref)
                    u5(1)
                    u6(1)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1, 1", "Child: 1, 1", "Effect: 1, 1"})

                u4(function() -- Line: 105; upvalues: u5 (ref)
                    return u5(1)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1, 1"})

                u4(function() -- Line: 109; upvalues: u5 (ref), u6 (ref)
                    u5(1)
                    u6(2)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1, 2", "Child: 1, 2", "Effect: 1, 2"})

                u4(function() -- Line: 118; upvalues: u5 (ref), u6 (ref)
                    u5(9)
                    u6(3)
                    u5(4)
                    u6(7)
                    u5(1)
                    u6(2)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1, 2"})

                u4(function() -- Line: 127; upvalues: u5 (ref), u6 (ref)
                    u5(-0)
                    u6((0 / 0))
                end)

                ;(expect(u3)).toHaveYielded({"Parent: -0, nan", "Child: -0, nan", "Effect: -0, nan"})

                u4(function() -- Line: 137; upvalues: u5 (ref), u6 (ref)
                    u5(-0)
                    u6((0 / 0))
                    u6((1 / 0))
                    u6((0 / 0))
                end)

                ;(expect(u3)).toHaveYielded({"Parent: -0, nan"})

                u4(function() -- Line: 145; upvalues: u5 (ref)
                    u5(0)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 0, nan", "Child: 0, nan", "Effect: 0, nan"})
            end
        )

        it(
            "bails out in render phase if all the state is the same and props bail out with memo",
            function() -- Line: 157; upvalues: u0 (upval), u3 (upval), u2 (upval), expect (upval), u4 (upval)
                local useState = u0.useState
                local memo = u0.memo

                local function Child(a1) -- Line: 159; upvalues: u3 (upval)
                    local text = a1.text
                    u3.unstable_yieldValue("Child: " .. tostring(text))

                    return text
                end

                local u5 = nil
                local u6 = nil
                local u10 = memo(function(a1)
                    -- Line: 166
                    -- upvalues: useState (val), u5 (ref), u6 (ref), u3 (upval), u0 (upval), Child (val)
                    local theme = a1.theme
                    local v1, v2 = useState(0)
                    u5 = v2
                    local v3, v4 = useState(0)
                    u6 = v4
                    v4 = string.format("%s, %s (%s)", tostring(v1), tostring(v3), theme)

                    u3.unstable_yieldValue(string.format("Parent: %s", v4))

                    return u0.createElement(
                        Child,
                        {text = v4}
                    )
                end)
                local u16 = u2.create(
                    nil,
                    {unstable_isConcurrent = true}
                )

                u16.update(
                    u0.createElement(
                        u10,
                        {theme = "light"}
                    )
                )

                ;(expect(u3)).toFlushAndYield({"Parent: 0, 0 (light)", "Child: 0, 0 (light)"})
                expect(u16).toMatchRenderedOutput("0, 0 (light)")

                u4(function() -- Line: 190; upvalues: u5 (ref), u6 (ref)
                    u5(1)
                    u6(1)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1, 1 (light)", "Child: 1, 1 (light)"})

                u4(function() -- Line: 198; upvalues: u5 (ref)
                    return u5(1)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1, 1 (light)"})

                u4(function() -- Line: 202; upvalues: u5 (ref), u6 (ref)
                    u5(1)
                    u6(2)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1, 2 (light)", "Child: 1, 2 (light)"})

                u4(function() -- Line: 210; upvalues: u5 (ref), u6 (ref), u16 (val), u0 (upval), u10 (val)
                    u5(1)
                    u6(2)

                    u16.update(
                        u0.createElement(
                            u10,
                            {theme = "dark"}
                        )
                    )
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1, 2 (dark)", "Child: 1, 2 (dark)"})

                u4(function() -- Line: 219; upvalues: u5 (ref), u6 (ref), u16 (val), u0 (upval), u10 (val)
                    u5(1)
                    u6(2)

                    u16.update(
                        u0.createElement(
                            u10,
                            {theme = "dark"}
                        )
                    )
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1, 2 (dark)"})
            end
        )

        it(
            "warns about setState second argument",
            function()
                -- Line: 227
                -- upvalues: u0 (upval), u3 (upval), u2 (upval), expect (upval), u4 (upval), Error (val)
                local useState = u0.useState
                local u2_2 = nil
                local v1 = u2.create(
                    nil,
                    {unstable_isConcurrent = true}
                )

                v1.update(
                    u0.createElement(function() -- Line: 230; upvalues: useState (val), u2_2 (ref), u3 (upval)
                        local v1, v2 = useState(0)
                        u2_2 = v2

                        u3.unstable_yieldValue(string.format("Count: %s", (tostring(v1))))

                        return v1
                    end)
                )

                ;(expect(u3)).toFlushAndYield({"Count: 0"})
                expect(v1).toMatchRenderedOutput("0")

                expect(function() -- Line: 240; upvalues: u4 (upval), u2_2 (ref), Error (upval)
                    u4(function() -- Line: 241; upvalues: u2_2 (upval), Error (upval)
                        return u2_2(
                            1,
                            function() -- Line: 243; upvalues: Error (upval)
                                error(Error.new("Expected to ignore the callback."))
                            end
                        )
                    end)
                end).toErrorDev(
                    "State updates from the useState() and useReducer() Hooks don't support the second callback argument. To execute a side effect after rendering, declare it in the component body with useEffect().",
                    {withoutStack = true}
                )

                ;(expect(u3)).toHaveYielded({"Count: 1"})
                expect(v1).toMatchRenderedOutput("1")
            end
        )

        it(
            "warns about dispatch second argument",
            function()
                -- Line: 258
                -- upvalues: u0 (upval), u3 (upval), u2 (upval), expect (upval), u4 (upval), Error (val)
                local useReducer = u0.useReducer
                local u2_2 = nil
                local v1 = u2.create(
                    nil,
                    {unstable_isConcurrent = true}
                )

                v1.update(
                    u0.createElement(function() -- Line: 261; upvalues: useReducer (val), u2_2 (ref), u3 (upval)
                        local v1, v2 = useReducer(
                            function(a1, a2) -- Line: 262
                                return a2
                            end,
                            0
                        )
                        u2_2 = v2

                        u3.unstable_yieldValue(string.format("Count: %s", v1))

                        return v1
                    end)
                )

                ;(expect(u3)).toFlushAndYield({"Count: 0"})
                expect(v1).toMatchRenderedOutput("0")

                expect(function() -- Line: 273; upvalues: u4 (upval), u2_2 (ref), Error (upval)
                    u4(function() -- Line: 274; upvalues: u2_2 (upval), Error (upval)
                        return u2_2(
                            1,
                            function() -- Line: 276; upvalues: Error (upval)
                                error(Error.new("Expected to ignore the callback."))
                            end
                        )
                    end)
                end).toErrorDev(
                    "State updates from the useState() and useReducer() Hooks don't support the second callback argument. To execute a side effect after rendering, declare it in the component body with useEffect().",
                    {withoutStack = true}
                )

                ;(expect(u3)).toHaveYielded({"Count: 1"})
                expect(v1).toMatchRenderedOutput("1")
            end
        )

        it(
            "never bails out if context has changed",
            function() -- Line: 290; upvalues: u0 (upval), u3 (upval), u2 (upval), u4 (upval), expect (upval)
                local useState = u0.useState
                local useLayoutEffect = u0.useLayoutEffect
                local useContext = u0.useContext
                local light = u0.createContext("light")
                local u10 = nil

                local function ThemeProvider(a1)
                    -- Line: 295
                    -- upvalues: useState (val), u3 (upval), u10 (ref), u0 (upval), light (val)
                    local children = a1.children
                    local light_2, light_3 = useState("light")

                    u3.unstable_yieldValue("Theme: " .. tostring(light_2))

                    u10 = light_3

                    return u0.createElement(
                        light.Provider,
                        {value = light_2},
                        children
                    )
                end

                local function Child(a1) -- Line: 302; upvalues: u3 (upval)
                    local text = a1.text
                    u3.unstable_yieldValue("Child: " .. tostring(text))

                    return text
                end

                local u13 = nil

                local function Parent()
                    -- Line: 308
                    -- upvalues: useState (val), u13 (ref), useContext (val), light (val), u3 (upval)
                    -- upvalues: useLayoutEffect (val), u0 (upval), Child (val)
                    local v1, v2 = useState(0)
                    u13 = v2
                    local u11 = string.format("%d (%s)", v1, (useContext(light)))

                    u3.unstable_yieldValue(string.format("Parent: %s", u11))

                    useLayoutEffect(function() -- Line: 314; upvalues: u3 (upval), u11 (val)
                        u3.unstable_yieldValue(string.format("Effect: %s", u11))
                    end)

                    return u0.createElement(
                        Child,
                        {text = u11}
                    )
                end

                local u19 = u2.create(
                    nil,
                    {unstable_isConcurrent = true}
                )

                u4(function() -- Line: 320; upvalues: u19 (val), u0 (upval), ThemeProvider (val), Parent (val)
                    u19.update(u0.createElement(ThemeProvider, nil, u0.createElement(Parent)))
                end)

                ;(expect(u3)).toHaveYielded({"Theme: light", "Parent: 0 (light)", "Child: 0 (light)", "Effect: 0 (light)"})
                expect(u19).toMatchRenderedOutput("0 (light)")
                u10("light")
                expect(u3).toFlushAndYield({})
                expect(u19).toMatchRenderedOutput("0 (light)")

                u4(function() -- Line: 335; upvalues: u13 (ref)
                    return u13(1)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1 (light)", "Child: 1 (light)", "Effect: 1 (light)"})
                expect(u19).toMatchRenderedOutput("1 (light)")

                u4(function() -- Line: 344; upvalues: u13 (ref)
                    return u13(1)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1 (light)"})
                expect(u19).toMatchRenderedOutput("1 (light)")

                u4(function() -- Line: 349; upvalues: u13 (ref), u10 (ref)
                    u13(1)
                    u10("dark")
                end)

                ;(expect(u3)).toHaveYielded({"Theme: dark", "Parent: 1 (dark)", "Child: 1 (dark)", "Effect: 1 (dark)"})
                expect(u19).toMatchRenderedOutput("1 (dark)")
            end
        )

        it(
            "can bail out without calling render phase (as an optimization) if queue is known to be empty",
            function() -- Line: 363; upvalues: u0 (upval), u3 (upval), u2 (upval), expect (upval), u4 (upval)
                local useState = u0.useState
                local useLayoutEffect = u0.useLayoutEffect

                local function Child(a1) -- Line: 365; upvalues: u3 (upval)
                    local text = a1.text
                    u3.unstable_yieldValue("Child: " .. tostring(text))

                    return text
                end

                local u5 = nil
                local v1 = u2.create(
                    nil,
                    {unstable_isConcurrent = true}
                )

                v1.update(
                    u0.createElement(function()
                        -- Line: 371
                        -- upvalues: useState (val), u5 (ref), u3 (upval), useLayoutEffect (val), u0 (upval)
                        -- upvalues: Child (val)
                        local u2, v1 = useState(0)
                        u5 = v1

                        u3.unstable_yieldValue("Parent: " .. tostring(u2))

                        useLayoutEffect(function() -- Line: 375; upvalues: u3 (upval), u2 (val)
                            u3.unstable_yieldValue("Effect: " .. tostring(u2))
                        end)

                        return u0.createElement(
                            Child,
                            {text = u2}
                        )
                    end)
                )

                ;(expect(u3)).toFlushAndYield({"Parent: 0", "Child: 0", "Effect: 0"})
                expect(v1).toMatchRenderedOutput("0")

                u4(function() -- Line: 388; upvalues: u5 (ref)
                    return u5(1)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1", "Child: 1", "Effect: 1"})
                expect(v1).toMatchRenderedOutput("1")

                u4(function() -- Line: 397; upvalues: u5 (ref)
                    return u5(1)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 1"})
                expect(v1).toMatchRenderedOutput("1")

                u4(function() -- Line: 402; upvalues: u5 (ref)
                    return u5(1)
                end)

                expect(u3).toFlushAndYield({})
                expect(v1).toMatchRenderedOutput("1")

                u4(function() -- Line: 407; upvalues: u5 (ref)
                    return u5(2)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 2", "Child: 2", "Effect: 2"})
                expect(v1).toMatchRenderedOutput("2")

                u4(function() -- Line: 416; upvalues: u5 (ref)
                    u5(0)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 0", "Child: 0", "Effect: 0"})
                expect(v1).toMatchRenderedOutput("0")

                u4(function() -- Line: 425; upvalues: u5 (ref)
                    u5(0)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: 0"})
                expect(v1).toMatchRenderedOutput("0")

                u4(function() -- Line: 430; upvalues: u5 (ref)
                    u5(0)
                end)

                expect(u3).toFlushAndYield({})
                expect(v1).toMatchRenderedOutput("0")

                u4(function() -- Line: 435; upvalues: u5 (ref)
                    u5(-0)
                end)

                ;(expect(u3)).toHaveYielded({"Parent: -0", "Child: -0", "Effect: -0"})
                expect(v1).toMatchRenderedOutput("-0")
            end
        )

        it(
            "bails out multiple times in a row without entering render phase",
            function() -- Line: 447; upvalues: u0 (upval), u3 (upval), u2 (upval), expect (upval)
                local useState = u0.useState

                local function Child(a1) -- Line: 449; upvalues: u3 (upval)
                    local text = a1.text
                    u3.unstable_yieldValue("Child: " .. tostring(text))

                    return text
                end

                local u3_2 = nil
                local v1 = u2.create(
                    nil,
                    {unstable_isConcurrent = true}
                )

                v1.update(
                    u0.createElement(function()
                        -- Line: 455
                        -- upvalues: useState (val), u3_2 (ref), u3 (upval), u0 (upval), Child (val)
                        local v1, v2 = useState(0)
                        u3_2 = v2

                        u3.unstable_yieldValue("Parent: " .. tostring(v1))

                        return u0.createElement(
                            Child,
                            {text = v1}
                        )
                    end)
                )

                ;(expect(u3)).toFlushAndYield({"Parent: 0", "Child: 0"})
                expect(v1).toMatchRenderedOutput("0")

                local function update(a1) -- Line: 465; upvalues: u3_2 (ref), u3 (upval)
                    u3_2(function(a1_2) -- Line: 466; upvalues: u3 (upval), a1 (val)
                        u3.unstable_yieldValue(string.format("Compute state (%s -> %s)", tostring(a1_2), (tostring(a1))))
                        return a1
                    end)
                end

                u2.unstable_batchedUpdates(function() -- Line: 477; upvalues: u3_2 (ref), u3 (upval)
                    local v1 = u3_2
                    local u1 = 0

                    v1(function(a1) -- Line: 466; upvalues: u3 (upval), u1 (val)
                        u3.unstable_yieldValue(string.format("Compute state (%s -> %s)", tostring(a1), (tostring(u1))))
                        return u1
                    end)

                    v1 = u3_2
                    local u5 = 0

                    v1(function(a1) -- Line: 466; upvalues: u3 (upval), u5 (val)
                        u3.unstable_yieldValue(string.format("Compute state (%s -> %s)", tostring(a1), (tostring(u5))))
                        return u5
                    end)

                    v1 = u3_2
                    local u9 = 0

                    v1(function(a1) -- Line: 466; upvalues: u3 (upval), u9 (val)
                        u3.unstable_yieldValue(string.format("Compute state (%s -> %s)", tostring(a1), (tostring(u9))))
                        return u9
                    end)

                    v1 = u3_2
                    local u13 = 1

                    v1(function(a1) -- Line: 466; upvalues: u3 (upval), u13 (val)
                        u3.unstable_yieldValue(string.format("Compute state (%s -> %s)", tostring(a1), (tostring(u13))))
                        return u13
                    end)

                    v1 = u3_2
                    local u17 = 2

                    v1(function(a1) -- Line: 466; upvalues: u3 (upval), u17 (val)
                        u3.unstable_yieldValue(string.format("Compute state (%s -> %s)", tostring(a1), (tostring(u17))))
                        return u17
                    end)

                    v1 = u3_2
                    local u21 = 3

                    v1(function(a1) -- Line: 466; upvalues: u3 (upval), u21 (val)
                        u3.unstable_yieldValue(string.format("Compute state (%s -> %s)", tostring(a1), (tostring(u21))))
                        return u21
                    end)
                end)

                ;(expect(u3)).toHaveYielded({
                    "Compute state (0 -> 0)",
                    "Compute state (0 -> 0)",
                    "Compute state (0 -> 0)",
                    "Compute state (0 -> 1)",
                })

                ;(expect(u3)).toFlushAndYield({"Compute state (1 -> 2)", "Compute state (2 -> 3)", "Parent: 3", "Child: 3"})
                expect(v1).toMatchRenderedOutput("3")
            end
        )

        it(
            "can rebase on top of a previously skipped update",
            function() -- Line: 499; upvalues: u0 (upval), u3 (upval), u2 (upval), expect (upval)
                local useState = u0.useState

                local function Child(a1) -- Line: 501; upvalues: u3 (upval)
                    local text = a1.text
                    u3.unstable_yieldValue("Child: " .. tostring(text))

                    return text
                end

                local u3_2 = nil
                local v1 = u2.create(
                    nil,
                    {unstable_isConcurrent = true}
                )

                v1.update(
                    u0.createElement(function()
                        -- Line: 507
                        -- upvalues: useState (val), u3_2 (ref), u3 (upval), u0 (upval), Child (val)
                        local v1, v2 = useState(1)
                        u3_2 = v2

                        u3.unstable_yieldValue("Parent: " .. tostring(v1))

                        return u0.createElement(
                            Child,
                            {text = v1}
                        )
                    end)
                )

                ;(expect(u3)).toFlushAndYield({"Parent: 1", "Child: 1"})
                expect(v1).toMatchRenderedOutput("1")

                local function update(a1) -- Line: 517; upvalues: u3_2 (ref), u3 (upval)
                    u3_2(function(a1_2) -- Line: 518; upvalues: a1 (val), u3 (upval)
                        local v1 = a1(a1_2)
                        u3.unstable_yieldValue(string.format("Compute state (%s -> %s)", tostring(a1_2), (tostring(v1))))

                        return v1
                    end)
                end

                u2.unstable_batchedUpdates(function() -- Line: 530; upvalues: update (val)
                    return update(function(a1) -- Line: 531
                        return a1 * 100
                    end)
                end)

                ;(expect(u3)).toHaveYielded({"Compute state (1 -> 100)"})

                v1.unstable_flushSync(function() -- Line: 536; upvalues: u3_2 (ref), u3 (upval)
                    local function u0(a1) -- Line: 537
                        return a1 + 5
                    end

                    u3_2(function(a1) -- Line: 518; upvalues: u0 (val), u3 (upval)
                        local v1 = u0(a1)
                        u3.unstable_yieldValue(string.format("Compute state (%s -> %s)", tostring(a1), (tostring(v1))))

                        return v1
                    end)
                end)

                ;(expect(u3)).toHaveYielded({"Compute state (1 -> 6)", "Parent: 6", "Child: 6"})
                expect(v1).toMatchRenderedOutput("6")
                ;(expect(u3)).toFlushAndYield({"Compute state (100 -> 105)", "Parent: 105", "Child: 105"})
                expect(v1).toMatchRenderedOutput("105")
            end
        )

        xit(
            "warns about variable number of dependencies",
            function() -- Line: 558; upvalues: u0 (upval), u3 (upval), Array (val), u2 (upval), expect (upval)
                local useLayoutEffect = u0.useLayoutEffect

                local function App(a1) -- Line: 560; upvalues: useLayoutEffect (val), u3 (upval), Array (upval)
                    useLayoutEffect(
                        function() -- Line: 561; upvalues: u3 (upval), Array (upval), a1 (val)
                            u3.unstable_yieldValue("Did commit: " .. tostring((Array.join(a1.dependencies, ", "))))
                        end,
                        a1.dependencies
                    )
                    return a1.dependencies
                end

                local u12 = u2.create(
                    u0.createElement(
                        App,
                        {dependencies = {"A"}}
                    )
                )

                ;(expect(u3)).toHaveYielded({"Did commit: A"})

                ;(expect(function() -- Line: 571; upvalues: u12 (val), u0 (upval), App (val)
                    u12.update(
                        u0.createElement(
                            App,
                            {dependencies = {"A", "B"}}
                        )
                    )
                end)).toErrorDev({
                    "Warning: The final argument passed to useLayoutEffect changed size between renders. The order and size of this array must remain constant.\n\nPrevious: [\"A\"]\nIncoming: [\"A\", \"B\"]\n",
                })
            end
        )

        it(
            "warns if switching from dependencies to no dependencies",
            function() -- Line: 582; upvalues: u0 (upval), u3 (upval), u2 (upval), expect (upval)
                local useMemo = u0.useMemo

                local function App(a1) -- Line: 584; upvalues: useMemo (val), u3 (upval)
                    local text = a1.text
                    return (useMemo(
                        function() -- Line: 587; upvalues: u3 (upval), text (val)
                            u3.unstable_yieldValue("Compute")
                            return string.upper(text)
                        end,
                        if not a1.hasDeps then {text} else nil
                    ))
                end

                local u6 = u2.create(nil)

                u6.update(
                    u0.createElement(
                        App,
                        {text = "Hello", hasDeps = true}
                    )
                )

                ;(expect(u3)).toHaveYielded({"Compute"})
                expect(u6).toMatchRenderedOutput("HELLO")

                ;(expect(function() -- Line: 607; upvalues: u6 (val), u0 (upval), App (val)
                    u6.update(
                        u0.createElement(
                            App,
                            {text = "Hello", hasDeps = false}
                        )
                    )
                end)).toErrorDev({
                    "Warning: useMemo received a final argument during this render, but not during the previous render. Even though the final argument is optional, its type cannot change between renders.",
                })
            end
        )

        it(
            "warns if deps is not an array",
            function() -- Line: 615; upvalues: u0 (upval), expect (upval), u4 (upval), u2 (upval)
                local useEffect = u0.useEffect
                local useLayoutEffect = u0.useLayoutEffect
                local useMemo = u0.useMemo
                local useCallback = u0.useCallback

                local function App(a1)
                    -- Line: 618
                    -- upvalues: useEffect (val), useLayoutEffect (val), useMemo (val), useCallback (val)
                    useEffect(
                        function() -- Line: 619
                        end,
                        a1.deps
                    )

                    useLayoutEffect(
                        function() -- Line: 620
                        end,
                        a1.deps
                    )

                    useMemo(
                        function() -- Line: 622
                            return nil
                        end,
                        a1.deps
                    )

                    useCallback(
                        function() -- Line: 625
                        end,
                        a1.deps
                    )

                    return nil
                end

                ;(expect(function() -- Line: 628; upvalues: u4 (upval), u2 (upval), u0 (upval), App (val)
                    u4(function() -- Line: 629; upvalues: u2 (upval), u0 (upval), App (upval)
                        u2.create(
                            u0.createElement(
                                App,
                                {deps = "hello"}
                            )
                        )
                    end)
                end)).toErrorDev({
                    "Warning: useEffect received a final argument that is not an array (instead, received `string`). When specified, the final argument must be an array.",
                    "Warning: useLayoutEffect received a final argument that is not an array (instead, received `string`). When specified, the final argument must be an array.",
                    "Warning: useMemo received a final argument that is not an array (instead, received `string`). When specified, the final argument must be an array.",
                    "Warning: useCallback received a final argument that is not an array (instead, received `string`). When specified, the final argument must be an array.",
                })

                ;(expect(function() -- Line: 645; upvalues: u4 (upval), u2 (upval), u0 (upval), App (val)
                    u4(function() -- Line: 646; upvalues: u2 (upval), u0 (upval), App (upval)
                        u2.create(
                            u0.createElement(
                                App,
                                {deps = 100500}
                            )
                        )
                    end)
                end)).toErrorDev({
                    "Warning: useEffect received a final argument that is not an array (instead, received `number`). When specified, the final argument must be an array.",
                    "Warning: useLayoutEffect received a final argument that is not an array (instead, received `number`). When specified, the final argument must be an array.",
                    "Warning: useMemo received a final argument that is not an array (instead, received `number`). When specified, the final argument must be an array.",
                    "Warning: useCallback received a final argument that is not an array (instead, received `number`). When specified, the final argument must be an array.",
                })

                ;(expect(function() -- Line: 662; upvalues: u4 (upval), u2 (upval), u0 (upval), App (val)
                    u4(function() -- Line: 663; upvalues: u2 (upval), u0 (upval), App (upval)
                        u2.create(
                            u0.createElement(
                                App,
                                {deps = {notempty = true}}
                            )
                        )
                    end)
                end)).toErrorDev({
                    "Warning: useEffect received a final argument that is not an array (instead, received `table`). When specified, the final argument must be an array.",
                    "Warning: useLayoutEffect received a final argument that is not an array (instead, received `table`). When specified, the final argument must be an array.",
                    "Warning: useMemo received a final argument that is not an array (instead, received `table`). When specified, the final argument must be an array.",
                    "Warning: useCallback received a final argument that is not an array (instead, received `table`). When specified, the final argument must be an array.",
                })

                u4(function() -- Line: 681; upvalues: u2 (upval), u0 (upval), App (val)
                    u2.create(
                        u0.createElement(
                            App,
                            {deps = {}}
                        )
                    )

                    u2.create(
                        u0.createElement(
                            App,
                            {}
                        )
                    )

                    u2.create(
                        u0.createElement(
                            App,
                            {}
                        )
                    )
                end)
            end
        )

        it(
            "does not warn for sparse dep arrays",
            function() -- Line: 688; upvalues: u0 (upval), expect (upval), u4 (upval), u2 (upval)
                local useEffect = u0.useEffect
                local useLayoutEffect = u0.useLayoutEffect
                local useMemo = u0.useMemo
                local useCallback = u0.useCallback

                local function App(a1)
                    -- Line: 691
                    -- upvalues: useEffect (val), useLayoutEffect (val), useMemo (val), useCallback (val)
                    useEffect(
                        function() -- Line: 692
                        end,
                        a1.deps
                    )

                    useLayoutEffect(
                        function() -- Line: 693
                        end,
                        a1.deps
                    )

                    useMemo(
                        function() -- Line: 695
                            return nil
                        end,
                        a1.deps
                    )

                    useCallback(
                        function() -- Line: 698
                        end,
                        a1.deps
                    )

                    return nil
                end

                expect(function() -- Line: 701; upvalues: u4 (upval), u2 (upval), u0 (upval), App (val)
                    u4(function() -- Line: 702; upvalues: u2 (upval), u0 (upval), App (upval)
                        u2.create(
                            u0.createElement(
                                App,
                                {deps = {nil, "world", "!"}}
                            )
                        )
                    end)
                end).toErrorDev({})

                expect(function() -- Line: 708; upvalues: u4 (upval), u2 (upval), u0 (upval), App (val)
                    u4(function() -- Line: 709; upvalues: u2 (upval), u0 (upval), App (upval)
                        u2.create(
                            u0.createElement(
                                App,
                                {deps = {"hello", "world", "!"}}
                            )
                        )
                    end)
                end).toErrorDev({})

                expect(function() -- Line: 718; upvalues: u4 (upval), u2 (upval), u0 (upval), App (val)
                    u4(function() -- Line: 719; upvalues: u2 (upval), u0 (upval), App (upval)
                        u2.create(
                            u0.createElement(
                                App,
                                {deps = {"hello", nil, "!"}}
                            )
                        )
                    end)
                end).toErrorDev({})
            end
        )

        xit(
            "warns if deps is not an array for useImperativeHandle",
            function() -- Line: 728; upvalues: u0 (upval), expect (upval), u2 (upval)
                local useImperativeHandle = u0.useImperativeHandle
                local u5 = u0.forwardRef(function(a1, a2)
                    -- Line: 730
                    -- upvalues: useImperativeHandle (val)
                    -- types: a1: table
                    useImperativeHandle(
                        a2,
                        function() -- Line: 731
                            return nil
                        end,
                        a1.deps
                    )
                    return nil
                end)

                ;(expect(function() -- Line: 736; upvalues: u2 (upval), u0 (upval), u5 (val)
                    u2.create(
                        u0.createElement(
                            u5,
                            {deps = "hello"}
                        )
                    )
                end)).toErrorDev(
                    {
                        "Warning: useImperativeHandle received a final argument that is not an array (instead, received `string`). When specified, the final argument must be an array.",
                    },
                    {withoutStack = true}
                )

                u2.create(
                    u0.createElement(
                        u5,
                        {deps = {}}
                    )
                )

                u2.create(
                    u0.createElement(
                        u5,
                        {}
                    )
                )

                u2.create(
                    u0.createElement(
                        u5,
                        {}
                    )
                )
            end
        )

        it(
            "does not forget render phase useState updates inside an effect",
            function() -- Line: 746; upvalues: u0 (upval), u2 (upval), u4 (upval), expect (upval)
                local useState = u0.useState
                local useEffect = u0.useEffect

                local function Counter() -- Line: 748; upvalues: useState (val), useEffect (val)
                    local v1, u3 = useState(0)

                    if v1 == 0 then
                        u3(function(a1) -- Line: 751
                            return a1 + 1
                        end)

                        u3(function(a1) -- Line: 754
                            return a1 + 1
                        end)
                    end

                    useEffect(
                        function() -- Line: 758; upvalues: u3 (val)
                            u3(function(a1) -- Line: 759
                                return a1 + 1
                            end)

                            u3(function(a1) -- Line: 762
                                return a1 + 1
                            end)
                        end,
                        {}
                    )

                    return v1
                end

                local u8 = u2.create(nil)

                u4(function() -- Line: 769; upvalues: u8 (val), u0 (upval), Counter (val)
                    u8.update(u0.createElement(Counter))
                end)

                expect(u8).toMatchRenderedOutput("4")
            end
        )

        it(
            "does not forget render phase useReducer updates inside an effect with hoisted reducer",
            function() -- Line: 776; upvalues: u0 (upval), u2 (upval), u4 (upval), expect (upval)
                local useReducer = u0.useReducer
                local useEffect = u0.useEffect

                local function reducer(a1, a2) -- Line: 780; types: a1: number, a2: nil
                    return a1 + 1
                end

                local function Counter() -- Line: 783; upvalues: useReducer (val), reducer (val), useEffect (val)
                    local v1, u4 = useReducer(reducer, 0)

                    if v1 == 0 then
                        u4()
                        u4()
                    end

                    useEffect(
                        function() -- Line: 789; upvalues: u4 (val)
                            u4()
                            u4()
                        end,
                        {}
                    )

                    return v1
                end

                local u9 = u2.create(nil)

                u4(function() -- Line: 796; upvalues: u9 (val), u0 (upval), Counter (val)
                    u9.update(u0.createElement(Counter))
                end)

                expect(u9).toMatchRenderedOutput("4")
            end
        )

        it(
            "does not forget render phase useReducer updates inside an effect with inline reducer",
            function() -- Line: 804; upvalues: u0 (upval), u2 (upval), u4 (upval), expect (upval)
                local useReducer = u0.useReducer
                local useEffect = u0.useEffect

                local function Counter() -- Line: 806; upvalues: useReducer (val), useEffect (val)
                    local v1, u4 = useReducer(
                        function(a1, a2) -- Line: 809; types: a1: number, a2: nil
                            return a1 + 1
                        end,
                        0
                    )

                    if v1 == 0 then
                        u4()
                        u4()
                    end

                    useEffect(
                        function() -- Line: 816; upvalues: u4 (val)
                            u4()
                            u4()
                        end,
                        {}
                    )

                    return v1
                end

                local u8 = u2.create(nil)

                u4(function() -- Line: 823; upvalues: u8 (val), u0 (upval), Counter (val)
                    u8.update(u0.createElement(Counter))
                end)

                expect(u8).toMatchRenderedOutput("4")
            end
        )

        it(
            "warns for bad useImperativeHandle first arg",
            function() -- Line: 829; upvalues: u0 (upval), expect (upval), u2 (upval)
                local useImperativeHandle = u0.useImperativeHandle

                local function App() -- Line: 831; upvalues: useImperativeHandle (val)
                    useImperativeHandle({
                        focus = function(a1) -- Line: 833
                        end,
                    })
                    return nil
                end

                ;(expect(function() -- Line: 836; upvalues: expect (upval), u2 (upval), u0 (upval), App (val)
                    expect(function() -- Line: 837; upvalues: u2 (upval), u0 (upval), App (upval)
                        u2.create(u0.createElement(App))
                    end).toThrow("attempt to call a nil value")
                end)).toErrorDev({
                    "Expected useImperativeHandle() first argument to either be a ref callback or React.createRef() object. Instead received: an object with keys {focus}.",
                    "Warning: Expected useImperativeHandle() second argument to be a function that creates a handle. Instead received: nil.",
                })
            end
        )

        it(
            "warns for bad useImperativeHandle second arg",
            function() -- Line: 850; upvalues: u0 (upval), expect (upval), u2 (upval)
                local useImperativeHandle = u0.useImperativeHandle
                local u5 = u0.forwardRef(function(a1, a2) -- Line: 852; upvalues: useImperativeHandle (val)
                    useImperativeHandle(
                        a2,
                        {
                            focus = function(a1) -- Line: 854
                            end,
                        }
                    )
                    return nil
                end)

                ;(expect(function() -- Line: 857; upvalues: u2 (upval), u0 (upval), u5 (val)
                    u2.create(u0.createElement(u5))
                end)).toErrorDev({
                    "Expected useImperativeHandle() second argument to be a function that creates a handle. Instead received: table.",
                })
            end
        )

        it(
            "throws when calling hooks inside .memo's compare function",
            function() -- Line: 880; upvalues: u0 (upval), u2 (upval), expect (upval)
                local useState = u0.useState
                local u7 = u0.memo(
                    function() -- Line: 882; upvalues: useState (val)
                        useState(0)
                        return nil
                    end,
                    function() -- Line: 886; upvalues: useState (val)
                        useState(0)
                        return false
                    end
                )
                local u15 = u2.create(u0.createElement(u7))

                expect(function() -- Line: 891; upvalues: u15 (val), u0 (upval), u7 (val)
                    return u15.update(u0.createElement(u7))
                end).toThrow("Invalid hook call. Hooks can only be called inside of the body of a function component. This could happen for one of the following reasons:\n1. You might have mismatching versions of React and the renderer (such as React DOM)\n2. You might be breaking the Rules of Hooks\n3. You might have more than one copy of React in the same app\nSee https://reactjs.org/link/invalid-hook-call for tips about how to debug and fix this problem.")

                expect(function() -- Line: 901; upvalues: u15 (val), u0 (upval), u7 (val)
                    return u15.update(u0.createElement(u7))
                end).never.toThrow("Invalid hook call. Hooks can only be called inside of the body of a function component. This could happen for one of the following reasons:\n1. You might have mismatching versions of React and the renderer (such as React DOM)\n2. You might be breaking the Rules of Hooks\n3. You might have more than one copy of React in the same app\nSee https://reactjs.org/link/invalid-hook-call for tips about how to debug and fix this problem.")

                expect(function() -- Line: 911; upvalues: u15 (val), u0 (upval), u7 (val)
                    return u15.update(u0.createElement(u7))
                end).toThrow("Invalid hook call. Hooks can only be called inside of the body of a function component. This could happen for one of the following reasons:\n1. You might have mismatching versions of React and the renderer (such as React DOM)\n2. You might be breaking the Rules of Hooks\n3. You might have more than one copy of React in the same app\nSee https://reactjs.org/link/invalid-hook-call for tips about how to debug and fix this problem.")
            end
        )

        it(
            "warns when calling hooks inside useMemo",
            function() -- Line: 922; upvalues: u0 (upval), expect (upval), u2 (upval)
                local useMemo = u0.useMemo
                local useState = u0.useState

                local function App() -- Line: 924; upvalues: useMemo (val), useState (val)
                    useMemo(function() -- Line: 925; upvalues: useState (upval)
                        useState(0)
                        return nil
                    end)
                    return nil
                end

                expect(function() -- Line: 931; upvalues: u2 (upval), u0 (upval), App (val)
                    return u2.create(u0.createElement(App))
                end).toErrorDev("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks.")
            end
        )

        it(
            "warns when reading context inside useMemo",
            function() -- Line: 937; upvalues: u0 (upval), expect (upval), u2 (upval)
                local useMemo = u0.useMemo
                local createContext = u0.createContext
                local ReactCurrentDispatcher = u0.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher
                local light = createContext("light")

                local function App() -- Line: 942; upvalues: useMemo (val), ReactCurrentDispatcher (val), light (val)
                    return useMemo(
                        function() -- Line: 943; upvalues: ReactCurrentDispatcher (upval), light (upval)
                            assert(ReactCurrentDispatcher.current ~= nil, "current dispatcher is nil!")
                            return ReactCurrentDispatcher.current.readContext(light)
                        end,
                        {}
                    )
                end

                expect(function() -- Line: 952; upvalues: u2 (upval), u0 (upval), App (val)
                    return u2.create(u0.createElement(App))
                end).toErrorDev("Context can only be read while React is rendering")
            end
        )

        it(
            "warns when reading context inside useMemo after reading outside it",
            function() -- Line: 956; upvalues: u0 (upval), expect (upval), u2 (upval)
                local useMemo = u0.useMemo
                local createContext = u0.createContext
                local ReactCurrentDispatcher = u0.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher
                local light = createContext("light")
                local u10 = nil
                local u11 = nil

                local function App()
                    -- Line: 962
                    -- upvalues: ReactCurrentDispatcher (val), u10 (ref), light (val), useMemo (val), u11 (ref)
                    assert(ReactCurrentDispatcher.current ~= nil, "current dispatcher is nil!")

                    u10 = ReactCurrentDispatcher.current.readContext(light)
                    useMemo(function() -- Line: 966
                        return nil
                    end)

                    u11 = ReactCurrentDispatcher.current.readContext(light)

                    return useMemo(
                        function() -- Line: 970; upvalues: ReactCurrentDispatcher (upval), light (upval)
                            return ReactCurrentDispatcher.current.readContext(light)
                        end,
                        {}
                    )
                end

                expect(function() -- Line: 974; upvalues: u2 (upval), u0 (upval), App (val)
                    return u2.create(u0.createElement(App))
                end).toErrorDev("Context can only be read while React is rendering")

                expect(u10).toBe("light")
                expect(u11).toBe("light")
            end
        )

        xit(
            "throws when reading context inside useEffect",
            function() -- Line: 981; upvalues: u0 (upval), expect (upval), u4 (upval), u2 (upval)
                local useEffect = u0.useEffect
                local createContext = u0.createContext
                local ReactCurrentDispatcher = u0.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher
                local light = createContext("light")

                local function App()
                    -- Line: 986
                    -- upvalues: useEffect (val), ReactCurrentDispatcher (val), light (val)
                    useEffect(function() -- Line: 987; upvalues: ReactCurrentDispatcher (upval), light (upval)
                        assert(ReactCurrentDispatcher.current ~= nil, "current dispatcher is nil!")
                        ReactCurrentDispatcher.current.readContext(light)
                    end)
                    return nil
                end

                expect(function() -- Line: 997; upvalues: u4 (upval), u2 (upval), u0 (upval), App (val)
                    u4(function() -- Line: 998; upvalues: u2 (upval), u0 (upval), App (upval)
                        u2.create(u0.createElement(App))
                    end)
                end).toThrow("Context can only be read while React is rendering")
            end
        )

        it(
            "throws when reading context inside useLayoutEffect",
            function() -- Line: 1003; upvalues: u0 (upval), expect (upval), u2 (upval)
                local useLayoutEffect = u0.useLayoutEffect
                local createContext = u0.createContext
                local ReactCurrentDispatcher = u0.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher
                local light = createContext("light")

                local function App()
                    -- Line: 1008
                    -- upvalues: useLayoutEffect (val), ReactCurrentDispatcher (val), light (val)
                    useLayoutEffect(function() -- Line: 1009; upvalues: ReactCurrentDispatcher (upval), light (upval)
                        assert(ReactCurrentDispatcher.current ~= nil, "current dispatcher is nil!")
                        ReactCurrentDispatcher.current.readContext(light)
                    end)
                    return nil
                end

                expect(function() -- Line: 1021; upvalues: u2 (upval), u0 (upval), App (val)
                    return u2.create(u0.createElement(App))
                end).toThrow("Context can only be read while React is rendering")
            end
        )

        it(
            "warns when reading context inside useReducer",
            function() -- Line: 1025; upvalues: u0 (upval), expect (upval), u2 (upval)
                local useReducer = u0.useReducer
                local createContext = u0.createContext
                local ReactCurrentDispatcher = u0.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher
                local light = createContext("light")

                local function App()
                    -- Line: 1030
                    -- upvalues: useReducer (val), ReactCurrentDispatcher (val), light (val)
                    local v1, v2 = useReducer(
                        function(a1, a2) -- Line: 1031; upvalues: ReactCurrentDispatcher (upval), light (upval)
                            assert(ReactCurrentDispatcher.current ~= nil, "current dispatcher is nil!")
                            ReactCurrentDispatcher.current.readContext(light)

                            return a2
                        end,
                        0
                    )

                    if v1 == 0 then
                        v2(1)
                    end

                    return nil
                end

                ;(expect(function() -- Line: 1045; upvalues: u2 (upval), u0 (upval), App (val)
                    return u2.create(u0.createElement(App))
                end)).toErrorDev({"Context can only be read while React is rendering"})
            end
        )

        it(
            "warns when reading context inside eager useReducer",
            function() -- Line: 1049; upvalues: u0 (upval), expect (upval), u2 (upval)
                local useState = u0.useState
                local light = u0.createContext("light")
                local ReactCurrentDispatcher = u0.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher
                local u10 = nil

                local function Fn() -- Line: 1055; upvalues: useState (val), u10 (ref)
                    local v1
                    _, v1 = useState(nil)
                    u10 = v1

                    return nil
                end

                local u17 = u0.Component:extend("Cls")

                function u17.render(a1) -- Line: 1062; upvalues: u10 (ref), ReactCurrentDispatcher (val), light (val)
                    u10(function() -- Line: 1063; upvalues: ReactCurrentDispatcher (upval), light (upval)
                        assert(ReactCurrentDispatcher.current ~= nil, "current dispatcher is nil!")
                        return ReactCurrentDispatcher.current.readContext(light)
                    end)
                    return nil
                end

                ;(expect(function() -- Line: 1073; upvalues: u2 (upval), u0 (upval), Fn (val), u17 (val)
                    return u2.create(u0.createElement(u0.Fragment, nil, u0.createElement(Fn), u0.createElement(u17)))
                end)).toErrorDev({
                    "Context can only be read while React is rendering",
                    "Cannot update a component (`Fn`) while rendering a different component (`Cls`).",
                })
            end
        )

        it(
            "warns when calling hooks inside useReducer",
            function() -- Line: 1087; upvalues: u0 (upval), expect (upval), u2 (upval)
                local useReducer = u0.useReducer
                local useState = u0.useState
                local useRef = u0.useRef

                local function App() -- Line: 1090; upvalues: useReducer (val), useRef (val), useState (val)
                    local v1, v2 = useReducer(
                        function(a1, a2) -- Line: 1093; upvalues: useRef (upval); types: a1: number
                            useRef(0)
                            return a1 + 1
                        end,
                        0
                    )

                    if v1 == 0 then
                        v2("foo")
                    end

                    useState(0)

                    return v1
                end

                ;(expect(function()
                    -- Line: 1103
                    -- upvalues: expect (upval), u2 (upval), u0 (upval), App (val)
                    expect(function() -- Line: 1104; upvalues: u2 (upval), u0 (upval), App (upval)
                        u2.create(u0.createElement(App))
                    end).toThrow("Rendered more hooks than during the previous render.")
                end)).toErrorDev({
                    "Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks",
                    "Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks",
                    "Warning: React has detected a change in the order of Hooks called by App. This will lead to bugs and errors if not fixed. For more information, read the Rules of Hooks: https://reactjs.org/link/rules-of-hooks\n\n   Previous render            Next render\n   ------------------------------------------------------\n1. useReducer                 useReducer\n2. useState                   useRef\n   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n\n",
                })
            end
        )

        it(
            "warns when calling hooks inside useState's initialize function",
            function() -- Line: 1120; upvalues: u0 (upval), expect (upval), u2 (upval)
                local useState = u0.useState
                local useRef = u0.useRef

                local function App() -- Line: 1122; upvalues: useState (val), useRef (val)
                    useState(function() -- Line: 1123; upvalues: useRef (upval)
                        useRef(0)
                        return 0
                    end)
                    return nil
                end

                expect(function() -- Line: 1129; upvalues: u2 (upval), u0 (upval), App (val)
                    return u2.create(u0.createElement(App))
                end).toErrorDev("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks.")
            end
        )

        it(
            "resets warning internal state when interrupted by an error",
            function()
                -- Line: 1135
                -- upvalues: u0 (upval), Error (val), expect (upval), u2 (upval), ReactGlobals (upval), u4 (upval)
                local ReactCurrentDispatcher = u0.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher
                local light = u0.createContext("light")

                local function App()
                    -- Line: 1139
                    -- upvalues: u0 (upval), ReactCurrentDispatcher (val), light (val), Error (upval)
                    u0.useMemo(
                        function()
                            -- Line: 1140
                            -- upvalues: ReactCurrentDispatcher (upval), light (upval), u0 (upval), Error (upval)
                            assert(ReactCurrentDispatcher.current ~= nil, "current dispatcher is nil!")
                            ReactCurrentDispatcher.current.readContext(light)
                            u0.useRef(0)
                            error(Error.new("No."))
                        end,
                        {}
                    )
                end

                local u13 = u0.Component:extend("Boundary")

                function u13.init(a1) -- Line: 1153
                    a1:setState({})
                end

                function u13.getDerivedStateFromError(a1) -- Line: 1156
                    return {err = true}
                end

                function u13.render(a1) -- Line: 1159
                    if a1.state.err then
                        return "Oops"
                    end

                    return a1.props.children
                end

                ;(expect(function() -- Line: 1165; upvalues: u2 (upval), u0 (upval), u13 (val), App (val)
                    u2.create(u0.createElement(u13, nil, u0.createElement(App)))
                end)).toErrorDev({
                    "Context can only be read while React is rendering",
                    "Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks",
                    "Context can only be read while React is rendering",
                    "Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks",
                })

                local function Valid() -- Line: 1175; upvalues: u0 (upval), ReactGlobals (upval)
                    u0.useState(0)

                    u0.useMemo(function() -- Line: 1177
                        return nil
                    end)

                    u0.useReducer(
                        function() -- Line: 1180
                            return nil
                        end,
                        0
                    )

                    u0.useEffect(function() -- Line: 1183
                    end)

                    u0.useLayoutEffect(function() -- Line: 1184
                    end)

                    u0.useCallback(function() -- Line: 1185
                    end)

                    u0.useRef(0)

                    u0.useImperativeHandle(
                        function() -- Line: 1187
                            return nil
                        end,
                        function() -- Line: 1189
                            return nil
                        end
                    )

                    if ReactGlobals.__DEV__ then
                        u0.useDebugValue(0)
                    end

                    return nil
                end

                u4(function() -- Line: 1197; upvalues: u2 (upval), u0 (upval), Valid (val)
                    u2.create(u0.createElement(Valid))
                end)

                ;(expect(function() -- Line: 1200; upvalues: u2 (upval), u0 (upval), u13 (val), App (val)
                    u2.create(u0.createElement(u13, nil, u0.createElement(App)))
                end)).toErrorDev({
                    "Context can only be read while React is rendering",
                    "Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks",
                    "Context can only be read while React is rendering",
                    "Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks",
                })
            end
        )

        it(
            "double-invokes components with Hooks in Strict Mode",
            function()
                -- Line: 1212
                -- upvalues: u1 (upval), u0 (upval), u2 (upval), expect (upval), ReactGlobals (upval)
                u1.debugRenderPhaseSideEffectsForStrictMode = true
                local useState = u0.useState
                local StrictMode = u0.StrictMode
                local u6 = 0

                local function NoHooks() -- Line: 1216; upvalues: u6 (ref), u0 (upval)
                    u6 = u6 + 1
                    return u0.createElement("div")
                end

                local function HasHooks() -- Line: 1220; upvalues: useState (val), u6 (ref), u0 (upval)
                    useState(0)

                    u6 = u6 + 1

                    return u0.createElement("div")
                end

                local v1 = u0.forwardRef(function(a1, a2) -- Line: 1225; upvalues: u6 (ref), u0 (upval)
                    u6 = u6 + 1
                    return u0.createElement("div")
                end)
                local v2 = u0.forwardRef(function(a1, a2)
                    -- Line: 1229
                    -- upvalues: useState (val), u6 (ref), u0 (upval)
                    useState(0)

                    u6 = u6 + 1

                    return u0.createElement("div")
                end)
                local v3 = u0.memo(function(a1) -- Line: 1234; upvalues: u6 (ref), u0 (upval)
                    u6 = u6 + 1
                    return u0.createElement("div")
                end)
                local v4 = u0.memo(function(a1) -- Line: 1238; upvalues: useState (val), u6 (ref), u0 (upval)
                    useState(0)

                    u6 = u6 + 1

                    return u0.createElement("div")
                end)

                local function Factory() -- Line: 1243; upvalues: u6 (ref), u0 (upval)
                    return {
                        state = {},
                        render = function(a1) -- Line: 1246; upvalues: u6 (upval), u0 (upval)
                            u6 = u6 + 1
                            return u0.createElement("div")
                        end,
                    }
                end

                local u29 = u2.create(nil)
                u6 = 0

                u29.update(u0.createElement(NoHooks))
                expect(u6).toBe(1)

                u6 = 0
                u29.update(u0.createElement(NoHooks))
                expect(u6).toBe(1)

                u6 = 0
                u29.update(u0.createElement(StrictMode, nil, u0.createElement(NoHooks)))
                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u6 = 0
                u29.update(u0.createElement(StrictMode, nil, u0.createElement(NoHooks)))
                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u6 = 0
                u29.update(u0.createElement(v1))
                expect(u6).toBe(1)

                u6 = 0
                u29.update(u0.createElement(v1))
                expect(u6).toBe(1)

                u6 = 0
                u29.update(u0.createElement(StrictMode, nil, u0.createElement(v1)))
                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u6 = 0
                u29.update(u0.createElement(StrictMode, nil, u0.createElement(v1)))
                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u6 = 0
                u29.update(
                    u0.createElement(
                        v3,
                        {arg = 1}
                    )
                )

                expect(u6).toBe(1)

                u6 = 0
                u29.update(
                    u0.createElement(
                        v3,
                        {arg = 2}
                    )
                )

                expect(u6).toBe(1)

                u6 = 0
                u29.update(
                    u0.createElement(
                        StrictMode,
                        nil,
                        u0.createElement(
                            v3,
                            {arg = 1}
                        )
                    )
                )

                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u6 = 0
                u29.update(
                    u0.createElement(
                        StrictMode,
                        nil,
                        u0.createElement(
                            v3,
                            {arg = 2}
                        )
                    )
                )

                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                if not u1.disableModulePatternComponents then
                    u6 = 0
                    expect(function() -- Line: 1299; upvalues: u29 (val), u0 (upval), Factory (val)
                        return u29.update(u0.createElement(Factory))
                    end).toErrorDev("Warning: The <Factory /> component appears to be a function component that returns a class instance. Change Factory to a class that extends React.Component instead. ")

                    expect(u6).toBe(1)

                    u6 = 0
                    u29.update(u0.createElement(Factory))
                    expect(u6).toBe(1)

                    u6 = 0
                    u29.update(u0.createElement(StrictMode, nil, u0.createElement(Factory)))
                    expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                    u6 = 0
                    u29.update(u0.createElement(StrictMode, nil, u0.createElement(Factory)))
                    expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)
                end

                u6 = 0
                u29.update(u0.createElement(HasHooks))
                expect(u6).toBe(1)

                u6 = 0
                u29.update(u0.createElement(HasHooks))
                expect(u6).toBe(1)

                u6 = 0
                u29.update(u0.createElement(StrictMode, nil, u0.createElement(HasHooks)))
                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u6 = 0
                u29.update(u0.createElement(StrictMode, nil, u0.createElement(HasHooks)))
                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u6 = 0
                u29.update(u0.createElement(v2))
                expect(u6).toBe(1)

                u6 = 0
                u29.update(u0.createElement(v2))
                expect(u6).toBe(1)

                u6 = 0
                u29.update(u0.createElement(StrictMode, nil, u0.createElement(v2)))
                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u6 = 0
                u29.update(u0.createElement(StrictMode, nil, u0.createElement(v2)))
                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u6 = 0
                u29.update(
                    u0.createElement(
                        v4,
                        {arg = 1}
                    )
                )

                expect(u6).toBe(1)

                u6 = 0
                u29.update(
                    u0.createElement(
                        v4,
                        {arg = 2}
                    )
                )

                expect(u6).toBe(1)

                u6 = 0
                u29.update(
                    u0.createElement(
                        StrictMode,
                        nil,
                        u0.createElement(
                            v4,
                            {arg = 1}
                        )
                    )
                )

                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u6 = 0
                u29.update(
                    u0.createElement(
                        StrictMode,
                        nil,
                        u0.createElement(
                            v4,
                            {arg = 2}
                        )
                    )
                )

                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u1.debugRenderPhaseSideEffectsForStrictMode = false
            end
        )

        it(
            "double-invokes useMemo in DEV StrictMode despite []",
            function()
                -- Line: 1382
                -- upvalues: u1 (upval), u0 (upval), u2 (upval), expect (upval), ReactGlobals (upval)
                u1.debugRenderPhaseSideEffectsForStrictMode = true
                local useMemo = u0.useMemo
                local StrictMode = u0.StrictMode
                local u6 = 0
                u6 = 0

                u2.create(
                    u0.createElement(
                        StrictMode,
                        nil,
                        u0.createElement(function() -- Line: 1386; upvalues: useMemo (val), u6 (ref), u0 (upval)
                            useMemo(
                                function() -- Line: 1387; upvalues: u6 (upval)
                                    u6 = u6 + 1
                                    return nil
                                end,
                                {}
                            )
                            return u0.createElement("div")
                        end)
                    )
                )

                expect(u6).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u1.debugRenderPhaseSideEffectsForStrictMode = false
            end
        )

        describe(
            "hook ordering",
            function()
                -- Line: 1400
                -- upvalues: u0 (upval), ReactGlobals (upval), Array (val), xit (upval), u4 (upval), u2 (upval)
                -- upvalues: expect (upval), it (upval), Error (val)
                local function useCallbackHelper() -- Line: 1401; upvalues: u0 (upval)
                    return u0.useCallback(
                        function() -- Line: 1402
                        end,
                        {}
                    )
                end

                local function useEffectHelper() -- Line: 1410; upvalues: u0 (upval)
                    u0.useEffect(
                        function() -- Line: 1411
                            return function() -- Line: 1412
                            end
                        end,
                        {}
                    )
                end

                local function useImperativeHandleHelper() -- Line: 1415; upvalues: u0 (upval)
                    u0.useImperativeHandle(
                        {current = 0},
                        function() -- Line: 1416
                            return 0
                        end,
                        {}
                    )
                end

                local function useLayoutEffectHelper() -- Line: 1420; upvalues: u0 (upval)
                    u0.useLayoutEffect(
                        function() -- Line: 1421
                            return function() -- Line: 1422
                            end
                        end,
                        {}
                    )
                end

                local function useMemoHelper() -- Line: 1425; upvalues: u0 (upval)
                    return u0.useMemo(
                        function() -- Line: 1426
                            return 123
                        end,
                        {}
                    )
                end

                local function useReducerHelper() -- Line: 1430; upvalues: u0 (upval)
                    return u0.useReducer(
                        function(a1, a2) -- Line: 1431
                            return a2
                        end,
                        0
                    )
                end

                local function useRefHelper() -- Line: 1435; upvalues: u0 (upval)
                    return u0.useRef(nil)
                end

                local function useStateHelper() -- Line: 1438; upvalues: u0 (upval)
                    return u0.useState(0)
                end

                local u10 = {useCallbackHelper}

                u10[2] = function() -- Line: 1404; upvalues: u0 (upval)
                    return u0.useContext(u0.createContext(0))
                end

                u10[3] = function() -- Line: 1407; upvalues: u0 (upval)
                    u0.useDebugValue("abc")
                end

                u10[4] = useEffectHelper
                u10[5] = useLayoutEffectHelper
                u10[6] = useMemoHelper
                u10[7] = useReducerHelper
                u10[8] = useRefHelper
                u10[9] = useStateHelper
                local u20 = {
                    useCallbackHelper,
                    useEffectHelper,
                    useImperativeHandleHelper,
                    useLayoutEffectHelper,
                    useMemoHelper,
                    useReducerHelper,
                    useRefHelper,
                    useStateHelper,
                }

                local function formatHookNamesToMatchErrorMessage(a1, a2) -- Line: 1475
                    return string.format(
                        "use%s%s%s",
                        a1,
                        string.rep(" ", 24 - string.len(a1)),
                        (function() -- Line: 1480; upvalues: a2 (val)
                            if a2 then
                                return string.format("use%s", a2)
                            end

                            return ""
                        end)()
                    )
                end

                Array.forEach(
                    u10,
                    function(a1, a2)
                        -- Line: 1490
                        -- upvalues: u10 (val), xit (upval), u0 (upval), u4 (upval), u2 (upval), expect (upval)
                        -- upvalues: formatHookNamesToMatchErrorMessage (val), it (upval)
                        -- types: a1: function, a2: number
                        local u8 = if not (a2 > 0) then u10[#u10] else u10[a2]
                        local u23 = ((debug.info(a1, "n")):gsub("use", "")):gsub("Helper", "")
                        local u38 = ((debug.info(u8, "n")):gsub("use", "")):gsub("Helper", "")

                        xit(
                            ("warns on using differently ordered hooks (%s, %s) on subsequent renders"):format(u23, u38),
                            function()
                                -- Line: 1515
                                -- upvalues: u8 (val), a1 (val), u0 (upval), u4 (upval), u2 (upval), expect (upval)
                                -- upvalues: formatHookNamesToMatchErrorMessage (upval), u23 (val), u38 (val)
                                local function App(a1_2) -- Line: 1516; upvalues: u8 (upval), a1 (upval), u0 (upval)
                                    if not a1_2.update then
                                        a1()
                                        u8()
                                    else
                                        u8()
                                        a1()
                                    end

                                    u0.useRef(nil)

                                    return nil
                                end

                                local u1 = nil

                                u4(function() -- Line: 1528; upvalues: u1 (ref), u2 (upval), u0 (upval), App (val)
                                    u1 = u2.create(
                                        u0.createElement(
                                            App,
                                            {update = false}
                                        )
                                    )
                                end)

                                ;(expect(function()
                                    -- Line: 1533
                                    -- upvalues: u4 (upval), u1 (ref), u0 (upval), App (val)
                                    xpcall(
                                        function()
                                            -- Line: 1534
                                            -- upvalues: u4 (upval), u1 (upval), u0 (upval), App (upval)
                                            u4(function() -- Line: 1535; upvalues: u1 (upval), u0 (upval), App (upval)
                                                u1.update(
                                                    u0.createElement(
                                                        App,
                                                        {update = true}
                                                    )
                                                )
                                            end)
                                        end,
                                        function(a1) -- Line: 1538
                                        end
                                    )
                                end)).toErrorDev({
                                    "Warning: React has detected a change in the order of Hooks called by App. "
                                        .. "This will lead to bugs and errors if not fixed. For more information, "
                                            .. "read the Rules of Hooks: https://reactjs.org/link/rules-of-hooks\n\n"
                                                .. "   Previous render            Next render\n"
                                                    .. "   ------------------------------------------------------\n"
                                                        .. (string.format("1. %s\n", formatHookNamesToMatchErrorMessage(u23, u38)))
                                                            .. "   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n\n    in App (at **)",
                                })

                                xpcall(
                                    function() -- Line: 1552; upvalues: u4 (upval), u1 (ref), u0 (upval), App (val)
                                        u4(function() -- Line: 1553; upvalues: u1 (upval), u0 (upval), App (upval)
                                            u1.update(
                                                u0.createElement(
                                                    App,
                                                    {update = false}
                                                )
                                            )
                                        end)
                                    end,
                                    function(a1) -- Line: 1556
                                    end
                                )
                            end
                        )

                        it(
                            string.format("warns when more hooks (%s, %s) are used during update than mount", u23, u38),
                            function()
                                -- Line: 1565
                                -- upvalues: a1 (val), u8 (val), u4 (upval), u2 (upval), u0 (upval), expect (upval)
                                -- upvalues: formatHookNamesToMatchErrorMessage (upval), u23 (val), u38 (val)
                                local function App(a1_2) -- Line: 1566; upvalues: a1 (upval), u8 (upval)
                                    if not a1_2.update then
                                        a1()
                                    else
                                        a1()
                                        u8()
                                    end

                                    return nil
                                end

                                local u1 = nil

                                u4(function() -- Line: 1576; upvalues: u1 (ref), u2 (upval), u0 (upval), App (val)
                                    u1 = u2.create(
                                        u0.createElement(
                                            App,
                                            {update = false}
                                        )
                                    )
                                end)

                                ;(expect(function()
                                    -- Line: 1581
                                    -- upvalues: u4 (upval), u1 (ref), u0 (upval), App (val)
                                    xpcall(
                                        function()
                                            -- Line: 1582
                                            -- upvalues: u4 (upval), u1 (upval), u0 (upval), App (upval)
                                            u4(function() -- Line: 1583; upvalues: u1 (upval), u0 (upval), App (upval)
                                                u1.update(
                                                    u0.createElement(
                                                        App,
                                                        {update = true}
                                                    )
                                                )
                                            end)
                                        end,
                                        function(a1) -- Line: 1586
                                        end
                                    )
                                end)).toErrorDev({
                                    "Warning: React has detected a change in the order of Hooks called by App. "
                                        .. "This will lead to bugs and errors if not fixed. For more information, "
                                            .. "read the Rules of Hooks: https://reactjs.org/link/rules-of-hooks\n\n"
                                                .. "   Previous render            Next render\n"
                                                    .. "   ------------------------------------------------------\n"
                                                        .. (string.format("1. %s\n", formatHookNamesToMatchErrorMessage(u23, u23)))
                                                            .. (("2. undefined                  use%s\n"):format(u38))
                                                                .. "   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n\n    in App (at **)",
                                })
                            end
                        )
                    end
                )

                Array.forEach(
                    u20,
                    function(a1, a2)
                        -- Line: 1605
                        -- upvalues: u20 (val), xit (upval), u4 (upval), u2 (upval), u0 (upval), expect (upval)
                        -- types: a1: function, a2: number
                        local u8 = if not (a2 > 0) then u20[#u20] else u20[a2]
                        local v1 = ((debug.info(a1, "n")):gsub("use", "")):gsub("Helper", "")
                        local v2 = ((debug.info(u8, "n")):gsub("use", "")):gsub("Helper", "")

                        xit(
                            string.format("warns when fewer hooks (%s, %s) are used during update than mount", v1, v2),
                            function()
                                -- Line: 1631
                                -- upvalues: a1 (val), u8 (val), u4 (upval), u2 (upval), u0 (upval), expect (upval)
                                local function App(a1_2) -- Line: 1632; upvalues: a1 (upval), u8 (upval)
                                    if not a1_2.update then
                                        a1()
                                        u8()
                                    else
                                        a1()
                                    end

                                    return nil
                                end

                                local u1 = nil

                                u4(function() -- Line: 1642; upvalues: u1 (ref), u2 (upval), u0 (upval), App (val)
                                    u1 = u2.create(
                                        u0.createElement(
                                            App,
                                            {update = false}
                                        )
                                    )
                                end)

                                expect(function()
                                    -- Line: 1647
                                    -- upvalues: u4 (upval), u1 (ref), u0 (upval), App (val)
                                    u4(function() -- Line: 1648; upvalues: u1 (upval), u0 (upval), App (upval)
                                        u1.update(
                                            u0.createElement(
                                                App,
                                                {update = true}
                                            )
                                        )
                                    end)
                                end).toThrow("Rendered fewer hooks than expected.")
                            end
                        )
                    end
                )

                xit(
                    "warns on using differently ordered hooks (useImperativeHandleHelper, useMemoHelper) on subsequent renders",
                    function()
                        -- Line: 1659
                        -- upvalues: u0 (upval), useImperativeHandleHelper (val), u2 (upval), expect (upval)
                        -- upvalues: formatHookNamesToMatchErrorMessage (val)
                        local function App(a1) -- Line: 1660; upvalues: u0 (upval), useImperativeHandleHelper (upval)
                            if not a1.update then
                                useImperativeHandleHelper()

                                u0.useMemo(
                                    function() -- Line: 1426
                                        return 123
                                    end,
                                    {}
                                )
                            else
                                u0.useMemo(
                                    function() -- Line: 1426
                                        return 123
                                    end,
                                    {}
                                )

                                useImperativeHandleHelper()
                            end

                            u0.useRef(nil)

                            return nil
                        end

                        local u8 = u2.create(
                            u0.createElement(
                                App,
                                {update = false}
                            )
                        )

                        ;(expect(function() -- Line: 1673; upvalues: u8 (val), u0 (upval), App (val)
                            xpcall(
                                function() -- Line: 1674; upvalues: u8 (upval), u0 (upval), App (upval)
                                    u8.update(
                                        u0.createElement(
                                            App,
                                            {update = true}
                                        )
                                    )
                                end,
                                function(a1) -- Line: 1676
                                end
                            )
                        end)).toErrorDev({
                            "Warning: React has detected a change in the order of Hooks called by App. "
                                .. "This will lead to bugs and errors if not fixed. For more information, "
                                    .. "read the Rules of Hooks: https://reactjs.org/link/rules-of-hooks\n\n"
                                        .. "   Previous render            Next render\n"
                                            .. "   ------------------------------------------------------\n"
                                                .. (string.format("1. %s\n", formatHookNamesToMatchErrorMessage("ImperativeHandle", "Memo")))
                                                    .. "   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n\n    in App (at **)",
                        })

                        u8.update(
                            u0.createElement(
                                App,
                                {update = false}
                            )
                        )
                    end
                )

                it(
                    "detects a bad hook order even if the component throws",
                    function() -- Line: 1694; upvalues: u0 (upval), Error (upval), u2 (upval), expect (upval)
                        local useState = u0.useState
                        local useReducer = u0.useReducer

                        local function useCustomHook() -- Line: 1696; upvalues: useState (val)
                            useState(0)
                        end

                        local function App(a1)
                            -- Line: 1699
                            -- upvalues: useState (val), useReducer (val), Error (upval)
                            if not a1.update then
                                useReducer(
                                    function(a1, a2) -- Line: 1707
                                        return a2
                                    end,
                                    0
                                )

                                useState(0)
                            else
                                useState(0)

                                useReducer(
                                    function(a1, a2) -- Line: 1702
                                        return a2
                                    end,
                                    0
                                )

                                error(Error.new("custom error"))
                            end

                            return nil
                        end

                        local u13 = u2.create(
                            u0.createElement(
                                App,
                                {update = false}
                            )
                        )

                        ;(expect(function()
                            -- Line: 1716
                            -- upvalues: expect (upval), u13 (val), u0 (upval), App (val)
                            expect(function() -- Line: 1717; upvalues: u13 (upval), u0 (upval), App (upval)
                                return u13.update(
                                    u0.createElement(
                                        App,
                                        {update = true}
                                    )
                                )
                            end).toThrow("custom error")
                        end)).toErrorDev({
                            "Warning: React has detected a change in the order of Hooks called by App. This will lead to bugs and errors if not fixed. For more information, read the Rules of Hooks: https://reactjs.org/link/rules-of-hooks\n\n   Previous render            Next render\n   ------------------------------------------------------\n1. useReducer                 useState\n   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n\n",
                        })
                    end
                )
            end
        )

        it(
            "does not swallow original error when updating another component in render phase",
            function()
                -- Line: 1733
                -- upvalues: u0 (upval), Error (val), expect (upval), u4 (upval), u2 (upval), u3 (upval)
                local useState = u0.useState
                local u2_2 = nil

                local function A() -- Line: 1736; upvalues: useState (val), u2_2 (ref)
                    local v1
                    _, v1 = useState(0)
                    u2_2 = v1

                    return nil
                end

                local function B() -- Line: 1741; upvalues: u2_2 (ref), Error (upval)
                    u2_2(function() -- Line: 1742; upvalues: Error (upval)
                        error(Error.new("Hello"))
                    end)
                    return nil
                end

                expect(function()
                    -- Line: 1747
                    -- upvalues: u4 (upval), u2 (upval), u0 (upval), A (val), B (val), expect (upval), u3 (upval)
                    u4(function()
                        -- Line: 1748
                        -- upvalues: u2 (upval), u0 (upval), A (upval), B (upval), expect (upval), u3 (upval)
                        u2.unstable_batchedUpdates(function()
                            -- Line: 1749
                            -- upvalues: u2 (upval), u0 (upval), A (upval), B (upval), expect (upval), u3 (upval)
                            u2.create(u0.createElement(u0.Fragment, nil, u0.createElement(A), u0.createElement(B)))

                            expect(function() -- Line: 1758; upvalues: u3 (upval)
                                u3.unstable_flushAll()
                            end).toThrow("Hello")
                        end)
                    end)
                end).toErrorDev("Warning: Cannot update a component (`A`) while rendering a different component (`B`).")
            end
        )

        it(
            "does not fire a false positive warning when previous effect unmounts the component",
            function() -- Line: 1773; upvalues: u0 (upval), u4 (upval), u2 (upval), expect (upval)
                local B = nil
                local C = nil
                local useState = u0.useState
                local useEffect = u0.useEffect
                local u7 = nil

                local function A() -- Line: 1777; upvalues: useState (val), u0 (upval), B (ref)
                    local v1, u3 = useState(true)

                    if v1 then
                        return (u0.createElement(
                            B,
                            {
                                hideMe = function() -- Line: 1779; upvalues: u3 (val)
                                    u3(false)
                                end,
                            }
                        ))
                    end

                    return nil
                end

                function B(a1) -- Line: 1784; upvalues: u0 (upval), C (ref)
                    return u0.createElement(C, a1)
                end

                function C(a1) -- Line: 1787; upvalues: useState (val), useEffect (val), u7 (ref)
                    local u5
                    local hideMe = a1.hideMe
                    _, u5 = useState("")

                    useEffect(function() -- Line: 1790; upvalues: u7 (upval), u5 (val), hideMe (val)
                        local u0 = false

                        function u7() -- Line: 1792; upvalues: u0 (ref), u5 (upval)
                            if not u0 then
                                u5("hello")
                            end
                        end

                        return function() -- Line: 1797; upvalues: u0 (ref), hideMe (upval)
                            u0 = true
                            hideMe()
                        end
                    end)

                    return nil
                end

                u4(function() -- Line: 1804; upvalues: u2 (upval), u0 (upval), A (ref)
                    u2.create(u0.createElement(A))
                end)

                ;(expect(function() -- Line: 1807; upvalues: u7 (ref)
                    u7()
                    u7()
                end)).toErrorDev({
                    "An update to C inside a test was not wrapped in act",
                    "An update to C inside a test was not wrapped in act",
                })
            end
        )

        it(
            "does not fire a false positive warning when suspending memo",
            function() -- Line: 1816; upvalues: u0 (upval), Promise (val), u2 (upval), expect (upval), u3 (upval)
                local Suspense = u0.Suspense
                local useState = u0.useState
                local u4 = false

                local function trySuspend() -- Line: 1819; upvalues: u4 (ref), Promise (upval)
                    if not u4 then
                        error(
                            (Promise.delay(0)):andThen(function(a1) -- Line: 1821; upvalues: u4 (upval)
                                u4 = true
                                a1()
                            end)
                        )
                    end
                end

                local v1 = u0.memo(function() -- Line: 1827; upvalues: useState (val), u4 (ref), Promise (upval)
                    useState(0)

                    if not u4 then
                        error(
                            (Promise.delay(0)):andThen(function(a1) -- Line: 1821; upvalues: u4 (upval)
                                u4 = true
                                a1()
                            end)
                        )
                    end

                    return "hello"
                end)
                local v2 = u2.create(
                    u0.createElement(
                        Suspense,
                        {fallback = "loading"},
                        u0.createElement(v1)
                    )
                )

                expect(v2).toMatchRenderedOutput("loading")
                Promise.delay(0):await()
                u3.unstable_flushAll()
                expect(v2).toMatchRenderedOutput("hello")
            end
        )

        it(
            "does not fire a false positive warning when suspending forwardRef",
            function() -- Line: 1845; upvalues: u0 (upval), Promise (val), u2 (upval), expect (upval), u3 (upval)
                local Suspense = u0.Suspense
                local useState = u0.useState
                local u4 = false

                local function trySuspend() -- Line: 1848; upvalues: u4 (ref), Promise (upval)
                    if not u4 then
                        error(
                            (Promise.delay(0)):andThen(function(a1) -- Line: 1850; upvalues: u4 (upval)
                                u4 = true
                                a1()
                            end)
                        )
                    end
                end

                local v1 = u0.forwardRef(function(a1, a2)
                    -- Line: 1856
                    -- upvalues: useState (val), u4 (ref), Promise (upval)
                    useState(0)

                    if not u4 then
                        error(
                            (Promise.delay(0)):andThen(function(a1) -- Line: 1850; upvalues: u4 (upval)
                                u4 = true
                                a1()
                            end)
                        )
                    end

                    return "hello"
                end)
                local v2 = u2.create(
                    u0.createElement(
                        Suspense,
                        {fallback = "loading"},
                        u0.createElement(v1)
                    )
                )

                expect(v2).toMatchRenderedOutput("loading")
                Promise.delay(0):await()
                u3.unstable_flushAll()
                expect(v2).toMatchRenderedOutput("hello")
            end
        )

        it(
            "does not fire a false positive warning when suspending memo(forwardRef)",
            function() -- Line: 1876; upvalues: u0 (upval), Promise (val), u2 (upval), expect (upval), u3 (upval)
                local Suspense = u0.Suspense
                local useState = u0.useState
                local u4 = false

                local function trySuspend() -- Line: 1879; upvalues: u4 (ref), Promise (upval)
                    if not u4 then
                        error(
                            (Promise.delay(0)):andThen(function(a1) -- Line: 1881; upvalues: u4 (upval)
                                u4 = true
                                a1()
                            end)
                        )
                    end
                end

                local v1 = u0.memo(
                    u0.forwardRef(function(a1, a2) -- Line: 1887; upvalues: useState (val), u4 (ref), Promise (upval)
                        useState(0)

                        if not u4 then
                            error(
                                (Promise.delay(0)):andThen(function(a1) -- Line: 1881; upvalues: u4 (upval)
                                    u4 = true
                                    a1()
                                end)
                            )
                        end

                        return "hello"
                    end)
                )
                local v2 = u2.create(
                    u0.createElement(
                        Suspense,
                        {fallback = "loading"},
                        u0.createElement(v1)
                    )
                )

                expect(v2).toMatchRenderedOutput("loading")
                Promise.delay(0):await()
                u3.unstable_flushAll()
                expect(v2).toMatchRenderedOutput("hello")
            end
        )

        it(
            "resets hooks when an error is thrown in the middle of a list of hooks",
            function() -- Line: 1906; upvalues: u0 (upval), Error (val), u4 (upval), u2 (upval), expect (upval)
                local useEffect = u0.useEffect
                local useState = u0.useState

                local function Wrapper(a1) -- Line: 1909
                    return a1.children
                end

                local u10 = u0.Component:extend("ErrorBoundary")

                function u10.init(a1) -- Line: 1914
                    a1:setState({})
                end

                function u10.getDerivedStateFromError() -- Line: 1917
                    return {hasError = true}
                end

                function u10.render(a1) -- Line: 1920; upvalues: u0 (upval), Wrapper (val)
                    return u0.createElement(Wrapper, nil, if not a1.state.hasError then a1.props.children else "Error!")
                end

                local u14 = nil

                local function Thrower()
                    -- Line: 1928
                    -- upvalues: useState (val), u14 (ref), Error (upval), useEffect (val)
                    local v1, v2 = useState(false)
                    u14 = v2

                    if v1 then
                        error(Error.new("Throw!"))
                    end

                    useEffect(
                        function() -- Line: 1934
                        end,
                        {}
                    )

                    return "Throw!"
                end

                local u16 = nil

                u4(function() -- Line: 1938; upvalues: u16 (ref), u2 (upval), u0 (upval), u10 (val), Thrower (val)
                    u16 = u2.create(u0.createElement(u10, nil, u0.createElement(Thrower)))
                end)

                expect(u16).toMatchRenderedOutput("Throw!")

                u4(function() -- Line: 1944; upvalues: u14 (ref)
                    return u14(true)
                end)

                expect(u16).toMatchRenderedOutput("Error!")
            end
        )
    end
)