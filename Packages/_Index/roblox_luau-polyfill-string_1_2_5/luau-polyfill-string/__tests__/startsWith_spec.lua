-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].__tests__["startsWith.spec"]
-- Decompile time: 2.39 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local startsWith = require(Parent.startsWith)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "is true if the string starts with the given substring",
        function() -- Line: 10; upvalues: expect (val), startsWith (val)
            expect(startsWith("foo", "fo")).toEqual(true)
        end
    )

    it(
        "is true if the string starts with the given substring at the given position",
        function() -- Line: 14; upvalues: expect (val), startsWith (val)
            expect(startsWith("foo", "o", 3)).toEqual(true)
        end
    )

    it(
        "is false if the string does not start with the given substring",
        function() -- Line: 18; upvalues: expect (val), startsWith (val)
            expect(startsWith("foo", "b")).toEqual(false)
        end
    )

    it(
        "is false if the initial search position is greater than the length",
        function() -- Line: 22; upvalues: expect (val), startsWith (val)
            expect(startsWith("foo", "f", 10)).toEqual(false)
        end
    )

    it(
        "is true if the initial search position is lower than one and the string matches",
        function() -- Line: 26; upvalues: expect (val), startsWith (val)
            expect(startsWith("foo", "fo", -4)).toEqual(true)
        end
    )

    it(
        "is true if the substring is empty",
        function() -- Line: 30; upvalues: expect (val), startsWith (val)
            expect(startsWith("foo", "")).toEqual(true)
            expect(startsWith("foo", "", 10)).toEqual(true)
            expect(startsWith("foo", "", -10)).toEqual(true)
        end
    )

    it(
        "passes the examples on MDN",
        function() -- Line: 36; upvalues: expect (val), startsWith (val)
            expect(startsWith("To be, or not to be, that is the question.", "To be")).toEqual(true)
            expect(startsWith("To be, or not to be, that is the question.", "not to be")).toEqual(false)
            expect(startsWith("To be, or not to be, that is the question.", "not to be", 11)).toEqual(true)
        end
    )
end