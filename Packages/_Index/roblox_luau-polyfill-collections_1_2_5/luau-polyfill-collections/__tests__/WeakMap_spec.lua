-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].__tests__["WeakMap.spec"]
-- Decompile time: 3.43 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local expect = require(Parent_2.Dev.JestGlobals).expect
    local WeakMap = require(Parent.WeakMap)

    describe(
        "WeakMap",
        function() -- Line: 10; upvalues: expect (val), WeakMap (val)
            it(
                "should be imported",
                function() -- Line: 11; upvalues: expect (upval), WeakMap (upval)
                    expect(WeakMap).toBeDefined()
                end
            )

            it(
                "should create a new WeakMap",
                function() -- Line: 15; upvalues: WeakMap (upval), expect (upval)
                    local v1 = WeakMap.new()
                    expect(v1).toBeInstanceOf(WeakMap)
                end
            )

            it(
                "should set and get",
                function() -- Line: 20; upvalues: WeakMap (upval), expect (upval)
                    local v1 = WeakMap.new()
                    local v2 = {}

                    local function v3() -- Line: 23
                    end

                    v1:set(1, "one")
                    v1:set(2, "two")
                    v1:set("apple", "red")
                    v1:set(v2, "table")
                    v1:set(v3, "fn")
                    expect(v1:get(1)).toBe("one")
                    expect(v1:get(2)).toBe("two")
                    expect(v1:get("apple")).toBe("red")
                    expect(v1:get(v2)).toBe("table")
                    expect(v1:get(v3)).toBe("fn")
                end
            )

            it(
                "should properly handle keys 'get' and 'set'",
                function() -- Line: 36; upvalues: WeakMap (upval), expect (upval)
                    local v1 = WeakMap.new()
                    v1:set("set", "setValue")
                    v1:set("get", "getValue")
                    expect(v1:get("set")).toBe("setValue")
                    expect(v1:get("get")).toBe("getValue")
                end
            )

            describe(
                "has",
                function() -- Line: 44; upvalues: WeakMap (upval), expect (upval)
                    it(
                        "returns true if the item is in the Map",
                        function() -- Line: 45; upvalues: WeakMap (upval), expect (upval)
                            local v1 = WeakMap.new()
                            v1:set("bar", "foo")
                            expect(v1:has("bar")).toEqual(true)
                        end
                    )

                    it(
                        "returns false if the item is not in the Map",
                        function() -- Line: 51; upvalues: WeakMap (upval), expect (upval)
                            local v1 = WeakMap.new()
                            expect(v1:has("bar")).toEqual(false)
                        end
                    )

                    it(
                        "returns correctly with value set to false",
                        function() -- Line: 56; upvalues: WeakMap (upval), expect (upval)
                            local v1 = WeakMap.new()
                            v1:set("bar", "false")
                            expect(v1:has("bar")).toEqual(true)
                        end
                    )
                end
            )
        end
    )
end