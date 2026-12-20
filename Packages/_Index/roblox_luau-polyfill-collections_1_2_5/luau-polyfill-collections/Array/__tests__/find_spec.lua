-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["find.spec"]
-- Decompile time: 4.10 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local find = require(Parent.find)

    require(Parent_2.ES7Types)

    local expect = require(Parent_2.Dev.JestGlobals).expect

    local function returnTrue() -- Line: 12
        return true
    end

    local function returnFalse() -- Line: 16
        return false
    end

    it(
        "returns nil if the array is empty",
        function() -- Line: 20; upvalues: expect (val), find (val), returnTrue (val)
            expect(
                find(
                    {},
                    returnTrue
                )
            ).toEqual(nil)
        end
    )

    it(
        "returns nil if the predicate is always false",
        function() -- Line: 24; upvalues: expect (val), find (val), returnFalse (val)
            expect(
                find(
                    {1, 2, 3},
                    returnFalse
                )
            ).toEqual(nil)
        end
    )

    it(
        "returns the first element where the predicate is true",
        function() -- Line: 28; upvalues: find (val), expect (val)
            expect(
                (find(
                    {3, 4, 5, 6},
                    function(a1) -- Line: 29
                        return a1 % 2 == 0
                    end
                ))
            ).toEqual(4)
        end
    )

    it(
        "passes the element, its index and the array to the predicate",
        function() -- Line: 35; upvalues: find (val), expect (val)
            local u0 = nil
            local v1 = {"foo"}

            find(
                v1,
                function(...) -- Line: 38; upvalues: u0 (ref)
                    u0 = {...}
                    return false
                end
            )

            ;(expect(u0)).toEqual({"foo", 1, v1})
        end
    )
end