-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].__tests__["ReactComponentStackFrame.roblox.spec"]
-- Decompile time: 22.93 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Object = LuauPolyfill.Object
local String = LuauPolyfill.String
local u12 = require(Parent.ReactGlobals)
local JestGlobals = require(Parent.Dev.JestGlobals)
local beforeEach = JestGlobals.beforeEach
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local jest = JestGlobals.jest
local u22 = nil

local function assertStringContains(a1, a2) -- Line: 17; types: a1: string
    assert(string.find(a1, a2, 1, true), (string.format("could not find %q in %q", a2, a1)))
end

describe(
    "describeNativeComponentFrame",
    function() -- Line: 24; upvalues: beforeEach (val), jest (val), u22 (ref), it (val), expect (val), String (val)
        local u0 = nil
        beforeEach(function() -- Line: 27; upvalues: jest (upval), u22 (upval), u0 (ref)
            jest.resetModules()

            u22 = require(script.Parent.Parent.ReactComponentStackFrame)
            u0 = u22.describeNativeComponentFrame
        end)

        it(
            "finds the appropriate line in the stack trace",
            function() -- Line: 35; upvalues: u0 (ref), expect (upval), String (upval)
                local v1 = u0(
                    function() -- Line: 38
                        error("some error")
                    end,
                    false
                )
                expect(v1).toBeDefined()

                local v2 = String.trim(v1):split("\n")
                expect(#v2).toBe(1)

                local v3 = v2[1]
                assert(string.find(v3, "FooComponent", 1, true), (string.format("could not find %q in %q", "FooComponent", v3)))
            end
        )
    end
)

describe(
    "with enableComponentStackLocations to false",
    function()
        -- Line: 51
        -- upvalues: beforeEach (val), jest (val), Object (val), u22 (ref), describe (val), it (val), u12 (val)
        beforeEach(function() -- Line: 52; upvalues: jest (upval), Object (upval), u22 (upval)
            jest.resetModules()

            local ReactFeatureFlags = require(script.Parent.Parent.ReactFeatureFlags)
            jest.mock(
                script.Parent.Parent.ReactFeatureFlags,
                function() -- Line: 58; upvalues: Object (upval), ReactFeatureFlags (val)
                    return Object.assign(
                        {},
                        ReactFeatureFlags,
                        {enableComponentStackLocations = false}
                    )
                end
            )

            u22 = require(script.Parent.Parent.ReactComponentStackFrame)
        end)

        describe(
            "describeBuiltInComponentFrame",
            function() -- Line: 67; upvalues: it (upval), u22 (upval), u12 (upval)
                it(
                    "shows only the component name if there is no source",
                    function() -- Line: 68; upvalues: u22 (upval)
                        local SomeComponent = u22.describeBuiltInComponentFrame("SomeComponent")
                        assert(string.find(SomeComponent, "SomeComponent", 1, true), (string.format("could not find %q in %q", "SomeComponent", SomeComponent)))
                    end
                )

                local u49 = 0

                for i, j in {
                    [""] = "",
                    ["/"] = "",
                    ["\\"] = "",
                    Foo = "Foo",
                    ["Bar/Foo"] = "Foo",
                    ["Bar\\Foo"] = "Foo",
                    ["Baz/Bar/Foo"] = "Foo",
                    ["Baz\\Bar\\Foo"] = "Foo",
                    ["Foo.lua"] = "Foo.lua",
                    ["/Foo.lua"] = "Foo.lua",
                    ["\\Foo.lua"] = "Foo.lua",
                    ["Bar/Foo.lua"] = "Foo.lua",
                    ["Bar\\Foo.lua"] = "Foo.lua",
                    ["/Bar/Foo.lua"] = "Foo.lua",
                    ["\\Bar\\Foo.lua"] = "Foo.lua",
                    ["Bar/Baz/Foo.lua"] = "Foo.lua",
                    ["Bar\\Baz\\Foo.lua"] = "Foo.lua",
                    ["/Bar/Baz/Foo.lua"] = "Foo.lua",
                    ["\\Bar\\Baz\\Foo.lua"] = "Foo.lua",
                    ["C:\\funny long (path)/Foo.lua"] = "Foo.lua",
                    ["init.lua"] = "init.lua",
                    ["/init.lua"] = "init.lua",
                    ["\\init.lua"] = "init.lua",
                    ["Bar/init.lua"] = "Bar/init.lua",
                    ["Bar\\init.lua"] = "Bar/init.lua",
                    ["/Bar/init.lua"] = "Bar/init.lua",
                    ["\\Bar\\init.lua"] = "Bar/init.lua",
                    ["Bar/Baz/init.lua"] = "Baz/init.lua",
                    ["Bar\\Baz\\init.lua"] = "Baz/init.lua",
                    ["/Bar/Baz/init.lua"] = "Baz/init.lua",
                    ["\\Bar\\Baz\\init.lua"] = "Baz/init.lua",
                    ["C:\\funny long (path)/init.lua"] = "funny long (path)/init.lua",
                } do
                    u49 = u49 + 1
                    it(
                        string.format("converts the file name %q", i),
                        function() -- Line: 132; upvalues: u22 (upval), i (val), u49 (ref), u12 (upval), j (val)
                            local v1 = u22.describeBuiltInComponentFrame(
                                "SomeComponent",
                                {fileName = i, lineNumber = u49},
                                nil
                            )

                            if not u12.__DEV__ then
                                assert(string.find(v1, "SomeComponent", 1, true), (string.format("could not find %q in %q", "SomeComponent", v1)))
                                return
                            end

                            local v2 = string.format("%s (at %s:%d)", "SomeComponent", j, u49)
                            assert(string.find(v1, v2, 1, true), (string.format("could not find %q in %q", v2, v1)))
                        end
                    )
                end
            end
        )
    end
)

describe(
    "with enableComponentStackLocations to true",
    function() -- Line: 162; upvalues: beforeEach (val), jest (val), Object (val), u22 (ref), describe (val), it (val)
        local u0 = nil
        beforeEach(function() -- Line: 165; upvalues: jest (upval), Object (upval), u22 (upval), u0 (ref)
            jest.resetModules()

            local ReactFeatureFlags = require(script.Parent.Parent.ReactFeatureFlags)
            jest.mock(
                script.Parent.Parent.ReactFeatureFlags,
                function() -- Line: 171; upvalues: Object (upval), ReactFeatureFlags (val)
                    return Object.assign(
                        {},
                        ReactFeatureFlags,
                        {enableComponentStackLocations = true}
                    )
                end
            )

            u22 = require(script.Parent.Parent.ReactComponentStackFrame)
            u0 = u22.describeBuiltInComponentFrame
        end)

        describe(
            "describeBuiltInComponentFrame",
            function() -- Line: 182; upvalues: it (upval), u0 (ref)
                it(
                    "has the component name",
                    function() -- Line: 183; upvalues: u0 (upval)
                        local v1 = u0(
                            "foo",
                            {fileName = "file name", lineNumber = 7}
                        )
                        assert(string.find(v1, "foo", 1, true), (string.format("could not find %q in %q", "foo", v1)))
                    end
                )
            end
        )
    end
)

describe(
    "DEV warning stack trace",
    function() -- Line: 195; upvalues: beforeEach (val), jest (val), Parent (val), it (val), u12 (val), expect (val)
        local u0 = nil
        local u1 = nil

        beforeEach(function() -- Line: 199; upvalues: jest (upval), u0 (ref), Parent (upval), u1 (ref)
            jest.resetModules()

            u0 = require(Parent.Dev.React)
            u1 = require(script.Parent.Parent.ReactComponentStackFrame).describeUnknownElementTypeFrameInDEV
        end)

        it(
            "should accept class component to describeUnknownElementTypeFrameInDev",
            function() -- Line: 207; upvalues: u0 (ref), u1 (ref), u12 (upval), expect (upval)
                local v1 = u0.Component:extend("TestDevStackComponent")

                function v1.render(a1) -- Line: 210; upvalues: u0 (upval)
                    if a1.state.isFrame then
                        return (u0.createElement("Frame"))
                    end

                    return (u0.createElement(
                        "TextLabel",
                        {Text = "Hello!"}
                    ))
                end

                local v2 = u1(
                    u0.createElement(v1).type,
                    {fileName = "TestDev-file.lua", lineNumber = 20},
                    function() -- Line: 223; upvalues: u0 (upval)
                        return u0.createElement("Frame")
                    end
                )

                if u12.__DEV__ then
                    expect(v2).toEqual("\n    in TestDevStackComponent (at TestDev-file.lua:20)")
                    return
                end

                expect(v2).toEqual("")
            end
        )

        it(
            "should accept function component in describeUnknownElementTypeFrameInDev",
            function() -- Line: 244; upvalues: u0 (ref), u1 (ref), u12 (upval), expect (upval)
                local v1 = u1(
                    u0.createElement(function() -- Line: 245; upvalues: u0 (upval)
                        error("Thrown Error")
                        return u0.createElement("Frame")
                    end).type,
                    {fileName = "TestDevFunction-file.lua", lineNumber = 15},
                    function() -- Line: 255; upvalues: u0 (upval)
                        return u0.createElement("Frame")
                    end
                )

                if u12.__DEV__ then
                    expect(v1).toEqual("\n    in DevStackFunctionComponent (at TestDevFunction-file.lua:15)")
                    return
                end

                expect(v1).toEqual("")
            end
        )
    end
)