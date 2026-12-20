-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-number@1.2.5"]["luau-polyfill-number"].__tests__["isInteger.spec"]
-- Decompile time: 2.67 ms

return function() -- Line: 2
    local Parent = script.Parent.Parent
    local isInteger = require(Parent.isInteger)
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "returns true when given 0",
        function() -- Line: 10; upvalues: expect (val), isInteger (val)
            expect(isInteger(0)).toEqual(true)
        end
    )

    it(
        "returns true when given 1",
        function() -- Line: 14; upvalues: expect (val), isInteger (val)
            expect(isInteger(1)).toEqual(true)
        end
    )

    it(
        "returns true when given -100000",
        function() -- Line: 18; upvalues: expect (val), isInteger (val)
            expect(isInteger(-100000)).toEqual(true)
        end
    )

    it(
        "returns true when given 99999999999999999999999",
        function() -- Line: 22; upvalues: expect (val), isInteger (val)
            expect(isInteger(1e+23)).toEqual(true)
        end
    )

    it(
        "returns true when given 5.0",
        function() -- Line: 26; upvalues: expect (val), isInteger (val)
            expect(isInteger(5)).toEqual(true)
        end
    )

    it(
        "returns false when given 0.1",
        function() -- Line: 30; upvalues: expect (val), isInteger (val)
            expect(isInteger(0.1)).toEqual(false)
        end
    )

    it(
        "returns false when given math.pi",
        function() -- Line: 34; upvalues: expect (val), isInteger (val)
            expect(isInteger(3.141592653589793)).toEqual(false)
        end
    )

    it(
        "returns false when given nan",
        function() -- Line: 38; upvalues: expect (val), isInteger (val)
            expect(isInteger((0 / 0))).toEqual(false)
        end
    )

    it(
        "returns false when given inf",
        function() -- Line: 42; upvalues: expect (val), isInteger (val)
            expect(isInteger((1 / 0))).toEqual(false)
        end
    )

    it(
        "returns false when given '10'",
        function() -- Line: 46; upvalues: expect (val), isInteger (val)
            expect(isInteger("10")).toEqual(false)
        end
    )
end