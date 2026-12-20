-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["from.spec"]
-- Decompile time: 10.12 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local Parent_3 = Parent_2.Parent

    require(Parent_3.ES7Types)

    local from = require(Parent.from)
    local u14 = require(Parent_2.Set)
    local Map = require(Parent_2.Map.Map)
    local expect = require(Parent_3.Dev.JestGlobals).expect

    it(
        "creates a array of characters given a string",
        function() -- Line: 17; upvalues: expect (val), from (val)
            (expect((from("bar")))).toEqual({"b", "a", "r"})
        end
    )

    it(
        "creates an array from another array",
        function() -- Line: 21; upvalues: expect (val), from (val)
            (expect(
                (from({"foo", "bar"}))
            )).toEqual({"foo", "bar"})
        end
    )

    it(
        "returns an empty array given a number",
        function() -- Line: 26; upvalues: from (val), expect (val)
            expect(from(10)).toEqual({})
        end
    )

    it(
        "returns an empty array given an empty table",
        function() -- Line: 32; upvalues: expect (val), from (val)
            expect(
                from({})
            ).toEqual({})
        end
    )

    it(
        "returns an empty array given an empty table and a map function",
        function() -- Line: 36; upvalues: expect (val), from (val)
            expect(
                from(
                    {},
                    function(a1, a2) -- Line: 37
                        return a2
                    end
                )
            ).toEqual({})
        end
    )

    it(
        "returns an empty array given a map-like table",
        function() -- Line: 42; upvalues: expect (val), from (val)
            expect(
                from({foo = "bar"})
            ).toEqual({})
        end
    )

    it(
        "throws when given nil",
        function() -- Line: 46; upvalues: expect (val), from (val)
            expect(function() -- Line: 47; upvalues: from (upval)
                from(nil)
            end).toThrow("cannot create array from a nil value")
        end
    )

    it(
        "returns an array from a Set",
        function() -- Line: 54; upvalues: expect (val), from (val), u14 (val)
            (expect(
                (from(
                    (u14.new({1, 3}))
                ))
            )).toEqual({1, 3})
        end
    )

    it(
        "returns an empty array from an empty Set",
        function() -- Line: 58; upvalues: expect (val), from (val), u14 (val)
            expect(from(u14.new())).toEqual({})
        end
    )

    it(
        "returns an array from a Map",
        function() -- Line: 62; upvalues: Map (val), expect (val), from (val)
            local v1 = Map.new()
            v1:set("key1", 31337)
            v1:set("key2", 90210)
            ;(expect((from(v1)))).toEqual({{"key1", 31337}, {"key2", 90210}})
        end
    )

    it(
        "returns an empty array from an empty Map",
        function() -- Line: 70; upvalues: expect (val), from (val), Map (val)
            expect(from(Map.new())).toEqual({})
        end
    )

    describe(
        "with mapping function",
        function() -- Line: 74; upvalues: expect (val), from (val), u14 (val), Map (val)
            it(
                "maps each character",
                function() -- Line: 75; upvalues: expect (upval), from (upval)
                    (expect(
                        (from(
                            "bar",
                            function(a1, a2) -- Line: 76; types: a1: string
                                return a1 .. a2
                            end
                        ))
                    )).toEqual({"b1", "a2", "r3"})
                end
            )

            it(
                "maps each element of the array",
                function() -- Line: 81; upvalues: expect (upval), from (upval)
                    (expect(
                        (from(
                            {10, 20},
                            function(a1, a2) -- Line: 82
                                return a1 + a2
                            end
                        ))
                    )).toEqual({11, 22})
                end
            )

            it(
                "maps each element of the array with this arg",
                function() -- Line: 88; upvalues: expect (upval), from (upval)
                    (expect(
                        (from(
                            {10, 20},
                            function(a1, a2) -- Line: 90
                                return a2 + a1.state
                            end,
                            {state = 7}
                        ))
                    )).toEqual({17, 27})
                end
            )

            it(
                "maps each element of the array from a Set",
                function() -- Line: 96; upvalues: expect (upval), from (upval), u14 (upval)
                    (expect(
                        (from(
                            u14.new({1, 3}),
                            function(a1, a2) -- Line: 97
                                return a1 + a2
                            end
                        ))
                    )).toEqual({2, 5})
                end
            )

            it(
                "maps each element of the array from a Map",
                function() -- Line: 103; upvalues: Map (upval), expect (upval), from (upval)
                    local v1 = Map.new()
                    v1:set(-90210, 90210)

                    ;(expect(
                        (from(
                            v1,
                            function(a1, a2) -- Line: 106
                                return a1[1] + a1[2] + a2
                            end
                        ))
                    )).toEqual({1})
                end
            )
        end
    )
end