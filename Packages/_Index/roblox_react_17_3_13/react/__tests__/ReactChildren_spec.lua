-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.__tests__["ReactChildren.spec"]
-- Decompile time: 124.17 ms

local Parent = script.Parent.Parent.Parent
local Array = require(Parent.LuauPolyfill).Array
local u8 = nil
local u9 = nil
local u10 = nil
local v1 = require(Parent.Dev.JestGlobals)
local jest = v1.jest
local expect = v1.expect
local describe = v1.describe
local beforeEach = v1.beforeEach
local it = v1.it
local xit = v1.xit

describe(
    "ReactChildren",
    function()
        -- Line: 29
        -- upvalues: beforeEach (val), jest (val), u8 (ref), u10 (ref), Parent (val), u9 (ref), it (val), expect (val)
        -- upvalues: xit (val), Array (val), describe (val)
        beforeEach(function() -- Line: 30; upvalues: jest (upval), u8 (upval), u10 (upval), Parent (upval), u9 (upval)
            jest.resetModules()

            u8 = require(script.Parent.Parent)
            u10 = require(Parent.Dev.ReactRoblox)
            u9 = {
                renderIntoDocument = function(a1) -- Line: 35; upvalues: u10 (upval)
                    local Folder = Instance.new("Folder")
                    local v1 = u10.createLegacyRoot(Folder)

                    v1:render(a1)

                    return v1
                end,
            }
        end)

        it(
            "should support identity for simple",
            function() -- Line: 44; upvalues: jest (upval), u8 (upval), expect (upval)
                local v1 = {}
                local v2 = jest.fn().mockImplementation(function(a1, a2) -- Line: 46
                    return a1
                end)
                local v3 = u8.createElement(
                    "span",
                    {key = "simple"}
                )
                local v4 = u8.createElement("span", nil, v3)

                u8.Children.forEach(v4.props.children, v2, v1)
                expect(v2).toHaveBeenCalledWith(v3, 1)
                v2.mockClear()

                local v5 = u8.Children.map(v4.props.children, v2, v1)
                expect(v2).toHaveBeenCalledWith(v3, 1)

                expect(v5[1]).toEqual(
                    u8.createElement(
                        "span",
                        {key = ".$simple"}
                    )
                )
            end
        )

        it(
            "should support Portal components",
            function() -- Line: 65; upvalues: jest (upval), u8 (upval), u10 (upval), expect (upval)
                local v1 = {}
                local v2 = jest.fn().mockImplementation(function(a1, a2) -- Line: 67
                    return a1
                end)
                local Folder = Instance.new("Folder")
                local v3 = u8.createElement(
                    "Frame",
                    {key = "simple"}
                )
                local v4 = u10.createPortal(v3, Folder)
                v3 = u8.createElement("Frame", nil, v4)

                u8.Children.forEach(v3.props.children, v2, v1)
                expect(v2).toHaveBeenCalledWith(v4, 1)
                v2.mockClear()

                local v5 = u8.Children.map(v3.props.children, v2, v1)
                expect(v2).toHaveBeenCalledWith(v4, 1)
                expect(v5[1]).toEqual(v4)
            end
        )

        it(
            "should treat single arrayless child as being in array",
            function() -- Line: 85; upvalues: jest (upval), u8 (upval), expect (upval)
                local v1 = {}
                local v2 = jest.fn().mockImplementation(function(a1, a2) -- Line: 87
                    return a1
                end)
                local v3 = u8.createElement("span", nil)
                local v4 = u8.createElement("div", nil, v3)

                u8.Children.forEach(v4.props.children, v2, v1)
                expect(v2).toHaveBeenCalledWith(v3, 1)
                v2.mockClear()

                local v5 = u8.Children.map(v4.props.children, v2, v1)
                expect(v2).toHaveBeenCalledWith(v3, 1)

                expect(v5[1]).toEqual(
                    u8.createElement(
                        "span",
                        {key = ".1"}
                    )
                )
            end
        )

        it(
            "should treat single child in array as expected",
            function() -- Line: 102; upvalues: jest (upval), u8 (upval), expect (upval)
                local v1 = {}
                local v2 = jest.fn().mockImplementation(function(a1, a2) -- Line: 104
                    return a1
                end)
                local v3 = u8.createElement(
                    "span",
                    {key = "simple"}
                )
                local v4 = u8.createElement(
                    "div",
                    nil,
                    {v3}
                )

                u8.Children.forEach(v4.props.children, v2, v1)
                expect(v2).toHaveBeenCalledWith(v3, 1)
                v2.mockClear()

                local v5 = u8.Children.map(v4.props.children, v2, v1)
                expect(v2).toHaveBeenCalledWith(v3, 1)

                expect(v5[1]).toEqual(
                    u8.createElement(
                        "span",
                        {key = ".$simple"}
                    )
                )
            end
        )

        it(
            "should be called for each child",
            function() -- Line: 121; upvalues: u8 (upval), jest (upval), expect (upval)
                local u4 = u8.createElement(
                    "div",
                    {key = "keyZero"}
                )
                local None = u8.None
                local u11 = u8.createElement(
                    "div",
                    {key = "keyTwo"}
                )
                local None_2 = u8.None
                local u18 = u8.createElement(
                    "div",
                    {key = "keyFour"}
                )
                local v1 = {}
                local u25 = jest.fn().mockImplementation(function(a1) -- Line: 128
                    return a1
                end)
                local v2 = u8.createElement("div", nil, u4, None, u11, None_2, u18)

                local function assertCalls()
                    -- Line: 133
                    -- upvalues: expect (upval), u25 (val), u4 (val), u11 (val), u18 (val)
                    expect(u25).toHaveBeenCalledTimes(5)
                    expect(u25).toHaveBeenCalledWith(u4, 1)
                    expect(u25).toHaveBeenCalledWith(nil, 2)
                    expect(u25).toHaveBeenCalledWith(u11, 3)
                    expect(u25).toHaveBeenCalledWith(nil, 4)
                    expect(u25).toHaveBeenCalledWith(u18, 5)
                    u25.mockClear()
                end

                u8.Children.forEach(v2.props.children, u25, v1)
                assertCalls()

                local v3 = u8.Children.map(v2.props.children, u25, v1)
                assertCalls()

                ;(expect(v3)).toEqual({
                    u8.createElement(
                        "div",
                        {key = ".$keyZero"}
                    ),
                    u8.createElement(
                        "div",
                        {key = ".$keyTwo"}
                    ),
                    (u8.createElement(
                        "div",
                        {key = ".$keyFour"}
                    )),
                })
            end
        )

        it(
            "should traverse children of different kinds",
            function() -- Line: 155; upvalues: u8 (upval), jest (upval), expect (upval)
                local u4 = u8.createElement(
                    "div",
                    {key = "divNode"}
                )
                local u9 = u8.createElement(
                    "span",
                    {key = "spanNode"}
                )
                local u14 = u8.createElement(
                    "a",
                    {key = "aNode"}
                )
                local v1 = {}
                local u21 = jest.fn().mockImplementation(function(a1) -- Line: 160
                    return a1
                end)
                local v2 = u8.createElement(
                    "div",
                    nil,
                    u4,
                    {{u9}},
                    {u14},
                    "string",
                    1234,
                    true,
                    false,
                    u8.None,
                    u8.None
                )

                local function assertCalls()
                    -- Line: 178
                    -- upvalues: expect (upval), u21 (val), u4 (val), u9 (val), u14 (val)
                    expect(u21).toHaveBeenCalledTimes(9)
                    expect(u21).toHaveBeenCalledWith(u4, 1)
                    expect(u21).toHaveBeenCalledWith(u9, 2)
                    expect(u21).toHaveBeenCalledWith(u14, 3)
                    expect(u21).toHaveBeenCalledWith("string", 4)
                    expect(u21).toHaveBeenCalledWith(1234, 5)
                    expect(u21).toHaveBeenCalledWith(nil, 6)
                    expect(u21).toHaveBeenCalledWith(nil, 7)
                    expect(u21).toHaveBeenCalledWith(nil, 8)
                    expect(u21).toHaveBeenCalledWith(nil, 9)
                    u21.mockClear()
                end

                u8.Children.forEach(v2.props.children, u21, v1)
                assertCalls()

                local v3 = u8.Children.map(v2.props.children, u21, v1)
                assertCalls()

                ;(expect(v3)).toEqual({
                    u8.createElement(
                        "div",
                        {key = ".$divNode"}
                    ),
                    u8.createElement(
                        "span",
                        {key = ".2:1:$spanNode"}
                    ),
                    u8.createElement(
                        "a",
                        {key = ".3:$aNode"}
                    ),
                    "string",
                    1234,
                })
            end
        )

        it(
            "should be called for each child in nested structure",
            function() -- Line: 205; upvalues: u8 (upval), jest (upval), expect (upval)
                local u4 = u8.createElement(
                    "div",
                    {key = "keyZero"}
                )
                local None = u8.None
                local u11 = u8.createElement(
                    "div",
                    {key = "keyTwo"}
                )
                local None_2 = u8.None
                local u18 = u8.createElement(
                    "div",
                    {key = "keyFour"}
                )
                local u23 = u8.createElement(
                    "div",
                    {key = "keyFive"}
                )
                local v1 = {}
                local u30 = jest.fn().mockImplementation(function(a1) -- Line: 213
                    return a1
                end)
                local v2 = u8.createElement(
                    "div",
                    nil,
                    {{u4, None, u11}, {None_2, u18}, u23}
                )

                local function assertCalls()
                    -- Line: 218
                    -- upvalues: expect (upval), u30 (val), u4 (val), u11 (val), u18 (val), u23 (val)
                    expect(u30).toHaveBeenCalledTimes(6)
                    expect(u30).toHaveBeenCalledWith(u4, 1)
                    expect(u30).toHaveBeenCalledWith(nil, 2)
                    expect(u30).toHaveBeenCalledWith(u11, 3)
                    expect(u30).toHaveBeenCalledWith(nil, 4)
                    expect(u30).toHaveBeenCalledWith(u18, 5)
                    expect(u30).toHaveBeenCalledWith(u23, 6)
                    u30.mockClear()
                end

                u8.Children.forEach(v2.props.children, u30, v1)
                assertCalls()

                local v3 = u8.Children.map(v2.props.children, u30, v1)
                assertCalls()

                ;(expect(v3)).toEqual({
                    u8.createElement(
                        "div",
                        {key = ".1:$keyZero"}
                    ),
                    u8.createElement(
                        "div",
                        {key = ".1:$keyTwo"}
                    ),
                    u8.createElement(
                        "div",
                        {key = ".2:$keyFour"}
                    ),
                    (u8.createElement(
                        "div",
                        {key = ".$keyFive"}
                    )),
                })
            end
        )

        it(
            "should retain key across two mappings",
            function() -- Line: 242; upvalues: u8 (upval), jest (upval), expect (upval)
                local u4 = u8.createElement(
                    "div",
                    {key = "keyZero"}
                )
                local u9 = u8.createElement(
                    "div",
                    {key = "keyOne"}
                )
                local v1 = {}
                local u16 = jest.fn().mockImplementation(function(a1) -- Line: 246
                    return a1
                end)
                local v2 = u8.createElement("div", nil, u4, u9)

                local function assertCalls() -- Line: 251; upvalues: expect (upval), u16 (val), u4 (val), u9 (val)
                    expect(u16).toHaveBeenCalledWith(u4, 1)
                    expect(u16).toHaveBeenCalledWith(u9, 2)
                    u16.mockClear()
                end

                u8.Children.forEach(v2.props.children, u16, v1)
                expect(u16).toHaveBeenCalledWith(u4, 1)
                expect(u16).toHaveBeenCalledWith(u9, 2)
                u16.mockClear()

                local v3 = u8.Children.map(v2.props.children, u16, v1)
                expect(u16).toHaveBeenCalledWith(u4, 1)
                expect(u16).toHaveBeenCalledWith(u9, 2)
                u16.mockClear()

                ;(expect(v3)).toEqual({
                    u8.createElement(
                        "div",
                        {key = ".$keyZero"}
                    ),
                    u8.createElement(
                        "div",
                        {key = ".$keyOne"}
                    ),
                })
            end
        )

        xit(
            "should be called for each child in an iterable without keys",
            function() -- Line: 268; upvalues: u8 (upval), jest (upval), expect (upval)
                local u0 = {}

                u0["@@iterator"] = function(a1) -- Line: 270; upvalues: u8 (upval)
                    local u1 = 0
                    return {
                        next = function(a1) -- Line: 273; upvalues: u1 (ref), u8 (upval)
                            local v1 = u1
                            u1 = u1 + 1

                            if v1 < 3 then
                                return {done = false, value = u8.createElement("div", nil)}
                            end

                            return {done = true}
                        end,
                    }
                end

                local v1 = {}
                local u8_2 = jest.fn().mockImplementation(function(a1) -- Line: 294
                    return a1
                end)
                local u9 = nil

                expect(function() -- Line: 299; upvalues: u9 (ref), u8 (upval), u0 (val)
                    u9 = u8.createElement("div", nil, u0)
                    return u9
                end).toErrorDev("Warning: Each child in a list should have a unique \"key\" prop.")

                local function assertCalls() -- Line: 305; upvalues: expect (upval), u8_2 (val), u8 (upval)
                    expect(u8_2).toHaveBeenCalledTimes(3)
                    ;(expect(u8_2)).toHaveBeenCalledWith(u8.createElement("div", nil), 0)
                    ;(expect(u8_2)).toHaveBeenCalledWith(u8.createElement("div", nil), 1)
                    ;(expect(u8_2)).toHaveBeenCalledWith(u8.createElement("div", nil), 2)
                    u8_2.mockClear()
                end

                u8.Children.forEach(u9.props.children, u8_2, v1)
                assertCalls()

                local v2 = u8.Children.map(u9.props.children, u8_2, v1)
                assertCalls()

                ;(expect(v2)).toEqual({
                    u8.createElement(
                        "div",
                        {key = ".0"}
                    ),
                    u8.createElement(
                        "div",
                        {key = ".1"}
                    ),
                    (u8.createElement(
                        "div",
                        {key = ".2"}
                    )),
                })
            end
        )

        xit(
            "should be called for each child in an iterable with keys",
            function() -- Line: 325; upvalues: u8 (upval), jest (upval), expect (upval)
                local v1 = {
                    ["@@iterator"] = function(a1) -- Line: 327; upvalues: u8 (upval)
                        local u1 = 0
                        return {
                            next = function(a1) -- Line: 330; upvalues: u1 (ref), u8 (upval)
                                local v1 = u1
                                u1 = u1 + 1

                                if v1 < 3 then
                                    return {
                                        done = false,
                                        value = u8.createElement(
                                            "div",
                                            {key = "#" .. tostring(u1)}
                                        ),
                                    }
                                end

                                return {done = true}
                            end,
                        }
                    end,
                }
                local v2 = {}
                local u8_2 = jest.fn().mockImplementation(function(a1) -- Line: 354
                    return a1
                end)
                local v3 = u8.createElement("div", nil, v1)

                local function assertCalls() -- Line: 359; upvalues: expect (upval), u8_2 (val), u8 (upval)
                    expect(u8_2).toHaveBeenCalledTimes(3)

                    ;(expect(u8_2)).toHaveBeenCalledWith(
                        u8.createElement(
                            "div",
                            {key = "#1"}
                        ),
                        0
                    )

                    ;(expect(u8_2)).toHaveBeenCalledWith(
                        u8.createElement(
                            "div",
                            {key = "#2"}
                        ),
                        1
                    )

                    ;(expect(u8_2)).toHaveBeenCalledWith(
                        u8.createElement(
                            "div",
                            {key = "#3"}
                        ),
                        2
                    )

                    u8_2.mockClear()
                end

                u8.Children.forEach(v3.props.children, u8_2, v2)
                assertCalls()

                local v4 = u8.Children.map(v3.props.children, u8_2, v2)
                assertCalls()

                ;(expect(v4)).toEqual({
                    u8.createElement(
                        "div",
                        {key = ".$#1"}
                    ),
                    u8.createElement(
                        "div",
                        {key = ".$#2"}
                    ),
                    (u8.createElement(
                        "div",
                        {key = ".$#3"}
                    )),
                })
            end
        )

        it(
            "should allow extension of native prototypes",
            function() -- Line: 432; upvalues: u8 (upval), jest (upval), expect (upval)
                local v1 = u8.createElement("div", nil, "a", 13)
                local v2 = {}
                local u13 = jest.fn().mockImplementation(function(a1) -- Line: 439
                    return a1
                end)

                local function assertCalls() -- Line: 443; upvalues: expect (upval), u13 (val)
                    expect(u13).toHaveBeenCalledTimes(2, 0)
                    expect(u13).toHaveBeenCalledWith("a", 1)
                    expect(u13).toHaveBeenCalledWith(13, 2)
                    u13.mockClear()
                end

                u8.Children.forEach(v1.props.children, u13, v2)
                assertCalls()

                local v3 = u8.Children.map(v1.props.children, u13, v2)
                assertCalls()
                ;(expect(v3)).toEqual({"a", 13})
            end
        )

        it(
            "should pass key to returned component",
            function() -- Line: 459; upvalues: u8 (upval), expect (upval)
                local v1 = u8.createElement(
                    "span",
                    {key = "simple"}
                )
                local v2 = u8.createElement("div", nil, v1)
                local v3 = u8.Children.map(
                    v2.props.children,
                    function(a1, a2) -- Line: 460; upvalues: u8 (upval)
                        return u8.createElement("div", nil, a1)
                    end
                )

                expect(u8.Children.count(v3)).toBe(1)
                expect(v3[1]).never.toBe(v1)
                expect(v3[1].props.children).toBe(v1)
                expect(v3[1].key).toBe(".$simple")
            end
        )

        it(
            "should be called for each child 2",
            function() -- Line: 493; upvalues: u8 (upval), jest (upval), expect (upval)
                local v1 = u8.createElement(
                    "div",
                    {key = "keyZero"}
                )
                local None = u8.None
                local v2 = u8.createElement(
                    "div",
                    {key = "keyTwo"}
                )
                local None_2 = u8.None
                local v3 = u8.createElement(
                    "div",
                    {key = "keyFour"}
                )
                local u19 = {}
                local v4 = u8.createElement(
                    "div",
                    {key = "giraffe"}
                )
                local v5 = u8.createElement("div", nil)
                local v6 = u8.createElement("span", nil)
                u19[1] = v4
                u19[2] = nil
                u19[3] = v5
                u19[4] = v6
                u19[5] = u8.createElement(
                    "div",
                    {key = "keyFour"}
                )
                v4 = (jest.fn()).mockImplementation(function(a1, a2) -- Line: 507; upvalues: u19 (val)
                    return u19[a2]
                end)
                local v7 = u8.createElement("div", nil, v1, None, v2, None_2, v3)

                u8.Children.forEach(v7.props.children, v4)
                expect(v4).toHaveBeenCalledWith(v1, 1)
                expect(v4).toHaveBeenCalledWith(nil, 2)
                expect(v4).toHaveBeenCalledWith(v2, 3)
                expect(v4).toHaveBeenCalledWith(nil, 4)
                expect(v4).toHaveBeenCalledWith(v3, 5)
                v4.mockClear()

                local v8 = u8.Children.map(v7.props.children, v4)
                expect(v4).toHaveBeenCalledTimes(5)
                expect(u8.Children.count(v8)).toBe(4)
                ;(expect({v8[1].key, v8[2].key, v8[3].key, v8[4].key})).toEqual({"giraffe/.$keyZero", ".$keyTwo", ".4", ".$keyFour"})
                expect(v4).toHaveBeenCalledWith(v1, 1)
                expect(v4).toHaveBeenCalledWith(nil, 2)
                expect(v4).toHaveBeenCalledWith(v2, 3)
                expect(v4).toHaveBeenCalledWith(nil, 4)
                expect(v4).toHaveBeenCalledWith(v3, 5)

                expect(v8[1]).toEqual(
                    u8.createElement(
                        "div",
                        {key = "giraffe/.$keyZero"}
                    )
                )

                expect(v8[2]).toEqual(
                    u8.createElement(
                        "div",
                        {key = ".$keyTwo"}
                    )
                )

                expect(v8[3]).toEqual(
                    u8.createElement(
                        "span",
                        {key = ".4"}
                    )
                )

                expect(v8[4]).toEqual(
                    u8.createElement(
                        "div",
                        {key = ".$keyFour"}
                    )
                )
            end
        )

        it(
            "should be called for each child in nested structure 2",
            function() -- Line: 546; upvalues: u8 (upval), jest (upval), expect (upval)
                local u4 = u8.createElement(
                    "div",
                    {key = "keyZero"}
                )
                local None = u8.None
                local u11 = u8.createElement(
                    "div",
                    {key = "keyTwo"}
                )
                local None_2 = u8.None
                local u18 = u8.createElement(
                    "div",
                    {key = "keyFour"}
                )
                local u23 = u8.createElement(
                    "div",
                    {key = "keyFive"}
                )
                local u28 = u8.createElement(
                    "div",
                    {key = "giraffe"}
                )
                local u33 = u8.createElement("div", nil)
                local u38 = u8.createElement(
                    "div",
                    {key = "keyFour"}
                )
                local u43 = u8.createElement("div", nil)
                local v1 = (jest.fn()).mockImplementation(function(a1)
                    -- Line: 557
                    -- upvalues: u4 (val), u11 (val), u18 (val), u23 (val), u28 (val), u33 (val), u38 (val), u43 (val)
                    local v1 = false

                    for i, j in {u4, u11, u18, u23} do
                        if a1 == j then
                            if j == u4 then
                                return u28
                            end

                            if j ~= u11 and not v1 then
                                if j ~= u18 and not v1 then
                                    if j ~= u23 and not v1 then
                                        continue
                                    end

                                    return u43
                                end

                                return u38
                            end

                            return u33
                        end
                    end

                    return a1
                end)
                local v2 = u8.createElement(
                    "div",
                    nil,
                    {{{u4, None, u11}, {None_2, u18}, u23}}
                )

                u8.Children.forEach(v2.props.children, v1)
                expect(v1).toHaveBeenCalledTimes(6)
                expect(v1).toHaveBeenCalledWith(u4, 1)
                expect(v1).toHaveBeenCalledWith(nil, 2)
                expect(v1).toHaveBeenCalledWith(u11, 3)
                expect(v1).toHaveBeenCalledWith(nil, 4)
                expect(v1).toHaveBeenCalledWith(u18, 5)
                expect(v1).toHaveBeenCalledWith(u23, 6)
                v1.mockClear()

                local v3 = u8.Children.map(v2.props.children, v1)
                expect(v1).toHaveBeenCalledTimes(6)
                expect(v1).toHaveBeenCalledWith(u4, 1)
                expect(v1).toHaveBeenCalledWith(nil, 2)
                expect(v1).toHaveBeenCalledWith(u11, 3)
                expect(v1).toHaveBeenCalledWith(nil, 4)
                expect(v1).toHaveBeenCalledWith(u18, 5)
                expect(v1).toHaveBeenCalledWith(u23, 6)
                expect(u8.Children.count(v3)).toBe(4)
                ;(expect({v3[1].key, v3[2].key, v3[3].key, v3[4].key})).toEqual({"giraffe/.1:1:$keyZero", ".1:1:$keyTwo", ".1:2:$keyFour", ".1:$keyFive"})

                expect(v3[1]).toEqual(
                    u8.createElement(
                        "div",
                        {key = "giraffe/.1:1:$keyZero"}
                    )
                )

                expect(v3[2]).toEqual(
                    u8.createElement(
                        "div",
                        {key = ".1:1:$keyTwo"}
                    )
                )

                expect(v3[3]).toEqual(
                    u8.createElement(
                        "div",
                        {key = ".1:2:$keyFour"}
                    )
                )

                expect(v3[4]).toEqual(
                    u8.createElement(
                        "div",
                        {key = ".1:$keyFive"}
                    )
                )
            end
        )

        it(
            "should retain key across two mappings 2",
            function() -- Line: 634; upvalues: u8 (upval), Array (upval), expect (upval)
                local v1 = u8.createElement(
                    "div",
                    {key = "keyZero"}
                )
                local v2 = u8.createElement(
                    "div",
                    {key = "keyOne"}
                )
                local u14 = u8.createElement(
                    "div",
                    {key = "giraffe"}
                )
                local u19 = u8.createElement("div", nil)

                local function mapFn(a1, a2) -- Line: 639; upvalues: u14 (val), u19 (val)
                    if a2 == 1 then
                        return u14
                    end

                    return u19
                end

                local v3 = u8.createElement("div", nil, v1, v2)
                v1 = u8.Children.map(v3.props.children, mapFn)
                v3 = Array.map(
                    v1,
                    function(a1) -- Line: 652
                        return a1.key
                    end
                )

                expect(v3).toEqual({"giraffe/.$keyZero", ".$keyOne"})

                v2 = u8.Children.map(v1, mapFn)
                expect(
                    Array.map(
                        v2,
                        function(a1) -- Line: 662
                            return a1.key
                        end
                    )
                ).toEqual({"giraffe/.$giraffe/.$keyZero", ".$.$keyOne"})
            end
        )

        it(
            "should not throw if key provided is a dupe with array key",
            function() -- Line: 667; upvalues: u8 (upval), expect (upval)
                local v1 = u8.createElement("div", nil)
                local v2 = u8.createElement(
                    "div",
                    {key = "0"}
                )

                local function mapFn() -- Line: 670
                    return nil
                end

                local u17 = u8.createElement("div", nil, v1, v2)

                expect(function() -- Line: 674; upvalues: u8 (upval), u17 (val), mapFn (val)
                    u8.Children.map(u17.props.children, mapFn)
                end).never.toThrow()
            end
        )

        it(
            "should use the same key for a cloned element",
            function() -- Line: 679; upvalues: u8 (upval), expect (upval)
                local v1 = u8.createElement("div", nil, u8.createElement("div", nil))
                local v2 = u8.Children.map(
                    v1.props.children,
                    function(a1) -- Line: 681
                        return a1
                    end
                )
                local v3 = u8.Children.map(
                    v1.props.children,
                    function(a1) -- Line: 686; upvalues: u8 (upval)
                        return u8.cloneElement(a1)
                    end
                )

                expect(v2[1].key).toBe(v3[1].key)
            end
        )

        it(
            "should use the same key for a cloned element with key",
            function() -- Line: 693; upvalues: u8 (upval), expect (upval)
                local v1 = u8.createElement(
                    "div",
                    nil,
                    u8.createElement(
                        "div",
                        {key = "unique"}
                    )
                )
                local v2 = u8.Children.map(
                    v1.props.children,
                    function(a1) -- Line: 699
                        return a1
                    end
                )
                local v3 = u8.Children.map(
                    v1.props.children,
                    function(a1) -- Line: 704; upvalues: u8 (upval)
                        return u8.cloneElement(
                            a1,
                            {key = "unique"}
                        )
                    end
                )

                expect(v2[1].key).toBe(v3[1].key)
            end
        )

        it(
            "should return 0 for null children",
            function() -- Line: 711; upvalues: u8 (upval), expect (upval)
                local v1 = u8.Children.count(nil)
                expect(v1).toBe(0)
            end
        )

        it(
            "should return 1 for single child",
            function() -- Line: 722; upvalues: u8 (upval), expect (upval)
                local v1 = u8.createElement(
                    "span",
                    {key = "simple"}
                )
                local v2 = u8.createElement("div", nil, v1)
                v1 = u8.Children.count(v2.props.children)

                expect(v1).toBe(1)
            end
        )

        it(
            "should count the number of children in flat structure",
            function() -- Line: 729; upvalues: u8 (upval), expect (upval)
                local v1 = u8.createElement(
                    "div",
                    {key = "keyZero"}
                )
                local None = u8.None
                local v2 = u8.createElement(
                    "div",
                    {key = "keyTwo"}
                )
                local None_2 = u8.None
                local v3 = u8.createElement(
                    "div",
                    {key = "keyFour"}
                )
                local v4 = u8.createElement("div", nil, v1, None, v2, None_2, v3)
                v3 = u8.Children.count(v4.props.children)

                expect(v3).toBe(5)
            end
        )

        it(
            "should count the number of children in nested structure",
            function() -- Line: 740; upvalues: u8 (upval), expect (upval)
                local v1 = u8.createElement(
                    "div",
                    {key = "keyZero"}
                )
                local None = u8.None
                local v2 = u8.createElement(
                    "div",
                    {key = "keyTwo"}
                )
                local None_2 = u8.None
                local v3 = u8.createElement(
                    "div",
                    {key = "keyFour"}
                )
                local v4 = u8.createElement(
                    "div",
                    {key = "keyFive"}
                )
                local v5 = u8.createElement(
                    "div",
                    nil,
                    {{{v1, None, v2}, {None_2, v3}, v4}, u8.None}
                )
                v4 = u8.Children.count(v5.props.children)

                expect(v4).toBe(7)
            end
        )

        it(
            "should flatten children to an array",
            function() -- Line: 756; upvalues: expect (upval), u8 (upval)
                expect(u8.Children.toArray(nil)).toEqual({})
                expect(u8.Children.toArray(u8.None)).toEqual({})
                expect(#u8.Children.toArray(u8.createElement("div", nil))).toBe(1)

                local v1 = expect
                local toArray = u8.Children.toArray
                local v2 = {u8.createElement("div", nil)}

                v1(#toArray(v2)).toBe(1)

                ;(expect((u8.Children.toArray((u8.createElement("div", nil))))[1].key)).toBe(
                    u8.Children.toArray({u8.createElement("div", nil)})[1].key
                )

                local toArray_4 = u8.Children.toArray
                local v3 = {}
                local v4 = {
                    u8.createElement(
                        "div",
                        {key = "apple"}
                    ),
                    u8.createElement(
                        "div",
                        {key = "banana"}
                    ),
                    (u8.createElement(
                        "div",
                        {key = "camel"}
                    )),
                }
                v2 = {
                    u8.createElement(
                        "div",
                        {key = "banana"}
                    ),
                    u8.createElement(
                        "div",
                        {key = "camel"}
                    ),
                    (u8.createElement(
                        "div",
                        {key = "deli"}
                    )),
                }
                v3[1] = v4
                v3[2] = v2
                v1 = toArray_4(v3)

                expect(#v1).toBe(6)
                expect(v1[2].key).toContain("banana")
                expect(v1[4].key).toContain("banana")
                expect(v1[2].key).never.toBe(v1[4].key)

                local toArray_5 = u8.Children.toArray
                v4 = {}
                v2 = {
                    u8.createElement(
                        "div",
                        {key = "camel"}
                    ),
                    u8.createElement(
                        "div",
                        {key = "banana"}
                    ),
                    (u8.createElement(
                        "div",
                        {key = "apple"}
                    )),
                }
                local v5 = {
                    u8.createElement(
                        "div",
                        {key = "deli"}
                    ),
                    u8.createElement(
                        "div",
                        {key = "camel"}
                    ),
                    (u8.createElement(
                        "div",
                        {key = "banana"}
                    )),
                }
                v4[1] = v2
                v4[2] = v5
                v3 = toArray_5(v4)

                expect(v1[1].key).toBe(v3[3].key)
                expect(v1[2].key).toBe(v3[2].key)
                expect(v1[3].key).toBe(v3[1].key)
                expect(v1[4].key).toBe(v3[6].key)
                expect(v1[5].key).toBe(v3[5].key)
                expect(v1[6].key).toBe(v3[4].key)

                ;(expect(
                    (u8.Children.toArray({1, "two", nil, u8.None, true}))
                )).toEqual({1, "two"})
            end
        )

        it(
            "should escape keys",
            function() -- Line: 807; upvalues: u8 (upval), expect (upval)
                local v1 = u8.createElement(
                    "div",
                    {key = "1"}
                )
                local v2 = u8.createElement(
                    "div",
                    {key = "1=::=2"}
                )
                local v3 = u8.createElement("div", nil, v1, v2)
                v2 = u8.Children.map(
                    v3.props.children,
                    function(a1) -- Line: 811
                        return a1
                    end
                )

                ;(expect(v2)).toEqual({
                    u8.createElement(
                        "div",
                        {key = ".$1"}
                    ),
                    u8.createElement(
                        "div",
                        {key = ".$1=0=2=2=02"}
                    ),
                })
            end
        )

        it(
            "should combine keys when map returns an array",
            function() -- Line: 820; upvalues: u8 (upval), expect (upval)
                local v1 = u8.createElement(
                    "div",
                    nil,
                    u8.createElement(
                        "div",
                        {key = "a"}
                    ),
                    false,
                    u8.createElement(
                        "div",
                        {key = "b"}
                    ),
                    u8.createElement("p", nil)
                )
                local v2 = u8.Children.map(
                    v1.props.children,
                    function(a1) -- Line: 832; upvalues: u8 (upval)
                        return {
                            u8.createElement(
                                "span",
                                {key = "x"}
                            ),
                            u8.None,
                            u8.createElement(
                                "span",
                                {key = "y"}
                            ),
                            a1 or u8.None,
                            if not a1 or a1 == u8.None then
                                u8.None
                            else
                                u8.cloneElement(
                                    a1,
                                    {key = "z"}
                                ),
                            (u8.createElement("hr", nil)),
                        }
                    end
                )

                expect(#v2).toBe(18)
                expect(v2[1].type).toBe("span")
                expect(v2[1].key).toBe(".$a/.$x")
                expect(v2[2].type).toBe("span")
                expect(v2[2].key).toBe(".$a/.$y")
                expect(v2[3].type).toBe("div")
                expect(v2[3].key).toBe(".$a/.$a")
                expect(v2[4].type).toBe("div")
                expect(v2[4].key).toBe(".$a/.$z")
                expect(v2[5].type).toBe("hr")
                expect(v2[5].key).toBe(".$a/.6")
                expect(v2[6].type).toBe("span")
                expect(v2[6].key).toBe(".2/.$x")
                expect(v2[7].type).toBe("span")
                expect(v2[7].key).toBe(".2/.$y")
                expect(v2[8].type).toBe("hr")
                expect(v2[8].key).toBe(".2/.6")
                expect(v2[9].type).toBe("span")
                expect(v2[9].key).toBe(".$b/.$x")
                expect(v2[10].type).toBe("span")
                expect(v2[10].key).toBe(".$b/.$y")
                expect(v2[11].type).toBe("div")
                expect(v2[11].key).toBe(".$b/.$b")
                expect(v2[12].type).toBe("div")
                expect(v2[12].key).toBe(".$b/.$z")
                expect(v2[13].type).toBe("hr")
                expect(v2[13].key).toBe(".$b/.6")
                expect(v2[14].type).toBe("span")
                expect(v2[14].key).toBe(".4/.$x")
                expect(v2[15].type).toBe("span")
                expect(v2[15].key).toBe(".4/.$y")
                expect(v2[16].type).toBe("p")
                expect(v2[16].key).toBe(".4/.4")
                expect(v2[17].type).toBe("p")
                expect(v2[17].key).toBe(".4/.$z")
                expect(v2[18].type).toBe("hr")
                expect(v2[18].key).toBe(".4/.6")
            end
        )

        describe(
            "with children as a keyed table",
            function() -- Line: 921; upvalues: it (upval), expect (upval), u8 (upval), jest (upval)
                it(
                    "should flatten to an array",
                    function() -- Line: 922; upvalues: expect (upval), u8 (upval)
                        (expect(
                            (u8.Children.toArray({
                                a = u8.createElement("div", nil),
                                b = u8.createElement("div", nil),
                            }))
                        )).toEqual({
                            u8.createElement(
                                "div",
                                {key = ".1"}
                            ),
                            u8.createElement(
                                "div",
                                {key = ".2"}
                            ),
                        })

                        ;(expect(
                            (u8.Children.toArray({
                                a = u8.createElement("div", nil),
                                b = {
                                    c = u8.createElement("div", nil),
                                    d = u8.createElement("div", nil),
                                },
                            }))
                        )).toEqual({
                            u8.createElement(
                                "div",
                                {key = ".1"}
                            ),
                            u8.createElement(
                                "div",
                                {key = ".2:1"}
                            ),
                            (u8.createElement(
                                "div",
                                {key = ".2:2"}
                            )),
                        })
                    end
                )

                it(
                    "should count children correctly",
                    function() -- Line: 945; upvalues: expect (upval), u8 (upval)
                        expect(
                            u8.Children.count({
                                a = u8.createElement("div", nil),
                                b = u8.createElement("div", nil),
                                c = u8.createElement("div", nil),
                            })
                        ).toBe(3)

                        expect(
                            u8.Children.count({
                                a = u8.createElement("div", nil),
                                b = {
                                    c = u8.createElement("div", nil),
                                    d = u8.createElement("div", nil),
                                },
                                e = {
                                    u8.createElement("div", nil),
                                    (u8.createElement("div", nil)),
                                },
                            })
                        ).toEqual(5)
                    end
                )

                it(
                    "should apply function to each child with forEach",
                    function() -- Line: 965; upvalues: jest (upval), u8 (upval), expect (upval)
                        local u5 = jest.fn().mockImplementation(function(a1, a2) -- Line: 966
                            return a1
                        end)
                        local div = u8.createElement("div")
                        local span = u8.createElement("span")
                        local p = u8.createElement("p")
                        local v1 = u8.createElement(
                            "div",
                            nil,
                            {a = div, b = span, c = p}
                        )

                        u8.Children.forEach(
                            v1.props.children,
                            u5,
                            {}
                        )

                        local function assertCalls() -- Line: 981; upvalues: expect (upval), u5 (val)
                            expect(u5).toHaveBeenCalledTimes(3)
                            u5.mockClear()
                        end

                        expect(u5).toHaveBeenCalledTimes(3)
                        u5.mockClear()
                    end
                )

                it(
                    "should map each child with map",
                    function() -- Line: 992; upvalues: jest (upval), u8 (upval), expect (upval)
                        local u5 = jest.fn().mockImplementation(function(a1, a2) -- Line: 993
                            return a1.type
                        end)
                        local div = u8.createElement("div")
                        local span = u8.createElement("span")
                        local p = u8.createElement("p")
                        local v1 = u8.createElement(
                            "div",
                            nil,
                            {a = div, b = span, c = p}
                        )
                        local u32 = (u8.Children.map(
                            v1.props.children,
                            u5,
                            {}
                        ))

                        ;(function() -- Line: 1009; upvalues: expect (upval), u5 (val), u32 (val)
                            expect(u5).toHaveBeenCalledTimes(3)
                            expect(#u32).toEqual(3)
                            expect(table.find(u32, "div")).toBeDefined()
                            expect(table.find(u32, "span")).toBeDefined()
                            expect(table.find(u32, "p")).toBeDefined()
                            u5.mockClear()
                        end)()
                    end
                )
            end
        )

        describe(
            "with fragments enabled",
            function() -- Line: 1022; upvalues: it (upval), u8 (upval), expect (upval), u9 (upval)
                it(
                    "warns for keys for arrays of elements in a fragment",
                    function() -- Line: 1023; upvalues: u8 (upval), expect (upval), u9 (upval)
                        local u5 = u8.Component:extend("ComponentReturningArray")

                        function u5.render(a1) -- Line: 1026; upvalues: u8 (upval)
                            return {
                                u8.createElement("Frame", nil),
                                (u8.createElement("Frame", nil)),
                            }
                        end

                        expect(function() -- Line: 1032; upvalues: u9 (upval), u8 (upval), u5 (val)
                            return u9.renderIntoDocument(u8.createElement(u5, nil))
                        end).toErrorDev("Warning: Each child in a list should have a unique \"key\" prop. See https://reactjs.org/link/warning-keys for more information.\n    in ComponentReturningArray (at **)")
                    end
                )

                it(
                    "does not warn when there are keys on  elements in a fragment",
                    function() -- Line: 1044; upvalues: u8 (upval), u9 (upval)
                        local v1 = u8.Component:extend("ComponentReturningArray")

                        function v1.render(a1) -- Line: 1048; upvalues: u8 (upval)
                            return {
                                u8.createElement(
                                    "Frame",
                                    {key = "foo"}
                                ),
                                u8.createElement(
                                    "Frame",
                                    {key = "bar"}
                                ),
                            }
                        end

                        u9.renderIntoDocument(u8.createElement(v1, nil))
                    end
                )

                it(
                    "warns for keys for arrays at the top level",
                    function() -- Line: 1059; upvalues: expect (upval), u9 (upval), u8 (upval)
                        expect(function() -- Line: 1060; upvalues: u9 (upval), u8 (upval)
                            return u9.renderIntoDocument({
                                u8.createElement("Frame", nil),
                                (u8.createElement("Frame", nil)),
                            })
                        end).toErrorDev(
                            "Warning: Each child in a list should have a unique \"key\" prop. See https://reactjs.org/link/warning-keys for more information.",
                            {withoutStack = true}
                        )
                    end
                )
            end
        )
    end
)