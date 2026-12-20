-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactHooksRecycling-internal.spec"]
-- Decompile time: 58.28 ms

local Parent = script.Parent.Parent.Parent
local Array = require(Parent.LuauPolyfill).Array
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local describe = JestGlobals.describe
local it = JestGlobals.it
local u17 = nil
local u18 = nil
local u19 = nil
local u20 = nil
local u21 = nil
local u22 = nil
local u23 = nil

local function span(a1) -- Line: 22
    return {type = "span", hidden = false, children = {}, prop = a1}
end

local function Text(a1) -- Line: 26; upvalues: u17 (ref)
    return u17.createElement(
        "span",
        {prop = a1.text}
    )
end

local function logEffect(a1) -- Line: 30; upvalues: u19 (ref); types: a1: string
    u19.unstable_yieldValue(a1 .. " create")
    return function() -- Line: 32; upvalues: u19 (upval), a1 (val)
        u19.unstable_yieldValue(a1 .. " destroy")
    end
end

local function clearEffectLog() -- Line: 38; upvalues: Array (val), u19 (ref)
    return Array.filter(
        u19.unstable_clearYields(),
        function(a1) -- Line: 39
            return string.find(a1, "^render") == nil
        end
    )
end

describe(
    "with ReactEnableHookDoubleBuffering",
    function()
        -- Line: 44
        -- upvalues: beforeEach (val), jest (val), Parent (val), u17 (ref), u18 (ref), u19 (ref), u20 (ref), u21 (ref)
        -- upvalues: u22 (ref), u23 (ref), it (val), Text (val), expect (val), clearEffectLog (val)
        beforeEach(function()
            -- Line: 45
            -- upvalues: jest (upval), Parent (upval), u17 (upval), u18 (upval), u19 (upval), u20 (upval), u21 (upval)
            -- upvalues: u22 (upval), u23 (upval)
            jest.resetModules()

            require(Parent.Shared).ReactFeatureFlags.enableHookDoubleBuffering = true
            u17 = require(Parent.React)
            u18 = require(Parent.Dev.ReactNoopRenderer)
            u19 = require(Parent.Scheduler)
            u20 = u18.act
            u21 = u17.useState
            u22 = u17.useEffect
            u23 = u17.useLayoutEffect
        end)

        it(
            "keeps effects intact after a bailout shares the effect ring",
            function()
                -- Line: 57
                -- upvalues: u21 (upval), u19 (upval), u22 (upval), u23 (upval), u17 (upval), Text (upval), u20 (upval)
                -- upvalues: u18 (upval), expect (upval), clearEffectLog (upval)
                local u0 = nil
                local u1 = false

                local function Counter(a1)
                    -- Line: 60
                    -- upvalues: u21 (upval), u0 (ref), u19 (upval), u22 (upval), u23 (upval), u1 (ref), u17 (upval)
                    -- upvalues: Text (upval)
                    local u3, v1 = u21(0)
                    u0 = v1

                    u19.unstable_yieldValue("render " .. u3)

                    local v2 = {u3}
                    u22(
                        function() -- Line: 64; upvalues: u3 (val), u19 (upval)
                            local u2 = "passive " .. u3
                            u19.unstable_yieldValue(u2 .. " create")

                            return function() -- Line: 32; upvalues: u19 (upval), u2 (val)
                                u19.unstable_yieldValue(u2 .. " destroy")
                            end
                        end,
                        v2
                    )

                    v2 = {u3}
                    u23(
                        function() -- Line: 67; upvalues: u3 (val), u19 (upval)
                            local u2 = "layout " .. u3
                            u19.unstable_yieldValue(u2 .. " create")

                            return function() -- Line: 32; upvalues: u19 (upval), u2 (val)
                                u19.unstable_yieldValue(u2 .. " destroy")
                            end
                        end,
                        v2
                    )

                    local v3 = u22
                    v2 = {a1.label}

                    v3(
                        function() -- Line: 70; upvalues: a1 (val), u19 (upval)
                            local u3 = "label " .. a1.label
                            u19.unstable_yieldValue(u3 .. " create")

                            return function() -- Line: 32; upvalues: u19 (upval), u3 (val)
                                u19.unstable_yieldValue(u3 .. " destroy")
                            end
                        end,
                        v2
                    )

                    if u1 then
                        u1 = false
                        error("oops")
                    end

                    return u17.createElement(
                        Text,
                        {text = a1.label .. u3}
                    )
                end

                u20(function() -- Line: 80; upvalues: u18 (upval), u17 (upval), Counter (val)
                    u18.render(
                        u17.createElement(
                            Counter,
                            {label = "a"}
                        )
                    )
                end)

                ;(expect((clearEffectLog()))).toEqual({"layout 0 create", "passive 0 create", "label a create"})

                u20(function() -- Line: 91; upvalues: u0 (ref)
                    u0(1)
                    u0(0)
                end)

                expect(clearEffectLog()).toEqual({})

                u1 = true
                u20(function() -- Line: 100; upvalues: u0 (ref)
                    u0(2)
                end)

                ;(expect((clearEffectLog()))).toEqual({"layout 0 destroy", "layout 2 create", "passive 0 destroy", "passive 2 create"})

                u20(function() -- Line: 110; upvalues: u18 (upval), u17 (upval), Counter (val)
                    u18.render(
                        u17.createElement(
                            Counter,
                            {label = "b"}
                        )
                    )
                end)

                ;(expect((clearEffectLog()))).toEqual({"label a destroy", "label b create"})
                ;(expect((u18.getChildren()))).toEqual({{type = "span", hidden = false, prop = "b2", children = {}}})

                u20(function() -- Line: 116; upvalues: u18 (upval)
                    u18.render(nil)
                end)

                ;(expect((clearEffectLog()))).toEqual({"layout 2 destroy", "passive 2 destroy", "label b destroy"})
            end
        )

        it(
            "recovers when a render phase update re-render pass throws mid-pass",
            function()
                -- Line: 126
                -- upvalues: u21 (upval), u22 (upval), u19 (upval), u23 (upval), u17 (upval), Text (upval), u20 (upval)
                -- upvalues: u18 (upval), expect (upval)
                local u0 = false

                local function Comp(a1)
                    -- Line: 128
                    -- upvalues: u21 (upval), u22 (upval), u19 (upval), u0 (ref), u23 (upval), u17 (upval), Text (upval)
                    local u3, v1 = u21(0)

                    if u3 < a1.target then
                        v1(u3 + 1)
                    end

                    local v2 = {u3}
                    u22(
                        function() -- Line: 133; upvalues: u3 (val), u19 (upval)
                            local u2 = "passive " .. u3
                            u19.unstable_yieldValue(u2 .. " create")

                            return function() -- Line: 32; upvalues: u19 (upval), u2 (val)
                                u19.unstable_yieldValue(u2 .. " destroy")
                            end
                        end,
                        v2
                    )

                    if u0 and u3 == a1.target then
                        u0 = false
                        error("oops")
                    end

                    v2 = {u3}
                    u23(
                        function() -- Line: 140; upvalues: u3 (val), u19 (upval)
                            local u2 = "layout " .. u3
                            u19.unstable_yieldValue(u2 .. " create")

                            return function() -- Line: 32; upvalues: u19 (upval), u2 (val)
                                u19.unstable_yieldValue(u2 .. " destroy")
                            end
                        end,
                        v2
                    )

                    u22(function() -- Line: 143; upvalues: u3 (val), u19 (upval)
                        local u2 = "every " .. u3
                        u19.unstable_yieldValue(u2 .. " create")

                        return function() -- Line: 32; upvalues: u19 (upval), u2 (val)
                            u19.unstable_yieldValue(u2 .. " destroy")
                        end
                    end)

                    return u17.createElement(
                        Text,
                        {text = "count " .. u3}
                    )
                end

                u20(function() -- Line: 149; upvalues: u18 (upval), u17 (upval), Comp (val)
                    u18.render(
                        u17.createElement(
                            Comp,
                            {target = 0}
                        )
                    )
                end)

                ;(expect(u19)).toHaveYielded({"layout 0 create", "passive 0 create", "every 0 create"})

                u0 = true
                u20(function() -- Line: 160; upvalues: u18 (upval), u17 (upval), Comp (val)
                    u18.render(
                        u17.createElement(
                            Comp,
                            {target = 3}
                        )
                    )
                end)

                ;(expect(u19)).toHaveYielded({
                    "layout 0 destroy",
                    "layout 3 create",
                    "passive 0 destroy",
                    "every 0 destroy",
                    "passive 3 create",
                    "every 3 create",
                })

                ;(expect((u18.getChildren()))).toEqual({{type = "span", hidden = false, prop = "count 3", children = {}}})

                u20(function() -- Line: 173; upvalues: u18 (upval), u17 (upval), Comp (val)
                    u18.render(
                        u17.createElement(
                            Comp,
                            {target = 3}
                        )
                    )
                end)

                ;(expect(u19)).toHaveYielded({"every 3 destroy", "every 3 create"})

                u20(function() -- Line: 178; upvalues: u18 (upval)
                    u18.render(nil)
                end)

                ;(expect(u19)).toHaveYielded({"layout 3 destroy", "passive 3 destroy", "every 3 destroy"})
            end
        )

        it(
            "runs the committed destroys when a legacy root error boundary catches a mid-pass throw",
            function()
                -- Line: 190
                -- upvalues: u17 (upval), Text (upval), u21 (upval), u22 (upval), u19 (upval), u23 (upval), u20 (upval)
                -- upvalues: u18 (upval), expect (upval)
                local u0 = false
                local u6 = u17.Component:extend("ErrorBoundary")

                function u6.init(a1) -- Line: 193
                    a1.state = {}
                end

                function u6.getDerivedStateFromError(a1) -- Line: 196
                    return {error = a1}
                end

                function u6.render(a1) -- Line: 199; upvalues: u17 (upval), Text (upval)
                    if a1.state.error ~= nil then
                        return u17.createElement(
                            Text,
                            {text = "caught"}
                        )
                    end

                    return a1.props.children
                end

                local function Comp(a1)
                    -- Line: 206
                    -- upvalues: u21 (upval), u22 (upval), u19 (upval), u0 (ref), u23 (upval), u17 (upval), Text (upval)
                    local u3, v1 = u21(0)

                    if u3 < a1.target then
                        v1(u3 + 1)
                    end

                    local v2 = {u3}
                    u22(
                        function() -- Line: 211; upvalues: u3 (val), u19 (upval)
                            local u2 = "passive " .. u3
                            u19.unstable_yieldValue(u2 .. " create")

                            return function() -- Line: 32; upvalues: u19 (upval), u2 (val)
                                u19.unstable_yieldValue(u2 .. " destroy")
                            end
                        end,
                        v2
                    )

                    if u0 and u3 == a1.target then
                        error("oops")
                    end

                    v2 = {u3}
                    u23(
                        function() -- Line: 217; upvalues: u3 (val), u19 (upval)
                            local u2 = "layout " .. u3
                            u19.unstable_yieldValue(u2 .. " create")

                            return function() -- Line: 32; upvalues: u19 (upval), u2 (val)
                                u19.unstable_yieldValue(u2 .. " destroy")
                            end
                        end,
                        v2
                    )

                    return u17.createElement(
                        Text,
                        {text = "count " .. u3}
                    )
                end

                local function App(a1) -- Line: 223; upvalues: u17 (upval), u6 (val), Comp (val)
                    return u17.createElement(
                        u6,
                        {key = a1.boundaryKey},
                        u17.createElement(
                            Comp,
                            {target = a1.target}
                        )
                    )
                end

                u20(function() -- Line: 231; upvalues: u18 (upval), u17 (upval), App (val)
                    u18.renderLegacySyncRoot(
                        u17.createElement(
                            App,
                            {boundaryKey = 1, target = 1}
                        )
                    )
                end)

                u20(function() -- Line: 237; upvalues: u18 (upval), u17 (upval), App (val)
                    u18.renderLegacySyncRoot(
                        u17.createElement(
                            App,
                            {boundaryKey = 1, target = 2}
                        )
                    )
                end)

                u19.unstable_clearYields()

                u0 = true
                u20(function() -- Line: 246; upvalues: u18 (upval), u17 (upval), App (val)
                    u18.renderLegacySyncRoot(
                        u17.createElement(
                            App,
                            {boundaryKey = 1, target = 4}
                        )
                    )
                end)

                ;(expect(u19)).toHaveYielded({"layout 2 destroy", "passive 2 destroy"})
                ;(expect((u18.getChildren()))).toEqual({{type = "span", hidden = false, prop = "caught", children = {}}})

                u0 = false
                u20(function() -- Line: 258; upvalues: u18 (upval), u17 (upval), App (val)
                    u18.renderLegacySyncRoot(
                        u17.createElement(
                            App,
                            {boundaryKey = 2, target = 4}
                        )
                    )
                end)

                ;(expect(u19)).toHaveYielded({"layout 4 create", "passive 4 create"})
                ;(expect((u18.getChildren()))).toEqual({{type = "span", hidden = false, prop = "count 4", children = {}}})
            end
        )

        it(
            "keeps hooks and effects correct after legacy mode Suspense restores the current hooks",
            function()
                -- Line: 270
                -- upvalues: u21 (upval), u23 (upval), u19 (upval), u22 (upval), u17 (upval), Text (upval), u20 (upval)
                -- upvalues: u18 (upval), expect (upval)
                local u0 = false
                local u1 = {}
                local u2 = {}

                function u2.andThen(a1, a2) -- Line: 274; upvalues: u1 (val)
                    table.insert(u1, a2)
                end

                local u4 = nil

                local function Suspender(a1)
                    -- Line: 279
                    -- upvalues: u21 (upval), u4 (ref), u23 (upval), u19 (upval), u22 (upval), u0 (ref), u2 (val)
                    -- upvalues: u17 (upval), Text (upval)
                    local u3, v1 = u21(0)
                    u4 = v1
                    local v2 = u23
                    local v3 = {a1.value, u3}

                    v2(
                        function() -- Line: 282; upvalues: a1 (val), u3 (val), u19 (upval)
                            local u5 = "layout " .. a1.value .. "/" .. u3
                            u19.unstable_yieldValue(u5 .. " create")

                            return function() -- Line: 32; upvalues: u19 (upval), u5 (val)
                                u19.unstable_yieldValue(u5 .. " destroy")
                            end
                        end,
                        v3
                    )

                    v2 = u22
                    v3 = {a1.value, u3}

                    v2(
                        function() -- Line: 285; upvalues: a1 (val), u3 (val), u19 (upval)
                            local u5 = "passive " .. a1.value .. "/" .. u3
                            u19.unstable_yieldValue(u5 .. " create")

                            return function() -- Line: 32; upvalues: u19 (upval), u5 (val)
                                u19.unstable_yieldValue(u5 .. " destroy")
                            end
                        end,
                        v3
                    )

                    if a1.value == 2 and not u0 then
                        error(u2)
                    end

                    v3 = {u3}
                    u22(
                        function() -- Line: 291; upvalues: u3 (val), u19 (upval)
                            local u2 = "tail " .. u3
                            u19.unstable_yieldValue(u2 .. " create")

                            return function() -- Line: 32; upvalues: u19 (upval), u2 (val)
                                u19.unstable_yieldValue(u2 .. " destroy")
                            end
                        end,
                        v3
                    )

                    return u17.createElement(
                        Text,
                        {text = a1.value .. "/" .. u3}
                    )
                end

                local function App(a1) -- Line: 296; upvalues: u17 (upval), Text (upval), Suspender (val)
                    return u17.createElement(
                        u17.Suspense,
                        {
                            fallback = u17.createElement(
                                Text,
                                {text = "loading"}
                            ),
                        },
                        u17.createElement(
                            Suspender,
                            {value = a1.value}
                        )
                    )
                end

                u20(function() -- Line: 304; upvalues: u18 (upval), u17 (upval), App (val)
                    u18.renderLegacySyncRoot(
                        u17.createElement(
                            App,
                            {value = 1}
                        )
                    )
                end)

                u19.unstable_clearYields()

                u20(function() -- Line: 311; upvalues: u18 (upval), u17 (upval), App (val)
                    u18.renderLegacySyncRoot(
                        u17.createElement(
                            App,
                            {value = 2}
                        )
                    )
                end)

                u20(function() -- Line: 314; upvalues: u4 (ref)
                    u4(1)
                end)

                expect(u19).toHaveYielded({})

                u0 = true
                u20(function() -- Line: 320; upvalues: u1 (val)
                    for i, j in u1 do
                        j()
                    end
                end)

                ;(expect(u19)).toHaveYielded({
                    "layout 1/0 destroy",
                    "layout 2/1 create",
                    "passive 1/0 destroy",
                    "tail 0 destroy",
                    "passive 2/1 create",
                    "tail 1 create",
                })

                u20(function() -- Line: 334; upvalues: u4 (ref)
                    u4(2)
                end)

                ;(expect(u19)).toHaveYielded({
                    "layout 2/1 destroy",
                    "layout 2/2 create",
                    "passive 2/1 destroy",
                    "tail 1 destroy",
                    "passive 2/2 create",
                    "tail 2 create",
                })

                ;(expect((u18.getChildren()))).toEqual({{type = "span", hidden = false, prop = "2/2", children = {}}})
            end
        )

        it(
            "rebases skipped low priority updates onto a sync update",
            function()
                -- Line: 349
                -- upvalues: u21 (upval), u17 (upval), Text (upval), u18 (upval), expect (upval), u19 (upval)
                local v1
                local u0 = nil

                u18.render(
                    u17.createElement(function()
                        -- Line: 351
                        -- upvalues: u21 (upval), u0 (ref), u17 (upval), Text (upval)
                        local v1, v2 = u21(0)
                        u0 = v2

                        return u17.createElement(
                            Text,
                            {text = tostring(v1)}
                        )
                    end)
                )

                expect(u19).toFlushWithoutYielding()

                for i = 1, 2 do
                    v1 = (i - 1) * 11
                    u19.unstable_runWithPriority(
                        u19.unstable_IdlePriority,
                        function() -- Line: 364; upvalues: u0 (ref)
                            u0(function(a1) -- Line: 365
                                return a1 + 10
                            end)
                        end
                    )

                    u18.flushSync(function() -- Line: 369; upvalues: u0 (ref)
                        u0(function(a1) -- Line: 370
                            return a1 + 1
                        end)
                    end)

                    ;(expect((u18.getChildren()))).toEqual({{type = "span", hidden = false, children = {}, prop = tostring(v1 + 1)}})
                    expect(u19).toFlushWithoutYielding()
                    ;(expect((u18.getChildren()))).toEqual({{type = "span", hidden = false, children = {}, prop = tostring(v1 + 11)}})
                end
            end
        )

        it(
            "clears reused state and effect cleanups that become nil",
            function()
                -- Line: 381
                -- upvalues: u21 (upval), u22 (upval), u19 (upval), u17 (upval), Text (upval), u20 (upval), u18 (upval)
                -- upvalues: expect (upval)
                local u0 = nil

                local function Comp()
                    -- Line: 383
                    -- upvalues: u21 (upval), u0 (ref), u22 (upval), u19 (upval), u17 (upval), Text (upval)
                    local a, a_2 = u21("a")
                    u0 = a_2
                    local v1 = u22
                    local v2 = {(tostring(a))}

                    v1(
                        function() -- Line: 386; upvalues: u19 (upval), a (val)
                            local v1 = a
                            u19.unstable_yieldValue("effect " .. tostring(v1))

                            if a == nil then
                                return nil
                            end

                            return function() -- Line: 391; upvalues: u19 (upval), a (upval)
                                local v1 = a
                                u19.unstable_yieldValue("cleanup " .. tostring(v1))
                            end
                        end,
                        v2
                    )

                    return u17.createElement(
                        Text,
                        {text = tostring(a)}
                    )
                end

                u20(function() -- Line: 398; upvalues: u18 (upval), u17 (upval), Comp (val)
                    u18.render(u17.createElement(Comp))
                end)

                u20(function() -- Line: 401; upvalues: u0 (ref)
                    u0("b")
                end)

                ;(expect(u19)).toHaveYielded({"effect a", "cleanup a", "effect b"})

                u20(function() -- Line: 406; upvalues: u0 (ref)
                    u0(nil)
                end)

                ;(expect(u19)).toHaveYielded({"cleanup b", "effect nil"})
                ;(expect((u18.getChildren()))).toEqual({{type = "span", hidden = false, prop = "nil", children = {}}})

                u20(function() -- Line: 413; upvalues: u0 (ref)
                    u0("c")
                end)

                ;(expect(u19)).toHaveYielded({"effect c"})

                u20(function() -- Line: 418; upvalues: u18 (upval)
                    u18.render(nil)
                end)

                ;(expect(u19)).toHaveYielded({"cleanup c"})
            end
        )
    end
)