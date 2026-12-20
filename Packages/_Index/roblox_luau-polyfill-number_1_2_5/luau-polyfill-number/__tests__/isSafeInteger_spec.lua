-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-number@1.2.5"]["luau-polyfill-number"].__tests__["isSafeInteger.spec"]
-- Decompile time: 2.70 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local isSafeInteger = require(Parent.isSafeInteger)
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "returns true when given 3",
        function() -- Line: 9; upvalues: expect (val), isSafeInteger (val)
            expect(isSafeInteger(3)).toEqual(true)
        end
    )

    it(
        "returns true when given math.pow(2, 53) - 1",
        function() -- Line: 13; upvalues: expect (val), isSafeInteger (val)
            expect(isSafeInteger(9007199254740991)).toEqual(true)
        end
    )

    it(
        "returns true when given 3.0",
        function() -- Line: 17; upvalues: expect (val), isSafeInteger (val)
            expect(isSafeInteger(3)).toEqual(true)
        end
    )

    it(
        "returns false when given math.pow(2, 53)",
        function() -- Line: 21; upvalues: expect (val), isSafeInteger (val)
            expect(isSafeInteger(9007199254740992)).toEqual(false)
        end
    )

    it(
        "returns false when given nan",
        function() -- Line: 25; upvalues: expect (val), isSafeInteger (val)
            expect(isSafeInteger((0 / 0))).toEqual(false)
        end
    )

    it(
        "returns false when given inf",
        function() -- Line: 29; upvalues: expect (val), isSafeInteger (val)
            expect(isSafeInteger((1 / 0))).toEqual(false)
        end
    )

    it(
        "returns false when given '3'",
        function() -- Line: 33; upvalues: expect (val), isSafeInteger (val)
            expect(isSafeInteger("3")).toEqual(false)
        end
    )

    it(
        "returns false when given 3.1",
        function() -- Line: 37; upvalues: expect (val), isSafeInteger (val)
            expect(isSafeInteger(3.1)).toEqual(false)
        end
    )
end