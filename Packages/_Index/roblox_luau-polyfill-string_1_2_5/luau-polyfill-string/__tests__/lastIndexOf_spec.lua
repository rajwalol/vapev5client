-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].__tests__["lastIndexOf.spec"]
-- Decompile time: 3.45 ms

return function() -- Line: 2
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local lastIndexOf = require(Parent.lastIndexOf)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "returns -1 when character is not found",
        function() -- Line: 11; upvalues: expect (val), lastIndexOf (val)
            expect(lastIndexOf("canal", "x")).toEqual(-1)
        end
    )

    it(
        "returns last index of found character when no fromIndex is present",
        function() -- Line: 15; upvalues: expect (val), lastIndexOf (val)
            expect(lastIndexOf("canal", "a")).toEqual(4)
        end
    )

    it(
        "returns last index of found character when fromIndex is present",
        function() -- Line: 19; upvalues: expect (val), lastIndexOf (val)
            expect(lastIndexOf("canal", "a", 2)).toEqual(2)
            expect(lastIndexOf("canal", "c", 1)).toEqual(1)
        end
    )

    it(
        "return last index of character when fromIndex is greater than the length",
        function() -- Line: 24; upvalues: expect (val), lastIndexOf (val)
            expect(lastIndexOf("canal", "a", 999999)).toEqual(4)
        end
    )

    it(
        "treats fromIndex as 1 when fromIndex is less than 1",
        function() -- Line: 28; upvalues: expect (val), lastIndexOf (val)
            expect(lastIndexOf("canal", "a", -999999)).toEqual(-1)
            expect(lastIndexOf("canal", "c", -999999)).toEqual(1)
            expect(lastIndexOf("canal", "c", 0)).toEqual(1)
        end
    )

    it(
        "returns lastFromIndex or string length if the searchValue is empty string",
        function() -- Line: 34; upvalues: expect (val), lastIndexOf (val)
            expect(lastIndexOf("foo", "")).toEqual(3)
            expect(lastIndexOf("foo", "", 2)).toEqual(2)
            expect(lastIndexOf("foo", "", -10)).toEqual(1)
        end
    )

    it(
        "fromIndex limits only the beginning of the match",
        function() -- Line: 40; upvalues: expect (val), lastIndexOf (val)
            expect(lastIndexOf("abab", "ab")).toEqual(3)
            expect(lastIndexOf("abab", "ab", 3)).toEqual(3)
        end
    )
end