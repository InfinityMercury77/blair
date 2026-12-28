-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

game:GetService("Players")
local RunService = game:GetService("RunService")
local t1 = {}
local dictionary = {
    [Enum.AccessoryType.TShirt] = true,
    [Enum.AccessoryType.Shirt] = true,
    [Enum.AccessoryType.Sweater] = true,
    [Enum.AccessoryType.Jacket] = true,
    [Enum.AccessoryType.Pants] = true,
    [Enum.AccessoryType.Shorts] = true,
    [Enum.AccessoryType.DressSkirt] = true
}
local v1 = true
local v2 = true
local v3 = true
local v4 = false
local v5 = false
local v6 = true
local v7 = true

local function readAttributes() -- line: 26
    -- upvalues: v1 (ref), v2 (ref), v3 (ref)

    do
        local HideLocalHead = script:GetAttribute("HideLocalHead")
        v1 = typeof(HideLocalHead) ~= "boolean" or HideLocalHead
    end
    do
        local ShowLocalBody = script:GetAttribute("ShowLocalBody")
        v2 = typeof(ShowLocalBody) ~= "boolean" or ShowLocalBody
    end
    local HideLocalHats = script:GetAttribute("HideLocalHats")
    v3 = typeof(HideLocalHats) ~= "boolean" or HideLocalHats
end

readAttributes()

local function isLayeredClothing(instance: userdata) -- line: 37
    -- upvalues: dictionary (copy)

    if not instance:IsA("Accessory") then
        return false
    end

    if dictionary[instance.AccessoryType] then
        return true
    end

    local Handle = instance:FindFirstChild("Handle")

    return Handle ~= nil and Handle:FindFirstChildWhichIsA("WrapLayer") ~= nil
end

local function isHeadPart(u1: userdata) -- line: 48
    local instance = u1

    while instance and not instance:IsA("Model") do
        if instance.Name == "Head" then
            return true
        end

        instance = instance.Parent
    end

    return false
end

local function isHeadCamPart(u2: userdata) -- line: 60
    return u2.Name == "HeadCam" or u2:FindFirstAncestor("HeadCam") ~= nil
end

local function goalFor(u3: userdata) -- line: 64
    -- upvalues: v5 (ref), v4 (ref), dictionary (copy), v7 (ref), v6 (ref), v3 (ref), isHeadPart (copy), v1 (ref), v2 (ref), isLayeredClothing (copy), isHeadCamPart (copy)

    if v5 then
        return 1
    end

    if u3.Name == "HumanoidRootPart" or u3.Name == "LightPart" then
        return nil
    end

    if isHeadCamPart(u3) then
        return 1
    end

    if v4 then
        return 0
    end

    if u3:FindFirstAncestorOfClass("Tool") then
        return nil
    end

    local alternative = u3:FindFirstAncestorOfClass("Accessory") or u3:FindFirstAncestorWhichIsA(
        "Hat"
    )

    if alternative and u3.Name == "Handle" then
        local v8 = isLayeredClothing(alternative)

        if v8 and (not v7 or not v6) then
            return 1
        end

        return if v8 or not v3 then 0 else 1
    end

    return if isHeadPart(u3) then if v1 then 1 else 0 elseif v2 and v6 then 0 else 1
end

local function applyPart(u4: userdata) -- line: 102
    -- upvalues: goalFor (copy)

    local localTransparencyModifier = goalFor(u4)

    if
        localTransparencyModifier == nil
        or u4.LocalTransparencyModifier == localTransparencyModifier
    then
        return
    end

    u4.LocalTransparencyModifier = localTransparencyModifier
end

local function isEffect(instance: userdata) -- line: 113
    return instance:IsA("ParticleEmitter") or instance:IsA("Fire") or instance:IsA("Smoke") or instance:IsA(
        "Sparkles"
    ) or instance:IsA("Beam") or instance:IsA("Trail")
end

local lookup = {}

local function applyEffect(instance: userdata) -- line: 121
    -- upvalues: lookup (copy)

    local BasePart = instance:FindFirstAncestorWhichIsA("BasePart")

    if BasePart ~= nil and BasePart.LocalTransparencyModifier >= 1 then
        if lookup[instance] == nil then
            lookup[instance] = instance.Enabled
        end

        if instance.Enabled then
            instance.Enabled = false

            if instance:IsA("ParticleEmitter") then
                instance:Clear()
            end
        end
    elseif lookup[instance] ~= nil then
        instance.Enabled = lookup[instance]
        lookup[instance] = nil
    end
end

function t1.start(player: userdata) -- line: 141
    -- upvalues: applyEffect (copy), goalFor (copy), isEffect (copy), v4 (ref), v5 (ref), RunService (copy), v6 (ref), v7 (ref), lookup (copy), readAttributes (copy), applyPart (copy)

    local v9
    local connection
    local connection_1
    local list = {}
    local list_1 = {}
    local list_2 = {}
    local list_3 = {}

    local function trackEffect(u5: userdata) -- line: 151
        -- upvalues: list_3 (copy), list_2 (copy), applyEffect (copy)

        if list_3[u5] or u5:FindFirstAncestorOfClass("Tool") then
            return
        end

        list_3[u5] = true
        table.insert(list_2, u5)
        applyEffect(u5)
    end

    local function track(u6: userdata) -- line: 160
        -- upvalues: list_1 (copy), list (copy), goalFor (copy)

        if list_1[u6] then
            return
        end

        list_1[u6] = true
        table.insert(list, u6)
        local localTransparencyModifier = goalFor(u6)

        if localTransparencyModifier ~= nil then
            if u6.LocalTransparencyModifier == localTransparencyModifier then
                return
            end

            u6.LocalTransparencyModifier = localTransparencyModifier
        end
    end

    local function rebuild(instance: userdata) -- line: 169
        -- upvalues: list (copy), list_1 (copy), list_2 (copy), list_3 (copy), goalFor (copy), isEffect (copy), applyEffect (copy), trackEffect (copy), applyPart (copy)

        table.clear(list)
        table.clear(list_1)
        table.clear(list_2)
        table.clear(list_3)

        for _, descendant in instance:GetDescendants() do
            if descendant:IsA("BasePart") then
                list_1[descendant] = true
                table.insert(list, descendant)
            end
        end

        for _, val in list do
            applyPart(val)
        end

        for _, descendant in instance:GetDescendants() do
            if isEffect(descendant) then
                trackEffect(descendant)
            end
        end
    end

    local function bind(u7: userdata) -- line: 190
        -- upvalues: connection (ref), connection_1 (ref), v9 (ref), rebuild (copy), list_1 (copy), list (copy), goalFor (copy), isEffect (copy), list_3 (copy), list_2 (copy), applyEffect (copy), player (copy)

        if connection then
            connection:Disconnect()
        end

        if connection_1 then
            connection_1:Disconnect()
        end

        v9 = u7
        rebuild(u7)
        connection = u7.DescendantAdded:Connect(function(descendant: Instance) -- line: 199
            -- upvalues: list_1 (copy), list (copy), goalFor (copy), isEffect (copy), list_3 (copy), list_2 (copy), applyEffect (copy)

            if descendant:IsA("BasePart") then
                if list_1[descendant] then
                    return
                end

                list_1[descendant] = true
                table.insert(list, descendant)
                local localTransparencyModifier = goalFor(descendant)

                if localTransparencyModifier ~= nil then
                    if descendant.LocalTransparencyModifier == localTransparencyModifier then
                        return
                    end

                    descendant.LocalTransparencyModifier = localTransparencyModifier
                end
            elseif isEffect(descendant) and not list_3[descendant] then
                if descendant:FindFirstAncestorOfClass("Tool") then
                    return
                end

                list_3[descendant] = true
                table.insert(list_2, descendant)
                applyEffect(descendant)
            end
        end)
        local Humanoid = u7:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            connection_1 = Humanoid.CharacterAppearanceLoaded:Connect(function() -- line: 209
                -- upvalues: rebuild (copy), u7 (copy)

                rebuild(u7)
            end)
        end

        if player:HasAppearanceLoaded() then
            task.defer(function() -- line: 214
                -- upvalues: u7 (copy), rebuild (copy)

                if u7.Parent then
                    rebuild(u7)
                end
            end)
        end
    end

    player.CharacterAppearanceLoaded:Connect(function(character: Model) -- line: 222
        -- upvalues: v9 (ref), rebuild (copy)

        if character == v9 then
            task.defer(function() -- line: 224
                -- upvalues: character (copy), rebuild (copy)

                if character.Parent then
                    rebuild(character)
                end
            end)
        end
    end)
    v4 = _G.ViewingCameras == true
    v5 = player:GetAttribute("Spectating") == true

    if player.Character then
        bind(player.Character)
    end

    player.CharacterAdded:Connect(bind)
    RunService:BindToRenderStep(
        "PlayerCharacter_Visibility",
        Enum.RenderPriority.Character.Value,
        function() -- line: 241
            -- upvalues: v4 (ref), v5 (ref), player (copy), v6 (ref), v7 (ref), list (copy), goalFor (copy), list_1 (copy), list_2 (copy), v9 (ref), applyEffect (copy), list_3 (copy), lookup (copy)

            v4 = _G.ViewingCameras == true
            v5 = player:GetAttribute("Spectating") == true
            local Settings = _G.Settings
            v6 = not (Settings and Settings.ShowCharacter == false)
            v7 = not (Settings and Settings.ShowLayeredClothing == false)

            for index = #list, 1, -1 do
                local key = list[index]

                if key.Parent then
                    local localTransparencyModifier = goalFor(key)

                    if
                        localTransparencyModifier ~= nil
                        and key.LocalTransparencyModifier ~= localTransparencyModifier
                    then
                        key.LocalTransparencyModifier = localTransparencyModifier
                    end
                else
                    list_1[key] = nil
                    table.remove(list, index)
                end
            end

            for index = #list_2, 1, -1 do
                local key = list_2[index]

                if key.Parent and v9 and key:IsDescendantOf(v9) then
                    applyEffect(key)
                else
                    list_3[key] = nil
                    lookup[key] = nil
                    table.remove(list_2, index)
                end
            end
        end
    )
    script.AttributeChanged:Connect(function() -- line: 268
        -- upvalues: readAttributes (copy), v9 (ref), rebuild (copy)

        readAttributes()

        if v9 and v9.Parent then
            rebuild(v9)
        end
    end)
end

return t1
