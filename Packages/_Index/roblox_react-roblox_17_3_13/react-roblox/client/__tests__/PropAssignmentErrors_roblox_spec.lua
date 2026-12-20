-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-roblox@17.3.13"]["react-roblox"].client.__tests__["PropAssignmentErrors.roblox.spec"]
-- Decompile time: 11.53 ms

local Parent = script.Parent.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local jest = JestGlobals.jest
local u13 = nil
local u14 = nil
local u15 = nil
local u16 = nil
local u17 = nil

beforeEach(function()
    -- Line: 15
    -- upvalues: jest (val), Parent (val), u13 (ref), u14 (ref), u17 (ref), u15 (ref), u16 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    require(Parent.Shared).ReactFeatureFlags.debugRenderPhaseSideEffectsForStrictMode = false
    u13 = require(Parent.React)
    u14 = require(Parent.ReactRoblox)
    u17 = Instance.new("Folder")
    u15 = u14.createRoot(u17)
    u16 = require(Parent.Scheduler)
end)

it(
    "should provide a useful error when initial prop assignment fails",
    function() -- Line: 28; upvalues: u15 (ref), u13 (ref), expect (val), u16 (ref)
        u15:render(
            (u13.createElement(
                "Frame",
                {},
                {
                    Root = u13.createElement(
                        "TextLabel",
                        {AbsentProp = 1}
                    ),
                }
            ))
        )

        expect(function() -- Line: 37; upvalues: expect (upval), u16 (upval)
            expect(u16.unstable_flushAllWithoutAsserting).toErrorDev("Error applying initial props to Roblox Instance 'Root' (TextLabel)")
        end).toThrow()
    end
)

it(
    "should provide a useful error when a props update fails",
    function() -- Line: 44; upvalues: u15 (ref), u13 (ref), u16 (ref), expect (val)
        u15:render(
            (u13.createElement(
                "Frame",
                {},
                {
                    Root = u13.createElement(
                        "TextLabel",
                        {Text = "Okay!"}
                    ),
                }
            ))
        )

        u16.unstable_flushAllWithoutAsserting()

        u15:render(
            (u13.createElement(
                "Frame",
                {},
                {
                    Root = u13.createElement(
                        "TextLabel",
                        {Text = "Not good", AbsentProp = 1}
                    ),
                }
            ))
        )

        expect(function() -- Line: 59; upvalues: expect (upval), u16 (upval)
            expect(u16.unstable_flushAllWithoutAsserting).toErrorDev("Error updating props on Roblox Instance 'Root' (TextLabel):")
        end).toThrow()
    end
)

it(
    "should provide a useful error when a binding update fails",
    function() -- Line: 66; upvalues: u13 (ref), u15 (ref), u16 (ref), expect (val)
        local v1, u4 = u13.createBinding(nil)
        u15:render(
            (u13.createElement(
                "Frame",
                {},
                {
                    Root = u13.createElement(
                        "TextLabel",
                        {NextSelectionLeft = v1}
                    ),
                }
            ))
        )

        u16.unstable_flushAllWithoutAsserting()

        expect(function() -- Line: 74; upvalues: expect (upval), u4 (val)
            expect(function() -- Line: 75; upvalues: u4 (upval)
                u4("not an Instance")
            end).toErrorDev(
                "Error updating binding or ref assigned to key NextSelectionLeft of 'Root' (TextLabel).",
                {withoutStack = true}
            )
        end).toThrow()
    end
)