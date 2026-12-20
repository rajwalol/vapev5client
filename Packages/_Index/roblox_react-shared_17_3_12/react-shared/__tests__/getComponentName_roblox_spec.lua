-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].__tests__["getComponentName.roblox.spec"]
-- Decompile time: 7.67 ms

local Parent = script.Parent.Parent.Parent
local JestGlobals = require(Parent.Dev.JestGlobals)
local beforeEach = JestGlobals.beforeEach
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local u12 = nil
local u13 = nil

local function MyComponent() -- Line: 10
end

local function u15() -- Line: 11
end

beforeEach(function() -- Line: 13; upvalues: u12 (ref), Parent (val), u13 (ref)
    u12 = require(Parent.Dev.React)
    u13 = require(Parent.Shared).getComponentName
end)

describe(
    "function components",
    function() -- Line: 19; upvalues: it (val), expect (val), u13 (ref), MyComponent (val)
        it(
            "gets name from non-anonymous function",
            function() -- Line: 20; upvalues: expect (upval), u13 (upval), MyComponent (upval)
                expect(u13(MyComponent)).toBe("MyComponent")
            end
        )

        it(
            "gets fileName:lineNumber from anonymous function",
            function() -- Line: 23; upvalues: expect (upval), u13 (upval)
                expect(
                    u13(function() -- Line: 24
                    end)
                ).toMatch("getComponentName.roblox.spec:[0-9]*")
            end
        )
    end
)

describe(
    "Lazy components",
    function() -- Line: 30; upvalues: it (val), u12 (ref), MyComponent (val), expect (val), u13 (ref), u15 (val)
        it(
            "gets name from lazy-wrapped non-anonymous function",
            function() -- Line: 31; upvalues: u12 (upval), MyComponent (upval), expect (upval), u13 (upval)
                local v1 = u12.lazy(function() -- Line: 32; upvalues: MyComponent (upval)
                    return {
                        andThen = function(a1, a2) -- Line: 34; upvalues: MyComponent (upval)
                            a2({default = MyComponent})
                        end,
                    }
                end)
                expect(u13(v1)).toBe("MyComponent")
            end
        )

        it(
            "gets fileName:lineNumber from lazy-wrapped anonymous function",
            function() -- Line: 41; upvalues: u12 (upval), u15 (upval), expect (upval), u13 (upval)
                local v1 = u12.lazy(function() -- Line: 42; upvalues: u15 (upval)
                    return {
                        andThen = function(a1, a2) -- Line: 44; upvalues: u15 (upval)
                            a2({default = u15})
                        end,
                    }
                end)
                expect(u13(v1)).toMatch("getComponentName.roblox.spec:[0-9]*")
            end
        )
    end
)