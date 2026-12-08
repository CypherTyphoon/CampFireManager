-- Forever.lua 
-- CampFireManager Item Data

local ADDON_NAME, _ = ...
CampFireManagerData = CampFireManagerData or {}
CampFireManagerData["Forever"] = {
    Config = {
        ParentMapIDs = { 
            -- Kalimdor (MapID: 1414)
            [1411] = true, -- Durotar
            [1412] = true, -- Mulgore
            [1413] = true, -- Das Brachland
            [1438] = true, -- Teldrassil
            [1439] = true, -- Dunkelküste
            [1440] = true, -- Ashenvale
            [1441] = true, -- Tausend Nadeln
            [1442] = true, -- Steinkrallengebirge
            [1443] = true, -- Desolace
            [1444] = true, -- Feralas
            [1445] = true, -- Marschen von Dustwallow
            [1446] = true, -- Tanaris
            [1447] = true, -- Azshara
            [1448] = true, -- Teufelswald
            [1449] = true, -- Un'Goro-Krater
            [1450] = true, -- Moonglade
            [1451] = true, -- Silithus
            [1452] = true, -- Winterspring
            [2482] = true, -- Hyjal
            [2652] = true, -- Shen'dralas

            -- Östliche Königreiche (MapID: 1415)
            [1416] = true, -- Alteracgebirge
            [1417] = true, -- Arathihochland
            [1418] = true, -- Ödland
            [1419] = true, -- Verwüstete Lande
            [1420] = true, -- Tirisfal
            [1421] = true, -- Silberwald
            [1422] = true, -- Westliche Pestländer
            [1423] = true, -- Östliche Pestländer
            [1424] = true, -- Vorgebirge von Hillsbrad
            [1425] = true, -- Hinterland
            [1426] = true, -- Dun Morogh
            [1427] = true, -- Sengende Schlucht
            [1428] = true, -- Brennende Steppe
            [1429] = true, -- Wald von Elwynn
            [1430] = true, -- Gebirgspass der Totenwinde
            [1431] = true, -- Dämmerwald
            [1432] = true, -- Loch Modan
            [1433] = true, -- Rotkammgebirge
            [1434] = true, -- Schlingendorntal
            [1435] = true, -- Sümpfe des Elends
            [1436] = true, -- Westfall
            [1437] = true, -- Sumpfland
            [2548] = true, -- Flusslande
        },
        CityMapIDs = { 
            [1454] = true, -- Orgrimmar
            [1456] = true, -- Thunder Bluff
            [1457] = true, -- Darnassus
            [1453] = true, -- Stormwind
            [1455] = true, -- Ironforge
            [1458] = true, -- Undercity
        },
    },
}

-- ========================================
-- Ressources
-- ==========================================
-- Gathered + Vendor (sources = Drop, Vendor, gatheringProf= Mining, Skinning, Herbalism, Fishing, Cooking)

CampFireManagerData["Forever"].Herbs = {

    Silverleaf = { IDs = { 765 }, sources = { "Drop" }, gatheringProf = "Herbalism", processingProfs = { "Alchemy", "Enchanting", "FirstAid", "Herbalism" }, displayCategory = 1 , required = 1 },
    Peacebloom = { IDs = { 2447 }, sources = { "Drop" }, gatheringProf = "Herbalism", processingProfs = { "Alchemy", "FirstAid", "Cooking", "Herbalism", "Enchanting" }, displayCategory = 1 , required = 1 },
    Swiftthistle = { IDs = { 2452 }, sources = { "Drop" }, gatheringProf = "Herbalism", processingProfs = { "Alchemy", "Enchanting", "Cooking", "Herbalism" }, displayCategory = 1 },
    Kingsblood = { IDs = { 3356 }, sources = { "Drop" }, gatheringProf = "Herbalism", processingProfs = { "Alchemy", "Enchanting", "Leatherworking" }, displayCategory = 1 , required = 125 },
    PurpleLotus = { IDs = { 8831 }, sources = { "Drop" }, gatheringProf = "Herbalism", processingProfs = { "Enchanting", "Tailoring", "Alchemy", "Herbalism", "Blacksmithing" }, displayCategory = 1 , required = 210 },
    ArthasTears = { IDs = { 8836 }, sources = { "Drop" }, gatheringProf = "Herbalism", processingProfs = { "Alchemy", "Herbalism" }, displayCategory = 1 , required = 220 },
    Dreamfoil = { IDs = { 13463 }, sources = { "Drop" }, gatheringProf = "Herbalism", processingProfs = { "Alchemy", "Herbalism" }, displayCategory = 1 , required = 270 },
    MountainSilversage = { IDs = { 13465 }, sources = { "Drop" }, gatheringProf = "Herbalism", processingProfs = { "Alchemy", "Cooking", "Herbalism" }, displayCategory = 1 , required = 280 },
}


CampFireManagerData["Forever"].Ores = {

    CopperOre = { IDs = { 2770 }, sources = { "Drop" }, gatheringProf = "Mining", processingProfs = { "Mining" }, displayCategory = 1 , required = 1 },
    TinOre = { IDs = { 2771 }, sources = { "Drop" }, gatheringProf = "Mining", processingProfs = { "Mining" }, displayCategory = 1 , required = 65 },
    IronOre = { IDs = { 2772 }, sources = { "Drop" }, gatheringProf = "Mining", processingProfs = { "Mining", "Enchanting" }, displayCategory = 1 , required = 125 },
    SilverOre = { IDs = { 2775 }, sources = { "Drop" }, gatheringProf = "Mining", processingProfs = { "Mining", "Enchanting" }, displayCategory = 1 , required = 75 },
    MithrilOre = { IDs = { 3858 }, sources = { "Drop" }, gatheringProf = "Mining", processingProfs = { "Mining", "Alchemy" }, displayCategory = 1 , required = 175 },
    ThoriumOre = { IDs = { 10620 }, sources = { "Drop" }, gatheringProf = "Mining", processingProfs = { "Mining", "Alchemy" }, displayCategory = 1 , required = 245 },
    TruesilverOre = { IDs = { 7911 }, sources = { "Drop" }, gatheringProf = "Mining", processingProfs = { "Mining" }, displayCategory = 1 , required = 230 },
}
CampFireManagerData["Forever"].Stone = {

    RoughStone = { IDs = { 2835 }, sources = { "Drop" }, gatheringProf = "Mining", processingProfs = { "Mining", "Engineering", "Blacksmithing" }, displayCategory = 2, required = 1},
    CoarseStone = { IDs = { 2836 }, sources = { "Drop" }, gatheringProf = "Mining", processingProfs = { "Engineering", "Blacksmithing" }, displayCategory = 2, required = 65},
    HeavyStone = { IDs = { 2838 }, sources = { "Drop" }, gatheringProf = "Mining", processingProfs = { "Mining", "Engineering", "Blacksmithing" }, displayCategory = 2, required = 125},
    DenseStone = { IDs = { 12365 }, sources = { "Drop" }, gatheringProf = "Mining", processingProfs = { "Mining", "Engineering", "Blacksmithing" }, displayCategory = 2, required = 245},
}



CampFireManagerData["Forever"].Leather = {

    -- Leather
    LightLeather = { IDs = { 2318 }, sources = { "Drop" }, gatheringProf = "Skinning", processingProfs = { "Blacksmithing", "Leatherworking", "Engineering", "Skinning", "Tailoring" }, displayCategory = 1, required = 1 },
    MediumLeather = { IDs = { 2319 }, sources = { "Drop" }, gatheringProf = "Skinning", processingProfs = { "Blacksmithing", "Leatherworking", "Engineering", "Skinning", "Tailoring" }, displayCategory = 1, required = 60 },
    ThickLeather = { IDs = { 4304 }, sources = { "Drop" }, gatheringProf = "Skinning", processingProfs = { "Blacksmithing", "Leatherworking", "Engineering", "Skinning", "Tailoring", "FirstAid" }, displayCategory = 1, required = 180 },
    RuggedLeather = { IDs = { 8170 }, sources = { "Drop" }, gatheringProf = "Skinning", processingProfs = { "Blacksmithing", "Leatherworking", "Engineering", "Skinning", "Tailoring" }, displayCategory = 1, required = 230 },
    HeavyLeather = { IDs = { 4234 }, sources = { "Drop" }, gatheringProf = "Skinning", processingProfs = { "Leatherworking", "Engineering", "Tailoring", "Blacksmithing", "Skinning" }, displayCategory = 1, required = 125 },
    RuinedLeatherScraps = { IDs = { 2934 }, sources = { "Drop" }, gatheringProf = "Skinning", processingProfs = { "Leatherworking" }, displayCategory = 1, required = 1 },
}




CampFireManagerData["Forever"].Cloth = {

    LinenCloth = { IDs = { 2589 }, sources = { "Drop" }, gatheringProf = "Tailoring", processingProfs = { "Engineering", "Tailoring", "Blacksmithing", "FirstAid" }, displayCategory = 1 },
    RuneCloth = { IDs = { 14047 }, sources = { "Drop" }, gatheringProf = "Tailoring", processingProfs = { "Engineering", "Tailoring", "FirstAid", "Leatherworking", "Enchanting", "Herbalism" }, displayCategory = 1 },
}


CampFireManagerData["Forever"].Fishing = {

    RawBrilliantSmallfish = { IDs = { 6291 }, sources = { "Drop" }, gatheringProf = "Fishing", processingProfs = { "Cooking", "Fishing" }, displayCategory = 4, required = 5 },
    RawMithrilHeadTrout = { IDs = { 8365 }, sources = { "Drop" }, gatheringProf = "Fishing", processingProfs = { "Cooking", "Fishing" }, displayCategory = 4, required = 90 },
}


CampFireManagerData["Forever"].EnchantingEssences = {

    LesserNetherEssence = { IDs = { 11174 }, sources = { "Drop" }, gatheringerProf = "Enchanting", processingProfs = { "Enchanting" }, displayCategory = 1 },
    GreaterEternalEssence = { IDs = { 16203 }, sources = { "Drop" }, gatheringerProf = "Enchanting", processingProfs = { "Enchanting", "Tailoring", "Alchemy" }, displayCategory = 1 },
}
CampFireManagerData["Forever"].EnchahtingCrystals = {

    LargeBrilliantShard = { IDs = { 14344 }, sources = { "Drop" }, gatheringerProf = "Enchanting", processingProfs = { "Enchanting", "Tailoring"  }, displayCategory = 1 },
}
CampFireManagerData["Forever"].EnchantingDusts = {

    StrangeDust = { IDs = { 10940 }, sources = { "Drop" }, gatheringerProf = "Enchanting", processingProfs = { "Blacksmithing", "Enchanting", "Leatherworking" }, displayCategory = 1 },
    VisionDust = { IDs = { 11137 }, sources = { "Drop" }, gatheringerProf = "Enchanting", processingProfs = { "Enchanting", "Tailoring", "Leatherworking" }, displayCategory = 1 },
}


CampFireManagerData["Forever"].VendorDrop = {
    SimpleWood = { IDs = { 4470 }, sources = { "Vendor" }, displayCategory = 1 },
    EmptyVial = { IDs = { 3371 }, sources = { "Vendor" }, displayCategory = 1 },
}


-- ==========================================
-- Materials
-- ==========================================
-- Crafted - Items (sources = Crafted; gatheringProf = <Category> (Herbalism, Skinning, Cooking, Leatherworking, Blacksmithing, Engineering, Enchanting, Inscription, Tailoring, Jewelcrafting))

CampFireManagerData["Forever"].Herbalism = {

    SeedHybridizerTier3 = { IDs = { 279947 }, sources = { "Crafted" }, gatheringProf = "Herbalism", displayCategory = 3, required = 300 },
    IncenseCandleTier1 = { IDs = { 279962 }, sources = { "Crafted" }, gatheringProf = "Herbalism", displayCategory = 3, required = 20 },
    GreenhouseTier2 = { IDs = { 279964 }, sources = { "Crafted" }, gatheringProf = "Herbalism", displayCategory = 3, required = 140 },
}


CampFireManagerData["Forever"].Skinning = {

    CampChairTier1 = { IDs = { 279979 }, sources = { "Crafted" }, gatheringProf = "Skinning", displayCategory = 3, required = 20 },
    FieldGuideTier2 = { IDs = { 279969 }, sources = { "Crafted" }, gatheringProf = "Skinning", displayCategory = 3, required = 140 },
    TrappersWorkbenchTier3 = { IDs = { 279938 }, sources = { "Crafted" }, gatheringProf = "Skinning", displayCategory = 3, required = 300 },
}


CampFireManagerData["Forever"].MiningCampfireItems = {

    RockGarden = { IDs = { 279948 }, sources = { "Crafted" }, gatheringProf = "Mining", displayCategory = 3, required = 140 },
    MoltenFoundry = { IDs = { 279952 }, sources = { "Crafted" }, gatheringProf = "Mining", displayCategory = 3, required = 300 },
    Lodestone = { IDs = { 279960 }, sources = { "Crafted" }, gatheringProf = "Mining", displayCategory = 3, required = 20 },
}
CampFireManagerData["Forever"].MiningBars = {

    CopperBar = { IDs = { 2840 }, sources = { "Crafted" }, gatheringProf = "Mining", displayCategory = 3, required = 25 },
    BronzeBar = { IDs = { 2841 }, sources = { "Crafted" }, gatheringProf = "Mining", displayCategory = 3, required = 65 },
    SilverBar = { IDs = { 2842 }, sources = { "Crafted" }, gatheringProf = "Mining", displayCategory = 3, required = 75 },
    IronBar = { IDs = { 3575 }, sources = { "Crafted" }, gatheringProf = "Mining", displayCategory = 3, required = 125 },
    TinBar = { IDs = { 3576 }, sources = { "Crafted" }, gatheringProf = "Mining", displayCategory = 3, required = 65 },
    MithrilBar = { IDs = { 3860 }, sources = { "Crafted" }, gatheringProf = "Mining", displayCategory = 3, required = 175 },
    TruesilverBar = { IDs = { 6037 }, sources = { "Crafted" }, gatheringProf = "Mining", displayCategory = 3, required = 230 },
    ThoriumBar = { IDs = { 12359 }, sources = { "Crafted" }, gatheringProf = "Mining", displayCategory = 3, required = 250 },
}


CampFireManagerData["Forever"].LeatherworkingLeatherAndHide = {

    LightLeather = { IDs = { 2318 }, sources = { "Crafted" }, gatheringProf = "Leatherworking", displayCategory = 3, required = 1 },
    MediumLeather = { IDs = { 2319 }, sources = { "Crafted" }, gatheringProf = "Leatherworking", displayCategory = 3, required = 75 },
    HeavyLeather = { IDs = { 4234 }, sources = { "Crafted" }, gatheringProf = "Leatherworking", displayCategory = 3, required = 150 },
    ThickLeather = { IDs = { 4304 }, sources = { "Crafted" }, gatheringProf = "Leatherworking", displayCategory = 3, required = 200 },
    RuggedLeather = { IDs = { 8170 }, sources = { "Crafted" }, gatheringProf = "Leatherworking", displayCategory = 3, required = 250 },
}
CampFireManagerData["Forever"].LeatherworkingCampfireItems = {

    CampTant = { IDs = { 279978 }, sources = { "Crafted" }, gatheringProf = "Leatherworking", displayCategory = 3, required = 20 },
    TanningRack = { IDs = { 279941 }, sources = { "Crafted" }, gatheringProf = "Leatherworking", displayCategory = 3, required = 140 },
    SewingMachine = { IDs = { 279945 }, sources = { "Crafted" }, gatheringProf = "Leatherworking", displayCategory = 3, required = 300 },
}



CampFireManagerData["Forever"].BlacksmithingCampfire = {

    SharpeningWheelTier1 = { IDs = { 279944 }, sources = { "Crafted" }, gatheringProf = "Blacksmithing", displayCategory = 3, required = 20 },
    AnvilTier2 = { IDs = { 279988 }, sources = { "Crafted" }, gatheringProf = "Blacksmithing", displayCategory = 3, required = 140 },
    MasterForgeTier3 = { IDs = { 279955 }, sources = { "Crafted" }, gatheringProf = "Blacksmithing", displayCategory = 3, required = 300 },
}
CampFireManagerData["Forever"].BlacksmithingCraftingMaterials = {

    CoarseGrindingStone = { IDs = { 3478 }, sources = { "Crafted" }, gatheringProf = "Blacksmithing", displayCategory = 3, required = 50 },
}





CampFireManagerData["Forever"].EngineeringCampfireItems = {
 
    RegentBot = { IDs = { 279950 }, sources = { "Crafted" }, gatheringProf = "Engineering", displayCategory = 3, required = 20 },
    RepairBot = { IDs = { 279949 }, sources = { "Crafted" }, gatheringProf = "Engineering", displayCategory = 3, required = 140 },
    AnarchistsWorkbench = { IDs = { 279989 }, sources = { "Crafted" }, gatheringProf = "Engineering", displayCategory = 3, required = 300 },
}


CampFireManagerData["Forever"].EngineeringTubesFrames = {

    CopperTube = { IDs = { 4361 }, sources = { "Crafted" }, gatheringProf = "Engineering", displayCategory = 3, required = 50 },
    BronzeTube = { IDs = { 4371 }, sources = { "Crafted" }, gatheringProf = "Engineering", displayCategory = 3, required = 105 },
}
CampFireManagerData["Forever"].EngineeringElectronicParts = {

    ThoriumWidget = { IDs = { 15994 }, sources = { "Crafted" }, gatheringProf = "Engineering", displayCategory = 3, required = 260 },
}


CampFireManagerData["Forever"].TailoringBolts = {

    BoltOfLinenCloth = { IDs = { 2996 }, sources = { "Crafted" }, gatheringProf = "Tailoring", displayCategory = 3, required = 25 },
    BoltOfSilkCloth = { IDs = { 4305 }, sources = { "Crafted" }, gatheringProf = "Tailoring", displayCategory = 3, required = 100 },
    BoltOfRunecloth = { IDs = { 14048 }, sources = { "Crafted" }, gatheringProf = "Tailoring", displayCategory = 3, required = 205 },
}

CampFireManagerData["Forever"].TailoringCampfire = {

    FactionBannerAllianceTier1 = { IDs = { 279973 }, sources = { "Crafted" }, gatheringProf = "Tailoring", displayCategory = 3, required = 20 },
    FactionBannerHordeTier1 = { IDs = { 279972 }, sources = { "Crafted" }, gatheringProf = "Tailoring", displayCategory = 3, required = 20 },
    SpinningWheelTier2 = { IDs = { 279943 }, sources = { "Crafted" }, gatheringProf = "Tailoring", displayCategory = 3, required = 140 },
    LoomTier4 = { IDs = { 279959 }, sources = { "Crafted" }, gatheringProf = "Tailoring", displayCategory = 3, required = 300 },
}


CampFireManagerData["Forever"].AlchemyCampfire = {

    ManaWell = { IDs = { 279956 }, sources = { "Crafted" }, gatheringProf = "Alchemy", displayCategory = 3, required = 20 },
    Fermenter = { IDs = { 279970 }, sources = { "Crafted" }, gatheringProf = "Alchemy", displayCategory = 3, required = 140 },
    AlchemyLaboratory = { IDs = { 279990 }, sources = { "Crafted" }, gatheringProf = "Alchemy", displayCategory = 3, required = 300 },
}
CampFireManagerData["Forever"].AlchemyTransmute = {

    TrueSilverBar = { IDs = { 6037 }, sources = { "Crafted" }, gatheringProf = "Alchemy", displayCategory = 3, required = 225 },
}








CampFireManagerData["Forever"].EnchantingCampfire = {

    EnchantedLute = { IDs = { 279976 }, sources = { "Crafted" }, gatheringProf = "Enchanting", displayCategory = 3, required = 20 },
    ArcaneSalvager = { IDs = { 279985 }, sources = { "Crafted" }, gatheringProf = "Enchanting", displayCategory = 3, required = 140 },
    ArcaneForge = { IDs = { 279987 }, sources = { "Crafted" }, gatheringProf = "Enchanting", displayCategory = 3, required = 300 },
}






CampFireManagerData["Forever"].FirstAidBandages = {

    LinenBandage = { IDs = { 1251 }, sources = { "Crafted" }, gatheringProf = "FirstAid", displayCategory = 3, required = 1 },
    MageWeaveBandage = { IDs = { 8544 }, sources = { "Crafted" }, gatheringProf = "FirstAid", displayCategory = 3, required = 210 },
    HeavyRuneClothBandage = { IDs = { 14530 }, sources = { "Crafted" }, gatheringProf = "FirstAid", displayCategory = 3, required = 1 },
}

CampFireManagerData["Forever"].FirstAidOthers = {

    AntiVenom = { IDs = { 6452 }, sources = { "Crafted" }, gatheringProf = "FirstAid", displayCategory = 3, required = 80 },
    StrongAntiVenom = { IDs = { 6453 }, sources = { "Crafted" }, gatheringProf = "FirstAid", displayCategory = 3, required = 130 },
}


CampFireManagerData["Forever"].Cooking = {

    BasicCampfireTier1 = { IDs = { 279981 }, sources = { "Crafted" }, gatheringProf = "Cooking", displayCategory = 3, required = 20 },
    CookiesFeastTier2 = { IDs = { 279957 }, sources = { "Crafted" }, gatheringProf = "Cooking", displayCategory = 3, required = 140 },
    JourneymanCampfireTier2 = { IDs = { 279961 }, sources = { "Crafted" }, gatheringProf = "Cooking", displayCategory = 3, required = 90 },
    ExpertCampfireTier3 = { IDs = { 279974 }, sources = { "Crafted" }, gatheringProf = "Cooking", displayCategory = 3, required = 200 },
    IronOvenTier4 = { IDs = { 279982 }, sources = { "Crafted" }, gatheringProf = "Cooking", displayCategory = 3, required = 300 },
}


CampFireManagerData["Forever"].AllProf = {}


CampFireManagerData["Forever"].FirstAidCampfireItems = {
    FirstAidKit = { IDs = { 279968 }, sources = { "Crafted" }, gatheringProf = "FirstAid", displayCategory = 3, required = 20 },
    ToxinStudy = { IDs = { 279940 }, sources = { "Crafted" }, gatheringProf = "FirstAid", displayCategory = 3, required = 140 },
    PlagueDoctorsLaboratory = { IDs = { 279951 }, sources = { "Crafted" }, gatheringProf = "FirstAid", displayCategory = 3, required = 300 },
}

CampFireManagerData["Forever"].FishingCampfireItems = {
    FishBowl = { IDs = { 279967 }, sources = { "Crafted" }, gatheringProf = "Fishing", displayCategory = 3, required = 20 },
    FishingRack = { IDs = { 279965 }, sources = { "Crafted" }, gatheringProf = "Fishing", displayCategory = 3, required = 140 },
    FishingHut = { IDs = { 279966 }, sources = { "Crafted" }, gatheringProf = "Fishing", displayCategory = 3, required = 300 },
}

-- ==========================================
-- Spells of professions
-- ==========================================




-- ==========================================
-- Recipes of professions
CampFireManagerData['Forever'].RecipeDB = {}

do -- Herbalism
local recipe_SeedHybridizerTier3 = { yield = 1, { ids = { 13465 }, amount = 4 }, { ids = { 8925 }, amount = 1 }, { ids = { 14047 }, amount = 2 }, }
local recipe_IncenseCandleTier1 = { yield = 1, { ids = { 2447 }, amount = 1 }, { ids = { 765 }, amount = 1 }, }
local recipe_GreenhouseTier2 = { yield = 1, { ids = { 4470 }, amount = 1 }, { ids = { 8836 }, amount = 2 }, { ids = { 8831 }, amount = 1 }, }

CampFireManagerData['Forever'].RecipeDB['Herbalism'] = {
    [279947] = recipe_SeedHybridizerTier3,
    [279962] = recipe_IncenseCandleTier1,
    [279964] = recipe_GreenhouseTier2,
}
end

do -- Skinning
local recipe_TrappersWorkbenchTier3 = { yield = 1, { ids = { 4470 }, amount = 2 }, { ids = { 4234 }, amount = 4 }, { ids = { 3575 }, amount = 1 }, }
local recipe_FieldGuideTier2 = { yield = 1, { ids = { 2319 }, amount = 3 }, { ids = { 5784 }, amount = 2 }, { ids = { 2321 }, amount = 1 }, }
local recipe_CampChairTier1 = { yield = 1, { ids = { 2318 }, amount = 3 }, { ids = { 4470 }, amount = 2 }, }

CampFireManagerData['Forever'].RecipeDB['Skinning'] = {
    [279938] = recipe_TrappersWorkbenchTier3,
    [279969] = recipe_FieldGuideTier2,
    [279979] = recipe_CampChairTier1,
}
end

do -- Mining
local recipe_CopperBar = {
        yield = 1,
        { ids = { 2770 }, amount = 1 },
    }
local recipe_BronzeBar = {
        yield = 2,
        { ids = { 2840 }, amount = 1 },
        { ids = { 3576 }, amount = 1 },
    }
local recipe_SilverBar = {
        yield = 1,
        { ids = { 2775 }, amount = 1 },
    }
local recipe_IronBar = {
        yield = 1,
        { ids = { 2772 }, amount = 1 },
    }
local recipe_TinBar = {
        yield = 1,
        { ids = { 2771 }, amount = 1 },
    }
local recipe_MithrilBar = {
        yield = 1,
        { ids = { 3858 }, amount = 1 },
    }
local recipe_TruesilverBar = {
        yield = 1,
        { ids = { 7911 }, amount = 1 },
    }
local recipe_ThoriumBar = {
        yield = 1,
        { ids = { 10620 }, amount = 1 },
    }
local recipe_RockGarden = {
        yield = 1,
        { ids = { 2838 }, amount = 2 },
        { ids = { 2772 }, amount = 1 },
        { ids = { 2842 }, amount = 1 },
    }
local recipe_MoltenFoundry = {
        yield = 1,
        { ids = { 12359 }, amount = 5 },
        { ids = { 12365 }, amount = 2 },
        { ids = { 6037 }, amount = 1 },
    }
local recipe_Lodestone = {
        yield = 1,
        { ids = { 2835 }, amount = 1 },
        { ids = { 2840 }, amount = 1 },
    }

CampFireManagerData['Forever'].RecipeDB['Mining'] = {
    [2840] = recipe_CopperBar,
    [2841] = recipe_BronzeBar,
    [2842] = recipe_SilverBar,
    [3575] = recipe_IronBar,
    [3576] = recipe_TinBar,
    [3860] = recipe_MithrilBar,
    [6037] = recipe_TruesilverBar,
    [12359] = recipe_ThoriumBar,
    [279948] = recipe_RockGarden,
    [279952] = recipe_MoltenFoundry,
    [279960] = recipe_Lodestone,
}
end

do -- Leatherworking
local recipe_LightLeather = {
        yield = 1,
        { ids = { 2934 }, amount = 3 },
    }
local recipe_MediumLeather = {
        yield = 1,
        { ids = { 2318 }, amount = 4 },
    }
local recipe_HeavyLeather = {
        yield = 1,
        { ids = { 2319 }, amount = 5 },
    }
local recipe_ThickLeather = {
        yield = 1,
        { ids = { 4234 }, amount = 6 },
    }
local recipe_RuggedLeather = {
        yield = 1,
        { ids = { 4304 }, amount = 3 },
    }
local recipe_TanningRack = {
        yield = 1,
        { ids = { 2319 }, amount = 5 },
        { ids = { 2321 }, amount = 3 },
        { ids = { 4470 }, amount = 2 },
    }
local recipe_SewingMachine = {
        yield = 1,
        { ids = { 273130 }, amount = 1 },
        { ids = { 8170 }, amount = 5 },
        { ids = { 14341 }, amount = 1 },
    }
local recipe_CampTent = {
        yield = 1,
        { ids = { 2318 }, amount = 5 },
    }

CampFireManagerData['Forever'].RecipeDB['Leatherworking'] = {
    [2318] = recipe_LightLeather,
    [2319] = recipe_MediumLeather,
    [4234] = recipe_HeavyLeather,
    [4304] = recipe_ThickLeather,
    [8170] = recipe_RuggedLeather,
    [279941] = recipe_TanningRack,
    [279945] = recipe_SewingMachine,
    [279978] = recipe_CampTent,
}
end

do -- Blacksmithing
local recipe_CoarseGrindingStone = { yield = 1, { ids = { 2836 }, amount = 2 }, }
local recipe_SharpeningWheelTier1 = { yield = 1, { ids = { 2835 }, amount = 1 }, { ids = { 2840 }, amount = 1 }, }
local recipe_MasterForgeTier3 = { yield = 1, { ids = { 273127 }, amount = 5 }, { ids = { 12359 }, amount = 2 }, { ids = { 8170 }, amount = 2 }, }
local recipe_AnvilTier2 = { yield = 1, { ids = { 2841 }, amount = 5 }, { ids = { 3478 }, amount = 2 }, { ids = { 2319 }, amount = 2 }, }

CampFireManagerData['Forever'].RecipeDB['Blacksmithing'] = {
    [3478] = recipe_CoarseGrindingStone,
    [279944] = recipe_SharpeningWheelTier1,
    [279955] = recipe_MasterForgeTier3,
    [279988] = recipe_AnvilTier2,
}
end

do -- Engineering
local recipe_CopperTube = {
        yield = 2,
        { ids = { 2880 }, amount = 1 },
        { ids = { 2840 }, amount = 2 },
    }
local recipe_BronzeTube = {
        yield = 2,
        { ids = { 2880 }, amount = 1 },
        { ids = { 2841 }, amount = 2 },
    }
local recipe_ThoriumWidget = {
        yield = 2,
        { ids = { 14047 }, amount = 1 },
        { ids = { 12359 }, amount = 3 },
    }
local recipe_RepairBot = {
        yield = 1,
        { ids = { 4243 }, amount = 1 },
        { ids = { 4371 }, amount = 1 },
        { ids = { 4375 }, amount = 2 },
    }
local recipe_RegentBot = {
        yield = 1,
        { ids = { 4361 }, amount = 1 },
        { ids = { 4359 }, amount = 1 },
    }
local recipe_AnarchistsWorkbench = {
        yield = 1,
        { ids = { 15994 }, amount = 2 },
        { ids = { 273129 }, amount = 1 },
    }

CampFireManagerData['Forever'].RecipeDB['Engineering'] = {
    [4361] = recipe_CopperTube,
    [4371] = recipe_BronzeTube,
    [15994] = recipe_ThoriumWidget,
    [279949] = recipe_RepairBot,
    [279950] = recipe_RegentBot,
    [279989] = recipe_AnarchistsWorkbench,
}
end

do -- Tailoring
local recipe_BoltOfLinenCloth = {
        yield = 2,
        { ids = { 2589 }, amount = 1 },
    }
local recipe_BoltOfSilkCloth = {
        yield = 4,
        { ids = { 4306 }, amount = 1 },
    }
local recipe_BoltOfRunecloth = {
        yield = 5,
        { ids = { 14047 }, amount = 1 },
    }
local recipe_SpinningWheelTier2 = {
        yield = 1,
        { ids = { 4470 }, amount = 2 },
        { ids = { 4305 }, amount = 5 },
        { ids = { 2321 }, amount = 3 },
    }
local recipe_LoomTier4 = {
        yield = 1,
        { ids = { 273131 }, amount = 1 },
        { ids = { 14048 }, amount = 4 },
        { ids = { 4470 }, amount = 4 },
    }
local recipe_FactionBannerHordeTier1 = {
        yield = 1,
        { ids = { 2996 }, amount = 1 },
        { ids = { 2320 }, amount = 1 },
    }
local recipe_FactionBannerAllianceTier1 = {
        yield = 1,
        { ids = { 2996 }, amount = 1 },
        { ids = { 2320 }, amount = 1 },
    }

CampFireManagerData['Forever'].RecipeDB['Tailoring'] = {
    [2996] = recipe_BoltOfLinenCloth,
    [4305] = recipe_BoltOfSilkCloth,
    [14048] = recipe_BoltOfRunecloth,
    [279943] = recipe_SpinningWheelTier2,
    [279959] = recipe_LoomTier4,
    [279972] = recipe_FactionBannerHordeTier1,
    [279973] = recipe_FactionBannerAllianceTier1,
}
end

do -- Alchemy
local recipe_TrueSilverBar = {
        yield = 1,
        { ids = { 3860 }, amount = 1 },
    }
local recipe_ManaWell = { yield = 1, { ids = { 3371 }, amount = 1 }, { ids = { 2447 }, amount = 1 }, }
local recipe_Fermenter = { yield = 1, { ids = { 2452 }, amount = 1 }, { ids = { 3356 }, amount = 1 }, { ids = { 3372 }, amount = 1 }, }
local recipe_AlchemyLaboratory = {
        yield = 1,
        { ids = { 13463 }, amount = 2 },
        { ids = { 8925 }, amount = 1 },
        { ids = { 273125 }, amount = 1 },
    }

CampFireManagerData['Forever'].RecipeDB['Alchemy'] = {
    [6037] = recipe_TrueSilverBar,
    [279956] = recipe_ManaWell,
    [279970] = recipe_Fermenter,
    [279990] = recipe_AlchemyLaboratory,
}
end

do -- Enchanting
local recipe_EnchantedLute = {
        yield = 1,
        { ids = { 4470 }, amount = 1 },
        { ids = { 10940 }, amount = 1 },
    }
local recipe_ArcaneSalvager = {
        yield = 1,
        { ids = { 11137 }, amount = 1 },
        { ids = { 11174 }, amount = 2 },
    }
local recipe_ArcaneForge = {
        yield = 1,
        { ids = { 273128 }, amount = 1 },
        { ids = { 14344 }, amount = 2 },
        { ids = { 16203 }, amount = 4 },
    }

CampFireManagerData['Forever'].RecipeDB['Enchanting'] = {
    [279976] = recipe_EnchantedLute,
    [279985] = recipe_ArcaneSalvager,
    [279987] = recipe_ArcaneForge,
}
end

do -- Cooking
local recipe_CookiesFeastTier2 = { yield = 1, { ids = { 12037 }, amount = 1 }, { ids = { 12204 }, amount = 2 }, { ids = { 3713 }, amount = 1 }, }
local recipe_JourneymanCampfireTier2 = { yield = 1, { ids = { 11291 }, amount = 1 }, }
local recipe_ExpertCampfireTier3 = { yield = 1, { ids = { 272941 }, amount = 1 }, }
local recipe_BasicCampfireTier1 = { yield = 1, { ids = { 4470 }, amount = 1 }, }
local recipe_IronOvenTier4 = { yield = 1, { ids = { 10284 }, amount = 10 }, { ids = { 159 }, amount = 5 }, { ids = { 3713 }, amount = 4 }, }

CampFireManagerData['Forever'].RecipeDB['Cooking'] = {
    [279957] = recipe_CookiesFeastTier2,
    [279961] = recipe_JourneymanCampfireTier2,
    [279974] = recipe_ExpertCampfireTier3,
    [279981] = recipe_BasicCampfireTier1,
    [279982] = recipe_IronOvenTier4,
}
end

do -- FirstAid
local recipe_LinenBandage = {
        yield = 1,
        { ids = { 2589 }, amount = 1 },
    }
local recipe_AntiVenom = {
        yield = 1,
        { ids = { 1475 }, amount = 1 },
    }
local recipe_StrongAntiVenom = {
        yield = 1,
        { ids = { 1288 }, amount = 1 },
    }
local recipe_MageWeaveBandage = {
        yield = 1,
        { ids = { 4338 }, amount = 1 },
    }
local recipe_HeavyRuneClothBandage = {
        yield = 1,
        { ids = { 14047 }, amount = 2 },
    }
    local recipe_ToxinStudy = { yield = 1, { ids = { 6452 }, amount = 1 }, { ids = { 8544 }, amount = 2 }, { ids = { 4470 }, amount = 2 }, }
    local recipe_PlagueDoctorsLaboratory = { yield = 1, { ids = { 4470 }, amount = 2 }, { ids = { 6453 }, amount = 2 }, { ids = { 14530 }, amount = 5 }, }
    local recipe_FirstAidKit = { yield = 1, { ids = { 1251 }, amount = 3 }, { ids = { 159 }, amount = 1 }, }

CampFireManagerData['Forever'].RecipeDB['FirstAid'] = {
    [1251] = recipe_LinenBandage,
    [6452] = recipe_AntiVenom,
    [6453] = recipe_StrongAntiVenom,
    [8544] = recipe_MageWeaveBandage,
    [14530] = recipe_HeavyRuneClothBandage,
    [279940] = recipe_ToxinStudy,
    [279951] = recipe_PlagueDoctorsLaboratory,
    [279968] = recipe_FirstAidKit,
}
end

do -- Fishing
    local recipe_FishingRack = { yield = 1, { ids = { 4470 }, amount = 2 }, { ids = { 8925 }, amount = 1 }, { ids = { 8365 }, amount = 2 }, }
    local recipe_FishingHut = { yield = 1, { ids = { 4470 }, amount = 5 }, { ids = { 14048 }, amount = 2 }, { ids = { 273295 }, amount = 1 }, }
    local recipe_FishBowl = { yield = 1, { ids = { 6291 }, amount = 1 }, { ids = { 3371 }, amount = 1 }, }

CampFireManagerData['Forever'].RecipeDB['Fishing'] = {
    [279965] = recipe_FishingRack,
    [279966] = recipe_FishingHut,
    [279967] = recipe_FishBowl,
}
end


