-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["map.spec"]
-- Decompile time: 8.24 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local map = require(Parent.map)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "Invalid argument",
        function() -- Line: 12; upvalues: map (val), expect (val)
            local u0 = map
            expect(function() -- Line: 16; upvalues: u0 (val)
                u0(
                    nil,
                    function() -- Line: 17
                    end
                )
            end).toThrow()

            expect(function() -- Line: 19; upvalues: u0 (val)
                u0(
                    {0, 1},
                    nil
                )
            end).toThrow()
        end
    )

    it(
        "Mapping an array of numbers to an array of square roots",
        function() -- Line: 24; upvalues: map (val), expect (val)
            local v1 = {1, 4, 9}
            local v2 = map(
                v1,
                function(a1) -- Line: 26
                    return (math.sqrt(a1))
                end
            )

            ;(expect(v1)).toEqual({1, 4, 9})
            ;(expect(v2)).toEqual({1, 2, 3})
        end
    )

    it(
        "Using map to reformat objects in an array",
        function() -- Line: 33; upvalues: map (val), expect (val)
            (expect(
                (map(
                    {{key = 1, value = 10}, {key = 2, value = 20}, {key = 3, value = 30}},
                    function(a1) -- Line: 39
                        local v1 = {}
                        v1[a1.key] = a1.value

                        return v1
                    end
                ))
            )).toEqual({{10}, {[2] = 20}, {[3] = 30}})
        end
    )

    it(
        "Mapping an array of numbers using a function containing an argument",
        function() -- Line: 52; upvalues: map (val), expect (val)
            (expect(
                (map(
                    {1, 4, 9},
                    function(a1) -- Line: 55; types: a1: number
                        return a1 * 2
                    end
                ))
            )).toEqual({2, 8, 18})
        end
    )

    it(
        "add array element during map",
        function() -- Line: 61; upvalues: map (val), expect (val)
            (expect(
                (map(
                    {1, 4, 9},
                    function(a1, a2, a3) -- Line: 64; types: a1: number
                        table.insert(a3, a1 * 2)
                        return a1
                    end
                ))
            )).toEqual({1, 4, 9})
        end
    )

    it(
        "remove array element during map",
        function() -- Line: 71; upvalues: map (val), expect (val)
            (expect(
                (map(
                    {1, 4, 9},
                    function(a1, a2, a3) -- Line: 74
                        table.remove(a3, 1)
                        return a1
                    end
                ))
            )).toEqual({1, 9})
        end
    )
end