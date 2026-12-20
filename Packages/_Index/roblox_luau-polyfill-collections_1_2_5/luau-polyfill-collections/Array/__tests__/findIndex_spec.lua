-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["findIndex.spec"]
-- Decompile time: 6.58 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local findIndex = require(Parent.findIndex)

    require(Parent_2.ES7Types)

    local expect = require(Parent_2.Dev.JestGlobals).expect

    local function returnTrue() -- Line: 12
        return true
    end

    local function returnFalse() -- Line: 16
        return false
    end

    it(
        "returns -1 if the array is empty",
        function() -- Line: 20; upvalues: expect (val), findIndex (val), returnTrue (val)
            expect(
                findIndex(
                    {},
                    returnTrue
                )
            ).toEqual(-1)
        end
    )

    it(
        "returns -1 if the predicate is always false",
        function() -- Line: 24; upvalues: expect (val), findIndex (val), returnFalse (val)
            expect(
                findIndex(
                    {1, 2, 3},
                    returnFalse
                )
            ).toEqual(-1)
        end
    )

    it(
        "returns the first index where the predicate is true",
        function() -- Line: 28; upvalues: findIndex (val), expect (val)
            expect(
                (findIndex(
                    {3, 4, 5, 6},
                    function(a1) -- Line: 29
                        return a1 % 2 == 0
                    end
                ))
            ).toEqual(2)
        end
    )

    it(
        "passes the element, its index and the array to the predicate",
        function() -- Line: 35; upvalues: findIndex (val), expect (val)
            local u0 = nil
            local v1 = {"foo"}

            findIndex(
                v1,
                function(...) -- Line: 38; upvalues: u0 (ref)
                    u0 = {...}
                    return false
                end
            )

            ;(expect(u0)).toEqual({"foo", 1, v1})
        end
    )

    it(
        "returns first element greater than 13",
        function() -- Line: 46; upvalues: expect (val), findIndex (val)
            expect(
                findIndex(
                    {5, 12, 8, 130, 44},
                    function(a1) -- Line: 49
                        return a1 > 13
                    end
                )
            ).toEqual(4)
        end
    )

    it(
        "returns first prime element",
        function() -- Line: 56; upvalues: expect (val), findIndex (val)
            local function isPrime(a1) -- Line: 57; types: a1: number
                local v1 = a1 - 1

                for i = 2, v1 do
                    if a1 % i == 0 then
                        return false
                    end
                end

                return a1 > 1
            end

            expect(
                findIndex(
                    {4, 6, 8, 9, 12},
                    isPrime
                )
            ).toEqual(-1)

            expect(
                findIndex(
                    {4, 6, 7, 9, 12},
                    isPrime
                )
            ).toEqual(3)
        end
    )

    it(
        "returns first matching string",
        function() -- Line: 71; upvalues: expect (val), findIndex (val)
            expect(
                findIndex(
                    {"apple", "banana", "cantaloupe", "blueberries", "grapefruit"},
                    function(a1) -- Line: 80
                        return a1 == "blueberries"
                    end
                )
            ).toEqual(4)
        end
    )
end