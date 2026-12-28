-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local _ = game:GetService("Players").LocalPlayer
local StarterGui = game:GetService("StarterGui")
local RunService = game:GetService("RunService")

local function coreCall(arg1, ...) -- line: 14
    -- upvalues: StarterGui (copy), RunService (copy)

    local t1 = {}

    for _ = 1, 8 do
        t1 = { pcall(StarterGui[arg1], StarterGui, ...) }

        if t1[1] then
            break
        end

        RunService.Stepped:Wait()
    end

    return unpack(t1)
end

if game:IsLoaded() == false then
    repeat
        task.wait()
    until game.Loaded == true
end

task.wait(2)
coreCall("SetCore", "ResetButtonCallback", false)
