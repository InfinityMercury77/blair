-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Map = workspace:WaitForChild("Map")
local Doors = Map:WaitForChild("Doors")

function DoorSetup(part) -- line: 7
    if not part:IsA("BasePart") then
        return
    end

    part.CanCollide = true
end

for _, child in pairs(Doors:GetChildren()) do
    DoorSetup(child)
end

task.spawn(function() -- line: 16
    -- upvalues: Map (copy)

    local Geometry = Map:WaitForChild("Geometry", math.huge)

    if Geometry then
        Geometry:Destroy()
    end
end)
Doors.ChildAdded:Connect(DoorSetup)
