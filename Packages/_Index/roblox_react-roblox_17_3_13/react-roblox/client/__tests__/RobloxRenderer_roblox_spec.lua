-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-roblox@17.3.13"]["react-roblox"].client.__tests__["RobloxRenderer.roblox.spec"]
-- Decompile time: 44.10 ms

local Parent = script.Parent.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local describe = JestGlobals.describe
local u14 = nil
local u15 = nil
local u16 = nil
local u17 = nil
local u18 = nil

beforeEach(function()
    -- Line: 17
    -- upvalues: jest (val), u14 (ref), Parent (val), u15 (ref), u18 (ref), u16 (ref), u17 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    u14 = require(Parent.React)
    u15 = require(Parent.ReactRoblox)
    u18 = Instance.new("Folder")
    u16 = u15.createRoot(u18)
    u17 = require(Parent.Scheduler)
end)

describe(
    "mounting instances",
    function()
        -- Line: 28
        -- upvalues: it (val), u14 (ref), u16 (ref), u17 (ref), expect (val), u18 (ref), jest (val), expect (val)
        it(
            "should create instances with correct props",
            function() -- Line: 29; upvalues: u14 (upval), u16 (upval), u17 (upval), expect (upval), u18 (upval)
                local v1 = u14.createElement(
                    "StringValue",
                    {Name = "Some Key", Value = "Hello!"}
                )
                u16:render(v1)
                u17.unstable_flushAllWithoutAsserting()
                expect(#u18:GetChildren()).toBe(1)

                v1 = u18:GetChildren()[1]
                expect(v1.ClassName).toBe("StringValue")
                expect(v1.Value).toBe("Hello!")
                expect(v1.Name).toBe("Some Key")
            end
        )

        it(
            "names instances with their key value using legacy key syntax",
            function() -- Line: 50; upvalues: u14 (upval), u16 (upval), u17 (upval), expect (upval), u18 (upval)
                local v1 = u14.createElement(
                    "Folder",
                    {},
                    {["Some Key"] = u14.createElement("BoolValue")}
                )
                u16:render(v1)
                u17.unstable_flushAllWithoutAsserting()
                expect(#u18:GetChildren()).toBe(1)

                v1 = u18:GetChildren()[1]
                expect(v1.ClassName).toBe("Folder")

                local BoolValue = v1:FindFirstChildOfClass("BoolValue")
                expect(BoolValue).toBeDefined()
                expect(BoolValue.Name).toEqual("Some Key")
            end
        )

        it(
            "names instances with their key value (using props)",
            function() -- Line: 70; upvalues: u14 (upval), u16 (upval), u17 (upval), expect (upval), u18 (upval)
                local v1 = u14.createElement(
                    "Folder",
                    {},
                    u14.createElement(
                        "BoolValue",
                        {key = "Some Key"}
                    )
                )
                u16:render(v1)
                u17.unstable_flushAllWithoutAsserting()
                expect(#u18:GetChildren()).toBe(1)

                v1 = u18:GetChildren()[1]
                expect(v1.ClassName).toBe("Folder")

                local BoolValue = v1:FindFirstChildOfClass("BoolValue")
                expect(BoolValue).toBeDefined()
                expect(BoolValue.Name).toEqual("Some Key")
            end
        )

        it(
            "names instances with their key value using legacy key syntax and updates them",
            function() -- Line: 96; upvalues: jest (upval), u14 (upval), u16 (upval), u17 (upval), expect (upval)
                local u2 = jest.fn()

                local function v1(...) -- Line: 99; upvalues: u2 (val)
                    return u2(...)
                end

                local v2 = u14.createElement(
                    "Folder",
                    {},
                    {
                        ["Some Key"] = u14.createElement(
                            "BoolValue",
                            {ref = v1}
                        ),
                    }
                )

                u16:render(v2)
                u17.unstable_flushAllWithoutAsserting()
                expect(u2).toHaveBeenCalledTimes(1)

                v2 = u2.mock.calls[1][1]
                expect(v2.Name).toEqual("Some Key")

                v2 = u14.createElement(
                    "Folder",
                    {},
                    {
                        ["Some other key"] = u14.createElement(
                            "BoolValue",
                            {ref = v1}
                        ),
                    }
                )
                u16:render(v2)
                u17.unstable_flushAllWithoutAsserting()
                expect(u2).toHaveBeenCalledTimes(3)
                expect(u2).toHaveBeenNthCalledWith(2)

                v2 = u2.mock.calls[3][1]
                expect(v2.Name).toEqual("Some other key")
            end
        )

        it(
            "should create children with correct names and props",
            function() -- Line: 135; upvalues: u14 (upval), u16 (upval), u17 (upval), expect (upval), u18 (upval)
                local v1 = u14.createElement(
                    "StringValue",
                    {key = "Some Key", Value = "Hey there!"},
                    {
                        ChildA = u14.createElement(
                            "IntValue",
                            {Value = 173}
                        ),
                        ChildB = u14.createElement("Folder"),
                    }
                )
                u16:render(v1)
                u17.unstable_flushAllWithoutAsserting()
                expect(#u18:GetChildren()).toEqual(1)

                v1 = u18:GetChildren()[1]
                expect(v1.ClassName).toEqual("StringValue")
                expect(v1.Value).toEqual("Hey there!")
                expect(v1.Name).toEqual("Some Key")
                expect(#v1:GetChildren()).toEqual(2)

                local ChildA = v1.ChildA
                local ChildB = v1.ChildB

                expect(ChildA).toBeTruthy()
                expect(ChildB).toBeTruthy()
                expect(ChildA.ClassName).toEqual("IntValue")
                expect(ChildA.Value).toEqual(173)
                expect(ChildB.ClassName).toEqual("Folder")
            end
        )

        it(
            "names instances with their key value using legacy key syntax through function component",
            function() -- Line: 178; upvalues: u14 (upval), u16 (upval), u17 (upval), expect (upval), u18 (upval)
                local v1 = u14.createElement(
                    "Folder",
                    {},
                    {
                        ["Some Key"] = u14.createElement(function() -- Line: 181; upvalues: u14 (upval)
                            return u14.createElement("BoolValue")
                        end),
                    }
                )
                u16:render(v1)
                u17.unstable_flushAllWithoutAsserting()
                expect(#u18:GetChildren()).toBe(1)

                v1 = u18:GetChildren()[1]
                expect(v1.ClassName).toBe("Folder")

                local v2 = v1:FindFirstChildOfClass("BoolValue")
                expect(v2).toBeDefined()
                expect(v2.Name).toEqual("Some Key")
            end
        )
    end
)

describe(
    "updating instances",
    function() -- Line: 301; upvalues: it (val), u14 (ref), u16 (ref), u17 (ref), u18 (ref), expect (val)
        it(
            "should update node props and children",
            function() -- Line: 302; upvalues: u14 (upval), u16 (upval), u17 (upval), u18 (upval), expect (upval)
                local Value = (Instance.new("StringValue")).Value
                local v1 = u14.createElement(
                    "StringValue",
                    {Name = "updateHostNodeTest", Value = "foo"},
                    {
                        ChildA = u14.createElement(
                            "IntValue",
                            {Name = "ChildA", Value = 1}
                        ),
                        ChildB = u14.createElement(
                            "BoolValue",
                            {Name = "ChildB", Value = true}
                        ),
                        ChildC = u14.createElement(
                            "StringValue",
                            {Name = "ChildC", Value = "test"}
                        ),
                        ChildD = u14.createElement(
                            "StringValue",
                            {Name = "ChildD", Value = "test"}
                        ),
                    }
                )

                u16:render(v1)
                u17.unstable_flushAllWithoutAsserting()

                v1 = u14.createElement(
                    "StringValue",
                    {Name = "updateHostNodeTest", Value = "bar"},
                    {
                        ChildA = u14.createElement(
                            "StringValue",
                            {Name = "ChildA", Value = "test"}
                        ),
                        ChildB = u14.createElement(
                            "BoolValue",
                            {Name = "ChildB", Value = false}
                        ),
                        ChildC = u14.createElement(
                            "StringValue",
                            {Name = "ChildC"}
                        ),
                        ChildE = u14.createElement(
                            "Folder",
                            {Name = "ChildE"}
                        ),
                    }
                )
                u16:render(v1)
                u17.unstable_flushAllWithoutAsserting()

                local updateHostNodeTest = u18.updateHostNodeTest
                expect(updateHostNodeTest.ClassName).toBe("StringValue")
                expect(updateHostNodeTest.Value).toBe("bar")
                expect(#updateHostNodeTest:GetChildren()).toBe(4)

                local ChildA = updateHostNodeTest.ChildA
                expect(ChildA.ClassName).toBe("StringValue")
                expect(ChildA.Value).toBe("test")

                local ChildB = updateHostNodeTest.ChildB
                expect(ChildB.ClassName).toBe("BoolValue")
                expect(ChildB.Value).toBe(false)

                local ChildC = updateHostNodeTest.ChildC
                expect(ChildC.ClassName).toBe("StringValue")
                expect(ChildC.Value).toBe(Value)

                local ChildE = updateHostNodeTest.ChildE
                expect(ChildE.ClassName).toBe("Folder")
            end
        )
    end
)

describe(
    "placing children with ReactSkipHostSiblingLookup",
    function()
        -- Line: 675
        -- upvalues: beforeEach (val), jest (val), Parent (val), u14 (ref), u15 (ref), u18 (ref), u16 (ref), u17 (ref)
        -- upvalues: it (val), expect (val)
        beforeEach(function()
            -- Line: 676
            -- upvalues: jest (upval), Parent (upval), u14 (upval), u15 (upval), u18 (upval), u16 (upval), u17 (upval)
            jest.resetModules()

            require(Parent.Shared).ReactFeatureFlags.enableSkipHostSiblingLookup = true
            u14 = require(Parent.React)
            u15 = require(Parent.ReactRoblox)
            u18 = Instance.new("Folder")
            u16 = u15.createRoot(u18)
            u17 = require(Parent.Scheduler)
        end)

        local function renderKeys(a1) -- Line: 686; upvalues: u14 (upval), u16 (upval), u17 (upval), u18 (upval)
            local v1 = {}

            for i, j in a1 do
                v1[i] = (u14.createElement(
                    "Frame",
                    {key = j, LayoutOrder = i}
                ))
            end

            u16:render(
                (u14.createElement(
                    "Folder",
                    {},
                    v1
                ))
            )

            u17.unstable_flushAllWithoutAsserting()

            local v2 = {}

            for k, n in (u18:FindFirstChildOfClass("Folder")):GetChildren() do
                v2[n.Name] = n.LayoutOrder
            end

            return v2
        end

        it(
            "parents inserted, moved and remaining children to the right parent",
            function() -- Line: 701; upvalues: expect (upval), renderKeys (val)
                expect(
                    (renderKeys({"a", "c"}))
                ).toEqual({a = 1, c = 2})

                expect(
                    (renderKeys({"a", "b", "c", "d"}))
                ).toEqual({a = 1, b = 2, c = 3, d = 4})

                expect(
                    (renderKeys({"d", "c", "b", "a"}))
                ).toEqual({d = 1, c = 2, b = 3, a = 4})

                expect(
                    (renderKeys({"a", "e", "d"}))
                ).toEqual({a = 1, e = 2, d = 3})
            end
        )
    end
)

describe(
    "Portals",
    function() -- Line: 712; upvalues: it (val), u14 (ref), u15 (ref), u16 (ref), u17 (ref), expect (val)
        it(
            "should create and destroy instances as children of `target`",
            function() -- Line: 713; upvalues: u14 (upval), u15 (upval), u16 (upval), u17 (upval), expect (upval)
                local Folder = Instance.new("Folder")
                local v1 = u15.createPortal(
                    {
                        u14.createElement(
                            "Folder",
                            {key = "1", Name = "folderOne"}
                        ),
                        u14.createElement(
                            "Folder",
                            {key = "2", Name = "folderTwo"}
                        ),
                        (u14.createElement(
                            function(a1) -- Line: 716; upvalues: u14 (upval)
                                return u14.createElement(
                                    "IntValue",
                                    {Name = "intValueOne", Value = a1.value}
                                )
                            end,
                            {key = "3", value = 42}
                        )),
                    },
                    Folder
                )

                u16:render(v1)
                u17.unstable_flushAllWithoutAsserting()
                expect(#Folder:GetChildren()).toBe(3)
                expect(Folder:FindFirstChild("folderOne")).toBeDefined()
                expect(Folder:FindFirstChild("folderTwo")).toBeDefined()
                expect(Folder:FindFirstChild("intValueOne")).toBeDefined()
                expect(Folder:FindFirstChild("intValueOne").Value).toBe(42)
                u16:unmount()
                u17.unstable_flushAllWithoutAsserting()
                expect(#Folder:GetChildren()).toBe(0)
            end
        )

        it(
            "should pass prop updates through to children",
            function() -- Line: 747; upvalues: u15 (upval), u14 (upval), u16 (upval), u17 (upval), expect (upval)
                local Folder = Instance.new("Folder")
                local v1 = u15.createPortal(
                    {
                        ChildValue = u14.createElement(
                            "IntValue",
                            {Value = 1}
                        ),
                    },
                    Folder
                )
                local v2 = u15.createPortal(
                    {
                        ChildValue = u14.createElement(
                            "IntValue",
                            {Value = 2}
                        ),
                    },
                    Folder
                )

                u16:render(v1)
                u17.unstable_flushAllWithoutAsserting()
                expect(#Folder:GetChildren()).toBe(1)
                expect(Folder:GetChildren()[1].Value).toBe(1)
                u16:render(v2)
                u17.unstable_flushAllWithoutAsserting()
                expect(#Folder:GetChildren()).toBe(1)
                expect(Folder:GetChildren()[1].Value).toBe(2)
                u16:unmount()
                u17.unstable_flushAllWithoutAsserting()
                expect(#Folder:GetChildren()).toBe(0)
            end
        )

        it(
            "should throw if `target` is nil",
            function() -- Line: 777; upvalues: expect (upval), u15 (upval), u14 (upval)
                expect(function() -- Line: 779; upvalues: u15 (upval), u14 (upval)
                    u15.createPortal(
                        u14.createElement(
                            "IntValue",
                            {Value = 1}
                        )
                    )
                end).toThrow()
            end
        )

        it(
            "should recreate instances if `target` changes in an update",
            function() -- Line: 797; upvalues: u15 (upval), u14 (upval), u16 (upval), u17 (upval), expect (upval)
                local Folder = Instance.new("Folder")
                local Folder_2 = Instance.new("Folder")
                local v1 = u15.createPortal(
                    u14.createElement(
                        "IntValue",
                        {Value = 1}
                    ),
                    Folder
                )
                local v2 = u15.createPortal(
                    u14.createElement(
                        "IntValue",
                        {Value = 2}
                    ),
                    Folder_2
                )

                u16:render(v1)
                u17.unstable_flushAllWithoutAsserting()
                expect(#Folder:GetChildren()).toBe(1)
                expect(#Folder_2:GetChildren()).toBe(0)
                expect(Folder:GetChildren()[1].Value).toBe(1)
                u16:render(v2)
                u17.unstable_flushAllWithoutAsserting()
                expect(#Folder:GetChildren()).toBe(0)
                expect(#Folder_2:GetChildren()).toBe(1)
                expect(Folder_2:GetChildren()[1].Value).toBe(2)
                u16:unmount()
                u17.unstable_flushAllWithoutAsserting()
                expect(#Folder:GetChildren()).toBe(0)
                expect(#Folder_2:GetChildren()).toBe(0)
            end
        )
    end
)

describe(
    "Context",
    function() -- Line: 951; upvalues: it (val), u14 (ref), u15 (ref), u16 (ref), u17 (ref), expect (val)
        it(
            "should pass context values through portal nodes",
            function() -- Line: 981; upvalues: u14 (upval), u15 (upval), u16 (upval), u17 (upval), expect (upval)
                local Folder = Instance.new("Folder")
                local u6 = u14.createContext(1)

                local function App(a1) -- Line: 985; upvalues: u14 (upval), u6 (val), u15 (upval), Folder (val)
                    return u14.createElement(
                        u6.Provider,
                        {value = a1.value},
                        {
                            Portal = u15.createPortal(
                                {
                                    Consumer = u14.createElement(
                                        u6.Consumer,
                                        nil,
                                        function(a1) -- Line: 990; upvalues: u14 (upval)
                                            return u14.createElement(
                                                "TextLabel",
                                                {Text = "Result: " .. tostring(a1)}
                                            )
                                        end
                                    ),
                                },
                                Folder
                            ),
                        }
                    )
                end

                u16:render(
                    (u14.createElement(
                        App,
                        {value = 2}
                    ))
                )

                u17.unstable_flushAllWithoutAsserting()
                expect(#Folder:GetChildren()).toBe(1)
                expect(Folder:GetChildren()[1].Text).toBe("Result: 2")

                u16:render(
                    (u14.createElement(
                        App,
                        {value = 3}
                    ))
                )

                u17.unstable_flushAllWithoutAsserting()
                expect(#Folder:GetChildren()).toBe(1)
                expect(Folder:GetChildren()[1].Text).toBe("Result: 3")
            end
        )
    end
)