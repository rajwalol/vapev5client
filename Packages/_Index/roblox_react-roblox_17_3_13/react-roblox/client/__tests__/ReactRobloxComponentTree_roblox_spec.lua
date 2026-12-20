-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-roblox@17.3.13"]["react-roblox"].client.__tests__["ReactRobloxComponentTree.roblox.spec"]
-- Decompile time: 21.65 ms

local Parent = script.Parent.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local u13 = nil
local u14 = nil
local u15 = nil
local u16 = nil
local u17 = nil
local u18 = nil

beforeEach(function()
    -- Line: 26
    -- upvalues: jest (val), Parent (val), u13 (ref), u14 (ref), u17 (ref), u16 (ref), u18 (ref), u15 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    require(Parent.Shared).ReactFeatureFlags.debugRenderPhaseSideEffectsForStrictMode = false
    u13 = require(Parent.React)
    u14 = require(Parent.ReactRoblox)
    u17 = require(Parent.Scheduler)
    u16 = require(script.Parent.Parent.ReactRobloxComponentTree)
    u18 = Instance.new("Folder")
    u15 = u14.createRoot(u18)
end)

it(
    "getClosestInstanceFromNode should return a cached instance",
    function() -- Line: 40; upvalues: u15 (ref), u13 (ref), u17 (ref), u16 (ref), u18 (ref), expect (val)
        u15:render(
            (u13.createElement(
                "Frame",
                {},
                {
                    Label = u13.createElement(
                        "TextLabel",
                        {Text = "Hello"}
                    ),
                }
            ))
        )

        u17.unstable_flushAllWithoutAsserting()
        expect((u16.getClosestInstanceFromNode(u18.Frame.Label)).memoizedProps.Text).toEqual("Hello")
    end
)

it(
    "getClosestInstanceFromNode should return portaled instances",
    function() -- Line: 56; upvalues: u15 (ref), u13 (ref), u14 (ref), u17 (ref), u16 (ref), expect (val)
        local Frame = Instance.new("Frame")
        local Frame_2 = Instance.new("Frame")
        local Frame_3 = Instance.new("Frame")
        local v1 = u15
        local v2 = {}
        local v3 = u13.createElement(
            "TextLabel",
            {key = "a", Text = "normal[0]"}
        )
        local v4 = u14.createPortal(
            {
                u13.createElement(
                    "TextLabel",
                    {key = "b", Text = "portal1[0]"}
                ),
                u14.createPortal(
                    u13.createElement(
                        "TextLabel",
                        {key = "c", Text = "portal2[0]"}
                    ),
                    Frame_2
                ),
                u14.createPortal(
                    u13.createElement(
                        "TextLabel",
                        {key = "d", Text = "portal3[0]"}
                    ),
                    Frame_3
                ),
                (u13.createElement(
                    "TextLabel",
                    {key = "e", Text = "portal1[1]"}
                )),
            },
            Frame
        )
        v2[1] = v3
        v2[2] = v4
        v2[3] = u13.createElement(
            "TextLabel",
            {key = "f", Text = "normal[1]"}
        )

        v1:render(v2)
        u17.unstable_flushAllWithoutAsserting()
        expect((u16.getClosestInstanceFromNode(Frame_3:GetChildren()[1])).memoizedProps.Text).toEqual("portal3[0]")
    end
)

it(
    "getInstanceFromNode returns the host fiber for a rendered instance (ReactFixGetInstanceFromNode)",
    function()
        -- Line: 88
        -- upvalues: Parent (val), u15 (ref), u13 (ref), u17 (ref), u18 (ref), u16 (ref), expect (val)
        require(Parent.Shared).ReactFeatureFlags.fixGetInstanceFromNode = true
        u15:render(
            (u13.createElement(
                "Frame",
                {},
                {
                    Label = u13.createElement(
                        "TextLabel",
                        {Text = "Hello"}
                    ),
                }
            ))
        )

        u17.unstable_flushAllWithoutAsserting()

        local Label = (u18:FindFirstChildOfClass("Frame")):FindFirstChild("Label")
        local v1 = u16.getInstanceFromNode(Label)

        expect(v1).never.toBe(nil)
        expect(v1.stateNode).toBe(Label)
        expect(u16.getInstanceFromNode(Instance.new("Frame"))).toBe(nil)
    end
)