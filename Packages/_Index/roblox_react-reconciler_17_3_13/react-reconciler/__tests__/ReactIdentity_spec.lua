-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactIdentity.spec"]
-- Decompile time: 42.78 ms

local u0 = nil
local u1 = nil
local u2 = nil
local u3 = nil
local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local xit = JestGlobals.xit
local jest = JestGlobals.jest

beforeEach(function() -- Line: 23; upvalues: jest (val), u0 (ref), Parent (val), u2 (ref), u1 (ref), u3 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    u0 = require(Parent.React)
    u2 = require(Parent.Dev.ReactRoblox)
    u1 = require(Parent.Scheduler)
    local Folder = Instance.new("Folder")
    u3 = u2.createRoot(Folder)
end)

it(
    "should allow key property to express identity",
    function() -- Line: 73; upvalues: u0 (ref), u3 (ref), u1 (ref), expect (val)
        local u2 = u0.createRef()

        local function Component(a1) -- Line: 75; upvalues: u0 (upval), u2 (val)
            local v1
            local v2 = {}

            for i = 1, 500 do
                v1 = a1.invert and tostring(51 - i) or tostring(i)
                v2[v1] = (u0.createElement(
                    "TextLabel",
                    {Text = i}
                ))
            end

            return u0.createElement(
                "Frame",
                {ref = u2},
                unpack(v2)
            )
        end

        local function childrenByProp(a1) -- Line: 85
            local v1 = {}

            for i, j in a1 do
                v1[j.Text] = j
            end

            return v1
        end

        u3:render((u0.createElement(Component)))
        u1.unstable_flushAllWithoutAsserting()

        local v1 = {}

        for i, j in (u2.current:GetChildren()) do
            v1[j.Text] = j
        end

        u3:render(
            (u0.createElement(
                Component,
                {invert = true}
            ))
        )

        u1.unstable_flushAllWithoutAsserting()

        local v2 = {}

        for k, n in (u2.current:GetChildren()) do
            v2[n.Text] = n
        end

        for m = 1, 500 do
            expect(v1[m]).toBe(v2[51 - m])
            expect(v1[51 - m]).toBe(v2[m])
        end
    end
)

it(
    "should allow table key to express identity",
    function() -- Line: 114; upvalues: u0 (ref), u3 (ref), u1 (ref), expect (val)
        local u2 = u0.createRef()

        local function Component(a1) -- Line: 116; upvalues: u0 (upval), u2 (val)
            local v1
            local v2 = {}

            for i = 1, 50 do
                v1 = a1.invert and tostring(51 - i) or tostring(i)
                v2[v1] = (u0.createElement(
                    "TextLabel",
                    {Text = i}
                ))
            end

            return u0.createElement(
                "Frame",
                {ref = u2},
                v2
            )
        end

        local function childrenByProp(a1) -- Line: 126
            local v1 = {}

            for i, j in a1 do
                v1[j.Text] = j
            end

            return v1
        end

        u3:render((u0.createElement(Component)))
        u1.unstable_flushAllWithoutAsserting()

        local v1 = {}

        for i, j in (u2.current:GetChildren()) do
            v1[j.Text] = j
        end

        u3:render(
            (u0.createElement(
                Component,
                {invert = true}
            ))
        )

        u1.unstable_flushAllWithoutAsserting()

        local v2 = {}

        for k, n in (u2.current:GetChildren()) do
            v2[n.Text] = n
        end

        for m = 1, 50 do
            expect(v1[m]).toBe(v2[51 - m])
            expect(v1[51 - m]).toBe(v2[m])
        end
    end
)

it(
    "should use table key to express identity when updating children type",
    function() -- Line: 154; upvalues: u0 (ref), u3 (ref), u1 (ref), expect (val)
        local u2 = u0.createRef()

        local function Component(a1) -- Line: 157; upvalues: u0 (upval), u2 (val)
            local v1
            local v2 = {}
            local count = a1.count

            for i = 1, count do
                v1 = tostring(i)
                v2[v1] = (u0.createElement(
                    "TextLabel",
                    {Text = tostring(i)}
                ))
            end

            if a1.count == 0 then
                v2.Test = u0.createElement("Frame")
            end

            return u0.createElement(
                "Frame",
                {ref = u2},
                v2
            )
        end

        u3:render(
            (u0.createElement(
                Component,
                {count = 0}
            ))
        )

        u1.unstable_flushAllWithoutAsserting()
        expect(u2.current:FindFirstChild((tostring("Test")))).never.toBe(nil)

        u3:render(
            (u0.createElement(
                Component,
                {count = 15, complexComponents = false}
            ))
        )

        u1.unstable_flushAllWithoutAsserting()

        for i = 1, 15 do
            expect(u2.current:FindFirstChild((tostring(i)))).never.toBe(nil)
        end
    end
)

it(
    "should defer to provided key if both are present",
    function() -- Line: 189; upvalues: u0 (ref), expect (val), u3 (ref), u1 (ref)
        local u2 = u0.createRef()

        local function Component(a1) -- Line: 191; upvalues: u0 (upval), u2 (val)
            local v1, v2
            local v3 = {}

            for i = 1, 50 do
                v1 = a1.invert and tostring(51 - i) or tostring(i)
                v2 = tostring(i)
                v3[v2] = (u0.createElement(
                    "TextLabel",
                    {key = v1, Text = i}
                ))
            end

            return u0.createElement(
                "Frame",
                {ref = u2},
                v3
            )
        end

        local function childrenByProp(a1) -- Line: 204
            local v1 = {}

            for i, j in a1 do
                v1[j.Text] = j
            end

            return v1
        end

        ;(expect(function() -- Line: 212; upvalues: u3 (upval), u0 (upval), Component (val), u1 (upval)
            u3:render((u0.createElement(Component)))
            u1.unstable_flushAllWithoutAsserting()
        end)).toErrorDev({
            "Please provide only one key definition. When both are present, the \"key\" prop will take precedence.",
        })

        local v1 = {}

        for i, j in (u2.current:GetChildren()) do
            v1[j.Text] = j
        end

        u3:render(
            (u0.createElement(
                Component,
                {invert = true}
            ))
        )

        u1.unstable_flushAllWithoutAsserting()

        local v2 = {}

        for k, n in (u2.current:GetChildren()) do
            v2[n.Text] = n
        end

        for m = 1, 50 do
            expect(v1[m]).toBe(v2[51 - m])
            expect(v1[51 - m]).toBe(v2[m])
        end
    end
)

it(
    "should use composite identity",
    function() -- Line: 235; upvalues: u0 (ref), u3 (ref), u1 (ref), expect (val)
        local v1 = u0.Component:extend("Wrapper")

        function v1:render() -- Line: 237; upvalues: u0 (upval)
            return u0.createElement("Frame", nil, self.props.children)
        end

        local v2 = u0.createRef()
        local v3 = u0.createRef()

        u3:render(
            (u0.createElement(
                v1,
                {key = "wrap1"},
                (u0.createElement(
                    "Frame",
                    {ref = v2}
                ))
            ))
        )

        u1.unstable_flushAllWithoutAsserting()

        u3:render(
            (u0.createElement(
                v1,
                {key = "wrap2"},
                (u0.createElement(
                    "Frame",
                    {ref = v3}
                ))
            ))
        )

        u1.unstable_flushAllWithoutAsserting()
        expect(v2.current).never.toBe(v3.current)
    end
)

local function renderAComponentWithKeyIntoContainer(a1, a2)
    -- Line: 265
    -- upvalues: u0 (ref), u3 (ref), u1 (ref), expect (val)
    local u4 = u0.createRef()
    local v1 = u0.Component:extend("Wrapper")

    function v1.render(a1_2) -- Line: 269; upvalues: u0 (upval), u4 (val), a1 (val)
        return u0.createElement(
            "Frame",
            nil,
            u0.createElement(
                "Frame",
                {ref = u4, key = a1}
            )
        )
    end

    u3:render(u0.createElement(v1), a2)
    u1.unstable_flushAllWithoutAsserting()
    expect(u4.current).never.toBe(nil)
end

it(
    "should allow any character as a key, in a detached parent",
    function() -- Line: 284; upvalues: u0 (ref), renderAComponentWithKeyIntoContainer (val)
        renderAComponentWithKeyIntoContainer("<'WEIRD/&\\key'>", (u0.createElement("Frame")))
    end
)

it(
    "should allow any character as a key, in an attached parent",
    function() -- Line: 289; upvalues: u0 (ref), u3 (ref), u1 (ref), renderAComponentWithKeyIntoContainer (val)
        local Frame = u0.createElement("Frame")
        u3:render(Frame)
        u1.unstable_flushAllWithoutAsserting()
        renderAComponentWithKeyIntoContainer("<'WEIRD/&\\key'>", Frame)
    end
)

it(
    "should let restructured components retain their uniqueness",
    function() -- Line: 316; upvalues: u0 (ref), expect (val), u3 (ref), u1 (ref)
        local Frame = u0.createElement("Frame")
        local Frame_2 = u0.createElement("Frame")
        local Frame_3 = u0.createElement("Frame")
        local u17 = u0.Component:extend("TestComponent")

        function u17:render() -- Line: 322; upvalues: u0 (upval), Frame_3 (val)
            return u0.createElement("Frame", nil, Frame_3, self.props.children[1], self.props.children[2])
        end

        local u24 = u0.Component:extend("TestContainer")

        function u24.render(a1) -- Line: 333; upvalues: u0 (upval), u17 (val), Frame (val), Frame_2 (val)
            return u0.createElement(u17, nil, Frame, Frame_2)
        end

        expect(function() -- Line: 337; upvalues: u3 (upval), u0 (upval), u24 (val), u1 (upval)
            u3:render((u0.createElement(u24)))
            u1.unstable_flushAllWithoutAsserting()
        end).never.toThrow()
    end
)

it(
    "should let nested restructures retain their uniqueness",
    function() -- Line: 343; upvalues: u0 (ref), expect (val), u3 (ref), u1 (ref)
        local Frame = u0.createElement("Frame")
        local Frame_2 = u0.createElement("Frame")
        local Frame_3 = u0.createElement("Frame")
        local u17 = u0.Component:extend("TestComponent")

        function u17:render() -- Line: 349; upvalues: u0 (upval), Frame_3 (val)
            return u0.createElement("Frame", nil, Frame_3, self.props.children[1], self.props.children[2])
        end

        local u24 = u0.Component:extend("TestContainer")

        function u24.render(a1) -- Line: 360; upvalues: u0 (upval), u17 (val), Frame (val), Frame_2 (val)
            return u0.createElement("Frame", nil, u0.createElement(u17, nil, Frame, Frame_2))
        end

        expect(function() -- Line: 368; upvalues: u3 (upval), u0 (upval), u24 (val), u1 (upval)
            u3:render((u0.createElement(u24)))
            u1.unstable_flushAllWithoutAsserting()
        end).never.toThrow()
    end
)

xit(
    "should let text nodes retain their uniqueness",
    function() -- Line: 375; upvalues: u0 (ref), expect (val), u3 (ref), u1 (ref)
        local u5 = u0.Component:extend("TestComponent")

        function u5:render() -- Line: 377; upvalues: u0 (upval)
            return u0.createElement("Frame", nil, self.props.children, u0.createElement("Frame"))
        end

        local u12 = u0.Component:extend("TestContainer")

        function u12.render(a1) -- Line: 387; upvalues: u0 (upval), u5 (val)
            return u0.createElement(
                u5,
                nil,
                u0.createElement("Frame"),
                nil,
                {"second"}
            )
        end

        expect(function() -- Line: 397; upvalues: u3 (upval), u0 (upval), u12 (val), u1 (upval)
            u3:render((u0.createElement(u12)))
            u1.unstable_flushAllWithoutAsserting()
        end).never.toThrow()
    end
)

it(
    "should retain key during updates in composite components",
    function() -- Line: 403; upvalues: u0 (ref), u3 (ref), u1 (ref), expect (val)
        local u2 = u0.createRef()
        local u3_2 = nil
        local u9 = u0.Component:extend("TestComponent")

        function u9:render() -- Line: 408; upvalues: u0 (upval), u2 (val)
            return u0.createElement(
                "Frame",
                {ref = u2},
                self.props.children
            )
        end

        local v1 = u0.Component:extend("TestContainer")

        function v1.init(a1) -- Line: 413; upvalues: u3_2 (ref)
            a1.state = {swapped = false}

            function u3_2() -- Line: 416; upvalues: a1 (val)
                a1:setState({swapped = true})
            end
        end

        function v1:render() -- Line: 421; upvalues: u0 (upval), u9 (val)
            return u0.createElement(u9, nil, self.state.swapped and self.props.second or self.props.first, self.state.swapped and self.props.first or self.props.second)
        end

        local v2 = u0.createElement(
            "TextLabel",
            {key = "A", Text = "Hello"}
        )
        local v3 = u0.createElement(
            "TextLabel",
            {key = "B", Text = "World"}
        )

        local function childrenByProp(a1) -- Line: 433
            local v1 = {}

            for i, j in a1 do
                v1[j.Text] = j
            end

            return v1
        end

        u3:render(
            (u0.createElement(
                v1,
                {first = v2, second = v3}
            ))
        )

        u1.unstable_flushAllWithoutAsserting()

        v3 = {}

        for i, j in (u2.current:GetChildren()) do
            v3[j.Text] = j
        end

        u3_2()

        v2 = {}

        for k, n in (u2.current:GetChildren()) do
            v2[n.Text] = n
        end

        expect(v3.Hello).toBe(v2.Hello)
        expect(v3.World).toBe(v2.World)
    end
)

it(
    "should not allow implicit and explicit keys to collide",
    function() -- Line: 454; upvalues: u0 (ref), expect (val), u3 (ref), u1 (ref)
        local function u0_2(a1) -- Line: 455; upvalues: u0 (upval)
            return u0.createElement(
                "Frame",
                nil,
                u0.createElement("Frame"),
                u0.createElement(
                    "Frame",
                    {key = "1"}
                )
            )
        end

        expect(function() -- Line: 464; upvalues: u3 (upval), u0 (upval), u0_2 (val), u1 (upval)
            u3:render((u0.createElement(u0_2)))
            u1.unstable_flushAllWithoutAsserting()
        end).never.toThrow()
    end
)