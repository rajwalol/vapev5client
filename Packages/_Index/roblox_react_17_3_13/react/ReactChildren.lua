-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.ReactChildren
-- Decompile time: 17.48 ms

local mapIntoArray
local Parent = script.Parent.Parent

require(Parent.Shared)

local invariant = require(Parent.Shared).invariant
local ReactSymbols = require(Parent.Shared).ReactSymbols
local getIteratorFn = ReactSymbols.getIteratorFn
local REACT_ELEMENT_TYPE = ReactSymbols.REACT_ELEMENT_TYPE
local REACT_PORTAL_TYPE = ReactSymbols.REACT_PORTAL_TYPE
local Array = require(Parent.LuauPolyfill).Array
local v1 = require(script.Parent.ReactElement)
local isValidElement = v1.isValidElement
local cloneAndReplaceKey = v1.cloneAndReplaceKey

local function escape(a1) -- Line: 45; types: a1: string
    return "$" .. string.gsub(string.gsub(a1, "=", "=0"), ":", "=2")
end

local function escapeUserProvidedKey(a1) -- Line: 60; types: a1: string
    return a1
end

local function getElementKey(a1, a2) -- Line: 73; types: a2: number
    if typeof(a1) == "table" and a1 ~= nil and a1.key ~= nil then
        return "$" .. (string.gsub(string.gsub(tostring(a1.key), "=", "=0"), ":", "=2"))
    end

    return (tostring(a2))
end

function mapIntoArray(a1, a2, a3, a4, a5)
    -- Line: 86
    -- upvalues: REACT_ELEMENT_TYPE (val), REACT_PORTAL_TYPE (val), Array (val), mapIntoArray (val)
    -- upvalues: isValidElement (val), cloneAndReplaceKey (val), getIteratorFn (val)
    -- types: a3: string, a4: string, a5: function
    local v1, v2, v3, v4
    local v5 = typeof(a1)

    if v5 == "nil" or v5 == "boolean" or v5 == "userdata" then
        a1 = nil
    end

    local v6 = false

    if a1 == nil or v5 == "string" or v5 == "number" then
        v6 = true
    elseif v5 == "table" then
        v2 = a1["$$typeof"]

        if v2 == REACT_ELEMENT_TYPE or v2 == REACT_PORTAL_TYPE then
            v6 = true
        end
    end

    if v6 then
        v5 = a1
        v2 = a5(v5)

        if a4 ~= "" then
            v3 = a4
        else
            v1 = if typeof(v5) ~= "table" or v5 == nil or v5.key == nil then
                tostring(1)
            else
                "$" .. (string.gsub(string.gsub(tostring(v5.key), "=", "=0"), ":", "=2"))
            v3 = "." .. v1
        end

        if Array.isArray(v2) then
            v4 = ""

            if v3 ~= nil then
                v4 = v3 .. "/"
            end

            mapIntoArray(
                v2,
                a2,
                v4,
                "",
                function(a1) -- Line: 135
                    return a1
                end
            )
        elseif v2 ~= nil then
            if isValidElement(v2) then
                local key_2 = v2.key
                v2 = cloneAndReplaceKey(v2, a3 .. (if not key_2 then "" else if not v5 then (tostring(key_2)) .. "/" else if v5.key == key_2 then "" else (tostring(key_2)) .. "/") .. v3)
            end

            table.insert(a2, v2)
        end

        return 1
    end

    v6 = 0
    v4 = if a4 ~= "" then a4 .. ":" else "."

    if Array.isArray(a1) then
        v1 = #a1

        for i = 1, v1 do
            v2 = a1[i]
            v6 = v6
                + mapIntoArray(v2, a2, a3, v4 .. (if typeof(v2) ~= "table" or v2 == nil or v2.key == nil then tostring(i) else "$" .. (string.gsub(string.gsub(tostring(v2.key), "=", "=0"), ":", "=2"))), a5)
        end

        return v6
    end

    v1 = getIteratorFn(a1)

    if typeof(v1) == "function" then
        local value
        local v7 = v1(a1)
        local v8 = 1
        local v9 = v7.next()

        while not v9.done do
            value = v9.value
            v3 = v4
                .. (if typeof(value) ~= "table" or value == nil or value.key == nil then
                    tostring(v8)
                else
                    "$"
                        .. (string.gsub(string.gsub(tostring(value.key), "=", "=0"), ":", "=2")))
            v8 = v8 + 1
            v6 = v6 + mapIntoArray(value, a2, a3, v3, a5)
            v9 = v7.next()
        end
    end

    return v6
end

local function mapChildren(a1, a2, a3) -- Line: 253; upvalues: mapIntoArray (val); types: a2: function
    if a1 == nil then
        return nil
    end

    local v1 = {}
    local u5 = 1

    mapIntoArray(
        a1,
        v1,
        "",
        "",
        function(a1) -- Line: 263; upvalues: a2 (val), u5 (ref)
            local v1 = a2(a1, u5)
            u5 = u5 + 1

            return v1
        end
    )

    return v1
end

return {
    forEach = function(a1, a2, a3) -- Line: 305; upvalues: mapChildren (val); types: a2: function
        mapChildren(
            a1,
            function(...) -- Line: 310; upvalues: a2 (val)
                a2(...)
            end,
            a3
        )
    end,
    map = mapChildren,
    count = function(a1) -- Line: 281; upvalues: mapChildren (val)
        local u1 = 0
        mapChildren(
            a1,
            function() -- Line: 283; upvalues: u1 (ref)
                u1 = u1 + 1
            end
        )

        return u1
    end,
    only = function(a1) -- Line: 345; upvalues: invariant (val), isValidElement (val)
        invariant(isValidElement(a1), "React.Children.only expected to receive a single React element child.")
        return a1
    end,
    toArray = function(a1) -- Line: 324; upvalues: mapChildren (val)
        return mapChildren(
            a1,
            function(a1) -- Line: 325
                return a1
            end
        )
            or {}
    end,
}