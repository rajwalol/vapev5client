-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-scheduler@17.3.13"]["react-scheduler"].__tests__["SchedulerMinHeap.roblox.spec"]
-- Decompile time: 17.93 ms

local Parent_3 = script.Parent.Parent.Parent
local JestGlobals = require(Parent_3.Dev.JestGlobals)
local expect = JestGlobals.expect
local describe = JestGlobals.describe
local it = JestGlobals.it
local u17 = require(script.Parent.Parent.SchedulerMinHeap)

local function verifyOrder(a1) -- Line: 8; upvalues: expect (val)
    local v1
    local v2 = #a1

    for i = 2, v2 do
        v1 = math.floor(i / 2)
        expect(a1[i].sortIndex).toBeGreaterThan(a1[v1].sortIndex)
    end
end

local u19 = 0

local function getIncrement() -- Line: 16; upvalues: u19 (ref)
    u19 = u19 + 1
    return u19
end

local function makeNode(a1, a2) -- Line: 21; upvalues: u19 (ref); types: a1: number, a2: number?
    local v1 = {sortIndex = a1}
    local v2 = a2

    if not v2 then
        u19 = u19 + 1
        v2 = u19
    end

    v1.id = v2

    return v1
end

describe(
    "push",
    function() -- Line: 28; upvalues: it (val), u17 (val), u19 (ref), verifyOrder (val)
        it(
            "should add a value to the minHeap",
            function() -- Line: 29; upvalues: u17 (upval), u19 (upval), verifyOrder (upval)
                local v1 = {}
                local push = u17.push
                local v2 = {sortIndex = 42}
                u19 = u19 + 1
                v2.id = u19

                push(v1, v2)
                verifyOrder(v1)
            end
        )

        it(
            "properly sort a minHeap each time",
            function() -- Line: 35; upvalues: u17 (upval), u19 (upval), verifyOrder (upval)
                local v1 = {}
                local push = u17.push
                local v2 = {sortIndex = 2}
                u19 = u19 + 1
                v2.id = u19

                push(v1, v2)
                verifyOrder(v1)

                local push_2 = u17.push
                v2 = {sortIndex = 1}
                u19 = u19 + 1
                v2.id = u19

                push_2(v1, v2)
                verifyOrder(v1)

                local push_3 = u17.push
                v2 = {sortIndex = 3}
                u19 = u19 + 1
                v2.id = u19

                push_3(v1, v2)
                verifyOrder(v1)
            end
        )
    end
)

describe(
    "peek",
    function() -- Line: 46; upvalues: it (val), expect (val), u17 (val), verifyOrder (val), u19 (ref)
        it(
            "should return nil from an empty minHeap",
            function() -- Line: 47; upvalues: expect (upval), u17 (upval), verifyOrder (upval)
                local v1 = {}
                expect(u17.peek(v1)).never.toBeDefined()
                verifyOrder(v1)
            end
        )

        it(
            "return the only value on a minHeap of one element",
            function() -- Line: 53; upvalues: u17 (upval), u19 (upval), verifyOrder (upval), expect (upval)
                local v1 = {}
                local push = u17.push
                local v2 = {sortIndex = 42}
                u19 = u19 + 1
                v2.id = u19

                push(v1, v2)
                verifyOrder(v1)

                local v3 = u17.peek(v1)
                expect(v3.sortIndex).toBe(42)
            end
        )

        it(
            "return the smaller value on a minHeap of two elements",
            function() -- Line: 62; upvalues: u17 (upval), u19 (upval), verifyOrder (upval), expect (upval)
                local v1 = {}
                local push = u17.push
                local v2 = {sortIndex = 42}
                u19 = u19 + 1
                v2.id = u19

                push(v1, v2)
                verifyOrder(v1)

                local push_2 = u17.push
                v2 = {sortIndex = 1}
                u19 = u19 + 1
                v2.id = u19

                push_2(v1, v2)
                verifyOrder(v1)

                local v3 = u17.peek(v1)
                expect(v3.sortIndex).toBe(1)
            end
        )

        it(
            "return the smallest value on a minHeap of 10 elements",
            function() -- Line: 73; upvalues: u17 (upval), u19 (upval), verifyOrder (upval), expect (upval)
                local v1 = {}
                local push = u17.push
                local v2 = {sortIndex = 10}
                u19 = u19 + 1
                v2.id = u19

                push(v1, v2)

                local push_2 = u17.push
                v2 = {sortIndex = 7}
                u19 = u19 + 1
                v2.id = u19

                push_2(v1, v2)

                local push_3 = u17.push
                v2 = {sortIndex = 1}
                u19 = u19 + 1
                v2.id = u19

                push_3(v1, v2)

                local push_4 = u17.push
                v2 = {sortIndex = 5}
                u19 = u19 + 1
                v2.id = u19

                push_4(v1, v2)

                local push_5 = u17.push
                v2 = {sortIndex = 6}
                u19 = u19 + 1
                v2.id = u19

                push_5(v1, v2)

                local push_6 = u17.push
                v2 = {sortIndex = 9}
                u19 = u19 + 1
                v2.id = u19

                push_6(v1, v2)

                local push_7 = u17.push
                v2 = {sortIndex = 8}
                u19 = u19 + 1
                v2.id = u19

                push_7(v1, v2)

                local push_8 = u17.push
                v2 = {sortIndex = 4}
                u19 = u19 + 1
                v2.id = u19

                push_8(v1, v2)

                local push_9 = u17.push
                v2 = {sortIndex = 2}
                u19 = u19 + 1
                v2.id = u19

                push_9(v1, v2)

                local push_10 = u17.push
                v2 = {sortIndex = 3}
                u19 = u19 + 1
                v2.id = u19

                push_10(v1, v2)
                verifyOrder(v1)

                local v3 = u17.peek(v1)
                expect(v3.sortIndex).toBe(1)
            end
        )
    end
)

describe(
    "pop",
    function() -- Line: 92; upvalues: it (val), u17 (val), u19 (ref), verifyOrder (val), expect (val)
        it(
            "remove the smallest element on a minHeap of 5 elements",
            function() -- Line: 93; upvalues: u17 (upval), u19 (upval), verifyOrder (upval), expect (upval)
                local v1 = {}
                local push = u17.push
                local v2 = {sortIndex = 1}
                u19 = u19 + 1
                v2.id = u19

                push(v1, v2)

                local push_2 = u17.push
                v2 = {sortIndex = 2}
                u19 = u19 + 1
                v2.id = u19

                push_2(v1, v2)

                local push_3 = u17.push
                v2 = {sortIndex = 3}
                u19 = u19 + 1
                v2.id = u19

                push_3(v1, v2)

                local push_4 = u17.push
                v2 = {sortIndex = 4}
                u19 = u19 + 1
                v2.id = u19

                push_4(v1, v2)

                local push_5 = u17.push
                v2 = {sortIndex = 5}
                u19 = u19 + 1
                v2.id = u19

                push_5(v1, v2)

                local v3 = u17.pop(v1)
                verifyOrder(v1)
                expect(v3.sortIndex).toBe(1)

                v3 = u17.peek(v1)
                expect(v3.sortIndex).toBe(2)
            end
        )
    end
)