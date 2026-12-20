-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].__tests__["ReactFiberComponentStack.roblox.spec"]
-- Decompile time: 5.60 ms

local Parent = script.Parent.Parent.Parent
local Error = require(Parent.LuauPolyfill).Error
local v1 = require(Parent.Dev.JestGlobals)
local expect = v1.expect
local describe = v1.describe
local beforeEach = v1.beforeEach
local it = v1.it
local jest = v1.jest

require(script.Parent.Parent.ReactInternalTypes)

local u25 = nil
describe(
    "ReactFiberComponentStack",
    function() -- Line: 15; upvalues: beforeEach (val), jest (val), u25 (ref), it (val), expect (val), Error (val)
        beforeEach(function() -- Line: 16; upvalues: jest (upval), u25 (upval)
            jest.resetModules()

            u25 = require(script.Parent.Parent.ReactFiberComponentStack)
        end)

        it(
            "given a nil fiber then it gives correct error message",
            function() -- Line: 21; upvalues: u25 (upval), expect (upval)
                local v1 = u25.getStackByFiberInDevAndProd(nil)
                expect(v1).toContain("attempt to index nil")
            end
        )

        it(
            "given a fiber that throws Error then it gives correct error message",
            function() -- Line: 27; upvalues: Error (upval), u25 (upval), expect (upval)
                local v1 = {}
                local v2 = {
                    __index = function(a1, a2) -- Line: 30; upvalues: Error (upval)
                        if a2 == "tag" then
                            error(Error.new("this was an error object in a spec file"))
                        end

                        return nil
                    end,
                }

                setmetatable(v1, v2)

                local v3 = u25.getStackByFiberInDevAndProd(v1)
                expect(v3).toContain("this was an error object in a spec file")
            end
        )

        it(
            "given a fiber that throws a non-Error table then it gives correct error message",
            function() -- Line: 46; upvalues: u25 (upval), expect (upval)
                local u0 = {}
                local v1 = {
                    __tostring = function(a1, a2) -- Line: 49
                        return "this was a custom __tostring"
                    end,
                }

                setmetatable(u0, v1)

                local v2 = {}
                local v3 = {
                    __index = function(a1, a2) -- Line: 56; upvalues: u0 (val)
                        if a2 == "tag" then
                            error(u0)
                        end

                        return nil
                    end,
                }

                setmetatable(v2, v3)

                local v4 = u25.getStackByFiberInDevAndProd(v2)
                expect(v4).toContain("this was a custom __tostring")
            end
        )
    end
)