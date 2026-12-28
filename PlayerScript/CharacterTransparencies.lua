-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local function IsSpirit(instance: userdata) -- line: 9
    local Dead = instance:FindFirstChild("Dead")

    return Dead ~= nil and Dead.Value == true and instance:GetAttribute("dying") ~= true
end

local function IsStaffHidden(u1: userdata) -- line: 15
    return u1:GetAttribute("AdminMode") == true or u1:GetAttribute("Stalking") == true
end

local function ViewerSeesDead() -- line: 19
    -- upvalues: LocalPlayer (copy)

    local Dead = LocalPlayer:FindFirstChild("Dead")

    return LocalPlayer:GetAttribute("Stalking") == true or LocalPlayer:GetAttribute("AdminMode") == true or Dead ~= nil and Dead.Value == true
end

local function ComputeTransparency(u2: userdata) -- line: 26
    -- upvalues: LocalPlayer (copy), ViewerSeesDead (copy), IsSpirit (copy), IsStaffHidden (copy)

    return if IsStaffHidden(u2) then 1
        elseif not IsSpirit(u2) then 0
        elseif ViewerSeesDead() then 0.5
        else 1
end

local function IsEffect(instance: userdata) -- line: 39
    return instance:IsA("Light") or instance:IsA("ParticleEmitter") or instance:IsA("Beam") or instance:IsA(
        "Trail"
    ) or instance:IsA("Highlight") or instance:IsA("LayerCollector")
end

local lookup = {}

local function ApplyPartTransparency(part: userdata, Transparency: number) -- line: 44
    -- upvalues: IsEffect (copy), lookup (copy)

    local matches = Transparency >= 1

    if IsEffect(part) then
        if matches then
            if lookup[part] == nil then
                lookup[part] = part.Enabled
            end

            if part.Enabled then
                part.Enabled = false

                return
            end
        elseif lookup[part] ~= nil then
            part.Enabled = lookup[part]
            lookup[part] = nil
        end

        return
    end

    if not matches and part:FindFirstAncestorOfClass("Tool") then
        return
    end

    if part:IsA("BasePart") then
        if part.Name ~= "LightPart" and part.Name ~= "HumanoidRootPart" then
            if part.LocalTransparencyModifier ~= Transparency then
                part.LocalTransparencyModifier = Transparency
            end

            if part.CanCollide and not part:FindFirstAncestorOfClass("Tool") then
                part.CanCollide = false
            end
        else
            part.LocalTransparencyModifier = if matches then 1 else 0
        end
    elseif part:IsA("Decal") then
        part.Transparency = Transparency
    end
end

local function ApplyCharacterTransparency(u3: userdata, instance: userdata) -- line: 81
    -- upvalues: LocalPlayer (copy), ApplyPartTransparency (copy), ComputeTransparency (copy)

    local choice = ComputeTransparency(u3)

    for _, descendant in (instance:GetDescendants()) do
        ApplyPartTransparency(descendant, choice)
    end
end

local lookup = {}
local lookup_1 = {}
local lookup_2 = {}

local function ReapplyFor(player: userdata) -- line: 93
    -- upvalues: LocalPlayer (copy), ApplyPartTransparency (copy), ApplyCharacterTransparency (copy)

    local Character = player.Character

    if Character and Character.Parent then
        ApplyCharacterTransparency(player, Character)
    end
end

local function ReapplyAll() -- line: 100
    -- upvalues: Players (copy), LocalPlayer (copy), ApplyPartTransparency (copy), ReapplyFor (copy)

    for _, player in (Players:GetPlayers()) do
        if player ~= LocalPlayer then
            ReapplyFor(player)
        end
    end
end

local function SetupForPlayer(player: userdata) -- line: 106
    -- upvalues: LocalPlayer (copy), lookup (copy), ApplyPartTransparency (copy), lookup_1 (copy), lookup_2 (copy), ReapplyFor (copy), ApplyCharacterTransparency (copy), ComputeTransparency (copy)

    if player == LocalPlayer then
        return
    end

    local list = {}
    lookup[player.UserId] = list

    local function OnChar(u4: userdata) -- line: 112
        -- upvalues: player (copy), LocalPlayer (copy), ApplyPartTransparency (copy), list (copy), lookup_1 (copy), lookup_2 (copy), ApplyCharacterTransparency (copy), ComputeTransparency (copy)

        task.spawn(function() -- line: 113
            -- upvalues: u4 (copy), player (copy), LocalPlayer (copy), ApplyPartTransparency (copy), ApplyCharacterTransparency (copy)

            repeat
                task.wait()
            until u4:IsDescendantOf(workspace) or not u4.Parent

            ApplyCharacterTransparency(player, u4)
        end)
        table.insert(list, u4.DescendantAdded:Connect(function(descendant: Instance) -- line: 117
            -- upvalues: ApplyPartTransparency (copy), player (copy), LocalPlayer (copy), lookup_1 (copy), lookup_2 (copy), u4 (copy), ComputeTransparency (copy)

            ApplyPartTransparency(descendant, (ComputeTransparency(player)))
            local list = lookup_1[player]

            if list and lookup_2[player] == u4 and descendant:IsA("BasePart") then
                table.insert(list, descendant)
            end
        end))
    end

    table.insert(list, player.CharacterAdded:Connect(OnChar))

    if player.Character then
        OnChar(player.Character)
    end

    local function Reapply() -- line: 128
        -- upvalues: player (copy), LocalPlayer (copy), ApplyPartTransparency (copy), ReapplyFor (copy)

        ReapplyFor(player)
    end

    for _, val in { "dying", "AdminMode", "Stalking" } do
        table.insert(list, player:GetAttributeChangedSignal(val):Connect(Reapply))
    end

    task.spawn(function() -- line: 132
        -- upvalues: player (copy), list (copy), Reapply (copy), LocalPlayer (copy), ApplyPartTransparency (copy)

        local Dead = player:WaitForChild("Dead", 30)

        if Dead and player.Parent then
            table.insert(list, Dead.Changed:Connect(Reapply))
            Reapply()
        end
    end)
end

local function TeardownPlayer(player: userdata) -- line: 141
    -- upvalues: lookup (copy)

    local v1 = lookup[player.UserId]

    if v1 then
        for _, val in v1 do
            pcall(function() -- line: 144
                -- upvalues: val (copy)

                val:Disconnect()
            end)
        end
    end

    lookup[player.UserId] = nil
end

for _, player in (Players:GetPlayers()) do
    SetupForPlayer(player)
end

Players.PlayerAdded:Connect(SetupForPlayer)
Players.PlayerRemoving:Connect(TeardownPlayer)

for _, val in { "Stalking", "AdminMode" } do
    LocalPlayer:GetAttributeChangedSignal(val):Connect(ReapplyAll)
end

task.spawn(function() -- line: 160
    -- upvalues: LocalPlayer (copy), ReapplyAll (copy), Players (copy), ApplyPartTransparency (copy)

    local Dead = LocalPlayer:WaitForChild("Dead", 30)

    if Dead then
        Dead.Changed:Connect(ReapplyAll)
        ReapplyAll()
    end
end)
LocalPlayer.CharacterAdded:Connect(function() -- line: 167
    -- upvalues: ReapplyAll (copy)

    task.defer(ReapplyAll)
end)
RunService:BindToRenderStep(
    "CharacterTransparencies_Enforce",
    Enum.RenderPriority.Character.Value + 1,
    function() -- line: 172
        -- upvalues: Players (copy), LocalPlayer (copy), lookup_1 (copy), lookup_2 (copy), ApplyPartTransparency (copy), ApplyCharacterTransparency (copy), ComputeTransparency (copy)

        for _, player in (Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local Character = player.Character

                if not Character or ComputeTransparency(player) < 1 then
                    lookup_1[player] = nil
                    lookup_2[player] = nil
                else
                    local list = lookup_1[player]

                    if not list or lookup_2[player] ~= Character then
                        list = {}

                        for _, descendant in (Character:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                table.insert(list, descendant)
                            end
                        end

                        lookup_1[player] = list
                        lookup_2[player] = Character
                        ApplyCharacterTransparency(player, Character)
                    end

                    for index = #list, 1, -1 do
                        local v2 = list[index]

                        if v2.Parent and v2:IsDescendantOf(Character) then
                            if v2.LocalTransparencyModifier ~= 1 then
                                v2.LocalTransparencyModifier = 1
                            end
                        else
                            table.remove(list, index)
                        end
                    end
                end
            end
        end
    end
)
Players.PlayerRemoving:Connect(function(arg1) -- line: 202
    -- upvalues: lookup_1 (copy), lookup_2 (copy)

    lookup_1[arg1] = nil
    lookup_2[arg1] = nil
end)
