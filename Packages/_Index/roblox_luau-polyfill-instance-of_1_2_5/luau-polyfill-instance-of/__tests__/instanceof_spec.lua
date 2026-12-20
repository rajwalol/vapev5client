-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-instance-of@1.2.5"]["luau-polyfill-instance-of"].__tests__["instanceof.spec"]
-- Decompile time: 8.70 ms

return function() -- Line: 2
    local __DEV__ = _G.__DEV__
    local Parent = script.Parent.Parent
    local instanceof = require(Parent.instanceof)
    local Parent_2 = Parent.Parent
    local v1 = require(Parent_2.Dev.Collections)
    local Set = v1.Set
    local Map = v1.Map
    local Error = require(Parent_2.Dev.LuauPolyfill).Error
    local expect = require(Parent_2.Dev.JestGlobals).expect

    it(
        "tests the example from the Lua style guide",
        function() -- Line: 18; upvalues: expect (val), instanceof (val)
            local u0 = {}
            u0.__index = u0

            function u0.new() -- Line: 21; upvalues: u0 (val)
                local v1 = {phrase = "bark"}
                setmetatable(v1, u0)

                return v1
            end

            local v1 = u0.new()

            expect(instanceof(v1, u0)).toEqual(true)

            local v2 = {}
            v2.__index = v2

            expect(instanceof(v1, v2)).toEqual(false)
        end
    )

    it(
        "tests inheritance from a grandparent class",
        function() -- Line: 42; upvalues: expect (val), instanceof (val)
            local u0 = {}
            u0.__index = u0

            function u0.new() -- Line: 45; upvalues: u0 (val)
                local v1 = {}
                setmetatable(v1, u0)

                return v1
            end

            local u2 = {}
            u2.__index = u2

            setmetatable(u2, u0)

            function u2.new() -- Line: 54; upvalues: u0 (val), u2 (val)
                local v1 = u0.new()
                setmetatable(v1, u2)

                return v1
            end

            expect(instanceof(u2.new(), u0)).toEqual(true)
        end
    )

    it(
        "tests inheritance of a __call metatable class",
        function() -- Line: 65; upvalues: expect (val), instanceof (val)
            local u0 = {}
            u0.__index = u0
            u0.classField = 10

            function u0.new() -- Line: 80; upvalues: u0 (val)
                local v1 = {}
                setmetatable(v1, u0)

                return v1
            end

            local v1 = {__call = u0.new}

            setmetatable(u0, v1)

            local u8 = {}
            u8.__index = u8

            function u8.new() -- Line: 92; upvalues: u8 (val)
                local v1 = {}
                setmetatable(v1, u8)

                return v1
            end

            local v2 = {
                __call = function(a1) -- Line: 99; upvalues: u8 (val)
                    return u8.new()
                end,
                __index = u0,
            }

            setmetatable(u8, v2)

            local v3 = u8()
            expect(v3.classField).toEqual(10)
            expect(instanceof(v3, u8)).toEqual(true)
            expect(instanceof(v3, u0)).toEqual(true)
        end
    )

    it(
        "does not consider metatable relationships without __index to be inheritance",
        function() -- Line: 114; upvalues: expect (val), instanceof (val)
            local u0 = {}

            function u0.new() -- Line: 118; upvalues: u0 (val)
                local v1 = {}
                setmetatable(v1, u0)

                return v1
            end

            expect(instanceof(u0.new(), u0)).toEqual(false)
        end
    )

    it(
        "returns false when checking instanceof primitive argument",
        function() -- Line: 129; upvalues: expect (val), instanceof (val)
            local v1 = {
                new = function() -- Line: 132
                end,
            }
            expect(instanceof(nil, v1)).toEqual(false)

            expect(
                instanceof(
                    function() -- Line: 136
                    end,
                    v1
                )
            ).toEqual(false)
        end
    )

    it(
        "keeps track of seen metatables to prevent infinite loops",
        function() -- Line: 139; upvalues: expect (val), instanceof (val)
            local v1 = {}
            v1.__index = v1

            setmetatable(v1, v1)

            expect(
                instanceof(
                    v1,
                    {}
                )
            ).toEqual(false)
        end
    )

    if __DEV__ then
        it(
            "errors when checking instanceof nil",
            function() -- Line: 147; upvalues: expect (val), instanceof (val)
                expect(function() -- Line: 148; upvalues: instanceof (upval)
                    instanceof(
                        setmetatable(
                            {},
                            {}
                        ),
                        nil
                    )
                end).toThrow("Received a non-table as the second argument for instanceof")
            end
        )
    end

    describe(
        "works on LuauPolyfill types",
        function() -- Line: 154; upvalues: Set (val), expect (val), instanceof (val), Map (val), Error (val)
            it(
                "Set",
                function() -- Line: 155; upvalues: Set (upval), expect (upval), instanceof (upval)
                    local v1 = Set.new()
                    expect(instanceof(v1, Set)).toEqual(true)
                end
            )

            it(
                "Map",
                function() -- Line: 160; upvalues: Map (upval), expect (upval), instanceof (upval)
                    local v1 = Map.new()
                    v1:set("key1", 123)
                    v1:set("key2", 456)
                    expect(instanceof(v1, Map)).toEqual(true)
                end
            )

            it(
                "Error",
                function() -- Line: 167; upvalues: Error (upval), expect (upval), instanceof (upval)
                    local v1 = Error.new("some message")
                    expect(instanceof(v1, Error)).toEqual(true)
                end
            )
        end
    )
end