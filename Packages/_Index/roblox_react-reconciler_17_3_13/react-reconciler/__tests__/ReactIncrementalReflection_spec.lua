-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactIncrementalReflection.spec"]
-- Decompile time: 28.39 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local u6 = nil
local console = require(Parent.Shared).console
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local xit = JestGlobals.xit
local jest = JestGlobals.jest

describe(
    "ReactIncrementalReflection",
    function()
        -- Line: 25
        -- upvalues: beforeEach (val), jest (val), u4 (ref), Parent (val), u5 (ref), u6 (ref), it (val), expect (val)
        -- upvalues: xit (val), console (val)
        beforeEach(function() -- Line: 26; upvalues: jest (upval), u4 (upval), Parent (upval), u5 (upval), u6 (upval)
            jest.resetModules()

            u4 = require(Parent.React)
            u5 = require(Parent.Dev.ReactNoopRenderer)
            u6 = require(Parent.Scheduler)
        end)

        local function div(...) -- Line: 34
            local v1
            _, _, v1 = ...

            return {type = "div", hidden = false, children = v1}
        end

        local function span(a1) -- Line: 57
            return {type = "span", hidden = false, children = {}, prop = a1}
        end

        it(
            "handles isMounted even when the initial render is deferred",
            function() -- Line: 66; upvalues: u4 (upval), u6 (upval), u5 (upval), expect (upval)
                local u0 = {}
                local u6_2 = u4.Component:extend("Component")

                function u6_2:_isMounted() -- Line: 70
                    return self.__updater.isMounted(self)
                end

                function u6_2.UNSAFE_componentWillMount(a1) -- Line: 75; upvalues: u0 (val), u6 (upval)
                    table.insert(u0, a1)
                    u6.unstable_yieldValue("componentWillMount: " .. tostring((a1:_isMounted())))
                end

                function u6_2.componentDidMount(a1) -- Line: 81; upvalues: u6 (upval)
                    u6.unstable_yieldValue("componentDidMount: " .. tostring((a1:_isMounted())))
                end

                function u6_2.render(a1) -- Line: 86; upvalues: u4 (upval)
                    return u4.createElement("span")
                end

                u5.render(
                    u4.createElement(function() -- Line: 90; upvalues: u4 (upval), u6_2 (val)
                        return u4.createElement(u6_2)
                    end)
                )

                ;(expect(u6)).toFlushAndYieldThrough({"componentWillMount: false"})
                expect(u0[1]:_isMounted()).toBe(false)

                expect(function() -- Line: 103; upvalues: expect (upval), u6 (upval)
                    return (expect(u6)).toFlushAndYield({"componentDidMount: true"})
                end).toErrorDev(
                    "Using UNSAFE_componentWillMount in strict mode is not recommended",
                    {withoutStack = true}
                )

                expect(u0[1]:_isMounted()).toBe(true)
            end
        )

        it(
            "handles isMounted when an unmount is deferred",
            function() -- Line: 114; upvalues: u4 (upval), u6 (upval), u5 (upval), expect (upval)
                local u0 = {}
                local u6_2 = u4.Component:extend("Component")

                function u6_2.init(a1) -- Line: 118
                    a1.state = {}
                end

                function u6_2:_isMounted() -- Line: 122
                    return self.__updater.isMounted(self)
                end

                function u6_2.UNSAFE_componentWillMount(a1) -- Line: 125; upvalues: u0 (val)
                    table.insert(u0, a1)
                end

                function u6_2.componentWillUnmount(a1) -- Line: 128; upvalues: u6 (upval)
                    u6.unstable_yieldValue("componentWillUnmount: " .. tostring((a1:_isMounted())))
                end

                function u6_2.render(a1) -- Line: 133; upvalues: u6 (upval), u4 (upval)
                    u6.unstable_yieldValue("Component")
                    return u4.createElement("span")
                end

                local function Other() -- Line: 138; upvalues: u6 (upval), u4 (upval)
                    u6.unstable_yieldValue("Other")
                    return u4.createElement("span")
                end

                local function Foo(a1) -- Line: 143; upvalues: u4 (upval), u6_2 (val), Other (val)
                    if a1.mount then
                        return u4.createElement(u6_2)
                    end

                    return u4.createElement(Other)
                end

                u5.render(
                    u4.createElement(
                        Foo,
                        {mount = true}
                    )
                )

                expect(function() -- Line: 151; upvalues: expect (upval), u6 (upval)
                    return (expect(u6)).toFlushAndYield({"Component"})
                end).toErrorDev(
                    "Using UNSAFE_componentWillMount in strict mode is not recommended",
                    {withoutStack = true}
                )

                expect(u0[1]:_isMounted()).toBe(true)

                u5.render(
                    u4.createElement(
                        Foo,
                        {mount = false}
                    )
                )

                ;(expect(u6)).toFlushAndYieldThrough({"Other"})
                expect(u0[1]:_isMounted()).toBe(true)
                ;(expect(u6)).toFlushAndYield({"componentWillUnmount: true"})
                expect(u0[1]:_isMounted()).toBe(false)
            end
        )

        xit(
            "finds no node before insertion and correct node before deletion",
            function()
                -- Line: 178
                -- upvalues: console (upval), u5 (upval), u4 (upval), u6 (upval), span (val), div (val), expect (upval)
                local u0 = nil

                local function findInstance(a1) -- Line: 180; upvalues: console (upval), u5 (upval)
                    local error_2 = console.error
                    console.error = nil
                    local success, err = pcall(function() -- Line: 186; upvalues: u5 (upval), a1 (val)
                        return u5.findInstance(a1)
                    end)
                    console.error = error_2

                    if success then
                        return err
                    end

                    error(err)
                end

                local u7 = u4.Component:extend("Component")

                function u7.UNSAFE_componentWillMount(a1)
                    -- Line: 200
                    -- upvalues: u0 (ref), u6 (upval), findInstance (val)
                    u0 = a1
                    u6.unstable_yieldValue({"componentWillMount", findInstance(a1)})
                end

                function u7.componentDidMount(a1) -- Line: 207; upvalues: u6 (upval), findInstance (val)
                    u6.unstable_yieldValue({"componentDidMount", findInstance(a1)})
                end

                function u7.UNSAFE_componentWillUpdate(a1) -- Line: 213; upvalues: u6 (upval), findInstance (val)
                    u6.unstable_yieldValue({"componentWillUpdate", findInstance(a1)})
                end

                function u7.componentDidUpdate(a1) -- Line: 219; upvalues: u6 (upval), findInstance (val)
                    u6.unstable_yieldValue({"componentDidUpdate", findInstance(a1)})
                end

                function u7.componentWillUnmount(a1) -- Line: 225; upvalues: u6 (upval), findInstance (val)
                    u6.unstable_yieldValue({"componentWillUnmount", findInstance(a1)})
                end

                function u7.render(a1) -- Line: 231; upvalues: u6 (upval), u4 (upval), span (upval), div (upval)
                    u6.unstable_yieldValue("render")
                    return function() -- Line: 233; upvalues: a1 (val), u4 (upval), span (upval), div (upval)
                        if a1.props.step < 2 then
                            return u4.createElement(
                                span,
                                {
                                    ref = function(a1_2) -- Line: 236; upvalues: a1 (upval)
                                        a1.span = a1_2
                                        return a1_2
                                    end,
                                }
                            )
                        end

                        if a1.props.step == 2 then
                            return u4.createElement(
                                div,
                                {
                                    ref = function(a1_2) -- Line: 243; upvalues: a1 (upval)
                                        a1.div = a1_2
                                        return a1_2
                                    end,
                                }
                            )
                        end

                        if a1.props.step == 3 then
                            return nil
                        end

                        if a1.props.step == 4 then
                            return u4.createElement(
                                div,
                                {
                                    ref = function(a1_2) -- Line: 252; upvalues: a1 (upval)
                                        a1.span = a1_2
                                        return a1_2
                                    end,
                                }
                            )
                        end

                        return nil
                    end
                end

                local function Sibling() -- Line: 263; upvalues: u6 (upval), u4 (upval), span (upval)
                    u6.unstable_yieldValue("render sibling")
                    return u4.createElement(span)
                end

                local function Foo(a1) -- Line: 269; upvalues: u4 (upval), u7 (val), Sibling (val)
                    return {
                        u4.createElement(
                            u7,
                            {key = "a", step = a1.step}
                        ),
                        u4.createElement(
                            Sibling,
                            {key = "b"}
                        ),
                    }
                end

                u5.render(
                    u4.createElement(
                        Foo,
                        {step = 0}
                    )
                )

                ;(expect(u6)).toFlushAndYieldThrough({{"componentWillMount", nil}, "render", "render sibling"})
                expect(u0).toBeDefined()
                expect(findInstance(u0)).toBe(nil)

                ;(expect(function() -- Line: 296; upvalues: expect (upval), u6 (upval)
                    return (expect(u6)).toFlushAndYield({{"componentDidMount", {type = "span", hidden = false, children = {}}}})
                end)).toErrorDev(
                    {
                        "Using UNSAFE_componentWillMount in strict mode is not recommended",
                        "Using UNSAFE_componentWillUpdate in strict mode is not recommended",
                    },
                    {withoutStack = true}
                )

                local span_2 = u0.span
                expect(span_2).toBeDefined()
                expect(findInstance(u0)).toBe(span_2)

                u5.render(
                    u4.createElement(
                        Foo,
                        {step = 1}
                    )
                )

                ;(expect(u6)).toFlushAndYield({
                    {"componentWillUpdate", span_2},
                    "render",
                    "render sibling",
                    {"componentDidUpdate", span_2},
                })

                expect(u5.findInstance(u0)).toBe(span_2)

                u5.render(
                    u4.createElement(
                        Foo,
                        {step = 2}
                    )
                )

                ;(expect(u6)).toFlushAndYieldThrough({{"componentWillUpdate", span_2}, "render", "render sibling"})
                expect(u5.findInstance(u0)).toBe(span_2)
                ;(expect(u6)).toFlushAndYield({{"componentDidUpdate", div()}})

                local div_2 = u0.div
                expect(div_2).toBeDefined()
                expect(span_2).never.toBe(div_2)
                expect(u5.findInstance(u0)).toBe(div_2)

                u5.render(
                    u4.createElement(
                        Foo,
                        {step = 3}
                    )
                )

                ;(expect(u6)).toFlushAndYieldThrough({{"componentWillUpdate", div_2}, "render", "render sibling"})
                expect(u5.findInstance(u0)).toBe(div_2)
                ;(expect(u6)).toFlushAndYield({{"componentDidUpdate", nil}})
                expect(u5.findInstance(u0)).toBe(nil)

                u5.render(
                    u4.createElement(
                        Foo,
                        {step = 4}
                    )
                )

                ;(expect(u6)).toFlushAndYield({
                    {"componentWillUpdate", nil},
                    "render",
                    "render sibling",
                    {"componentDidUpdate", div()},
                })

                u5.render({})
                ;(expect(u6)).toFlushAndYield({{"componentWillUnmount", div_2}})
            end
        )
    end
)