-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Object.__tests__["freeze.spec"]
-- Decompile time: 3.89 ms

return function() -- Line: 2
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local freeze = require(Parent.freeze)
    local isFrozen = require(Parent.isFrozen)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "should return the same table and isFrozen is true",
        function() -- Line: 12; upvalues: freeze (val), expect (val), isFrozen (val)
            local v1 = {a = 1}
            expect((freeze(v1))).toEqual(v1)
            expect(isFrozen(v1)).toEqual(true)
        end
    )

    it(
        "should allow access to any keys that were defined before it's called",
        function() -- Line: 22; upvalues: freeze (val), expect (val)
            expect(
                (freeze({a = 1})).a
            ).toEqual(1)
        end
    )

    it(
        "should allow access to any keys that were NOT defined before it's called",
        function() -- Line: 30; upvalues: freeze (val), expect (val)
            expect(
                (freeze({a = 1})).b
            ).toBe(nil)
        end
    )

    it(
        "should not allow mutation of existing values",
        function() -- Line: 38; upvalues: freeze (val), expect (val)
            local u2 = freeze({a = 1})
            expect(function() -- Line: 43; upvalues: u2 (val)
                u2.a = 2
            end).toThrow()
        end
    )

    it(
        "should preserve iteration functionality",
        function() -- Line: 48; upvalues: freeze (val), expect (val)
            local v1 = freeze({a = 1, b = 2})
            local v2 = {}

            for k, v in pairs(v1) do
                v2[k] = v
            end

            expect(v2).toEqual(v1)

            v2 = freeze({"hello", "world"})
            v1 = {}

            for i, i2 in ipairs(v2) do
                v1[i] = i2
            end

            expect(v1).toEqual(v2)
        end
    )

    it(
        "should error when setting a nonexistent key",
        function() -- Line: 71; upvalues: freeze (val), expect (val)
            local u2 = freeze({a = 1, b = 2})
            expect(function() -- Line: 77; upvalues: u2 (val)
                u2.c = 3
            end).toThrow()
        end
    )

    it(
        "should error when attempting to freeze a non-table",
        function() -- Line: 82; upvalues: expect (val), freeze (val)
            expect(function() -- Line: 84; upvalues: freeze (upval)
                freeze(1)
            end).toThrow()

            expect(function() -- Line: 87; upvalues: freeze (upval)
                freeze("boo")
            end).toThrow()

            expect(function() -- Line: 90; upvalues: freeze (upval)
                freeze(true)
            end).toThrow()

            expect(function() -- Line: 93; upvalues: freeze (upval)
                freeze(false)
            end).toThrow()
        end
    )

    it(
        "should allow freezing an empty table",
        function() -- Line: 98; upvalues: freeze (val), expect (val), isFrozen (val)
            expect(
                isFrozen(
                    (freeze({}))
                )
            ).toBe(true)
        end
    )
end