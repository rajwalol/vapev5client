-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["flat.spec"]
-- Decompile time: 4.23 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local flat = require(Parent.flat)
    local expect = require(Parent_2.Dev.JestGlobals).expect
    local u14 = {1, 2, {3, 4}}
    local u20 = {1, 2, {3, 4, {5, 6}}}
    local u29 = {1, 2, {3, 4, {5, 6, {7, 8, {9, 10}}}}}

    it(
        "should flatten one nested array",
        function() -- Line: 15; upvalues: expect (val), flat (val), u14 (val)
            (expect((flat(u14)))).toEqual({1, 2, 3, 4})
        end
    )

    it(
        "should flatten deeply nested array one level deep",
        function() -- Line: 19; upvalues: expect (val), flat (val), u20 (val)
            (expect((flat(u20)))).toEqual({1, 2, 3, 4, {5, 6}})
        end
    )

    it(
        "should flatten deeply nested array only two levels deep",
        function() -- Line: 23; upvalues: expect (val), flat (val), u20 (val)
            (expect((flat(u20, 2)))).toEqual({1, 2, 3, 4, 5, 6})
        end
    )

    it(
        "should flatten deeply nested array only all the way down",
        function() -- Line: 27; upvalues: expect (val), flat (val), u29 (val)
            (expect((flat(u29, (1 / 0))))).toEqual({1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
        end
    )
end