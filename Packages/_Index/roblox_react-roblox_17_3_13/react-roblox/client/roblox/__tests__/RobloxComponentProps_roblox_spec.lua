-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-roblox@17.3.13"]["react-roblox"].client.roblox.__tests__["RobloxComponentProps.roblox.spec"]
-- Decompile time: 18.44 ms

local u0 = nil
local u1 = nil
local u2 = nil
local u3 = nil
local Parent = script.Parent.Parent.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it

beforeEach(function() -- Line: 13; upvalues: jest (val), u0 (ref), Parent (val), u1 (ref), u2 (ref), u3 (ref)
    jest.resetModules()

    u0 = require(Parent.React)
    u1 = require(Parent.ReactRoblox)
    u2 = require(Parent.Scheduler)
    u3 = require(script.Parent.Parent.RobloxComponentProps)
end)

local function getSizeOfMap(a1) -- Line: 21
    local v1 = 0

    for i in a1 do
        v1 = v1 + 1
    end

    return v1
end

it(
    "should clear instanceToBindings map of unmounted instances",
    function() -- Line: 29; upvalues: u0 (ref), u1 (ref), u2 (ref), expect (val), u3 (ref)
        local u3_2 = u0.createBinding("Hello world!")
        local Folder = Instance.new("Folder")
        local v1 = u1.createRoot(Folder)

        v1:render(
            (u0.createElement(function() -- Line: 31; upvalues: u0 (upval), u3_2 (val)
                return u0.createElement(
                    "TextLabel",
                    {key = "label", Text = u3_2}
                )
            end))
        )

        u2.unstable_flushAllWithoutAsserting()

        local v2 = 0

        for i in u3._instanceToBindings do
            v2 = v2 + 1
        end

        expect(v2).toBe(1)

        for j in u3._instanceToBindings do
            expect(j:IsDescendantOf(Folder)).toBe(true)
        end

        v1:unmount()
        u2.unstable_flushAllWithoutAsserting()

        v2 = 0

        for k in u3._instanceToBindings do
            v2 = v2 + 1
        end

        expect(v2).toBe(0)
    end
)

it(
    "should clear instanceToEventManager map of unmounted instances",
    function() -- Line: 58; upvalues: u0 (ref), u1 (ref), u2 (ref), expect (val), u3 (ref)
        local Folder = Instance.new("Folder")
        local v1 = u1.createRoot(Folder)

        v1:render(
            (u0.createElement(function() -- Line: 59; upvalues: u0 (upval), u1 (upval)
                local createElement = u0.createElement
                local v1 = {key = "button"}

                v1[u1.Event.Activated] = function() -- Line: 62
                end

                v1[u1.Change.Text] = function() -- Line: 65
                end

                return createElement("TextButton", v1)
            end))
        )

        u2.unstable_flushAllWithoutAsserting()

        local v2 = 0

        for i in u3._instanceToEventManager do
            v2 = v2 + 1
        end

        expect(v2).toBe(1)

        for j in u3._instanceToEventManager do
            expect(j:IsDescendantOf(Folder)).toBe(true)
        end

        v1:unmount()
        u2.unstable_flushAllWithoutAsserting()

        v2 = 0

        for k in u3._instanceToEventManager do
            v2 = v2 + 1
        end

        expect(v2).toBe(0)
    end
)

it(
    "should clear instanceToBindings map of unmounted descendents",
    function() -- Line: 91; upvalues: u0 (ref), u1 (ref), u2 (ref), expect (val), u3 (ref)
        local u3_2 = u0.createBinding("Hello world!")
        local Folder = Instance.new("Folder")
        local v1 = u1.createRoot(Folder)

        v1:render(
            (u0.createElement(
                "ScreenGui",
                nil,
                (u0.createElement(function() -- Line: 93; upvalues: u0 (upval), u3_2 (val)
                    return u0.createElement(
                        "Frame",
                        {},
                        {
                            Label = u0.createElement(
                                "TextLabel",
                                {Text = u3_2}
                            ),
                            Button = u0.createElement(
                                "TextButton",
                                {
                                    Text = u3_2:map(function(a1) -- Line: 103
                                        return a1 .. " (Button)"
                                    end),
                                }
                            ),
                        }
                    )
                end))
            ))
        )

        u2.unstable_flushAllWithoutAsserting()

        local v2 = 0

        for i in u3._instanceToBindings do
            v2 = v2 + 1
        end

        expect(v2).toBe(2)

        for j in u3._instanceToBindings do
            expect(j:IsDescendantOf(Folder)).toBe(true)
        end

        v1:unmount()
        u2.unstable_flushAllWithoutAsserting()

        v2 = 0

        for k in u3._instanceToBindings do
            v2 = v2 + 1
        end

        expect(v2).toBe(0)
    end
)

it(
    "should clear instanceToEventManager map of unmounted descendents",
    function() -- Line: 130; upvalues: u0 (ref), u1 (ref), u2 (ref), expect (val), u3 (ref)
        local Folder = Instance.new("Folder")
        local v1 = u1.createRoot(Folder)

        v1:render(
            (u0.createElement(
                "ScreenGui",
                nil,
                (u0.createElement(function() -- Line: 131; upvalues: u0 (upval), u1 (upval)
                    local createElement = u0.createElement
                    local v1 = {}
                    local createElement_2 = u0.createElement
                    local v2 = {}

                    v2[u1.Event.Activated] = function() -- Line: 136
                    end

                    v1.Button = createElement_2("TextButton", v2)
                    local createElement_3 = u0.createElement
                    v2 = {}

                    v2[u1.Change.Text] = function() -- Line: 141
                    end

                    v1.Label = createElement_3("TextLabel", v2)

                    return createElement(
                        "Frame",
                        {},
                        v1
                    )
                end))
            ))
        )

        u2.unstable_flushAllWithoutAsserting()

        local v2 = 0

        for i in u3._instanceToEventManager do
            v2 = v2 + 1
        end

        expect(v2).toBe(2)

        for j in u3._instanceToEventManager do
            expect(j:IsDescendantOf(Folder)).toBe(true)
        end

        v1:unmount()
        u2.unstable_flushAllWithoutAsserting()

        v2 = 0

        for k in u3._instanceToEventManager do
            v2 = v2 + 1
        end

        expect(v2).toBe(0)
    end
)