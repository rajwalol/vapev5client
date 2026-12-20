-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].__tests__["substr.spec"]
-- Decompile time: 1.48 ms

return function() -- Line: 2
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local substr = require(Parent.substr)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "goes to end of string when number of characters is not supplied",
        function() -- Line: 11; upvalues: expect (val), substr (val)
            expect(substr("Roblox", 2)).toEqual("oblox")
        end
    )

    it(
        "wraps to end of string when negative index is supplied",
        function() -- Line: 15; upvalues: expect (val), substr (val)
            expect(substr("Roblox", -1)).toEqual("x")
            expect(substr("Roblox", -2)).toEqual("ox")
        end
    )

    it(
        "captures only the correct characters when number of characters is supplied",
        function() -- Line: 20; upvalues: expect (val), substr (val)
            expect(substr("Roblox", 2, 2)).toEqual("ob")
        end
    )

    it(
        "returns empty string when number of characters is less than 1",
        function() -- Line: 24; upvalues: expect (val), substr (val)
            expect(substr("Roblox", 2, 0)).toEqual("")
            expect(substr("Roblox", 2, -2)).toEqual("")
        end
    )
end