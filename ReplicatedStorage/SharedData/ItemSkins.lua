-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local RunService = game:GetService("RunService")
local ServerStorage = game:GetService("ServerStorage")
local dictionary = {
    Skins = {
        {
            ToolName = "EMF Reader",
            SkinName = "Default",
            Rarity = "Common",
            Key = "emf_def",
            Free = true
        },
        {
            ToolName = "Thermometer",
            SkinName = "Default",
            Rarity = "Common",
            Key = "the_def",
            Free = true
        },
        {
            ToolName = "Spirit Box",
            SkinName = "Default",
            Rarity = "Common",
            Key = "sb_def",
            Free = true
        },
        {
            ToolName = "Video Camera",
            SkinName = "Default",
            Rarity = "Common",
            Key = "vc_def",
            Free = true
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Default",
            Rarity = "Common",
            Key = "wb_def",
            Free = true
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Default",
            Rarity = "Common",
            Key = "sf_def",
            Free = true
        },
        {
            ToolName = "Flashlight",
            SkinName = "Default",
            Rarity = "Common",
            Key = "fl_def",
            Free = true
        },
        {
            ToolName = "UV Light",
            SkinName = "Default",
            Rarity = "Common",
            Key = "uv_def",
            Free = true
        },
        {
            ToolName = "Photo Camera",
            SkinName = "Default",
            Rarity = "Common",
            Key = "pc_def",
            Free = true
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Default",
            Rarity = "Common",
            Key = "mic_def",
            Free = true
        },
        { ToolName = "Salt", SkinName = "Default", Rarity = "Common", Key = "sa_def", Free = true },
        {
            ToolName = "Crucifix",
            SkinName = "Default",
            Rarity = "Common",
            Key = "cr_def",
            Free = true
        },
        {
            ToolName = "Sanity Soda",
            SkinName = "Default",
            Rarity = "Common",
            Key = "ss_def",
            Free = true
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Default",
            Rarity = "Common",
            Key = "ib_def",
            Free = true
        },
        {
            ToolName = "Lighter",
            SkinName = "Default",
            Rarity = "Common",
            Key = "li_def",
            Free = true
        },
        {
            ToolName = "Trail Camera",
            SkinName = "Default",
            Rarity = "Common",
            Key = "tc_def",
            Free = true
        },
        {
            ToolName = "GlowStick",
            SkinName = "Default",
            Rarity = "Common",
            Key = "glow_def",
            Free = true
        },
        {
            ToolName = "SLS Camera",
            SkinName = "Default",
            Rarity = "Common",
            Key = "sls_def",
            Free = true
        },
        { ToolName = "Crucifix", SkinName = "Classic", Rarity = 1, Key = "cr_classic" },
        { ToolName = "Crucifix", SkinName = "Krampus", Rarity = "Epic", Key = "cr_krampus" },
        { ToolName = "Crucifix", SkinName = "EarthDay", Rarity = "Event", Key = "cr_earthday1" },
        { ToolName = "Crucifix", SkinName = "EarthDay2", Rarity = "Event", Key = "cr_earthday2" },
        { ToolName = "Crucifix", SkinName = "RGB", Rarity = 3, Key = "cr_rgb" },
        { ToolName = "Crucifix", SkinName = "Golden", Rarity = 3, Key = "cr_golden" },
        {
            ToolName = "Crucifix",
            SkinName = "Fall Harvest",
            Rarity = "Rare",
            Key = "cr_fallharvest"
        },
        {
            ToolName = "Crucifix",
            SkinName = "Halloween 2024",
            Rarity = "Rare",
            Key = "cr_halloween2024"
        },
        {
            ToolName = "Crucifix",
            SkinName = "Thanksgiving 2024",
            Rarity = "Event",
            Key = "cr_thanksgiving2024"
        },
        { ToolName = "Crucifix", SkinName = "Rye's Crucifix", Rarity = 4, Key = "cr_rye" },
        { ToolName = "Crucifix", SkinName = "Gift Wrapped", Rarity = 2, Key = "cr_gifted" },
        { ToolName = "Crucifix", SkinName = "Winter Crucifix", Rarity = 2, Key = "cr_winter" },
        { ToolName = "Crucifix", SkinName = "New Year's Crucifix", Rarity = 2, Key = "cr_newyears" },
        { ToolName = "Crucifix", SkinName = "Blair Crucifix", Rarity = 2, Key = "cr_blair" },
        {
            ToolName = "Crucifix",
            SkinName = "Valentines 2025 Crucifix",
            Rarity = 3,
            Key = "cr_valentines2025"
        },
        { ToolName = "Crucifix", SkinName = "Shamrock Crucifix", Rarity = 2, Key = "cr_stpatricks" },
        { ToolName = "Crucifix", SkinName = "Springtime", Rarity = 2, Key = "cr_spring" },
        {
            ToolName = "Crucifix",
            SkinName = "Chocolate Crucifix",
            Rarity = 2,
            Key = "cr_easter2025"
        },
        { ToolName = "Crucifix", SkinName = "Anchor", Rarity = 3, Key = "cr_deepsea" },
        { ToolName = "Crucifix", SkinName = "Pretzel", Rarity = 3, Key = "cr_food" },
        {
            ToolName = "Crucifix",
            SkinName = "Claudzilla's Uhm. Uhhh...",
            Rarity = 3,
            Key = "cr_claud"
        },
        { ToolName = "Crucifix", SkinName = "Missing Texture", Rarity = 2, Key = "cr_nil" },
        { ToolName = "Crucifix", SkinName = "Gothique", Rarity = 3, Key = "cr_gothique" },
        { ToolName = "Crucifix", SkinName = "Rare Mammot", Rarity = 3, Key = "cr_raremammot" },
        { ToolName = "Crucifix", SkinName = "Demonic", Rarity = 3, Key = "cr_demonic" },
        { ToolName = "Crucifix", SkinName = "Gingerbread", Rarity = 3, Key = "cr_gingerbread" },
        { ToolName = "Crucifix", SkinName = "Winter Spirit", Rarity = 3, Key = "cr_winterspirit" },
        { ToolName = "Crucifix", SkinName = "Sweet Hearts", Rarity = 3, Key = "cr_sweethearts" },
        { ToolName = "Crucifix", SkinName = "Xtra Pink", Rarity = 2, Key = "cr_xtrapink" },
        { ToolName = "Crucifix", SkinName = "Bonesy", Rarity = 2, Key = "cr_bonesy" },
        { ToolName = "Crucifix", SkinName = "Sweet As Honey", Rarity = 3, Key = "cr_sah" },
        { ToolName = "Crucifix", SkinName = "Boneyard", Rarity = 2, Key = "cr_boneyard" },
        { ToolName = "Crucifix", SkinName = "Geometric Luxury", Rarity = 2, Key = "cr_luxury" },
        { ToolName = "Crucifix", SkinName = "Camo", Rarity = 2, Key = "cr_camo" },
        { ToolName = "Crucifix", SkinName = "Haunted Wood", Rarity = 2, Key = "cr_hauntedwood" },
        { ToolName = "Crucifix", SkinName = "Pink Picnic", Rarity = 2, Key = "cr_pinkpicnic" },
        { ToolName = "Crucifix", SkinName = "Black Gold Marble", Rarity = 2, Key = "cr_blackgold" },
        { ToolName = "Crucifix", SkinName = "Radioactive", Rarity = 2, Key = "cr_radioactive" },
        { ToolName = "Crucifix", SkinName = "5th Blairversary", Rarity = 3, Key = "cr_5blair" },
        { ToolName = "Crucifix", SkinName = "Perfectly Pink", Rarity = 3, Key = "cr_perfectlypink" },
        { ToolName = "Crucifix", SkinName = "Black Out", Rarity = 3, Key = "cr_blackout" },
        { ToolName = "Crucifix", SkinName = "Homesteader", Rarity = 2, Key = "cr_homesteader" },
        { ToolName = "Crucifix", SkinName = "Special Fan", Rarity = 2, Key = "cr_specialfan" },
        { ToolName = "Crucifix", SkinName = "Backrooms", Rarity = 2, Key = "cr_backrooms" },
        { ToolName = "Crucifix", SkinName = "Favored By The Heavens", Rarity = 3, Key = "cr_fbth" },
        { ToolName = "Crucifix", SkinName = "Sweet Dreams", Rarity = 3, Key = "cr_sd" },
        {
            ToolName = "Crucifix",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "cr_orangeandblack"
        },
        { ToolName = "Crucifix", SkinName = "Blairtober", Rarity = 3, Key = "cr_blairtober" },
        { ToolName = "Crucifix", SkinName = "Low Poly", Rarity = 3, Key = "cr_lowpoly" },
        { ToolName = "Crucifix", SkinName = "Noise", Rarity = 1, Key = "cr_noise" },
        { ToolName = "Crucifix", SkinName = "Wanwood", Rarity = 1, Key = "cr_wanwood" },
        { ToolName = "Crucifix", SkinName = "Bluesteel", Rarity = 1, Key = "cr_bluesteel" },
        { ToolName = "Crucifix", SkinName = "Frutiger Aero", Rarity = 1, Key = "cr_frutigeraero" },
        { ToolName = "Crucifix", SkinName = "Galactic", Rarity = 2, Key = "cr_galactic" },
        { ToolName = "Crucifix", SkinName = "Deep Space", Rarity = 2, Key = "cr_deepspace" },
        {
            ToolName = "Crucifix",
            SkinName = "Weird Stretchy Thing",
            Rarity = 4,
            Key = "cr_whatisthis"
        },
        { ToolName = "Crucifix", SkinName = "King Arthur's Sword", Rarity = 3, Key = "cr_sword" },
        {
            ToolName = "Crucifix",
            SkinName = "Twelve Nights",
            Rarity = "Event",
            Key = "cr_twelvenights"
        },
        { ToolName = "EMF Reader", SkinName = "Test Skin", Rarity = "Developer", Key = "emf_test" },
        { ToolName = "EMF Reader", SkinName = "Cyber", Rarity = "Epic", Key = "emf_cyber" },
        {
            ToolName = "EMF Reader",
            SkinName = "Interference",
            Rarity = "Event",
            Key = "emf_interference"
        },
        { ToolName = "EMF Reader", SkinName = "Valentine", Rarity = 2, Key = "emf_valentine" },
        { ToolName = "EMF Reader", SkinName = "Easter", Rarity = "Event", Key = "emf_easter" },
        {
            ToolName = "EMF Reader",
            SkinName = "Redemption",
            Rarity = "Developer",
            Key = "emf_redemption"
        },
        {
            ToolName = "EMF Reader",
            SkinName = "Military Camo",
            Rarity = "Event",
            Key = "emf_militarycamo"
        },
        {
            ToolName = "EMF Reader",
            SkinName = "Spooky Spirit",
            Rarity = "Developer",
            Key = "emf_spookyspirit"
        },
        {
            ToolName = "EMF Reader",
            SkinName = "Pumpkin Spirit",
            Rarity = "Epic",
            Key = "emf_pumpkinspirit"
        },
        { ToolName = "EMF Reader", SkinName = "Candy Cane", Rarity = "Epic", Key = "emf_candycane" },
        { ToolName = "EMF Reader", SkinName = "Krampus", Rarity = "Epic", Key = "emf_krampus" },
        { ToolName = "EMF Reader", SkinName = "EarthDay", Rarity = "Event", Key = "emf_earthday" },
        { ToolName = "EMF Reader", SkinName = "RGB", Rarity = 3, Key = "emf_rgb" },
        { ToolName = "EMF Reader", SkinName = "Summer", Rarity = "Epic", Key = "emf_summer" },
        { ToolName = "EMF Reader", SkinName = "Golden", Rarity = "Epic", Key = "emf_golden" },
        {
            ToolName = "EMF Reader",
            SkinName = "Rye's Classic EMF",
            Rarity = "Developer",
            Key = "emf_rye"
        },
        { ToolName = "EMF Reader", SkinName = "Cursed Flame", Rarity = "Epic", Key = "emf_cursed" },
        {
            ToolName = "EMF Reader",
            SkinName = "Halloween 2024",
            Rarity = "Rare",
            Key = "emf_halloween2024"
        },
        { ToolName = "EMF Reader", SkinName = "Wooden", Rarity = "Rare", Key = "emf_wooden" },
        { ToolName = "EMF Reader", SkinName = "Blood Moon", Rarity = "Rare", Key = "emf_bloodmoon" },
        { ToolName = "EMF Reader", SkinName = "Day of the Dead", Rarity = "Rare", Key = "emf_dotd" },
        { ToolName = "EMF Reader", SkinName = "Vintage", Rarity = 3, Key = "emf_vintage" },
        {
            ToolName = "EMF Reader",
            SkinName = "Thanksgiving 2024",
            Rarity = "Event",
            Key = "emf_thanksgiving2024"
        },
        { ToolName = "EMF Reader", SkinName = "PluginTest", Rarity = 4, Key = "emf_plugintest" },
        { ToolName = "EMF Reader", SkinName = "PluginTest2", Rarity = 4, Key = "emf_plugintest2" },
        { ToolName = "EMF Reader", SkinName = "PluginTest3", Rarity = 4, Key = "emf_plugintest3" },
        { ToolName = "EMF Reader", SkinName = "PluginTest4", Rarity = 4, Key = "emf_plugintest4" },
        { ToolName = "EMF Reader", SkinName = "PluginTest5", Rarity = 4, Key = "emf_plugintest5" },
        {
            ToolName = "EMF Reader",
            SkinName = "Festive Tree EMF Reader",
            Rarity = 3,
            Key = "emf_christmastree"
        },
        { ToolName = "EMF Reader", SkinName = "Gift Wrapped EMF", Rarity = 2, Key = "emf_gifted" },
        { ToolName = "EMF Reader", SkinName = "Winter EMF Reader", Rarity = 2, Key = "emf_winter" },
        { ToolName = "EMF Reader", SkinName = "Blair EMF Reader", Rarity = 2, Key = "emf_blair" },
        {
            ToolName = "EMF Reader",
            SkinName = "The Legendary Pizza EMF",
            Rarity = 3,
            Key = "emf_pizza"
        },
        {
            ToolName = "EMF Reader",
            SkinName = "Valentines 2025 EMF Reader",
            Rarity = 3,
            Key = "emf_valentines2025"
        },
        {
            ToolName = "EMF Reader",
            SkinName = "Clover EMF Reader",
            Rarity = 2,
            Key = "emf_stpatricks"
        },
        { ToolName = "EMF Reader", SkinName = "Toy Robot", Rarity = 4, Key = "emf_toyrobot" },
        { ToolName = "EMF Reader", SkinName = "Easter Egg", Rarity = 3, Key = "emf_easter2025" },
        { ToolName = "EMF Reader", SkinName = "Deep Sea", Rarity = 3, Key = "emf_deepsea" },
        { ToolName = "EMF Reader", SkinName = "Xtra Pink", Rarity = 2, Key = "emf_xtrapink" },
        { ToolName = "EMF Reader", SkinName = "French Fries", Rarity = 3, Key = "emf_food" },
        { ToolName = "EMF Reader", SkinName = "Missing Texture", Rarity = 2, Key = "emf_nil" },
        { ToolName = "EMF Reader", SkinName = "Gothique", Rarity = 3, Key = "emf_gothique" },
        { ToolName = "EMF Reader", SkinName = "Gingerbread", Rarity = 3, Key = "emf_gingerbread" },
        {
            ToolName = "EMF Reader",
            SkinName = "Winter Spirit",
            Rarity = 3,
            Key = "emf_winterspirit"
        },
        { ToolName = "EMF Reader", SkinName = "Sweet Hearts", Rarity = 3, Key = "emf_sweethearts" },
        { ToolName = "EMF Reader", SkinName = "Amalgam", Rarity = 2, Key = "emf_flesh" },
        { ToolName = "EMF Reader", SkinName = "Sweet As Honey", Rarity = 3, Key = "emf_sah" },
        { ToolName = "EMF Reader", SkinName = "Boneyard", Rarity = 2, Key = "emf_boneyard" },
        { ToolName = "EMF Reader", SkinName = "Geometric Luxury", Rarity = 2, Key = "emf_luxury" },
        { ToolName = "EMF Reader", SkinName = "Camo", Rarity = 2, Key = "emf_camo" },
        { ToolName = "EMF Reader", SkinName = "Haunted Wood", Rarity = 2, Key = "emf_hauntedwood" },
        { ToolName = "EMF Reader", SkinName = "Pink Picnic", Rarity = 2, Key = "emf_pinkpicnic" },
        {
            ToolName = "EMF Reader",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "emf_blackgold"
        },
        { ToolName = "EMF Reader", SkinName = "Radioactive", Rarity = 2, Key = "emf_radioactive" },
        { ToolName = "EMF Reader", SkinName = "5th Blairversary", Rarity = 3, Key = "emf_5blair" },
        { ToolName = "EMF Reader", SkinName = "Stupid Skin", Rarity = 3, Key = "emf_stupidskin" },
        {
            ToolName = "EMF Reader",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "emf_perfectlypink"
        },
        { ToolName = "EMF Reader", SkinName = "Black Out", Rarity = 3, Key = "emf_blackout" },
        { ToolName = "EMF Reader", SkinName = "Special Fan", Rarity = 2, Key = "emf_specialfan" },
        { ToolName = "EMF Reader", SkinName = "Backrooms", Rarity = 2, Key = "emf_backrooms" },
        {
            ToolName = "EMF Reader",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "emf_fbth"
        },
        { ToolName = "EMF Reader", SkinName = "World Cup 2026", Rarity = 2, Key = "emf_worldcup" },
        { ToolName = "EMF Reader", SkinName = "Sweet Dreams", Rarity = 3, Key = "emf_sd" },
        {
            ToolName = "EMF Reader",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "emf_orangeandblack"
        },
        { ToolName = "EMF Reader", SkinName = "Blairtober", Rarity = 3, Key = "emf_blairtober" },
        { ToolName = "EMF Reader", SkinName = "Noise", Rarity = 1, Key = "emf_noise" },
        { ToolName = "EMF Reader", SkinName = "Wanwood", Rarity = 1, Key = "emf_wanwood" },
        { ToolName = "EMF Reader", SkinName = "Bluesteel", Rarity = 1, Key = "emf_bluesteel" },
        {
            ToolName = "EMF Reader",
            SkinName = "Frutiger Aero",
            Rarity = 1,
            Key = "emf_frutigeraero"
        },
        { ToolName = "EMF Reader", SkinName = "Galactic", Rarity = 2, Key = "emf_galactic" },
        { ToolName = "EMF Reader", SkinName = "Deep Space", Rarity = 2, Key = "emf_deepspace" },
        { ToolName = "EMF Reader", SkinName = "Squishies", Rarity = 3, Key = "emf_squishy" },
        {
            ToolName = "EMF Reader",
            SkinName = "Twelve Nights",
            Rarity = "Event",
            Key = "emf_twelvenights"
        },
        { ToolName = "Flashlight", SkinName = "Classic", Rarity = 1, Key = "fl_classic" },
        { ToolName = "Flashlight", SkinName = "Snowman", Rarity = "Rare", Key = "fl_snowman" },
        { ToolName = "Flashlight", SkinName = "Golden", Rarity = "Epic", Key = "fl_golden" },
        {
            ToolName = "Flashlight",
            SkinName = "Summer Season",
            Rarity = "Epic",
            Key = "fl_summerseason"
        },
        { ToolName = "Flashlight", SkinName = "Corn Dog", Rarity = 3, Key = "fl_food" },
        { ToolName = "Flashlight", SkinName = "Missing Texture", Rarity = 2, Key = "fl_nil" },
        { ToolName = "Flashlight", SkinName = "White Rose", Rarity = 3, Key = "fl_gothique" },
        { ToolName = "Flashlight", SkinName = "Gingerbread", Rarity = 3, Key = "fl_gingerbread" },
        { ToolName = "Flashlight", SkinName = "Xtra Pink", Rarity = 2, Key = "fl_xtrapink" },
        { ToolName = "Flashlight", SkinName = "Sweet As Honey", Rarity = 3, Key = "fl_sah" },
        { ToolName = "Flashlight", SkinName = "Boneyard", Rarity = 2, Key = "fl_boneyard" },
        { ToolName = "Flashlight", SkinName = "Geometric Luxury", Rarity = 2, Key = "fl_luxury" },
        { ToolName = "Flashlight", SkinName = "Camo", Rarity = 2, Key = "fl_camo" },
        { ToolName = "Flashlight", SkinName = "Haunted Wood", Rarity = 2, Key = "fl_hauntedwood" },
        { ToolName = "Flashlight", SkinName = "Pink Picnic", Rarity = 2, Key = "fl_pinkpicnic" },
        {
            ToolName = "Flashlight",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "fl_blackgold"
        },
        { ToolName = "Flashlight", SkinName = "Radioactive", Rarity = 2, Key = "fl_radioactive" },
        { ToolName = "Flashlight", SkinName = "5th Blairversary", Rarity = 3, Key = "fl_5blair" },
        {
            ToolName = "Flashlight",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "fl_perfectlypink"
        },
        { ToolName = "Flashlight", SkinName = "Black Out", Rarity = 3, Key = "fl_blackout" },
        { ToolName = "Flashlight", SkinName = "Special Fan", Rarity = 2, Key = "fl_specialfan" },
        { ToolName = "Flashlight", SkinName = "Backrooms", Rarity = 2, Key = "fl_backrooms" },
        {
            ToolName = "Flashlight",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "fl_fbth"
        },
        { ToolName = "Flashlight", SkinName = "Sweet Dreams", Rarity = 3, Key = "fl_sd" },
        {
            ToolName = "Flashlight",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "fl_orangeandblack"
        },
        { ToolName = "Flashlight", SkinName = "Blairtober", Rarity = 3, Key = "fl_blairtober" },
        { ToolName = "Flashlight", SkinName = "Low Poly", Rarity = 3, Key = "fl_lowpoly" },
        { ToolName = "Flashlight", SkinName = "Noise", Rarity = 1, Key = "fl_noise" },
        { ToolName = "Flashlight", SkinName = "Wanwood", Rarity = 1, Key = "fl_wanwood" },
        { ToolName = "Flashlight", SkinName = "Bluesteel", Rarity = 1, Key = "fl_bluesteel" },
        { ToolName = "Flashlight", SkinName = "Frutiger Aero", Rarity = 1, Key = "fl_frutigeraero" },
        { ToolName = "Flashlight", SkinName = "Galactic", Rarity = 2, Key = "fl_galactic" },
        { ToolName = "Flashlight", SkinName = "Deep Space", Rarity = 2, Key = "fl_deepspace" },
        {
            ToolName = "Flashlight",
            SkinName = "Twelve Nights",
            Rarity = "Event",
            Key = "fl_twelvenights"
        },
        { ToolName = "Flashlight", SkinName = "Krampus", Rarity = "Epic", Key = "fl_krampus" },
        { ToolName = "Ghost Writing Book", SkinName = "Classic", Rarity = 1, Key = "wb_classic" },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Candy Cane",
            Rarity = "Epic",
            Key = "wb_candycane"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Krampus",
            Rarity = "Epic",
            Key = "wb_krampus"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Valentine",
            Rarity = 2,
            Key = "wb_valentine"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "EarthDay",
            Rarity = "Event",
            Key = "wb_earthday"
        },
        { ToolName = "Ghost Writing Book", SkinName = "RGB", Rarity = 3, Key = "wb_rgb" },
        { ToolName = "Ghost Writing Book", SkinName = "Summer", Rarity = "Epic", Key = "wb_summer" },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "IAmTheMoonWizard's Pop-up Book",
            Rarity = "Special",
            Key = "wb_popupbook"
        },
        { ToolName = "Ghost Writing Book", SkinName = "Xtra Pink", Rarity = 2, Key = "wb_xtrapink" },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Missing Texture",
            Rarity = 2,
            Key = "wb_nil"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Gingerbread",
            Rarity = 3,
            Key = "wb_gingerbread"
        },
        { ToolName = "Ghost Writing Book", SkinName = "Sweet As Honey", Rarity = 3, Key = "wb_sah" },
        { ToolName = "Ghost Writing Book", SkinName = "Boneyard", Rarity = 2, Key = "wb_boneyard" },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Geometric Luxury",
            Rarity = 2,
            Key = "wb_luxury"
        },
        { ToolName = "Ghost Writing Book", SkinName = "Camo", Rarity = 2, Key = "wb_camo" },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Haunted Wood",
            Rarity = 2,
            Key = "wb_hauntedwood"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Pink Picnic",
            Rarity = 2,
            Key = "wb_pinkpicnic"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "wb_blackgold"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Radioactive",
            Rarity = 2,
            Key = "wb_radioactive"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "5th Blairversary",
            Rarity = 3,
            Key = "wb_5blair"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "wb_perfectlypink"
        },
        { ToolName = "Ghost Writing Book", SkinName = "Black Out", Rarity = 3, Key = "wb_blackout" },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Evelyn's Diary",
            Rarity = 3,
            Key = "wb_homesteader"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Yureizilla",
            Rarity = 3,
            Key = "wb_yureizilla"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Special Fan",
            Rarity = 2,
            Key = "wb_specialfan"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Backrooms",
            Rarity = 2,
            Key = "wb_backrooms"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "wb_fbth"
        },
        { ToolName = "Ghost Writing Book", SkinName = "Sweet Dreams", Rarity = 3, Key = "wb_sd" },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "wb_orangeandblack"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Blairtober",
            Rarity = 3,
            Key = "wb_blairtober"
        },
        { ToolName = "Ghost Writing Book", SkinName = "Noise", Rarity = 1, Key = "wb_noise" },
        { ToolName = "Ghost Writing Book", SkinName = "Wanwood", Rarity = 1, Key = "wb_wanwood" },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Bluesteel",
            Rarity = 1,
            Key = "wb_bluesteel"
        },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Frutiger Aero",
            Rarity = 1,
            Key = "wb_frutigeraero"
        },
        { ToolName = "Ghost Writing Book", SkinName = "Galactic", Rarity = 2, Key = "wb_galactic" },
        {
            ToolName = "Ghost Writing Book",
            SkinName = "Deep Space",
            Rarity = 2,
            Key = "wb_deepspace"
        },
        { ToolName = "Ghost Writing Book", SkinName = "Squishies", Rarity = 3, Key = "wb_squishy" },
        { ToolName = "GlowStick", SkinName = "Orange", Rarity = "Rare", Key = "glow_orange" },
        { ToolName = "GlowStick", SkinName = "Blood Moon", Rarity = "Rare", Key = "glow_bloodmoon" },
        {
            ToolName = "GlowStick",
            SkinName = "Candy Cane Glowstick",
            Rarity = 2,
            Key = "glow_candycane"
        },
        {
            ToolName = "GlowStick",
            SkinName = "Green Glowstick",
            Rarity = 2,
            Key = "glow_stpatricks"
        },
        { ToolName = "GlowStick", SkinName = "Carrot", Rarity = 3, Key = "glow_easter2025" },
        { ToolName = "GlowStick", SkinName = "Seven Seas", Rarity = 3, Key = "glow_sotss" },
        { ToolName = "GlowStick", SkinName = "Xtra Pink", Rarity = 2, Key = "glow_xtrapink" },
        { ToolName = "GlowStick", SkinName = "Land Shark", Rarity = 4, Key = "glow_jeff" },
        {
            ToolName = "GlowStick",
            SkinName = "Water Balloon",
            Rarity = 2,
            Key = "glow_summerseason"
        },
        { ToolName = "GlowStick", SkinName = "Donut", Rarity = 3, Key = "glow_food" },
        { ToolName = "GlowStick", SkinName = "Gothique", Rarity = 3, Key = "glow_gothique" },
        { ToolName = "GlowStick", SkinName = "Gingerbread", Rarity = 3, Key = "glow_gingerbread" },
        { ToolName = "GlowStick", SkinName = "Snow Globe", Rarity = 2, Key = "glow_snowglobe" },
        {
            ToolName = "GlowStick",
            SkinName = "Winter Spirit",
            Rarity = 3,
            Key = "glow_winterspirit"
        },
        { ToolName = "GlowStick", SkinName = "Holy Jeff", Rarity = 3, Key = "glow_radiantjeff" },
        { ToolName = "GlowStick", SkinName = "Sweet Hearts", Rarity = 3, Key = "glow_sweethearts" },
        { ToolName = "GlowStick", SkinName = "Sweet As Honey", Rarity = 3, Key = "glow_sah" },
        { ToolName = "GlowStick", SkinName = "Boneyard", Rarity = 3, Key = "glow_boneyard" },
        { ToolName = "GlowStick", SkinName = "Radioactive", Rarity = 2, Key = "glow_radioactive" },
        { ToolName = "GlowStick", SkinName = "5th Blairversary", Rarity = 3, Key = "glow_5blair" },
        {
            ToolName = "GlowStick",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "glow_perfectlypink"
        },
        { ToolName = "GlowStick", SkinName = "Black Out", Rarity = 3, Key = "glow_blackout" },
        { ToolName = "GlowStick", SkinName = "Special Fan", Rarity = 2, Key = "glow_specialfan" },
        { ToolName = "GlowStick", SkinName = "Backrooms", Rarity = 2, Key = "glow_backrooms" },
        {
            ToolName = "GlowStick",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "glow_fbth"
        },
        { ToolName = "GlowStick", SkinName = "Sweet Dreams", Rarity = 3, Key = "glow_sd" },
        {
            ToolName = "GlowStick",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "glow_orangeandblack"
        },
        { ToolName = "GlowStick", SkinName = "Blairtober", Rarity = 3, Key = "glow_blairtober" },
        { ToolName = "GlowStick", SkinName = "Squishies", Rarity = 3, Key = "glow_squishy" },
        { ToolName = "Incense Burner", SkinName = "Santa", Rarity = "Epic", Key = "ib_santa" },
        { ToolName = "Incense Burner", SkinName = "Easter", Rarity = "Event", Key = "ib_easter" },
        { ToolName = "Incense Burner", SkinName = "RGB", Rarity = "Epic", Key = "ib_rgb" },
        {
            ToolName = "Incense Burner",
            SkinName = "Hyper's Axolotl",
            Rarity = "Special",
            Key = "ib_axolotl"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "CodedMoral's Ruby",
            Rarity = "Special",
            Key = "ib_ruby"
        },
        { ToolName = "Incense Burner", SkinName = "Golden", Rarity = "Epic", Key = "ib_golden" },
        {
            ToolName = "Incense Burner",
            SkinName = "Cursed Flame",
            Rarity = "Epic",
            Key = "ib_cursed"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Friday the 13th",
            Rarity = "Epic",
            Key = "ib_friday13"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Halloween 2024",
            Rarity = "Rare",
            Key = "ib_halloween2024"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Fall Harvest",
            Rarity = "Rare",
            Key = "ib_fallharvest"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Grandma's Cane",
            Rarity = "Epic",
            Key = "ib_grandma"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Thanksgiving 2024",
            Rarity = "Event",
            Key = "ib_thanksgiving2024"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Present Incense Burner",
            Rarity = 2,
            Key = "ib_christmas2024"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Present Incense Burner 2",
            Rarity = 2,
            Key = "ib_christmas20242"
        },
        { ToolName = "Incense Burner", SkinName = "Festive", Rarity = 3, Key = "ib_festive" },
        {
            ToolName = "Incense Burner",
            SkinName = "Disco Ball Incense Burner",
            Rarity = 3,
            Key = "ib_newyears"
        },
        { ToolName = "Incense Burner", SkinName = "Jan's Guitar", Rarity = 3, Key = "ib_janguitar" },
        { ToolName = "Incense Burner", SkinName = "Amalgam", Rarity = 2, Key = "ib_amalgam" },
        {
            ToolName = "Incense Burner",
            SkinName = "Blair Incense Burner",
            Rarity = 2,
            Key = "ib_blair"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Antique Lantern Incense Burner",
            Rarity = 3,
            Key = "ib_antique"
        },
        { ToolName = "Incense Burner", SkinName = "Bound Oni", Rarity = 3, Key = "ib_oni" },
        {
            ToolName = "Incense Burner",
            SkinName = "Pot O' Gold Incense Burner",
            Rarity = 3,
            Key = "ib_stpatricks"
        },
        { ToolName = "Incense Burner", SkinName = "Chocolate", Rarity = 2, Key = "ib_easter2025" },
        {
            ToolName = "Incense Burner",
            SkinName = "Easter Basket",
            Rarity = 3,
            Key = "ib_easter2025_2"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Dark Easter Basket",
            Rarity = 3,
            Key = "ib_easter2025_3"
        },
        { ToolName = "Incense Burner", SkinName = "RT's RGB", Rarity = 4, Key = "ib_rt" },
        { ToolName = "Incense Burner", SkinName = "Seven Seas", Rarity = 3, Key = "ib_sotss" },
        { ToolName = "Incense Burner", SkinName = "Deep Sea", Rarity = 3, Key = "ib_deepsea" },
        {
            ToolName = "Incense Burner",
            SkinName = "Summer Season",
            Rarity = 3,
            Key = "ib_summerseason"
        },
        { ToolName = "Incense Burner", SkinName = "Incense Burger", Rarity = 3, Key = "ib_food" },
        { ToolName = "Incense Burner", SkinName = "Missing Texture", Rarity = 2, Key = "ib_nil" },
        {
            ToolName = "Incense Burner",
            SkinName = "Candy Apple Boo Boo",
            Rarity = 3,
            Key = "ib_candyapple"
        },
        { ToolName = "Incense Burner", SkinName = "Gothique", Rarity = 3, Key = "ib_gothique" },
        { ToolName = "Incense Burner", SkinName = "Rye's Incense", Rarity = 4, Key = "ib_ryes" },
        { ToolName = "Incense Burner", SkinName = "Fortified Milk", Rarity = 4, Key = "ib_PEAK" },
        {
            ToolName = "Incense Burner",
            SkinName = "Gingerbread",
            Rarity = 3,
            Key = "ib_gingerbread"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Winter Spirit",
            Rarity = 3,
            Key = "ib_winterspirit"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Sweet Hearts",
            Rarity = 3,
            Key = "ib_sweethearts"
        },
        { ToolName = "Incense Burner", SkinName = "Sweet As Honey", Rarity = 3, Key = "ib_sah" },
        { ToolName = "Incense Burner", SkinName = "Boneyard", Rarity = 2, Key = "ib_boneyard" },
        {
            ToolName = "Incense Burner",
            SkinName = "Geometric Luxury",
            Rarity = 2,
            Key = "ib_luxury"
        },
        { ToolName = "Incense Burner", SkinName = "Camo", Rarity = 2, Key = "ib_camo" },
        {
            ToolName = "Incense Burner",
            SkinName = "Haunted Wood",
            Rarity = 2,
            Key = "ib_hauntedwood"
        },
        { ToolName = "Incense Burner", SkinName = "Pink Picnic", Rarity = 2, Key = "ib_pinkpicnic" },
        {
            ToolName = "Incense Burner",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "ib_blackgold"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Radioactive",
            Rarity = 2,
            Key = "ib_radioactive"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Disco Boo-Boo Doll",
            Rarity = 3,
            Key = "ib_5blair"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "5th Blairversary",
            Rarity = 3,
            Key = "ib_5blair2"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "ib_perfectlypink"
        },
        { ToolName = "Incense Burner", SkinName = "Black Out", Rarity = 3, Key = "ib_blackout" },
        { ToolName = "Incense Burner", SkinName = "Special Fan", Rarity = 2, Key = "ib_specialfan" },
        { ToolName = "Incense Burner", SkinName = "Backrooms", Rarity = 2, Key = "ib_backrooms" },
        {
            ToolName = "Incense Burner",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "ib_fbth"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "World Cup 2026",
            Rarity = 3,
            Key = "ib_worldcup"
        },
        { ToolName = "Incense Burner", SkinName = "Sweet Dreams", Rarity = 3, Key = "ib_sd" },
        {
            ToolName = "Incense Burner",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "ib_orangeandblack"
        },
        { ToolName = "Incense Burner", SkinName = "Blairtober", Rarity = 3, Key = "ib_blairtober" },
        { ToolName = "Incense Burner", SkinName = "Low Poly", Rarity = 3, Key = "ib_lowpoly" },
        { ToolName = "Incense Burner", SkinName = "Noise", Rarity = 1, Key = "ib_noise" },
        { ToolName = "Incense Burner", SkinName = "Wanwood", Rarity = 1, Key = "ib_wanwood" },
        { ToolName = "Incense Burner", SkinName = "Bluesteel", Rarity = 1, Key = "ib_bluesteel" },
        {
            ToolName = "Incense Burner",
            SkinName = "Frutiger Aero",
            Rarity = 1,
            Key = "ib_frutigeraero"
        },
        { ToolName = "Incense Burner", SkinName = "Galactic", Rarity = 2, Key = "ib_galactic" },
        { ToolName = "Incense Burner", SkinName = "Deep Space", Rarity = 2, Key = "ib_deepspace" },
        {
            ToolName = "Incense Burner",
            SkinName = "Boo-Boo Doll",
            Rarity = 2,
            Key = "ib_booboodoll"
        },
        {
            ToolName = "Incense Burner",
            SkinName = "Twelve Nights",
            Rarity = "Event",
            Key = "ib_twelvenights"
        },
        { ToolName = "Incense Burner", SkinName = "Krampus", Rarity = "Epic", Key = "ib_krampus" },
        {
            ToolName = "Incense Burner",
            SkinName = "Really Good Lawyer",
            Rarity = 3,
            Key = "ib_jacob"
        },
        { ToolName = "Lighter", SkinName = "Santa", Rarity = "Epic", Key = "li_santa" },
        { ToolName = "Lighter", SkinName = "RGB", Rarity = "Epic", Key = "li_rgb" },
        { ToolName = "Lighter", SkinName = "Golden", Rarity = "Epic", Key = "li_golden" },
        { ToolName = "Lighter", SkinName = "Vintage", Rarity = 3, Key = "li_vintage" },
        { ToolName = "Lighter", SkinName = "Cursed Flame", Rarity = "Epic", Key = "li_cursed" },
        { ToolName = "Lighter", SkinName = "Fall Harvest", Rarity = "Rare", Key = "li_fallharvest" },
        { ToolName = "Lighter", SkinName = "rt's Lighter", Rarity = 4, Key = "li_rt" },
        { ToolName = "Lighter", SkinName = "Blood Moon", Rarity = "Rare", Key = "li_bloodmoon" },
        { ToolName = "Lighter", SkinName = "Gone Fishin'", Rarity = "Rare", Key = "li_fish" },
        {
            ToolName = "Lighter",
            SkinName = "Thanksgiving 2024",
            Rarity = "Event",
            Key = "li_thanksgiving2024"
        },
        {
            ToolName = "Lighter",
            SkinName = "Fairy Lights In a Jar",
            Rarity = 2,
            Key = "li_fairyjar"
        },
        { ToolName = "Lighter", SkinName = "Gift Wrapped Lighter", Rarity = 2, Key = "li_wrapped" },
        { ToolName = "Lighter", SkinName = "Winter Lantern", Rarity = 2, Key = "li_winter" },
        {
            ToolName = "Lighter",
            SkinName = "New Year's Star Lighter",
            Rarity = 3,
            Key = "li_newyears"
        },
        { ToolName = "Lighter", SkinName = "Sparkler Lighter", Rarity = 3, Key = "li_sparkler" },
        { ToolName = "Lighter", SkinName = "Xtra Pink", Rarity = 2, Key = "li_xtrapink" },
        { ToolName = "Lighter", SkinName = "Spring Lantern", Rarity = 3, Key = "li_spring" },
        { ToolName = "Lighter", SkinName = "Chocolate Bunny", Rarity = 2, Key = "li_easter2025" },
        { ToolName = "Lighter", SkinName = "Seven Seas", Rarity = 3, Key = "li_sotss" },
        { ToolName = "Lighter", SkinName = "Axolotl", Rarity = 3, Key = "li_hyper" },
        { ToolName = "Lighter", SkinName = "Sunset Lantern", Rarity = 3, Key = "li_summerseason" },
        { ToolName = "Lighter", SkinName = "Turkey Leg", Rarity = 3, Key = "li_food" },
        { ToolName = "Lighter", SkinName = "Missing Texture", Rarity = 2, Key = "li_nil" },
        { ToolName = "Lighter", SkinName = "Goth Lantern", Rarity = 3, Key = "li_gothique" },
        { ToolName = "Lighter", SkinName = "Gobel's Lighter", Rarity = 3, Key = "li_gob" },
        { ToolName = "Lighter", SkinName = "Gingerbread", Rarity = 3, Key = "li_gingerbread" },
        { ToolName = "Lighter", SkinName = "Winter Spirit", Rarity = 3, Key = "li_winterspirit" },
        { ToolName = "Lighter", SkinName = "Sweet Hearts", Rarity = 3, Key = "li_sweethearts" },
        { ToolName = "Lighter", SkinName = "Sweet As Honey", Rarity = 3, Key = "li_sah" },
        { ToolName = "Lighter", SkinName = "Boneyard", Rarity = 2, Key = "li_boneyard" },
        { ToolName = "Lighter", SkinName = "Geometric Luxury", Rarity = 2, Key = "li_luxury" },
        { ToolName = "Lighter", SkinName = "Camo", Rarity = 2, Key = "li_camo" },
        { ToolName = "Lighter", SkinName = "Haunted Wood", Rarity = 2, Key = "li_hauntedwood" },
        { ToolName = "Lighter", SkinName = "Pink Picnic", Rarity = 2, Key = "li_pinkpicnic" },
        { ToolName = "Lighter", SkinName = "Black Gold Marble", Rarity = 2, Key = "li_blackgold" },
        { ToolName = "Lighter", SkinName = "Radioactive", Rarity = 3, Key = "li_radioactive" },
        { ToolName = "Lighter", SkinName = "5th Blairversary", Rarity = 3, Key = "li_5blair" },
        { ToolName = "Lighter", SkinName = "Perfectly Pink", Rarity = 3, Key = "li_perfectlypink" },
        { ToolName = "Lighter", SkinName = "Black Out", Rarity = 3, Key = "li_blackout" },
        { ToolName = "Lighter", SkinName = "Homesteader", Rarity = 2, Key = "li_homesteader" },
        { ToolName = "Lighter", SkinName = "Special Fan", Rarity = 2, Key = "li_specialfan" },
        { ToolName = "Lighter", SkinName = "Backrooms", Rarity = 2, Key = "li_backrooms" },
        { ToolName = "Lighter", SkinName = "Favored By The Heavens", Rarity = 3, Key = "li_fbth" },
        { ToolName = "Lighter", SkinName = "Bell's Lighter", Rarity = 3, Key = "li_bell" },
        { ToolName = "Lighter", SkinName = "Sweet Dreams", Rarity = 3, Key = "li_sd" },
        {
            ToolName = "Lighter",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "li_orangeandblack"
        },
        { ToolName = "Lighter", SkinName = "Blairtober", Rarity = 3, Key = "li_blairtober" },
        { ToolName = "Lighter", SkinName = "Low Poly", Rarity = 3, Key = "li_lowpoly" },
        { ToolName = "Lighter", SkinName = "Noise", Rarity = 1, Key = "li_noise" },
        { ToolName = "Lighter", SkinName = "Wanwood", Rarity = 1, Key = "li_wanwood" },
        { ToolName = "Lighter", SkinName = "Bluesteel", Rarity = 1, Key = "li_bluesteel" },
        { ToolName = "Lighter", SkinName = "Frutiger Aero", Rarity = 1, Key = "li_frutigeraero" },
        { ToolName = "Lighter", SkinName = "Galactic", Rarity = 2, Key = "li_galactic" },
        { ToolName = "Lighter", SkinName = "Deep Space", Rarity = 2, Key = "li_deepspace" },
        { ToolName = "Lighter", SkinName = "Boo-Boo Doll", Rarity = 2, Key = "li_booboo" },
        {
            ToolName = "Lighter",
            SkinName = "Twelve Nights",
            Rarity = "Event",
            Key = "li_twelvenights"
        },
        { ToolName = "Lighter", SkinName = "Dynamite", Rarity = 3, Key = "li_dynamite" },
        { ToolName = "Lighter", SkinName = "Krampus", Rarity = "Epic", Key = "li_krampus" },
        { ToolName = "Lighter", SkinName = "Really Good Lawyer", Rarity = 3, Key = "li_jacob" },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Screaming Spirit",
            Rarity = "Developer",
            Key = "mic_screamingspirit"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Candy Cane",
            Rarity = "Epic",
            Key = "mic_candycane"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Santa",
            Rarity = "Epic",
            Key = "mic_santa"
        },
        { ToolName = "Parabolic Microphone", SkinName = "RGB", Rarity = "Epic", Key = "mic_rgb" },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Summer",
            Rarity = "Epic",
            Key = "mic_summer"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Mach5566's KingSheep",
            Rarity = "Special",
            Key = "mic_kingsheep"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Golden",
            Rarity = "Epic",
            Key = "mic_golden"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Blood Moon",
            Rarity = "Rare",
            Key = "mic_bloodmoon"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Rye's Parabolic Microphone",
            Rarity = 4,
            Key = "mic_rye"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Winter Parabolic Microphone",
            Rarity = 2,
            Key = "mic_winter"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Valentines 2025",
            Rarity = 3,
            Key = "mic_valentines2025"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Xtra Pink",
            Rarity = 2,
            Key = "mic_xtrapink"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Leprechaun Detector 9000",
            Rarity = 2,
            Key = "mic_stpatricks"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Springtime",
            Rarity = 2,
            Key = "mic_spring"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Seven Seas",
            Rarity = 3,
            Key = "mic_sotss"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Deep Sea",
            Rarity = 3,
            Key = "mic_deepsea"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Summer Season",
            Rarity = 2,
            Key = "mic_summerseason"
        },
        { ToolName = "Parabolic Microphone", SkinName = "Ice Cream", Rarity = 3, Key = "mic_food" },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Missing Texture",
            Rarity = 2,
            Key = "mic_nil"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Gothique",
            Rarity = 3,
            Key = "mic_gothique"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Gingerbread",
            Rarity = 3,
            Key = "mic_gingerbread"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Winter Spirit",
            Rarity = 3,
            Key = "pm_winterspirit"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Sweet Hearts",
            Rarity = 3,
            Key = "pm_sweethearts"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Sweet As Honey",
            Rarity = 3,
            Key = "mic_sah"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Boneyard",
            Rarity = 2,
            Key = "mic_boneyard"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Geometric Luxury",
            Rarity = 2,
            Key = "mic_luxury"
        },
        { ToolName = "Parabolic Microphone", SkinName = "Camo", Rarity = 2, Key = "mic_camo" },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Haunted Wood",
            Rarity = 2,
            Key = "mic_hauntedwood"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Pink Picnic",
            Rarity = 2,
            Key = "mic_pinkpicnic"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "mic_blackgold"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Radioactive",
            Rarity = 2,
            Key = "mic_radioactive"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "5th Blairversary",
            Rarity = 3,
            Key = "mic_5blair"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "mic_perfectlypink"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Black Out",
            Rarity = 3,
            Key = "mic_blackout"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Special Fan",
            Rarity = 2,
            Key = "mic_specialfan"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Backrooms",
            Rarity = 2,
            Key = "mic_backrooms"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "pm_fbth"
        },
        { ToolName = "Parabolic Microphone", SkinName = "Sweet Dreams", Rarity = 3, Key = "mic_sd" },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "mic_orangeandblack"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Blairtober",
            Rarity = 3,
            Key = "mic_blairtober"
        },
        { ToolName = "Parabolic Microphone", SkinName = "Noise", Rarity = 1, Key = "mic_noise" },
        { ToolName = "Parabolic Microphone", SkinName = "Wanwood", Rarity = 1, Key = "mic_wanwood" },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Bluesteel",
            Rarity = 1,
            Key = "mic_bluesteel"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Frutiger Aero",
            Rarity = 1,
            Key = "mic_frutigeraero"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Galactic",
            Rarity = 2,
            Key = "mic_galactic"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Deep Space",
            Rarity = 2,
            Key = "mic_deepspace"
        },
        {
            ToolName = "Parabolic Microphone",
            SkinName = "Krampus",
            Rarity = "Epic",
            Key = "mic_krampus"
        },
        { ToolName = "Photo Camera", SkinName = "Santa", Rarity = "Epic", Key = "pc_santa" },
        { ToolName = "Photo Camera", SkinName = "Easter", Rarity = "Event", Key = "pc_easter" },
        { ToolName = "Photo Camera", SkinName = "RGB", Rarity = "Epic", Key = "pc_rgb" },
        {
            ToolName = "Photo Camera",
            SkinName = "Vintage Polteroid",
            Rarity = "Special",
            Key = "pc_vintage2"
        },
        {
            ToolName = "Photo Camera",
            SkinName = "Rye's Demon Camera",
            Rarity = "Developer",
            Key = "pc_rye"
        },
        {
            ToolName = "Photo Camera",
            SkinName = "Santa's Photo Camera",
            Rarity = 2,
            Key = "pc_christmas2024"
        },
        { ToolName = "Photo Camera", SkinName = "Gift Wrapped", Rarity = 2, Key = "pc_wrapped" },
        {
            ToolName = "Photo Camera",
            SkinName = "Winter Photo Camera",
            Rarity = 2,
            Key = "pc_winter"
        },
        { ToolName = "Photo Camera", SkinName = "Blair Photo Camera", Rarity = 2, Key = "pc_blair" },
        {
            ToolName = "Photo Camera",
            SkinName = "Vintage Photo Camera",
            Rarity = 3,
            Key = "pc_vintage"
        },
        {
            ToolName = "Photo Camera",
            SkinName = "Clover Photo Camera",
            Rarity = 2,
            Key = "pc_stpatricks"
        },
        { ToolName = "Photo Camera", SkinName = "Springtime", Rarity = 2, Key = "pc_spring" },
        { ToolName = "Photo Camera", SkinName = "Seven Seas", Rarity = 3, Key = "pc_sotss" },
        { ToolName = "Photo Camera", SkinName = "Breakfast", Rarity = 3, Key = "pc_food" },
        { ToolName = "Photo Camera", SkinName = "The Original", Rarity = 1, Key = "pc_original" },
        { ToolName = "Photo Camera", SkinName = "Missing Texture", Rarity = 2, Key = "pc_nil" },
        { ToolName = "Photo Camera", SkinName = "Skull", Rarity = 3, Key = "pc_gothique" },
        { ToolName = "Photo Camera", SkinName = "Gothique", Rarity = 3, Key = "pc_gothique2" },
        { ToolName = "Photo Camera", SkinName = "Gingerbread", Rarity = 3, Key = "pc_gingerbread" },
        {
            ToolName = "Photo Camera",
            SkinName = "Winter Spirit",
            Rarity = 3,
            Key = "pc_winterspirit"
        },
        { ToolName = "Photo Camera", SkinName = "Sweet Hearts", Rarity = 3, Key = "pc_sweethearts" },
        { ToolName = "Photo Camera", SkinName = "Xtra Pink", Rarity = 2, Key = "pc_xtrapink" },
        { ToolName = "Photo Camera", SkinName = "Sweet As Honey", Rarity = 3, Key = "pc_sah" },
        { ToolName = "Photo Camera", SkinName = "Boneyard", Rarity = 2, Key = "pc_boneyard" },
        { ToolName = "Photo Camera", SkinName = "Geometric Luxury", Rarity = 2, Key = "pc_luxury" },
        { ToolName = "Photo Camera", SkinName = "Camo", Rarity = 2, Key = "pc_camo" },
        { ToolName = "Photo Camera", SkinName = "Haunted Wood", Rarity = 2, Key = "pc_hauntedwood" },
        { ToolName = "Photo Camera", SkinName = "Pink Picnic", Rarity = 2, Key = "pc_pinkpicnic" },
        {
            ToolName = "Photo Camera",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "pc_blackgold"
        },
        { ToolName = "Photo Camera", SkinName = "radioactive", Rarity = 2, Key = "pc_radioactive" },
        { ToolName = "Photo Camera", SkinName = "5th Blairversary", Rarity = 3, Key = "pc_5blair" },
        {
            ToolName = "Photo Camera",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "pc_perfectlypink"
        },
        { ToolName = "Photo Camera", SkinName = "Black Out", Rarity = 3, Key = "pc_blackout" },
        { ToolName = "Photo Camera", SkinName = "Special Fan", Rarity = 2, Key = "pc_specialfan" },
        { ToolName = "Photo Camera", SkinName = "Backrooms", Rarity = 2, Key = "pc_backrooms" },
        {
            ToolName = "Photo Camera",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "pc_fbth"
        },
        { ToolName = "Photo Camera", SkinName = "Sweet Dreams", Rarity = 3, Key = "pc_sd" },
        {
            ToolName = "Photo Camera",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "pc_orangeandblack"
        },
        { ToolName = "Photo Camera", SkinName = "Blairtober", Rarity = 3, Key = "pc_blairtober" },
        { ToolName = "Photo Camera", SkinName = "Noise", Rarity = 1, Key = "pc_noise" },
        { ToolName = "Photo Camera", SkinName = "Wanwood", Rarity = 1, Key = "pc_wanwood" },
        { ToolName = "Photo Camera", SkinName = "Bluesteel", Rarity = 1, Key = "pc_bluesteel" },
        {
            ToolName = "Photo Camera",
            SkinName = "Frutiger Aero",
            Rarity = 1,
            Key = "pc_frutigeraero"
        },
        { ToolName = "Photo Camera", SkinName = "Galactic", Rarity = 2, Key = "pc_galactic" },
        { ToolName = "Photo Camera", SkinName = "Deep Space", Rarity = 2, Key = "pc_deepspace" },
        { ToolName = "Photo Camera", SkinName = "Boo-Boo Doll", Rarity = 2, Key = "pc_booboo" },
        {
            ToolName = "Photo Camera",
            SkinName = "Twelve Nights",
            Rarity = "Event",
            Key = "pc_twelvenights"
        },
        { ToolName = "Photo Camera", SkinName = "Krampus", Rarity = "Epic", Key = "pc_krampus" },
        { ToolName = "Salt", SkinName = "Krampus", Rarity = "Epic", Key = "sa_krampus" },
        { ToolName = "Salt", SkinName = "Summer", Rarity = "Epic", Key = "sa_summer" },
        { ToolName = "Salt", SkinName = "Summer2", Rarity = "Epic", Key = "sa_summer2" },
        {
            ToolName = "Salt",
            SkinName = "Halloween 2024 (Orange)",
            Rarity = "Rare",
            Key = "sa_halloween2024_1"
        },
        {
            ToolName = "Salt",
            SkinName = "Halloween 2024 (Purple)",
            Rarity = "Rare",
            Key = "sa_halloween2024_2"
        },
        {
            ToolName = "Salt",
            SkinName = "Halloween 2024 (Green)",
            Rarity = "Rare",
            Key = "sa_halloween2024_3"
        },
        {
            ToolName = "Salt",
            SkinName = "Halloween 2024 (Deluxe)",
            Rarity = "Rare",
            Key = "sa_halloween2024_4"
        },
        { ToolName = "Salt", SkinName = "Gift Wrapped", Rarity = 2, Key = "sa_wrapped" },
        {
            ToolName = "Salt",
            SkinName = "Valentines 2025 Salt",
            Rarity = 3,
            Key = "sa_valentines2025"
        },
        { ToolName = "Salt", SkinName = "Rye's Salt", Rarity = 4, Key = "sa_rye" },
        { ToolName = "Salt", SkinName = "Summer Season", Rarity = 2, Key = "sa_summerseason" },
        { ToolName = "Salt", SkinName = "Salt Shaker", Rarity = 3, Key = "sa_food" },
        { ToolName = "Salt", SkinName = "The Original", Rarity = 1, Key = "sa_original" },
        { ToolName = "Salt", SkinName = "Missing Texture", Rarity = 2, Key = "sa_nil" },
        { ToolName = "Salt", SkinName = "Holy Salt", Rarity = 3, Key = "sa_gothique" },
        { ToolName = "Salt", SkinName = "Gingerbread", Rarity = 3, Key = "sa_gingerbread" },
        { ToolName = "Salt", SkinName = "Winter Spirit", Rarity = 3, Key = "sa_winterspirit" },
        { ToolName = "Salt", SkinName = "Sweet Hearts", Rarity = 3, Key = "sa_sweethearts" },
        { ToolName = "Salt", SkinName = "Sweet As Honey", Rarity = 3, Key = "sa_sah" },
        { ToolName = "Salt", SkinName = "Boneyard", Rarity = 2, Key = "sa_boneyard" },
        { ToolName = "Salt", SkinName = "Geometric Luxury", Rarity = 2, Key = "sa_luxury" },
        { ToolName = "Salt", SkinName = "Camo", Rarity = 2, Key = "sa_camo" },
        { ToolName = "Salt", SkinName = "Haunted Wood", Rarity = 2, Key = "sa_hauntedwood" },
        { ToolName = "Salt", SkinName = "Pink Picnic", Rarity = 2, Key = "sa_pinkpicnic" },
        { ToolName = "Salt", SkinName = "Black Gold Marble", Rarity = 2, Key = "sa_blackgold" },
        { ToolName = "Salt", SkinName = "Radioactive", Rarity = 3, Key = "sa_radioactive" },
        { ToolName = "Salt", SkinName = "5th Blairversary", Rarity = 3, Key = "sa_5blair" },
        { ToolName = "Salt", SkinName = "Perfectly Pink", Rarity = 3, Key = "sa_perfectlypink" },
        { ToolName = "Salt", SkinName = "Black Out", Rarity = 3, Key = "sa_blackout" },
        { ToolName = "Salt", SkinName = "Special Fan", Rarity = 2, Key = "sa_specialfan" },
        { ToolName = "Salt", SkinName = "Backrooms", Rarity = 2, Key = "sa_backrooms" },
        { ToolName = "Salt", SkinName = "Favored By The Heavens", Rarity = 3, Key = "sa_fbth" },
        { ToolName = "Salt", SkinName = "Sweet Dreams", Rarity = 3, Key = "sa_sd" },
        { ToolName = "Salt", SkinName = "Orange and Black", Rarity = 2, Key = "sa_orangeandblack" },
        { ToolName = "Salt", SkinName = "Blairtober", Rarity = 3, Key = "sa_blairtober" },
        { ToolName = "Salt", SkinName = "Matcha", Rarity = 3, Key = "sa_matcha" },
        { ToolName = "Salt", SkinName = "Low Poly", Rarity = 3, Key = "sa_lowpoly" },
        { ToolName = "Salt", SkinName = "Noise", Rarity = 1, Key = "sa_noise" },
        { ToolName = "Salt", SkinName = "Wanwood", Rarity = 1, Key = "sa_wanwood" },
        { ToolName = "Salt", SkinName = "Bluesteel", Rarity = 1, Key = "sa_bluesteel" },
        { ToolName = "Salt", SkinName = "Frutiger Aero", Rarity = 1, Key = "sa_frutigeraero" },
        { ToolName = "Salt", SkinName = "Galactic", Rarity = 2, Key = "sa_galactic" },
        { ToolName = "Salt", SkinName = "Deep Space", Rarity = 2, Key = "sa_deepspace" },
        { ToolName = "Salt", SkinName = "Squishies", Rarity = 3, Key = "sa_squishy" },
        { ToolName = "Salt", SkinName = "Twelve Nights", Rarity = "Event", Key = "sa_twelvenights" },
        { ToolName = "Salt", SkinName = "Festive Dumpling", Rarity = 3, Key = "sa_xmassquishy" },
        { ToolName = "Sanity Soda", SkinName = "Snowman", Rarity = "Rare", Key = "ss_snowman" },
        { ToolName = "Sanity Soda", SkinName = "Krampus", Rarity = "Epic", Key = "ss_krampus" },
        { ToolName = "Sanity Soda", SkinName = "Summer", Rarity = "Epic", Key = "ss_summer" },
        { ToolName = "Sanity Soda", SkinName = "Jacob's Mug", Rarity = "Special", Key = "ss_jacob" },
        {
            ToolName = "Sanity Soda",
            SkinName = "Landon's Hamburger",
            Rarity = "Special",
            Key = "ss_hamburger"
        },
        {
            ToolName = "Sanity Soda",
            SkinName = "Rye's Diet Sanity",
            Rarity = "Developer",
            Key = "ss_rye"
        },
        {
            ToolName = "Sanity Soda",
            SkinName = "Witch's Brew",
            Rarity = "Rare",
            Key = "ss_halloween2024"
        },
        {
            ToolName = "Sanity Soda",
            SkinName = "Fall Harvest",
            Rarity = "Rare",
            Key = "ss_fallharvest"
        },
        {
            ToolName = "Sanity Soda",
            SkinName = "Thanksgiving 2024",
            Rarity = "Event",
            Key = "ss_thanksgiving2024"
        },
        {
            ToolName = "Sanity Soda",
            SkinName = "Boo Boo Doll Cookie",
            Rarity = 3,
            Key = "ss_booboodoll"
        },
        {
            ToolName = "Sanity Soda",
            SkinName = "Gingerbread Cookie",
            Rarity = 3,
            Key = "ss_christmas2024"
        },
        {
            ToolName = "Sanity Soda",
            SkinName = "Sparkling Apple Cider",
            Rarity = 3,
            Key = "ss_newyears"
        },
        { ToolName = "Sanity Soda", SkinName = "sanic", Rarity = 3, Key = "ss_sanic" },
        {
            ToolName = "Sanity Soda",
            SkinName = "Dr. Chuck Goryo",
            Rarity = 3,
            Key = "ss_chuckgoryo"
        },
        { ToolName = "Sanity Soda", SkinName = "Honey Jar", Rarity = 3, Key = "ss_honey" },
        {
            ToolName = "Sanity Soda",
            SkinName = "Marshmallow Treat",
            Rarity = 3,
            Key = "ss_easter2025"
        },
        { ToolName = "Sanity Soda", SkinName = "Cosmic Treat", Rarity = 3, Key = "ss_easter20252" },
        { ToolName = "Sanity Soda", SkinName = "Seven Seas", Rarity = 3, Key = "ss_sotss" },
        { ToolName = "Sanity Soda", SkinName = "Deep Sea", Rarity = 3, Key = "ss_deepsea" },
        { ToolName = "Sanity Soda", SkinName = "silly", Rarity = 3, Key = "ss_silly" },
        {
            ToolName = "Sanity Soda",
            SkinName = "Summer Season",
            Rarity = 3,
            Key = "ss_summerseason"
        },
        {
            ToolName = "Sanity Soda",
            SkinName = "Dinosaur Chicken Nuggets",
            Rarity = 3,
            Key = "ss_food"
        },
        {
            ToolName = "Sanity Soda",
            SkinName = "Dinosaur Chicken Nugget",
            Rarity = 3,
            Key = "ss_dinonugget"
        },
        {
            ToolName = "Sanity Soda",
            SkinName = "Gobel's Cosmic Dinosaur",
            Rarity = 3,
            Key = "ss_cosmicdino"
        },
        { ToolName = "Sanity Soda", SkinName = "Missing Texture", Rarity = 2, Key = "ss_nil" },
        {
            ToolName = "Sanity Soda",
            SkinName = "Bloxy Cola in a Cup",
            Rarity = 2,
            Key = "ss_redcup"
        },
        { ToolName = "Sanity Soda", SkinName = "Demon Vial", Rarity = 3, Key = "ss_gothique" },
        { ToolName = "Sanity Soda", SkinName = "Gingerbread", Rarity = 3, Key = "ss_gingerbread" },
        {
            ToolName = "Sanity Soda",
            SkinName = "Winter Spirit",
            Rarity = 3,
            Key = "ss_winterspirit"
        },
        { ToolName = "Sanity Soda", SkinName = "Sweet Hearts", Rarity = 3, Key = "ss_sweethearts" },
        { ToolName = "Sanity Soda", SkinName = "expunged", Rarity = 3, Key = "ss_expunged" },
        { ToolName = "Sanity Soda", SkinName = "Sweet As Honey", Rarity = 3, Key = "ss_sah" },
        { ToolName = "Sanity Soda", SkinName = "Boneyard", Rarity = 2, Key = "ss_boneyard" },
        { ToolName = "Sanity Soda", SkinName = "Geometric Luxury", Rarity = 2, Key = "ss_luxury" },
        { ToolName = "Sanity Soda", SkinName = "Camo", Rarity = 2, Key = "ss_camo" },
        { ToolName = "Sanity Soda", SkinName = "Haunted Wood", Rarity = 2, Key = "ss_hauntedwood" },
        { ToolName = "Sanity Soda", SkinName = "Pink Picnic", Rarity = 2, Key = "ss_pinkpicnic" },
        {
            ToolName = "Sanity Soda",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "ss_blackgold"
        },
        { ToolName = "Sanity Soda", SkinName = "Radioactive", Rarity = 3, Key = "ss_radioactive" },
        { ToolName = "Sanity Soda", SkinName = "5th Blairversary", Rarity = 3, Key = "ss_5blair" },
        { ToolName = "Sanity Soda", SkinName = "Classic", Rarity = 1, Key = "ss_classic" },
        { ToolName = "Sanity Soda", SkinName = "Gum Gum", Rarity = 3, Key = "ss_onepiece" },
        {
            ToolName = "Sanity Soda",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "ss_perfectlypink"
        },
        { ToolName = "Sanity Soda", SkinName = "Black Out", Rarity = 3, Key = "ss_blackout" },
        { ToolName = "Sanity Soda", SkinName = "Homesteader", Rarity = 2, Key = "ss_homesteader" },
        { ToolName = "Sanity Soda", SkinName = "Special Fan", Rarity = 2, Key = "ss_specialfan" },
        { ToolName = "Sanity Soda", SkinName = "Backrooms", Rarity = 2, Key = "ss_backrooms" },
        {
            ToolName = "Sanity Soda",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "ss_fbth"
        },
        { ToolName = "Sanity Soda", SkinName = "Sweet Dreams", Rarity = 3, Key = "ss_sd" },
        {
            ToolName = "Sanity Soda",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "ss_orangeandblack"
        },
        { ToolName = "Sanity Soda", SkinName = "Blairtober", Rarity = 3, Key = "ss_blairtober" },
        { ToolName = "Sanity Soda", SkinName = "Matcha", Rarity = 3, Key = "ss_matcha" },
        {
            ToolName = "Sanity Soda",
            SkinName = "Cheese Please",
            Rarity = 3,
            Key = "ss_cheeseplease"
        },
        { ToolName = "Sanity Soda", SkinName = "Area 51 Mug", Rarity = 3, Key = "ss_a51" },
        { ToolName = "Sanity Soda", SkinName = "Low Poly", Rarity = 3, Key = "ss_lowpoly" },
        { ToolName = "Sanity Soda", SkinName = "Noise", Rarity = 1, Key = "ss_noise" },
        { ToolName = "Sanity Soda", SkinName = "Wanwood", Rarity = 1, Key = "ss_wanwood" },
        { ToolName = "Sanity Soda", SkinName = "Bluesteel", Rarity = 1, Key = "ss_bluesteel" },
        {
            ToolName = "Sanity Soda",
            SkinName = "Frutiger Aero",
            Rarity = 1,
            Key = "ss_frutigeraero"
        },
        { ToolName = "Sanity Soda", SkinName = "Galactic", Rarity = 2, Key = "ss_galactic" },
        { ToolName = "Sanity Soda", SkinName = "Deep Space", Rarity = 2, Key = "ss_deepspace" },
        { ToolName = "Sanity Soda", SkinName = "Boo-Boo Juice", Rarity = 3, Key = "ss_boojuice" },
        { ToolName = "SLS Camera", SkinName = "Wither SLS Camera", Rarity = 4, Key = "sls_wither" },
        {
            ToolName = "SLS Camera",
            SkinName = "Thor's Hammer SLS Camera",
            Rarity = 3,
            Key = "sls_thorhammer"
        },
        {
            ToolName = "SLS Camera",
            SkinName = "Blue Lightning SLS Camera",
            Rarity = 2,
            Key = "sls_lightning"
        },
        { ToolName = "SLS Camera", SkinName = "White Marble", Rarity = 2, Key = "sls_whitemarble" },
        {
            ToolName = "SLS Camera",
            SkinName = "St. Patrick's Day SLS Camera",
            Rarity = 2,
            Key = "sls_stpatricks"
        },
        { ToolName = "SLS Camera", SkinName = "Springtime", Rarity = 2, Key = "sls_spring" },
        { ToolName = "SLS Camera", SkinName = "Seven Seas", Rarity = 3, Key = "sls_sotss" },
        { ToolName = "SLS Camera", SkinName = "Red Lobster", Rarity = 3, Key = "sls_redlobster" },
        { ToolName = "SLS Camera", SkinName = "Taco", Rarity = 3, Key = "sls_food" },
        { ToolName = "SLS Camera", SkinName = "Missing Texture", Rarity = 2, Key = "sls_nil" },
        { ToolName = "SLS Camera", SkinName = "Candelabra", Rarity = 3, Key = "sls_gothique" },
        { ToolName = "SLS Camera", SkinName = "Gingerbread", Rarity = 3, Key = "sls_gingerbread" },
        {
            ToolName = "SLS Camera",
            SkinName = "Winter Spirit",
            Rarity = 3,
            Key = "sls_winterspirit"
        },
        { ToolName = "SLS Camera", SkinName = "Sweet Hearts", Rarity = 3, Key = "sls_sweethearts" },
        { ToolName = "SLS Camera", SkinName = "Sweet As Honey", Rarity = 3, Key = "sls_sah" },
        { ToolName = "SLS Camera", SkinName = "Boneyard", Rarity = 2, Key = "sls_boneyard" },
        { ToolName = "SLS Camera", SkinName = "Geometric Luxury", Rarity = 2, Key = "sls_luxury" },
        { ToolName = "SLS Camera", SkinName = "Camo", Rarity = 2, Key = "sls_camo" },
        { ToolName = "SLS Camera", SkinName = "Haunted Wood", Rarity = 2, Key = "sls_hauntedwood" },
        { ToolName = "SLS Camera", SkinName = "Pink Picnic", Rarity = 2, Key = "sls_pinkpicnic" },
        {
            ToolName = "SLS Camera",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "sls_blackgold"
        },
        { ToolName = "SLS Camera", SkinName = "Radioactive", Rarity = 2, Key = "sls_radioactive" },
        { ToolName = "SLS Camera", SkinName = "5th Blairversary", Rarity = 3, Key = "sls_5blair" },
        {
            ToolName = "SLS Camera",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "sls_perfectlypink"
        },
        { ToolName = "SLS Camera", SkinName = "Black Out", Rarity = 3, Key = "sls_blackout" },
        { ToolName = "SLS Camera", SkinName = "Special Fan", Rarity = 2, Key = "sls_specialfan" },
        { ToolName = "SLS Camera", SkinName = "Backrooms", Rarity = 2, Key = "sls_backrooms" },
        {
            ToolName = "SLS Camera",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "sls_fbth"
        },
        { ToolName = "SLS Camera", SkinName = "Sweet Dreams", Rarity = 3, Key = "sls_sd" },
        {
            ToolName = "SLS Camera",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "sls_orangeandblack"
        },
        { ToolName = "SLS Camera", SkinName = "Blairtober", Rarity = 3, Key = "sls_blairtober" },
        { ToolName = "SLS Camera", SkinName = "Noise", Rarity = 1, Key = "sls_noise" },
        { ToolName = "SLS Camera", SkinName = "Wanwood", Rarity = 1, Key = "sls_wanwood" },
        { ToolName = "SLS Camera", SkinName = "Bluesteel", Rarity = 1, Key = "sls_bluesteel" },
        {
            ToolName = "SLS Camera",
            SkinName = "Frutiger Aero",
            Rarity = 1,
            Key = "sls_frutigeraero"
        },
        { ToolName = "SLS Camera", SkinName = "Galactic", Rarity = 2, Key = "sls_galactic" },
        { ToolName = "SLS Camera", SkinName = "Deep Space", Rarity = 2, Key = "sls_deepspace" },
        { ToolName = "SLS Camera", SkinName = "Game Console", Rarity = 3, Key = "sls_console" },
        { ToolName = "SLS Camera", SkinName = "Krampus", Rarity = "Epic", Key = "sls_krampus" },
        {
            ToolName = "Spirit Box",
            SkinName = "Angered Spirit",
            Rarity = "Developer",
            Key = "sb_angeredspirit"
        },
        { ToolName = "Spirit Box", SkinName = "Santa", Rarity = "Epic", Key = "sb_santa" },
        { ToolName = "Spirit Box", SkinName = "Valentine", Rarity = 2, Key = "sb_valentine" },
        { ToolName = "Spirit Box", SkinName = "Easter", Rarity = "Event", Key = "sb_easter" },
        { ToolName = "Spirit Box", SkinName = "EarthDay", Rarity = "Event", Key = "sb_earthday" },
        { ToolName = "Spirit Box", SkinName = "RGB", Rarity = "Epic", Key = "sb_rgb" },
        { ToolName = "Spirit Box", SkinName = "Byolx's Noob", Rarity = 3, Key = "sb_noob" },
        { ToolName = "Spirit Box", SkinName = "Golden", Rarity = "Epic", Key = "sb_golden" },
        { ToolName = "Spirit Box", SkinName = "Cursed Flame", Rarity = "Epic", Key = "sb_cursed" },
        {
            ToolName = "Spirit Box",
            SkinName = "Spirited",
            Rarity = "Rare",
            Key = "sb_halloween2024"
        },
        { ToolName = "Spirit Box", SkinName = "Wooden", Rarity = "Rare", Key = "sb_wooden" },
        { ToolName = "Spirit Box", SkinName = "Vintage", Rarity = 3, Key = "sb_vintage" },
        {
            ToolName = "Spirit Box",
            SkinName = "Thanksgiving 2024",
            Rarity = "Event",
            Key = "sb_thanksgiving2024"
        },
        {
            ToolName = "Spirit Box",
            SkinName = "Santacular Spirit Box",
            Rarity = 3,
            Key = "sb_santacular"
        },
        { ToolName = "Spirit Box", SkinName = "Blair Spirit Box", Rarity = 2, Key = "sb_blair" },
        { ToolName = "Spirit Box", SkinName = "Xtra Pink", Rarity = 2, Key = "sb_xtrapink" },
        { ToolName = "Spirit Box", SkinName = "Vocaloid Spirit Box", Rarity = 3, Key = "sb_miku" },
        {
            ToolName = "Spirit Box",
            SkinName = "St. Patrick's Spirit Box",
            Rarity = 2,
            Key = "sb_stpatricks"
        },
        {
            ToolName = "Spirit Box",
            SkinName = "Pink Yama-gotchi",
            Rarity = 3,
            Key = "sb_easter2025"
        },
        {
            ToolName = "Spirit Box",
            SkinName = "Blue Yama-gotchi",
            Rarity = 3,
            Key = "sb_easter20252"
        },
        { ToolName = "Spirit Box", SkinName = "The Demonitizer", Rarity = 3, Key = "sb_thehorse" },
        { ToolName = "Spirit Box", SkinName = "Seven Seas", Rarity = 3, Key = "sb_sotss" },
        { ToolName = "Spirit Box", SkinName = "Deep Sea", Rarity = 3, Key = "sb_deepsea" },
        { ToolName = "Spirit Box", SkinName = "Drive Thru Speaker", Rarity = 3, Key = "sb_food" },
        { ToolName = "Spirit Box", SkinName = "The Original", Rarity = 1, Key = "sb_original" },
        { ToolName = "Spirit Box", SkinName = "Missing Texture", Rarity = 2, Key = "sb_nil" },
        { ToolName = "Spirit Box", SkinName = "Gothique", Rarity = 3, Key = "sb_gothique" },
        { ToolName = "Spirit Box", SkinName = "Gingerbread", Rarity = 3, Key = "sb_gingerbread" },
        { ToolName = "Spirit Box", SkinName = "Winter Spirit", Rarity = 3, Key = "sb_winterspirit" },
        { ToolName = "Spirit Box", SkinName = "Sweet Hearts", Rarity = 3, Key = "sb_sweethearts" },
        { ToolName = "Spirit Box", SkinName = "Sweet As Honey", Rarity = 3, Key = "sb_sah" },
        { ToolName = "Spirit Box", SkinName = "Boneyard", Rarity = 2, Key = "sb_boneyard" },
        { ToolName = "Spirit Box", SkinName = "Geometric Luxury", Rarity = 2, Key = "sb_luxury" },
        { ToolName = "Spirit Box", SkinName = "Camo", Rarity = 2, Key = "sb_camo" },
        { ToolName = "Spirit Box", SkinName = "Haunted Wood", Rarity = 2, Key = "sb_hauntedwood" },
        { ToolName = "Spirit Box", SkinName = "Pink Picnic", Rarity = 2, Key = "sb_pinkpicnic" },
        {
            ToolName = "Spirit Box",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "sb_blackgold"
        },
        { ToolName = "Spirit Box", SkinName = "Radioactive", Rarity = 2, Key = "sb_radioactive" },
        { ToolName = "Spirit Box", SkinName = "5th Blairversary", Rarity = 3, Key = "sb_5blair" },
        { ToolName = "Spirit Box", SkinName = "Special Fan", Rarity = 2, Key = "sb_specialfan" },
        {
            ToolName = "Spirit Box",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "sb_perfectlypink"
        },
        { ToolName = "Spirit Box", SkinName = "Black Out", Rarity = 3, Key = "sb_blackout" },
        { ToolName = "Spirit Box", SkinName = "Backrooms", Rarity = 2, Key = "sb_backrooms" },
        {
            ToolName = "Spirit Box",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "sb_fbth"
        },
        { ToolName = "Spirit Box", SkinName = "Claudilus", Rarity = 3, Key = "sb_claudilus" },
        { ToolName = "Spirit Box", SkinName = "Sweet Dreams", Rarity = 3, Key = "sb_sd" },
        {
            ToolName = "Spirit Box",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "sb_orangeandblack"
        },
        { ToolName = "Spirit Box", SkinName = "Blairtober", Rarity = 3, Key = "sb_blairtober" },
        { ToolName = "Spirit Box", SkinName = "BenjiBox", Rarity = 3, Key = "sb_benjibox" },
        { ToolName = "Spirit Box", SkinName = "Low Poly", Rarity = 3, Key = "sb_lowpoly" },
        { ToolName = "Spirit Box", SkinName = "Noise", Rarity = 1, Key = "sb_noise" },
        { ToolName = "Spirit Box", SkinName = "Wanwood", Rarity = 1, Key = "sb_wanwood" },
        { ToolName = "Spirit Box", SkinName = "Bluesteel", Rarity = 1, Key = "sb_bluesteel" },
        { ToolName = "Spirit Box", SkinName = "Frutiger Aero", Rarity = 1, Key = "sb_frutigeraero" },
        { ToolName = "Spirit Box", SkinName = "Galactic", Rarity = 2, Key = "sb_galactic" },
        { ToolName = "Spirit Box", SkinName = "Deep Space", Rarity = 2, Key = "sb_deepspace" },
        { ToolName = "Spirit Box", SkinName = "Gob", Rarity = "Special", Key = "sb_gob" },
        { ToolName = "Spirit Box", SkinName = "Bp3 Player", Rarity = 3, Key = "sb_blairp3" },
        {
            ToolName = "Spirit Box",
            SkinName = "Twelve Nights",
            Rarity = "Event",
            Key = "sb_twelvenights"
        },
        { ToolName = "Spirit Box", SkinName = "Walkie Talkie", Rarity = 3, Key = "sb_walkietalkie" },
        { ToolName = "Spirit Box", SkinName = "Krampus", Rarity = "Epic", Key = "sb_krampus" },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Classic",
            Rarity = "Special",
            Key = "sf_classic"
        },
        { ToolName = "Strong Flashlight", SkinName = "YT", Rarity = "Special", Key = "sf_yt" },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Candy Cane",
            Rarity = "Epic",
            Key = "sf_candycane"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Golden Christmas",
            Rarity = "Epic",
            Key = "sf_goldenchristmas"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Egret Orchid",
            Rarity = "Developer",
            Key = "sf_egretorchid"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Messiah",
            Rarity = "Developer",
            Key = "sf_messiah"
        },
        { ToolName = "Strong Flashlight", SkinName = "Antique", Rarity = 3, Key = "sf_antique" },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Krampus",
            Rarity = "Epic",
            Key = "sf_krampus"
        },
        { ToolName = "Strong Flashlight", SkinName = "Valentine", Rarity = 2, Key = "sf_valentine" },
        { ToolName = "Strong Flashlight", SkinName = "Easter", Rarity = "Event", Key = "sf_easter" },
        {
            ToolName = "Strong Flashlight",
            SkinName = "EarthDay",
            Rarity = "Event",
            Key = "sf_earthday"
        },
        { ToolName = "Strong Flashlight", SkinName = "Golden", Rarity = "Epic", Key = "sf_golden" },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Blood Moon",
            Rarity = "Rare",
            Key = "sf_bloodmoon"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Winter Strong Flashlight",
            Rarity = 2,
            Key = "sf_winter"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Blair Strong Flashlight",
            Rarity = 2,
            Key = "sf_blair"
        },
        { ToolName = "Strong Flashlight", SkinName = "DOTS", Rarity = 2, Key = "sf_dots" },
        { ToolName = "Strong Flashlight", SkinName = "Seven Seas", Rarity = 3, Key = "sf_sotss" },
        { ToolName = "Strong Flashlight", SkinName = "Spyglass", Rarity = 3, Key = "sf_deepsea" },
        { ToolName = "Strong Flashlight", SkinName = "Backwards", Rarity = 2, Key = "sf_backwards" },
        { ToolName = "Strong Flashlight", SkinName = "Hot Dog", Rarity = 3, Key = "sf_food" },
        { ToolName = "Strong Flashlight", SkinName = "Missing Texture", Rarity = 2, Key = "sf_nil" },
        { ToolName = "Strong Flashlight", SkinName = "Gothique", Rarity = 3, Key = "sf_gothique" },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Gingerbread",
            Rarity = 3,
            Key = "sf_gingerbread"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Winter Spirit",
            Rarity = 3,
            Key = "sf_winterspirit"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Cupid's Legendary Arrow",
            Rarity = 3,
            Key = "sf_cupidsarrow"
        },
        { ToolName = "Strong Flashlight", SkinName = "Sweet As Honey", Rarity = 3, Key = "sf_sah" },
        { ToolName = "Strong Flashlight", SkinName = "Boneyard", Rarity = 2, Key = "sf_boneyard" },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Geometric Luxury",
            Rarity = 2,
            Key = "sf_luxury"
        },
        { ToolName = "Strong Flashlight", SkinName = "Camo", Rarity = 2, Key = "sf_camo" },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Haunted Wood",
            Rarity = 2,
            Key = "sf_hauntedwood"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Pink Picnic",
            Rarity = 2,
            Key = "sf_pinkpicnic"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "sf_blackgold"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Radioactive",
            Rarity = 2,
            Key = "sf_radioactive"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "5th Blairversary",
            Rarity = 3,
            Key = "sf_5blair"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Special Fan",
            Rarity = 2,
            Key = "sf_specialfan"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "sf_perfectlypink"
        },
        { ToolName = "Strong Flashlight", SkinName = "Black Out", Rarity = 3, Key = "sf_blackout" },
        { ToolName = "Strong Flashlight", SkinName = "Backrooms", Rarity = 2, Key = "sf_backrooms" },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "sf_fbth"
        },
        { ToolName = "Strong Flashlight", SkinName = "Sweet Dreams", Rarity = 3, Key = "sf_sd" },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "sf_orangeandblack"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Blairtober",
            Rarity = 3,
            Key = "sf_blairtober"
        },
        { ToolName = "Strong Flashlight", SkinName = "Low Poly", Rarity = 3, Key = "sf_lowpoly" },
        { ToolName = "Strong Flashlight", SkinName = "Noise", Rarity = 1, Key = "sf_noise" },
        { ToolName = "Strong Flashlight", SkinName = "Wanwood", Rarity = 1, Key = "sf_wanwood" },
        { ToolName = "Strong Flashlight", SkinName = "Bluesteel", Rarity = 1, Key = "sf_bluesteel" },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Frutiger Aero",
            Rarity = 1,
            Key = "sf_frutigeraero"
        },
        { ToolName = "Strong Flashlight", SkinName = "Galactic", Rarity = 2, Key = "sf_galactic" },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Deep Space",
            Rarity = 2,
            Key = "sf_deepspace"
        },
        {
            ToolName = "Strong Flashlight",
            SkinName = "Twelve Nights",
            Rarity = "Event",
            Key = "sf_twelvenights"
        },
        { ToolName = "Thermometer", SkinName = "Classic", Rarity = 1, Key = "the_classic" },
        { ToolName = "Thermometer", SkinName = "Frozen", Rarity = "Event", Key = "the_frozen" },
        { ToolName = "Thermometer", SkinName = "Magma", Rarity = "Event", Key = "the_magma" },
        { ToolName = "Thermometer", SkinName = "Snowman", Rarity = "Rare", Key = "the_snowman" },
        { ToolName = "Thermometer", SkinName = "Valentine", Rarity = 2, Key = "the_valentine" },
        { ToolName = "Thermometer", SkinName = "EarthDay", Rarity = "Event", Key = "the_earthday" },
        { ToolName = "Thermometer", SkinName = "RGB", Rarity = "Epic", Key = "the_rgb" },
        { ToolName = "Thermometer", SkinName = "Summer", Rarity = "Epic", Key = "the_summer" },
        { ToolName = "Thermometer", SkinName = "Summer2", Rarity = "Epic", Key = "the_summer2" },
        { ToolName = "Thermometer", SkinName = "AMERICA", Rarity = "Event", Key = "the_USA" },
        { ToolName = "Thermometer", SkinName = "Golden", Rarity = "Epic", Key = "the_golden" },
        { ToolName = "Thermometer", SkinName = "Cursed Flame", Rarity = "Epic", Key = "the_cursed" },
        {
            ToolName = "Thermometer",
            SkinName = "Halloween 2024",
            Rarity = "Rare",
            Key = "the_halloween2024"
        },
        {
            ToolName = "Thermometer",
            SkinName = "Fall Harvest",
            Rarity = "Rare",
            Key = "the_fallharvest"
        },
        { ToolName = "Thermometer", SkinName = "Wooden", Rarity = "Rare", Key = "the_wooden" },
        {
            ToolName = "Thermometer",
            SkinName = "Rye's Thermometer",
            Rarity = "Developer",
            Key = "the_rye"
        },
        {
            ToolName = "Thermometer",
            SkinName = "Wrapped Thermometer",
            Rarity = 2,
            Key = "the_christmas2024"
        },
        {
            ToolName = "Thermometer",
            SkinName = "Winter Thermometer",
            Rarity = 2,
            Key = "the_winter"
        },
        { ToolName = "Thermometer", SkinName = "Blair Thermometer", Rarity = 2, Key = "the_blair" },
        {
            ToolName = "Thermometer",
            SkinName = "Valentines 2025 Thermometer",
            Rarity = 3,
            Key = "the_valentines2025"
        },
        {
            ToolName = "Thermometer",
            SkinName = "Antique Thermometer",
            Rarity = 3,
            Key = "the_antique"
        },
        { ToolName = "Thermometer", SkinName = "Springtime", Rarity = 3, Key = "the_spring" },
        { ToolName = "Thermometer", SkinName = "Chocolate", Rarity = 2, Key = "the_easter2025" },
        { ToolName = "Thermometer", SkinName = "Seven Seas", Rarity = 3, Key = "the_sotss" },
        { ToolName = "Thermometer", SkinName = "Amalgam", Rarity = 2, Key = "the_flesh" },
        { ToolName = "Thermometer", SkinName = "Snow Cone", Rarity = 3, Key = "the_food" },
        { ToolName = "Thermometer", SkinName = "Missing Texture", Rarity = 2, Key = "the_nil" },
        { ToolName = "Thermometer", SkinName = "Gothique", Rarity = 3, Key = "the_gothique" },
        { ToolName = "Thermometer", SkinName = "Gingerbread", Rarity = 3, Key = "the_gingerbread" },
        {
            ToolName = "Thermometer",
            SkinName = "Winter Spirit",
            Rarity = 3,
            Key = "the_winterspirit"
        },
        { ToolName = "Thermometer", SkinName = "Sweet Hearts", Rarity = 3, Key = "the_sweethearts" },
        { ToolName = "Thermometer", SkinName = "Xtra Pink", Rarity = 2, Key = "the_xtrapink" },
        { ToolName = "Thermometer", SkinName = "Sweet As Honey", Rarity = 3, Key = "the_sah" },
        { ToolName = "Thermometer", SkinName = "Boneyard", Rarity = 2, Key = "the_boneyard" },
        { ToolName = "Thermometer", SkinName = "Geometric Luxury", Rarity = 2, Key = "the_luxury" },
        { ToolName = "Thermometer", SkinName = "Camo", Rarity = 2, Key = "the_camo" },
        { ToolName = "Thermometer", SkinName = "Haunted Wood", Rarity = 2, Key = "the_hauntedwood" },
        { ToolName = "Thermometer", SkinName = "Pink Picnic", Rarity = 2, Key = "the_pinkpicnic" },
        {
            ToolName = "Thermometer",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "the_blackgold"
        },
        { ToolName = "Thermometer", SkinName = "Radioactive", Rarity = 2, Key = "the_radioactive" },
        { ToolName = "Thermometer", SkinName = "Special Fan", Rarity = 2, Key = "the_specialfan" },
        { ToolName = "Thermometer", SkinName = "5th Blairversary", Rarity = 3, Key = "the_5blair" },
        {
            ToolName = "Thermometer",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "the_perfectlypink"
        },
        { ToolName = "Thermometer", SkinName = "Black Out", Rarity = 3, Key = "the_blackout" },
        { ToolName = "Thermometer", SkinName = "Backrooms", Rarity = 2, Key = "the_backrooms" },
        {
            ToolName = "Thermometer",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "the_fbth"
        },
        { ToolName = "Thermometer", SkinName = "Krilliant", Rarity = 2, Key = "the_krilliant" },
        { ToolName = "Thermometer", SkinName = "Sweet Dreams", Rarity = 3, Key = "the_sd" },
        {
            ToolName = "Thermometer",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "the_orangeandblack"
        },
        { ToolName = "Thermometer", SkinName = "Blairtober", Rarity = 3, Key = "the_blairtober" },
        {
            ToolName = "Thermometer",
            SkinName = "Sugar's Butterfly",
            Rarity = 3,
            Key = "the_sugarthermo"
        },
        { ToolName = "Thermometer", SkinName = "Low Poly", Rarity = 3, Key = "the_lowpoly" },
        { ToolName = "Thermometer", SkinName = "Noise", Rarity = 1, Key = "the_noise" },
        { ToolName = "Thermometer", SkinName = "Wanwood", Rarity = 1, Key = "the_wanwood" },
        { ToolName = "Thermometer", SkinName = "Bluesteel", Rarity = 1, Key = "the_bluesteel" },
        {
            ToolName = "Thermometer",
            SkinName = "Frutiger Aero",
            Rarity = 1,
            Key = "the_frutigeraero"
        },
        { ToolName = "Thermometer", SkinName = "Galactic", Rarity = 2, Key = "the_galactic" },
        { ToolName = "Thermometer", SkinName = "Deep Space", Rarity = 2, Key = "the_deepspace" },
        {
            ToolName = "Thermometer",
            SkinName = "Twelve Nights",
            Rarity = "Event",
            Key = "the_twelvenights"
        },
        { ToolName = "Thermometer", SkinName = "Bubble Blower", Rarity = 3, Key = "the_bubbler" },
        { ToolName = "Thermometer", SkinName = "Krampus", Rarity = "Epic", Key = "the_krampus" },
        {
            ToolName = "Trail Camera",
            SkinName = "Halloween 2024",
            Rarity = "Rare",
            Key = "tc_halloween2024"
        },
        {
            ToolName = "Trail Camera",
            SkinName = "Blood Moon",
            Rarity = "Rare",
            Key = "tc_bloodmoon"
        },
        {
            ToolName = "Trail Camera",
            SkinName = "Gingerbread House Clock",
            Rarity = 3,
            Key = "tc_gingerbread"
        },
        {
            ToolName = "Trail Camera",
            SkinName = "Cozy Knit Trail Camera",
            Rarity = 2,
            Key = "tc_winter"
        },
        { ToolName = "Trail Camera", SkinName = "Xtra Pink", Rarity = 2, Key = "tc_xtrapink" },
        {
            ToolName = "Trail Camera",
            SkinName = "St. Patrick's Trail Camera",
            Rarity = 3,
            Key = "tc_stpatricks"
        },
        { ToolName = "Trail Camera", SkinName = "Springtime", Rarity = 2, Key = "tc_spring" },
        {
            ToolName = "Trail Camera",
            SkinName = "Chocolate Sweets",
            Rarity = 2,
            Key = "tc_easter2025"
        },
        { ToolName = "Trail Camera", SkinName = "Seven Seas", Rarity = 3, Key = "tc_sotss" },
        { ToolName = "Trail Camera", SkinName = "Pizza", Rarity = 3, Key = "tc_food" },
        { ToolName = "Trail Camera", SkinName = "Missing Texture", Rarity = 2, Key = "tc_nil" },
        { ToolName = "Trail Camera", SkinName = "Vampire Bat", Rarity = 3, Key = "tc_gothique" },
        { ToolName = "Trail Camera", SkinName = "Chorizu", Rarity = 3, Key = "tc_miku" },
        {
            ToolName = "Trail Camera",
            SkinName = "Winter Spirit",
            Rarity = 3,
            Key = "tc_winterspirit"
        },
        { ToolName = "Trail Camera", SkinName = "Rare Wreath", Rarity = 3, Key = "tc_rarewreath" },
        { ToolName = "Trail Camera", SkinName = "Sweet Hearts", Rarity = 3, Key = "tc_sweethearts" },
        { ToolName = "Trail Camera", SkinName = "Sweet As Honey", Rarity = 3, Key = "tc_sah" },
        { ToolName = "Trail Camera", SkinName = "Boneyard", Rarity = 2, Key = "tc_boneyard" },
        { ToolName = "Trail Camera", SkinName = "Geometric Luxury", Rarity = 2, Key = "tc_luxury" },
        { ToolName = "Trail Camera", SkinName = "Camo", Rarity = 2, Key = "tc_camo" },
        { ToolName = "Trail Camera", SkinName = "Haunted Wood", Rarity = 2, Key = "tc_hauntedwood" },
        { ToolName = "Trail Camera", SkinName = "Pink Picnic", Rarity = 2, Key = "tc_pinkpicnic" },
        {
            ToolName = "Trail Camera",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "tc_blackgold"
        },
        { ToolName = "Trail Camera", SkinName = "Radioactive", Rarity = 2, Key = "tc_radioactive" },
        { ToolName = "Trail Camera", SkinName = "5th Blairversary", Rarity = 3, Key = "tc_5blair" },
        { ToolName = "Trail Camera", SkinName = "Special Fan", Rarity = 2, Key = "tc_specialfan" },
        {
            ToolName = "Trail Camera",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "tc_perfectlypink"
        },
        { ToolName = "Trail Camera", SkinName = "Black Out", Rarity = 3, Key = "tc_blackout" },
        { ToolName = "Trail Camera", SkinName = "Homesteader", Rarity = 2, Key = "tc_homesteader" },
        { ToolName = "Trail Camera", SkinName = "Backrooms", Rarity = 2, Key = "tc_backrooms" },
        {
            ToolName = "Trail Camera",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "tc_fbth"
        },
        { ToolName = "Trail Camera", SkinName = "Sweet Dreams", Rarity = 3, Key = "tc_sd" },
        {
            ToolName = "Trail Camera",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "tc_orangeandblack"
        },
        { ToolName = "Trail Camera", SkinName = "Blairtober", Rarity = 3, Key = "tc_blairtober" },
        { ToolName = "Trail Camera", SkinName = "Noise", Rarity = 1, Key = "tc_noise" },
        { ToolName = "Trail Camera", SkinName = "Wanwood", Rarity = 1, Key = "tc_wanwood" },
        { ToolName = "Trail Camera", SkinName = "Bluesteel", Rarity = 1, Key = "tc_bluesteel" },
        {
            ToolName = "Trail Camera",
            SkinName = "Frutiger Aero",
            Rarity = 1,
            Key = "tc_frutigeraero"
        },
        { ToolName = "Trail Camera", SkinName = "Galactic", Rarity = 2, Key = "tc_galactic" },
        { ToolName = "Trail Camera", SkinName = "Deep Space", Rarity = 2, Key = "tc_deepspace" },
        { ToolName = "Trail Camera", SkinName = "Squishies", Rarity = 3, Key = "tc_squishy" },
        {
            ToolName = "Trail Camera",
            SkinName = "ItsPotayto",
            Rarity = "Special",
            Key = "tc_Potayto"
        },
        { ToolName = "Trail Camera", SkinName = "Krampus", Rarity = "Epic", Key = "tc_krampus" },
        { ToolName = "UV Light", SkinName = "Snowman", Rarity = "Rare", Key = "uv_snowman" },
        { ToolName = "UV Light", SkinName = "Golden", Rarity = "Epic", Key = "uv_golden" },
        { ToolName = "UV Light", SkinName = "Gift Wrapped", Rarity = 2, Key = "uv_wrapped" },
        { ToolName = "UV Light", SkinName = "Winter UV Light", Rarity = 2, Key = "uv_winter" },
        { ToolName = "UV Light", SkinName = "Purple Spyglass", Rarity = 3, Key = "uv_deepsea" },
        { ToolName = "UV Light", SkinName = "Xtra Pink", Rarity = 2, Key = "uv_xtrapink" },
        { ToolName = "UV Light", SkinName = "Cotton Candy", Rarity = 3, Key = "uv_food" },
        { ToolName = "UV Light", SkinName = "Missing Texture", Rarity = 2, Key = "uv_nil" },
        { ToolName = "UV Light", SkinName = "Gothique", Rarity = 3, Key = "uv_gothique" },
        { ToolName = "UV Light", SkinName = "Gingerbread", Rarity = 3, Key = "uv_gingerbread" },
        { ToolName = "UV Light", SkinName = "Sweet As Honey", Rarity = 3, Key = "uv_sah" },
        { ToolName = "UV Light", SkinName = "Boneyard", Rarity = 2, Key = "uv_boneyard" },
        { ToolName = "UV Light", SkinName = "Geometric Luxury", Rarity = 2, Key = "uv_luxury" },
        { ToolName = "UV Light", SkinName = "Camo", Rarity = 2, Key = "uv_camo" },
        { ToolName = "UV Light", SkinName = "Haunted Wood", Rarity = 2, Key = "uv_hauntedwood" },
        { ToolName = "UV Light", SkinName = "Pink Picnic", Rarity = 2, Key = "uv_pinkpicnic" },
        { ToolName = "UV Light", SkinName = "Black Gold Marble", Rarity = 2, Key = "uv_blackgold" },
        { ToolName = "UV Light", SkinName = "Radioactive", Rarity = 2, Key = "uv_radioactive" },
        { ToolName = "UV Light", SkinName = "5th Blairversary", Rarity = 3, Key = "uv_5blair" },
        { ToolName = "UV Light", SkinName = "Special Fan", Rarity = 2, Key = "uv_specialfan" },
        { ToolName = "UV Light", SkinName = "Perfectly Pink", Rarity = 3, Key = "uv_perfectlypink" },
        { ToolName = "UV Light", SkinName = "Black Out", Rarity = 3, Key = "uv_blackout" },
        { ToolName = "UV Light", SkinName = "Backrooms", Rarity = 2, Key = "uv_backrooms" },
        { ToolName = "UV Light", SkinName = "Favored By The Heavens", Rarity = 3, Key = "uv_fbth" },
        { ToolName = "UV Light", SkinName = "Sweet Dreams", Rarity = 3, Key = "uv_sd" },
        {
            ToolName = "UV Light",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "uv_orangeandblack"
        },
        { ToolName = "UV Light", SkinName = "Blairtober", Rarity = 3, Key = "uv_blairtober" },
        { ToolName = "UV Light", SkinName = "Low Poly", Rarity = 3, Key = "uv_lowpoly" },
        { ToolName = "UV Light", SkinName = "Noise", Rarity = 1, Key = "uv_noise" },
        { ToolName = "UV Light", SkinName = "Wanwood", Rarity = 1, Key = "uv_wanwood" },
        { ToolName = "UV Light", SkinName = "Bluesteel", Rarity = 1, Key = "uv_bluesteel" },
        { ToolName = "UV Light", SkinName = "Frutiger Aero", Rarity = 1, Key = "uv_frutigeraero" },
        { ToolName = "UV Light", SkinName = "Galactic", Rarity = 2, Key = "uv_galactic" },
        { ToolName = "UV Light", SkinName = "Deep Space", Rarity = 2, Key = "uv_deepspace" },
        {
            ToolName = "UV Light",
            SkinName = "Twelve Nights",
            Rarity = "Event",
            Key = "uv_twelvenights"
        },
        { ToolName = "UV Light", SkinName = "Krampus", Rarity = "Epic", Key = "uv_krampus" },
        { ToolName = "Video Camera", SkinName = "The Original", Rarity = 1, Key = "vc_original" },
        { ToolName = "Video Camera", SkinName = "Wooden", Rarity = "Rare", Key = "vc_wooden" },
        { ToolName = "Video Camera", SkinName = "Nanny Cam", Rarity = 2, Key = "vc_christmas2024" },
        {
            ToolName = "Video Camera",
            SkinName = "King Pigeon Video Camera",
            Rarity = 3,
            Key = "vc_pigeon"
        },
        {
            ToolName = "Video Camera",
            SkinName = "Suspicious Gift Video Camera",
            Rarity = 3,
            Key = "vc_valentines2025"
        },
        { ToolName = "Video Camera", SkinName = "Seven Seas", Rarity = 3, Key = "vc_sotss" },
        { ToolName = "Video Camera", SkinName = "Ice Cream Sundae", Rarity = 3, Key = "vc_food" },
        { ToolName = "Video Camera", SkinName = "Missing Texture", Rarity = 2, Key = "vc_nil" },
        { ToolName = "Video Camera", SkinName = "Skull", Rarity = 3, Key = "vc_gothique" },
        { ToolName = "Video Camera", SkinName = "Golden", Rarity = 3, Key = "vc_golden" },
        { ToolName = "Video Camera", SkinName = "Gingerbread", Rarity = 3, Key = "vc_gingerbread" },
        {
            ToolName = "Video Camera",
            SkinName = "Winter Spirit",
            Rarity = 3,
            Key = "vc_winterspirit"
        },
        { ToolName = "Video Camera", SkinName = "Sweet As Honey", Rarity = 3, Key = "vc_sah" },
        { ToolName = "Video Camera", SkinName = "Boneyard", Rarity = 2, Key = "vc_boneyard" },
        { ToolName = "Video Camera", SkinName = "Geometric Luxury", Rarity = 2, Key = "vc_luxury" },
        { ToolName = "Video Camera", SkinName = "Camo", Rarity = 2, Key = "vc_camo" },
        { ToolName = "Video Camera", SkinName = "Haunted Wood", Rarity = 2, Key = "vc_hauntedwood" },
        { ToolName = "Video Camera", SkinName = "Pink Picnic", Rarity = 2, Key = "vc_pinkpicnic" },
        {
            ToolName = "Video Camera",
            SkinName = "Black Gold Marble",
            Rarity = 2,
            Key = "vc_blackgold"
        },
        { ToolName = "Video Camera", SkinName = "Radioactive", Rarity = 2, Key = "vc_radioactive" },
        { ToolName = "Video Camera", SkinName = "5th Blairversary", Rarity = 3, Key = "vc_5blair" },
        {
            ToolName = "Video Camera",
            SkinName = "Perfectly Pink",
            Rarity = 3,
            Key = "vc_perfectlypink"
        },
        { ToolName = "Video Camera", SkinName = "Black Out", Rarity = 3, Key = "vc_blackout" },
        { ToolName = "Video Camera", SkinName = "Special Fan", Rarity = 2, Key = "vc_specialfan" },
        { ToolName = "Video Camera", SkinName = "Backrooms", Rarity = 2, Key = "vc_backrooms" },
        {
            ToolName = "Video Camera",
            SkinName = "Favored By The Heavens",
            Rarity = 3,
            Key = "vc_fbth"
        },
        { ToolName = "Video Camera", SkinName = "Sweet Dreams", Rarity = 3, Key = "vc_sd" },
        {
            ToolName = "Video Camera",
            SkinName = "Orange and Black",
            Rarity = 2,
            Key = "vc_orangeandblack"
        },
        { ToolName = "Video Camera", SkinName = "Blairtober", Rarity = 3, Key = "vc_blairtober" },
        { ToolName = "Video Camera", SkinName = "Noise", Rarity = 1, Key = "vc_noise" },
        { ToolName = "Video Camera", SkinName = "Wanwood", Rarity = 1, Key = "vc_wanwood" },
        { ToolName = "Video Camera", SkinName = "Bluesteel", Rarity = 1, Key = "vc_bluesteel" },
        {
            ToolName = "Video Camera",
            SkinName = "Frutiger Aero",
            Rarity = 1,
            Key = "vc_frutigeraero"
        },
        { ToolName = "Video Camera", SkinName = "Galactic", Rarity = 2, Key = "vc_galactic" },
        { ToolName = "Video Camera", SkinName = "Deep Space", Rarity = 2, Key = "vc_deepspace" },
        { ToolName = "Video Camera", SkinName = "Squishies", Rarity = 3, Key = "vc_squishy" },
        {
            ToolName = "Video Camera",
            SkinName = "Twelve Nights",
            Rarity = "Event",
            Key = "vc_twelvenights"
        },
        { ToolName = "Video Camera", SkinName = "Robot", Rarity = 3, Key = "vc_robot" },
        { ToolName = "Video Camera", SkinName = "Krampus", Rarity = "Epic", Key = "vc_krampus" }
    },
    Attachments = {
        {
            ToolName = "EMF Reader",
            AttachmentName = "Speaker",
            Rarity = "Developer",
            Key = "emfa_speak",
            Weight = 1,
            Acceptable = { "*" },
            Description = "The speaker is responsible for making a beep sound when it detects a reading."
        },
        {
            ToolName = "EMF Reader",
            AttachmentName = "Cyber Siderunner",
            Rarity = "Epic",
            Key = "emfa_csidelight",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Neon lights along the sides of the EMF Reader which will turn red at EMF Level 5."
        },
        {
            ToolName = "EMF Reader",
            AttachmentName = "Chains",
            Rarity = "Event",
            Key = "emfa_chains",
            Weight = 0.5,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item. Metal chains which run around the base of the EMF Reader."
        },
        {
            ToolName = "EMF Reader",
            AttachmentName = "Joycon",
            Rarity = "Developer",
            Key = "emfa_joycon",
            Weight = 0.5,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item. Both joycon handles are attached to the sides of the EMF Reader."
        },
        {
            ToolName = "EMF Reader",
            AttachmentName = "Bow",
            Rarity = 2,
            Key = "emfa_bow",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "EMF Reader",
            AttachmentName = "Xtra Crown",
            Rarity = 3,
            Key = "emfa_xtracrown",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Inscribed Runes",
            Rarity = "Event",
            Key = "thea_runes",
            Weight = 0.5,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Animated cosmetic item. Inscribes pulsating runes at various places of the Thermometer."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Freezing Notificator",
            Rarity = "Developer",
            Key = "thea_notificator",
            Weight = 1,
            Acceptable = { "*" },
            Description = "A small light which will illuminate blue and beep when the temperature goes freezing."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Chains",
            Rarity = "Event",
            Key = "thea_chains",
            Weight = 0.5,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item. Metal chains which run around the handle of the Thermometer."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Rainbow Display",
            Rarity = "Event",
            Key = "thea_rainbowdis",
            Weight = 0.75,
            AlwaysAtHandle = true,
            Acceptable = { "Display" },
            Description = "Animated cosmetic item. Makes the temperature reading rainbow. Is this really necessary?"
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Heavy Ice",
            Rarity = "Event",
            Key = "thea_ice",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Animated cosmetic item. Creates freezing, smoking ice on the tip of the Thermometer."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Deep Fires",
            Rarity = "Event",
            Key = "thea_fire",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Animated cosmetic item. Whenever the tool is equipped, runs fire through the Thermometer."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Snow Globe",
            Rarity = "Epic",
            Key = "thea_snowglobe",
            Weight = 1,
            Acceptable = { "BelowDisplay", "Handle", "Left", "Right", "Top" },
            Description = "Cosmetic item. A snow globe is attached."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Rain Cloud",
            Rarity = "Epic",
            Key = "thea_raincloud",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Eyes",
            Rarity = "Epic",
            Key = "thea_eyes",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Bow",
            Rarity = 2,
            Key = "thea_bow",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Broken Display",
            Rarity = 3,
            Key = "thea_brokendisplay",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Honey",
            Rarity = 3,
            Key = "thea_honey",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Bubbles",
            Rarity = 3,
            Key = "thea_bubbles",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Thermometer",
            AttachmentName = "Water Squirt",
            Rarity = "Epic",
            Key = "thea_watersquirt",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Squirts water each time the Thermometer is switched on.",
            GrantedBySkins = { "the_summer", "the_summer2" }
        },
        {
            ToolName = "Strong Flashlight",
            AttachmentName = "Christmas Spirit",
            Rarity = "Epic",
            Key = "sfa_christmasspirit",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Animated cosmetic item. A gold sparkly orb will shine and move around the Strong Flashlight."
        },
        {
            ToolName = "Strong Flashlight",
            AttachmentName = "Ice Crystal",
            Rarity = "Epic",
            Key = "sfa_icecrystal",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Sanity Soda",
            AttachmentName = "Snow Globe",
            Rarity = "Epic",
            Key = "ssa_snowglobe",
            Weight = 1,
            Acceptable = { "*" },
            Description = "Cosmetic item. A snow globe is attached."
        },
        {
            ToolName = "Flashlight",
            AttachmentName = "Snow Globe",
            Rarity = "Epic",
            Key = "fla_snowglobe",
            Weight = 1,
            Acceptable = { "*" },
            Description = "Cosmetic item. A snow globe is attached."
        },
        {
            ToolName = "UV Light",
            AttachmentName = "Snow Globe",
            Rarity = "Epic",
            Key = "uva_snowglobe",
            Weight = 1,
            Acceptable = { "*" },
            Description = "Cosmetic item. A snow globe is attached."
        },
        {
            ToolName = "Lighter",
            AttachmentName = "Ghostly Flame",
            Rarity = "Epic",
            Key = "lia_ghostlyflame",
            Weight = 1,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Lighter",
            AttachmentName = "Volcanic Fire",
            Rarity = "Epic",
            Key = "lia_volcanicfire",
            Weight = 1,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Incense Burner",
            AttachmentName = "Snow Effect",
            Rarity = 3,
            Key = "iba_snoweffect",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Incense Burner",
            AttachmentName = "Xtra Crown",
            Rarity = 3,
            Key = "iba_xtracrown",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Incense Burner",
            AttachmentName = "Rainbow",
            Rarity = 3,
            Key = "iba_rainbow",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Incense Burner",
            AttachmentName = "Christmas Gift",
            Rarity = 3,
            Key = "iba_christmasgift",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Crucifix",
            AttachmentName = "Four Dimensional",
            Rarity = 3,
            Key = "cra_fourdim",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Photo Camera",
            AttachmentName = "Laser Pointer",
            Rarity = 4,
            Key = "pca_laserpointer",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Photo Camera",
            AttachmentName = "Xtra Laser",
            Rarity = 3,
            Key = "pca_xtralaser",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        },
        {
            ToolName = "Salt",
            AttachmentName = "Salt Shooter",
            Rarity = 3,
            Key = "saa_saltshooter",
            Weight = 1,
            AlwaysAtHandle = true,
            Acceptable = { "*" },
            Description = "Cosmetic item."
        }
    }
}
dictionary.Rarities = {
    Common = { nil, Color3.fromRGB(26, 26, 26), 5 },
    Uncommon = { "⭐", Color3.fromRGB(4, 211, 90), 4 },
    Rare = { "⭐⭐", Color3.fromRGB(10, 114, 211), 3 },
    Epic = { "⭐⭐⭐", Color3.fromRGB(125, 27, 211), 2 },
    ["Event"] = { "Event", Color3.fromRGB(203, 49, 49), 1 },
    Special = { "Special", Color3.fromRGB(203, 103, 103), 1 },
    Developer = { "In testing", Color3.fromRGB(0, 200, 200), 6 }
}
dictionary.ShopItems = {
    [1] = {
        ID = 1,
        Content = {
            Skins = {
                "emf_spookyspirit",
                "emf_pumpkinspirit",
                "mic_screamingspirit",
                "sb_angeredspirit"
            },
            Equipment = { ["EMF Reader"] = 20, ["Parabolic Microphone"] = 20, ["Spirit Box"] = 20 },
            Cash = 2000
        }
    },
    [2] = { ID = 2, Content = { Skins = { "emf_spookyspirit" } } },
    [3] = { ID = 3, Content = { Skins = { "emf_pumpkinspirit" } } },
    [4] = { ID = 4, Content = { Skins = { "mic_screamingspirit" } } },
    [5] = { ID = 5, Content = { Skins = { "sb_angeredspirit" } } },
    [6] = {
        ID = 6,
        Content = {
            Skins = { "emf_candycane", "mic_candycane", "wb_candycane", "sf_candycane" },
            Equipment = {
                ["EMF Reader"] = 10,
                ["Parabolic Microphone"] = 10,
                ["Ghost Writing Book"] = 10,
                ["Strong Flashlight"] = 10
            }
        }
    },
    [7] = {
        ID = 7,
        Content = {
            Skins = { "sf_goldenchristmas" },
            Attachments = { "sfa_christmasspirit" },
            Equipment = { ["Strong Flashlight"] = 20 },
            Cash = 500
        }
    },
    [8] = {
        ID = 8,
        DrawCards = 4,
        DrawImage = "rbxassetid://7276619439",
        Draw = {
            { 14, "skin", "emf_test" },
            { 14, "skin", "emf_valentine" },
            { 14, "skin", "emf_redemption" },
            { 4, "equipment", { 100, "Crucifix" } },
            { 2, "attachment", "emfa_chains" },
            { 2, "attachment", "thea_rainbowdis" },
            { 5, "cash", 1000 },
            { 1, "skin", "sf_goldenchristmas" }
        }
    },
    [9] = {
        ID = 9,
        Content = {
            Skins = { "the_snowman", "ss_snowman", "fl_snowman", "uv_snowman" },
            Attachments = { "thea_snowglobe", "ssa_snowglobe", "fla_snowglobe", "uva_snowglobe" }
        }
    },
    [10] = {
        ID = 10,
        Content = {
            Skins = { "sb_santa", "mic_santa", "ib_santa", "li_santa", "pc_santa" },
            Equipment = {
                ["Spirit Box"] = 50,
                ["Parabolic Microphone"] = 50,
                ["Incense Burner"] = 50,
                Lighter = 50,
                ["Photo Camera"] = 50
            },
            Cash = 3000
        }
    },
    [11] = {
        ID = 11,
        Content = {
            Skins = {
                "emf_krampus",
                "sf_krampus",
                "wb_krampus",
                "ss_krampus",
                "cr_krampus",
                "sa_krampus",
                "fl_krampus",
                "ib_krampus",
                "li_krampus",
                "mic_krampus",
                "pc_krampus",
                "sls_krampus",
                "sb_krampus",
                "the_krampus",
                "tc_krampus",
                "uv_krampus",
                "vc_krampus"
            },
            Equipment = {
                ["EMF Reader"] = 60,
                ["Strong Flashlight"] = 60,
                ["Ghost Writing Book"] = 60,
                ["Sanity Soda"] = 60,
                ["Crucifix"] = 60,
                Salt = 60
            },
            Cash = 4500
        }
    },
    [12] = {
        ID = 12,
        Cash = 2140,
        Content = {
            Skins = {
                "emf_valentine",
                "sf_valentine",
                "wb_valentine",
                "sb_valentine",
                "the_valentine"
            }
        }
    },
    [13] = {
        ID = 13,
        Cash = 10000,
        Content = {
            Skins = { "emf_easter", "sf_easter", "ib_easter", "sb_easter", "pc_easter" },
            Equipment = {
                ["EMF Reader"] = 5,
                ["Strong Flashlight"] = 5,
                ["Incense Burner"] = 5,
                ["Spirit Box"] = 5,
                ["Photo Camera"] = 5
            }
        }
    },
    [14] = {
        ID = 14,
        ProductId = 1813589322,
        Content = {
            Skins = {
                "emf_earthday",
                "the_earthday",
                "sf_earthday",
                "cr_earthday1",
                "cr_earthday2",
                "sb_earthday",
                "wb_earthday"
            },
            Equipment = {
                ["EMF Reader"] = 22,
                ["Strong Flashlight"] = 22,
                Crucifix = 22,
                ["Spirit Box"] = 22,
                ["Thermometer"] = 22,
                ["Ghost Writing Book"] = 22
            },
            Cash = 2000
        }
    },
    [15] = {
        ID = 15,
        ProductId = 1820475293,
        Content = {
            Skins = { "cr_rgb", "the_rgb", "sb_rgb", "li_rgb", "pc_rgb", "mic_rgb", "emf_rgb" },
            Equipment = {
                ["EMF Reader"] = 20,
                ["Parabolic Microphone"] = 15,
                Crucifix = 15,
                ["Spirit Box"] = 20,
                ["Thermometer"] = 20,
                Lighter = 20
            },
            Cash = 5000
        }
    },
    [16] = { ID = 16, Cash = 5000, Content = { Skins = { "wb_rgb", "ib_rgb" } } },
    [17] = {
        ID = 17,
        ProductId = 1843577054,
        Content = {
            Skins = {
                "sa_summer",
                "sa_summer2",
                "the_summer",
                "the_summer2",
                "emf_summer",
                "mic_summer",
                "wb_summer",
                "ss_summer"
            },
            Equipment = {
                ["EMF Reader"] = 20,
                ["Parabolic Microphone"] = 15,
                ["Sanity Soda"] = 15,
                Thermometer = 20,
                ["Ghost Writing Book"] = 20,
                Salt = 20
            }
        }
    },
    [18] = { ID = 18, Cash = 0, Content = { Skins = { "the_USA" } } },
    [19] = {
        ID = 19,
        Cash = 1519000,
        Content = {
            Skins = {
                "the_golden",
                "mic_golden",
                "emf_golden",
                "sb_golden",
                "ib_golden",
                "fl_golden",
                "uv_golden",
                "vc_golden",
                "cr_golden",
                "li_golden"
            }
        }
    },
    [20] = {
        ID = 20,
        Cash = 600000,
        Content = {
            Skins = {
                "the_cursed",
                "mic_cursed",
                "emf_cursed",
                "sb_cursed",
                "ib_cursed",
                "fl_cursed",
                "uv_cursed",
                "vc_cursed",
                "cr_cursed",
                "li_cursed"
            }
        }
    }
}
dictionary.ApplyFunctions = {
    GetCosmetics = function() --[[ GetCosmetics ]] -- line: 1134
        -- upvalues: dictionary (copy)

        return dictionary.Skins, dictionary.Attachments
    end,
    ApplyTexture = function(Parent: userdata, instance: userdata) --[[ ApplyTexture ]] -- line: 1138
        for _, val in {
            Enum.NormalId.Back,
            Enum.NormalId.Top,
            Enum.NormalId.Left,
            Enum.NormalId.Bottom,
            Enum.NormalId.Front,
            Enum.NormalId.Right,
            Enum.NormalId.Top
        } do
            local v1 = instance:Clone()
            v1.Parent = Parent
            v1.Face = val
        end

        return true
    end,
    AppendModel = function(character: userdata, part: userdata) --[[ AppendModel ]] -- line: 1149
        character.Parent = part.Parent

        if character.PrimaryPart then
            character:PivotTo(part.CFrame)
        end

        for _, descendant in character:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = false

                if not part:FindFirstAncestorOfClass("Tool") then
                    descendant.Anchored = true
                end

                local SkinHandleWeld_WeldConstraint = Instance.new("WeldConstraint", descendant)
                SkinHandleWeld_WeldConstraint.Name = "SkinHandleWeld"
                SkinHandleWeld_WeldConstraint.Part0 = descendant
                SkinHandleWeld_WeldConstraint.Part1 = part
            end
        end

        return true
    end,
    PaintSkin = function(self: userdata, s1: string) --[[ PaintSkin ]] -- line: 1172
        -- upvalues: RunService (copy), dictionary (copy), ServerStorage (copy)

        assert(RunService:IsServer(), "Function can only be executed from the server")
        local v2

        for _, val in dictionary.Skins do
            if val.Key == s1 then
                v2 = val
                break
            end
        end

        assert(v2, "Requested skin key does not exist: " .. tostring(s1))
        assert(v2.ToolName == self.Name, "Requested skin key is not suitable for passed tool model")
        local instance = ServerStorage:FindFirstChild("Tools").Skins:FindFirstChild(self.Name)

        if not instance then
            return false
        end

        local firstChild = instance:FindFirstChild(v2.SkinName)

        if not firstChild then
            return false
        end

        require(firstChild)(self, dictionary.ApplyFunctions)

        return true
    end,
    Attach = function(character: userdata, s2: string, s3: string) --[[ Attach ]] -- line: 1196
        -- upvalues: RunService (copy), dictionary (copy), ServerStorage (copy)

        assert(RunService:IsServer(), "Function can only be executed from the server")
        local Attachments = character:FindFirstChild("Attachments")

        if not Attachments then
            return false
        end

        local part = Attachments:FindFirstChild(s3)

        if not part then
            return false
        end

        local v3

        for _, val in dictionary.Attachments do
            if val.Key == s2 then
                v3 = val
            end
        end

        if not v3 then
            return false
        end

        local AlwaysAtHandle = v3.AlwaysAtHandle
        local instance = ServerStorage.Tools.Skins:FindFirstChild(v3.ToolName)

        if not instance then
            return false
        end

        local instance_1 = instance:FindFirstChild(v3.AttachmentName)
        local character_1 = instance_1 and instance_1:Clone()
        local PrimaryPart = character_1.PrimaryPart
        local part_1 = character:IsA("Model") and character.PrimaryPart or character:FindFirstChild(
            "Handle"
        )

        for _, descendant in character_1:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored, descendant.CanCollide = false, false
            end
        end

        character_1:SetAttribute("isAttachment", true)
        character_1.Parent = character

        if AlwaysAtHandle then
            character_1:PivotTo(part_1.CFrame)
        else
            character_1:PivotTo(part.CFrame)
        end

        local WeldConstraint = Instance.new("WeldConstraint", PrimaryPart)
        WeldConstraint.Part0 = PrimaryPart
        WeldConstraint.Part1 = part_1

        return character_1
    end
}

return dictionary
