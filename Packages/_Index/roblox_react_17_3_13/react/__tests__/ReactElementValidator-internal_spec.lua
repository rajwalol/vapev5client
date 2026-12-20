-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["ReactElementValidator-internal.spec"]
-- Decompile time: 52.59 ms

local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local xit = JestGlobals.xit
local u17 = nil
local u18 = nil
local u19 = nil
local v1 = {
    renderIntoDocument = function(a1) -- Line: 27; upvalues: u18 (ref)
        local Folder = Instance.new("Folder")
        local v1 = u18.createLegacyRoot(Folder)

        v1:render(a1)

        return v1
    end,
}

describe(
    "ReactElementValidator",
    function()
        -- Line: 35
        -- upvalues: beforeEach (val), jest (val), u19 (ref), Parent (val), u17 (ref), u18 (ref), it (val), expect (val)
        -- upvalues: xit (val), ReactGlobals (val)
        local u0 = nil
        beforeEach(function()
            -- Line: 38
            -- upvalues: jest (upval), u19 (upval), Parent (upval), u17 (upval), u18 (upval), u0 (ref)
            jest.resetModules()

            u19 = require(Parent.Shared).ReactFeatureFlags
            u19.replayFailedUnitOfWorkWithInvokeGuardedCallback = false
            u17 = require(script.Parent.Parent)
            u18 = require(Parent.Dev.ReactRoblox)
            u0 = u17.Component:extend("ComponentClass")

            function u0.render(a1) -- Line: 48; upvalues: u17 (upval)
                return u17.createElement("Frame")
            end
        end)

        it(
            "warns for keys for arrays of elements in rest args",
            function() -- Line: 53; upvalues: expect (upval), u17 (upval), u0 (ref)
                expect(function() -- Line: 54; upvalues: u17 (upval), u0 (upval)
                    u17.createElement(
                        u0,
                        nil,
                        {u17.createElement(u0), (u17.createElement(u0))}
                    )
                end).toErrorDev("Each child in a list should have a unique \"key\" prop.")
            end
        )

        it(
            "warns for keys for arrays of elements with owner info",
            function() -- Line: 62; upvalues: u17 (upval), u0 (ref), expect (upval), u18 (upval)
                local u5 = u17.Component:extend("InnerClass")

                function u5:render() -- Line: 64; upvalues: u17 (upval), u0 (upval)
                    return u17.createElement(u0, nil, self.props.childSet)
                end

                local u12 = u17.Component:extend("ComponentWrapper")

                function u12.render(a1) -- Line: 69; upvalues: u17 (upval), u5 (val), u0 (upval)
                    return u17.createElement(
                        u5,
                        {
                            childSet = {u17.createElement(u0), (u17.createElement(u0))},
                        }
                    )
                end

                expect(function() -- Line: 78; upvalues: u17 (upval), u12 (val), u18 (upval)
                    local v1 = u17.createElement(u12)
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)
                end).toErrorDev("Each child in a list should have a unique \"key\" prop.\n\nCheck the render method of `InnerClass`. It was passed a child from ComponentWrapper. ")
            end
        )

        it(
            "warns for keys for arrays with no owner or parent info",
            function() -- Line: 87; upvalues: u17 (upval), expect (upval), u18 (upval)
                local u0 = {}
                u0[1] = (u17.createElement("Frame"))
                u0[2] = u17.createElement("Frame")

                expect(function() -- Line: 99; upvalues: u17 (upval), u0 (val), u18 (upval)
                    local v1 = u17.createElement(
                        function() -- Line: 100; upvalues: u17 (upval)
                            return u17.createElement("Frame")
                        end,
                        nil,
                        u0
                    )
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)
                end).toErrorDev("Warning: Each child in a list should have a unique \"key\" prop. See https://reactjs.org/link/warning-keys for more information.\n    in Frame (at **)")
            end
        )

        it(
            "warns for keys for arrays of elements with no owner info",
            function() -- Line: 110; upvalues: u17 (upval), expect (upval), u18 (upval)
                local u0 = {}
                u0[1] = (u17.createElement("Frame"))
                u0[2] = u17.createElement("Frame")

                expect(function() -- Line: 116; upvalues: u17 (upval), u0 (val), u18 (upval)
                    local v1 = u17.createElement("Frame", nil, u0)
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)
                end).toErrorDev("Warning: Each child in a list should have a unique \"key\" prop.\n\nCheck the top-level render call using <Frame>. See https://reactjs.org/link/warning-keys for more information.\n    in Frame (at **)")
            end
        )

        it(
            "warns for keys with component stack info",
            function() -- Line: 126; upvalues: u17 (upval), expect (upval), u18 (upval)
                local function Component() -- Line: 127; upvalues: u17 (upval)
                    return u17.createElement(
                        "Frame",
                        nil,
                        {u17.createElement("Frame"), (u17.createElement("Frame"))}
                    )
                end

                local function Parent(a1) -- Line: 133; upvalues: u17 (upval)
                    return u17.cloneElement(a1.child)
                end

                local function GrandParent() -- Line: 136; upvalues: u17 (upval), Parent (val), Component (val)
                    return u17.createElement(
                        Parent,
                        {child = u17.createElement(Component)}
                    )
                end

                expect(function() -- Line: 142; upvalues: u17 (upval), GrandParent (val), u18 (upval)
                    local v1 = u17.createElement(GrandParent)
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)
                end).toErrorDev("Warning: Each child in a list should have a unique \"key\" prop.\n\nCheck the render method of `Component`. See https://reactjs.org/link/warning-keys for more information.\n    in Frame (at **)\n    in Component (at **)\n    in Parent (at **)\n    in GrandParent (at **)")
            end
        )

        it(
            "does not warn for keys when passing children down",
            function() -- Line: 155; upvalues: u17 (upval), expect (upval), u18 (upval)
                local function Wrapper(a1) -- Line: 156; upvalues: u17 (upval)
                    return u17.createElement("Frame", nil, a1.children, u17.createElement("Frame"))
                end

                expect(function() -- Line: 166; upvalues: u17 (upval), Wrapper (val), u18 (upval)
                    local v1 = u17.createElement(Wrapper, nil, u17.createElement("Frame"), u17.createElement("Frame"))
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)
                end).toErrorDev({})
            end
        )

        it(
            "does not warn for keys when providing keys via children tables",
            function() -- Line: 181; upvalues: expect (upval), u17 (upval), u18 (upval)
                expect(function() -- Line: 183; upvalues: u17 (upval), u18 (upval)
                    local v1 = u17.createElement(
                        "Frame",
                        nil,
                        {
                            ChildA = u17.createElement("Frame"),
                            ChildB = u17.createElement("Frame"),
                        }
                    )
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)
                end).toErrorDev({})
            end
        )

        xit(
            "warns for keys for iterables of elements in rest args",
            function() -- Line: 192; upvalues: u17 (upval), u0 (ref), expect (upval)
                local u0_2 = {}

                u0_2["@@iterator"] = function() -- Line: 194; upvalues: u17 (upval), u0 (upval)
                    local u0_2 = 0
                    return {
                        next = function() -- Line: 197; upvalues: u0_2 (ref), u17 (upval), u0 (upval)
                            u0_2 = u0_2 + 1
                            local v1 = u0_2 > 2
                            local v2 = nil

                            if not v1 then
                                v2 = u17.createElement(u0)
                            end

                            return {value = v2, done = v1}
                        end,
                    }
                end

                expect(function() -- Line: 213; upvalues: u17 (upval), u0 (upval), u0_2 (val)
                    return u17.createElement(u0, nil, u0_2)
                end).toErrorDev("Each child in a list should have a unique \"key\" prop.")
            end
        )

        it(
            "does not warns for arrays of elements with keys",
            function() -- Line: 218; upvalues: u17 (upval), u0 (ref)
                u17.createElement(
                    u0,
                    nil,
                    {
                        u17.createElement(
                            u0,
                            {key = "#1"}
                        ),
                        u17.createElement(
                            u0,
                            {key = "#2"}
                        ),
                    }
                )
            end
        )

        xit(
            "does not warns for iterable elements with keys",
            function() -- Line: 226; upvalues: u17 (upval), u0 (ref)
                local v1 = {
                    ["@@iterator"] = function() -- Line: 228; upvalues: u17 (upval), u0 (upval)
                        local u0_2 = 0
                        return {
                            next = function() -- Line: 231; upvalues: u0_2 (ref), u17 (upval), u0 (upval)
                                u0_2 = u0_2 + 1
                                local v1 = u0_2 > 2
                                local v2 = {}
                                local v3 = not v1 and u17.createElement(
                                    u0,
                                    {key = "#" .. u0_2}
                                )
                                    or nil
                                v2.value = v3
                                v2.done = v1

                                return v2
                            end,
                        }
                    end,
                }
                u17.createElement(u0, nil, v1)
            end
        )

        it(
            "does not warn when the element is directly in rest args",
            function() -- Line: 249; upvalues: u17 (upval), u0 (ref)
                u17.createElement(u0, nil, u17.createElement(u0), u17.createElement(u0))
            end
        )

        it(
            "does not warn when the array contains a non-element",
            function() -- Line: 258; upvalues: u17 (upval), u0 (ref)
                u17.createElement(
                    u0,
                    nil,
                    {{}, {}}
                )
            end
        )

        xit(
            "should give context for PropType errors in nested components.",
            function() -- Line: 263; upvalues: u17 (upval), expect (upval), u18 (upval)
                local u5 = u17.Component:extend("MyComp")

                function u5:render() -- Line: 268; upvalues: u17 (upval)
                    return u17.createElement("Frame", nil, "My color is " .. self.props.color)
                end

                u5.propTypes = {color = (nil).string}

                local function ParentComp() -- Line: 274; upvalues: u17 (upval), u5 (val)
                    return u17.createElement(
                        u5,
                        {color = 123}
                    )
                end

                expect(function() -- Line: 278; upvalues: u17 (upval), ParentComp (val), u18 (upval)
                    local v1 = u17.createElement(ParentComp)
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)
                end).toErrorDev("Warning: Failed prop type: Invalid prop `color` of type `number` supplied to `MyComp`, expected `string`.\n    in MyComp (at **)\n    in ParentComp (at **)")
            end
        )

        it(
            "gives a helpful error when passing invalid types",
            function() -- Line: 289; upvalues: expect (upval), u17 (upval)
                local function Foo() -- Line: 290
                end

                ;(expect(function() -- Line: 292; upvalues: u17 (upval), Foo (val)
                    u17.createElement(nil)
                    u17.createElement(true)
                    u17.createElement({x = 17})
                    u17.createElement({})
                    u17.createElement(u17.createElement("Frame"))
                    u17.createElement(u17.createElement(Foo))
                    u17.createElement(u17.createElement(u17.createContext().Consumer))
                    u17.createElement({["$$typeof"] = "non-react-thing"})
                end)).toErrorDev(
                    {
                        "Warning: React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: nil.",
                        "Warning: React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: boolean.",
                        "Warning: React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: table.",
                        "Warning: React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: array. You likely forgot to export your component from the file it's defined in, or you might have mixed up default and named imports.",
                        "Warning: React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: <Frame />. Did you accidentally export a JSX literal or Element instead of a component?",
                        "Warning: React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: <Foo />. Did you accidentally export a JSX literal or Element instead of a component?",
                        "Warning: React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: <Context.Consumer />. Did you accidentally export a JSX literal or Element instead of a component?",
                        "Warning: React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: table.\n{",
                    },
                    {withoutStack = true}
                )

                u17.createElement("Frame")
            end
        )

        it(
            "includes the owner name when passing null, undefined, boolean, or number",
            function() -- Line: 339; upvalues: u17 (upval), expect (upval), u18 (upval), ReactGlobals (upval)
                local function ParentComp() -- Line: 340; upvalues: u17 (upval)
                    return u17.createElement(1)
                end

                expect(function()
                    -- Line: 348
                    -- upvalues: expect (upval), u17 (upval), ParentComp (val), u18 (upval), ReactGlobals (upval)
                    expect(function()
                        -- Line: 349
                        -- upvalues: u17 (upval), ParentComp (upval), u18 (upval)
                        local v1 = u17.createElement(ParentComp)
                        local Folder = Instance.new("Folder")

                        u18.createLegacyRoot(Folder):render(v1)
                    end).toThrowError("Element type is invalid: expected a string (for built-in components) " .. "or a class/function (for composite components) but got: number." .. (if not ReactGlobals.__DEV__ then "" else "\n\nCheck the render method of `ParentComp`."))
                end).toErrorDev("Warning: React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: number.")
            end
        )

        it(
            "includes the owner name of a PureComponent",
            function() -- Line: 371; upvalues: u17 (upval), expect (upval), u18 (upval), ReactGlobals (upval)
                local u5 = u17.PureComponent:extend("ParentPureComp")

                function u5.render(a1) -- Line: 373; upvalues: u17 (upval)
                    return u17.createElement(1)
                end

                expect(function()
                    -- Line: 377
                    -- upvalues: expect (upval), u17 (upval), u5 (val), u18 (upval), ReactGlobals (upval)
                    expect(function() -- Line: 378; upvalues: u17 (upval), u5 (upval), u18 (upval)
                        local v1 = u17.createElement(u5)
                        local Folder = Instance.new("Folder")

                        u18.createLegacyRoot(Folder):render(v1)
                    end).toThrowError("Element type is invalid: expected a string (for built-in components) " .. "or a class/function (for composite components) but got: number." .. (if not ReactGlobals.__DEV__ then "" else "\n\nCheck the render method of `ParentPureComp`."))
                end).toErrorDev("Warning: React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: number.")
            end
        )

        it.skip(
            "should check default prop values",
            function() -- Line: 399; upvalues: u17 (upval), expect (upval), u18 (upval)
                local u5 = u17.Component:extend("Component")

                function u5:render() -- Line: 401; upvalues: u17 (upval)
                    return u17.createElement("Frame", nil, self.props.prop)
                end

                u5.propTypes = {prop = (nil).string.isRequired}
                u5.defaultProps = {}

                expect(function() -- Line: 409; upvalues: u17 (upval), u5 (val), u18 (upval)
                    local v1 = u17.createElement(u5)
                    local Folder = Instance.new("Folder")
                    local v2 = u18.createLegacyRoot(Folder)

                    v2:render(v1)

                    return v2
                end).toErrorDev("Warning: Failed prop type: The prop `prop` is marked as required in `Component`, but its value is `null`.\n    in Component")
            end
        )

        it.skip(
            "should not check the default for explicit null",
            function() -- Line: 419; upvalues: u17 (upval), expect (upval), u18 (upval)
                local u5 = u17.Component:extend("Component")

                function u5:render() -- Line: 421; upvalues: u17 (upval)
                    return u17.createElement("Frame", nil, self.props.prop)
                end

                u5.propTypes = {prop = (nil).string.isRequired}
                u5.defaultProps = {prop = "text"}

                expect(function() -- Line: 431; upvalues: u17 (upval), u5 (val), u18 (upval)
                    local v1 = u17.createElement(
                        u5,
                        {}
                    )
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)
                end).toErrorDev("Warning: Failed prop type: The prop `prop` is marked as required in `Component`, but its value is `null`.\n    in Component")
            end
        )

        it.skip(
            "should check declared prop types",
            function() -- Line: 443; upvalues: u17 (upval), expect (upval), u18 (upval)
                local u5 = u17.Component:extend("Component")

                function u5:render() -- Line: 445; upvalues: u17 (upval)
                    return u17.createElement("Frame", nil, self.props.prop)
                end

                u5.propTypes = {prop = (nil).string.isRequired}

                ;(expect(function() -- Line: 452; upvalues: u17 (upval), u5 (val), u18 (upval)
                    local v1 = u17.createElement(u5)
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)

                    v1 = u17.createElement(
                        u5,
                        {prop = 42}
                    )
                    local Folder_2 = Instance.new("Folder")

                    u18.createLegacyRoot(Folder_2):render(v1)
                end)).toErrorDev({
                    "Warning: Failed prop type: The prop `prop` is marked as required in `Component`, but its value is `undefined`.\n    in Component",
                    "Warning: Failed prop type: Invalid prop `prop` of type `number` supplied to `Component`, expected `string`.\n    in Component",
                })

                local v1 = u17.createElement(
                    u5,
                    {prop = "string"}
                )
                local Folder = Instance.new("Folder")

                u18.createLegacyRoot(Folder):render(v1)
            end
        )

        it.skip(
            "should warn if a PropType creator is used as a PropType",
            function() -- Line: 475; upvalues: u17 (upval), expect (upval), u18 (upval)
                local u5 = u17.Component:extend("Component")

                function u5:render() -- Line: 477; upvalues: u17 (upval)
                    return u17.createElement("Frame", nil, self.props.myProp.value)
                end

                u5.propTypes = {myProp = (nil).shape}

                expect(function() -- Line: 484; upvalues: u17 (upval), u5 (val), u18 (upval)
                    local v1 = u17.createElement(
                        u5,
                        {myProp = {value = "hi"}}
                    )
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)
                end).toErrorDev("Warning: Component: type specification of prop `myProp` is invalid; the type checker function must return `null` or an `Error` but returned a function. You may have forgotten to pass an argument to the type checker creator (arrayOf, instanceOf, objectOf, oneOf, oneOfType, and shape all require an argument).")
            end
        )

        it.skip(
            "should warn if component declares PropTypes instead of propTypes",
            function() -- Line: 498; upvalues: u17 (upval), expect (upval), u18 (upval)
                local u5 = u17.Component:extend("MisspelledPropTypesComponent")

                function u5:render() -- Line: 501; upvalues: u17 (upval)
                    return u17.createElement("Frame", nil, self.props.prop)
                end

                u5.PropTypes = {prop = (nil).string}

                expect(function() -- Line: 508; upvalues: u17 (upval), u5 (val), u18 (upval)
                    local v1 = u17.createElement(
                        u5,
                        {prop = "Hi"}
                    )
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)
                end).toErrorDev(
                    "Warning: Component MisspelledPropTypesComponent declared `PropTypes` instead of `propTypes`. Did you misspell the property assignment?",
                    {withoutStack = true}
                )
            end
        )

        it(
            "warns for fragments with illegal attributes",
            function() -- Line: 519; upvalues: u17 (upval), expect (upval), u18 (upval)
                local u5 = u17.Component:extend("Foo")

                function u5.render(a1) -- Line: 521; upvalues: u17 (upval)
                    return u17.createElement(
                        u17.Fragment,
                        {a = 1},
                        u17.createElement("Frame")
                    )
                end

                expect(function() -- Line: 530; upvalues: u17 (upval), u5 (val), u18 (upval)
                    local v1 = u17.createElement(u5)
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)
                end).toErrorDev("Invalid prop `a` supplied to `React.Fragment`. React.Fragment can only have `key` and `children` props.")
            end
        )

        if not ReactGlobals.__EXPERIMENTAL__ then
            it.skip(
                "should warn when accessing .type on an element factory",
                function() -- Line: 541; upvalues: u17 (upval), expect (upval)
                    local function TestComponent() -- Line: 542; upvalues: u17 (upval)
                        return u17.createElement("Frame")
                    end

                    local u1 = nil

                    expect(function() -- Line: 548; upvalues: u1 (ref), u17 (upval), TestComponent (val)
                        u1 = u17.createFactory(TestComponent)
                    end).toWarnDev(
                        "Warning: React.createFactory() is deprecated and will be removed in a future major release. Consider using JSX or use React.createElement() directly instead.",
                        {withoutStack = true}
                    )

                    expect(function() -- Line: 556; upvalues: u1 (ref)
                        return u1.type
                    end).toWarnDev(
                        "Warning: Factory.type is deprecated. Access the class directly before passing it to createFactory.",
                        {withoutStack = true}
                    )

                    expect(u1.type).toBe(TestComponent)
                end
            )
        end

        it.skip(
            "does not warn when using DOM node as children",
            function() -- Line: 570
            end
        )

        it.skip(
            "should not enumerate enumerable numbers (#4776)",
            function() -- Line: 587
            end
        )

        it(
            "does not blow up with inlined children",
            function() -- Line: 593; upvalues: u17 (upval)
                local v1 = {
                    ["$$typeof"] = u17.createElement("Frame")["$$typeof"],
                    type = "Frame",
                    key = nil,
                    ref = nil,
                    props = {},
                    _owner = nil,
                }
                u17.createElement(
                    "Frame",
                    nil,
                    {v1}
                )
            end
        )

        it(
            "does not blow up on key warning with undefined type",
            function() -- Line: 609; upvalues: expect (upval), u17 (upval)
                expect(function() -- Line: 612; upvalues: u17 (upval)
                    u17.createElement(
                        nil,
                        {__source = {fileName = "fileName.lua", lineNumber = 100}},
                        {u17.createElement("Frame")}
                    )
                end).toErrorDev(
                    "Warning: React.createElement: type is invalid -- expected a string (for built-in components) or a class/function (for composite components) but got: nil. You likely forgot to export your component from the file it's defined in, or you might have mixed up default and named imports.\n\nCheck your code at **.",
                    {withoutStack = true}
                )
            end
        )

        it(
            "does not call lazy initializers eagerly",
            function() -- Line: 629; upvalues: u17 (upval), expect (upval)
                local u0 = false
                local v1 = u17.lazy(function() -- Line: 631; upvalues: u0 (ref)
                    u0 = true
                    return {
                        andThen = function() -- Line: 633
                        end,
                    }
                end)

                u17.createElement(v1)
                expect(u0).toBe(false)
            end
        )

        it(
            "warns when keys are provided via both the 'key' prop AND table keys",
            function() -- Line: 641; upvalues: u17 (upval), expect (upval), u18 (upval)
                local u5 = u17.Component:extend("Component")

                function u5.render(a1) -- Line: 643; upvalues: u17 (upval)
                    return u17.createElement(
                        "Frame",
                        nil,
                        {
                            a1 = u17.createElement(
                                "Frame",
                                {key = "a2"}
                            ),
                            b = u17.createElement(
                                "Frame",
                                {key = "b"}
                            ),
                        }
                    )
                end

                expect(function() -- Line: 650; upvalues: u17 (upval), u5 (val), u18 (upval)
                    local v1 = u17.createElement(u5)
                    local Folder = Instance.new("Folder")

                    u18.createLegacyRoot(Folder):render(v1)
                end).toErrorDev("Child element received a \"key\" prop (\"a2\") in addition to a key in the \"children\" table of its parent (\"a1\"). Please provide only one key definition. When both are present, the \"key\" prop will take precedence.\n\nCheck the render method of `Component`. See https://reactjs.org/link/warning-keys for more information.\n    in Frame (at **)\n    in Component (at **)")
            end
        )
    end
)