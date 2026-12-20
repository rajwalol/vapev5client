-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["flatMap.spec"]
-- Decompile time: 4.70 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local flatMap = require(Parent.flatMap)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "should flatten arrays returned from callback function",
        function() -- Line: 11; upvalues: expect (val), flatMap (val)
            (expect(
                (flatMap(
                    {1, 2, 3, 4},
                    function(a1) -- Line: 13; types: a1: number
                        return {a1, a1 * 2}
                    end
                ))
            )).toEqual({1, 2, 2, 4, 3, 6, 4, 8})
        end
    )

    it(
        "should flatten arrays returned from callback function only one level deep",
        function() -- Line: 18; upvalues: expect (val), flatMap (val)
            (expect(
                (flatMap(
                    {1, 2, 3, 4},
                    function(a1) -- Line: 20; types: a1: number
                        return {{a1 * 2}}
                    end
                ))
            )).toEqual({{2}, {4}, {6}, {8}})
        end
    )

    it(
        "should flatten arrays returned from callback function only one level deep - second example",
        function() -- Line: 25; upvalues: expect (val), flatMap (val)
            (expect(
                (flatMap(
                    {1, 2, 3, 4},
                    function(a1) -- Line: 27; types: a1: number
                        return {a1, {a1 * 2}}
                    end
                ))
            )).toEqual({1, {2}, 2, {4}, 3, {6}, 4, {8}})
        end
    )
end