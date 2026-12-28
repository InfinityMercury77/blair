-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Parent = script.Parent
local EMFRemote = Parent:WaitForChild("EMFRemote")
local v1 = false
local v2 = true

function MouseClick() -- line: 7
    -- upvalues: v2 (ref), v1 (ref), EMFRemote (copy)

    if v2 == true then
        v2 = false

        if v1 == false then
            v1 = true
            EMFRemote:FireServer(true)
        else
            v1 = false
            EMFRemote:FireServer(false)
        end

        task.wait(0.1)
        v2 = true
    end
end

Parent.Activated:Connect(MouseClick)

function OnEquipped() -- line: 24
    -- upvalues: v1 (ref)

    v1 = false
end

Parent.Equipped:Connect(OnEquipped)
