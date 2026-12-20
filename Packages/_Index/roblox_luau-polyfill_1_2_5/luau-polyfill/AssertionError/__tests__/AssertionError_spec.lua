-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill@1.2.5"]["luau-polyfill"].AssertionError.__tests__["AssertionError.spec"]
-- Decompile time: 5.20 ms

return function() -- Line: 1
    local Parent = script.Parent
    local Parent_2 = Parent.Parent.Parent
    local Parent_3 = Parent_2.Parent
    local Error = require(Parent_2.Error)
    local u11 = require(Parent.Parent)
    local expect = (require(Parent_3.Dev.JestGlobals)).expect

    describe(
        "AssertionError",
        function() -- Line: 12; upvalues: expect (val), u11 (val), Error (val)
            it(
                "should be an instance of AssertionError",
                function() -- Line: 13; upvalues: expect (upval), u11 (upval)
                    expect(
                        u11.new({message = "boom"})
                    ).toBeInstanceOf(u11)
                end
            )

            it(
                "should be an instance of Error",
                function() -- Line: 17; upvalues: expect (upval), u11 (upval), Error (upval)
                    expect(
                        u11.new({message = "boom"})
                    ).toBeInstanceOf(Error)
                end
            )

            it(
                "should tostring AssertionError",
                function() -- Line: 21; upvalues: expect (upval), u11 (upval)
                    expect(
                        (tostring(
                            (u11.new({message = "boom"}))
                        ))
                    ).toEqual("AssertionError [ERR_ASSERTION]: boom")
                end
            )

            it(
                "should construct \"strictEqual\" assertion message",
                function() -- Line: 27; upvalues: expect (upval), u11 (upval)
                    expect(
                        (tostring(
                            (u11.new({
                                operator = "strictEqual",
                                expected = {foo = "foo"},
                                actual = {foo = "foo1"},
                            }))
                        ))
                    ).toEqual("AssertionError [ERR_ASSERTION]: Expected \"actual\" to be reference-equal to \"expected\":\n+ actual - expected\n\n+ { foo: \"foo1\" }\n- { foo: \"foo\" }")
                end
            )

            it(
                "should construct \"deepStrictEqual\" assertion message",
                function() -- Line: 40; upvalues: expect (upval), u11 (upval)
                    expect(
                        (tostring(
                            (u11.new({
                                operator = "deepStrictEqual",
                                expected = {foo = "foo"},
                                actual = {foo = "foo1"},
                            }))
                        ))
                    ).toEqual("AssertionError [ERR_ASSERTION]: Expected values to be strictly deep-equal:\n+ actual - expected\n\n+ { foo: \"foo1\" }\n- { foo: \"foo\" }\n             ^")
                end
            )

            it(
                "should construct \"strictEqualObject\" assertion message",
                function() -- Line: 54; upvalues: expect (upval), u11 (upval)
                    expect(
                        (tostring(
                            (u11.new({
                                operator = "strictEqualObject",
                                expected = {foo = "foo"},
                                actual = {foo = "foo1"},
                            }))
                        ))
                    ).toEqual("AssertionError [ERR_ASSERTION]: { foo: \"foo1\" } strictEqualObject { foo: \"foo\" }")
                end
            )

            it(
                "should construct \"deepEqual\" assertion message",
                function() -- Line: 62; upvalues: expect (upval), u11 (upval)
                    expect(
                        (tostring(
                            (u11.new({operator = "deepEqual", expected = {foo = "foo"}, actual = {foo = "foo1"}}))
                        ))
                    ).toEqual("AssertionError [ERR_ASSERTION]: Expected values to be loosely deep-equal:\n\n{ foo: \"foo1\" }\n\nshould loosely deep-equal\n\n{ foo: \"foo\" }")
                end
            )

            it(
                "should construct \"notDeepStrictEqual\" assertion message",
                function() -- Line: 77; upvalues: expect (upval), u11 (upval)
                    local v1 = {foo = "foo"}
                    expect(
                        (tostring(
                            (u11.new({operator = "notDeepStrictEqual", expected = v1, actual = v1}))
                        ))
                    ).toEqual("AssertionError [ERR_ASSERTION]: Expected \"actual\" not to be strictly deep-equal to:\n\n{ foo: \"foo\" }")
                end
            )

            it(
                "should construct \"notStrictEqual\" assertion message",
                function() -- Line: 90; upvalues: expect (upval), u11 (upval)
                    local v1 = {foo = "foo"}
                    expect(
                        (tostring(
                            (u11.new({operator = "notStrictEqual", expected = v1, actual = v1}))
                        ))
                    ).toEqual("AssertionError [ERR_ASSERTION]: Expected \"actual\" not to be reference-equal to \"expected\":\n\n{ foo: \"foo\" }")
                end
            )

            it(
                "should construct \"notStrictEqualObject\" assertion message",
                function() -- Line: 103; upvalues: expect (upval), u11 (upval)
                    local v1 = {foo = "foo"}
                    expect(
                        (tostring(
                            (u11.new({operator = "notStrictEqualObject", expected = v1, actual = v1}))
                        ))
                    ).toEqual("AssertionError [ERR_ASSERTION]: { foo: \"foo\" } notStrictEqualObject { foo: \"foo\" }")
                end
            )

            it(
                "should construct \"notDeepEqual\" assertion message",
                function() -- Line: 113; upvalues: expect (upval), u11 (upval)
                    local v1 = {foo = "foo"}
                    expect(
                        (tostring(
                            (u11.new({operator = "notDeepEqual", expected = v1, actual = v1}))
                        ))
                    ).toEqual("AssertionError [ERR_ASSERTION]: Expected \"actual\" not to be loosely deep-equal to:\n\n{ foo: \"foo\" }")
                end
            )

            it(
                "should construct \"notIdentical\" assertion message",
                function() -- Line: 126; upvalues: expect (upval), u11 (upval)
                    expect(
                        (tostring(
                            (u11.new({
                                operator = "notIdentical",
                                expected = {foo = "foo"},
                                actual = {foo = "foo"},
                            }))
                        ))
                    ).toEqual("AssertionError [ERR_ASSERTION]: { foo: \"foo\" } notIdentical { foo: \"foo\" }")
                end
            )

            it(
                "should construct \"notDeepEqualUnequal\" assertion message",
                function() -- Line: 134; upvalues: expect (upval), u11 (upval)
                    expect(
                        (tostring(
                            (u11.new({
                                operator = "notDeepEqualUnequal",
                                expected = {foo = "foo"},
                                actual = {foo = "foo"},
                            }))
                        ))
                    ).toEqual("AssertionError [ERR_ASSERTION]: { foo: \"foo\" } notDeepEqualUnequal { foo: \"foo\" }")
                end
            )
        end
    )
end