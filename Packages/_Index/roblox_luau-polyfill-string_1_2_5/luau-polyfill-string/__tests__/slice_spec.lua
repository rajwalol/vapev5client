-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].__tests__["slice.spec"]
-- Decompile time: 4.78 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local slice = require(Parent.slice)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "returns a sliced string",
        function() -- Line: 9; upvalues: expect (val), slice (val)
            expect(slice("hello", 2, 4)).toEqual("el")
            expect(slice("hello", 3)).toEqual("llo")
        end
    )

    it(
        "returns a sliced string if start is below zero",
        function() -- Line: 15; upvalues: expect (val), slice (val)
            expect(slice("hello", -1)).toEqual("o")
            expect(slice("hello", -2)).toEqual("lo")
            expect(slice("hello", -3)).toEqual("llo")
            expect(slice("hello", -4)).toEqual("ello")
            expect(slice("hello", -5)).toEqual("hello")
            expect(slice("hello", -6)).toEqual("hello")
            expect(slice("hello", -100)).toEqual("hello")
        end
    )

    it(
        "returns empty string when start index is below zero",
        function() -- Line: 26; upvalues: expect (val), slice (val)
            expect(slice("4.123", -1, 4)).toEqual("")
        end
    )

    it(
        "returns correct substring when start index is zero",
        function() -- Line: 31; upvalues: expect (val), slice (val)
            expect(slice("4.123", 0, 4)).toEqual("4.1")
        end
    )

    it(
        "returns correct substring when start index is one",
        function() -- Line: 36; upvalues: expect (val), slice (val)
            expect(slice("4.123", 1, 4)).toEqual("4.1")
        end
    )

    it(
        "retruns empty string when start position is greater than str length",
        function() -- Line: 41; upvalues: expect (val), slice (val)
            expect(slice("4.123", 7, 4)).toEqual("")
        end
    )

    it(
        "retruns full string when end position undefined",
        function() -- Line: 46; upvalues: expect (val), slice (val)
            expect(slice("4.123", 1)).toEqual("4.123")
        end
    )

    it(
        "retruns full string when end position is greater than str length",
        function() -- Line: 51; upvalues: expect (val), slice (val)
            expect(slice("4.123", 1, 99)).toEqual("4.123")
        end
    )

    it(
        "handle chars above 7-bit ascii",
        function() -- Line: 56; upvalues: expect (val), slice (val)
            local v1 = "脣a"
            expect(slice(v1, 1, 2)).toEqual("脣")
            expect(slice(v1, 2, 3)).toEqual("a")

            v1 = "123 ਊ 456"
            expect(slice(v1, 1, 6)).toEqual("123 ਊ")
            expect(slice(v1, 5, 10)).toEqual("ਊ 456")
        end
    )
end