-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactIncrementalSideEffects.spec"]
-- Decompile time: 18.20 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local u6 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local describe = JestGlobals.describe
local it = JestGlobals.it
local beforeEach = JestGlobals.beforeEach

describe(
    "ReactIncrementalSideEffects",
    function()
        -- Line: 25
        -- upvalues: beforeEach (val), jest (val), u4 (ref), Parent (val), u5 (ref), u6 (ref), it (val), expect (val)
        beforeEach(function() -- Line: 26; upvalues: jest (upval), u4 (upval), Parent (upval), u5 (upval), u6 (upval)
            jest.resetModules()

            u4 = require(Parent.React)
            u5 = require(Parent.Dev.ReactNoopRenderer)
            u6 = require(Parent.Scheduler)
        end)

        local function div(...) -- Line: 34
            local v1
            _, _, v1 = ...

            return {type = "div", hidden = false, children = v1 or {}}
        end

        local function span(a1) -- Line: 58
            return {type = "span", hidden = false, children = {}, prop = a1}
        end

        local function text(a1) -- Line: 67
            return {hidden = false, text = a1}
        end

        it(
            "can delete a child when it unmounts inside a portal",
            function() -- Line: 295; upvalues: u4 (upval), u5 (upval), expect (upval), u6 (upval), div (val)
                local function Bar(a1) -- Line: 296; upvalues: u4 (upval)
                    return u4.createElement(
                        "span",
                        {prop = a1.children}
                    )
                end

                local portalContainer = u5.getOrCreateRootContainer("portalContainer")

                local function Foo(a1)
                    -- Line: 304
                    -- upvalues: u5 (upval), u4 (upval), Bar (val), portalContainer (val)
                    local createPortal = u5.createPortal
                    local show = a1.show

                    if show then
                        show = {
                            u4.createElement(
                                "div",
                                {key = "a"}
                            ),
                            u4.createElement(
                                Bar,
                                {key = "b"},
                                "Hello"
                            ),
                            "World",
                        }
                    end

                    return createPortal(show, portalContainer)
                end

                u5.render(
                    u4.createElement(
                        "div",
                        {},
                        u4.createElement(
                            Foo,
                            {show = true}
                        )
                    )
                )

                expect(u6).toFlushWithoutYielding()
                ;(expect((u5.getChildren()))).toEqual({div()})

                ;(expect((u5.getChildren("portalContainer")))).toEqual({
                    div(),
                    {type = "span", prop = "Hello", hidden = false, children = {}},
                    {text = "World", hidden = false},
                })

                u5.render(
                    u4.createElement(
                        "div",
                        {},
                        u4.createElement(
                            Foo,
                            {show = false}
                        )
                    )
                )

                expect(u6).toFlushWithoutYielding()
                ;(expect((u5.getChildren()))).toEqual({div()})
                expect(u5.getChildren("portalContainer")).toEqual({})

                u5.render(
                    u4.createElement(
                        "div",
                        {},
                        u4.createElement(
                            Foo,
                            {show = true}
                        )
                    )
                )

                expect(u6).toFlushWithoutYielding()
                ;(expect((u5.getChildren()))).toEqual({div()})

                ;(expect((u5.getChildren("portalContainer")))).toEqual({
                    div(),
                    {type = "span", prop = "Hello", hidden = false, children = {}},
                    {text = "World", hidden = false},
                })

                u5.render(nil)
                expect(u6).toFlushWithoutYielding()
                expect(u5.getChildren()).toEqual({})
                expect(u5.getChildren("portalContainer")).toEqual({})

                u5.render(
                    u4.createElement(
                        Foo,
                        {show = false}
                    )
                )

                expect(u6).toFlushWithoutYielding()
                expect(u5.getChildren()).toEqual({})
                expect(u5.getChildren("portalContainer")).toEqual({})

                u5.render(
                    u4.createElement(
                        Foo,
                        {show = true}
                    )
                )

                expect(u6).toFlushWithoutYielding()
                expect(u5.getChildren()).toEqual({})

                ;(expect((u5.getChildren("portalContainer")))).toEqual({
                    div(),
                    {type = "span", prop = "Hello", hidden = false, children = {}},
                    {text = "World", hidden = false},
                })

                u5.render(nil)
                expect(u6).toFlushWithoutYielding()
                expect(u5.getChildren()).toEqual({})
                expect(u5.getChildren("portalContainer")).toEqual({})
            end
        )

        it(
            "can delete a child when it unmounts with a portal",
            function() -- Line: 366; upvalues: u4 (upval), u5 (upval), expect (upval), u6 (upval), div (val)
                local function Bar(a1) -- Line: 367; upvalues: u4 (upval)
                    return u4.createElement(
                        "span",
                        {prop = a1.children}
                    )
                end

                local portalContainer = u5.getOrCreateRootContainer("portalContainer")

                local function Foo(a1)
                    -- Line: 373
                    -- upvalues: u5 (upval), u4 (upval), Bar (val), portalContainer (val)
                    return u5.createPortal(
                        {
                            u4.createElement(
                                "div",
                                {key = "a"}
                            ),
                            u4.createElement(
                                Bar,
                                {key = "b"},
                                "Hello"
                            ),
                            "World",
                        },
                        portalContainer
                    )
                end

                u5.render(
                    u4.createElement(
                        "div",
                        {},
                        u4.createElement(Foo)
                    )
                )

                expect(u6).toFlushWithoutYielding()
                ;(expect((u5.getChildren()))).toEqual({div()})

                ;(expect((u5.getChildren("portalContainer")))).toEqual({
                    div(),
                    {type = "span", prop = "Hello", hidden = false, children = {}},
                    {text = "World", hidden = false},
                })

                u5.render(nil)
                expect(u6).toFlushWithoutYielding()
                expect(u5.getChildren()).toEqual({})
                expect(u5.getChildren("portalContainer")).toEqual({})
                u5.render(u4.createElement(Foo))
                expect(u6).toFlushWithoutYielding()
                expect(u5.getChildren()).toEqual({})

                ;(expect((u5.getChildren("portalContainer")))).toEqual({
                    div(),
                    {type = "span", prop = "Hello", hidden = false, children = {}},
                    {text = "World", hidden = false},
                })

                u5.render(nil)
                expect(u6).toFlushWithoutYielding()
                expect(u5.getChildren()).toEqual({})
                expect(u5.getChildren("portalContainer")).toEqual({})
            end
        )
    end
)