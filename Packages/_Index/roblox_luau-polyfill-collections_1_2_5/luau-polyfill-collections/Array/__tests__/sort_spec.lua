-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["sort.spec"]
-- Decompile time: 10.53 ms

return function() -- Line: 4
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local Parent_3 = Parent_2.Parent
    local sort = require(Parent.sort)
    local u12 = require(Parent_2.Object.None)
    local expect = require(Parent_3.Dev.JestGlobals).expect

    it(
        "sorts string by default",
        function() -- Line: 15; upvalues: sort (val), expect (val)
            local v1 = {"March", "Jan", "Feb", "Dec"}
            sort(v1)
            ;(expect(v1)).toEqual({"Dec", "Feb", "Jan", "March"})
        end
    )

    it(
        "sorts string when compare function is Lua equivalent of 'undefined'",
        function() -- Line: 21; upvalues: sort (val), u12 (val), expect (val)
            local v1 = {"March", "Jan", "Feb", "Dec"}
            sort(v1, u12)
            ;(expect(v1)).toEqual({"Dec", "Feb", "Jan", "March"})
        end
    )

    it(
        "returns the same array",
        function() -- Line: 27; upvalues: expect (val), sort (val)
            local v1 = {}
            expect(sort(v1)).toBe(v1)
        end
    )

    it(
        "compares non-string values as strings",
        function() -- Line: 32; upvalues: sort (val), expect (val)
            local v1 = {4, 5, 10, 88}
            sort(v1)
            ;(expect(v1)).toEqual({10, 4, 5, 88})
        end
    )

    describe(
        "with comparator",
        function() -- Line: 38; upvalues: sort (val), expect (val)
            it(
                "throws if comparator is not a function",
                function() -- Line: 39; upvalues: sort (upval), expect (upval)
                    local u0 = sort
                    expect(function() -- Line: 41; upvalues: u0 (val)
                        u0(
                            {},
                            "foo"
                        )
                    end).toThrow("invalid argument to Array.sort: compareFunction must be a function")
                end
            )

            it(
                "throws when the compare function does not return a number",
                function() -- Line: 46; upvalues: sort (upval), expect (upval)
                    local u0 = sort
                    expect(function() -- Line: 48; upvalues: u0 (val)
                        u0(
                            {2, 1},
                            function() -- Line: 49
                                return "foo"
                            end
                        )
                    end).toThrow("invalid result from compare function, expected number but got string")
                end
            )

            it(
                "sorts a list of numbers",
                function() -- Line: 55; upvalues: sort (upval), expect (upval)
                    local v1 = {4, 2, 5, 1, 3}
                    sort(
                        v1,
                        function(a1, a2) -- Line: 57
                            return a1 - a2
                        end
                    )

                    ;(expect(v1)).toEqual({1, 2, 3, 4, 5})
                end
            )

            it(
                "sorts a list of objects",
                function() -- Line: 63; upvalues: sort (upval), expect (upval)
                    local v1 = {
                        {name = "Edward", value = 21},
                        {name = "Sharpe", value = 36},
                        {name = "And", value = 45},
                        {name = "The", value = -12},
                        {name = "Magnetic", value = 13},
                        {name = "Zeros", value = 37},
                    }
                    sort(
                        v1,
                        function(a1, a2) -- Line: 75
                            return a1.value - a2.value
                        end
                    )

                    ;(expect(v1)).toEqual({
                        {name = "The", value = -12},
                        {name = "Magnetic", value = 13},
                        {name = "Edward", value = 21},
                        {name = "Sharpe", value = 36},
                        {name = "Zeros", value = 37},
                        {name = "And", value = 45},
                    })

                    sort(
                        v1,
                        function(a1, a2) -- Line: 87
                            local v1 = a1.name:upper()
                            local v2 = a2.name:upper()

                            if v1 < v2 then
                                return -1
                            end

                            if v2 < v1 then
                                return 1
                            end

                            return 0
                        end
                    )

                    ;(expect(v1)).toEqual({
                        {name = "And", value = 45},
                        {name = "Edward", value = 21},
                        {name = "Magnetic", value = 13},
                        {name = "Sharpe", value = 36},
                        {name = "The", value = -12},
                        {name = "Zeros", value = 37},
                    })
                end
            )
        end
    )
end