-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-roblox@17.3.13"]["react-roblox"].client.__tests__["ReactRobloxFiber.spec"]
-- Decompile time: 83.65 ms

local Parent = script.Parent.Parent.Parent.Parent
local u5 = nil
local u6 = nil
local u7 = nil
local u8 = nil
local u9 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local xit = JestGlobals.xit

beforeEach(function()
    -- Line: 29
    -- upvalues: jest (val), u5 (ref), Parent (val), u6 (ref), u9 (ref), u7 (ref), u8 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    u5 = require(Parent.React)
    u6 = require(Parent.ReactRoblox)
    u9 = Instance.new("Folder")
    u7 = u6.createRoot(u9)
    u8 = require(Parent.Scheduler)
end)

it(
    "should render one portal",
    function() -- Line: 253; upvalues: u7 (ref), u5 (ref), u6 (ref), u8 (ref), expect (val)
        local Frame = Instance.new("Frame")
        u7:render(
            (u5.createElement(
                "Frame",
                {},
                (u6.createPortal(
                    u5.createElement(
                        "TextLabel",
                        {Text = "portal"}
                    ),
                    Frame
                ))
            ))
        )

        u8.unstable_flushAllWithoutAsserting()

        local Children = Frame:GetChildren()
        expect(#Children).toBe(1)
        expect(Children[1].ClassName).toBe("TextLabel")
        expect(Children[1].Text).toBe("portal")
        u7:unmount()
        u8.unstable_flushAllWithoutAsserting()
        expect(#(Frame:GetChildren())).toBe(0)
    end
)

it(
    "should render many portals",
    function() -- Line: 311; upvalues: u5 (ref), u6 (ref), u7 (ref), u8 (ref), expect (val), u9 (ref)
        local Frame = Instance.new("Frame")
        local Frame_2 = Instance.new("Frame")
        local u6_2 = {}
        local u12 = u5.Component:extend("Child")

        function u12.componentDidMount(a1) -- Line: 319; upvalues: u6_2 (ref)
            local v1 = u6_2
            local v2 = #u6_2 + 1
            v1[v2] = a1.props.name .. " componentDidMount"
        end

        function u12.componentDidUpdate(a1) -- Line: 323; upvalues: u6_2 (ref)
            local v1 = u6_2
            local v2 = #u6_2 + 1
            v1[v2] = a1.props.name .. " componentDidUpdate"
        end

        function u12.componentWillUnmount(a1) -- Line: 327; upvalues: u6_2 (ref)
            local v1 = u6_2
            local v2 = #u6_2 + 1
            v1[v2] = a1.props.name .. " componentWillUnmount"
        end

        function u12:render() -- Line: 331; upvalues: u5 (upval)
            return u5.createElement(
                "TextLabel",
                {Text = self.props.name}
            )
        end

        local v1 = u5.Component:extend("Parent")

        function v1.componentDidMount(a1) -- Line: 337; upvalues: u6_2 (ref)
            local v1 = u6_2
            local v2 = #u6_2 + 1
            v1[v2] = "Parent:" .. a1.props.step .. " componentDidMount"
        end

        function v1.componentDidUpdate(a1) -- Line: 341; upvalues: u6_2 (ref)
            local v1 = u6_2
            local v2 = #u6_2 + 1
            v1[v2] = "Parent:" .. a1.props.step .. " componentDidUpdate"
        end

        function v1.componentWillUnmount(a1) -- Line: 345; upvalues: u6_2 (ref)
            local v1 = u6_2
            local v2 = #u6_2 + 1
            v1[v2] = "Parent:" .. a1.props.step .. " componentWillUnmount"
        end

        function v1:render() -- Line: 349; upvalues: u5 (upval), u12 (val), u6 (upval), Frame (val), Frame_2 (val)
            local step = self.props.step
            local v1 = {}
            local v2 = u5.createElement(
                u12,
                {key = "a", name = "normal[0]:" .. step}
            )
            local v3 = u6.createPortal(
                u5.createElement(
                    u12,
                    {key = "b", name = "portal1[0]:" .. step}
                ),
                Frame
            )
            local v4 = u5.createElement(
                u12,
                {key = "c", name = "normal[1]:" .. step}
            )
            local createPortal_2 = u6.createPortal
            local v5 = {
                u5.createElement(
                    u12,
                    {key = "d", name = "portal2[0]:" .. step}
                ),
                (u5.createElement(
                    u12,
                    {key = "e", name = "portal2[1]:" .. step}
                )),
            }
            v1[1] = v2
            v1[2] = v3
            v1[3] = v4
            v1[4] = createPortal_2(v5, Frame_2)

            return v1
        end

        u7:render(
            (u5.createElement(
                v1,
                {step = "a"}
            ))
        )

        u8.unstable_flushAllWithoutAsserting()

        local Children = Frame:GetChildren()
        expect(#Children).toBe(1)
        expect(Children[1].ClassName).toBe("TextLabel")
        expect(Children[1].Text).toBe("portal1[0]:a")

        local Children_2 = Frame_2:GetChildren()
        expect(#Children_2).toBe(2)
        expect(Children_2[1].ClassName).toBe("TextLabel")
        expect(Children_2[1].Text).toBe("portal2[0]:a")
        expect(Children_2[2].ClassName).toBe("TextLabel")
        expect(Children_2[2].Text).toBe("portal2[1]:a")

        local Children_3 = u9:GetChildren()
        expect(#Children_3).toBe(2)
        expect(Children_3[1].ClassName).toBe("TextLabel")
        expect(Children_3[1].Text).toBe("normal[0]:a")
        expect(Children_3[2].ClassName).toBe("TextLabel")
        expect(Children_3[2].Text).toBe("normal[1]:a")

        ;(expect(u6_2)).toEqual({
            "normal[0]:a componentDidMount",
            "portal1[0]:a componentDidMount",
            "normal[1]:a componentDidMount",
            "portal2[0]:a componentDidMount",
            "portal2[1]:a componentDidMount",
            "Parent:a componentDidMount",
        })

        u6_2 = {}
        u7:render(
            (u5.createElement(
                v1,
                {step = "b"}
            ))
        )

        u8.unstable_flushAllWithoutAsserting()

        local v2 = Frame:GetChildren()
        expect(#v2).toBe(1)
        expect(v2[1].ClassName).toBe("TextLabel")
        expect(v2[1].Text).toBe("portal1[0]:b")

        local v3 = Frame_2:GetChildren()
        expect(#v3).toBe(2)
        expect(v3[1].ClassName).toBe("TextLabel")
        expect(v3[1].Text).toBe("portal2[0]:b")
        expect(v3[2].ClassName).toBe("TextLabel")
        expect(v3[2].Text).toBe("portal2[1]:b")

        local v4 = u9:GetChildren()
        expect(#v4).toBe(2)
        expect(v4[1].ClassName).toBe("TextLabel")
        expect(v4[1].Text).toBe("normal[0]:b")
        expect(v4[2].ClassName).toBe("TextLabel")
        expect(v4[2].Text).toBe("normal[1]:b")

        ;(expect(u6_2)).toEqual({
            "normal[0]:b componentDidUpdate",
            "portal1[0]:b componentDidUpdate",
            "normal[1]:b componentDidUpdate",
            "portal2[0]:b componentDidUpdate",
            "portal2[1]:b componentDidUpdate",
            "Parent:b componentDidUpdate",
        })

        u6_2 = {}
        u7:unmount()
        u8.unstable_flushAllWithoutAsserting()
        expect(#(Frame:GetChildren())).toBe(0)
        expect(#(Frame_2:GetChildren())).toBe(0)
        expect(#(u9:GetChildren())).toBe(0)

        ;(expect(u6_2)).toEqual({
            "Parent:b componentWillUnmount",
            "normal[0]:b componentWillUnmount",
            "portal1[0]:b componentWillUnmount",
            "normal[1]:b componentWillUnmount",
            "portal2[0]:b componentWillUnmount",
            "portal2[1]:b componentWillUnmount",
        })
    end
)

it(
    "should render nested portals",
    function() -- Line: 470; upvalues: u7 (ref), u5 (ref), u6 (ref), u8 (ref), expect (val), u9 (ref)
        local Frame = Instance.new("Frame")
        local Frame_2 = Instance.new("Frame")
        local Frame_3 = Instance.new("Frame")
        local v1 = u7
        local v2 = {}
        local v3 = u5.createElement(
            "TextLabel",
            {key = "a", Text = "normal[0]"}
        )
        local v4 = u6.createPortal(
            {
                u5.createElement(
                    "TextLabel",
                    {key = "b", Text = "portal1[0]"}
                ),
                u6.createPortal(
                    u5.createElement(
                        "TextLabel",
                        {key = "c", Text = "portal2[0]"}
                    ),
                    Frame_2
                ),
                u6.createPortal(
                    u5.createElement(
                        "TextLabel",
                        {key = "d", Text = "portal3[0]"}
                    ),
                    Frame_3
                ),
                (u5.createElement(
                    "TextLabel",
                    {key = "e", Text = "portal1[1]"}
                )),
            },
            Frame
        )
        v2[1] = v3
        v2[2] = v4
        v2[3] = u5.createElement(
            "TextLabel",
            {key = "f", Text = "normal[1]"}
        )

        v1:render(v2)
        u8.unstable_flushAllWithoutAsserting()

        local Children = Frame:GetChildren()
        expect(#Children).toBe(2)
        expect(Children[1].Text).toBe("portal1[0]")
        expect(Children[2].Text).toBe("portal1[1]")

        local Children_2 = Frame_2:GetChildren()
        expect(#Children_2).toBe(1)
        expect(Children_2[1].Text).toBe("portal2[0]")

        local Children_3 = Frame_3:GetChildren()
        expect(#Children_3).toBe(1)
        expect(Children_3[1].Text).toBe("portal3[0]")

        local Children_4 = u9:GetChildren()
        expect(#Children_4).toBe(2)
        expect(Children_4[1].Text).toBe("normal[0]")
        expect(Children_4[2].Text).toBe("normal[1]")
        u7:unmount()
        u8.unstable_flushAllWithoutAsserting()
        expect(#Frame:GetChildren()).toBe(0)
        expect(#Frame_2:GetChildren()).toBe(0)
        expect(#Frame_3:GetChildren()).toBe(0)
        expect(#u9:GetChildren()).toBe(0)
    end
)

it(
    "should reconcile portal children",
    function() -- Line: 522; upvalues: u7 (ref), u5 (ref), u6 (ref), u8 (ref), expect (val), u9 (ref)
        local Frame = Instance.new("Frame")
        u7:render(
            (u5.createElement(
                "Frame",
                {},
                {
                    u6.createPortal(
                        u5.createElement(
                            "TextLabel",
                            {Text = "portal:1"}
                        ),
                        Frame
                    ),
                }
            ))
        )

        u8.unstable_flushAllWithoutAsserting()
        expect(#Frame:GetChildren()).toBe(1)
        expect(Frame:GetChildren()[1].Text).toBe("portal:1")
        expect(#u9:GetChildren()).toBe(1)
        expect(#u9:GetChildren()[1]:GetChildren()).toBe(0)

        u7:render(
            (u5.createElement(
                "Frame",
                {},
                {
                    u6.createPortal(
                        u5.createElement(
                            "TextLabel",
                            {Text = "portal:2"}
                        ),
                        Frame
                    ),
                }
            ))
        )

        u8.unstable_flushAllWithoutAsserting()
        expect(#Frame:GetChildren()).toBe(1)
        expect(Frame:GetChildren()[1].Text).toBe("portal:2")
        expect(#u9:GetChildren()).toBe(1)
        expect(#u9:GetChildren()[1]:GetChildren()).toBe(0)

        u7:render(
            (u5.createElement(
                "Frame",
                {},
                {
                    u6.createPortal(
                        u5.createElement(
                            "TextLabel",
                            {Text = "portal:3"}
                        ),
                        Frame
                    ),
                }
            ))
        )

        u8.unstable_flushAllWithoutAsserting()
        expect(#Frame:GetChildren()).toBe(1)
        expect(Frame:GetChildren()[1].Text).toBe("portal:3")
        expect(#u9:GetChildren()).toBe(1)
        expect(#u9:GetChildren()[1]:GetChildren()).toBe(0)

        u7:render(
            (u5.createElement(
                "Frame",
                {},
                (u6.createPortal(
                    {
                        u5.createElement(
                            "TextLabel",
                            {key = "1", Text = "Hi"}
                        ),
                        u5.createElement(
                            "TextLabel",
                            {key = "2", Text = "Bye"}
                        ),
                    },
                    Frame
                ))
            ))
        )

        u8.unstable_flushAllWithoutAsserting()
        expect(#Frame:GetChildren()).toBe(2)
        expect(Frame:GetChildren()[1].Text).toBe("Hi")
        expect(Frame:GetChildren()[2].Text).toBe("Bye")
        expect(#u9:GetChildren()).toBe(1)
        expect(#u9:GetChildren()[1]:GetChildren()).toBe(0)

        u7:render(
            (u5.createElement(
                "Frame",
                {},
                (u6.createPortal(
                    {
                        u5.createElement(
                            "TextLabel",
                            {key = "1", Text = "Bye"}
                        ),
                        u5.createElement(
                            "TextLabel",
                            {key = "2", Text = "Hi"}
                        ),
                    },
                    Frame
                ))
            ))
        )

        u8.unstable_flushAllWithoutAsserting()
        expect(#Frame:GetChildren()).toBe(2)
        expect(Frame:GetChildren()[1].Text).toBe("Bye")
        expect(Frame:GetChildren()[2].Text).toBe("Hi")
        expect(#u9:GetChildren()).toBe(1)
        expect(#u9:GetChildren()[1]:GetChildren()).toBe(0)

        u7:render(
            (u5.createElement(
                "Frame",
                {},
                (u6.createPortal(nil, Frame))
            ))
        )

        u8.unstable_flushAllWithoutAsserting()
        expect(#Frame:GetChildren()).toBe(0)
        expect(#u9:GetChildren()).toBe(1)
        expect(#u9:GetChildren()[1]:GetChildren()).toBe(0)
    end
)

it(
    "should unmount empty portal component wherever it appears",
    function() -- Line: 612; upvalues: u5 (ref), u6 (ref), u7 (ref), u8 (ref), expect (val), u9 (ref)
        local Frame = Instance.new("Frame")
        local u3 = nil
        local u4 = nil
        local v1 = u5.Component:extend("Wrapper")

        function v1.init(a1) -- Line: 619
            a1:setState({show = true})
        end

        function v1:render() -- Line: 625; upvalues: u3 (ref), u4 (ref), u5 (upval), u6 (upval), Frame (val)
            u3 = self.state

            function u4(...) -- Line: 627; upvalues: self (val)
                self:setState(...)
            end

            return u5.createElement(
                "Frame",
                {},
                self.state.show
                    and u5.createElement(
                        u5.Fragment,
                        nil,
                        u6.createPortal(nil, Frame),
                        u5.createElement(
                            "TextLabel",
                            {Text = "child"}
                        )
                    ),
                u5.createElement(
                    "TextLabel",
                    {Text = "parent"}
                )
            )
        end

        u7:render((u5.createElement(v1)))
        u8.unstable_flushAllWithoutAsserting()
        expect(#u9:GetChildren()).toBe(1)

        local Children = u9:GetChildren()[1]:GetChildren()
        expect(#Children).toBe(2)
        expect(Children[1].Text).toBe("child")
        expect(Children[2].Text).toBe("parent")
        u4({show = false})
        u8.unstable_flushAllWithoutAsserting()
        expect(u3.show).toBe(false)
        expect(#u9:GetChildren()).toBe(1)

        v1 = u9:GetChildren()[1]:GetChildren()
        expect(#v1).toBe(1)
        expect(v1[1].Text).toBe("parent")
    end
)

it(
    "should pass portal context when rendering subtree elsewhere",
    function() -- Line: 919; upvalues: u5 (ref), u6 (ref), u7 (ref), u8 (ref), expect (val), u9 (ref)
        local Folder = Instance.new("Folder")
        local u6_2 = u5.createContext(1)

        local function Consumer() -- Line: 924; upvalues: u5 (upval), u6_2 (val)
            return u5.createElement(
                u6_2.Consumer,
                nil,
                function(a1) -- Line: 925; upvalues: u5 (upval)
                    return u5.createElement(
                        "TextLabel",
                        {Text = tostring(a1)}
                    )
                end
            )
        end

        u7:render(
            (u5.createElement(
                function(a1) -- Line: 930; upvalues: u5 (upval), u6_2 (val), u6 (upval), Consumer (val), Folder (val)
                    return u5.createElement(
                        u6_2.Provider,
                        {value = a1.value},
                        {
                            Portal = u6.createPortal(
                                {Consumer = u5.createElement(Consumer)},
                                Folder
                            ),
                        }
                    )
                end,
                {value = "bar"}
            ))
        )

        u8.unstable_flushAllWithoutAsserting()
        expect(#u9:GetChildren()).toBe(0)
        expect(#Folder:GetChildren()).toBe(1)
        expect(Folder:GetChildren()[1].Text).toBe("bar")
    end
)

it(
    "should update portal context if it changes due to setState",
    function() -- Line: 947; upvalues: u5 (ref), u6 (ref), u7 (ref), u8 (ref), expect (val), u9 (ref)
        local Folder = Instance.new("Folder")
        local u6_2 = u5.createContext(1)

        local function Consumer() -- Line: 952; upvalues: u5 (upval), u6_2 (val)
            return u5.createElement(
                u6_2.Consumer,
                nil,
                function(a1) -- Line: 953; upvalues: u5 (upval)
                    return u5.createElement(
                        "TextLabel",
                        {Text = tostring(a1)}
                    )
                end
            )
        end

        local u8_2 = nil
        local v1 = u5.Component:extend("Parent")

        function v1.init(a1) -- Line: 962
            a1:setState({value = "initial"})
        end

        function v1:render()
            -- Line: 968
            -- upvalues: u8_2 (ref), u5 (upval), u6_2 (val), u6 (upval), Consumer (val), Folder (val)
            function u8_2(...) -- Line: 969; upvalues: self (val)
                self:setState(...)
            end

            return u5.createElement(
                u6_2.Provider,
                {value = self.state.value},
                {
                    Portal = u6.createPortal(
                        {Consumer = u5.createElement(Consumer)},
                        Folder
                    ),
                }
            )
        end

        u7:render((u5.createElement(v1)))
        u8.unstable_flushAllWithoutAsserting()
        expect(#u9:GetChildren()).toBe(0)
        expect(#Folder:GetChildren()).toBe(1)
        expect(Folder:GetChildren()[1].Text).toBe("initial")
        u8_2({value = "changed"})
        u8.unstable_flushAllWithoutAsserting()
        expect(#u9:GetChildren()).toBe(0)
        expect(#Folder:GetChildren()).toBe(1)
        expect(Folder:GetChildren()[1].Text).toBe("changed")
    end
)

it(
    "should update portal context if it changes due to re-render",
    function() -- Line: 995; upvalues: u5 (ref), u6 (ref), u7 (ref), u8 (ref), expect (val), u9 (ref)
        local Folder = Instance.new("Folder")
        local u6_2 = u5.createContext(1)

        local function Consumer() -- Line: 1001; upvalues: u5 (upval), u6_2 (val)
            return u5.createElement(
                u6_2.Consumer,
                nil,
                function(a1) -- Line: 1002; upvalues: u5 (upval)
                    return u5.createElement(
                        "TextLabel",
                        {Text = tostring(a1)}
                    )
                end
            )
        end

        local function Parent(a1)
            -- Line: 1007
            -- upvalues: u5 (upval), u6_2 (val), u6 (upval), Consumer (val), Folder (val)
            return u5.createElement(
                u6_2.Provider,
                {value = a1.value},
                {
                    Portal = u6.createPortal(
                        {Consumer = u5.createElement(Consumer)},
                        Folder
                    ),
                }
            )
        end

        u7:render(
            (u5.createElement(
                Parent,
                {value = "initial"}
            ))
        )

        u8.unstable_flushAllWithoutAsserting()
        expect(#u9:GetChildren()).toBe(0)
        expect(#Folder:GetChildren()).toBe(1)
        expect(Folder:GetChildren()[1].Text).toBe("initial")

        u7:render(
            (u5.createElement(
                Parent,
                {value = "changed"}
            ))
        )

        u8.unstable_flushAllWithoutAsserting()
        expect(#u9:GetChildren()).toBe(0)
        expect(#Folder:GetChildren()).toBe(1)
        expect(Folder:GetChildren()[1].Text).toBe("changed")
    end
)

xit(
    "should bubble events from the portal to the parent",
    function() -- Line: 1051
    end
)

xit(
    "should not onMouseLeave when staying in the portal",
    function() -- Line: 1083
    end
)

it(
    "should throw on bad createPortal argument",
    function() -- Line: 1228; upvalues: expect (val), u6 (ref), u5 (ref)
        expect(function() -- Line: 1229; upvalues: u6 (upval), u5 (upval)
            u6.createPortal(u5.createElement("Frame"))
        end).toThrow("Target container is not a Roblox Instance.")

        expect(function() -- Line: 1232; upvalues: u6 (upval), u5 (upval)
            u6.createPortal(u5.createElement("Frame"), "hi")
        end).toThrow("Target container is not a Roblox Instance.")
    end
)