-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["ReactProfiler-internal.spec"]
-- Decompile time: 93.89 ms

local u0 = nil
local u1 = nil
local u2 = nil
local u3 = nil
local u4 = nil
local u5 = nil
local u6 = nil
local u7 = nil
local u8 = nil
local u9 = nil
local u10 = nil
local u11 = nil
local u12 = nil
local u13 = nil
local u14 = nil
local u15 = nil
local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it
local u36 = require(Parent.Dev.Promise)

local function loadModules(a1)
    -- Line: 31
    -- upvalues: u1 (ref), Parent (val), u14 (ref), u15 (ref), u0 (ref), u3 (ref), u7 (ref), u4 (ref), u2 (ref)
    -- upvalues: u5 (ref), u6 (ref), u8 (ref), u13 (ref), u12 (ref), u36 (val), u9 (ref), u11 (ref), u10 (ref)
    local enableProfilerTimer = if a1.enableProfilerTimer == nil then true else a1.enableProfilerTimer
    local enableProfilerCommitHooks = if a1.enableProfilerCommitHooks == nil then
        true
    else
        a1.enableProfilerCommitHooks
    local enableSchedulerTracing = if a1.enableSchedulerTracing == nil then
        true
    else
        a1.enableSchedulerTracing
    local replayFailedUnitOfWorkWithInvokeGuardedCallback = if a1.replayFailedUnitOfWorkWithInvokeGuardedCallback
        == nil then
        false
    else
        a1.replayFailedUnitOfWorkWithInvokeGuardedCallback
    local useNoopRenderer = if a1.useNoopRenderer == nil then false else a1.useNoopRenderer
    u1 = require(Parent.Shared).ReactFeatureFlags
    u1.enableProfilerTimer = enableProfilerTimer
    u1.enableProfilerCommitHooks = enableProfilerCommitHooks
    u1.enableSchedulerTracing = enableSchedulerTracing
    u1.replayFailedUnitOfWorkWithInvokeGuardedCallback = replayFailedUnitOfWorkWithInvokeGuardedCallback
    local v1 = require(Parent.LuauPolyfill)
    u14 = v1.setTimeout
    u15 = v1.Set
    u0 = require(script.Parent.Parent)
    u3 = require(Parent.Dev.Scheduler)
    u7 = u3.tracing
    u4 = require(Parent.Dev.ReactCache)

    if not useNoopRenderer then
        u2 = nil
        u5 = require(Parent.Dev.ReactTestRenderer)
        u6 = u5.unstable_concurrentAct
    else
        u2 = require(Parent.Dev.ReactNoopRenderer)
        u5 = nil
        u6 = nil
    end

    u8 = u0.Component:extend("AdvanceTime")
    u8.defaultProps = {byAmount = 10, shouldComponentUpdate = true}

    function u8.shouldComponentUpdate(a1, a2) -- Line: 94
        return a2.shouldComponentUpdate
    end

    function u8.render(a1) -- Line: 97; upvalues: u3 (upval)
        u3.unstable_advanceTime(a1.props.byAmount)
        return a1.props.children or nil
    end

    u13 = nil
    u12 = u4.unstable_createResource(
        function(a1) -- Line: 105; upvalues: u13 (upval), u36 (upval), u14 (upval), u3 (upval)
            local u1 = a1[1]
            local u3_2 = a1[2] or 0
            u13 = u36.new(function(a1, a2) -- Line: 107; upvalues: u14 (upval), u3 (upval), u1 (val), u3_2 (val)
                u14(
                    function() -- Line: 108; upvalues: u3 (upval), u1 (upval), a1 (val)
                        u3.unstable_yieldValue(string.format("Promise resolved [%s]", (tostring(u1))))
                        a1(u1)
                    end,
                    u3_2
                )
            end)

            return u13
        end,
        function(a1) -- Line: 116
            return a1[1]
        end
    )

    function u9(a1) -- Line: 121; upvalues: u12 (upval), u3 (upval)
        local ms = a1.ms
        local text = a1.text
        local success, err = pcall(function() -- Line: 123; upvalues: u12 (upval), text (val), ms (val), u3 (upval)
            u12.read({text, ms})
            u3.unstable_yieldValue(string.format("AsyncText [%s]", text))

            return text
        end)

        if not success then
            if typeof(err.andThen) ~= "function" then
                u3.unstable_yieldValue(string.format("Error [%s]", text))
            else
                u3.unstable_yieldValue(string.format("Suspend [%s]", text))
            end

            error(err)
        end
    end

    function u11(a1) -- Line: 139; upvalues: u3 (upval)
        local text = a1.text
        u3.unstable_yieldValue(string.format("Text [%s]", text))

        return text
    end

    function u10() -- Line: 145; upvalues: u0 (upval)
        u0.useEffect(function() -- Line: 147
        end)
        return nil
    end
end

describe(
    "Profiler",
    function()
        -- Line: 154
        -- upvalues: describe (val), ReactGlobals (val), beforeEach (val), jest (val), loadModules (val), it (val)
        -- upvalues: expect (val), u5 (ref), u0 (ref), u3 (ref), u15 (ref), u6 (ref), u8 (ref), u2 (ref)
        describe(
            "works in profiling and non-profiling bundles",
            function()
                -- Line: 159
                -- upvalues: describe (upval), ReactGlobals (upval), beforeEach (upval), jest (upval)
                -- upvalues: loadModules (upval), it (upval), expect (upval), u5 (upval), u0 (upval)
                local v1, v2, v3
                local v4 = {true, false}
                local v5 = nil
                local v6 = nil

                for i, j in v4, v5, v6 do
                    v1 = {true, false}
                    v2 = nil
                    v3 = nil

                    for k, n in v1, v2, v3 do
                        describe(
                            "enableSchedulerTracing:" .. (if not j then "disabled" else "enabled") .. " enableProfilerTimer:" .. (if not n then "disabled" else "enabled") .. "}",
                            function()
                                -- Line: 172
                                -- upvalues: ReactGlobals (upval), n (val), beforeEach (upval), jest (upval)
                                -- upvalues: loadModules (upval), j (val), it (upval), expect (upval), u5 (upval)
                                -- upvalues: u0 (upval)
                                if ReactGlobals.__DEV__ and n then
                                    beforeEach(function()
                                        -- Line: 176
                                        -- upvalues: jest (upval), loadModules (upval), j (upval), n (upval)
                                        jest.resetModules()

                                        loadModules({
                                            replayFailedUnitOfWorkWithInvokeGuardedCallback = false,
                                            enableSchedulerTracing = j,
                                            enableProfilerTimer = n,
                                        })
                                    end)
                                end

                                if ReactGlobals.__DEV__ and n then
                                    it(
                                        "should warn if required params are missing",
                                        function() -- Line: 193; upvalues: expect (upval), u5 (upval), u0 (upval)
                                            expect(function()
                                                -- Line: 194
                                                -- upvalues: u5 (upval), u0 (upval)
                                                u5.create(u0.createElement(u0.Profiler))
                                            end).toErrorDev(
                                                "Profiler must specify an \"id\" as a prop",
                                                {withoutStack = true}
                                            )
                                        end
                                    )

                                    it(
                                        "should support an empty Profiler (with no children)",
                                        function()
                                            -- Line: 208
                                            -- upvalues: expect (upval), u5 (upval), u0 (upval), jest (upval)
                                            expect(function()
                                                -- Line: 209
                                                -- upvalues: u5 (upval), u0 (upval), jest (upval)
                                                u5.create(
                                                    u0.createElement(
                                                        u0.Profiler,
                                                        {id = "label", onRender = jest.fn()}
                                                    )
                                                ):toJSON()
                                            end).never.toThrow()
                                        end
                                    )

                                    it(
                                        "should render children",
                                        function()
                                            -- Line: 222
                                            -- upvalues: u0 (upval), u5 (upval), jest (upval), expect (upval)
                                            local u34 = u5.create(
                                                u0.createElement(
                                                    "div",
                                                    nil,
                                                    u0.createElement("span", nil, "outside span"),
                                                    u0.createElement(
                                                        u0.Profiler,
                                                        {id = "label", onRender = jest.fn()},
                                                        u0.createElement("span", nil, "inside span"),
                                                        u0.createElement(
                                                            function(a1) -- Line: 223; upvalues: u0 (upval)
                                                                return u0.createElement("span", nil, a1.label)
                                                            end,
                                                            {label = "function component"}
                                                        )
                                                    )
                                                )
                                            )
                                            expect(function() -- Line: 242; upvalues: u34 (val)
                                                u34:toJSON()
                                            end).never.toThrow()
                                        end
                                    )

                                    it(
                                        "should support nested Profilers",
                                        function()
                                            -- Line: 249
                                            -- upvalues: u0 (upval), u5 (upval), jest (upval), expect (upval)
                                            local v1 = u0.Component:extend("ClassComponent")

                                            function v1.render(a1) -- Line: 256; upvalues: u0 (upval)
                                                return u0.createElement("block", nil, a1.props.label)
                                            end

                                            local u44 = u5.create(
                                                u0.createElement(
                                                    u0.Profiler,
                                                    {id = "outer", onRender = jest.fn()},
                                                    u0.createElement(
                                                        function(a1) -- Line: 250; upvalues: u0 (upval)
                                                            return u0.createElement("div", nil, a1.label)
                                                        end,
                                                        {label = "outer function component"}
                                                    ),
                                                    u0.createElement(
                                                        u0.Profiler,
                                                        {id = "inner", onRender = jest.fn()},
                                                        u0.createElement(
                                                            v1,
                                                            {label = "inner class component"}
                                                        ),
                                                        u0.createElement("span", nil, "inner span")
                                                    )
                                                )
                                            )

                                            expect(function() -- Line: 277; upvalues: u44 (val)
                                                u44:toJSON()
                                            end).never.toThrow()
                                        end
                                    )
                                end
                            end
                        )
                    end
                end
            end
        )

        local v1 = {true, false}
        local v2 = nil
        local v3 = nil

        for i, j in v1, v2, v3 do
            describe(
                "onRender enableSchedulerTracing:" .. (if not j then "disabled" else "enabled"),
                function()
                    -- Line: 295
                    -- upvalues: beforeEach (upval), jest (upval), loadModules (upval), j (val), it (upval), u0 (upval)
                    -- upvalues: expect (upval), u5 (upval), u3 (upval), u15 (upval), u6 (upval), u8 (upval)
                    -- upvalues: describe (upval), ReactGlobals (upval), u2 (upval)
                    beforeEach(function() -- Line: 296; upvalues: jest (upval), loadModules (upval), j (upval)
                        jest.resetModules()

                        loadModules({
                            replayFailedUnitOfWorkWithInvokeGuardedCallback = false,
                            enableSchedulerTracing = j,
                        })
                    end)

                    it(
                        "should handle errors thrown",
                        function() -- Line: 306; upvalues: jest (upval), u0 (upval), expect (upval), u5 (upval)
                            local u3 = jest.fn(function(a1) -- Line: 307
                                if a1 == "throw" then
                                    error("expected")
                                end
                            end)
                            local u4 = false
                            local u10 = u0.Component:extend("ClassComponent")

                            function u10.componentDidMount(a1) -- Line: 315; upvalues: u4 (ref)
                                u4 = true
                            end

                            function u10.render(a1) -- Line: 318
                                return a1.props.children
                            end

                            expect(function()
                                -- Line: 324
                                -- upvalues: u5 (upval), u0 (upval), u10 (val), u3 (val)
                                u5.create(
                                    u0.createElement(
                                        u10,
                                        nil,
                                        u0.createElement(
                                            u0.Profiler,
                                            {id = "do-not-throw", onRender = u3},
                                            u0.createElement(
                                                u0.Profiler,
                                                {id = "throw", onRender = u3},
                                                u0.createElement("div")
                                            )
                                        )
                                    )
                                )
                            end).toThrow("expected")

                            expect(u4).toBe(true)
                            expect(u3).toHaveBeenCalledTimes(2)
                        end
                    )

                    it(
                        "is not invoked until the commit phase",
                        function()
                            -- Line: 344
                            -- upvalues: jest (upval), u3 (upval), u5 (upval), u0 (upval), expect (upval)
                            local v1 = jest.fn()

                            local function v2(a1) -- Line: 347; upvalues: u3 (upval)
                                local value = a1.value
                                u3.unstable_yieldValue(value)

                                return nil
                            end

                            u5.create(
                                u0.createElement(
                                    u0.Profiler,
                                    {id = "test", onRender = v1},
                                    u0.createElement(
                                        v2,
                                        {value = "first"}
                                    ),
                                    u0.createElement(
                                        v2,
                                        {value = "last"}
                                    )
                                ),
                                {unstable_isConcurrent = true}
                            )

                            ;(expect(u3)).toFlushAndYieldThrough({"first"})
                            expect(v1).toHaveBeenCalledTimes(0)
                            ;(expect(u3)).toFlushAndYield({"last"})
                            expect(v1).toHaveBeenCalledTimes(1)
                        end
                    )

                    it(
                        "does not report work done on a sibling",
                        function()
                            -- Line: 374
                            -- upvalues: jest (upval), u0 (upval), u3 (upval), u5 (upval), expect (upval), j (upval)
                            -- upvalues: u15 (upval), u6 (upval)
                            local u2 = jest.fn()
                            local u7 = u0.memo(
                                function() -- Line: 377; upvalues: u3 (upval)
                                    u3.unstable_advanceTime(10)
                                    return nil
                                end,
                                function() -- Line: 380
                                    return true
                                end
                            )
                            local u8 = nil

                            local function ProfilerSibling() -- Line: 386; upvalues: u0 (upval), u8 (ref)
                                local u3, u4 = u0.useState(0)

                                function u8() -- Line: 388; upvalues: u4 (val), u3 (val)
                                    u4(u3 + 1)
                                end

                                return nil
                            end

                            local function App()
                                -- Line: 394
                                -- upvalues: u0 (upval), u2 (val), u7 (val), ProfilerSibling (val)
                                return u0.createElement(
                                    u0.Fragment,
                                    nil,
                                    u0.createElement(
                                        u0.Profiler,
                                        {id = "test", onRender = u2},
                                        u0.createElement(u7)
                                    ),
                                    u0.createElement(ProfilerSibling)
                                )
                            end

                            local v1 = u5.create(u0.createElement(App))

                            expect(u2).toHaveBeenCalledTimes(1)

                            local v2 = u2.mock.calls[1]
                            expect(v2).toHaveLength(if not j then 6 else 7)
                            expect(v2[1]).toBe("test")
                            expect(v2[2]).toBe("mount")
                            expect(v2[3]).toBe(10)
                            expect(v2[4]).toBe(10)
                            expect(v2[5]).toBe(0)
                            expect(v2[6]).toBe(10)

                            ;(expect(v2[7])).toEqual(
                                (function() -- Line: 425; upvalues: j (upval), u15 (upval)
                                    if j then
                                        return u15.new()
                                    end

                                    return nil
                                end)()
                            )

                            u2:mockReset()
                            u3.unstable_advanceTime(20)
                            v1.update(u0.createElement(App))
                            expect(u2).never.toHaveBeenCalled()
                            u3.unstable_advanceTime(20)
                            u6(u8)
                            expect(u2).never.toHaveBeenCalled()
                        end
                    )

                    it(
                        "logs render times for both mount and update",
                        function()
                            -- Line: 484
                            -- upvalues: jest (upval), u3 (upval), u5 (upval), u0 (upval), u8 (upval), expect (upval)
                            -- upvalues: j (upval), u15 (upval)
                            local v1 = jest.fn()
                            u3.unstable_advanceTime(5)

                            local v2 = u5.create(
                                u0.createElement(
                                    u0.Profiler,
                                    {id = "test", onRender = v1},
                                    u0.createElement(u8)
                                )
                            )
                            expect(v1).toHaveBeenCalledTimes(1)

                            local v3 = v1.mock.calls[1]
                            expect(v3).toHaveLength(if not j then 6 else 7)
                            expect(v3[1]).toBe("test")
                            expect(v3[2]).toBe("mount")
                            expect(v3[3]).toBe(10)
                            expect(v3[4]).toBe(10)
                            expect(v3[5]).toBe(5)
                            expect(v3[6]).toBe(15)

                            ;(expect(v3[7])).toEqual(
                                (function() -- Line: 514; upvalues: j (upval), u15 (upval)
                                    if j then
                                        return u15.new()
                                    end

                                    return nil
                                end)()
                            )

                            v1.mockReset()
                            u3.unstable_advanceTime(20)

                            v2.update(
                                u0.createElement(
                                    u0.Profiler,
                                    {id = "test", onRender = v1},
                                    u0.createElement(u8)
                                )
                            )

                            expect(v1).toHaveBeenCalledTimes(1)

                            v3 = v1.mock.calls[1]
                            expect(v3).toHaveLength(if not j then 6 else 7)
                            expect(v3[1]).toBe("test")
                            expect(v3[2]).toBe("update")
                            expect(v3[3]).toBe(10)
                            expect(v3[4]).toBe(10)
                            expect(v3[5]).toBe(35)
                            expect(v3[6]).toBe(45)

                            ;(expect(v3[7])).toEqual(
                                (function() -- Line: 548; upvalues: j (upval), u15 (upval)
                                    if j then
                                        return u15.new()
                                    end

                                    return nil
                                end)()
                            )

                            v1.mockReset()
                            u3.unstable_advanceTime(20)

                            v2.update(
                                u0.createElement(
                                    u0.Profiler,
                                    {id = "test", onRender = v1},
                                    u0.createElement(
                                        u8,
                                        {byAmount = 4}
                                    )
                                )
                            )

                            expect(v1).toHaveBeenCalledTimes(1)

                            v3 = v1.mock.calls[1]
                            expect(v3).toHaveLength(if not j then 6 else 7)
                            expect(v3[1]).toBe("test")
                            expect(v3[2]).toBe("update")
                            expect(v3[3]).toBe(4)
                            expect(v3[4]).toBe(4)
                            expect(v3[5]).toBe(65)
                            expect(v3[6]).toBe(69)

                            ;(expect(v3[7])).toEqual(
                                (function() -- Line: 582; upvalues: j (upval), u15 (upval)
                                    if j then
                                        return u15.new()
                                    end

                                    return nil
                                end)()
                            )
                        end
                    )

                    it(
                        "includes render times of nested Profilers in their parent times",
                        function()
                            -- Line: 593
                            -- upvalues: jest (upval), u3 (upval), u5 (upval), u0 (upval), u8 (upval), expect (upval)
                            local v1 = jest.fn()
                            u3.unstable_advanceTime(5)

                            u5.create(
                                u0.createElement(
                                    u0.Fragment,
                                    nil,
                                    u0.createElement(
                                        u0.Profiler,
                                        {id = "parent", onRender = v1},
                                        u0.createElement(
                                            u8,
                                            {byAmount = 10},
                                            u0.createElement(
                                                u0.Profiler,
                                                {id = "child", onRender = v1},
                                                u0.createElement(
                                                    u8,
                                                    {byAmount = 20}
                                                )
                                            )
                                        )
                                    )
                                )
                            )

                            expect(v1).toHaveBeenCalledTimes(2)

                            local v2 = v1.mock.calls[1]
                            local v3 = v1.mock.calls[2]

                            expect(v2[1]).toBe("child")
                            expect(v3[1]).toBe("parent")
                            expect(v2[3]).toBe(20)
                            expect(v2[4]).toBe(20)
                            expect(v2[5]).toBe(15)
                            expect(v2[6]).toBe(35)
                            expect(v3[3]).toBe(30)
                            expect(v3[4]).toBe(30)
                            expect(v3[5]).toBe(5)
                            expect(v3[6]).toBe(35)
                        end
                    )

                    it(
                        "traces sibling Profilers separately",
                        function()
                            -- Line: 641
                            -- upvalues: jest (upval), u3 (upval), u5 (upval), u0 (upval), u8 (upval), expect (upval)
                            local v1 = jest.fn()
                            u3.unstable_advanceTime(5)

                            u5.create(
                                u0.createElement(
                                    u0.Fragment,
                                    nil,
                                    u0.createElement(
                                        u0.Profiler,
                                        {id = "first", onRender = v1},
                                        u0.createElement(
                                            u8,
                                            {byAmount = 20}
                                        )
                                    ),
                                    u0.createElement(
                                        u0.Profiler,
                                        {id = "second", onRender = v1},
                                        u0.createElement(
                                            u8,
                                            {byAmount = 5}
                                        )
                                    )
                                )
                            )

                            expect(v1).toHaveBeenCalledTimes(2)

                            local v2 = v1.mock.calls[1]
                            local v3 = v1.mock.calls[2]

                            expect(v2[1]).toBe("first")
                            expect(v3[1]).toBe("second")
                            expect(v2[3]).toBe(20)
                            expect(v2[4]).toBe(20)
                            expect(v2[5]).toBe(5)
                            expect(v2[6]).toBe(30)
                            expect(v3[3]).toBe(5)
                            expect(v3[4]).toBe(5)
                            expect(v3[5]).toBe(25)
                            expect(v3[6]).toBe(30)
                        end
                    )

                    it(
                        "does not include time spent outside of profile root",
                        function()
                            -- Line: 680
                            -- upvalues: jest (upval), u3 (upval), u5 (upval), u0 (upval), u8 (upval), expect (upval)
                            local v1 = jest.fn()
                            u3.unstable_advanceTime(5)

                            u5.create(
                                u0.createElement(
                                    u0.Fragment,
                                    nil,
                                    u0.createElement(
                                        u8,
                                        {byAmount = 20}
                                    ),
                                    u0.createElement(
                                        u0.Profiler,
                                        {id = "test", onRender = v1},
                                        u0.createElement(
                                            u8,
                                            {byAmount = 5}
                                        )
                                    ),
                                    u0.createElement(
                                        u8,
                                        {byAmount = 20}
                                    )
                                )
                            )

                            expect(v1).toHaveBeenCalledTimes(1)

                            local v2 = v1.mock.calls[1]
                            expect(v2[1]).toBe("test")
                            expect(v2[3]).toBe(5)
                            expect(v2[4]).toBe(5)
                            expect(v2[5]).toBe(25)
                            expect(v2[6]).toBe(50)
                        end
                    )

                    it(
                        "is not called when blocked by sCU false",
                        function() -- Line: 709; upvalues: jest (upval), u0 (upval), u5 (upval), expect (upval)
                            local v1 = jest.fn()
                            local u3 = nil
                            local v2 = u0.Component:extend("Updater")

                            function v2.init(a1) -- Line: 714
                                a1.state = {}
                            end

                            function v2.render(a1) -- Line: 717; upvalues: u3 (ref)
                                u3 = a1
                                return a1.props.children
                            end

                            local v3 = u5.create(
                                u0.createElement(
                                    u0.Profiler,
                                    {id = "outer", onRender = v1},
                                    u0.createElement(
                                        v2,
                                        nil,
                                        u0.createElement(
                                            u0.Profiler,
                                            {id = "inner", onRender = v1},
                                            u0.createElement("div")
                                        )
                                    )
                                )
                            )

                            expect(v1).toHaveBeenCalledTimes(2)
                            v1:mockReset()

                            v3.unstable_flushSync(function() -- Line: 743; upvalues: u3 (ref)
                                u3:setState({count = 1})
                            end)

                            expect(v1).toHaveBeenCalledTimes(1)
                            expect(v1.mock.calls[1][1]).toBe("outer")
                        end
                    )

                    it(
                        "decreases actual time but not base time when sCU prevents an update",
                        function()
                            -- Line: 758
                            -- upvalues: jest (upval), u3 (upval), u5 (upval), u0 (upval), u8 (upval), expect (upval)
                            local v1 = jest.fn()
                            u3.unstable_advanceTime(5)

                            local v2 = u5.create(
                                u0.createElement(
                                    u0.Profiler,
                                    {id = "test", onRender = v1},
                                    u0.createElement(
                                        u8,
                                        {byAmount = 10},
                                        u0.createElement(
                                            u8,
                                            {byAmount = 13, shouldComponentUpdate = false}
                                        )
                                    )
                                )
                            )
                            expect(v1).toHaveBeenCalledTimes(1)
                            u3.unstable_advanceTime(30)

                            v2.update(
                                u0.createElement(
                                    u0.Profiler,
                                    {id = "test", onRender = v1},
                                    u0.createElement(
                                        u8,
                                        {byAmount = 4},
                                        u0.createElement(
                                            u8,
                                            {byAmount = 7, shouldComponentUpdate = false}
                                        )
                                    )
                                )
                            )

                            expect(v1).toHaveBeenCalledTimes(2)

                            local v3 = v1.mock.calls[1]
                            local v4 = v1.mock.calls[2]

                            expect(v3[2]).toBe("mount")
                            expect(v3[3]).toBe(23)
                            expect(v3[4]).toBe(23)
                            expect(v3[5]).toBe(5)
                            expect(v3[6]).toBe(28)
                            expect(v4[2]).toBe("update")
                            expect(v4[3]).toBe(4)
                            expect(v4[4]).toBe(17)
                            expect(v4[5]).toBe(58)
                            expect(v4[6]).toBe(62)
                        end
                    )

                    it(
                        "includes time spent in render phase lifecycles",
                        function()
                            -- Line: 816
                            -- upvalues: u0 (upval), u3 (upval), jest (upval), u5 (upval), expect (upval)
                            local v1 = u0.Component:extend("WithLifecycles")

                            function v1.init(a1) -- Line: 818
                                a1.state = {}
                            end

                            function v1.getDerivedStateFromProps() -- Line: 821; upvalues: u3 (upval)
                                u3.unstable_advanceTime(3)
                                return nil
                            end

                            function v1.shouldComponentUpdate(a1) -- Line: 825; upvalues: u3 (upval)
                                u3.unstable_advanceTime(7)
                                return true
                            end

                            function v1.render(a1) -- Line: 829; upvalues: u3 (upval)
                                u3.unstable_advanceTime(5)
                                return nil
                            end

                            local v2 = jest.fn()

                            u3.unstable_advanceTime(5)

                            local v3 = u5.create(
                                u0.createElement(
                                    u0.Profiler,
                                    {id = "test", onRender = v2},
                                    u0.createElement(v1)
                                )
                            )
                            u3.unstable_advanceTime(15)

                            v3.update(
                                u0.createElement(
                                    u0.Profiler,
                                    {id = "test", onRender = v2},
                                    u0.createElement(v1)
                                )
                            )

                            expect(v2).toHaveBeenCalledTimes(2)

                            local v4 = v2.mock.calls[1]
                            local v5 = v2.mock.calls[2]

                            expect(v4[2]).toBe("mount")
                            expect(v4[3]).toBe(8)
                            expect(v4[4]).toBe(8)
                            expect(v4[5]).toBe(5)
                            expect(v4[6]).toBe(13)
                            expect(v5[2]).toBe("update")
                            expect(v5[3]).toBe(15)
                            expect(v5[4]).toBe(15)
                            expect(v5[5]).toBe(28)
                            expect(v5[6]).toBe(43)
                        end
                    )

                    describe(
                        "with regard to interruptions",
                        function()
                            -- Line: 874
                            -- upvalues: describe (upval), beforeEach (upval), jest (upval), loadModules (upval)
                            -- upvalues: it (upval), u3 (upval), u0 (upval), u8 (upval), u5 (upval), expect (upval)
                            -- upvalues: ReactGlobals (upval), u2 (upval)
                            local v1 = {true, false}
                            local v2 = nil
                            local v3 = nil

                            for i, j in v1, v2, v3 do
                                describe(
                                    "replayFailedUnitOfWorkWithInvokeGuardedCallback " .. (if not j then "disabled" else "enabled"),
                                    function()
                                        -- Line: 884
                                        -- upvalues: beforeEach (upval), jest (upval), loadModules (upval), j (val)
                                        -- upvalues: it (upval), u3 (upval), u0 (upval), u8 (upval), u5 (upval)
                                        -- upvalues: expect (upval), ReactGlobals (upval), u2 (upval)
                                        beforeEach(function()
                                            -- Line: 885
                                            -- upvalues: jest (upval), loadModules (upval), j (upval)
                                            jest.resetModules()
                                            loadModules({replayFailedUnitOfWorkWithInvokeGuardedCallback = j})
                                        end)

                                        it(
                                            "should accumulate actual time after an error handled by componentDidCatch()",
                                            function()
                                                -- Line: 895
                                                -- upvalues: jest (upval), u3 (upval), u0 (upval), u8 (upval)
                                                -- upvalues: u5 (upval), expect (upval), ReactGlobals (upval), j (upval)
                                                local v1 = jest.fn()
                                                local v2 = u0.Component:extend("ErrorBoundary")

                                                function v2.init(a1) -- Line: 906
                                                    a1.state = {}
                                                end

                                                function v2.componentDidCatch(a1, a2) -- Line: 909
                                                    a1:setState({error_ = a2})
                                                end

                                                function v2.render(a1)
                                                    -- Line: 912
                                                    -- upvalues: u3 (upval), u0 (upval), u8 (upval)
                                                    u3.unstable_advanceTime(2)
                                                    return (function()
                                                        -- Line: 914
                                                        -- upvalues: a1 (val), u0 (upval), u8 (upval)
                                                        if a1.state.error_ == nil then
                                                            return a1.props.children
                                                        end

                                                        return u0.createElement(
                                                            u8,
                                                            {byAmount = 20}
                                                        )
                                                    end)()
                                                end

                                                u3.unstable_advanceTime(5)

                                                u5.create(
                                                    u0.createElement(
                                                        u0.Profiler,
                                                        {id = "test", onRender = v1},
                                                        u0.createElement(
                                                            v2,
                                                            nil,
                                                            u0.createElement(
                                                                u8,
                                                                {byAmount = 9}
                                                            ),
                                                            u0.createElement(function(a1)
                                                                -- Line: 898
                                                                -- upvalues: u3 (upval)
                                                                local unused = a1.unused
                                                                u3.unstable_advanceTime(3)
                                                                error("expected error")
                                                            end)
                                                        )
                                                    )
                                                )

                                                expect(v1).toHaveBeenCalledTimes(2)

                                                local v3 = v1.mock.calls[1]
                                                local v4 = v1.mock.calls[2]

                                                expect(v3[2]).toBe("mount")
                                                expect(v3[3]).toBe(14)
                                                expect(v3[4]).toBe(2)
                                                expect(v3[5]).toBe(5)
                                                expect(v3[6]).toBe(if not ReactGlobals.__DEV__ then 19 else if not j then 19 else 22)
                                                expect(v4[2]).toBe("update")
                                                expect(v4[3]).toBe(22)
                                                expect(v4[4]).toBe(22)
                                                expect(v4[5]).toBe(if not ReactGlobals.__DEV__ then 19 else if not j then 19 else 22)
                                                expect(v4[6]).toBe(if not ReactGlobals.__DEV__ then 41 else if not j then 41 else 44)
                                            end
                                        )

                                        it(
                                            "should accumulate actual time after an error handled by getDerivedStateFromError()",
                                            function()
                                                -- Line: 1005
                                                -- upvalues: jest (upval), u3 (upval), u0 (upval), u8 (upval)
                                                -- upvalues: u5 (upval), expect (upval), ReactGlobals (upval), j (upval)
                                                local v1 = jest.fn()
                                                local v2 = u0.Component:extend("ErrorBoundary")

                                                function v2.init(a1) -- Line: 1016
                                                    a1.state = {}
                                                end

                                                function v2.getDerivedStateFromError(a1) -- Line: 1019
                                                    return {error_ = a1}
                                                end

                                                function v2.render(a1)
                                                    -- Line: 1024
                                                    -- upvalues: u3 (upval), u0 (upval), u8 (upval)
                                                    u3.unstable_advanceTime(2)
                                                    return (function()
                                                        -- Line: 1026
                                                        -- upvalues: a1 (val), u0 (upval), u8 (upval)
                                                        if a1.state.error_ == nil then
                                                            return a1.props.children
                                                        end

                                                        return u0.createElement(
                                                            u8,
                                                            {byAmount = 20}
                                                        )
                                                    end)()
                                                end

                                                u3.unstable_advanceTime(5)

                                                u5.create(
                                                    u0.createElement(
                                                        u0.Profiler,
                                                        {id = "test", onRender = v1},
                                                        u0.createElement(
                                                            v2,
                                                            nil,
                                                            u0.createElement(
                                                                u8,
                                                                {byAmount = 5}
                                                            ),
                                                            u0.createElement(function(a1)
                                                                -- Line: 1008
                                                                -- upvalues: u3 (upval)
                                                                local unused = a1.unused
                                                                u3.unstable_advanceTime(10)
                                                                error("expected error")
                                                            end)
                                                        )
                                                    )
                                                )

                                                expect(v1).toHaveBeenCalledTimes(1)

                                                v2 = v1.mock.calls[1]
                                                expect(v2[2]).toBe("mount")
                                                expect(v2[3]).toBe(39)
                                                expect(v2[4]).toBe(22)
                                                expect(v2[5]).toBe(5)
                                                expect(v2[6]).toBe(if not ReactGlobals.__DEV__ then 44 else if not j then 44 else 54)
                                            end
                                        )

                                        it(
                                            "should reset the fiber stack correct after a \"complete\" phase error",
                                            function()
                                                -- Line: 1086
                                                -- upvalues: jest (upval), loadModules (upval), j (upval), u2 (upval)
                                                -- upvalues: u0 (upval), expect (upval), u3 (upval)
                                                jest.resetModules()
                                                loadModules({useNoopRenderer = true, replayFailedUnitOfWorkWithInvokeGuardedCallback = j})

                                                u2.render(
                                                    u0.createElement(
                                                        u0.Profiler,
                                                        {id = "profiler", onRender = jest.fn()},
                                                        u0.createElement("errorInCompletePhase", nil, "hi")
                                                    )
                                                )

                                                expect(u3).toFlushAndThrow("Error in host config.")

                                                u2.render(
                                                    u0.createElement(
                                                        u0.Profiler,
                                                        {id = "profiler", onRender = jest.fn()},
                                                        u0.createElement("errorInCompletePhase", nil, u0.createElement("span", nil, "hi"))
                                                    )
                                                )

                                                expect(u3).toFlushAndThrow("Error in host config.")

                                                u2.render(
                                                    u0.createElement(
                                                        u0.Profiler,
                                                        {id = "profiler", onRender = jest.fn()},
                                                        u0.createElement("span", nil, "hi")
                                                    )
                                                )

                                                expect(u3).toFlushWithoutYielding()
                                            end
                                        )
                                    end
                                )
                            end
                        end
                    )
                end
            )
        end
    end
)