-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FreeMouse = require(ReplicatedStorage:WaitForChild("Client"):WaitForChild("FreeMouse"))
local UserInputService = game:GetService("UserInputService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local IsBloodMoon = ReplicatedStorage.ReplicatedValues.IsBloodMoon
local IsInsanity = ReplicatedStorage.ReplicatedValues.isInsanity
local LightingManager = require(ReplicatedStorage.ReplicatedModules.LightingManager)
local total = 100
local LocalPlayer = Players.LocalPlayer

local function GlitchReduced() -- line: 16
    local Settings = _G.Settings

    return Settings ~= nil and (Settings.EpilepsyMode == true or Settings.NightVisionGlitch == "Reduced")
end

local v1 = false
local v2 = true
local v3 = false
local v4 = false
local v5 = false
local TouchEnabled = UserInputService.TouchEnabled
local GamepadEnabled = UserInputService.GamepadEnabled
local v6 = false
local Noise = script.Noise
local count = 0
local v7 = true

function MobileCheck() -- line: 36
    -- upvalues: v3 (ref), LocalPlayer (copy), v5 (ref), v2 (ref)

    if v3 then
        local Success, Result = pcall(function() -- line: 38
            -- upvalues: LocalPlayer (copy), v5 (ref), v2 (ref)

            local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

            if not PlayerGui then
                warn("PlayerGui not found")

                return
            end

            local MobileUI = PlayerGui:WaitForChild("MobileUI")

            if not MobileUI then
                warn("MobileUI not found")

                return
            end

            local NightVisionButton = MobileUI:WaitForChild("NightVisionButton")

            if not NightVisionButton then
                warn("NightVisionButton not found")
            else
                NightVisionButton.Visible = true
                NightVisionButton.Activated:Connect(function() -- line: 59
                    -- upvalues: v5 (ref), v2 (ref)

                    if v5 then
                        return
                    end

                    v2 = false
                    ToggleNightVision()
                    task.wait(0.25)
                    v2 = true
                end)
            end
        end)

        if not Success then
            warn("Failed to setup mobile night vision button:", Result)
        end
    end
end

function updateBatteryVisibility() -- line: 74
    -- upvalues: LocalPlayer (copy), v7 (ref), count (ref), v3 (ref), total (ref), v4 (ref), TweenService (copy)

    if not LocalPlayer or not LocalPlayer:FindFirstChild("PlayerGui") then
        return
    end

    local Success, Result = pcall(function() -- line: 79
        -- upvalues: LocalPlayer (copy), v7 (ref), count (ref), v3 (ref), total (ref), v4 (ref), TweenService (copy)

        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 5)

        if not PlayerGui then
            return
        end

        local NVGBattery = PlayerGui:WaitForChild("NVGBattery", 5)

        if not NVGBattery then
            return
        end

        local Main = NVGBattery:WaitForChild("Main", 5)

        if not Main then
            return
        end

        local Set = Main:WaitForChild("Set", 5)

        if not Set then
            return
        end

        local Charge = Set:WaitForChild("Charge", 5)

        if not Charge then
            warn("Charge element not found in Set")

            return
        end

        Main.ImageTransparency = 0
        Charge.ImageTransparency = 0
        v7 = true
        count = 0
        task.spawn(function() -- line: 106
            -- upvalues: v3 (ref), total (ref), v4 (ref), count (ref), v7 (ref), Main (copy), Charge (copy), TweenService (copy)

            while v3 do
                if total >= 100 and not v4 then
                    count += 1

                    if count >= 2 and v7 and Main and Charge then
                        v7 = false

                        if Main and Charge then
                            TweenService:Create(Main, TweenInfo.new(0.5), { ImageTransparency = 1 }):Play()
                            TweenService:Create(
                                Charge,
                                TweenInfo.new(0.5),
                                { ImageTransparency = 1 }
                            ):Play()
                        end
                    end
                else
                    if count > 0 then
                    end

                    count = 0

                    if not v7 and Main and Charge then
                        v7 = true

                        if Main and Charge then
                            TweenService:Create(Main, TweenInfo.new(0.5), { ImageTransparency = 0 }):Play()
                            TweenService:Create(
                                Charge,
                                TweenInfo.new(0.5),
                                { ImageTransparency = 0 }
                            ):Play()
                        end
                    end
                end

                task.wait(1)
            end
        end)
    end)

    if not Success then
        warn("Failed to initialize battery visibility:", Result)
        warn("Current state - Owned:", v3, "On:", v4, "Power:", total)
    end
end

function EnableNightVision() -- line: 147
    -- upvalues: IsBloodMoon (copy), v6 (ref), LocalPlayer (copy), ReplicatedStorage (copy), LightingManager (copy), v4 (ref), v7 (ref), count (ref), Noise (copy), TouchEnabled (copy), GamepadEnabled (copy), GlitchReduced (copy)

    if IsBloodMoon.Value then
        v6 = true
        local Glitch = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("BloodMoonEvent"):WaitForChild(
            "Glitch"
        )
        local list = {
            "rbxassetid://17642921302",
            "rbxassetid://17642936117",
            "rbxassetid://17642939057",
            "rbxassetid://17642941294",
            "rbxassetid://17642943213",
            "rbxassetid://17642945109"
        }
        local CreepyStatic = ReplicatedStorage.SFX.CreepyStatic
        Glitch.Visible = true
        local v8 = true
        CreepyStatic:Play()
        coroutine.wrap(function() -- line: 165
            -- upvalues: v8 (ref), Glitch (copy), list (copy), GlitchReduced (copy)

            while v8 do
                if GlitchReduced() then
                    Glitch.Image = "rbxassetid://25143004"
                    task.wait(#list * 0.05)
                    continue
                end

                for _, val in ipairs(list) do
                    Glitch.Image = val
                    task.wait(0.05)
                end
            end
        end)()
        task.delay(3, function() -- line: 184
            -- upvalues: Glitch (copy), v8 (ref)

            Glitch.Visible = false
            v8 = false
            ForceDisable()
        end)

        return
    end

    LightingManager.applyEffect("NightVision")
    script.ToggleOn:Play()
    v4 = true
    LightingManager.applyNightVisionDepthOfField()
    local NVGBattery = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("NVGBattery")
    NVGBattery.Enabled = true
    local Main = NVGBattery:WaitForChild("Main")
    local Charge = Main:WaitForChild("Set"):WaitForChild("Charge")
    Main.ImageTransparency = 0
    Charge.ImageTransparency = 0
    v7 = true
    count = 0
    local list = {
        "rbxassetid://108344280940304",
        "rbxassetid://88117855408598",
        "rbxassetid://108488150539653"
    }
    Noise.Parent = LocalPlayer.PlayerGui

    if not (TouchEnabled or GamepadEnabled) then
        coroutine.wrap(function() -- line: 214
            -- upvalues: v4 (ref), list (copy), Noise (copy), GlitchReduced (copy)

            while v4 do
                for _, val in ipairs(list) do
                    Noise.img.Image = val
                    task.wait(if GlitchReduced() then 0.2 else 0.01)
                end
            end
        end)()
    end
end

function DisableNightVision() -- line: 226
    -- upvalues: v4 (ref), v1 (ref), LightingManager (copy), Noise (copy)

    v4 = false
    v1 = false

    if disruptionState then
        DisruptionStop()
    end

    LightingManager.removeNightVisionDepthOfField(function() -- line: 235
        -- upvalues: v4 (ref)

        return v4
    end)
    script.ToggleOff:Play()
    Noise.Parent = script
    LightingManager.removeEffect()
end

function ToggleNightVision() -- line: 244
    -- upvalues: ReplicatedStorage (copy), v6 (ref), v1 (ref), total (ref)

    if not ReplicatedStorage.ReplicatedValues.EnvironmentLoaded.Value then
        print("NV: Environment not ready!")

        return
    end

    if
        ReplicatedStorage.ActiveChallenges:FindFirstChild("noLights")
        or not ReplicatedStorage.ReplicatedValues.PayToWinEnabled.Value
        or _G.ViewingCameras == true
        or _G.NightVisionDisabled == true
    then
        return
    end

    if v6 == false then
        if v1 then
            DisableNightVision()
            v1 = false
        else
            if total < 10 then
                return
            end

            v1 = true
            EnableNightVision()
        end
    end
end

function CheckOwned() -- line: 264
    -- upvalues: v3 (ref), LocalPlayer (copy), v4 (ref), total (ref), IsInsanity (copy)

    if v3 then
        return
    end

    local Success, Result = pcall(function() -- line: 269
        -- upvalues: LocalPlayer (copy)

        return LocalPlayer:WaitForChild("NightVision", 5).Value
    end)

    if not Success then
        return
    end

    if Result == true then
        v3 = true
    end

    if v3 then
        print("[Night Vision]: Night Vision Owned")
        pcall(function() -- line: 286
            -- upvalues: v3 (ref), LocalPlayer (copy), v4 (ref), total (ref), IsInsanity (copy)

            MobileCheck()
            updateBatteryVisibility()
            task.spawn(function() -- line: 290
                -- upvalues: v3 (ref), LocalPlayer (copy), v4 (ref), total (ref), IsInsanity (copy)

                while v3 do
                    local Success, Result = pcall(function() -- line: 292
                        -- upvalues: LocalPlayer (copy), v4 (ref), total (ref), IsInsanity (copy)

                        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 5)

                        if not PlayerGui then
                            return
                        end

                        local NVGBattery = PlayerGui:WaitForChild("NVGBattery", 5)

                        if not NVGBattery then
                            return
                        end

                        local Main = NVGBattery:WaitForChild("Main", 5)

                        if not Main then
                            return
                        end

                        local Set = Main:WaitForChild("Set", 5)

                        if not Set then
                            return
                        end

                        local Charge = Set:WaitForChild("Charge", 5)

                        if not Charge then
                            return
                        end

                        if v4 then
                            if total <= 0 then
                                total = 0
                                DisableNightVision()
                            else
                                local product = 0.25

                                if IsInsanity and IsInsanity.Value then
                                    product *= 8
                                end

                                total -= product

                                if disruptionState then
                                    total -= 12
                                end
                            end
                        elseif not v4 then
                            if total >= 100 then
                                total = 100
                            else
                                local quotient = 3

                                if IsInsanity and IsInsanity.Value then
                                    quotient /= 4
                                end

                                total += quotient
                            end
                        end

                        Charge.Size = UDim2.new(math.clamp(total / 100, 0, 1), 0, 1, 0)

                        if total < 60 then
                            Charge.ImageColor3 = Color3.fromRGB(255, 178, 70)
                        end

                        if total < 30 then
                            Charge.ImageColor3 = Color3.fromRGB(141, 42, 42)
                        end

                        if total > 60 then
                            Charge.ImageColor3 = Color3.fromRGB(255, 255, 255)

                            return
                        end
                    end)

                    if not Success then
                        warn("Error updating battery UI:", Result)
                        warn("Current state - Owned:", v3, "On:", v4, "Power:", total)
                    end

                    task.wait(1)
                end
            end)
        end)
    end
end

LocalPlayer:WaitForChild("NightVision").Changed:Connect(CheckOwned)
CheckOwned()

function OnGamepassPurchase(arg1, arg2, arg3) -- line: 368
    -- upvalues: LocalPlayer (copy), FreeMouse (copy)

    if arg1 == LocalPlayer and not _G.ended then
        FreeMouse:RemoveInfluence("PurchasePrompt")
    end

    if arg2 == 17538744 and arg1 == LocalPlayer and arg3 then
        CheckOwned()
    end
end

MarketplaceService.PromptGamePassPurchaseFinished:Connect(OnGamepassPurchase)

function OnInputBegan(arg4, arg5) -- line: 380
    -- upvalues: v3 (ref), v2 (ref), v5 (ref)

    if
        v3
        and not arg5
        and (arg4.KeyCode == Enum.KeyCode.Space or arg4.KeyCode == Enum.KeyCode.DPadLeft)
        and v2
        and not v5
    then
        v2 = false
        ToggleNightVision()
        task.wait(0.25)
        v2 = true
    end
end

UserInputService.InputBegan:Connect(OnInputBegan)
local NVGStatic = script.NVGStatic

function ForceDisable() -- line: 395
    -- upvalues: v4 (ref), v1 (ref), NVGStatic (copy), LightingManager (copy)

    if v4 then
        DisruptionStop()
        v1 = false
        DisableNightVision()

        if NVGStatic then
            NVGStatic.Parent = script
        end

        if script:FindFirstChild("StaticLoop") then
            script.StaticLoop:Stop()
        end

        if script:FindFirstChild("Beep") then
            script.Beep:Stop()
        end

        LightingManager.forceRemoveNightVisionDepthOfField()
    end
end

ReplicatedStorage.Bindables.ClientDisableNightVision.Event:Connect(ForceDisable)
ReplicatedStorage.Remotes.FreeMouse.OnClientEvent:Connect(function(arguments) -- line: 420
    -- upvalues: FreeMouse (copy)

    FreeMouse:SetInfluence("PurchasePrompt", arguments)
end)
LocalPlayer:WaitForChild("Dead").Changed:Connect(function() -- line: 424
    -- upvalues: LocalPlayer (copy), v5 (ref)

    local Value = LocalPlayer.Dead.Value

    if Value then
        ForceDisable()
    end

    v5 = Value
end)

function DisruptionStart() -- line: 432
    -- upvalues: NVGStatic (copy), LocalPlayer (copy), TweenService (copy), GlitchReduced (copy)

    disruptionState = true
    disruptionTime = os.time()
    NVGStatic.Parent = LocalPlayer.PlayerGui
    NVGStatic.img.ImageTransparency = 1
    script.Beep.TimePosition = 0.35
    script.Beep:Play()
    script.StaticLoop.TimePosition = math.random(1, script.StaticLoop.TimeLength)
    script.StaticLoop.Volume = 0.2
    script.StaticLoop:Play()
    local NVGBattery = LocalPlayer.PlayerGui:FindFirstChild("NVGBattery")

    if NVGBattery and NVGBattery:FindFirstChild("Caution") then
        task.spawn(function() -- line: 448
            -- upvalues: NVGBattery (copy)

            while disruptionState and NVGBattery and NVGBattery:FindFirstChild("Caution") do
                NVGBattery.Caution.Visible = true
                task.wait(0.2)

                if not NVGBattery or not NVGBattery:FindFirstChild("Caution") then
                    break
                end

                NVGBattery.Caution.Visible = false
                task.wait(0.2)
            end

            if NVGBattery and NVGBattery:FindFirstChild("Caution") then
                NVGBattery.Caution.Visible = false
            end
        end)
    end

    task.spawn(function() -- line: 464
        -- upvalues: NVGStatic (copy), LocalPlayer (copy), GlitchReduced (copy)

        while NVGStatic.Parent == LocalPlayer.PlayerGui do
            if GlitchReduced() then
                NVGStatic.img.Position = UDim2.fromScale(0.5, 0.5)
                task.wait(0.25)
            else
                local udim2 = UDim2.fromScale(
                    math.random(-50, 50) / 100,
                    math.random(-50, 50) / 100
                )
                NVGStatic.img.Position = UDim2.fromScale(0.5, 0.5) + udim2
                task.wait()
            end
        end
    end)
    local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    while disruptionState do
        if GlitchReduced() then
            NVGStatic.img.ImageTransparency = 0.8
            task.wait(0.5)
        else
            NVGStatic.img.ImageTransparency = 0.4
            TweenService:Create(
                NVGStatic.img,
                tweenInfo,
                { ImageTransparency = math.random(70, 90) / 100 }
            ):Play()
            task.wait(math.random(100, 300) / 100)
        end
    end
end

function DisruptionStop() -- line: 500
    -- upvalues: TweenService (copy), NVGStatic (copy)

    disruptionState = false
    do
        local track = TweenService:Create(script.StaticLoop, TweenInfo.new(2), { Volume = 0 })
        track:Play()
        track.Completed:Connect(function(playbackState: PlaybackState) -- line: 505
            if playbackState ~= Enum.PlaybackState.Completed then
                return
            end

            script.StaticLoop:Stop()
        end)
    end
    local track = TweenService:Create(NVGStatic.img, TweenInfo.new(2), { ImageTransparency = 1 })
    track:Play()
    track.Completed:Connect(function(playbackState: PlaybackState) -- line: 512
        -- upvalues: NVGStatic (copy)

        if playbackState ~= Enum.PlaybackState.Completed then
            return
        end

        NVGStatic.Parent = script
    end)
end

function IsVisible(part: userdata) -- line: 520
    -- upvalues: LocalPlayer (copy)

    local _, isOnScreen = workspace.Camera:WorldToScreenPoint(part.Position)

    if not isOnScreen then
        return false
    end

    local difference = part.Position - workspace.Camera.CFrame.Position
    local Magnitude = difference.Magnitude

    if Magnitude > 200 then
        return false
    end

    local Unit = difference.Unit
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.FilterDescendantsInstances = { LocalPlayer.Character, workspace.Map.Zones }
    raycastParams.RespectCanCollide = true
    local raycastResult = workspace:Raycast(
        workspace.Camera.CFrame.Position,
        Unit * Magnitude,
        raycastParams
    )

    if
        not raycastResult
        or raycastResult.Instance == part
        or raycastResult.Instance.Parent == part.Parent
    then
        return true
    end

    return false
end

while true do
    local Ghost = workspace:FindFirstChild("Ghost")
    local Character = LocalPlayer.Character

    if Ghost and v4 and Character and Character.PrimaryPart then
        local character = Ghost
        local character_1 = Character
        pcall(function() -- line: 552
            -- upvalues: character (copy), character_1 (copy), ReplicatedStorage (copy)

            if character and character.PrimaryPart and character_1.PrimaryPart then
                local Value = ReplicatedStorage.Disruption.Value
                local Magnitude = (character.PrimaryPart.Position - character_1.PrimaryPart.Position).Magnitude
                local choice = if Magnitude <= 200 and IsVisible(character.PrimaryPart) then 200 else 25

                if
                    (not Value or Magnitude > choice)
                    and (not disruptionState or os.time() - disruptionTime > 5)
                then
                    if disruptionState then
                        task.spawn(DisruptionStop)
                    end
                elseif not disruptionState then
                    task.spawn(DisruptionStart)
                end
            end
        end)
        task.wait(0.1)
    else
        task.wait(0.5)
    end
end
