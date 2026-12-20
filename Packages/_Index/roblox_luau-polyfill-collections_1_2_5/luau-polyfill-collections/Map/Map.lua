-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Map.Map
-- Decompile time: 14.10 ms

local __DEV__ = _G.__DEV__
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local forEach = require(Parent_2.Array.forEach)
local map = require(Parent_2.Array.map)
local isArray = require(Parent_2.Array.isArray)
local u21 = require(Parent.InstanceOf)

require(Parent.ES7Types)

local u25 = {}

function u25.new(a1) -- Line: 25; upvalues: isArray (val), __DEV__ (val), u21 (val), u25 (val)
    local v1 = nil
    local v2 = nil

    if a1 == nil then
        v1 = {}
        v2 = {}
    elseif isArray(a1) then
        local v3, v4

        if __DEV__ and #a1 > 0 and typeof(a1[1]) ~= "table" then
            error("Value `" .. (typeof(a1[1])) .. "` is not an entry object.\n Cannot create Map from {K, V} form, it must be { {K, V}... }")
        end

        v1 = table.create(#a1)
        v2 = {}
        local v5 = nil
        local v6 = nil

        for i, j in a1, v5, v6 do
            v3 = j[1]

            if __DEV__ and v3 == nil then
                error("cannot create Map from a table that isn't an array.")
            end

            v4 = j[2]

            if v2[v3] == nil then
                table.insert(v1, v3)
            end

            v2[v3] = v4
        end
    elseif not u21(a1, u25) then
        error(("`%s` `%s` is not iterable, cannot make Map using it"):format(typeof(a1), (tostring(a1))))
    else
        v1 = table.clone(a1._array)
        v2 = table.clone(a1._map)
    end

    return (setmetatable(
        {size = #v1, _map = v2, _array = v1},
        u25
    ))
end

function u25:set(a2, a3) -- Line: 74
    if self._map[a2] == nil then
        self.size = self.size + 1
        table.insert(self._array, a2)
    end

    self._map[a2] = a3

    return self
end

function u25.get(a1, a2) -- Line: 86
    return a1._map[a2]
end

function u25.clear(a1) -- Line: 90
    local _table = table
    a1.size = 0

    _table.clear(a1._map)
    _table.clear(a1._array)
end

function u25.delete(a1, a2) -- Line: 97
    if a1._map[a2] == nil then
        return false
    end

    a1.size = a1.size - 1
    a1._map[a2] = nil
    local v1 = table.find(a1._array, a2)

    if v1 then
        table.remove(a1._array, v1)
    end

    return true
end

function u25.forEach(a1, a2, a3) -- Line: 113; upvalues: __DEV__ (val), forEach (val)
    if __DEV__ and typeof(a2) ~= "function" then
        error("callback is not a function")
    end

    forEach(
        a1._array,
        function(a1_2) -- Line: 120; upvalues: a1 (val), a3 (val), a2 (val)
            local v1 = a1._map[a1_2]

            if a3 ~= nil then
                a2(a3, v1, a1_2, a1)
                return
            end

            a2(v1, a1_2, a1)
        end
    )
end

function u25.has(a1, a2) -- Line: 131
    return a1._map[a2] ~= nil
end

function u25.keys(a1) -- Line: 135
    return a1._array
end

function u25.values(a1) -- Line: 139; upvalues: map (val)
    return map(
        a1._array,
        function(a1_2) -- Line: 140; upvalues: a1 (val)
            return a1._map[a1_2]
        end
    )
end

function u25:entries() -- Line: 145; upvalues: map (val)
    return map(
        self._array,
        function(a1) -- Line: 146; upvalues: self (val)
            return {a1, self._map[a1]}
        end
    )
end

function u25.ipairs(a1) -- Line: 151; upvalues: __DEV__ (val)
    if __DEV__ then
        warn(debug.traceback("`for _,_ in myMap:ipairs() do` is deprecated and will be removed in a future release, please use `for _,_ in myMap do` instead\n", 2))
    end

    return ipairs(a1:entries())
end

function u25.__iter(a1) -- Line: 163
    return next, a1:entries()
end

function u25.__index(a1, a2) -- Line: 167; upvalues: u25 (val), __DEV__ (val)
    local v1 = rawget(u25, a2)

    if v1 ~= nil then
        return v1
    end

    if __DEV__ then
        assert(rawget(a1, "_map"), "Map has been corrupted, and is missing private state! Did you accidentally call table.clear() instead of map:clear()?")
    end

    return u25.get(a1, a2)
end

function u25.__newindex(a1, a2, a3) -- Line: 183
    a1:set(a2, a3)
end

return u25