-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-number@1.2.5"]["luau-polyfill-number"].__tests__["MAX_SAFE_INTEGER.spec"]
-- Decompile time: 1.22 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local MAX_SAFE_INTEGER = require(Parent.MAX_SAFE_INTEGER)
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "is not equal to the next bigger integer",
        function() -- Line: 9; upvalues: expect (val), MAX_SAFE_INTEGER (val)
            expect(MAX_SAFE_INTEGER).never.toEqual(MAX_SAFE_INTEGER + 1)
        end
    )

    it(
        "is the biggest integer possible",
        function() -- Line: 13; upvalues: MAX_SAFE_INTEGER (val), expect (val)
            local v1 = MAX_SAFE_INTEGER + 1
            expect(v1).toEqual(v1 + 1)
        end
    )
end