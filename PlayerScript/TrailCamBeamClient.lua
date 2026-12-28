-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local TweenService = game:GetService("TweenService")
local Items = workspace:WaitForChild("Map"):WaitForChild("Items")
local color = Color3.fromRGB(255, 0, 0)
local color_1 = Color3.fromRGB(42, 174, 230)
local tweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
local lookup = setmetatable({}, { __mode = "k" })
local lookup_1 = setmetatable({}, { __mode = "k" })

local function fadeTo(t1: {[any]: any}, Value: Color3, callback: ((...any) -> ...any)?) -- line: 18
    -- upvalues: TweenService (copy), tweenInfo (copy)

    if t1.Tween then
        t1.Tween:Cancel()
    end

    local track = TweenService:Create(t1.Value, tweenInfo, { Value = Value })
    t1.Tween = track

    if callback then
        track.Completed:Once(function(arg1) -- line: 25
            -- upvalues: callback (copy)

            if arg1 == Enum.PlaybackState.Completed then
                callback()
            end
        end)
    end

    track:Play()
end

local function flashBeam(u1: userdata, u2: Color3) -- line: 34
    -- upvalues: lookup (copy), fadeTo (copy)

    local v1 = lookup[u1]

    if not v1 then
        local Color3Value = Instance.new("Color3Value")
        Color3Value.Value = u1.Color.Keypoints[1].Value
        Color3Value.Changed:Connect(function(arg2) -- line: 40
            -- upvalues: u1 (copy)

            u1.Color = ColorSequence.new(arg2)
        end)
        v1 = { Rest = u1.Color, Value = Color3Value, Token = 0, Tween = nil }
        lookup[u1] = v1
    end

    v1.Token += 1
    local Token = v1.Token
    fadeTo(v1, u2, function() -- line: 49
        -- upvalues: v1 (ref), Token (copy), fadeTo (copy), u1 (copy), lookup (copy)

        task.delay(2, function() -- line: 50
            -- upvalues: v1 (ref), Token (copy), fadeTo (copy), u1 (copy), lookup (copy)

            if v1.Token ~= Token then
                return
            end

            fadeTo(v1, v1.Rest.Keypoints[1].Value, function() -- line: 52
                -- upvalues: v1 (ref), Token (copy), u1 (copy), lookup (copy)

                if v1.Token ~= Token then
                    return
                end

                u1.Color = v1.Rest
                v1.Value:Destroy()
                lookup[u1] = nil
            end)
        end)
    end)
end

local function onFlash(instance: userdata) -- line: 62
    -- upvalues: color (copy), color_1 (copy), flashBeam (copy)

    local choice = if instance:GetAttribute("BeamFlashGhost") then color else color_1
    local Lens = instance:FindFirstChild("Lens")
    local instance_1 = Lens and Lens:FindFirstChild("Beams")

    if instance_1 then
        for _, child in instance_1:GetChildren() do
            if child:IsA("Beam") then
                flashBeam(child, choice)
            end
        end
    end

    local Handle = instance:FindFirstChild("Handle")
    local instance = Handle and Handle:FindFirstChild("Attachments")
    local instance_1 = instance and instance:FindFirstChild("Attachment1")

    if instance_1 then
        for _, child in instance_1:GetChildren() do
            if child:IsA("ParticleEmitter") then
                flashBeam(child, choice)
            end
        end
    end
end

local function watch(u3: userdata) -- line: 86
    -- upvalues: lookup_1 (copy), onFlash (copy)

    if u3.Name ~= "Trail Camera" or lookup_1[u3] then
        return
    end

    lookup_1[u3] = true
    u3:GetAttributeChangedSignal("BeamFlash"):Connect(function() -- line: 89
        -- upvalues: onFlash (copy), u3 (copy)

        onFlash(u3)
    end)
end

Items.ChildAdded:Connect(watch)

for _, child in Items:GetChildren() do
    if child.Name == "Trail Camera" and not lookup_1[child] then
        lookup_1[child] = true
        child:GetAttributeChangedSignal("BeamFlash"):Connect(function() -- line: 89
            -- upvalues: onFlash (copy), child (copy)

            onFlash(child)
        end)
    end
end
