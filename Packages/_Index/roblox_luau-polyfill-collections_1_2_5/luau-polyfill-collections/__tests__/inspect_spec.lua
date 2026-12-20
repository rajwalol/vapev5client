-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].__tests__["inspect.spec"]
-- Decompile time: 16.60 ms

return function() -- Line: 4
    local Parent_2 = script.Parent.Parent
    local Parent = Parent_2.Parent
    local inspect = require(Parent_2.inspect)
    local expect = require(Parent.Dev.JestGlobals).expect
    local u16 = require(Parent.Dev.Promise)
    local Set = require(Parent_2.Set)

    require(Parent.ES7Types)

    describe(
        "inspect",
        function() -- Line: 19; upvalues: expect (val), inspect (val), Set (val), u16 (val)
            it(
                "null",
                function() -- Line: 24; upvalues: expect (upval), inspect (upval)
                    expect(inspect(nil)).toBe("nil")
                end
            )

            it(
                "boolean",
                function() -- Line: 28; upvalues: expect (upval), inspect (upval)
                    expect(inspect(true)).toBe("true")
                    expect(inspect(false)).toBe("false")
                end
            )

            it(
                "string",
                function() -- Line: 33; upvalues: expect (upval), inspect (upval)
                    expect(inspect("")).toBe("\"\"")
                    expect(inspect("abc")).toBe("\"abc\"")
                    expect(inspect("\"")).toBe("\"\\\"\"")
                    expect(inspect("\t\n")).toBe("\"\\t\\n\"")
                    expect(inspect("\001")).toBe("\"\\u0001\"")
                    expect(inspect("\\")).toBe("\"\\\\\"")
                    expect(inspect("string with both 'apostrophe' and \"quote\" characters")).toBe("\"string with both 'apostrophe' and \\\"quote\\\" characters\"")
                end
            )

            it(
                "number",
                function() -- Line: 45; upvalues: expect (upval), inspect (upval)
                    expect(inspect(0)).toBe("0")
                    expect(inspect(3.14)).toBe("3.14")
                    expect(inspect((0 / 0))).toBe("NaN")
                    expect(inspect((1 / 0))).toBe("Infinity")
                    expect(inspect((-1 / 0))).toBe("-Infinity")
                end
            )

            it(
                "function",
                function() -- Line: 53; upvalues: inspect (upval), expect (upval)
                    local v1 = inspect(function() -- Line: 54
                        error("set us up the b0mb")
                    end)
                    expect(v1).toBe("[function]")

                    expect(
                        inspect(function() -- Line: 60
                            error(false)
                        end)
                    ).toBe("[function namedFunc]")
                end
            )

            it(
                "array",
                function() -- Line: 67; upvalues: expect (upval), inspect (upval)
                    expect(
                        inspect({})
                    ).toBe("[]")

                    expect(
                        inspect({true})
                    ).toBe("[true]")

                    expect(
                        inspect({1, (0 / 0)})
                    ).toBe("[1, NaN]")

                    expect(
                        inspect({{"a", "b"}, "c"})
                    ).toBe("[[\"a\", \"b\"], \"c\"]")

                    expect(
                        inspect({{{}}})
                    ).toBe("[[[]]]")

                    expect(
                        inspect({{{"a"}}})
                    ).toBe("[[[Array]]]")

                    expect(
                        inspect({0, 1, 2, 3, 4, 5, 6, 7, 8, 9})
                    ).toBe("[0, 1, 2, 3, 4, 5, 6, 7, 8, 9]")

                    expect(
                        inspect({0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
                    ).toBe("[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, ... 1 more item]")

                    expect(
                        inspect({0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11})
                    ).toBe("[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, ... 2 more items]")
                end
            )

            it(
                "object",
                function() -- Line: 87; upvalues: expect (upval), inspect (upval)
                    expect(
                        inspect({a = 1})
                    ).toBe("{ a: 1 }")

                    expect(
                        inspect({a = 1, b = 2})
                    ).toBe("{ a: 1, b: 2 }")

                    expect(
                        inspect({array = {false, 0}})
                    ).toBe("{ array: [false, 0] }")

                    expect(
                        inspect({a = {b = {}}})
                    ).toBe("{ a: { b: [] } }")

                    expect(
                        inspect({a = {b = {c = 1}}})
                    ).toBe("{ a: { b: [Object] } }")

                    expect(
                        inspect({[3.14159] = true, 1, 2})
                    ).toBe("{ 1, 2, 3.14159: true }")

                    expect(
                        inspect({1, 2, [-3] = 3})
                    ).toBe("{ 1, 2, -3: 3 }")
                end
            )

            it(
                "Set",
                function() -- Line: 107; upvalues: expect (upval), inspect (upval), Set (upval)
                    expect(
                        inspect(
                            Set.new({31337, "foo"})
                        )
                    ).toBe("Set (2) [31337, \"foo\"]")

                    expect(
                        inspect(
                            Set.new({Set.new({90210, "baz"})})
                        )
                    ).toBe("Set (1) [Set (2) [90210, \"baz\"]]")

                    expect(
                        inspect(
                            Set.new({})
                        )
                    ).toBe("Set []")
                end
            )

            it(
                "use toJSON if provided",
                function() -- Line: 115; upvalues: expect (upval), inspect (upval)
                    local v1 = {
                        toJSON = function() -- Line: 117
                            return "<json value>"
                        end,
                    }
                    expect(inspect(v1)).toBe("<json value>")
                end
            )

            it(
                "handles toJSON that return `this` should work",
                function() -- Line: 125; upvalues: expect (upval), inspect (upval)
                    local u0 = {}

                    function u0.toJSON() -- Line: 127; upvalues: u0 (val)
                        return u0
                    end

                    expect(inspect(u0)).toBe("{ toJSON: [function] }")
                end
            )

            it(
                "handles toJSON returning object values",
                function() -- Line: 134; upvalues: expect (upval), inspect (upval)
                    local v1 = {
                        toJSON = function() -- Line: 136
                            return {json = "value"}
                        end,
                    }
                    expect(inspect(v1)).toBe("{ json: \"value\" }")
                end
            )

            it(
                "handles toJSON function that uses this",
                function() -- Line: 144; upvalues: expect (upval), inspect (upval)
                    local v1 = {
                        str = "Hello World!",
                        toJSON = function(a1) -- Line: 147
                            return a1.str
                        end,
                    }
                    expect(inspect(v1)).toBe("Hello World!")
                end
            )

            it(
                "detect circular objects",
                function() -- Line: 155; upvalues: expect (upval), inspect (upval)
                    local v1 = {}
                    v1.self = v1
                    v1.deepSelf = {self = v1}

                    expect(inspect(v1)).toBe("{ deepSelf: { self: [Circular] }, self: [Circular] }")

                    v1 = {}
                    v1[1] = v1
                    v1[2] = {v1}

                    expect(inspect(v1)).toBe("[[Circular], [[Circular]]]")

                    v1 = {array = {}}
                    v1.array[1] = v1

                    expect(inspect(v1)).toBe("{ array: [[Circular]] }")

                    local u32 = nil
                    local u33 = {}

                    function u33.toJSON() -- Line: 178; upvalues: u32 (ref)
                        return u32
                    end

                    u32 = {
                        toJSON = function() -- Line: 183; upvalues: u33 (val)
                            return u33
                        end,
                    }

                    expect(inspect(u33)).toBe("[Circular]")
                end
            )

            it(
                "uses __tostring when available",
                function() -- Line: 210; upvalues: expect (upval), inspect (upval), u16 (upval)
                    expect(
                        inspect(
                            u16.new(function() -- Line: 211
                            end)
                        )
                    ).toBe("Promise(Started)")

                    expect(
                        inspect(
                            u16.new(function() -- Line: 212
                                return true
                            end)
                        )
                    ).toBe("Promise(Started)")
                end
            )

            it(
                "default depth value prints 2 levels deep",
                function() -- Line: 218; upvalues: expect (upval), inspect (upval)
                    expect(
                        inspect({{{"value"}}})
                    ).never.toMatch("value")

                    expect(
                        inspect({{{value = "value"}}})
                    ).never.toMatch("value")

                    expect(
                        inspect({{"value"}})
                    ).toMatch("value")

                    expect(
                        inspect({{value = "value"}})
                    ).toMatch("value")
                end
            )

            it(
                "can inspect deeper by specifying depth option",
                function() -- Line: 224; upvalues: expect (upval), inspect (upval)
                    expect(
                        inspect(
                            {{{{{{{{{{{"value"}}}}}}}}}}},
                            {depth = 12}
                        )
                    ).toMatch("value")

                    expect(
                        inspect(
                            {{{{{{{{{{{value = "value"}}}}}}}}}}},
                            {depth = 12}
                        )
                    ).toMatch("value")
                end
            )

            it(
                "uses default depth if given an invalid depth value",
                function() -- Line: 230; upvalues: expect (upval), inspect (upval)
                    expect(
                        inspect(
                            {{{{"value"}}}},
                            {depth = -1}
                        )
                    ).never.toMatch("value")

                    expect(
                        inspect(
                            {{{{value = "value"}}}},
                            {depth = -1}
                        )
                    ).never.toMatch("value")

                    expect(
                        inspect(
                            {{"value"}},
                            {depth = -1}
                        )
                    ).toMatch("value")

                    expect(
                        inspect(
                            {{value = "value"}},
                            {depth = -1}
                        )
                    ).toMatch("value")
                end
            )

            it(
                "supports a depth value of 0",
                function() -- Line: 236; upvalues: expect (upval), inspect (upval)
                    expect(
                        inspect(
                            "value",
                            {depth = 0}
                        )
                    ).toMatch("value")

                    expect(
                        inspect(
                            {{"value"}},
                            {depth = 0}
                        )
                    ).never.toMatch("value")

                    expect(
                        inspect(
                            {{value = "value"}},
                            {depth = 0}
                        )
                    ).never.toMatch("value")
                end
            )
        end
    )
end