-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill@1.2.5"]["luau-polyfill"].Error["Error.global"]
-- Decompile time: 5.79 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

local u8 = {}
u8.__index = u8

function u8.__tostring(a1) -- Line: 15; upvalues: u8 (val)
    return getmetatable(u8).__tostring(a1)
end

local function __createError(a1) -- Line: 21; upvalues: u8 (val); types: a1: string?
    local v1 = {name = "Error", message = a1 or ""}
    local v2 = setmetatable(v1, u8)

    u8.__captureStackTrace(v2, 4)

    return v2
end

function u8.new(a1) -- Line: 30; upvalues: u8 (val); types: a1: string?
    local v1 = {name = "Error", message = a1 or ""}
    local v2 = setmetatable(v1, u8)

    u8.__captureStackTrace(v2, 4)

    return v2
end

function u8.captureStackTrace(a1, a2) -- Line: 34; upvalues: u8 (val); types: a1: table
    u8.__captureStackTrace(a1, 3, a2)
end

function u8.__captureStackTrace(a1, a2, a3) -- Line: 38; upvalues: u8 (val); types: a1: table, a2: number
    if typeof(a3) ~= "function" then
        a1.__stack = debug.traceback(nil, a2)
    else
        local v1 = debug.traceback(nil, a2)
        local v2 = debug.info(a3, "n")
        local v3 = string.find(v1, string.gsub(debug.info(a3, "s"), "([%(%)%.%%%+%-%*%?%[%^%$])", "%%%1") .. ":%d* function " .. v2)
        local v4 = nil

        if v3 ~= nil then
            local v5, v6 = string.find(v1, "\n", v3 + 1)
            v4 = v6
        end

        if v4 ~= nil then
            v1 = string.sub(v1, v4 + 1)
        end

        a1.__stack = v1
    end

    u8.__recalculateStacktrace(a1)
end

function u8.__recalculateStacktrace(a1) -- Line: 62; types: a1: table
    local message = a1.message
    local v1 = (a1.name or "Error")
        .. (if message == nil then "" else if message == "" then "" else ": " .. message)
    a1.stack = v1 .. "\n" .. (if not a1.__stack then "" else a1.__stack)
end

return (setmetatable(
    u8,
    {
        __call = function(a1, ...) -- Line: 74; upvalues: u8 (val)
            local v1 = {name = "Error", message = (...) or ""}
            local v2 = setmetatable(v1, u8)

            u8.__captureStackTrace(v2, 4)

            return v2
        end,
        __tostring = function(a1) -- Line: 77
            if a1.name == nil then
                return (tostring("Error"))
            end

            if a1.message and a1.message ~= "" then
                return string.format("%s: %s", tostring(a1.name), (tostring(a1.message)))
            end

            return (tostring(a1.name))
        end,
    }
))