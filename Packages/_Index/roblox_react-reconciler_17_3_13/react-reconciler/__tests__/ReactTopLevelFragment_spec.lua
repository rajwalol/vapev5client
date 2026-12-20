-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactTopLevelFragment.spec"]
-- Decompile time: 14.98 ms

local Parent = script.Parent.Parent.Parent
require(Parent.LuauPolyfill)

local u7 = nil
local u8 = nil
local u9 = nil
local v1 = require(Parent.Dev.JestGlobals)
local expect = v1.expect
local beforeEach = v1.beforeEach
local it = v1.it
local jest = v1.jest

beforeEach(function() -- Line: 29; upvalues: jest (val), u7 (ref), Parent (val), u8 (ref), u9 (ref)
    jest.resetModules()

    u7 = require(Parent.React)
    u8 = require(Parent.Dev.ReactNoopRenderer)
    u9 = require(Parent.Scheduler)
end)

it(
    "should render a simple fragment at the top of a component",
    function() -- Line: 37; upvalues: u7 (ref), u8 (ref), expect (val), u9 (ref)
        u8.render(
            u7.createElement(function() -- Line: 38; upvalues: u7 (upval)
                return {
                    u7.createElement(
                        "TextLabel",
                        {key = "a", Text = "Hello"}
                    ),
                    u7.createElement(
                        "TextLabel",
                        {key = "b", Text = "World"}
                    ),
                }
            end)
        )

        expect(u9).toFlushWithoutYielding()
    end
)

it(
    "should preserve state when switching from a single child",
    function() -- Line: 56; upvalues: u7 (ref), u8 (ref), expect (val), u9 (ref)
        local u0 = nil
        local u6 = u7.Component:extend("Stateful")

        function u6.render(a1) -- Line: 60; upvalues: u0 (ref), u7 (upval)
            u0 = a1
            return u7.createElement(
                "TextLabel",
                {Text = "Hello"}
            )
        end

        local function Fragment(a1) -- Line: 66; upvalues: u7 (upval), u6 (val)
            if a1.condition then
                return u7.createElement(
                    u6,
                    {key = "a"}
                )
            end

            return {
                u7.createElement(
                    u6,
                    {key = "a"}
                ),
                u7.createElement(
                    "Frame",
                    {key = "b"},
                    u7.createElement(
                        "TextLabel",
                        {Text = "World"}
                    )
                ),
            }
        end

        u8.render(u7.createElement(Fragment))
        expect(u9).toFlushWithoutYielding()

        local v1 = u0
        expect(v1).never.toBe(nil)

        u8.render(
            u7.createElement(
                Fragment,
                {condition = true}
            )
        )

        expect(u9).toFlushWithoutYielding()
        expect(u0).toBe(v1)
    end
)

it(
    "should not preserve state when switching to a nested array",
    function() -- Line: 96; upvalues: u7 (ref), u8 (ref), expect (val), u9 (ref)
        local u0 = nil
        local u6 = u7.Component:extend("Stateful")

        function u6.render(a1) -- Line: 100; upvalues: u0 (ref), u7 (upval)
            u0 = a1
            return u7.createElement(
                "TextLabel",
                {Text = "Hello"}
            )
        end

        local function Fragment(a1) -- Line: 106; upvalues: u7 (upval), u6 (val)
            if a1.condition then
                return u7.createElement(
                    u6,
                    {key = "a"}
                )
            end

            return {
                {
                    u7.createElement(
                        u6,
                        {key = "a"}
                    ),
                    u7.createElement(
                        "Frame",
                        {key = "b"},
                        u7.createElement(
                            "TextLabel",
                            {Text = "World"}
                        )
                    ),
                },
                u7.createElement(
                    "Frame",
                    {key = "c"}
                ),
            }
        end

        u8.render(u7.createElement(Fragment))
        expect(u9).toFlushWithoutYielding()

        local v1 = u0
        expect(v1).never.toBe(nil)

        u8.render(
            u7.createElement(
                Fragment,
                {condition = true}
            )
        )

        expect(u9).toFlushWithoutYielding()
        expect(u0).never.toBe(v1)
    end
)

it(
    "preserves state if an implicit key slot switches from/to nil",
    function() -- Line: 138; upvalues: u7 (ref), u8 (ref), expect (val), u9 (ref)
        local u0 = nil
        local u6 = u7.Component:extend("Stateful")

        function u6.render(a1) -- Line: 142; upvalues: u0 (ref), u7 (upval)
            u0 = a1
            return u7.createElement(
                "TextLabel",
                {Text = "World"}
            )
        end

        local function Fragment(a1) -- Line: 147; upvalues: u7 (upval), u6 (val)
            if a1.condition then
                return {
                    nil,
                    (u7.createElement(
                        u6,
                        {key = "a"}
                    )),
                }
            end

            return {
                u7.createElement(
                    "Frame",
                    {key = "b"},
                    u7.createElement(
                        "TextLabel",
                        {Text = "Hello"}
                    )
                ),
                u7.createElement(
                    u6,
                    {key = "a"}
                ),
            }
        end

        u8.render(u7.createElement(Fragment))
        expect(u9).toFlushWithoutYielding()

        local v1 = u0
        expect(v1).never.toBe(nil)

        u8.render(
            u7.createElement(
                Fragment,
                {condition = true}
            )
        )

        expect(u9).toFlushWithoutYielding()
        expect(u0).toBe(v1)

        u8.render(
            u7.createElement(
                Fragment,
                {condition = false}
            )
        )

        expect(u9).toFlushWithoutYielding()
        expect(u0).toBe(v1)
    end
)

it(
    "should preserve state in a reorder",
    function() -- Line: 189; upvalues: u7 (ref), u8 (ref), expect (val), u9 (ref)
        local u0 = nil
        local u6 = u7.Component:extend("Stateful")

        function u6.render(a1) -- Line: 193; upvalues: u0 (ref), u7 (upval)
            u0 = a1
            return u7.createElement(
                "TextLabel",
                {Text = "Hello"}
            )
        end

        local function Fragment(a1) -- Line: 198; upvalues: u7 (upval), u6 (val)
            if a1.condition then
                return {
                    {
                        u7.createElement(
                            "Frame",
                            {key = "b"},
                            u7.createElement(
                                "TextLabel",
                                {Text = "World"}
                            )
                        ),
                        u7.createElement(
                            u6,
                            {key = "a"}
                        ),
                    },
                }
            end

            return {
                {
                    u7.createElement(
                        u6,
                        {key = "a"}
                    ),
                    u7.createElement(
                        "Frame",
                        {key = "b"},
                        u7.createElement(
                            "TextLabel",
                            {Text = "World"}
                        )
                    ),
                },
                u7.createElement(
                    "Frame",
                    {key = "c"}
                ),
            }
        end

        u8.render(u7.createElement(Fragment))
        expect(u9).toFlushWithoutYielding()

        local v1 = u0
        expect(v1).never.toBe(nil)

        u8.render(
            u7.createElement(
                Fragment,
                {condition = true}
            )
        )

        expect(u9).toFlushWithoutYielding()
        expect(u0).toBe(v1)
    end
)