-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].__tests__["endsWith.spec"]
-- Decompile time: 2.54 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local endsWith = require(Parent.endsWith)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "is true if the string ends with the given substring",
        function() -- Line: 10; upvalues: expect (val), endsWith (val)
            expect(endsWith("foo", "oo")).toEqual(true)
        end
    )

    it(
        "is true if the string ends with the given substring at the given position",
        function() -- Line: 14; upvalues: expect (val), endsWith (val)
            expect(endsWith("hello", "ll", 4)).toEqual(true)
        end
    )

    it(
        "is false if the string does not end with the given substring",
        function() -- Line: 18; upvalues: expect (val), endsWith (val)
            expect(endsWith("foo", "b")).toEqual(false)
        end
    )

    it(
        "is true if the given length is greater than the string and it ends with the given substring",
        function() -- Line: 22; upvalues: expect (val), endsWith (val)
            expect(endsWith("foo", "oo", 10)).toEqual(true)
        end
    )

    it(
        "is false if the given length is lower than one",
        function() -- Line: 26; upvalues: expect (val), endsWith (val)
            expect(endsWith("foo", "o", -4)).toEqual(false)
        end
    )

    it(
        "is false if the substring is longer than the string",
        function() -- Line: 30; upvalues: expect (val), endsWith (val)
            expect(endsWith("ooo", "oooo")).toEqual(false)
        end
    )

    it(
        "is true if the substring is empty",
        function() -- Line: 34; upvalues: expect (val), endsWith (val)
            expect(endsWith("foo", "")).toEqual(true)
            expect(endsWith("foo", "", 10)).toEqual(true)
            expect(endsWith("foo", "", -10)).toEqual(true)
        end
    )

    it(
        "passes the examples on MDN",
        function() -- Line: 40; upvalues: expect (val), endsWith (val)
            expect(endsWith("To be, or not to be, that is the question.", "question.")).toEqual(true)
            expect(endsWith("To be, or not to be, that is the question.", "to be")).toEqual(false)
            expect(endsWith("To be, or not to be, that is the question.", "to be", 19)).toEqual(true)
        end
    )
end