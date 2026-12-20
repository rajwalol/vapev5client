-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].__tests__["ReactErrorUtils-internal.spec"]
-- Decompile time: 16.77 ms

local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local Error = require(Parent.LuauPolyfill).Error
local v1 = require(Parent.Dev.JestGlobals)
local afterEach = v1.afterEach
local beforeEach = v1.beforeEach
local expect = v1.expect
local it = v1.it
local jest = v1.jest
local u21 = nil

beforeEach(function() -- Line: 23; upvalues: jest (val), u21 (ref)
    jest.resetModules()

    u21 = require(script.Parent.Parent.ReactErrorUtils)
end)

afterEach(function() -- Line: 29; upvalues: jest (val)
    jest.unmock(script.Parent.Parent.invokeGuardedCallbackImpl)
end)

it(
    "it should rethrow caught errors",
    function() -- Line: 33; upvalues: Error (val), u21 (ref), expect (val)
        local foo = Error("foo")
        u21.invokeGuardedCallbackAndCatchFirstError(
            "foo",
            function() -- Line: 35; upvalues: foo (val)
                error(foo)
            end,
            nil
        )

        expect(u21.hasCaughtError()).toBe(false)

        expect(function() -- Line: 40; upvalues: u21 (upval)
            u21.rethrowCaughtError()
        end).toThrow(foo)
    end
)

it(
    "should call the callback the passed arguments",
    function() -- Line: 45; upvalues: jest (val), u21 (ref), expect (val)
        local v1 = jest.fn()
        u21.invokeGuardedCallback("foo", v1, nil, "arg1", "arg2")
        expect(v1).toBeCalledWith("arg1", "arg2")
    end
)

it(
    "should call the callback with the provided context",
    function() -- Line: 57; upvalues: u21 (ref), expect (val)
        local v1 = {didCall = false}
        u21.invokeGuardedCallback(
            "foo",
            function(a1) -- Line: 59
                a1.didCall = true
            end,
            v1
        )

        expect(v1.didCall).toBe(true)
    end
)

it(
    "should catch errors",
    function() -- Line: 65; upvalues: Error (val), u21 (ref), expect (val)
        local u1 = Error()
        expect(
            (u21.invokeGuardedCallback(
                "foo",
                function() -- Line: 67; upvalues: u1 (val)
                    error(u1)
                end,
                nil,
                "arg1",
                "arg2"
            ))
        ).toBe(nil)

        expect(u21.hasCaughtError()).toBe(true)
        expect(u21.clearCaughtError()).toBe(u1)
    end
)

it(
    "should return false from clearCaughtError if no error was thrown",
    function() -- Line: 75; upvalues: jest (val), u21 (ref), expect (val)
        local v1 = jest.fn()
        u21.invokeGuardedCallback("foo", v1, nil)
        expect(u21.hasCaughtError()).toBe(false)
        expect(u21.clearCaughtError).toThrow("no error was captured")
    end
)

it(
    "can nest with same debug name",
    function() -- Line: 82; upvalues: Error (val), u21 (ref), expect (val)
        local u1 = Error()
        local u2 = nil
        local u4 = Error()

        u21.invokeGuardedCallback(
            "foo",
            function() -- Line: 86; upvalues: u21 (upval), u1 (val), u2 (ref), u4 (val)
                u21.invokeGuardedCallback(
                    "foo",
                    function() -- Line: 87; upvalues: u1 (upval)
                        error(u1)
                    end,
                    nil
                )

                u2 = u21.clearCaughtError()
                error(u4)
            end,
            nil
        )

        local v1 = u21.clearCaughtError()
        expect(u2).toBe(u1)
        expect(v1).toBe(u4)
    end
)

it(
    "handles nested errors",
    function() -- Line: 99; upvalues: Error (val), u21 (ref), expect (val)
        local u1 = Error()
        local u2 = nil

        u21.invokeGuardedCallback(
            "foo",
            function() -- Line: 102; upvalues: u21 (upval), u1 (val), u2 (ref)
                u21.invokeGuardedCallback(
                    "foo",
                    function() -- Line: 103; upvalues: u1 (upval)
                        error(u1)
                    end,
                    nil
                )

                u2 = u21.clearCaughtError()
            end,
            nil
        )

        expect(u21.hasCaughtError()).toBe(false)
        expect(u2).toBe(u1)
    end
)

it(
    "handles nested errors in separate renderers",
    function() -- Line: 114; upvalues: jest (val), expect (val), Error (val)
        local ReactErrorUtils_2 = require(script.Parent.Parent.ReactErrorUtils)
        jest.resetModules()

        local ReactErrorUtils = require(script.Parent.Parent.ReactErrorUtils)
        expect(ReactErrorUtils_2).never.toEqual(ReactErrorUtils)

        local u22 = {}
        ReactErrorUtils_2.invokeGuardedCallback(
            nil,
            function() -- Line: 122; upvalues: ReactErrorUtils (val), Error (upval), u22 (val)
                ReactErrorUtils.invokeGuardedCallback(
                    nil,
                    function() -- Line: 123; upvalues: Error (upval)
                        error(Error("nested error"))
                    end
                )

                table.insert(u22, (ReactErrorUtils.hasCaughtError()))
                table.insert(u22, (ReactErrorUtils.clearCaughtError()).message)
            end,
            nil
        )

        table.insert(u22, (ReactErrorUtils_2.hasCaughtError()))
        ;(expect(u22)).toEqual({true, "nested error", false})
    end
)

if not ReactGlobals.__DEV__ then
    it(
        "catches nil values",
        function() -- Line: 141; upvalues: u21 (ref), expect (val)
            u21.invokeGuardedCallback(
                nil,
                function() -- Line: 142
                    error(nil)
                end,
                nil
            )

            expect(u21.hasCaughtError()).toBe(true)
            expect(u21.clearCaughtError()).toBe(nil)
        end
    )
end

it(
    "can be shimmed",
    function() -- Line: 150; upvalues: jest (val), u21 (ref), Error (val), expect (val)
        local u0 = {}
        jest.resetModules()

        jest.mock(
            script.Parent.Parent.invokeGuardedCallbackImpl,
            function() -- Line: 153; upvalues: u0 (val)
                return function(a1, a2, a3, a4, a5) -- Line: 154; upvalues: u0 (upval)
                    table.insert(u0, a5)

                    local success, err = pcall(a3, a4, a5)

                    if not success then
                        a1.onError(err)
                    end
                end
            end
        )

        u21 = require(script.Parent.Parent.ReactErrorUtils)
        local foo = Error("foo")

        u21.invokeGuardedCallbackAndCatchFirstError(
            "foo",
            function() -- Line: 168; upvalues: foo (val)
                error(foo)
            end,
            nil,
            "somearg"
        )

        expect(function() -- Line: 178; upvalues: u21 (upval)
            u21.rethrowCaughtError()
        end).toThrow(foo)

        ;(expect(u0)).toEqual({"somearg"})
    end
)