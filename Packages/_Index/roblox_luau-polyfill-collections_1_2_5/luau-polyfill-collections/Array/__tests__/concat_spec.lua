-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["concat.spec"]
-- Decompile time: 10.74 ms

return function() -- Line: 3
    local __DEV__ = _G.__DEV__
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local concat = require(Parent.concat)

    require(Parent_2.ES7Types)

    local expect = require(Parent_2.Dev.JestGlobals).expect
    it(
        "concatenate arrays with single values",
        function() -- Line: 15; upvalues: expect (val), concat (val)
            (expect(
                (concat({1}))
            )).toEqual({1})

            ;(expect(
                (concat(
                    {1},
                    {2}
                ))
            )).toEqual({1, 2})

            ;(expect(
                (concat(
                    {1},
                    {2},
                    {3}
                ))
            )).toEqual({1, 2, 3})
        end
    )

    it(
        "concatenate arrays with multiple values",
        function() -- Line: 21; upvalues: expect (val), concat (val)
            (expect(
                (concat(
                    {1},
                    {2, 3}
                ))
            )).toEqual({1, 2, 3})

            ;(expect(
                (concat(
                    {1, 2},
                    {3}
                ))
            )).toEqual({1, 2, 3})

            ;(expect(
                (concat(
                    {1, 2},
                    {3, 4}
                ))
            )).toEqual({1, 2, 3, 4})

            ;(expect(
                (concat(
                    {1, 2},
                    {3, 4},
                    {5, 6}
                ))
            )).toEqual({1, 2, 3, 4, 5, 6})
        end
    )

    it(
        "concatenate values",
        function() -- Line: 35; upvalues: expect (val), concat (val)
            (expect(
                (concat(
                    {},
                    1
                ))
            )).toEqual({1})

            ;(expect(
                (concat(
                    {},
                    1,
                    2
                ))
            )).toEqual({1, 2})

            ;(expect(
                (concat(
                    {},
                    1,
                    2,
                    3
                ))
            )).toEqual({1, 2, 3})

            ;(expect(
                (concat(
                    {},
                    1,
                    2,
                    3,
                    4
                ))
            )).toEqual({1, 2, 3, 4})
        end
    )

    it(
        "concatenate values and arrays combination",
        function() -- Line: 44; upvalues: expect (val), concat (val)
            (expect(
                (concat(
                    {},
                    1,
                    {2}
                ))
            )).toEqual({1, 2})

            ;(expect(
                (concat(
                    {1},
                    2
                ))
            )).toEqual({1, 2})

            ;(expect(
                (concat(
                    {1},
                    2,
                    {3}
                ))
            )).toEqual({1, 2, 3})

            ;(expect(
                (concat(
                    {1, 2},
                    3,
                    {4}
                ))
            )).toEqual({1, 2, 3, 4})
        end
    )

    it(
        "concatenates values to an array",
        function() -- Line: 51; upvalues: concat (val), expect (val)
            (expect(
                (concat(
                    {"a", "b", "c"},
                    1,
                    {2, 3}
                ))
            )).toEqual({"a", "b", "c", 1, 2, 3})
        end
    )

    it(
        "concatenates values to new array when first argument isn't an array",
        function() -- Line: 57; upvalues: concat (val), expect (val)
            (expect(
                (concat(
                    1,
                    {2, 3}
                ))
            )).toEqual({1, 2, 3})
        end
    )

    it(
        "concatenates nested arrays",
        function() -- Line: 62; upvalues: concat (val), expect (val)
            (expect(
                (concat(
                    {{1}},
                    {2, {3}}
                ))
            )).toEqual({{1}, 2, {3}})
        end
    )

    if __DEV__ then
        it(
            "throws when an object-like table value is passed",
            function() -- Line: 70; upvalues: expect (val), concat (val)
                expect(function() -- Line: 71; upvalues: concat (upval)
                    concat(
                        {1, 2},
                        {a = true}
                    )
                end).toThrow("Array.concat(...) only works with array-like tables but it received an object-like table")
            end
        )
    end
end