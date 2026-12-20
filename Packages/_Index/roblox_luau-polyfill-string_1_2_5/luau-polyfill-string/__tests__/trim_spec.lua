-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].__tests__["trim.spec"]
-- Decompile time: 3.15 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local trim = require(Parent.trim)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "removes spaces at beginning",
        function() -- Line: 10; upvalues: expect (val), trim (val)
            expect(trim("  abc")).toEqual("abc")
        end
    )

    it(
        "removes spaces at end",
        function() -- Line: 14; upvalues: expect (val), trim (val)
            expect(trim("abc   ")).toEqual("abc")
        end
    )

    it(
        "removes spaces at both ends",
        function() -- Line: 18; upvalues: expect (val), trim (val)
            expect(trim("  abc   ")).toEqual("abc")
        end
    )

    it(
        "does not remove spaces in the middle",
        function() -- Line: 22; upvalues: expect (val), trim (val)
            expect(trim("a b c")).toEqual("a b c")
        end
    )

    it(
        "removes all types of spaces",
        function() -- Line: 26; upvalues: expect (val), trim (val)
            expect(trim("\r\n\t\012\011abc")).toEqual("abc")
        end
    )

    it(
        "returns an empty string if there are only spaces",
        function() -- Line: 30; upvalues: expect (val), trim (val)
            expect(trim("    ")).toEqual("")
        end
    )
end