-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-console@1.2.5"]["luau-polyfill-console"].makeConsoleImpl
-- Decompile time: 3.95 ms

local Parent = script.Parent.Parent
local inspect = require(Parent.Collections).inspect

return function() -- Line: 8; upvalues: inspect (val)
    local v1 = {}
    local u1 = 0

    local function indent() -- Line: 12; upvalues: u1 (ref)
        return string.rep("  ", u1)
    end

    function v1.log(a1, ...) -- Line: 16; upvalues: inspect (upval), u1 (ref)
        print((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))
    end

    function v1.debug(a1, ...) -- Line: 26; upvalues: inspect (upval), u1 (ref)
        print((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))
    end

    function v1.info(a1, ...) -- Line: 36; upvalues: inspect (upval), u1 (ref)
        print((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))
    end

    function v1.warn(a1, ...) -- Line: 46; upvalues: inspect (upval), u1 (ref)
        warn((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))
    end

    function v1.error(a1, ...) -- Line: 56; upvalues: inspect (upval), u1 (ref)
        warn((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))
    end

    function v1.group(a1, ...) -- Line: 68; upvalues: inspect (upval), u1 (ref)
        print((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))

        u1 = u1 + 1
    end

    function v1.groupCollapsed(a1, ...) -- Line: 79; upvalues: inspect (upval), u1 (ref)
        print((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))

        u1 = u1 + 1
    end

    function v1.groupEnd() -- Line: 91; upvalues: u1 (ref)
        if u1 > 0 then
            u1 = u1 - 1
        end
    end

    return v1
end