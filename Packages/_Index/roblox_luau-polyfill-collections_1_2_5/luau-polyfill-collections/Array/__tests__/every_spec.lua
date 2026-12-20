-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["every.spec"]
-- Decompile time: 5.56 ms

return function() -- Line: 4
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local every = require(Parent.every)
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "Invalid argument",
        function() -- Line: 12; upvalues: expect (val), every (val)
            expect(function() -- Line: 13; upvalues: every (upval)
                every(
                    nil,
                    function() -- Line: 14
                    end
                )
            end).toThrow()

            expect(function() -- Line: 16; upvalues: every (upval)
                every(
                    {0, 1},
                    nil
                )
            end).toThrow()
        end
    )

    it(
        "Testing size of all array elements",
        function() -- Line: 21; upvalues: expect (val), every (val)
            local function v1(a1, a2, a3) -- Line: 22
                return a1 >= 10
            end

            expect(
                every(
                    {12, 5, 8, 130, 44},
                    v1
                )
            ).toEqual(false)

            expect(
                every(
                    {12, 54, 18, 130, 44},
                    v1
                )
            ).toEqual(true)
        end
    )

    it(
        "Modifying initial array",
        function() -- Line: 29; upvalues: expect (val), every (val)
            local v1 = {1, 2, 3, 4}
            local u5 = {1, 1, 2}

            expect(
                every(
                    v1,
                    function(a1, a2, a3) -- Line: 32; upvalues: expect (upval), u5 (val)
                        local v1 = a2 + 1
                        a3[v1] = a3[v1] - 1

                        expect(a3[a2]).toEqual(u5[a2])

                        return a1 < 2
                    end
                )
            ).toEqual(false)

            ;(expect(v1)).toEqual({1, 1, 2, 3})
        end
    )

    it(
        "Appending to initial array",
        function() -- Line: 40; upvalues: expect (val), every (val)
            local v1 = {1, 2, 3}
            local u4 = {1, 2, 3}

            expect(
                every(
                    v1,
                    function(a1, a2, a3) -- Line: 43; upvalues: expect (upval), u4 (val)
                        table.insert(a3, "new")
                        expect(a3[a2]).toEqual(u4[a2])

                        return a1 < 4
                    end
                )
            ).toEqual(true)

            ;(expect(v1)).toEqual({1, 2, 3, "new", "new", "new"})
        end
    )

    it(
        "Deleting from inital array",
        function() -- Line: 51; upvalues: expect (val), every (val)
            local v1 = {1, 2, 3, 4}
            local u5 = {1, 2}

            expect(
                every(
                    v1,
                    function(a1, a2, a3) -- Line: 54; upvalues: expect (upval), u5 (val)
                        table.remove(a3)
                        expect(a3[a2]).toEqual(u5[a2])

                        return a1 < 4
                    end
                )
            ).toEqual(true)

            ;(expect(v1)).toEqual({1, 2})
        end
    )
end