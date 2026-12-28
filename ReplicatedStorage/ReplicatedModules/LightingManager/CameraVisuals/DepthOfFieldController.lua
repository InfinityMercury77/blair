-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local t1 = {}

function t1.new(self) -- line: 11
    -- upvalues: Lighting (copy), TweenService (copy)

    local instance
    local track

    local function apply() -- line: 15
        -- upvalues: track (ref), instance (ref), Lighting (copy), self (copy), TweenService (copy)

        if track then
            track:Cancel()
            track = nil
        end

        if not instance or not instance.Parent then
            instance = Instance.new("DepthOfFieldEffect")
            instance.Parent = Lighting
            instance.FocusDistance = self.FocusDistance
            instance.InFocusRadius = self.InFocusRadius
            instance.NearIntensity = self.NearIntensity
            instance.FarIntensity = 0
            instance.Enabled = true
            instance.Name = self.Name
        end

        instance.Enabled = true
        instance.NearIntensity = self.NearIntensity
        instance.FarIntensity = self.ActiveFarIntensity
        track = TweenService:Create(
            instance,
            TweenInfo.new(self.TweenDuration, Enum.EasingStyle.Linear),
            { NearIntensity = self.NearIntensity, FarIntensity = self.ActiveFarIntensity }
        )
        track:Play()
        track.Completed:Connect(function() -- line: 45
            -- upvalues: track (ref)

            track = nil
        end)
    end

    local function remove(callback) -- line: 50
        -- upvalues: track (ref), instance (ref), TweenService (copy), self (copy)

        if track then
            track:Cancel()
            track = nil
        end

        if not instance then
            return
        end

        local track_1 = TweenService:Create(
            instance,
            TweenInfo.new(self.TweenDuration, Enum.EasingStyle.Linear),
            { NearIntensity = self.NearIntensity, FarIntensity = 0 }
        )
        track = track_1
        task.spawn(function() -- line: 70
            -- upvalues: track (ref), track_1 (copy), instance (ref), callback (copy), self (copy)

            while track == track_1 and instance do
                if callback() then
                    track_1:Cancel()
                    track = nil

                    if instance and instance.Parent then
                        instance.NearIntensity = self.NearIntensity
                        instance.FarIntensity = self.ActiveFarIntensity
                    end

                    return
                end

                task.wait(self.ReTogglePollInterval)
            end
        end)
        track_1:Play()
        track_1.Completed:Connect(function() -- line: 86
            -- upvalues: callback (copy), instance (ref), track (ref), track_1 (copy)

            if not callback() and instance and instance.Parent then
                instance:Destroy()
                instance = nil
            end

            if track == track_1 then
                track = nil
            end
        end)
    end

    local function forceRemove() -- line: 97
        -- upvalues: track (ref), instance (ref)

        if track then
            track:Cancel()
            track = nil
        end

        if instance then
            if instance.Parent then
                instance:Destroy()
            end

            instance = nil
        end
    end

    return { apply = apply, remove = remove, forceRemove = forceRemove }
end

return t1
