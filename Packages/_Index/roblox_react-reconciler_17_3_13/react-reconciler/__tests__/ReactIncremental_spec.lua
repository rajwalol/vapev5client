-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactIncremental.spec"]
-- Decompile time: 161.06 ms

local Parent = script.Parent.Parent.Parent
local Error = require(Parent.LuauPolyfill).Error
local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local u13 = nil
local u14 = nil
local u15 = nil
local HttpService = game:GetService("HttpService")
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local xit = JestGlobals.xit
local jest = JestGlobals.jest

local function propTypes(a1, a2) -- Line: 33; upvalues: Error (val)
    if a1 == nil then
        return nil
    end

    if type(a1) ~= a2 then
        return Error("expected " .. a2)
    end

    return nil
end

local u36 = {
    number = function(a1, a2) -- Line: 43; upvalues: propTypes (val)
        return propTypes(a1[a2], "number")
    end,
    string = function(a1, a2) -- Line: 46; upvalues: propTypes (val)
        return propTypes(a1[a2], "string")
    end,
}

describe(
    "ReactIncremental",
    function()
        -- Line: 52
        -- upvalues: beforeEach (val), jest (val), u13 (ref), Parent (val), u14 (ref), u15 (ref), HttpService (val)
        -- upvalues: it (val), expect (val), u36 (ref), ReactFeatureFlags (val), xit (val), Error (val)
        beforeEach(function()
            -- Line: 53
            -- upvalues: jest (upval), u13 (upval), Parent (upval), u14 (upval), u15 (upval)
            jest.resetModules()

            u13 = require(Parent.React)
            u14 = require(Parent.Dev.ReactNoopRenderer)
            u15 = require(Parent.Scheduler)
        end)

        local function LegacyHiddenDiv(a1) -- Line: 63; upvalues: u13 (upval)
            local children = a1.children
            local mode = a1.mode

            return u13.createElement(
                "div",
                {hidden = mode == "hidden"},
                u13.createElement(
                    u13.unstable_LegacyHidden,
                    {mode = if mode ~= "hidden" then mode else "unstable-defer-without-hiding"},
                    children
                )
            )
        end

        local function JSONStringify(a1) -- Line: 85; upvalues: HttpService (upval)
            local v1 = HttpService:JSONEncode(a1)

            if v1 == "[]" then
                v1 = "{}"
            end

            return v1
        end

        it(
            "should render a simple component",
            function() -- Line: 93; upvalues: u13 (upval), u14 (upval), expect (upval), u15 (upval)
                local function Bar() -- Line: 94; upvalues: u13 (upval)
                    return u13.createElement("div", nil, "Hello World")
                end

                u14.render(
                    u13.createElement(function() -- Line: 97; upvalues: u13 (upval), Bar (val)
                        return u13.createElement(
                            Bar,
                            {isBar = true}
                        )
                    end)
                )

                expect(u15).toFlushWithoutYielding()
            end
        )

        it(
            "should render a simple component, in steps if needed",
            function() -- Line: 104; upvalues: u15 (upval), u13 (upval), u14 (upval), expect (upval)
                local function Bar() -- Line: 105; upvalues: u15 (upval), u13 (upval)
                    u15.unstable_yieldValue("Bar")
                    return u13.createElement("span", nil, u13.createElement("div", nil, "Hello World"))
                end

                u14.render(
                    u13.createElement(function() -- Line: 114; upvalues: u15 (upval), u13 (upval), Bar (val)
                        u15.unstable_yieldValue("Foo")
                        return {
                            u13.createElement(
                                Bar,
                                {key = "a", isBar = true}
                            ),
                            u13.createElement(
                                Bar,
                                {key = "b", isBar = true}
                            ),
                        }
                    end),
                    function() -- Line: 130; upvalues: u15 (upval)
                        u15.unstable_yieldValue("callback")
                    end
                )

                ;(expect((u14.flushNextYield()))).toEqual({"Foo"})
                ;(expect(u15)).toFlushAndYield({"Bar", "Bar", "callback"})
            end
        )

        it(
            "updates a previous render",
            function() -- Line: 146; upvalues: u15 (upval), u13 (upval), u14 (upval), expect (upval)
                local function Content(a1) -- Line: 152; upvalues: u15 (upval), u13 (upval)
                    u15.unstable_yieldValue("Content")
                    return u13.createElement("div", nil, a1.children)
                end

                local u6 = u13.createElement(function() -- Line: 147; upvalues: u15 (upval), u13 (upval)
                    u15.unstable_yieldValue("Header")
                    return u13.createElement("h1", nil, "Hi")
                end)
                local u11 = (u13.createElement(function() -- Line: 157; upvalues: u15 (upval), u13 (upval)
                    u15.unstable_yieldValue("Footer")
                    return u13.createElement("footer", nil, "Bye")
                end))

                local function Foo(a1)
                    -- Line: 166
                    -- upvalues: u15 (upval), u13 (upval), u6 (val), Content (val), u11 (val)
                    u15.unstable_yieldValue("Foo")
                    return u13.createElement("div", nil, u6, u13.createElement(Content, nil, a1.text), u11)
                end

                u14.render(
                    u13.createElement(
                        Foo,
                        {text = "foo"}
                    ),
                    function() -- Line: 182; upvalues: u15 (upval)
                        return u15.unstable_yieldValue("renderCallbackCalled")
                    end
                )

                ;(expect(u15)).toFlushAndYield({"Foo", "Header", "Content", "Footer", "renderCallbackCalled"})

                u14.render(
                    u13.createElement(
                        Foo,
                        {text = "bar"}
                    ),
                    function() -- Line: 197; upvalues: u15 (upval)
                        return u15.unstable_yieldValue("firstRenderCallbackCalled")
                    end
                )

                u14.render(
                    u13.createElement(
                        Foo,
                        {text = "bar"}
                    ),
                    function() -- Line: 205; upvalues: u15 (upval)
                        return u15.unstable_yieldValue("secondRenderCallbackCalled")
                    end
                )

                ;(expect(u15)).toFlushAndYield({"Foo", "Content", "firstRenderCallbackCalled", "secondRenderCallbackCalled"})
            end
        )

        it(
            "can cancel partially rendered work and restart",
            function() -- Line: 221; upvalues: u15 (upval), u13 (upval), u14 (upval), expect (upval)
                local function Bar(a1) -- Line: 222; upvalues: u15 (upval), u13 (upval)
                    u15.unstable_yieldValue("Bar")
                    return u13.createElement("div", nil, a1.children)
                end

                local function Foo(a1) -- Line: 227; upvalues: u15 (upval), u13 (upval), Bar (val)
                    u15.unstable_yieldValue("Foo")
                    return u13.createElement("div", nil, u13.createElement(Bar, nil, a1.text), u13.createElement(Bar, nil, a1.text))
                end

                u14.render(
                    u13.createElement(
                        Foo,
                        {text = "foo"}
                    )
                )

                ;(expect(u15)).toFlushAndYield({"Foo", "Bar", "Bar"})

                u14.render(
                    u13.createElement(
                        Foo,
                        {text = "bar"}
                    )
                )

                ;(expect(u15)).toFlushAndYieldThrough({"Foo", "Bar"})

                u14.flushSync(function() -- Line: 257; upvalues: u14 (upval)
                    return u14.render(nil)
                end)

                u14.render(
                    u13.createElement(
                        Foo,
                        {text = "baz"}
                    )
                )

                ;(expect(u15)).toFlushAndYieldThrough({"Foo", "Bar"})
                ;(expect(u15)).toFlushAndYield({"Bar"})
            end
        )

        it(
            "should call callbacks even if updates are aborted",
            function() -- Line: 271; upvalues: u13 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local u6 = u13.Component:extend("Foo")

                function u6.init(a1) -- Line: 275; upvalues: u0 (ref)
                    a1.state = {text = "foo", text2 = "foo"}
                    u0 = a1
                end

                function u6.render(a1) -- Line: 282; upvalues: u13 (upval)
                    return u13.createElement("div", nil, u13.createElement("div", nil, a1.state.text), u13.createElement("div", nil, a1.state.text2))
                end

                u14.render(u13.createElement(u6))
                expect(u15).toFlushWithoutYielding()

                u0:setState(
                    function() -- Line: 295; upvalues: u15 (upval)
                        u15.unstable_yieldValue("setState1")
                        return {text = "bar"}
                    end,
                    function() -- Line: 301; upvalues: u15 (upval)
                        return u15.unstable_yieldValue("callback1")
                    end
                )

                ;(expect(u15)).toFlushAndYieldThrough({"setState1"})

                u14.flushSync(function() -- Line: 309; upvalues: u14 (upval), u13 (upval), u6 (val)
                    return u14.render(u13.createElement(u6))
                end)

                u0:setState(
                    function() -- Line: 312; upvalues: u15 (upval)
                        u15.unstable_yieldValue("setState2")
                        return {text2 = "baz"}
                    end,
                    function() -- Line: 318; upvalues: u15 (upval)
                        return u15.unstable_yieldValue("callback2")
                    end
                )

                ;(expect(u15)).toFlushAndYield({"setState1", "setState2", "callback1", "callback2"})
                expect(u0.state).toEqual({text = "bar", text2 = "baz"})
            end
        )

        it(
            "can deprioritize unfinished work and resume it later",
            function()
                -- Line: 335
                -- upvalues: u15 (upval), u13 (upval), LegacyHiddenDiv (val), u14 (upval), expect (upval)
                local function Bar(a1) -- Line: 336; upvalues: u15 (upval), u13 (upval)
                    u15.unstable_yieldValue("Bar")
                    return u13.createElement("div", nil, a1.children)
                end

                local function Middle(a1) -- Line: 341; upvalues: u15 (upval), u13 (upval)
                    u15.unstable_yieldValue("Middle")
                    return u13.createElement("span", nil, a1.children)
                end

                local function Foo(a1)
                    -- Line: 346
                    -- upvalues: u15 (upval), u13 (upval), Bar (val), LegacyHiddenDiv (upval), Middle (val)
                    u15.unstable_yieldValue("Foo")
                    return u13.createElement(
                        "div",
                        nil,
                        u13.createElement(Bar, nil, a1.text),
                        u13.createElement(
                            LegacyHiddenDiv,
                            {mode = "hidden"},
                            u13.createElement(Middle, nil, a1.text)
                        ),
                        u13.createElement(Bar, nil, a1.text),
                        u13.createElement(
                            LegacyHiddenDiv,
                            {mode = "hidden"},
                            u13.createElement(Middle, nil, "Footer")
                        )
                    )
                end

                u14.render(
                    u13.createElement(
                        Foo,
                        {text = "foo"}
                    )
                )

                ;(expect(u15)).toFlushAndYield({"Foo", "Bar", "Bar", "Middle", "Middle"})

                u14.render(
                    u13.createElement(
                        Foo,
                        {text = "bar"}
                    )
                )

                ;(expect(u15)).toFlushAndYieldThrough({"Foo", "Bar", "Bar"})
                ;(expect(u15)).toFlushAndYield({"Middle", "Middle"})
            end
        )

        it(
            "can deprioritize a tree from without dropping work",
            function()
                -- Line: 395
                -- upvalues: u15 (upval), u13 (upval), LegacyHiddenDiv (val), u14 (upval), expect (upval)
                local function Bar(a1) -- Line: 396; upvalues: u15 (upval), u13 (upval)
                    u15.unstable_yieldValue("Bar")
                    return u13.createElement("div", nil, a1.children)
                end

                local function Middle(a1) -- Line: 401; upvalues: u15 (upval), u13 (upval)
                    u15.unstable_yieldValue("Middle")
                    return u13.createElement("span", nil, a1.children)
                end

                local function Foo(a1)
                    -- Line: 406
                    -- upvalues: u15 (upval), u13 (upval), Bar (val), LegacyHiddenDiv (upval), Middle (val)
                    u15.unstable_yieldValue("Foo")
                    return u13.createElement(
                        "div",
                        nil,
                        u13.createElement(Bar, nil, a1.text),
                        u13.createElement(
                            LegacyHiddenDiv,
                            {mode = "hidden"},
                            u13.createElement(Middle, nil, a1.text)
                        ),
                        u13.createElement(Bar, nil, a1.text),
                        u13.createElement(
                            LegacyHiddenDiv,
                            {mode = "hidden"},
                            u13.createElement(Middle, nil, "Footer")
                        )
                    )
                end

                u14.flushSync(function() -- Line: 424; upvalues: u14 (upval), u13 (upval), Foo (val)
                    u14.render(
                        u13.createElement(
                            Foo,
                            {text = "foo"}
                        )
                    )
                end)

                ;(expect(u15)).toHaveYielded({"Foo", "Bar", "Bar"})
                ;(expect(u15)).toFlushAndYield({"Middle", "Middle"})

                u14.flushSync(function() -- Line: 440; upvalues: u14 (upval), u13 (upval), Foo (val)
                    u14.render(
                        u13.createElement(
                            Foo,
                            {text = "foo"}
                        )
                    )
                end)

                ;(expect(u15)).toHaveYielded({"Foo", "Bar", "Bar"})
                ;(expect(u15)).toFlushAndYield({"Middle", "Middle"})
            end
        )

        it(
            "memoizes work even if shouldComponentUpdate returns false",
            function() -- Line: 981; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval)
                local v1 = u13.Component:extend("Foo")

                function v1.shouldComponentUpdate(a1, a2) -- Line: 984; upvalues: u15 (upval)
                    local v1 = a1.props.step ~= 1
                    u15.unstable_yieldValue("shouldComponentUpdate: " .. tostring(v1))

                    return v1
                end

                function v1.render(a1) -- Line: 995; upvalues: u15 (upval), u13 (upval)
                    u15.unstable_yieldValue("render")
                    return u13.createElement("div")
                end

                u14.render(
                    u13.createElement(
                        v1,
                        {step = 1}
                    )
                )

                ;(expect(u15)).toFlushAndYield({"render"})

                u14.render(
                    u13.createElement(
                        v1,
                        {step = 2}
                    )
                )

                ;(expect(u15)).toFlushAndYield({"shouldComponentUpdate: false"})

                u14.render(
                    u13.createElement(
                        v1,
                        {step = 3}
                    )
                )

                ;(expect(u15)).toFlushAndYield({"shouldComponentUpdate: true", "render"})
            end
        )

        it(
            "can update in the middle of a tree using setState",
            function() -- Line: 1017; upvalues: u13 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local u6 = u13.Component:extend("Bar")

                function u6.init(a1) -- Line: 1021; upvalues: u0 (ref)
                    a1.state = {a = "a"}
                    u0 = a1
                end

                function u6.render(a1) -- Line: 1027; upvalues: u13 (upval)
                    return u13.createElement("div", nil, a1.props.children)
                end

                u14.render(
                    u13.createElement(function() -- Line: 1031; upvalues: u13 (upval), u6 (val)
                        return u13.createElement("div", nil, u13.createElement(u6))
                    end)
                )

                expect(u15).toFlushWithoutYielding()
                expect(u0.state).toEqual({a = "a"})
                u0:setState({b = "b"})
                expect(u15).toFlushWithoutYielding()
                expect(u0.state).toEqual({a = "a", b = "b"})
            end
        )

        it(
            "can queue multiple state updates",
            function() -- Line: 1049; upvalues: u13 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local u6 = u13.Component:extend("Bar")

                function u6.init(a1) -- Line: 1053; upvalues: u0 (ref)
                    a1.state = {a = "a"}
                    u0 = a1
                end

                function u6.render(a1) -- Line: 1059; upvalues: u13 (upval)
                    return u13.createElement("div", nil, a1.props.children)
                end

                u14.render(
                    u13.createElement(function() -- Line: 1063; upvalues: u13 (upval), u6 (val)
                        return u13.createElement("div", nil, u13.createElement(u6))
                    end)
                )

                expect(u15).toFlushWithoutYielding()
                u0:setState({b = "b"})
                u0:setState({c = "c"})
                u0:setState({d = "d"})
                expect(u15).toFlushWithoutYielding()
                expect(u0.state).toEqual({a = "a", b = "b", c = "c", d = "d"})
            end
        )

        it(
            "can use updater form of setState",
            function() -- Line: 1087; upvalues: u13 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local u6 = u13.Component:extend("Bar")

                function u6.init(a1) -- Line: 1091; upvalues: u0 (ref)
                    a1.state = {num = 1}
                    u0 = a1
                end

                function u6.render(a1) -- Line: 1095; upvalues: u13 (upval)
                    return u13.createElement("div", nil, a1.props.children)
                end

                local function Foo(a1) -- Line: 1099; upvalues: u13 (upval), u6 (val)
                    return u13.createElement(
                        "div",
                        nil,
                        u13.createElement(
                            u6,
                            {multiplier = a1.multiplier}
                        )
                    )
                end

                local function updater(a1, a2) -- Line: 1108; types: a1: table
                    return {num = a1.num * a2.multiplier}
                end

                u14.render(
                    u13.createElement(
                        Foo,
                        {multiplier = 2}
                    )
                )

                expect(u15).toFlushWithoutYielding()
                expect(u0.state.num).toEqual(1)
                u0:setState(updater)
                expect(u15).toFlushWithoutYielding()
                expect(u0.state.num).toEqual(2)
                u0:setState(updater)

                u14.render(
                    u13.createElement(
                        Foo,
                        {multiplier = 3}
                    )
                )

                expect(u15).toFlushWithoutYielding()
                expect(u0.state.num).toEqual(6)
            end
        )

        it(
            "can call setState inside update callback",
            function() -- Line: 1126; upvalues: u13 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local u6 = u13.Component:extend("Bar")

                function u6.init(a1) -- Line: 1130; upvalues: u0 (ref)
                    a1.state = {num = 1}
                    u0 = a1
                end

                function u6.render(a1) -- Line: 1134; upvalues: u13 (upval)
                    return u13.createElement("div", nil, a1.props.children)
                end

                local function updater(a1, a2) -- Line: 1149; types: a1: table
                    return {num = a1.num * a2.multiplier}
                end

                u14.render(
                    u13.createElement(
                        function(a1) -- Line: 1138; upvalues: u13 (upval), u6 (val)
                            return u13.createElement(
                                "div",
                                nil,
                                u13.createElement(
                                    u6,
                                    {multiplier = a1.multiplier}
                                )
                            )
                        end,
                        {multiplier = 2}
                    )
                )

                expect(u15).toFlushWithoutYielding()
                u0:setState(updater)

                u0:setState(
                    updater,
                    function() -- Line: 1155; upvalues: u0 (ref)
                        u0:setState({called = true})
                    end
                )

                expect(u15).toFlushWithoutYielding()
                expect(u0.state.num).toEqual(4)
                expect(u0.state.called).toEqual(true)
            end
        )

        it(
            "can replaceState",
            function() -- Line: 1167; upvalues: u13 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local u6 = u13.Component:extend("Bar")

                function u6.render(a1) -- Line: 1171; upvalues: u0 (ref), u13 (upval)
                    u0 = a1
                    return u13.createElement("div", nil, a1.props.children)
                end

                u14.render(
                    u13.createElement(function() -- Line: 1177; upvalues: u13 (upval), u6 (val)
                        return u13.createElement("div", nil, u13.createElement(u6))
                    end)
                )

                expect(u15).toFlushWithoutYielding()
                u0:setState({b = "b"})
                u0:setState({c = "c"})

                u0.__updater.enqueueReplaceState(
                    u0,
                    {d = "d"}
                )

                expect(u15).toFlushWithoutYielding()
                expect(u0.state).toEqual({d = "d"})
            end
        )

        it(
            "can forceUpdate",
            function() -- Line: 1197; upvalues: u15 (upval), u13 (upval), u14 (upval), expect (upval)
                local function Baz() -- Line: 1198; upvalues: u15 (upval), u13 (upval)
                    u15.unstable_yieldValue("Baz")
                    return u13.createElement("div")
                end

                local u1 = nil
                local u7 = u13.Component:extend("Bar")

                function u7.init(a1) -- Line: 1207; upvalues: u1 (ref)
                    u1 = a1
                end

                function u7.shouldComponentUpdate(a1) -- Line: 1210
                    return false
                end

                function u7.render(a1) -- Line: 1213; upvalues: u15 (upval), u13 (upval), Baz (val)
                    u15.unstable_yieldValue("Bar")
                    return u13.createElement(Baz)
                end

                u14.render(
                    u13.createElement(function() -- Line: 1219; upvalues: u15 (upval), u13 (upval), u7 (val)
                        u15.unstable_yieldValue("Foo")
                        return u13.createElement("div", nil, u13.createElement(u7))
                    end)
                )

                ;(expect(u15)).toFlushAndYield({"Foo", "Bar", "Baz"})
                u1:forceUpdate()
                ;(expect(u15)).toFlushAndYield({"Bar", "Baz"})
            end
        )

        it(
            "should clear forceUpdate after update is flushed",
            function() -- Line: 1238; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval)
                local u0 = 0
                local v1 = u13.PureComponent:extend("Foo")

                function v1.render(a1) -- Line: 1242; upvalues: u0 (ref), u15 (upval)
                    local v1 = string.format("A: %s, B: %s", tostring(u0), a1.props.b)
                    u15.unstable_yieldValue(v1)

                    return v1
                end

                local v2 = u13.createRef()

                u14.render(
                    u13.createElement(
                        v1,
                        {b = 0, ref = v2}
                    )
                )

                ;(expect(u15)).toFlushAndYield({"A: 0, B: 0"})

                u0 = 1
                v2.current:forceUpdate()
                ;(expect(u15)).toFlushAndYield({"A: 1, B: 0"})

                u14.render(
                    u13.createElement(
                        v1,
                        {b = 0, ref = v2}
                    )
                )

                expect(u15).toFlushAndYield({})
            end
        )

        it(
            "calls getDerivedStateFromProps even for state-only updates",
            function() -- Line: 1591; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval)
                local u0 = nil
                local v1 = u13.Component:extend("LifeCycle")

                function v1.init(a1) -- Line: 1595
                    a1:setState({})
                end

                function v1.getDerivedStateFromProps(a1, a2) -- Line: 1598; upvalues: u15 (upval)
                    u15.unstable_yieldValue("getDerivedStateFromProps")
                    return {foo = "foo"}
                end

                function v1:changeState() -- Line: 1605
                    self:setState({foo = "bar"})
                end

                function v1.componentDidUpdate(a1) -- Line: 1610; upvalues: u15 (upval)
                    u15.unstable_yieldValue("componentDidUpdate")
                end

                function v1.render(a1) -- Line: 1613; upvalues: u15 (upval), u0 (ref)
                    u15.unstable_yieldValue("render")

                    u0 = a1

                    return nil
                end

                u14.render(u13.createElement(v1))
                ;(expect(u15)).toFlushAndYield({"getDerivedStateFromProps", "render"})
                expect(u0.state).toEqual({foo = "foo"})
                u0:changeState()
                ;(expect(u15)).toFlushAndYield({"getDerivedStateFromProps", "render", "componentDidUpdate"})
                expect(u0.state).toEqual({foo = "foo"})
            end
        )

        it(
            "does not call getDerivedStateFromProps if neither state nor props have changed",
            function() -- Line: 1641; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval)
                local u5 = u13.Component:extend("Child")

                function u5.render(a1) -- Line: 1644; upvalues: u15 (upval)
                    u15.unstable_yieldValue("Child")
                    return a1.props.parentRenders
                end

                local u9 = u13.createRef()
                local v1 = u13.Component:extend("Parent")

                function v1.init(a1) -- Line: 1654
                    a1.state = {parentRenders = 0}
                end

                function v1.getDerivedStateFromProps(a1, a2) -- Line: 1658; upvalues: u15 (upval)
                    u15.unstable_yieldValue("getDerivedStateFromProps")
                    return {parentRenders = a2.parentRenders .. 1}
                end

                function v1.render(a1) -- Line: 1665; upvalues: u15 (upval), u13 (upval), u5 (val), u9 (val)
                    u15.unstable_yieldValue("Parent")
                    return u13.createElement(
                        u5,
                        {parentRenders = a1.state.parentRenders, ref = u9}
                    )
                end

                u14.render(u13.createElement(v1))
                ;(expect(u15)).toFlushAndYield({"getDerivedStateFromProps", "Parent", "Child"})
                u9.current:setState({})
                ;(expect(u15)).toFlushAndYield({"Child"})
            end
        )

        it(
            "can nest batchedUpdates",
            function() -- Line: 1893; upvalues: u13 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local v1 = u13.Component:extend("Foo")

                function v1.render(a1) -- Line: 1897; upvalues: u0 (ref), u13 (upval)
                    u0 = a1
                    return u13.createElement("div")
                end

                u14.render(u13.createElement(v1))
                expect(u15).toFlushWithoutYielding()

                u14.flushSync(function() -- Line: 1905; upvalues: u14 (upval), u0 (ref), u15 (upval)
                    u14.batchedUpdates(function() -- Line: 1906; upvalues: u0 (upval), u15 (upval), u14 (upval)
                        u0:setState(
                            {n = 1},
                            function() -- Line: 1907; upvalues: u15 (upval)
                                return u15.unstable_yieldValue("setState 1")
                            end
                        )

                        u0:setState(
                            {n = 2},
                            function() -- Line: 1910; upvalues: u15 (upval)
                                return u15.unstable_yieldValue("setState 2")
                            end
                        )

                        u14.batchedUpdates(function() -- Line: 1913; upvalues: u0 (upval), u15 (upval)
                            u0:setState(
                                {n = 3},
                                function() -- Line: 1914; upvalues: u15 (upval)
                                    return u15.unstable_yieldValue("setState 3")
                                end
                            )

                            u0:setState(
                                {n = 4},
                                function() -- Line: 1917; upvalues: u15 (upval)
                                    return u15.unstable_yieldValue("setState 4")
                                end
                            )

                            u15.unstable_yieldValue("end inner batchedUpdates")
                        end)

                        u15.unstable_yieldValue("end outer batchedUpdates")
                    end)
                end)

                ;(expect(u15)).toHaveYielded({
                    "end inner batchedUpdates",
                    "end outer batchedUpdates",
                    "setState 1",
                    "setState 2",
                    "setState 3",
                    "setState 4",
                })

                expect(u0.state.n).toEqual(4)
            end
        )

        it(
            "can handle if setState callback throws",
            function() -- Line: 1939; upvalues: u13 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local v1 = u13.Component:extend("Foo")

                function v1.init(a1) -- Line: 1943
                    a1.state = {n = 0}
                end

                function v1.render(a1) -- Line: 1947; upvalues: u0 (ref), u13 (upval)
                    u0 = a1
                    return u13.createElement("div")
                end

                u14.render(u13.createElement(v1))
                expect(u15).toFlushWithoutYielding()

                local function updater(a1) -- Line: 1959; types: a1: table
                    return {n = a1.n + 1}
                end

                u0:setState(
                    updater,
                    function() -- Line: 1967; upvalues: u15 (upval)
                        return u15.unstable_yieldValue("first callback")
                    end
                )

                u0:setState(
                    updater,
                    function() -- Line: 1970; upvalues: u15 (upval)
                        u15.unstable_yieldValue("second callback")
                        error("callback error")
                    end
                )

                u0:setState(
                    updater,
                    function() -- Line: 1974; upvalues: u15 (upval)
                        return u15.unstable_yieldValue("third callback")
                    end
                )

                expect(function() -- Line: 1977; upvalues: expect (upval), u15 (upval)
                    expect(u15).toFlushWithoutYielding()
                end).toThrow("callback error")

                ;(expect(u15)).toHaveYielded({"first callback", "second callback"})
                expect(u0.state.n).toEqual(3)
            end
        )

        it.skip(
            "merges and masks context",
            function()
                -- Line: 1990
                -- upvalues: u13 (upval), u15 (upval), HttpService (upval), u14 (upval), expect (upval)
                local u5 = u13.Component:extend("Intl")

                function u5.getChildContext(a1) -- Line: 1993
                    return {locale = a1.props.locale}
                end

                function u5.render(a1) -- Line: 1998; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("Intl " .. v1)

                    return a1.props.children
                end

                u5.childContextTypes = {locale = ""}
                local v1 = u13.Component:extend("Router")

                function v1.getChildContext(a1) -- Line: 2011
                    return {route = a1.props.route}
                end

                function v1.render(a1) -- Line: 2016; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("Router " .. v1)

                    return a1.props.children
                end

                v1.childContextTypes = {route = ""}
                local u23 = u13.Component:extend("ShowLocale")

                function u23.render(a1) -- Line: 2029; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("ShowLocale " .. v1)

                    return a1.context.locale
                end

                u23.contextTypes = {locale = ""}
                local u31 = u13.Component:extend("ShowRoute")

                function u31.render(a1) -- Line: 2042; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("ShowRoute " .. v1)

                    return a1.context.route
                end

                u31.contextTypes = {route = ""}

                local function ShowBoth(a1, a2) -- Line: 2053; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local v1 = HttpService:JSONEncode(a2)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("ShowBoth " .. v1)

                    a2.locale = a2.locale or ""
                    a2.route = a2.route or ""

                    return string.format("%s in %s", a2.route, a2.locale)
                end

                local u40 = u13.Component:extend("ShowNeither")

                function u40.render(a1) -- Line: 2068; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("ShowNeither " .. v1)

                    return nil
                end

                local v2 = u13.Component:extend("Indirection")

                function v2.render(a1)
                    -- Line: 2076
                    -- upvalues: u15 (upval), HttpService (upval), u13 (upval), u23 (val), u31 (val), u40 (val)
                    -- upvalues: u5 (val), ShowBoth (val)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("Indirection " .. v1)

                    return {
                        u13.createElement(
                            u23,
                            {key = "a"}
                        ),
                        u13.createElement(
                            u31,
                            {key = "b"}
                        ),
                        u13.createElement(
                            u40,
                            {key = "c"}
                        ),
                        u13.createElement(
                            u5,
                            {key = "d", locale = "ru"},
                            u13.createElement(ShowBoth, nil)
                        ),
                        (u13.createElement(
                            ShowBoth,
                            {key = "e"}
                        )),
                    }
                end

                u14.render(
                    u13.createElement(
                        u5,
                        {locale = "fr"},
                        u13.createElement(u23),
                        u13.createElement("div", nil, u13.createElement(ShowBoth))
                    )
                )

                expect(function() -- Line: 2109; upvalues: expect (upval), u15 (upval)
                    return (expect(u15)).toFlushAndYield({"Intl {}", "ShowLocale {\"locale\":\"fr\"}", "ShowBoth {\"locale\":\"fr\"}"})
                end).toErrorDev("Warning: Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: Intl, ShowLocale")

                u14.render(
                    u13.createElement(
                        u5,
                        {locale = "de"},
                        u13.createElement(u23),
                        u13.createElement("div", nil, u13.createElement(ShowBoth))
                    )
                )

                ;(expect(u15)).toFlushAndYield({"Intl {}", "ShowLocale {\"locale\":\"de\"}", "ShowBoth {\"locale\":\"de\"}"})

                u14.render(
                    u13.createElement(
                        u5,
                        {locale = "sv"},
                        u13.createElement(u23),
                        u13.createElement("div", nil, u13.createElement(ShowBoth))
                    )
                )

                ;(expect(u15)).toFlushAndYieldThrough({"Intl {}"})

                u14.render(
                    u13.createElement(
                        u5,
                        {locale = "en"},
                        u13.createElement(u23),
                        u13.createElement(
                            v1,
                            {route = "/about"},
                            u13.createElement(v2)
                        ),
                        u13.createElement(ShowBoth)
                    )
                )

                expect(function() -- Line: 2162; upvalues: expect (upval), u15 (upval)
                    return (expect(u15)).toFlushAndYield({
                        "ShowLocale {\"locale\":\"sv\"}",
                        "ShowBoth {\"locale\":\"sv\"}",
                        "Intl {}",
                        "ShowLocale {\"locale\":\"en\"}",
                        "Router {}",
                        "Indirection {}",
                        "ShowLocale {\"locale\":\"en\"}",
                        "ShowRoute {\"route\":\"/about\"}",
                        "ShowNeither {}",
                        "Intl {}",
                        "ShowBoth {\"route\":\"/about\",\"locale\":\"ru\"}",
                        "ShowBoth {\"route\":\"/about\",\"locale\":\"en\"}",
                        "ShowBoth {\"locale\":\"en\"}",
                    })
                end).toErrorDev("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: Router, ShowRoute")
            end
        )

        it(
            "does not leak own context into context provider",
            function()
                -- Line: 2187
                -- upvalues: u13 (upval), u15 (upval), HttpService (upval), u36 (upval), u14 (upval), expect (upval)
                local u5 = u13.Component:extend("Recurse")

                function u5.getChildContext(a1) -- Line: 2190
                    return {n = (a1.context.n or 3) - 1}
                end

                function u5.render(a1)
                    -- Line: 2195
                    -- upvalues: u15 (upval), HttpService (upval), u13 (upval), u5 (val)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("Recurse " .. v1)

                    if a1.context.n == 0 then
                        return nil
                    end

                    return u13.createElement(u5)
                end

                u5.contextTypes = {n = u36.number}
                u5.childContextTypes = {n = u36.number}

                u14.render(u13.createElement(u5))

                expect(function() -- Line: 2213; upvalues: expect (upval), u15 (upval)
                    return (expect(u15)).toFlushAndYield({"Recurse {}", "Recurse {\"n\":2}", "Recurse {\"n\":1}", "Recurse {\"n\":0}"})
                end).toErrorDev("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: Recurse")
            end
        )

        if not ReactFeatureFlags.disableModulePatternComponents then
            xit(
                "does not leak own context into context provider (factory components)",
                function()
                    -- Line: 2232
                    -- upvalues: u15 (upval), HttpService (upval), u13 (upval), u14 (upval), expect (upval)
                    local Recurse

                    function Recurse(a1, a2)
                        -- Line: 2233
                        -- upvalues: u15 (upval), HttpService (upval), u13 (upval), Recurse (val)
                        return {
                            getChildContext = function() -- Line: 2235; upvalues: a2 (val)
                                return {n = (a2.n or 3) - 1}
                            end,
                            render = function()
                                -- Line: 2241
                                -- upvalues: u15 (upval), a2 (val), HttpService (upval), u13 (upval), Recurse (upval)
                                local unstable_yieldValue = u15.unstable_yieldValue
                                local v1 = HttpService:JSONEncode(a2)

                                if v1 == "[]" then
                                    v1 = "{}"
                                end

                                unstable_yieldValue("Recurse " .. v1)

                                if a2.n == 0 then
                                    return nil
                                end

                                return u13.createElement(Recurse)
                            end,
                        }
                    end

                    u14.render(u13.createElement(Recurse))

                    ;(expect(function() -- Line: 2265; upvalues: expect (upval), u15 (upval)
                        return (expect(u15)).toFlushAndYield({"Recurse {}", "Recurse {\"n\":2}", "Recurse {\"n\":1}", "Recurse {\"n\":0}"})
                    end)).toErrorDev({
                        "Warning: The <Recurse /> component appears to be a function component that returns a class instance. Change Recurse to a class that extends React.Component instead. If you can't use a class try assigning the prototype on the function as a workaround. `Recurse.prototype = React.Component.prototype`. Don't use an arrow function since it cannot be called with `new` by React.",
                        "Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: Recurse",
                    })
                end
            )
        end

        it(
            "provides context when reusing work",
            function()
                -- Line: 2288
                -- upvalues: u13 (upval), u15 (upval), HttpService (upval), u36 (upval), u14 (upval)
                -- upvalues: LegacyHiddenDiv (val), expect (upval)
                local v1 = u13.Component:extend("Intl")

                function v1.getChildContext(a1) -- Line: 2291
                    return {locale = a1.props.locale}
                end

                function v1.render(a1) -- Line: 2296; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("Intl " .. v1)

                    return a1.props.children
                end

                v1.childContextTypes = {locale = u36.string}
                local v2 = u13.Component:extend("ShowLocale")

                function v2.render(a1) -- Line: 2308; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("ShowLocale " .. v1)

                    return a1.context.locale
                end

                v2.contextTypes = {locale = u36.string}

                u14.render(
                    u13.createElement(
                        v1,
                        {locale = "fr"},
                        u13.createElement(v2),
                        u13.createElement(
                            LegacyHiddenDiv,
                            {mode = "hidden"},
                            u13.createElement(v2),
                            u13.createElement(
                                v1,
                                {locale = "ru"},
                                u13.createElement(v2)
                            )
                        ),
                        u13.createElement(v2)
                    )
                )

                ;(expect(u15)).toFlushAndYieldThrough({"Intl {}", "ShowLocale {\"locale\":\"fr\"}", "ShowLocale {\"locale\":\"fr\"}"})

                expect(function() -- Line: 2341; upvalues: expect (upval), u15 (upval)
                    return (expect(u15)).toFlushAndYield({"ShowLocale {\"locale\":\"fr\"}", "Intl {}", "ShowLocale {\"locale\":\"ru\"}"})
                end).toErrorDev("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: Intl, ShowLocale")
            end
        )

        xit(
            "reads context when setState is below the provider",
            function()
                -- Line: 2355
                -- upvalues: u13 (upval), u15 (upval), HttpService (upval), u14 (upval), expect (upval)
                local u0 = nil
                local v1 = u13.Component:extend("Intl")

                function v1.getChildContext(a1) -- Line: 2359; upvalues: u15 (upval), HttpService (upval)
                    local v1 = {locale = a1.props.locale}
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local v2 = HttpService:JSONEncode(v1)

                    if v2 == "[]" then
                        v2 = "{}"
                    end

                    unstable_yieldValue("Intl:provide " .. v2)

                    return v1
                end

                function v1.render(a1) -- Line: 2368; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("Intl:read " .. v1)

                    return a1.props.children
                end

                v1.childContextTypes = {locale = ""}
                local v2 = u13.Component:extend("ShowLocaleClass")

                function v2.render(a1) -- Line: 2381; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("ShowLocaleClass:read " .. v1)

                    return a1.context.locale
                end

                v2.contextTypes = {locale = ""}
                local v3 = u13.Component:extend("Stateful")

                function v3.render(a1) -- Line: 2404; upvalues: u0 (ref)
                    u0 = a1
                    return a1.props.children
                end

                local v4 = u13.Component:extend("IndirectionClass")

                function v4.render(a1) -- Line: 2418; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("IndirectionClass " .. v1)

                    return a1.props.children
                end

                local render = u14.render
                local createElement = u13.createElement
                local createElement_2 = u13.createElement
                local createElement_3 = u13.createElement
                local createElement_4 = u13.createElement
                local v5 = u13.createElement(v2)

                render(
                    createElement(
                        v1,
                        {locale = "fr"},
                        createElement_2(
                            function(a1, a2) -- Line: 2410; upvalues: u15 (upval), HttpService (upval)
                                local unstable_yieldValue = u15.unstable_yieldValue
                                local v1 = HttpService:JSONEncode(a2)

                                if v1 == "[]" then
                                    v1 = "{}"
                                end

                                unstable_yieldValue("IndirectionFn " .. v1)

                                return a1.children
                            end,
                            nil,
                            createElement_3(
                                v4,
                                nil,
                                createElement_4(
                                    v3,
                                    nil,
                                    v5,
                                    u13.createElement(function(a1, a2)
                                        -- Line: 2394
                                        -- upvalues: u15 (upval), HttpService (upval)
                                        a2.locale = a2.locale or ""
                                        local unstable_yieldValue = u15.unstable_yieldValue
                                        local v1 = HttpService:JSONEncode(a2)

                                        if v1 == "[]" then
                                            v1 = "{}"
                                        end

                                        unstable_yieldValue("ShowLocaleFn:read " .. v1)

                                        return a2.locale
                                    end)
                                )
                            )
                        )
                    )
                )

                expect(function() -- Line: 2448; upvalues: expect (upval), u15 (upval)
                    return (expect(u15)).toFlushAndYield({
                        "Intl:read {}",
                        "Intl:provide {\"locale\":\"fr\"}",
                        "IndirectionFn {}",
                        "IndirectionClass {}",
                        "ShowLocaleClass:read {\"locale\":\"fr\"}",
                        "ShowLocaleFn:read {\"locale\":\"fr\"}",
                    })
                end).toErrorDev("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: Intl, ShowLocaleClass, ShowLocaleFn")

                u0:setState({x = 1})
                expect(u15).toFlushWithoutYielding()
                expect(u15).toHaveYielded({})
            end
        )

        xit(
            "reads context when setState is above the provider",
            function()
                -- Line: 2471
                -- upvalues: u13 (upval), u15 (upval), HttpService (upval), u14 (upval), expect (upval)
                local u0 = nil
                local u6 = u13.Component:extend("Intl")

                function u6.getChildContext(a1) -- Line: 2475; upvalues: u15 (upval), HttpService (upval)
                    local v1 = {locale = a1.props.locale}
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local v2 = HttpService:JSONEncode(v1)

                    if v2 == "[]" then
                        v2 = "{}"
                    end

                    unstable_yieldValue("Intl:provide " .. v2)

                    return v1
                end

                function u6.render(a1) -- Line: 2484; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("Intl:read " .. v1)

                    return a1.props.children
                end

                u6.childContextTypes = {locale = ""}
                local v1 = u13.Component:extend("ShowLocaleClass")

                function v1.render(a1) -- Line: 2497; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("ShowLocaleClass:read " .. v1)

                    return a1.context.locale
                end

                v1.contextTypes = {locale = ""}
                local v2 = u13.Component:extend("IndirectionClass")

                function v2.render(a1) -- Line: 2530; upvalues: u15 (upval), HttpService (upval)
                    local unstable_yieldValue = u15.unstable_yieldValue
                    local context = a1.context
                    local v1 = HttpService:JSONEncode(context)

                    if v1 == "[]" then
                        v1 = "{}"
                    end

                    unstable_yieldValue("IndirectionClass " .. v1)

                    return a1.props.children
                end

                local v3 = u13.Component:extend("Stateful")

                function v3.init(a1) -- Line: 2539
                    a1.state = {locale = "fr"}
                end

                function v3.render(a1) -- Line: 2542; upvalues: u0 (ref), u13 (upval), u6 (val)
                    u0 = a1
                    return u13.createElement(
                        u6,
                        {locale = a1.state.locale},
                        a1.props.children
                    )
                end

                local render = u14.render
                local createElement = u13.createElement
                local createElement_2 = u13.createElement
                local createElement_3 = u13.createElement
                local v4 = u13.createElement(v1)

                render(
                    createElement(
                        v3,
                        nil,
                        createElement_2(
                            function(a1, a2) -- Line: 2522; upvalues: u15 (upval), HttpService (upval)
                                local unstable_yieldValue = u15.unstable_yieldValue
                                local v1 = HttpService:JSONEncode(a2)

                                if v1 == "[]" then
                                    v1 = "{}"
                                end

                                unstable_yieldValue("IndirectionFn " .. v1)

                                return a1.children
                            end,
                            nil,
                            createElement_3(
                                v2,
                                nil,
                                v4,
                                u13.createElement(function(a1, a2)
                                    -- Line: 2510
                                    -- upvalues: u15 (upval), HttpService (upval)
                                    a2.locale = a2.locale or ""
                                    local unstable_yieldValue = u15.unstable_yieldValue
                                    local v1 = HttpService:JSONEncode(a2)

                                    if v1 == "[]" then
                                        v1 = "{}"
                                    end

                                    unstable_yieldValue("ShowLocaleFn:read " .. v1)

                                    return a2.locale
                                end)
                            )
                        )
                    )
                )

                expect(function() -- Line: 2566; upvalues: expect (upval), u15 (upval)
                    return (expect(u15)).toFlushAndYield({
                        "Intl:read {}",
                        "Intl:provide {\"locale\":\"fr\"}",
                        "IndirectionFn {}",
                        "IndirectionClass {}",
                        "ShowLocaleClass:read {\"locale\":\"fr\"}",
                        "ShowLocaleFn:read {\"locale\":\"fr\"}",
                    })
                end).toErrorDev("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: Intl, ShowLocaleClass, ShowLocaleFn")

                u0:setState({locale = "gr"})

                ;(expect(u15)).toFlushAndYield({
                    "Intl:read {}",
                    "Intl:provide {\"locale\":\"gr\"}",
                    "IndirectionFn {}",
                    "IndirectionClass {}",
                    "ShowLocaleClass:read {\"locale\":\"gr\"}",
                    "ShowLocaleFn:read {\"locale\":\"gr\"}",
                })
            end
        )

        it(
            "maintains the correct context when providers bail out due to low priority",
            function() -- Line: 2601; upvalues: u13 (upval), u14 (upval), expect (upval), u15 (upval)
                local u5 = u13.Component:extend("Child")

                function u5.getChildContext(a1) -- Line: 2604
                    return {}
                end

                function u5.render(a1) -- Line: 2607; upvalues: u13 (upval)
                    return u13.createElement("div")
                end

                local u8 = nil
                local u14_2 = u13.Component:extend("Middle")

                function u14_2.init(a1, a2, a3) -- Line: 2614; upvalues: u8 (ref)
                    u8 = a1
                end

                function u14_2.shouldComponentUpdate(a1) -- Line: 2618
                    return false
                end

                function u14_2.render(a1) -- Line: 2622; upvalues: u13 (upval), u5 (val)
                    return u13.createElement(u5)
                end

                local v1 = u13.Component:extend("Root")

                function v1.render(a1) -- Line: 2628; upvalues: u13 (upval), u14_2 (val)
                    return u13.createElement(u14_2, a1.props)
                end

                u5.childContextTypes = {}

                u14.render(u13.createElement(v1))

                expect(function() -- Line: 2636; upvalues: expect (upval), u15 (upval)
                    return expect(u15).toFlushWithoutYielding()
                end).toErrorDev("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: Child")

                u8:setState({})
                expect(u15).toFlushWithoutYielding()
            end
        )

        it(
            "maintains the correct context when unwinding due to an error in render",
            function() -- Line: 2653; upvalues: u13 (upval), Error (upval), u14 (upval), expect (upval), u15 (upval)
                local u5 = u13.Component:extend("ContextProvider")
                local v1 = u13.Component:extend("Root")

                function v1.componentDidCatch(a1, a2) -- Line: 2658
                end

                function v1.render(a1) -- Line: 2663; upvalues: u13 (upval), u5 (val)
                    return u13.createElement(
                        u5,
                        {depth = 1}
                    )
                end

                local u14_2 = nil

                function u5.init(a1, a2, a3) -- Line: 2669; upvalues: u14_2 (ref)
                    a1.state = {}

                    if a2.depth == 1 then
                        u14_2 = a1
                    end
                end

                u5.childContextTypes = {}

                function u5.getChildContext(a1) -- Line: 2677
                    return {}
                end

                function u5.render(a1) -- Line: 2680; upvalues: Error (upval), u13 (upval), u5 (val)
                    if a1.state.throwError then
                        error(Error.new())
                    end

                    return (function() -- Line: 2685; upvalues: a1 (val), u13 (upval), u5 (upval)
                        if a1.props.depth < 4 then
                            return u13.createElement(
                                u5,
                                {depth = a1.props.depth + 1}
                            )
                        end

                        return u13.createElement(function() -- Line: 2692
                            return nil
                        end)
                    end)()
                end

                u14.render(u13.createElement(v1))

                expect(function() -- Line: 2700; upvalues: expect (upval), u15 (upval)
                    return expect(u15).toFlushWithoutYielding()
                end).toErrorDev("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: ContextProvider")

                u14_2:setState({throwError = true})

                expect(function() -- Line: 2712; upvalues: expect (upval), u15 (upval)
                    return expect(u15).toFlushWithoutYielding()
                end).toErrorDev("Error boundaries should implement getDerivedStateFromError()")
            end
        )

        it(
            "should not recreate masked context unless inputs have changed",
            function() -- Line: 2720; upvalues: u13 (upval), u15 (upval), u14 (upval), expect (upval)
                local u0 = 0
                local v1 = u13.Component:extend("MyComponent")
                v1.contextTypes = {}

                function v1.componentDidMount(a1) -- Line: 2725; upvalues: u15 (upval)
                    u15.unstable_yieldValue("componentDidMount")
                    a1:setState({setStateInCDU = true})
                end

                function v1.componentDidUpdate(a1, a2, a3) -- Line: 2729; upvalues: u15 (upval)
                    u15.unstable_yieldValue("componentDidUpdate")

                    if a1.state.setStateInCDU then
                        a1:setState({setStateInCDU = false})
                    end
                end

                function v1.UNSAFE_componentWillReceiveProps(a1, a2) -- Line: 2736; upvalues: u15 (upval)
                    u15.unstable_yieldValue("componentWillReceiveProps")
                    a1:setState({setStateInCDU = true})
                end

                function v1.render(a1) -- Line: 2740; upvalues: u15 (upval)
                    u15.unstable_yieldValue("render")
                    return nil
                end

                function v1.shouldComponentUpdate(a1, a2, a3) -- Line: 2744; upvalues: u15 (upval), u0 (ref)
                    u15.unstable_yieldValue("shouldComponentUpdate")

                    local v1 = u0 < 5
                    u0 = u0 + 1

                    return v1
                end

                u14.render(u13.createElement(v1))

                ;(expect(function() -- Line: 2753; upvalues: expect (upval), u15 (upval)
                    return (expect(u15)).toFlushAndYield({
                        "render",
                        "componentDidMount",
                        "shouldComponentUpdate",
                        "render",
                        "componentDidUpdate",
                        "shouldComponentUpdate",
                        "render",
                        "componentDidUpdate",
                    })
                end)).toErrorDev(
                    {
                        "Using UNSAFE_componentWillReceiveProps in strict mode is not recommended",
                        "Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: MyComponent",
                    },
                    {withoutStack = 1}
                )
            end
        )

        xit(
            "updates descendants with new context values",
            function() -- Line: 2865; upvalues: u13 (upval), u36 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local v1 = u13.Component:extend("TopContextProvider")

                function v1.init(a1) -- Line: 2869; upvalues: u0 (ref)
                    function a1.getChildContext() -- Line: 2870; upvalues: a1 (val)
                        return {count = a1.state.count}
                    end

                    function a1.render() -- Line: 2875; upvalues: a1 (val)
                        return a1.props.children
                    end

                    function a1.updateCount() -- Line: 2878; upvalues: a1 (val)
                        return a1:setState(function(a1) -- Line: 2880; types: a1: table
                            return {count = a1.count + 1}
                        end)
                    end

                    a1.state = {count = 0}
                    u0 = a1
                end

                v1.childContextTypes = {count = u36.number}
                local v2 = u13.Component:extend("Middle")
                local v3 = u13.Component:extend("Child")
                v3.contextTypes = {count = u36.number}

                u14.render(u13.createElement(v1, nil, u13.createElement(v2, nil, u13.createElement(v3))))

                expect(function() -- Line: 2910; upvalues: expect (upval), u15 (upval)
                    return (expect(u15)).toFlushAndYield({"count:0"})
                end).toErrorDev("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: Child, TopContextProvider")

                u0.updateCount()
                ;(expect(u15)).toFlushAndYield({"count:1"})
            end
        )

        xit(
            "updates descendants with multiple context-providing ancestors with new context values",
            function() -- Line: 2928; upvalues: u13 (upval), u36 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local v1 = u13.Component:extend("TopContextProvider")

                function v1.init(a1) -- Line: 2932; upvalues: u0 (ref)
                    function a1.getChildContext() -- Line: 2933; upvalues: a1 (val)
                        return {count = a1.state.count}
                    end

                    function a1.render() -- Line: 2938; upvalues: a1 (val)
                        return a1.props.children
                    end

                    function a1.updateCount() -- Line: 2941; upvalues: a1 (val)
                        return a1:setState(function(a1) -- Line: 2943; types: a1: table
                            return {count = a1.count + 1}
                        end)
                    end

                    a1.state = {count = 0}
                    u0 = a1
                end

                v1.childContextTypes = {count = u36.number}
                local v2 = u13.Component:extend("MiddleContextProvider")
                v2.childContextTypes = {name = u36.string}
                local v3 = u13.Component:extend("Child")
                v3.contextTypes = {count = u36.number}

                u14.render(u13.createElement(v1, nil, u13.createElement(v2, nil, u13.createElement(v3))))

                expect(function() -- Line: 2981; upvalues: expect (upval), u15 (upval)
                    return (expect(u15)).toFlushAndYield({"count:0"})
                end).toErrorDev("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: Child, MiddleContextProvider, TopContextProvider")

                u0.updateCount()
                ;(expect(u15)).toFlushAndYield({"count:1"})
            end
        )

        xit(
            "should not update descendants with new context values if shouldComponentUpdate returns false",
            function() -- Line: 3000; upvalues: u13 (upval), u36 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local v1 = u13.Component:extend("TopContextProvider")

                function v1.init(a1) -- Line: 3004; upvalues: u0 (ref)
                    function a1.getChildContext() -- Line: 3005; upvalues: a1 (val)
                        return {count = a1.state.count}
                    end

                    function a1.render() -- Line: 3010; upvalues: a1 (val)
                        return a1.props.children
                    end

                    function a1.updateCount() -- Line: 3013; upvalues: a1 (val)
                        return a1:setState(function(a1) -- Line: 3015; types: a1: table
                            return {count = a1.count + 1}
                        end)
                    end

                    a1.state = {count = 0}
                    u0 = a1
                end

                v1.childContextTypes = {count = u36.number}
                local v2 = u13.Component:extend("MiddleScu")

                function v2.shouldComponentUpdate(a1) -- Line: 3032
                    return false
                end

                local v3 = u13.Component:extend("MiddleContextProvider")
                v3.childContextTypes = {name = u36.string}
                local v4 = u13.Component:extend("Child")
                v4.contextTypes = {count = u36.number}

                u14.render(u13.createElement(v1, nil, u13.createElement(v2, nil, u13.createElement(v3, nil, u13.createElement(v4)))))

                expect(function() -- Line: 3063; upvalues: expect (upval), u15 (upval)
                    return (expect(u15)).toFlushAndYield({"count:0"})
                end).toErrorDev("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: Child, MiddleContextProvider, TopContextProvider")

                u0.updateCount()
                expect(u15).toFlushWithoutYielding()
            end
        )

        xit(
            "should update descendants with new context values if setState() is called in the middle of the tree",
            function() -- Line: 3080; upvalues: u13 (upval), u36 (upval), u14 (upval), expect (upval), u15 (upval)
                local u0 = nil
                local u1 = nil
                local v1 = u13.Component:extend("TopContextProvider")

                function v1.init(a1) -- Line: 3085; upvalues: u1 (ref)
                    function a1.getChildContext() -- Line: 3086; upvalues: a1 (val)
                        return {count = a1.state.count}
                    end

                    function a1.render() -- Line: 3091; upvalues: a1 (val)
                        return a1.props.children
                    end

                    function a1.updateCount() -- Line: 3094; upvalues: a1 (val)
                        return a1:setState(function(a1) -- Line: 3096; types: a1: table
                            return {count = a1.count + 1}
                        end)
                    end

                    a1.state = {count = 0}
                    u1 = a1
                end

                v1.childContextTypes = {count = u36.number}
                local v2 = u13.Component:extend("MiddleScu")

                function v2.shouldComponentUpdate(a1) -- Line: 3113
                    return false
                end

                local v3 = u13.Component:extend("MiddleContextProvider")

                function v3.init(a1) -- Line: 3119; upvalues: u0 (ref)
                    function a1.getChildContext() -- Line: 3120; upvalues: a1 (val)
                        return {name = a1.state.name}
                    end

                    function a1.updateName(a1_2) -- Line: 3125; upvalues: a1 (val)
                        a1:setState({name = a1_2})
                    end

                    function a1.render() -- Line: 3128; upvalues: a1 (val)
                        return a1.props.children
                    end

                    a1.state = {name = "brian"}
                    u0 = a1
                end

                v3.childContextTypes = {name = u36.string}
                local v4 = u13.Component:extend("Child")
                v4.contextTypes = {count = u36.number, name = u36.string}

                u14.render(u13.createElement(v1, nil, u13.createElement(v2, nil, u13.createElement(v3, nil, u13.createElement(v4)))))

                expect(function() -- Line: 3163; upvalues: expect (upval), u15 (upval)
                    return (expect(u15)).toFlushAndYield({"count:0, name:brian"})
                end).toErrorDev("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: Child, MiddleContextProvider, TopContextProvider")

                u1.updateCount()
                expect(u15).toFlushWithoutYielding()
                u0.updateName("not brian")
                ;(expect(u15)).toFlushAndYield({"count:1, name:not brian"})
            end
        )

        it(
            "does not interrupt for update at same priority",
            function() -- Line: 3181; upvalues: u15 (upval), u13 (upval), u14 (upval), expect (upval)
                local function Child(a1) -- Line: 3182; upvalues: u15 (upval)
                    u15.unstable_yieldValue("Child: " .. tostring(a1.step))
                    return nil
                end

                local function Parent(a1) -- Line: 3187; upvalues: u15 (upval), u13 (upval), Child (val)
                    u15.unstable_yieldValue("Parent: " .. tostring(a1.step))
                    return u13.createElement(
                        Child,
                        {step = a1.step}
                    )
                end

                u14.render(
                    u13.createElement(
                        Parent,
                        {step = 1}
                    )
                )

                ;(expect(u15)).toFlushAndYieldThrough({"Parent: 1"})

                u14.render(
                    u13.createElement(
                        Parent,
                        {step = 2}
                    )
                )

                ;(expect(u15)).toFlushAndYield({"Child: 1", "Parent: 2", "Child: 2"})
            end
        )

        it(
            "does not interrupt for update at lower priority",
            function() -- Line: 3206; upvalues: u15 (upval), u13 (upval), u14 (upval), expect (upval)
                local function Child(a1) -- Line: 3207; upvalues: u15 (upval)
                    u15.unstable_yieldValue("Child: " .. tostring(a1.step))
                    return nil
                end

                local function Parent(a1) -- Line: 3213; upvalues: u15 (upval), u13 (upval), Child (val)
                    u15.unstable_yieldValue("Parent: " .. tostring(a1.step))
                    return u13.createElement(
                        Child,
                        {step = a1.step}
                    )
                end

                u14.render(
                    u13.createElement(
                        Parent,
                        {step = 1}
                    )
                )

                ;(expect(u15)).toFlushAndYieldThrough({"Parent: 1"})
                u14.expire(2000)

                u14.render(
                    u13.createElement(
                        Parent,
                        {step = 2}
                    )
                )

                ;(expect(u15)).toFlushAndYield({"Child: 1", "Parent: 2", "Child: 2"})
            end
        )

        it(
            "does interrupt for update at higher priority",
            function() -- Line: 3235; upvalues: u15 (upval), u13 (upval), u14 (upval), expect (upval)
                local function Child(a1) -- Line: 3236; upvalues: u15 (upval)
                    u15.unstable_yieldValue("Child: " .. tostring(a1.step))
                    return nil
                end

                local function Parent(a1) -- Line: 3241; upvalues: u15 (upval), u13 (upval), Child (val)
                    u15.unstable_yieldValue("Parent: " .. tostring(a1.step))
                    return u13.createElement(
                        Child,
                        {step = a1.step}
                    )
                end

                u14.render(
                    u13.createElement(
                        Parent,
                        {step = 1}
                    )
                )

                ;(expect(u15)).toFlushAndYieldThrough({"Parent: 1"})

                u14.flushSync(function() -- Line: 3255; upvalues: u14 (upval), u13 (upval), Parent (val)
                    return u14.render(
                        u13.createElement(
                            Parent,
                            {step = 2}
                        )
                    )
                end)

                ;(expect(u15)).toHaveYielded({"Parent: 2", "Child: 2"})
                expect(u15).toFlushAndYield({})
            end
        )
    end
)