-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["ReactElement.roblox.spec"]
-- Decompile time: 13.53 ms

local Parent = script.Parent.Parent.Parent
local ReactElement = require(script.Parent.Parent.ReactElement)
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local isValidElementType = require(Parent.Shared).isValidElementType
local ReactSymbols = (require(Parent.Shared)).ReactSymbols
local u26 = nil

describe(
    "creates valid React elements",
    function()
        -- Line: 14
        -- upvalues: it (val), u26 (ref), ReactElement (val), expect (val), ReactSymbols (val), isValidElementType (val)
        it(
            "from strings",
            function()
                -- Line: 15
                -- upvalues: u26 (upval), ReactElement (upval), expect (upval), ReactSymbols (upval)
                -- upvalues: isValidElementType (upval)
                u26 = ReactElement.createElement("TextLabel")
                expect(u26).toBeDefined()
                expect(ReactElement.isValidElement(u26)).toEqual(true)
                expect(u26["$$typeof"]).toEqual(ReactSymbols.REACT_ELEMENT_TYPE)
                expect(isValidElementType(u26)).toBe(false)
            end
        )

        it(
            "from functions",
            function()
                -- Line: 24
                -- upvalues: u26 (upval), ReactElement (upval), expect (upval), isValidElementType (upval)
                u26 = ReactElement.createElement(function() -- Line: 25
                    return nil
                end)
                expect(u26).toBeDefined()
                expect(ReactElement.isValidElement(u26)).toEqual(true)
                expect(isValidElementType(u26)).toBe(false)
            end
        )
    end
)

describe(
    "keys",
    function() -- Line: 35; upvalues: it (val), u26 (ref), ReactElement (val), expect (val)
        it(
            "should leave number keys as number",
            function() -- Line: 36; upvalues: u26 (upval), ReactElement (upval), expect (upval)
                u26 = ReactElement.createElement(
                    "Frame",
                    {key = 2, Size = UDim2.new(1, 0, 1, 0)}
                )
                expect(u26.key).toEqual(2)
            end
        )

        it(
            "should convert table keys to string",
            function() -- Line: 45; upvalues: u26 (upval), ReactElement (upval), expect (upval)
                local v1 = {}
                u26 = ReactElement.createElement(
                    "Frame",
                    {key = v1, Size = UDim2.new(1, 0, 1, 0)}
                )

                expect(u26.key).toEqual((tostring(v1)))
            end
        )

        it(
            "should leave string keys as strings",
            function() -- Line: 55; upvalues: u26 (upval), ReactElement (upval), expect (upval)
                u26 = ReactElement.createElement(
                    "Frame",
                    {key = "hello", Size = UDim2.new(1, 0, 1, 0)}
                )
                expect(u26.key).toEqual("hello")
            end
        )

        it(
            "should have element.key == nil if no key is passed",
            function() -- Line: 64; upvalues: u26 (upval), ReactElement (upval), expect (upval)
                u26 = ReactElement.createElement(
                    "Frame",
                    {Size = UDim2.new(1, 0, 1, 0)}
                )
                expect(u26.key).toEqual(nil)
            end
        )
    end
)

describe(
    "should accept",
    function() -- Line: 73; upvalues: it (val), u26 (ref), ReactElement (val), expect (val)
        it(
            "props",
            function() -- Line: 74; upvalues: u26 (upval), ReactElement (upval), expect (upval)
                u26 = ReactElement.createElement(
                    "StringValue",
                    {Value = "Foo"}
                )
                expect(u26).toBeDefined()
                expect(u26.props.Value).toEqual("Foo")
                expect(u26.props.children).never.toBeDefined()
            end
        )

        it(
            "a child and props",
            function() -- Line: 82; upvalues: ReactElement (upval), u26 (upval), expect (upval)
                local IntValue = ReactElement.createElement("IntValue")
                u26 = ReactElement.createElement(
                    "StringValue",
                    {Value = "Foo"},
                    IntValue
                )

                expect(u26).toBeDefined()
                expect(u26.props.Value).toEqual("Foo")
                expect(u26.props.children).toBeDefined()
                expect(u26.props.children).toEqual(IntValue)
            end
        )

        it(
            "a child and no props",
            function() -- Line: 93; upvalues: ReactElement (upval), u26 (upval), expect (upval)
                local IntValue = ReactElement.createElement("IntValue")
                u26 = ReactElement.createElement("StringValue", nil, IntValue)

                expect(u26).toBeDefined()
                expect(u26.props.Value).toEqual(nil)
                expect(u26.props.children).toBeDefined()
                expect(u26.props.children).toEqual(IntValue)
            end
        )

        it(
            "multiple children and no props",
            function() -- Line: 104; upvalues: ReactElement (upval), u26 (upval), expect (upval)
                local IntValue = ReactElement.createElement("IntValue")
                local StringValue = ReactElement.createElement("StringValue")
                u26 = ReactElement.createElement("StringValue", nil, IntValue, StringValue)

                expect(u26).toBeDefined()
                expect(u26.props.Value).toEqual(nil)
                expect(u26.props.children).toBeDefined()
                ;(expect(u26.props.children)).toEqual({IntValue, StringValue})
            end
        )

        it(
            "a table of children and no props",
            function() -- Line: 116; upvalues: ReactElement (upval), u26 (upval), expect (upval)
                local IntValue = ReactElement.createElement("IntValue")
                local StringValue = ReactElement.createElement("StringValue")
                u26 = ReactElement.createElement(
                    "StringValue",
                    nil,
                    {Child1 = IntValue, Child2 = StringValue}
                )

                expect(u26).toBeDefined()
                expect(u26.props.Value).toEqual(nil)
                expect(u26.props.children).toBeDefined()
                ;(expect(u26.props.children)).toEqual({Child1 = IntValue, Child2 = StringValue})
            end
        )

        it(
            "a false value for a boolean prop",
            function() -- Line: 134; upvalues: u26 (upval), ReactElement (upval), expect (upval)
                u26 = ReactElement.createElement(
                    "BoolValue",
                    {Value = false}
                )
                expect(u26).toBeDefined()
                expect(u26.props.Value).toEqual(false)
            end
        )
    end
)