-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["reduce.spec"]
-- Decompile time: 10.92 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent

    require(Parent_2.ES7Types)

    local reduce = require(Parent.reduce)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "calls the reducer function with the indexes",
        function() -- Line: 14; upvalues: expect (val), reduce (val)
            (expect(
                (reduce(
                    {true, false, {}, "foo"},
                    function(a1, a2, a3) -- Line: 15
                        table.insert(a1, a3)
                        return a1
                    end,
                    {}
                ))
            )).toEqual({1, 2, 3, 4})
        end
    )

    it(
        "calls the reducer function with the given array",
        function() -- Line: 21; upvalues: expect (val), reduce (val)
            local u0 = {true}
            expect(
                reduce(
                    u0,
                    function(a1, a2, a3, a4) -- Line: 23; upvalues: expect (upval), u0 (val)
                        expect(a4).toBe(u0)
                        return a2
                    end,
                    false
                )
            ).toEqual(true)
        end
    )

    it(
        "throws if no initial value is provided and the array is empty",
        function() -- Line: 29; upvalues: expect (val), reduce (val)
            expect(function() -- Line: 30; upvalues: reduce (upval)
                reduce(
                    {},
                    function() -- Line: 31
                        return false
                    end
                )
            end).toThrow("reduce of empty array with no initial value")
        end
    )

    it(
        "Invalid argument",
        function() -- Line: 37; upvalues: reduce (val), expect (val)
            local u0 = reduce
            expect(function() -- Line: 41; upvalues: u0 (val)
                u0(
                    nil,
                    function() -- Line: 42
                        return false
                    end
                )
            end).toThrow()

            expect(function() -- Line: 46; upvalues: u0 (val)
                u0(
                    {0, 1},
                    nil
                )
            end).toThrow()
        end
    )

    it(
        "Sum all the values of an array",
        function() -- Line: 51; upvalues: expect (val), reduce (val)
            expect(
                reduce(
                    {1, 2, 3, 4},
                    function(a1, a2) -- Line: 53; types: a1: number
                        return a1 + a2
                    end
                )
            ).toEqual(10)
        end
    )

    it(
        "Sum of values in an object array",
        function() -- Line: 58; upvalues: expect (val), reduce (val)
            expect(
                reduce(
                    {{x = 1}, {x = 2}, {x = 3}},
                    function(a1, a2) -- Line: 60; types: a1: number
                        return a1 + a2.x
                    end,
                    0
                )
            ).toEqual(6)
        end
    )

    it(
        "Counting instances of values in an object",
        function() -- Line: 65; upvalues: reduce (val), expect (val)
            expect(
                (reduce(
                    {"Alice", "Bob", "Tiff", "Bruce", "Alice"},
                    function(a1, a2) -- Line: 68; types: a1: table
                        if a1[a2] ~= nil then
                            a1[a2] = a1[a2] + 1
                            return a1
                        end

                        a1[a2] = 1

                        return a1
                    end,
                    {}
                ))
            ).toEqual({Alice = 2, Bob = 1, Tiff = 1, Bruce = 1})
        end
    )

    it(
        "Grouping objects by a property",
        function() -- Line: 84; upvalues: reduce (val), expect (val)
            (expect(
                (reduce(
                    {{name = "Alice", age = 21}, {name = "Max", age = 20}, {name = "Jane", age = 20}},
                    function(a1, a2) -- Line: 90
                        local age = a2.age

                        if a1[age] == nil then
                            a1[age] = {}
                        end

                        table.insert(a1[age], a2)

                        return a1
                    end,
                    {}
                ))
            )).toEqual({
                [20] = {{name = "Max", age = 20}, {name = "Jane", age = 20}},
                [21] = {{name = "Alice", age = 21}},
            })
        end
    )
end