-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["ReactDeprecationWarnings-internal.spec"]
-- Decompile time: 9.80 ms

local u0 = nil
local u1 = nil
local u2 = nil
local u3 = nil
local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach
local it = JestGlobals.it
local xit = JestGlobals.xit

describe(
    "ReactDeprecationWarnings",
    function()
        -- Line: 18
        -- upvalues: beforeEach (val), jest (val), u0 (ref), u1 (ref), Parent (val), u2 (ref), u3 (ref), afterEach (val)
        -- upvalues: xit (val), expect (val), it (val), ReactGlobals (val)
        beforeEach(function()
            -- Line: 19
            -- upvalues: jest (upval), u0 (upval), u1 (upval), Parent (upval), u2 (upval), u3 (upval)
            jest.resetModules()

            u0 = require(script.Parent.Parent)
            u1 = require(Parent.Shared).ReactFeatureFlags
            u2 = require(Parent.Dev.ReactNoopRenderer)
            u3 = require(Parent.Dev.Scheduler)
            u1.warnAboutDefaultPropsOnFunctionComponents = true
            u1.warnAboutStringRefs = true
        end)

        afterEach(function() -- Line: 31; upvalues: u1 (upval)
            u1.warnAboutDefaultPropsOnFunctionComponents = false
            u1.warnAboutStringRefs = false
        end)

        xit(
            "should warn when given defaultProps",
            function() -- Line: 37; upvalues: u2 (upval), u0 (upval), expect (upval), u3 (upval)
                u2.render(
                    u0.createElement(function(a1) -- Line: 38
                        return nil
                    end)
                )

                expect(function() -- Line: 43; upvalues: expect (upval), u3 (upval)
                    return expect(u3).toFlushWithoutYielding()
                end).toErrorDev("Warning: FunctionalComponent: Support for defaultProps will be removed from function components in a future major release. Use JavaScript default parameters instead.")
            end
        )

        it(
            "should warn when given string refs",
            function() -- Line: 51; upvalues: u0 (upval), u2 (upval), ReactGlobals (upval), expect (upval), u3 (upval)
                local u5 = u0.Component:extend("RefComponent")

                function u5.render(a1) -- Line: 53
                    return nil
                end

                local v1 = u0.Component:extend("Component")

                function v1.render(a1) -- Line: 57; upvalues: u0 (upval), u5 (val)
                    return u0.createElement(
                        u5,
                        {ref = "refComponent"}
                    )
                end

                u2.render(u0.createElement(v1))

                v1 = if not ReactGlobals.__DEV__ then
                    "<enable __DEV__ mode for component names>"
                else
                    "Component"
                expect(function() -- Line: 66; upvalues: expect (upval), u3 (upval)
                    return expect(u3).toFlushWithoutYielding()
                end).toThrow("Component \"" .. v1 .. "\" contains the string ref \"refComponent\". Support for string refs has been removed. We recommend using useRef() or createRef() instead. Learn more about using refs safely here: https://reactjs.org/link/strict-mode-string-ref")
            end
        )

        xit(
            "should not warn when owner and self are the same for string refs",
            function() -- Line: 81; upvalues: u1 (upval), u0 (upval), u2 (upval), expect (upval), u3 (upval)
                u1.warnAboutStringRefs = false
                local u7 = u0.Component:extend("RefComponent")

                function u7.render(a1) -- Line: 84
                    return nil
                end

                local v1 = u0.Component:extend("")

                function v1.render(a1) -- Line: 88; upvalues: u0 (upval), u7 (val)
                    return u0.createElement(
                        u7,
                        {ref = "refComponent", __self = a1}
                    )
                end

                u2.renderLegacySyncRoot(u0.createElement(v1))
                expect(u3).toFlushWithoutYielding()
            end
        )

        it(
            "should warn when owner and self are different for string refs",
            function() -- Line: 97; upvalues: u0 (upval), u2 (upval), ReactGlobals (upval), expect (upval), u3 (upval)
                local u5 = u0.Component:extend("RefComponent")

                function u5.render(a1) -- Line: 99
                    return nil
                end

                local v1 = u0.Component:extend("Component")

                function v1.render(a1) -- Line: 103; upvalues: u0 (upval), u5 (val)
                    return u0.createElement(
                        u5,
                        {ref = "refComponent", __self = {}}
                    )
                end

                u2.render(u0.createElement(v1))

                v1 = if not ReactGlobals.__DEV__ then
                    "<enable __DEV__ mode for component names>"
                else
                    "Component"
                expect(function() -- Line: 116; upvalues: expect (upval), u3 (upval)
                    return expect(u3).toFlushWithoutYielding()
                end).toThrow("Component \"" .. v1 .. "\" contains the string ref \"refComponent\". Support for string refs has been removed. We recommend using useRef() or createRef() instead. Learn more about using refs safely here: https://reactjs.org/link/strict-mode-string-ref")
            end
        )
    end
)