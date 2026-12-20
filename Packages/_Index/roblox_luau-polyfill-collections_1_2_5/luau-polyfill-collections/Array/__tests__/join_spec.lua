-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.__tests__["join.spec"]
-- Decompile time: 5.67 ms

return function() -- Line: 1
    local Parent = script.Parent.Parent
    local Parent_2 = Parent.Parent
    local Parent_3 = Parent_2.Parent
    local join = require(Parent.join)
    local u11 = require(Parent_2.Set)
    local expect = (require(Parent_3.Dev.JestGlobals)).expect

    describe(
        "Join",
        function() -- Line: 12; upvalues: expect (val), join (val), u11 (val)
            local u0 = {"Wind", "Water", "Fire"}
            it(
                "should join strings arrays without specified separator",
                function() -- Line: 15; upvalues: expect (upval), join (upval), u0 (val)
                    expect(join(u0)).toEqual("Wind,Water,Fire")
                end
            )

            it(
                "should join strings arrays with specified separator",
                function() -- Line: 19; upvalues: expect (upval), join (upval), u0 (val)
                    expect(join(u0, ", ")).toEqual("Wind, Water, Fire")
                    expect(join(u0, " + ")).toEqual("Wind + Water + Fire")
                    expect(join(u0, "")).toEqual("WindWaterFire")
                end
            )

            it(
                "should join empty array",
                function() -- Line: 25; upvalues: expect (upval), join (upval)
                    expect(
                        join({})
                    ).toEqual("")

                    expect(
                        join(
                            {},
                            ", "
                        )
                    ).toEqual("")

                    expect(
                        join(
                            {},
                            " + "
                        )
                    ).toEqual("")

                    expect(
                        join(
                            {},
                            ""
                        )
                    ).toEqual("")
                end
            )

            it(
                "should not add separator for array with single element",
                function() -- Line: 32; upvalues: expect (upval), join (upval)
                    expect(
                        join(
                            {"foo"},
                            ", "
                        )
                    ).toEqual("foo")

                    expect(
                        join(
                            {"foo"},
                            " + "
                        )
                    ).toEqual("foo")

                    expect(
                        join(
                            {"foo"},
                            ""
                        )
                    ).toEqual("foo")
                end
            )

            it(
                "should tostring() elements of non-string arrays",
                function() -- Line: 38; upvalues: expect (upval), join (upval), u11 (upval)
                    expect(
                        join({1, 2, 3})
                    ).toEqual("1,2,3")

                    expect(
                        join({{foo = 90210}})
                    ).toContain("table")

                    expect(
                        join({u11.new(), u11.new()})
                    ).toEqual("Set [],Set []")
                end
            )
        end
    )
end