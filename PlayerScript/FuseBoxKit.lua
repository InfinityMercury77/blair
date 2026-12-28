-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local CollectionService = game:GetService("CollectionService")
local Kit = game:GetService("Players").LocalPlayer:WaitForChild("Kit")
local connection
local list = {}

local function Found(instance: userdata) -- line: 12
    -- upvalues: list (copy)

    if
        instance:IsA("ProximityPrompt")
        and instance.Parent.Name == "GeneratorMesh"
        and not list[instance]
    then
        list[instance] = instance.HoldDuration
        instance.HoldDuration *= 0.1
    end
end

local function SetEngineer(b1: boolean) -- line: 19
    -- upvalues: connection (ref), Found (copy), list (copy)

    if b1 == (connection ~= nil) then
        return
    end

    if b1 then
        connection = workspace.DescendantAdded:Connect(Found)

        for _, descendant in pairs(workspace:GetDescendants()) do
            Found(descendant)
        end

        return
    end

    connection:Disconnect()
    connection = nil

    for key, val in list do
        key.HoldDuration = val
    end

    table.clear(list)
end

local TechnicianHighlight_Highlight = Instance.new("Highlight")
TechnicianHighlight_Highlight.Name = "TechnicianHighlight"
TechnicianHighlight_Highlight.FillTransparency = 1
TechnicianHighlight_Highlight.OutlineColor = Color3.new(1, 1, 1)
TechnicianHighlight_Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

local function UpdateTechnician() -- line: 43
    -- upvalues: Kit (copy), TechnicianHighlight_Highlight (copy), CollectionService (copy)

    if Kit.Value ~= "The Technician" then
        TechnicianHighlight_Highlight.Parent = nil
    else
        local Parent = CollectionService:GetTagged("SelectedGenerator")[1]

        if Parent then
            TechnicianHighlight_Highlight.Parent = Parent
        end
    end
end

local function UpdateKit() -- line: 54
    -- upvalues: SetEngineer (copy), Kit (copy), TechnicianHighlight_Highlight (copy), CollectionService (copy)

    SetEngineer(Kit.Value == "The Engineer")

    if Kit.Value ~= "The Technician" then
        TechnicianHighlight_Highlight.Parent = nil
    else
        local Parent = CollectionService:GetTagged("SelectedGenerator")[1]

        if Parent then
            TechnicianHighlight_Highlight.Parent = Parent
        end
    end
end

CollectionService:GetInstanceAddedSignal("SelectedGenerator"):Connect(UpdateTechnician)
Kit.Changed:Connect(UpdateKit)
UpdateKit()
