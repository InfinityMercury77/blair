-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local RunService = game:GetService("RunService")
local ServerStorage = game:GetService("ServerStorage")
local t1 = {}
t1.DEFAULT_KEY = "van_def"
t1.Skins = {
    {
        SkinName = "Default",
        Name = "Default",
        Rarity = "Common",
        Key = "van_def",
        Free = true,
        Description = "The standard Blair investigation van."
    },
    {
        SkinName = "Mail Delivery",
        Name = "Mail Truck",
        Rarity = 2,
        Key = "van_mail",
        Description = "A postal delivery makeover for the investigation van."
    },
    {
        SkinName = "Backrooms",
        Name = "Backrooms",
        Rarity = 2,
        Key = "van_backrooms",
        Description = "An anomaly in of itself, the van meets the backrooms."
    },
    {
        SkinName = "Golden",
        Name = "Golden",
        Rarity = 3,
        Key = "van_golden",
        Description = "Materialistic and extravagent, perfect for royalty."
    },
    {
        SkinName = "Mysterious",
        Name = "Mysterious",
        Rarity = 3,
        Key = "van_mystery",
        Description = "The most mysterious Blair investigation van."
    },
    {
        SkinName = "Christmas Tree Farm",
        Name = "Christmas Tree Farm",
        Rarity = 3,
        Key = "van_christmas_tree_farm",
        Description = "Season's Grievings, this van is the perfect way to get into the festive feeling!"
    },
    {
        SkinName = "Gift Wrapped",
        Name = "Gift Wrapped",
        Rarity = 2,
        Key = "van_gift_wrapped",
        Description = "I hope its a puppy!"
    },
    {
        SkinName = "Silly's Mobile Pizzeria",
        Name = "Silly's Mobile Pizzeria",
        Rarity = 3,
        Key = "van_silly_s_mobile_pizzeria",
        Description = "Delivering the silliest pizza in only one take.."
    }
}
t1.Rarities = {
    Common = { nil, Color3.fromRGB(26, 26, 26), 5 },
    Uncommon = { "⭐", Color3.fromRGB(4, 211, 90), 4 },
    Rare = { "⭐⭐", Color3.fromRGB(10, 114, 211), 3 },
    Epic = { "⭐⭐⭐", Color3.fromRGB(125, 27, 211), 2 },
    ["Event"] = { "Event", Color3.fromRGB(203, 49, 49), 1 },
    Special = { "Special", Color3.fromRGB(203, 103, 103), 1 },
    Developer = { "In testing", Color3.fromRGB(0, 200, 200), 6 }
}

function t1.FindSkinByKey(s1: string) -- line: 87
    -- upvalues: t1 (copy)

    for _, val in t1.Skins do
        if val.Key == s1 then
            return val
        end
    end

    return nil
end

t1.ApplyFunctions = {
    PaintVanSkin = function(u1: userdata, s2: string) --[[ PaintVanSkin ]] -- line: 98
        -- upvalues: RunService (copy), t1 (copy), ServerStorage (copy)

        assert(RunService:IsServer(), "Function can only be executed from the server")
        local skinByKey = t1.FindSkinByKey(s2)
        assert(skinByKey, "Requested van skin key does not exist: " .. tostring(s2))

        if skinByKey.SkinName == "Default" then
            return true
        end

        local instance = ServerStorage:FindFirstChild("Vans") or ServerStorage:FindFirstChild(
            "VansSkins"
        )
        local instance_1 = instance and instance:FindFirstChild("Skins")

        if not instance_1 then
            return false
        end

        local firstChild = instance_1:FindFirstChild(skinByKey.SkinName)

        if not firstChild then
            return false
        end

        require(firstChild)(u1, t1.ApplyFunctions)

        return true
    end
}

return t1
