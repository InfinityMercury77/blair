-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}

local function pick(t2: {[any]: any}) -- line: 12
    return t2[math.random(1, #t2)]
end

local function age() -- line: 16
    return tonumber(_G.GhostAge) or 0
end

local function firstName() -- line: 20
    if typeof(_G.GhostFirstName) == "string" and _G.GhostFirstName ~= "" then
        return string.lower(_G.GhostFirstName)
    end

    return nil
end

local function moodPick(t3: {[any]: any}, t4: {[any]: any}, t5: {[any]: any}) -- line: 28
    -- upvalues: pick (copy)

    return (pick(
        if (if t5.Hostile then 0.7 else 0.30000000000000004) > math.random() then t4 else t3
    ))
end

local list = {
    Id = "Where",
    Phrases = {
        "where are you",
        "where're you",
        "are you here",
        "are you with us",
        "is anyone here"
    },
    Answer = function(self) --[[ Answer ]] -- line: 43
        -- upvalues: pick (copy)

        if self.Tier == "Close" then
            return (pick({ "close", "behind you", "next to you", "right by you" }))
        end

        return if self.Tier == "Near" then "near" elseif self.Tier == "Far" then "far" else "here"
    end
}
local dictionary = {
    Id = "Close",
    Phrases = {
        "are you close",
        "are you near",
        "are you nearby",
        "are you next to me",
        "are you behind me"
    },
    Answer = function(self) --[[ Answer ]] -- line: 57
        -- upvalues: pick (copy)

        if self.Tier == "Close" then
            return (pick({ "yes", "close", "behind you" }))
        end

        if self.Tier == "Near" then
            return (pick({ "near", "yes" }))
        end

        return (pick({ "no", "far" }))
    end
}
local dictionary_1 = {
    Id = "Name",
    Phrases = {
        "who are you",
        "your name",
        "who are we talking to",
        "who am i talking to",
        "can you give me your name"
    },
    Answer = function() --[[ Answer ]] -- line: 69
        -- upvalues: firstName (copy), pick (copy)

        local v1 = firstName()

        if v1 then
            return (pick({ v1, v1, "dead", "me" }))
        end

        return (pick({ "dead", "me", "unknown" }))
    end
}
local dictionary_2 = {
    Id = "Age",
    Phrases = { "how old are you", "when were you born" },
    Answer = function() --[[ Answer ]] -- line: 80
        -- upvalues: age (copy), pick (copy)

        local alternative = age()

        if alternative <= 0 then
            return (pick({ "old", "forgotten" }))
        end

        if alternative <= 18 then
            return (pick({ "child", "young", (tostring(alternative)) }))
        end

        if alternative >= 60 then
            return (pick({ "old", tostring(alternative), "long ago" }))
        end

        return (pick({ tostring(alternative), "adult", "young" }))
    end
}
local dictionary_3 = {
    Id = "Old",
    Phrases = { "are you old" },
    Answer = function() --[[ Answer ]] -- line: 97
        -- upvalues: age (copy), pick (copy)

        return (pick(if age() >= 40 then { "yes", "old" } else { "no", "young" }))
    end
}
local dictionary_4 = {
    Id = "Young",
    Phrases = { "are you young" },
    Answer = function() --[[ Answer ]] -- line: 104
        -- upvalues: age (copy), pick (copy)

        return (pick(if age() < 40 then { "yes", "young" } else { "no", "old" }))
    end
}
local dictionary_5 = {
    Id = "Child",
    Phrases = { "are you a child", "are you a kid" },
    Answer = function() --[[ Answer ]] -- line: 111
        -- upvalues: age (copy), pick (copy)

        if age() <= 18 then
            return (pick({ "yes", "child" }))
        end

        return "no"
    end
}
local dictionary_6 = {
    Id = "Man",
    Phrases = { "are you a man", "are you a boy", "are you male" },
    Answer = function() --[[ Answer ]] -- line: 118
        -- upvalues: pick (copy)

        return (pick(
            if (_G.ExtraEvidence and _G.ExtraEvidence.Gender) == 1 then { "yes", "man" } else {
                "no",
                "woman"
            }
        ))
    end
}
local dictionary_7 = {
    Id = "Woman",
    Phrases = { "are you a woman", "are you a girl", "are you female" },
    Answer = function() --[[ Answer ]] -- line: 126
        -- upvalues: pick (copy)

        return (pick(
            if (_G.ExtraEvidence and _G.ExtraEvidence.Gender) == 2 then { "yes", "woman" } else {
                "no",
                "man"
            }
        ))
    end
}
local dictionary_8 = {
    Id = "Dead",
    Phrases = { "are you dead" },
    Answer = function() --[[ Answer ]] -- line: 134
        -- upvalues: pick (copy)

        return (pick({ "yes", "dead" }))
    end
}
local dictionary_9 = {
    Id = "Intent",
    Phrases = { "hurt us", "hurt me", "do you want us to leave", "do you want me to leave" },
    Answer = function(arg1) --[[ Answer ]] -- line: 141
        -- upvalues: moodPick (copy)

        return (moodPick({ "no", "leave" }, { "yes", "hurt", "leave" }, arg1))
    end
}
local dictionary_10 = {
    Id = "Friendly",
    Phrases = { "are you friendly" },
    Answer = function(arg2) --[[ Answer ]] -- line: 148
        -- upvalues: moodPick (copy)

        return (moodPick({ "yes", "no" }, { "no", "leave" }, arg2))
    end
}
local dictionary_11 = {
    Id = "Help",
    Phrases = { "can we help" },
    Answer = function(arg3) --[[ Answer ]] -- line: 155
        -- upvalues: moodPick (copy)

        return (moodPick({ "no", "alone", "lost" }, { "no", "leave" }, arg3))
    end
}
local dictionary_12 = {
    Id = "Why",
    Phrases = { "why are you here" },
    Answer = function(arg4) --[[ Answer ]] -- line: 162
        -- upvalues: moodPick (copy)

        return (moodPick({ "lost", "house", "alone" }, { "revenge", "kill" }, arg4))
    end
}
local dictionary_13 = {
    Id = "Hello",
    Phrases = { "hello", "speak to us", "speak to me", "give us a sign", "give me a sign" },
    Answer = function(arg5) --[[ Answer ]] -- line: 169
        -- upvalues: moodPick (copy)

        return (moodPick({ "here", "hello", "listen" }, { "here", "leave" }, arg5))
    end
}
local dictionary_14 = {
    Id = "Taunt",
    Phrases = {
        "you wont do anything",
        "im not afraid of you",
        "im not scared of you",
        "i'm not afraid of you",
        "i'm not scared of you"
    },
    Answer = function() --[[ Answer ]] -- line: 176
        -- upvalues: pick (copy)

        return (pick({ "run", "hurt", "leave", "die" }))
    end
}
local v2 = list
list = {
    Id = "Furry",
    Phrases = { "are you a furry" },
    Answer = function() --[[ Answer ]] -- line: 183
        -- upvalues: pick (copy)

        return (pick({ "no", "leave", "yes" }))
    end
}
do
    local array = {
        v2,
        dictionary,
        dictionary_1,
        dictionary_2,
        dictionary_3,
        dictionary_4,
        dictionary_5,
        dictionary_6,
        dictionary_7,
        dictionary_8,
        dictionary_9,
        dictionary_10,
        dictionary_11,
        dictionary_12,
        dictionary_13,
        dictionary_14,
        list
    }
    list = {}

    for _, val in array do
        for _, val_1 in val.Phrases do
            table.insert(list, { Phrase = val_1, Question = val })
        end
    end

    table.sort(list, function(arg6, arg7) -- line: 198
        return #arg6.Phrase > #arg7.Phrase
    end)
end

local function findQuestion(text: string) -- line: 202
    -- upvalues: list (copy)

    if typeof(text) ~= "string" or text == "" then
        return nil
    end

    local lowerText = string.lower(text)

    for _, val in list do
        if string.find(lowerText, val.Phrase, 1, true) then
            return val.Question
        end
    end

    return nil
end

function t1.question(s1: string) -- line: 216
    -- upvalues: findQuestion (copy)

    local v3 = findQuestion(s1)

    return v3 and v3.Id
end

function t1.answer(s2: string, t6: {[any]: any}?) -- line: 222
    -- upvalues: findQuestion (copy)

    local v4 = findQuestion(s2)

    if not v4 then
        return nil, nil
    end

    return v4.Answer(t6 or {}), v4.Id
end

function t1.lightsRequired() -- line: 231
    return _G.Difficulty ~= "Easy"
end

function t1.isInsidePart(part: userdata?, vec1: Vector3) -- line: 236
    if not part then
        return false
    end

    local v5 = part.CFrame:PointToObjectSpace(vec1)
    local quotient = part.Size / 2

    return math.abs(v5.X) <= quotient.X and math.abs(v5.Y) <= quotient.Y and math.abs(v5.Z) <= quotient.Z
end

return t1
