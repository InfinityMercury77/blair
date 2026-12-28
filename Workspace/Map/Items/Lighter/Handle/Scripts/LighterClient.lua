-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent.Parent.Parent
local LightClientLighter = script.Parent.Parent.Remote.LightClientLighter
local v1 = false
local v2 = false
local conditional = not UserInputService.KeyboardEnabled and UserInputService.TouchEnabled

function FireRemote(arg1) -- line: 19
    -- upvalues: LightClientLighter (copy)

    if LightClientLighter then
        LightClientLighter:FireServer(arg1)
    end
end

function Equipped() -- line: 25
    -- upvalues: Parent (copy), v1 (ref)

    local Handle = Parent:FindFirstChild("Handle")

    if Handle then
        local IsIgnited = Handle:FindFirstChild("IsIgnited")

        if IsIgnited then
            v1 = IsIgnited.Value
        end
    end

    FireRemote(v1)
end

function Unequipped() -- line: 38
    -- upvalues: v1 (ref)

    v1 = false
    FireRemote(false)
end

function Activated() -- line: 45
    -- upvalues: v2 (ref), Parent (copy), v1 (ref), conditional (copy)

    if v2 then
        return
    end

    v2 = true
    local Handle = Parent:FindFirstChild("Handle")
    local conditional_1 = Handle and Handle:FindFirstChild("IsIgnited")

    if conditional_1 then
        v1 = conditional_1.Value
    end

    if not v1 then
        v1 = true
        FireRemote(v1)
    elseif not conditional then
        v1 = false
        FireRemote(v1)
    end

    task.wait(0.35)
    v2 = false
end

if Parent then
    Parent.Activated:Connect(Activated)
    Parent.Unequipped:Connect(Unequipped)
    Parent.Equipped:Connect(Equipped)
end
