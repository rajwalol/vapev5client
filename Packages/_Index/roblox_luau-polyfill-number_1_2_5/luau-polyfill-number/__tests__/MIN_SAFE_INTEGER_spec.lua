-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-number@1.2.5"]["luau-polyfill-number"].__tests__["MIN_SAFE_INTEGER.spec"]
-- Decompile time: 1.55 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local MIN_SAFE_INTEGER = require(Parent.MIN_SAFE_INTEGER)
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "is not equal to the next smaller integer",
        function() -- Line: 9; upvalues: expect (val), MIN_SAFE_INTEGER (val)
            expect(MIN_SAFE_INTEGER).never.toEqual(MIN_SAFE_INTEGER - 1)
        end
    )

    it(
        "is the smallest integer possible",
        function() -- Line: 13; upvalues: MIN_SAFE_INTEGER (val), expect (val)
            local v1 = MIN_SAFE_INTEGER - 1
            expect(v1).toEqual(v1 - 1)
        end
    )
end