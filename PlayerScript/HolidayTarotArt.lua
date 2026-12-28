-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local CollectionService = game:GetService("CollectionService")
do
    local clockTime = os.clock()

    while _G.Settings == nil and os.clock() - clockTime < 10 do
        task.wait()
    end
end

local function holidayArtDisabled() -- line: 10
    local Settings = _G.Settings

    return Settings ~= nil and Settings.HolidayTarotArt == false
end

local function restore(u1: userdata) -- line: 15
    -- upvalues: holidayArtDisabled (copy)

    if not holidayArtDisabled() then
        return
    end

    local BaseImage = u1:GetAttribute("BaseImage")

    if typeof(BaseImage) ~= "string" or u1.Image == BaseImage then
        return
    end

    u1.Image = BaseImage
end

local function onTagAdded(instance: userdata) -- line: 26
    -- upvalues: restore (copy), holidayArtDisabled (copy)

    if not instance:IsA("ImageLabel") then
        return
    end

    restore(instance)
    instance:GetAttributeChangedSignal("BaseImage"):Connect(function() -- line: 31
        -- upvalues: instance (copy), holidayArtDisabled (copy)

        if not holidayArtDisabled() then
            return
        end

        local BaseImage = instance:GetAttribute("BaseImage")

        if typeof(BaseImage) == "string" then
            if instance.Image == BaseImage then
                return
            end

            instance.Image = BaseImage
        end
    end)
    instance:GetPropertyChangedSignal("Image"):Connect(function() -- line: 34
        -- upvalues: instance (copy), holidayArtDisabled (copy)

        if not holidayArtDisabled() then
            return
        end

        local BaseImage = instance:GetAttribute("BaseImage")

        if typeof(BaseImage) == "string" then
            if instance.Image == BaseImage then
                return
            end

            instance.Image = BaseImage
        end
    end)
end

CollectionService:GetInstanceAddedSignal("TarotHolidayArt"):Connect(onTagAdded)

for _, tagged in CollectionService:GetTagged("TarotHolidayArt") do
    onTagAdded(tagged)
end

require(
    game:GetService("ReplicatedStorage"):WaitForChild("ReplicatedModules"):WaitForChild(
        "LiveSettings"
    )
).Changed:Connect(function(s1: string) -- line: 47
    -- upvalues: CollectionService (copy), restore (copy)

    if s1 ~= "HolidayTarotArt" then
        return
    end

    for _, tagged in CollectionService:GetTagged("TarotHolidayArt") do
        if tagged:IsA("ImageLabel") then
            restore(tagged)
        end
    end
end)
