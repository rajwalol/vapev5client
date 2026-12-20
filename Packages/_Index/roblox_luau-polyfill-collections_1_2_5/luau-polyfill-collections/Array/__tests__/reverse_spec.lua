-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["reverse.spec"]
-- Decompile time: 1.30 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local reverse = require(Parent.reverse)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "returns the same array",
        function() -- Line: 10; upvalues: expect (val), reverse (val)
            local v1 = {}
            expect(reverse(v1)).toBe(v1)
        end
    )

    it(
        "reverses the members",
        function() -- Line: 15; upvalues: reverse (val), expect (val)
            local v1 = {4, 5, 10, 88}
            reverse(v1)
            ;(expect(v1)).toEqual({88, 10, 5, 4})
        end
    )
end