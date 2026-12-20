-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].__tests__["ReactSymbols-internal.spec"]
-- Decompile time: 3.65 ms

local Parent_3 = script.Parent.Parent.Parent
local it = require(Parent_3.Dev.JestGlobals).it

local function expectToBeUnique(a1) -- Line: 19
    local _error, format, v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if v2[j] ~= nil then
            _error = error
            format = string.format
            v1 = tostring(j)

            _error(format("%s value %s is the same as %s", i, v1, v2[j]))
        end

        v2[j] = i
    end
end

it.skip(
    "Symbol values should be unique",
    function() -- Line: 39
    end
)

it(
    "numeric values should be unique",
    function() -- Line: 47; upvalues: expectToBeUnique (val)
        expectToBeUnique((require(script.Parent.Parent.ReactSymbols)))
    end
)