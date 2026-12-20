-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].__tests__["ReactInstanceMap.roblox.spec"]
-- Decompile time: 8.85 ms

local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local ReactInstanceMap = require(Parent.Shared).ReactInstanceMap
local __DEV__ = ReactGlobals.__DEV__
local u32 = not require(Parent.SafeFlags).createGetFFlag("ReactInstanceMapDisableErrorChecking")()
    or __DEV__

describe(
    "get",
    function() -- Line: 22; upvalues: it (val), u32 (val), expect (val), ReactInstanceMap (val)
        it(
            "with invalid fiber",
            function() -- Line: 23; upvalues: u32 (upval), expect (upval), ReactInstanceMap (upval)
                local u0 = {_reactInternals = {tag = 0}}

                if u32 then
                    expect(function() -- Line: 31; upvalues: ReactInstanceMap (upval), u0 (val)
                        ReactInstanceMap.get(u0)
                    end).toThrow("invalid fiber in UNNAMED Component during get from ReactInstanceMap!")
                    return
                end

                expect(function() -- Line: 37; upvalues: ReactInstanceMap (upval), u0 (val)
                    ReactInstanceMap.get(u0)
                end).never.toThrow("invalid fiber in UNNAMED Component during get from ReactInstanceMap!")
            end
        )

        it(
            "with valid fiber that has invalid alternate",
            function() -- Line: 44; upvalues: u32 (upval), expect (upval), ReactInstanceMap (upval)
                local u0 = {
                    _reactInternals = {
                        tag = 0,
                        subtreeFlags = 0,
                        lanes = 0,
                        childLanes = 0,
                        alternate = {tag = 1},
                    },
                }

                if u32 then
                    expect(function() -- Line: 58; upvalues: ReactInstanceMap (upval), u0 (val)
                        ReactInstanceMap.get(u0)
                    end).toThrow("invalid alternate fiber (UNNAMED alternate) in UNNAMED Component during get from ReactInstanceMap!")
                    return
                end

                expect(function() -- Line: 64; upvalues: ReactInstanceMap (upval), u0 (val)
                    ReactInstanceMap.get(u0)
                end).never.toThrow("invalid alternate fiber (UNNAMED alternate) in UNNAMED Component during get from ReactInstanceMap!")
            end
        )
    end
)

describe(
    "set",
    function() -- Line: 72; upvalues: it (val), u32 (val), expect (val), ReactInstanceMap (val)
        it(
            "with invalid fiber",
            function() -- Line: 73; upvalues: u32 (upval), expect (upval), ReactInstanceMap (upval)
                local u0 = {tag = 0}

                if u32 then
                    expect(function() -- Line: 79; upvalues: ReactInstanceMap (upval), u0 (val)
                        ReactInstanceMap.set(
                            {displayName = "MyComponent"},
                            u0
                        )
                    end).toThrow("invalid fiber in MyComponent being set in ReactInstanceMap!")
                    return
                end

                expect(function() -- Line: 83; upvalues: ReactInstanceMap (upval), u0 (val)
                    ReactInstanceMap.set(
                        {displayName = "MyComponent"},
                        u0
                    )
                end).never.toThrow("invalid fiber in MyComponent being set in ReactInstanceMap!")
            end
        )

        it(
            "with valid fiber with no return that has invalid alternate",
            function() -- Line: 90; upvalues: u32 (upval), expect (upval), ReactInstanceMap (upval)
                local u0 = {
                    tag = 0,
                    subtreeFlags = 0,
                    lanes = 0,
                    childLanes = 0,
                    alternate = {tag = 1},
                }

                if u32 then
                    expect(function() -- Line: 102; upvalues: ReactInstanceMap (upval), u0 (val)
                        ReactInstanceMap.set(
                            {},
                            u0
                        )
                    end).toThrow("invalid alternate fiber (UNNAMED alternate) in UNNAMED Component being set in ReactInstanceMap!")
                    return
                end

                expect(function() -- Line: 108; upvalues: ReactInstanceMap (upval), u0 (val)
                    ReactInstanceMap.set(
                        {},
                        u0
                    )
                end).never.toThrow("invalid alternate fiber (UNNAMED alternate) in UNNAMED Component being set in ReactInstanceMap!")
            end
        )

        it(
            "with valid fiber with a valid return_ that has invalid alternate",
            function() -- Line: 115; upvalues: u32 (upval), expect (upval), ReactInstanceMap (upval)
                local u0 = {
                    tag = 0,
                    subtreeFlags = 0,
                    lanes = 0,
                    childLanes = 0,
                    alternate = {tag = 1, subtreeFlags = 1, lanes = 1, childLanes = 1},
                    return_ = {
                        tag = 2,
                        subtreeFlags = 2,
                        lanes = 2,
                        childLanes = 2,
                        alternate = {tag = 3},
                    },
                }

                if u32 then
                    expect(function() -- Line: 139; upvalues: ReactInstanceMap (upval), u0 (val)
                        ReactInstanceMap.set(
                            {},
                            u0
                        )
                    end).toThrow("invalid alternate fiber (UNNAMED alternate) in UNNAMED Component being set in ReactInstanceMap! { tag: 3 }\n (from original fiber UNNAMED Component)")
                    return
                end

                expect(function() -- Line: 145; upvalues: ReactInstanceMap (upval), u0 (val)
                    ReactInstanceMap.set(
                        {},
                        u0
                    )
                end).never.toThrow("invalid alternate fiber (UNNAMED alternate) in UNNAMED Component being set in ReactInstanceMap! { tag: 3 }\n (from original fiber UNNAMED Component)")
            end
        )
    end
)