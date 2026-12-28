-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Card = require(script.Parent.Card)
local track = {}

local function fill(s1: string, t1: {[any]: any}) -- line: 30
    local alternative = t1.map or "the house"
    local choice = if t1.difficulty then string.lower(t1.difficulty) else "a tough one"

    return (s1:gsub("{map}", alternative):gsub("{difficulty}", choice))
end

local function staticBurst() -- line: 36
    -- upvalues: ReplicatedStorage (copy)

    local SFX = ReplicatedStorage:FindFirstChild("SFX")
    local instance = SFX and SFX:FindFirstChild("Van")
    local instance_1 = instance and instance:FindFirstChild("IntroSFX")
    local instance = instance_1 and instance_1:FindFirstChild("radioStatic")

    if not instance or not instance:IsA("Sound") then
        return
    end

    local track = instance:Clone()
    track.Volume = 0.18
    track.Looped = false
    track.Parent = workspace.CurrentCamera
    track:Play()
    task.delay(0.45, function() -- line: 49
        -- upvalues: track (copy)

        track:Destroy()
    end)
end

local array = {
    "Okay everyone, this is Gus speaking. I'm going to try and keep this short, because I don't want to waste my words on people who might be dying tonight.",
    "Our client's report says it started a few weeks back, and they've been sleeping in a hotel ever since, which I wouldn't even call it sleep.",
    "I pulled a card for you before you left, the Tower, upside down, which I'm sure means nothing at all, so don't go reading into it.",
    "They've got you down for {difficulty}, which I'd call ambitious, so hopefully you are not in over your head, less I have to go in there and drag you back to HQ.",
    "My Signal's getting weaker, so stay together and remember everything you've learned so far. And try not to die.."
}

function track.Start(arg1, callback: (...any) -> ...any) -- line: 55
    -- upvalues: array (copy), staticBurst (copy), Card (copy), fill (copy)

    local dictionary = { running = true }
    task.spawn(function() -- line: 57
        -- upvalues: array (copy), dictionary (copy), staticBurst (copy), Card (copy), arg1 (copy), callback (copy), fill (copy)

        task.wait(4)

        for _, val in array do
            if not dictionary.running then
                return
            end

            staticBurst()
            task.wait(0.35)

            if not dictionary.running then
                return
            end

            Card.Say(arg1, "GUS  /  RADIO", fill(val, (callback())), 3.2)
            task.wait(4.5 + math.random() * 2.5)
        end
    end)

    return dictionary
end

function track.Stop(self: {[any]: any}?, arg2) -- line: 75
    -- upvalues: Card (copy)

    if self then
        self.running = false
    end

    if arg2 then
        Card.Hush(arg2)
    end
end

return track
