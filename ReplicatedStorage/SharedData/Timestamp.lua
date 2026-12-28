-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

require(script.TimestampTypes)
local RunService = game:GetService("RunService")

local function CreateTimestamp(
    n1: number,
    n2: number,
    n3: number,
    n4: number,
    n5: number,
    n6: number,
    n7: number
) -- line: 9
    -- upvalues: RunService (copy), CreateTimestamp (copy)

    local alternative = RunService:IsServer() and DateTime.now():ToUniversalTime() or DateTime.now():ToLocalTime()
    local Year = n1 or alternative.Year
    local Month = n2 or alternative.Month
    local Day = n3 or alternative.Day
    local Hour = n4 or alternative.Hour
    local Minute = n5 or alternative.Minute
    local Second = n6 or alternative.Second
    local Millisecond = n7 or alternative.Millisecond
    local now = DateTime.fromUniversalTime(Year, Month, Day, Hour, Minute, Second, Millisecond)
    local t1 = {}
    t1.Date = { Day = Day, Month = Month, ["Year"] = Year }
    t1.Time = { Hour = Hour, Minute = Minute, ["Second"] = Second, Millisecond = Millisecond }
    t1.UnixTimestamp = now.UnixTimestampMillis

    t1.GetStrings = function(_, arg1) -- line: 29
        -- upvalues: Hour (copy), Second (copy), Millisecond (copy), Month (copy), Day (copy), Year (copy), Minute (copy)

        local function UsingOption(arg2) -- line: 31
            -- upvalues: arg1 (copy)

            return table.find(arg1 or {}, arg2) ~= nil
        end

        local function GetMeridiemLabel() -- line: 34
            -- upvalues: Hour (copy)

            return if Hour > 12 then "PM" else "AM"
        end

        local function ApplyLeadingZero(text: number) -- line: 37
            -- upvalues: arg1 (copy), UsingOption (copy)

            if UsingOption("RemovePaddedZero") then
                return text
            end

            return text and string.len(text) == 1 and `0{text}` or text
        end

        local function FormatMillisecond(n8: number) -- line: 44
            local difference = 4 - string.len(n8 or "")

            return (tonumber(string.rep(0, difference) .. n8))
        end

        local v1 = ApplyLeadingZero(
            UsingOption("Use12HourCycle") and (if Hour > 12 then Hour - 12 else Hour) or Hour
        )
        local alternative = UsingOption("Use12HourCycle") and ` {GetMeridiemLabel()}` or ""
        local choice = if UsingOption("IncludeSeconds") then `:{ApplyLeadingZero(Second)}` else ""
        local choice_1 = if UsingOption("IncludeMilliseconds") and UsingOption("IncludeSeconds") then `.{FormatMillisecond(
            Millisecond
        )}` else ""
        local dictionary = { Date = `{ApplyLeadingZero(Month)}/{ApplyLeadingZero(Day)}/{Year}` }
        dictionary.Time = `{v1}:{ApplyLeadingZero(Minute)}{choice}{choice_1}{alternative}`

        return dictionary
    end

    t1.Encode = function(_) -- line: 65
        -- upvalues: now (copy)

        return now.UnixTimestampMillis
    end

    t1.ToLocalTime = function(arg3) -- line: 70
        -- upvalues: RunService (copy), now (copy), CreateTimestamp (copy)

        if not RunService:IsClient() then
            return arg3
        end

        local v2 = now:ToLocalTime()

        return CreateTimestamp(
            v2.Year,
            v2.Month,
            v2.Day,
            v2.Hour,
            v2.Minute,
            v2.Second,
            v2.Millisecond
        )
    end

    return t1
end

local t2 = {}

function t2.new(b1: boolean) -- line: 94
    -- upvalues: CreateTimestamp (copy), RunService (copy)

    local v3 = CreateTimestamp()

    if not b1 and RunService:IsClient() then
        return v3:ToLocalTime()
    end

    return v3
end

function t2.create(self: {[any]: any}, t3: {[any]: any}?) -- line: 109
    -- upvalues: CreateTimestamp (copy)

    local function HasDate() -- line: 111
        -- upvalues: self (copy)

        return if self and self.Year and self.Month and self.Day then true else false
    end

    if HasDate() then
        if t3 and t3.Hour then
            return (CreateTimestamp(
                self.Year,
                self.Month,
                self.Day,
                t3.Hour,
                t3.Minute or 0,
                t3.Second or 0,
                t3.Millisecond or 0
            ))
        end

        if t3 and not t3.Hour then
            warn(
                "Timestamp.create() cannot be called without a Time.Hour argument when Time is not nil."
            )

            return nil
        end

        if not t3 then
            return (CreateTimestamp(self.Year, self.Month, self.Day, 0, 0, 0, 0))
        end
    else
        warn("Timestamp.create() cannot be called without a valid Date argument.")

        return nil
    end

    return nil
end

function t2.Decode(_: {[any]: any}, n9: number) -- line: 158
    -- upvalues: CreateTimestamp (copy)

    local v4 = DateTime.fromUnixTimestampMillis(n9):ToUniversalTime()

    return (CreateTimestamp(
        v4.Year,
        v4.Month,
        v4.Day,
        v4.Hour,
        v4.Minute,
        v4.Second,
        v4.Millisecond
    ))
end

return t2
