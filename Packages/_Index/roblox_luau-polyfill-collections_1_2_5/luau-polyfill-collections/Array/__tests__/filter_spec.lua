-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["filter.spec"]
-- Decompile time: 10.03 ms

return function() -- Line: 4
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent

    require(Parent_2.ES7Types)

    local filter = require(Parent.filter)
    local isFinite = require(Parent_2.Dev.Number).isFinite
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "Filtering out all small values",
        function() -- Line: 16; upvalues: filter (val), expect (val)
            (expect(
                (filter(
                    {12, 5, 8, 130, 44},
                    function(a1) -- Line: 17
                        return a1 >= 10
                    end
                ))
            )).toEqual({12, 130, 44})
        end
    )

    it(
        "Find all prime numbers in an array",
        function() -- Line: 25; upvalues: filter (val), expect (val)
            (expect(
                (filter(
                    {-3, -2, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13},
                    function(a1) -- Line: 26
                        local v1 = 2

                        while v1 < a1 do
                            if a1 % v1 == 0 then
                                return false
                            end

                            v1 = v1 + 1
                        end

                        return a1 > 1
                    end
                ))
            )).toEqual({2, 3, 5, 7, 11, 13})
        end
    )

    it(
        "Filtering invalid entries from JSON",
        function() -- Line: 41; upvalues: isFinite (val), filter (val), expect (val)
            local u10 = 0
            ;(expect(
                (filter(
                    {
                        {id = 15},
                        {id = -1},
                        {id = 0},
                        {id = 3},
                        {id = 12.2},
                        {},
                        {},
                        {id = (0 / 0)},
                        {id = "undefined"},
                    },
                    function(a1) -- Line: 56; upvalues: isFinite (upval), u10 (ref)
                        if isFinite(a1.id) and a1.id ~= 0 then
                            return true
                        end

                        u10 = u10 + 1

                        return false
                    end
                ))
            )).toEqual({{id = 15}, {id = -1}, {id = 3}, {id = 12.2}})

            expect(u10).toEqual(5)
        end
    )

    it(
        "Searching in array",
        function() -- Line: 74; upvalues: filter (val), expect (val)
            local v1 = {"apple", "banana", "grapes", "mango", "orange"}

            local function v2(a1, a2) -- Line: 76; upvalues: filter (upval)
                return filter(
                    a1,
                    function(a1) -- Line: 77; upvalues: a2 (val)
                        return string.find(a1, a2) ~= nil
                    end
                )
            end

            ;(expect((v2(v1, "ap")))).toEqual({"apple", "grapes"})
            ;(expect((v2(v1, "an")))).toEqual({"banana", "mango", "orange"})
        end
    )

    describe(
        "Affecting Initial Array",
        function() -- Line: 90; upvalues: filter (val), expect (val)
            it(
                "Modifying initial array",
                function() -- Line: 91; upvalues: filter (upval), expect (upval)
                    local v1 = filter(
                        {"spray", "limit", "exuberant", "destruction", "elite", "present"},
                        function(a1, a2, a3) -- Line: 101
                            if a3 ~= nil and a2 ~= nil then
                                if a3[a2 + 1] == nil then
                                    a3[a2 + 1] = "undefined"
                                end

                                local v1 = a2 + 1
                                a3[v1] = a3[a2 + 1] .. " extra"

                                return #a1 < 6
                            end

                            return false
                        end
                    )
                    ;(expect(v1)).toEqual({"spray"})
                end
            )

            it(
                "Appending to initial array",
                function() -- Line: 117; upvalues: filter (upval), expect (upval)
                    local v1 = filter(
                        {"spray", "limit", "exuberant", "destruction", "elite", "present"},
                        function(a1, a2, a3) -- Line: 127
                            if a3 == nil then
                                return false
                            end

                            table.insert(a3, "new")

                            return #a1 < 6
                        end
                    )
                    ;(expect(v1)).toEqual({"spray", "limit", "elite"})
                end
            )

            it(
                "Deleting from initial array",
                function() -- Line: 138; upvalues: filter (upval), expect (upval)
                    local v1 = filter(
                        {"spray", "limit", "exuberant", "destruction", "elite", "present"},
                        function(a1, a2, a3) -- Line: 148
                            if a3 == nil then
                                return false
                            end

                            table.remove(a3)

                            return #a1 < 6
                        end
                    )
                    ;(expect(v1)).toEqual({"spray", "limit"})
                end
            )
        end
    )
end