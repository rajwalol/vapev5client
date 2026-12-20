-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["forEach.spec"]
-- Decompile time: 13.21 ms

return function() -- Line: 3
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent.Parent
    local forEach = require(Parent.forEach)
    local isArray = require(Parent.isArray)

    require(Parent_2.ES7Types)

    local v1 = require(Parent_2.Dev.JestGlobals)
    local expect = v1.expect
    local jest = v1.jest

    it(
        "Invalid argument",
        function() -- Line: 16; upvalues: forEach (val), expect (val)
            local u0 = forEach
            expect(function() -- Line: 20; upvalues: u0 (val)
                u0(
                    nil,
                    function() -- Line: 21
                    end
                )
            end).toThrow()

            expect(function() -- Line: 23; upvalues: u0 (val)
                u0(
                    {0, 1},
                    nil
                )
            end).toThrow()
        end
    )

    it(
        "forEach an array of numbers",
        function() -- Line: 28; upvalues: jest (val), forEach (val), expect (val)
            local u2 = jest.fn()
            forEach(
                {1, 4, 9},
                function(a1) -- Line: 31; upvalues: u2 (val)
                    u2(a1)
                end
            )

            expect(u2).toHaveBeenCalledWith(1)
            expect(u2).toHaveBeenCalledWith(4)
            expect(u2).toHaveBeenCalledWith(9)
        end
    )

    it(
        "forEach an array of numbers with a hole",
        function() -- Line: 39; upvalues: jest (val), forEach (val), expect (val)
            local u2 = jest.fn()
            local v1 = {1, 4, 9}
            v1[2] = nil

            forEach(
                v1,
                function(a1) -- Line: 43; upvalues: u2 (val)
                    u2(a1)
                end
            )

            expect(u2).toHaveBeenCalledWith(1)
            expect(u2).toHaveBeenCalledWith(nil)
            expect(u2).toHaveBeenCalledWith(9)
        end
    )

    it(
        "forEach an array of numbers with a mixed field inserted",
        function() -- Line: 51; upvalues: jest (val), forEach (val), expect (val)
            local u2 = jest.fn()
            forEach(
                {1, 4, 9, NotANumber = "mixed"},
                function(a1) -- Line: 55; upvalues: u2 (val)
                    u2(a1)
                end
            )

            expect(u2).toHaveBeenCalledWith(1)
            expect(u2).toHaveBeenCalledWith(4)
            expect(u2).toHaveBeenCalledWith(9)
        end
    )

    it(
        "forEach on an array of tables",
        function() -- Line: 63; upvalues: jest (val), forEach (val), expect (val)
            local u2 = jest.fn()
            forEach(
                {{key = 1, value = 10}, {key = 2, value = 20}, {key = 3, value = 30}},
                function(a1) -- Line: 70; upvalues: u2 (val)
                    u2(a1)
                end
            )

            expect(u2).toHaveBeenCalledWith({key = 1, value = 10})
            expect(u2).toHaveBeenCalledWith({key = 2, value = 20})
            expect(u2).toHaveBeenCalledWith({key = 3, value = 30})
        end
    )

    it(
        "removing items from the array during iteration",
        function() -- Line: 78; upvalues: jest (val), forEach (val), expect (val)
            local u0 = {"one", "two", "three", "four"}
            local u7 = jest.fn()

            forEach(
                u0,
                function(a1) -- Line: 82; upvalues: u7 (val), u0 (val)
                    u7(a1)

                    if a1 == "two" then
                        table.remove(u0, 1)
                    end
                end
            )

            expect(u7).toHaveBeenCalledWith("one")
            expect(u7).toHaveBeenCalledWith("two")
            expect(u7).never.toHaveBeenCalledWith("three")
            expect(u7).never.toHaveBeenCalledWith(nil)
            expect(u7).toHaveBeenCalledWith("four")
        end
    )

    it(
        "adding items from the array during iteration",
        function() -- Line: 96; upvalues: jest (val), forEach (val), expect (val)
            local u7 = jest.fn()
            forEach(
                {"one", "two", "three", "four"},
                function(a1, a2, a3) -- Line: 100; upvalues: u7 (val)
                    u7(a1)
                    table.insert(a3, "five")
                end
            )

            expect(u7).toHaveBeenCalledWith("one")
            expect(u7).toHaveBeenCalledWith("two")
            expect(u7).toHaveBeenCalledWith("three")
            expect(u7).toHaveBeenCalledWith("four")
            expect(u7).never.toHaveBeenCalledWith(nil)
            expect(u7).never.toHaveBeenCalledWith("five")
        end
    )

    it(
        "Flatten an array",
        function() -- Line: 113; upvalues: forEach (val), isArray (val), expect (val)
            local u1

            function u1(a1) -- Line: 115; upvalues: forEach (upval), isArray (upval), u1 (ref)
                local u1_2 = {}
                forEach(
                    a1,
                    function(a1) -- Line: 117; upvalues: isArray (upval), u1 (upval), u1_2 (val)
                        if not isArray(a1) then
                            table.insert(u1_2, a1)
                            return
                        end

                        for i, j in u1(a1) do
                            table.insert(u1_2, j)
                        end
                    end
                )

                return u1_2
            end

            ;(expect(
                (u1({1, 2, 3, {4, 5, {6, 7}, 8, 9}}))
            )).toEqual({1, 2, 3, 4, 5, 6, 7, 8, 9})
        end
    )
end