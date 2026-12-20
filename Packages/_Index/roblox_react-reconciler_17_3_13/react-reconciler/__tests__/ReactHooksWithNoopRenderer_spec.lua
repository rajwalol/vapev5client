-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactHooksWithNoopRenderer.spec"]
-- Decompile time: 490.84 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local LuauPolyfill = require(Parent.LuauPolyfill)
local clearTimeout = LuauPolyfill.clearTimeout
local setTimeout = LuauPolyfill.setTimeout
local Array = LuauPolyfill.Array
local u12 = nil
local u13 = nil
local u14 = nil
local u15 = nil
local u16 = nil
local u17 = nil
local u18 = nil
local u19 = nil
local u20 = nil
local u21 = nil
local u22 = nil
local u23 = nil
local u24 = nil
local u25 = nil
local u26 = nil
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local xit = JestGlobals.xit

beforeEach(function()
    -- Line: 55
    -- upvalues: jest (val), u5 (ref), Parent (val), LuauPolyfill (ref), clearTimeout (ref), setTimeout (ref), u4 (ref)
    -- upvalues: u12 (ref), u13 (ref), u15 (ref), u16 (ref), u17 (ref), u18 (ref), u19 (ref), u20 (ref), u21 (ref)
    -- upvalues: u22 (ref), u23 (ref), u24 (ref), u25 (ref), u14 (ref), u26 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    u5 = require(Parent.Promise)
    LuauPolyfill = require(Parent.LuauPolyfill)
    clearTimeout = LuauPolyfill.clearTimeout
    setTimeout = LuauPolyfill.setTimeout
    u4 = require(Parent.React)
    u12 = require(Parent.Dev.ReactNoopRenderer)
    u13 = require(Parent.Scheduler)
    u15 = u4.useState
    u16 = u4.useReducer
    u17 = u4.useEffect
    u18 = u4.useLayoutEffect
    u19 = u4.useCallback
    u20 = u4.useMemo
    u21 = u4.useRef
    u22 = u4.useBinding
    u23 = u4.useImperativeHandle
    u24 = u4.forwardRef
    u25 = u4.memo
    u14 = u4.Suspense
    u26 = u12.act
end)

local function span(a1) -- Line: 133
    return {type = "span", hidden = false, children = {}, prop = a1}
end

local function Text(a1) -- Line: 137; upvalues: u13 (ref), u4 (ref)
    u13.unstable_yieldValue(a1.text)
    return u4.createElement(
        "span",
        {prop = a1.text}
    )
end

it(
    "resumes after an interruption",
    function()
        -- Line: 179
        -- upvalues: u15 (ref), u23 (ref), u4 (ref), Text (val), u24 (ref), u12 (ref), expect (val), u13 (ref)
        local u3 = u24(function(a1, a2)
            -- Line: 180
            -- upvalues: u15 (upval), u23 (upval), u4 (upval), Text (upval)
            -- types: a1: table
            local v1, u5 = u15(0)
            u23(
                a2,
                function() -- Line: 182; upvalues: u5 (val)
                    return {updateCount = u5}
                end
            )

            return u4.createElement(
                Text,
                {text = (tostring(a1.label)) .. ": " .. v1}
            )
        end)
        local u7 = u4.createRef()

        u12.render(
            u4.createElement(
                u3,
                {label = "Count", ref = u7}
            )
        )

        ;(expect(u13)).toFlushAndYield({"Count: 0"})
        ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})

        u12.batchedUpdates(function() -- Line: 200; upvalues: u7 (val)
            u7.current.updateCount(1)

            u7.current.updateCount(function(a1) -- Line: 202; types: a1: number
                return a1 + 10
            end)
        end)

        ;(expect(u13)).toFlushAndYieldThrough({"Count: 11"})
        ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})

        u12.flushSync(function() -- Line: 212; upvalues: u12 (upval), u4 (upval), u3 (val)
            u12.render(
                u4.createElement(
                    u3,
                    {label = "Total"}
                )
            )
        end)

        ;(expect(u13)).toHaveYielded({"Total: 0"})
        ;(expect(u13)).toFlushAndYield({"Total: 11"})
        ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Total: 11", children = {}}})
    end
)

it(
    "throws inside class components",
    function() -- Line: 222; upvalues: u4 (ref), u15 (ref), Text (val), u12 (ref), expect (val), u13 (ref)
        local v1 = u4.Component:extend("BadCounter")

        function v1.render(a1) -- Line: 224; upvalues: u15 (upval), u4 (upval), Text (upval)
            return u4.createElement(
                Text,
                {text = a1.props.label + ": " .. (u15(0))}
            )
        end

        u12.render(u4.createElement(v1))
        expect(u13).toFlushAndThrow("Invalid hook call. Hooks can only be called inside of the body of a function component. This could happen for one of the following reasons:\n1. You might have mismatching versions of React and the renderer (such as React DOM)\n2. You might be breaking the Rules of Hooks\n3. You might have more than one copy of React in the same app\nSee https://reactjs.org/link/invalid-hook-call for tips about how to debug and fix this problem.")

        u12.render(
            u4.createElement(
                function(a1, a2) -- Line: 240; upvalues: u15 (upval), u4 (upval), Text (upval)
                    return u4.createElement(
                        Text,
                        {text = u15(a1.initialCount)}
                    )
                end,
                {initialCount = 10}
            )
        )

        ;(expect(u13)).toFlushAndYield({10})
    end
)

it(
    "throws when called outside the render phase",
    function() -- Line: 287; upvalues: expect (val), u15 (ref)
        expect(function() -- Line: 288; upvalues: expect (upval), u15 (upval)
            expect(function() -- Line: 289; upvalues: u15 (upval)
                u15(0)
            end).toThrow("attempt to index nil with 'useState'")
        end).toErrorDev(
            "Invalid hook call. Hooks can only be called inside of the body of a function component. This could happen for one of the following reasons:\n1. You might have mismatching versions of React and the renderer (such as React DOM)\n2. You might be breaking the Rules of Hooks\n3. You might have more than one copy of React in the same app\nSee https://reactjs.org/link/invalid-hook-call for tips about how to debug and fix this problem.",
            {withoutStack = true}
        )
    end
)

describe(
    "useState",
    function()
        -- Line: 306
        -- upvalues: it (val), u15 (ref), u23 (ref), u4 (ref), Text (val), u24 (ref), u12 (ref), expect (val), u13 (ref)
        -- upvalues: u26 (ref), u25 (ref)
        it(
            "simple mount and update",
            function()
                -- Line: 307
                -- upvalues: u15 (upval), u23 (upval), u4 (upval), Text (upval), u24 (upval), u12 (upval)
                -- upvalues: expect (upval), u13 (upval), u26 (upval)
                local v1 = u24(function(a1, a2)
                    -- Line: 308
                    -- upvalues: u15 (upval), u23 (upval), u4 (upval), Text (upval)
                    local v1, u5 = u15(0)
                    u23(
                        a2,
                        function() -- Line: 310; upvalues: u5 (val)
                            return {updateCount = u5}
                        end
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. v1}
                    )
                end)
                local u7 = u4.createRef()

                u12.render(
                    u4.createElement(
                        v1,
                        {ref = u7}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Count: 0"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})

                u26(function() -- Line: 322; upvalues: u7 (val)
                    return u7.current.updateCount(1)
                end)

                ;(expect(u13)).toHaveYielded({"Count: 1"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})

                u26(function() -- Line: 328; upvalues: u7 (val)
                    return u7.current.updateCount(function(a1) -- Line: 330; types: a1: number
                        return a1 + 10
                    end)
                end)

                ;(expect(u13)).toHaveYielded({"Count: 11"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 11", children = {}}})
            end
        )

        it(
            "lazy state initializer",
            function()
                -- Line: 338
                -- upvalues: u15 (upval), u13 (upval), u23 (upval), u4 (upval), Text (upval), u24 (upval), u12 (upval)
                -- upvalues: expect (upval), u26 (upval)
                local v1 = u24(function(a1, a2)
                    -- Line: 339
                    -- upvalues: u15 (upval), u13 (upval), u23 (upval), u4 (upval), Text (upval)
                    local v1, u5 = u15(function() -- Line: 340; upvalues: u13 (upval), a1 (val)
                        u13.unstable_yieldValue("getInitialState")
                        return a1.initialState
                    end)
                    u23(
                        a2,
                        function() -- Line: 344; upvalues: u5 (val)
                            return {updateCount = u5}
                        end
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. v1}
                    )
                end)
                local u7 = u4.createRef()

                u12.render(
                    u4.createElement(
                        v1,
                        {initialState = "42", ref = u7}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"getInitialState", "Count: 42"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 42", children = {}}})

                u26(function() -- Line: 358; upvalues: u7 (val)
                    return u7.current.updateCount(7)
                end)

                ;(expect(u13)).toHaveYielded({"Count: 7"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 7", children = {}}})
            end
        )

        it(
            "multiple states",
            function()
                -- Line: 365
                -- upvalues: u15 (upval), u23 (upval), u4 (upval), Text (upval), u24 (upval), u12 (upval)
                -- upvalues: expect (upval), u13 (upval), u26 (upval)
                local v1 = u24(function(a1, a2)
                    -- Line: 366
                    -- upvalues: u15 (upval), u23 (upval), u4 (upval), Text (upval)
                    local v1, u5 = u15(0)
                    local Count_2, Count = u15("Count")

                    u23(
                        a2,
                        function() -- Line: 369; upvalues: u5 (val), Count (val)
                            return {updateCount = u5, updateLabel = Count}
                        end
                    )

                    return u4.createElement(
                        Text,
                        {text = Count_2 .. ": " .. v1}
                    )
                end)
                local u7 = u4.createRef()

                u12.render(
                    u4.createElement(
                        v1,
                        {ref = u7}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Count: 0"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})

                u26(function() -- Line: 384; upvalues: u7 (val)
                    return u7.current.updateCount(7)
                end)

                ;(expect(u13)).toHaveYielded({"Count: 7"})

                u26(function() -- Line: 389; upvalues: u7 (val)
                    return u7.current.updateLabel("Total")
                end)

                ;(expect(u13)).toHaveYielded({"Total: 7"})
            end
        )

        it(
            "returns the same updater function every time",
            function()
                -- Line: 395
                -- upvalues: u15 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval), u13 (upval)
                -- upvalues: u26 (upval)
                local u0 = nil
                u12.render(
                    u4.createElement(function()
                        -- Line: 397
                        -- upvalues: u15 (upval), u0 (ref), u4 (upval), Text (upval)
                        local v1, v2 = u15(0)
                        u0 = v2

                        return u4.createElement(
                            Text,
                            {text = "Count: " .. v1}
                        )
                    end)
                )

                ;(expect(u13)).toFlushAndYield({"Count: 0"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})

                local u26_2 = u0
                u26(function() -- Line: 408; upvalues: u26_2 (val)
                    return u26_2(1)
                end)

                ;(expect(u13)).toHaveYielded({"Count: 1"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})

                local v1 = u0
                u26(function() -- Line: 416; upvalues: u26_2 (val)
                    return u26_2(function(a1) -- Line: 417
                        return a1 + 10
                    end)
                end)

                ;(expect(u13)).toHaveYielded({"Count: 11"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 11", children = {}}})
                expect(u26_2).toEqual(v1)
            end
        )

        it(
            "does not warn on set after unmount",
            function()
                -- Line: 427
                -- upvalues: u15 (upval), u12 (upval), u4 (upval), expect (upval), u13 (upval), u26 (upval)
                local u0 = nil
                local u1 = nil

                u12.render(
                    u4.createElement(function(a1, a2) -- Line: 429; upvalues: u0 (ref), u1 (ref), u15 (upval)
                        local v1, v2 = u15(0)
                        u0 = v1
                        u1 = v2

                        return nil
                    end)
                )

                expect(u13).toFlushWithoutYielding()
                u12.render(nil)
                expect(u13).toFlushWithoutYielding()

                u26(function() -- Line: 438; upvalues: u1 (ref)
                    u1(1)
                end)
            end
        )

        it(
            "works with memo",
            function()
                -- Line: 443
                -- upvalues: u15 (upval), u4 (upval), Text (upval), u25 (upval), u12 (upval), expect (upval)
                -- upvalues: u13 (upval), u26 (upval)
                local u0 = nil
                local u1 = nil
                local v1 = u25(function()
                    -- Line: 445
                    -- upvalues: u0 (ref), u1 (ref), u15 (upval), u4 (upval), Text (upval)
                    local v1, v2 = u15(0)
                    u1 = v2

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. v1}
                    )
                end)

                u12.render(u4.createElement(v1))
                ;(expect(u13)).toFlushAndYield({"Count: 0"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                u12.render(u4.createElement(v1))
                expect(u13).toFlushAndYield({})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})

                u26(function() -- Line: 460; upvalues: u1 (ref)
                    return u1(1)
                end)

                ;(expect(u13)).toHaveYielded({"Count: 1"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
            end
        )
    end
)

describe(
    "updates during the render phase",
    function()
        -- Line: 468
        -- upvalues: it (val), u15 (ref), u4 (ref), Text (val), u12 (ref), expect (val), u13 (ref), u16 (ref), u23 (ref)
        -- upvalues: u24 (ref), u14 (ref), u5 (ref), u26 (ref)
        it(
            "restarts the render function and applies the new updates on top",
            function()
                -- Line: 469
                -- upvalues: u15 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval), u13 (upval)
                local function ScrollView(a1) -- Line: 470; upvalues: u15 (upval), u4 (upval), Text (upval)
                    local row = a1.row
                    local v1, v2 = u15(false)
                    local v3, v4 = u15(nil)

                    if v3 ~= row then
                        local v5 = false

                        if v3 ~= nil then
                            v5 = v3 < row
                        end

                        v2(v5)
                        v4(row)
                    end

                    return u4.createElement(
                        Text,
                        {text = string.format("Scrolling down: %s", (tostring(v1)))}
                    )
                end

                u12.render(
                    u4.createElement(
                        ScrollView,
                        {row = 1}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Scrolling down: false"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Scrolling down: false", children = {}}})

                u12.render(
                    u4.createElement(
                        ScrollView,
                        {row = 5}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Scrolling down: true"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Scrolling down: true", children = {}}})

                u12.render(
                    u4.createElement(
                        ScrollView,
                        {row = 5}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Scrolling down: true"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Scrolling down: true", children = {}}})

                u12.render(
                    u4.createElement(
                        ScrollView,
                        {row = 10}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Scrolling down: true"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Scrolling down: true", children = {}}})

                u12.render(
                    u4.createElement(
                        ScrollView,
                        {row = 2}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Scrolling down: false"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Scrolling down: false", children = {}}})

                u12.render(
                    u4.createElement(
                        ScrollView,
                        {row = 2}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Scrolling down: false"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Scrolling down: false", children = {}}})
            end
        )

        it(
            "keeps restarting until there are no more new updates",
            function()
                -- Line: 582
                -- upvalues: u15 (upval), u13 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval)
                u12.render(
                    u4.createElement(function()
                        -- Line: 583
                        -- upvalues: u15 (upval), u13 (upval), u4 (upval), Text (upval)
                        local v1, v2 = u15(0)

                        if v1 < 3 then
                            v2(v1 + 1)
                        end

                        u13.unstable_yieldValue("Render: " .. v1)

                        return u4.createElement(
                            Text,
                            {text = v1}
                        )
                    end)
                )

                ;(expect(u13)).toFlushAndYield({"Render: 0", "Render: 1", "Render: 2", "Render: 3", 3})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = 3, children = {}}})
            end
        )

        it(
            "updates multiple times within same render function",
            function()
                -- Line: 603
                -- upvalues: u15 (upval), u13 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval)
                u12.render(
                    u4.createElement(function()
                        -- Line: 604
                        -- upvalues: u15 (upval), u13 (upval), u4 (upval), Text (upval)
                        local v1, v2 = u15(0)

                        if v1 < 12 then
                            v2(function(a1) -- Line: 607
                                return a1 + 1
                            end)

                            v2(function(a1) -- Line: 610
                                return a1 + 1
                            end)

                            v2(function(a1) -- Line: 613
                                return a1 + 1
                            end)
                        end

                        u13.unstable_yieldValue("Render: " .. v1)

                        return u4.createElement(
                            Text,
                            {text = v1}
                        )
                    end)
                )

                ;(expect(u13)).toFlushAndYield({"Render: 0", "Render: 3", "Render: 6", "Render: 9", "Render: 12", 12})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = 12, children = {}}})
            end
        )

        it(
            "throws after too many iterations",
            function()
                -- Line: 634
                -- upvalues: u15 (upval), u13 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval)
                u12.render(
                    u4.createElement(function()
                        -- Line: 635
                        -- upvalues: u15 (upval), u13 (upval), u4 (upval), Text (upval)
                        local v1, v2 = u15(0)
                        v2(v1 + 1)
                        u13.unstable_yieldValue("Render: " .. v1)

                        return u4.createElement(
                            Text,
                            {text = v1}
                        )
                    end)
                )

                expect(u13).toFlushAndThrow("Too many re-renders. React limits the number of renders to prevent an infinite loop.")
            end
        )

        it(
            "works with useReducer",
            function()
                -- Line: 648
                -- upvalues: u16 (upval), u13 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval)
                local function reducer(a1, a2) -- Line: 649; types: a1: number
                    local v1 = a1

                    if a2 == "increment" then
                        v1 = a1 + 1
                    end

                    return v1
                end

                u12.render(
                    u4.createElement(function(a1)
                        -- Line: 656
                        -- upvalues: u16 (upval), reducer (val), u13 (upval), u4 (upval), Text (upval)
                        local v1, v2 = u16(reducer, 0)

                        if v1 < 3 then
                            v2("increment")
                        end

                        u13.unstable_yieldValue("Render: " .. v1)

                        return u4.createElement(
                            Text,
                            {text = v1}
                        )
                    end)
                )

                ;(expect(u13)).toFlushAndYield({"Render: 0", "Render: 1", "Render: 2", "Render: 3", 3})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = 3, children = {}}})
            end
        )

        it(
            "uses reducer passed at time of render, not time of dispatch",
            function()
                -- Line: 676
                -- upvalues: u15 (upval), u16 (upval), u23 (upval), u13 (upval), u4 (upval), Text (upval), u24 (upval)
                -- upvalues: u12 (upval), expect (upval)
                local function reducerA(a1, a2) -- Line: 680; types: a1: number
                    if a2 == "increment" then
                        return a1 + 1
                    end

                    if a2 == "reset" then
                        return 0
                    end

                    return 0
                end

                local function reducerB(a1, a2) -- Line: 690; types: a1: number
                    if a2 == "increment" then
                        return a1 + 10
                    end

                    if a2 == "reset" then
                        return 0
                    end

                    return 0
                end

                local v1 = u24(function(a1, a2)
                    -- Line: 700
                    -- upvalues: u15 (upval), reducerA (val), u16 (upval), u23 (upval), reducerB (val), u13 (upval)
                    -- upvalues: u4 (upval), Text (upval)
                    local v1, v2 = u15(function() -- Line: 701; upvalues: reducerA (upval)
                        return reducerA
                    end)
                    local v3, u10 = u16(v1, 0)

                    u23(
                        a2,
                        function() -- Line: 705; upvalues: u10 (val)
                            return {dispatch = u10}
                        end
                    )

                    if v3 < 20 then
                        u10("increment")

                        if v1 ~= reducerA then
                            v2(function() -- Line: 716; upvalues: reducerA (upval)
                                return reducerA
                            end)
                        else
                            v2(function() -- Line: 712; upvalues: reducerB (upval)
                                return reducerB
                            end)
                        end
                    end

                    u13.unstable_yieldValue("Render: " .. v3)

                    return u4.createElement(
                        Text,
                        {text = v3}
                    )
                end)
                local u9 = u4.createRef()

                u12.render(
                    u4.createElement(
                        v1,
                        {ref = u9}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Render: 0", "Render: 10", "Render: 11", "Render: 21", 21})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = 21, children = {}}})

                u12.act(function() -- Line: 742; upvalues: u9 (val)
                    u9.current.dispatch("reset")
                end)

                u12.render(
                    u4.createElement(
                        v1,
                        {ref = u9}
                    )
                )

                ;(expect(u13)).toHaveYielded({"Render: 0", "Render: 1", "Render: 11", "Render: 12", "Render: 22", 22})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = 22, children = {}}})
            end
        )

        it(
            "discards render phase updates if something suspends",
            function()
                -- Line: 756
                -- upvalues: u4 (upval), u14 (upval), u15 (upval), u13 (upval), Text (upval), u12 (upval)
                -- upvalues: expect (upval)
                local u0 = {}

                function u0.andThen() -- Line: 757
                end

                local Bar = nil

                local function Foo(a1) -- Line: 760; upvalues: u4 (upval), u14 (upval), Bar (ref)
                    return u4.createElement(
                        u14,
                        {fallback = "Loading..."},
                        u4.createElement(
                            Bar,
                            {signal = a1.signal}
                        )
                    )
                end

                function Bar(a1) -- Line: 769; upvalues: u15 (upval), u13 (upval), u0 (val), u4 (upval), Text (upval)
                    local signal = a1.signal
                    local v1, v2 = u15(0)
                    local v3, v4 = u15(true)

                    if v3 ~= signal then
                        v2(function(a1) -- Line: 776
                            return a1 + 1
                        end)

                        v4(signal)

                        if v1 == 0 then
                            u13.unstable_yieldValue("Suspend!")
                            error(u0)
                        end
                    end

                    return u4.createElement(
                        Text,
                        {text = v1}
                    )
                end

                local v1 = u12.createRoot()

                v1.render(
                    u4.createElement(
                        Foo,
                        {signal = true}
                    )
                )

                ;(expect(u13)).toFlushAndYield({0})

                expect(v1).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 0}
                    )
                )

                v1.render(
                    u4.createElement(
                        Foo,
                        {signal = false}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Suspend!"})

                expect(v1).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = 0}
                    )
                )

                v1.render(
                    u4.createElement(
                        Foo,
                        {signal = false}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Suspend!"})
            end
        )

        it(
            "discards render phase updates if something suspends, but not other updates in the same component",
            function()
                -- Line: 807
                -- upvalues: u4 (upval), u14 (upval), u15 (upval), u13 (upval), Text (upval), u12 (upval)
                -- upvalues: expect (upval), u5 (upval)
                local u0 = {}

                function u0.andThen() -- Line: 808
                end

                local Bar = nil

                local function Foo(a1) -- Line: 811; upvalues: u4 (upval), u14 (upval), Bar (ref)
                    return u4.createElement(
                        u14,
                        {fallback = "Loading..."},
                        u4.createElement(
                            Bar,
                            {signal = a1.signal}
                        )
                    )
                end

                local u4_2 = nil

                function Bar(a1)
                    -- Line: 822
                    -- upvalues: u15 (upval), u13 (upval), u0 (val), u4_2 (ref), u4 (upval), Text (upval)
                    local signal = a1.signal
                    local v1, v2 = u15(0)

                    if v1 == 1 then
                        u13.unstable_yieldValue("Suspend!")
                        error(u0)
                    end

                    local v3, v4 = u15(true)

                    if v3 ~= signal then
                        v2(function(a1) -- Line: 837
                            return a1 + 1
                        end)

                        v4(signal)
                    end

                    local A, A_2 = u15("A")
                    u4_2 = A_2

                    return u4.createElement(
                        Text,
                        {text = A .. ":" .. tostring(v1)}
                    )
                end

                local u8 = u12.createRoot()

                u8.render(
                    u4.createElement(
                        Foo,
                        {signal = true}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"A:0"})

                expect(u8).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = "A:0"}
                    )
                )

                u12.act(function()
                    -- Line: 860
                    -- upvalues: u8 (val), u4 (upval), Foo (val), u4_2 (ref), expect (upval), u13 (upval), u5 (upval)
                    u8.render(
                        u4.createElement(
                            Foo,
                            {signal = false}
                        )
                    )

                    u4_2("B")
                    ;(expect(u13)).toFlushAndYield({"Suspend!"})

                    expect(u8).toMatchRenderedOutput(
                        u4.createElement(
                            "span",
                            {prop = "A:0"}
                        )
                    )

                    u8.render(
                        u4.createElement(
                            Foo,
                            {signal = false}
                        )
                    )

                    ;(expect(u13)).toFlushAndYield({"Suspend!"})

                    u8.render(
                        u4.createElement(
                            Foo,
                            {signal = true}
                        )
                    )

                    ;(expect(u13)).toFlushAndYield({"B:0"})

                    expect(u8).toMatchRenderedOutput(
                        u4.createElement(
                            "span",
                            {prop = "B:0"}
                        )
                    )

                    return u5.resolve()
                end)
            end
        )

        it(
            "regression: render phase updates cause lower pri work to be dropped",
            function()
                -- Line: 885
                -- upvalues: u15 (upval), u4 (upval), Text (upval), u12 (upval), u26 (upval), expect (upval)
                -- upvalues: u13 (upval)
                local u0 = nil

                local function ScrollView() -- Line: 887; upvalues: u15 (upval), u0 (ref), u4 (upval), Text (upval)
                    local v1, v2 = u15(10)
                    u0 = v2
                    local Up, Up_2 = u15("Up")
                    local v3, v4 = u15(nil)

                    if v3 ~= v1 then
                        v2 = "Up"

                        if v3 ~= nil and v3 < v1 then
                            v2 = "Down"
                        end

                        Up_2(v2)
                        v4(v1)
                    end

                    return u4.createElement(
                        Text,
                        {text = Up}
                    )
                end

                local u4_2 = u12.createRoot()

                u26(function() -- Line: 910; upvalues: u4_2 (val), u4 (upval), ScrollView (val)
                    u4_2.render(
                        u4.createElement(
                            ScrollView,
                            {row = 10}
                        )
                    )
                end)

                ;(expect(u13)).toHaveYielded({"Up"})

                expect(u4_2).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = "Up"}
                    )
                )

                u26(function() -- Line: 918; upvalues: u12 (upval), u0 (ref)
                    u12.discreteUpdates(function() -- Line: 919; upvalues: u0 (upval)
                        u0(5)
                    end)

                    u0(20)
                end)

                ;(expect(u13)).toHaveYielded({"Up", "Down"})

                expect(u4_2).toMatchRenderedOutput(
                    u4.createElement(
                        "span",
                        {prop = "Down"}
                    )
                )
            end
        )
    end
)

describe(
    "useReducer",
    function()
        -- Line: 955
        -- upvalues: it (val), u16 (ref), u23 (ref), u4 (ref), Text (val), u24 (ref), u12 (ref), expect (val), u13 (ref)
        -- upvalues: u26 (ref)
        it(
            "simple mount and update",
            function()
                -- Line: 956
                -- upvalues: u16 (upval), u23 (upval), u4 (upval), Text (upval), u24 (upval), u12 (upval)
                -- upvalues: expect (upval), u13 (upval), u26 (upval)
                local function reducer_(a1, a2) -- Line: 961; types: a1: number
                    if a2 == "INCREMENT" then
                        return a1 + 1
                    end

                    if a2 == "DECREMENT" then
                        return a1 - 1
                    end

                    return a1
                end

                local v1 = u24(function(a1, a2)
                    -- Line: 971
                    -- upvalues: u16 (upval), reducer_ (val), u23 (upval), u4 (upval), Text (upval)
                    local v1, u6 = u16(reducer_, 0)
                    u23(
                        a2,
                        function() -- Line: 973; upvalues: u6 (val)
                            return {dispatch = u6}
                        end
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. v1}
                    )
                end)
                local u8 = u4.createRef()

                u12.render(
                    u4.createElement(
                        v1,
                        {ref = u8}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Count: 0"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})

                u26(function() -- Line: 989; upvalues: u8 (val)
                    return u8.current.dispatch("INCREMENT")
                end)

                ;(expect(u13)).toHaveYielded({"Count: 1"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})

                u26(function() -- Line: 994; upvalues: u8 (val)
                    u8.current.dispatch("DECREMENT")
                    u8.current.dispatch("DECREMENT")
                    u8.current.dispatch("DECREMENT")
                end)

                ;(expect(u13)).toHaveYielded({"Count: -2"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: -2", children = {}}})
            end
        )

        it(
            "lazy init",
            function()
                -- Line: 1004
                -- upvalues: u16 (upval), u13 (upval), u23 (upval), u4 (upval), Text (upval), u24 (upval), u12 (upval)
                -- upvalues: expect (upval), u26 (upval)
                local function reducer_(a1, a2) -- Line: 1009; types: a1: number
                    if a2 == "INCREMENT" then
                        return a1 + 1
                    end

                    if a2 == "DECREMENT" then
                        return a1 - 1
                    end

                    return a1
                end

                local v1 = u24(function(a1, a2)
                    -- Line: 1019
                    -- upvalues: u16 (upval), reducer_ (val), u13 (upval), u23 (upval), u4 (upval), Text (upval)
                    local v1, u7 = u16(
                        reducer_,
                        a1,
                        function(a1) -- Line: 1020; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Init")
                            return a1.initialCount
                        end
                    )
                    u23(
                        a2,
                        function() -- Line: 1024; upvalues: u7 (val)
                            return {dispatch = u7}
                        end
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. v1}
                    )
                end)
                local u8 = u4.createRef()

                u12.render(
                    u4.createElement(
                        v1,
                        {initialCount = 10, ref = u8}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Init", "Count: 10"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 10", children = {}}})

                u26(function() -- Line: 1041; upvalues: u8 (val)
                    return u8.current.dispatch("INCREMENT")
                end)

                ;(expect(u13)).toHaveYielded({"Count: 11"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 11", children = {}}})

                u26(function() -- Line: 1047; upvalues: u8 (val)
                    u8.current.dispatch("DECREMENT")
                    u8.current.dispatch("DECREMENT")
                    u8.current.dispatch("DECREMENT")
                end)

                ;(expect(u13)).toHaveYielded({"Count: 8"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 8", children = {}}})
            end
        )

        it(
            "handles dispatches with mixed priorities",
            function()
                -- Line: 1058
                -- upvalues: u16 (upval), u23 (upval), u4 (upval), Text (upval), u24 (upval), u12 (upval)
                -- upvalues: expect (upval), u13 (upval)
                local function reducer_(a1, a2) -- Line: 1062; types: a1: number
                    if a2 == "INCREMENT" then
                        return a1 + 1
                    end

                    return a1
                end

                local v1 = u24(function(a1, a2)
                    -- Line: 1069
                    -- upvalues: u16 (upval), reducer_ (val), u23 (upval), u4 (upval), Text (upval)
                    local v1, u6 = u16(reducer_, 0)
                    u23(
                        a2,
                        function() -- Line: 1071; upvalues: u6 (val)
                            return {dispatch = u6}
                        end
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. v1}
                    )
                end)
                local u8 = u4.createRef()

                u12.render(
                    u4.createElement(
                        v1,
                        {ref = u8}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Count: 0"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})

                u12.batchedUpdates(function() -- Line: 1092; upvalues: u8 (val)
                    u8.current.dispatch("INCREMENT")
                    u8.current.dispatch("INCREMENT")
                    u8.current.dispatch("INCREMENT")
                end)

                u12.flushSync(function() -- Line: 1097; upvalues: u8 (val)
                    u8.current.dispatch("INCREMENT")
                end)

                ;(expect(u13)).toHaveYielded({"Count: 1"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                ;(expect(u13)).toFlushAndYield({"Count: 4"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 4", children = {}}})
            end
        )
    end
)

describe(
    "useEffect",
    function()
        -- Line: 1115
        -- upvalues: it (val), u17 (ref), u13 (ref), u4 (ref), Text (val), u26 (ref), u12 (ref), expect (val), u18 (ref)
        -- upvalues: u15 (ref), Array (val), u25 (ref)
        it(
            "simple mount and update",
            function()
                -- Line: 1116
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1) -- Line: 1117; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    u17(function() -- Line: 1118; upvalues: u13 (upval), a1 (val)
                        u13.unstable_yieldValue(string.format("Passive effect [%d]", a1.count))
                    end)
                    return u4.createElement(
                        Text,
                        {text = "Count: " .. a1.count}
                    )
                end

                u26(function()
                    -- Line: 1127
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 1132; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                    ;(expect(u13)).toFlushAndYield({"Passive effect [0]"})
                end)

                u26(function()
                    -- Line: 1142
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 1}
                        ),
                        function() -- Line: 1147; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 1", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                    ;(expect(u13)).toFlushAndYield({"Passive effect [1]"})
                end)
            end
        )

        it(
            "flushes passive effects even with sibling deletions",
            function()
                -- Line: 1158
                -- upvalues: u18 (upval), u13 (upval), u4 (upval), Text (upval), u17 (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function LayoutEffect(a1)
                    -- Line: 1159
                    -- upvalues: u18 (upval), u13 (upval), u4 (upval), Text (upval)
                    u18(function() -- Line: 1160; upvalues: u13 (upval)
                        u13.unstable_yieldValue("Layout effect")
                    end)
                    return u4.createElement(
                        Text,
                        {text = "Layout"}
                    )
                end

                local u6 = u4.createElement(
                    function(a1) -- Line: 1165; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                        u17(
                            function() -- Line: 1166; upvalues: u13 (upval)
                                u13.unstable_yieldValue("Passive effect")
                            end,
                            {}
                        )
                        return u4.createElement(
                            Text,
                            {text = "Passive"}
                        )
                    end,
                    {key = "p"}
                )

                u26(function()
                    -- Line: 1172
                    -- upvalues: u12 (upval), u4 (upval), LayoutEffect (val), u6 (val), expect (upval), u13 (upval)
                    u12.render({
                        u4.createElement(
                            LayoutEffect,
                            {key = "l"}
                        ),
                        u6,
                    })

                    ;(expect(u13)).toFlushAndYieldThrough({"Layout", "Passive", "Layout effect"})

                    ;(expect((u12.getChildren()))).toEqual({
                        {type = "span", hidden = false, prop = "Layout", children = {}},
                        {type = "span", hidden = false, prop = "Passive", children = {}},
                    })

                    u12.render({u6})
                    ;(expect(u13)).toFlushAndYield({"Passive effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Passive", children = {}}})
                end)

                expect(u13).toHaveYielded({})
            end
        )

        it(
            "flushes passive effects even if siblings schedule an update",
            function()
                -- Line: 1196
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u15 (upval), u18 (upval), u12 (upval)
                -- upvalues: u26 (upval), expect (upval)
                u12.render({
                    u4.createElement(
                        function(a1) -- Line: 1197; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                            u17(function() -- Line: 1198; upvalues: u13 (upval)
                                u13.unstable_yieldValue("Passive effect")
                            end)
                            return u4.createElement(
                                Text,
                                {text = "Passive"}
                            )
                        end,
                        {key = "p"}
                    ),
                    u4.createElement(
                        function(a1)
                            -- Line: 1203
                            -- upvalues: u15 (upval), u18 (upval), u13 (upval), u4 (upval), Text (upval)
                            local u3, u4_2 = u15(0)
                            u18(function() -- Line: 1205; upvalues: u3 (val), u4_2 (val), u13 (upval)
                                if u3 == 0 then
                                    u4_2(1)
                                end

                                u13.unstable_yieldValue("Layout effect " .. u3)
                            end)

                            return u4.createElement(
                                Text,
                                {text = "Layout"}
                            )
                        end,
                        {key = "l"}
                    ),
                })

                u26(function() -- Line: 1220; upvalues: expect (upval), u13 (upval)
                    (expect(u13)).toFlushAndYield({
                        "Passive",
                        "Layout",
                        "Layout effect 0",
                        "Passive effect",
                        "Layout",
                        "Layout effect 1",
                    })
                end)

                ;(expect((u12.getChildren()))).toEqual({
                    {type = "span", hidden = false, prop = "Passive", children = {}},
                    {type = "span", hidden = false, prop = "Layout", children = {}},
                })
            end
        )

        it(
            "flushes passive effects even if siblings schedule a new root",
            function()
                -- Line: 1237
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u18 (upval), u12 (upval), u26 (upval)
                -- upvalues: expect (upval)
                local function PassiveEffect(a1)
                    -- Line: 1238
                    -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    u17(
                        function() -- Line: 1239; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Passive effect")
                        end,
                        {}
                    )
                    return u4.createElement(
                        Text,
                        {text = "Passive"}
                    )
                end

                local function LayoutEffect(a1)
                    -- Line: 1244
                    -- upvalues: u18 (upval), u13 (upval), u12 (upval), u4 (upval), Text (upval)
                    u18(function() -- Line: 1245; upvalues: u13 (upval), u12 (upval), u4 (upval), Text (upval)
                        u13.unstable_yieldValue("Layout effect")

                        u12.renderToRootWithID(
                            u4.createElement(
                                Text,
                                {text = "New Root"}
                            ),
                            "root2"
                        )
                    end)
                    return u4.createElement(
                        Text,
                        {text = "Layout"}
                    )
                end

                u26(function()
                    -- Line: 1255
                    -- upvalues: u12 (upval), u4 (upval), PassiveEffect (val), LayoutEffect (val), expect (upval)
                    -- upvalues: u13 (upval)
                    u12.render({
                        u4.createElement(
                            PassiveEffect,
                            {key = "p"}
                        ),
                        u4.createElement(
                            LayoutEffect,
                            {key = "l"}
                        ),
                    })

                    ;(expect(u13)).toFlushAndYield({"Passive", "Layout", "Layout effect", "Passive effect", "New Root"})

                    ;(expect((u12.getChildren()))).toEqual({
                        {type = "span", hidden = false, prop = "Passive", children = {}},
                        {type = "span", hidden = false, prop = "Layout", children = {}},
                    })
                end)
            end
        )

        it(
            "flushes effects serially by flushing old effects before flushing new ones, if they haven't already fired",
            function()
                -- Line: 1277
                -- upvalues: u12 (upval), u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval)
                -- upvalues: expect (upval)
                local function getCommittedText() -- Line: 1278; upvalues: u12 (upval)
                    local v1 = u12.getChildren()

                    if v1 == nil then
                        return nil
                    end

                    return v1[1].prop
                end

                local function Counter(a1)
                    -- Line: 1286
                    -- upvalues: u17 (upval), u13 (upval), u12 (upval), u4 (upval), Text (upval)
                    u17(function() -- Line: 1287; upvalues: u13 (upval), u12 (upval)
                        local unstable_yieldValue = u13.unstable_yieldValue
                        local v1 = u12.getChildren()

                        unstable_yieldValue("Committed state when effect was fired: " .. tostring(if v1 ~= nil then v1[1].prop else nil))
                    end)
                    return u4.createElement(
                        Text,
                        {text = a1.count}
                    )
                end

                u26(function()
                    -- Line: 1295
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 1296; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({0, "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = 0, children = {}}})

                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 1}
                        ),
                        function() -- Line: 1302; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Committed state when effect was fired: 0", 1, "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = 1, children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Committed state when effect was fired: 1"})
            end
        )

        it(
            "defers passive effect destroy functions during unmount",
            function() -- Line: 1320; upvalues: u4 (upval), u13 (upval), u26 (upval), u12 (upval), expect (upval)
                local function Child(a1) -- Line: 1321; upvalues: u4 (upval), u13 (upval)
                    local bar = a1.bar
                    local foo = a1.foo
                    local v1 = {bar}

                    u4.useEffect(
                        function() -- Line: 1324; upvalues: u13 (upval)
                            u13.unstable_yieldValue("passive bar create")
                            return function() -- Line: 1326; upvalues: u13 (upval)
                                u13.unstable_yieldValue("passive bar destroy")
                            end
                        end,
                        v1
                    )

                    v1 = {bar}
                    u4.useLayoutEffect(
                        function() -- Line: 1332; upvalues: u13 (upval)
                            u13.unstable_yieldValue("layout bar create")
                            return function() -- Line: 1334; upvalues: u13 (upval)
                                u13.unstable_yieldValue("layout bar destroy")
                            end
                        end,
                        v1
                    )

                    v1 = {foo}
                    u4.useEffect(
                        function() -- Line: 1340; upvalues: u13 (upval)
                            u13.unstable_yieldValue("passive foo create")
                            return function() -- Line: 1342; upvalues: u13 (upval)
                                u13.unstable_yieldValue("passive foo destroy")
                            end
                        end,
                        v1
                    )

                    v1 = {foo}
                    u4.useLayoutEffect(
                        function() -- Line: 1348; upvalues: u13 (upval)
                            u13.unstable_yieldValue("layout foo create")
                            return function() -- Line: 1350; upvalues: u13 (upval)
                                u13.unstable_yieldValue("layout foo destroy")
                            end
                        end,
                        v1
                    )

                    u13.unstable_yieldValue("render")

                    return nil
                end

                u26(function()
                    -- Line: 1360
                    -- upvalues: u12 (upval), u4 (upval), Child (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Child,
                            {bar = 1, foo = 1}
                        ),
                        function() -- Line: 1361; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"render", "layout bar create", "layout foo create", "Sync effect"})
                    ;(expect(u13)).toFlushAndYield({"passive bar create", "passive foo create"})
                end)

                u26(function()
                    -- Line: 1379
                    -- upvalues: u12 (upval), u4 (upval), Child (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Child,
                            {bar = 1, foo = 2}
                        ),
                        function() -- Line: 1380; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"render", "layout foo destroy", "layout foo create", "Sync effect"})
                    ;(expect(u13)).toFlushAndYield({"passive foo destroy", "passive foo create"})
                end)

                u26(function() -- Line: 1397; upvalues: u12 (upval), u13 (upval), expect (upval)
                    u12.render(
                        nil,
                        function() -- Line: 1398; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"layout bar destroy", "layout foo destroy", "Sync effect"})
                    ;(expect(u13)).toFlushAndYield({"passive bar destroy", "passive foo destroy"})
                end)
            end
        )

        it(
            "does not warn about state updates for unmounted components with pending passive unmounts",
            function() -- Line: 1416; upvalues: u13 (upval), u4 (upval), u26 (upval), u12 (upval), expect (upval)
                local u0 = nil

                local function Component() -- Line: 1418; upvalues: u13 (upval), u4 (upval), u0 (ref)
                    u13.unstable_yieldValue("Component")

                    local v1, u8 = u4.useState(false)
                    u4.useLayoutEffect(
                        function() -- Line: 1421; upvalues: u13 (upval)
                            u13.unstable_yieldValue("layout create")
                            return function() -- Line: 1423; upvalues: u13 (upval)
                                u13.unstable_yieldValue("layout destroy")
                            end
                        end,
                        {}
                    )

                    u4.useEffect(
                        function() -- Line: 1427; upvalues: u13 (upval), u0 (upval), u8 (val)
                            u13.unstable_yieldValue("passive create")

                            function u0() -- Line: 1430; upvalues: u8 (upval)
                                u8(true)
                            end

                            return function() -- Line: 1433; upvalues: u13 (upval)
                                u13.unstable_yieldValue("passive destroy")
                            end
                        end,
                        {}
                    )

                    return v1
                end

                u26(function()
                    -- Line: 1440
                    -- upvalues: u12 (upval), u4 (upval), Component (val), u13 (upval), expect (upval), u0 (ref)
                    u12.renderToRootWithID(
                        u4.createElement(Component),
                        "root",
                        function() -- Line: 1444; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Component", "layout create", "Sync effect"})
                    u12.flushPassiveEffects()
                    ;(expect(u13)).toHaveYielded({"passive create"})
                    u12.unmountRootWithID("root")
                    ;(expect(u13)).toFlushAndYieldThrough({"layout destroy"})
                    u0()
                    u12.flushPassiveEffects()
                    ;(expect(u13)).toHaveYielded({"passive destroy"})
                end)
            end
        )

        it(
            "does not warn about state updates for unmounted components with pending passive unmounts for alternates",
            function()
                -- Line: 1472
                -- upvalues: u15 (upval), u18 (upval), u13 (upval), u17 (upval), u4 (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval), Array (upval)
                local u0 = nil
                local u1 = {}

                local function Child(a1)
                    -- Line: 1477
                    -- upvalues: u15 (upval), u18 (upval), u13 (upval), u17 (upval), u1 (val)
                    local label = a1.label
                    local v1, u5 = u15(0)

                    u18(function() -- Line: 1481; upvalues: u13 (upval), label (val)
                        u13.unstable_yieldValue("Child " .. label .. " commit")
                    end)

                    u17(
                        function() -- Line: 1484; upvalues: u1 (upval), u5 (val), u13 (upval), label (val)
                            table.insert(u1, u5)
                            u13.unstable_yieldValue("Child " .. label .. " passive create")

                            return function() -- Line: 1487; upvalues: u13 (upval), label (upval)
                                u13.unstable_yieldValue("Child " .. label .. " passive destroy")
                            end
                        end,
                        {}
                    )

                    u13.unstable_yieldValue("Child " .. label .. " render")

                    return v1
                end

                local function Parent()
                    -- Line: 1497
                    -- upvalues: u15 (upval), u0 (ref), u13 (upval), u18 (upval), u4 (upval), Child (val)
                    local u2, v1 = u15(true)
                    u0 = v1

                    u13.unstable_yieldValue("Parent " .. (tostring(u2)) .. " render")

                    u18(function() -- Line: 1501; upvalues: u13 (upval), u2 (val)
                        u13.unstable_yieldValue("Parent " .. (tostring(u2)) .. " commit")
                    end)

                    if u2 then
                        return u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Child,
                                {label = "one"}
                            ),
                            u4.createElement(
                                Child,
                                {label = "two"}
                            )
                        )
                    end

                    return nil
                end

                u26(function()
                    -- Line: 1523
                    -- upvalues: u12 (upval), u4 (upval), Parent (val), expect (upval), u13 (upval), Array (upval)
                    -- upvalues: u1 (val), u0 (ref)
                    u12.render(u4.createElement(Parent))

                    ;(expect(u13)).toFlushAndYieldThrough({
                        "Parent true render",
                        "Child one render",
                        "Child two render",
                        "Child one commit",
                        "Child two commit",
                        "Parent true commit",
                        "Child one passive create",
                        "Child two passive create",
                    })

                    Array.map(
                        u1,
                        function(a1) -- Line: 1538
                            return a1(1)
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Child one render", "Child two render", "Child one commit", "Child two commit"})

                    Array.map(
                        u1,
                        function(a1) -- Line: 1552
                            return a1(2)
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Child one render"})

                    u13.unstable_runWithPriority(
                        u13.unstable_UserBlockingPriority,
                        function() -- Line: 1561; upvalues: u0 (upval)
                            return u0(false)
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Parent false render", "Parent false commit"})

                    Array.map(
                        u1,
                        function(a1) -- Line: 1572
                            return a1(2)
                        end
                    )

                    ;(expect(u13)).toFlushAndYield({"Child one passive destroy", "Child two passive destroy"})
                end)
            end
        )

        it(
            "does not warn about state updates for unmounted components with no pending passive unmounts",
            function() -- Line: 1586; upvalues: u13 (upval), u4 (upval), u26 (upval), u12 (upval), expect (upval)
                local u0 = nil

                local function Component() -- Line: 1588; upvalues: u13 (upval), u4 (upval), u0 (ref)
                    u13.unstable_yieldValue("Component")

                    local v1, u8 = u4.useState(false)
                    u4.useLayoutEffect(
                        function() -- Line: 1591; upvalues: u13 (upval), u0 (upval), u8 (val)
                            u13.unstable_yieldValue("layout create")

                            function u0() -- Line: 1594; upvalues: u8 (upval)
                                u8(true)
                            end

                            return function() -- Line: 1597; upvalues: u13 (upval)
                                u13.unstable_yieldValue("layout destroy")
                            end
                        end,
                        {}
                    )

                    return v1
                end

                u26(function()
                    -- Line: 1604
                    -- upvalues: u12 (upval), u4 (upval), Component (val), u13 (upval), expect (upval), u0 (ref)
                    u12.renderToRootWithID(
                        u4.createElement(Component),
                        "root",
                        function() -- Line: 1608; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Component", "layout create", "Sync effect"})
                    u12.unmountRootWithID("root")
                    ;(expect(u13)).toFlushAndYieldThrough({"layout destroy"})
                    u0()
                end)
            end
        )

        it(
            "does not warn if there are pending passive unmount effects but not for the current fiber",
            function() -- Line: 1630; upvalues: u13 (upval), u4 (upval), u26 (upval), u12 (upval), expect (upval)
                local u0 = nil

                local function ComponentWithXHR() -- Line: 1632; upvalues: u13 (upval), u4 (upval), u0 (ref)
                    u13.unstable_yieldValue("Component")

                    local v1, u8 = u4.useState(false)
                    u4.useLayoutEffect(
                        function() -- Line: 1635; upvalues: u13 (upval)
                            u13.unstable_yieldValue("a:layout create")
                            return function() -- Line: 1637; upvalues: u13 (upval)
                                u13.unstable_yieldValue("a:layout destroy")
                            end
                        end,
                        {}
                    )

                    u4.useEffect(
                        function() -- Line: 1641; upvalues: u13 (upval), u0 (upval), u8 (val)
                            u13.unstable_yieldValue("a:passive create")

                            function u0() -- Line: 1644; upvalues: u8 (upval)
                                u8(true)
                            end
                        end,
                        {}
                    )

                    return v1
                end

                local function ComponentWithPendingPassiveUnmount() -- Line: 1651; upvalues: u4 (upval), u13 (upval)
                    u4.useEffect(
                        function() -- Line: 1652; upvalues: u13 (upval)
                            u13.unstable_yieldValue("b:passive create")
                            return function() -- Line: 1654; upvalues: u13 (upval)
                                u13.unstable_yieldValue("b:passive destroy")
                            end
                        end,
                        {}
                    )
                    return nil
                end

                u26(function()
                    -- Line: 1661
                    -- upvalues: u12 (upval), u4 (upval), ComponentWithXHR (val)
                    -- upvalues: ComponentWithPendingPassiveUnmount (val), u13 (upval), expect (upval), u0 (ref)
                    u12.renderToRootWithID(
                        u4.createElement(u4.Fragment, nil, u4.createElement(ComponentWithXHR), u4.createElement(ComponentWithPendingPassiveUnmount)),
                        "root",
                        function() -- Line: 1670; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Component", "a:layout create", "Sync effect"})
                    u12.flushPassiveEffects()
                    ;(expect(u13)).toHaveYielded({"a:passive create", "b:passive create"})
                    u12.unmountRootWithID("root")
                    ;(expect(u13)).toFlushAndYieldThrough({"a:layout destroy"})
                    u0()
                end)
            end
        )

        it(
            "does not warn if there are updates after pending passive unmount effects have been flushed",
            function() -- Line: 1697; upvalues: u13 (upval), u4 (upval), u26 (upval), u12 (upval), expect (upval)
                local u0 = nil

                local function Component() -- Line: 1700; upvalues: u13 (upval), u4 (upval), u0 (ref)
                    u13.unstable_yieldValue("Component")

                    local v1, v2 = u4.useState(false)
                    u0 = v2

                    u4.useEffect(
                        function() -- Line: 1704; upvalues: u13 (upval)
                            u13.unstable_yieldValue("passive create")
                            return function() -- Line: 1706; upvalues: u13 (upval)
                                u13.unstable_yieldValue("passive destroy")
                            end
                        end,
                        {}
                    )

                    return v1
                end

                u26(function() -- Line: 1713; upvalues: u12 (upval), u4 (upval), Component (val), u13 (upval)
                    u12.renderToRootWithID(
                        u4.createElement(Component),
                        "root",
                        function() -- Line: 1717; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )
                end)

                ;(expect(u13)).toHaveYielded({"Component", "Sync effect", "passive create"})
                u12.unmountRootWithID("root")
                ;(expect(u13)).toFlushAndYield({"passive destroy"})

                u26(function() -- Line: 1731; upvalues: u0 (ref)
                    u0(true)
                end)
            end
        )

        it(
            "does not show a warning when a component updates its own state from within passive unmount function",
            function() -- Line: 1739; upvalues: u13 (upval), u4 (upval), u26 (upval), u12 (upval), expect (upval)
                local function Component() -- Line: 1740; upvalues: u13 (upval), u4 (upval)
                    u13.unstable_yieldValue("Component")

                    local v1, u8 = u4.useState(false)
                    u4.useEffect(
                        function() -- Line: 1743; upvalues: u13 (upval), u8 (val)
                            u13.unstable_yieldValue("passive create")
                            return function() -- Line: 1745; upvalues: u8 (upval), u13 (upval)
                                u8(true)
                                u13.unstable_yieldValue("passive destroy")
                            end
                        end,
                        {}
                    )

                    return v1
                end

                u26(function()
                    -- Line: 1753
                    -- upvalues: u12 (upval), u4 (upval), Component (val), u13 (upval), expect (upval)
                    u12.renderToRootWithID(
                        u4.createElement(Component),
                        "root",
                        function() -- Line: 1757; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Component", "Sync effect", "passive create"})
                    u12.unmountRootWithID("root")
                    ;(expect(u13)).toFlushAndYield({"passive destroy"})
                end)
            end
        )

        it(
            "does not show a warning when a component updates a childs state from within passive unmount function",
            function() -- Line: 1776; upvalues: u13 (upval), u4 (upval), u26 (upval), u12 (upval), expect (upval)
                local Child = nil

                local function Parent() -- Line: 1778; upvalues: u13 (upval), u4 (upval), Child (ref)
                    u13.unstable_yieldValue("Parent")

                    local u7 = u4.useRef(nil)
                    u4.useEffect(
                        function() -- Line: 1782; upvalues: u13 (upval), u7 (val)
                            u13.unstable_yieldValue("Parent passive create")
                            return function() -- Line: 1784; upvalues: u7 (upval), u13 (upval)
                                assert(u7.current ~= nil, "updaterRef was't initialized before render")
                                u7.current(true)
                                u13.unstable_yieldValue("Parent passive destroy")
                            end
                        end,
                        {}
                    )

                    return u4.createElement(
                        Child,
                        {updaterRef = u7}
                    )
                end

                function Child(a1) -- Line: 1797; upvalues: u13 (upval), u4 (upval)
                    local updaterRef = a1.updaterRef
                    u13.unstable_yieldValue("Child")

                    local v1, u10 = u4.useState(false)
                    u4.useEffect(
                        function() -- Line: 1801; upvalues: u13 (upval), updaterRef (val), u10 (val)
                            u13.unstable_yieldValue("Child passive create")

                            updaterRef.current = u10
                        end,
                        {}
                    )

                    return v1
                end

                u26(function()
                    -- Line: 1818
                    -- upvalues: u12 (upval), u4 (upval), Parent (val), expect (upval), u13 (upval)
                    u12.renderToRootWithID(u4.createElement(Parent), "root")
                    ;(expect(u13)).toFlushAndYieldThrough({"Parent", "Child", "Child passive create", "Parent passive create"})
                    u12.unmountRootWithID("root")
                    ;(expect(u13)).toFlushAndYield({"Parent passive destroy"})
                end)
            end
        )

        it(
            "does not show a warning when a component updates a parents state from within passive unmount function",
            function() -- Line: 1836; upvalues: u4 (upval), u13 (upval), u26 (upval), u12 (upval), expect (upval)
                local Child = nil

                local function Parent() -- Line: 1838; upvalues: u4 (upval), u13 (upval), Child (ref)
                    local v1, v2 = u4.useState(false)
                    u13.unstable_yieldValue("Parent")

                    return u4.createElement(
                        Child,
                        {setState = v2, state = v1}
                    )
                end

                function Child(a1) -- Line: 1844; upvalues: u13 (upval), u4 (upval)
                    local state = a1.state
                    local setState = a1.setState

                    u13.unstable_yieldValue("Child")

                    u4.useEffect(
                        function() -- Line: 1848; upvalues: u13 (upval), setState (val)
                            u13.unstable_yieldValue("Child passive create")
                            return function() -- Line: 1850; upvalues: u13 (upval), setState (upval)
                                u13.unstable_yieldValue("Child passive destroy")
                                setState(true)
                            end
                        end,
                        {}
                    )

                    return state
                end

                u26(function()
                    -- Line: 1858
                    -- upvalues: u12 (upval), u4 (upval), Parent (val), expect (upval), u13 (upval)
                    u12.renderToRootWithID(u4.createElement(Parent), "root")
                    ;(expect(u13)).toFlushAndYieldThrough({"Parent", "Child", "Child passive create"})
                    u12.unmountRootWithID("root")
                    ;(expect(u13)).toFlushAndYield({"Child passive destroy"})
                end)
            end
        )

        it(
            "updates have async priority",
            function()
                -- Line: 1873
                -- upvalues: u15 (upval), u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1)
                    -- Line: 1874
                    -- upvalues: u15 (upval), u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    local v1, u4_2 = u15("(empty)")
                    local v2 = u17
                    local v3 = {a1.count}

                    v2(
                        function() -- Line: 1876; upvalues: u13 (upval), a1 (val), u4_2 (val)
                            u13.unstable_yieldValue(string.format("Schedule update {%d}", a1.count))
                            u4_2((tostring(a1.count)))
                        end,
                        v3
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. v1}
                    )
                end

                u26(function()
                    -- Line: 1886
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 1887; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: (empty)", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: (empty)", children = {}}})
                    u12.flushPassiveEffects()
                    ;(expect(u13)).toHaveYielded({"Schedule update {0}"})
                    ;(expect(u13)).toFlushAndYield({"Count: 0"})
                end)

                u26(function()
                    -- Line: 1900
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 1}
                        ),
                        function() -- Line: 1901; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                    u12.flushPassiveEffects()
                    ;(expect(u13)).toHaveYielded({"Schedule update {1}"})
                    ;(expect(u13)).toFlushAndYield({"Count: 1"})
                end)
            end
        )

        it(
            "updates have async priority even if effects are flushed early",
            function()
                -- Line: 1912
                -- upvalues: u15 (upval), u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1)
                    -- Line: 1913
                    -- upvalues: u15 (upval), u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    local v1, u4_2 = u15("(empty)")
                    local v2 = u17
                    local v3 = {a1.count}

                    v2(
                        function() -- Line: 1915; upvalues: u13 (upval), a1 (val), u4_2 (val)
                            u13.unstable_yieldValue(string.format("Schedule update {%d}", a1.count))
                            u4_2((tostring(a1.count)))
                        end,
                        v3
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. v1}
                    )
                end

                u26(function()
                    -- Line: 1925
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 1926; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: (empty)", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: (empty)", children = {}}})

                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 1}
                        ),
                        function() -- Line: 1936; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Schedule update {0}", "Count: 0"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: (empty)", children = {}}})
                    ;(expect(u13)).toFlushAndYieldThrough({"Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                    u12.flushPassiveEffects()
                    ;(expect(u13)).toHaveYielded({"Schedule update {1}"})
                    ;(expect(u13)).toFlushAndYield({"Count: 1"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                end)
            end
        )

        it(
            "does not flush non-discrete passive effects when flushing sync",
            function()
                -- Line: 1954
                -- upvalues: u15 (upval), u17 (upval), u13 (upval), u4 (upval), Text (upval), expect (upval)
                -- upvalues: u12 (upval), u26 (upval)
                local u0 = nil

                local function Counter(a1)
                    -- Line: 1956
                    -- upvalues: u15 (upval), u0 (ref), u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    local v1, u4_2 = u15(0)
                    u0 = u4_2

                    u17(
                        function() -- Line: 1959; upvalues: u13 (upval), u4_2 (val)
                            u13.unstable_yieldValue("Will set count to 1")
                            u4_2(1)
                        end,
                        {}
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. tostring(v1)}
                    )
                end

                ;(expect(function()
                    -- Line: 1968
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 1969; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                end)).toErrorDev({"An update to Counter ran an effect"})

                u26(function() -- Line: 1978; upvalues: u12 (upval), u0 (ref)
                    u12.flushSync(function() -- Line: 1979; upvalues: u0 (upval)
                        u0(2)
                    end)
                end)

                ;(expect(u13)).toHaveYielded({"Will set count to 1", "Count: 2", "Count: 1"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
            end
        )

        it(
            "in legacy mode, useEffect is deferred and updates finish synchronously (in a single batch)",
            function()
                -- Line: 2071
                -- upvalues: u15 (upval), u17 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval), u13 (upval)
                local function Counter(a1) -- Line: 2072; upvalues: u15 (upval), u17 (upval), u4 (upval), Text (upval)
                    local v1, u4_2 = u15("(empty)")
                    local v2 = u17
                    local v3 = {a1.count}

                    v2(
                        function() -- Line: 2075; upvalues: u4_2 (val), a1 (val)
                            u4_2((tostring(a1.count)))
                            u4_2((tostring(a1.count)))
                            u4_2((tostring(a1.count)))
                            u4_2((tostring(a1.count)))
                            u4_2((tostring(a1.count)))
                            u4_2((tostring(a1.count)))
                        end,
                        v3
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. v1}
                    )
                end

                u26(function()
                    -- Line: 2093
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), expect (upval), u13 (upval)
                    u12.renderLegacySyncRoot(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        )
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: (empty)"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: (empty)", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Count: 0"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
            end
        )

        it(
            "flushSync is not allowed",
            function()
                -- Line: 2117
                -- upvalues: u15 (upval), u17 (upval), u13 (upval), u12 (upval), expect (upval), u4 (upval)
                -- upvalues: Text (upval), u26 (upval)
                local function Counter(a1)
                    -- Line: 2118
                    -- upvalues: u15 (upval), u17 (upval), u13 (upval), u12 (upval), expect (upval), u4 (upval)
                    -- upvalues: Text (upval)
                    local v1, u4_2 = u15("(empty)")
                    local v2 = u17
                    local v3 = {a1.count}

                    v2(
                        function()
                            -- Line: 2121
                            -- upvalues: u13 (upval), a1 (val), u12 (upval), u4_2 (val), expect (upval)
                            u13.unstable_yieldValue(string.format("Schedule update [%d]", a1.count))

                            u12.flushSync(function() -- Line: 2125; upvalues: u4_2 (upval), a1 (upval)
                                u4_2((tostring(a1.count)))
                            end)

                            ;(expect((u12.getChildren()))).never.toEqual({
                                {
                                    type = "span",
                                    hidden = false,
                                    children = {},
                                    prop = string.format("Count: %d", a1.count),
                                },
                            })
                        end,
                        v3
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. v1}
                    )
                end

                expect(function()
                    -- Line: 2140
                    -- upvalues: u26 (upval), u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    return u26(function()
                        -- Line: 2141
                        -- upvalues: u12 (upval), u4 (upval), Counter (upval), u13 (upval), expect (upval)
                        u12.render(
                            u4.createElement(
                                Counter,
                                {count = 0}
                            ),
                            function() -- Line: 2142; upvalues: u13 (upval)
                                return u13.unstable_yieldValue("Sync effect")
                            end
                        )

                        ;(expect(u13)).toFlushAndYieldThrough({"Count: (empty)", "Sync effect"})
                        ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: (empty)", children = {}}})
                    end)
                end).toErrorDev("flushSync was called from inside a lifecycle method")

                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
            end
        )

        it(
            "unmounts previous effect",
            function()
                -- Line: 2159
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1) -- Line: 2160; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    u17(function() -- Line: 2161; upvalues: u13 (upval), a1 (val)
                        u13.unstable_yieldValue(string.format("Did create [%d]", a1.count))
                        return function() -- Line: 2165; upvalues: u13 (upval), a1 (upval)
                            u13.unstable_yieldValue(string.format("Did destroy [%d]", a1.count))
                        end
                    end)
                    return u4.createElement(
                        Text,
                        {text = "Count: " .. a1.count}
                    )
                end

                u26(function()
                    -- Line: 2173
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 2174; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Did create [0]"})

                u26(function()
                    -- Line: 2183
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 1}
                        ),
                        function() -- Line: 2184; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 1", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Did destroy [0]", "Did create [1]"})
            end
        )

        it(
            "unmounts on deletion",
            function()
                -- Line: 2194
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1) -- Line: 2195; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    u17(function() -- Line: 2196; upvalues: u13 (upval), a1 (val)
                        u13.unstable_yieldValue("Did create [" .. (tostring(a1.count)) .. "]")
                        return function() -- Line: 2200; upvalues: u13 (upval), a1 (upval)
                            u13.unstable_yieldValue("Did destroy [" .. (tostring(a1.count)) .. "]")
                        end
                    end)
                    return u4.createElement(
                        Text,
                        {text = "Count: " .. tostring(a1.count)}
                    )
                end

                u26(function()
                    -- Line: 2211
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 2212; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Did create [0]"})
                u12.render(nil)
                ;(expect(u13)).toFlushAndYield({"Did destroy [0]"})
                expect(u12.getChildren()).toEqual({})
            end
        )

        it(
            "unmounts on deletion after skipped effect",
            function()
                -- Line: 2226
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1) -- Line: 2227; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    u17(
                        function() -- Line: 2228; upvalues: u13 (upval), a1 (val)
                            u13.unstable_yieldValue(string.format("Did create [%d]", a1.count))
                            return function() -- Line: 2232; upvalues: u13 (upval), a1 (upval)
                                u13.unstable_yieldValue(string.format("Did destroy [%d]", a1.count))
                            end
                        end,
                        {}
                    )
                    return u4.createElement(
                        Text,
                        {text = "Count: " .. a1.count}
                    )
                end

                u26(function()
                    -- Line: 2240
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 2241; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Did create [0]"})

                u26(function()
                    -- Line: 2250
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 1}
                        ),
                        function() -- Line: 2251; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 1", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                end)

                expect(u13).toHaveYielded({})
                u12.render(nil)
                ;(expect(u13)).toFlushAndYield({"Did destroy [0]"})
                expect(u12.getChildren()).toEqual({})
            end
        )

        it(
            "always fires effects if no dependencies are provided",
            function()
                -- Line: 2265
                -- upvalues: u13 (upval), u17 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function effect() -- Line: 2266; upvalues: u13 (upval)
                    u13.unstable_yieldValue("Did create")
                    return function() -- Line: 2268; upvalues: u13 (upval)
                        u13.unstable_yieldValue("Did destroy")
                    end
                end

                local function Counter(a1)
                    -- Line: 2272
                    -- upvalues: u17 (upval), effect (val), u4 (upval), Text (upval)
                    u17(effect)
                    return u4.createElement(
                        Text,
                        {text = "Count: " .. tostring(a1.count)}
                    )
                end

                u26(function()
                    -- Line: 2279
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 2280; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Did create"})

                u26(function()
                    -- Line: 2289
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 1}
                        ),
                        function() -- Line: 2290; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 1", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Did destroy", "Did create"})
                u12.render(nil)
                ;(expect(u13)).toFlushAndYield({"Did destroy"})
                expect(u12.getChildren()).toEqual({})
            end
        )

        it(
            "skips effect if inputs have not changed",
            function()
                -- Line: 2304
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1) -- Line: 2305; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    local u8 = (tostring(a1.label)) .. ": " .. tostring(a1.count)
                    local v1 = u17
                    local v2 = {a1.label, a1.count}

                    v1(
                        function() -- Line: 2307; upvalues: u13 (upval), u8 (val)
                            u13.unstable_yieldValue("Did create [" .. u8 .. "]")
                            return function() -- Line: 2309; upvalues: u13 (upval), u8 (upval)
                                u13.unstable_yieldValue("Did destroy [" .. u8 .. "]")
                            end
                        end,
                        v2
                    )

                    return u4.createElement(
                        Text,
                        {text = u8}
                    )
                end

                u26(function()
                    -- Line: 2318
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {label = "Count", count = 0}
                        ),
                        function() -- Line: 2321; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                end)

                ;(expect(u13)).toHaveYielded({"Did create [Count: 0]"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})

                u26(function()
                    -- Line: 2331
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {label = "Count", count = 1}
                        ),
                        function() -- Line: 2334; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 1", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Did destroy [Count: 0]", "Did create [Count: 1]"})

                u26(function()
                    -- Line: 2348
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {label = "Count", count = 1}
                        ),
                        function() -- Line: 2351; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 1", "Sync effect"})
                end)

                expect(u13).toHaveYielded({})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})

                u26(function()
                    -- Line: 2362
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {label = "Total", count = 1}
                        ),
                        function() -- Line: 2365; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Total: 1", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Total: 1", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Did destroy [Count: 1]", "Did create [Total: 1]"})
            end
        )

        it(
            "skips or reruns effects correctly when deps have nil values",
            function()
                -- Line: 2381
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), expect (upval), u26 (upval)
                -- upvalues: u12 (upval)
                local function Counter(a1) -- Line: 2382; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    local v1
                    local v2 = {}

                    for i, j in string.split(a1.deps, "") do
                        v1 = if j == "." then nil else j
                        v2[i] = v1
                    end

                    u17(
                        function() -- Line: 2389; upvalues: u13 (upval), a1 (val)
                            u13.unstable_yieldValue("Did create [" .. a1.deps .. "]")
                            return function() -- Line: 2391; upvalues: u13 (upval), a1 (upval)
                                u13.unstable_yieldValue("Did destroy [" .. a1.deps .. "]")
                            end
                        end,
                        v2
                    )

                    return u4.createElement(
                        Text,
                        {text = a1.deps}
                    )
                end

                expect(function()
                    -- Line: 2397
                    -- upvalues: u26 (upval), u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u26(function()
                        -- Line: 2398
                        -- upvalues: u12 (upval), u4 (upval), Counter (upval), u13 (upval), expect (upval)
                        u12.render(
                            u4.createElement(
                                Counter,
                                {deps = "A...."}
                            ),
                            function() -- Line: 2401; upvalues: u13 (upval)
                                u13.unstable_yieldValue("Sync effect")
                            end
                        )

                        ;(expect(u13)).toFlushAndYieldThrough({"A....", "Sync effect"})
                    end)
                end).toErrorDev({})

                ;(expect(u13)).toHaveYielded({"Did create [A....]"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "A....", children = {}}})

                expect(function()
                    -- Line: 2416
                    -- upvalues: u26 (upval), u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u26(function()
                        -- Line: 2417
                        -- upvalues: u12 (upval), u4 (upval), Counter (upval), u13 (upval), expect (upval)
                        u12.render(
                            u4.createElement(
                                Counter,
                                {deps = "A...E"}
                            ),
                            function() -- Line: 2420; upvalues: u13 (upval)
                                u13.unstable_yieldValue("Sync effect")
                            end
                        )

                        ;(expect(u13)).toFlushAndYieldThrough({"A...E", "Sync effect"})
                        ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "A...E", children = {}}})
                    end)
                end).toErrorDev({})

                ;(expect(u13)).toHaveYielded({"Did destroy [A....]", "Did create [A...E]"})

                expect(function()
                    -- Line: 2438
                    -- upvalues: u26 (upval), u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u26(function()
                        -- Line: 2439
                        -- upvalues: u12 (upval), u4 (upval), Counter (upval), u13 (upval), expect (upval)
                        u12.render(
                            u4.createElement(
                                Counter,
                                {deps = "ABCDE"}
                            ),
                            function() -- Line: 2442; upvalues: u13 (upval)
                                u13.unstable_yieldValue("Sync effect")
                            end
                        )

                        ;(expect(u13)).toFlushAndYieldThrough({"ABCDE", "Sync effect"})
                        ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "ABCDE", children = {}}})
                    end)
                end).toErrorDev({})

                ;(expect(u13)).toHaveYielded({"Did destroy [A...E]", "Did create [ABCDE]"})

                expect(function()
                    -- Line: 2460
                    -- upvalues: u26 (upval), u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u26(function()
                        -- Line: 2461
                        -- upvalues: u12 (upval), u4 (upval), Counter (upval), u13 (upval), expect (upval)
                        u12.render(
                            u4.createElement(
                                Counter,
                                {deps = "....E"}
                            ),
                            function() -- Line: 2464; upvalues: u13 (upval)
                                u13.unstable_yieldValue("Sync effect")
                            end
                        )

                        ;(expect(u13)).toFlushAndYieldThrough({"....E", "Sync effect"})
                        ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "....E", children = {}}})
                    end)
                end).toErrorDev({})

                ;(expect(u13)).toHaveYielded({"Did destroy [ABCDE]", "Did create [....E]"})

                expect(function()
                    -- Line: 2482
                    -- upvalues: u26 (upval), u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u26(function()
                        -- Line: 2483
                        -- upvalues: u12 (upval), u4 (upval), Counter (upval), u13 (upval), expect (upval)
                        u12.render(
                            u4.createElement(
                                Counter,
                                {deps = "..C.."}
                            ),
                            function() -- Line: 2486; upvalues: u13 (upval)
                                u13.unstable_yieldValue("Sync effect")
                            end
                        )

                        ;(expect(u13)).toFlushAndYieldThrough({"..C..", "Sync effect"})
                        ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "..C..", children = {}}})
                    end)
                end).toErrorDev({})

                ;(expect(u13)).toHaveYielded({"Did destroy [....E]", "Did create [..C..]"})
            end
        )

        it(
            "multiple effects",
            function()
                -- Line: 2506
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1) -- Line: 2507; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    u17(function() -- Line: 2508; upvalues: u13 (upval), a1 (val)
                        u13.unstable_yieldValue("Did commit 1 [" .. (tostring(a1.count)) .. "]")
                    end)

                    u17(function() -- Line: 2513; upvalues: u13 (upval), a1 (val)
                        u13.unstable_yieldValue("Did commit 2 [" .. (tostring(a1.count)) .. "]")
                    end)

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. tostring(a1.count)}
                    )
                end

                u26(function()
                    -- Line: 2523
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 2524; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Did commit 1 [0]", "Did commit 2 [0]"})

                u26(function()
                    -- Line: 2533
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 1}
                        ),
                        function() -- Line: 2534; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 1", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Did commit 1 [1]", "Did commit 2 [1]"})
            end
        )

        it(
            "unmounts all previous effects before creating any new ones",
            function()
                -- Line: 2543
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1)
                    -- Line: 2545
                    -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    -- types: a1: table
                    u17(function() -- Line: 2546; upvalues: u13 (upval), a1 (val)
                        u13.unstable_yieldValue("Mount A [" .. a1.count .. "]")
                        return function() -- Line: 2548; upvalues: u13 (upval), a1 (upval)
                            u13.unstable_yieldValue("Unmount A [" .. a1.count .. "]")
                        end
                    end)

                    u17(function() -- Line: 2552; upvalues: u13 (upval), a1 (val)
                        u13.unstable_yieldValue("Mount B [" .. a1.count .. "]")
                        return function() -- Line: 2554; upvalues: u13 (upval), a1 (upval)
                            u13.unstable_yieldValue("Unmount B [" .. a1.count .. "]")
                        end
                    end)

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. a1.count}
                    )
                end

                u26(function()
                    -- Line: 2560
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 2561; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Mount A [0]", "Mount B [0]"})

                u26(function()
                    -- Line: 2570
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 1}
                        ),
                        function() -- Line: 2571; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 1", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                end)

                ;(expect(u13)).toHaveYielded({"Unmount A [0]", "Unmount B [0]", "Mount A [1]", "Mount B [1]"})
            end
        )

        it(
            "unmounts all previous effects between siblings before creating any new ones",
            function()
                -- Line: 2587
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1) -- Line: 2588; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    local count = a1.count
                    local label = a1.label

                    u17(function() -- Line: 2591; upvalues: u13 (upval), label (val), count (val)
                        u13.unstable_yieldValue(string.format("Mount %s [%d]", label, count))
                        return function() -- Line: 2596; upvalues: u13 (upval), label (upval), count (upval)
                            u13.unstable_yieldValue(string.format("Unmount %s [%d]", label, count))
                        end
                    end)

                    return u4.createElement(
                        Text,
                        {text = string.format("%s %d", label, count)}
                    )
                end

                u26(function()
                    -- Line: 2608
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Counter,
                                {label = "A", count = 0}
                            ),
                            u4.createElement(
                                Counter,
                                {label = "B", count = 0}
                            )
                        ),
                        function() -- Line: 2622; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"A 0", "B 0", "Sync effect"})

                    ;(expect((u12.getChildren()))).toEqual({
                        {type = "span", hidden = false, prop = "A 0", children = {}},
                        {type = "span", hidden = false, prop = "B 0", children = {}},
                    })
                end)

                ;(expect(u13)).toHaveYielded({"Mount A [0]", "Mount B [0]"})

                u26(function()
                    -- Line: 2640
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Counter,
                                {label = "A", count = 1}
                            ),
                            u4.createElement(
                                Counter,
                                {label = "B", count = 1}
                            )
                        ),
                        function() -- Line: 2654; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"A 1", "B 1", "Sync effect"})

                    ;(expect((u12.getChildren()))).toEqual({
                        {type = "span", hidden = false, prop = "A 1", children = {}},
                        {type = "span", hidden = false, prop = "B 1", children = {}},
                    })
                end)

                ;(expect(u13)).toHaveYielded({"Unmount A [0]", "Unmount B [0]", "Mount A [1]", "Mount B [1]"})

                u26(function()
                    -- Line: 2674
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Counter,
                                {label = "B", count = 2}
                            ),
                            u4.createElement(
                                Counter,
                                {label = "C", count = 0}
                            )
                        ),
                        function() -- Line: 2688; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"B 2", "C 0", "Sync effect"})

                    ;(expect((u12.getChildren()))).toEqual({
                        {type = "span", hidden = false, prop = "B 2", children = {}},
                        {type = "span", hidden = false, prop = "C 0", children = {}},
                    })
                end)

                ;(expect(u13)).toHaveYielded({"Unmount A [1]", "Unmount B [1]", "Mount B [2]", "Mount C [0]"})
            end
        )

        it(
            "handles errors in create on mount",
            function()
                -- Line: 2710
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1) -- Line: 2711; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    u17(function() -- Line: 2712; upvalues: u13 (upval), a1 (val)
                        u13.unstable_yieldValue(string.format("Mount A [%d]", a1.count))
                        return function() -- Line: 2715; upvalues: u13 (upval), a1 (upval)
                            u13.unstable_yieldValue(string.format("Unmount A [%d]", a1.count))
                        end
                    end)

                    u17(function() -- Line: 2721; upvalues: u13 (upval)
                        u13.unstable_yieldValue("Oops!")
                        error("Oops!")
                    end)

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. a1.count}
                    )
                end

                u26(function()
                    -- Line: 2736
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 2737; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})

                    expect(function() -- Line: 2747; upvalues: u12 (upval)
                        return u12.flushPassiveEffects()
                    end).toThrow("Oops")
                end)

                ;(expect(u13)).toHaveYielded({"Mount A [0]", "Oops!", "Unmount A [0]"})
                expect(u12.getChildren()).toEqual({})
            end
        )

        it(
            "handles errors in create on update",
            function()
                -- Line: 2758
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1) -- Line: 2759; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    u17(function() -- Line: 2760; upvalues: u13 (upval), a1 (val)
                        u13.unstable_yieldValue(string.format("Mount A [%d]", a1.count))
                        return function() -- Line: 2763; upvalues: u13 (upval), a1 (upval)
                            u13.unstable_yieldValue(string.format("Unmount A [%d]", a1.count))
                        end
                    end)

                    u17(function() -- Line: 2769; upvalues: a1 (val), u13 (upval)
                        if a1.count == 1 then
                            u13.unstable_yieldValue("Oops!")
                            error("Oops!")
                        end

                        u13.unstable_yieldValue(string.format("Mount B [%d]", a1.count))

                        return function() -- Line: 2777; upvalues: u13 (upval), a1 (upval)
                            u13.unstable_yieldValue(string.format("Unmount B [%d]", a1.count))
                        end
                    end)

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. a1.count}
                    )
                end

                u26(function()
                    -- Line: 2789
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 2790; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                    u12.flushPassiveEffects()
                    ;(expect(u13)).toHaveYielded({"Mount A [0]", "Mount B [0]"})
                end)

                u26(function()
                    -- Line: 2806
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 1}
                        ),
                        function() -- Line: 2807; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 1", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})

                    expect(function() -- Line: 2817; upvalues: u12 (upval)
                        return u12.flushPassiveEffects()
                    end).toThrow("Oops")

                    ;(expect(u13)).toHaveYielded({"Unmount A [0]", "Unmount B [0]", "Mount A [1]", "Oops!"})
                    expect(u12.getChildren()).toEqual({})
                end)

                ;(expect(u13)).toHaveYielded({"Unmount A [1]"})
            end
        )

        it(
            "handles errors in destroy on update",
            function()
                -- Line: 2833
                -- upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval), u26 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function Counter(a1) -- Line: 2834; upvalues: u17 (upval), u13 (upval), u4 (upval), Text (upval)
                    u17(function() -- Line: 2835; upvalues: u13 (upval), a1 (val)
                        u13.unstable_yieldValue(string.format("Mount A [%d]", a1.count))
                        return function() -- Line: 2838; upvalues: u13 (upval), a1 (upval)
                            u13.unstable_yieldValue("Oops!")

                            if a1.count == 0 then
                                error("Oops!")
                            end
                        end
                    end)

                    u17(function() -- Line: 2846; upvalues: u13 (upval), a1 (val)
                        u13.unstable_yieldValue(string.format("Mount B [%d]", a1.count))
                        return function() -- Line: 2849; upvalues: u13 (upval), a1 (upval)
                            u13.unstable_yieldValue(string.format("Unmount B [%d]", a1.count))
                        end
                    end)

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. a1.count}
                    )
                end

                u26(function()
                    -- Line: 2861
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 2862; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                    u12.flushPassiveEffects()
                    ;(expect(u13)).toHaveYielded({"Mount A [0]", "Mount B [0]"})
                end)

                u26(function()
                    -- Line: 2878
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 1}
                        ),
                        function() -- Line: 2879; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Count: 1", "Sync effect"})
                    ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})

                    expect(function() -- Line: 2889; upvalues: u12 (upval)
                        return u12.flushPassiveEffects()
                    end).toThrow("Oops")

                    ;(expect(u13)).toHaveYielded({"Oops!", "Unmount B [0]", "Mount A [1]", "Mount B [1]"})
                end)

                ;(expect(u13)).toHaveYielded({"Oops!", "Unmount B [1]"})
                expect(u12.getChildren()).toEqual({})
            end
        )

        it(
            "works with memo",
            function()
                -- Line: 2906
                -- upvalues: u18 (upval), u13 (upval), u4 (upval), Text (upval), u25 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local v1 = u25(function(a1)
                    -- Line: 2907
                    -- upvalues: u18 (upval), u13 (upval), u4 (upval), Text (upval)
                    -- types: a1: table
                    local count = a1.count
                    u18(function() -- Line: 2910; upvalues: u13 (upval), count (val)
                        u13.unstable_yieldValue("Mount: " .. count)
                        return function() -- Line: 2913; upvalues: u13 (upval), count (upval)
                            return u13.unstable_yieldValue("Unmount: " .. count)
                        end
                    end)

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. count}
                    )
                end)
                u12.render(
                    u4.createElement(
                        v1,
                        {count = 0}
                    ),
                    function() -- Line: 2926; upvalues: u13 (upval)
                        return u13.unstable_yieldValue("Sync effect")
                    end
                )

                ;(expect(u13)).toFlushAndYieldThrough({"Count: 0", "Mount: 0", "Sync effect"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})

                u12.render(
                    u4.createElement(
                        v1,
                        {count = 1}
                    ),
                    function() -- Line: 2937; upvalues: u13 (upval)
                        return u13.unstable_yieldValue("Sync effect")
                    end
                )

                ;(expect(u13)).toFlushAndYieldThrough({"Count: 1", "Unmount: 0", "Mount: 1", "Sync effect"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                u12.render(nil)
                ;(expect(u13)).toFlushAndYieldThrough({"Unmount: 1"})
                expect(u12.getChildren()).toEqual({})
            end
        )
    end
)

describe(
    "useLayoutEffect",
    function()
        -- Line: 3478
        -- upvalues: it (val), u13 (ref), u12 (ref), u18 (ref), u4 (ref), Text (val), expect (val), u17 (ref), u26 (ref)
        -- upvalues: xit (val), span (val)
        it(
            "fires layout effects after the host has been mutated",
            function()
                -- Line: 3479
                -- upvalues: u13 (upval), u12 (upval), u18 (upval), u4 (upval), Text (upval), expect (upval)
                local function getCommittedText() -- Line: 3480; upvalues: u13 (upval), u12 (upval)
                    local v1 = u13.unstable_clearYields()
                    local v2 = u12.getChildren()

                    u13.unstable_yieldValue(v1)

                    if v2 == nil then
                        return nil
                    end

                    return v2[1].prop
                end

                local function Counter(a1)
                    -- Line: 3490
                    -- upvalues: u18 (upval), u13 (upval), u12 (upval), u4 (upval), Text (upval)
                    u18(function() -- Line: 3491; upvalues: u13 (upval), u12 (upval)
                        local unstable_yieldValue = u13.unstable_yieldValue
                        local v1 = u13.unstable_clearYields()
                        local v2 = u12.getChildren()

                        u13.unstable_yieldValue(v1)
                        unstable_yieldValue("Current: " .. tostring(if v2 ~= nil then v2[1].prop else nil))
                    end)
                    return u4.createElement(
                        Text,
                        {text = a1.count}
                    )
                end

                u12.render(
                    u4.createElement(
                        Counter,
                        {count = 0}
                    ),
                    function() -- Line: 3497; upvalues: u13 (upval)
                        u13.unstable_yieldValue("Sync effect")
                    end
                )

                ;(expect(u13)).toFlushAndYieldThrough({{0}, "Current: 0", "Sync effect"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = 0, children = {}}})

                u12.render(
                    u4.createElement(
                        Counter,
                        {count = 1}
                    ),
                    function() -- Line: 3508; upvalues: u13 (upval)
                        u13.unstable_yieldValue("Sync effect")
                    end
                )

                ;(expect(u13)).toFlushAndYieldThrough({{1}, "Current: 1", "Sync effect"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = 1, children = {}}})
            end
        )

        it(
            "force flushes passive effects before firing new layout effects",
            function()
                -- Line: 3520
                -- upvalues: u18 (upval), u13 (upval), u17 (upval), u26 (upval), u12 (upval), u4 (upval), expect (upval)
                local u0 = "(empty)"

                local function Counter(a1) -- Line: 3523; upvalues: u18 (upval), u0 (ref), u13 (upval), u17 (upval)
                    u18(function() -- Line: 3524; upvalues: u0 (upval), a1 (val), u13 (upval)
                        u0 = tostring(a1.count)
                        u13.unstable_yieldValue("Mount layout [current: " .. u0 .. "]")

                        return function() -- Line: 3533; upvalues: u13 (upval), u0 (upval)
                            u13.unstable_yieldValue("Unmount layout [current: " .. u0 .. "]")
                        end
                    end)

                    u17(function() -- Line: 3539; upvalues: u13 (upval), u0 (upval)
                        u13.unstable_yieldValue("Mount normal [current: " .. u0 .. "]")
                        return function() -- Line: 3543; upvalues: u13 (upval), u0 (upval)
                            u13.unstable_yieldValue("Unmount normal [current: " .. u0 .. "]")
                        end
                    end)

                    return nil
                end

                u26(function()
                    -- Line: 3552
                    -- upvalues: u12 (upval), u4 (upval), Counter (val), u13 (upval), expect (upval), u0 (ref)
                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 0}
                        ),
                        function() -- Line: 3553; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Mount layout [current: 0]", "Sync effect"})
                    expect(u0).toEqual("0")

                    u12.render(
                        u4.createElement(
                            Counter,
                            {count = 1}
                        ),
                        function() -- Line: 3561; upvalues: u13 (upval)
                            return u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({
                        "Mount normal [current: 0]",
                        "Unmount layout [current: 0]",
                        "Mount layout [current: 1]",
                        "Sync effect",
                    })

                    expect(u0).toEqual("1")
                end)

                ;(expect(u13)).toHaveYielded({"Unmount normal [current: 1]", "Mount normal [current: 1]"})
            end
        )

        xit(
            "catches errors thrown in useLayoutEffect",
            function()
                -- Line: 3581
                -- upvalues: u4 (upval), u13 (upval), span (upval), u18 (upval), u12 (upval), expect (upval)
                local v1 = u4.Component:extend("ErrorBoundary")

                function v1.init(a1) -- Line: 3583
                    a1.state = {}
                end

                function v1.getDerivedStateFromError(a1) -- Line: 3587; upvalues: u13 (upval)
                    u13.unstable_yieldValue("ErrorBoundary static getDerivedStateFromError")
                    return {error = a1}
                end

                local function Component(a1) -- Line: 3593; upvalues: u13 (upval), u4 (upval), span (upval)
                    local id = a1.id
                    u13.unstable_yieldValue("Component render " .. id)

                    return u4.createElement(
                        span,
                        {prop = id}
                    )
                end

                function v1.render(a1) -- Line: 3599; upvalues: u13 (upval), u4 (upval), Component (val)
                    local children = a1.props.children
                    local id = a1.props.id
                    local fallbackID = a1.props.fallbackID

                    if a1.state.error then
                        u13.unstable_yieldValue(id .. " render error")
                        return u4.createElement(
                            Component,
                            {id = fallbackID}
                        )
                    end

                    u13.unstable_yieldValue(id .. " render success")

                    return children
                end

                u12.render(
                    u4.createElement(
                        v1,
                        {id = "OuterBoundary", fallbackID = "OuterFallback"},
                        {
                            u4.createElement(
                                Component,
                                {id = "sibling"}
                            ),
                            u4.createElement(
                                v1,
                                {id = "InnerBoundary", fallbackID = "InnerFallback"},
                                u4.createElement(function()
                                    -- Line: 3614
                                    -- upvalues: u18 (upval), u13 (upval), u4 (upval), span (upval)
                                    u18(
                                        function() -- Line: 3615; upvalues: u13 (upval)
                                            return function() -- Line: 3616; upvalues: u13 (upval)
                                                u13.unstable_yieldValue("BrokenLayoutEffectDestroy useLayoutEffect destroy")
                                                error("Expected")
                                            end
                                        end,
                                        {}
                                    )

                                    u13.unstable_yieldValue("BrokenLayoutEffectDestroy render")

                                    return u4.createElement(
                                        span,
                                        {prop = "broken"}
                                    )
                                end)
                            ),
                        }
                    )
                )

                ;(expect(u13)).toFlushAndYield({
                    "OuterBoundary render success",
                    "Component render sibling",
                    "InnerBoundary render success",
                    "BrokenLayoutEffectDestroy render",
                })

                ;(expect((u12.getChildren()))).toEqual({
                    u4.createElement(
                        span,
                        {id = "sibling"}
                    ),
                    u4.createElement(
                        span,
                        {id = "broken"}
                    ),
                })

                u12.render(
                    u4.createElement(
                        v1,
                        {id = "OuterBoundary", fallbackID = "OuterFallback"},
                        u4.createElement(
                            Component,
                            {id = "sibling"}
                        )
                    )
                )

                ;(expect(u13)).toFlushAndYield({
                    "OuterBoundary render success",
                    "Component render sibling",
                    "BrokenLayoutEffectDestroy useLayoutEffect destroy",
                    "ErrorBoundary static getDerivedStateFromError",
                    "OuterBoundary render error",
                    "Component render OuterFallback",
                })

                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "OuterFallback", children = {}}})
            end
        )
    end
)

describe(
    "useCallback",
    function()
        -- Line: 3675
        -- upvalues: it (val), u4 (ref), Text (val), u15 (ref), u19 (ref), u12 (ref), expect (val), u13 (ref), u26 (ref)
        it(
            "memoizes callback by comparing inputs",
            function()
                -- Line: 3676
                -- upvalues: u4 (upval), Text (upval), u15 (upval), u19 (upval), u12 (upval), expect (upval)
                -- upvalues: u13 (upval), u26 (upval)
                local u2 = u4.createRef()
                local u8 = u4.PureComponent:extend("IncrementButton")

                function u8.increment(a1) -- Line: 3680
                    a1.props.increment()
                end

                function u8.render(a1) -- Line: 3683; upvalues: u4 (upval), Text (upval)
                    return u4.createElement(
                        Text,
                        {text = "Increment"}
                    )
                end

                local u11 = nil

                local function Counter(a1)
                    -- Line: 3690
                    -- upvalues: u15 (upval), u19 (upval), u11 (ref), u4 (upval), u8 (val), u2 (val), Text (upval)
                    local incrementBy = a1.incrementBy
                    local v1, u5 = u15(0)
                    local v2 = {incrementBy}
                    local v3 = u19(
                        function() -- Line: 3693; upvalues: u5 (val), incrementBy (val)
                            return u5(function(a1) -- Line: 3694; upvalues: incrementBy (upval)
                                return a1 + incrementBy
                            end)
                        end,
                        v2
                    )
                    u11 = u4.createElement(
                        u8,
                        {key = "1", increment = v3, ref = u2}
                    )

                    return u4.createElement(
                        u4.Fragment,
                        {},
                        {
                            u11,
                            (u4.createElement(
                                Text,
                                {key = "2", text = "Count: " .. v1}
                            )),
                        }
                    )
                end

                u12.render(
                    u4.createElement(
                        Counter,
                        {incrementBy = 1}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Increment", "Count: 0"})

                ;(expect((u12.getChildren()))).toEqual({
                    {type = "span", hidden = false, prop = "Increment", children = {}},
                    {type = "span", hidden = false, prop = "Count: 0", children = {}},
                })

                u26(function() -- Line: 3720; upvalues: u2 (val), u11 (ref)
                    u2.current.increment(u11)
                end)

                ;(expect(u13)).toHaveYielded({"Count: 1"})

                ;(expect((u12.getChildren()))).toEqual({
                    {type = "span", hidden = false, prop = "Increment", children = {}},
                    {type = "span", hidden = false, prop = "Count: 1", children = {}},
                })

                u12.render(
                    u4.createElement(
                        Counter,
                        {incrementBy = 10}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Increment", "Count: 1"})

                ;(expect((u12.getChildren()))).toEqual({
                    {type = "span", hidden = false, prop = "Increment", children = {}},
                    {type = "span", hidden = false, prop = "Count: 1", children = {}},
                })

                u26(function() -- Line: 3747; upvalues: u2 (val), u11 (ref)
                    u2.current.increment(u11)
                end)

                ;(expect(u13)).toHaveYielded({"Count: 11"})

                ;(expect((u12.getChildren()))).toEqual({
                    {type = "span", hidden = false, prop = "Increment", children = {}},
                    {type = "span", hidden = false, prop = "Count: 11", children = {}},
                })
            end
        )

        it(
            "correctly interprets input changes with nil values",
            function()
                -- Line: 3757
                -- upvalues: u4 (upval), Text (upval), u15 (upval), u19 (upval), u12 (upval), expect (upval)
                -- upvalues: u13 (upval), u26 (upval)
                local u0 = nil
                local u6 = u4.PureComponent:extend("IncrementButton")

                function u6.render(a1) -- Line: 3760; upvalues: u0 (ref), u4 (upval), Text (upval)
                    u0 = a1.props.increment
                    return u4.createElement(
                        Text,
                        {text = "Increment"}
                    )
                end

                local function Counter(a1)
                    -- Line: 3765
                    -- upvalues: u15 (upval), u19 (upval), u4 (upval), u6 (val), Text (upval)
                    local v1
                    local v2 = {}

                    for i, j in string.split(a1.input, "") do
                        v1 = if j == "." then nil else j
                        v2[i] = v1
                    end

                    local v3, u18 = u15(0)

                    return u4.createElement(
                        u4.Fragment,
                        {},
                        u4.createElement(
                            u6,
                            {
                                increment = u19(
                                    function() -- Line: 3773; upvalues: u18 (val), a1 (val)
                                        return u18(function(a1_2) -- Line: 3774; upvalues: a1 (upval)
                                            return a1_2 + a1.incrementBy
                                        end)
                                    end,
                                    v2
                                ),
                            }
                        ),
                        u4.createElement(
                            Text,
                            {text = "Count: " .. v3}
                        )
                    )
                end

                u12.render(
                    u4.createElement(
                        Counter,
                        {input = "A....", incrementBy = 1}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Increment", "Count: 0"})

                ;(expect((u12.getChildren()))).toEqual({
                    {type = "span", hidden = false, prop = "Increment", children = {}},
                    {type = "span", hidden = false, prop = "Count: 0", children = {}},
                })

                u26(u0)
                ;(expect(u13)).toHaveYielded({"Count: 1"})

                ;(expect((u12.getChildren()))).toEqual({
                    {type = "span", hidden = false, prop = "Increment", children = {}},
                    {type = "span", hidden = false, prop = "Count: 1", children = {}},
                })

                u12.render(
                    u4.createElement(
                        Counter,
                        {input = "A....", incrementBy = 10}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Count: 1"})

                ;(expect((u12.getChildren()))).toEqual({
                    {type = "span", hidden = false, prop = "Increment", children = {}},
                    {type = "span", hidden = false, prop = "Count: 1", children = {}},
                })

                u26(u0)
                ;(expect(u13)).toHaveYielded({"Count: 2"})

                ;(expect((u12.getChildren()))).toEqual({
                    {type = "span", hidden = false, prop = "Increment", children = {}},
                    {type = "span", hidden = false, prop = "Count: 2", children = {}},
                })

                u12.render(
                    u4.createElement(
                        Counter,
                        {input = "A...E", incrementBy = 10}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Increment", "Count: 2"})

                ;(expect((u12.getChildren()))).toEqual({
                    {type = "span", hidden = false, prop = "Increment", children = {}},
                    {type = "span", hidden = false, prop = "Count: 2", children = {}},
                })

                u26(u0)
                ;(expect(u13)).toHaveYielded({"Count: 12"})

                ;(expect((u12.getChildren()))).toEqual({
                    {type = "span", hidden = false, prop = "Increment", children = {}},
                    {type = "span", hidden = false, prop = "Count: 12", children = {}},
                })
            end
        )
    end
)

describe(
    "useMemo",
    function()
        -- Line: 3853
        -- upvalues: it (val), u20 (ref), u13 (ref), u4 (ref), Text (val), u12 (ref), expect (val), describe (val)
        -- upvalues: beforeEach (val), jest (val), Parent (val), u15 (ref)
        it(
            "memoizes value by comparing to previous inputs",
            function()
                -- Line: 3854
                -- upvalues: u20 (upval), u13 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval)
                local function CapitalizedText(a1)
                    -- Line: 3855
                    -- upvalues: u20 (upval), u13 (upval), u4 (upval), Text (upval)
                    local text = a1.text
                    return u4.createElement(
                        Text,
                        {
                            text = u20(
                                function() -- Line: 3858; upvalues: u13 (upval), text (val)
                                    u13.unstable_yieldValue("Capitalize '" .. text .. "'")
                                    return string.upper(text)
                                end,
                                {text}
                            ),
                        }
                    )
                end

                u12.render(
                    u4.createElement(
                        CapitalizedText,
                        {text = "hello"}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Capitalize 'hello'", "HELLO"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "HELLO", children = {}}})

                u12.render(
                    u4.createElement(
                        CapitalizedText,
                        {text = "hi"}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Capitalize 'hi'", "HI"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "HI", children = {}}})

                u12.render(
                    u4.createElement(
                        CapitalizedText,
                        {text = "hi"}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"HI"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "HI", children = {}}})

                u12.render(
                    u4.createElement(
                        CapitalizedText,
                        {text = "goodbye"}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Capitalize 'goodbye'", "GOODBYE"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "GOODBYE", children = {}}})
            end
        )

        it(
            "returns multiple input values",
            function()
                -- Line: 3885
                -- upvalues: u20 (upval), u13 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval)
                local function Doubler(a1)
                    -- Line: 3886
                    -- upvalues: u20 (upval), u13 (upval), u4 (upval), Text (upval)
                    -- types: a1: table
                    local x = a1.x
                    local y = a1.y
                    local v1 = {x, y}
                    local v2, v3 = u20(
                        function() -- Line: 3889; upvalues: x (val), y (val), u13 (upval)
                            local v1 = x - y
                            local v2 = x + y

                            u13.unstable_yieldValue("x - y = " .. (tostring(v1)) .. ", x + y = " .. tostring(v2))

                            return v1, v2
                        end,
                        v1
                    )

                    return u4.createElement(
                        Text,
                        {text = (tostring(v2)) .. tostring(v3)}
                    )
                end

                u12.render(
                    u4.createElement(
                        Doubler,
                        {x = 1, y = 2}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"x - y = -1, x + y = 3", "-13"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "-13", children = {}}})

                u12.render(
                    u4.createElement(
                        Doubler,
                        {x = 4, y = 2}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"x - y = 2, x + y = 6", "26"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "26", children = {}}})

                u12.render(
                    u4.createElement(
                        Doubler,
                        {x = 4, y = 2}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"26"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "26", children = {}}})

                u12.render(
                    u4.createElement(
                        Doubler,
                        {x = 8, y = 2}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"x - y = 6, x + y = 10", "610"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "610", children = {}}})
            end
        )

        describe(
            "with ReactEnableAllocationTrims",
            function()
                -- Line: 3923
                -- upvalues: beforeEach (upval), jest (upval), Parent (upval), u4 (upval), u12 (upval), u13 (upval)
                -- upvalues: u20 (upval), it (upval), Text (upval), expect (upval)
                beforeEach(function()
                    -- Line: 3925
                    -- upvalues: jest (upval), Parent (upval), u4 (upval), u12 (upval), u13 (upval), u20 (upval)
                    jest.resetModules()

                    require(Parent.Shared).ReactFeatureFlags.enableAllocationTrims = true
                    u4 = require(Parent.React)
                    u12 = require(Parent.Dev.ReactNoopRenderer)
                    u13 = require(Parent.Scheduler)
                    u20 = u4.useMemo
                end)

                it(
                    "preserves nil and trailing nil return values",
                    function()
                        -- Line: 3934
                        -- upvalues: u20 (upval), u13 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval)
                        local u0 = nil

                        local function Probe(a1)
                            -- Line: 3936
                            -- upvalues: u0 (ref), u20 (upval), u13 (upval), u4 (upval), Text (upval)
                            local pack = table.pack
                            local v1 = u20
                            local v2 = {a1.a, a1.c}
                            u0 = pack(
                                v1(
                                    function() -- Line: 3937; upvalues: u13 (upval), a1 (val)
                                        u13.unstable_yieldValue("compute")
                                        return a1.a, nil, a1.c, nil
                                    end,
                                    v2
                                )
                            )

                            return u4.createElement(
                                Text,
                                {text = tostring(u0.n)}
                            )
                        end

                        u12.render(
                            u4.createElement(
                                Probe,
                                {a = 1, c = 3}
                            )
                        )

                        ;(expect(u13)).toFlushAndYield({"compute", "4"})

                        local v1 = u0
                        ;(expect(v1)).toEqual({n = 4, 1, [3] = 3})

                        u12.render(
                            u4.createElement(
                                Probe,
                                {a = 1, c = 3}
                            )
                        )

                        ;(expect(u13)).toFlushAndYield({"4"})

                        v1 = u0
                        ;(expect(v1)).toEqual({n = 4, 1, [3] = 3})

                        u12.render(
                            u4.createElement(
                                Probe,
                                {c = 5}
                            )
                        )

                        ;(expect(u13)).toFlushAndYield({"compute", "4"})

                        v1 = u0
                        ;(expect(v1)).toEqual({n = 4, [3] = 5})
                    end
                )

                it(
                    "memoizes nil, table, and zero return values",
                    function()
                        -- Line: 3957
                        -- upvalues: u20 (upval), u13 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval)
                        local u0 = nil
                        local u1 = nil
                        local u2 = nil

                        local function Probe(a1)
                            -- Line: 3959
                            -- upvalues: u20 (upval), u13 (upval), u0 (ref), u1 (ref), u2 (ref), u4 (upval)
                            -- upvalues: Text (upval)
                            local pack = table.pack
                            local v1 = u20
                            local v2 = {a1.input}
                            u0 = pack(
                                v1(
                                    function() -- Line: 3960; upvalues: u13 (upval)
                                        u13.unstable_yieldValue("compute nil")
                                        return nil
                                    end,
                                    v2
                                )
                            ).n
                            v1 = u20
                            v2 = {a1.input}
                            u1 = v1(
                                function() -- Line: 3965; upvalues: u13 (upval), a1 (val)
                                    u13.unstable_yieldValue("compute table")
                                    return {n = 2, value = a1.input}
                                end,
                                v2
                            )
                            local _select = select
                            v2 = u20
                            local v3 = {a1.input}
                            u2 = _select(
                                "#",
                                v2(
                                    function() -- Line: 3972; upvalues: u13 (upval)
                                        u13.unstable_yieldValue("compute zero")
                                    end,
                                    v3
                                )
                            )

                            return u4.createElement(
                                Text,
                                {text = a1.input}
                            )
                        end

                        u12.render(
                            u4.createElement(
                                Probe,
                                {input = "A"}
                            )
                        )

                        ;(expect(u13)).toFlushAndYield({"compute nil", "compute table", "compute zero", "A"})

                        local v1 = u1
                        expect(u0).toBe(1)
                        expect(v1).toEqual({n = 2, value = "A"})
                        expect(u2).toBe(0)

                        u12.render(
                            u4.createElement(
                                Probe,
                                {input = "A"}
                            )
                        )

                        ;(expect(u13)).toFlushAndYield({"A"})
                        expect(u0).toBe(1)
                        expect(u1).toBe(v1)
                        expect(u2).toBe(0)

                        u12.render(
                            u4.createElement(
                                Probe,
                                {input = "B"}
                            )
                        )

                        ;(expect(u13)).toFlushAndYield({"compute nil", "compute table", "compute zero", "B"})
                        expect(u1).toEqual({n = 2, value = "B"})
                    end
                )
            end
        )

        it(
            "always re-computes if no inputs are provided",
            function()
                -- Line: 4009
                -- upvalues: u20 (upval), u4 (upval), Text (upval), u13 (upval), u12 (upval), expect (upval)
                local function LazyCompute(a1) -- Line: 4010; upvalues: u20 (upval), u4 (upval), Text (upval)
                    return u4.createElement(
                        Text,
                        {text = u20(a1.compute)}
                    )
                end

                local function computeA() -- Line: 4015; upvalues: u13 (upval)
                    u13.unstable_yieldValue("compute A")
                    return "A"
                end

                u12.render(
                    u4.createElement(
                        LazyCompute,
                        {compute = computeA}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"compute A", "A"})

                u12.render(
                    u4.createElement(
                        LazyCompute,
                        {compute = computeA}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"compute A", "A"})

                u12.render(
                    u4.createElement(
                        LazyCompute,
                        {compute = computeA}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"compute A", "A"})

                u12.render(
                    u4.createElement(
                        LazyCompute,
                        {
                            compute = function() -- Line: 4020; upvalues: u13 (upval)
                                u13.unstable_yieldValue("compute B")
                                return "B"
                            end,
                        }
                    )
                )

                ;(expect(u13)).toFlushAndYield({"compute B", "B"})
            end
        )

        it(
            "should not invoke memoized function during re-renders unless inputs change",
            function()
                -- Line: 4040
                -- upvalues: u20 (upval), u15 (upval), u4 (upval), Text (upval), u13 (upval), u12 (upval)
                -- upvalues: expect (upval)
                local function LazyCompute(a1)
                    -- Line: 4041
                    -- upvalues: u20 (upval), u15 (upval), u4 (upval), Text (upval)
                    local v1
                    local v2 = u20
                    local v3 = {a1.input}
                    v2 = v2(
                        function() -- Line: 4042; upvalues: a1 (val)
                            return a1.compute(a1.input)
                        end,
                        v3
                    )
                    v1, v3 = u15(0)

                    if v1 < 3 then
                        v3(v1 + 1)
                    end

                    return u4.createElement(
                        Text,
                        {text = v2}
                    )
                end

                local function compute(a1) -- Line: 4052; upvalues: u13 (upval)
                    u13.unstable_yieldValue("compute " .. a1)
                    return a1
                end

                u12.render(
                    u4.createElement(
                        LazyCompute,
                        {input = "A", compute = compute}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"compute A", "A"})

                u12.render(
                    u4.createElement(
                        LazyCompute,
                        {input = "A", compute = compute}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"A"})

                u12.render(
                    u4.createElement(
                        LazyCompute,
                        {input = "B", compute = compute}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"compute B", "B"})
            end
        )

        it(
            "correctly interprets input changes with nil values",
            function()
                -- Line: 4075
                -- upvalues: u20 (upval), u4 (upval), Text (upval), u13 (upval), u12 (upval), expect (upval)
                local function LazyCompute(a1) -- Line: 4076; upvalues: u20 (upval), u4 (upval), Text (upval)
                    local v1
                    local v2 = {}

                    for i, j in string.split(a1.input, "") do
                        v1 = if j == "." then nil else j
                        v2[i] = v1
                    end

                    return u4.createElement(
                        Text,
                        {
                            text = u20(
                                function() -- Line: 4083; upvalues: a1 (val)
                                    return a1.compute(a1.input)
                                end,
                                v2
                            ),
                        }
                    )
                end

                local function compute(a1) -- Line: 4089; upvalues: u13 (upval)
                    u13.unstable_yieldValue("compute " .. a1)
                    return a1
                end

                u12.render(
                    u4.createElement(
                        LazyCompute,
                        {input = "A....", compute = compute}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"compute A....", "A...."})

                u12.render(
                    u4.createElement(
                        LazyCompute,
                        {input = "A...E", compute = compute}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"compute A...E", "A...E"})

                u12.render(
                    u4.createElement(
                        LazyCompute,
                        {input = "ABCDE", compute = compute}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"compute ABCDE", "ABCDE"})

                u12.render(
                    u4.createElement(
                        LazyCompute,
                        {input = "....E", compute = compute}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"compute ....E", "....E"})

                u12.render(
                    u4.createElement(
                        LazyCompute,
                        {input = "..C..", compute = compute}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"compute ..C..", "..C.."})
            end
        )
    end
)

describe(
    "useRef",
    function()
        -- Line: 4122
        -- upvalues: it (val), u21 (ref), setTimeout (ref), u17 (ref), clearTimeout (ref), u19 (ref), u13 (ref)
        -- upvalues: u26 (ref), u12 (ref), u4 (ref), expect (val), jest (val), u15 (ref), Text (val)
        it(
            "creates a ref object initialized with the provided value",
            function()
                -- Line: 4124
                -- upvalues: u21 (upval), setTimeout (upval), u17 (upval), clearTimeout (upval), u19 (upval)
                -- upvalues: u13 (upval), u26 (upval), u12 (upval), u4 (upval), expect (upval), jest (upval)
                local function useDebouncedCallback(a1, a2, a3)
                    -- Line: 4125
                    -- upvalues: u21 (upval), setTimeout (upval), u17 (upval), clearTimeout (upval), u19 (upval)
                    local u8 = u21(
                        setTimeout(
                            function() -- Line: 4127
                            end,
                            0
                        )
                    )
                    u17(
                        function() -- Line: 4128; upvalues: u8 (val), clearTimeout (upval)
                            return function() -- Line: 4129; upvalues: u8 (upval), clearTimeout (upval)
                                if typeof(u8.current) == "table" then
                                    clearTimeout(u8.current)
                                end
                            end
                        end,
                        {}
                    )

                    return u19(
                        u19(
                            function(...)
                                -- Line: 4135
                                -- upvalues: u8 (val), clearTimeout (upval), setTimeout (upval), a1 (val), a2 (val)
                                if typeof(u8.current) == "table" then
                                    clearTimeout(u8.current)
                                end

                                u8.current = setTimeout(a1, a2, ...)
                            end,
                            {a1, a2}
                        ),
                        a3
                    )
                end

                local u1 = nil

                local function App() -- Line: 4148; upvalues: u1 (ref), useDebouncedCallback (val), u13 (upval)
                    u1 = useDebouncedCallback(
                        function(a1) -- Line: 4149; upvalues: u13 (upval)
                            u13.unstable_yieldValue("ping: " .. a1)
                        end,
                        100,
                        {}
                    )
                    return nil
                end

                u26(function() -- Line: 4155; upvalues: u12 (upval), u4 (upval), App (val)
                    u12.render(u4.createElement(App))
                end)

                expect(u13).toHaveYielded({})
                u1(1)
                u1(2)
                u1(3)
                expect(u13).toHaveYielded({})
                jest.advanceTimersByTime(100)
                ;(expect(u13)).toHaveYielded({"ping: 3"})
                u1(4)
                jest.advanceTimersByTime(20)
                expect(u13).toHaveYielded({})
                u1(5)
                expect(u13).toHaveYielded({})
                u1(6)
                expect(u13).toHaveYielded({})
                jest.advanceTimersByTime(80)
                expect(u13).toHaveYielded({})
                jest.advanceTimersByTime(20)
                ;(expect(u13)).toHaveYielded({"ping: 6"})
            end
        )

        it(
            "should return the same ref during re-renders",
            function()
                -- Line: 4185
                -- upvalues: u21 (upval), u15 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval)
                -- upvalues: u13 (upval)
                local function Counter() -- Line: 4186; upvalues: u21 (upval), u15 (upval), u4 (upval), Text (upval)
                    local val = u21("val")
                    local v1, v2 = u15(0)

                    if u15(val) ~= val then
                        error("should never change")
                    end

                    if v1 < 3 then
                        v2(v1 + 1)
                    end

                    return u4.createElement(
                        Text,
                        {text = val.current}
                    )
                end

                u12.render(u4.createElement(Counter))
                ;(expect(u13)).toFlushAndYield({"val"})
                u12.render(u4.createElement(Counter))
                ;(expect(u13)).toFlushAndYield({"val"})
            end
        )
    end
)

describe(
    "useBinding",
    function()
        -- Line: 4211
        -- upvalues: it (val), u22 (ref), setTimeout (ref), u17 (ref), clearTimeout (ref), u19 (ref), u13 (ref)
        -- upvalues: u26 (ref), u12 (ref), u4 (ref), expect (val), jest (val), u15 (ref), Text (val)
        it(
            "creates a binding object initialized with the provided value",
            function()
                -- Line: 4213
                -- upvalues: u22 (upval), setTimeout (upval), u17 (upval), clearTimeout (upval), u19 (upval)
                -- upvalues: u13 (upval), u26 (upval), u12 (upval), u4 (upval), expect (upval), jest (upval)
                local function useDebouncedCallback(a1, a2, a3)
                    -- Line: 4214
                    -- upvalues: u22 (upval), setTimeout (upval), u17 (upval), clearTimeout (upval), u19 (upval)
                    local u8, u9 = u22(
                        setTimeout(
                            function() -- Line: 4216
                            end,
                            0
                        )
                    )
                    u17(
                        function() -- Line: 4217; upvalues: u8 (val), clearTimeout (upval)
                            return function() -- Line: 4218; upvalues: u8 (upval), clearTimeout (upval)
                                if typeof((u8:getValue())) == "table" then
                                    clearTimeout(u8:getValue())
                                end
                            end
                        end,
                        {}
                    )

                    return u19(
                        u19(
                            function(...)
                                -- Line: 4224
                                -- upvalues: u8 (val), clearTimeout (upval), u9 (val), setTimeout (upval), a1 (val)
                                -- upvalues: a2 (val)
                                if typeof((u8:getValue())) == "table" then
                                    clearTimeout(u8:getValue())
                                end

                                u9(setTimeout(a1, a2, ...))
                            end,
                            {a1, a2}
                        ),
                        a3
                    )
                end

                local u1 = nil

                local function App() -- Line: 4237; upvalues: u1 (ref), useDebouncedCallback (val), u13 (upval)
                    u1 = useDebouncedCallback(
                        function(a1) -- Line: 4238; upvalues: u13 (upval)
                            u13.unstable_yieldValue("ping: " .. a1)
                        end,
                        100,
                        {}
                    )
                    return nil
                end

                u26(function() -- Line: 4244; upvalues: u12 (upval), u4 (upval), App (val)
                    u12.render(u4.createElement(App))
                end)

                expect(u13).toHaveYielded({})
                u1(1)
                u1(2)
                u1(3)
                expect(u13).toHaveYielded({})
                jest.advanceTimersByTime(100)
                ;(expect(u13)).toHaveYielded({"ping: 3"})
                u1(4)
                jest.advanceTimersByTime(20)
                expect(u13).toHaveYielded({})
                u1(5)
                expect(u13).toHaveYielded({})
                u1(6)
                expect(u13).toHaveYielded({})
                jest.advanceTimersByTime(80)
                expect(u13).toHaveYielded({})
                jest.advanceTimersByTime(20)
                ;(expect(u13)).toHaveYielded({"ping: 6"})
            end
        )

        it(
            "should return the same binding value during re-renders",
            function()
                -- Line: 4274
                -- upvalues: u22 (upval), u15 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval)
                -- upvalues: u13 (upval)
                local function Counter() -- Line: 4275; upvalues: u22 (upval), u15 (upval), u4 (upval), Text (upval)
                    local val = u22("val")
                    local v1, v2 = u15(0)

                    if u15(val) ~= val then
                        error("should never change")
                    end

                    if v1 < 3 then
                        v2(v1 + 1)
                    end

                    return u4.createElement(
                        Text,
                        {text = val:getValue()}
                    )
                end

                u12.render(u4.createElement(Counter))
                ;(expect(u13)).toFlushAndYield({"val"})
                u12.render(u4.createElement(Counter))
                ;(expect(u13)).toFlushAndYield({"val"})
            end
        )
    end
)

describe(
    "useImperativeHandle",
    function()
        -- Line: 4300
        -- upvalues: it (val), u16 (ref), u23 (ref), u4 (ref), Text (val), u24 (ref), u12 (ref), expect (val), u13 (ref)
        -- upvalues: u26 (ref)
        it(
            "does not update when deps are the same",
            function()
                -- Line: 4301
                -- upvalues: u16 (upval), u23 (upval), u4 (upval), Text (upval), u24 (upval), u12 (upval)
                -- upvalues: expect (upval), u13 (upval), u26 (upval)
                local function reducer_(a1, a2) -- Line: 4305; types: a1: number
                    if a2 == "INCREMENT" then
                        return a1 + 1
                    end

                    return a1
                end

                local v1 = u24(function(a1, a2)
                    -- Line: 4313
                    -- upvalues: u16 (upval), reducer_ (val), u23 (upval), u4 (upval), Text (upval)
                    local u5, u6 = u16(reducer_, 0)
                    u23(
                        a2,
                        function() -- Line: 4315; upvalues: u5 (val), u6 (val)
                            return {count = u5, dispatch = u6}
                        end,
                        {}
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. u5}
                    )
                end)
                local u8 = u4.createRef()

                u12.render(
                    u4.createElement(
                        v1,
                        {ref = u8}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Count: 0"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                expect(u8.current.count).toEqual(0)

                u26(function() -- Line: 4331; upvalues: u8 (val)
                    u8.current.dispatch("INCREMENT")
                end)

                ;(expect(u13)).toHaveYielded({"Count: 1"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                expect(u8.current.count).toEqual(0)
            end
        )

        it(
            "automatically updates when deps are not specified",
            function()
                -- Line: 4341
                -- upvalues: u16 (upval), u23 (upval), u4 (upval), Text (upval), u24 (upval), u12 (upval)
                -- upvalues: expect (upval), u13 (upval), u26 (upval)
                local function reducer_(a1, a2) -- Line: 4345; types: a1: number
                    if a2 == "INCREMENT" then
                        return a1 + 1
                    end

                    return a1
                end

                local v1 = u24(function(a1, a2)
                    -- Line: 4353
                    -- upvalues: u16 (upval), reducer_ (val), u23 (upval), u4 (upval), Text (upval)
                    local u5, u6 = u16(reducer_, 0)
                    u23(
                        a2,
                        function() -- Line: 4355; upvalues: u5 (val), u6 (val)
                            return {count = u5, dispatch = u6}
                        end
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. u5}
                    )
                end)
                local u8 = u4.createRef()

                u12.render(
                    u4.createElement(
                        v1,
                        {ref = u8}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Count: 0"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                expect(u8.current.count).toEqual(0)

                u26(function() -- Line: 4371; upvalues: u8 (val)
                    u8.current.dispatch("INCREMENT")
                end)

                ;(expect(u13)).toHaveYielded({"Count: 1"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                expect(u8.current.count).toEqual(1)
            end
        )

        it(
            "updates when deps are different",
            function()
                -- Line: 4379
                -- upvalues: u16 (upval), u23 (upval), u4 (upval), Text (upval), u24 (upval), u12 (upval)
                -- upvalues: expect (upval), u13 (upval), u26 (upval)
                local function reducer_(a1, a2) -- Line: 4383; types: a1: number
                    if a2 == "INCREMENT" then
                        return a1 + 1
                    end

                    return a1
                end

                local u1 = 0
                local v1 = u24(function(a1, a2)
                    -- Line: 4392
                    -- upvalues: u16 (upval), reducer_ (val), u23 (upval), u1 (ref), u4 (upval), Text (upval)
                    local u5, u6 = u16(reducer_, 0)
                    local v1 = {u5}

                    u23(
                        a2,
                        function() -- Line: 4394; upvalues: u1 (upval), u5 (val), u6 (val)
                            u1 = u1 + 1
                            return {count = u5, dispatch = u6}
                        end,
                        v1
                    )

                    return u4.createElement(
                        Text,
                        {text = "Count: " .. u5}
                    )
                end)
                local u9 = u4.createRef()

                u12.render(
                    u4.createElement(
                        v1,
                        {ref = u9}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Count: 0"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 0", children = {}}})
                expect(u9.current.count).toEqual(0)
                expect(u1).toEqual(1)

                u26(function() -- Line: 4414; upvalues: u9 (val)
                    u9.current.dispatch("INCREMENT")
                end)

                ;(expect(u13)).toHaveYielded({"Count: 1"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                expect(u9.current.count).toEqual(1)
                expect(u1).toEqual(2)

                u12.render(
                    u4.createElement(
                        v1,
                        {ref = u9}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"Count: 1"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "Count: 1", children = {}}})
                expect(u9.current.count).toEqual(1)
                expect(u1).toEqual(2)
            end
        )
    end
)

describe(
    "progressive enhancement (not supported)",
    function()
        -- Line: 4569
        -- upvalues: it (val), u15 (ref), u4 (ref), Text (val), u12 (ref), expect (val), u13 (ref), u26 (ref), u17 (ref)
        it(
            "mount additional state",
            function()
                -- Line: 4570
                -- upvalues: u15 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval), u13 (upval)
                -- upvalues: u26 (upval)
                local u0 = nil
                local u1 = nil

                local function App(a1)
                    -- Line: 4575
                    -- upvalues: u15 (upval), u0 (ref), u1 (ref), u4 (upval), Text (upval)
                    local v1, v2 = u15(0)
                    local v3, v4 = u15(0)
                    u0 = v2
                    u1 = v4
                    local v5 = nil

                    if not a1.loadC then
                        v5 = "[not loaded]"
                    else
                        u15(0)
                    end

                    return u4.createElement(
                        Text,
                        {
                            text = string.format("A: %s, B: %s, C: %s", tostring(v1), tostring(v3), (tostring(v5))),
                        }
                    )
                end

                u12.render(
                    u4.createElement(
                        App,
                        {loadC = false}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"A: 0, B: 0, C: [not loaded]"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "A: 0, B: 0, C: [not loaded]", children = {}}})

                u26(function() -- Line: 4604; upvalues: u0 (ref), u1 (ref)
                    u0(2)
                    u1(3)
                end)

                ;(expect(u13)).toHaveYielded({"A: 2, B: 3, C: [not loaded]"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "A: 2, B: 3, C: [not loaded]", children = {}}})

                u12.render(
                    u4.createElement(
                        App,
                        {loadC = true}
                    )
                )

                ;(expect(function() -- Line: 4615; upvalues: expect (upval), u13 (upval)
                    expect(function() -- Line: 4616; upvalues: expect (upval), u13 (upval)
                        (expect(u13)).toFlushAndYield({"A: 2, B: 3, C: 0"})
                    end).toThrow("Rendered more hooks than during the previous render")
                end)).toErrorDev({
                    "Warning: React has detected a change in the order of Hooks called by App. This will lead to bugs and errors if not fixed. For more information, read the Rules of Hooks: https://reactjs.org/link/rules-of-hooks\n\n   Previous render            Next render\n   ------------------------------------------------------\n1. useState                   useState\n2. useState                   useState\n3. undefined                  useState\n   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n\n",
                })
            end
        )

        it(
            "unmount state",
            function()
                -- Line: 4639
                -- upvalues: u15 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval), u13 (upval)
                -- upvalues: u26 (upval)
                local u0 = nil
                local u1 = nil
                local u2 = nil

                local function App(a1)
                    -- Line: 4644
                    -- upvalues: u15 (upval), u0 (ref), u1 (ref), u2 (ref), u4 (upval), Text (upval)
                    local v1
                    local v2, v3 = u15(0)
                    local v4, v5 = u15(0)
                    u0 = v3
                    u1 = v5

                    if not a1.loadC then
                        v1 = "[not loaded]"
                    else
                        local v6, v7 = u15(0)
                        v1 = v6
                        u2 = v7
                    end

                    return u4.createElement(
                        Text,
                        {
                            text = string.format("A: %s, B: %s, C: %s", tostring(v2), tostring(v4), (tostring(v1))),
                        }
                    )
                end

                u12.render(
                    u4.createElement(
                        App,
                        {loadC = true}
                    )
                )

                ;(expect(u13)).toFlushAndYield({"A: 0, B: 0, C: 0"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "A: 0, B: 0, C: 0", children = {}}})

                u26(function() -- Line: 4673; upvalues: u0 (ref), u1 (ref), u2 (ref)
                    u0(2)
                    u1(3)
                    u2(4)
                end)

                ;(expect(u13)).toHaveYielded({"A: 2, B: 3, C: 4"})
                ;(expect((u12.getChildren()))).toEqual({{type = "span", hidden = false, prop = "A: 2, B: 3, C: 4", children = {}}})

                u12.render(
                    u4.createElement(
                        App,
                        {loadC = false}
                    )
                )

                expect(u13).toFlushAndThrow("Rendered fewer hooks than expected. This may be caused by an accidental early return statement.")
            end
        )

        it(
            "unmount effects",
            function()
                -- Line: 4687
                -- upvalues: u17 (upval), u13 (upval), u26 (upval), u12 (upval), u4 (upval), expect (upval)
                local function App(a1) -- Line: 4688; upvalues: u17 (upval), u13 (upval)
                    u17(
                        function() -- Line: 4689; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Mount A")
                            return function() -- Line: 4691; upvalues: u13 (upval)
                                u13.unstable_yieldValue("Unmount A")
                            end
                        end,
                        {}
                    )

                    if a1.showMore then
                        u17(
                            function() -- Line: 4697; upvalues: u13 (upval)
                                u13.unstable_yieldValue("Mount B")
                                return function() -- Line: 4699; upvalues: u13 (upval)
                                    u13.unstable_yieldValue("Unmount B")
                                end
                            end,
                            {}
                        )
                    end

                    return nil
                end

                u26(function()
                    -- Line: 4708
                    -- upvalues: u12 (upval), u4 (upval), App (val), u13 (upval), expect (upval)
                    u12.render(
                        u4.createElement(
                            App,
                            {showMore = false}
                        ),
                        function() -- Line: 4709; upvalues: u13 (upval)
                            u13.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u13)).toFlushAndYieldThrough({"Sync effect"})
                end)

                ;(expect(u13)).toHaveYielded({"Mount A"})

                u26(function()
                    -- Line: 4717
                    -- upvalues: u12 (upval), u4 (upval), App (val), expect (upval), u13 (upval)
                    u12.render(
                        u4.createElement(
                            App,
                            {showMore = true}
                        )
                    )

                    ;(expect(function() -- Line: 4719; upvalues: expect (upval), u13 (upval)
                        expect(function() -- Line: 4720; upvalues: expect (upval), u13 (upval)
                            expect(u13).toFlushAndYield({})
                        end).toThrow("Rendered more hooks than during the previous render")
                    end)).toErrorDev({
                        "Warning: React has detected a change in the order of Hooks called by App. This will lead to bugs and errors if not fixed. For more information, read the Rules of Hooks: https://reactjs.org/link/rules-of-hooks\n\n   Previous render            Next render\n   ------------------------------------------------------\n1. useEffect                  useEffect\n2. undefined                  useEffect\n   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n\n",
                    })
                end)
            end
        )
    end
)

it(
    "eager bailout optimization should always compare to latest rendered reducer",
    function()
        -- Line: 4749
        -- upvalues: u16 (ref), u13 (ref), u17 (ref), u15 (ref), u4 (ref), u26 (ref), u12 (ref), expect (val)
        local u0 = nil
        local u1 = nil

        local function Component(a1) -- Line: 4753; upvalues: u16 (upval), u13 (upval), u17 (upval)
            local count = a1.count
            local v1, u6 = u16(
                function(a1, a2) -- Line: 4757; upvalues: u13 (upval), count (val); types: a2: nil
                    u13.unstable_yieldValue("Reducer: " .. tostring(count))
                    return count
                end,
                -1
            )
            local v2 = {count}

            u17(
                function() -- Line: 4764; upvalues: u13 (upval), count (val), u6 (val)
                    u13.unstable_yieldValue("Effect: " .. tostring(count))
                    u6()
                end,
                v2
            )

            u13.unstable_yieldValue("Render: " .. v1)

            return count
        end

        local function App() -- Line: 4774; upvalues: u0 (ref), u1 (ref), u15 (upval), u4 (upval), Component (val)
            local v1, v2 = u15(1)
            u1 = v2

            return u4.createElement(
                Component,
                {count = v1}
            )
        end

        u26(function() -- Line: 4779; upvalues: u12 (upval), u4 (upval), App (val), expect (upval), u13 (upval)
            u12.render(u4.createElement(App))
            ;(expect(u13)).toFlushAndYield({"Render: -1", "Effect: 1", "Reducer: 1", "Reducer: 1", "Render: 1"})
            expect(u12).toMatchRenderedOutput("1")
        end)

        u26(function() -- Line: 4792; upvalues: u1 (ref)
            u1(2)
        end)

        ;(expect(u13)).toHaveYielded({"Render: 1", "Effect: 2", "Reducer: 2", "Reducer: 2", "Render: 2"})
        expect(u12).toMatchRenderedOutput("2")
    end
)

it(
    "should update latest rendered reducer when a preceding state receives a render phase update",
    function() -- Line: 4870; upvalues: u15 (ref), u16 (ref), u13 (ref), u12 (ref), u4 (ref), expect (val), u26 (ref)
        local u0 = nil
        local u1 = nil

        u12.render(
            u4.createElement(function()
                -- Line: 4874
                -- upvalues: u15 (upval), u0 (ref), u1 (ref), u16 (upval), u13 (upval)
                local u2, v1 = u15(0)
                local v2, v3 = u16(
                    function(a1, a2) -- Line: 4877; upvalues: u2 (val); types: a2: nil
                        return u2
                    end,
                    u2
                )
                u0 = v2
                u1 = v3

                if u2 < 5 then
                    v1(u2 + 1)
                end

                u13.unstable_yieldValue("Step: " .. u2 .. ", Shadow: " .. u0)

                return u0
            end)
        )

        ;(expect(u13)).toFlushAndYield({
            "Step: 0, Shadow: 0",
            "Step: 1, Shadow: 0",
            "Step: 2, Shadow: 0",
            "Step: 3, Shadow: 0",
            "Step: 4, Shadow: 0",
            "Step: 5, Shadow: 0",
        })

        expect(u12).toMatchRenderedOutput("0")

        u26(function() -- Line: 4901; upvalues: u1 (ref)
            return u1()
        end)

        ;(expect(u13)).toHaveYielded({"Step: 5, Shadow: 5"})
        expect(u12).toMatchRenderedOutput("5")
    end
)

it(
    "should process the rest pending updates after a render phase update",
    function() -- Line: 4909; upvalues: u15 (ref), u26 (ref), u12 (ref), u4 (ref), expect (val)
        local u0 = nil
        local u1 = nil

        local function App() -- Line: 4914; upvalues: u15 (upval), u0 (ref), u1 (ref)
            local v1, v2 = u15(false)
            local v3, v4 = u15(false)

            if v1 ~= v3 then
                v4(v1)
            end

            local v5, v6 = u15(false)
            u0 = v2
            u1 = v6

            return string.format("%s%s%s", if not v1 then "a" else "A", if not v3 then "b" else "B", if not v5 then "c" else "C")
        end

        u26(function() -- Line: 4934; upvalues: u12 (upval), u4 (upval), App (val)
            u12.render(u4.createElement(App))
        end)

        expect(u12).toMatchRenderedOutput("abc")

        u26(function() -- Line: 4939; upvalues: u0 (ref), u1 (ref)
            u0(true)
            u1(true)
        end)

        expect(u12).toMatchRenderedOutput("ABC")
    end
)

it(
    "regression test: don't unmount effects on siblings of deleted nodes",
    function() -- Line: 4947; upvalues: u12 (ref), u18 (ref), u13 (ref), u17 (ref), u26 (ref), u4 (ref), expect (val)
        local u2 = u12.createRoot()

        local function Child(a1) -- Line: 4950; upvalues: u18 (upval), u13 (upval), u17 (upval)
            local label = a1.label
            local v1 = {label}

            u18(
                function() -- Line: 4952; upvalues: u13 (upval), label (val)
                    u13.unstable_yieldValue("Mount layout " .. label)
                    return function() -- Line: 4954; upvalues: u13 (upval), label (upval)
                        u13.unstable_yieldValue("Unmount layout " .. label)
                    end
                end,
                v1
            )

            v1 = {label}
            u17(
                function() -- Line: 4958; upvalues: u13 (upval), label (val)
                    u13.unstable_yieldValue("Mount passive " .. label)
                    return function() -- Line: 4960; upvalues: u13 (upval), label (upval)
                        u13.unstable_yieldValue("Unmount passive " .. label)
                    end
                end,
                v1
            )

            return label
        end

        u26(function() -- Line: 4967; upvalues: u2 (val), u4 (upval), Child (val)
            u2.render(
                u4.createElement(
                    u4.Fragment,
                    nil,
                    u4.createElement(
                        Child,
                        {key = "A", label = "A"}
                    ),
                    u4.createElement(
                        Child,
                        {key = "B", label = "B"}
                    )
                )
            )
        end)

        ;(expect(u13)).toHaveYielded({"Mount layout A", "Mount layout B", "Mount passive A", "Mount passive B"})

        u26(function() -- Line: 4986; upvalues: u2 (val), u4 (upval), Child (val)
            u2.render(
                u4.createElement(
                    u4.Fragment,
                    nil,
                    u4.createElement(
                        Child,
                        {key = "B", label = "B"}
                    )
                )
            )
        end)

        ;(expect(u13)).toHaveYielded({"Unmount layout A", "Unmount passive A"})

        u26(function() -- Line: 4998; upvalues: u2 (val)
            u2.render(nil)
        end)

        ;(expect(u13)).toHaveYielded({"Unmount layout B", "Unmount passive B"})
    end
)

it(
    "regression: deleting a tree and unmounting its effects after a reorder",
    function() -- Line: 5004; upvalues: u12 (ref), u17 (ref), u13 (ref), u26 (ref), u4 (ref), expect (val)
        local u2 = u12.createRoot()

        local function Child(a1) -- Line: 5007; upvalues: u17 (upval), u13 (upval)
            local label = a1.label
            local v1 = {label}

            u17(
                function() -- Line: 5009; upvalues: u13 (upval), label (val)
                    u13.unstable_yieldValue("Mount " .. label)
                    return function() -- Line: 5011; upvalues: u13 (upval), label (upval)
                        u13.unstable_yieldValue("Unmount " .. label)
                    end
                end,
                v1
            )

            return label
        end

        u26(function() -- Line: 5018; upvalues: u2 (val), u4 (upval), Child (val)
            u2.render(
                u4.createElement(
                    u4.Fragment,
                    nil,
                    u4.createElement(
                        Child,
                        {key = "A", label = "A"}
                    ),
                    u4.createElement(
                        Child,
                        {key = "B", label = "B"}
                    )
                )
            )
        end)

        ;(expect(u13)).toHaveYielded({"Mount A", "Mount B"})

        u26(function() -- Line: 5033; upvalues: u2 (val), u4 (upval), Child (val)
            u2.render(
                u4.createElement(
                    u4.Fragment,
                    nil,
                    u4.createElement(
                        Child,
                        {key = "B", label = "B"}
                    ),
                    u4.createElement(
                        Child,
                        {key = "A", label = "A"}
                    )
                )
            )
        end)

        expect(u13).toHaveYielded({})

        u26(function() -- Line: 5045; upvalues: u2 (val)
            u2.render(nil)
        end)

        ;(expect(u13)).toHaveYielded({"Unmount B", "Unmount A"})
    end
)

it(
    "effect dependencies are persisted after a render phase update",
    function()
        -- Line: 5057
        -- upvalues: u15 (ref), u17 (ref), u13 (ref), u4 (ref), Text (val), u26 (ref), u12 (ref), expect (val)
        local u0 = nil

        local function Test()
            -- Line: 5059
            -- upvalues: u15 (upval), u17 (upval), u13 (upval), u0 (ref), u4 (upval), Text (upval)
            local u2, u3 = u15(0)
            local v1 = {u2}

            u17(
                function() -- Line: 5061; upvalues: u13 (upval), u2 (val)
                    u13.unstable_yieldValue("Effect: " .. u2)
                end,
                v1
            )

            if u2 > 0 then
                u3(0)
            end

            function u0() -- Line: 5069; upvalues: u3 (val)
                return u3(2)
            end

            return u4.createElement(
                Text,
                {text = string.format("Render: %d", u2)}
            )
        end

        u26(function() -- Line: 5076; upvalues: u12 (upval), u4 (upval), Test (val)
            u12.render(u4.createElement(Test))
        end)

        ;(expect(u13)).toHaveYielded({"Render: 0", "Effect: 0"})

        u26(function() -- Line: 5082; upvalues: u0 (ref)
            u0()
        end)

        ;(expect(u13)).toHaveYielded({"Render: 0"})

        u26(function() -- Line: 5088; upvalues: u0 (ref)
            u0()
        end)

        ;(expect(u13)).toHaveYielded({"Render: 0"})

        u26(function() -- Line: 5094; upvalues: u0 (ref)
            u0()
        end)

        ;(expect(u13)).toHaveYielded({"Render: 0"})
    end
)

describe(
    "eager reducer errors",
    function()
        -- Line: 5101
        -- upvalues: it (val), Parent (val), u16 (ref), u4 (ref), Text (val), u12 (ref), expect (val), u13 (ref)
        it(
            "renders instead of bailing out when the eager reducer throws (ReactFixEagerReducerError)",
            function()
                -- Line: 5104
                -- upvalues: Parent (upval), u16 (upval), u4 (upval), Text (upval), u12 (upval), expect (upval)
                -- upvalues: u13 (upval)
                require(Parent.Shared).ReactFeatureFlags.fixEagerReducerError = true

                local function reducer(a1, a2) -- Line: 5108
                    if a2 == "throw" then
                        error("boom", 0)
                    end

                    return a2
                end

                local u7 = nil

                u12.render(
                    u4.createElement(function()
                        -- Line: 5115
                        -- upvalues: u16 (upval), reducer (val), u7 (ref), u4 (upval), Text (upval)
                        local v1, v2 = u16(reducer, "boom")
                        u7 = v2

                        return u4.createElement(
                            Text,
                            {text = v1}
                        )
                    end)
                )

                ;(expect(u13)).toFlushAndYield({"boom"})
                u7("throw")

                expect(function() -- Line: 5124; upvalues: u13 (upval)
                    u13.unstable_flushAllWithoutAsserting()
                end).toThrow("boom")
            end
        )
    end
)