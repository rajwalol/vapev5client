-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Map.__tests__["Map.spec"]
-- Decompile time: 79.28 ms

return function() -- Line: 2
    local __DEV__ = _G.__DEV__
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local Parent_3 = Parent_2.Parent
    local JestGlobals = require(Parent_3.Dev.JestGlobals)
    local expect = JestGlobals.expect
    local jest = JestGlobals.jest
    local u16 = require(Parent_2.Array)

    require(Parent_3.ES7Types)

    local u24 = require(Parent_3.InstanceOf)
    local u28 = require(Parent.Map)
    local coerceToMap = require(Parent.coerceToMap)
    local coerceToTable = require(Parent.coerceToTable)

    describe(
        "Map",
        function() -- Line: 27; upvalues: u28 (val), expect (val), __DEV__ (val), u24 (val)
            describe(
                "constructors",
                function() -- Line: 28; upvalues: u28 (upval), expect (upval), __DEV__ (upval)
                    it(
                        "creates an empty array",
                        function() -- Line: 29; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            expect(v1.size).toEqual(0)
                        end
                    )

                    it(
                        "creates a Map from an array",
                        function() -- Line: 34; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new({{"bar", "foo"}, {"baz", "val"}})
                            expect(v1.size).toEqual(2)
                            expect(v1:has("bar")).toEqual(true)
                            expect(v1:has("baz")).toEqual(true)
                        end
                    )

                    it(
                        "creates a Map from a Map",
                        function() -- Line: 44; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new({{"bar", "foo"}, {"baz", "val"}})
                            local v2 = u28.new(v1)

                            expect(v2.size).toEqual(2)
                            expect(v2:has("bar")).toEqual(true)
                            expect(v2:has("baz")).toEqual(true)
                        end
                    )

                    it(
                        "errors when not given an Array of array",
                        function() -- Line: 55; upvalues: __DEV__ (upval), expect (upval), u28 (upval)
                            if __DEV__ then
                                expect(function() -- Line: 57; upvalues: u28 (upval)
                                    u28.new({"bar", "foo"})
                                end).toThrow("Cannot create Map")

                                expect(function() -- Line: 61; upvalues: u28 (upval)
                                    u28.new({{AN_ITEM = "foo"}})
                                end).toThrow("cannot create Map")
                            end
                        end
                    )

                    it(
                        "creates a Map from an array with duplicate keys",
                        function() -- Line: 69; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new({{"bar", "foo1"}, {"bar", "foo2"}})
                            expect(v1.size).toEqual(1)
                            expect(v1:get("bar")).toEqual("foo2")
                            ;(expect((v1:keys()))).toEqual({"bar"})
                            ;(expect((v1:values()))).toEqual({"foo2"})
                            ;(expect((v1:entries()))).toEqual({{"bar", "foo2"}})
                        end
                    )

                    it(
                        "private _array fields should match the size property when the _map has a hole",
                        function() -- Line: 82; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new({{3, 0}, {5, 1}, {2, 11}})
                            expect(v1.size).toEqual(3)
                            expect(#v1._array).toEqual(3)
                            expect(v1:get(2)).toEqual(11)
                            expect(v1:get(5)).toEqual(1)
                            ;(expect((v1:keys()))).toEqual({3, 5, 2})
                            ;(expect((v1:values()))).toEqual({0, 1, 11})
                            ;(expect((v1:entries()))).toEqual({{3, 0}, {5, 1}, {2, 11}})
                        end
                    )

                    it(
                        "private _array fields should match the size property when the _map has a hole at the end",
                        function() -- Line: 102; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new({{3, 0}, {5, 1}, {2, 11}, {1, 11}})
                            expect(v1.size).toEqual(4)
                            expect(#v1._array).toEqual(4)
                            expect(v1:get(2)).toEqual(11)
                            expect(v1:get(5)).toEqual(1)
                            expect(v1:get(1)).toEqual(11)
                            ;(expect((v1:keys()))).toEqual({3, 5, 2, 1})
                            ;(expect((v1:values()))).toEqual({0, 1, 11, 11})
                            ;(expect((v1:entries()))).toEqual({{3, 0}, {5, 1}, {2, 11}, {1, 11}})
                        end
                    )

                    it(
                        "preserves the order of keys first assignment",
                        function() -- Line: 125; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new({{"bar", "foo1"}, {"baz", "bar"}, {"bar", "foo2"}})
                            expect(v1.size).toEqual(2)
                            expect(v1:get("bar")).toEqual("foo2")
                            expect(v1:get("baz")).toEqual("bar")
                            ;(expect((v1:keys()))).toEqual({"bar", "baz"})
                            ;(expect((v1:values()))).toEqual({"foo2", "bar"})
                            ;(expect((v1:entries()))).toEqual({{"bar", "foo2"}, {"baz", "bar"}})
                        end
                    )

                    it(
                        "throws when trying to create a set from a non-iterable",
                        function() -- Line: 143; upvalues: __DEV__ (upval), expect (upval), u28 (upval)
                            if __DEV__ then
                                expect(function() -- Line: 145; upvalues: u28 (upval)
                                    return u28.new(true)
                                end).toThrow("`boolean` `true` is not iterable")

                                expect(function() -- Line: 148; upvalues: u28 (upval)
                                    return u28.new(1)
                                end).toThrow("`number` `1` is not iterable")
                            end
                        end
                    )
                end
            )

            describe(
                "type",
                function() -- Line: 155; upvalues: u28 (upval), expect (upval), u24 (upval)
                    it(
                        "instanceOf return true for an actual Map object",
                        function() -- Line: 156; upvalues: u28 (upval), expect (upval), u24 (upval)
                            local v1 = u28.new()
                            expect(u24(v1, u28)).toEqual(true)
                        end
                    )

                    it(
                        "instanceOf return false for an regular plain object",
                        function() -- Line: 161; upvalues: expect (upval), u24 (upval), u28 (upval)
                            expect(
                                u24(
                                    {},
                                    u28
                                )
                            ).toEqual(false)
                        end
                    )
                end
            )

            describe(
                "set",
                function() -- Line: 167; upvalues: u28 (upval), expect (upval)
                    it(
                        "returns the Map object",
                        function() -- Line: 168; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            expect(v1:set(1, "baz")).toEqual(v1)
                        end
                    )

                    it(
                        "increments the size if the element is added for the first time",
                        function() -- Line: 173; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            expect(v1.size).toEqual(1)
                        end
                    )

                    it(
                        "does not increment the size the second time an element is added",
                        function() -- Line: 179; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            v1:set("bar", "val")
                            expect(v1.size).toEqual(1)
                        end
                    )

                    it(
                        "sets values correctly to true/false",
                        function() -- Line: 186; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new({{"bar", false}})
                            v1:set("bar", false)
                            expect(v1.size).toEqual(1)
                            expect(v1:get("bar")).toEqual(false)
                            v1:set("bar", true)
                            expect(v1.size).toEqual(1)
                            expect(v1:get("bar")).toEqual(true)
                            v1:set("bar", false)
                            expect(v1.size).toEqual(1)
                            expect(v1:get("bar")).toEqual(false)
                        end
                    )
                end
            )

            describe(
                "get",
                function() -- Line: 203; upvalues: u28 (upval), expect (upval)
                    it(
                        "returns value of item from provided key",
                        function() -- Line: 204; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            expect(v1:get("bar")).toEqual("foo")
                        end
                    )

                    it(
                        "returns nil if the item is not in the Map",
                        function() -- Line: 210; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            expect(v1:get("bar")).toEqual(nil)
                        end
                    )
                end
            )

            describe(
                "clear",
                function() -- Line: 216; upvalues: u28 (upval), expect (upval)
                    it(
                        "sets the size to zero",
                        function() -- Line: 217; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            v1:clear()
                            expect(v1.size).toEqual(0)
                        end
                    )

                    it(
                        "removes the items from the Map",
                        function() -- Line: 224; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            v1:clear()
                            expect(v1:has("bar")).toEqual(false)
                        end
                    )
                end
            )

            describe(
                "delete",
                function() -- Line: 232; upvalues: u28 (upval), expect (upval)
                    it(
                        "removes the items from the Map",
                        function() -- Line: 233; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            v1:delete("bar")
                            expect(v1:has("bar")).toEqual(false)
                        end
                    )

                    it(
                        "returns true if the item was in the Map",
                        function() -- Line: 240; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            expect(v1:delete("bar")).toEqual(true)
                        end
                    )

                    it(
                        "returns false if the item was not in the Map",
                        function() -- Line: 246; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            expect(v1:delete("bar")).toEqual(false)
                        end
                    )

                    it(
                        "decrements the size if the item was in the Map",
                        function() -- Line: 251; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            v1:delete("bar")
                            expect(v1.size).toEqual(0)
                        end
                    )

                    it(
                        "does not decrement the size if the item was not in the Map",
                        function() -- Line: 258; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            v1:delete("baz")
                            expect(v1.size).toEqual(1)
                        end
                    )

                    it(
                        "deletes value set to false",
                        function() -- Line: 265; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new({{"bar", false}})
                            v1:delete("bar")
                            expect(v1.size).toEqual(0)
                            expect(v1:get("bar")).toEqual(nil)
                        end
                    )
                end
            )

            describe(
                "has",
                function() -- Line: 276; upvalues: u28 (upval), expect (upval)
                    it(
                        "returns true if the item is in the Map",
                        function() -- Line: 277; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            expect(v1:has("bar")).toEqual(true)
                        end
                    )

                    it(
                        "returns false if the item is not in the Map",
                        function() -- Line: 283; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            expect(v1:has("bar")).toEqual(false)
                        end
                    )

                    it(
                        "returns correctly with value set to false",
                        function() -- Line: 288; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new({{"bar", false}})
                            expect(v1:has("bar")).toEqual(true)
                        end
                    )
                end
            )

            describe(
                "keys / values / entries",
                function() -- Line: 296; upvalues: u28 (upval), expect (upval)
                    it(
                        "returns array of elements",
                        function() -- Line: 297; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            v1:set("baz", "val")
                            ;(expect((v1:keys()))).toEqual({"bar", "baz"})
                            ;(expect((v1:values()))).toEqual({"foo", "val"})
                            ;(expect((v1:entries()))).toEqual({{"bar", "foo"}, {"baz", "val"}})
                        end
                    )
                end
            )

            describe(
                "__index",
                function() -- Line: 311; upvalues: u28 (upval), expect (upval), __DEV__ (upval)
                    it(
                        "can access fields directly without using get",
                        function() -- Line: 312; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new({{"bar", "foo"}, {"baz", "val"}, {"size", "buzz"}})
                            expect(v1.size).toEqual(3)
                            expect(v1.bar).toEqual("foo")
                            expect(v1.baz).toEqual("val")
                            expect(v1:get("size")).toEqual("buzz")
                        end
                    )

                    if __DEV__ then
                        it(
                            "errors when indexing a Map that's been incorrectly passed to table.clear()",
                            function() -- Line: 328; upvalues: u28 (upval), expect (upval)
                                local u6 = u28.new({{"bar", "foo"}})
                                table.clear(u6)

                                expect(function() -- Line: 336; upvalues: u6 (val)
                                    return u6.size
                                end).toThrow("corrupted")

                                expect(function() -- Line: 339; upvalues: u6 (val)
                                    return u6.bar
                                end).toThrow("corrupted")
                            end
                        )
                    end
                end
            )

            describe(
                "__newindex",
                function() -- Line: 346; upvalues: u28 (upval), expect (upval)
                    it(
                        "can set fields directly without using set",
                        function() -- Line: 347; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            expect(v1.size).toEqual(0)

                            v1.bar = "foo"
                            v1.baz = "val"
                            v1.fizz = "buzz"

                            expect(v1.size).toEqual(3)
                            expect(v1:get("bar")).toEqual("foo")
                            expect(v1:get("baz")).toEqual("val")
                            expect(v1:get("fizz")).toEqual("buzz")
                        end
                    )
                end
            )

            describe(
                "iter",
                function() -- Line: 363; upvalues: u28 (upval), expect (upval)
                    local function makeArray(...) -- Line: 364
                        local v1 = {}
                        local v2, v3, v4 = ...

                        for i, j in v2, v3, v4 do
                            table.insert(v1, j)
                        end

                        return v1
                    end

                    it(
                        "iterates on an empty set",
                        function() -- Line: 372; upvalues: u28 (upval), expect (upval), makeArray (val)
                            local v1 = u28.new()

                            for i, j in v1 do
                                error("should not iterate on empty set")
                            end

                            expect(makeArray(v1)).toEqual({})
                        end
                    )

                    it(
                        "iterates on the elements by their insertion order",
                        function() -- Line: 380; upvalues: u28 (upval), expect (upval), makeArray (val)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            v1:set("baz", "val")
                            ;(expect((makeArray(v1)))).toEqual({{"bar", "foo"}, {"baz", "val"}})
                        end
                    )

                    it(
                        "does not iterate on removed elements",
                        function() -- Line: 390; upvalues: u28 (upval), expect (upval), makeArray (val)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            v1:set("baz", "val")
                            v1:delete("bar")
                            ;(expect((makeArray(v1)))).toEqual({{"baz", "val"}})
                        end
                    )

                    it(
                        "iterates on elements if the added back to the Map",
                        function() -- Line: 400; upvalues: u28 (upval), expect (upval), makeArray (val)
                            local v1 = u28.new()
                            v1:set("bar", "foo")
                            v1:set("baz", "val")
                            v1:delete("bar")
                            v1:set("bar", "food")
                            ;(expect((makeArray(v1)))).toEqual({{"baz", "val"}, {"bar", "food"}})
                        end
                    )
                end
            )

            describe(
                "Integration Tests",
                function() -- Line: 413; upvalues: u28 (upval), expect (upval)
                    it(
                        "MDN Examples",
                        function() -- Line: 416; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            local v2 = {}

                            local function v3() -- Line: 421
                            end

                            v1:set("a string", "value associated with 'a string'")
                            v1:set(v2, "value associated with keyObj")
                            v1:set(v3, "value associated with keyFunc")
                            expect(v1.size).toEqual(3)
                            expect(v1:get("a string")).toEqual("value associated with 'a string'")
                            expect(v1:get(v2)).toEqual("value associated with keyObj")
                            expect(v1:get(v3)).toEqual("value associated with keyFunc")
                            expect(v1:get("a string")).toEqual("value associated with 'a string'")

                            expect(
                                v1:get({})
                            ).toEqual(nil)

                            expect(
                                v1:get(function() -- Line: 438
                                end)
                            ).toEqual(nil)
                        end
                    )

                    it(
                        "handles non-traditional keys",
                        function() -- Line: 442; upvalues: u28 (upval), expect (upval)
                            local v1 = u28.new()
                            v1:set(false, "apple")
                            v1:set(true, "bear")
                            v1:set(-1, "corgi")
                            v1:set("", "doge")
                            expect(v1.size).toEqual(4)
                            expect(v1:get(false)).toEqual("apple")
                            expect(v1:get(true)).toEqual("bear")
                            expect(v1:get(-1)).toEqual("corgi")
                            expect(v1:get("")).toEqual("doge")
                            v1:delete(false)
                            v1:delete(true)
                            v1:delete(-1)
                            v1:delete("")
                            expect(v1.size).toEqual(0)
                        end
                    )
                end
            )
        end
    )

    describe(
        "coerceToMap",
        function() -- Line: 472; upvalues: u28 (val), expect (val), coerceToMap (val), u24 (val), u16 (val)
            it(
                "returns the same object if instance of Map",
                function() -- Line: 473; upvalues: u28 (upval), expect (upval), coerceToMap (upval)
                    local v1 = u28.new()
                    expect(coerceToMap(v1)).toEqual(v1)

                    v1 = u28.new({})
                    expect(coerceToMap(v1)).toEqual(v1)

                    v1 = u28.new({{"bar", "foo"}})
                    expect(coerceToMap(v1)).toEqual(v1)
                end
            )

            it(
                "converts a table to a Map",
                function()
                    -- Line: 484
                    -- upvalues: coerceToMap (upval), expect (upval), u24 (upval), u28 (upval), u16 (upval)
                    local v1 = coerceToMap({})
                    expect(u24(v1, u28)).toEqual(true)
                    expect(v1.size).toEqual(0)
                    expect(v1:keys()).toEqual({})
                    expect(v1:values()).toEqual({})
                    expect(v1:entries()).toEqual({})

                    v1 = coerceToMap({bar = "foo", baz = "val"})
                    expect(u24(v1, u28)).toEqual(true)
                    expect(v1.size).toEqual(2)

                    ;(expect((u16.sort((v1:keys()))))).toEqual(
                        u16.sort({"bar", "baz"})
                    )

                    ;(expect((u16.sort((v1:values()))))).toEqual({"foo", "val"})

                    ;(expect(
                        (u16.sort(
                            v1:entries(),
                            function(a1, a2) -- Line: 501
                                if (tostring(a1[1])) < tostring(a2[1]) then
                                    return -1
                                end

                                local v1 = tostring(a1[1])

                                if tostring(a2[1]) < v1 then
                                    return 1
                                end

                                return 0
                            end
                        ))
                    )).toEqual({{"bar", "foo"}, {"baz", "val"}})
                end
            )
        end
    )

    describe(
        "coerceToTable",
        function() -- Line: 516; upvalues: u28 (val), expect (val), coerceToTable (val)
            it(
                "converts a Map to a table",
                function() -- Line: 517; upvalues: u28 (upval), expect (upval), coerceToTable (upval)
                    local v1 = u28.new()
                    expect(coerceToTable(v1)).toEqual({})

                    v1 = u28.new({})
                    expect(coerceToTable(v1)).toEqual({})

                    v1 = u28.new({{"bar", "foo"}})
                    ;(expect((coerceToTable(v1)))).toEqual({bar = "foo"})
                end
            )

            it(
                "returns the same object if instance of table",
                function() -- Line: 528; upvalues: expect (upval), coerceToTable (upval)
                    local v1 = {}
                    expect(coerceToTable(v1)).toEqual(v1)

                    v1 = {bar = "foo", baz = "val"}
                    expect(coerceToTable(v1)).toEqual(v1)
                end
            )
        end
    )

    describe(
        "forEach",
        function() -- Line: 540; upvalues: u28 (val), jest (val), expect (val)
            it(
                "forEach a map of non-mixed keys and values",
                function() -- Line: 541; upvalues: u28 (upval), jest (upval), expect (upval)
                    local v1 = u28.new({{1, "one"}})
                    local u9 = jest.fn()

                    v1:set(1, "one")
                    v1:set(2, "nil")
                    v1:set(3, "false")

                    v1:forEach(function(a1, a2) -- Line: 548; upvalues: u9 (val); types: a1: string, a2: number
                        u9(a1, a2 + 0)
                    end)

                    expect(u9).toHaveBeenCalledWith("one", 1)
                    expect(u9).toHaveBeenCalledWith("nil", 2)
                    expect(u9).toHaveBeenCalledWith("false", 3)
                end
            )

            it(
                "forEach with 'this' argument",
                function() -- Line: 556; upvalues: u28 (upval), jest (upval), expect (upval)
                    local v1 = u28.new({{1, "one"}})
                    local u9 = jest.fn()

                    v1:forEach(
                        function(a1, a2, a3) -- Line: 563; upvalues: u9 (val); types: a2: string, a3: number
                            u9(a1.message, a2, a3)
                        end,
                        {message = "h0wdy"}
                    )

                    expect(u9).toHaveBeenCalledWith("h0wdy", "one", 1)
                end
            )

            it(
                "forEach a map of mixed keys and values",
                function() -- Line: 569; upvalues: u28 (upval), jest (upval), expect (upval)
                    local v1 = u28.new()
                    local u5 = jest.fn()

                    v1:set(1, "one")
                    v1:set(-2, nil)
                    v1:set("3", false)

                    v1:forEach(function(a1, a2) -- Line: 575; upvalues: u5 (val)
                        u5(a1, a2)
                    end)

                    expect(u5).toHaveBeenCalledWith("one", 1)
                    expect(u5).toHaveBeenCalledWith(nil, -2)
                    expect(u5).toHaveBeenCalledWith(false, "3")
                end
            )

            it(
                "forEach a map after a deletion",
                function() -- Line: 583; upvalues: u28 (upval), jest (upval), expect (upval)
                    local v1 = u28.new({{1, "one"}})
                    local u9 = jest.fn()

                    v1:set(2, "nil")
                    v1:set(3, "false")
                    v1:delete(2)

                    v1:forEach(function(a1, a2) -- Line: 590; upvalues: u9 (val)
                        u9(a1, 0 + a2)
                    end)

                    expect(u9).toHaveBeenCalledWith("one", 1)
                    expect(u9).toHaveBeenCalledWith("false", 3)
                end
            )

            it(
                "remove map element during forEach",
                function() -- Line: 598; upvalues: u28 (upval), jest (upval), expect (upval)
                    local u6 = u28.new({{1, "one"}})
                    local u9 = jest.fn()

                    u6:set(2, "nil")
                    u6:set(3, "false")

                    u6:forEach(function(a1, a2) -- Line: 604; upvalues: u6 (val), u9 (val)
                        u6:delete(2)
                        u9(a1, 0 + a2)
                    end)

                    expect(u9).toHaveBeenCalledWith("one", 1)
                    expect(u9).toHaveBeenCalledWith("false", 3)
                end
            )

            it(
                "add map element during forEach",
                function() -- Line: 613; upvalues: u28 (upval), jest (upval), expect (upval)
                    local u6 = u28.new({{1, "one"}})
                    local u9 = jest.fn()

                    u6:set(2, "nil")
                    u6:set(3, "false")

                    u6:forEach(function(a1, a2) -- Line: 619; upvalues: u6 (val), u9 (val)
                        u6:set(666, "beast")
                        u9(a1, 0 + a2)
                    end)

                    expect(u9).toHaveBeenCalledWith("one", 1)
                    expect(u9).toHaveBeenCalledWith("nil", 2)
                    expect(u9).toHaveBeenCalledWith("false", 3)
                    expect(u9).never.toHaveBeenCalledWith(nil, nil)
                    expect(u9).never.toHaveBeenCalledWith("beast", 666)
                end
            )

            it(
                "nested forEach",
                function() -- Line: 631; upvalues: jest (upval), u28 (upval), expect (upval)
                    local u2 = jest.fn()
                    ;(u28.new({
                        {
                            "alice",
                            (u28.new({
                                {{key = 1}, {value = 10}},
                                {{key = 2}, {value = 20}},
                                {{key = 3}, {value = 30}},
                            })),
                        },
                        {"bob", (u28.new())},
                    })):forEach(function(a1, a2) -- Line: 644; upvalues: u2 (val)
                        a1:forEach(function(a1, a2) -- Line: 645; upvalues: u2 (upval)
                            u2(a1, a2)
                        end)
                    end)

                    expect(u2).toHaveBeenCalledWith(
                        {value = 10},
                        {key = 1}
                    )

                    expect(u2).toHaveBeenCalledWith(
                        {value = 20},
                        {key = 2}
                    )

                    expect(u2).toHaveBeenCalledWith(
                        {value = 30},
                        {key = 3}
                    )
                end
            )
        end
    )
end