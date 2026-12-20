-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["forwardRef.spec"]
-- Decompile time: 48.68 ms

local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local Object = require(Parent.LuauPolyfill).Object
local v1 = require(Parent.Dev.JestGlobals)
local expect = v1.expect
local jest = v1.jest
local beforeEach = v1.beforeEach
local describe = v1.describe
local it = v1.it
local xit = v1.xit
local u22 = nil
local u23 = nil
local u24 = nil

describe(
    "forwardRef",
    function()
        -- Line: 36
        -- upvalues: beforeEach (val), jest (val), u22 (ref), Parent (val), u23 (ref), u24 (ref), it (val), Object (val)
        -- upvalues: expect (val), xit (val), ReactGlobals (val)
        beforeEach(function()
            -- Line: 37
            -- upvalues: jest (upval), u22 (upval), Parent (upval), u23 (upval), u24 (upval)
            jest.resetModules()

            u22 = require(Parent.React)
            u23 = require(Parent.Dev.ReactNoopRenderer)
            u24 = require(Parent.Dev.Scheduler)
        end)

        it(
            "should update refs when switching between children",
            function() -- Line: 46; upvalues: u22 (upval), Object (upval), u23 (upval), expect (upval), u24 (upval)
                local function FunctionComponent(a1) -- Line: 47; upvalues: u22 (upval)
                    local forwardedRef = a1.forwardedRef
                    local v1 = nil
                    local v2 = nil

                    if not a1.setRefOnDiv then
                        v2 = forwardedRef
                    else
                        v1 = forwardedRef
                    end

                    return u22.createElement(
                        "section",
                        nil,
                        u22.createElement(
                            "div",
                            {ref = v1},
                            u22.createElement(
                                "TextLabel",
                                {Text = "First"}
                            )
                        ),
                        u22.createElement(
                            "span",
                            {ref = v2},
                            u22.createElement(
                                "TextLabel",
                                {Text = "Second"}
                            )
                        )
                    )
                end

                local v1 = u22.forwardRef(function(a1, a2)
                    -- Line: 73
                    -- upvalues: u22 (upval), FunctionComponent (val), Object (upval)
                    return u22.createElement(
                        FunctionComponent,
                        Object.assign(
                            {},
                            a1,
                            {forwardedRef = a2}
                        )
                    )
                end)
                local v2 = u22.createRef()

                u23.render(
                    u22.createElement(
                        v1,
                        {setRefOnDiv = true, ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(v2.current.type).toBe("div")

                u23.render(
                    u22.createElement(
                        v1,
                        {setRefOnDiv = false, ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(v2.current.type).toBe("span")
            end
        )

        it(
            "should support rendering nil",
            function() -- Line: 98; upvalues: u22 (upval), u23 (upval), expect (upval), u24 (upval)
                local v1 = u22.forwardRef(function(a1, a2) -- Line: 99
                    return nil
                end)
                local v2 = u22.createRef()

                u23.render(
                    u22.createElement(
                        v1,
                        {ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(v2.current).toBe(nil)
            end
        )

        it(
            "should support rendering nil for multiple children",
            function() -- Line: 110; upvalues: u22 (upval), u23 (upval), expect (upval), u24 (upval)
                local v1 = u22.forwardRef(function(a1, a2) -- Line: 111
                    return nil
                end)
                local v2 = u22.createRef()

                u23.render(
                    u22.createElement(
                        "div",
                        nil,
                        u22.createElement("div"),
                        u22.createElement(
                            v1,
                            {ref = v2}
                        ),
                        u22.createElement("div")
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(v2.current).toBe(nil)
            end
        )

        xit(
            "should support propTypes and defaultProps",
            function() -- Line: 131
            end
        )

        it(
            "should warn if not provided a callback during creation",
            function() -- Line: 183; upvalues: expect (upval), u22 (upval)
                expect(function() -- Line: 191; upvalues: u22 (upval)
                    u22.forwardRef(nil)
                end).toErrorDev(
                    "forwardRef requires a render function but was given nil.",
                    {withoutStack = true}
                )

                expect(function() -- Line: 198; upvalues: u22 (upval)
                    u22.forwardRef("foo")
                end).toErrorDev(
                    "forwardRef requires a render function but was given string.",
                    {withoutStack = true}
                )
            end
        )

        it(
            "should warn if no render function is provided",
            function() -- Line: 207; upvalues: expect (upval), u22 (upval)
                expect(u22.forwardRef).toErrorDev(
                    "forwardRef requires a render function but was given nil.",
                    {withoutStack = true}
                )
            end
        )

        xit(
            "should warn if the render function provided has propTypes or defaultProps attributes",
            function() -- Line: 219
            end
        )

        it(
            "should not warn if the render function provided does not use any parameter",
            function() -- Line: 249; upvalues: u22 (upval)
                u22.forwardRef(function() -- Line: 251; upvalues: u22 (upval)
                    return u22.createElement(
                        "div",
                        {ref = ""}
                    )
                end)
            end
        )

        it(
            "should warn if the render function provided does not use the forwarded ref parameter",
            function() -- Line: 259; upvalues: u22 (upval), expect (upval)
                local function arityOfOne(a1) -- Line: 260; upvalues: u22 (upval)
                    return u22.createElement("div", a1)
                end

                expect(function() -- Line: 264; upvalues: u22 (upval), arityOfOne (val)
                    u22.forwardRef(arityOfOne)
                end).toErrorDev(
                    "forwardRef render functions accept exactly two parameters: props and ref. Did you forget to use the ref parameter?",
                    {withoutStack = true}
                )
            end
        )

        it(
            "should not warn if the render function provided use exactly two parameters",
            function() -- Line: 276; upvalues: u22 (upval)
                u22.forwardRef(function(a1, a2) -- Line: 277; upvalues: u22 (upval)
                    u22.createElement(
                        "div",
                        {ref = a2}
                    )
                end)
            end
        )

        it(
            "should warn if the render function provided expects to use more than two parameters",
            function() -- Line: 286; upvalues: u22 (upval), expect (upval)
                local function arityOfThree(a1, a2, a3) -- Line: 287; upvalues: u22 (upval)
                    return u22.createElement(
                        "div",
                        {ref = a2}
                    )
                end

                expect(function() -- Line: 291; upvalues: u22 (upval), arityOfThree (val)
                    u22.forwardRef(arityOfThree)
                end).toErrorDev(
                    "forwardRef render functions accept exactly two parameters: props and ref. Any additional parameter will be undefined.",
                    {withoutStack = true}
                )
            end
        )

        xit(
            "should honor a displayName if set on the forwardRef wrapper in warnings",
            function() -- Line: 305
            end
        )

        xit(
            "should honor a displayName in stacks if set on the inner function",
            function() -- Line: 338
            end
        )

        it(
            "should not bailout if forwardRef is not wrapped in memo",
            function()
                -- Line: 365
                -- upvalues: u22 (upval), Object (upval), u23 (upval), expect (upval), u24 (upval), ReactGlobals (upval)
                local function u0(a1) -- Line: 366; upvalues: u22 (upval)
                    return u22.createElement("div", a1)
                end

                local u1 = 0
                local v1 = u22.forwardRef(function(a1, a2)
                    -- Line: 372
                    -- upvalues: u1 (ref), u22 (upval), u0 (val), Object (upval)
                    u1 = u1 + 1
                    return u22.createElement(
                        u0,
                        Object.assign(
                            {},
                            a1,
                            {forwardedRef = a2}
                        )
                    )
                end)
                local v2 = u22.createRef()

                u23.render(
                    u22.createElement(
                        v1,
                        {optional = "foo", ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                u23.render(
                    u22.createElement(
                        v1,
                        {optional = "foo", ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 2 else 4)
            end
        )

        it(
            "should bailout if forwardRef is wrapped in memo",
            function()
                -- Line: 395
                -- upvalues: u22 (upval), Object (upval), u23 (upval), expect (upval), u24 (upval), ReactGlobals (upval)
                local function u0(a1) -- Line: 396; upvalues: u22 (upval)
                    return u22.createElement(
                        "div",
                        {ref = a1.forwardedRef}
                    )
                end

                local u1 = 0
                local v1 = u22.memo(
                    u22.forwardRef(function(a1, a2)
                        -- Line: 402
                        -- upvalues: u1 (ref), u22 (upval), u0 (val), Object (upval)
                        u1 = u1 + 1
                        return u22.createElement(
                            u0,
                            Object.assign(
                                {},
                                a1,
                                {forwardedRef = a2}
                            )
                        )
                    end)
                )
                local v2 = u22.createRef()

                u23.render(
                    u22.createElement(
                        v1,
                        {optional = "foo", ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 1 else 2)
                expect(v2.current.type).toBe("div")

                u23.render(
                    u22.createElement(
                        v1,
                        {optional = "foo", ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 1 else 2)

                local v3 = u22.createRef()
                u23.render(
                    u22.createElement(
                        v1,
                        {optional = "foo", ref = v3}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 2 else 4)
                expect(v2.current).toBe(nil)
                expect(v3.current.type).toBe("div")

                u23.render(
                    u22.createElement(
                        v1,
                        {optional = "bar", ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 3 else 6)
            end
        )

        it(
            "should custom memo comparisons to compose",
            function()
                -- Line: 447
                -- upvalues: u22 (upval), Object (upval), u23 (upval), expect (upval), u24 (upval), ReactGlobals (upval)
                local function u0(a1) -- Line: 448; upvalues: u22 (upval)
                    return u22.createElement(
                        "div",
                        {ref = a1.forwardedRef}
                    )
                end

                local u1 = 0
                local v1 = u22.memo(
                    u22.forwardRef(function(a1, a2)
                        -- Line: 455
                        -- upvalues: u1 (ref), u22 (upval), u0 (val), Object (upval)
                        -- types: a1: table
                        u1 = u1 + 1
                        return u22.createElement(
                            u0,
                            Object.assign(
                                {},
                                a1,
                                {forwardedRef = a2}
                            )
                        )
                    end),
                    function(a1, a2) -- Line: 463; types: a1: table, a2: table
                        local v1 = false

                        if a1.a == a2.a then
                            v1 = a1.b == a2.b
                        end

                        return v1
                    end
                )
                local v2 = u22.createRef()

                u23.render(
                    u22.createElement(
                        v1,
                        {a = 0, b = 0, c = 1, ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 1 else 2)
                expect(v2.current.type).toBe("div")

                u23.render(
                    u22.createElement(
                        v1,
                        {a = 0, b = 1, c = 1, ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 2 else 4)

                u23.render(
                    u22.createElement(
                        v1,
                        {a = 0, b = 1, c = 2, ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 2 else 4)

                local v3 = u22.memo(
                    v1,
                    function(a1, a2) -- Line: 503; types: a1: table, a2: table
                        local v1 = false

                        if a1.a == a2.a then
                            v1 = a1.c == a2.c
                        end

                        return v1
                    end
                )
                u23.render(
                    u22.createElement(
                        v3,
                        {a = 0, b = 0, c = 0, ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 3 else 6)

                u23.render(
                    u22.createElement(
                        v3,
                        {a = 0, b = 1, c = 0, ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 3 else 6)

                u23.render(
                    u22.createElement(
                        v3,
                        {a = 2, b = 2, c = 2, ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 4 else 8)

                u23.render(
                    u22.createElement(
                        v3,
                        {a = 2, b = 2, c = 3, ref = v2}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 4 else 8)

                v1 = u22.createRef()
                u23.render(
                    u22.createElement(
                        v3,
                        {a = 2, b = 2, c = 3, ref = v1}
                    )
                )

                expect(u24).toFlushWithoutYielding()
                expect(u1).toBe(if not ReactGlobals.__DEV__ then 5 else 10)
                expect(v2.current).toBe(nil)
                expect(v1.current.type).toBe("div")
            end
        )

        it(
            "warns on forwardRef(memo(...))",
            function() -- Line: 548; upvalues: expect (upval), u22 (upval)
                (expect(function() -- Line: 549; upvalues: u22 (upval)
                    u22.forwardRef(
                        u22.memo(function(a1, a2) -- Line: 551
                            return nil
                        end)
                    )
                end)).toErrorDev(
                    {
                        "Warning: forwardRef requires a render function but received a `memo` component. Instead of forwardRef(memo(...)), use memo(forwardRef(...)).",
                    },
                    {withoutStack = true}
                )
            end
        )

        it(
            "allows new fields to be assigned on it",
            function() -- Line: 564; upvalues: u22 (upval), expect (upval)
                local v1 = u22.forwardRef(function(a1, a2) -- Line: 565
                    return nil
                end)
                v1.SomeEnum = {ValueA = 1, ValueB = 2}

                expect(v1.SomeEnum).never.toBeNil()
                expect(v1.SomeEnum.ValueA).toBe(1)
                expect(v1.SomeEnum.ValueB).toBe(2)
            end
        )
    end
)