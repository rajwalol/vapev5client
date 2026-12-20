-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Set.__tests__["Set.spec"]
-- Decompile time: 31.37 ms

return function() -- Line: 2
    local __DEV__ = _G.__DEV__
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local Parent_3 = Parent_2.Parent

    require(Parent_3.ES7Types)

    local Object = require(Parent_2.Object)
    local Array = require(Parent_2.Array)
    local u19 = require(Parent)
    local v1 = require(Parent_3.Dev.JestGlobals)
    local expect = v1.expect
    local jest = v1.jest

    describe(
        "constructors",
        function() -- Line: 22; upvalues: u19 (val), expect (val), __DEV__ (val)
            it(
                "creates an empty array",
                function() -- Line: 23; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    expect(v1.size).toEqual(0)
                end
            )

            it(
                "creates a set from an array",
                function() -- Line: 28; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new({"bar", "baz"})
                    expect(v1.size).toEqual(2)
                    expect(v1:has("bar")).toEqual(true)
                    expect(v1:has("baz")).toEqual(true)
                end
            )

            it(
                "creates a set from an Set",
                function() -- Line: 35; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new(
                        u19.new({"bar", "baz"})
                    )
                    expect(v1.size).toEqual(2)
                    expect(v1:has("bar")).toEqual(true)
                    expect(v1:has("baz")).toEqual(true)
                end
            )

            it(
                "creates a set from a string",
                function() -- Line: 42; upvalues: u19 (upval), expect (upval)
                    local abc = u19.new("abc")
                    expect(abc.size).toEqual(3)
                    expect(abc:has("a")).toEqual(true)
                    expect(abc:has("b")).toEqual(true)
                    expect(abc:has("c")).toEqual(true)
                end
            )

            it(
                "deduplicates the elements from the iterable",
                function() -- Line: 50; upvalues: u19 (upval), expect (upval)
                    local foo = u19.new("foo")
                    expect(foo.size).toEqual(2)
                    expect(foo:has("f")).toEqual(true)
                    expect(foo:has("o")).toEqual(true)
                end
            )

            it(
                "throws when trying to create a set from a non-iterable",
                function() -- Line: 57; upvalues: expect (upval), u19 (upval)
                    expect(function() -- Line: 58; upvalues: u19 (upval)
                        return u19.new(true)
                    end).toThrow("cannot create array from value of type `boolean`")

                    expect(function() -- Line: 61; upvalues: u19 (upval)
                        return u19.new(1)
                    end).toThrow("cannot create array from value of type `number`")
                end
            )

            if __DEV__ then
                it(
                    "throws when trying to create a set from an object like table",
                    function() -- Line: 67; upvalues: expect (upval), u19 (upval)
                        expect(function() -- Line: 68; upvalues: u19 (upval)
                            return u19.new({a = true})
                        end).toThrow("cannot create array from an object-like table")
                    end
                )
            end
        end
    )

    describe(
        "add",
        function() -- Line: 75; upvalues: u19 (val), expect (val)
            it(
                "returns the set object",
                function() -- Line: 76; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    expect(v1:add(1)).toEqual(v1)
                end
            )

            it(
                "increments the size if the element is added for the first time",
                function() -- Line: 81; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    v1:add("bar")
                    expect(v1.size).toEqual(1)
                end
            )

            it(
                "does not increment the size the second time an element is added",
                function() -- Line: 87; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    v1:add("bar")
                    v1:add("bar")
                    expect(v1.size).toEqual(1)
                end
            )
        end
    )

    describe(
        "clear",
        function() -- Line: 95; upvalues: u19 (val), expect (val)
            it(
                "sets the size to zero",
                function() -- Line: 96; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    v1:add("bar")
                    v1:clear()
                    expect(v1.size).toEqual(0)
                end
            )

            it(
                "removes the items from the set",
                function() -- Line: 103; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    v1:add("bar")
                    v1:clear()
                    expect(v1:has("bar")).toEqual(false)
                end
            )
        end
    )

    describe(
        "delete",
        function() -- Line: 111; upvalues: u19 (val), expect (val)
            it(
                "removes the items from the set",
                function() -- Line: 112; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    v1:add("bar")
                    v1:delete("bar")
                    expect(v1:has("bar")).toEqual(false)
                end
            )

            it(
                "returns true if the item was in the set",
                function() -- Line: 119; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    v1:add("bar")
                    expect(v1:delete("bar")).toEqual(true)
                end
            )

            it(
                "returns false if the item was not in the set",
                function() -- Line: 125; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    expect(v1:delete("bar")).toEqual(false)
                end
            )

            it(
                "decrements the size if the item was in the set",
                function() -- Line: 130; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    v1:add("bar")
                    v1:delete("bar")
                    expect(v1.size).toEqual(0)
                end
            )

            it(
                "does not decrement the size if the item was not in the set",
                function() -- Line: 137; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    v1:add("bar")
                    v1:delete("baz")
                    expect(v1.size).toEqual(1)
                end
            )
        end
    )

    describe(
        "forEach",
        function() -- Line: 145; upvalues: u19 (val), jest (val), expect (val)
            it(
                "forEach a Set of non-mixed keys and values",
                function() -- Line: 146; upvalues: u19 (upval), jest (upval), expect (upval)
                    local v1 = u19.new({1, -1})
                    local u8 = jest.fn()

                    v1:add(1)
                    v1:add(-1)
                    v1:add(31337)

                    v1:forEach(function(a1) -- Line: 153; upvalues: u8 (val)
                        u8(0 + a1)
                    end)

                    expect(u8).toHaveBeenCalledWith(1)
                    expect(u8).toHaveBeenCalledWith(-1)
                    expect(u8).toHaveBeenCalledWith(31337)
                end
            )

            it(
                "forEach with 'this' argument",
                function() -- Line: 161; upvalues: u19 (upval), jest (upval), expect (upval)
                    local v1 = u19.new({1, -1})
                    local u8 = jest.fn()

                    v1:forEach(
                        function(a1, a2) -- Line: 168; upvalues: u8 (val)
                            u8(a2, a1.message)
                        end,
                        {message = "h0wdy"}
                    )

                    expect(u8).toHaveBeenCalledWith(1, "h0wdy")
                    expect(u8).toHaveBeenCalledWith(-1, "h0wdy")
                end
            )

            it(
                "forEach a map of mixed keys and values",
                function() -- Line: 175; upvalues: u19 (upval), jest (upval), expect (upval)
                    local v1 = u19.new()
                    local u5 = jest.fn()

                    v1:add(1)
                    v1:add(false)

                    v1:forEach(function(a1) -- Line: 180; upvalues: u5 (val)
                        u5(a1)
                    end)

                    expect(u5).toHaveBeenCalledWith(1)
                    expect(u5).toHaveBeenCalledWith(false)
                end
            )

            it(
                "forEach a map after a deletion",
                function() -- Line: 188; upvalues: u19 (upval), jest (upval), expect (upval)
                    local v1 = u19.new({{1}})
                    local u8 = jest.fn()
                    local v2 = {2}

                    v1:add(v2)
                    v1:add({3})
                    v1:delete(v2)

                    v1:forEach(function(a1, a2) -- Line: 195; upvalues: u8 (val)
                        u8(0 + a1[1])
                    end)

                    expect(u8).toHaveBeenCalledWith(1)
                    expect(u8).never.toHaveBeenCalledWith(2)
                    expect(u8).toHaveBeenCalledWith(3)
                end
            )

            it(
                "remove set item during forEach",
                function() -- Line: 204; upvalues: u19 (upval), jest (upval), expect (upval)
                    local u5 = u19.new({{1}})
                    local u8 = jest.fn()
                    local u9 = {2}

                    u5:add(u9)
                    u5:add({3})

                    u5:forEach(function(a1, a2) -- Line: 210; upvalues: u5 (val), u9 (val), u8 (val)
                        u5:delete(u9)
                        u8(0 + a1[1])
                    end)

                    expect(u8).toHaveBeenCalledWith(1)
                    expect(u8).never.toHaveBeenCalledWith(2)
                    expect(u8).never.toHaveBeenCalledWith(nil)
                    expect(u8).toHaveBeenCalledWith(3)
                end
            )

            it(
                "add set item during forEach",
                function() -- Line: 221; upvalues: u19 (upval), jest (upval), expect (upval)
                    local u5 = u19.new({{1}})
                    local u8 = jest.fn()

                    u5:add({2})

                    u5:forEach(function(a1, a2) -- Line: 226; upvalues: u5 (val), u8 (val)
                        u5:add({3})
                        u8(0 + a1[1])
                    end)

                    expect(u8).toHaveBeenCalledWith(1)
                    expect(u8).toHaveBeenCalledWith(2)
                    expect(u8).never.toHaveBeenCalledWith(3)
                    expect(u8).never.toHaveBeenCalledWith(nil)
                end
            )

            it(
                "nested forEach",
                function() -- Line: 237; upvalues: jest (upval), u19 (upval), expect (upval)
                    local u2 = jest.fn()
                    ;(u19.new({
                        u19.new({{key = 1, value = 10}, {key = 2, value = 20}, {key = 3, value = 30}}),
                        u19.new(),
                    })):forEach(function(a1) -- Line: 248; upvalues: u2 (val)
                        a1:forEach(function(a1) -- Line: 249; upvalues: u2 (upval)
                            u2(a1)
                        end)
                    end)

                    expect(u2).toHaveBeenCalledWith({value = 10, key = 1})
                    expect(u2).toHaveBeenCalledWith({value = 20, key = 2})
                    expect(u2).toHaveBeenCalledWith({value = 30, key = 3})
                end
            )
        end
    )

    describe(
        "has",
        function() -- Line: 259; upvalues: u19 (val), expect (val)
            it(
                "returns true if the item is in the set",
                function() -- Line: 260; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    v1:add("bar")
                    expect(v1:has("bar")).toEqual(true)
                end
            )

            it(
                "returns false if the item is not in the set",
                function() -- Line: 266; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    expect(v1:has("bar")).toEqual(false)
                end
            )
        end
    )

    describe(
        "iter",
        function() -- Line: 272; upvalues: u19 (val), expect (val), Array (val), Object (val)
            local function makeArray(...) -- Line: 273
                local v1 = {}
                local v2, v3, v4 = ...

                for i, j in v2, v3, v4 do
                    table.insert(v1, j)
                end

                return v1
            end

            it(
                "iterates on an empty set",
                function() -- Line: 281; upvalues: u19 (upval), expect (upval), makeArray (val)
                    local v1 = u19.new()
                    expect(makeArray(v1)).toEqual({})

                    for i, j in v1 do
                        error("should never be called")
                    end
                end
            )

            it(
                "iterates on the elements by their insertion order",
                function() -- Line: 289; upvalues: u19 (upval), expect (upval), makeArray (val)
                    local v1 = u19.new()
                    v1:add("bar")
                    v1:add("baz")
                    ;(expect((makeArray(v1)))).toEqual({"bar", "baz"})
                end
            )

            it(
                "does not iterate on removed elements",
                function() -- Line: 296; upvalues: u19 (upval), expect (upval), makeArray (val)
                    local v1 = u19.new()
                    v1:add("bar")
                    v1:add("baz")
                    v1:delete("bar")
                    ;(expect((makeArray(v1)))).toEqual({"baz"})
                end
            )

            it(
                "iterates on elements if the added back to the set",
                function() -- Line: 304; upvalues: u19 (upval), expect (upval), makeArray (val)
                    local v1 = u19.new()
                    v1:add("bar")
                    v1:add("baz")
                    v1:delete("bar")
                    v1:add("bar")
                    ;(expect((makeArray(v1)))).toEqual({"baz", "bar"})
                end
            )

            it(
                "retains order in integration cases",
                function() -- Line: 313; upvalues: u19 (upval), Array (upval), expect (upval)
                    local v1 = {}

                    for i, j in (u19.new(
                        Array.concat(
                            {"one", "two", "three"},
                            {"four", "five", "six", "seven"}
                        )
                    )) do
                        table.insert(v1, j)
                    end

                    expect(v1).toHaveLength(7)
                    expect(v1[1]).toBe("one")
                    expect(v1[2]).toBe("two")
                    expect(v1[3]).toBe("three")
                    expect(v1[4]).toBe("four")
                    expect(v1[5]).toBe("five")
                    expect(v1[6]).toBe("six")
                    expect(v1[7]).toBe("seven")
                end
            )

            it(
                "has consistent order across platforms in integration cases",
                function() -- Line: 338; upvalues: u19 (upval), Array (upval), Object (upval), expect (upval)
                    local v1 = {}

                    for i, j in (u19.new(
                        Array.concat(
                            Object.keys({one = 1, two = 2, three = 3}),
                            Object.keys(v1)
                        )
                    )) do
                        table.insert(v1, j)
                    end

                    expect(v1).toHaveLength(7)
                    expect(v1[1]).toBe("one")
                    expect(v1[2]).toBe("three")
                    expect(v1[3]).toBe("two")
                    expect(v1[4]).toBe("four")
                    expect(v1[5]).toBe("seven")
                    expect(v1[6]).toBe("five")
                    expect(v1[7]).toBe("six")
                end
            )
        end
    )

    describe(
        "MDN examples",
        function() -- Line: 357; upvalues: u19 (val), expect (val)
            it(
                "works like MDN documentation example",
                function() -- Line: 360; upvalues: u19 (upval), expect (upval)
                    local v1 = u19.new()
                    expect(v1:add(1)).toEqual(v1)
                    expect(v1:add(5)).toEqual(v1)
                    expect(v1:add(5)).toEqual(v1)
                    expect(v1:add("some text")).toEqual(v1)

                    local v2 = {a = 1, b = 2}
                    expect(v1:add(v2)).toEqual(v1)

                    expect(
                        v1:add({a = 1, b = 2})
                    ).toEqual(v1)

                    expect(v1:has(1)).toEqual(true)
                    expect(v1:has(3)).toEqual(false)
                    expect(v1:has(5)).toEqual(true)
                    expect(v1:has(5)).toEqual(true)
                    expect(v1:has((("Some Text"):lower()))).toEqual(true)
                    expect(v1:has(v2)).toEqual(true)
                    expect(v1.size).toEqual(5)
                    expect(v1:delete(5)).toEqual(true)
                    expect(v1:has(5)).toEqual(false)
                end
            )
        end
    )
end