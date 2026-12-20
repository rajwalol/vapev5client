-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactFiberHostContext-internal.spec"]
-- Decompile time: 8.25 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local expect = JestGlobals.expect
local jest = JestGlobals.jest
local describe = JestGlobals.describe
local beforeEach = JestGlobals.beforeEach
local it = JestGlobals.it

describe(
    "ReactFiberHostContext",
    function() -- Line: 20; upvalues: beforeEach (val), jest (val), Parent (val), it (val), expect (val)
        local u0 = nil
        local u1 = nil
        local u2 = nil

        beforeEach(function() -- Line: 25; upvalues: jest (upval), u2 (ref), Parent (upval), u0 (ref), u1 (ref)
            jest.resetModules()

            u2 = require(Parent.React)
            u0 = require(script.Parent.Parent)
            u1 = require(script.Parent.Parent.ReactRootTags)
        end)

        it(
            "works with nil host context",
            function() -- Line: 32; upvalues: u0 (ref), u1 (ref), u2 (ref), expect (upval)
                local u0_2 = 0
                local v1 = u0({
                    supportsMutation = true,
                    prepareForCommit = function() -- Line: 35
                        return nil
                    end,
                    resetAfterCommit = function() -- Line: 38
                    end,
                    getRootHostContext = function() -- Line: 39
                        return nil
                    end,
                    getChildHostContext = function() -- Line: 42
                        return nil
                    end,
                    shouldSetTextContent = function() -- Line: 45
                        return false
                    end,
                    createInstance = function() -- Line: 48; upvalues: u0_2 (ref)
                        u0_2 = u0_2 + 1
                    end,
                    finalizeInitialChildren = function() -- Line: 51
                        return nil
                    end,
                    appendInitialChild = function() -- Line: 54
                        return nil
                    end,
                    now = function() -- Line: 57
                        return 0
                    end,
                    appendChildToContainer = function() -- Line: 60
                        return nil
                    end,
                    clearContainer = function() -- Line: 63
                    end,
                })
                local v2 = v1.createContainer(nil, u1, false, nil)

                v1.updateContainer(u2.createElement("a", nil, u2.createElement("b")), v2, nil, nil)
                expect(u0_2).toBe(2)
            end
        )

        it(
            "should send the context to prepareForCommit and resetAfterCommit",
            function() -- Line: 86; upvalues: u0 (ref), expect (upval), u1 (ref), u2 (ref)
                local u0_2 = {}
                local v1 = u0({
                    supportsMutation = true,
                    prepareForCommit = function(a1) -- Line: 89; upvalues: expect (upval), u0_2 (val)
                        expect(a1).toBe(u0_2)
                        return nil
                    end,
                    resetAfterCommit = function(a1) -- Line: 93; upvalues: expect (upval), u0_2 (val)
                        expect(a1).toBe(u0_2)
                    end,
                    getRootHostContext = function() -- Line: 96
                        return nil
                    end,
                    getChildHostContext = function() -- Line: 99
                        return nil
                    end,
                    shouldSetTextContent = function() -- Line: 102
                        return false
                    end,
                    createInstance = function() -- Line: 105
                        return nil
                    end,
                    finalizeInitialChildren = function() -- Line: 108
                        return nil
                    end,
                    appendInitialChild = function() -- Line: 111
                        return nil
                    end,
                    now = function() -- Line: 114
                        return 0
                    end,
                    appendChildToContainer = function() -- Line: 117
                        return nil
                    end,
                    clearContainer = function() -- Line: 120
                    end,
                })
                local v2 = v1.createContainer(u0_2, u1, false, nil)

                v1.updateContainer(u2.createElement("a", nil, u2.createElement("b")), v2, nil, nil)
            end
        )
    end
)