-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactTopLevelText.spec"]
-- Decompile time: 3.55 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local u6 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local jest = JestGlobals.jest

JestGlobals.describe(
    "ReactTopLevelText",
    function()
        -- Line: 27
        -- upvalues: beforeEach (val), jest (val), u4 (ref), Parent (val), u5 (ref), u6 (ref), it (val), expect (val)
        beforeEach(function() -- Line: 28; upvalues: jest (upval), u4 (upval), Parent (upval), u5 (upval), u6 (upval)
            jest.resetModules()

            u4 = require(Parent.React)
            u5 = require(Parent.Dev.ReactNoopRenderer)
            u6 = require(Parent.Scheduler)
        end)

        it(
            "should render a component returning strings directly from render",
            function() -- Line: 36; upvalues: u5 (upval), u4 (upval), expect (upval), u6 (upval)
                u5.render(
                    u4.createElement(
                        function(a1) -- Line: 37
                            return a1.value
                        end,
                        {value = "foo"}
                    )
                )

                expect(u6).toFlushWithoutYielding()
                expect(u5).toMatchRenderedOutput("foo")
            end
        )

        it(
            "should render a component returning numbers directly from renderß",
            function() -- Line: 46; upvalues: u5 (upval), u4 (upval), expect (upval), u6 (upval)
                u5.render(
                    u4.createElement(
                        function(a1) -- Line: 47
                            return a1.value
                        end,
                        {value = 10}
                    )
                )

                expect(u6).toFlushWithoutYielding()
                expect(u5).toMatchRenderedOutput("10")
            end
        )
    end
)