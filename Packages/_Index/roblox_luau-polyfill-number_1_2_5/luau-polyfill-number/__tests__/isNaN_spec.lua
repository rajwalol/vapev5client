-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-number@1.2.5"]["luau-polyfill-number"].__tests__["isNaN.spec"]
-- Decompile time: 2.28 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local isNaN = require(Parent.isNaN)
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "returns true when given 0/0",
        function() -- Line: 9; upvalues: expect (val), isNaN (val)
            expect(isNaN((0 / 0))).toEqual(true)
        end
    )

    it(
        "returns false when given \"nan\"",
        function() -- Line: 13; upvalues: expect (val), isNaN (val)
            expect(isNaN("nan")).toEqual(false)
        end
    )

    it(
        "returns false when given nil",
        function() -- Line: 17; upvalues: expect (val), isNaN (val)
            expect(isNaN(nil)).toEqual(false)
        end
    )

    it(
        "returns false when given {}",
        function() -- Line: 21; upvalues: expect (val), isNaN (val)
            expect(
                isNaN({})
            ).toEqual(false)
        end
    )

    it(
        "returns false when given \"blabla\"",
        function() -- Line: 25; upvalues: expect (val), isNaN (val)
            expect(isNaN("blabla")).toEqual(false)
        end
    )

    it(
        "returns false when given true",
        function() -- Line: 29; upvalues: expect (val), isNaN (val)
            expect(isNaN(true)).toEqual(false)
        end
    )

    it(
        "returns false when given 37",
        function() -- Line: 33; upvalues: expect (val), isNaN (val)
            expect(isNaN(37)).toEqual(false)
        end
    )

    it(
        "returns false when given an empty string",
        function() -- Line: 37; upvalues: expect (val), isNaN (val)
            expect(isNaN("")).toEqual(false)
        end
    )
end