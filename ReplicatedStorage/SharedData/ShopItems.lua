-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local function day(n1: number, n2: number, n3: number) -- line: 24
    return DateTime.fromUniversalTime(n1, n2, n3).UnixTimestamp
end

local AutoSchedule = {
    Type = "MonthDayAnnual",
    StartMonth = 12,
    StartDay = 1,
    EndMonth = 1,
    EndDay = 12,
    CrossYear = true
}
local dictionary = {
    Event = {
        {
            Name = "Favored By The Heavens",
            ID = "fbth_pack",
            Added = day(2026, 7, 24),
            GiftProductId = 3611391021,
            Price = { ProductId = 3611390978 },
            Display = {
                ThumbnailId = "rbxassetid://77214477529989",
                Tint = "4a4330",
                Focus = { X = 0.021, Y = 0.264, W = 0.945, H = 0.648, Aspect = 1 }
            },
            Content = {
                Skins = {
                    "cr_fbth",
                    "emf_fbth",
                    "fl_fbth",
                    "wb_fbth",
                    "glow_fbth",
                    "ib_fbth",
                    "li_fbth",
                    "pm_fbth",
                    "pc_fbth",
                    "sa_fbth",
                    "ss_fbth",
                    "sls_fbth",
                    "sb_fbth",
                    "sf_fbth",
                    "the_fbth",
                    "tc_fbth",
                    "uv_fbth",
                    "vc_fbth"
                }
            },
            Expiry = 1792571041
        },
        {
            Name = "Sweet Dreams",
            ID = "sweetDreams_pack",
            Added = day(2026, 9, 30),
            GiftProductId = 3715662540,
            Price = { ProductId = 3715662465 },
            Display = { ThumbnailId = "rbxassetid://86436649869127" },
            Content = {
                Skins = {
                    "cr_sd",
                    "emf_sd",
                    "fl_sd",
                    "glow_sd",
                    "ib_sd",
                    "li_sd",
                    "mic_sd",
                    "pc_sd",
                    "wb_sd",
                    "sa_sd",
                    "ss_sd",
                    "sls_sd",
                    "sb_sd",
                    "sf_sd",
                    "the_sd",
                    "tc_sd",
                    "uv_sd",
                    "vc_sd"
                }
            },
            Expiry = 1793407325
        }
    }
}
local VanSkins = { "van_backrooms" }
dictionary.Featured = {
    {
        Name = "Fall Harvest Skin Pack",
        ID = "fall_harvest_pack",
        Price = { Cash = 49999 },
        Display = { ThumbnailId = "rbxassetid://74674403536711" },
        Content = {
            Skins = {
                "cr_fallharvest",
                "the_fallharvest",
                "ib_fallharvest",
                "ss_fallharvest",
                "li_fallharvest"
            }
        },
        AutoSchedule = { Type = "SeasonWindow", Season = "Fall", Mode = "MeteorologicalNorthern" }
    },
    {
        Name = "Winter Skin Pack",
        ID = "winter_pack",
        Price = { Cash = 49999 },
        Display = { ThumbnailId = "rbxassetid://80383357688104" },
        Content = {
            Skins = {
                "li_winter",
                "cr_winter",
                "the_winter",
                "tc_winter",
                "emf_winter",
                "mic_winter",
                "pc_winter",
                "sf_winter",
                "uv_winter"
            }
        },
        AutoSchedule = { Type = "SeasonWindow", Season = "Winter", Mode = "MeteorologicalNorthern" }
    },
    {
        Name = "Springtime Skin Pack",
        ID = "springtime_pack",
        Price = { Cash = 50000 },
        Display = { ThumbnailId = "rbxassetid://73943216091326" },
        Content = {
            Skins = {
                "the_spring",
                "mic_spring",
                "cr_spring",
                "li_spring",
                "pc_spring",
                "tc_spring",
                "sls_spring"
            }
        },
        AutoSchedule = { Type = "SeasonWindow", Season = "Spring", Mode = "MeteorologicalNorthern" }
    },
    {
        Name = "Summertime Skin Pack",
        ID = "summertime_pack",
        Price = { Cash = 50000 },
        Display = { ThumbnailId = "rbxassetid://123344361665248" },
        Content = {
            Skins = {
                "fl_summerseason",
                "glow_summerseason",
                "ib_summerseason",
                "li_summerseason",
                "mic_summerseason",
                "sa_summerseason",
                "ss_summerseason"
            }
        },
        AutoSchedule = { Type = "SeasonWindow", Season = "Summer", Mode = "MeteorologicalNorthern" }
    },
    {
        Name = "Sweet As Honey",
        ID = "sah_pack",
        Added = day(2026, 3, 15),
        GiftProductId = 3557236312,
        Price = { ProductId = 3557235973 },
        Display = { ThumbnailId = "rbxassetid://77959383491770" },
        Content = {
            Skins = {
                "cr_sah",
                "emf_sah",
                "wb_sah",
                "glow_sah",
                "ib_sah",
                "li_sah",
                "mic_sah",
                "pc_sah",
                "sa_sah",
                "ss_sah",
                "sls_sah",
                "sb_sah",
                "sf_sah",
                "the_sah",
                "tc_sah",
                "uv_sah",
                "vc_sah",
                "fl_sah"
            }
        },
        AutoSchedule = { Type = "SeasonWindow", Season = "Spring", Mode = "MeteorologicalNorthern" }
    },
    {
        Name = "Summer Pack",
        ID = "Summer_pack",
        LegacyIds = { "17" },
        Price = { ProductId = 1843577054 },
        Display = { ThumbnailId = "rbxassetid://17756184221" },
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
        },
        AutoSchedule = { Type = "SeasonWindow", Season = "Summer", Mode = "MeteorologicalNorthern" }
    },
    {
        Name = "Deep Sea Pack",
        ID = "DeepSea_pack",
        Price = { ProductId = 3297025112 },
        Display = { ThumbnailId = "rbxassetid://121837388250158" },
        Content = {
            Skins = {
                "cr_deepsea",
                "emf_deepsea",
                "ib_deepsea",
                "mic_deepsea",
                "ss_deepsea",
                "sb_deepsea",
                "sf_deepsea",
                "uv_deepsea"
            }
        },
        AutoSchedule = { Type = "SeasonWindow", Season = "Summer", Mode = "MeteorologicalNorthern" }
    },
    {
        Name = "Syn's of the Seven Seas",
        ID = "Sotss_pack",
        Price = { ProductId = 3297007393 },
        Display = { ThumbnailId = "rbxassetid://78937108595010", Banner = "SALE" },
        Content = {
            Skins = {
                "glow_sotss",
                "ib_sotss",
                "li_sotss",
                "mic_sotss",
                "pc_sotss",
                "ss_sotss",
                "sls_sotss",
                "sb_sotss",
                "sf_sotss",
                "the_sotss",
                "tc_sotss",
                "vc_sotss"
            }
        },
        AutoSchedule = { Type = "SeasonWindow", Season = "Summer", Mode = "MeteorologicalNorthern" }
    },
    {
        Name = "Gingerbread",
        ID = "gingerbread_pack",
        GiftProductId = 3741269598,
        Added = day(2025, 12, 3),
        Price = { ProductId = 3471206569 },
        Display = { ThumbnailId = "rbxassetid://104268337510631" },
        Content = {
            Skins = {
                "cr_gingerbread",
                "emf_gingerbread",
                "fl_gingerbread",
                "glow_gingerbread",
                "ib_gingerbread",
                "li_gingerbread",
                "mic_gingerbread",
                "pc_gingerbread",
                "sa_gingerbread",
                "ss_gingerbread",
                "sls_gingerbread",
                "sb_gingerbread",
                "sf_gingerbread",
                "the_gingerbread",
                "tc_gingerbread",
                "uv_gingerbread",
                "vc_gingerbread"
            }
        },
        AutoSchedule = AutoSchedule
    },
    {
        Name = "Candy Cane Pack",
        ID = "candycane_pack",
        LegacyIds = { "6" },
        Price = { Cash = 10000 },
        Display = { ThumbnailId = "rbxassetid://74919972370548" },
        Content = { Skins = { "emf_candycane", "mic_candycane", "wb_candycane", "sf_candycane" } },
        AutoSchedule = AutoSchedule
    },
    {
        Name = "Golden Christmas",
        ID = "golden_christmas",
        LegacyIds = { "7" },
        GiftProductId = 3741269704,
        Added = day(2023, 12, 1),
        Price = { ProductId = 1697447621 },
        Display = { ThumbnailId = "rbxassetid://136894179885384" },
        Content = {
            Skins = { "sf_goldenchristmas" },
            Attachments = { "sfa_christmasspirit" },
            Equipment = { ["Strong Flashlight"] = 20 },
            Cash = 500
        },
        AutoSchedule = AutoSchedule
    },
    {
        Name = "Snowman Pack",
        ID = "snowman_pack",
        LegacyIds = { "9" },
        Price = { Cash = 20000 },
        Display = { ThumbnailId = "rbxassetid://15639456667", Tint = "27404f" },
        Content = {
            Skins = { "the_snowman", "ss_snowman", "fl_snowman", "uv_snowman" },
            Attachments = { "thea_snowglobe", "ssa_snowglobe", "fla_snowglobe", "uva_snowglobe" }
        },
        AutoSchedule = AutoSchedule
    },
    {
        Name = "Santa Pack",
        ID = "santa_pack",
        LegacyIds = { "10" },
        GiftProductId = 3741269672,
        Added = day(2023, 12, 15),
        Price = { ProductId = 1706210777 },
        Display = { ThumbnailId = "rbxassetid://15639562632", Tint = "4a2422", Banner = "SALE" },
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
        },
        AutoSchedule = AutoSchedule
    },
    {
        Name = "Krampus Pack",
        ID = "krampus_pack",
        LegacyIds = { "11" },
        GiftProductId = 3741269638,
        Added = day(2023, 12, 22),
        Price = { ProductId = 1711718195 },
        Display = { ThumbnailId = "rbxassetid://15639620809", Tint = "3d2a1c", Banner = "SALE" },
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
        },
        AutoSchedule = AutoSchedule
    },
    {
        Name = "Winter Spirit Pack",
        ID = "winter_spirit_pack",
        GiftProductId = 3741269585,
        Added = day(2025, 12, 24),
        Price = { ProductId = 3488567063 },
        Display = { ThumbnailId = "rbxassetid://115694957116117" },
        Content = {
            Skins = {
                "cr_winterspirit",
                "emf_winterspirit",
                "glow_winterspirit",
                "ib_winterspirit",
                "li_winterspirit",
                "pm_winterspirit",
                "pc_winterspirit",
                "sa_winterspirit",
                "ss_winterspirit",
                "sls_winterspirit",
                "sb_winterspirit",
                "sf_winterspirit",
                "the_winterspirit",
                "tc_winterspirit",
                "vc_winterspirit"
            }
        },
        AutoSchedule = { Type = "SeasonWindow", Season = "Winter", Mode = "MeteorologicalNorthern" }
    },
    {
        Name = "Friday the 13th",
        ID = "friday_incense",
        Price = { ProductId = 1932145096 },
        Display = { ThumbnailId = "rbxassetid://110745355423466" },
        Content = { Skins = { "ib_friday13" } },
        AutoSchedule = { Type = "FridayThe13thWindow", StartDaysBefore = 0, EndDaysAfter = 0 }
    },
    {
        Name = "Vocaloid Spirit Box",
        ID = "miku_pack",
        Price = { Cash = 0 },
        Display = { ThumbnailId = "rbxassetid://125850186610492" },
        Content = { Skins = { "sb_miku" } },
        AutoSchedule = {
            Type = "MonthDayAnnual",
            StartMonth = 3,
            StartDay = 9,
            EndMonth = 3,
            EndDay = 9
        }
    },
    {
        Name = "USA",
        ID = "usa_skin",
        LegacyIds = { "18" },
        Price = { Cash = 0 },
        Display = { ThumbnailId = "rbxassetid://" },
        Content = { Skins = { "the_USA" } },
        AutoSchedule = {
            Type = "HolidayWindow",
            HolidayId = "independence_day",
            StartDaysBefore = 3,
            EndDaysAfter = 3
        }
    },
    {
        Name = "Thanksgiving 2024",
        ID = "thanksgiving_pack",
        Price = { ProductId = 2661702208 },
        Display = { ThumbnailId = "rbxassetid://112224045301747" },
        Content = {
            Cash = 15000,
            Skins = {
                "emf_thanksgiving2024",
                "ib_thanksgiving2024",
                "ss_thanksgiving2024",
                "sb_thanksgiving2024",
                "cr_thanksgiving2024",
                "li_thanksgiving2024"
            }
        },
        AutoSchedule = {
            Type = "HolidayWindow",
            HolidayId = "thanksgiving",
            StartDaysBefore = 14,
            EndDaysAfter = 1
        }
    },
    {
        Name = "Thanksgiving 2024 Lite",
        ID = "thanksgiving_pack_lite",
        Price = { Cash = 14999 },
        Display = { ThumbnailId = "rbxassetid://122758207280674" },
        Content = { Skins = { "ss_thanksgiving2024", "li_thanksgiving2024" } },
        AutoSchedule = {
            Type = "HolidayWindow",
            HolidayId = "thanksgiving",
            StartDaysBefore = 14,
            EndDaysAfter = 1
        }
    },
    {
        Name = "Day of the Dead",
        ID = "day_of_the_dead_emf",
        Price = { Cash = 4000 },
        Display = { ThumbnailId = "rbxassetid://80545647574354" },
        Content = { Skins = { "emf_dotd" } },
        AutoSchedule = {
            Type = "MonthDayAnnual",
            StartMonth = 10,
            StartDay = 31,
            EndMonth = 11,
            EndDay = 2
        }
    },
    {
        Name = "New Year's Skin Pack",
        ID = "ny_pack",
        GiftProductId = 3497419558,
        Price = { ProductId = 2682731998 },
        Display = { ThumbnailId = "rbxassetid://84658377992095" },
        Content = {
            Skins = { "ss_newyears", "li_newyears", "ib_newyears", "cr_newyears", "li_sparkler" }
        },
        AutoSchedule = {
            Type = "HolidayWindow",
            HolidayId = "new_years_day",
            StartDaysBefore = 7,
            EndDaysAfter = 3
        }
    },
    {
        Name = "St. Patrick's Day Skin Pack",
        ID = "st_patricks_pack",
        GiftProductId = 3557749026,
        Price = { ProductId = 3239118523 },
        Display = { ThumbnailId = "rbxassetid://99647981874748" },
        Content = {
            Cash = 1500,
            Skins = {
                "tc_stpatricks",
                "mic_stpatricks",
                "cr_stpatricks",
                "emf_stpatricks",
                "sls_stpatricks",
                "pc_stpatricks",
                "ib_stpatricks",
                "sb_stpatricks",
                "glow_stpatricks"
            },
            Attachments = { "iba_rainbow" }
        },
        AutoSchedule = {
            Type = "HolidayWindow",
            HolidayId = "st_patricks_day",
            StartDaysBefore = 3,
            EndDaysAfter = 2
        }
    },
    {
        Name = "Easter 2024",
        ID = "easter_2024",
        LegacyIds = { "13" },
        Price = { Cash = 60000 },
        Display = {
            ThumbnailId = "rbxassetid://16941248366",
            Tint = "34473a",
            Focus = { X = 0.043, Y = 0.127, W = 0.86, H = 0.817, Aspect = 1.479 },
            Banner = "SALE"
        },
        Content = {
            Skins = { "emf_easter", "sf_easter", "ib_easter", "sb_easter", "pc_easter" },
            Equipment = {
                ["EMF Reader"] = 5,
                ["Strong Flashlight"] = 5,
                ["Incense Burner"] = 5,
                ["Spirit Box"] = 5,
                ["Photo Camera"] = 5
            }
        },
        AutoSchedule = {
            Type = "HolidayWindow",
            HolidayId = "easter",
            StartDaysBefore = 7,
            EndDaysAfter = 7
        }
    },
    {
        Name = "Earth Day 2024",
        ID = "earth_day_2024_pack",
        LegacyIds = { "14" },
        Price = { ProductId = 1813589322 },
        Display = { ThumbnailId = "rbxassetid://17250566840", Banner = "SALE" },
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
        },
        AutoSchedule = {
            Type = "HolidayWindow",
            HolidayId = "earth_day",
            StartDaysBefore = 1,
            EndDaysAfter = 1
        }
    },
    {
        Name = "Blairtober",
        ID = "blairtober_pack",
        Added = day(2026, 10, 15),
        GiftProductId = 3718772206,
        Price = { ProductId = 3718772102 },
        Display = { ThumbnailId = "rbxassetid://110504208519486", Tint = "40291c" },
        Content = {
            Skins = {
                "cr_blairtober",
                "emf_blairtober",
                "fl_blairtober",
                "glow_blairtober",
                "ib_blairtober",
                "li_blairtober",
                "mic_blairtober",
                "pc_blairtober",
                "wb_blairtober",
                "sa_blairtober",
                "ss_blairtober",
                "sls_blairtober",
                "sb_blairtober",
                "sf_blairtober",
                "the_blairtober",
                "tc_blairtober",
                "uv_blairtober",
                "vc_blairtober"
            }
        },
        AutoSchedule = {
            Type = "HolidayWindow",
            HolidayId = "halloween",
            StartDaysBefore = 30,
            EndDaysAfter = 2
        }
    },
    {
        Name = "Orange and Black",
        ID = "orangeAndBlack_pack",
        Added = day(2026, 10, 15),
        Price = { Cash = 49999 },
        Display = {
            ThumbnailId = "rbxassetid://127218474466538",
            Tint = "4a2f17",
            Focus = { X = 0.086, Y = 0.087, W = 0.84, H = 0.812, Aspect = 1.176 }
        },
        Content = {
            Skins = {
                "cr_orangeandblack",
                "emf_orangeandblack",
                "fl_orangeandblack",
                "ib_orangeandblack",
                "li_orangeandblack",
                "mic_orangeandblack",
                "pc_orangeandblack",
                "wb_orangeandblack",
                "sa_orangeandblack",
                "ss_orangeandblack",
                "sls_orangeandblack",
                "sb_orangeandblack",
                "sf_orangeandblack",
                "the_orangeandblack",
                "tc_orangeandblack",
                "uv_orangeandblack",
                "vc_orangeandblack"
            }
        },
        AutoSchedule = {
            Type = "HolidayWindow",
            HolidayId = "halloween",
            StartDaysBefore = 30,
            EndDaysAfter = 2
        }
    },
    {
        Name = "Valentines Pack",
        ID = "valentines_pack",
        Price = { ProductId = 2704837563 },
        Display = { ThumbnailId = "rbxassetid://121014893036779", Banner = "SALE" },
        Content = {
            Skins = {
                "emf_valentines2025",
                "cr_valentines2025",
                "mic_valentines2025",
                "the_valentines2025",
                "sa_valentines2025",
                "vc_valentines2025"
            }
        },
        AutoSchedule = {
            Type = "HolidayWindow",
            HolidayId = "valentines_day",
            StartDaysBefore = 10,
            EndDaysAfter = 3
        }
    },
    {
        Name = "2023 Valentines Day Skins",
        ID = "2023valentines",
        LegacyIds = { "12" },
        Price = { Cash = 2140 },
        Display = { ThumbnailId = "rbxassetid://16289187556" },
        Content = {
            Skins = {
                "emf_valentine",
                "the_valentine",
                "wb_valentine",
                "sf_valentine",
                "sb_valentine"
            }
        },
        AutoSchedule = {
            Type = "HolidayWindow",
            HolidayId = "valentines_day",
            StartDaysBefore = 10,
            EndDaysAfter = 3
        }
    },
    {
        Name = "Sweet Hearts",
        ID = "sweethearts_pack",
        Added = day(2026, 2, 9),
        GiftProductId = 3533401705,
        Price = { ProductId = 3533401351 },
        Display = { ThumbnailId = "rbxassetid://89001338040460" },
        Content = {
            Skins = {
                "cr_sweethearts",
                "emf_sweethearts",
                "glow_sweethearts",
                "ib_sweethearts",
                "li_sweethearts",
                "pm_sweethearts",
                "pc_sweethearts",
                "sa_sweethearts",
                "ss_sweethearts",
                "sls_sweethearts",
                "sb_sweethearts",
                "the_sweethearts",
                "tc_sweethearts"
            }
        },
        AutoSchedule = {
            Type = "HolidayWindow",
            HolidayId = "valentines_day",
            StartDaysBefore = 10,
            EndDaysAfter = 3
        }
    },
    {
        Name = "Cursed Flames",
        ID = "cursed_pack",
        LegacyIds = { "20" },
        Price = { ProductId = 1929744124 },
        Display = { ThumbnailId = "rbxassetid://134134531504778", Banner = "SALE" },
        Content = { Skins = { "the_cursed", "emf_cursed", "sb_cursed", "ib_cursed", "li_cursed" } },
        AutoSchedule = {
            Type = "MonthDayAnnual",
            StartMonth = 10,
            StartDay = 1,
            EndMonth = 11,
            EndDay = 7
        }
    },
    {
        Name = "Starter Kit",
        ID = "starter_kit",
        GiftProductId = 3741269720,
        Price = { ProductId = 1931631463 },
        Display = { ThumbnailId = "rbxassetid://108100241751722", Banner = "SALE" },
        Content = {
            Equipment = {
                ["Strong Flashlight"] = 10,
                GlowStick = 10,
                ["Sanity Soda"] = 10,
                Crucifix = 10,
                ["Lighter"] = 10,
                Salt = 10,
                ["Photo Camera"] = 5,
                ["Incense Burner"] = 2
            },
            Skins = { "emf_wooden", "the_wooden", "sb_wooden", "vc_wooden" }
        }
    },
    {
        Name = "Deadly Delicacies",
        ID = "Food_pack",
        GiftProductId = 3741269628,
        Price = { ProductId = 3362043728 },
        Display = { ThumbnailId = "rbxassetid://128800143132677" },
        Content = {
            Skins = {
                "cr_food",
                "emf_food",
                "fl_food",
                "glow_food",
                "ib_food",
                "li_food",
                "mic_food",
                "pc_food",
                "sa_food",
                "ss_food",
                "sls_food",
                "sb_food",
                "sf_food",
                "the_food",
                "tc_food",
                "uv_food",
                "vc_food"
            }
        },
        WeeklyRotationPool = "GeneralSkins"
    },
    {
        Name = "Gothique",
        ID = "gothique_pack",
        GiftProductId = 3741269615,
        Price = { ProductId = 3437996742 },
        Display = { ThumbnailId = "rbxassetid://78009199449535" },
        Content = {
            Skins = {
                "cr_gothique",
                "emf_gothique",
                "fl_gothique",
                "glow_gothique",
                "ib_gothique",
                "li_gothique",
                "mic_gothique",
                "pc_gothique2",
                "sa_gothique",
                "ss_gothique",
                "sls_gothique",
                "sb_gothique",
                "sf_gothique",
                "the_gothique",
                "tc_gothique",
                "uv_gothique",
                "vc_gothique"
            }
        },
        WeeklyRotationPool = "GeneralSkins"
    },
    {
        Name = "Cheers for Fears",
        ID = "5blair_pack",
        Price = { Cash = 100000 },
        Display = { ThumbnailId = "rbxassetid://72180403381727" },
        Content = {
            Skins = {
                "cr_5blair",
                "emf_5blair",
                "fl_5blair",
                "wb_5blair",
                "glow_5blair",
                "ib_5blair",
                "li_5blair",
                "mic_5blair",
                "pc_5blair",
                "sa_5blair",
                "ss_5blair",
                "sls_5blair",
                "sb_5blair",
                "sf_5blair",
                "the_5blair",
                "tc_5blair",
                "uv_5blair",
                "vc_5blair"
            }
        },
        Expiry = 1785222000
    },
    {
        Name = "Camouflage",
        ID = "Camo_Pack",
        Price = { Cash = 150000 },
        Display = { ThumbnailId = "rbxassetid://81910980276471" },
        Content = {
            Skins = {
                "cr_camo",
                "emf_camo",
                "fl_camo",
                "ib_camo",
                "li_camo",
                "mic_camo",
                "pc_camo",
                "sa_camo",
                "ss_camo",
                "sls_camo",
                "sb_camo",
                "sf_camo",
                "the_camo",
                "tc_camo",
                "uv_camo",
                "vc_camo"
            }
        },
        WeeklyRotationPool = "GeneralSkins"
    },
    {
        Name = "RGB",
        ID = "rgb_pack",
        LegacyIds = { "15" },
        GiftProductId = 3741269647,
        Price = { ProductId = 1820475293 },
        Display = { ThumbnailId = "rbxassetid://18861150811" },
        Content = {
            Skins = {
                "wb_rgb",
                "ib_rgb",
                "cr_rgb",
                "the_rgb",
                "sb_rgb",
                "li_rgb",
                "pc_rgb",
                "mic_rgb",
                "emf_rgb"
            },
            Equipment = {
                ["EMF Reader"] = 20,
                ["Parabolic Microphone"] = 15,
                Crucifix = 15,
                ["Spirit Box"] = 20,
                ["Thermometer"] = 20,
                Lighter = 20
            },
            Cash = 5000
        },
        WeeklyRotationPool = "GeneralSkins"
    },
    {
        Name = "Perfectly Pink",
        ID = "perfectlyPink_pack",
        GiftProductId = 3564053861,
        Price = { ProductId = 3564053311 },
        Display = { ThumbnailId = "rbxassetid://116606629674302" },
        Content = {
            Skins = {
                "cr_perfectlypink",
                "emf_perfectlypink",
                "fl_perfectlypink",
                "glow_perfectlypink",
                "ib_perfectlypink",
                "li_perfectlypink",
                "mic_perfectlypink",
                "pc_perfectlypink",
                "wb_perfectlypink",
                "sa_perfectlypink",
                "ss_perfectlypink",
                "sls_perfectlypink",
                "sb_perfectlypink",
                "sf_perfectlypink",
                "the_perfectlypink",
                "tc_perfectlypink",
                "uv_perfectlypink",
                "vc_perfectlypink"
            }
        },
        Expiry = 1785222000
    },
    {
        Name = "Black Out",
        ID = "blackOut_pack",
        Price = { Cash = 100000 },
        Display = { ThumbnailId = "rbxassetid://80993125369734" },
        Content = {
            Skins = {
                "cr_blackout",
                "emf_blackout",
                "fl_blackout",
                "glow_blackout",
                "ib_blackout",
                "li_blackout",
                "mic_blackout",
                "pc_blackout",
                "wb_blackout",
                "sa_blackout",
                "ss_blackout",
                "sls_blackout",
                "sb_blackout",
                "sf_blackout",
                "the_blackout",
                "tc_blackout",
                "uv_blackout",
                "vc_blackout"
            }
        },
        Expiry = 1785222000
    },
    {
        Name = "Special Fan",
        ID = "specialFan_pack",
        Price = { Cash = 1000000000 },
        Display = { ThumbnailId = "" },
        Content = {
            Skins = {
                "cr_specialfan",
                "emf_specialfan",
                "fl_specialfan",
                "glow_specialfan",
                "ib_specialfan",
                "li_specialfan",
                "mic_specialfan",
                "pc_specialfan",
                "wb_specialfan",
                "sa_specialfan",
                "ss_specialfan",
                "sls_specialfan",
                "sb_specialfan",
                "sf_specialfan",
                "the_specialfan",
                "tc_specialfan",
                "uv_specialfan",
                "vc_specialfan"
            }
        },
        Expiry = 1785
    },
    {
        Name = "Squishies",
        ID = "squishies_pack",
        GiftProductId = 3741269679,
        Added = day(2026, 11, 27),
        Price = { ProductId = 3737015923 },
        Display = {
            ThumbnailId = "rbxassetid://90132462806602",
            Tint = "43325a",
            Focus = { X = 0.029, Y = 0.324, W = 0.926, H = 0.557, Aspect = 1 }
        },
        Content = {
            MysteryBox = "Squishies",
            MysteryBoxSkins = {
                "emf_squishy",
                "wb_squishy",
                "glow_squishy",
                "sa_squishy",
                "tc_squishy",
                "vc_squishy"
            }
        }
    },
    {
        Name = "Low Poly",
        ID = "lowPoly_pack",
        Added = day(2026, 11, 6),
        GiftProductId = 3728944653,
        Price = { ProductId = 3728944542 },
        Display = {
            ThumbnailId = 101785699335607,
            Tint = "2f4540",
            Focus = { X = 0.093, Y = 0.257, W = 0.829, H = 0.617, Aspect = 1.386 }
        },
        Content = {
            Skins = {
                "the_lowpoly",
                "li_lowpoly",
                "sf_lowpoly",
                "fl_lowpoly",
                "sb_lowpoly",
                "uv_lowpoly",
                "sa_lowpoly",
                "ss_lowpoly",
                "cr_lowpoly",
                "ib_lowpoly"
            }
        },
        Expiry = 1801439999
    },
    {
        Name = "Mail Truck Van Skin",
        ID = "van_mail_skin",
        Added = day(2026, 7, 18),
        Price = { Cash = 25000 },
        Display = {
            ThumbnailId = "rbxassetid://116681117972627",
            Tint = "34405c",
            Focus = { X = 0.076, Y = 0.221, W = 0.86, H = 0.645, Aspect = 1 }
        },
        Content = { VanSkins = { "van_mail" } }
    },
    {
        Name = "Golden Van Skin",
        ID = "van_golden_skin",
        GiftProductId = 3741269658,
        Added = day(2026, 7, 18),
        Price = { ProductId = 3610452794 },
        Display = {
            ThumbnailId = "rbxassetid://85508982698608",
            Tint = "4a3d1e",
            Focus = { X = 0, Y = 0.174, W = 0.974, H = 0.71, Aspect = 1 }
        },
        Content = { VanSkins = { "van_golden" } }
    },
    {
        Name = "The Backrooms",
        ID = "van_backrooms_skin",
        Price = { Cash = 75000 },
        Display = {
            ThumbnailId = "rbxassetid://75897424783162",
            Tint = "4a4526",
            Focus = { X = 0.057, Y = 0.243, W = 0.898, H = 0.567, Aspect = 1 }
        },
        Content = { VanSkins = VanSkins },
        WeeklyRotationPool = "GeneralSkins"
    },
    {
        Name = "Mysterious",
        ID = "van_mysterious_skin",
        GiftProductId = 3741269690,
        Added = day(2026, 7, 18),
        Price = { ProductId = 3610453380 },
        Display = {
            ThumbnailId = "rbxassetid://118975373536932",
            Tint = "23424a",
            Focus = { X = 0.019, Y = 0.207, W = 0.91, H = 0.669, Aspect = 1 }
        },
        Content = { VanSkins = { "van_mystery" } }
    }
}
dictionary.Gamepasses = {
    {
        Name = "+1 Inventory",
        ID = "robux_pass_1",
        GiftProductId = 3486156085,
        Price = { GamepassId = 16340282 },
        Display = { ThumbnailId = "rbxassetid://7830140926", NameHidden = true },
        Content = {}
    },
    {
        Name = "x2 Cash",
        ID = "robux_pass_2",
        GiftProductId = 3486157648,
        Price = { GamepassId = 17538724 },
        Display = { ThumbnailId = "rbxassetid://6769280508", NameHidden = true },
        Content = {}
    },
    {
        Name = "x2 XP",
        ID = "robux_pass_3",
        GiftProductId = 3486157284,
        Price = { GamepassId = 17538727 },
        Display = { ThumbnailId = "rbxassetid://6769280962", NameHidden = true },
        Content = {}
    },
    {
        Name = "Night Vision",
        ID = "robux_pass_4",
        GiftProductId = 3486155892,
        Price = { GamepassId = 17538744 },
        Display = { ThumbnailId = "rbxassetid://6769282959", NameHidden = true },
        Content = {}
    },
    {
        Name = "Pocket Crucifix",
        ID = "robux_pass_5",
        GiftProductId = 3486156890,
        Price = { GamepassId = 17538740 },
        Display = { ThumbnailId = "rbxassetid://6769282548", NameHidden = true },
        Content = {}
    },
    {
        Name = "Head Camera",
        ID = "robux_pass_6",
        GiftProductId = 3486157111,
        Price = { GamepassId = 73215567 },
        Display = { ThumbnailId = "rbxassetid://10587766446", NameHidden = true },
        Content = {}
    },
    {
        Name = "Infinite Lobby Size",
        ID = "robux_pass_7",
        GiftProductId = 3486155171,
        Price = { GamepassId = 923471209 },
        Display = { ThumbnailId = "rbxassetid://73793935115113", NameHidden = true },
        Content = {}
    },
    {
        Name = "2x Stamina",
        ID = "robux_pass_8",
        GiftProductId = 3486155672,
        Price = { GamepassId = 954455258 },
        Display = { ThumbnailId = "rbxassetid://122299902470685", NameHidden = true },
        Content = {}
    },
    {
        Name = "VideoCameraApp",
        ID = "robux_pass_9",
        GiftProductId = 3486156352,
        Price = { GamepassId = 1011881926 },
        Display = { ThumbnailId = "rbxassetid://104660692553430", NameHidden = true },
        Content = {}
    },
    {
        Name = "SanityTracker",
        ID = "robux_pass_10",
        GiftProductId = 3486157449,
        Price = { GamepassId = 1091591796 },
        Display = { ThumbnailId = "rbxassetid://128491090800897", NameHidden = true },
        Content = {}
    }
}
dictionary.VIP = {
    {
        Name = "VIP Subscription",
        ID = "vip_subscription_monthly",
        Price = { SubscriptionId = "EXP-2412903483541553254" },
        Display = {
            ThumbnailId = "rbxassetid://113768709580042",
            Value = "30 days of VIP — auto-renews monthly",
            RobuxPrice = 450,
            Banner = "SUBSCRIBE"
        },
        Content = { VIPDays = 30 }
    },
    {
        Name = "1 Day VIP",
        ID = "vip_trial_1day",
        Price = { VIPCredits = 1000 },
        Display = {
            ThumbnailId = "rbxassetid://113768709580042",
            Value = "24 hours of +15% Cash & XP"
        },
        Content = { VIPDays = 1 }
    },
    {
        Name = "7 Day VIP",
        ID = "vip_trial_7day",
        Price = { VIPCredits = 5000 },
        Display = {
            ThumbnailId = "rbxassetid://113768709580042",
            Value = "7 days of +15% Cash & XP"
        },
        Content = { VIPDays = 7 }
    },
    {
        Name = "30 Day VIP",
        ID = "vip_trial_30day",
        Price = { VIPCredits = 18000 },
        Display = {
            ThumbnailId = "rbxassetid://113768709580042",
            Value = "30 days of +15% Cash & XP"
        },
        Content = { VIPDays = 30 }
    }
}
dictionary.Revives = {
    {
        Name = "1 Revive",
        ID = "revives_1",
        Price = { ProductId = 1510166921, Repurchaseable = true },
        Display = { ThumbnailId = "rbxassetid://95350404026692" },
        Content = { Revives = 1 }
    },
    {
        Name = "3 Revives",
        ID = "revives_3",
        Price = { ProductId = 3736749845, Repurchaseable = true },
        Display = { ThumbnailId = "rbxassetid://107733368395921" },
        Content = { Revives = 3 }
    },
    {
        Name = "10 Revives",
        ID = "revives_10",
        Price = { ProductId = 3736749995, Repurchaseable = true },
        Display = { ThumbnailId = "rbxassetid://91822924981289" },
        Content = { Revives = 10 }
    },
    {
        Name = "25 Revives",
        ID = "revives_25",
        Price = { ProductId = 3736750173, Repurchaseable = true },
        Display = { ThumbnailId = "rbxassetid://89738002837688" },
        Content = { Revives = 25 }
    }
}
dictionary.Cash = {
    {
        Name = "400 Cash",
        ID = "robux_cash_100",
        Price = { ProductId = 1192345815, Repurchaseable = true },
        Display = { ThumbnailId = "rbxassetid://15713587208" },
        Content = { Cash = 400 }
    },
    {
        Name = "2,250 Cash",
        ID = "robux_cash_500",
        Price = { ProductId = 1192345863, Repurchaseable = true },
        Display = { ThumbnailId = "rbxassetid://15713588387" },
        Content = { Cash = 2250 }
    },
    {
        Name = "5,000 Cash",
        ID = "robux_cash_1000",
        Price = { ProductId = 1192345915, Repurchaseable = true },
        Display = { ThumbnailId = "rbxassetid://15713589231" },
        Content = { Cash = 5000 }
    },
    {
        Name = "30,000 Cash",
        ID = "robux_cash_5000",
        Price = { ProductId = 1192345972, Repurchaseable = true },
        Display = { ThumbnailId = "rbxassetid://15713589834" },
        Content = { Cash = 30000 }
    },
    {
        Name = "75,000 Cash",
        ID = "robux_cash_10000",
        Price = { ProductId = 1192346024, Repurchaseable = true },
        Display = { ThumbnailId = "rbxassetid://15713590415" },
        Content = { Cash = 75000 }
    }
}

return dictionary
