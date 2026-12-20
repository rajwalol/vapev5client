-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill@1.2.5"]["luau-polyfill"].AssertionError["AssertionError.global"]
-- Decompile time: 66.74 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Collections = require(Parent_2.Collections)
local Array = Collections.Array
local Object = Collections.Object
local Boolean = require(Parent_2.Boolean)
local String = require(Parent_2.String)

require(Parent_2.ES7Types)

local inspect = Collections.inspect
local u22 = require(Parent.Error)
local u26 = require(Parent_2.InstanceOf)
local u27 = {}
u27.stderr = {
    isTTY = false,
    columns = 0,
    hasColors = function(...) -- Line: 48
        return true
    end,
}

function ErrorCaptureStackTrace(a1, ...) -- Line: 55; upvalues: u22 (val)
    u22.captureStackTrace(a1, ...)
end

local function removeColors(a1) -- Line: 60
    return a1
end

local u32 = ""
local u33 = ""
local u34 = ""
local u35 = ""
local u36 = {
    deepStrictEqual = "Expected values to be strictly deep-equal:",
    strictEqual = "Expected values to be strictly equal:",
    strictEqualObject = "Expected \"actual\" to be reference-equal to \"expected\":",
    deepEqual = "Expected values to be loosely deep-equal:",
    notDeepStrictEqual = "Expected \"actual\" not to be strictly deep-equal to:",
    notStrictEqual = "Expected \"actual\" to be strictly unequal to:",
    notStrictEqualObject = "Expected \"actual\" not to be reference-equal to \"expected\":",
    notDeepEqual = "Expected \"actual\" not to be loosely deep-equal to:",
    notIdentical = "Values have same structure but are not reference-equal:",
    notDeepEqualUnequal = "Expected values not to be loosely deep-equal:",
}

local function copyError(a1) -- Line: 88; upvalues: Object (val)
    local v1 = {}

    for i, j in (Object.keys(a1)) do
        v1[j] = a1[j]
    end

    v1.message = a1.message

    return v1
end

local function inspectValue(a1) -- Line: 99; upvalues: inspect (val)
    return inspect(
        a1,
        {
            compact = false,
            customInspect = false,
            depth = 1000,
            maxArrayLength = (1 / 0),
            showHidden = false,
            showProxy = false,
            sorted = true,
            getters = true,
        }
    )
end

local function createErrDiff(a1, a2, a3)
    -- Line: 114
    -- upvalues: inspect (val), String (val), Boolean (val), u36 (val), u27 (val), u32 (ref), u35 (ref), Array (val)
    -- upvalues: u33 (ref), u34 (ref)
    local columns, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21
    local dispatch = 0

    while true do
        if dispatch < 29 then
            if dispatch < 14 then
                if dispatch < 7 then
                    if not (dispatch < 3) then
                        dispatch = if dispatch < 5 then
                            if dispatch < 4 then
                                if typeof(a2) ~= "table" then 5 else 4
                            else
                                if a2 ~= nil then 7 else 5
                        else
                            if dispatch < 6 then
                                if typeof(a1) ~= "function" then 8 else 6
                            else
                                if typeof(a2) ~= "function" then 8 else 7
                    elseif dispatch < 1 then
                        v15 = ""
                        v16 = ""
                        v17 = ""
                        v18 = false
                        v19 = inspect(
                            a1,
                            {
                                compact = false,
                                customInspect = false,
                                depth = 1000,
                                maxArrayLength = (1 / 0),
                                showHidden = false,
                                showProxy = false,
                                sorted = true,
                                getters = true,
                            }
                        )
                        v20 = String.split(v19, "\n")
                        v21 = String.split(
                            inspect(
                                a2,
                                {
                                    compact = false,
                                    customInspect = false,
                                    depth = 1000,
                                    maxArrayLength = (1 / 0),
                                    showHidden = false,
                                    showProxy = false,
                                    sorted = true,
                                    getters = true,
                                }
                            ),
                            "\n"
                        )
                        v1 = 0
                        v2 = ""
                        dispatch = if a3 ~= "strictEqual" then 8 else 1
                    else
                        dispatch = if dispatch < 2 then
                            if typeof(a1) ~= "table" then 5 else 2
                        else
                            if a1 == nil then 5 else 3
                    end
                elseif dispatch < 10 then
                    if dispatch < 8 then
                        a3 = "strictEqualObject"
                        dispatch = 8
                    else
                        dispatch = if dispatch < 9 then
                            if #v20 ~= 1 then 32 else 9
                        else
                            if #v21 ~= 1 then 32 else 10
                    end
                elseif dispatch < 12 then
                    if dispatch < 11 then
                        dispatch = if v20[1] == v21[1] then 32 else 11
                    else
                        v3 = v20[1]
                        dispatch = if not Boolean.toJSBoolean(false) then 13 else 12
                    end
                else
                    if dispatch < 13 then end

                    v4 = v21[1]
                    dispatch = 14
                end
            elseif dispatch < 21 then
                if not (dispatch < 17) then
                    dispatch = if dispatch < 19 then
                        if dispatch < 18 then
                            if typeof(a2) ~= "table" then 19 else 18
                        else
                            if a2 ~= nil then 32 else 19
                    else
                        if dispatch < 20 then if a1 ~= 0 then 21 else 20 else if a2 == 0 then 32 else 21
                elseif dispatch < 15 then
                    v5 = (string.len(v3)) + string.len(v4)
                    dispatch = if not (v5 <= 12) then 23 else 15
                else
                    dispatch = if dispatch < 16 then
                        if typeof(a1) ~= "table" then 17 else 16
                    else
                        if a1 ~= nil then 32 else 17
                end
            elseif dispatch < 25 then
                if dispatch < 23 then
                    return (("%s\n\n"):format(u36[a3])) .. ("%s !== %s\n"):format(v20[1], v21[1])
                else
                    dispatch = if dispatch < 24 then
                        if a3 == "strictEqualObject" then 32 else 24
                    else
                        if not u27.stderr.isTTY then 26 else 25
                end
            elseif dispatch < 27 then
                columns = if dispatch < 26 then u27.stderr.columns else 80
                dispatch = 27
            else
                dispatch = if dispatch < 28 then
                    if not (v5 < columns) then 32 else 28
                else
                    if (string.sub(v3, v1 + 1, v1 + 1))
                        ~= string.sub(v4, v1 + 1, v1 + 1) then
                        30
                    else
                        29
            end
        elseif dispatch < 43 then
            if dispatch < 36 then
                if dispatch < 32 then
                    if dispatch < 30 then
                        v1 = v1 + 1
                        dispatch = 28
                    elseif dispatch < 31 then
                        dispatch = if not (v1 > 2) then 32 else 31
                    else
                        v2 = ("\n  %s^"):format((string.rep(" ", v1)))
                        v1 = 0
                        dispatch = 32
                    end
                elseif dispatch < 34 then
                    if dispatch < 33 then
                        v3 = v20[#v20]
                        v4 = v21[#v21]
                        dispatch = 33
                    else
                        dispatch = if v3 ~= v4 then 40 else 34
                    end
                elseif dispatch < 35 then
                    v5 = v1
                    v1 = v1 + 1
                    dispatch = if not (v5 < 3) then 36 else 35
                else
                    v17 = ("\n  %s%s"):format(v3, v17)
                    dispatch = 37
                end
            elseif dispatch < 39 then
                if dispatch < 37 then
                    v15 = v3
                    dispatch = 37
                elseif dispatch < 38 then
                    table.remove(v20)
                    table.remove(v21)

                    dispatch = if #v20 == 0 then 40 else 38
                else
                    dispatch = if #v21 == 0 then 40 else 39
                end
            elseif dispatch < 41 then
                if dispatch < 40 then
                    v3 = v20[#v20]
                    v4 = v21[#v21]
                    dispatch = 33
                else
                    v4 = math.max(#v20, #v21)
                    dispatch = if v4 ~= 0 then 46 else 41
                end
            elseif dispatch < 42 then
                v3 = String.split(v19, "\n")
                dispatch = if not (#v3 > 50) then 45 else 42
            else
                v3[47] = (("%s...%s"):format(u32, u35))
                dispatch = 43
            end
        elseif dispatch < 50 then
            if dispatch < 46 then
                if dispatch < 44 then
                    dispatch = if not (#v3 > 47) then 45 else 44
                else
                    if not (dispatch < 45) then
                        return (("%s\n\n"):format("Values have same structure but are not reference-equal:"))
                            .. ("%s\n"):format((Array.join(v3, "\n")))
                    end

                    table.remove(v3)

                    dispatch = 43
                end
            elseif dispatch < 48 then
                if dispatch < 47 then
                    dispatch = if not (v1 >= 5) then 48 else 47
                else
                    v17 = ("\n%s...%s%s"):format(u32, u35, v17)
                    v18 = true
                    dispatch = 48
                end
            elseif dispatch < 49 then
                dispatch = if v15 == "" then 50 else 49
            else
                v17 = ("\n  %s%s"):format(v15, v17)
                v15 = ""
                dispatch = 50
            end
        elseif dispatch < 91 then
            if not (dispatch < 52) then
                if not (dispatch < 89) then
                    return (("%s%s\n%s\n%s...%s%s\n"):format(v6, v7, v16, u32, u35, v15))
                        .. ("%s...%s"):format(u32, u35)
                end

                v11 = v4
                local dispatchExit = nil

                for m = 1, v11 do
                    local dispatch2 = 53

                    while true do
                        if dispatch2 < 71 then
                            if dispatch2 < 62 then
                                if dispatch2 < 57 then
                                    dispatch2 = if dispatch2 < 55 then
                                        if dispatch2 < 54 then
                                            if not (v10 < m) then 66 else 54
                                        else
                                            if not (v5 > 2) then 62 else 55
                                    else
                                        if dispatch2 < 56 then
                                            if not (v5 > 3) then 61 else 56
                                        else
                                            if not (v5 > 4) then 60 else 57
                                elseif dispatch2 < 59 then
                                    if dispatch2 < 58 then
                                        dispatch2 = if v5 ~= 5 then 59 else 58
                                    else
                                        v16 = v16 .. ("\n  %s"):format(v8[m - 3])
                                        v19 = v19 + 1
                                        dispatch2 = 60
                                    end
                                elseif dispatch2 < 60 then
                                    v16 = v16 .. ("\n%s...%s"):format(u32, u35)
                                    v18 = true
                                    dispatch2 = 60
                                elseif dispatch2 < 61 then
                                    v16 = v16 .. ("\n  %s"):format(v8[m - 2])
                                    v19 = v19 + 1
                                    dispatch2 = 61
                                else
                                    v16 = v16 .. ("\n  %s"):format(v8[m - 1])
                                    v19 = v19 + 1
                                    dispatch2 = 62
                                end
                            elseif dispatch2 < 66 then
                                if dispatch2 < 64 then
                                    if dispatch2 < 63 then
                                        v5 = 0
                                        dispatch2 = if v8 ~= v20 then 64 else 63
                                    else
                                        v16 = v16 .. ("\n%s %s"):format(v9, v8[m])
                                        dispatch2 = 65
                                    end
                                elseif dispatch2 < 65 then
                                    v15 = v15 .. ("\n%s %s"):format(v9, v8[m])
                                    dispatch2 = 65
                                else
                                    v19 = v19 + 1
                                    dispatch2 = 87
                                end
                            elseif dispatch2 < 68 then
                                if dispatch2 < 67 then
                                    v12 = v21[m]
                                    v13 = v20[m]
                                    v14 = false
                                    dispatch2 = if v13 == v12 then 71 else 67
                                else
                                    v14 = not Boolean.toJSBoolean(String.endsWith(v13, ","))
                                    dispatch2 = if v14 then 71 else 68
                                end
                            elseif dispatch2 < 69 then
                                dispatch2 = if String.slice(v13, 0, -1) ~= v12 then 70 else 69
                            else
                                v14 = not (dispatch2 < 70)
                                dispatch2 = 71
                            end
                        elseif dispatch2 < 80 then
                            if not (dispatch2 < 75) then
                                dispatch2 = if dispatch2 < 77 then
                                    if dispatch2 < 76 then
                                        if not v14 then 85 else 76
                                    else
                                        if not (v5 > 2) then 84 else 77
                                else
                                    if dispatch2 < 78 then
                                        if not (v5 > 3) then 83 else 78
                                    else
                                        if dispatch2 < 79 then
                                            if not (v5 > 4) then 82 else 79
                                        else
                                            if v5 ~= 5 then 81 else 80
                            elseif dispatch2 < 73 then
                                dispatch2 = if dispatch2 < 72 then
                                    if not v14 then 75 else 72
                                else
                                    if not String.endsWith(v12, ",") then 75 else 73
                            elseif dispatch2 < 74 then
                                dispatch2 = if String.slice(v12, 0, -1) ~= v13 then 75 else 74
                            else
                                v14 = false
                                v13 = v13 .. ","
                                dispatch2 = 75
                            end
                        elseif dispatch2 < 84 then
                            if dispatch2 < 82 then
                                if dispatch2 < 81 then
                                    v16 = v16 .. ("\n  %s"):format(v20[m - 3])
                                    v19 = v19 + 1
                                else
                                    v16 = v16 .. ("\n%s...%s"):format(u32, u35)
                                    v18 = true
                                end

                                dispatch2 = 82
                            elseif dispatch2 < 83 then
                                v16 = v16 .. ("\n  %s"):format(v20[m - 2])
                                v19 = v19 + 1
                                dispatch2 = 83
                            else
                                v16 = v16 .. ("\n  %s"):format(v20[m - 1])
                                v19 = v19 + 1
                                dispatch2 = 84
                            end
                        elseif dispatch2 < 86 then
                            if dispatch2 < 85 then
                                v5 = 0
                                v16 = v16 .. ("\n%s+%s %s"):format(u33, u35, v13)
                                v15 = v15 .. ("\n%s-%s %s"):format(u34, u35, v12)
                                v19 = v19 + 2
                                dispatch2 = 87
                            else
                                v16 = v16 .. v15
                                v15 = ""
                                v5 = v5 + 1
                                dispatch2 = if not (v5 <= 2) then 87 else 86
                            end
                        elseif dispatch2 < 87 then
                            v16 = v16 .. ("\n  %s"):format(v13)
                            v19 = v19 + 1
                            dispatch2 = 87
                        else
                            if not (dispatch2 < 88) then
                                if m < v4 - 2 then
                                    return (("%s%s\n%s\n%s...%s%s\n"):format(v6, v7, v16, u32, u35, v15))
                                        .. ("%s...%s"):format(u32, u35)
                                end

                                break
                            end

                            if not (v19 > 50) then
                                break
                            else
                                dispatch2 = 88
                            end
                        end
                    end

                    if dispatchExit then
                        break
                    end
                end

                if not dispatchExit then end

                dispatch = 91
            elseif dispatch < 51 then
                v19 = 0
                v5 = 0
                v6 = u36[a3] .. ("\n%s+ actual%s %s- expected%s"):format(u33, u35, u34, u35)
                v7 = (" %s...%s Lines skipped"):format(u32, u35)
                v8 = v20
                v9 = ("%s+%s"):format(u33, u35)
                v10 = #v21
                dispatch = if not (#v20 < v4) then 52 else 51
            else
                v8 = v21
                v9 = ("%s-%s"):format(u34, u35)
                v10 = #v20
                dispatch = 52
            end
        elseif not (dispatch < 93) then
            if not (dispatch < 94) then
                return ("%s%s\n%s%s%s%s"):format(v6, v12, v16, v15, v17, v2)
            end

            v12 = ""
            dispatch = 94
        elseif dispatch < 92 then
            dispatch = if not v18 then 93 else 92
        else
            v12 = v7
            dispatch = 94
        end
    end
end

local v1 = {__index = u22}
local u43 = setmetatable(
    {},
    v1
)
u43.__index = u43

function u43.__tostring(a1) -- Line: 394
    return a1:toString()
end

function u43.new(a1)
    -- Line: 407
    -- upvalues: u22 (val), u43 (val), u27 (val), u32 (ref), u33 (ref), u35 (ref), u34 (ref), Array (val), Object (val)
    -- upvalues: u26 (val), createErrDiff (val), u36 (val), String (val), inspect (val), Boolean (val)
    -- types: a1: table
    local v1, v2
    local message = a1.message
    local operator = a1.operator
    local stackStartFn = a1.stackStartFn
    local actual = a1.actual
    local expected = a1.expected

    if message == nil then
        local v3

        if u27.stderr.isTTY then
            if not u27.stderr:hasColors() then
                u32 = ""
                u33 = ""
                u35 = ""
                u34 = ""
            else
                u32 = "\027[34m"
                u33 = "\027[32m"
                u35 = "\027[39m"
                u34 = "\027[31m"
            end
        end

        if typeof(actual) == "table"
            and actual ~= nil
            and typeof(expected) == "table"
            and expected ~= nil
            and Array.indexOf(Object.keys(actual), "stack") ~= -1
            and u26(actual, u22)
            and Array.indexOf(Object.keys(expected), "stack") ~= -1
            and u26(expected, u22) then
            v3 = actual
            actual = {}

            for i, j in (Object.keys(v3)) do
                actual[j] = v3[j]
            end

            actual.message = v3.message
            v3 = expected
            expected = {}

            for k, n in (Object.keys(v3)) do
                expected[n] = v3[n]
            end

            expected.message = v3.message
        end

        if operator == "deepStrictEqual" or operator == "strictEqual" then
            v2 = u22.new(createErrDiff(actual, expected, operator))
            v1 = setmetatable(v2, u43)
        else
            local new, v4, v5

            if operator == "notDeepStrictEqual" then
                v3 = u36[operator]
                v2 = String.split(
                    inspect(
                        actual,
                        {
                            compact = false,
                            customInspect = false,
                            depth = 1000,
                            maxArrayLength = (1 / 0),
                            showHidden = false,
                            showProxy = false,
                            sorted = true,
                            getters = true,
                        }
                    ),
                    "\n"
                )

                if operator == "notStrictEqual" then
                    if typeof(actual) ~= "table" then
                        if typeof(actual) == "function" then
                            v3 = "Expected \"actual\" not to be reference-equal to \"expected\":"
                        end
                    elseif actual ~= nil or typeof(actual) == "function" then
                        v3 = "Expected \"actual\" not to be reference-equal to \"expected\":"
                    end
                end

                if #v2 > 50 then
                    v2[47] = (("%s...%s"):format(u32, u35))

                    while #v2 > 47 do
                        table.remove(v2)
                    end
                end

                if #v2 ~= 1 then
                    v4 = u22.new(("%s\n\n%s\n"):format(v3, (Array.join(v2, "\n"))))
                else
                    new = u22.new
                    v5 = v2[1]
                    v4 = new(("%s%s%s"):format(v3, if not (5 < (string.len(v2[1]))) then " " else "\n\n", v5))
                end

                v1 = setmetatable(v4, u43)
            elseif operator ~= "notStrictEqual" then
                local v6
                v3 = inspect(
                    actual,
                    {
                        compact = false,
                        customInspect = false,
                        depth = 1000,
                        maxArrayLength = (1 / 0),
                        showHidden = false,
                        showProxy = false,
                        sorted = true,
                        getters = true,
                    }
                )
                v2 = inspect(
                    expected,
                    {
                        compact = false,
                        customInspect = false,
                        depth = 1000,
                        maxArrayLength = (1 / 0),
                        showHidden = false,
                        showProxy = false,
                        sorted = true,
                        getters = true,
                    }
                )
                local v7 = u36[tostring(operator)]

                if operator ~= "notDeepEqual" or v3 ~= v2 then
                    if 512 < (string.len(v3)) then
                        v3 = ("%s..."):format((String.slice(v3, 0, 509)))
                    end

                    if 512 < (string.len(v2)) then
                        v2 = ("%s..."):format((String.slice(v2, 0, 509)))
                    end

                    if operator ~= "deepEqual" then
                        v4 = u36[("%sUnequal"):format((tostring(operator)))]

                        if not Boolean.toJSBoolean(v4) then
                            v2 = (" %s %s"):format(tostring(operator), v2)
                        else
                            v3 = ("%s\n\n%s\n\nshould not loosely deep-equal\n\n"):format(v4, v3)
                        end
                    else
                        v3 = ("%s\n\n%s\n\nshould loosely deep-equal\n\n"):format(v7, v3)
                    end

                    v6 = u22.new(("%s%s"):format(v3, v2))
                else
                    v3 = ("%s\n\n%s"):format(v7, v3)

                    if 1024 < (string.len(v3)) then
                        v3 = ("%s..."):format((String.slice(v3, 0, 1021)))
                    end

                    v6 = u22.new(v3)
                end

                v1 = setmetatable(v6, u43)
            else
                v3 = u36[operator]
                v2 = String.split(
                    inspect(
                        actual,
                        {
                            compact = false,
                            customInspect = false,
                            depth = 1000,
                            maxArrayLength = (1 / 0),
                            showHidden = false,
                            showProxy = false,
                            sorted = true,
                            getters = true,
                        }
                    ),
                    "\n"
                )

                if operator == "notStrictEqual" then
                    if typeof(actual) ~= "table" then
                        if typeof(actual) == "function" then
                            v3 = "Expected \"actual\" not to be reference-equal to \"expected\":"
                        end
                    elseif actual ~= nil or typeof(actual) == "function" then
                        v3 = "Expected \"actual\" not to be reference-equal to \"expected\":"
                    end
                end

                if #v2 > 50 then
                    v2[47] = (("%s...%s"):format(u32, u35))

                    while #v2 > 47 do
                        table.remove(v2)
                    end
                end

                if #v2 ~= 1 then
                    v4 = u22.new(("%s\n\n%s\n"):format(v3, (Array.join(v2, "\n"))))
                else
                    new = u22.new
                    v5 = v2[1]
                    v4 = new(("%s%s%s"):format(v3, if not (5 < (string.len(v2[1]))) then " " else "\n\n", v5))
                end

                v1 = setmetatable(v4, u43)
            end
        end
    else
        v2 = u22.new((tostring(message)))
        v1 = setmetatable(v2, u43)
    end

    v1.generatedMessage = not Boolean.toJSBoolean(message)
    v1.name = "AssertionError [ERR_ASSERTION]"
    v1.code = "ERR_ASSERTION"
    v1.actual = actual
    v1.expected = expected
    v1.operator = operator

    ErrorCaptureStackTrace(v1, stackStartFn or u43.new)

    v1.name = "AssertionError"

    return v1
end

function u43:toString() -- Line: 576
    return ("%s [%s]: %s"):format(self.name, self.code, self.message)
end

u43.name = "AssertionError"

return {AssertionError = u43}