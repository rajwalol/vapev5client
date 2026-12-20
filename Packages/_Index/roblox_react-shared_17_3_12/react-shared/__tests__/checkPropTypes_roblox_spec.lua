-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].__tests__["checkPropTypes.roblox.spec"]
-- Decompile time: 26.15 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local u6 = nil
local ReactGlobals = require(Parent.ReactGlobals)
local JestGlobals = require(Parent.Dev.JestGlobals)
local afterEach = JestGlobals.afterEach
local beforeEach = JestGlobals.beforeEach
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local jest = JestGlobals.jest
local Error = (require(Parent.LuauPolyfill)).Error

describe(
    "tests propTypes and validateProps behavior",
    function()
        -- Line: 17
        -- upvalues: beforeEach (val), jest (val), u5 (ref), Parent (val), u6 (ref), u4 (ref), it (val), Error (val)
        -- upvalues: expect (val), ReactGlobals (val), describe (val), afterEach (val)
        beforeEach(function() -- Line: 18; upvalues: jest (upval), u5 (upval), Parent (upval), u6 (upval), u4 (upval)
            jest.resetModules()

            u5 = require(Parent.Dev.ReactNoop)
            u6 = require(Parent.Dev.Scheduler)
            u4 = require(Parent.Dev.React)
        end)

        it(
            "propTypes defined, returns error",
            function() -- Line: 24; upvalues: u4 (upval), Error (upval), expect (upval), u5 (upval), u6 (upval)
                local u5_2 = u4.Component:extend("div")
                u5_2.propTypes = {
                    myProp = function(a1, a2, a3) -- Line: 28; upvalues: Error (upval)
                        return Error("no no no no no")
                    end,
                }

                function u5_2.render(a1) -- Line: 33; upvalues: u4 (upval)
                    return u4.createElement("div")
                end

                expect(function()
                    -- Line: 36
                    -- upvalues: u5 (upval), u4 (upval), u5_2 (val), expect (upval), u6 (upval)
                    u5.act(function()
                        -- Line: 37
                        -- upvalues: u5 (upval), u4 (upval), u5_2 (upval), expect (upval), u6 (upval)
                        u5.render(
                            u4.createElement(
                                u5_2,
                                {myProp = "hello"}
                            )
                        )

                        expect(u6).toFlushWithoutYielding()
                    end)
                end).toWarnDev("no no no no no")
            end
        )

        it(
            "propTypes defined, returns nil",
            function() -- Line: 43; upvalues: u4 (upval), u5 (upval), expect (upval), u6 (upval)
                local v1 = u4.Component:extend("Foo")
                v1.propTypes = {
                    myProp = function(a1, a2, a3) -- Line: 47
                        return nil
                    end,
                }

                function v1.render(a1) -- Line: 52; upvalues: u4 (upval)
                    return u4.createElement("div")
                end

                u5.render(
                    u4.createElement(
                        v1,
                        {myProp = "hello"}
                    )
                )

                expect(u6).toFlushWithoutYielding()
            end
        )

        it(
            "validateProps defined, returns false",
            function() -- Line: 58; upvalues: u4 (upval), u5 (upval), expect (upval), u6 (upval), ReactGlobals (upval)
                local u5_2 = u4.Component:extend("Foo")

                function u5_2.validateProps(a1) -- Line: 61
                    return false, "no no no no no"
                end

                function u5_2.render(a1) -- Line: 65; upvalues: u4 (upval)
                    return u4.createElement("div")
                end

                local function testValidation()
                    -- Line: 68
                    -- upvalues: u5 (upval), u4 (upval), u5_2 (val), expect (upval), u6 (upval)
                    u5.render(
                        u4.createElement(
                            u5_2,
                            {myProp = "hello"}
                        )
                    )

                    expect(u6).toFlushWithoutYielding()
                end

                if ReactGlobals.__DEV__ then
                    expect(testValidation).toThrow("no no no no no")
                    return
                end

                expect(testValidation).never.toThrow()
            end
        )

        it(
            "validateProps defined, returns true",
            function() -- Line: 79; upvalues: u4 (upval), u5 (upval), expect (upval), u6 (upval)
                local v1 = u4.Component:extend("Foo")

                function v1.validateProps(a1) -- Line: 82
                    return true
                end

                function v1.render(a1) -- Line: 86; upvalues: u4 (upval)
                    return u4.createElement("div")
                end

                u5.render(
                    u4.createElement(
                        v1,
                        {myProp = "hello"}
                    )
                )

                expect(u6).toFlushWithoutYielding()
            end
        )

        it(
            "warning when both methods are defined",
            function() -- Line: 93; upvalues: u4 (upval), expect (upval), u5 (upval), u6 (upval)
                local u5_2 = u4.Component:extend("Foo")

                function u5_2.validateProps(a1) -- Line: 96
                    return true
                end

                u5_2.propTypes = {
                    myProp = function(a1, a2, a3) -- Line: 101
                        return nil
                    end,
                }

                function u5_2.render(a1) -- Line: 106; upvalues: u4 (upval)
                    return u4.createElement("div")
                end

                expect(function()
                    -- Line: 110
                    -- upvalues: u5 (upval), u4 (upval), u5_2 (val), expect (upval), u6 (upval)
                    u5.act(function()
                        -- Line: 111
                        -- upvalues: u5 (upval), u4 (upval), u5_2 (upval), expect (upval), u6 (upval)
                        u5.render(
                            u4.createElement(
                                u5_2,
                                {myProp = "hello"}
                            )
                        )

                        expect(u6).toFlushWithoutYielding()
                    end)
                end).toWarnDev(
                    "You've defined both propTypes and validateProps on Foo",
                    {withoutStack = true}
                )
            end
        )

        it(
            "validateProps fails, propTypes fails",
            function()
                -- Line: 120
                -- upvalues: u4 (upval), Error (upval), expect (upval), u5 (upval), u6 (upval), ReactGlobals (upval)
                local u5_2 = u4.Component:extend("Foo")

                function u5_2.validateProps(a1) -- Line: 123
                    return false, "no no no no no"
                end

                u5_2.propTypes = {
                    myProp = function(a1, a2, a3) -- Line: 128; upvalues: Error (upval)
                        error(Error("no no no no no"))
                    end,
                }

                function u5_2.render(a1) -- Line: 133; upvalues: u4 (upval)
                    return u4.createElement("div")
                end

                local function testValidation()
                    -- Line: 137
                    -- upvalues: expect (upval), u5 (upval), u4 (upval), u5_2 (val), u6 (upval)
                    expect(function()
                        -- Line: 138
                        -- upvalues: u5 (upval), u4 (upval), u5_2 (upval), expect (upval), u6 (upval)
                        u5.act(function()
                            -- Line: 139
                            -- upvalues: u5 (upval), u4 (upval), u5_2 (upval), expect (upval), u6 (upval)
                            u5.render(
                                u4.createElement(
                                    u5_2,
                                    {myProp = "hello"}
                                )
                            )

                            expect(u6).toFlushWithoutYielding()
                        end)
                    end).toWarnDev(
                        "You've defined both propTypes and validateProps on Foo",
                        {withoutStack = 2}
                    )
                end

                if ReactGlobals.__DEV__ then
                    expect(testValidation).toThrow("no no no no no")
                    return
                end

                expect(testValidation).never.toThrow()
            end
        )

        it(
            "validateProps succeeds, propTypes fails",
            function() -- Line: 155; upvalues: u4 (upval), Error (upval), expect (upval), u5 (upval), u6 (upval)
                local u5_2 = u4.Component:extend("Foo")

                function u5_2.validateProps(a1) -- Line: 158
                    return true
                end

                u5_2.propTypes = {
                    myProp = function(a1, a2, a3) -- Line: 163; upvalues: Error (upval)
                        error(Error("no no no no no"))
                    end,
                }

                function u5_2.render(a1) -- Line: 168; upvalues: u4 (upval)
                    return u4.createElement("div")
                end

                ;(expect(function()
                    -- Line: 172
                    -- upvalues: u5 (upval), u4 (upval), u5_2 (val), expect (upval), u6 (upval)
                    u5.act(function()
                        -- Line: 173
                        -- upvalues: u5 (upval), u4 (upval), u5_2 (upval), expect (upval), u6 (upval)
                        u5.render(
                            u4.createElement(
                                u5_2,
                                {myProp = "hello"}
                            )
                        )

                        expect(u6).toFlushWithoutYielding()
                    end)
                end)).toWarnDev(
                    {"You've defined both propTypes and validateProps on Foo", "no no no no no"},
                    {withoutStack = 1}
                )
            end
        )

        it(
            "validateProps fails, propTypes succeeds",
            function()
                -- Line: 182
                -- upvalues: u4 (upval), expect (upval), u5 (upval), u6 (upval), ReactGlobals (upval)
                local u5_2 = u4.Component:extend("Foo")

                function u5_2.validateProps(a1) -- Line: 185
                    return false, "no no no no no"
                end

                u5_2.propTypes = {
                    myProp = function(a1, a2, a3) -- Line: 190
                        return nil
                    end,
                }

                function u5_2.render(a1) -- Line: 195; upvalues: u4 (upval)
                    return u4.createElement("div")
                end

                local function testValidation()
                    -- Line: 199
                    -- upvalues: expect (upval), u5 (upval), u4 (upval), u5_2 (val), u6 (upval)
                    expect(function()
                        -- Line: 200
                        -- upvalues: u5 (upval), u4 (upval), u5_2 (upval), expect (upval), u6 (upval)
                        u5.act(function()
                            -- Line: 201
                            -- upvalues: u5 (upval), u4 (upval), u5_2 (upval), expect (upval), u6 (upval)
                            u5.render(
                                u4.createElement(
                                    u5_2,
                                    {myProp = "hello"}
                                )
                            )

                            expect(u6).toFlushWithoutYielding()
                        end)
                    end).toWarnDev(
                        "You've defined both propTypes and validateProps on Foo",
                        {withoutStack = 2}
                    )
                end

                if ReactGlobals.__DEV__ then
                    expect(testValidation).toThrow("no no no no no")
                    return
                end

                expect(testValidation).never.toThrow()
            end
        )

        it(
            "bad propTypes method",
            function() -- Line: 217; upvalues: u4 (upval), expect (upval), u5 (upval), u6 (upval)
                local u5_2 = u4.Component:extend("Foo")
                u5_2.propTypes = {
                    myProp = function(a1, a2, a3) -- Line: 221
                        return "nil"
                    end,
                }

                function u5_2.render(a1) -- Line: 226; upvalues: u4 (upval)
                    return u4.createElement("div")
                end

                ;(expect(function()
                    -- Line: 230
                    -- upvalues: u5 (upval), u4 (upval), u5_2 (val), expect (upval), u6 (upval)
                    u5.act(function()
                        -- Line: 231
                        -- upvalues: u5 (upval), u4 (upval), u5_2 (upval), expect (upval), u6 (upval)
                        u5.render(
                            u4.createElement(
                                u5_2,
                                {myProp = "hello"}
                            )
                        )

                        expect(u6).toFlushWithoutYielding()
                    end)
                end)).toErrorDev({
                    "Foo: type specification of prop `myProp` is invalid; the type checker function must return `nil` or an `Error` but returned a string. You may have forgotten to pass an argument to the type checker creator (arrayOf, instanceOf, objectOf, oneOf, oneOfType, and shape all require an argument).",
                })
            end
        )

        it(
            "bad validateProps method",
            function() -- Line: 244; upvalues: u4 (upval), expect (upval), u6 (upval), u5 (upval)
                local u5_2 = u4.Component:extend("Foo")

                function u5_2.render(a1) -- Line: 247; upvalues: u4 (upval)
                    return u4.createElement("div")
                end

                expect(u6).toFlushWithoutYielding()

                ;(expect(function() -- Line: 252; upvalues: u5 (upval), u5_2 (val), u4 (upval)
                    u5.act(function() -- Line: 253; upvalues: u5_2 (upval), u5 (upval), u4 (upval)
                        u5_2.validateProps = "this is a string"
                        u5.render(
                            u4.createElement(
                                u5_2,
                                {myProp = "hello"}
                            )
                        )
                    end)
                end)).toErrorDev(
                    {
                        "validateProps must be a function, but it is a string.\nCheck the definition of the component \"Foo\".",
                    },
                    {withoutStack = 1}
                )
            end
        )

        describe(
            "__DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__",
            function()
                -- Line: 263
                -- upvalues: beforeEach (upval), ReactGlobals (upval), afterEach (upval), it (upval), u4 (upval)
                -- upvalues: u5 (upval), expect (upval), u6 (upval)
                beforeEach(function(a1) -- Line: 264; upvalues: ReactGlobals (upval)
                    a1.oldValidate = ReactGlobals.__DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__
                    ReactGlobals.__DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ = true
                end)

                afterEach(function(a1) -- Line: 270; upvalues: ReactGlobals (upval)
                    ReactGlobals.__DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ = a1.oldValidate
                end)

                it(
                    "validateProps defined, returns false",
                    function()
                        -- Line: 275
                        -- upvalues: u4 (upval), u5 (upval), expect (upval), u6 (upval), ReactGlobals (upval)
                        local u5_2 = u4.Component:extend("Foo")

                        function u5_2.validateProps(a1) -- Line: 278
                            return false, "no no no no no"
                        end

                        function u5_2.render(a1) -- Line: 282; upvalues: u4 (upval)
                            return u4.createElement("div")
                        end

                        local function testValidation()
                            -- Line: 285
                            -- upvalues: u5 (upval), u4 (upval), u5_2 (val), expect (upval), u6 (upval)
                            u5.render(
                                u4.createElement(
                                    u5_2,
                                    {myProp = "hello"}
                                )
                            )

                            expect(u6).toFlushWithoutYielding()
                        end

                        if ReactGlobals.__DEV__ then
                            expect(testValidation).toThrow("no no no no no")
                            return
                        end

                        expect(testValidation).never.toThrow()
                    end
                )
            end
        )
    end
)