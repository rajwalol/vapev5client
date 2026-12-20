-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactNewContext.spec"]
-- Decompile time: 176.44 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local u9 = nil
local u10 = nil
local u11 = nil
local u12 = nil
local v1 = require(Parent.Dev.JestGlobals)
local expect = v1.expect
local beforeEach = v1.beforeEach
local jest = v1.jest
local it = v1.it
local describe = v1.describe

beforeEach(function() -- Line: 30; upvalues: jest (val), u9 (ref), Parent (val), u10 (ref), u11 (ref), u12 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    u9 = require(Parent.React)
    u10 = u9.useContext
    u11 = require(Parent.Dev.ReactNoopRenderer)
    u12 = require(Parent.Scheduler)
end)

local function span(a1) -- Line: 41
    return {type = "span", hidden = false, prop = a1, children = {}}
end

local function Text(a1) -- Line: 45; upvalues: u12 (ref), u9 (ref)
    u12.unstable_yieldValue(a1.text)
    return u9.createElement(
        "span",
        {prop = a1.text}
    )
end

local function readContext(a1, a2) -- Line: 52; upvalues: u9 (ref)
    return u9.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher.current.readContext(a1, a2)
end

local function LegacyHiddenDiv(a1) -- Line: 60; upvalues: u9 (ref)
    local children = a1.children
    local mode = a1.mode

    return u9.createElement(
        "div",
        {hidden = mode == "hidden"},
        u9.createElement(
            u9.unstable_LegacyHidden,
            {mode = if mode ~= "hidden" then mode else "unstable-defer-without-hiding"},
            children
        )
    )
end

local function sharedContextTests(a1, a2)
    -- Line: 80
    -- upvalues: describe (val), it (val), u9 (ref), u11 (ref), expect (val), u12 (ref), Error (val)
    -- upvalues: LegacyHiddenDiv (val), Text (val), Array (val)
    describe(
        "reading context with " .. a1,
        function()
            -- Line: 81
            -- upvalues: it (upval), u9 (upval), a2 (val), u11 (upval), expect (upval), u12 (upval), Error (upval)
            -- upvalues: LegacyHiddenDiv (upval), Text (upval), Array (upval)
            it(
                "simple mount and update",
                function() -- Line: 82; upvalues: u9 (upval), a2 (upval), u11 (upval), expect (upval), u12 (upval)
                    local u3 = u9.createContext(1)
                    local u6 = a2(u3)
                    local Fragment = u9.Fragment

                    local function App(a1) -- Line: 88; upvalues: u9 (upval), u3 (val), Fragment (val), u6 (val)
                        return u9.createElement(
                            u3.Provider,
                            {value = a1.value},
                            u9.createElement(
                                Fragment,
                                nil,
                                u9.createElement(
                                    Fragment,
                                    nil,
                                    u9.createElement(
                                        u6,
                                        nil,
                                        function(a1) -- Line: 98; upvalues: u9 (upval)
                                            return u9.createElement(
                                                "span",
                                                {prop = "Result: " .. tostring(a1)}
                                            )
                                        end
                                    )
                                )
                            )
                        )
                    end

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 2}
                        )
                    )

                    expect(u12).toFlushWithoutYielding()
                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: 2", hidden = false, children = {}}})

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 3}
                        )
                    )

                    expect(u12).toFlushWithoutYielding()
                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: 3", hidden = false, children = {}}})
                end
            )

            it(
                "propagates through shouldComponentUpdate false",
                function() -- Line: 119; upvalues: u9 (upval), a2 (upval), u12 (upval), u11 (upval), expect (upval)
                    local u3 = u9.createContext(1)
                    local u6 = a2(u3)

                    local function Provider(a1) -- Line: 123; upvalues: u12 (upval), u9 (upval), u3 (val)
                        u12.unstable_yieldValue("Provider")
                        return u9.createElement(
                            u3.Provider,
                            {value = a1.value},
                            a1.children
                        )
                    end

                    local function Consumer(a1) -- Line: 132; upvalues: u12 (upval), u9 (upval), u6 (val)
                        u12.unstable_yieldValue("Consumer")
                        return u9.createElement(
                            u6,
                            nil,
                            function(a1) -- Line: 134; upvalues: u12 (upval), u9 (upval)
                                u12.unstable_yieldValue("Consumer render prop")
                                return u9.createElement(
                                    "span",
                                    {prop = "Result: " .. tostring(a1)}
                                )
                            end
                        )
                    end

                    local u14 = u9.Component:extend("Indirection")

                    function u14.shouldComponentUpdate(a1) -- Line: 145
                        return false
                    end

                    function u14.render(a1) -- Line: 148; upvalues: u12 (upval)
                        u12.unstable_yieldValue("Indirection")
                        return a1.props.children
                    end

                    local function App(a1)
                        -- Line: 153
                        -- upvalues: u12 (upval), u9 (upval), Provider (val), u14 (val), Consumer (val)
                        u12.unstable_yieldValue("App")
                        return u9.createElement(
                            Provider,
                            {value = a1.value},
                            u9.createElement(u14, nil, u9.createElement(u14, nil, u9.createElement(Consumer)))
                        )
                    end

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 2}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({
                        "App",
                        "Provider",
                        "Indirection",
                        "Indirection",
                        "Consumer",
                        "Consumer render prop",
                    })

                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: 2", hidden = false, children = {}}})

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 3}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({"App", "Provider", "Consumer render prop"})
                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: 3", hidden = false, children = {}}})
                end
            )

            it(
                "consumers bail out if context value is the same",
                function() -- Line: 191; upvalues: u9 (upval), a2 (upval), u12 (upval), u11 (upval), expect (upval)
                    local u3 = u9.createContext(1)
                    local u6 = a2(u3)

                    local function Provider(a1) -- Line: 195; upvalues: u12 (upval), u9 (upval), u3 (val)
                        u12.unstable_yieldValue("Provider")
                        return u9.createElement(
                            u3.Provider,
                            {value = a1.value},
                            a1.children
                        )
                    end

                    local function Consumer(a1) -- Line: 204; upvalues: u12 (upval), u9 (upval), u6 (val)
                        u12.unstable_yieldValue("Consumer")
                        return u9.createElement(
                            u6,
                            nil,
                            function(a1) -- Line: 206; upvalues: u12 (upval), u9 (upval)
                                u12.unstable_yieldValue("Consumer render prop")
                                return u9.createElement(
                                    "span",
                                    {prop = "Result: " .. tostring(a1)}
                                )
                            end
                        )
                    end

                    local u14 = u9.Component:extend("Indirection")

                    function u14.shouldComponentUpdate(a1) -- Line: 217
                        return false
                    end

                    function u14.render(a1) -- Line: 220; upvalues: u12 (upval)
                        u12.unstable_yieldValue("Indirection")
                        return a1.props.children
                    end

                    local function App(a1)
                        -- Line: 225
                        -- upvalues: u12 (upval), u9 (upval), Provider (val), u14 (val), Consumer (val)
                        u12.unstable_yieldValue("App")
                        return u9.createElement(
                            Provider,
                            {value = a1.value},
                            u9.createElement(u14, nil, u9.createElement(u14, nil, u9.createElement(Consumer)))
                        )
                    end

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 2}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({
                        "App",
                        "Provider",
                        "Indirection",
                        "Indirection",
                        "Consumer",
                        "Consumer render prop",
                    })

                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: 2", hidden = false, children = {}}})

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 2}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({"App", "Provider"})
                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: 2", hidden = false, children = {}}})
                end
            )

            it(
                "nested providers",
                function() -- Line: 263; upvalues: u9 (upval), a2 (upval), u11 (upval), expect (upval), u12 (upval)
                    local u3 = u9.createContext(1)
                    local u6 = a2(u3)

                    local function Provider(a1) -- Line: 267; upvalues: u9 (upval), u6 (val), u3 (val)
                        return u9.createElement(
                            u6,
                            nil,
                            function(a1_2)
                                -- Line: 268
                                -- upvalues: u9 (upval), u3 (upval), a1 (val)
                                -- types: a1_2: number
                                local createElement = u9.createElement
                                local Provider = u3.Provider
                                local v1 = {}
                                local value = a1.value or a1_2 * 2
                                v1.value = value

                                return createElement(Provider, v1, a1.children)
                            end
                        )
                    end

                    local u13 = u9.Component:extend("Indirection")

                    function u13.shouldComponentUpdate(a1) -- Line: 280
                        return false
                    end

                    function u13.render(a1) -- Line: 283
                        return a1.props.children
                    end

                    local function App(a1) -- Line: 287; upvalues: u9 (upval), Provider (val), u13 (val), u6 (val)
                        return u9.createElement(
                            Provider,
                            {value = a1.value},
                            u9.createElement(
                                u13,
                                nil,
                                u9.createElement(
                                    Provider,
                                    nil,
                                    u9.createElement(
                                        u13,
                                        nil,
                                        u9.createElement(
                                            Provider,
                                            nil,
                                            u9.createElement(
                                                u13,
                                                nil,
                                                u9.createElement(
                                                    u6,
                                                    nil,
                                                    function(a1) -- Line: 306; upvalues: u9 (upval)
                                                        return u9.createElement(
                                                            "span",
                                                            {prop = "Result: " .. tostring(a1)}
                                                        )
                                                    end
                                                )
                                            )
                                        )
                                    )
                                )
                            )
                        )
                    end

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 2}
                        )
                    )

                    expect(u12).toFlushWithoutYielding()
                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: 8", hidden = false, children = {}}})

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 3}
                        )
                    )

                    expect(u12).toFlushWithoutYielding()
                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: 12", hidden = false, children = {}}})
                end
            )

            it(
                "should provide the correct (default) values to consumers outside of a provider",
                function() -- Line: 331; upvalues: u9 (upval), a2 (upval), expect (upval), u11 (upval), u12 (upval)
                    local v1 = u9.createContext({value = "foo-initial"})
                    local v2 = u9.createContext({value = "bar-initial"})
                    local v3 = a2(v1)
                    local v4 = a2(v2)

                    local function Verify(a1) -- Line: 337; upvalues: expect (upval)
                        local v1 = a1[1]
                        local v2 = a1[2]

                        expect(v2).toBe(v1)

                        return nil
                    end

                    u11.render(
                        u9.Fragment,
                        nil,
                        u9.createElement(
                            v2.Provider,
                            {value = {value = "bar-updated"}},
                            u9.createElement(
                                v4,
                                nil,
                                function(a1) -- Line: 349; upvalues: u9 (upval), Verify (val)
                                    return u9.createElement(
                                        Verify,
                                        {expected = "bar-updated", actual = a1}
                                    )
                                end
                            ),
                            u9.createElement(
                                v1.Provider,
                                {value = {value = "foo-updated"}},
                                u9.createElement(
                                    v3,
                                    nil,
                                    function(a1) -- Line: 358; upvalues: u9 (upval), Verify (val)
                                        return u9.createElement(
                                            Verify,
                                            {expected = "foo-updated", actual = a1}
                                        )
                                    end
                                )
                            )
                        ),
                        u9.createElement(
                            v3,
                            nil,
                            function(a1) -- Line: 366; upvalues: u9 (upval), Verify (val)
                                return u9.createElement(
                                    Verify,
                                    {expected = "foo-initial", actual = a1}
                                )
                            end
                        ),
                        u9.createElement(
                            v4,
                            nil,
                            function(a1) -- Line: 372; upvalues: u9 (upval), Verify (val)
                                return u9.createElement(
                                    Verify,
                                    {expected = "bar-initial", actual = a1}
                                )
                            end
                        )
                    )

                    expect(u12).toFlushWithoutYielding()
                end
            )

            it(
                "multiple consumers in different branches",
                function() -- Line: 383; upvalues: u9 (upval), a2 (upval), u11 (upval), expect (upval), u12 (upval)
                    local u3 = u9.createContext(1)
                    local u6 = a2(u3)

                    local function Provider(a1) -- Line: 387; upvalues: u9 (upval), u3 (val)
                        return u9.createElement(
                            u3.Consumer,
                            nil,
                            function(a1_2)
                                -- Line: 391
                                -- upvalues: u9 (upval), u3 (upval), a1 (val)
                                -- types: a1_2: number
                                local createElement = u9.createElement
                                local Provider = u3.Provider
                                local v1 = {}
                                local value = a1.value or a1_2 * 2
                                v1.value = value

                                return createElement(Provider, v1, a1.children)
                            end
                        )
                    end

                    local u13 = u9.Component:extend("Indirection")

                    function u13.shouldComponentUpdate(a1) -- Line: 403
                        return false
                    end

                    function u13.render(a1) -- Line: 406
                        return a1.props.children
                    end

                    local function App(a1) -- Line: 410; upvalues: u9 (upval), Provider (val), u13 (val), u6 (val)
                        return u9.createElement(
                            Provider,
                            {value = a1.value},
                            u9.createElement(
                                u13,
                                nil,
                                u9.createElement(
                                    u13,
                                    nil,
                                    u9.createElement(
                                        Provider,
                                        nil,
                                        u9.createElement(
                                            u6,
                                            nil,
                                            function(a1) -- Line: 423; upvalues: u9 (upval)
                                                return u9.createElement(
                                                    "span",
                                                    {prop = "Result: " .. a1}
                                                )
                                            end
                                        )
                                    )
                                ),
                                u9.createElement(
                                    u13,
                                    nil,
                                    u9.createElement(
                                        u6,
                                        nil,
                                        function(a1) -- Line: 434; upvalues: u9 (upval)
                                            return u9.createElement(
                                                "span",
                                                {prop = "Result: " .. a1}
                                            )
                                        end
                                    )
                                )
                            )
                        )
                    end

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 2}
                        )
                    )

                    expect(u12).toFlushWithoutYielding()

                    ;(expect((u11.getChildren()))).toEqual({
                        {type = "span", prop = "Result: 4", hidden = false, children = {}},
                        {type = "span", prop = "Result: 2", hidden = false, children = {}},
                    })

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 3}
                        )
                    )

                    expect(u12).toFlushWithoutYielding()

                    ;(expect((u11.getChildren()))).toEqual({
                        {type = "span", prop = "Result: 6", hidden = false, children = {}},
                        {type = "span", prop = "Result: 3", hidden = false, children = {}},
                    })

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 4}
                        )
                    )

                    expect(u12).toFlushWithoutYielding()

                    ;(expect((u11.getChildren()))).toEqual({
                        {type = "span", prop = "Result: 8", hidden = false, children = {}},
                        {type = "span", prop = "Result: 4", hidden = false, children = {}},
                    })
                end
            )

            it(
                "compares context values with Object.is semantics",
                function() -- Line: 469; upvalues: u9 (upval), a2 (upval), u12 (upval), u11 (upval), expect (upval)
                    local u3 = u9.createContext(1)
                    local u6 = a2(u3)

                    local function Provider(a1) -- Line: 473; upvalues: u12 (upval), u9 (upval), u3 (val)
                        u12.unstable_yieldValue("Provider")
                        return u9.createElement(
                            u3.Provider,
                            {value = a1.value},
                            a1.children
                        )
                    end

                    local function Consumer(a1) -- Line: 480; upvalues: u12 (upval), u9 (upval), u6 (val)
                        u12.unstable_yieldValue("Consumer")
                        return u9.createElement(
                            u6,
                            nil,
                            function(a1) -- Line: 482; upvalues: u12 (upval), u9 (upval)
                                u12.unstable_yieldValue("Consumer render prop")
                                return u9.createElement(
                                    "span",
                                    {prop = "Result: " .. a1}
                                )
                            end
                        )
                    end

                    local u14 = u9.Component:extend("Indirection")

                    function u14.shouldComponentUpdate(a1) -- Line: 492
                        return false
                    end

                    function u14.render(a1) -- Line: 496; upvalues: u12 (upval)
                        u12.unstable_yieldValue("Indirection")
                        return a1.props.children
                    end

                    local function App(a1)
                        -- Line: 501
                        -- upvalues: u12 (upval), u9 (upval), Provider (val), u14 (val), Consumer (val)
                        u12.unstable_yieldValue("App")
                        return u9.createElement(
                            Provider,
                            {value = a1.value},
                            u9.createElement(u14, nil, u9.createElement(u14, nil, u9.createElement(Consumer)))
                        )
                    end

                    u11.render(
                        u9.createElement(
                            App,
                            {value = "NaN"}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({
                        "App",
                        "Provider",
                        "Indirection",
                        "Indirection",
                        "Consumer",
                        "Consumer render prop",
                    })

                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: NaN", hidden = false, children = {}}})

                    u11.render(
                        u9.createElement(
                            App,
                            {value = "NaN"}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({"App", "Provider"})
                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: NaN", hidden = false, children = {}}})
                end
            )

            it(
                "context unwinds when interrupted",
                function()
                    -- Line: 548
                    -- upvalues: u9 (upval), a2 (upval), Error (upval), u11 (upval), expect (upval), u12 (upval)
                    local Default = u9.createContext("Default")
                    local u6 = a2(Default)

                    local function Consumer(a1) -- Line: 552; upvalues: u9 (upval), u6 (val)
                        return u9.createElement(
                            u6,
                            nil,
                            function(a1) -- Line: 553; upvalues: u9 (upval)
                                return u9.createElement(
                                    "span",
                                    {prop = "Result: " .. a1}
                                )
                            end
                        )
                    end

                    local function BadRender() -- Line: 560; upvalues: Error (upval)
                        error(Error.new("Bad render"))
                    end

                    local u14 = u9.Component:extend("ErrorBoundary")

                    function u14.init(a1) -- Line: 568
                        a1.state = {error_ = ""}
                    end

                    function u14.componentDidCatch(a1, a2) -- Line: 572
                        a1.setState({error_ = a2})
                    end

                    function u14.render(a1) -- Line: 579
                        if a1.state.error_ then
                            return nil
                        end

                        return a1.props.children
                    end

                    u11.render(
                        u9.createElement(
                            function(a1)
                                -- Line: 586
                                -- upvalues: u9 (upval), Default (val), u14 (val), BadRender (val), Consumer (val)
                                return u9.createElement(
                                    u9.Fragment,
                                    nil,
                                    u9.createElement(
                                        Default.Provider,
                                        {value = "Does not unwind"},
                                        u9.createElement(
                                            u14,
                                            nil,
                                            u9.createElement(
                                                Default.Provider,
                                                {value = "Unwinds after BadRender throws"},
                                                u9.createElement(BadRender, nil)
                                            )
                                        ),
                                        u9.createElement(Consumer, nil)
                                    )
                                )
                            end,
                            {value = "A"}
                        )
                    )

                    expect(u12).toFlushWithoutYielding()
                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: Does not unwind", hidden = false, children = {}}})
                end
            )

            it(
                "does not re-render if there's an update in a child",
                function() -- Line: 619; upvalues: u9 (upval), a2 (upval), u12 (upval), u11 (upval), expect (upval)
                    local u3 = u9.createContext(0)
                    local u6 = a2(u3)
                    local u7 = nil
                    local u13 = u9.Component:extend("Child")

                    function u13.init(a1) -- Line: 625
                        a1.state = {step = 0}
                    end

                    function u13.render(a1) -- Line: 631; upvalues: u12 (upval), u9 (upval)
                        u12.unstable_yieldValue("Child")
                        return u9.createElement(
                            "span",
                            {
                                prop = "Context: "
                                    .. (tostring(a1.props.context))
                                        .. ", Step: " .. tostring(a1.state.step),
                            }
                        )
                    end

                    u11.render(
                        u9.createElement(
                            function(a1)
                                -- Line: 641
                                -- upvalues: u9 (upval), u3 (val), u6 (val), u12 (upval), u13 (val), u7 (ref)
                                return u9.createElement(
                                    u3.Provider,
                                    {value = a1.value},
                                    u9.createElement(
                                        u6,
                                        nil,
                                        function(a1)
                                            -- Line: 647
                                            -- upvalues: u12 (upval), u9 (upval), u13 (upval), u7 (upval)
                                            u12.unstable_yieldValue("Consumer render prop")
                                            return u9.createElement(
                                                u13,
                                                {
                                                    ref = function(a1) -- Line: 650; upvalues: u7 (upval)
                                                        return a1
                                                    end,
                                                    context = a1,
                                                }
                                            )
                                        end
                                    )
                                )
                            end,
                            {value = 1}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({"Consumer render prop", "Child"})
                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Context: 1, Step: 0", hidden = false, children = {}}})
                    u7:setState({step = 1})
                    ;(expect(u12)).toFlushAndYield({"Child"})
                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Context: 1, Step: 1", hidden = false, children = {}}})
                end
            )

            it(
                "consumer bails out if value is unchanged and something above bailed out",
                function() -- Line: 679; upvalues: u9 (upval), a2 (upval), u12 (upval), u11 (upval), expect (upval)
                    local u3 = u9.createContext(0)
                    local u6 = a2(u3)

                    local function renderChildValue(a1) -- Line: 683; upvalues: u12 (upval), u9 (upval)
                        u12.unstable_yieldValue("Consumer")
                        return u9.createElement(
                            "span",
                            {prop = a1}
                        )
                    end

                    local function ChildWithInlineRenderCallback()
                        -- Line: 690
                        -- upvalues: u12 (upval), u9 (upval), u6 (val), renderChildValue (val)
                        u12.unstable_yieldValue("ChildWithInlineRenderCallback")
                        return u9.createElement(
                            u6,
                            nil,
                            function(a1) -- Line: 693; upvalues: renderChildValue (upval)
                                return renderChildValue(a1)
                            end
                        )
                    end

                    local function ChildWithCachedRenderCallback()
                        -- Line: 698
                        -- upvalues: u12 (upval), u9 (upval), u6 (val), renderChildValue (val)
                        u12.unstable_yieldValue("ChildWithCachedRenderCallback")
                        return u9.createElement(u6, nil, renderChildValue)
                    end

                    local u15 = u9.PureComponent:extend("PureIndirection")

                    function u15.render(a1)
                        -- Line: 704
                        -- upvalues: u12 (upval), u9 (upval), ChildWithInlineRenderCallback (val)
                        -- upvalues: ChildWithCachedRenderCallback (val)
                        u12.unstable_yieldValue("PureIndirection")
                        return u9.createElement(u9.Fragment, nil, u9.createElement(ChildWithInlineRenderCallback), u9.createElement(ChildWithCachedRenderCallback))
                    end

                    local v1 = u9.Component:extend("App")

                    function v1.render(a1) -- Line: 715; upvalues: u12 (upval), u9 (upval), u3 (val), u15 (val)
                        u12.unstable_yieldValue("App")
                        return u9.createElement(
                            u3.Provider,
                            {value = a1.props.value},
                            u9.createElement(u15, nil)
                        )
                    end

                    u11.render(
                        u9.createElement(
                            v1,
                            {value = 1}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({
                        "App",
                        "PureIndirection",
                        "ChildWithInlineRenderCallback",
                        "Consumer",
                        "ChildWithCachedRenderCallback",
                        "Consumer",
                    })

                    ;(expect((u11.getChildren()))).toEqual({
                        {type = "span", prop = 1, hidden = false, children = {}},
                        {type = "span", prop = 1, hidden = false, children = {}},
                    })

                    u11.render(
                        u9.createElement(
                            v1,
                            {value = 1}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({"App"})

                    ;(expect((u11.getChildren()))).toEqual({
                        {type = "span", prop = 1, hidden = false, children = {}},
                        {type = "span", prop = 1, hidden = false, children = {}},
                    })

                    u11.render(
                        u9.createElement(
                            v1,
                            {value = 2}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({"App", "Consumer", "Consumer"})

                    ;(expect((u11.getChildren()))).toEqual({
                        {type = "span", prop = 2, hidden = false, children = {}},
                        {type = "span", prop = 2, hidden = false, children = {}},
                    })
                end
            )

            it(
                "context consumer doesn't bail out inside hidden subtree",
                function()
                    -- Line: 757
                    -- upvalues: u9 (upval), a2 (upval), LegacyHiddenDiv (upval), Text (upval), u11 (upval)
                    -- upvalues: expect (upval), u12 (upval)
                    local dark = u9.createContext("dark")
                    local u6 = a2(dark)

                    local function App(a1)
                        -- Line: 761
                        -- upvalues: u9 (upval), dark (val), LegacyHiddenDiv (upval), u6 (val), Text (upval)
                        return u9.createElement(
                            dark.Provider,
                            {value = a1.theme},
                            u9.createElement(
                                LegacyHiddenDiv,
                                {mode = "hidden"},
                                u9.createElement(
                                    u6,
                                    nil,
                                    function(a1) -- Line: 773; upvalues: u9 (upval), Text (upval)
                                        return u9.createElement(
                                            Text,
                                            {text = a1}
                                        )
                                    end
                                )
                            )
                        )
                    end

                    u11.render(
                        u9.createElement(
                            App,
                            {theme = "dark"}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({"dark"})
                    ;(expect((u11.getChildren())[1].children[1])).toEqual({type = "span", prop = "dark", hidden = false, children = {}})

                    u11.render(
                        u9.createElement(
                            App,
                            {theme = "light"}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({"light"})
                    ;(expect((u11.getChildren())[1].children[1])).toEqual({type = "span", prop = "light", hidden = false, children = {}})
                end
            )

            it(
                "does not run into an infinite loop",
                function()
                    -- Line: 796
                    -- upvalues: u9 (upval), a2 (upval), Array (upval), u11 (upval), expect (upval), u12 (upval)
                    local u3 = u9.createContext(nil)
                    local u6 = a2(u3)
                    local v1 = u9.Component:extend("App")

                    function v1.renderItem(a1, a2) -- Line: 801; upvalues: u9 (upval), u6 (val)
                        return u9.createElement(
                            "span",
                            {key = a2},
                            u9.createElement(
                                u6,
                                nil,
                                function() -- Line: 805; upvalues: u9 (upval)
                                    return u9.createElement("span", nil, "inner")
                                end
                            ),
                            u9.createElement("span", nil, "outer")
                        )
                    end

                    function v1:renderList() -- Line: 811; upvalues: Array (upval)
                        local v1 = Array.map(
                            {1, 2},
                            function(a1) -- Line: 812; upvalues: self (val)
                                return self:renderItem(a1)
                            end
                        )

                        if self.props.reverse then
                            Array.reverse(v1)
                        end

                        return v1
                    end

                    function v1.render(a1) -- Line: 820; upvalues: u9 (upval), u3 (val)
                        return u9.createElement(
                            u3.Provider,
                            {value = {}},
                            a1:renderList()
                        )
                    end

                    u11.render(
                        u9.createElement(
                            v1,
                            {reverse = false}
                        )
                    )

                    expect(u12).toFlushWithoutYielding()

                    u11.render(
                        u9.createElement(
                            v1,
                            {reverse = true}
                        )
                    )

                    expect(u12).toFlushWithoutYielding()

                    u11.render(
                        u9.createElement(
                            v1,
                            {reverse = false}
                        )
                    )

                    expect(u12).toFlushWithoutYielding()
                end
            )

            it(
                "does not skip some siblings",
                function() -- Line: 837; upvalues: u9 (upval), a2 (upval), u12 (upval), u11 (upval), expect (upval)
                    local u0 = nil
                    local u1 = nil
                    local u5 = u9.createContext(0)
                    local u8 = a2(u5)
                    local v1 = u9.Component:extend("App")

                    function v1.init(a1) -- Line: 843
                        a1.state = {step = 0}
                    end

                    function v1.render(a1)
                        -- Line: 847
                        -- upvalues: u12 (upval), u9 (upval), u5 (val), u0 (ref), u1 (ref)
                        u12.unstable_yieldValue("App")

                        local createElement = u9.createElement
                        local Provider = u5.Provider
                        local v1 = {value = a1.state.step}
                        local v2 = u9.createElement(u0)
                        local v3 = false

                        if 0 < a1.state.step then
                            v3 = u9.createElement(u1)
                        end

                        return createElement(Provider, v1, v2, v3)
                    end

                    u0 = u9.PureComponent:extend("StaticContent")

                    function u0.render(a1) -- Line: 858; upvalues: u9 (upval)
                        return u9.createElement(
                            u9.Fragment,
                            nil,
                            u9.createElement(
                                u9.Fragment,
                                nil,
                                u9.createElement(
                                    "span",
                                    {prop = "static 1"}
                                ),
                                u9.createElement(
                                    "span",
                                    {prop = "static 2"}
                                )
                            )
                        )
                    end

                    u1 = u9.PureComponent:extend("Indirection")

                    function u1.render(a1) -- Line: 872; upvalues: u9 (upval), u8 (val), u12 (upval)
                        return (u9.createElement(
                            u8,
                            nil,
                            function(a1) -- Line: 874; upvalues: u12 (upval), u9 (upval)
                                u12.unstable_yieldValue("Consumer")
                                return u9.createElement(
                                    "span",
                                    {prop = a1}
                                )
                            end
                        ))
                    end

                    local u33 = nil

                    u11.render(
                        u9.createElement(
                            v1,
                            {
                                ref = function(a1) -- Line: 884; upvalues: u33 (ref)
                                    u33 = a1
                                end,
                            }
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({"App"})

                    ;(expect((u11.getChildren()))).toEqual({
                        {type = "span", prop = "static 1", hidden = false, children = {}},
                        {type = "span", prop = "static 2", hidden = false, children = {}},
                    })

                    u33:setState({step = 1})
                    ;(expect(u12)).toFlushAndYield({"App", "Consumer"})

                    ;(expect((u11.getChildren()))).toEqual({
                        {type = "span", prop = "static 1", hidden = false, children = {}},
                        {type = "span", prop = "static 2", hidden = false, children = {}},
                        {type = "span", prop = 1, hidden = false, children = {}},
                    })

                    u33:setState({step = 2})
                    ;(expect(u12)).toFlushAndYield({"App", "Consumer"})

                    ;(expect((u11.getChildren()))).toEqual({
                        {type = "span", prop = "static 1", hidden = false, children = {}},
                        {type = "span", prop = "static 2", hidden = false, children = {}},
                        {type = "span", prop = 2, hidden = false, children = {}},
                    })
                end
            )
        end
    )

    describe(
        "Compatibility with old Roact's Context Consumer API",
        function() -- Line: 913; upvalues: it (upval), u9 (upval), expect (upval), u11 (upval), u12 (upval)
            it(
                "simple mount and update",
                function() -- Line: 914; upvalues: u9 (upval), expect (upval), u11 (upval), u12 (upval)
                    local u3 = u9.createContext(1)
                    local Consumer = u3.Consumer
                    local Fragment = u9.Fragment

                    local function App(a1)
                        -- Line: 920
                        -- upvalues: u9 (upval), u3 (val), Fragment (val), Consumer (val)
                        return u9.createElement(
                            u3.Provider,
                            {value = a1.value},
                            u9.createElement(
                                Fragment,
                                nil,
                                u9.createElement(
                                    Fragment,
                                    nil,
                                    u9.createElement(
                                        Consumer,
                                        {
                                            render = function(a1) -- Line: 931; upvalues: u9 (upval)
                                                return u9.createElement(
                                                    "span",
                                                    {prop = "Result: " .. tostring(a1)}
                                                )
                                            end,
                                        }
                                    )
                                )
                            )
                        )
                    end

                    ;(expect(function()
                        -- Line: 943
                        -- upvalues: u11 (upval), u9 (upval), App (val), expect (upval), u12 (upval)
                        u11.render(
                            u9.createElement(
                                App,
                                {value = 2}
                            )
                        )

                        expect(u12).toFlushWithoutYielding()
                    end)).toWarnDev({"Your Context.Consumer component is using legacy Roact syntax"})

                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: 2", hidden = false, children = {}}})

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 3}
                        )
                    )

                    expect(u12).toFlushWithoutYielding()
                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: 3", hidden = false, children = {}}})
                end
            )

            it(
                "propagates through shouldComponentUpdate false",
                function() -- Line: 957; upvalues: u9 (upval), u12 (upval), expect (upval), u11 (upval)
                    local u3 = u9.createContext(1)
                    local Consumer = u3.Consumer

                    local function Provider(a1) -- Line: 961; upvalues: u12 (upval), u9 (upval), u3 (val)
                        u12.unstable_yieldValue("Provider")
                        return u9.createElement(
                            u3.Provider,
                            {value = a1.value},
                            a1.children
                        )
                    end

                    local function Consumer_2(a1) -- Line: 970; upvalues: u12 (upval), u9 (upval), Consumer (val)
                        u12.unstable_yieldValue("Consumer")
                        return u9.createElement(
                            Consumer,
                            {
                                render = function(a1) -- Line: 973; upvalues: u12 (upval), u9 (upval)
                                    u12.unstable_yieldValue("Consumer render prop")
                                    return u9.createElement(
                                        "span",
                                        {prop = "Result: " .. tostring(a1)}
                                    )
                                end,
                            }
                        )
                    end

                    local u12_2 = u9.Component:extend("Indirection")

                    function u12_2.shouldComponentUpdate(a1) -- Line: 985
                        return false
                    end

                    function u12_2.render(a1) -- Line: 988; upvalues: u12 (upval)
                        u12.unstable_yieldValue("Indirection")
                        return a1.props.children
                    end

                    local function App(a1)
                        -- Line: 993
                        -- upvalues: u12 (upval), u9 (upval), Provider (val), u12_2 (val), Consumer_2 (val)
                        u12.unstable_yieldValue("App")
                        return u9.createElement(
                            Provider,
                            {value = a1.value},
                            u9.createElement(u12_2, nil, u9.createElement(u12_2, nil, u9.createElement(Consumer_2)))
                        )
                    end

                    ;(expect(function()
                        -- Line: 1010
                        -- upvalues: u11 (upval), u9 (upval), App (val), expect (upval), u12 (upval)
                        u11.render(
                            u9.createElement(
                                App,
                                {value = 2}
                            )
                        )

                        ;(expect(u12)).toFlushAndYield({
                            "App",
                            "Provider",
                            "Indirection",
                            "Indirection",
                            "Consumer",
                            "Consumer render prop",
                        })
                    end)).toWarnDev({"Your Context.Consumer component is using legacy Roact syntax"})

                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: 2", hidden = false, children = {}}})

                    u11.render(
                        u9.createElement(
                            App,
                            {value = 3}
                        )
                    )

                    ;(expect(u12)).toFlushAndYield({"App", "Provider", "Consumer render prop"})
                    ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Result: 3", hidden = false, children = {}}})
                end
            )
        end
    )
end

sharedContextTests(
    "Context.Consumer",
    function(a1) -- Line: 1039
        return a1.Consumer
    end
)

sharedContextTests(
    "useContext inside function component",
    function(a1) -- Line: 1042; upvalues: u10 (ref)
        return function(a1_2) -- Line: 1043; upvalues: u10 (upval), a1 (val)
            return a1_2.children((u10(a1)))
        end
    end
)

sharedContextTests(
    "useContext inside forwardRef component",
    function(a1) -- Line: 1049; upvalues: u9 (ref), u10 (ref)
        return u9.forwardRef(function(a1_2, a2) -- Line: 1050; upvalues: u10 (upval), a1 (val)
            return a1_2.children((u10(a1)))
        end)
    end
)

sharedContextTests(
    "useContext inside memoized function component",
    function(a1) -- Line: 1057; upvalues: u9 (ref), u10 (ref)
        return u9.memo(function(a1_2) -- Line: 1058; upvalues: u10 (upval), a1 (val)
            return a1_2.children((u10(a1)))
        end)
    end
)

sharedContextTests(
    "readContext(Context) inside class component",
    function(a1) -- Line: 1064; upvalues: u9 (ref)
        local v1 = u9.Component:extend("Consumer")

        function v1.render(a1_2) -- Line: 1067; upvalues: a1 (val), u9 (upval)
            return a1_2.props.children((u9.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher.current.readContext(a1, nil)))
        end

        return v1
    end
)

sharedContextTests(
    "readContext(Context) inside pure class component",
    function(a1) -- Line: 1074; upvalues: u9 (ref)
        local v1 = u9.PureComponent:extend("Consumer")

        function v1.render(a1_2) -- Line: 1077; upvalues: a1 (val), u9 (upval)
            return a1_2.props.children((u9.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher.current.readContext(a1, nil)))
        end

        return v1
    end
)

describe(
    "Context.Provider",
    function()
        -- Line: 1085
        -- upvalues: it (val), u9 (ref), u11 (ref), expect (val), u12 (ref), jest (val), Parent (val)
        it(
            "warns if no value prop provided",
            function() -- Line: 1086; upvalues: u9 (upval), u11 (upval), expect (upval), u12 (upval)
                local v1 = u9.createContext()
                u11.render(
                    u9.createElement(
                        v1.Provider,
                        {anyPropNameOtherThanValue = "value could be anything"}
                    )
                )

                expect(function() -- Line: 1096; upvalues: expect (upval), u12 (upval)
                    expect(u12).toFlushWithoutYielding()
                end).toErrorDev(
                    "The `value` prop is required for the `<Context.Provider>`. Did you misspell it or forget to pass it?",
                    {withoutStack = true}
                )
            end
        )

        it(
            "warns if multiple renderers concurrently render the same context",
            function()
                -- Line: 1106
                -- upvalues: u9 (upval), u12 (upval), u11 (upval), expect (upval), jest (upval), Parent (upval)
                local u3 = u9.createContext(0)

                local function Foo(a1) -- Line: 1109; upvalues: u12 (upval)
                    u12.unstable_yieldValue("Foo")
                    return nil
                end

                local function App(a1) -- Line: 1114; upvalues: u9 (upval), u3 (val), Foo (val)
                    return (u9.createElement(
                        u3.Provider,
                        {value = a1.value},
                        {
                            u9.createElement(
                                Foo,
                                {key = 1}
                            ),
                            u9.createElement(
                                Foo,
                                {key = 2}
                            ),
                        }
                    ))
                end

                u11.render(
                    u9.createElement(
                        App,
                        {value = 1}
                    )
                )

                ;(expect(u12)).toFlushAndYieldThrough({"Foo"})
                jest.resetModules()

                u9 = require(Parent.React)
                u11 = require(Parent.Dev.ReactNoopRenderer)
                u12 = require(Parent.Scheduler)

                u11.render(
                    u9.createElement(
                        App,
                        {value = 1}
                    )
                )

                expect(function() -- Line: 1139; upvalues: expect (upval), u12 (upval)
                    (expect(u12)).toFlushAndYield({"Foo", "Foo"})
                end).toErrorDev("Detected multiple renderers concurrently rendering the same context provider. This is currently unsupported")
            end
        )

        it(
            "provider bails out if children and value are unchanged (like sCU)",
            function() -- Line: 1147; upvalues: u9 (upval), u12 (upval), u11 (upval), expect (upval)
                local u3 = u9.createContext(0)
                local u8 = u9.createElement(function() -- Line: 1150; upvalues: u12 (upval), u9 (upval)
                    u12.unstable_yieldValue("Child")
                    return u9.createElement(
                        "span",
                        {prop = "Child"}
                    )
                end)

                local function App(a1) -- Line: 1157; upvalues: u12 (upval), u9 (upval), u3 (val), u8 (val)
                    u12.unstable_yieldValue("App")
                    return u9.createElement(
                        u3.Provider,
                        {value = a1.value},
                        u8
                    )
                end

                u11.render(
                    u9.createElement(
                        App,
                        {value = 1}
                    )
                )

                ;(expect(u12)).toFlushAndYield({"App", "Child"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Child", hidden = false, children = {}}})

                u11.render(
                    u9.createElement(
                        App,
                        {value = 1}
                    )
                )

                ;(expect(u12)).toFlushAndYield({"App"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Child", hidden = false, children = {}}})
            end
        )

        it(
            "provider does not bail out if legacy context changed above",
            function() -- Line: 1180; upvalues: u9 (upval), u12 (upval), u11 (upval), expect (upval)
                local u3 = u9.createContext(0)
                local v1 = u9.createElement(function() -- Line: 1183; upvalues: u12 (upval), u9 (upval)
                    u12.unstable_yieldValue("Child")
                    return u9.createElement(
                        "span",
                        {prop = "Child"}
                    )
                end)
                local v2 = u9.Component:extend("LegacyProvider")
                v2.childContextTypes = {
                    legacyValue = function() -- Line: 1192
                        return nil
                    end,
                }

                function v2.init(a1) -- Line: 1196
                    a1.state = {legacyValue = 1}
                end

                function v2.getChildContext(a1) -- Line: 1199
                    return {legacyValue = a1.state.legacyValue}
                end

                function v2.render(a1) -- Line: 1202; upvalues: u12 (upval)
                    u12.unstable_yieldValue("LegacyProvider")
                    return a1.props.children
                end

                local v3 = u9.Component:extend("App")

                function v3.init(a1) -- Line: 1208
                    a1.state = {value = 1}
                end

                function v3.render(a1) -- Line: 1211; upvalues: u12 (upval), u9 (upval), u3 (val)
                    u12.unstable_yieldValue("App")
                    return u9.createElement(
                        u3.Provider,
                        {value = a1.state.value},
                        a1.props.children
                    )
                end

                local v4 = u9.createRef()
                local v5 = u9.createRef()

                u11.render(
                    u9.createElement(
                        v2,
                        {ref = v4},
                        u9.createElement(
                            v3,
                            {value = 1, ref = v5},
                            v1
                        )
                    )
                )

                expect(function() -- Line: 1231; upvalues: expect (upval), u12 (upval)
                    (expect(u12)).toFlushAndYield({"LegacyProvider", "App", "Child"})
                end).toErrorDev("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: LegacyProvider")

                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Child", hidden = false, children = {}}})
                v5.current:setState({value = 1})
                ;(expect(u12)).toFlushAndYield({"App"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Child", hidden = false, children = {}}})
                v4.current:setState({value = 1})
                ;(expect(u12)).toFlushAndYield({"LegacyProvider", "App", "Child"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Child", hidden = false, children = {}}})
                v5.current:setState({value = 1})
                ;(expect(u12)).toFlushAndYield({"App"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Child", hidden = false, children = {}}})
            end
        )
    end
)

describe(
    "Context.Consumer",
    function() -- Line: 1258; upvalues: it (val), u9 (ref), u11 (ref), expect (val), u12 (ref), Text (val)
        it(
            "warns if child is not a function",
            function() -- Line: 1259; upvalues: u9 (upval), u11 (upval), expect (upval), u12 (upval)
                local v1 = u9.createContext(0)
                u11.render(u9.createElement(v1.Consumer))
                expect(u12).toFlushAndThrow("attempt to call a nil value")
            end
        )

        it(
            "can read other contexts inside consumer render prop",
            function() -- Line: 1276; upvalues: u9 (upval), Text (upval), u11 (upval), expect (upval), u12 (upval)
                local u3 = u9.createContext(0)
                local u7 = u9.createContext(0)

                local function FooAndBar() -- Line: 1280; upvalues: u9 (upval), u3 (val), u7 (val), Text (upval)
                    return u9.createElement(
                        u3.Consumer,
                        nil,
                        function(a1) -- Line: 1281; upvalues: u7 (upval), u9 (upval), Text (upval)
                            return u9.createElement(
                                Text,
                                {
                                    text = "Foo: "
                                        .. (tostring(a1))
                                            .. ", Bar: "
                                                .. tostring((u9.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher.current.readContext(u7, nil))),
                                }
                            )
                        end
                    )
                end

                local u14 = u9.Component:extend("Indirection")

                function u14.shouldComponentUpdate(a1) -- Line: 1291
                    return false
                end

                function u14.render(a1) -- Line: 1294
                    return a1.props.children
                end

                local function App(a1)
                    -- Line: 1298
                    -- upvalues: u9 (upval), u3 (val), u7 (val), u14 (val), FooAndBar (val)
                    return u9.createElement(
                        u3.Provider,
                        {value = a1.foo},
                        u9.createElement(
                            u7.Provider,
                            {value = a1.bar},
                            u9.createElement(u14, nil, u9.createElement(FooAndBar))
                        )
                    )
                end

                u11.render(
                    u9.createElement(
                        App,
                        {foo = 1, bar = 1}
                    )
                )

                ;(expect(u12)).toFlushAndYield({"Foo: 1, Bar: 1"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Foo: 1, Bar: 1", hidden = false, children = {}}})

                u11.render(
                    u9.createElement(
                        App,
                        {foo = 2, bar = 1}
                    )
                )

                ;(expect(u12)).toFlushAndYield({"Foo: 2, Bar: 1"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Foo: 2, Bar: 1", hidden = false, children = {}}})

                u11.render(
                    u9.createElement(
                        App,
                        {foo = 2, bar = 2}
                    )
                )

                ;(expect(u12)).toFlushAndYield({"Foo: 2, Bar: 2"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "Foo: 2, Bar: 2", hidden = false, children = {}}})
            end
        )

        it(
            "consumer does not bail out if there were no bailouts above it",
            function() -- Line: 1332; upvalues: u9 (upval), u12 (upval), u11 (upval), expect (upval)
                local u3 = u9.createContext(0)
                local Consumer = u3.Consumer
                local v1 = u9.Component:extend("App")

                function v1.init(a1) -- Line: 1337
                    a1.state = {text = "hello"}
                end

                function v1:renderConsumer(a2) -- Line: 1343; upvalues: u12 (upval), u9 (upval)
                    u12.unstable_yieldValue("App#renderConsumer")
                    return u9.createElement(
                        "span",
                        {prop = self.state.text}
                    )
                end

                function v1.render(a1) -- Line: 1348; upvalues: u12 (upval), u9 (upval), u3 (val), Consumer (val)
                    u12.unstable_yieldValue("App")
                    return u9.createElement(
                        u3.Provider,
                        {value = a1.props.value},
                        u9.createElement(
                            Consumer,
                            nil,
                            function(a1_2) -- Line: 1353; upvalues: a1 (val)
                                return a1:renderConsumer(a1_2)
                            end
                        )
                    )
                end

                local u14 = nil

                u11.render(
                    u9.createElement(
                        v1,
                        {
                            value = 1,
                            ref = function(a1) -- Line: 1363; upvalues: u14 (ref)
                                u14 = a1
                            end,
                        }
                    )
                )

                ;(expect(u12)).toFlushAndYield({"App", "App#renderConsumer"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "hello", hidden = false, children = {}}})
                u14:setState({text = "goodbye"})
                ;(expect(u12)).toFlushAndYield({"App", "App#renderConsumer"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "goodbye", hidden = false, children = {}}})
            end
        )

        it(
            "warns once if using legacy Roact render prop",
            function() -- Line: 1377; upvalues: u9 (upval), u11 (upval), expect (upval), u12 (upval)
                local u2 = u9.createContext()

                local function renderContext() -- Line: 1380; upvalues: u11 (upval), u9 (upval), u2 (val)
                    u11.render(
                        u9.createElement(
                            u2.Provider,
                            {value = 1},
                            u9.createElement(
                                u2.Consumer,
                                {
                                    render = function(a1) -- Line: 1386; upvalues: u9 (upval)
                                        return u9.createElement(
                                            "span",
                                            {prop = "Result: " .. tostring(a1)}
                                        )
                                    end,
                                }
                            )
                        )
                    )
                end

                renderContext()

                expect(function() -- Line: 1398; upvalues: expect (upval), u12 (upval)
                    expect(u12).toFlushWithoutYielding()
                end).toWarnDev(
                    "Warning: Your Context.Consumer component is using legacy Roact syntax, which won't be supported in future versions of Roact. \nPlease provide no props and supply the 'render' function as a child (the 3rd argument of createElement). For example: \n       createElement(ContextConsumer, {render = function(...) end})\nbecomes:\n       createElement(ContextConsumer, nil, function(...) end)\nFor more info, reference the React documentation here: \nhttps://reactjs.org/docs/context.html#contextconsumer",
                    {withoutStack = true}
                )

                u11.render(
                    u9.createElement(
                        u2.Provider,
                        {value = 1},
                        u9.createElement(
                            u2.Consumer,
                            {
                                render = function(a1) -- Line: 1415; upvalues: u9 (upval)
                                    return u9.createElement(
                                        "span",
                                        {prop = "Result: " .. tostring(a1)}
                                    )
                                end,
                            }
                        )
                    )
                )

                renderContext()

                expect(function() -- Line: 1427; upvalues: expect (upval), u12 (upval)
                    expect(u12).toFlushWithoutYielding()
                end).toWarnDev({})
            end
        )
    end
)

describe(
    "readContext",
    function() -- Line: 1433; upvalues: it (val), u9 (ref), Text (val), u11 (ref), expect (val), u12 (ref)
        it.skip(
            "can read the same context multiple times in the same function",
            function() -- Line: 1437; upvalues: u9 (upval), Text (upval), u11 (upval), expect (upval), u12 (upval)
                local u4 = u9.createContext(
                    {foo = 0, bar = 0, baz = 0},
                    function(a1, a2) -- Line: 1438
                        local v1 = 0

                        if a1.foo ~= a2.foo then
                            v1 = bit32.bor(v1, 1)
                        end

                        if a1.bar ~= a2.bar then
                            v1 = bit32.bor(v1, 2)
                        end

                        if a1.baz ~= a2.baz then
                            v1 = bit32.bor(v1, 4)
                        end

                        return v1
                    end
                )

                local function Provider(a1) -- Line: 1452; upvalues: u9 (upval), u4 (val)
                    return u9.createElement(
                        u4.Provider,
                        {value = {foo = a1.foo, bar = a1.bar, baz = a1.baz}},
                        a1.children
                    )
                end

                local function FooAndBar() -- Line: 1460; upvalues: u4 (val), u9 (upval), Text (upval)
                    return u9.createElement(
                        Text,
                        {
                            text = "Foo: "
                                .. (tostring(u9.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher.current.readContext(u4, 1).foo))
                                    .. ", Bar: "
                                        .. tostring((u9.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher.current.readContext(u4, 2)).bar),
                        }
                    )
                end

                local function Baz() -- Line: 1471; upvalues: u4 (val), u9 (upval), Text (upval)
                    return u9.createElement(
                        Text,
                        {
                            text = "Baz: "
                                .. tostring((u9.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher.current.readContext(u4, 1)).baz),
                        }
                    )
                end

                local u13 = u9.Component:extend("Indirection")

                function u13.shouldComponentUpdate(a1) -- Line: 1478
                    return false
                end

                function u13.render(a1) -- Line: 1481
                    return a1.props.children
                end

                local function App(a1)
                    -- Line: 1485
                    -- upvalues: u9 (upval), Provider (val), u13 (val), FooAndBar (val), Baz (val)
                    return u9.createElement(
                        Provider,
                        {foo = a1.foo, bar = a1.bar, baz = a1.baz},
                        u9.createElement(u13, nil, u9.createElement(u13, nil, u9.createElement(FooAndBar)), u9.createElement(u13, nil, u9.createElement(Baz)))
                    )
                end

                u11.render(
                    u9.createElement(
                        App,
                        {foo = 1, bar = 1, baz = 1}
                    )
                )

                ;(expect(u12)).toFlushAndYield({"Foo: 1, Bar: 1", "Baz: 1"})

                ;(expect((u11.getChildren()))).toEqual({
                    {type = "span", prop = "Foo: 1, Bar: 1", hidden = false, children = {}},
                    {type = "span", prop = "Baz: 1", hidden = false, children = {}},
                })

                u11.render(
                    u9.createElement(
                        App,
                        {foo = 2, bar = 1, baz = 1}
                    )
                )

                ;(expect(u12)).toFlushAndYield({"Foo: 2, Bar: 1"})

                ;(expect((u11.getChildren()))).toEqual({
                    {type = "span", prop = "Foo: 2, Bar: 1", hidden = false, children = {}},
                    {type = "span", prop = "Baz: 1", hidden = false, children = {}},
                })

                u11.render(
                    u9.createElement(
                        App,
                        {foo = 2, bar = 2, baz = 1}
                    )
                )

                ;(expect(u12)).toFlushAndYield({"Foo: 2, Bar: 2"})

                ;(expect((u11.getChildren()))).toEqual({
                    {type = "span", prop = "Foo: 2, Bar: 2", hidden = false, children = {}},
                    {type = "span", prop = "Baz: 1", hidden = false, children = {}},
                })

                u11.render(
                    u9.createElement(
                        App,
                        {foo = 2, bar = 2, baz = 2}
                    )
                )

                ;(expect(u12)).toFlushAndYield({"Baz: 2"})

                ;(expect((u11.getChildren()))).toEqual({
                    {type = "span", prop = "Foo: 2, Bar: 2", hidden = false, children = {}},
                    {type = "span", prop = "Baz: 2", hidden = false, children = {}},
                })
            end
        )

        it(
            "does not bail out if there were no bailouts above it",
            function() -- Line: 1535; upvalues: u9 (upval), u12 (upval), u11 (upval), expect (upval)
                local u3 = u9.createContext(0)
                local u9_2 = u9.Component:extend("Consumer")

                function u9_2.render(a1) -- Line: 1538; upvalues: u3 (val), u9 (upval)
                    return a1.props.children((u9.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher.current.readContext(u3, nil)))
                end

                local v1 = u9.Component:extend("App")

                function v1.init(a1) -- Line: 1545
                    a1.state = {text = "hello"}
                end

                function v1:renderConsumer(a2) -- Line: 1551; upvalues: u12 (upval), u9 (upval)
                    u12.unstable_yieldValue("App#renderConsumer")
                    return u9.createElement(
                        "span",
                        {prop = self.state.text}
                    )
                end

                function v1.render(a1) -- Line: 1556; upvalues: u12 (upval), u9 (upval), u3 (val), u9_2 (val)
                    u12.unstable_yieldValue("App")
                    return u9.createElement(
                        u3.Provider,
                        {value = a1.props.value},
                        u9.createElement(
                            u9_2,
                            nil,
                            function(a1_2) -- Line: 1561; upvalues: a1 (val)
                                return a1:renderConsumer(a1_2)
                            end
                        )
                    )
                end

                local u20 = nil

                u11.render(
                    u9.createElement(
                        v1,
                        {
                            value = 1,
                            ref = function(a1) -- Line: 1571; upvalues: u20 (ref)
                                u20 = a1
                            end,
                        }
                    )
                )

                ;(expect(u12)).toFlushAndYield({"App", "App#renderConsumer"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "hello", hidden = false, children = {}}})
                u20:setState({text = "goodbye"})
                ;(expect(u12)).toFlushAndYield({"App", "App#renderConsumer"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "goodbye", hidden = false, children = {}}})
            end
        )

        it(
            "warns when reading context inside render phase class setState updater",
            function() -- Line: 1584; upvalues: u9 (upval), u11 (upval), expect (upval), u12 (upval)
                local light = u9.createContext("light")
                local v1 = u9.Component:extend("Cls")

                function v1.init(a1) -- Line: 1588
                    a1.state = {}
                end

                function v1.render(a1) -- Line: 1592; upvalues: light (val), u9 (upval)
                    a1:setState(function() -- Line: 1593; upvalues: light (upval), u9 (upval)
                        local v1 = light
                        u9.__SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED.ReactCurrentDispatcher.current.readContext(v1, nil)
                    end)
                    return nil
                end

                u11.render(u9.createElement(v1))

                ;(expect(function() -- Line: 1600; upvalues: expect (upval), u12 (upval)
                    expect(u12).toFlushWithoutYielding()
                end)).toErrorDev({
                    "Context can only be read while React is rendering",
                    "Context can only be read while React is rendering",
                    "Cannot update during an existing state transition",
                })
            end
        )
    end
)

describe(
    "useContext",
    function() -- Line: 1611; upvalues: it (val), u9 (ref), u10 (ref), u11 (ref), expect (val), u12 (ref)
        it(
            "throws when used in a class component",
            function() -- Line: 1612; upvalues: u9 (upval), u10 (upval), u11 (upval), expect (upval), u12 (upval)
                local u3 = u9.createContext(0)
                local v1 = u9.Component:extend("Foo")

                function v1.render(a1) -- Line: 1615; upvalues: u10 (upval), u3 (val)
                    return u10(u3)
                end

                u11.render(u9.createElement(v1))
                expect(u12).toFlushAndThrow("Invalid hook call. Hooks can only be called inside of the body of a function component. This could happen for one of the following reasons:\n1. You might have mismatching versions of React and the renderer (such as React DOM)\n2. You might be breaking the Rules of Hooks\n3. You might have more than one copy of React in the same app\nSee https://reactjs.org/link/invalid-hook-call for tips about how to debug and fix this problem.")
            end
        )

        it(
            "warns when passed a consumer",
            function() -- Line: 1630; upvalues: u9 (upval), u10 (upval), u11 (upval), expect (upval), u12 (upval)
                local u3 = u9.createContext(0)
                u11.render(
                    u9.createElement(function() -- Line: 1632; upvalues: u10 (upval), u3 (val)
                        return u10(u3.Consumer)
                    end)
                )

                expect(function() -- Line: 1637; upvalues: expect (upval), u12 (upval)
                    expect(u12).toFlushWithoutYielding()
                end).toErrorDev("Calling useContext(Context.Consumer) is not supported, may cause bugs, and will be removed in a future major release. Did you mean to call useContext(Context) instead?")
            end
        )

        it(
            "warns when passed a provider",
            function() -- Line: 1646; upvalues: u9 (upval), u10 (upval), u11 (upval), expect (upval), u12 (upval)
                local u3 = u9.createContext(0)
                u11.render(
                    u9.createElement(function() -- Line: 1648; upvalues: u10 (upval), u3 (val)
                        u10(u3.Provider)
                        return nil
                    end)
                )

                expect(function() -- Line: 1654; upvalues: expect (upval), u12 (upval)
                    expect(u12).toFlushWithoutYielding()
                end).toErrorDev("Calling useContext(Context.Provider) is not supported. Did you mean to call useContext(Context) instead?")
            end
        )

        it(
            "does not bail out if there were no bailouts above it",
            function() -- Line: 1667; upvalues: u9 (upval), u10 (upval), u12 (upval), u11 (upval), expect (upval)
                local u3 = u9.createContext(0)

                local function Consumer(a1) -- Line: 1670; upvalues: u10 (upval), u3 (val)
                    return a1.children((u10(u3)))
                end

                local v1 = u9.Component:extend("App")

                function v1.init(a1) -- Line: 1678
                    a1.state = {text = "hello"}
                end

                function v1:renderConsumer(a2) -- Line: 1684; upvalues: u12 (upval), u9 (upval)
                    u12.unstable_yieldValue("App#renderConsumer")
                    return u9.createElement(
                        "span",
                        {prop = self.state.text}
                    )
                end

                function v1.render(a1) -- Line: 1689; upvalues: u12 (upval), u9 (upval), u3 (val), Consumer (val)
                    u12.unstable_yieldValue("App")
                    return u9.createElement(
                        u3.Provider,
                        {value = a1.props.value},
                        u9.createElement(
                            Consumer,
                            nil,
                            function(a1_2) -- Line: 1694; upvalues: a1 (val)
                                return a1:renderConsumer(a1_2)
                            end
                        )
                    )
                end

                local u14 = nil

                u11.render(
                    u9.createElement(
                        v1,
                        {
                            value = 1,
                            ref = function(a1) -- Line: 1704; upvalues: u14 (ref)
                                u14 = a1
                            end,
                        }
                    )
                )

                ;(expect(u12)).toFlushAndYield({"App", "App#renderConsumer"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "hello", hidden = false, children = {}}})
                u14:setState({text = "goodbye"})
                ;(expect(u12)).toFlushAndYield({"App", "App#renderConsumer"})
                ;(expect((u11.getChildren()))).toEqual({{type = "span", prop = "goodbye", hidden = false, children = {}}})
            end
        )
    end
)

it(
    "should warn with an error message when using context as a consumer in DEV",
    function() -- Line: 1724; upvalues: u9 (ref), expect (val), u11 (ref), u12 (ref)
        local u3 = u9.createContext({value = "bar-initial"})

        local function Component() -- Line: 1728; upvalues: u9 (upval), u3 (val), u3 (val)
            return u9.createElement(
                u9.Fragment,
                nil,
                u9.createElement(
                    u3.Provider,
                    {value = "bar-updated"},
                    u9.createElement(
                        u3,
                        nil,
                        function(a1) -- Line: 1735; upvalues: u9 (upval)
                            return u9.createElement(
                                "div",
                                {expected = "bar-updated", actual = a1}
                            )
                        end
                    )
                )
            )
        end

        expect(function()
            -- Line: 1745
            -- upvalues: u11 (upval), u9 (upval), Component (val), expect (upval), u12 (upval)
            u11.render(u9.createElement(Component))
            expect(u12).toFlushWithoutYielding()
        end).toErrorDev("Warning: Rendering <Context> directly is not supported and will be removed in a future major release. Did you mean to render <Context.Consumer> instead?")
    end
)