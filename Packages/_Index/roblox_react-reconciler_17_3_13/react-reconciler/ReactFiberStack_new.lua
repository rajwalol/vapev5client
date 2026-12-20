-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"]["ReactFiberStack.new"]
-- Decompile time: 6.80 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.Shared).console

require(script.Parent.ReactInternalTypes)

local u16 = {}
local u17 = {}
local u20 = nil

if ReactGlobals.__DEV__ then
    u20 = {}
end

local u21 = 0

return {
    createCursor = function(a1) -- Line: 36
        return {current = a1}
    end,
    isEmpty = function() -- Line: 42; upvalues: u21 (ref)
        return u21 == 0
    end,
    pop = function(a1, a2)
        -- Line: 46
        -- upvalues: u21 (ref), ReactGlobals (val), console (val), u20 (ref), u17 (val), u16 (val)
        -- types: a1: table
        if u21 < 1 then
            if ReactGlobals.__DEV__ then
                console.error("Unexpected pop.")
            end

            return
        end

        if ReactGlobals.__DEV__ and a2 ~= u20[u21] then
            console.error("Unexpected Fiber popped.")
        end

        local v1 = u17[u21]

        if v1 ~= u16 then
            a1.current = v1
        else
            a1.current = nil
        end

        u17[u21] = nil

        if ReactGlobals.__DEV__ then
            u20[u21] = nil
        end

        u21 = u21 - 1
    end,
    push = function(a1, a2, a3)
        -- Line: 78
        -- upvalues: u21 (ref), u17 (val), u16 (val), ReactGlobals (val), u20 (ref)
        -- types: a1: table
        u21 = u21 + 1
        local current = a1.current

        if current ~= nil then
            u17[u21] = current
        else
            u17[u21] = u16
        end

        if ReactGlobals.__DEV__ then
            u20[u21] = a3
        end

        a1.current = a2
    end,
    checkThatStackIsEmpty = function() -- Line: 95; upvalues: ReactGlobals (val), u21 (ref), console (val)
        if ReactGlobals.__DEV__ and u21 ~= 0 then
            console.error("Expected an empty stack. Something was not reset properly.")
        end
    end,
    resetStackAfterFatalErrorInDev = function() -- Line: 103; upvalues: ReactGlobals (val), u21 (ref), u17 (val), u20 (ref)
        if ReactGlobals.__DEV__ then
            u21 = 0
            table.clear(u17)
            table.clear(u20)
        end
    end,
}