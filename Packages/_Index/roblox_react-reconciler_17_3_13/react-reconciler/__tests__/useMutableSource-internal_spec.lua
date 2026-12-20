-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["useMutableSource-internal.spec"]
-- Decompile time: 249.83 ms

local Parent = script.Parent.Parent.Parent
local u4 = nil
local u5 = nil
local u6 = nil
local u7 = nil
local u8 = nil
local u9 = nil
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Promise = require(Parent.Promise)
local Array = LuauPolyfill.Array
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local xit = JestGlobals.xit
local describe = JestGlobals.describe

local function loadModules()
    -- Line: 32
    -- upvalues: jest (val), Parent (val), u4 (ref), u5 (ref), u6 (ref), u7 (ref), u8 (ref), u9 (ref)
    jest.resetModules()
    jest.useFakeTimers()

    local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
    ReactFeatureFlags.enableSchedulerTracing = true
    ReactFeatureFlags.enableProfilerTimer = true
    u4 = require(Parent.React)
    u5 = require(Parent.Dev.ReactNoopRenderer)
    u6 = require(Parent.Scheduler)
    u7 = u5.act
    u8 = u4.createMutableSource
    u9 = u4.useMutableSource
end

describe(
    "useMutableSource",
    function()
        -- Line: 46
        -- upvalues: Array (val), u9 (ref), u6 (ref), u4 (ref), beforeEach (val), loadModules (val), it (val), u8 (ref)
        -- upvalues: u7 (ref), u5 (ref), expect (val), jest (val), xit (val), LuauPolyfill (val), Promise (val)
        -- upvalues: ReactGlobals (val), describe (val)
        local function u0(a1) -- Line: 47
            return a1.value
        end

        local function u1(a1, a2) -- Line: 50
            if a2 ~= nil then
                return a1.subscribe(a2)
            end

            return a1.subscribe(function() -- Line: 55
            end)
        end

        local function createComplexSource(a1, a2) -- Line: 58; upvalues: Array (upval)
            local u2 = {}
            local u3 = {}
            local u4 = 1
            local u5 = a1
            local u6 = a2

            local function v1(a1, a2) -- Line: 64; upvalues: Array (upval)
                if (Array.indexOf(a1, a2)) < 1 then
                    table.insert(a1, a2)
                end

                return function() -- Line: 69; upvalues: Array (upval), a1 (val), a2 (val)
                    local v1 = Array.indexOf(a1, a2)

                    if v1 >= 1 then
                        Array.splice(a1, v1, 1)
                    end
                end
            end

            return (setmetatable(
                {
                    subscribeA = function(a1) -- Line: 113; upvalues: u2 (val), Array (upval)
                        local u1 = u2

                        if (Array.indexOf(u1, a1)) < 1 then
                            table.insert(u1, a1)
                        end

                        return function() -- Line: 69; upvalues: Array (upval), u1 (val), a1 (val)
                            local v1 = Array.indexOf(u1, a1)

                            if v1 >= 1 then
                                Array.splice(u1, v1, 1)
                            end
                        end
                    end,
                    subscribeB = function(a1) -- Line: 116; upvalues: u3 (val), Array (upval)
                        local u1 = u3

                        if (Array.indexOf(u1, a1)) < 1 then
                            table.insert(u1, a1)
                        end

                        return function() -- Line: 69; upvalues: Array (upval), u1 (val), a1 (val)
                            local v1 = Array.indexOf(u1, a1)

                            if v1 >= 1 then
                                Array.splice(u1, v1, 1)
                            end
                        end
                    end,
                },
                {
                    __index = function(a1, a2) -- Line: 79; upvalues: u2 (val), u3 (val), u5 (ref), u6 (ref), u4 (ref)
                        if a2 == "listenerCountA" then
                            return #u2
                        end

                        if a2 == "listenerCountB" then
                            return #u3
                        end

                        if a2 == "valueA" then
                            return u5
                        end

                        if a2 == "valueB" then
                            return u6
                        end

                        if a2 == "version" then
                            return u4
                        end
                    end,
                    __newindex = function(a1, a2, a3)
                        -- Line: 93
                        -- upvalues: u4 (ref), u5 (ref), Array (upval), u2 (val), u6 (ref), u3 (val)
                        if a2 == "valueA" then
                            u4 = u4 + 1
                            u5 = a3

                            Array.map(
                                u2,
                                function(a1) -- Line: 98
                                    return a1()
                                end
                            )

                            return
                        end

                        if a2 == "valueB" then
                            u4 = u4 + 1
                            u6 = a3

                            Array.map(
                                u3,
                                function(a1) -- Line: 105
                                    return a1()
                                end
                            )
                        end
                    end,
                }
            ))
        end

        local function createSource(a1) -- Line: 122; upvalues: Array (upval)
            local u1 = {}
            local u2 = 1
            local u3 = a1

            return (setmetatable(
                {
                    subscribe = function(a1) -- Line: 151; upvalues: Array (upval), u1 (val)
                        if (Array.indexOf(u1, a1)) < 1 then
                            table.insert(u1, a1)
                        end

                        return function() -- Line: 156; upvalues: Array (upval), u1 (upval), a1 (val)
                            local v1 = Array.indexOf(u1, a1)

                            if v1 >= 1 then
                                Array.splice(u1, v1, 1)
                            end
                        end
                    end,
                },
                {
                    __index = function(a1, a2) -- Line: 128; upvalues: u3 (ref), u2 (ref), u1 (val)
                        if a2 == "value" then
                            return u3
                        end

                        if a2 == "version" then
                            return u2
                        end

                        if a2 == "listenerCount" then
                            return #u1
                        end
                    end,
                    __newindex = function(a1, a2, a3) -- Line: 138; upvalues: u2 (ref), u3 (ref), Array (upval), u1 (val)
                        if a2 == "value" then
                            u2 = u2 + 1
                            u3 = a3

                            Array.map(
                                u1,
                                function(a1) -- Line: 144
                                    return a1()
                                end
                            )
                        end
                    end,
                }
            ))
        end

        local function Component(a1) -- Line: 167; upvalues: u9 (upval), u6 (upval), u4 (upval)
            local getSnapshot = a1.getSnapshot
            local label = a1.label
            local mutableSource = a1.mutableSource
            local subscribe = a1.subscribe
            local v1 = u9(mutableSource, getSnapshot, subscribe)

            u6.unstable_yieldValue(string.format("%s:%s", label, v1))

            return u4.createElement("div", nil, string.format("%s:%s", label, v1))
        end

        beforeEach(function() -- Line: 176; upvalues: loadModules (upval)
            loadModules()
        end)

        it(
            "should subscribe to a source and schedule updates when it changes",
            function()
                -- Line: 180
                -- upvalues: createSource (val), u8 (upval), u7 (upval), u5 (upval), u4 (upval), Component (val)
                -- upvalues: u0 (val), u1 (val), u6 (upval), expect (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 182
                        return a1.version
                    end
                )

                u7(function()
                    -- Line: 186
                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u0 (upval), u6_2 (val), u1 (upval)
                    -- upvalues: u6 (upval), expect (upval), one (val)
                    u5.renderToRootWithID(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            ),
                            u4.createElement(
                                Component,
                                {
                                    label = "b",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            )
                        ),
                        "root",
                        function() -- Line: 205; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"a:one", "b:one", "Sync effect"})
                    expect(one.listenerCount).toEqual(0)
                    u5.flushPassiveEffects()
                    expect(one.listenerCount).toEqual(2)

                    one.value = "two"
                    ;(expect(u6)).toFlushAndYieldThrough({"a:two", "b:two"})

                    u5.renderToRootWithID(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            )
                        ),
                        "root",
                        function() -- Line: 240; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"a:two", "Sync effect"})
                    u5.flushPassiveEffects()
                    expect(one.listenerCount).toEqual(1)
                    u5.unmountRootWithID("root")
                    expect(u6).toFlushAndYield({})
                    u5.flushPassiveEffects()
                    expect(one.listenerCount).toEqual(0)

                    one.value = "three"
                    expect(u6).toFlushAndYield({})
                end)
            end
        )

        it(
            "should restart work if a new source is mutated during render",
            function()
                -- Line: 264
                -- upvalues: createSource (val), u8 (upval), u7 (upval), u5 (upval), u4 (upval), Component (val)
                -- upvalues: u0 (val), u1 (val), u6 (upval), expect (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 266
                        return a1.version
                    end
                )

                u7(function()
                    -- Line: 270
                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u0 (upval), u6_2 (val), u1 (upval)
                    -- upvalues: u6 (upval), expect (upval), one (val)
                    u5.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            ),
                            u4.createElement(
                                Component,
                                {
                                    label = "b",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            )
                        ),
                        function() -- Line: 288; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"a:one"})

                    one.value = "two"
                    ;(expect(u6)).toFlushAndYield({"a:two", "b:two", "Sync effect"})
                end)
            end
        )

        it(
            "should schedule an update if a new source is mutated between render and commit (subscription)",
            function()
                -- Line: 311
                -- upvalues: createSource (val), u8 (upval), u7 (upval), u5 (upval), u4 (upval), Component (val)
                -- upvalues: u0 (val), u1 (val), u6 (upval), expect (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 313
                        return a1.version
                    end
                )

                u7(function()
                    -- Line: 317
                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u0 (upval), u6_2 (val), u1 (upval)
                    -- upvalues: u6 (upval), expect (upval), one (val)
                    u5.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            ),
                            u4.createElement(
                                Component,
                                {
                                    label = "b",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            )
                        ),
                        function() -- Line: 335; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"a:one", "b:one", "Sync effect"})
                    expect(one.listenerCount).toEqual(0)

                    one.value = "two"
                    ;(expect(u6)).toFlushAndYield({"a:two", "b:two"})
                end)
            end
        )

        it(
            "should unsubscribe and resubscribe if a new source is used",
            function()
                -- Line: 361
                -- upvalues: createSource (val), u8 (upval), u7 (upval), u5 (upval), u4 (upval), Component (val)
                -- upvalues: u0 (val), u1 (val), u6 (upval), expect (upval)
                local u2 = createSource("a-one")
                local u6_2 = u8(
                    u2,
                    function(a1) -- Line: 363
                        return a1.versionA
                    end
                )
                local u9 = createSource("b-one")
                local u13 = u8(
                    u9,
                    function(a1) -- Line: 367
                        return a1.versionB
                    end
                )

                u7(function()
                    -- Line: 371
                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u0 (upval), u6_2 (val), u1 (upval)
                    -- upvalues: u6 (upval), expect (upval), u2 (val), u13 (val), u9 (val)
                    u5.render(
                        u4.createElement(
                            Component,
                            {
                                label = "only",
                                getSnapshot = u0,
                                mutableSource = u6_2,
                                subscribe = u1,
                            }
                        ),
                        function() -- Line: 379; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"only:a-one", "Sync effect"})
                    u5.flushPassiveEffects()
                    expect(u2.listenerCount).toEqual(1)

                    u2.value = "a-two"
                    ;(expect(u6)).toFlushAndYield({"only:a-two"})

                    u5.render(
                        u4.createElement(
                            Component,
                            {
                                label = "only",
                                getSnapshot = u0,
                                mutableSource = u13,
                                subscribe = u1,
                            }
                        ),
                        function() -- Line: 405; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"only:b-one", "Sync effect"})
                    u5.flushPassiveEffects()
                    expect(u2.listenerCount).toEqual(0)
                    expect(u9.listenerCount).toEqual(1)

                    u2.value = "a-three"
                    expect(u6).toFlushAndYield({})

                    u9.value = "b-two"
                    ;(expect(u6)).toFlushAndYield({"only:b-two"})
                end)
            end
        )

        it(
            "should unsubscribe and resubscribe if a new subscribe function is provided",
            function()
                -- Line: 433
                -- upvalues: createSource (val), u8 (upval), jest (upval), u7 (upval), u5 (upval), u4 (upval)
                -- upvalues: Component (val), u0 (val), u6 (upval), expect (upval)
                local u2 = createSource("a-one")
                local u6_2 = u8(
                    u2,
                    function(a1) -- Line: 435
                        return a1.version
                    end
                )
                local u9 = jest.fn()
                local u13 = jest.fn(function(a1) -- Line: 440; upvalues: u9 (val)
                    local u3 = a1.subscribe(function() -- Line: 55
                    end)
                    return function() -- Line: 443; upvalues: u3 (val), u9 (upval)
                        u3()
                        u9()
                    end
                end)
                local u16 = jest.fn()
                local u20 = jest.fn(function(a1) -- Line: 450; upvalues: u16 (val)
                    local u3 = a1.subscribe(function() -- Line: 55
                    end)
                    return function() -- Line: 453; upvalues: u3 (val), u16 (upval)
                        u3()
                        u16()
                    end
                end)

                u7(function()
                    -- Line: 459
                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u0 (upval), u6_2 (val), u13 (val)
                    -- upvalues: u6 (upval), expect (upval), u2 (val), u20 (val), u9 (val), u16 (val)
                    u5.renderToRootWithID(
                        u4.createElement(
                            Component,
                            {
                                label = "only",
                                getSnapshot = u0,
                                mutableSource = u6_2,
                                subscribe = u13,
                            }
                        ),
                        "root",
                        function() -- Line: 468; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"only:a-one", "Sync effect"})
                    u5.flushPassiveEffects()
                    expect(u2.listenerCount).toEqual(1)
                    expect(u13).toHaveBeenCalledTimes(1)

                    u5.renderToRootWithID(
                        u4.createElement(
                            Component,
                            {
                                label = "only",
                                getSnapshot = u0,
                                mutableSource = u6_2,
                                subscribe = u20,
                            }
                        ),
                        "root",
                        function() -- Line: 487; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"only:a-one", "Sync effect"})
                    u5.flushPassiveEffects()
                    expect(u2.listenerCount).toEqual(1)
                    expect(u9).toHaveBeenCalledTimes(1)
                    expect(u20).toHaveBeenCalledTimes(1)
                    u5.unmountRootWithID("root")
                    expect(u6).toFlushAndYield({})
                    u5.flushPassiveEffects()
                    expect(u2.listenerCount).toEqual(0)
                    expect(u16).toHaveBeenCalledTimes(1)
                end)
            end
        )

        it(
            "should re-use previously read snapshot value when reading is unsafe",
            function()
                -- Line: 507
                -- upvalues: createSource (val), u8 (upval), u7 (upval), u5 (upval), u4 (upval), Component (val)
                -- upvalues: u0 (val), u1 (val), u6 (upval), expect (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 509
                        return a1.version
                    end
                )

                u7(function()
                    -- Line: 513
                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u0 (upval), u6_2 (val), u1 (upval)
                    -- upvalues: u6 (upval), expect (upval), one (val)
                    u5.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            ),
                            u4.createElement(
                                Component,
                                {
                                    label = "b",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            )
                        ),
                        function() -- Line: 531; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"a:one", "b:one", "Sync effect"})

                    one.value = "two"
                    ;(expect(u6)).toFlushAndYieldThrough({"a:two"})

                    u5.flushSync(function()
                        -- Line: 551
                        -- upvalues: u5 (upval), u4 (upval), Component (upval), u0 (upval), u6_2 (upval), u1 (upval)
                        -- upvalues: u6 (upval)
                        u5.render(
                            u4.createElement(
                                u4.Fragment,
                                nil,
                                u4.createElement(
                                    Component,
                                    {
                                        label = "a",
                                        getSnapshot = u0,
                                        mutableSource = u6_2,
                                        subscribe = u1,
                                    }
                                ),
                                u4.createElement(
                                    Component,
                                    {
                                        label = "b",
                                        getSnapshot = u0,
                                        mutableSource = u6_2,
                                        subscribe = u1,
                                    }
                                )
                            ),
                            function() -- Line: 569; upvalues: u6 (upval)
                                return u6.unstable_yieldValue("Sync effect")
                            end
                        )
                    end)

                    ;(expect(u6)).toHaveYielded({"a:one", "b:one", "Sync effect"})
                    ;(expect(u6)).toFlushAndYield({"a:two", "b:two"})
                end)
            end
        )

        it(
            "should read from source on newly mounted subtree if no pending updates are scheduled for source",
            function()
                -- Line: 588
                -- upvalues: createSource (val), u8 (upval), u7 (upval), u5 (upval), u4 (upval), Component (val)
                -- upvalues: u0 (val), u1 (val), u6 (upval), expect (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 590
                        return a1.version
                    end
                )

                u7(function()
                    -- Line: 594
                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u0 (upval), u6_2 (val), u1 (upval)
                    -- upvalues: u6 (upval), expect (upval)
                    u5.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            )
                        ),
                        function() -- Line: 606; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"a:one", "Sync effect"})

                    u5.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            ),
                            u4.createElement(
                                Component,
                                {
                                    label = "b",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            )
                        ),
                        function() -- Line: 631; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"a:one", "b:one", "Sync effect"})
                end)
            end
        )

        it(
            "should throw and restart render if source and snapshot are unavailable during an update",
            function()
                -- Line: 646
                -- upvalues: createSource (val), u8 (upval), u7 (upval), u5 (upval), u4 (upval), Component (val)
                -- upvalues: u0 (val), u1 (val), u6 (upval), expect (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 648
                        return a1.version
                    end
                )

                u7(function()
                    -- Line: 652
                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u0 (upval), u6_2 (val), u1 (upval)
                    -- upvalues: u6 (upval), expect (upval), one (val)
                    u5.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            ),
                            u4.createElement(
                                Component,
                                {
                                    label = "b",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            )
                        ),
                        function() -- Line: 670; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"a:one", "b:one", "Sync effect"})
                    u5.flushPassiveEffects()

                    u6.unstable_runWithPriority(
                        u6.unstable_LowPriority,
                        function() -- Line: 684; upvalues: one (upval), expect (upval), u6 (upval)
                            one.value = "two"
                            ;(expect(u6)).toFlushAndYieldThrough({"a:two"})
                        end
                    )

                    local function u44(a1) -- Line: 693
                        return "new:" .. a1.value
                    end

                    u6.unstable_runWithPriority(
                        u6.unstable_UserBlockingPriority,
                        function()
                            -- Line: 701
                            -- upvalues: u5 (upval), u4 (upval), Component (upval), u44 (val), u6_2 (upval), u1 (upval)
                            -- upvalues: u6 (upval)
                            u5.render(
                                u4.createElement(
                                    u4.Fragment,
                                    nil,
                                    u4.createElement(
                                        Component,
                                        {
                                            label = "a",
                                            getSnapshot = u44,
                                            mutableSource = u6_2,
                                            subscribe = u1,
                                        }
                                    ),
                                    u4.createElement(
                                        Component,
                                        {
                                            label = "b",
                                            getSnapshot = u44,
                                            mutableSource = u6_2,
                                            subscribe = u1,
                                        }
                                    )
                                ),
                                function() -- Line: 719; upvalues: u6 (upval)
                                    return u6.unstable_yieldValue("Sync effect")
                                end
                            )
                        end
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"a:new:two", "b:new:two", "Sync effect"})
                end)
            end
        )

        it(
            "should throw and restart render if source and snapshot are unavailable during a sync update",
            function()
                -- Line: 736
                -- upvalues: createSource (val), u8 (upval), u7 (upval), u5 (upval), u4 (upval), Component (val)
                -- upvalues: u0 (val), u1 (val), u6 (upval), expect (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 738
                        return a1.version
                    end
                )

                u7(function()
                    -- Line: 742
                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u0 (upval), u6_2 (val), u1 (upval)
                    -- upvalues: u6 (upval), expect (upval), one (val)
                    u5.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            ),
                            u4.createElement(
                                Component,
                                {
                                    label = "b",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            )
                        ),
                        function() -- Line: 760; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"a:one", "b:one", "Sync effect"})
                    u5.flushPassiveEffects()

                    u6.unstable_runWithPriority(
                        u6.unstable_LowPriority,
                        function() -- Line: 774; upvalues: one (upval), expect (upval), u6 (upval)
                            one.value = "two"
                            ;(expect(u6)).toFlushAndYieldThrough({"a:two"})
                        end
                    )

                    local function u44(a1) -- Line: 783
                        return "new:" .. a1.value
                    end

                    u5.flushSync(function()
                        -- Line: 788
                        -- upvalues: u5 (upval), u4 (upval), Component (upval), u44 (val), u6_2 (upval), u1 (upval)
                        -- upvalues: u6 (upval)
                        u5.render(
                            u4.createElement(
                                u4.Fragment,
                                nil,
                                u4.createElement(
                                    Component,
                                    {
                                        label = "a",
                                        getSnapshot = u44,
                                        mutableSource = u6_2,
                                        subscribe = u1,
                                    }
                                ),
                                u4.createElement(
                                    Component,
                                    {
                                        label = "b",
                                        getSnapshot = u44,
                                        mutableSource = u6_2,
                                        subscribe = u1,
                                    }
                                )
                            ),
                            function() -- Line: 806; upvalues: u6 (upval)
                                return u6.unstable_yieldValue("Sync effect")
                            end
                        )
                    end)

                    ;(expect(u6)).toHaveYielded({"a:new:two", "b:new:two", "Sync effect"})
                end)
            end
        )

        it(
            "should only update components whose subscriptions fire",
            function()
                -- Line: 820
                -- upvalues: createComplexSource (val), u8 (upval), u7 (upval), u5 (upval), u4 (upval), Component (val)
                -- upvalues: u6 (upval), expect (upval)
                local u3 = createComplexSource("a:one", "b:one")
                local u7_2 = u8(
                    u3,
                    function(a1) -- Line: 822
                        return a1.version
                    end
                )

                local function u8_2(a1) -- Line: 826
                    return a1.valueA
                end

                local function u9(a1, a2) -- Line: 829
                    return a1.subscribeA(a2)
                end

                local function u10(a1) -- Line: 832
                    return a1.valueB
                end

                local function u11(a1, a2) -- Line: 835
                    return a1.subscribeB(a2)
                end

                u7(function()
                    -- Line: 839
                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u8_2 (val), u7_2 (val), u9 (val), u10 (val)
                    -- upvalues: u11 (val), u6 (upval), expect (upval), u3 (val)
                    u5.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u8_2,
                                    mutableSource = u7_2,
                                    subscribe = u9,
                                }
                            ),
                            u4.createElement(
                                Component,
                                {
                                    label = "b",
                                    getSnapshot = u10,
                                    mutableSource = u7_2,
                                    subscribe = u11,
                                }
                            )
                        ),
                        function() -- Line: 857; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"a:a:one", "b:b:one", "Sync effect"})

                    u3.valueA = "a:two"
                    ;(expect(u6)).toFlushAndYield({"a:a:two"})

                    u3.valueB = "b:two"
                    ;(expect(u6)).toFlushAndYield({"b:b:two"})
                end)
            end
        )

        it(
            "should detect tearing in part of the store not yet subscribed to",
            function()
                -- Line: 883
                -- upvalues: createComplexSource (val), u8 (upval), u7 (upval), u5 (upval), u4 (upval), Component (val)
                -- upvalues: u6 (upval), expect (upval)
                local u3 = createComplexSource("a:one", "b:one")
                local u7_2 = u8(
                    u3,
                    function(a1) -- Line: 885
                        return a1.version
                    end
                )

                local function u8_2(a1) -- Line: 890
                    return a1.valueA
                end

                local function u9(a1, a2) -- Line: 893
                    return a1.subscribeA(a2)
                end

                local function u10(a1) -- Line: 896
                    return a1.valueB
                end

                local function u11(a1, a2) -- Line: 899
                    return a1.subscribeB(a2)
                end

                u7(function()
                    -- Line: 903
                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u8_2 (val), u7_2 (val), u9 (val), u6 (upval)
                    -- upvalues: expect (upval), u10 (val), u11 (val), u3 (val)
                    u5.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u8_2,
                                    mutableSource = u7_2,
                                    subscribe = u9,
                                }
                            )
                        ),
                        function() -- Line: 917; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"a:a:one", "Sync effect"})

                    u5.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u8_2,
                                    mutableSource = u7_2,
                                    subscribe = u9,
                                }
                            ),
                            u4.createElement(
                                Component,
                                {
                                    label = "b",
                                    getSnapshot = u10,
                                    mutableSource = u7_2,
                                    subscribe = u11,
                                }
                            ),
                            u4.createElement(
                                Component,
                                {
                                    label = "c",
                                    getSnapshot = u10,
                                    mutableSource = u7_2,
                                    subscribe = u11,
                                }
                            )
                        ),
                        function() -- Line: 948; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"a:a:one", "b:b:one"})

                    u3.valueB = "b:two"
                    ;(expect(u6)).toFlushAndYield({"a:a:one", "b:b:two", "c:b:two", "Sync effect"})
                end)
            end
        )

        it(
            "does not schedule an update for subscriptions that fire with an unchanged snapshot",
            function()
                -- Line: 973
                -- upvalues: Component (val), createSource (val), u8 (upval), u7 (upval), u5 (upval), u4 (upval)
                -- upvalues: u0 (val), u1 (val), u6 (upval), expect (upval)
                local u0_2 = Component
                local one = createSource("one")
                local u7_2 = u8(
                    one,
                    function(a1) -- Line: 977
                        return a1.version
                    end
                )

                u7(function()
                    -- Line: 981
                    -- upvalues: u5 (upval), u4 (upval), u0_2 (val), u0 (upval), u7_2 (val), u1 (upval), u6 (upval)
                    -- upvalues: expect (upval), one (val)
                    u5.render(
                        u4.createElement(
                            u0_2,
                            {
                                label = "only",
                                getSnapshot = u0,
                                mutableSource = u7_2,
                                subscribe = u1,
                            }
                        ),
                        function() -- Line: 989; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"only:one", "Sync effect"})
                    u5.flushPassiveEffects()
                    expect(one.listenerCount).toEqual(1)

                    one.value = "one"
                    expect(u6).toFlushWithoutYielding()
                end)
            end
        )

        it(
            "should throw and restart if getSnapshot changes between scheduled update and re-render",
            function()
                -- Line: 1010
                -- upvalues: createSource (val), u8 (upval), u4 (upval), u0 (val), Component (val), u1 (val), u7 (upval)
                -- upvalues: u5 (upval), u6 (upval), expect (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 1012
                        return a1.version
                    end
                )

                local function u7_2(a1) -- Line: 1015
                    return "new:" .. a1.value
                end

                local u8_2 = nil
                local u9 = nil

                local function WrapperWithState()
                    -- Line: 1020
                    -- upvalues: u8_2 (ref), u9 (ref), u4 (upval), u0 (upval), Component (upval), u6_2 (val), u1 (upval)
                    local v1, v2 = u4.useState(function() -- Line: 1022; upvalues: u0 (upval)
                        return u0
                    end)
                    u9 = v2

                    return u4.createElement(
                        Component,
                        {label = "only", getSnapshot = v1, mutableSource = u6_2, subscribe = u1}
                    )
                end

                u7(function()
                    -- Line: 1034
                    -- upvalues: u5 (upval), u4 (upval), WrapperWithState (val), u6 (upval), expect (upval), one (val)
                    -- upvalues: u9 (ref), u7_2 (val)
                    u5.render(
                        u4.createElement(WrapperWithState),
                        function() -- Line: 1035; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"only:one", "Sync effect"})
                    u5.flushPassiveEffects()

                    u6.unstable_runWithPriority(
                        u6.unstable_LowPriority,
                        function() -- Line: 1045; upvalues: one (upval)
                            one.value = "two"
                        end
                    )

                    u6.unstable_runWithPriority(
                        u6.unstable_UserBlockingPriority,
                        function() -- Line: 1053; upvalues: u9 (upval), u7_2 (upval)
                            u9(function() -- Line: 1054; upvalues: u7_2 (upval)
                                return u7_2
                            end)
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"only:new:two"})
                end)
            end
        )

        it(
            "should recover from a mutation during yield when other work is scheduled",
            function()
                -- Line: 1068
                -- upvalues: createSource (val), u8 (upval), u7 (upval), u5 (upval), u4 (upval), Component (val)
                -- upvalues: u0 (val), u1 (val), expect (upval), u6 (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 1070
                        return a1.version
                    end
                )

                u7(function()
                    -- Line: 1074
                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u0 (upval), u6_2 (val), u1 (upval)
                    -- upvalues: expect (upval), u6 (upval), one (val)
                    u5.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Component,
                                {
                                    label = "a",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            ),
                            u4.createElement(
                                Component,
                                {
                                    label = "b",
                                    getSnapshot = u0,
                                    mutableSource = u6_2,
                                    subscribe = u1,
                                }
                            )
                        )
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"a:one"})

                    one.value = "two"
                    u5.render(u4.createElement("div"))
                    expect(u6).toFlushAndYield({})
                end)
            end
        )

        it(
            "should not throw if the new getSnapshot returns the same snapshot value",
            function()
                -- Line: 1110
                -- upvalues: createSource (val), u8 (upval), jest (upval), u4 (upval), u0 (val), Component (val)
                -- upvalues: u1 (val), u7 (upval), u5 (upval), u6 (upval), expect (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 1112
                        return a1.version
                    end
                )
                local u10 = jest.fn()
                local u13 = jest.fn()
                local u14 = nil
                local u15 = nil

                local function WrapperWithState()
                    -- Line: 1119
                    -- upvalues: u14 (ref), u15 (ref), u4 (upval), u0 (upval), Component (upval), u6_2 (val), u1 (upval)
                    local v1, v2 = u4.useState(function() -- Line: 1120; upvalues: u0 (upval)
                        return u0
                    end)
                    u15 = v2

                    return u4.createElement(
                        Component,
                        {label = "b", getSnapshot = v1, mutableSource = u6_2, subscribe = u1}
                    )
                end

                u7(function()
                    -- Line: 1132
                    -- upvalues: u5 (upval), u4 (upval), u10 (val), Component (upval), u0 (upval), u6_2 (val)
                    -- upvalues: u1 (upval), u13 (val), WrapperWithState (val), u6 (upval), expect (upval), u15 (ref)
                    u5.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                u4.Profiler,
                                {id = "a", onRender = u10},
                                u4.createElement(
                                    Component,
                                    {
                                        label = "a",
                                        getSnapshot = u0,
                                        mutableSource = u6_2,
                                        subscribe = u1,
                                    }
                                )
                            ),
                            u4.createElement(
                                u4.Profiler,
                                {id = "b", onRender = u13},
                                u4.createElement(WrapperWithState)
                            )
                        ),
                        function() -- Line: 1155; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"a:one", "b:one", "Sync effect"})
                    u5.flushPassiveEffects()
                    expect(u10).toHaveBeenCalledTimes(1)
                    expect(u13).toHaveBeenCalledTimes(1)

                    u15(function() -- Line: 1170
                        return function(a1) -- Line: 1171
                            return a1.value
                        end
                    end)

                    ;(expect(u6)).toFlushAndYield({"b:one"})
                    u5.flushPassiveEffects()
                    expect(u10).toHaveBeenCalledTimes(1)
                    expect(u13).toHaveBeenCalledTimes(2)
                end)
            end
        )

        it(
            "should not throw if getSnapshot changes but the source can be safely read from anyway",
            function()
                -- Line: 1188
                -- upvalues: createSource (val), u8 (upval), u4 (upval), u0 (val), Component (val), u1 (val), u7 (upval)
                -- upvalues: u5 (upval), u6 (upval), expect (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 1190
                        return a1.version
                    end
                )

                local function u7_2(a1) -- Line: 1193
                    return "new:" .. a1.value
                end

                local u8_2 = nil
                local u9 = nil

                local function WrapperWithState()
                    -- Line: 1198
                    -- upvalues: u8_2 (ref), u9 (ref), u4 (upval), u0 (upval), Component (upval), u6_2 (val), u1 (upval)
                    local v1, v2 = u4.useState(function() -- Line: 1200; upvalues: u0 (upval)
                        return u0
                    end)
                    u9 = v2

                    return u4.createElement(
                        Component,
                        {label = "only", getSnapshot = v1, mutableSource = u6_2, subscribe = u1}
                    )
                end

                u7(function()
                    -- Line: 1212
                    -- upvalues: u5 (upval), u4 (upval), WrapperWithState (val), u6 (upval), expect (upval), one (val)
                    -- upvalues: u9 (ref), u7_2 (val)
                    u5.render(
                        u4.createElement(WrapperWithState),
                        function() -- Line: 1213; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"only:one", "Sync effect"})
                    u5.flushPassiveEffects()

                    u5.batchedUpdates(function() -- Line: 1224; upvalues: one (upval), u9 (upval), u7_2 (upval)
                        one.value = "two"
                        u9(function() -- Line: 1226; upvalues: u7_2 (upval)
                            return u7_2
                        end)
                    end)

                    ;(expect(u6)).toFlushAndYield({"only:new:two"})
                end)
            end
        )

        xit(
            "should still schedule an update if an eager selector throws after a mutation",
            function()
                -- Line: 1241
                -- upvalues: createSource (val), u8 (upval), u4 (upval), Array (upval), u9 (upval), u1 (val), u6 (upval)
                -- upvalues: u7 (upval), u5 (upval), expect (upval)
                local u5_2 = createSource({friends = {{id = 1, name = "Foo"}, {id = 2, name = "Bar"}}})
                local u9_2 = u8(
                    u5_2,
                    function(a1) -- Line: 1254
                        return a1.version
                    end
                )

                local function Friend(a1)
                    -- Line: 1258
                    -- upvalues: u4 (upval), Array (upval), u9 (upval), u9_2 (val), u1 (upval), u6 (upval)
                    local id = a1.id
                    local v1 = {id}
                    local v2 = u4.useCallback(
                        function(a1) -- Line: 1260; upvalues: Array (upval), id (val)
                            local value = a1.value
                            return Array.find(
                                value.friends,
                                function(a1) -- Line: 1264; upvalues: id (upval)
                                    return a1.id == id
                                end
                            ).name
                        end,
                        v1
                    )
                    local v3 = u9(u9_2, v2, u1)

                    u6.unstable_yieldValue(string.format("%s:%s", id, v3))

                    return u4.createElement("li", nil, v3)
                end

                local function FriendsList()
                    -- Line: 1276
                    -- upvalues: u4 (upval), Array (upval), u9 (upval), u9_2 (val), u1 (upval), Friend (val)
                    return u4.createElement(
                        "ul",
                        nil,
                        Array.map(
                            u9(
                                u9_2,
                                u4.useCallback(
                                    function(a1) -- Line: 1277; upvalues: Array (upval)
                                        return Array.from(a1.value.friends)
                                    end,
                                    {}
                                ),
                                u1
                            ),
                            function(a1) -- Line: 1288; upvalues: u4 (upval), Friend (upval)
                                return u4.createElement(
                                    Friend,
                                    {key = a1.id, id = a1.id}
                                )
                            end
                        )
                    )
                end

                u7(function()
                    -- Line: 1297
                    -- upvalues: u5 (upval), u4 (upval), FriendsList (val), u6 (upval), expect (upval), u5_2 (val)
                    u5.render(
                        u4.createElement(FriendsList),
                        function() -- Line: 1298; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"1:Foo", "2:Bar", "Sync effect"})

                    u5_2.value = {friends = {{id = 1, name = "Foo"}, {id = 3, name = "Baz"}}}
                    ;(expect(u6)).toFlushAndYield({"1:Foo", "3:Baz"})
                end)
            end
        )

        it(
            "should not warn about updates that fire between unmount and passive unsubscribe",
            function()
                -- Line: 1335
                -- upvalues: createSource (val), u8 (upval), u4 (upval), u6 (upval), Component (val), u0 (val), u1 (val)
                -- upvalues: u7 (upval), u5 (upval), expect (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 1337
                        return a1.version
                    end
                )

                local function Wrapper()
                    -- Line: 1341
                    -- upvalues: u4 (upval), u6 (upval), Component (upval), u0 (upval), u6_2 (val), u1 (upval)
                    u4.useLayoutEffect(function() -- Line: 1342; upvalues: u6 (upval)
                        return function() -- Line: 1343; upvalues: u6 (upval)
                            u6.unstable_yieldValue("layout unmount")
                        end
                    end)
                    return u4.createElement(
                        Component,
                        {label = "only", getSnapshot = u0, mutableSource = u6_2, subscribe = u1}
                    )
                end

                u7(function()
                    -- Line: 1356
                    -- upvalues: u5 (upval), u4 (upval), Wrapper (val), u6 (upval), expect (upval), one (val)
                    u5.renderToRootWithID(
                        u4.createElement(Wrapper),
                        "root",
                        function() -- Line: 1360; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"only:one", "Sync effect"})
                    u5.flushPassiveEffects()
                    u5.unmountRootWithID("root")
                    ;(expect(u6)).toFlushAndYieldThrough({"layout unmount"})

                    one.value = "two"
                    expect(u6).toFlushAndYield({})
                end)
            end
        )

        it(
            "should support inline selectors and updates that are processed after selector change",
            function()
                -- Line: 1388
                -- upvalues: createSource (val), u8 (upval), LuauPolyfill (upval), u9 (upval), u1 (val), u5 (upval)
                -- upvalues: u7 (upval), u4 (upval), expect (upval)
                local u2 = createSource({a = "initial", b = "initial"})
                local u6 = u8(
                    u2,
                    function(a1) -- Line: 1393
                        return a1.version
                    end
                )

                local function u7_2() -- Line: 1396; upvalues: u2 (val)
                    return u2.value.a
                end

                local function u8_2() -- Line: 1399; upvalues: u2 (val)
                    return u2.value.b
                end

                local function mutateB(a1) -- Line: 1403; upvalues: LuauPolyfill (upval), u2 (val)
                    local v1 = LuauPolyfill.Object.entries(u2.value)
                    v1.b = a1
                    u2.value = v1
                end

                local function App(a1) -- Line: 1409; upvalues: u9 (upval), u6 (val), u1 (upval)
                    return (u9(u6, a1.getSnapshot, u1))
                end

                local u13 = u5.createRoot()

                u7(function() -- Line: 1419; upvalues: u13 (val), u4 (upval), App (val), u7_2 (val)
                    u13.render(
                        u4.createElement(
                            App,
                            {getSnapshot = u7_2}
                        )
                    )
                end)

                expect(u13).toMatchRenderedOutput("initial")

                u7(function()
                    -- Line: 1425
                    -- upvalues: LuauPolyfill (upval), u2 (val), u13 (val), u4 (upval), App (val), u8_2 (val)
                    local v1 = LuauPolyfill.Object.entries(u2.value)
                    v1.b = "Updated B"
                    u2.value = v1

                    u13.render(
                        u4.createElement(
                            App,
                            {getSnapshot = u8_2}
                        )
                    )
                end)

                expect(u13).toMatchRenderedOutput("Updated B")

                u7(function() -- Line: 1432; upvalues: LuauPolyfill (upval), u2 (val)
                    local v1 = LuauPolyfill.Object.entries(u2.value)
                    v1.b = "Another update"
                    u2.value = v1
                end)

                expect(u13).toMatchRenderedOutput("Another update")
            end
        )

        it(
            "should clear the update queue when getSnapshot changes with pending lower priority updates",
            function()
                -- Line: 1443
                -- upvalues: createSource (val), u8 (upval), LuauPolyfill (upval), u9 (upval), u1 (val), u5 (upval)
                -- upvalues: u7 (upval), u4 (upval), expect (upval)
                local u2 = createSource({a = "initial", b = "initial"})
                local u6 = u8(
                    u2,
                    function(a1) -- Line: 1448
                        return a1.version
                    end
                )

                local function u7_2() -- Line: 1451; upvalues: u2 (val)
                    return u2.value.a
                end

                local function u8_2() -- Line: 1454; upvalues: u2 (val)
                    return u2.value.b
                end

                local function mutateA(a1) -- Line: 1458; upvalues: LuauPolyfill (upval), u2 (val)
                    local v1 = LuauPolyfill.Object.assign(
                        {},
                        u2.value
                    )
                    v1.a = a1
                    u2.value = v1
                end

                local function mutateB(a1) -- Line: 1464; upvalues: LuauPolyfill (upval), u2 (val)
                    local v1 = LuauPolyfill.Object.assign(
                        {},
                        u2.value
                    )
                    v1.b = a1
                    u2.value = v1
                end

                local function App(a1)
                    -- Line: 1470
                    -- upvalues: u9 (upval), u6 (val), u8_2 (val), u7_2 (val), u1 (upval)
                    local toggle = a1.toggle
                    return (if not toggle then "A: " else "B: ")
                        .. (u9(u6, if not toggle then u7_2 else u8_2, u1))
                end

                local u14 = u5.createRoot()

                u7(function() -- Line: 1495; upvalues: u14 (val), u4 (upval), App (val)
                    u14.render(
                        u4.createElement(
                            App,
                            {toggle = false}
                        )
                    )
                end)

                expect(u14).toMatchRenderedOutput("A: initial")

                u7(function()
                    -- Line: 1501
                    -- upvalues: u5 (upval), LuauPolyfill (upval), u2 (val), u14 (val), u4 (upval), App (val)
                    u5.discreteUpdates(function()
                        -- Line: 1502
                        -- upvalues: LuauPolyfill (upval), u2 (upval), u14 (upval), u4 (upval), App (upval)
                        local v1 = LuauPolyfill.Object.assign(
                            {},
                            u2.value
                        )
                        v1.a = "Update"
                        u2.value = v1
                        v1 = LuauPolyfill.Object.assign(
                            {},
                            u2.value
                        )
                        v1.b = "Update"
                        u2.value = v1

                        u14.render(
                            u4.createElement(
                                App,
                                {toggle = true}
                            )
                        )
                    end)

                    local v1 = LuauPolyfill.Object.assign(
                        {},
                        u2.value
                    )
                    v1.a = "OOPS! This mutation should be ignored"
                    u2.value = v1
                end)

                expect(u14).toMatchRenderedOutput("B: Update")
            end
        )

        it(
            "should clear the update queue when source changes with pending lower priority updates",
            function()
                -- Line: 1523
                -- upvalues: createSource (val), u8 (upval), u9 (upval), u0 (val), u1 (val), u5 (upval), u7 (upval)
                -- upvalues: u4 (upval), expect (upval)
                local initial = createSource("initial")
                local initial_2 = createSource("initial")
                local u9_2 = u8(
                    initial,
                    function(a1) -- Line: 1526
                        return a1.versionA
                    end
                )
                local u13 = u8(
                    initial_2,
                    function(a1) -- Line: 1529
                        return a1.versionB
                    end
                )

                local function App(a1)
                    -- Line: 1533
                    -- upvalues: u9 (upval), u13 (val), u9_2 (val), u0 (upval), u1 (upval)
                    local toggle = a1.toggle
                    return (if not toggle then "A: " else "B: ")
                        .. (u9(if not toggle then u9_2 else u13, u0, u1))
                end

                local u17 = u5.createRoot()

                u7(function() -- Line: 1558; upvalues: u17 (val), u4 (upval), App (val)
                    u17.render(
                        u4.createElement(
                            App,
                            {toggle = false}
                        )
                    )
                end)

                expect(u17).toMatchRenderedOutput("A: initial")

                u7(function()
                    -- Line: 1564
                    -- upvalues: u5 (upval), initial (val), initial_2 (val), u17 (val), u4 (upval), App (val)
                    u5.discreteUpdates(function()
                        -- Line: 1565
                        -- upvalues: initial (upval), initial_2 (upval), u17 (upval), u4 (upval), App (upval)
                        initial.value = "Update"
                        initial_2.value = "Update"

                        u17.render(
                            u4.createElement(
                                App,
                                {toggle = true}
                            )
                        )
                    end)

                    initial.value = "OOPS! This mutation should be ignored"
                end)

                expect(u17).toMatchRenderedOutput("B: Update")
            end
        )

        it(
            "should always treat reading as potentially unsafe when getSnapshot changes between renders",
            function()
                -- Line: 1586
                -- upvalues: createSource (val), u8 (upval), LuauPolyfill (upval), u9 (upval), u1 (val), u4 (upval)
                -- upvalues: u6 (upval), u5 (upval), u7 (upval), expect (upval)
                local u2 = createSource({a = "foo", b = "bar"})
                local u6_2 = u8(
                    u2,
                    function(a1) -- Line: 1591
                        return a1.version
                    end
                )

                local function u7_2() -- Line: 1594; upvalues: u2 (val)
                    return u2.value.a
                end

                local function u8_2() -- Line: 1597; upvalues: u2 (val)
                    return u2.value.b
                end

                local function mutateA(a1) -- Line: 1601; upvalues: LuauPolyfill (upval), u2 (val)
                    local v1 = LuauPolyfill.Object.assign(
                        {},
                        u2.value
                    )
                    v1.a = a1
                    u2.value = v1
                end

                local function App(a1)
                    -- Line: 1607
                    -- upvalues: u9 (upval), u6_2 (val), u1 (upval), u4 (upval), u6 (upval)
                    local getSnapshotFirst = a1.getSnapshotFirst
                    local getSnapshotSecond = a1.getSnapshotSecond
                    local v1 = u9(u6_2, getSnapshotFirst, u1)
                    local v2 = u9(u6_2, getSnapshotSecond, u1)
                    local u18 = string.format("x: %s, y: %s", v1, v2)

                    if getSnapshotFirst == getSnapshotSecond and v1 ~= v2 then
                        u18 = "Oops, tearing!"
                    end

                    local v3 = {u18}
                    u4.useEffect(
                        function() -- Line: 1624; upvalues: u6 (upval), u18 (ref)
                            u6.unstable_yieldValue(u18)
                        end,
                        v3
                    )

                    return u18
                end

                local u13 = u5.createRoot()

                u7(function() -- Line: 1632; upvalues: u13 (val), u4 (upval), App (val), u7_2 (val), u8_2 (val)
                    u13.render(
                        u4.createElement(
                            App,
                            {getSnapshotFirst = u7_2, getSnapshotSecond = u8_2}
                        )
                    )
                end)

                ;(expect(u6)).toHaveYielded({"x: foo, y: bar"})

                u7(function()
                    -- Line: 1644
                    -- upvalues: u5 (upval), LuauPolyfill (upval), u2 (val), u13 (val), u4 (upval), App (val)
                    -- upvalues: u7_2 (val)
                    u5.discreteUpdates(function()
                        -- Line: 1645
                        -- upvalues: LuauPolyfill (upval), u2 (upval), u13 (upval), u4 (upval), App (upval)
                        -- upvalues: u7_2 (upval)
                        local v1 = LuauPolyfill.Object.assign(
                            {},
                            u2.value
                        )
                        v1.a = "baz"
                        u2.value = v1

                        u13.render(
                            u4.createElement(
                                App,
                                {getSnapshotFirst = u7_2, getSnapshotSecond = u7_2}
                            )
                        )
                    end)

                    local v1 = LuauPolyfill.Object.assign(
                        {},
                        u2.value
                    )
                    v1.a = "bar"
                    u2.value = v1
                end)

                ;(expect(u6)).toHaveYielded({"x: bar, y: bar"})
            end
        )

        xit(
            "getSnapshot changes and then source is mutated in between paint and passive effect phase",
            function()
                -- Line: 1679
                -- upvalues: createSource (val), u8 (upval), LuauPolyfill (upval), u9 (upval), u1 (val), u6 (upval)
                -- upvalues: u4 (upval), u5 (upval), u7 (upval), expect (upval)
                local u2 = createSource({a = "foo", b = "bar"})
                local u6_2 = u8(
                    u2,
                    function(a1) -- Line: 1684
                        return a1.version
                    end
                )

                local function mutateB(a1) -- Line: 1688; upvalues: LuauPolyfill (upval), u2 (val)
                    local v1 = LuauPolyfill.Object.entries(u2.value)
                    v1.b = a1
                    u2.value = v1
                end

                local function u8_2() -- Line: 1695; upvalues: u2 (val)
                    return u2.value.a
                end

                local function u9_2() -- Line: 1698; upvalues: u2 (val)
                    return u2.value.b
                end

                local function App(a1)
                    -- Line: 1702
                    -- upvalues: u9 (upval), u6_2 (val), u1 (upval), u6 (upval), u4 (upval)
                    local getSnapshot = a1.getSnapshot
                    local u6_3 = u9(u6_2, getSnapshot, u1)

                    u6.unstable_yieldValue("Render: " .. u6_3)

                    local v1 = {u6_3}
                    u4.useEffect(
                        function() -- Line: 1708; upvalues: u6 (upval), u6_3 (val)
                            u6.unstable_yieldValue("Commit: " .. u6_3)
                        end,
                        v1
                    )

                    return u6_3
                end

                local u13 = u5.createRoot()

                u7(function() -- Line: 1716; upvalues: u13 (val), u4 (upval), App (val), u8_2 (val)
                    u13.render(
                        u4.createElement(
                            App,
                            {getSnapshot = u8_2}
                        )
                    )
                end)

                ;(expect(u6)).toHaveYielded({"Render: foo", "Commit: foo"})

                u7(function()
                    -- Line: 1727
                    -- upvalues: u13 (val), u4 (upval), App (val), u9_2 (val), expect (upval), u6 (upval)
                    -- upvalues: LuauPolyfill (upval), u2 (val)
                    u13.render(
                        u4.createElement(
                            App,
                            {getSnapshot = u9_2}
                        )
                    )

                    ;(expect(u6)).toFlushUntilNextPaint({"Render: bar"})

                    local v1 = LuauPolyfill.Object.entries(u2.value)
                    v1.b = "baz"
                    u2.value = v1
                end)

                ;(expect(u6)).toHaveYielded({"Render: bar", "Commit: bar", "Render: baz", "Commit: baz"})
                expect(u13).toMatchRenderedOutput("baz")
            end
        )

        xit(
            "getSnapshot changes and then source is mutated in between paint and passive effect phase, case 2",
            function()
                -- Line: 1756
                -- upvalues: createSource (val), u8 (upval), LuauPolyfill (upval), u9 (upval), u1 (val), u5 (upval)
                -- upvalues: u7 (upval), u4 (upval), expect (upval), u6 (upval)
                local u2 = createSource({a = "a0", b = "b0"})
                local u6_2 = u8(
                    u2,
                    function(a1) -- Line: 1761
                        return a1.version
                    end
                )

                local function u7_2() -- Line: 1764; upvalues: u2 (val)
                    return u2.value.a
                end

                local function u8_2() -- Line: 1767; upvalues: u2 (val)
                    return u2.value.b
                end

                local function mutateA(a1) -- Line: 1771; upvalues: LuauPolyfill (upval), u2 (val)
                    local v1 = LuauPolyfill.Object.entries(u2.value)
                    v1.A = a1
                    u2.value = v1
                end

                local function App(a1) -- Line: 1777; upvalues: u9 (upval), u6_2 (val), u1 (upval)
                    return string.format("first: %s, second: %s", u9(u6_2, a1.getSnapshotFirst, u1), (u9(u6_2, a1.getSnapshotSecond, u1)))
                end

                local u13 = u5.createRoot()

                u7(function() -- Line: 1789; upvalues: u13 (val), u4 (upval), App (val), u7_2 (val), u8_2 (val)
                    u13.render(
                        u4.createElement(
                            App,
                            {getSnapshotFirst = u7_2, getSnapshotSecond = u8_2}
                        )
                    )
                end)

                expect(u13.getChildrenAsJSX()).toEqual("first: a0, second: b0")

                u7(function()
                    -- Line: 1797
                    -- upvalues: u13 (val), u4 (upval), App (val), u7_2 (val), u8_2 (val), expect (upval), u6 (upval)
                    -- upvalues: u5 (upval), LuauPolyfill (upval), u2 (val)
                    u13.render(
                        u4.createElement(
                            App,
                            {getSnapshotFirst = u7_2, getSnapshotSecond = u8_2}
                        )
                    )

                    expect(u6).toFlushUntilNextPaint({})

                    u5.discreteUpdates(function() -- Line: 1810; upvalues: LuauPolyfill (upval), u2 (upval)
                        local v1 = LuauPolyfill.Object.entries(u2.value)
                        v1.A = "a1"
                        u2.value = v1
                    end)

                    expect(u6).toFlushUntilNextPaint({})
                    expect(u13.getChildrenAsJSX()).toEqual("first: a1, second: a1")
                end)

                expect(u13.getChildrenAsJSX()).toEqual("first: a1, second: a1")
            end
        )

        xit(
            "if source is mutated after initial read but before subscription is set up, should still entangle all pending mutations even if snapshot of new subscription happens to match",
            function()
                -- Line: 1827
                -- upvalues: createSource (val), u8 (upval), LuauPolyfill (upval), u9 (upval), u1 (val), u6 (upval)
                -- upvalues: u5 (upval), u7 (upval), u4 (upval), expect (upval)
                local u2 = createSource({a = "a0", b = "b0"})
                local u6_2 = u8(
                    u2,
                    function(a1) -- Line: 1832
                        return a1.version
                    end
                )

                local function u7_2() -- Line: 1835; upvalues: u2 (val)
                    return u2.value.a
                end

                local function u8_2() -- Line: 1838; upvalues: u2 (val)
                    return u2.value.b
                end

                local function mutateA(a1) -- Line: 1842; upvalues: LuauPolyfill (upval), u2 (val)
                    local v1 = LuauPolyfill.Object.assign(
                        {},
                        u2.value
                    )
                    v1.a = a1
                    u2.value = v1
                end

                local function mutateB(a1) -- Line: 1848; upvalues: LuauPolyfill (upval), u2 (val)
                    local v1 = LuauPolyfill.Object.assign(
                        {},
                        u2.value
                    )
                    v1.b = a1
                    u2.value = v1
                end

                local function Read(a1) -- Line: 1854; upvalues: u9 (upval), u6_2 (val), u1 (upval), u6 (upval)
                    local getSnapshot = a1.getSnapshot
                    local v1 = u9(u6_2, getSnapshot, u1)

                    u6.unstable_yieldValue(v1)

                    return v1
                end

                local function Text(a1) -- Line: 1863; upvalues: u6 (upval)
                    local text = a1.text
                    u6.unstable_yieldValue(text)

                    return text
                end

                local u15 = u5.createRoot()

                u7(function() -- Line: 1872; upvalues: u15 (val), u4 (upval), Read (val), u7_2 (val)
                    u15.render(
                        u4.createElement(
                            Read,
                            {getSnapshot = u7_2}
                        )
                    )
                end)

                ;(expect(u6)).toHaveYielded({"a0"})
                expect(u15).toMatchRenderedOutput("a0")

                u7(function()
                    -- Line: 1882
                    -- upvalues: u15 (val), u4 (upval), Read (val), u7_2 (val), u8_2 (val), Text (val), expect (upval)
                    -- upvalues: u6 (upval), LuauPolyfill (upval), u2 (val)
                    u15.render(
                        u4.createElement(
                            u4.Fragment,
                            nil,
                            u4.createElement(
                                Read,
                                {getSnapshotFirst = u7_2}
                            ),
                            u4.createElement(
                                Read,
                                {getSnapshotFirst = u8_2}
                            ),
                            u4.createElement(
                                Text,
                                {text = "c"}
                            )
                        )
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"a0", "b0"})

                    local v1 = LuauPolyfill.Object.assign(
                        {},
                        u2.value
                    )
                    v1.a = "a1"
                    u2.value = v1
                    v1 = LuauPolyfill.Object.assign(
                        {},
                        u2.value
                    )
                    v1.b = "b1"
                    u2.value = v1

                    u6.unstable_runWithPriority(
                        u6.unstable_IdlePriority,
                        function() -- Line: 1911; upvalues: LuauPolyfill (upval), u2 (upval)
                            local v1 = LuauPolyfill.Object.assign(
                                {},
                                u2.value
                            )
                            v1.a = "a0"
                            u2.value = v1
                            v1 = LuauPolyfill.Object.assign(
                                {},
                                u2.value
                            )
                            v1.b = "b0"
                            u2.value = v1
                        end
                    )

                    ;(expect(u6)).toFlushUntilNextPaint({"c"})
                    ;(expect(u6)).toFlushUntilNextPaint({"a0"})
                    expect(u15).toMatchRenderedOutput("a0b0c")
                    expect(u6).toFlushAndYield({})
                    expect(u15).toMatchRenderedOutput("a0b0c")
                end)
            end
        )

        it(
            "warns about functions being used as snapshot values",
            function()
                -- Line: 1930
                -- upvalues: createSource (val), u8 (upval), u9 (upval), u1 (val), u6 (upval), u5 (upval), u7 (upval)
                -- upvalues: u4 (upval), expect (upval)
                local u2 = createSource(function() -- Line: 1931
                    return "a"
                end)
                local u6_2 = u8(
                    u2,
                    function(a1) -- Line: 1934
                        return a1.version
                    end
                )

                local function u7_2() -- Line: 1937; upvalues: u2 (val)
                    return u2.value
                end

                local function Read()
                    -- Line: 1941
                    -- upvalues: u9 (upval), u6_2 (val), u7_2 (val), u1 (upval), u6 (upval)
                    local v1 = u9(u6_2, u7_2, u1)()
                    u6.unstable_yieldValue(v1)

                    return v1
                end

                local u11 = u5.createRoot()

                u7(function() -- Line: 1949; upvalues: u11 (val), u4 (upval), Read (val), expect (upval), u6 (upval)
                    u11.render(u4.createElement(u4.Fragment, nil, u4.createElement(Read)))

                    expect(function() -- Line: 1953; upvalues: expect (upval), u6 (upval)
                        (expect(u6)).toFlushAndYield({"a"})
                    end).toErrorDev("Mutable source should not return a function as the snapshot value.")
                end)

                expect(u11).toMatchRenderedOutput("a")
            end
        )

        it(
            "getSnapshot changes and then source is mutated during interleaved event",
            function()
                -- Line: 1966
                -- upvalues: u4 (upval), createComplexSource (val), u8 (upval), u9 (upval), u6 (upval), u5 (upval)
                -- upvalues: Promise (upval), u7 (upval), expect (upval)
                local useEffect = u4.useEffect
                local u5_2 = createComplexSource("1", "2")
                local u9_2 = u8(
                    u5_2,
                    function(a1) -- Line: 1970
                        return a1.version
                    end
                )
                local u12 = {}

                u12[1] = function(a1) -- Line: 1975
                    return a1.valueA
                end

                u12[2] = function(a1, a2) -- Line: 1978
                    return a1.subscribeA(a2)
                end

                local u17 = {}

                u17[1] = function(a1) -- Line: 1982
                    return a1.valueB
                end

                u17[2] = function(a1, a2) -- Line: 1985
                    return a1.subscribeB(a2)
                end

                local function Child(a1) -- Line: 1990; upvalues: u9 (upval), u9_2 (val), u6 (upval), useEffect (val)
                    local parentConfig = a1.parentConfig
                    local childConfig = a1.childConfig
                    local parentValue = a1.parentValue
                    local v1 = childConfig[1]
                    local v2 = childConfig[2]
                    local v3 = u9(u9_2, v1, v2)

                    u6.unstable_yieldValue("Child: " .. v3)

                    local u22 = string.format("%s, %s", parentValue, v3)

                    if parentConfig == childConfig and parentValue ~= v3 then
                        u22 = "Oops, tearing!"
                    end

                    local v4 = {u22}
                    useEffect(
                        function() -- Line: 2008; upvalues: u6 (upval), u22 (ref)
                            u6.unstable_yieldValue("Commit: " .. u22)
                        end,
                        v4
                    )

                    return u22
                end

                local function App(a1)
                    -- Line: 2015
                    -- upvalues: u9 (upval), u9_2 (val), u6 (upval), u4 (upval), Child (val)
                    local parentConfig = a1.parentConfig
                    local childConfig = a1.childConfig
                    local v1 = parentConfig[1]
                    local v2 = parentConfig[2]
                    local v3 = u9(u9_2, v1, v2)

                    u6.unstable_yieldValue("Parent: " .. v3)

                    return u4.createElement(
                        Child,
                        {parentConfig = parentConfig, childConfig = childConfig, parentValue = v3}
                    )
                end

                local u24 = u5.createRoot()

                Promise.try(function()
                    -- Line: 2030
                    -- upvalues: u7 (upval), u24 (val), u4 (upval), App (val), u12 (val), u17 (val)
                    u7(function()
                        -- Line: 2031
                        -- upvalues: u24 (upval), u4 (upval), App (upval), u12 (upval), u17 (upval)
                        u24.render(
                            u4.createElement(
                                App,
                                {parentConfig = u12, childConfig = u17}
                            )
                        )
                    end)
                end):await()

                ;(expect(u6)).toHaveYielded({"Parent: 1", "Child: 2", "Commit: 1, 2"})

                u7(function()
                    -- Line: 2046
                    -- upvalues: u24 (val), u4 (upval), App (val), u17 (val), expect (upval), u6 (upval), u5_2 (val)
                    u24.render(
                        u4.createElement(
                            App,
                            {parentConfig = u17, childConfig = u17}
                        )
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"Parent: 2"})

                    u6.unstable_runWithPriority(
                        u6.unstable_IdlePriority,
                        function() -- Line: 2062; upvalues: u5_2 (upval)
                            u5_2.valueB = "3"
                        end
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"Child: 2", "Commit: 2, 2"})
                    ;(expect(u6)).toFlushAndYieldThrough({"Parent: 3"})
                    ;(expect(u6)).toFlushAndYield({"Child: 3", "Commit: 3, 3"})
                end)
            end
        )

        it(
            "should not tear with newly mounted component when updates were scheduled at a lower priority",
            function()
                -- Line: 2093
                -- upvalues: createSource (val), u8 (upval), expect (upval), u9 (upval), u0 (val), u1 (val), u6 (upval)
                -- upvalues: u4 (upval), u7 (upval), u5 (upval)
                local one = createSource("one")
                local u6_2 = u8(
                    one,
                    function(a1) -- Line: 2095
                        return a1.version
                    end
                )
                local u7_2 = nil
                local u8_2 = nil

                local function u9_2() -- Line: 2100; upvalues: u8_2 (ref), expect (upval), u7_2 (ref)
                    if u8_2 ~= nil then
                        expect(u7_2).toEqual(u8_2)
                    end
                end

                local function ComponentA()
                    -- Line: 2106
                    -- upvalues: u9 (upval), u6_2 (val), u0 (upval), u1 (upval), u6 (upval), u4 (upval), u7_2 (ref)
                    local u4_2 = u9(u6_2, u0, u1)
                    u6.unstable_yieldValue(string.format("a:%s", u4_2))

                    local v1 = {u4_2}
                    u4.useEffect(
                        function() -- Line: 2111; upvalues: u7_2 (upval), u4_2 (val)
                            u7_2 = u4_2
                        end,
                        v1
                    )

                    return u4.createElement("div", nil, string.format("a:%s", u4_2))
                end

                local function ComponentB()
                    -- Line: 2117
                    -- upvalues: u9 (upval), u6_2 (val), u0 (upval), u1 (upval), u6 (upval), u4 (upval), u8_2 (ref)
                    local u4_2 = u9(u6_2, u0, u1)
                    u6.unstable_yieldValue(string.format("b:%s", u4_2))

                    local v1 = {u4_2}
                    u4.useEffect(
                        function() -- Line: 2122; upvalues: u8_2 (upval), u4_2 (val)
                            u8_2 = u4_2
                        end,
                        v1
                    )

                    return u4.createElement("div", nil, string.format("b:%s", u4_2))
                end

                u7(function()
                    -- Line: 2130
                    -- upvalues: u5 (upval), u4 (upval), u9_2 (val), ComponentA (val), u6 (upval)
                    u5.render(
                        u4.createElement(
                            u4.Profiler,
                            {id = "root", onRender = u9_2},
                            u4.createElement(ComponentA)
                        ),
                        function() -- Line: 2136; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )
                end)

                ;(expect(u6)).toHaveYielded({"a:one", "Sync effect"})
                expect(one.listenerCount).toEqual(1)

                u7(function()
                    -- Line: 2148
                    -- upvalues: u5 (upval), u4 (upval), u9_2 (val), ComponentA (val), ComponentB (val), u6 (upval)
                    -- upvalues: expect (upval), one (val)
                    u5.render(
                        u4.createElement(
                            u4.Profiler,
                            {id = "root", onRender = u9_2},
                            u4.createElement(ComponentA),
                            u4.createElement(ComponentB)
                        ),
                        function() -- Line: 2156; upvalues: u6 (upval)
                            return u6.unstable_yieldValue("Sync effect")
                        end
                    )

                    ;(expect(u6)).toFlushAndYieldThrough({"a:one", "b:one", "Sync effect"})
                    expect(one.listenerCount).toEqual(1)

                    u6.unstable_runWithPriority(
                        u6.unstable_IdlePriority,
                        function() -- Line: 2170; upvalues: one (upval)
                            one.value = "two"
                        end
                    )

                    ;(expect(u6)).toFlushAndYield({"a:two", "b:two"})
                    expect(one.listenerCount).toEqual(2)
                end)
            end
        )

        if ReactGlobals.__DEV__ then
            describe(
                "dev warnings",
                function()
                    -- Line: 2186
                    -- upvalues: it (upval), createSource (val), u8 (upval), expect (upval), u7 (upval), u5 (upval)
                    -- upvalues: u4 (upval), Component (val), u0 (val)
                    it(
                        "should warn if the subscribe function does not return an unsubscribe function",
                        function()
                            -- Line: 2190
                            -- upvalues: createSource (upval), u8 (upval), expect (upval), u7 (upval), u5 (upval)
                            -- upvalues: u4 (upval), Component (upval), u0 (upval)
                            local one = createSource("one")
                            local u6 = u8(
                                one,
                                function(a1) -- Line: 2192
                                    return a1.version
                                end
                            )

                            local function u7_2() -- Line: 2195
                            end

                            expect(function()
                                -- Line: 2197
                                -- upvalues: u7 (upval), u5 (upval), u4 (upval), Component (upval), u0 (upval), u6 (val)
                                -- upvalues: u7_2 (val)
                                u7(function()
                                    -- Line: 2198
                                    -- upvalues: u5 (upval), u4 (upval), Component (upval), u0 (upval), u6 (upval)
                                    -- upvalues: u7_2 (upval)
                                    u5.render(
                                        u4.createElement(
                                            Component,
                                            {
                                                label = "only",
                                                getSnapshot = u0,
                                                mutableSource = u6,
                                                subscribe = u7_2,
                                            }
                                        )
                                    )
                                end)
                            end).toErrorDev("Mutable source subscribe function must return an unsubscribe function.")
                        end
                    )
                end
            )
        end
    end
)