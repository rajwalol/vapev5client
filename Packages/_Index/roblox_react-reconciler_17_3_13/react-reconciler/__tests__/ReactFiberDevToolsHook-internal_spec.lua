-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactFiberDevToolsHook-internal.spec"]
-- Decompile time: 10.92 ms

local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local beforeEach = JestGlobals.beforeEach
local jest = JestGlobals.jest
local describe = JestGlobals.describe
local beforeAll = JestGlobals.beforeAll
local afterAll = JestGlobals.afterAll
local it = JestGlobals.it
local Map = require(Parent.LuauPolyfill).Map
local u23 = nil
local u24 = nil

beforeEach(function() -- Line: 27; upvalues: jest (val), u23 (ref), u24 (ref), Parent (val)
    jest.resetModules()

    u23 = require(script.Parent.Parent["ReactFiberDevToolsHook.new"])
    u24 = require(Parent.Dev.ReactDevtoolsShared)
end)

describe(
    "DevTools hook detection",
    function()
        -- Line: 34
        -- upvalues: beforeAll (val), ReactGlobals (val), afterAll (val), it (val), expect (val), u23 (ref), Map (val)
        -- upvalues: jest (val), u24 (ref)
        local u0 = nil
        beforeAll(function() -- Line: 36; upvalues: u0 (ref), ReactGlobals (upval)
            u0 = ReactGlobals.__REACT_DEVTOOLS_GLOBAL_HOOK__
        end)

        afterAll(function() -- Line: 40; upvalues: ReactGlobals (upval), u0 (ref)
            ReactGlobals.__REACT_DEVTOOLS_GLOBAL_HOOK__ = u0
        end)

        ;(if not ReactGlobals.__DEV__ then it.skip else it)(
            "should log an error when fibers aren't supported",
            function() -- Line: 45; upvalues: ReactGlobals (upval), expect (upval), u23 (upval)
                ReactGlobals.__REACT_DEVTOOLS_GLOBAL_HOOK__ = {isDisabled = false, supportsHooks = false}
                expect(function() -- Line: 50; upvalues: u23 (upval), expect (upval)
                    local v1 = u23.injectInternals({})
                    expect(v1).toBe(true)
                end).toErrorDev(
                    "The installed version of React DevTools is too old",
                    {withoutStack = true}
                )
            end
        )

        it(
            "attaches renderers",
            function()
                -- Line: 62
                -- upvalues: Map (upval), jest (upval), ReactGlobals (upval), u24 (upval), expect (upval)
                local v1 = {
                    findFiberByHostInstance = function() -- Line: 64
                    end,
                }
                local v2 = {
                    findFiberByHostInstance = function() -- Line: 67
                    end,
                }
                local v3 = {
                    renderers = Map.new({{123, v1}, {456, v2}}),
                    rendererInterfaces = Map.new(),
                    emit = jest.fn(),
                    sub = jest.fn(),
                }
                local v4 = {addListener = jest.fn()}
                ReactGlobals.__REACT_DEVTOOLS_GLOBAL_HOOK__ = v3

                u24.backend.initBackend(
                    v3,
                    v4,
                    {}
                )

                expect(v3.emit).toHaveBeenCalledTimes(3)

                ;(expect(v3.emit)).toHaveBeenNthCalledWith(
                    1,
                    "renderer-attached",
                    {id = 123, renderer = v1, rendererInterface = expect.anything()}
                )

                ;(expect(v3.emit)).toHaveBeenNthCalledWith(
                    2,
                    "renderer-attached",
                    {id = 456, renderer = v2, rendererInterface = expect.anything()}
                )

                expect(v3.emit).toHaveBeenNthCalledWith(3, "react-devtools", v4)
            end
        )
    end
)