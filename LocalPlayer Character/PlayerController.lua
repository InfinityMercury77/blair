-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FreeMouse = require(ReplicatedStorage:WaitForChild("Client"):WaitForChild("FreeMouse"))
local TweenService = game:GetService("TweenService")
local StaminaController = ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild(
    "StaminaController",
    15
)
assert(
    StaminaController and StaminaController:IsA("ModuleScript"),
    "PlayerController requires ReplicatedStorage.ReplicatedModules.StaminaController (ModuleScript)"
)
local v1 = require(StaminaController)
local StaminaOverhaul = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("StaminaOverhaul")
)
local GhostVisibility = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("GhostVisibility")
)
local HeartbeatBoost = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("HeartbeatBoost")
)
local PlayerRelayKeys = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("PlayerRelayKeys")
)
local ScreenBlur = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("ScreenBlur")
)
game:GetService("Debris")
local Lighting = game:GetService("Lighting")
local TextChatService = game:GetService("TextChatService")
local CollectionService = game:GetService("CollectionService")
local v2 = false
local total = 0
local total_1 = 0
local minuend = 0
local minuend_1 = 0
local v3 = 0.35
local v4 = 0.22
local count = 0
local remoteEvent = ReplicatedStorage:WaitForChild("Remotes"):FindFirstChild("SprintState") or ReplicatedStorage:WaitForChild(
    "Remotes"
):WaitForChild("SprintState", 60)

if not remoteEvent then
    warn("[PlayerController] SprintState remote was not created by server")
end

local OutofBreath = script:WaitForChild("OutofBreath")
local Parent = script.Parent
local Humanoid = Parent:WaitForChild("Humanoid")
local Animator = Humanoid:WaitForChild("Animator")
local HumanoidRootPart = Parent:WaitForChild("HumanoidRootPart")
Parent:WaitForChild("Head")
local Animations = ReplicatedStorage:WaitForChild("Animations")
local IsTutorial = ReplicatedStorage:WaitForChild("IsTutorial")
local player = Players.LocalPlayer or Players:GetPlayerFromCharacter(Parent)
assert(player, "PlayerController requires a local Player")
local Dead = player:WaitForChild("Dead")
local PlayerGui = player:WaitForChild("PlayerGui")
local PlayerEffects = player:WaitForChild("PlayerEffects")
player:GetMouse()
local DoubleStamina = player:WaitForChild("DoubleStamina")

local function isShoveRagdolled() -- line: 57
    -- upvalues: v2 (ref), player (copy), Parent (copy)

    if v2 or player and player:GetAttribute("IsRagdolled") == true then
        return true
    end

    return Parent:GetAttribute("IsRagdolled") == true
end

local ToolBarGui = PlayerGui:WaitForChild("ToolBarGui")
local KeybindHints = PlayerGui:WaitForChild("KeybindHints")
local Stamina = PlayerGui:WaitForChild("Stamina")
local Radio = PlayerGui:WaitForChild("Radio")
local MobileUI = PlayerGui:WaitForChild("MobileUI")
local v5 = false
local BarRoot = Stamina:WaitForChild("BarRoot")
local Bar = BarRoot:WaitForChild("Bar")
local Stamina_1 = Bar:WaitForChild("Stamina")
local list = { KeybindHints, Radio, Stamina, ToolBarGui }
local CurrentCamera = workspace.CurrentCamera

if _G.IntroCutscene then
    repeat
        task.wait()
    until not _G.IntroCutscene
end

local function MobileCheck() -- line: 92
    -- upvalues: v5 (ref), list (copy), MobileUI (copy), UserInputService (copy), RunService (copy)

    local function ConfirmMobile() -- line: 93
        -- upvalues: v5 (ref), list (copy), MobileUI (copy)

        v5 = true
        table.insert(list, MobileUI)
    end

    if UserInputService.KeyboardEnabled == false and UserInputService.TouchEnabled == true then
        ConfirmMobile()
    elseif RunService:IsStudio() and UserInputService.TouchEnabled == true then
        ConfirmMobile()
    end
end

MobileCheck()

local function HandleCharacterTransparencies() -- line: 107
    -- upvalues: player (copy), Players (copy)

    local function HandleCharacter(instance: userdata, instance_1: userdata) -- line: 108
        -- upvalues: player (copy)

        repeat
            task.wait(0.1)
        until instance_1:IsDescendantOf(workspace)

        print("Respawning Player and seting Transparency of " .. instance_1.Name)
        local Value = player:WaitForChild("Dead").Value
        local Value_1 = instance:WaitForChild("Dead").Value
        local Transparency = if Value then if Value_1 then 0.5 else 0 elseif Value_1 then 1 else 0

        local function HandlePart(part: userdata) -- line: 144
            -- upvalues: Transparency (ref)

            if
                (part:IsA("BasePart") or part:IsA("Decal") or part:IsA("MeshPart"))
                and part.Name ~= "LightPart"
                and part.Name ~= "HumanoidRootPart"
                and not part:FindFirstAncestorOfClass("Tool")
            then
                part.Transparency = Transparency
            end
        end

        for _, descendant in ipairs(instance_1:GetDescendants()) do
            HandlePart(descendant)
        end

        instance_1.ChildAdded:Connect(HandlePart)
    end

    local function HandlePlayer(player: userdata) -- line: 165
        -- upvalues: Players (copy), HandleCharacter (copy)

        repeat
            task.wait(0.1)
        until player:IsDescendantOf(Players)

        local Character = player.Character

        if Character then
            HandleCharacter(player, Character)
        end

        player.CharacterAdded:Connect(function(character: userdata) -- line: 176
            -- upvalues: HandleCharacter (copy), player (copy)

            HandleCharacter(player, character)
        end)
    end

    for _, player in ipairs(Players:GetPlayers()) do
        HandlePlayer(player)
    end

    Players.PlayerAdded:Connect(HandlePlayer)
end

if
    (not _G.Settings or not _G.Settings.SkipCutscenes)
    and not (IsTutorial.Value ~= false or player:GetAttribute("sawMapCutscene") or RunService:IsStudio())
then
    player:SetAttribute("sawMapCutscene", true)
    local LoadingScreen = player.PlayerGui:FindFirstChild("LoadingScreen")

    if LoadingScreen then
        LoadingScreen.Shared.doIntroCutscene:Invoke()
    end
end

local LoadingFinished = ReplicatedStorage.ReplicatedValues:WaitForChild("LoadingFinished")

repeat
    task.wait(0.1)
until LoadingFinished.Value == true

workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
player:SetAttribute("CutsceneActive", false)
player:SetAttribute("CutsceneFinished", true)
TextChatService.ChatInputBarConfiguration.Enabled = true
KeybindHints.Enabled = true
Stamina.Enabled = true
Radio.Enabled = true

local function syncToolBarGuiWithDead() -- line: 219
    -- upvalues: ToolBarGui (copy), Dead (copy)

    ToolBarGui.Enabled = not Dead.Value
end

syncToolBarGuiWithDead()
Dead:GetPropertyChangedSignal("Value"):Connect(syncToolBarGuiWithDead)
local math_abs = math.abs
local math_rad = math.rad
local math_clamp = math.clamp
local _ = math.min
_G.VideoCamera = false
local tbl = {
    Enabled = true,
    WalkingSpeed = 6.5,
    CrouchingSpeed = 3.5,
    BackwardsSpeed = 6,
    SidewaysSpeed = 6,
    DiagonalSpeed = 6,
    RunningSpeed = 13,
    RunningFOV = 95
}
local dictionary = { Allowed = true, ActiviationKey = Enum.KeyCode.Home }
local v6 = 0.2
local factor = v6
local FieldOfView = 85
local cframe = CFrame.new(0, 0.7, 0)
local count_1 = 0
local count_2 = 0
local tbl_1

function WaitForMap() -- line: 258
    repeat
        task.wait()
    until workspace:FindFirstChild("Map"):FindFirstChild("Van"):FindFirstChild("Misc"):FindFirstChild(
        "FloorHitbox"
    )
end

WaitForMap()
local Kit = player:WaitForChild("Kit")
local v7 = v1.new(
    {
        Player = player,
        Kit = Kit,
        DoubleStamina = DoubleStamina,
        StaminaSegment = Stamina_1,
        BarContainer = Bar,
        BarRoot = BarRoot
    }
)
player:SetAttribute(PlayerRelayKeys.IsSprinting, false)
local v8 = false

if remoteEvent then
    remoteEvent:FireServer(false)
end

ReplicatedStorage.Remotes.AskClientStamina.OnClientInvoke = function() -- line: 279
    -- upvalues: v7 (copy)

    return v7:GetPercent()
end

local v9 = false

function ApplyWimp() -- line: 286
    -- upvalues: v9 (ref), tbl (ref)

    if v9 == false then
        v9 = true
        tbl = {
            Enabled = true,
            WalkingSpeed = 7.2,
            CrouchingSpeed = 3.5,
            BackwardsSpeed = 6,
            SidewaysSpeed = 6,
            DiagonalSpeed = 6,
            RunningSpeed = 14.3,
            RunningFOV = 100
        }
    end
end

local v10 = false

function ApplyWhisperwalk() -- line: 304
    -- upvalues: v10 (ref), player (copy), tbl (ref), count_1 (ref), v7 (copy)

    if v10 then
        return
    end

    v10 = true
    local tbl_1
    player:GetAttributeChangedSignal("WhisperwalkCrouch"):Connect(function() -- line: 310
        -- upvalues: player (copy), tbl_1 (ref), tbl (ref), count_1 (ref), v7 (copy)

        if player:GetAttribute("WhisperwalkCrouch") then
            tbl_1 = table.clone(tbl)
            tbl.WalkingSpeed -= 5
            tbl.BackwardsSpeed -= 5
            tbl.SidewaysSpeed -= 5
            tbl.DiagonalSpeed -= 5
            tbl.RunningSpeed = tbl.WalkingSpeed
            tbl.CrouchingSpeed = tbl.WalkingSpeed
            count_1 += 1
            task.spawn(function() -- line: 324
                -- upvalues: v7 (copy), player (copy)

                while v7:GetPercent() > 0 and player:GetAttribute("WhisperwalkCrouch") do
                    local elapsedSeconds = task.wait()
                    local product = 100 / math.max(v7:GetSprintSeconds(), 0.001) * 1.5
                    v7:SetPercent(v7:GetPercent() - elapsedSeconds * product)
                end
            end)
        elseif tbl_1 then
            tbl = table.clone(tbl_1)
            tbl_1 = nil
            count_1 -= 1
        end
    end)
end

local function applyCatSecondLifeDebuff() -- line: 344
    -- upvalues: Kit (copy), v7 (copy), player (copy)

    if Kit.Value ~= "The Cat" then
        v7:RemoveDebuff("CatSecondLife")
    else
        local Lives = player:FindFirstChild("Lives")

        if not Lives or Lives.Value > 0 then
            v7:RemoveDebuff("CatSecondLife")
        else
            v7:ApplyDebuff(
                "CatSecondLife",
                { maxStaminaPercent = 40, debuffFrameName = "Debuff_CATKIT" }
            )
        end
    end
end

ReplicatedStorage.Bindables.ChangeStaminaDuration.OnClientEvent:Connect(
    function(_: number) -- line: 363
        -- upvalues: applyCatSecondLifeDebuff (copy)

        applyCatSecondLifeDebuff()
    end
)
ReplicatedStorage.Bindables.DrainSprintStamina.OnClientEvent:Connect(function() -- line: 367
    -- upvalues: v7 (copy)

    v7:DrainAll()
end)
local count_3 = 0

local function resolveTenacityDuration(n1: number?) -- line: 383
    -- upvalues: Kit (copy)

    n1 = n1 or 3

    if Kit.Value == "Caffeine Fiend" then
        n1 = math.max(n1, 6)
    end

    return n1
end

local function beginTenacity(n2: number?) -- line: 391
    -- upvalues: Kit (copy), v7 (copy), count_2 (ref), count_3 (ref), resolveTenacityDuration (copy)

    local v11 = resolveTenacityDuration(n2)

    if v11 <= 0 then
        return
    end

    if v7:GetPercent() < 10 then
        v7:SetPercent(5)
    end

    count_2 += 1

    if count_3 == 0 then
        v7:SetTenacityActive(true)
    end

    count_3 += 1
    task.delay(v11, function() -- line: 408
        -- upvalues: count_2 (ref), count_3 (ref), v7 (copy)

        count_2 = math.max(0, count_2 - 1)
        count_3 = math.max(0, count_3 - 1)

        if count_3 == 0 then
            v7:SetTenacityActive(false)
        end
    end)
end

local lookup = {}

for _, tagged in CollectionService:GetTagged("SpiritBoard") do
    lookup[tagged] = true
end

CollectionService:GetInstanceAddedSignal("SpiritBoard"):Connect(function(arg1) -- line: 423
    -- upvalues: lookup (copy)

    lookup[arg1] = true
end)
CollectionService:GetInstanceRemovedSignal("SpiritBoard"):Connect(function(arg2) -- line: 426
    -- upvalues: lookup (copy)

    lookup[arg2] = nil
end)

local function getSpiritBoardPosition() -- line: 430
    -- upvalues: lookup (copy)

    for key in lookup do
        if key:GetAttribute("Active") then
            local Parent = key.Parent
            local conditional = Parent ~= nil and (Parent:IsA("Backpack") or Parent:FindFirstChildOfClass(
                "Humanoid"
            ) ~= nil)
            local Board = key:FindFirstChild("Board")

            if not conditional and Board and Board:IsA("BasePart") then
                return Board.Position
            end
        end
    end

    return nil
end

local function getStaminaDrainMultiplier() -- line: 444
    -- upvalues: Kit (copy), getSpiritBoardPosition (copy), HumanoidRootPart (copy)

    if Kit.Value ~= "Ouija Master" then
        return 1
    end

    local subtrahend = getSpiritBoardPosition()

    return if subtrahend and (HumanoidRootPart.Position - subtrahend).Magnitude < 20 then 0.5 else 1
end

local ApplyTenacity = ReplicatedStorage:WaitForChild("Bindables"):FindFirstChild("ApplyTenacity")

if ApplyTenacity then
    if ApplyTenacity:IsA("RemoteEvent") then
        ApplyTenacity.OnClientEvent:Connect(function(arguments: number?) -- line: 462
            -- upvalues: beginTenacity (copy)

            beginTenacity(arguments)
        end)
    else
        warn(
            "[PlayerController] ApplyTenacity must be a RemoteEvent under ReplicatedStorage.Bindables (found " .. ApplyTenacity.ClassName .. ")"
        )
    end
end

player:WaitForChild("Lives").Changed:Connect(applyCatSecondLifeDebuff)
Kit.Changed:Connect(applyCatSecondLifeDebuff)
applyCatSecondLifeDebuff()
task.defer(applyCatSecondLifeDebuff)
local minuend_2 = 100
local IsRadstorm = ReplicatedStorage:WaitForChild("ReplicatedValues"):WaitForChild("isRadstorm")

local function clearRadiationDebuff() -- line: 487
    -- upvalues: minuend_2 (ref), v7 (copy)

    minuend_2 = 100
    v7:RemoveDebuff("RadstormRadiation")
end

local function syncRadiationDebuff() -- line: 492
    -- upvalues: v7 (copy), minuend_2 (ref)

    v7:SetMaxStaminaCap("RadstormRadiation", minuend_2, { debuffFrameName = "Debuff_RADIATION" })
end

local function updateRadiationDebuff(n3: number) -- line: 498
    -- upvalues: IsRadstorm (copy), player (copy), GhostVisibility (copy), CurrentCamera (copy), minuend_2 (ref), v7 (copy), syncRadiationDebuff (copy)

    if
        not IsRadstorm.Value
        or player.Dead.Value
        or player:GetAttribute("StaminaImmune") == true
        or not GhostVisibility.isGhostInRange(player, CurrentCamera, _G.ViewingCameras == true)
    then
        return
    end

    local maximum = math.max(0, minuend_2 - n3 * 2)

    if maximum == minuend_2 then
        return
    end

    minuend_2 = maximum
    syncRadiationDebuff()
end

IsRadstorm.Changed:Connect(function(b1: boolean) -- line: 521
    -- upvalues: minuend_2 (ref), v7 (copy), clearRadiationDebuff (copy)

    if b1 then
        minuend_2 = 100
        v7:RemoveDebuff("RadstormRadiation")
    else
        clearRadiationDebuff()
    end
end)

if not IsRadstorm.Value then
    minuend_2 = 100
    v7:RemoveDebuff("RadstormRadiation")
end

local function updateCurseLeadDebuff() -- line: 541
    -- upvalues: player (copy), PlayerRelayKeys (copy), HumanoidRootPart (copy), v7 (copy)

    local v12 = player:GetAttribute(PlayerRelayKeys.CurseHunt) == true and (player:GetAttribute(
        PlayerRelayKeys.CurseLevel
    ) or 0) >= 66 and not player.Dead.Value

    if v12 then
        local Ghost = workspace:FindFirstChild("Ghost")
        local part = Ghost and Ghost:FindFirstChild("HumanoidRootPart")
        v12 = part ~= nil and part:IsA("BasePart") and (part.Position - HumanoidRootPart.Position).Magnitude <= 35
    end

    if v12 then
        if not v7:HasDebuff("RitualCurseLead") then
            v7:SetMaxStaminaCap("RitualCurseLead", 60)
        end
    elseif v7:HasDebuff("RitualCurseLead") then
        v7:RemoveDebuff("RitualCurseLead")
    end
end

Kit.Changed:Connect(function(_) -- line: 562
    -- upvalues: Kit (copy)

    if Kit.Value == "The Wimp" then
        ApplyWimp()
    end

    if Kit.Value == "Whisperwalk" then
        ApplyWhisperwalk()
    end
end)

if Kit.Value == "The Wimp" then
    ApplyWimp()
end

if Kit.Value == "Whisperwalk" then
    ApplyWhisperwalk()
end

local tbl_2

local function isSlowPlayerChallengeActive() -- line: 583
    -- upvalues: ReplicatedStorage (copy)

    return ReplicatedStorage.ActiveChallenges:FindFirstChild("slowPlayer") ~= nil
end

local function shouldApplySlowPlayerWalkspeeds() -- line: 587
    -- upvalues: ReplicatedStorage (copy), player (copy), isSlowPlayerChallengeActive (copy)

    return isSlowPlayerChallengeActive() and not player.Dead.Value and player:GetAttribute(
        "StaminaImmune"
    ) ~= true
end

local function applySlowPlayerSpeedMultiplier(arg3) -- line: 593
    arg3.WalkingSpeed *= 0.75
    arg3.CrouchingSpeed *= 0.75
    arg3.BackwardsSpeed *= 0.75
    arg3.SidewaysSpeed *= 0.75
    arg3.DiagonalSpeed *= 0.75
    arg3.RunningSpeed *= 0.75
end

local function copyWalkspeedFields(arg4, arg5) -- line: 603
    arg5.Enabled = arg4.Enabled
    arg5.WalkingSpeed = arg4.WalkingSpeed
    arg5.CrouchingSpeed = arg4.CrouchingSpeed
    arg5.BackwardsSpeed = arg4.BackwardsSpeed
    arg5.SidewaysSpeed = arg4.SidewaysSpeed
    arg5.DiagonalSpeed = arg4.DiagonalSpeed
    arg5.RunningSpeed = arg4.RunningSpeed
    arg5.RunningFOV = arg4.RunningFOV
end

local function buildEffectiveWalkspeeds() -- line: 614
    -- upvalues: tbl_2 (ref), StaminaOverhaul (copy), Kit (copy), DoubleStamina (copy), ReplicatedStorage (copy), player (copy), shouldApplySlowPlayerWalkspeeds (copy), applySlowPlayerSpeedMultiplier (copy)

    local copy = table.clone(tbl_2)

    if StaminaOverhaul.GetsF2PSprint(Kit.Value, DoubleStamina.Value) then
        copy.RunningSpeed += StaminaOverhaul.F2P_SPRINT_BONUS
    end

    if shouldApplySlowPlayerWalkspeeds() then
        applySlowPlayerSpeedMultiplier(copy)
    end

    return copy
end

local function syncSlowPlayerWalkspeeds() -- line: 626
    -- upvalues: tbl_2 (ref), StaminaOverhaul (copy), Kit (copy), DoubleStamina (copy), ReplicatedStorage (copy), player (copy), tbl_1 (ref), tbl (ref), buildEffectiveWalkspeeds (copy), copyWalkspeedFields (copy)

    if not tbl_2 then
        return
    end

    local v13 = buildEffectiveWalkspeeds()
    tbl_1 = v13

    if
        player.Dead.Value
        or player:GetAttribute("StaminaImmune")
        or player:GetAttribute("speed")
    then
        return
    end

    copyWalkspeedFields(v13, tbl)
end

local function applyOldStaminaImmune() -- line: 641
    -- upvalues: tbl (ref)

    tbl.WalkingSpeed = 20
    tbl.CrouchingSpeed = 12
    tbl.BackwardsSpeed = 15
    tbl.DiagonalSpeed = 15
    tbl.SidewaysSpeed = 15
    tbl.RunningSpeed = 50
end

player:GetAttributeChangedSignal("StaminaImmune"):Connect(function() -- line: 651
    -- upvalues: tbl_2 (ref), StaminaOverhaul (copy), Kit (copy), DoubleStamina (copy), ReplicatedStorage (copy), player (copy), tbl_1 (ref), tbl (ref), syncSlowPlayerWalkspeeds (copy), applyOldStaminaImmune (copy)

    syncSlowPlayerWalkspeeds()
    applyOldStaminaImmune()
end)

if player:GetAttribute("StaminaImmune") then
    syncSlowPlayerWalkspeeds()
    applyOldStaminaImmune()
end

local Brightness
local Range
local Enabled

local function getSmallLight() -- line: 668
    -- upvalues: Parent (copy)

    local LightPart = Parent:FindFirstChild("LightPart")

    if not LightPart then
        return nil
    end

    local SmallLight = LightPart:FindFirstChild("SmallLight")

    if SmallLight and SmallLight:IsA("PointLight") then
        return SmallLight
    end

    return nil
end

local function applySmallLightForDeath() -- line: 680
    -- upvalues: Parent (copy), Brightness (ref), Range (ref), Enabled (ref), getSmallLight (copy)

    local v14 = getSmallLight()

    if not v14 then
        return
    end

    if Brightness == nil then
        Brightness = v14.Brightness
        Range = v14.Range
        Enabled = v14.Enabled
    end

    v14.Enabled = true
    v14.Brightness = 0.3
    v14.Range = 5
end

local function restoreSmallLightAfterLife() -- line: 695
    -- upvalues: Parent (copy), Brightness (ref), Range (ref), Enabled (ref), getSmallLight (copy)

    local v15 = getSmallLight()

    if Brightness == nil or Range == nil then
        return
    end

    if v15 then
        v15.Brightness = Brightness
        v15.Range = Range

        if Enabled ~= nil then
            v15.Enabled = Enabled
        end
    end

    Brightness = nil
    Range = nil
    Enabled = nil
end

local function applyDeath() -- line: 712
    -- upvalues: tbl_2 (ref), StaminaOverhaul (copy), Kit (copy), DoubleStamina (copy), ReplicatedStorage (copy), player (copy), tbl_1 (ref), tbl (ref), Parent (copy), Brightness (ref), Range (ref), Enabled (ref), syncSlowPlayerWalkspeeds (copy), applySmallLightForDeath (copy), getSmallLight (copy)

    syncSlowPlayerWalkspeeds()
    local Value = player.Dead.Value

    if Value and not player:GetAttribute("StaminaImmune") then
        print("> Applying death speeds for dead player")
        tbl.WalkingSpeed = 15
        tbl.CrouchingSpeed = 10
        tbl.BackwardsSpeed = 12
        tbl.DiagonalSpeed = 12
        tbl.SidewaysSpeed = 12
        tbl.RunningSpeed = 20
    elseif
        not (Value or player:GetAttribute("StaminaImmune") or player:GetAttribute("speed"))
        and tbl_1
    then
        tbl = table.clone(tbl_1)
        print("> Restored original speeds after respawn")
    end

    if Value then
        applySmallLightForDeath()

        return
    end

    local v16 = getSmallLight()

    if Brightness ~= nil then
        if Range == nil then
            return
        end

        if v16 then
            v16.Brightness = Brightness
            v16.Range = Range

            if Enabled ~= nil then
                v16.Enabled = Enabled
            end
        end

        Brightness = nil
        Range = nil
        Enabled = nil
    end
end

player:WaitForChild("Dead").Changed:Connect(applyDeath)

if player.Dead.Value then
    applyDeath()
end

local function applyPlayerEffects() -- line: 745
    -- upvalues: v7 (copy), tbl (ref), PlayerEffects (copy)

    local dictionary = { kitAbilityFoxEvasion = false, ["specialMemeBabyAbility"] = false }

    local function getFoxBoostBarColor(u1: userdata) -- line: 751
        local ThemeColor = u1:GetAttribute("ThemeColor")

        if typeof(ThemeColor) == "Color3" then
            return ThemeColor
        end

        return Color3.fromRGB(255, 180, 0)
    end

    local function setFoxBoostActive(b2: boolean, u2: userdata?) -- line: 759
        -- upvalues: v7 (copy), tbl (ref), getFoxBoostBarColor (copy)

        if b2 then
            v7:Refill()
            tbl.RunningSpeed += 4
            tbl.WalkingSpeed += 4

            if u2 then
                v7:SetBarFillColorOverride(getFoxBoostBarColor(u2))
            end

            v7:SetBoostSparkle(true)
        else
            tbl.RunningSpeed -= 4
            tbl.WalkingSpeed -= 4
            v7:SetBarFillColorOverride(nil)
            v7:SetBoostSparkle(false)
        end
    end

    local function setSpecialMemeBabyAbilityActive(b3: boolean) -- line: 776
        -- upvalues: tbl (ref)

        if b3 then
            tbl.RunningSpeed += 5
            tbl.WalkingSpeed += 5
        else
            tbl.RunningSpeed -= 5
            tbl.WalkingSpeed -= 5
        end
    end

    local function childAdded(arg6) -- line: 786
        -- upvalues: dictionary (copy), setFoxBoostActive (copy), tbl (ref), setSpecialMemeBabyAbilityActive (copy)

        if arg6.Name == "kitAbilityFoxEvasion" then
            local function onFoxBoostChanged() -- line: 788
                -- upvalues: arg6 (copy), dictionary (copy), setFoxBoostActive (copy)

                local Value = arg6.Value

                if Value == dictionary.kitAbilityFoxEvasion then
                    return
                end

                setFoxBoostActive(Value, arg6)
                dictionary.kitAbilityFoxEvasion = Value
            end

            arg6.Changed:Connect(onFoxBoostChanged)
            onFoxBoostChanged()
        end

        if arg6.Name == "specialMemeBabyAbility" then
            local function onSpecialMemeBabyAbilityChanged() -- line: 803
                -- upvalues: arg6 (copy), dictionary (copy), tbl (ref), setSpecialMemeBabyAbilityActive (copy)

                local Value = arg6.Value

                if Value == dictionary.specialMemeBabyAbility then
                    return
                end

                setSpecialMemeBabyAbilityActive(Value)
                dictionary.specialMemeBabyAbility = Value
            end

            arg6.Changed:Connect(onSpecialMemeBabyAbilityChanged)
            local Value = arg6.Value

            if Value == dictionary.specialMemeBabyAbility then
                return
            end

            setSpecialMemeBabyAbilityActive(Value)
            dictionary.specialMemeBabyAbility = Value
        end
    end

    PlayerEffects.ChildAdded:Connect(childAdded)

    for _, child in PlayerEffects:GetChildren() do
        childAdded(child)
    end
end

applyPlayerEffects()
tbl_2 = table.clone(tbl)
tbl_1 = table.clone(tbl)
syncSlowPlayerWalkspeeds()
ReplicatedStorage.ActiveChallenges.ChildAdded:Connect(function(child: Instance) -- line: 830
    -- upvalues: tbl_2 (ref), StaminaOverhaul (copy), Kit (copy), DoubleStamina (copy), ReplicatedStorage (copy), player (copy), tbl_1 (ref), tbl (ref), buildEffectiveWalkspeeds (copy), copyWalkspeedFields (copy)

    if child.Name == "slowPlayer" then
        if not tbl_2 then
            return
        end

        local v17 = buildEffectiveWalkspeeds()
        tbl_1 = v17

        if not (player.Dead.Value or player:GetAttribute("StaminaImmune")) then
            if player:GetAttribute("speed") then
                return
            end

            copyWalkspeedFields(v17, tbl)
        end
    end
end)
ReplicatedStorage.ActiveChallenges.ChildRemoved:Connect(function(child: Instance) -- line: 836
    -- upvalues: tbl_2 (ref), StaminaOverhaul (copy), Kit (copy), DoubleStamina (copy), ReplicatedStorage (copy), player (copy), tbl_1 (ref), tbl (ref), buildEffectiveWalkspeeds (copy), copyWalkspeedFields (copy)

    if child.Name == "slowPlayer" then
        if not tbl_2 then
            return
        end

        local v18 = buildEffectiveWalkspeeds()
        tbl_1 = v18

        if not (player.Dead.Value or player:GetAttribute("StaminaImmune")) then
            if player:GetAttribute("speed") then
                return
            end

            copyWalkspeedFields(v18, tbl)
        end
    end
end)
Kit.Changed:Connect(function() -- line: 843
    -- upvalues: Kit (copy), tbl_2 (ref), tbl (ref), StaminaOverhaul (copy), DoubleStamina (copy), ReplicatedStorage (copy), player (copy), tbl_1 (ref), buildEffectiveWalkspeeds (copy), copyWalkspeedFields (copy)

    if Kit.Value == "The Wimp" then
        tbl_2 = table.clone(tbl)
    end

    if not tbl_2 then
        return
    end

    local v19 = buildEffectiveWalkspeeds()
    tbl_1 = v19

    if not (player.Dead.Value or player:GetAttribute("StaminaImmune")) then
        if player:GetAttribute("speed") then
            return
        end

        copyWalkspeedFields(v19, tbl)
    end
end)
DoubleStamina.Changed:Connect(syncSlowPlayerWalkspeeds)
player:GetAttributeChangedSignal("speed"):Connect(function() -- line: 853
    -- upvalues: player (copy), tbl_2 (ref), StaminaOverhaul (copy), Kit (copy), DoubleStamina (copy), ReplicatedStorage (copy), tbl_1 (ref), tbl (ref), applyDeath (copy), math_clamp (copy), syncSlowPlayerWalkspeeds (copy)

    local Speed = player:GetAttribute("speed")

    if not Speed then
        syncSlowPlayerWalkspeeds()
        tbl = table.clone(tbl_1)

        if player.Dead.Value then
            applyDeath()
        end

        return
    end

    tbl.WalkingSpeed = Speed
    tbl.CrouchingSpeed = Speed / 2
    tbl.RunningSpeed = Speed + 5
    tbl.DiagonalSpeed = math_clamp(Speed - 1, 0, 100)
    tbl.SidewaysSpeed = math_clamp(Speed - 1, 0, 100)
    tbl.BackwardsSpeed = math_clamp(Speed - 2, 0, 100)
end)

function lerp(arg7, arg8, arg9) -- line: 872
    return arg7 * (1 - arg9) + arg8 * arg9
end

local BlurEffect = Instance.new("BlurEffect")
BlurEffect.Name = "BlurEffect"
BlurEffect.Parent = Lighting
BlurEffect.Size = 4
local v20 = false

local function ToggleBlur(arg10) -- line: 882
    -- upvalues: TweenService (copy), BlurEffect (copy), OutofBreath (copy), v20 (ref)

    if arg10 then
        local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
        local tweenInfo_1 = TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
        local track = TweenService:Create(BlurEffect, tweenInfo, { Size = 4, Enabled = true })
        local track_1 = TweenService:Create(BlurEffect, tweenInfo_1, { Size = 0, Enabled = false })
        OutofBreath:Play()
        track:Play()
        track.Completed:Connect(function() -- line: 891
            -- upvalues: track_1 (copy)

            track_1:Play()
        end)
        v20 = true
    else
        BlurEffect.Enabled = false
        v20 = false
    end
end

local v21 = false
local tbl_1 = {}
setmetatable(tbl_1, {})

local function SetupCrouch() -- line: 912
    -- upvalues: Animations (copy), tbl_1 (copy), Animator (copy)

    for _, child in pairs(Animations.CrouchAnimations:GetChildren()) do
        tbl_1[child.Name] = Animator:LoadAnimation(child)
        getmetatable(tbl_1)[child.Name] = false
    end
end

SetupCrouch()

local function ToggleCrouchAnimation(text: string, b4: boolean) -- line: 922
    -- upvalues: tbl_1 (copy)

    local metatable = getmetatable(tbl_1)

    if b4 == true and metatable[text] ~= true then
        if string.match(text, "CrouchWalk") then
            for key, val in pairs(tbl_1) do
                if val.IsPlaying and val.Name ~= text then
                    val:Stop()
                    metatable[key] = false
                end
            end
        end

        tbl_1[text]:Play()
        metatable[text] = true
    elseif b4 == false then
        tbl_1[text]:Stop()
        metatable[text] = false

        for key, val in pairs(tbl_1) do
            if val.IsPlaying then
                val:Stop()
                metatable[key] = false
            end
        end
    end
end

local function StartCrouch() -- line: 957
    -- upvalues: ReplicatedStorage (copy), ToggleCrouchAnimation (copy)

    ReplicatedStorage.Remotes.SetCrouching:FireServer(true)
    ToggleCrouchAnimation("CrouchIdle", true)
end

local function EndCrouch() -- line: 962
    -- upvalues: ReplicatedStorage (copy), tbl_1 (copy)

    ReplicatedStorage.Remotes.SetCrouching:FireServer(false)
    local metatable = getmetatable(tbl_1)
    tbl_1.CrouchIdle:Stop()
    metatable.CrouchIdle = false

    for key, val in pairs(tbl_1) do
        if val.IsPlaying then
            val:Stop()
            metatable[key] = false
        end
    end
end

local v22

local function ensureCamShake() -- line: 977
    -- upvalues: v22 (ref), ReplicatedStorage (copy)

    if v22 then
        return v22
    end

    local CameraShaker = ReplicatedStorage:FindFirstChild("CameraShaker")

    if not CameraShaker then
        return nil
    end

    v22 = require(CameraShaker).new(
        Enum.RenderPriority.Camera.Value + 1,
        function(arg11) -- line: 982
            local CurrentCamera = workspace.CurrentCamera

            if CurrentCamera then
                CurrentCamera.CFrame *= arg11
            end
        end
    )
    v22:Start()

    return v22
end

local function endShoveRagdollFx() -- line: 992
    -- upvalues: v2 (ref), total (ref), total_1 (ref), minuend (ref), minuend_1 (ref), player (copy), ScreenBlur (copy)

    v2 = false
    total = 0
    total_1 = 0
    minuend = 0
    minuend_1 = 0
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local LookVector = CurrentCamera.CFrame.LookVector
        local degrees = math.deg((math.asin((math.clamp(LookVector.Y, -1, 1)))))
        local degrees_1 = math.deg((math.atan2(-LookVector.X, -LookVector.Z)))
        player:SetAttribute("CameraAngleSync", Vector2.new(degrees, degrees_1))
    end

    ScreenBlur.tweenOut({ instanceName = "ShoveRagdollBlur", duration = 0.55 })
end

local function startForcedShove(
    n4: number,
    n5: number,
    n6: number,
    n7: number?,
    n8: number?,
    n9: number?
) -- line: 1011
    -- upvalues: player (copy), v3 (ref), v4 (ref), count (ref), v2 (ref), total (ref), total_1 (ref), minuend (ref), minuend_1 (ref), HeartbeatBoost (copy), ScreenBlur (copy), ensureCamShake (copy), endShoveRagdollFx (copy)

    if player.Dead.Value then
        return
    end

    n4 = n4 or 3
    n5 = n5 or 2
    n6 = n6 or 5
    v3 = n8 or 0.35
    v4 = n9 or 0.22
    count += 1
    local v23 = count
    v2 = true
    total = 0
    total_1 = 0
    minuend = 0
    minuend_1 = 0
    HeartbeatBoost.activate(n4, 1.8)
    ScreenBlur.tweenIn({ instanceName = "ShoveRagdollBlur", targetSize = n7 or 18, duration = 0.2 })
    pcall(function() -- line: 1042
        -- upvalues: ensureCamShake (copy), n5 (ref), n6 (ref), n4 (ref)

        local v24 = ensureCamShake()

        if v24 then
            v24:ShakeOnce(
                n5,
                n6,
                0.15,
                math.min(n4 * 0.7, 1.2),
                Vector3.new(0.1, 0.1, 0.1),
                Vector3.new(0.8, 0.8, 0.8)
            )
        end
    end)
    task.delay(n4, function() -- line: 1056
        -- upvalues: v23 (copy), count (ref), endShoveRagdollFx (copy)

        if v23 ~= count then
            return
        end

        endShoveRagdollFx()
    end)
end

player:GetAttributeChangedSignal("IsRagdolled"):Connect(function() -- line: 1064
    -- upvalues: player (copy), v2 (ref), count (ref), endShoveRagdollFx (copy)

    if player:GetAttribute("IsRagdolled") ~= true and v2 then
        count += 1
        endShoveRagdollFx()
    end
end)
local count = 0
local v25 = Parent:GetAttribute("IsRagdolled") == true

local function settleAfterRagdoll() -- line: 1078
    -- upvalues: count (ref), Dead (copy), Humanoid (copy), HumanoidRootPart (copy), Parent (copy), RunService (copy)

    count += 1
    local v26 = count

    if Dead.Value or Humanoid.Health <= 0 or not HumanoidRootPart.Parent then
        return
    end

    for _, descendant in Parent:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            descendant.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        end
    end

    local LookVector = HumanoidRootPart.CFrame.LookVector
    local vec3 = Vector3.new(LookVector.X, 0, LookVector.Z)

    if vec3.Magnitude < 0.3 then
        local UpVector = HumanoidRootPart.CFrame.UpVector
        vec3 = Vector3.new(UpVector.X, 0, UpVector.Z)
    end

    if vec3.Magnitude < 0.05 then
        vec3 = Vector3.new(0, 0, -1)
    end

    vec3 = vec3.Unit
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.FilterDescendantsInstances = { Parent }
    raycastParams.RespectCanCollide = true
    local Position = HumanoidRootPart.Position
    local raycastResult = workspace:Raycast(
        Position + Vector3.new(0, 2, 0),
        Vector3.new(0, -8, 0),
        raycastParams
    )
    local choice = if raycastResult then raycastResult.Position.Y + Humanoid.HipHeight + HumanoidRootPart.Size.Y / 2 else Position.Y
    do
        local vec3_1 = Vector3.new(Position.X, choice, Position.Z)
        HumanoidRootPart.CFrame = CFrame.lookAt(vec3_1, vec3_1 + vec3)
        pcall(function() -- line: 1116
            -- upvalues: Humanoid (copy)

            Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
        end)
    end
    local sum = os.clock() + 0.45
    local HeartbeatConnection
    HeartbeatConnection = RunService.Heartbeat:Connect(function() -- line: 1122
        -- upvalues: v26 (copy), count (ref), sum (copy), Parent (copy), Dead (copy), HeartbeatConnection (ref), HumanoidRootPart (copy)

        if
            v26 ~= count
            or os.clock() > sum
            or Parent:GetAttribute("IsRagdolled") == true
            or Dead.Value
        then
            HeartbeatConnection:Disconnect()
        else
            HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(
                0,
                math.min(HumanoidRootPart.AssemblyLinearVelocity.Y, 0),
                0
            )
        end
    end)
end

Parent:GetAttributeChangedSignal("IsRagdolled"):Connect(function() -- line: 1132
    -- upvalues: Parent (copy), v25 (ref), settleAfterRagdoll (copy), count (ref)

    local matches = Parent:GetAttribute("IsRagdolled") == true

    if v25 and not matches then
        settleAfterRagdoll()
    elseif matches then
        count += 1
    end

    v25 = matches
end)
UserInputService.InputChanged:Connect(function(input: InputObject) -- line: 1143
    -- upvalues: v2 (ref), player (copy), Parent (copy), minuend (ref), v3 (ref), minuend_1 (ref), v4 (ref), isShoveRagdolled (copy)

    if not isShoveRagdolled() then
        return
    end

    if input.UserInputType == Enum.UserInputType.MouseMovement then
        minuend = math.clamp(minuend - input.Delta.X * 0.0022, -v3, v3)
        minuend_1 = math.clamp(minuend_1 - input.Delta.Y * 0.0022, -v4, v4)
    end
end)
task.spawn(function() -- line: 1161
    -- upvalues: ReplicatedStorage (copy), startForcedShove (copy)

    local Bindables = ReplicatedStorage:WaitForChild("Bindables", 60)

    if not Bindables then
        return
    end

    local GhostShove = Bindables:WaitForChild("GhostShove", 60)

    if not GhostShove or not GhostShove:IsA("RemoteEvent") then
        return
    end

    GhostShove.OnClientEvent:Connect(function(arguments) -- line: 1167
        -- upvalues: startForcedShove (copy)

        startForcedShove(
            typeof(arguments) == "table" and arguments.Duration or 3,
            typeof(arguments) == "table" and arguments.ShakeMagnitude or 2,
            typeof(arguments) == "table" and arguments.ShakeRoughness or 5,
            typeof(arguments) == "table" and arguments.BlurSize or 18,
            typeof(arguments) == "table" and arguments.LookYawMax or 0.35,
            typeof(arguments) == "table" and arguments.LookPitchMax or 0.22
        )
    end)
end)
task.spawn(function() -- line: 1178
    -- upvalues: ReplicatedStorage (copy), player (copy)

    local ReplicatedModules = ReplicatedStorage:WaitForChild("ReplicatedModules", 60)

    if not ReplicatedModules then
        return
    end

    local HallucinationViewport = ReplicatedModules:WaitForChild("HallucinationViewport", 60)

    if not HallucinationViewport or not HallucinationViewport:IsA("ModuleScript") then
        return
    end

    local v27 = require(HallucinationViewport)
    local Bindables = ReplicatedStorage:WaitForChild("Bindables", 60)

    if not Bindables then
        return
    end

    local GhostHallucination = Bindables:WaitForChild("GhostHallucination", 60)

    if not GhostHallucination or not GhostHallucination:IsA("RemoteEvent") then
        return
    end

    GhostHallucination.OnClientEvent:Connect(function(arguments) -- line: 1198
        -- upvalues: v27 (copy), player (copy)

        if typeof(arguments) ~= "table" then
            return
        end

        v27.show(player, arguments)
    end)
end)
local v28

local function ensureDeathCamShake() -- line: 1252
    -- upvalues: v28 (ref), ReplicatedStorage (copy)

    if v28 then
        return v28
    end

    local CameraShaker = ReplicatedStorage:FindFirstChild("CameraShaker")

    if not CameraShaker then
        return nil
    end

    v28 = require(CameraShaker).new(
        Enum.RenderPriority.Last.Value - 1,
        function(arg12) -- line: 1257
            local CurrentCamera = workspace.CurrentCamera

            if CurrentCamera then
                CurrentCamera.CFrame *= arg12
            end
        end
    )
    v28:Start()

    return v28
end

local v29
local count = 0

local function isDying() -- line: 1270
    -- upvalues: player (copy)

    return player:GetAttribute("dying") == true or player:GetAttribute("Dying") == true
end

local function stopDeathCamShake(n10: number?) -- line: 1277
    -- upvalues: v29 (ref)

    if not v29 then
        return
    end

    local v30 = v29
    v29 = nil
    pcall(function() -- line: 1281
        -- upvalues: v30 (copy), n10 (copy)

        v30:StartFadeOut(n10 or 0.5)
    end)
end

local function startDeathCamShake() -- line: 1286
    -- upvalues: v29 (ref), count (ref), ensureDeathCamShake (copy)

    if v29 then
        return
    end

    count += 1
    local v31 = count
    pcall(function() -- line: 1292
        -- upvalues: ensureDeathCamShake (copy), v29 (ref), v31 (copy), count (ref)

        local v32 = ensureDeathCamShake()

        if not v32 then
            return
        end

        local v33 = v32:ShakeOnce(
            2.5,
            4,
            0,
            4.35,
            Vector3.new(0.3, 0.3, 0.3),
            Vector3.new(4, 1.5, 2.5)
        )
        v29 = v33
        task.delay(4.449999999999999, function() -- line: 1317
            -- upvalues: v31 (copy), count (ref), v29 (ref), v33 (copy)

            if v31 ~= count then
                return
            end

            if v29 == v33 then
                v29 = nil
            end
        end)
    end)
end

local function onDyingAttributeChanged() -- line: 1329
    -- upvalues: player (copy), v29 (ref), count (ref), ensureDeathCamShake (copy), isDying (copy), startDeathCamShake (copy)

    if isDying() then
        startDeathCamShake()

        return
    end

    if not v29 then
        return
    end

    local v34 = v29
    v29 = nil
    local v35
    pcall(function() -- line: 1281
        -- upvalues: v34 (copy), v35 (copy)

        v34:StartFadeOut(v35 or 0.5)
    end)
end

player:GetAttributeChangedSignal("dying"):Connect(onDyingAttributeChanged)
player:GetAttributeChangedSignal("Dying"):Connect(onDyingAttributeChanged)

function CameraSetup() -- line: 1344
    -- upvalues: FieldOfView (ref), v5 (ref), v21 (ref), UserInputService (copy), TextChatService (copy), v6 (ref), math_clamp (copy), math_abs (copy), RunService (copy), v2 (ref), player (copy), Parent (copy), ReplicatedStorage (copy), ToggleCrouchAnimation (copy), dictionary (copy), FreeMouse (copy), tbl_1 (copy), MobileUI (copy), BlurEffect (copy), v20 (ref), Stamina (copy), BarRoot (copy), TweenService (copy), v7 (copy), ToggleBlur (copy), tbl (ref), Humanoid (copy), updateRadiationDebuff (copy), updateCurseLeadDebuff (copy), v1 (copy), HumanoidRootPart (copy), Kit (copy), getSpiritBoardPosition (copy), count_2 (ref), count_1 (ref), v8 (ref), remoteEvent (copy), total (ref), minuend (ref), total_1 (ref), minuend_1 (ref), math_rad (copy), cframe (copy), factor (copy), EndCrouch (copy), isShoveRagdolled (copy), getStaminaDrainMultiplier (copy), StartCrouch (copy)

    repeat
        task.wait()
    until workspace.CurrentCamera

    local CurrentCamera = workspace.CurrentCamera
    local total_2
    local minuend_2
    local total_3 = 0
    local minuend_3 = 0
    local v36 = 0
    local minuend_4 = 0
    local v37 = false
    local addend = FieldOfView
    local w = false
    local a = false
    local s = false
    local d = false
    local v38 = false
    local v39 = false
    local v40 = false
    local v41

    local function joystickSprintEnabled() -- line: 1365
        -- upvalues: v5 (ref)

        return v5 and not (_G.Settings and _G.Settings.JoystickSprint == false)
    end

    local function updateJoystickSprint() -- line: 1368
        -- upvalues: v5 (ref), v39 (ref), v41 (ref), v40 (ref), v21 (ref), joystickSprintEnabled (copy)

        if not joystickSprintEnabled() then
            v39 = false

            return
        end

        if not v41 then
            v39 = false

            return
        end

        local moveVector = v41:GetMoveVector()
        local Magnitude = moveVector.Magnitude
        local choice = if Magnitude > 0 then -moveVector.Z / Magnitude else 0

        if Magnitude < 0.82 then
            v40 = false
        end

        if v21 or v40 then
            v39 = false
        elseif v39 then
            v39 = Magnitude >= 0.82 and choice >= 0.6
        else
            v39 = Magnitude >= 0.96 and choice >= 0.8
        end
    end

    local v42 = 0
    local v43 = false
    local v44 = false
    local dictionary_1 = {
        [Enum.KeyCode.W] = true,
        [Enum.KeyCode.A] = true,
        [Enum.KeyCode.S] = true,
        [Enum.KeyCode.D] = true,
        [Enum.KeyCode.LeftShift] = true,
        [Enum.KeyCode.RightShift] = true,
        [Enum.KeyCode.LeftControl] = true
    }

    local function isTextEntryFocused() -- line: 1415
        -- upvalues: UserInputService (copy), v44 (ref), TextChatService (copy)

        if UserInputService:GetFocusedTextBox() ~= nil then
            return true
        end

        if v44 then
            return false
        end

        local Success, Result = pcall(function() -- line: 1422
            -- upvalues: TextChatService (copy)

            local ChatInputBarConfiguration = TextChatService.ChatInputBarConfiguration

            if ChatInputBarConfiguration.IsFocused == true then
                return true
            end

            local TextBox = ChatInputBarConfiguration.TextBox

            return TextBox ~= nil and TextBox:IsFocused()
        end)

        return Success and Result == true
    end

    local function isChatFocusKey(arg13) -- line: 1433
        -- upvalues: TextChatService (copy)

        if arg13 == Enum.KeyCode.Slash then
            return true
        end

        local Success, Result = pcall(function() -- line: 1437
            -- upvalues: TextChatService (copy)

            return TextChatService.ChatInputBarConfiguration.KeyboardKeyCode
        end)

        if not Success or typeof(Result) ~= "EnumItem" then
            return false
        end

        return not (Result == Enum.KeyCode.Unknown or Result == Enum.KeyCode.Slash) and not (Result == Enum.KeyCode.Return or Result == Enum.KeyCode.KeypadEnter) and arg13 == Result
    end

    local function isPlayerTyping() -- line: 1452
        -- upvalues: UserInputService (copy), v44 (ref), TextChatService (copy), v42 (ref), isTextEntryFocused (copy)

        return if isTextEntryFocused() then true else os.clock() < v42
    end

    pcall(function() -- line: 1459
        -- upvalues: TextChatService (copy), v44 (ref), UserInputService (copy), v38 (ref), isTextEntryFocused (copy)

        TextChatService.ChatInputBarConfiguration:GetPropertyChangedSignal("IsFocused"):Connect(
            function() -- line: 1460
                -- upvalues: v44 (ref), UserInputService (copy), TextChatService (copy), v38 (ref), isTextEntryFocused (copy)

                v44 = false

                if isTextEntryFocused() then
                    v38 = false
                end
            end
        )
    end)
    UserInputService.TextBoxFocused:Connect(function() -- line: 1468
        -- upvalues: v44 (ref), v38 (ref)

        v44 = false
        v38 = false
    end)

    local function isToggleSprintEnabled() -- line: 1473
        return _G.Settings and _G.Settings.ToggleSprint == true
    end

    local function tryToggleSprint() -- line: 1477
        -- upvalues: v21 (ref), UserInputService (copy), v44 (ref), TextChatService (copy), v42 (ref), v43 (ref), v38 (ref), isPlayerTyping (copy)

        if v21 or isPlayerTyping() or v43 then
            return
        end

        v38 = not v38
    end

    local count = 0

    local function OnInputChanged(part, arg14) -- line: 1485
        -- upvalues: v6 (ref), minuend_3 (ref), math_clamp (copy), minuend_4 (ref), math_abs (copy), count (ref), RunService (copy)

        if arg14 == true and part.UserInputType ~= Enum.UserInputType.MouseMovement then
            return
        end

        if part.UserInputType == Enum.UserInputType.MouseMovement then
            local product = Vector2.new(part.Delta.X, part.Delta.Y) * (0.025 / v6)
            minuend_3 = math_clamp(minuend_3 - product.Y, -80, 80)
            minuend_4 = (minuend_4 - product.X) % 360
        elseif part.UserInputType == Enum.UserInputType.Gamepad1 then
            local X = part.Delta.X
            local Y = part.Delta.Y
            local X_1 = part.Position.X
            local opposite = -part.Position.Y

            if math_abs(X_1) < 0.2 and math_abs(opposite) < 0.2 then
                return
            end

            count += 1
            local v45 = count
            local choice = if part.Position.X > 0 and X < 0 then 0 else X
            local _ = if part.Position.X < 0 and choice > 0 then 0 else choice
            local choice = if part.Position.Y > 0 and Y < 0 then 0 else Y
            local _ = if part.Position.Y < 0 and choice > 0 then 0 else choice
            local factor = RunService.Heartbeat:Wait()
            local v46 = Vector2.new(X_1, opposite) * v6 * 550 * factor

            repeat
                minuend_3 = math_clamp(minuend_3 - v46.Y, -80, 80)
                minuend_4 = (minuend_4 - v46.X) % 360
                local factor = RunService.Heartbeat:Wait()
                v46 = Vector2.new(X_1, opposite) * v6 * 550 * factor
            until count ~= v45 or math_abs(part.Position.X) < 0.2 and math_abs(part.Position.Y) < 0.2
        elseif part.UserInputType == Enum.UserInputType.Touch and arg14 == false then
            local product = Vector2.new(part.Delta.X, part.Delta.Y) * (0.025 / v6) * 5
            minuend_3 = math_clamp(minuend_3 - product.Y, -80, 80)
            minuend_4 = (minuend_4 - product.X) % 360
        end
    end

    UserInputService.InputChanged:Connect(OnInputChanged)

    local function OnInputBegan(arg15, arg16) -- line: 1555
        -- upvalues: isChatFocusKey (copy), v44 (ref), dictionary_1 (copy), v42 (ref), UserInputService (copy), TextChatService (copy), v43 (ref), v38 (ref), v2 (ref), player (copy), Parent (copy), v21 (ref), w (ref), ReplicatedStorage (copy), ToggleCrouchAnimation (copy), dictionary (copy), FreeMouse (copy), a (ref), s (ref), d (ref), isPlayerTyping (copy), isShoveRagdolled (copy), isTextEntryFocused (copy), StartCrouch (copy), isToggleSprintEnabled (copy)

        if isChatFocusKey(arg15.KeyCode) then
            v44 = false
        elseif
            not arg16
            and dictionary_1[arg15.KeyCode]
            and os.clock() >= v42
            and UserInputService:GetFocusedTextBox() == nil
        then
            v44 = true
        end

        if
            (arg15.KeyCode == Enum.KeyCode.LeftShift or arg15.KeyCode == Enum.KeyCode.RightShift)
            and (arg16 or isPlayerTyping())
        then
            v43 = true
            v38 = false
        end

        if isChatFocusKey(arg15.KeyCode) and not isTextEntryFocused() then
            v42 = os.clock() + 0.2
            v38 = false
        end

        if arg16 or isPlayerTyping() or v43 or isShoveRagdolled() then
            return
        end

        if arg15.KeyCode == Enum.KeyCode.ButtonL3 and v21 == false then
            if w == false then
                w = true
            end

            if not v21 then
                if isToggleSprintEnabled() then
                    if not v21 and not isPlayerTyping() and not v43 then
                        v38 = not v38
                    end
                else
                    v38 = true
                end
            end
        end

        if arg15.KeyCode == Enum.KeyCode.LeftControl or arg15.KeyCode == Enum.KeyCode.ButtonR3 then
            v38 = false
            v21 = true
            StartCrouch()
        end

        if
            arg15.UserInputType == Enum.UserInputType.Keyboard
            and arg15.KeyCode == dictionary.ActiviationKey
        then
            FreeMouse:SetInfluence(
                "ToggleKey",
                dictionary.Allowed and not FreeMouse:HasInfluence("ToggleKey")
            )
        end

        if arg15.KeyCode == Enum.KeyCode.W then
            w = true
        end

        if arg15.KeyCode == Enum.KeyCode.A then
            a = true
        end

        if arg15.KeyCode == Enum.KeyCode.S then
            s = true
        end

        if arg15.KeyCode == Enum.KeyCode.D then
            d = true
        end

        if arg15.KeyCode == Enum.KeyCode.LeftShift and not v21 then
            if isToggleSprintEnabled() then
                if not v21 and not isPlayerTyping() then
                    if v43 then
                        return
                    end

                    v38 = not v38
                end
            else
                v38 = true
            end
        end
    end

    UserInputService.InputBegan:Connect(OnInputBegan)

    local function OnInputEnded(arg17, arg18) -- line: 1643
        -- upvalues: v2 (ref), player (copy), Parent (copy), ReplicatedStorage (copy), tbl_1 (copy), v21 (ref), v38 (ref), w (ref), a (ref), s (ref), d (ref), v43 (ref), EndCrouch (copy), isShoveRagdolled (copy), isToggleSprintEnabled (copy)

        if
            arg18 == false
            and (arg17.KeyCode == Enum.KeyCode.LeftControl or arg17.KeyCode == Enum.KeyCode.ButtonR3)
            and not isShoveRagdolled()
        then
            EndCrouch()
            v21 = false
        end

        if arg17.KeyCode == Enum.KeyCode.ButtonL3 and not isToggleSprintEnabled() then
            v38 = false
        end

        if arg17.KeyCode == Enum.KeyCode.W then
            w = false
        end

        if arg17.KeyCode == Enum.KeyCode.A then
            a = false
        end

        if arg17.KeyCode == Enum.KeyCode.S then
            s = false
        end

        if arg17.KeyCode == Enum.KeyCode.D then
            d = false
        end

        if arg17.KeyCode == Enum.KeyCode.LeftShift or arg17.KeyCode == Enum.KeyCode.RightShift then
            v43 = false

            if not isToggleSprintEnabled() then
                v38 = false
            end
        end
    end

    UserInputService.InputEnded:Connect(OnInputEnded)

    local function MobileSetup() -- line: 1686
        -- upvalues: v5 (ref), MobileUI (copy), player (copy), v41 (ref), ReplicatedStorage (copy), v21 (ref), UserInputService (copy), v44 (ref), TextChatService (copy), v42 (ref), v43 (ref), v38 (ref), v2 (ref), Parent (copy), ToggleCrouchAnimation (copy), tbl_1 (copy), EndCrouch (copy), isPlayerTyping (copy), isShoveRagdolled (copy), joystickSprintEnabled (copy), StartCrouch (copy), isToggleSprintEnabled (copy)

        if v5 == true then
            local SprintButton = MobileUI:WaitForChild("SprintButton")
            local CrouchButton = MobileUI:WaitForChild("CrouchButton")
            local Success, Result = pcall(function() -- line: 1691
                -- upvalues: player (copy)

                return require(player:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls()
            end)

            if Success then
                v41 = Result
            end

            local function MobileSprintSetup() -- line: 1698
                -- upvalues: SprintButton (copy), v5 (ref), player (copy), ReplicatedStorage (copy), v21 (ref), UserInputService (copy), v44 (ref), TextChatService (copy), v42 (ref), v43 (ref), v38 (ref), isPlayerTyping (copy), joystickSprintEnabled (copy), isToggleSprintEnabled (copy)

                local function syncSprintButton() -- line: 1701
                    -- upvalues: SprintButton (copy), v5 (ref), player (copy), joystickSprintEnabled (copy)

                    SprintButton.Visible = not joystickSprintEnabled() or player:GetAttribute(
                        "IsHiding"
                    ) == true
                end

                syncSprintButton()
                player:GetAttributeChangedSignal("IsHiding"):Connect(syncSprintButton)
                require(
                    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("LiveSettings")
                ):Observe("JoystickSprint", function() -- line: 1710
                    -- upvalues: SprintButton (copy), v5 (ref), player (copy), syncSprintButton (copy)

                    syncSprintButton()
                end)

                if isToggleSprintEnabled() then
                    SprintButton.MouseButton1Down:Connect(function() -- line: 1714
                        -- upvalues: player (copy), v21 (ref), UserInputService (copy), v44 (ref), TextChatService (copy), v42 (ref), v43 (ref), v38 (ref), isPlayerTyping (copy)

                        if player:GetAttribute("IsHiding") == true then
                            return
                        end

                        if not (v21 or isPlayerTyping()) then
                            if v43 then
                                return
                            end

                            v38 = not v38
                        end
                    end)

                    return
                end

                local function OnMouseDown() -- line: 1719
                    -- upvalues: player (copy), v21 (ref), v38 (ref)

                    if player:GetAttribute("IsHiding") == true then
                        return
                    end

                    if not v21 then
                        v38 = true
                    end
                end

                SprintButton.MouseButton1Down:Connect(OnMouseDown)

                local function OnMouseUp() -- line: 1728
                    -- upvalues: v38 (ref)

                    v38 = false
                end

                SprintButton.MouseButton1Up:Connect(OnMouseUp)

                local function OnMouseLeave() -- line: 1734
                    -- upvalues: v38 (ref)

                    v38 = false
                end

                SprintButton.MouseLeave:Connect(OnMouseLeave)
            end

            MobileSprintSetup()

            local function MobileCrouchSetup() -- line: 1744
                -- upvalues: v2 (ref), player (copy), Parent (copy), v38 (ref), v21 (ref), ReplicatedStorage (copy), ToggleCrouchAnimation (copy), CrouchButton (copy), tbl_1 (copy), EndCrouch (copy), isShoveRagdolled (copy), StartCrouch (copy)

                local function OnMouseDown() -- line: 1745
                    -- upvalues: v2 (ref), player (copy), Parent (copy), v38 (ref), v21 (ref), ReplicatedStorage (copy), ToggleCrouchAnimation (copy), isShoveRagdolled (copy), StartCrouch (copy)

                    if isShoveRagdolled() then
                        return
                    end

                    v38 = false
                    v21 = true
                    StartCrouch()
                end

                CrouchButton.MouseButton1Down:Connect(OnMouseDown)

                local function OnMouseUp() -- line: 1754
                    -- upvalues: v2 (ref), player (copy), Parent (copy), ReplicatedStorage (copy), tbl_1 (copy), v21 (ref), EndCrouch (copy), isShoveRagdolled (copy)

                    if isShoveRagdolled() then
                        return
                    end

                    EndCrouch()
                    v21 = false
                end

                CrouchButton.MouseButton1Up:Connect(OnMouseUp)

                local function OnMouseLeave() -- line: 1762
                    -- upvalues: v2 (ref), player (copy), Parent (copy), ReplicatedStorage (copy), tbl_1 (copy), v21 (ref), EndCrouch (copy), isShoveRagdolled (copy)

                    if isShoveRagdolled() then
                        return
                    end

                    EndCrouch()
                    v21 = false
                end

                CrouchButton.MouseLeave:Connect(OnMouseLeave)
            end

            MobileCrouchSetup()
        end
    end

    task.spawn(MobileSetup)
    local v47 = false
    BlurEffect.Enabled = false
    v20 = false

    local function isStaminaBypassed() -- line: 1781
        -- upvalues: player (copy)

        return player.Dead.Value or player:GetAttribute("StaminaImmune") == true
    end

    local function isInOutsideZone() -- line: 1788
        -- upvalues: player (copy)

        local Value = player.Zone.Value

        return Value ~= nil and Value.Name == "Outside"
    end

    local OutsideLabel = Stamina:FindFirstChild("OutsideLabel")

    if not OutsideLabel then
        OutsideLabel = Instance.new("TextLabel")
        OutsideLabel.Name = "OutsideLabel"
        OutsideLabel.AnchorPoint = BarRoot.AnchorPoint
        OutsideLabel.Position = BarRoot.Position + UDim2.fromOffset(4, -BarRoot.Size.Y.Offset - 2)
        OutsideLabel.Size = UDim2.new(BarRoot.Size.X.Scale, BarRoot.Size.X.Offset, 0, 14)
        OutsideLabel.BackgroundTransparency = 1
        OutsideLabel.Font = Enum.Font.GothamMedium
        OutsideLabel.Text = "Outside"
        OutsideLabel.TextSize = 12
        OutsideLabel.TextXAlignment = Enum.TextXAlignment.Left
        OutsideLabel.TextColor3 = Color3.fromRGB(230, 225, 199)
        OutsideLabel.TextTransparency = 1
        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = Color3.new(0, 0, 0)
        UIStroke.Transparency = 1
        UIStroke.Parent = OutsideLabel
        OutsideLabel.Parent = Stamina
    end

    local UIStroke = OutsideLabel:FindFirstChildOfClass("UIStroke")
    local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    local function syncOutsideLabel() -- line: 1819
        -- upvalues: player (copy), TweenService (copy), OutsideLabel (ref), tweenInfo (copy), UIStroke (copy), isStaminaBypassed (copy), isInOutsideZone (copy)

        local conditional = isInOutsideZone() and not isStaminaBypassed()
        TweenService:Create(
            OutsideLabel,
            tweenInfo,
            { TextTransparency = if conditional then 0.5 else 1 }
        ):Play()

        if UIStroke then
            TweenService:Create(
                UIStroke,
                tweenInfo,
                { Transparency = if conditional then 0.75 else 1 }
            ):Play()
        end
    end

    player.Zone.Changed:Connect(function() -- line: 1831
        -- upvalues: player (copy), v7 (copy), syncOutsideLabel (copy), isInOutsideZone (copy)

        if isInOutsideZone() then
            v7:Refill()
        end

        syncOutsideLabel()
    end)
    player.Dead:GetPropertyChangedSignal("Value"):Connect(syncOutsideLabel)
    player:GetAttributeChangedSignal("StaminaImmune"):Connect(syncOutsideLabel)
    syncOutsideLabel()

    local function canSprintOnStamina() -- line: 1841
        -- upvalues: player (copy), v7 (copy), isStaminaBypassed (copy)

        if isStaminaBypassed() then
            return true
        end

        return not v7:IsDepleted()
    end

    local function HandleSprintStateChange() -- line: 1848
        -- upvalues: player (copy), v47 (ref), BlurEffect (copy), v20 (ref), v7 (copy), v38 (ref), v39 (ref), v40 (ref), isStaminaBypassed (copy), isToggleSprintEnabled (copy)

        if isStaminaBypassed() then
            if v47 then
                BlurEffect.Enabled = false
                v20 = false
                v47 = false
            end
        elseif v7:IsDepleted() then
            if isToggleSprintEnabled() and v38 then
                v38 = false
            end

            if v39 then
                v39 = false
                v40 = true
            end

            v47 = true
        elseif v47 then
            BlurEffect.Enabled = false
            v20 = false
            v47 = false
        end
    end

    RunService.Heartbeat:Connect(HandleSprintStateChange)

    local function PulsatingBlur() -- line: 1873
        -- upvalues: v47 (ref), v7 (copy), ToggleBlur (copy), BlurEffect (copy), v20 (ref)

        while true do
            if v47 and v7:IsDepleted() then
                ToggleBlur(true)
                task.wait(1)
                BlurEffect.Enabled = false
                v20 = false
                task.wait(4)
            else
                task.wait(0.1)
            end
        end
    end

    coroutine.wrap(PulsatingBlur)()
    local RunningFOV = tbl.RunningFOV
    local choice
    local dictionary_1 = { Full = 1, Reduced = 0.5, Off = 0 }

    local function OnRenderStepped(DeltaTime: number) -- line: 1894
        -- upvalues: addend (ref), RunningFOV (ref), tbl (ref), dictionary_1 (copy), Humanoid (copy), updateRadiationDebuff (copy), updateCurseLeadDebuff (copy), player (copy), v43 (ref), UserInputService (copy), v44 (ref), TextChatService (copy), v42 (ref), v38 (ref), w (ref), a (ref), s (ref), d (ref), updateJoystickSprint (copy), v39 (ref), v21 (ref), v1 (copy), HumanoidRootPart (copy), v7 (copy), Kit (copy), getSpiritBoardPosition (copy), count_2 (ref), count_1 (ref), v8 (ref), remoteEvent (copy), ToggleCrouchAnimation (copy), tbl_1 (copy), total_3 (ref), minuend_3 (ref), v36 (ref), minuend_4 (ref), total_2 (ref), CurrentCamera (copy), minuend_2 (ref), math_abs (copy), Parent (copy), v2 (ref), total (ref), minuend (ref), total_1 (ref), minuend_1 (ref), FreeMouse (copy), FieldOfView (ref), choice (ref), math_rad (copy), cframe (copy), v37 (ref), dictionary (copy), isPlayerTyping (copy), isShoveRagdolled (copy), getStaminaDrainMultiplier (copy), canSprintOnStamina (copy), isStaminaBypassed (copy), isInOutsideZone (copy)

        if _G.IntroCutscene or _G.StormCutscene or _G.ViewingEndStage then
            return
        end

        local Settings = _G.Settings
        addend = Settings and tonumber(Settings.FieldOfView) or 85
        RunningFOV = addend + (tbl.RunningFOV - 85) * (dictionary_1[Settings and Settings.SprintFOV] or 1)

        if Humanoid and Humanoid.Parent then
            updateRadiationDebuff(DeltaTime)
            updateCurseLeadDebuff()
            local BypassLimits = isStaminaBypassed()

            if not (not v43 or UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(
                Enum.KeyCode.RightShift
            )) then
                v43 = false
            end

            local IsTyping = isPlayerTyping() or v43

            if IsTyping then
                v38 = false
                w, a, s, d = false, false, false, false
            end

            updateJoystickSprint()
            local WantsSprint = (v38 or v39) and not v21 and not IsTyping
            local HasMoveInput = v1.HasMoveInput({ W = w, A = a, S = s, D = d }, Humanoid)
            local IsMoving = v1.IsActuallyMoving(Humanoid, HumanoidRootPart)
            local Update = v7.Update
            local Success
            Success, Update = pcall(
                Update,
                v7,
                {
                    WantsSprint = WantsSprint,
                    HasMoveInput = HasMoveInput,
                    IsMoving = IsMoving,
                    IsTyping = IsTyping,
                    RootPart = HumanoidRootPart,
                    DrainMultiplier = getStaminaDrainMultiplier(),
                    NoDrain = count_2 > 0 or isInOutsideZone(),
                    NoRegen = count_1 > 0,
                    BypassLimits = BypassLimits,
                    DeltaTime = DeltaTime
                }
            )

            if not Success then
                warn("[PlayerController] Stamina update failed:", Update)
            end

            local choice = if typeof(v7.IsSprinting) == "function" then v7:IsSprinting() else WantsSprint and HasMoveInput and IsMoving and not BypassLimits and count_2 <= 0 and not isInOutsideZone() and (typeof(
                v7.GetPercent
            ) ~= "function" or v7:GetPercent() > 0.001)

            if choice ~= v8 then
                v8 = choice

                if remoteEvent then
                    remoteEvent:FireServer(choice)
                end
            end
        end

        local function HandleCrouch() -- line: 1963
            -- upvalues: v21 (ref), Humanoid (copy), HumanoidRootPart (copy), ToggleCrouchAnimation (copy), tbl_1 (copy)

            if v21 == true then
                local MoveDirection = Humanoid.MoveDirection
                local v48 = MoveDirection:Dot(HumanoidRootPart.CFrame.LookVector)
                local v49 = MoveDirection:Dot(HumanoidRootPart.CFrame.RightVector)
                local suffix

                if v48 > 0.5 then
                    suffix = "Forward"
                elseif v48 < -0.5 then
                    suffix = "Backwards"
                elseif v49 > 0.5 then
                    suffix = "Right"
                elseif v49 < -0.5 then
                    suffix = "Left"
                end

                if suffix then
                    ToggleCrouchAnimation("CrouchWalk" .. suffix, true)

                    return
                end

                for _, val in pairs(tbl_1) do
                    if string.match(val.Name, "CrouchWalk") and val.IsPlaying then
                        local Name = val.Name
                        local metatable = getmetatable(tbl_1)
                        tbl_1[Name]:Stop()
                        metatable[Name] = false

                        for key, val in pairs(tbl_1) do
                            if val.IsPlaying then
                                val:Stop()
                                metatable[key] = false
                            end
                        end
                    end
                end

                ToggleCrouchAnimation("CrouchIdle", true)
            end
        end

        if _G.ViewingCameras then
            return
        end

        HandleCrouch()
        do
            local CameraAngleSync = player:GetAttribute("CameraAngleSync")

            if typeof(CameraAngleSync) == "Vector2" then
                player:SetAttribute("CameraAngleSync", nil)
                total_3, minuend_3 = CameraAngleSync.X, CameraAngleSync.X
                v36, minuend_4 = CameraAngleSync.Y, CameraAngleSync.Y
            end

            total_2 = CurrentCamera.CFrame.Position
            minuend_2 = CurrentCamera.CFrame.Position
            total_2 += (minuend_2 - total_2) * 0.28
            total_3 += (minuend_3 - total_3) * 0.35
        end
        local difference = minuend_4 - v36
        local alternative = math_abs(difference) > 180 and difference - difference / math_abs(
            difference
        ) * 360 or difference
        v36 = (v36 + alternative * 0.35) % 360
        CurrentCamera.CameraType = Enum.CameraType.Scriptable
        local Head = Parent:FindFirstChild("Head")

        if isShoveRagdolled() then
            local difference = 1 - math.exp(DeltaTime * -12)
            total += (minuend - total) * difference
            total_1 += (minuend_1 - total_1) * difference

            if Head then
                CurrentCamera.CFrame = Head.CFrame * CFrame.Angles(total_1, total, 0)
            end

            Humanoid.WalkSpeed = 0
            Humanoid.Jump = false
            UserInputService.MouseBehavior = FreeMouse:IsFree() and Enum.MouseBehavior.Default or Enum.MouseBehavior.LockCenter
            CurrentCamera.FieldOfView = FieldOfView

            return
        end

        if Head then
            local Position = Head.Position
            local alternative = dictionary_1[Settings and Settings.HeadBob] or 1

            if alternative < 1 then
                local Position_1 = HumanoidRootPart.Position
                local difference = Position - Position_1
                choice = if choice then choice:Lerp(difference, (math.min(1, DeltaTime * 6))) else difference
                local v50 = choice
                Position = Position_1 + v50 + (difference - v50) * alternative
            else
                choice = nil
            end

            CurrentCamera.CFrame = CFrame.new(Position) * CFrame.Angles(0, math_rad(v36), 0) * CFrame.Angles(
                math_rad(total_3),
                0,
                0
            ) * cframe
            HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(
                0,
                math_rad(v36),
                0
            )
        end

        if (CurrentCamera.Focus.Position - CurrentCamera.CFrame.Position).Magnitude < 1 then
            v37 = false
        else
            v37 = true
            UserInputService.MouseBehavior = FreeMouse:IsFree() and Enum.MouseBehavior.Default or Enum.MouseBehavior.LockCenter
        end

        if not dictionary.Allowed and FreeMouse:IsFree() then
            FreeMouse:ClearInfluence()
        end

        CurrentCamera.FieldOfView = FieldOfView

        if tbl.Enabled then
            local alternative = isPlayerTyping() or v43
            local conditional = (v38 or v39) and not alternative and canSprintOnStamina()

            if alternative and not v21 then
                FieldOfView = lerp(FieldOfView, addend, 0.1)
                Humanoid.WalkSpeed = tbl.WalkingSpeed
            elseif v21 then
                FieldOfView = lerp(FieldOfView, addend, 0.1)
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.CrouchingSpeed, 0.1)
            elseif conditional then
                FieldOfView = lerp(FieldOfView, RunningFOV, 0.1)
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.RunningSpeed, 0.1)
            elseif (v38 or v39) and not isStaminaBypassed() then
                FieldOfView = lerp(FieldOfView, addend, 0.1)
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.WalkingSpeed, 0.1)
            elseif w and not v38 then
                FieldOfView = lerp(FieldOfView, addend, 0.1)
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.WalkingSpeed, 0.1)
            elseif w and a or w and d then
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.DiagonalSpeed, 0.1)
            elseif s then
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.BackwardsSpeed, 0.1)
            elseif s and a or s and d then
                Humanoid.WalkSpeed = lerp(
                    Humanoid.WalkSpeed,
                    tbl.BackwardsSpeed - (tbl.DiagonalSpeed - tbl.BackwardsSpeed),
                    0.1
                )
            elseif d or a then
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.SidewaysSpeed, 0.1)
            elseif not v38 then
                FieldOfView = lerp(FieldOfView, addend, 0.1)
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.WalkingSpeed, 0.1)
            end

            if player:GetAttribute("SpiritBoardSlow") and Kit.Value ~= "Ouija Master" then
                Humanoid.WalkSpeed = math.min(Humanoid.WalkSpeed, 5)
                FieldOfView = lerp(FieldOfView, addend, 0.1)
            end
        end
    end

    local GameSettings = UserSettings().GameSettings

    local function ReverseValue(arg19) -- line: 2120
        return 4.1 - arg19
    end

    local function InitiateSettings() -- line: 2124
        -- upvalues: UserInputService (copy), GameSettings (copy), factor (copy), v6 (ref)

        if UserInputService.MouseEnabled == true then
            v6 = factor * GameSettings.MouseSensitivity
        end

        if UserInputService.GamepadEnabled == true then
            v6 = factor * GameSettings.GamepadCameraSensitivity
        end
    end

    InitiateSettings()

    local function OnGameSettingsChanged(s1: string) -- line: 2140
        -- upvalues: GameSettings (copy), factor (copy), v6 (ref)

        local Success, Result = pcall(function() -- line: 2141
            -- upvalues: GameSettings (copy), s1 (copy)

            return GameSettings[s1]
        end)

        if Success then
            if s1 == "MouseSensitivity" then
                v6 = factor * Result
            elseif s1 == "GamepadCameraSensitivity" then
                v6 = factor * Result
            end
        end
    end

    GameSettings.Changed:Connect(OnGameSettingsChanged)
    RunService:BindToRenderStep("CameraSystem", Enum.RenderPriority.Camera.Value, OnRenderStepped)
end

CameraSetup()
local v51 = script:WaitForChild("RoomName"):Clone()
v51.Parent = PlayerGui
v51.Enabled = true
local track
local track_1

local function DisplayGhostRoom() -- line: 2173
    -- upvalues: player (copy), v51 (copy), track (ref), track_1 (ref), TweenService (copy)

    if _G.Settings and _G.Settings.ShowRoomName == false then
        return
    end

    local Value = player.Zone.Value

    if Value then
        local function FormatRoomName(text: string) -- line: 2179
            local replacedText = string.gsub(text, "(%u)(%u%l)", "%1 %2")
            local replacedText_1 = string.gsub(replacedText, "(%l)(%u)", "%1 %2")
            local replacedText = string.gsub(replacedText_1, "(%a)(%d)", "%1 %2")

            return string.gsub(replacedText, "(%d)(%a)", "%1 %2") or ""
        end

        local Room = v51.Frame.Room
        Room.Text = FormatRoomName(Value.Name)
        v51.Frame.Visible = true

        if track then
            track:Cancel()
        end

        if track_1 then
            track_1:Cancel()
        end

        Room.TextTransparency = 1
        local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        track = TweenService:Create(Room, tweenInfo, { TextTransparency = 0 })
        track:Play()
        task.spawn(function() -- line: 2210
            -- upvalues: Value (copy), player (copy), track_1 (ref), TweenService (copy), Room (copy), tweenInfo (copy), v51 (copy)

            task.wait(2)

            if Value == player.Zone.Value then
                track_1 = TweenService:Create(Room, tweenInfo, { TextTransparency = 1 })
                track_1:Play()
                track_1.Completed:Connect(function() -- line: 2217
                    -- upvalues: Value (copy), player (copy), v51 (copy)

                    if Value == player.Zone.Value then
                        v51.Frame.Visible = false
                    end
                end)
            end
        end)
    end
end

player.Zone.Changed:Connect(DisplayGhostRoom)
