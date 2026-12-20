-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-number@1.2.5"]["luau-polyfill-number"].__tests__["init.spec"]
-- Decompile time: 1.02 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local u5 = require(Parent)
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "has MAX_SAFE_INTEGER constant",
        function() -- Line: 9; upvalues: expect (val), u5 (val)
            expect(u5.MAX_SAFE_INTEGER).toEqual(expect.any("number"))
        end
    )

    it(
        "has MIN_SAFE_INTEGER constant",
        function() -- Line: 13; upvalues: expect (val), u5 (val)
            expect(u5.MIN_SAFE_INTEGER).toEqual(expect.any("number"))
        end
    )
end