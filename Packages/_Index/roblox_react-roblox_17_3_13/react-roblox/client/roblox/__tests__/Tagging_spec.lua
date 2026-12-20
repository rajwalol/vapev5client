-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-roblox@17.3.13"]["react-roblox"].client.roblox.__tests__["Tagging.spec"]
-- Decompile time: 52.12 ms

local u0 = nil
local u1 = nil
local u2 = nil
local u3 = nil
local CollectionService = game:GetService("CollectionService")
local Parent = script.Parent.Parent.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local waitForEvents = require(script.Parent.waitForEvents)
local beforeEach = JestGlobals.beforeEach
local afterEach = JestGlobals.afterEach
local it = JestGlobals.it
local describe = JestGlobals.describe

beforeEach(function() -- Line: 33; upvalues: jest (val), u0 (ref), Parent (val), u1 (ref), u2 (ref), u3 (ref)
    jest.resetModules()

    u0 = require(Parent.React)
    u1 = require(Parent.ReactRoblox)
    u2 = require(Parent.Scheduler)
    u3 = require(Parent.React).Tag
end)

describe(
    "adding tags",
    function()
        -- Line: 41
        -- upvalues: beforeEach (val), jest (val), CollectionService (val), u1 (ref), afterEach (val), it (val)
        -- upvalues: u0 (ref), u3 (ref), u2 (ref), waitForEvents (val), expect (val)
        local u0_2 = nil
        local u1_2 = nil
        local u2_2 = nil
        local u3_2 = nil
        local u4 = nil
        local u5 = nil

        beforeEach(function()
            -- Line: 45
            -- upvalues: jest (upval), u4 (ref), CollectionService (upval), u5 (ref), u2_2 (ref), u3_2 (ref), u1_2 (ref)
            -- upvalues: u0_2 (ref), u1 (upval)
            local v1, v2 = jest.fn()
            local v3, v4 = jest.fn()
            u4 = (CollectionService:GetInstanceAddedSignal("tag1")):Connect(v2)
            u5 = (CollectionService:GetInstanceAddedSignal("tag2")):Connect(v4)
            u2_2 = v1
            u3_2 = v3
            u1_2 = Instance.new("Folder")
            u1_2.Parent = game:GetService("Workspace")
            u0_2 = u1.createRoot(u1_2)
        end)

        afterEach(function() -- Line: 61; upvalues: u4 (ref), u5 (ref), u0_2 (ref), u1_2 (ref)
            u4:Disconnect()
            u5:Disconnect()
            u0_2:unmount()
            u1_2:Destroy()
        end)

        it(
            "should add a single tag",
            function()
                -- Line: 69
                -- upvalues: u0 (upval), u0_2 (ref), u3 (upval), u2 (upval), waitForEvents (upval), expect (upval)
                -- upvalues: u2_2 (ref), CollectionService (upval)
                local v1 = u0.createRef()
                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1, [u3] = "tag1"}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                expect(u2_2).toHaveBeenCalledWith(v1.current)
                ;(expect((CollectionService:GetTagged("tag1")))).toEqual({v1.current})
            end
        )

        it(
            "should add several tags",
            function()
                -- Line: 82
                -- upvalues: u0 (upval), u0_2 (ref), u3 (upval), u2 (upval), waitForEvents (upval), expect (upval)
                -- upvalues: u2_2 (ref), u3_2 (ref), CollectionService (upval)
                local v1 = u0.createRef()
                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1, [u3] = "tag1 tag2"}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                expect(u2_2).toHaveBeenCalledWith(v1.current)
                expect(u3_2).toHaveBeenCalledWith(v1.current)
                ;(expect((CollectionService:GetTagged("tag1")))).toEqual({v1.current})
                ;(expect((CollectionService:GetTagged("tag2")))).toEqual({v1.current})
            end
        )

        it(
            "should add tags to several children",
            function()
                -- Line: 97
                -- upvalues: u0 (upval), u0_2 (ref), u3 (upval), u2 (upval), waitForEvents (upval), expect (upval)
                -- upvalues: u2_2 (ref), CollectionService (upval)
                local v1 = u0.createRef()
                local v2 = u0.createRef()

                u0_2:render(
                    (u0.createElement(
                        "Frame",
                        nil,
                        u0.createElement(
                            "TextLabel",
                            {ref = v1, [u3] = "tag1"}
                        ),
                        (u0.createElement(
                            "TextBox",
                            {ref = v2, [u3] = "tag1"}
                        ))
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                expect(u2_2).toHaveBeenCalledWith(v1.current)
                expect(u2_2).toHaveBeenCalledWith(v2.current)

                local Tagged = CollectionService:GetTagged("tag1")
                expect(Tagged).toHaveLength(2)
                expect(Tagged).toContain(v1.current)
                expect(Tagged).toContain(v2.current)
            end
        )

        it(
            "should add no tags when given an empty string",
            function()
                -- Line: 125
                -- upvalues: u0 (upval), u0_2 (ref), u3 (upval), u2 (upval), waitForEvents (upval), expect (upval)
                -- upvalues: CollectionService (upval)
                local v1 = u0.createRef()
                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1, [u3] = ""}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()

                local v2 = {}
                expect(v2:GetTags(v1.current)).toEqual(v2)
            end
        )

        it(
            "should not change tags that are re-ordered",
            function()
                -- Line: 137
                -- upvalues: u0 (upval), u0_2 (ref), u3 (upval), u2 (upval), waitForEvents (upval), expect (upval)
                -- upvalues: u2_2 (ref), u3_2 (ref)
                local v1 = u0.createRef()
                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1, [u3] = "tag1 tag2"}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                expect(u2_2).toHaveBeenCalledTimes(1)
                expect(u3_2).toHaveBeenCalledTimes(1)

                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1, [u3] = "tag2 tag1"}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                expect(u2_2).toHaveBeenCalledTimes(1)
                expect(u3_2).toHaveBeenCalledTimes(1)
            end
        )
    end
)

describe(
    "removing tags",
    function()
        -- Line: 161
        -- upvalues: beforeEach (val), jest (val), CollectionService (val), u1 (ref), afterEach (val), it (val)
        -- upvalues: u0 (ref), u3 (ref), u2 (ref), waitForEvents (val), expect (val)
        local u0_2 = nil
        local u1_2 = nil
        local u2_2 = nil
        local u3_2 = nil
        local u4 = nil
        local u5 = nil

        beforeEach(function()
            -- Line: 166
            -- upvalues: jest (upval), u4 (ref), CollectionService (upval), u5 (ref), u2_2 (ref), u3_2 (ref), u1_2 (ref)
            -- upvalues: u0_2 (ref), u1 (upval)
            local v1, v2 = jest.fn()
            local v3, v4 = jest.fn()
            u4 = (CollectionService:GetInstanceRemovedSignal("tag1")):Connect(v2)
            u5 = (CollectionService:GetInstanceRemovedSignal("tag2")):Connect(v4)
            u2_2 = v1
            u3_2 = v3
            u1_2 = Instance.new("Folder")
            u1_2.Parent = game:GetService("Workspace")
            u0_2 = u1.createRoot(u1_2)
        end)

        afterEach(function() -- Line: 182; upvalues: u4 (ref), u5 (ref), u0_2 (ref), u1_2 (ref)
            u4:Disconnect()
            u5:Disconnect()
            u0_2:unmount()
            u1_2:Destroy()
        end)

        it(
            "should remove a tag when updated",
            function()
                -- Line: 190
                -- upvalues: u0 (upval), u0_2 (ref), u3 (upval), u2 (upval), waitForEvents (upval), expect (upval)
                -- upvalues: CollectionService (upval), u2_2 (ref)
                local v1 = u0.createRef()
                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1, [u3] = "tag1"}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                ;(expect((CollectionService:GetTagged("tag1")))).toEqual({v1.current})

                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                expect(u2_2).toHaveBeenCalledWith(v1.current)
                expect(CollectionService:GetTagged("tag1")).toEqual({})
            end
        )

        it(
            "should remove one tag in a list when updated",
            function()
                -- Line: 210
                -- upvalues: u0 (upval), u0_2 (ref), u3 (upval), u2 (upval), waitForEvents (upval), expect (upval)
                -- upvalues: CollectionService (upval), u2_2 (ref), u3_2 (ref)
                local v1 = u0.createRef()
                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1, [u3] = "tag1 tag2"}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                ;(expect((CollectionService:GetTagged("tag1")))).toEqual({v1.current})
                ;(expect((CollectionService:GetTagged("tag2")))).toEqual({v1.current})

                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1, [u3] = "tag2"}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                expect(u2_2).toHaveBeenCalledWith(v1.current)
                expect(u3_2).never.toHaveBeenCalled()
                expect(CollectionService:GetTagged("tag1")).toEqual({})
                ;(expect((CollectionService:GetTagged("tag2")))).toEqual({v1.current})
            end
        )

        it(
            "should remove several tags when updated",
            function()
                -- Line: 235
                -- upvalues: u0 (upval), u0_2 (ref), u3 (upval), u2 (upval), waitForEvents (upval), expect (upval)
                -- upvalues: CollectionService (upval), u2_2 (ref), u3_2 (ref)
                local v1 = u0.createRef()
                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1, [u3] = "tag1 tag2"}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                ;(expect((CollectionService:GetTagged("tag1")))).toEqual({v1.current})
                ;(expect((CollectionService:GetTagged("tag2")))).toEqual({v1.current})

                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                expect(u2_2).toHaveBeenCalledWith(v1.current)
                expect(u3_2).toHaveBeenCalledWith(v1.current)
                expect(CollectionService:GetTagged("tag1")).toEqual({})
                expect(CollectionService:GetTagged("tag2")).toEqual({})
            end
        )

        it(
            "should remove tags on unmount",
            function()
                -- Line: 259
                -- upvalues: u0 (upval), u0_2 (ref), u3 (upval), u2 (upval), waitForEvents (upval), expect (upval)
                -- upvalues: CollectionService (upval), u2_2 (ref), u3_2 (ref)
                local v1 = u0.createRef()
                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1, [u3] = "tag1 tag2"}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                ;(expect((CollectionService:GetTagged("tag1")))).toEqual({v1.current})
                ;(expect((CollectionService:GetTagged("tag2")))).toEqual({v1.current})
                u0_2:render(nil)
                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                expect(u2_2).toHaveBeenCalledTimes(1)
                expect(u3_2).toHaveBeenCalledTimes(1)
                expect(CollectionService:GetTagged("tag1")).toEqual({})
                expect(CollectionService:GetTagged("tag2")).toEqual({})
            end
        )

        it(
            "should remove tags when provided an empty tag string",
            function()
                -- Line: 281
                -- upvalues: u0 (upval), u0_2 (ref), u3 (upval), u2 (upval), waitForEvents (upval), expect (upval)
                -- upvalues: CollectionService (upval), u2_2 (ref), u3_2 (ref)
                local v1 = u0.createRef()
                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1, [u3] = "tag1 tag2"}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                ;(expect((CollectionService:GetTagged("tag1")))).toEqual({v1.current})
                ;(expect((CollectionService:GetTagged("tag2")))).toEqual({v1.current})

                u0_2:render(
                    (u0.createElement(
                        "TextLabel",
                        {ref = v1, [u3] = ""}
                    ))
                )

                u2.unstable_flushAllWithoutAsserting()
                waitForEvents()
                expect(u2_2).toHaveBeenCalledTimes(1)
                expect(u3_2).toHaveBeenCalledTimes(1)
                expect(CollectionService:GetTagged("tag1")).toEqual({})
                expect(CollectionService:GetTagged("tag2")).toEqual({})
            end
        )
    end
)

it(
    "should warn when assigning tags with an incorrect type",
    function() -- Line: 307; upvalues: u1 (ref), u0 (ref), u3 (ref), expect (val), u2 (ref), waitForEvents (val)
        local Folder = Instance.new("Folder")
        Folder.Parent = game:GetService("Workspace")
        local v1 = u1.createRoot(Folder)
        local v2 = u0.createRef()

        v1:render(
            (u0.createElement(
                "TextLabel",
                {key = "My Label", ref = v2, [u3] = 42}
            ))
        )

        expect(function() -- Line: 317; upvalues: u2 (upval), waitForEvents (upval)
            u2.unstable_flushAllWithoutAsserting()
            waitForEvents()
        end).toErrorDev("Warning: Type provided for ReactRoblox.Tag is invalid - tags should be specified as a single string, with individual tags delimited by spaces. Instead received:\n42")
    end
)

it(
    "should warn when assigning tags to unrooted instances",
    function()
        -- Line: 328
        -- upvalues: u1 (ref), u0 (ref), u3 (ref), expect (val), u2 (ref), waitForEvents (val), CollectionService (val)
        local Folder = Instance.new("Folder")
        local v1 = u1.createRoot(Folder)
        local v2 = u0.createRef()

        v1:render(
            (u0.createElement(
                "TextLabel",
                {key = "My Label", ref = v2, [u3] = "tag1"}
            ))
        )

        expect(function() -- Line: 337; upvalues: u2 (upval), waitForEvents (upval)
            u2.unstable_flushAllWithoutAsserting()
            waitForEvents()
        end).toWarnDev("Warning: Tags applied to orphaned TextLabel \"My Label\" cannot be accessed via CollectionService:GetTagged. If you're relying on tag behavior in a unit test, consider mounting your test root into the DataModel.")

        ;(expect((CollectionService:GetTags(v2.current)))).toEqual({"tag1"})
        expect(CollectionService:GetTagged("tag1")).toEqual({})
    end
)