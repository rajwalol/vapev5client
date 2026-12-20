-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-math@1.2.5"]["luau-polyfill-math"].__tests__["clz32.spec"]
-- Decompile time: 1.61 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local clz32 = require(Parent.clz32)
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "gives the number of leading zero of powers of 2",
        function() -- Line: 9; upvalues: expect (val), clz32 (val)
            local v1, v2

            for i = 1, 32 do
                v1 = 2 ^ (i - 1)
                v2 = 32 - i

                expect(clz32(v1)).toEqual(v2)
            end
        end
    )

    it(
        "gives the number of leading zeros of random values",
        function() -- Line: 17; upvalues: expect (val), clz32 (val)
            local v1, v2

            for i = 1, 100 do
                v1 = math.random(1, 31)
                v2 = 2 ^ v1

                expect(clz32(v2 + math.random(1, v2 - 1))).toEqual(31 - v1)
            end
        end
    )
end