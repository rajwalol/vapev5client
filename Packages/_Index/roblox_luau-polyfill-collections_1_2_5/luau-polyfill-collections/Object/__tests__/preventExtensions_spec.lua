-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Object.__tests__["preventExtensions.spec"]
-- Decompile time: 3.91 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local preventExtensions = require(Parent.preventExtensions)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "should return the same table",
        function() -- Line: 10; upvalues: preventExtensions (val), expect (val)
            local v1 = {a = 1}
            expect((preventExtensions(v1))).toEqual(v1)
        end
    )

    it(
        "should allow access to any keys that were defined before it's called",
        function() -- Line: 19; upvalues: preventExtensions (val), expect (val)
            expect(
                (preventExtensions({a = 1})).a
            ).toEqual(1)
        end
    )

    it(
        "should allow mutation of existing values",
        function() -- Line: 27; upvalues: preventExtensions (val), expect (val)
            local v1 = preventExtensions({a = 1})
            v1.a = 2

            expect(v1.a).toEqual(2)
        end
    )

    it(
        "should preserve iteration functionality",
        function() -- Line: 36; upvalues: preventExtensions (val), expect (val)
            local v1 = preventExtensions({a = 1, b = 2})
            local v2 = {}

            for k, v in pairs(v1) do
                v2[k] = v
            end

            expect(v2).toEqual(v1)

            v2 = preventExtensions({"hello", "world"})
            v1 = {}

            for i, i2 in ipairs(v2) do
                v1[i] = i2
            end

            expect(v1).toEqual(v2)
        end
    )

    it(
        "should error when setting a nonexistent key",
        function() -- Line: 59; upvalues: preventExtensions (val), expect (val)
            local u2 = preventExtensions({a = 1, b = 2})
            expect(function() -- Line: 65; upvalues: u2 (val)
                u2.c = 3
            end).toThrow()
        end
    )
end