-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local ReplicatedValues = ReplicatedStorage:WaitForChild("ReplicatedValues")
local SetOwnedGamepasses = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild(
    "SetOwnedGamepasses"
)
local instance

repeat
    task.wait()
    local Map = workspace:FindFirstChild("Map")
    instance = Map and Map:FindFirstChild("Van")
until instance

local GamepassPrompts = instance:WaitForChild("CoreElements"):WaitForChild("GamepassPrompts")
local GamepassRack = instance:WaitForChild("Misc"):FindFirstChild("GamepassRack")
local dictionary = {
    Headcam = { "HeadCam", "Headcam" },
    NightVision = { "NightVision" },
    ExtraItem = { "Toolbelt", "ExtraItem" },
    DoubleStamina = { "2xStamina", "DoubleStamina" },
    PocketCrucifix = { "PocketCrucifix" },
    SanityRefill = { "SanitySoda", "SanityRefill" }
}
local dictionary_1 = { NightVision = true, ExtraItem = true, DoubleStamina = true }
local dictionary_2 = {
    [17538744] = "NightVision",
    [16340282] = "ExtraItem",
    [954455258] = "DoubleStamina",
    [73215567] = "Headcam",
    [17538740] = "PocketCrucifix"
}
local array = { "Headcam", "PocketCrucifix" }
local dictionary_3 = { NightVision = false, ExtraItem = false, DoubleStamina = false }
local v1 = false
local v2 = false
local v3 = false
local v4 = false
local lookup = {}
local lookup_1 = {}

local function resolveInstance(instance: userdata, t1: {[any]: any}) -- line: 73
    for _, val in t1 do
        local firstChild = instance:FindFirstChild(val)

        if firstChild then
            return firstChild
        end
    end

    return nil
end

local function findProximityPrompt(instance: userdata) -- line: 83
    local ProximityPrompt = instance:FindFirstChild("ProximityPrompt", true)

    if ProximityPrompt and ProximityPrompt:IsA("ProximityPrompt") then
        return ProximityPrompt
    end

    return nil
end

local function setPromptVisible(u1: userdata, Enabled: boolean) -- line: 91
    -- upvalues: findProximityPrompt (copy)

    local v5 = findProximityPrompt(u1)

    if v5 then
        v5.Enabled = Enabled
    end
end

local function setPartLocallyHidden(u2: userdata, b1: boolean) -- line: 98
    -- upvalues: lookup (copy)

    if b1 then
        if lookup[u2] == nil then
            lookup[u2] = u2.LocalTransparencyModifier
        end

        u2.LocalTransparencyModifier = 1

        return
    end

    local localTransparencyModifier = lookup[u2]

    if localTransparencyModifier ~= nil then
        u2.LocalTransparencyModifier = localTransparencyModifier
        lookup[u2] = nil
    else
        u2.LocalTransparencyModifier = 0
    end
end

local function setInstanceLocallyHidden(instance: userdata, b2: boolean) -- line: 115
    -- upvalues: lookup (copy), setPartLocallyHidden (copy)

    if instance:IsA("BasePart") then
        setPartLocallyHidden(instance, b2)
    end

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("BasePart") then
            setPartLocallyHidden(descendant, b2)
        end
    end
end

local function getDisplayInstances(s1: string) -- line: 127
    -- upvalues: dictionary (copy), GamepassPrompts (copy), GamepassRack (copy), resolveInstance (copy)

    local v6 = dictionary[s1]

    if not v6 then
        return {}
    end

    local list = {}
    local v7 = resolveInstance(GamepassPrompts, v6)

    if v7 then
        table.insert(list, v7)
    end

    if GamepassRack then
        local v8 = resolveInstance(GamepassRack, v6)

        if v8 then
            table.insert(list, v8)
        end
    end

    return list
end

local function characterHasHeadCamEquipped() -- line: 147
    -- upvalues: LocalPlayer (copy)

    local Character = LocalPlayer.Character

    if not Character then
        return false
    end

    return Character:FindFirstChild("HeadCam", true) ~= nil
end

local function isRoundEquippedDisplay(s2: string) -- line: 155
    -- upvalues: LocalPlayer (copy), v3 (ref), v4 (ref), characterHasHeadCamEquipped (copy)

    if s2 == "Headcam" then
        return (characterHasHeadCamEquipped())
    end

    return s2 == "PocketCrucifix" and (v3 or v4)
end

local function hookDisplayDescendants(u3: userdata, s3: string) -- line: 165
    -- upvalues: lookup_1 (copy), LocalPlayer (copy), v3 (ref), v4 (ref), lookup (copy)

    if lookup_1[u3] then
        return
    end

    lookup_1[u3] = true
    u3.DescendantAdded:Connect(function(descendant: Instance) -- line: 171
        -- upvalues: s3 (copy), LocalPlayer (copy), v3 (ref), v4 (ref), lookup (copy)

        if descendant:IsA("BasePart") then
            local v9

            if s3 == "Headcam" then
                local Character = LocalPlayer.Character
                v9 = if Character then Character:FindFirstChild("HeadCam", true) ~= nil else false
            else
                v9 = s3 == "PocketCrucifix" and (v3 or v4)
            end

            if v9 then
                if lookup[descendant] == nil then
                    lookup[descendant] = descendant.LocalTransparencyModifier
                end

                descendant.LocalTransparencyModifier = 1
            end
        end
    end)
end

local function applyEquipDisplayVisibility(s4: string) -- line: 178
    -- upvalues: ReplicatedValues (copy), LocalPlayer (copy), v3 (ref), v4 (ref), getDisplayInstances (copy), lookup_1 (copy), lookup (copy), setInstanceLocallyHidden (copy), isRoundEquippedDisplay (copy), hookDisplayDescendants (copy)

    if not ReplicatedValues.PayToWinEnabled.Value then
        return
    end

    local v10 = isRoundEquippedDisplay(s4)

    for _, val in getDisplayInstances(s4) do
        hookDisplayDescendants(val, s4)
        setInstanceLocallyHidden(val, v10)
    end
end

local function applyAllEquipDisplayVisibility() -- line: 190
    -- upvalues: array (copy), applyEquipDisplayVisibility (copy)

    for _, val in array do
        applyEquipDisplayVisibility(val)
    end
end

local function applyOwnedPromptVisibility(s5: string) -- line: 196
    -- upvalues: dictionary_1 (copy), dictionary (copy), GamepassPrompts (copy), dictionary_3 (copy), setPromptVisible (copy), resolveInstance (copy)

    if not dictionary_1[s5] then
        return
    end

    local v11 = dictionary[s5]

    if not v11 then
        return
    end

    local v12 = resolveInstance(GamepassPrompts, v11)

    if not v12 then
        return
    end

    setPromptVisible(v12, not (dictionary_3[s5] == true))
end

local function applyAllOwnedPromptVisibility() -- line: 215
    -- upvalues: dictionary_1 (copy), dictionary (copy), GamepassPrompts (copy), dictionary_3 (copy), applyOwnedPromptVisibility (copy)

    for key in dictionary_1 do
        applyOwnedPromptVisibility(key)
    end
end

local function printHeadcamDebug(_: string, _: userdata?) -- line: 221
end

local function isHeadcamPrompt(u4: userdata) -- line: 236
    -- upvalues: GamepassPrompts (copy), dictionary (copy), resolveInstance (copy)

    local v13 = resolveInstance(GamepassPrompts, dictionary.Headcam)

    if not v13 then
        return false
    end

    return u4:IsDescendantOf(v13)
end

local function applyHeadcamPromptState() -- line: 244
    -- upvalues: ReplicatedValues (copy), GamepassPrompts (copy), dictionary (copy), LocalPlayer (copy), v1 (ref), applyEquipDisplayVisibility (copy), characterHasHeadCamEquipped (copy), findProximityPrompt (copy), resolveInstance (copy)

    if not ReplicatedValues.PayToWinEnabled.Value then
        return
    end

    local v14 = resolveInstance(GamepassPrompts, dictionary.Headcam)

    if not v14 then
        return
    end

    local v15 = findProximityPrompt(v14)

    if not v15 then
        return
    end

    if characterHasHeadCamEquipped() then
        v15.Enabled = false
    elseif v1 then
        v15.Enabled = true
        v15.ActionText = "Equip Headcam"
    else
        v15.Enabled = true
        v15.ActionText = "Purchase Head Camera Gamepass"
    end

    applyEquipDisplayVisibility("Headcam")
end

local function applyPocketCrucifixPromptState() -- line: 272
    -- upvalues: ReplicatedValues (copy), GamepassPrompts (copy), dictionary (copy), v3 (ref), v4 (ref), v2 (ref), applyEquipDisplayVisibility (copy), findProximityPrompt (copy), resolveInstance (copy)

    if not ReplicatedValues.PayToWinEnabled.Value then
        return
    end

    local v16 = resolveInstance(GamepassPrompts, dictionary.PocketCrucifix)

    if not v16 then
        return
    end

    local v17 = findProximityPrompt(v16)

    if not v17 then
        return
    end

    if v3 or v4 then
        v17.Enabled = false
    elseif v2 then
        v17.Enabled = true
        v17.ActionText = "Equip Pocket Crucifix"
    else
        v17.Enabled = true
        v17.ActionText = "Purchase Pocket Crucifix Gamepass"
    end

    applyEquipDisplayVisibility("PocketCrucifix")
end

local function setOwned(s6: string, b3: boolean) -- line: 300
    -- upvalues: dictionary_1 (copy), dictionary_3 (copy), dictionary (copy), GamepassPrompts (copy), setPromptVisible (copy), resolveInstance (copy)

    if not dictionary_1[s6] then
        return
    end

    dictionary_3[s6] = b3

    if not dictionary_1[s6] then
        return
    end

    local v18 = dictionary[s6]

    if not v18 then
        return
    end

    local v19 = resolveInstance(GamepassPrompts, v18)

    if not v19 then
        return
    end

    setPromptVisible(v19, not (dictionary_3[s6] == true))
end

local function syncOwnedFromPlayerBool(s7: string, u5: userdata) -- line: 308
    -- upvalues: dictionary_1 (copy), dictionary_3 (copy), dictionary (copy), GamepassPrompts (copy), setOwned (copy)

    setOwned(s7, u5.Value)
    u5.Changed:Connect(function() -- line: 310
        -- upvalues: s7 (copy), u5 (copy), dictionary_1 (copy), dictionary_3 (copy), dictionary (copy), GamepassPrompts (copy)

        local Value = u5.Value

        if not dictionary_1[s7] then
            return
        end

        dictionary_3[s7] = Value

        if not dictionary_1[s7] then
            return
        end

        local v20 = dictionary[s7]

        if not v20 then
            return
        end

        local v21 = false
        local instance

        for _, val in v20 do
            local firstChild = GamepassPrompts:FindFirstChild(val)

            if firstChild then
                instance = firstChild
                v21 = true
                break
            end
        end

        if not v21 then
            instance = nil
        end

        if not instance then
            return
        end

        v20 = dictionary_3[s7] == true
        local ProximityPrompt = instance:FindFirstChild("ProximityPrompt", true)
        local choice = if ProximityPrompt and ProximityPrompt:IsA("ProximityPrompt") then ProximityPrompt else nil

        if choice then
            choice.Enabled = not v20
        end
    end)
end

local dictionary_4 = {
    NightVision = "NightVision",
    ExtraItem = "ExtraItem",
    DoubleStamina = "DoubleStamina"
}

local function hookPlayerOwnershipFlags() -- line: 315
    -- upvalues: dictionary_4 (copy), LocalPlayer (copy), dictionary_1 (copy), dictionary_3 (copy), dictionary (copy), GamepassPrompts (copy), syncOwnedFromPlayerBool (copy)

    for key, val in dictionary_4 do
        local instance = LocalPlayer:WaitForChild(val, 60)

        if instance and instance:IsA("BoolValue") then
            syncOwnedFromPlayerBool(key, instance)
        end
    end
end

local function hookPromptWhenAdded(u6: userdata) -- line: 324
    -- upvalues: dictionary_1 (copy), dictionary (copy), GamepassPrompts (copy), dictionary_3 (copy), applyAllOwnedPromptVisibility (copy), findProximityPrompt (copy)

    u6.DescendantAdded:Connect(function(descendant: Instance) -- line: 325
        -- upvalues: dictionary_1 (copy), dictionary (copy), GamepassPrompts (copy), dictionary_3 (copy)

        if descendant:IsA("ProximityPrompt") and descendant.Name == "ProximityPrompt" then
            local instance

            for key in dictionary_1 do
                if dictionary_1[key] then
                    local v22 = dictionary[key]

                    if v22 then
                        local v23 = false

                        for _, val in v22 do
                            local firstChild = GamepassPrompts:FindFirstChild(val)

                            if firstChild then
                                instance = firstChild
                                v23 = true
                                break
                            end
                        end

                        if not v23 then
                            instance = nil
                        end

                        if instance then
                            local matches = dictionary_3[key] == true
                            local ProximityPrompt = instance:FindFirstChild("ProximityPrompt", true)
                            local choice = if ProximityPrompt and ProximityPrompt:IsA(
                                "ProximityPrompt"
                            ) then ProximityPrompt else nil

                            if choice then
                                choice.Enabled = not matches
                            end
                        end
                    end
                end
            end
        end
    end)

    if findProximityPrompt(u6) then
        applyAllOwnedPromptVisibility()
    end
end

local function hookHeadcamPromptWhenAdded(u7: userdata) -- line: 337
    -- upvalues: applyHeadcamPromptState (copy), findProximityPrompt (copy)

    local function bindPromptDebug(u8: userdata) -- line: 338
        if u8:GetAttribute("HeadcamDebugHooked") then
            return
        end

        u8:SetAttribute("HeadcamDebugHooked", true)
        u8.PromptShown:Connect(function() -- line: 344
            -- upvalues: u8 (copy)

        end)
    end

    u7.DescendantAdded:Connect(function(descendant: Instance) -- line: 349
        -- upvalues: applyHeadcamPromptState (copy), bindPromptDebug (copy)

        if descendant:IsA("ProximityPrompt") and descendant.Name == "ProximityPrompt" then
            bindPromptDebug(descendant)
            applyHeadcamPromptState()
        end
    end)
    local v24 = findProximityPrompt(u7)

    if v24 then
        bindPromptDebug(v24)
        applyHeadcamPromptState()
    end
end

local function hookHeadcamPromptInstance() -- line: 363
    -- upvalues: GamepassPrompts (copy), dictionary (copy), hookHeadcamPromptWhenAdded (copy), resolveInstance (copy)

    local v25 = resolveInstance(GamepassPrompts, dictionary.Headcam)

    if v25 then
        hookHeadcamPromptWhenAdded(v25)
    end

    GamepassPrompts.ChildAdded:Connect(function(child: Instance) -- line: 369
        -- upvalues: dictionary (copy), hookHeadcamPromptWhenAdded (copy)

        if table.find(dictionary.Headcam, child.Name) then
            hookHeadcamPromptWhenAdded(child)
        end
    end)
end

local function hookPocketCrucifixPromptWhenAdded(u9: userdata) -- line: 376
    -- upvalues: applyPocketCrucifixPromptState (copy), findProximityPrompt (copy)

    u9.DescendantAdded:Connect(function(descendant: Instance) -- line: 377
        -- upvalues: applyPocketCrucifixPromptState (copy)

        if descendant:IsA("ProximityPrompt") and descendant.Name == "ProximityPrompt" then
            applyPocketCrucifixPromptState()
        end
    end)

    if findProximityPrompt(u9) then
        applyPocketCrucifixPromptState()
    end
end

local function hookPocketCrucifixPromptInstance() -- line: 388
    -- upvalues: GamepassPrompts (copy), dictionary (copy), applyPocketCrucifixPromptState (copy), hookPocketCrucifixPromptWhenAdded (copy), resolveInstance (copy)

    local v26 = resolveInstance(GamepassPrompts, dictionary.PocketCrucifix)

    if v26 then
        hookPocketCrucifixPromptWhenAdded(v26)
    end

    GamepassPrompts.ChildAdded:Connect(function(child: Instance) -- line: 394
        -- upvalues: dictionary (copy), applyPocketCrucifixPromptState (copy)

        if table.find(dictionary.PocketCrucifix, child.Name) then
            child.DescendantAdded:Connect(function(descendant: Instance) -- line: 377
                -- upvalues: applyPocketCrucifixPromptState (copy)

                if descendant:IsA("ProximityPrompt") and descendant.Name == "ProximityPrompt" then
                    applyPocketCrucifixPromptState()
                end
            end)
            local ProximityPrompt = child:FindFirstChild("ProximityPrompt", true)

            if if ProximityPrompt and ProximityPrompt:IsA("ProximityPrompt") then ProximityPrompt else nil then
                applyPocketCrucifixPromptState()
            end
        end
    end)
end

local function hookHeadcamCharacterTracking() -- line: 401
    -- upvalues: applyHeadcamPromptState (copy), LocalPlayer (copy), applyEquipDisplayVisibility (copy)

    local function bindCharacter(u10: userdata) -- line: 402
        -- upvalues: applyHeadcamPromptState (copy)

        applyHeadcamPromptState()
        u10.DescendantAdded:Connect(function(descendant: Instance) -- line: 406
            -- upvalues: applyHeadcamPromptState (copy)

            if descendant.Name == "HeadCam" then
                applyHeadcamPromptState()
            end
        end)
        u10.DescendantRemoving:Connect(function(descendant: Instance) -- line: 412
            -- upvalues: applyHeadcamPromptState (copy)

            if descendant.Name == "HeadCam" then
                applyHeadcamPromptState()
            end
        end)
    end

    if LocalPlayer.Character then
        bindCharacter(LocalPlayer.Character)
    end

    LocalPlayer.CharacterAdded:Connect(bindCharacter)
    LocalPlayer.CharacterRemoving:Connect(function() -- line: 424
        -- upvalues: applyEquipDisplayVisibility (copy)

        applyEquipDisplayVisibility("Headcam")
    end)
end

local function hookPocketCrucifixFlags() -- line: 429
    -- upvalues: LocalPlayer (copy), v3 (ref), applyPocketCrucifixPromptState (copy), v2 (ref), v4 (ref)

    task.spawn(function() -- line: 430
        -- upvalues: LocalPlayer (copy), v3 (ref), applyPocketCrucifixPromptState (copy), v2 (ref), v4 (ref)

        local PocketCrucifix = LocalPlayer:WaitForChild("PocketCrucifix", 60)
        local PocketCrucifixOwned = LocalPlayer:WaitForChild("PocketCrucifixOwned", 60)
        local PocketCrucifixClaimedThisRound = LocalPlayer:WaitForChild(
            "PocketCrucifixClaimedThisRound",
            60
        )

        if PocketCrucifix and PocketCrucifix:IsA("BoolValue") then
            v3 = PocketCrucifix.Value
            PocketCrucifix.Changed:Connect(function() -- line: 437
                -- upvalues: v3 (ref), PocketCrucifix (copy), applyPocketCrucifixPromptState (copy)

                v3 = PocketCrucifix.Value
                applyPocketCrucifixPromptState()
            end)
        end

        if PocketCrucifixOwned and PocketCrucifixOwned:IsA("BoolValue") then
            v2 = PocketCrucifixOwned.Value
            PocketCrucifixOwned.Changed:Connect(function() -- line: 445
                -- upvalues: v2 (ref), PocketCrucifixOwned (copy), applyPocketCrucifixPromptState (copy)

                v2 = PocketCrucifixOwned.Value
                applyPocketCrucifixPromptState()
            end)
        end

        if PocketCrucifixClaimedThisRound and PocketCrucifixClaimedThisRound:IsA("BoolValue") then
            v4 = PocketCrucifixClaimedThisRound.Value
            PocketCrucifixClaimedThisRound.Changed:Connect(function() -- line: 453
                -- upvalues: v4 (ref), PocketCrucifixClaimedThisRound (copy), applyPocketCrucifixPromptState (copy)

                v4 = PocketCrucifixClaimedThisRound.Value
                applyPocketCrucifixPromptState()
            end)
        end

        applyPocketCrucifixPromptState()
    end)
end

local function hookRoundEquipDisplayInstances() -- line: 463
    -- upvalues: array (copy), getDisplayInstances (copy), lookup_1 (copy), LocalPlayer (copy), v3 (ref), v4 (ref), lookup (copy), dictionary (copy), applyEquipDisplayVisibility (copy), GamepassPrompts (copy), GamepassRack (copy), hookDisplayDescendants (copy)

    for _, val in array do
        for _, val_1 in getDisplayInstances(val) do
            hookDisplayDescendants(val_1, val)
        end
    end

    local function onChildAdded(u11: userdata) -- line: 470
        -- upvalues: array (copy), dictionary (copy), lookup_1 (copy), LocalPlayer (copy), v3 (ref), v4 (ref), lookup (copy), applyEquipDisplayVisibility (copy), hookDisplayDescendants (copy)

        for _, val in array do
            local list = dictionary[val]

            if list and table.find(list, u11.Name) then
                hookDisplayDescendants(u11, val)
                applyEquipDisplayVisibility(val)

                return
            end
        end
    end

    GamepassPrompts.ChildAdded:Connect(onChildAdded)

    if GamepassRack then
        GamepassRack.ChildAdded:Connect(onChildAdded)
    end
end

local function hookHeadcamOwnershipFlag() -- line: 487
    -- upvalues: LocalPlayer (copy), v1 (ref), applyHeadcamPromptState (copy)

    task.spawn(function() -- line: 488
        -- upvalues: LocalPlayer (copy), v1 (ref), applyHeadcamPromptState (copy)

        local HeadCam = LocalPlayer:WaitForChild("HeadCam", 60)

        if not HeadCam or not HeadCam:IsA("BoolValue") then
            return
        end

        v1 = HeadCam.Value
        HeadCam.Changed:Connect(function() -- line: 495
            -- upvalues: v1 (ref), HeadCam (copy), applyHeadcamPromptState (copy)

            v1 = HeadCam.Value
            applyHeadcamPromptState()
        end)
        applyHeadcamPromptState()
    end)
end

local function hookGamepassPromptInstances() -- line: 503
    -- upvalues: dictionary (copy), dictionary_1 (copy), GamepassPrompts (copy), dictionary_3 (copy), hookPromptWhenAdded (copy), findProximityPrompt (copy), resolveInstance (copy)

    for key, val in dictionary do
        if dictionary_1[key] then
            local v27 = resolveInstance(GamepassPrompts, val)

            if v27 then
                hookPromptWhenAdded(v27)
            end
        end
    end

    GamepassPrompts.ChildAdded:Connect(function(child: Instance) -- line: 514
        -- upvalues: dictionary (copy), dictionary_1 (copy), GamepassPrompts (copy), dictionary_3 (copy), hookPromptWhenAdded (copy), findProximityPrompt (copy), resolveInstance (copy)

        for key, val in dictionary do
            if dictionary_1[key] and table.find(val, child.Name) then
                hookPromptWhenAdded(child)

                if not dictionary_1[key] then
                    return
                end

                local v28 = dictionary[key]

                if not v28 then
                    return
                end

                local v29 = resolveInstance(GamepassPrompts, v28)

                if not v29 then
                    return
                end

                v28 = dictionary_3[key] == true
                local v30 = findProximityPrompt(v29)

                if not v30 then
                    break
                end

                v30.Enabled = not v28

                return
            end
        end
    end)
end

local function hideVanGamepassDisplays() -- line: 528
    -- upvalues: array (copy), getDisplayInstances (copy), setInstanceLocallyHidden (copy), dictionary (copy), GamepassPrompts (copy), GamepassRack (copy), resolveInstance (copy)

    for _, val in array do
        for _, val in getDisplayInstances(val) do
            setInstanceLocallyHidden(val, false)
        end
    end

    for _, val in dictionary do
        local v31 = resolveInstance(GamepassPrompts, val)

        if v31 then
            v31.Parent = nil
        end

        if GamepassRack then
            local v32 = resolveInstance(GamepassRack, val)

            if v32 then
                v32.Parent = nil
            end
        end
    end
end

local function updateFromServerDict(t2: {[any]: any}) -- line: 549
    -- upvalues: dictionary_1 (copy), dictionary_3 (copy), dictionary (copy), GamepassPrompts (copy), v1 (ref), v2 (ref), setOwned (copy)

    setOwned("NightVision", t2.NightVision == true)
    setOwned("ExtraItem", t2.ExtraItem == true)
    setOwned("DoubleStamina", t2.DoubleStamina == true)
    v1 = t2.Headcam == true
    v2 = t2.PocketCrucifix == true
end

local function updateGamepassVisibility(t3: {[any]: any}?) -- line: 557
    -- upvalues: dictionary_1 (copy), dictionary_3 (copy), dictionary (copy), GamepassPrompts (copy), v1 (ref), v2 (ref), ReplicatedValues (copy), hideVanGamepassDisplays (copy), applyHeadcamPromptState (copy), applyPocketCrucifixPromptState (copy), array (copy), applyEquipDisplayVisibility (copy), setOwned (copy), applyAllOwnedPromptVisibility (copy), applyAllEquipDisplayVisibility (copy)

    if t3 then
        setOwned("NightVision", t3.NightVision == true)
        setOwned("ExtraItem", t3.ExtraItem == true)
        setOwned("DoubleStamina", t3.DoubleStamina == true)
        v1 = t3.Headcam == true
        v2 = t3.PocketCrucifix == true
    end

    if not ReplicatedValues.PayToWinEnabled.Value then
        hideVanGamepassDisplays()
    else
        applyAllOwnedPromptVisibility()
        applyHeadcamPromptState()
        applyPocketCrucifixPromptState()
        applyAllEquipDisplayVisibility()
    end
end

MarketplaceService.PromptGamePassPurchaseFinished:Connect(
    function(player: Instance, gamePassId, wasPurchased: boolean) -- line: 572
        -- upvalues: LocalPlayer (copy), dictionary_2 (copy), v1 (ref), applyHeadcamPromptState (copy), v2 (ref), applyPocketCrucifixPromptState (copy), dictionary_1 (copy), dictionary_3 (copy), dictionary (copy), GamepassPrompts (copy), setPromptVisible (copy), resolveInstance (copy)

        if player ~= LocalPlayer or not wasPurchased then
            return
        end

        local key = dictionary_2[gamePassId]

        if key == "Headcam" then
            v1 = true
            applyHeadcamPromptState()
        elseif key == "PocketCrucifix" then
            v2 = true
            applyPocketCrucifixPromptState()
        elseif key then
            if not dictionary_1[key] then
                return
            end

            dictionary_3[key] = true

            if not dictionary_1[key] then
                return
            end

            local v33 = dictionary[key]

            if not v33 then
                return
            end

            local v34 = resolveInstance(GamepassPrompts, v33)

            if not v34 then
                return
            end

            setPromptVisible(v34, not (dictionary_3[key] == true))
        end
    end
)
ProximityPromptService.PromptTriggerEnded:Connect(
    function(prompt: ProximityPrompt, playerWhoTriggered: Player) -- line: 592
        -- upvalues: LocalPlayer (copy), GamepassPrompts (copy), dictionary (copy), isHeadcamPrompt (copy)

        if playerWhoTriggered ~= LocalPlayer or not isHeadcamPrompt(prompt) then
            return
        end
    end
)
SetOwnedGamepasses.OnClientEvent:Connect(updateGamepassVisibility)
ReplicatedValues.PayToWinEnabled.Changed:Connect(function() -- line: 600
    -- upvalues: ReplicatedValues (copy), hideVanGamepassDisplays (copy), dictionary_1 (copy), dictionary (copy), GamepassPrompts (copy), dictionary_3 (copy), applyHeadcamPromptState (copy), applyPocketCrucifixPromptState (copy), array (copy), applyEquipDisplayVisibility (copy), applyAllOwnedPromptVisibility (copy), applyAllEquipDisplayVisibility (copy)

    if not ReplicatedValues.PayToWinEnabled.Value then
        hideVanGamepassDisplays()
    else
        applyAllOwnedPromptVisibility()
        applyHeadcamPromptState()
        applyPocketCrucifixPromptState()
        applyAllEquipDisplayVisibility()
    end
end)
task.spawn(hookPlayerOwnershipFlags)
hookHeadcamOwnershipFlag()
hookPocketCrucifixFlags()
hookHeadcamCharacterTracking()
hookHeadcamPromptInstance()
hookPocketCrucifixPromptInstance()
hookRoundEquipDisplayInstances()
hookGamepassPromptInstances()

if not ReplicatedValues.PayToWinEnabled.Value then
    hideVanGamepassDisplays()
else
    applyAllOwnedPromptVisibility()
    applyHeadcamPromptState()
    applyPocketCrucifixPromptState()
    applyAllEquipDisplayVisibility()
end
