-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["unshift.spec"]
-- Decompile time: 5.25 ms

return function() -- Line: 3
    local __DEV__ = _G.__DEV__
    local Parent = script.Parent.Parent
    local unshift = require(Parent.unshift)
    local Parent_3 = Parent.Parent.Parent
    local expect = require(Parent_3.Dev.JestGlobals).expect

    it(
        "unshifts multi-element array with multiple elements",
        function() -- Line: 12; upvalues: unshift (val), expect (val)
            local v1 = {1, 2, 3}
            local v2 = unshift(v1, 4, 5)

            ;(expect(v1)).toEqual({4, 5, 1, 2, 3})
            expect(v2).toEqual(5)
        end
    )

    it(
        "unshifts multi-element array with no elements",
        function() -- Line: 20; upvalues: unshift (val), expect (val)
            local v1 = {1, 2, 3}
            local v2 = unshift(v1)

            ;(expect(v1)).toEqual({1, 2, 3})
            expect(v2).toEqual(3)
        end
    )

    it(
        "unshifts empty array with multiple elements",
        function() -- Line: 28; upvalues: unshift (val), expect (val)
            local v1 = {}
            local v2 = unshift(v1, 1, 2)

            ;(expect(v1)).toEqual({1, 2})
            expect(v2).toEqual(2)
        end
    )

    it(
        "unshifts empty array with no elements",
        function() -- Line: 36; upvalues: unshift (val), expect (val)
            local v1 = {}
            local v2 = unshift(v1)

            expect(v1).toEqual({})
            expect(v2).toEqual(0)
        end
    )

    if __DEV__ then
        it(
            "throws error on non-array",
            function() -- Line: 45; upvalues: unshift (val), expect (val)
                local u0 = unshift
                expect(function() -- Line: 49; upvalues: u0 (val)
                    u0("abc")
                end).toThrow("Array.unshift called on non-array string")
            end
        )
    end
end