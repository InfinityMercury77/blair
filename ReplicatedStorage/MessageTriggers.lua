-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

repeat
    wait()
until _G.CurrentRoom ~= nil

local array = {
    "where are you",
    "are you close",
    "are you near",
    "who are you",
    "how old are you",
    "are you dead",
    "do you want me to leave",
    "why are you here",
    "you wont do anything",
    "im not afraid of you",
    "im not scared of you",
    "i'm not scared of you",
    "i'm not afraid of you",
    "do you want to hurt us",
    "do you want to hurt me",
    "are you friendly",
    "can we help",
    "do you want us to leave",
    "speak to us",
    "give us a sign",
    "speak to me",
    "give me a sign",
    "are you here",
    "are you with us",
    "is anyone here",
    "hello",
    "are you a woman",
    "are you a man",
    "are you a furry",
    "are you young",
    "are you old",
    "are you a child",
    "how old are you",
    "when were you born",
    "who are we talking to",
    "who am i talking to",
    "can you give me your name"
}

repeat
    task.wait()
until _G.GhostName

local t1 = {}

function t1.GetSpiritBoxMessages(_) -- line: 90
    -- upvalues: array (copy)

    return array
end

return t1
