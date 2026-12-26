--[[
=====================================================================
    PulseX Hub  v6.3   |   Blox Fruits        (24/12/2026 - build 63b)
    ---------------------------------------------------------------
    - Pure Roblox ScreenGui (No Rayfield / No Drawing / No external lib)
    - Compatible: Velocity, Volcano, Solara, Delta, Fluxus, Arceus X, CodeX, Hydrogen
    - Two-layer Smoked Glass UI + Sidebar Search + 12 Streamlined Tabs
    - Bilingual VI / EN + 5 Live Themes (PulseX Cyan, Banana Gold, Violet, Crimson, Emerald)
    - LeftCtrl (Ctrl Trai) to toggle UI (or draggable floating PX emblem)
=====================================================================
]]

--====================== STATE (BACKWARD COMPAT + v5.0) ======================
local F = {
    Lang           = "vi",           -- "vi" | "en"
    Theme          = "Pearl Light",  -- [PX-PATCH v6.7] bright high-contrast default theme
    WindowTrans    = 2,              -- [PX-PATCH v6.7] crisp nearly-opaque window transparency % (0..50)
    -- farm
    Farm           = false,
    Attack         = false,
    Skill          = false,
    SkZ            = true,
    SkX            = true,
    SkC            = true,
    SkV            = true,
    SkF            = false,
    AutoClick      = true,
    Range          = 300,
    AttackDist     = 14,
    TargetName     = "",
    MobName        = "",
    SelectedMob    = "",
    FarmMode       = "Level",        -- Level | Quest | Nearest | Name | Bones | Katakuri | Mastery
    Weapon         = "Melee",        -- Melee | Sword | Gun | Blox Fruit
    Height         = 19,
    FastAttack     = true,
    BringMob       = true,
    BringRange     = 340,
    -- [PX-PATCH v6.9] Gom quai sat 1 diem ngay duoi nhan vat (ban kinh nho + ha sau 14 studs)
    BringRing      = 1.2,
    BringDrop      = 14,
    MasteryHP      = 30,
    MasteryWeapon  = "Blox Fruit",
    SkillKeys      = "ZXCV",
    QuestOverride  = "",
    AutoCakeDim    = false,
    SafeSky        = false,
    SafeSkyHP      = 30,
    AutoV3         = false,
    AutoV4         = false,
    AntiStuck      = true,
    AutoElite      = false,
    AutoKen        = false,
    SpeedOn        = false,
    JumpOn         = false,
    -- chest / fruit / shop
    Chest          = false,
    ChestHop       = false,
    ChestDelay     = 8,              -- x0.05s = 0.4s
    Fruit          = false,
    AutoStoreFruit = false,
    FruitRange     = 5000,
    AutoGacha      = false,
    AutoBone       = false,
    SelectedStyle  = "Dragon Talon",
    AutoBuyStyle   = false,          -- [PX-PATCH v6.4] auto buy/equip selected fighting style
    SelectedTeam   = "Marines",      -- [PX-PATCH v6.4] team selector for Settings tab
    -- quest / stat
    Quest          = true,
    AutoAbandonWrongQuest = true,    -- [PX-PATCH v7.1] abandon stale/lower-bracket quest on level up
    StatAuto       = false,
    StatPriority   = "Melee",
    -- moving
    FlySpeed       = 295,             -- [PX-PATCH v6.8] Safe anti-rollback PBD flight speed (120..305)
    FlyHeight      = 120,
    UsePortal      = true,
    UseSub         = true,            -- (v6.3n) diem duoi nuoc: di tau ngam NPC, khong bay xuyen nuoc
    WalkOnWater    = true,            -- [PX-PATCH v6.7] Auto-enabled on boot, pre-physics Stepped pad, Settings only
    AutoTravel     = false,           -- [PX-PATCH v6.6] Toggle-driven travel in Teleport Island tab
    TPMode         = "auto",          -- (v6.3) bay + cong tu dong, khong con che do rieng
    Fly            = false,
    SelectedIsland = "",
    SelectedGate   = "",
    FarmSelectedMob = false,
    -- esp
    ESPPlayer      = false,
    ESPMob         = false,
    ESPChest       = false,
    ESPFruit       = false,
    ESPBoss        = false,
    ESPSea         = false,
    ESPIsland      = false,
    ESPDist        = true,
    -- misc / perf
    Speed          = 40,
    Jump           = 50,
    NoClip         = false,
    AntiAFK        = true,
    Fullbright     = false,
    NoFog          = false,
    LowCPU         = false,
    Buso           = true,
    -- raid & kill aura
    RaidAuto       = false,
    RaidAutoBuy    = false,
    RaidKill       = false,
    RaidKillAura   = true,
    RaidHeight     = 65,
    RaidType       = "Normal",       -- "Normal" | "Advanced"
    RaidChip       = "Flame",
    KillAura       = false,
    AuraRange      = 450,
    -- sea event
    SeaKill        = false,
    SeaDodge       = false,
    SeaHP          = 30,
    SeaRange       = 1200,
    SeaHeight      = 42,
    SeaHuntSB      = true,
    SeaHuntTS      = true,
    SeaHuntMobs    = true,
    SeaHuntShip    = true,
    SeaCycleWeapon = true,
    SeaReturnBoat  = true,
    AutoSailSea    = false,
    SeaZone        = "Zone 6 (Rough Sea)",
    SeaTarget      = "All",           -- [PX-PATCH v6.6] Consolidated Sea Event filter dropdown
    BoatSpeedOn    = false,
    BoatSpeed      = 320,
    -- pvp
    PvPAuto        = false,
    PvPRange       = 300,
    PvPBehind      = true,
    SelectedPlayer = "",
    -- status / server
    InputJobId     = "",
    SpamJoin       = false,
    HopDelay       = 3,
    -- boss
    BossAuto       = false,
    HopAfterBoss   = false,          -- [PX-PATCH v6.4] hop server if no boss found for 10s
    BossRange      = 5000,
    BossName       = "",
    SelectedBoss   = "",
    StopOnSpecialItem = false,       -- [PX-PATCH v6.4] pause all when Chalice / Fist detected
    -- [PX-PATCH v6.5] Quest Lv 3000 & Yoru V2 / V3 toggles
    AutoSecretQuest   = false,
    AutoHopSecretHint = false,
    AutoCombatV2      = false,
    AutoYoruV2        = false,
    AutoYoruV3        = false,
    -- [PX-PATCH v6.6] Tiki Outpost Boss (Tyrant of the Skies)
    AutoTikiBoss      = false,
    AutoBreakTikiPots = true,
    -- [PX-PATCH v7.0] Christmas Event & Volcano (Prehistoric Island)
    AutoChristmas       = false,
    AutoXmasGifts       = true,
    AutoXmasChimney     = true,
    AutoXmasCandy       = true,
    AutoXmasKrampus     = true,
    AutoXmasGacha       = false,
    AutoVolcano         = false,
    AutoVolcanoSail     = true,
    AutoVolcanoStart    = true,
    AutoVolcanoPressure = true,
    AutoVolcanoGolems   = true,
    AutoVolcanoLoot     = true,
    VolcanoWeapon       = "Auto (Skull Guitar)",
    -- webhook
    HookURL        = "",
    DiscordUserId  = "",             -- [PX-PATCH v6.4] optional Discord user ID mention
    HookProfile    = false,          -- [PX-PATCH v6.4] account profile alert every 5m
    HookFruit      = true,
    HookEvent      = true,
    HookDeath      = true,
    HookLevel      = true,
    -- system
    Action         = "San sang",
    Stop           = false,
}

local PX = {}
PX.SessionStart = os.clock()

-- [PX-PATCH v6.5] Consolidated config table (coordinates, items, mobs, weapons, timeouts)
PX.CFG = {
    RAID = {
        baseBackoff    = 1.5,
        maxBackoff     = 12.0,
        streamInterval = 4.0,
        buyInterval    = 3.5,
        chipKeywords   = { "microchip", "vi mach", "vi mạch" },
    },
    QUEST_3000 = {
        requiredSea    = 1,
        hopMissTimeout = 25,
        islandDwellSec = 2.5,
        interactDist   = 45,
        promptCooldown = 1.2,
        marineFortress = Vector3.new(-4914, 66, 4281),
        fountainCity   = Vector3.new(5127, 74, 4105),
        fullMoonId     = "9709149431",
        bossNames      = {
            "Awakened", "Sky Warlord", "Gorilla King", "Yeti",
            "Fishman Lord", "Chef", "Chief Warden", "Warden",
            "Swan", "Cyborg", "Magma General", "Magma Admiral",
            "Vice Admiral", "Saber Expert", "Greybeard",
        },
        waypoints = {
            { name = "Middle Town",     pos = Vector3.new(-690, 15, 1580),   npc = { "Secrets Master", "Robotmega" } },
            { name = "Marine Fortress", pos = Vector3.new(-4914, 66, 4281),  npc = { "Parlus" } },
            { name = "Jungle",          pos = Vector3.new(-1612, 50, 150),   npc = nil },
            { name = "Pirate Village",  pos = Vector3.new(-1181, 20, 3803),  npc = nil },
            { name = "Desert",          pos = Vector3.new(944, 36, 4373),    npc = nil },
            { name = "Frozen Village",  pos = Vector3.new(1347, 120, -1319), npc = { "Indra" } },
            { name = "Skylands",        pos = Vector3.new(-4607, 884, -1667),npc = nil },
            { name = "Upper Skylands",  pos = Vector3.new(-7894, 5556, -380),npc = nil },
            { name = "Prison",          pos = Vector3.new(4875, 26, 734),    npc = nil },
            { name = "Colosseum",       pos = Vector3.new(-1427, 22, -2792), npc = nil },
            { name = "Magma Village",   pos = Vector3.new(-5247, 32, 8504),  npc = nil },
            { name = "Underwater City", pos = Vector3.new(61163, 32, 1819),  npc = nil },
            { name = "Fountain City",   pos = Vector3.new(5127, 74, 4105),   npc = nil },
        },
    },
    YORU_V2 = {
        requiredSea  = 1,
        weaponNames  = { "Dark Blade", "Yoru", "Kiem Bong Toi", "Kiếm Bóng Tối" },
        stepTimeout  = 18,
        maxRetries   = 3,
        letterRadius = 55,
        waypoints    = {
            { kind = "npc",    label = "Robotmega (Middle Town)",         npc = { "Robotmega" },     pos = Vector3.new(-690, 15, 1580) },
            { kind = "npc",    label = "Indra (Frozen Village)",          npc = { "Indra", "Dog" },  pos = Vector3.new(1390, 38, -1325) },
            { kind = "letter", label = "Love Letter #1 (Frozen Village)", npc = nil,                 pos = Vector3.new(1385, 35, -1360) },
            { kind = "letter", label = "Love Letter #2 (Skylands)",       npc = nil,                 pos = Vector3.new(-4955, 718, -2625) },
            { kind = "letter", label = "Love Letter #3 (Marine Fortress)",npc = nil,                 pos = Vector3.new(-5085, 22, 4325) },
            { kind = "npc",    label = "Return Robotmega (Middle Town)",  npc = { "Robotmega" },     pos = Vector3.new(-690, 15, 1580) },
        },
    },
    YORU_V3 = {
        requiredSea   = 2,
        itemName      = "Fist of Darkness",
        bossName      = "Darkbeard",
        stuckTimeout  = 18,
        secretDoorPos = Vector3.new(-5565, 315, -2965),
        safeHoverPos  = Vector3.new(-5565, 345, -2965),
        arenaAltarPos = Vector3.new(3780, 15, -3498),
    },
    -- [PX-PATCH v6.9] Tiki Outpost Boss & Pot Smasher config
    TIKI_BOSS = {
        requiredSea    = 3,
        centerPos      = Vector3.new(-16641, 232, 435),
        arenaPos       = Vector3.new(-16655, 218, 445),
        potHitDuration = 1.8,
        potCooldownSec = 18,
        bossNames      = { "Tyrant of the Skies", "Tyrant" },
        mobs           = { "Isle Outlaw", "Island Boy", "Sun-kissed Warrior", "Isle Champion", "Serpent Hunter", "Skull Slayer" },
        potKeywords    = { "pot", "jar", "vase", "urn", "vessel", "claypot", "amphora", "chum", "breakable" },
    },
    -- [PX-PATCH v7.0] Christmas Event config (North Pole, Santa Chimneys, Gift Boxes, Krampus, Gacha)
    CHRISTMAS = {
        islandKeywords     = { "north pole", "christmas", "winter event", "xmas" },
        santaNames         = { "Santa", "Santa Claus", "Saint Nick" },
        treeElfNames       = { "Tree Elf", "Christmas Tree Elf", "Elf" },
        bossNames          = { "Krampus", "Grinch", "Santa Boss" },
        mobKeywords        = { "elf", "candy", "grinch", "nutcracker", "gingerbread", "reindeer", "snow demon", "snowman", "frost" },
        giftKeywords       = { "present", "gift", "christmasgift", "holidaygift", "giftbox" },
        chimneyKeywords    = { "chimney", "fireplace" },
        chimneyCooldownSec = 35,
        boxHitDuration     = 1.6,
        boxCooldownSec     = 16,
        gachaInterval      = 8,
    },
    -- [PX-PATCH v7.0] Volcano / Prehistoric Island config (Sea Danger 6, Fossil Relic, Pressure Cracks, Lava Golems, Rewards)
    VOLCANO = {
        requiredSea      = 3,
        zone6Pos         = Vector3.new(-36500, 12, 3400),
        islandKeywords   = { "prehistoric", "volcano" },
        golemNames       = { "Lava Golem", "Volcanic Golem", "Magma Golem", "Prehistoric" },
        crackKeywords    = { "crack", "vent", "pressure", "hotspot", "geyser", "fissure", "magmarock" },
        relicKeywords    = { "relic", "fossil", "skull", "altar", "pedestal" },
        rewardKeywords   = { "dragonegg", "dragon egg", "dinobone", "dinosaur bone", "fossilbone", "egg", "bone" },
        crackHitDuration = 1.6,
        crackCooldownSec = 8,
        safeRoofOffset   = 88,
    },
}

local function safe(fn, ...)
    local ok, res = pcall(fn, ...)
    if ok then return res end
    return nil
end

safe(function() print("[PulseX] Booting v6.3...") end)

if not safe(function() return game:IsLoaded() end) then
    safe(function() game.Loaded:Wait() end)
end

--====================== SERVICES ======================
function PX.svc(name)
    return safe(function() return game:GetService(name) end)
        or safe(function() return game:FindService(name) end)
end

local Players   = PX.svc("Players")
local UIS       = PX.svc("UserInputService")
local RS        = PX.svc("RunService")
local TS        = PX.svc("TweenService")
local Lighting  = PX.svc("Lighting")
local VU        = PX.svc("VirtualUser")
local TP        = PX.svc("TeleportService")
local VIM       = PX.svc("VirtualInputManager")
local RServ     = PX.svc("ReplicatedStorage")
local CollS     = PX.svc("CollectionService")
local HttpS     = PX.svc("HttpService")

local plr = Players and Players.LocalPlayer or nil
if not plr and Players then
    local t0 = os.clock()
    while not plr and (os.clock() - t0) < 15 do
        task.wait(0.1)
        plr = Players.LocalPlayer
    end
end

--====================== GUI ROOT (SELF-HEALING) ======================
function PX.cleanOldGui(parent)
    if not parent then return end
    safe(function()
        for _, ch in ipairs(parent:GetChildren()) do
            if ch:IsA("ScreenGui") and tostring(ch.Name):sub(1, 7) == "PulseX_" then
                ch:Destroy()
            end
        end
    end)
end

function PX.mountGui(gui)
    local cands = {}
    local hui = safe(function() return type(gethui) == "function" and gethui() or nil end)
    if hui then
        if safe(function() return hui:IsA("ScreenGui") end) then
            local hp = safe(function() return hui.Parent end)
            if hp then cands[#cands + 1] = hp end
        end
        cands[#cands + 1] = hui
    end
    local cg = PX.svc("CoreGui")
    if cg then cands[#cands + 1] = cg end
    local pg = safe(function()
        return plr and (plr:FindFirstChildOfClass("PlayerGui") or plr:WaitForChild("PlayerGui", 10)) or nil
    end)
    if pg then cands[#cands + 1] = pg end

    for _, p in ipairs(cands) do PX.cleanOldGui(p) end
    for _, p in ipairs(cands) do
        safe(function() gui.Parent = p end)
        if gui.Parent == p then break end
    end

    task.spawn(function()
        task.wait(0.25)
        if not gui or F.Stop then return end
        local okSize = safe(function() return gui.Parent ~= nil and gui.AbsoluteSize.X > 0 and gui.AbsoluteSize.Y > 0 end)
        if not okSize then
            if cg and gui.Parent ~= cg then
                safe(function() gui.Parent = cg end)
                task.wait(0.15)
            end
            okSize = safe(function() return gui.Parent ~= nil and gui.AbsoluteSize.X > 0 and gui.AbsoluteSize.Y > 0 end)
            if not okSize then
                local pg2 = safe(function()
                    return plr and (plr:FindFirstChildOfClass("PlayerGui") or plr:WaitForChild("PlayerGui", 10)) or nil
                end)
                if pg2 then safe(function() gui.Parent = pg2 end) end
            end
            if PX.fit then safe(PX.fit) end
        end
    end)
end

if getgenv and getgenv().PulseX_Gui then
    safe(function() getgenv().PulseX_Gui:Destroy() end)
end
safe(function() if RS then RS:UnbindFromRenderStep("PulseX_Move") end end)

local sg = Instance.new("ScreenGui")
sg.Name = "PulseX_" .. tostring(math.random(100000, 999999))
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.DisplayOrder = 999999
sg.Enabled = true
PX.mountGui(sg)
if getgenv then getgenv().PulseX_Gui = sg end

--====================== THEMES (BRIGHT PEARL LIGHT & LUMINOUS DARK - v6.7) ======================
-- [PX-PATCH v6.7] Full-palette live theme engine (surfaces + strokes + text + accents)
PX.THEME_BASES = {
    Light = {
        isLight         = true,
        Shell           = Color3.fromRGB(230, 237, 248),
        ShellRim        = Color3.fromRGB(168, 186, 214),
        TopBg           = Color3.fromRGB(244, 248, 254),
        Panel           = Color3.fromRGB(241, 246, 253),
        HeaderBg        = Color3.fromRGB(233, 240, 251),
        Row             = Color3.fromRGB(255, 255, 255),
        InfoBg          = Color3.fromRGB(247, 250, 255),
        RowHover        = Color3.fromRGB(240, 246, 255),
        RowStroke       = Color3.fromRGB(200, 212, 230),
        Input           = Color3.fromRGB(237, 243, 252),
        InputDim        = Color3.fromRGB(234, 240, 250),
        InputStroke     = Color3.fromRGB(182, 198, 222),
        TabActive       = Color3.fromRGB(219, 234, 254),
        TabActiveStroke = Color3.fromRGB(130, 174, 248),
        TabActiveText   = Color3.fromRGB(20, 74, 196),
        TabIdle         = Color3.fromRGB(51, 65, 85),
        BadgeBg         = Color3.fromRGB(228, 238, 253),
        Text            = Color3.fromRGB(15, 23, 42),
        Muted           = Color3.fromRGB(71, 85, 105),
        SectionText     = Color3.fromRGB(24, 88, 208),
        BoxOff          = Color3.fromRGB(184, 198, 218),
        DropBg          = Color3.fromRGB(245, 249, 255),
        Danger          = Color3.fromRGB(220, 38, 68),
        Ok              = Color3.fromRGB(16, 154, 92),
        Warn            = Color3.fromRGB(214, 118, 8),
    },
    Dark = {
        isLight         = false,
        Shell           = Color3.fromRGB(24, 31, 45),
        ShellRim        = Color3.fromRGB(72, 90, 122),
        TopBg           = Color3.fromRGB(30, 39, 56),
        Panel           = Color3.fromRGB(29, 37, 53),
        HeaderBg        = Color3.fromRGB(36, 46, 66),
        Row             = Color3.fromRGB(41, 52, 73),
        InfoBg          = Color3.fromRGB(36, 46, 65),
        RowHover        = Color3.fromRGB(51, 64, 90),
        RowStroke       = Color3.fromRGB(70, 88, 120),
        Input           = Color3.fromRGB(27, 35, 50),
        InputDim        = Color3.fromRGB(25, 32, 46),
        InputStroke     = Color3.fromRGB(68, 86, 118),
        TabActive       = Color3.fromRGB(48, 64, 92),
        TabActiveStroke = Color3.fromRGB(86, 128, 198),
        TabActiveText   = Color3.fromRGB(255, 255, 255),
        TabIdle         = Color3.fromRGB(206, 217, 234),
        BadgeBg         = Color3.fromRGB(33, 44, 64),
        Text            = Color3.fromRGB(250, 252, 255),
        Muted           = Color3.fromRGB(186, 200, 222),
        SectionText     = Color3.fromRGB(110, 198, 255),
        BoxOff          = Color3.fromRGB(64, 78, 104),
        DropBg          = Color3.fromRGB(32, 41, 58),
        Danger          = Color3.fromRGB(248, 88, 112),
        Ok              = Color3.fromRGB(52, 232, 158),
        Warn            = Color3.fromRGB(255, 204, 88),
    },
}

PX.THEMES = {
    ["Pearl Light"] = {
        base        = "Light",
        Accent      = Color3.fromRGB(37, 99, 235),
        AccentBtn   = Color3.fromRGB(29, 78, 216),
        AccentSel   = Color3.fromRGB(37, 99, 235),
        AccentDim   = Color3.fromRGB(96, 148, 244),
        SectionText = Color3.fromRGB(24, 88, 208),
    },
    ["Mint Daylight"] = {
        base            = "Light",
        Accent          = Color3.fromRGB(5, 150, 105),
        AccentBtn       = Color3.fromRGB(4, 120, 87),
        AccentSel       = Color3.fromRGB(5, 150, 105),
        AccentDim       = Color3.fromRGB(52, 196, 152),
        TabActive       = Color3.fromRGB(209, 250, 229),
        TabActiveStroke = Color3.fromRGB(52, 211, 153),
        TabActiveText   = Color3.fromRGB(6, 95, 70),
        BadgeBg         = Color3.fromRGB(220, 246, 236),
        SectionText     = Color3.fromRGB(4, 120, 87),
    },
    ["Crystal Night"] = {
        base        = "Dark",
        Accent      = Color3.fromRGB(78, 172, 255),
        AccentBtn   = Color3.fromRGB(50, 142, 238),
        AccentSel   = Color3.fromRGB(38, 118, 210),
        AccentDim   = Color3.fromRGB(82, 152, 226),
        SectionText = Color3.fromRGB(110, 198, 255),
    },
    ["Sky Blue"] = {
        base        = "Dark",
        Accent      = Color3.fromRGB(59, 168, 255),
        AccentBtn   = Color3.fromRGB(45, 136, 232),
        AccentSel   = Color3.fromRGB(36, 112, 198),
        AccentDim   = Color3.fromRGB(74, 144, 218),
        SectionText = Color3.fromRGB(110, 198, 255),
    },
    ["PulseX Cyan"] = {
        base        = "Dark",
        Accent      = Color3.fromRGB(24, 222, 255),
        AccentBtn   = Color3.fromRGB(0, 178, 212),
        AccentSel   = Color3.fromRGB(0, 138, 170),
        AccentDim   = Color3.fromRGB(44, 168, 198),
        SectionText = Color3.fromRGB(80, 232, 255),
    },
    ["Royal Violet"] = {
        base        = "Dark",
        Accent      = Color3.fromRGB(168, 122, 255),
        AccentBtn   = Color3.fromRGB(132, 82, 220),
        AccentSel   = Color3.fromRGB(108, 66, 185),
        AccentDim   = Color3.fromRGB(136, 102, 206),
        SectionText = Color3.fromRGB(196, 162, 255),
    },
    ["Emerald"] = {
        base        = "Dark",
        Accent      = Color3.fromRGB(52, 232, 158),
        AccentBtn   = Color3.fromRGB(36, 186, 126),
        AccentSel   = Color3.fromRGB(28, 146, 98),
        AccentDim   = Color3.fromRGB(56, 176, 126),
        SectionText = Color3.fromRGB(92, 240, 180),
    },
    ["Amber Gold"] = {
        base        = "Dark",
        Accent      = Color3.fromRGB(250, 204, 72),
        AccentBtn   = Color3.fromRGB(218, 170, 48),
        AccentSel   = Color3.fromRGB(178, 134, 34),
        AccentDim   = Color3.fromRGB(196, 162, 74),
        SectionText = Color3.fromRGB(255, 220, 118),
    },
    ["Crimson Rose"] = {
        base        = "Dark",
        Accent      = Color3.fromRGB(255, 104, 132),
        AccentBtn   = Color3.fromRGB(220, 68, 96),
        AccentSel   = Color3.fromRGB(176, 50, 74),
        AccentDim   = Color3.fromRGB(196, 96, 116),
        SectionText = Color3.fromRGB(255, 148, 168),
    },
}
-- Backward compatibility aliases for saved configs
PX.THEMES["Violet"]        = PX.THEMES["Royal Violet"]
PX.THEMES["Ice"]           = PX.THEMES["Crystal Night"]
PX.THEMES["Banana Gold"]   = PX.THEMES["Amber Gold"]
PX.THEMES["Crimson Pulse"] = PX.THEMES["Crimson Rose"]

PX.THEME_NAMES = { "Pearl Light", "Mint Daylight", "Crystal Night", "Sky Blue", "PulseX Cyan", "Royal Violet", "Emerald", "Amber Gold", "Crimson Rose" }

local THEME = {}
local function PX_loadThemeTokens(name)
    local p = PX.THEMES[name] or PX.THEMES["Pearl Light"]
    local b = PX.THEME_BASES[p.base or "Light"] or PX.THEME_BASES.Light
    for k, v in pairs(b) do THEME[k] = v end
    for k, v in pairs(p) do
        if k ~= "base" then THEME[k] = v end
    end
end
PX_loadThemeTokens("Pearl Light")

PX.accentHooks = {}
function PX.bindAccent(fn)
    PX.accentHooks[#PX.accentHooks + 1] = fn
    safe(fn)
end
function PX.applyTheme(name)
    local key = PX.THEMES[name] and name or "Pearl Light"
    F.Theme = key
    PX_loadThemeTokens(key)
    for _, fn in ipairs(PX.accentHooks) do safe(fn) end
end
function PX.applyWindowTrans(pct)
    F.WindowTrans = math.clamp(tonumber(pct) or 2, 0, 50)
    if PX.Main then
        safe(function() PX.Main.BackgroundTransparency = F.WindowTrans / 100 end)
    end
end

--====================== BILINGUAL (VI / EN) ======================
local EN_MAP = {
    -- Sidebar group headers
    ["TONG QUAN"] = "OVERVIEW",
    ["FARM"] = "FARM",
    ["VAT PHAM"] = "ITEMS",
    ["THE GIOI"] = "WORLD",
    ["NHAN VAT"] = "CHARACTER",
    ["HE THONG"] = "SYSTEM",
    -- Tabs
    ["Cua hang"] = "Shop",
    ["Trang thai & SV"] = "Status And Server",
    ["Nhan vat"] = "LocalPlayer",
    ["Cai dat Farm"] = "Setting Farm",
    ["Auto Farm"] = "Farming",
    ["Boss & Ruong"] = "Boss & Chest",
    ["Trai & Raid"] = "Fruit And Raid",
    ["Su kien Bien"] = "Sea Event",
    ["ESP"] = "ESP",
    ["PVP"] = "PVP",
    ["Webhook"] = "Tab Webhook",
    ["Cai dat"] = "Setting",
    -- Section headers
    ["Cua hang & Tien ich"] = "Misc Shop",
    ["Vo thuat (Fighting Style)"] = "Fighting Shop",
    ["Thong tin Server"] = "Status",
    ["Dieu khien Server"] = "Server",
    ["Di chuyen & Dao"] = "Movement & Islands",
    ["Chi so & Toc"] = "Character & Race",
    ["Cau hinh danh & vu khi"] = "Config Farm",
    ["An toan & Chi so"] = "Safety & Stats",
    ["Chon & Giu Skill"] = "Hold & Select Skill",
    ["Che do Farm chinh"] = "Farming Mode",
    ["Nhiem vu (Quest)"] = "Quest System",
    ["Quai & Tuy chon"] = "Target Mob",
    ["Auto Boss"] = "Auto Boss",
    ["Auto Nhat Ruong"] = "Auto Chest",
    ["Trai Ac Quy"] = "Devil Fruit",
    ["Auto Raid"] = "Raids",
    ["San Su kien Bien"] = "Sea Events",
    ["Dao Bi An & Thuyen"] = "Special Islands & Boat",
    ["Hien thi Xuyen tuong"] = "ESP Overlay",
    ["Auto PVP"] = "Auto PVP",
    ["Hanh dong PVP"] = "Actions",
    ["Thong bao Discord"] = "Discord Webhook",
    ["Giao dien & Ngon ngu"] = "Theme & Language",
    ["Toi uu FPS / Fix Lag"] = "Performance & Visuals",
    ["Cau hinh & Thoat"] = "Config & Unload",
    -- v6.3 new tabs & controls
    ["Bang dieu khien"] = "Dashboard",
    ["Dao & Dich chuyen"] = "Islands & Teleport",
    ["Raid"] = "Raid",
    ["Trai Ac Quy"] = "Devil Fruit",
    ["Trang thai nhanh"] = "Quick Status",
    ["Bat nhanh (1 cham)"] = "One-tap Toggles",
    ["Combo nhanh & Khan cap"] = "Combos & Panic",
    ["Meo nhanh"] = "Quick Tips",
    ["Dang lam: %s"] = "Now: %s",
    ["BAT COMBO FARM (Farm + Ruong + Trai + Aura)"] = "COMBO FARM (Farm + Chest + Fruit + Aura)",
    ["BAT COMBO BIEN (Sea + Sail + Aura)"] = "COMBO SEA (Sea + Sail + Aura)",
    ["BAT COMBO RAID (Raid + Aura)"] = "COMBO RAID (Raid + Aura)",
    ["Di chuyen nhanh"] = "Quick Travel",
    ["Lam moi diem den"] = "Refresh destinations",
    ["Dich chuyen nhanh (TP tuc thoi)"] = "Quick Teleport",
    ["Lam moi danh sach diem TP"] = "Refresh Teleport Points",
    ["Cong dich chuyen"] = "Portal Gates",
    ["Bay toi Dao"] = "Fly to Islands",
    ["Dao dac biet & Submerged"] = "Special Islands & Submerged",
    ["Di toi Mirage Island"] = "Travel to Mirage Island",
    ["Di toi Kitsune Island"] = "Travel to Kitsune Island",
    ["Di toi Prehistoric Island"] = "Travel to Prehistoric Island",
    ["Xuong Submerged (Dao Ca Tiki)"] = "Enter Submerged Island",
    ["Thuyen & Lai"] = "Boat & Sailing",
    ["Di toi Thuyen cua minh"] = "Go to My Boat",
    ["Di toi Phong Raid"] = "Travel to Raid Lobby",
    ["Bay & Di chuyen"] = "Flight & Movement",
    ["Chi so & Toc"] = "Stats & Speed",
    ["Toc do & Suc manh"] = "Race & Power",
    ["Tu cuu khi ket (Anti-Stuck)"] = "Anti-Stuck (Auto Fix)",
    ["Ket duong se tu nhay len thay vi bo muc tieu"] = "Lifts up instead of giving up on target",
    ["Reset Nhan vat (Hoi sinh)"] = "Reset Character (Respawn)",
    ["Auto Raid (co chip la vao)"] = "Auto Raid (With Chip)",
    ["Auto nhat Ruong"] = "Auto Collect Chests",
    ["Auto nhat Trai"] = "Auto Collect Fruits",
    ["Auto san Sea Event"] = "Auto Kill Sea Events",
    ["Farm quai da chon"] = "Farm Selected Mob",
    ["Ho tro san bien"] = "Sea Support",
    ["Mo Shop Trai Ac Quy"] = "Open Fruit Shop",
    ["Nhap Code 2x EXP"] = "Redeem 2x EXP Codes",
    ["Nhat & Cat Trai"] = "Collect & Store Fruits",
    ["Dem Fruit dang roi"] = "Count Dropped Fruits",
    ["Cat het Fruit dang cam vao tui"] = "Store All Held Fruits",
    ["Random Fruit ngay (tai cho)"] = "Random Fruit Now (In Place)",
    ["Chip & Loai Raid"] = "Chip & Raid Type",
    ["Cong Trai: an/hien menu  |  Theme + Ngon ngu o tab Cai dat"] = "LeftCtrl: toggle menu  |  Theme + Language in Settings",
    ["Ctrl Trai: an/hien menu  |  Theme + Ngon ngu o tab Cai dat"] = "LeftCtrl: toggle menu  |  Theme + Language in Settings",
    -- Controls
    ["Random Fruit (Gacha)"] = "Random Fruit (Gacha)",
    ["Tu dong Random Fruit"] = "Auto Random Fruit",
    ["Doi Xuong (Roll Bone)"] = "Roll Bones",
    ["Trade nhanh 10 lan Xuong"] = "Roll 10x Bones",
    ["Tu dong Doi Xuong"] = "Auto Roll Bones (Turbo)",
    ["Tu dong qua cong khi di xa"] = "Auto portal for long trips",
    ["Toc do bay (120-300)"] = "Flight Speed (120-300)",
    ["Do cao dung yen Raid"] = "Raid Sky Hover Height",
    ["Auto Farm Quai da chon"] = "Auto Farm Selected Mob",
    ["San Sea Beast"] = "Hunt Sea Beast",
    ["San Terrorshark"] = "Hunt Terrorshark",
    ["San Ca Map & Piranha"] = "Hunt Sharks & Piranha",
    ["San Thuyen Ma / Hai Tac"] = "Hunt Ghost/Pirate Ships",
    ["Xoay vong full Vu khi & Skill"] = "Cycle All Weapons & Skills",
    ["Do cao lo lung tren bien"] = "Hover Height Over Sea",
    ["Auto lai Thuyen ra vung bien"] = "Auto Sail to Danger Zone",
    ["Chon Vung Bien"] = "Select Sea Zone",
    ["Tu quay ve Thuyen khi danh xong"] = "Return to Boat After Kill",
    ["Bay ve Thuyen cua minh"] = "Fly to My Boat",
    ["ESP Su kien Bien"] = "ESP Sea Events",
    ["Mua Geppo (Nhay khong)"] = "Buy Air Jump (Geppo)",
    ["Mua Buso Haki"] = "Buy Aura (Buso Haki)",
    ["Mua Soru (Toc bien)"] = "Buy Flash Step (Soru)",
    ["Mua Ken Haki"] = "Buy Instinct (Ken Haki)",
    ["Reset Stat (2500 Frag)"] = "Stat Refund (2500 Frag)",
    ["Doi Toc (3000 Frag)"] = "Race Reroll (3000 Frag)",
    ["Mua Toc Cyborg"] = "Buy Cyborg Race",
    ["Mua Toc Ghoul"] = "Buy Ghoul Race",
    ["Vao phe Hai Tac"] = "Join Pirates",
    ["Vao phe Hai Quan"] = "Join Marines",
    ["Nhap toan bo Code 2x EXP"] = "Redeem All Codes",
    ["Mo Shop Trai Ac Quy"] = "Open Fruit Shop",
    ["Mo Bang Danh Hieu"] = "Open Titles NPC",
    ["Chon Vo Thuat"] = "Select Fighting Style",
    ["Mua / Doi Vo da chon"] = "Buy / Equip Selected Style",
    ["Ve Sea 1"] = "Travel Sea 1",
    ["Sang Sea 2"] = "Travel Sea 2",
    ["Sang Sea 3"] = "Travel Sea 3",
    ["Nhap JobId"] = "Input JobId",
    ["Spam Join JobId"] = "Spam Join JobId",
    ["Vao JobId"] = "Join JobId",
    ["Copy JobId"] = "Copy JobId",
    ["Doi Server (Hop)"] = "Hop Server",
    ["Vao lai Server (Rejoin)"] = "Rejoin Server",
    ["Dung bay ngay lap tuc"] = "Stop Moving Immediately",
    ["Che do di chuyen"] = "Movement Mode",
    ["Toc do bay (100-300)"] = "Flight Speed (100-300)",
    ["Do cao bay mac dinh"] = "Cruise Altitude",
    ["Bay tu do (WASD)"] = "Free Fly (WASD)",
    ["Chon Dao"] = "Select Island",
    ["Bay toi Dao da chon"] = "Fly to Selected Island",
    ["Bay ve Spawn"] = "Fly to Spawn",
    ["Bat WalkSpeed tuy chinh"] = "Enable WalkSpeed",
    ["Bat JumpPower tuy chinh"] = "Enable JumpPower",
    ["NoClip (Xuyen tuong)"] = "NoClip (Pass Walls)",
    ["Auto Bat Toc V3"] = "Auto Race V3",
    ["Auto Bat Toc V4"] = "Auto Race V4",
    ["Chon Vu Khi"] = "Select Weapon",
    ["Fast Attack (RegisterHit)"] = "Fast Attack (RegisterHit)",
    ["Auto Click M1"] = "Auto Click M1",
    ["Auto Buso Haki"] = "Auto Buso Haki",
    ["Auto Ken Haki"] = "Auto Ken Haki",
    ["Gom quai (Bring Mob)"] = "Bring Mob",
    ["Auto Elite Hunter (Elite Pirate)"] = "Auto Elite Hunter (Elite Pirate)",
    ["Ban kinh gom quai"] = "Bring Radius",
    ["Do cao tren dau quai"] = "Hover Height",
    ["Khoang cach tim quai"] = "Search Range",
    ["Khoang cach danh"] = "Attack Distance",
    ["Thoat len troi khi yeu mau"] = "Safe Mode: Sky Escape",
    ["Nguong mau (%)"] = "Low HP %",
    ["Auto tang chi so (Stat)"] = "Auto Add Stats",
    ["Chi so uu tien"] = "Priority Stat",
    ["Auto dung Skill"] = "Auto Use Skill",
    ["Vu khi ket lieu (Mastery)"] = "Mastery Finisher Weapon",
    ["Xa skill khi quai con (% HP)"] = "Use Skill Below (% HP)",
    ["Che do Farm"] = "Select Method Farm",
    ["Auto Farm"] = "Auto Farm",
    ["Tu nhan Quest"] = "Auto Accept Quest",
    ["Quest tuy chinh (Ten,So,Quai)"] = "Custom Quest (Name,Num,Mob)",
    ["Nhan Quest ngay"] = "Accept Quest Now",
    ["Luu vi tri NPC Quest"] = "Save Quest NPC Position",
    ["Chon Quai"] = "Select Mob",
    ["Lam moi danh sach Quai"] = "Refresh Mobs",
    ["Loc ten quai"] = "Filter Mob Name",
    ["Auto vao chieu Cake Prince"] = "Auto Cake Prince Dimension",
    ["Auto Attack tai cho"] = "Stationary Auto Attack",
    ["Chon Boss"] = "Select Boss",
    ["Lam moi danh sach Boss"] = "Refresh Bosses",
    ["Auto danh Boss"] = "Auto Kill Boss",
    ["Bay toi Boss gan nhat"] = "Fly to Nearest Boss",
    ["Ban kinh tim Boss"] = "Boss Search Range",
    ["Loc ten Boss (cach dau phay)"] = "Custom Boss Filter",
    ["Auto nhat Ruong"] = "Auto Collect Chests",
    ["Het Ruong tu doi Server"] = "Auto Hop When No Chests",
    ["Delay moi Ruong (x0.05s)"] = "Chest Delay (x0.05s)",
    ["Bay toi Ruong gan nhat"] = "Fly to Nearest Chest",
    ["Dem so Ruong"] = "Count Chests",
    ["Auto nhat Devil Fruit"] = "Auto Collect Fruits",
    ["Auto cat Fruit vao tui"] = "Auto Store Fruits",
    ["Bay toi Fruit gan nhat"] = "Fly to Nearest Fruit",
    ["Ban kinh tim Fruit"] = "Fruit Range",
    ["Chon Chip Raid"] = "Select Raid Chip",
    ["Loai Raid"] = "Raid Type",
    ["Mua Chip Raid"] = "Buy Raid Chip",
    ["Auto vao Raid"] = "Auto Start Raid",
    ["Auto Mua Chip Raid"] = "Auto Buy Raid Chip",
    ["Auto Di Raid (Co Chip o dau cung vao)"] = "Auto Raid A-Z (Enter From Anywhere)",
    ["Kill Aura trong Raid"] = "Raid Kill Aura",
    ["Kill Aura (Quet quai quanh minh)"] = "Kill Aura (Around Player)",
    ["Ban kinh Kill Aura"] = "Kill Aura Range",
    ["Vao Raid ngay (Tu moi vi tri)"] = "Enter Raid Now (From Anywhere)",
    ["Auto danh & qua dao Raid"] = "Auto Kill Raid & Next Island",
    ["Bat dau Raid"] = "Start Raid",
    ["Roi khoi Raid"] = "Leave Raid",
    ["Auto san Sea Event"] = "Auto Kill Sea Events",
    ["Auto ne khi yeu mau"] = "Auto Dodge Low HP",
    ["Ban kinh tim Sea Event"] = "Sea Event Range",
    ["Bay toi Sea Event gan nhat"] = "Fly to Nearest Sea Event",
    ["Quet Sea Event quanh day"] = "Scan Sea Events",
    ["Bay toi Dao Bi An (Mirage)"] = "Fly to Mirage Island",
    ["Bay toi Dao Cao (Kitsune)"] = "Fly to Kitsune Island",
    ["Bay toi Dao Nui Lua"] = "Fly to Prehistoric Island",
    ["Tang toc do Thuyen"] = "Boost Boat Speed",
    ["Toc do Thuyen"] = "Boat Speed",
    ["ESP Nguoi choi"] = "ESP Players",
    ["ESP Quai thuong"] = "ESP Mobs",
    ["ESP Boss"] = "ESP Bosses",
    ["ESP Ruong"] = "ESP Chests",
    ["ESP Devil Fruit"] = "ESP Devil Fruits",
    ["ESP Dao Bi An / Kitsune"] = "ESP Special Islands",
    ["Hien ten & khoang cach"] = "Show Name & Distance",
    ["Xoa sach ESP"] = "Clear All ESP",
    ["Chon Nguoi choi"] = "Select Player",
    ["Lam moi Nguoi choi"] = "Refresh Players",
    ["Auto danh Nguoi choi"] = "Auto Attack Player",
    ["Luon o sau lung dich"] = "Stay Behind Target",
    ["Ban kinh PVP"] = "PvP Range",
    ["Bay toi muc tieu"] = "Fly to Target",
    ["TP sau lung muc tieu"] = "TP Behind Target",
    ["Bat PvP"] = "Enable PvP",
    ["Reset Nhan vat"] = "Reset Character",
    ["URL Webhook Discord"] = "Discord Webhook URL",
    ["Bao nhat Fruit / Gacha"] = "Notify Fruit / Gacha",
    ["Bao Boss / Dao Bi An"] = "Notify Boss / Special Island",
    ["Bao khi len Level"] = "Notify Level Up",
    ["Bao khi chet"] = "Notify Death",
    ["Gui thu Webhook"] = "Send Test Webhook",
    ["Ngon ngu"] = "Language",
    ["Mau giao dien (Theme)"] = "UI Theme",
    ["Che do Low CPU / Fix Lag"] = "Low CPU / Fix Lag",
    ["Xoa suong mu (Remove Fog)"] = "Remove Fog",
    ["Fullbright (Sang map)"] = "Fullbright",
    ["Xoa hieu ung tang FPS"] = "FPS Boost (Clear Particles)",
    ["Anti AFK"] = "Anti-AFK",
    ["Luu cau hinh"] = "Save Config",
    ["Tai cau hinh"] = "Load Config",
    ["Xoa cau hinh"] = "Delete Config",
    ["TAT & Go PulseX"] = "STOP & Unload PulseX",
}

local function tr(s)
    if F.Lang == "en" then return EN_MAP[s] or s end
    return s
end

PX.langHooks = {}
function PX.bindLang(fn)
    PX.langHooks[#PX.langHooks + 1] = fn
    safe(fn)
end
function PX.refreshLang()
    for _, fn in ipairs(PX.langHooks) do safe(fn) end
end

--====================== UI PRIMITIVES ======================
function PX.mk(class, props, parent)
    local o = Instance.new(class)
    if props then
        for k, v in pairs(props) do o[k] = v end
    end
    if parent then o.Parent = parent end
    return o
end

function PX.corner(obj, r)
    return PX.mk("UICorner", { CornerRadius = UDim.new(0, r or 5) }, obj)
end

-- [PX-PATCH v6.7] Disabled transparency gradient washout so every card stays crisp and readable
function PX.liquid(obj, flip)
    return nil
end

function PX.tw(obj, dur, props, style, dir)
    if not TS then return nil end
    local t = TS:Create(
        obj,
        TweenInfo.new(dur or 0.18, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out),
        props
    )
    t:Play()
    return t
end

--====================== [PX-PATCH v6.7] BRIGHT CRISP HIGH-CONTRAST WINDOW ======================
PX.Main = PX.mk("Frame", {
    BackgroundColor3 = THEME.Shell,
    BackgroundTransparency = math.clamp((F.WindowTrans or 2) / 100, 0, 0.55),
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 700, 0, 460),
    ClipsDescendants = true,
    Visible = false,
}, sg)
PX.corner(PX.Main, 12)
PX.MainTopAccent = PX.mk("Frame", {
    BackgroundColor3 = THEME.Accent,
    Size = UDim2.new(1, 0, 0, 2),
    BorderSizePixel = 0,
    ZIndex = 5,
}, PX.Main)
PX.MainStroke = PX.mk("UIStroke", {
    Color = THEME.ShellRim,
    Thickness = 1.5,
    Transparency = 0.15,
}, PX.Main)
PX.bindAccent(function()
    PX.Main.BackgroundColor3 = THEME.Shell
    PX.MainStroke.Color = THEME.ShellRim
    PX.MainTopAccent.BackgroundColor3 = THEME.Accent
end)

PX.baseScale = 1
PX.scr = PX.mk("UIScale", { Scale = 1 }, PX.Main)
function PX.fit()
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    PX.baseScale = math.clamp(math.min((vp.X - 24) / 700, (vp.Y - 24) / 460), 0.5, 1.05)
    if PX.Main.Visible then PX.scr.Scale = PX.baseScale end
end
PX.fit()
safe(function()
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(PX.fit)
end)

-- [PX-PATCH v6.7] Outer Top Bar (46px): Emblem + Title + Badge (left) | Search + Mode + Lang + Close (right)
PX.Top = PX.mk("Frame", {
    BackgroundColor3 = THEME.TopBg,
    BackgroundTransparency = 0,
    Size = UDim2.new(1, 0, 0, 46),
    BorderSizePixel = 0,
}, PX.Main)
PX.TopDivider = PX.mk("Frame", {
    BackgroundColor3 = THEME.RowStroke,
    BackgroundTransparency = 0,
    Position = UDim2.new(0, 0, 1, -1),
    Size = UDim2.new(1, 0, 0, 1),
    BorderSizePixel = 0,
}, PX.Top)

-- [PX-PATCH v6.9] Custom layered Diamond + Lightning Bolt vector crest icon
function PX.buildCrestIcon(host, accentMode)
    if not host then return nil end
    local white = Color3.fromRGB(255, 255, 255)
    local isOrb = (accentMode == "orb")
    local inner = host
    if isOrb then
        inner = PX.mk("Frame", {
            BackgroundColor3 = THEME.Accent,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 32, 0, 32),
            BorderSizePixel = 0,
            ZIndex = (host.ZIndex or 1) + 1,
        }, host)
        PX.corner(inner, 10)
        local g = PX.mk("UIGradient", {
            Rotation = 135,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 224, 255)),
            }),
        }, inner)
        local _ = g
    end

    local zi = (inner.ZIndex or 1) + 1
    local diamond = PX.mk("Frame", {
        BackgroundColor3 = white,
        BackgroundTransparency = 0.82,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0.58, 0, 0.58, 0),
        Rotation = 45,
        BorderSizePixel = 0,
        ZIndex = zi,
    }, inner)
    PX.corner(diamond, 2)
    PX.mk("UIStroke", { Color = white, Thickness = 1.2, Transparency = 0.12 }, diamond)

    -- 3-piece sharp vector lightning bolt centered inside the diamond
    local bolt = PX.mk("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0.56, 0, 0.62, 0),
        ZIndex = zi + 1,
    }, inner)
    PX.mk("Frame", {
        BackgroundColor3 = white,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.56, 0, 0.27, 0),
        Size = UDim2.new(0.24, 0, 0.52, 0),
        Rotation = 22,
        BorderSizePixel = 0,
        ZIndex = zi + 1,
    }, bolt)
    PX.mk("Frame", {
        BackgroundColor3 = white,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0.58, 0, 0.18, 0),
        Rotation = -12,
        BorderSizePixel = 0,
        ZIndex = zi + 1,
    }, bolt)
    PX.mk("Frame", {
        BackgroundColor3 = white,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.44, 0, 0.73, 0),
        Size = UDim2.new(0.24, 0, 0.52, 0),
        Rotation = 22,
        BorderSizePixel = 0,
        ZIndex = zi + 1,
    }, bolt)

    if isOrb then
        PX.bindAccent(function()
            inner.BackgroundColor3 = THEME.Accent
        end)
    else
        PX.mk("UIGradient", {
            Rotation = 135,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 224, 255)),
            }),
        }, host)
    end
    return inner
end

PX.TopEmblem = PX.mk("Frame", {
    BackgroundColor3 = THEME.Accent,
    Position = UDim2.new(0, 12, 0.5, -14),
    Size = UDim2.new(0, 28, 0, 28),
    BorderSizePixel = 0,
}, PX.Top)
PX.corner(PX.TopEmblem, 8)
PX.embGlow = PX.mk("UIStroke", { Color = THEME.AccentDim, Thickness = 1.2, Transparency = 0.25 }, PX.TopEmblem)
PX.buildCrestIcon(PX.TopEmblem, "filled")

PX.TopTitle = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 46, 0, 0),
    Size = UDim2.new(0, 102, 1, 0),
    Font = Enum.Font.GothamBlack,
    Text = "PulseX Hub",
    TextColor3 = THEME.Text,
    TextSize = 15.5,
    TextXAlignment = Enum.TextXAlignment.Left,
}, PX.Top)

PX.TopBadge = PX.mk("Frame", {
    BackgroundColor3 = THEME.BadgeBg,
    Position = UDim2.new(0, 148, 0.5, -10),
    Size = UDim2.new(0, 74, 0, 20),
    BorderSizePixel = 0,
}, PX.Top)
PX.corner(PX.TopBadge, 10)
PX.TopBadgeStroke = PX.mk("UIStroke", { Color = THEME.AccentDim, Thickness = 1, Transparency = 0.35 }, PX.TopBadge)
PX.TopSub = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "Blox Fruits",
    TextColor3 = THEME.Accent,
    TextSize = 10,
}, PX.TopBadge)

-- Search box in Top Header Bar
PX.SearchBox = PX.mk("Frame", {
    BackgroundColor3 = THEME.Input,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -134, 0.5, 0),
    Size = UDim2.new(0, 205, 0, 28),
    BorderSizePixel = 0,
}, PX.Top)
PX.corner(PX.SearchBox, 7)
PX.SearchStroke = PX.mk("UIStroke", { Color = THEME.InputStroke, Thickness = 1 }, PX.SearchBox)
PX.NavSearch = PX.mk("TextBox", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 10, 0, 0),
    Size = UDim2.new(1, -18, 1, 0),
    Font = Enum.Font.GothamMedium,
    PlaceholderText = "Search functions...",
    Text = "",
    TextColor3 = THEME.Text,
    PlaceholderColor3 = THEME.Muted,
    TextSize = 11.5,
    TextXAlignment = Enum.TextXAlignment.Left,
    ClearTextOnFocus = false,
}, PX.SearchBox)
PX.bindLang(function()
    PX.NavSearch.PlaceholderText = (F.Lang == "en") and "Search functions..." or "Tim chuc nang..."
end)

-- 1-click Light / Dark mode switcher pill in Top Bar
PX.ModePill = PX.mk("TextButton", {
    BackgroundColor3 = THEME.BadgeBg,
    Position = UDim2.new(1, -128, 0.5, -12),
    Size = UDim2.new(0, 48, 0, 24),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "SANG",
    TextColor3 = THEME.Accent,
    TextSize = 9.5,
    AutoButtonColor = false,
}, PX.Top)
PX.corner(PX.ModePill, 6)
PX.ModeStroke = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, PX.ModePill)
local function PX_syncModePill()
    if F.Lang == "en" then
        PX.ModePill.Text = THEME.isLight and "LIGHT" or "DARK"
    else
        PX.ModePill.Text = THEME.isLight and "SANG" or "TOI"
    end
end
PX.ModePill.MouseButton1Click:Connect(function()
    local nextTheme = THEME.isLight and "Crystal Night" or "Pearl Light"
    PX.applyTheme(nextTheme)
    PX.toast("Theme: " .. nextTheme, "ok")
end)
PX.bindLang(PX_syncModePill)

PX.LangPill = PX.mk("TextButton", {
    BackgroundColor3 = THEME.BadgeBg,
    Position = UDim2.new(1, -74, 0.5, -12),
    Size = UDim2.new(0, 32, 0, 24),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "VI",
    TextColor3 = THEME.Accent,
    TextSize = 10,
    AutoButtonColor = false,
}, PX.Top)
PX.corner(PX.LangPill, 6)
PX.LangStroke = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, PX.LangPill)

PX.HideBtn = PX.mk("TextButton", {
    BackgroundColor3 = THEME.Row,
    Position = UDim2.new(1, -36, 0.5, -12),
    Size = UDim2.new(0, 26, 0, 24),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "×",
    TextColor3 = THEME.Muted,
    TextSize = 16,
    AutoButtonColor = false,
}, PX.Top)
PX.corner(PX.HideBtn, 6)
PX.HideStroke = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, PX.HideBtn)
PX.HideBtn.MouseEnter:Connect(function() PX.tw(PX.HideBtn, 0.12, { TextColor3 = THEME.Danger }) end)
PX.HideBtn.MouseLeave:Connect(function() PX.tw(PX.HideBtn, 0.12, { TextColor3 = THEME.Muted }) end)

PX.bindAccent(function()
    PX.Top.BackgroundColor3 = THEME.TopBg
    PX.TopDivider.BackgroundColor3 = THEME.RowStroke
    PX.TopEmblem.BackgroundColor3 = THEME.Accent
    PX.embGlow.Color = THEME.AccentDim
    PX.TopTitle.TextColor3 = THEME.Text
    PX.TopBadge.BackgroundColor3 = THEME.BadgeBg
    PX.TopBadgeStroke.Color = THEME.AccentDim
    PX.TopSub.TextColor3 = THEME.Accent
    PX.SearchBox.BackgroundColor3 = THEME.Input
    PX.SearchStroke.Color = THEME.InputStroke
    PX.NavSearch.TextColor3 = THEME.Text
    PX.NavSearch.PlaceholderColor3 = THEME.Muted
    PX.ModePill.BackgroundColor3 = THEME.BadgeBg
    PX.ModePill.TextColor3 = THEME.Accent
    PX.ModeStroke.Color = THEME.RowStroke
    PX_syncModePill()
    PX.LangPill.BackgroundColor3 = THEME.BadgeBg
    PX.LangPill.TextColor3 = THEME.Accent
    PX.LangStroke.Color = THEME.RowStroke
    PX.HideBtn.BackgroundColor3 = THEME.Row
    PX.HideBtn.TextColor3 = THEME.Muted
    PX.HideStroke.Color = THEME.RowStroke
end)

-- Window Dragging
PX.dragging, PX.dragStart, PX.startPos = false, nil, nil
PX.Top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        PX.dragging = true
        PX.dragStart = input.Position
        PX.startPos = PX.Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then PX.dragging = false end
        end)
    end
end)
if UIS then
    UIS.InputChanged:Connect(function(input)
        if PX.dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - PX.dragStart
            PX.Main.Position = UDim2.new(PX.startPos.X.Scale, PX.startPos.X.Offset + d.X, PX.startPos.Y.Scale, PX.startPos.Y.Offset + d.Y)
        end
    end)
end

-- [PX-PATCH v6.7] Left Sidebar Panel (188px wide, crisp active states)
PX.SidebarWrap = PX.mk("Frame", {
    BackgroundColor3 = THEME.Panel,
    BackgroundTransparency = 0,
    Position = UDim2.new(0, 8, 0, 52),
    Size = UDim2.new(0, 188, 1, -60),
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, PX.Main)
PX.corner(PX.SidebarWrap, 8)
PX.SidebarStroke = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, PX.SidebarWrap)

PX.Sidebar = PX.mk("ScrollingFrame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 6, 0, 7),
    Size = UDim2.new(1, -12, 1, -35),
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = THEME.Accent,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
}, PX.SidebarWrap)
PX.mk("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, PX.Sidebar)
PX.mk("UIPadding", { PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 4) }, PX.Sidebar)

PX.SidebarDiv = PX.mk("Frame", {
    BackgroundColor3 = THEME.RowStroke,
    BackgroundTransparency = 0,
    Position = UDim2.new(0, 8, 1, -26),
    Size = UDim2.new(1, -16, 0, 1),
    BorderSizePixel = 0,
}, PX.SidebarWrap)
PX.SidebarFooter = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 10, 1, -24),
    Size = UDim2.new(1, -20, 0, 20),
    Font = Enum.Font.GothamMedium,
    Text = "LeftControl to toggle",
    TextColor3 = THEME.Muted,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
}, PX.SidebarWrap)

-- Right Content Panel
PX.RightWrap = PX.mk("Frame", {
    BackgroundColor3 = THEME.Panel,
    BackgroundTransparency = 0,
    Position = UDim2.new(0, 204, 0, 52),
    Size = UDim2.new(1, -212, 1, -60),
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, PX.Main)
PX.corner(PX.RightWrap, 8)
PX.RightStroke = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, PX.RightWrap)

PX.SubHeader = PX.mk("Frame", {
    BackgroundColor3 = THEME.HeaderBg,
    BackgroundTransparency = 0,
    Size = UDim2.new(1, 0, 0, 36),
    BorderSizePixel = 0,
}, PX.RightWrap)
PX.SubDivider = PX.mk("Frame", {
    BackgroundColor3 = THEME.RowStroke,
    Position = UDim2.new(0, 0, 1, -1),
    Size = UDim2.new(1, 0, 0, 1),
    BorderSizePixel = 0,
}, PX.SubHeader)
PX.PageBar = PX.mk("Frame", {
    BackgroundColor3 = THEME.Accent,
    Position = UDim2.new(0, 10, 0.5, -9),
    Size = UDim2.new(0, 4, 0, 18),
    BorderSizePixel = 0,
}, PX.SubHeader)
PX.corner(PX.PageBar, 2)
PX.PageTitleLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 20, 0, 0),
    Size = UDim2.new(0, 210, 1, 0),
    Font = Enum.Font.GothamBlack,
    Text = "Overview",
    TextColor3 = THEME.Text,
    TextSize = 14.5,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, PX.SubHeader)
PX.StatusLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -30, 0.5, 0),
    Size = UDim2.new(0, 220, 1, 0),
    Font = Enum.Font.GothamSemibold,
    Text = "Sea 3  •  0ms  •  0 players",
    TextColor3 = THEME.Muted,
    TextSize = 10.5,
    TextXAlignment = Enum.TextXAlignment.Right,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, PX.SubHeader)
PX.SearchIconBtn = PX.mk("TextButton", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -26, 0.5, -10),
    Size = UDim2.new(0, 20, 0, 20),
    Font = Enum.Font.GothamBold,
    Text = "×",
    TextColor3 = THEME.Muted,
    TextSize = 14,
    Visible = false,
}, PX.SubHeader)
PX.SearchIconBtn.MouseButton1Click:Connect(function()
    PX.NavSearch.Text = ""
end)

PX.Content = PX.mk("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 0, 0, 36),
    Size = UDim2.new(1, 0, 1, -58),
}, PX.RightWrap)

-- Bottom status strip: live action (left) + version (right)
PX.BottomBar = PX.mk("Frame", {
    BackgroundColor3 = THEME.HeaderBg,
    BackgroundTransparency = 0,
    Position = UDim2.new(0, 0, 1, -22),
    Size = UDim2.new(1, 0, 0, 22),
    BorderSizePixel = 0,
}, PX.RightWrap)
PX.BottomDiv = PX.mk("Frame", {
    BackgroundColor3 = THEME.RowStroke,
    Size = UDim2.new(1, 0, 0, 1),
    BorderSizePixel = 0,
}, PX.BottomBar)
PX.ActionLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 12, 0, 0),
    Size = UDim2.new(1, -118, 1, 0),
    Font = Enum.Font.GothamMedium,
    Text = "San sang",
    TextColor3 = THEME.Muted,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, PX.BottomBar)
PX.VerLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -104, 0, 0),
    Size = UDim2.new(0, 94, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "PulseX v7.1",
    TextColor3 = THEME.Accent,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Right,
}, PX.BottomBar)

PX.bindAccent(function()
    PX.SidebarWrap.BackgroundColor3 = THEME.Panel
    PX.SidebarStroke.Color = THEME.RowStroke
    PX.Sidebar.ScrollBarImageColor3 = THEME.Accent
    PX.SidebarDiv.BackgroundColor3 = THEME.RowStroke
    PX.SidebarFooter.TextColor3 = THEME.Muted
    PX.RightWrap.BackgroundColor3 = THEME.Panel
    PX.RightStroke.Color = THEME.RowStroke
    PX.SubHeader.BackgroundColor3 = THEME.HeaderBg
    PX.SubDivider.BackgroundColor3 = THEME.RowStroke
    PX.PageBar.BackgroundColor3 = THEME.Accent
    PX.PageTitleLbl.TextColor3 = THEME.Text
    PX.StatusLbl.TextColor3 = THEME.Muted
    PX.SearchIconBtn.TextColor3 = THEME.Muted
    PX.BottomBar.BackgroundColor3 = THEME.HeaderBg
    PX.BottomDiv.BackgroundColor3 = THEME.RowStroke
    PX.ActionLbl.TextColor3 = THEME.Muted
    PX.VerLbl.TextColor3 = THEME.Accent
end)

function PX.setAction(s)
    F.Action = tostring(s or "")
    safe(function() if PX.ActionLbl then PX.ActionLbl.Text = F.Action end end)
end

--====================== TOAST NOTIFICATIONS ======================
PX.ToastBox = PX.mk("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -252, 0, 14),
    Size = UDim2.new(0, 240, 0, 260),
    ClipsDescendants = false,
}, sg)
PX.mk("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, PX.ToastBox)

PX.lastToastMsg = nil
PX.lastToastT   = 0
function PX.toast(msg, kind)
    -- [PX-PATCH v6.8] Deduplicate identical toasts within 4s
    local sMsg = tostring(msg or "")
    local nowT = os.clock()
    if PX.lastToastMsg == sMsg and (nowT - (PX.lastToastT or 0)) < 4.0 then return end
    PX.lastToastMsg, PX.lastToastT = sMsg, nowT
    local ac = (kind == "err" and THEME.Danger) or (kind == "ok" and THEME.Ok) or THEME.Accent
    local holder = PX.mk("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 40),
        LayoutOrder = -math.floor(os.clock() * 100),
    }, PX.ToastBox)
    local card = PX.mk("Frame", {
        BackgroundColor3 = THEME.Panel,
        BackgroundTransparency = 0.02,
        Position = UDim2.new(1, 30, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, holder)
    PX.corner(card, 8)
    local st = PX.mk("UIStroke", { Color = ac, Thickness = 1.2, Transparency = 0.25 }, card)
    PX.mk("Frame", {
        BackgroundColor3 = ac,
        Size = UDim2.new(0, 4, 1, 0),
        BorderSizePixel = 0,
    }, card)
    PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 4),
        Size = UDim2.new(1, -18, 0, 12),
        Font = Enum.Font.GothamBlack,
        Text = "PULSEX HUB",
        TextColor3 = ac,
        TextSize = 8.5,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 16),
        Size = UDim2.new(1, -18, 0, 19),
        Font = Enum.Font.GothamSemibold,
        Text = tostring(msg),
        TextColor3 = THEME.Text,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, card)
    local prog = PX.mk("Frame", {
        BackgroundColor3 = ac,
        BackgroundTransparency = 0.3,
        Position = UDim2.new(0, 0, 1, -2),
        Size = UDim2.new(1, 0, 0, 2),
        BorderSizePixel = 0,
    }, card)
    PX.tw(card, 0.24, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Quint)
    PX.tw(prog, 2.5, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)
    task.delay(2.5, function()
        safe(function()
            PX.tw(card, 0.2, { Position = UDim2.new(1, 30, 0, 0), BackgroundTransparency = 1 })
            PX.tw(lbl, 0.18, { TextTransparency = 1 })
            PX.tw(st, 0.18, { Transparency = 1 })
            task.wait(0.22)
            holder:Destroy()
        end)
    end)
end

function PX.switchLanguage()
    F.Lang = (F.Lang == "vi") and "en" or "vi"
    PX.refreshLang()
    PX.toast(F.Lang == "en" and "Language: English" or "Ngon ngu: Tieng Viet", "ok")
end
PX.LangPill.MouseButton1Click:Connect(PX.switchLanguage)
PX.bindLang(function() PX.LangPill.Text = F.Lang:upper() end)

--====================== TABS & SEARCH INDEX ======================
PX.pages, PX.tabBtns, PX.tabBars, PX.tabStrokes, PX.tabTitles, PX.tabOrder = {}, {}, {}, {}, {}, {}
PX.tabDots = {}
PX.tabGroups = {}
PX.tabOrderNum = {}
PX.TAB_PALETTE = {
    Color3.fromRGB(37, 99, 235),
    Color3.fromRGB(234, 138, 22),
    Color3.fromRGB(16, 163, 105),
    Color3.fromRGB(139, 92, 246),
    Color3.fromRGB(225, 65, 92),
    Color3.fromRGB(14, 152, 214),
}
PX.searchItems = {}
PX.activeTab = nil
PX.uiSync = {}

-- Same F key can appear in several tabs -> keep a LIST of painters per sync id
function PX.addSync(id, fn)
    local cur = PX.uiSync[id]
    if type(cur) == "table" then
        cur[#cur + 1] = fn
    elseif type(cur) == "function" then
        PX.uiSync[id] = { cur, fn }
    else
        PX.uiSync[id] = { fn }
    end
end

function PX.regSearch(tabName, row, keyText)
    if not tabName or not row then return end
    PX.searchItems[#PX.searchItems + 1] = {
        tab = tabName,
        row = row,
        text = string.lower(tostring(keyText or "") .. " " .. tostring(EN_MAP[keyText] or "")),
    }
end

function PX.showPage(name)
    PX.activeTab = name
    for n, p in pairs(PX.pages) do p.Visible = (n == name) end
    local lblFn = PX.tabTitles[name]
    if lblFn then PX.PageTitleLbl.Text = tr(lblFn) end
    for n, b in pairs(PX.tabBtns) do
        local bar = PX.tabBars[n]
        local tst = PX.tabStrokes[n]
        if n == name then
            b.BackgroundColor3 = THEME.TabActive
            b.BackgroundTransparency = 0
            b.TextColor3 = THEME.TabActiveText
            b.Font = Enum.Font.GothamBold
            if tst then tst.Color = THEME.TabActiveStroke; tst.Transparency = 0.25 end
            if bar then
                bar.BackgroundColor3 = THEME.Accent
                bar.Visible = true
            end
            local dot = PX.tabDots[n]
            if dot then
                dot.BackgroundTransparency = 0
                dot.Size = UDim2.new(0, 7, 0, 7)
            end
        else
            b.BackgroundColor3 = THEME.RowHover
            b.BackgroundTransparency = 1
            b.TextColor3 = THEME.TabIdle
            b.Font = Enum.Font.GothamSemibold
            if tst then tst.Transparency = 1 end
            if bar then bar.Visible = false end
            local dot = PX.tabDots[n]
            if dot then
                dot.BackgroundTransparency = 0.35
                dot.Size = UDim2.new(0, 6, 0, 6)
            end
        end
    end
end
PX.bindAccent(function()
    if PX.activeTab then PX.showPage(PX.activeTab) end
end)
PX.bindLang(function()
    if PX.activeTab and PX.tabTitles[PX.activeTab] then
        PX.PageTitleLbl.Text = tr(PX.tabTitles[PX.activeTab])
    end
end)

function PX.applySearch(q)
    q = string.lower(tostring(q or "")):gsub("^%s*(.-)%s*$", "%1")
    PX.SearchIconBtn.Visible = (q ~= "")
    local function showAll()
        for _, it in ipairs(PX.searchItems) do
            if it.row then it.row.Visible = true end
        end
        for _, tn in ipairs(PX.tabOrder) do
            local b = PX.tabBtns[tn]
            if b then b.Visible = true end
        end
        for _, g in ipairs(PX.tabGroups) do
            if g.frame then g.frame.Visible = true end
        end
    end
    if q == "" then showAll(); return end
    local hitsByTab = {}
    for _, it in ipairs(PX.searchItems) do
        local m = it.text:find(q, 1, true) ~= nil
        if it.row then it.row.Visible = m end
        if m then hitsByTab[it.tab] = (hitsByTab[it.tab] or 0) + 1 end
    end
    -- Only keep matching tabs (and their group headers) in the sidebar
    for _, tn in ipairs(PX.tabOrder) do
        local b = PX.tabBtns[tn]
        if b then b.Visible = (hitsByTab[tn] or 0) > 0 end
    end
    local grp = PX.tabGroups
    for i, g in ipairs(grp) do
        local from, to = g.order or 0, (grp[i + 1] and ((grp[i + 1].order or 0) - 1)) or 1e9
        local any = false
        for _, tn in ipairs(PX.tabOrder) do
            local o = PX.tabOrderNum[tn] or 0
            if o >= from and o <= to and (hitsByTab[tn] or 0) > 0 then any = true break end
        end
        if g.frame then g.frame.Visible = any end
    end
    if not PX.activeTab or not hitsByTab[PX.activeTab] then
        for _, tn in ipairs(PX.tabOrder) do
            if hitsByTab[tn] then
                PX.showPage(tn)
                break
            end
        end
    end
end
PX.NavSearch:GetPropertyChangedSignal("Text"):Connect(function()
    PX.applySearch(PX.NavSearch.Text)
end)
PX.NavSearch.Focused:Connect(function() PX.SearchStroke.Color = THEME.Accent end)
PX.NavSearch.FocusLost:Connect(function() PX.SearchStroke.Color = THEME.InputStroke end)

function PX.tabGroup(title, order)
    local t = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = tr(title),
        TextColor3 = THEME.Muted,
        TextSize = 9.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        LayoutOrder = order * 2 - 1,
    }, PX.Sidebar)
    PX.mk("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingTop = UDim.new(0, 4) }, t)
    PX.bindLang(function() t.Text = tr(title) end)
    PX.bindAccent(function() t.TextColor3 = THEME.Muted end)
    PX.tabGroups[#PX.tabGroups + 1] = { frame = t, order = order }
    return t
end

function PX.newTab(name, label, order)
    local col = PX.TAB_PALETTE[(#PX.tabOrder % #PX.TAB_PALETTE) + 1]
    local b = PX.mk("TextButton", {
        BackgroundColor3 = THEME.TabActive,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 30),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamSemibold,
        Text = "       " .. tr(label),
        TextColor3 = THEME.TabIdle,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        LayoutOrder = order * 2,
        AutoButtonColor = false,
    }, PX.Sidebar)
    PX.corner(b, 7)
    local tst = PX.mk("UIStroke", { Color = THEME.TabActiveStroke, Thickness = 1, Transparency = 1 }, b)
    PX.bindLang(function() b.Text = "       " .. tr(label) end)

    local dot = PX.mk("Frame", {
        BackgroundColor3 = col,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 11, 0.5, 0),
        Size = UDim2.new(0, 6, 0, 6),
        BorderSizePixel = 0,
        BackgroundTransparency = 0.35,
    }, b)
    PX.corner(dot, 3)
    PX.tabDots[name] = dot

    local bar = PX.mk("Frame", {
        BackgroundColor3 = THEME.Accent,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 2, 0.5, 0),
        Size = UDim2.new(0, 4, 0, 18),
        BorderSizePixel = 0,
        Visible = false,
    }, b)
    PX.corner(bar, 2)

    PX.tabBtns[name] = b
    PX.tabBars[name] = bar
    PX.tabStrokes[name] = tst
    PX.tabTitles[name] = label
    PX.tabOrderNum[name] = order or 0
    PX.tabOrder[#PX.tabOrder + 1] = name

    b.MouseEnter:Connect(function()
        if PX.activeTab ~= name then
            b.BackgroundColor3 = THEME.RowHover
            b.BackgroundTransparency = 0
            b.TextColor3 = THEME.Text
        end
    end)
    b.MouseLeave:Connect(function()
        if PX.activeTab ~= name then
            b.BackgroundTransparency = 1
            b.TextColor3 = THEME.TabIdle
        end
    end)
    b.MouseButton1Click:Connect(function() PX.showPage(name) end)

    local pg = PX.mk("ScrollingFrame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = THEME.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Visible = false,
    }, PX.Content)
    pg:SetAttribute("PXTab", name)
    PX.bindAccent(function() pg.ScrollBarImageColor3 = THEME.Accent end)
    PX.mk("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, pg)
    PX.mk("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 12) }, pg)
    PX.pages[name] = pg
    return pg
end

--====================== [PX-PATCH v6.7] HIGH-CONTRAST CARD WIDGETS ======================
-- Bold accented section header + crisp divider line
function PX.section(parent, text, order)
    local row = PX.mk("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 30),
        LayoutOrder = order or 1,
    }, parent)
    local bar = PX.mk("Frame", {
        BackgroundColor3 = THEME.Accent,
        Position = UDim2.new(0, 0, 0.5, -8),
        Size = UDim2.new(0, 4, 0, 16),
        BorderSizePixel = 0,
    }, row)
    PX.corner(bar, 2)
    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 4),
        Size = UDim2.new(1, -20, 0, 22),
        Font = Enum.Font.GothamBold,
        Text = tr(text),
        TextColor3 = THEME.SectionText,
        TextSize = 12.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    local line = PX.mk("Frame", {
        BackgroundColor3 = THEME.RowStroke,
        BackgroundTransparency = 0.15,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 1),
        BorderSizePixel = 0,
    }, row)
    PX.bindLang(function() lbl.Text = tr(text) end)
    PX.bindAccent(function()
        bar.BackgroundColor3 = THEME.Accent
        lbl.TextColor3 = THEME.SectionText
        line.BackgroundColor3 = THEME.RowStroke
    end)
    return row
end

-- Read-only live status row with left accent strip
function PX.infoRow(parent, initText, order)
    local row = PX.mk("Frame", {
        BackgroundColor3 = THEME.InfoBg,
        Size = UDim2.new(1, 0, 0, 32),
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(row, 8)
    local st = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)
    local strip = PX.mk("Frame", {
        BackgroundColor3 = THEME.AccentDim,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(0, 3, 0, 16),
        BorderSizePixel = 0,
    }, row)
    PX.corner(strip, 2)
    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 0),
        Size = UDim2.new(1, -20, 1, 0),
        Font = Enum.Font.GothamSemibold,
        Text = tostring(initText or ""),
        TextColor3 = THEME.Text,
        TextSize = 11.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    PX.bindAccent(function()
        row.BackgroundColor3 = THEME.InfoBg
        st.Color = THEME.RowStroke
        strip.BackgroundColor3 = THEME.AccentDim
        lbl.TextColor3 = THEME.Text
    end)
    return lbl, row
end

-- Crisp toggle card with pill switch & ON border highlight
function PX.toggle(parent, label, key, cb, order, desc)
    local h = desc and 52 or 38
    local row = PX.mk("TextButton", {
        BackgroundColor3 = THEME.Row,
        Size = UDim2.new(1, 0, 0, h),
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(row, 8)
    local rowSt = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)

    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, desc and 7 or 0),
        Size = UDim2.new(1, -64, 0, desc and 20 or h),
        Font = Enum.Font.GothamSemibold,
        Text = tr(label),
        TextColor3 = THEME.Text,
        TextSize = 12.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    PX.bindLang(function() lbl.Text = tr(label) end)

    local dLbl = nil
    if desc then
        dLbl = PX.mk("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 12, 0, 27),
            Size = UDim2.new(1, -60, 0, 20),
            Font = Enum.Font.Gotham,
            Text = tostring(desc),
            TextColor3 = THEME.Muted,
            TextSize = 10.5,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, row)
    end

    local track = PX.mk("Frame", {
        BackgroundColor3 = THEME.BoxOff,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.new(0, 38, 0, 20),
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, row)
    PX.corner(track, 10)
    local bst = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1, Transparency = 0.2 }, track)
    local knob = PX.mk("Frame", {
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.new(0, 2, 0.5, -8),
        Size = UDim2.new(0, 16, 0, 16),
        BorderSizePixel = 0,
    }, track)
    PX.corner(knob, 8)

    local function paint(anim)
        local on = F[key] == true
        local bgCol = on and THEME.Accent or THEME.BoxOff
        local sCol  = on and THEME.Accent or THEME.RowStroke
        local rCol  = on and THEME.AccentDim or THEME.RowStroke
        local pos   = on and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
        row.BackgroundColor3 = THEME.Row
        lbl.TextColor3 = THEME.Text
        if dLbl then dLbl.TextColor3 = THEME.Muted end
        if anim then
            PX.tw(track, 0.16, { BackgroundColor3 = bgCol })
            PX.tw(bst, 0.16, { Color = sCol, Transparency = on and 0.1 or 0.25 })
            PX.tw(rowSt, 0.16, { Color = rCol })
            PX.tw(knob, 0.16, { Position = pos })
        else
            track.BackgroundColor3 = bgCol
            bst.Color = sCol
            bst.Transparency = on and 0.1 or 0.25
            rowSt.Color = rCol
            knob.Position = pos
        end
    end
    paint(false)
    PX.bindAccent(function() paint(false) end)
    PX.addSync("t_" .. key, function() paint(false) end)

    row.MouseEnter:Connect(function() row.BackgroundColor3 = THEME.RowHover end)
    row.MouseLeave:Connect(function() row.BackgroundColor3 = THEME.Row end)
    row.MouseButton1Click:Connect(function()
        F[key] = not F[key]
        paint(true)
        if cb then safe(cb, F[key]) end
        local stTxt = F[key] and (F.Lang == "en" and "ON" or "BAT") or (F.Lang == "en" and "OFF" or "TAT")
        PX.toast(tr(label) .. ": " .. stTxt, F[key] and "ok" or nil)
    end)

    PX.regSearch(parent:GetAttribute("PXTab"), row, label)
    return row
end

-- Full-width action card button with right chevron pill
function PX.button(parent, label, cb, order, customColor, sub)
    local hasSub = (sub and sub ~= "")
    local h = hasSub and 50 or 38
    local row = PX.mk("TextButton", {
        BackgroundColor3 = THEME.Row,
        Size = UDim2.new(1, 0, 0, h),
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
        Text = "",
        AutoButtonColor = false,
    }, parent)
    PX.corner(row, 8)
    local st = PX.mk("UIStroke", {
        Color = customColor or THEME.RowStroke,
        Thickness = 1,
        Transparency = customColor and 0.2 or 0,
    }, row)

    local accentBar = nil
    if customColor then
        accentBar = PX.mk("Frame", {
            BackgroundColor3 = customColor,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 0, 0.5, 0),
            Size = UDim2.new(0, 4, 1, -12),
            BorderSizePixel = 0,
        }, row)
        PX.corner(accentBar, 2)
    end

    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, customColor and 14 or 12, 0, hasSub and 6 or 0),
        Size = UDim2.new(1, -54, 0, hasSub and 20 or h),
        Font = Enum.Font.GothamSemibold,
        Text = tr(label),
        TextColor3 = customColor or THEME.Text,
        TextSize = 12.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    PX.bindLang(function() lbl.Text = tr(label) end)

    local sLbl = nil
    if hasSub then
        sLbl = PX.mk("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, customColor and 14 or 12, 0, 26),
            Size = UDim2.new(1, -54, 0, 17),
            Font = Enum.Font.GothamMedium,
            Text = sub,
            TextColor3 = THEME.Muted,
            TextSize = 10.5,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, row)
    end

    local chevPill = PX.mk("Frame", {
        BackgroundColor3 = THEME.BadgeBg,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 24, 0, 22),
        BorderSizePixel = 0,
    }, row)
    PX.corner(chevPill, 6)
    local chev = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = "›",
        TextColor3 = customColor or THEME.Accent,
        TextSize = 15,
    }, chevPill)

    PX.bindAccent(function()
        row.BackgroundColor3 = THEME.Row
        st.Color = customColor or THEME.RowStroke
        lbl.TextColor3 = customColor or THEME.Text
        if sLbl then sLbl.TextColor3 = THEME.Muted end
        chevPill.BackgroundColor3 = THEME.BadgeBg
        chev.TextColor3 = customColor or THEME.Accent
    end)

    row.MouseEnter:Connect(function()
        row.BackgroundColor3 = THEME.RowHover
        if not customColor then st.Color = THEME.AccentDim end
    end)
    row.MouseLeave:Connect(function()
        row.BackgroundColor3 = THEME.Row
        st.Color = customColor or THEME.RowStroke
    end)
    row.MouseButton1Click:Connect(function() safe(cb) end)

    PX.regSearch(parent:GetAttribute("PXTab"), row, label)
    return row, row
end

-- Crisp numeric stepper row
function PX.numbox(parent, label, key, step, minv, maxv, order, cb)
    local row = PX.mk("Frame", {
        BackgroundColor3 = THEME.Row,
        Size = UDim2.new(1, 0, 0, 38),
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(row, 8)
    local rowSt = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)

    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 0),
        Size = UDim2.new(1, -138, 1, 0),
        Font = Enum.Font.GothamSemibold,
        Text = tr(label),
        TextColor3 = THEME.Text,
        TextSize = 12.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    PX.bindLang(function() lbl.Text = tr(label) end)

    local wrap = PX.mk("Frame", {
        BackgroundColor3 = THEME.Input,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 116, 0, 26),
        BorderSizePixel = 0,
    }, row)
    PX.corner(wrap, 6)
    local wst = PX.mk("UIStroke", { Color = THEME.InputStroke, Thickness = 1 }, wrap)

    local minus = PX.mk("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 26, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = "-",
        TextColor3 = THEME.Accent,
        TextSize = 14,
    }, wrap)
    local tb = PX.mk("TextBox", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 26, 0, 0),
        Size = UDim2.new(1, -52, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = tostring(F[key]),
        TextColor3 = THEME.Text,
        TextSize = 12,
        ClearTextOnFocus = false,
    }, wrap)
    local plus = PX.mk("TextButton", {
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -26, 0, 0),
        Size = UDim2.new(0, 26, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = "+",
        TextColor3 = THEME.Accent,
        TextSize = 14,
    }, wrap)

    PX.bindAccent(function()
        row.BackgroundColor3 = THEME.Row
        rowSt.Color = THEME.RowStroke
        lbl.TextColor3 = THEME.Text
        wrap.BackgroundColor3 = THEME.Input
        wst.Color = THEME.InputStroke
        minus.TextColor3 = THEME.Accent
        plus.TextColor3 = THEME.Accent
        tb.TextColor3 = THEME.Text
    end)

    local function apply(v)
        local n = math.clamp(tonumber(v) or F[key] or minv, minv, maxv)
        F[key] = n
        tb.Text = tostring(n)
        if cb then safe(cb, n) end
    end
    tb.Focused:Connect(function() wst.Color = THEME.Accent end)
    tb.FocusLost:Connect(function()
        wst.Color = THEME.InputStroke
        apply(tb.Text)
    end)
    minus.MouseButton1Click:Connect(function() apply((F[key] or 0) - (step or 1)) end)
    plus.MouseButton1Click:Connect(function() apply((F[key] or 0) + (step or 1)) end)
    PX.addSync("n_" .. key, function() tb.Text = tostring(F[key]) end)

    PX.regSearch(parent:GetAttribute("PXTab"), row, label)
    return row
end

-- Two-line text input card
function PX.textbox(parent, label, key, order, cb)
    local row = PX.mk("Frame", {
        BackgroundColor3 = THEME.Row,
        Size = UDim2.new(1, 0, 0, 58),
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(row, 8)
    local rowSt = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)

    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 5),
        Size = UDim2.new(1, -24, 0, 18),
        Font = Enum.Font.GothamSemibold,
        Text = tr(label),
        TextColor3 = THEME.Text,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    PX.bindLang(function() lbl.Text = tr(label) end)

    local box = PX.mk("TextBox", {
        BackgroundColor3 = THEME.Input,
        Position = UDim2.new(0, 12, 0, 25),
        Size = UDim2.new(1, -24, 0, 26),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamMedium,
        PlaceholderText = "Type here",
        Text = tostring(F[key] or ""),
        TextColor3 = THEME.Text,
        PlaceholderColor3 = THEME.Muted,
        TextSize = 11.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
    }, row)
    PX.corner(box, 6)
    PX.mk("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9) }, box)
    local st = PX.mk("UIStroke", { Color = THEME.InputStroke, Thickness = 1 }, box)

    PX.bindAccent(function()
        row.BackgroundColor3 = THEME.Row
        rowSt.Color = THEME.RowStroke
        lbl.TextColor3 = THEME.Text
        box.BackgroundColor3 = THEME.Input
        box.TextColor3 = THEME.Text
        box.PlaceholderColor3 = THEME.Muted
        st.Color = THEME.InputStroke
    end)

    box.Focused:Connect(function() st.Color = THEME.Accent end)
    box.FocusLost:Connect(function()
        st.Color = THEME.InputStroke
        F[key] = box.Text
        if cb then safe(cb, box.Text) end
    end)
    PX.addSync("b_" .. key, function() box.Text = tostring(F[key] or "") end)

    PX.regSearch(parent:GetAttribute("PXTab"), row, label)
    return box, row
end

-- Inline expanding dropdown with highlighted value badge
function PX.dropdown(parent, label, key, optionsOrFn, order, cb)
    local open = false
    local wrap = PX.mk("Frame", {
        BackgroundColor3 = THEME.Row,
        Size = UDim2.new(1, 0, 0, 38),
        BorderSizePixel = 0,
        ClipsDescendants = true,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(wrap, 8)
    local wrapSt = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, wrap)

    local head = PX.mk("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 38),
        Text = "",
        AutoButtonColor = false,
    }, wrap)
    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 0),
        Size = UDim2.new(0.56, -12, 1, 0),
        Font = Enum.Font.GothamSemibold,
        Text = tr(label),
        TextColor3 = THEME.Text,
        TextSize = 12.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, head)
    local valBadge = PX.mk("Frame", {
        BackgroundColor3 = THEME.BadgeBg,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -32, 0.5, 0),
        Size = UDim2.new(0.42, -8, 0, 24),
        BorderSizePixel = 0,
    }, head)
    PX.corner(valBadge, 6)
    local valBadgeSt = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, valBadge)
    local valLbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 7, 0, 0),
        Size = UDim2.new(1, -14, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = "",
        TextColor3 = THEME.Accent,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, valBadge)
    local chev = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 18, 0, 18),
        Font = Enum.Font.GothamBold,
        Text = "▾",
        TextColor3 = THEME.Muted,
        TextSize = 13,
    }, head)

    local list = PX.mk("ScrollingFrame", {
        BackgroundColor3 = THEME.DropBg,
        Position = UDim2.new(0, 8, 0, 40),
        Size = UDim2.new(1, -16, 0, 0),
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = THEME.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
    }, wrap)
    PX.corner(list, 6)
    local listSt = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, list)
    PX.mk("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, list)
    PX.mk("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }, list)

    local function updateTitle()
        lbl.Text = tr(label)
        local v = tostring(F[key] or "")
        valLbl.Text = (v ~= "") and v or "—"
    end
    updateTitle()
    PX.bindLang(updateTitle)
    PX.addSync("d_" .. key, updateTitle)

    local function buildOptions()
        for _, ch in ipairs(list:GetChildren()) do
            if ch:IsA("TextButton") then ch:Destroy() end
        end
        local opts = (type(optionsOrFn) == "function") and (safe(optionsOrFn) or {}) or (optionsOrFn or {})
        local count = 0
        for i, opt in ipairs(opts) do
            count = count + 1
            local optStr = tostring(opt)
            local sel = (tostring(F[key] or "") == optStr)
            local b = PX.mk("TextButton", {
                BackgroundColor3 = sel and THEME.AccentSel or THEME.Row,
                Size = UDim2.new(1, -2, 0, 28),
                BorderSizePixel = 0,
                Font = sel and Enum.Font.GothamBold or Enum.Font.GothamMedium,
                Text = "  " .. optStr,
                TextColor3 = sel and Color3.fromRGB(255, 255, 255) or THEME.Text,
                TextSize = 11.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                LayoutOrder = i,
                AutoButtonColor = false,
            }, list)
            PX.corner(b, 5)
            b.MouseButton1Click:Connect(function()
                F[key] = optStr
                updateTitle()
                open = false
                chev.Text = "▾"
                wrap.Size = UDim2.new(1, 0, 0, 38)
                list.Size = UDim2.new(1, -16, 0, 0)
                if cb then safe(cb, optStr) end
            end)
        end
        local lh = math.min(math.max(count, 1) * 31 + 8, 165)
        list.Size = UDim2.new(1, -16, 0, lh)
        wrap.Size = UDim2.new(1, 0, 0, 46 + lh)
    end

    head.MouseButton1Click:Connect(function()
        open = not open
        if open then
            chev.Text = "▴"
            buildOptions()
        else
            chev.Text = "▾"
            wrap.Size = UDim2.new(1, 0, 0, 38)
            list.Size = UDim2.new(1, -16, 0, 0)
        end
    end)

    PX.bindAccent(function()
        wrap.BackgroundColor3 = THEME.Row
        wrapSt.Color = THEME.RowStroke
        lbl.TextColor3 = THEME.Text
        valBadge.BackgroundColor3 = THEME.BadgeBg
        valBadgeSt.Color = THEME.RowStroke
        valLbl.TextColor3 = THEME.Accent
        chev.TextColor3 = THEME.Muted
        list.BackgroundColor3 = THEME.DropBg
        listSt.Color = THEME.RowStroke
        list.ScrollBarImageColor3 = THEME.Accent
        if open then buildOptions() end
    end)

    PX.regSearch(parent:GetAttribute("PXTab"), wrap, label)
    return { refresh = function() updateTitle(); if open then buildOptions() end end }, wrap
end

function PX.syncAll()
    for _, v in pairs(PX.uiSync) do
        if type(v) == "table" then
            for _, fn in ipairs(v) do safe(fn) end
        else
            safe(v)
        end
    end
end

--====================== GAME & COMBAT HELPERS ======================
function PX.char() return plr and plr.Character or nil end
function PX.hrp()
    local c = PX.char()
    return c and c:FindFirstChild("HumanoidRootPart") or nil
end
function PX.hum()
    local c = PX.char()
    return c and c:FindFirstChildOfClass("Humanoid") or nil
end
function PX.enemiesFolder()
    return workspace:FindFirstChild("Enemies")
end

-- Nuoc / dai duong: tim mat nuoc gan nhan vat (Blox Fruits day nuoc lam nhan vat bi bat len -> farm duoi nuoc bi giat)
PX.waterSurf, PX.waterT = nil, 0
function PX.planarDist(a, b)
    local d = a - b
    return math.sqrt(d.X * d.X + d.Z * d.Z)
end
function PX.waterSurfaceY(atPos)
    local T = workspace:FindFirstChildOfClass("Terrain")
    local r = PX.hrp()
    if not T or (not r and not atPos) then return nil end
    local now = os.clock()
    if not atPos and PX.waterT and (now - PX.waterT) < 1.5 then return PX.waterSurf end
    if not atPos then PX.waterT = now end
    local function matAt(p)
        local ok, mats = pcall(function()
            return T:ReadVoxels(Region3.new(p - Vector3.new(2, 2, 2), p + Vector3.new(2, 2, 2)), 4)
        end)
        if not ok or not mats then return false end
        local ok2, isWater = pcall(function()
            local sz = mats.Size
            for x = 1, sz.X do
                for y = 1, sz.Y do
                    for z = 1, sz.Z do
                        if mats[x][y][z] == Enum.Material.Water then return true end
                    end
                end
            end
            return false
        end)
        return ok2 and isWater or false
    end
    local base = atPos or r.Position
    if not matAt(base) then PX.waterSurf = nil; return nil end
    local surf = nil
    for i = 1, 30 do
        local p = base + Vector3.new(0, i * 4, 0)
        if not matAt(p) then surf = p.Y - 2; break end
    end
    PX.waterSurf = surf
    return surf
end
function PX.statValue(name)
    local ok, v = pcall(function()
        if name == "Level" then return plr.Data.Level.Value end
        if name == "Beli" then return plr.Data.Beli.Value end
        if name == "Fragments" then return plr.Data.Fragments.Value end
        if name == "Race" then return plr.Data.Race.Value end
        return nil
    end)
    return ok and v or "?"
end
function PX.pingValue()
    local ok, p = pcall(function()
        local stats = game:GetService("Stats")
        local net = stats.Network.ServerStatsItem["Data Ping"]
        return math.floor(net:GetValue())
    end)
    return ok and p or 0
end
function PX.hpPercent()
    local h = PX.hum()
    if not h or h.MaxHealth <= 0 then return 100 end
    return (h.Health / h.MaxHealth) * 100
end

-- Tool & Fighting Style recognition (EN + VI ToolTip + WeaponName attr)
PX.MELEE_NAMES = {
    "combat", "dark step", "black leg", "cuoc hac am", "electric", "electro", "dien",
    "water kung fu", "fishman karate", "karate nguoi ca", "dragon breath", "dragon claw",
    "hoi tho rong", "superhuman", "sieu nhan", "death step", "tu cuoc", "sharkman karate",
    "karate ca map", "electric claw", "dien trao", "dragon talon", "hoa long quyen",
    "vuot rong", "godhuman", "than quyen", "sanguine art", "huyet thuat",
    "waterkungfu", "sharkmankarate", "dragonclaw", "dragontalon", "electricclaw",
    "sanguineart", "deathstep", "blackleg", "dragonbreath",
}

function PX.toolSignature(t)
    if not t then return "" end
    local wn = safe(function() return t:GetAttribute("WeaponName") end)
    return string.lower(tostring(t.Name) .. "|" .. tostring(wn or ""))
end

function PX.isMeleeTool(t)
    if not t or not t:IsA("Tool") then return false end
    local tip = tostring(t.ToolTip or "")
    if tip == "Melee" or tip == "Cận chiến" or string.lower(tip):find("melee", 1, true) then
        return true
    end
    local sig = PX.toolSignature(t)
    for _, k in ipairs(PX.MELEE_NAMES) do
        if sig:find(k, 1, true) then return true end
    end
    return false
end

function PX.isToolKind(t, kind)
    if not t or not t:IsA("Tool") then return false end
    local tip = tostring(t.ToolTip or "")
    if kind == "Melee" then
        return PX.isMeleeTool(t)
    elseif kind == "Sword" then
        return tip == "Sword" or tip == "Kiếm"
    elseif kind == "Gun" then
        return tip == "Gun" or tip == "Súng"
    elseif kind == "Blox Fruit" then
        return tip == "Blox Fruit" or tip == "Trái Ác Quỷ" or tip == "Devil Fruit"
            or string.lower(t.Name):find("fruit", 1, true) ~= nil
            or string.lower(t.Name):find("trái", 1, true) ~= nil
    end
    return tip == kind
end

function PX.findTool(kind)
    local c = PX.char()
    local bp = plr and plr:FindFirstChild("Backpack")
    for _, src in ipairs({ c, bp }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if PX.isToolKind(t, kind) then return t end
            end
        end
    end
    return nil
end

function PX.findToolByNames(names)
    local c = PX.char()
    local bp = plr and plr:FindFirstChild("Backpack")
    for _, src in ipairs({ c, bp }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if t:IsA("Tool") then
                    local sig = PX.toolSignature(t)
                    for _, want in ipairs(names) do
                        if sig:find(string.lower(want), 1, true) then return t end
                    end
                end
            end
        end
    end
    return nil
end

function PX.equipTool(kind)
    kind = kind or F.Weapon
    local c = PX.char()
    if not c then return nil end
    local h = c:FindFirstChildOfClass("Humanoid")
    if not h then return nil end
    local cur = c:FindFirstChildOfClass("Tool")
    if cur and PX.isToolKind(cur, kind) then return cur end
    local t = PX.findTool(kind)
    if t then
        safe(function() h:EquipTool(t) end)
        return t
    end
    if not cur then
        local bp = plr and plr:FindFirstChild("Backpack")
        local any = bp and bp:FindFirstChildOfClass("Tool")
        if any then safe(function() h:EquipTool(any) end) end
        return any
    end
    return cur
end

function PX.findNPCPos(names, fallbackPos)
    local containers = {
        workspace:FindFirstChild("NPCs"),
        RServ and RServ:FindFirstChild("NPCs"),
    }
    for _, folder in ipairs(containers) do
        if folder then
            for _, m in ipairs(folder:GetChildren()) do
                local nm = string.lower(m.Name)
                for _, want in ipairs(names) do
                    if nm:find(string.lower(want), 1, true) then
                        local pos = safe(function()
                            local p = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
                            return p and p.Position or m:GetPivot().Position
                        end)
                        if pos then return pos end
                    end
                end
            end
        end
    end
    return fallbackPos
end

-- [PX-PATCH v6.3n] travelTo gio chi la vo boc cua PX.routeTo (1 cua duy nhat cho moi duong di).
-- Tat ca logic chon duong nam trong block ROUTER + SUBMARINE ben duoi.
function PX.travelTo(pos, label)
    if typeof(pos) == "CFrame" then pos = pos.Position end
    if typeof(pos) ~= "Vector3" then return false end
    if not PX.hrp() then return false end
    if PX.cancelPortalHop then PX.cancelPortalHop() end
    PX.clearHold()
    PX.stopMove()
    return PX.routeTo(pos, { label = tostring(label or "diem den") })
end

-- (v6.3) Bo dich chuyen tuc thoi: moi diem den deu qua PX.travelTo (cong + bay muot)

-- Destinations for the Quick-TP grid (resolver returns Vector3 or nil)
function PX.quickTPList()
    local sea = PX.getSea()
    local list = {
        { "Gacha Cousin", "NPC Gacha", function() return PX.gachaNPCPos() end },
        { "Sword Dealer", "NPC Kiem", function()
            return PX.findNPCPos({ "Sword Dealer", "Legendary Sword Dealer" }, Vector3.new(-1580, 10, 450))
        end },
        { "Haki Master", "NPC Haki", function()
            return PX.findNPCPos({ "Haki Master", "Haki Trainer" }, Vector3.new(-2700, 10, 3950))
        end },
        { "Submarine", "Dao Ca Tiki", function()
            return PX.findNPCPos({ "Submarine Worker" }, Vector3.new(-16270, 25, 1370))
        end },
        { "Tiki Outpost", "Sea 3", function() return Vector3.new(-16641, 225, 435) end },
        { "Haunted Castle", "Bones", function() return Vector3.new(-9530, 152, 5763) end },
        { "Cake Loaf", "Katakuri", function() return Vector3.new(-2037, 72, -12550) end },
        { "Port Town", "Sea 3", function() return Vector3.new(-610, 72, 6436) end },
        { "Spawn", "Diem hoi sinh", function()
            local sp = workspace:FindFirstChild("SpawnLocation", true)
            if sp and sp:IsA("BasePart") then return sp.Position + Vector3.new(0, 6, 0) end
            return Vector3.new(0, 70, 0)
        end },
    }
    if sea == 3 then
        list[#list + 1] = { "Raid Lobby", "Chip Raid", function() return PX.findRaidLabPos() end }
        list[#list + 1] = { "Mirage", "Dao Bi An", function() return PX.findSpecialIsland("mirage") end }
        list[#list + 1] = { "Kitsune", "Dao Cao", function() return PX.findSpecialIsland("kitsune") end }
        list[#list + 1] = { "Prehistoric", "Nui Lua", function() return PX.findSpecialIsland("prehistoric") end }
    elseif sea == 2 then
        list[#list + 1] = { "Raid Lobby", "Chip Raid", function() return PX.findRaidLabPos() end }
        list[#list + 1] = { "Cafe (Cousin)", "Sea 2", function() return Vector3.new(-380, 82, 255) end }
    else
        list[#list + 1] = { "Raid Lobby", "Chip Raid", function() return PX.findRaidLabPos() end }
    end
    return list
end

function PX.quickTP(entry)
    if not entry then return end
    local pos = safe(entry[3])
    if typeof(pos) == "CFrame" then pos = pos.Position end
    if typeof(pos) ~= "Vector3" then
        PX.toast("Khong tim thay: " .. tostring(entry[1]), "err")
        return
    end
    pos = pos + Vector3.new(0, 4, 0)
    PX.travelTo(pos, entry[1])
    PX.toast("Dang di: " .. tostring(entry[1]), "ok")
end

function PX.panic()
    for k, v in pairs(F) do
        if type(v) == "boolean" and k ~= "Stop" and k ~= "AntiAFK" and k ~= "AntiStuck"
            and k ~= "WalkOnWater" and k ~= "UsePortal" and k ~= "UseSub" then
            F[k] = false
        end
    end
    F.AntiStuck = true
    F.WalkOnWater = true
    F.UsePortal = true
    F.UseSub = true
    PX.autoTravelStarted = false
    PX.safeSkyActive = false
    if PX.cancelPortalHop then PX.cancelPortalHop() end
    if PX.cancelSubTrip then PX.cancelSubTrip() end
    if PX.Christmas and PX.Christmas.state then
        PX.Christmas.state.curBox = nil
        PX.Christmas.state.curChimney = nil
    end
    if PX.Volcano and PX.Volcano.state then
        PX.Volcano.state.curCrack = nil
    end
    PX.clearHold()
    PX.stopMove()
    PX.releaseFlightRig()
    PX.clearESP()
    PX.syncAll()
    PX.setAction("PANIC - Da tat toan bo")
    PX.toast("PANIC: da tat tat ca chuc nang", "err")
end

-- Remote Net cache (RE/RegisterAttack, RE/RegisterHit, etc.)
PX.netCache, PX.netMiss = {}, {}
function PX.netRemote(name)
    if not RServ then return nil end
    local v = PX.netCache[name]
    if v and v.Parent then return v end
    if PX.netMiss[name] and os.clock() - PX.netMiss[name] < 10 then return nil end
    v = safe(function() return RServ:FindFirstChild(name, true) end)
    PX.netCache[name] = v
    PX.netMiss[name] = (not v) and os.clock() or nil
    return v
end

-- Fast Attack (hits up to 8 mobs/SeaBeasts simultaneously)
function PX.isAliveModel(m)
    if not m or not m.Parent then return false end
    local h = m:FindFirstChildOfClass("Humanoid")
    if h then return h.Health > 0 end
    local hv = m:FindFirstChild("Health")
    if hv and (hv:IsA("NumberValue") or hv:IsA("IntValue")) then return hv.Value > 0 end
    return false
end

function PX.modelHPPercent(m)
    if not m or not m.Parent then return nil end
    local h = m:FindFirstChildOfClass("Humanoid")
    if h and h.MaxHealth > 0 then return math.clamp(math.floor(h.Health / h.MaxHealth * 100), 0, 100) end
    local hv = m:FindFirstChild("Health")
    local mhv = m:FindFirstChild("MaxHealth")
    if hv and mhv and (hv:IsA("NumberValue") or hv:IsA("IntValue")) and mhv.Value > 0 then
        return math.clamp(math.floor(hv.Value / mhv.Value * 100), 0, 100)
    end
    return nil
end

function PX.fastAttack(range)
    local r = PX.hrp()
    if not r then return false end
    local ra, rh = PX.netRemote("RE/RegisterAttack"), PX.netRemote("RE/RegisterHit")
    if not ra or not rh then return false end
    local maxR = range or 68
    local hits, main = {}, nil
    for _, folder in ipairs({ PX.enemiesFolder(), workspace:FindFirstChild("SeaBeasts") }) do
        if folder then
            for _, m in ipairs(folder:GetChildren()) do
                if m:IsA("Model") and PX.isAliveModel(m) then
                    local p = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
                    if p and (p.Position - r.Position).Magnitude <= maxR then
                        local part = m:FindFirstChild("Head") or p
                        main = main or part
                        hits[#hits + 1] = { m, part }
                        if #hits >= 15 then break end
                    end
                end
            end
        end
        if #hits >= 15 then break end
    end
    if not main then return false end
    return safe(function()
        ra:FireServer(0)
        rh:FireServer(main, hits)
        return true
    end) == true
end

function PX.doAttack(kind)
    local c = PX.char()
    if not c then return end
    PX.equipTool(kind)
    local didFast = F.FastAttack and PX.fastAttack((F.Height or 12) + 52)
    if F.AutoClick or not didFast then
        local tool = c:FindFirstChildOfClass("Tool")
        if tool then safe(function() tool:Activate() end) end
        if not didFast and VU then
            safe(function()
                local cam = workspace.CurrentCamera
                local vp = cam and cam.ViewportSize or Vector2.new(800, 600)
                VU:CaptureController()
                VU:ClickButton1(Vector2.new(vp.X / 2, vp.Y / 2))
            end)
        end
    end
end

function PX.pressKey(key)
    local ok = safe(function()
        if not VIM then return nil end
        VIM:SendKeyEvent(true, key, false, game)
        task.wait(0.03)
        VIM:SendKeyEvent(false, key, false, game)
        return true
    end)
    if not ok and type(keypress) == "function" then
        safe(function() keypress(key) end)
    end
end

PX.skillIdx = 0
function PX.doSkill(kind)
    local c = PX.char()
    if not c then return end
    PX.equipTool(kind)
    local keys = {}
    if F.SkZ then keys[#keys + 1] = Enum.KeyCode.Z end
    if F.SkX then keys[#keys + 1] = Enum.KeyCode.X end
    if F.SkC then keys[#keys + 1] = Enum.KeyCode.C end
    if F.SkV then keys[#keys + 1] = Enum.KeyCode.V end
    if F.SkF then keys[#keys + 1] = Enum.KeyCode.F end
    if #keys == 0 then return end
    PX.skillIdx = PX.skillIdx % #keys + 1
    PX.pressKey(keys[PX.skillIdx])
end

-- Mob name matching (supports Vietnamese DisplayName & strips [Lv. xxx])
function PX.stripLevelTag(s)
    return tostring(s or ""):lower():gsub("%s*%[.-%]", ""):gsub("^%s*(.-)%s*$", "%1")
end

function PX.nameMatch(modelName, want, displayName)
    if not want or want == "" then return true end
    -- [PX-PATCH v7.1] Normalize Possessed/Posessed spelling variant
    local function norm(s)
        return PX.stripLevelTag(s):gsub("possessed", "posessed")
    end
    local b = norm(want)
    if b == "" then return false end
    local a = norm(modelName)
    if a ~= "" and (a:find(b, 1, true) ~= nil or b:find(a, 1, true) ~= nil) then return true end
    if displayName and displayName ~= "" then
        local d = norm(displayName)
        if d ~= "" and (d:find(b, 1, true) ~= nil or b:find(d, 1, true) ~= nil) then return true end
    end
    return false
end

-- Blacklist unreachable targets
PX.blacklist = {}
function PX.isBlacklisted(pos)
    local now = os.clock()
    for i = #PX.blacklist, 1, -1 do
        local b = PX.blacklist[i]
        if now > b.expires then
            table.remove(PX.blacklist, i)
        elseif (b.pos - pos).Magnitude < 12 then
            return true
        end
    end
    return false
end
function PX.blacklistAdd(pos, dur)
    PX.blacklist[#PX.blacklist + 1] = { pos = pos, expires = os.clock() + (dur or 8) }
    if #PX.blacklist > 20 then table.remove(PX.blacklist, 1) end
end

function PX.nearestMob(maxRange, filter, ignoreBL)
    local r = PX.hrp()
    local folder = PX.enemiesFolder()
    if not r or not folder then return nil, nil end
    if filter == nil then filter = F.MobName or "" end
    local best, bestM, bestD = nil, nil, maxRange or 400
    for _, m in ipairs(folder:GetChildren()) do
        local h = m:FindFirstChildOfClass("Humanoid")
        local p = m:FindFirstChild("HumanoidRootPart")
        if h and p and h.Health > 0 and PX.nameMatch(m.Name, filter, h.DisplayName) then
            if ignoreBL or not PX.isBlacklisted(p.Position) then
                local d = (p.Position - r.Position).Magnitude
                if d < bestD then best, bestM, bestD = p, m, d end
            end
        end
    end
    return best, bestM
end

function PX.nearestMobAny(maxRange, nameList)
    local r = PX.hrp()
    local folder = PX.enemiesFolder()
    if not r or not folder then return nil, nil end
    local best, bestM, bestD = nil, nil, maxRange or 4000
    for _, m in ipairs(folder:GetChildren()) do
        local h = m:FindFirstChildOfClass("Humanoid")
        local p = m:FindFirstChild("HumanoidRootPart")
        if h and p and h.Health > 0 and not PX.isBlacklisted(p.Position) then
            local matched = false
            for _, w in ipairs(nameList) do
                if PX.nameMatch(m.Name, w, h.DisplayName) then matched = true; break end
            end
            if matched then
                local d = (p.Position - r.Position).Magnitude
                if d < bestD then best, bestM, bestD = p, m, d end
            end
        end
    end
    return best, bestM
end

function PX.listMobNames()
    local seen, out = {}, {}
    local function add(nm)
        nm = tostring(nm or ""):gsub("%s*%[.-%]", ""):gsub("^%s*(.-)%s*$", "%1")
        if nm ~= "" and not seen[nm] then
            seen[nm] = true
            out[#out + 1] = nm
        end
    end
    if PX.questTableForSea then
        local qt = safe(PX.questTableForSea)
        if type(qt) == "table" then
            for _, q in ipairs(qt) do add(q[2]) end
        end
    end
    local wo = workspace:FindFirstChild("_WorldOrigin")
    local es = wo and wo:FindFirstChild("EnemySpawns")
    if es then
        for _, s in ipairs(es:GetChildren()) do
            if s:IsA("BasePart") then add(s.Name) end
        end
    end
    local folder = PX.enemiesFolder()
    if folder then
        for _, m in ipairs(folder:GetChildren()) do add(m.Name) end
    end
    table.sort(out)
    return (#out > 0) and out or { "No mobs found" }
end

function PX.questForMob(mobName)
    if not mobName or mobName == "" or not PX.questTableForSea then return nil end
    local qt = safe(PX.questTableForSea)
    if type(qt) ~= "table" then return nil end
    for _, q in ipairs(qt) do
        if PX.nameMatch(q[2], mobName) then return q end
    end
    return nil
end

function PX.spawnPointFor(name)
    if not name or name == "" then return nil end
    local r = PX.hrp()
    local wo = workspace:FindFirstChild("_WorldOrigin")
    local es = wo and wo:FindFirstChild("EnemySpawns")
    if not es or not r then return nil end
    local best, bestD = nil, math.huge
    for _, s in ipairs(es:GetChildren()) do
        if PX.nameMatch(s.Name, name) then
            local pos = safe(function()
                if s:IsA("BasePart") then return s.Position end
                local p = s:FindFirstChild("HumanoidRootPart") or s.PrimaryPart
                return p and p.Position or s:GetPivot().Position
            end)
            if pos then
                local d = (pos - r.Position).Magnitude
                if d < bestD then best, bestD = s, d end
            end
        end
    end
    return best
end

-- [PX-PATCH v7.1] Safe area/camp fallback when EnemySpawns has not streamed yet
function PX.areaForMob(want, cq)
    local mob = (want and want ~= "" and want) or (cq and cq[2]) or ""
    if mob ~= "" and PX.MOB_CAMP_POS then
        local direct = PX.MOB_CAMP_POS[mob]
        if direct then return direct end
        local lm = PX.stripLevelTag(mob):gsub("possessed", "posessed")
        for k, v in pairs(PX.MOB_CAMP_POS) do
            if PX.stripLevelTag(k):gsub("possessed", "posessed") == lm then return v end
        end
    end
    local q = (want and want ~= "" and PX.questForMob(want)) or cq
    if q and q[3] then
        if PX.QUEST_AREA and PX.QUEST_AREA[q[3]] then return PX.QUEST_AREA[q[3]] end
        if PX.QUEST_NPC_POS and PX.QUEST_NPC_POS[q[3]] then return PX.QUEST_NPC_POS[q[3]] end
    end
    return PX.questNPCPos
end

-- [PX-PATCH v6.9] Gom quai sat 1 diem duy nhat ngay duoi nhan vat (khong tan ra vong rong)
function PX.bringMobs(model, clusterPos)
    local folder = PX.enemiesFolder()
    local root = model and model:FindFirstChild("HumanoidRootPart")
    if not folder then return end
    if type(sethiddenproperty) == "function" then
        safe(function() sethiddenproperty(plr, "SimulationRadius", math.huge) end)
        safe(function() sethiddenproperty(plr, "MaxSimulationRadius", math.huge) end)
    end
    local r = PX.hrp()
    local center = clusterPos or PX.Hold.staticPos or PX.Hold.anchor or (r and r.Position) or (root and root.Position)
    if not center then return end
    local targetName = model and model.Name
    local range = math.max(tonumber(F.BringRange) or 340, 320)
    local ring = math.clamp(tonumber(F.BringRing) or 1.2, 0.5, 6)
    local drop = math.clamp(tonumber(F.BringDrop) or 14, 8, 24)
    local stackPos = Vector3.new(center.X, center.Y - drop, center.Z)
    local i = 0
    for _, m in ipairs(folder:GetChildren()) do
        if m:IsA("Model") then
            local p = m:FindFirstChild("HumanoidRootPart")
            local h = m:FindFirstChildOfClass("Humanoid")
            if p and h and h.Health > 0 then
                local sameName = (not targetName) or (m.Name == targetName)
                if sameName and (PX.planarDist(p.Position, stackPos) <= range or (p.Position - stackPos).Magnitude <= range) then
                    i = i + 1
                    local ang = (i % 6) * (math.pi / 3)
                    local slot = Vector3.new(stackPos.X + math.cos(ang) * ring, stackPos.Y, stackPos.Z + math.sin(ang) * ring)
                    local drifted = (p.Position - slot).Magnitude > 2.8
                    if drifted then
                        safe(function()
                            p.CFrame = CFrame.new(slot)
                            p.CanCollide = false
                            p.AssemblyLinearVelocity = Vector3.zero
                            p.AssemblyAngularVelocity = Vector3.zero
                            h.WalkSpeed = 0
                            h.JumpPower = 0
                            h.AutoRotate = false
                        end)
                    else
                        if p.CanCollide then safe(function() p.CanCollide = false end) end
                        if h.WalkSpeed ~= 0 then safe(function() h.WalkSpeed = 0; h.JumpPower = 0; h.AutoRotate = false end) end
                    end
                    for _, pn in ipairs({ "UpperTorso", "LowerTorso", "Torso", "Head" }) do
                        local bp = m:FindFirstChild(pn)
                        if bp and bp:IsA("BasePart") and bp.CanCollide then
                            safe(function() bp.CanCollide = false end)
                        end
                    end
                end
            end
        end
    end
end

--====================== CHEST & DEVIL FRUIT ======================
PX.chestCache, PX.chestTime, PX.chestTried = {}, 0, {}

function PX.isChestReady(obj, part)
    if not obj or not obj.Parent or not part or not part.Parent then return false end
    if safe(function() return obj:GetAttribute("IsDisabled") end) == true then return false end
    if safe(function() return part:GetAttribute("IsDisabled") end) == true then return false end
    local hasTouch = part:FindFirstChildOfClass("TouchTransmitter") ~= nil
    local prompt = part:FindFirstChildWhichIsA("ProximityPrompt", true)
        or (obj ~= part and obj:FindFirstChildWhichIsA("ProximityPrompt", true) or nil)
    local cd = part:FindFirstChildWhichIsA("ClickDetector", true)
        or (obj ~= part and obj:FindFirstChildWhichIsA("ClickDetector", true) or nil)
    if part.Transparency >= 0.99 and not hasTouch and not (prompt and prompt.Enabled) and not cd then
        return false
    end
    return true, prompt, cd
end

function PX.findChests(force, includeTried)
    local now = os.clock()
    if not force and not includeTried and (now - PX.chestTime) < 0.6 then return PX.chestCache end
    if not includeTried then PX.chestTime = now end
    for p, exp in pairs(PX.chestTried) do
        if now >= exp or not p or not p.Parent then PX.chestTried[p] = nil end
    end
    local out, seen = {}, {}
    local function addCandidate(v)
        if not v or not v.Parent then return end
        local part = v:IsA("BasePart") and v
            or v:FindFirstChild("HumanoidRootPart")
            or (v:IsA("Model") and v.PrimaryPart)
            or v:FindFirstChildWhichIsA("BasePart", true)
        if not part or seen[part] then return end
        seen[part] = true
        if not includeTried and PX.chestTried[part] then return end
        local ok, prompt, cd = PX.isChestReady(v, part)
        if not ok then return end
        out[#out + 1] = { obj = v, part = part, pos = part.Position, prompt = prompt, cd = cd }
    end
    local tagged = CollS and safe(function() return CollS:GetTagged("_ChestTagged") end)
    if type(tagged) == "table" then
        for _, v in ipairs(tagged) do addCandidate(v) end
    end
    local cm = workspace:FindFirstChild("ChestModels")
    if cm then
        for _, v in ipairs(cm:GetChildren()) do addCandidate(v) end
    end
    if #out == 0 then
        for _, v in ipairs(workspace:GetChildren()) do
            local nm = string.lower(v.Name)
            if nm == "chest1" or nm == "chest2" or nm == "chest3" or nm:match("^chest%d*$") then
                addCandidate(v)
            end
        end
    end
    local r = PX.hrp()
    if r then
        table.sort(out, function(a, b)
            return (a.pos - r.Position).Magnitude < (b.pos - r.Position).Magnitude
        end)
    end
    if not includeTried then PX.chestCache = out end
    return out
end

function PX.openChest(entry)
    if not entry or not entry.part or not entry.part.Parent then return false end
    local r = PX.hrp()
    if r then
        safe(function()
            r.CFrame = CFrame.new(entry.part.Position)
            r.AssemblyLinearVelocity = Vector3.zero
        end)
    end
    if r and type(firetouchinterest) == "function" then
        safe(function()
            firetouchinterest(entry.part, r, 0)
            task.wait(0.04)
            firetouchinterest(entry.part, r, 1)
        end)
    end
    if entry.prompt and entry.prompt.Enabled then
        local ok = safe(function() fireproximityprompt(entry.prompt); return true end)
        if not ok then
            safe(function()
                entry.prompt:InputHoldBegin()
                task.wait(0.12)
                entry.prompt:InputHoldEnd()
            end)
        end
    end
    if entry.cd then
        safe(function()
            if type(fireclickdetector) == "function" then fireclickdetector(entry.cd) else entry.cd:Fire() end
        end)
    end
    PX.chestTried[entry.part] = os.clock() + 6
    PX.chestTime = 0
    return true
end

PX.fruitCache, PX.fruitTime = {}, 0
function PX.findFruits(force)
    local now = os.clock()
    if not force and (now - PX.fruitTime) < 1 then return PX.fruitCache end
    PX.fruitTime = now
    local out = {}
    for _, v in ipairs(workspace:GetChildren()) do
        if safe(function() return v:IsA("Tool") end) then
            local nm = string.lower(v.Name)
            local tip = tostring(safe(function() return v.ToolTip end) or "")
            local handle = v:FindFirstChild("Handle") or v:FindFirstChildWhichIsA("BasePart")
            if handle and (nm:find("fruit", 1, true) or string.lower(tip):find("fruit", 1, true)) then
                out[#out + 1] = { part = handle, pos = handle.Position, name = v.Name }
            end
        end
    end
    local r = PX.hrp()
    if r then
        table.sort(out, function(a, b)
            return (a.pos - r.Position).Magnitude < (b.pos - r.Position).Magnitude
        end)
    end
    PX.fruitCache = out
    return out
end

function PX.autoStoreFruits()
    for _, src in ipairs({ PX.char(), plr and plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if t:IsA("Tool") and PX.isToolKind(t, "Blox Fruit") then
                    local nm = t.Name
                    if nm:find("Fruit", 1, true) then
                        local orig = nm:gsub("%s*Fruit$", "")
                        local key = orig .. "-" .. orig
                        PX.invoke("StoreFruit", key, t)
                        PX.invoke("StoreFruit", nm, t)
                    end
                end
            end
        end
    end
end

--====================== BOSS & SPECIAL ISLANDS ======================
PX.BOSS_LIST = {
    "gorilla king", "yeti", "snow lurker", "ice admiral", "thunder god",
    "cyborg", "saber expert", "magma admiral", "fishman lord", "wysper",
    "hydra leader", "kilo admiral", "captain elephant", "cursed captain",
    "darkbeard", "greybeard", "longma", "soul reaper", "cake queen",
    "cake prince", "don swan", "dough king", "rip_indra", "rip indra",
    "katakuri", "beautiful pirate", "stone", "island empress", "tyrant",
    "big mom", "kaido", "leviathan", "indra", "order", "law",
}

function PX.isBossName(name)
    local s2 = string.lower(tostring(name))
    if F.SelectedBoss and F.SelectedBoss ~= "" and F.SelectedBoss ~= "All / Auto" and F.SelectedBoss ~= "No boss nearby" then
        return s2:find(string.lower(F.SelectedBoss), 1, true) ~= nil
    end
    if F.BossName and F.BossName ~= "" then
        for part in string.gmatch(string.lower(F.BossName), "[^,]+") do
            local p2 = tostring(part):gsub("^%s*(.-)%s*$", "%1")
            if p2 ~= "" and string.find(s2, p2, 1, true) then return true end
        end
        return false
    end
    for _, b in ipairs(PX.BOSS_LIST) do
        if string.find(s2, b, 1, true) then return true end
    end
    return false
end

function PX.findBoss(maxRange)
    local r = PX.hrp()
    local folder = PX.enemiesFolder()
    if not r or not folder then return nil, nil end
    local best, bestD = nil, maxRange or 5000
    for _, m in ipairs(folder:GetChildren()) do
        local hh = m:FindFirstChildOfClass("Humanoid")
        local p = m:FindFirstChild("HumanoidRootPart")
        if hh and p and hh.Health > 0 and PX.isBossName(m.Name) and not PX.isBlacklisted(p.Position) then
            local d = (p.Position - r.Position).Magnitude
            if d < bestD then best, bestD = p, d end
        end
    end
    return best, bestD
end

function PX.listBossNames()
    local out = { "All / Auto" }
    local folder = PX.enemiesFolder()
    local seen = {}
    if folder then
        for _, m in ipairs(folder:GetChildren()) do
            local hh = m:FindFirstChildOfClass("Humanoid")
            if hh and hh.Health > 0 then
                local low = string.lower(m.Name)
                local isB = false
                for _, b in ipairs(PX.BOSS_LIST) do
                    if low:find(b, 1, true) then isB = true; break end
                end
                if isB and not seen[m.Name] then
                    seen[m.Name] = true
                    out[#out + 1] = m.Name
                end
            end
        end
    end
    return out
end

function PX.findSpecialIsland(namePart)
    local loc = workspace:FindFirstChild("_WorldOrigin")
    local locs = loc and loc:FindFirstChild("Locations")
    local low = string.lower(tostring(namePart or ""))
    if locs then
        for _, v in ipairs(locs:GetChildren()) do
            if string.lower(v.Name):find(low, 1, true) then
                local pos = safe(function() return v:IsA("BasePart") and v.Position or v:GetPivot().Position end)
                if pos then return pos, v end
            end
        end
    end
    local map = workspace:FindFirstChild("Map")
    if map then
        for _, v in ipairs(map:GetChildren()) do
            if string.lower(v.Name):find(low, 1, true) then
                local pos = safe(function() return v:IsA("BasePart") and v.Position or v:GetPivot().Position end)
                if pos then return pos, v end
            end
        end
    end
    return nil, nil
end

--====================== FAST FLIGHT + SMART PORTALS (v5.1) ======================
PX.flyBV        = nil
PX.origCollide  = {}
PX.noclipParts  = {}
PX.noclipChar   = nil
PX.noclipActive = false
PX.safeSkyActive = false
PX.lastPortalT  = 0

-- v6.3 Smart Gates: 3 cong chinh / Sea (travel = true) + cong dac biet (chi dung khi dich o ngay canh)
-- Moi cong co nhieu toa do ung vien (server so khop requestEntrance) -> thu lan luot, xac nhan da dich chuyen that.
PX.GATES = {
    [1] = {
        { name = "Sky Island (Duoi)",  travel = true,  pos = { Vector3.new(-4607.8, 872.5, -1667.5) } },
        { name = "Sky Island (Tren)",  travel = true,  pos = { Vector3.new(-7894.6, 5547.1, -380.2) } },
        { name = "Underwater City",    travel = true,  pos = { Vector3.new(61163.8, 11.7, 1819.7) } },
        { name = "Whirlpool (Ra)",     travel = false, pos = { Vector3.new(3864.6, 6.7, -1926.2) } },
    },
    [2] = {
        { name = "Swan Mansion",       travel = true,  pos = { Vector3.new(-288.5, 306.1, 598.0), Vector3.new(-286.9, 306.1, 597.7) } },
        { name = "Flamingo (Ngoai)",   travel = true,  pos = { Vector3.new(2284.9, 15.2, 905.5) } },
        { name = "Cursed Ship (Ngoai)",travel = true,  pos = { Vector3.new(-6508.6, 89.0, -132.8) } },
        { name = "Cursed Ship (Trong)",travel = false, pos = { Vector3.new(923.2, 127.0, 32852.8) } },
    },
    [3] = {
        { name = "Mansion (Rua)",      travel = true,  pos = { Vector3.new(-12463.9, 374.9, -7523.8), Vector3.new(-12471.1, 374.9, -7551.6) } },
        { name = "Castle on the Sea",  travel = true,  pos = { Vector3.new(-5084.8, 316.5, -3145.4), Vector3.new(-5075.5, 314.5, -3150.0) } },
        { name = "Hydra Island",       travel = true,  pos = { Vector3.new(5661.5, 1013.1, -335.0), Vector3.new(5749.7, 611.9, -276.2) } },
        { name = "Temple of Time",     travel = false, pos = { Vector3.new(28282.6, 14896.9, 105.1), Vector3.new(28286.3, 14896.5, 102.6) } },
    },
}
PX.portalBusy = false
PX.portalGen = 0
PX.portalFail = {}       -- [gate] = os.clock() (skip for 600s when locked/failed)
PX.portalWarnedSea = {}  -- [sea] = true once a portal-locked notice has been shown
PX.PORTAL_COOLDOWN = 600
PX.GATE_COST  = 320     -- chi phi quy doi (studs) cho moi lan dich chuyen

function PX.cancelPortalHop()
    PX.portalGen = (PX.portalGen or 0) + 1
    PX.portalBusy = false
end

function PX.gateList()
    return PX.GATES[(PX.getSea and PX.getSea()) or 3] or PX.GATES[3]
end

function PX.gateNames()
    local t = {}
    for _, g in ipairs(PX.gateList()) do t[#t + 1] = g.name end
    return t
end

-- Chon cong tot nhat: tong quang duong (cong -> dich + chi phi) phai ngan hon bay thang ro ret
function PX.pickGate(dest, from)
    if not dest or not from then return nil end
    local direct = (dest - from).Magnitude
    if direct < 900 then return nil end
    local now = os.clock()
    local best, bestCost = nil, math.min(direct * 0.82, direct - 500)
    for _, g in ipairs(PX.gateList()) do
        local failT = PX.portalFail[g]
        if not failT or (now - failT) > (PX.PORTAL_COOLDOWN or 600) then
            local gp = g.pos[1]
            local d = (dest - gp).Magnitude
            if (g.travel or d < 800) and (from - gp).Magnitude > 450 then
                local cost = d + PX.GATE_COST
                if cost < bestCost then best, bestCost = g, cost end
            end
        end
    end
    return best
end

-- Dich chuyen qua 1 cong (yield). Tra ve true neu server thuc su dua nhan vat toi cong.
-- [PX-PATCH v6.8] Fast primary-candidate check (~0.3s max), no RequestStreamAroundAsync stall
function PX.useGate(g)
    if not g or not g.pos or not g.pos[1] then return false end
    local cand = g.pos[1]
    local r = PX.hrp()
    if not r then return false end
    local start = r.Position
    if (start - cand).Magnitude < 450 then return true end
    if PX.cancelTween then PX.cancelTween() end
    PX.invoke("requestEntrance", cand)
    for i = 1, 10 do
        local cr = PX.hrp()
        if not cr then return false end
        if (cr.Position - start).Magnitude > 300 and (cr.Position - cand).Magnitude < 900 then
            PX.lastPortalT = os.clock()
            PX.Move.virtualPos = cr.Position
            PX.Move.lastPos = cr.Position
            PX.Move.prevFramePos = cr.Position
            PX.Move.curVel = Vector3.zero
            PX.Move.t, PX.Move.stuck = 0, 0
            return true
        end
        if i < 10 then task.wait(0.03) end
    end
    PX.portalFail[g] = os.clock()
    return false
end

function PX.tryPortalShortcut(dest)
    if not F.UsePortal or not dest then return false end
    if (os.clock() - PX.lastPortalT) < 0.8 then return false end
    local r = PX.hrp()
    if not r then return false end
    local g = PX.pickGate(dest, r.Position)
    if not g then return false end
    PX.setAction("Cong: " .. g.name)
    return PX.useGate(g)
end

function PX.gotoGate(name)
    for _, g in ipairs(PX.gateList()) do
        if g.name == name then
            task.spawn(function()
                PX.stopMove()
                PX.portalFail[g] = nil
                PX.portalBusy = true
                local ok = PX.useGate(g)
                PX.portalBusy = false
                PX.toast((ok and "Da dich chuyen: " or "Cong loi/chua mo: ") .. name, ok and "ok" or "err")
            end)
            return
        end
    end
    PX.toast("Khong co cong nay o Sea hien tai", "err")
end

PX.Move = {
    target = nil, speed = 295, t = 0, lastPos = nil,
    stuck = 0, active = false, reT = 0, follow = nil,
    yOffset = 0, streamT = 0, climbed = false,
    useCruise = false, virtualPos = nil, look = Vector3.new(0, 0, -1), portaling = false,
    curVel = Vector3.zero, prevFramePos = nil, appliedLook = nil, unstuckUntil = 0,
}
PX.Hold = { part = nil, model = nil, anchor = nil, customY = nil, staticPos = nil, look = Vector3.new(0, 0, -1), mobKey = nil, emptyT = nil, locked = false }

function PX.clearHold()
    PX.Hold.part, PX.Hold.model, PX.Hold.anchor, PX.Hold.customY, PX.Hold.staticPos = nil, nil, nil, nil, nil
    PX.Hold.mobKey, PX.Hold.emptyT, PX.Hold.locked = nil, nil, false
end

PX.activeTween  = nil
PX.flyAtt       = nil
PX.flyLV        = nil
PX.flyAO        = nil
PX.flyBG        = nil
PX.rbPenalty    = 0
PX.rbPenaltyT   = 0
PX.waterPad     = nil
PX.waterPlane   = nil
PX.waterPlaneT  = 0
PX.origWaterSz  = nil
PX.cachedSeaY   = nil
PX.cachedSeaT   = 0
PX.swimDisabledByWaterPad = false

function PX.cancelTween()
    if PX.activeTween then
        safe(function() PX.activeTween:Cancel() end)
        PX.activeTween = nil
    end
end

function PX.effectiveFlySpeed(req)
    -- [PX-PATCH v6.8] Anti-rubberband adaptive ceiling (<= 305 studs/s)
    local now = os.clock()
    if (PX.rbPenalty or 0) > 0 and (now - (PX.rbPenaltyT or 0)) > 10 then
        PX.rbPenalty = math.max(0, (PX.rbPenalty or 0) - 12)
        PX.rbPenaltyT = now
    end
    local base = math.clamp(tonumber(req or F.FlySpeed) or 295, 120, 305)
    return math.clamp(base - (PX.rbPenalty or 0), 120, 305)
end

-- [PX-PATCH v6.7] SOLID PRE-PHYSICS WALK ON WATER (RS.Stepped + padTopY = 1.6)
-- Wide thick pad (240x14x240, CanQuery = true) positioned before physics solves floor contact
function PX.cleanupWalkOnWater()
    if PX.waterPlane and PX.waterPlane.Parent and PX.origWaterSz then
        safe(function() PX.waterPlane.Size = PX.origWaterSz end)
    end
    if PX.waterPad then
        safe(function() PX.waterPad:Destroy() end)
        PX.waterPad = nil
    end
    if PX.swimDisabledByWaterPad then
        local h = PX.hum()
        if h then
            safe(function() h:SetStateEnabled(Enum.HumanoidStateType.Swimming, true) end)
        end
        PX.swimDisabledByWaterPad = false
    end
end

function PX.getWaterBasePlane()
    if PX.waterPlane and PX.waterPlane.Parent then return PX.waterPlane end
    local now = os.clock()
    if (now - (PX.waterPlaneT or 0)) < 2.5 then return nil end
    PX.waterPlaneT = now
    local map = workspace:FindFirstChild("Map")
    local wb = map and (map:FindFirstChild("WaterBase-Plane") or map:FindFirstChild("WaterBase-Plane", true))
    if wb and wb:IsA("BasePart") then
        PX.waterPlane = wb
        if not PX.origWaterSz then PX.origWaterSz = wb.Size end
        return wb
    end
    return nil
end

function PX.stepWalkOnWater()
    if F.Stop or not F.WalkOnWater then
        if PX.waterPlane and PX.waterPlane.Parent and PX.origWaterSz and PX.waterPlane.Size ~= PX.origWaterSz then
            safe(function() PX.waterPlane.Size = PX.origWaterSz end)
        end
        if PX.waterPad and PX.waterPad.Parent then
            if PX.waterPad.CanCollide then PX.waterPad.CanCollide = false end
            if PX.waterPad.CanQuery then PX.waterPad.CanQuery = false end
        end
        if PX.swimDisabledByWaterPad then
            local h0 = PX.hum()
            if h0 then safe(function() h0:SetStateEnabled(Enum.HumanoidStateType.Swimming, true) end) end
            PX.swimDisabledByWaterPad = false
        end
        return
    end
    local r = PX.hrp()
    if not r then return end
    local h = PX.hum()
    local rp = r.Position
    local now = os.clock()
    local inSub = (PX.inSubmergedZone and PX.inSubmergedZone()) or rp.Y < -18
    local subBoarding = PX.Sub and PX.Sub.phase == "board"
    local aerialFarm = (F.Farm or F.FarmSelectedMob or F.BossAuto or F.RaidAuto or F.RaidKill or F.SeaKill or F.AutoTikiBoss or F.AutoChristmas or F.AutoVolcano) and rp.Y > 8
    local flying = PX.Move.active or PX.portalBusy or (PX.Move.target ~= nil) or (PX.Hold.staticPos ~= nil) or (PX.Hold.part ~= nil) or F.Fly or PX.safeSkyActive or aerialFarm

    -- Probe Terrain water surface occasionally when near sea level
    if rp.Y < 40 and (now - (PX.cachedSeaT or 0)) >= 1.5 then
        PX.cachedSeaT = now
        local sy = PX.waterSurfaceY(Vector3.new(rp.X, -6, rp.Z))
        if sy and sy >= 0.2 and sy <= 2.2 then
            PX.cachedSeaY = sy
        end
    end

    -- Target pad top sits at Y = 1.6 (above sea-damage trigger Y <= 0, below docks/boats Y >= 4.5)
    local padTopY = 1.6
    if PX.cachedSeaY and PX.cachedSeaY >= 0.2 and PX.cachedSeaY <= 2.2 then
        padTopY = math.max(1.5, PX.cachedSeaY)
    end

    local wb = PX.getWaterBasePlane()
    if wb and PX.origWaterSz then
        if inSub or subBoarding then
            if wb.Size ~= PX.origWaterSz then safe(function() wb.Size = PX.origWaterSz end) end
        else
            local halfH = math.clamp(padTopY - wb.Position.Y, 50, 80)
            local targetSize = Vector3.new(2048, halfH * 2, 2048)
            if math.abs(wb.Size.Y - targetSize.Y) > 0.5 or not wb.CanCollide then
                safe(function()
                    wb.Size = targetSize
                    wb.CanCollide = true
                end)
            end
        end
    end

    if not PX.waterPad or not PX.waterPad.Parent then
        PX.waterPad = safe(function()
            local p = Instance.new("Part")
            p.Name = "PulseX_WaterPad"
            p.Size = Vector3.new(240, 14, 240)
            p.Anchored = true
            p.Transparency = 1
            p.CanCollide = true
            p.CanQuery = true
            p.CanTouch = false
            p.CastShadow = false
            p.Parent = workspace
            return p
        end)
    end

    local activePad = not (inSub or subBoarding or flying)
    if PX.waterPad then
        -- Top surface rests strictly at padTopY (center = padTopY - 7 for 14-stud thickness)
        PX.waterPad.CFrame = CFrame.new(rp.X, padTopY - 7, rp.Z)
        if PX.waterPad.CanCollide ~= activePad then PX.waterPad.CanCollide = activePad end
        if PX.waterPad.CanQuery ~= activePad then PX.waterPad.CanQuery = activePad end
    end

    if activePad then
        if h then
            safe(function()
                if not PX.swimDisabledByWaterPad then
                    h:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
                    PX.swimDisabledByWaterPad = true
                end
            end)
        end
        local swimming = h and safe(function() return h:GetState() == Enum.HumanoidStateType.Swimming end)
        if swimming or (rp.Y < padTopY + 2.7 and rp.Y > -16) then
            local rot = r.CFrame - r.CFrame.Position
            safe(function()
                r.CFrame = CFrame.new(rp.X, padTopY + 3.1, rp.Z) * rot
                local vel = r.AssemblyLinearVelocity
                r.AssemblyLinearVelocity = Vector3.new(vel.X, math.max(0, vel.Y), vel.Z)
                if h then
                    h.PlatformStand = false
                    h:ChangeState(Enum.HumanoidStateType.Running)
                end
            end)
        end
    elseif PX.swimDisabledByWaterPad and not flying then
        if h then
            safe(function() h:SetStateEnabled(Enum.HumanoidStateType.Swimming, true) end)
        end
        PX.swimDisabledByWaterPad = false
    end
end

-- [PX-PATCH v6.8] ZERO-TORQUE RIGID PBD FLIGHT (Center-of-Mass LV + Rigid AO, no PlatformStand thrashing)
function PX.setRigVelocity(vel)
    if PX.flyLV and PX.flyLV.Parent then
        PX.flyLV.VectorVelocity = vel
    elseif PX.flyBV and PX.flyBV.Parent then
        PX.flyBV.Velocity = vel
    end
end

function PX.setRigLook(lookVec, pos)
    local flat = Vector3.new(lookVec.X, 0, lookVec.Z)
    if flat.Magnitude < 0.05 then flat = Vector3.new(0, 0, -1) else flat = flat.Unit end
    if PX.flyAO and PX.flyAO.Parent then
        if not PX.Move.appliedLook or (flat - PX.Move.appliedLook).Magnitude > 0.008 then
            PX.Move.appliedLook = flat
            PX.flyAO.CFrame = CFrame.lookAt(Vector3.zero, flat)
        end
    elseif PX.flyBG and PX.flyBG.Parent and pos then
        PX.flyBG.CFrame = CFrame.lookAt(pos, pos + flat)
    end
end

function PX.releaseFlightRig()
    PX.cancelTween()
    PX.Move.curVel = Vector3.zero
    PX.Move.appliedLook = nil
    if PX.flyLV then safe(function() PX.flyLV:Destroy() end); PX.flyLV = nil end
    if PX.flyAO then safe(function() PX.flyAO:Destroy() end); PX.flyAO = nil end
    if PX.flyAtt then safe(function() PX.flyAtt:Destroy() end); PX.flyAtt = nil end
    if PX.flyBV then safe(function() PX.flyBV:Destroy() end); PX.flyBV = nil end
    if PX.flyBG then safe(function() PX.flyBG:Destroy() end); PX.flyBG = nil end
    local h = PX.hum()
    if h then
        safe(function()
            h.PlatformStand = false
            h.AutoRotate = true
            if not PX.swimDisabledByWaterPad then
                h:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
            end
            h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
            h:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
            h:SetStateEnabled(Enum.HumanoidStateType.Tripping, true)
            h:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
            h:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
        end)
    end
end

function PX.ensureZeroBV()
    local r = PX.hrp()
    if not r then return nil, nil end
    local h = PX.hum()
    if h then
        safe(function()
            if h.Sit then h.Sit = false end
            if h.PlatformStand then h.PlatformStand = false end
            if h.AutoRotate then h.AutoRotate = false end
            local st = h:GetState()
            if st == Enum.HumanoidStateType.Swimming or st == Enum.HumanoidStateType.Seated or st == Enum.HumanoidStateType.PlatformStanding then
                h:ChangeState(Enum.HumanoidStateType.Freefall)
            end
        end)
    end
    if not (PX.flyAtt and PX.flyAtt.Parent == r) then
        if PX.flyLV then safe(function() PX.flyLV:Destroy() end); PX.flyLV = nil end
        if PX.flyAO then safe(function() PX.flyAO:Destroy() end); PX.flyAO = nil end
        if PX.flyAtt then safe(function() PX.flyAtt:Destroy() end); PX.flyAtt = nil end
        PX.Move.appliedLook = nil
        if h then
            safe(function()
                h:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
                h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                h:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
                h:SetStateEnabled(Enum.HumanoidStateType.Tripping, false)
                h:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
                h:SetStateEnabled(Enum.HumanoidStateType.Landed, false)
            end)
        end
        PX.flyAtt = safe(function()
            local att = Instance.new("Attachment")
            att.Name = "PulseX_FlyAtt"
            att.Parent = r
            return att
        end)
    end

    -- Align attachment to AssemblyCenterOfMass to eliminate rotational torque
    if PX.flyAtt and PX.flyAtt.Parent == r then
        safe(function() PX.flyAtt.WorldPosition = r.AssemblyCenterOfMass end)
    end

    if PX.flyAtt and not (PX.flyLV and PX.flyLV.Parent == r) then
        if PX.flyLV then safe(function() PX.flyLV:Destroy() end); PX.flyLV = nil end
        PX.flyLV = safe(function()
            local lv = Instance.new("LinearVelocity")
            lv.Name = "PulseX_FlyLV"
            lv.Attachment0 = PX.flyAtt
            lv.RelativeTo = Enum.ActuatorRelativeTo.World
            lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
            lv.ForceLimitMode = Enum.ForceLimitMode.Magnitude
            lv.MaxForce = math.huge
            lv.VectorVelocity = Vector3.zero
            lv.Parent = r
            return lv
        end)
    end

    if PX.flyAtt and not (PX.flyAO and PX.flyAO.Parent == r) then
        if PX.flyAO then safe(function() PX.flyAO:Destroy() end); PX.flyAO = nil end
        PX.flyAO = safe(function()
            local ao = Instance.new("AlignOrientation")
            ao.Name = "PulseX_FlyAO"
            ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
            ao.Attachment0 = PX.flyAtt
            ao.MaxTorque = math.huge
            ao.RigidityEnabled = true
            local lf = Vector3.new(r.CFrame.LookVector.X, 0, r.CFrame.LookVector.Z)
            local initLook = (lf.Magnitude > 0.05) and lf.Unit or Vector3.new(0, 0, -1)
            ao.CFrame = CFrame.lookAt(Vector3.zero, initLook)
            PX.Move.appliedLook = initLook
            ao.Parent = r
            return ao
        end)
    end

    -- Damped legacy fallback only if PBD constraint creation fails
    if not PX.flyLV and not (PX.flyBV and PX.flyBV.Parent == r) then
        if PX.flyBV then safe(function() PX.flyBV:Destroy() end); PX.flyBV = nil end
        PX.flyBV = safe(function()
            local bv = Instance.new("BodyVelocity")
            bv.Name = "PulseX_FlyBV"
            bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
            bv.P = 4500
            bv.Velocity = Vector3.zero
            bv.Parent = r
            return bv
        end)
    end
    if not PX.flyAO and not (PX.flyBG and PX.flyBG.Parent == r) then
        if PX.flyBG then safe(function() PX.flyBG:Destroy() end); PX.flyBG = nil end
        PX.flyBG = safe(function()
            local bg = Instance.new("BodyGyro")
            bg.Name = "PulseX_FlyBG"
            bg.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
            bg.P = 4500
            bg.D = 500
            bg.CFrame = r.CFrame
            bg.Parent = r
            return bg
        end)
    end
    return (PX.flyLV or PX.flyBV), (PX.flyAO or PX.flyBG)
end

function PX.refreshNoClipCache()
    local c = PX.char()
    if not c then PX.noclipParts = {}; PX.noclipChar = nil; return end
    PX.noclipChar = c
    PX.noclipParts = {}
    for _, p in ipairs(c:GetDescendants()) do
        if p:IsA("BasePart") then
            PX.noclipParts[#PX.noclipParts + 1] = p
            if PX.origCollide[p] == nil then PX.origCollide[p] = p.CanCollide end
        end
    end
end

function PX.applyNoClip()
    local c = PX.char()
    if not c then return end
    if c ~= PX.noclipChar or #PX.noclipParts == 0 then PX.refreshNoClipCache() end
    for i = 1, #PX.noclipParts do
        local p = PX.noclipParts[i]
        if p and p.Parent and p.CanCollide then p.CanCollide = false end
    end
    local h = PX.hum()
    if h and h.Sit then safe(function() h.Sit = false end) end
    PX.noclipActive = true
end

function PX.restoreNoClip()
    if not PX.noclipActive then return end
    for p, v in pairs(PX.origCollide) do
        if p and p.Parent then safe(function() p.CanCollide = v end) end
    end
    PX.origCollide, PX.noclipParts, PX.noclipChar, PX.noclipActive = {}, {}, nil, false
end

function PX.stopMove()
    PX.cancelTween()
    PX.Move.target = nil
    PX.Move.tweenDest = nil
    PX.Move.follow = nil
    PX.Move.t, PX.Move.stuck, PX.Move.reT, PX.Move.streamT = 0, 0, 0, 0
    PX.Move.active = false
    PX.Move.climbed = false
    PX.Move.lifting = false
    PX.Move.useCruise = false
    PX.Move.virtualPos = nil
    PX.Move.prevDist = nil
    PX.Move.portaling = false
    PX.Move.curVel = Vector3.zero
    PX.Move.prevFramePos = nil
    PX.Move.unstuckUntil = 0
    local farmHold = F.Farm or F.FarmSelectedMob or F.BossAuto or F.RaidAuto or F.RaidKill or F.SeaKill or F.AutoTikiBoss or F.AutoChristmas or F.AutoVolcano
    if not PX.Hold.part and not PX.Hold.staticPos and not F.Fly and not PX.safeSkyActive and not farmHold then
        PX.releaseFlightRig()
    else
        PX.setRigVelocity(Vector3.zero)
    end
    local r = PX.hrp()
    if r then
        safe(function()
            r.AssemblyLinearVelocity = Vector3.zero
            r.AssemblyAngularVelocity = Vector3.zero
        end)
    end
    if not farmHold and not F.NoClip and not F.Fly then
        PX.restoreNoClip()
        if F.WalkOnWater and PX.stepWalkOnWater then safe(PX.stepWalkOnWater) end
    end
end

-- Kept for API compatibility; movement is driven by LinearVelocity+AlignOrientation in PX.stepMove
function PX.startTweenLeg(r, legDest, reqSpeed)
    PX.cancelTween()
    if not r or not legDest then return false end
    PX.Move.target = legDest
    PX.Move.speed = PX.effectiveFlySpeed(reqSpeed)
    PX.Move.active = true
    PX.ensureZeroBV()
    return true
end

function PX.moveTo(pos, speed, follow, yOffset)
    if not pos then return end
    if PX.portalBusy then return end
    local r = PX.hrp()
    if not r then return end
    local oy = yOffset or 0
    local dest = pos + Vector3.new(0, oy, 0)
    if PX.Move.active and PX.Move.target and (PX.Move.target - dest).Magnitude < 4 and not follow then
        return
    end
    local lookFlat = Vector3.new(r.CFrame.LookVector.X, 0, r.CFrame.LookVector.Z)
    PX.Move.look = (lookFlat.Magnitude > 0.05) and lookFlat.Unit or Vector3.new(0, 0, -1)
    PX.Move.target = dest
    PX.Move.follow = follow
    PX.Move.yOffset = oy
    PX.Move.speed = math.clamp(tonumber(speed or F.FlySpeed) or 295, 120, 305)
    PX.Move.t, PX.Move.stuck, PX.Move.reT, PX.Move.streamT = 0, 0, 0, 0
    PX.Move.lastPos = r.Position
    PX.Move.prevFramePos = r.Position
    PX.Move.unstuckUntil = 0
    PX.Move.active = true
    PX.Move.portaling = PX.portalBusy
    PX.Move.curVel = r.AssemblyLinearVelocity or Vector3.zero
    PX.applyNoClip()
    PX.ensureZeroBV()
end

function PX.stepMove(dt)
    local r = PX.hrp()
    if not r then
        if PX.Move.target then PX.stopMove() end
        return
    end
    if F.Stop then
        if PX.Move.target or PX.flyLV or PX.flyAO or PX.flyBV or PX.flyBG then PX.stopMove(); PX.releaseFlightRig() end
        return
    end

    dt = math.clamp(tonumber(dt) or (1 / 60), 1 / 240, 0.1)
    local alpha = 1 - math.exp(-22 * dt)

    -- Streaming pause guard: avoid stuck accumulation or rollback penalty during map streaming
    if plr and safe(function() return plr.GameplayPaused end) == true then
        PX.Move.t = 0
        PX.Move.lastPos = r.Position
        PX.Move.prevFramePos = r.Position
        return
    end

    -- Pause velocity cleanly while portal requestEntrance executes
    if PX.Move.portaling or PX.portalBusy then
        PX.ensureZeroBV()
        PX.Move.curVel = Vector3.zero
        PX.Move.prevFramePos = r.Position
        PX.setRigVelocity(Vector3.zero)
        return
    end

    local spd = PX.effectiveFlySpeed(PX.Move.speed or F.FlySpeed)

    -- Safe Sky Escape when HP is low
    if PX.safeSkyActive then
        PX.ensureZeroBV()
        local dy = 460 - r.Position.Y
        local vy = (math.abs(dy) < 0.5) and 0 or math.clamp(dy * 4.5, 0, 295)
        local desired = Vector3.new(0, vy, 0)
        PX.Move.curVel = (PX.Move.curVel or Vector3.zero):Lerp(desired, alpha)
        PX.setRigVelocity(PX.Move.curVel)
        PX.setRigLook(PX.Move.look, r.Position)
        return
    end

    -- Free Fly (WASD + Space / LeftShift)
    if F.Fly and not PX.Move.target then
        PX.ensureZeroBV()
        if UIS then
            local cam = workspace.CurrentCamera
            local dir = Vector3.zero
            if cam then
                if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
                if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
                if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
                if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, 1, 0) end
                local cl = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
                if cl.Magnitude > 0.05 then PX.Move.look = cl.Unit end
            end
            local desired = (dir.Magnitude > 0) and (dir.Unit * spd) or Vector3.zero
            PX.Move.curVel = (PX.Move.curVel or Vector3.zero):Lerp(desired, alpha)
            PX.setRigVelocity(PX.Move.curVel)
            PX.setRigLook(PX.Move.look, r.Position)
        end
        return
    end

    -- [PX-PATCH v6.9] Zero-drift stationary pin (never thrown off-spot by M1/skill lunges)
    if not PX.Move.target then
        if PX.Hold.staticPos and (F.RaidAuto or F.RaidKill or F.Farm or F.FarmSelectedMob or F.BossAuto or F.AutoTikiBoss or F.AutoChristmas or F.AutoVolcano) then
            PX.ensureZeroBV()
            local sp = PX.Hold.staticPos
            local inSub = PX.inSubmergedZone and PX.inSubmergedZone()
            if not inSub then
                local wy = PX.waterSurfaceY()
                if wy and sp.Y < wy + 20 and F.BringMob then
                    sp = Vector3.new(sp.X, wy + 20, sp.Z)
                    PX.Hold.staticPos = sp
                end
            end
            local diff = sp - r.Position
            local dHold = diff.Magnitude
            if dHold <= 24 or (PX.Hold.locked and dHold <= 65) then
                PX.Hold.locked = true
                PX.Move.curVel = Vector3.zero
                PX.setRigVelocity(Vector3.zero)
                local aimLook = Vector3.new(PX.Hold.look.X, -0.45, PX.Hold.look.Z).Unit
                safe(function()
                    r.CFrame = CFrame.new(sp, sp + aimLook)
                    r.AssemblyLinearVelocity = Vector3.zero
                    r.AssemblyAngularVelocity = Vector3.zero
                end)
                PX.setRigLook(PX.Hold.look, sp)
            else
                PX.Hold.locked = false
                local desired = diff.Unit * math.min(spd, dHold * 6.5)
                PX.Move.curVel = (PX.Move.curVel or Vector3.zero):Lerp(desired, alpha)
                PX.setRigVelocity(PX.Move.curVel)
                PX.setRigLook(PX.Hold.look, r.Position)
            end
            return
        end
        local activeHold = (F.Farm or F.FarmSelectedMob or F.BossAuto or F.RaidAuto or F.RaidKill or F.SeaKill or F.AutoTikiBoss or F.AutoChristmas or F.AutoVolcano)
        if activeHold and PX.Hold.part and PX.Hold.part.Parent and PX.isAliveModel(PX.Hold.model) then
            PX.ensureZeroBV()
            local oy = PX.Hold.customY or (F.Height or 12)
            local targetAbove = PX.Hold.part.Position + Vector3.new(0, oy, 0)
            local wy2 = PX.waterSurfaceY()
            if wy2 and targetAbove.Y < wy2 + 20 and F.BringMob then
                targetAbove = Vector3.new(targetAbove.X, wy2 + 20, targetAbove.Z)
            end
            if F.SeaKill and PX.Hold.customY then
                targetAbove = Vector3.new(targetAbove.X, math.max(targetAbove.Y, 34), targetAbove.Z)
            end
            if not PX.Hold.anchor or (targetAbove - PX.Hold.anchor).Magnitude > 55 then
                PX.Hold.anchor = targetAbove
            elseif (targetAbove - PX.Hold.anchor).Magnitude > 5 then
                PX.Hold.anchor = PX.Hold.anchor:Lerp(targetAbove, math.min(dt * 8, 1))
            end
            local diff = PX.Hold.anchor - r.Position
            local dHold = diff.Magnitude
            local desired = (dHold < 0.05) and Vector3.zero or (diff.Unit * math.min(spd, dHold * 6.5))
            PX.Move.curVel = (PX.Move.curVel or Vector3.zero):Lerp(desired, alpha)
            PX.setRigVelocity(PX.Move.curVel)
            PX.setRigLook(PX.Hold.look, r.Position)
        else
            if PX.Hold.part or PX.Hold.staticPos then PX.clearHold() end
            local keepRig = F.Farm or F.FarmSelectedMob or F.BossAuto or F.RaidAuto or F.RaidKill or F.SeaKill or F.AutoTikiBoss or F.AutoChristmas or F.AutoVolcano
            if (PX.flyLV or PX.flyAO or PX.flyBV or PX.flyBG) and not keepRig then PX.releaseFlightRig() end
        end
        return
    end

    -- Follow target refresh (without recreating movers)
    PX.Move.reT = PX.Move.reT + dt
    if PX.Move.reT > 0.25 and PX.Move.follow then
        PX.Move.reT = 0
        local np = safe(PX.Move.follow)
        if np then PX.Move.target = np + Vector3.new(0, PX.Move.yOffset or 0, 0) end
    end

    PX.ensureZeroBV()
    local rp = r.Position

    -- Server rollback detector: adaptively trim speed if server pulls character backward
    if PX.Move.prevFramePos and PX.Move.curVel and PX.Move.curVel.Magnitude > 120 then
        local stepVec = rp - PX.Move.prevFramePos
        if stepVec.Magnitude > 6 and stepVec.Magnitude < 250 and stepVec:Dot(PX.Move.curVel.Unit) < -6 then
            PX.rbPenalty = math.min(55, (PX.rbPenalty or 0) + 18)
            PX.rbPenaltyT = os.clock()
            spd = PX.effectiveFlySpeed(PX.Move.speed or F.FlySpeed)
            PX.Move.curVel = PX.Move.curVel.Unit * spd
        end
    end
    PX.Move.prevFramePos = rp

    local dest = PX.Move.target
    local fullDiff = dest - rp
    local realDist = fullDiff.Magnitude
    local horizVec = Vector3.new(fullDiff.X, 0, fullDiff.Z)
    local horizDist = horizVec.Magnitude

    if horizDist > 2 then PX.Move.look = horizVec.Unit end
    PX.setRigLook(PX.Move.look, rp)

    -- Smooth arrival without CFrame snap
    if realDist <= 2.2 then
        PX.Move.curVel = Vector3.zero
        PX.setRigVelocity(Vector3.zero)
        PX.stopMove()
        return
    end

    -- Continuous cruise-to-landing glide-slope (no abrupt angle switch)
    local climbBoost = (os.clock() < (PX.Move.unstuckUntil or 0)) and 35 or 0
    local vMag = (realDist < 28) and math.clamp(realDist * 7.0, 3, spd) or spd
    local desiredVel
    if dest.Y >= -15 and (horizDist > 36 or climbBoost > 0) then
        local cruiseY = math.max(F.FlyHeight or 120, dest.Y + 18, 95)
        local glideT = math.clamp((horizDist - 36) / 180, 0, 1)
        local aimY = dest.Y + (cruiseY - dest.Y) * glideT + climbBoost
        local aimDiff = Vector3.new(fullDiff.X, aimY - rp.Y, fullDiff.Z)
        desiredVel = (aimDiff.Magnitude > 0.01) and (aimDiff.Unit * vMag) or Vector3.zero
    else
        desiredVel = fullDiff.Unit * vMag
    end
    PX.Move.curVel = (PX.Move.curVel or Vector3.zero):Lerp(desiredVel, alpha)
    PX.setRigVelocity(PX.Move.curVel)

    -- Anti-stuck smooth velocity climb boost (no CFrame teleport snap)
    PX.Move.t = PX.Move.t + dt
    if PX.Move.t > 2.2 then
        local moved = PX.Move.lastPos and (rp - PX.Move.lastPos).Magnitude or 999
        if moved < 2.5 then PX.Move.stuck = PX.Move.stuck + 1 else PX.Move.stuck = 0 end
        PX.Move.lastPos = rp
        PX.Move.t = 0
        if PX.Move.stuck >= 2 then
            if F.AntiStuck then
                PX.Move.stuck = 0
                PX.Move.unstuckUntil = os.clock() + 1.0
                PX.setAction("Anti-stuck: nang cao do")
            else
                PX.blacklistAdd(dest, 8)
                PX.stopMove()
                PX.setAction("Bo qua muc tieu ket")
            end
        end
    end
end

--====================== ESP v2 (ADORNEES IN SG, NO 31-HL LIMIT) ======================
PX.espFolder = PX.mk("Folder", { Name = "PulseX_ESP" }, sg)
PX.espPool   = {} -- [key] = { bb, lbl, dot, hl, adornee, group, pos }
PX.espNext   = { player = 0, mob = 0, boss = 0, chest = 0, fruit = 0, sea = 0, island = 0 }

function PX.dropESP(k)
    local e = PX.espPool[k]
    if not e then return end
    if e.bb then safe(function() e.bb:Destroy() end) end
    if e.hl then safe(function() e.hl:Destroy() end) end
    PX.espPool[k] = nil
end

function PX.clearESP()
    for k in pairs(PX.espPool) do PX.dropESP(k) end
    PX.espNext = { player = 0, mob = 0, boss = 0, chest = 0, fruit = 0, sea = 0, island = 0 }
end

function PX.forceESP()
    PX.espNext = { player = 0, mob = 0, boss = 0, chest = 0, fruit = 0, sea = 0, island = 0 }
end

function PX.setESPEntry(key, group, adornee, color, labelTxt, hlModel, posOverride)
    if not adornee or not adornee.Parent or not PX.espFolder then return end
    local e = PX.espPool[key]
    if not e or e.adornee ~= adornee or not e.bb or not e.bb.Parent then
        PX.dropESP(key)
        local bb = safe(function()
            local b = Instance.new("BillboardGui")
            b.Name = "PXE"
            b.Size = UDim2.new(0, 150, 0, 26)
            b.StudsOffset = Vector3.new(0, 3.2, 0)
            b.AlwaysOnTop = true
            b.MaxDistance = 25000
            b.LightInfluence = 0
            b.Adornee = adornee
            b.Parent = PX.espFolder
            local dot = Instance.new("Frame")
            dot.Size = UDim2.new(0, 7, 0, 7)
            dot.AnchorPoint = Vector2.new(0.5, 0)
            dot.Position = UDim2.new(0.5, 0, 0, 1)
            dot.BackgroundColor3 = color
            dot.BorderSizePixel = 0
            dot.Parent = b
            PX.corner(dot, 4)
            local ds = Instance.new("UIStroke")
            ds.Color = Color3.new(0, 0, 0)
            ds.Thickness = 1
            ds.Parent = dot
            local lbl = Instance.new("TextLabel")
            lbl.BackgroundTransparency = 1
            lbl.Position = UDim2.new(0, 0, 0, 9)
            lbl.Size = UDim2.new(1, 0, 0, 16)
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 11
            lbl.TextColor3 = color
            lbl.TextStrokeColor3 = Color3.new(0, 0, 0)
            lbl.TextStrokeTransparency = 0.12
            lbl.Text = ""
            lbl.Parent = b
            return { bb = b, lbl = lbl, dot = dot }
        end)
        if not bb then return end
        local hl = nil
        if hlModel and hlModel:IsA("Model") and hlModel.Parent then
            hl = safe(function()
                local h = Instance.new("Highlight")
                h.Adornee = hlModel
                h.FillColor = color
                h.FillTransparency = 0.65
                h.OutlineColor = color
                h.OutlineTransparency = 0.1
                h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                h.Parent = PX.espFolder
                return h
            end)
        end
        e = { bb = bb.bb, lbl = bb.lbl, dot = bb.dot, hl = hl, adornee = adornee, group = group, label = labelTxt, pos = posOverride }
        PX.espPool[key] = e
    else
        e.label = labelTxt
        e.pos = posOverride
        e.lbl.TextColor3 = color
        e.dot.BackgroundColor3 = color
        if e.hl then
            e.hl.FillColor = color
            e.hl.OutlineColor = color
        end
    end
end

function PX.syncESPGroup(group, wanted)
    for k, e in pairs(PX.espPool) do
        if e.group == group and not wanted[k] then PX.dropESP(k) end
    end
end

function PX.due(key, iv)
    local now = os.clock()
    if now >= (PX.espNext[key] or 0) then
        PX.espNext[key] = now + iv
        return true
    end
    return false
end

function PX.chestTierInfo(obj)
    local nm = string.lower(tostring(obj and obj.Name or ""))
    if nm:find("3") or nm:find("diamond") then return "Diamond Chest", Color3.fromRGB(0, 238, 255) end
    if nm:find("2") or nm:find("gold") then return "Gold Chest", Color3.fromRGB(255, 206, 56) end
    return "Chest", Color3.fromRGB(215, 224, 240)
end

function PX.tickESP()
    local r = PX.hrp()
    -- Fast 0.25s distance text refresh for all active labels (zero allocations)
    if r and PX.due("dist", 0.25) then
        local rp = r.Position
        for k, e in pairs(PX.espPool) do
            local a = e.adornee
            if not a or not a.Parent then
                PX.dropESP(k)
            else
                local p = e.pos or (a:IsA("BasePart") and a.Position or safe(function() return a:GetPivot().Position end))
                if p then
                    local dist = math.floor((p - rp).Magnitude)
                    e.lbl.Text = F.ESPDist and (e.label .. " [" .. dist .. "m]") or e.label
                end
            end
        end
    end

    if PX.due("player", 0.9) then
        local w = {}
        if F.ESPPlayer and Players then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= plr and p.Character then
                    local h = p.Character:FindFirstChild("HumanoidRootPart")
                    if h then
                        local hp = PX.modelHPPercent(p.Character)
                        local txt = hp and (p.Name .. " (" .. hp .. "%)") or p.Name
                        w[p] = true
                        PX.setESPEntry(p, "player", h, Color3.fromRGB(70, 185, 255), txt, p.Character)
                    end
                end
            end
        end
        PX.syncESPGroup("player", w)
    end

    if PX.due("boss", 0.9) then
        local w = {}
        if F.ESPBoss then
            local folder = PX.enemiesFolder()
            if folder then
                for _, m in ipairs(folder:GetChildren()) do
                    local h = m:FindFirstChild("HumanoidRootPart")
                    if h and PX.isAliveModel(m) and PX.isBossName(m.Name) then
                        local hp = PX.modelHPPercent(m)
                        local txt = hp and ("[BOSS] " .. m.Name .. " " .. hp .. "%") or ("[BOSS] " .. m.Name)
                        w[m] = true
                        PX.setESPEntry(m, "boss", h, Color3.fromRGB(210, 110, 255), txt, m)
                    end
                end
            end
        end
        PX.syncESPGroup("boss", w)
    end

    if PX.due("mob", 0.8) then
        local w = {}
        if F.ESPMob and r then
            local folder = PX.enemiesFolder()
            if folder then
                local list = {}
                for _, m in ipairs(folder:GetChildren()) do
                    local h = m:FindFirstChild("HumanoidRootPart")
                    if h and PX.isAliveModel(m) and not (F.ESPBoss and PX.isBossName(m.Name)) then
                        list[#list + 1] = { m = m, h = h, d = (h.Position - r.Position).Magnitude }
                    end
                end
                table.sort(list, function(a, b) return a.d < b.d end)
                for i = 1, math.min(#list, 25) do
                    local it = list[i]
                    local hp = PX.modelHPPercent(it.m)
                    local txt = hp and (it.m.Name .. " " .. hp .. "%") or it.m.Name
                    w[it.m] = true
                    PX.setESPEntry(it.m, "mob", it.h, Color3.fromRGB(255, 86, 86), txt, nil)
                end
            end
        end
        PX.syncESPGroup("mob", w)
    end

    if PX.due("chest", 0.7) then
        local w = {}
        if F.ESPChest then
            local chests = PX.findChests()
            for i = 1, math.min(#chests, 45) do
                local c = chests[i]
                local tier, col = PX.chestTierInfo(c.obj)
                w[c.part] = true
                PX.setESPEntry(c.part, "chest", c.part, col, tier, nil, c.pos)
            end
        end
        PX.syncESPGroup("chest", w)
    end

    if PX.due("fruit", 1.2) then
        local w = {}
        if F.ESPFruit then
            for _, f in ipairs(PX.findFruits()) do
                w[f.part] = true
                PX.setESPEntry(f.part, "fruit", f.part, Color3.fromRGB(95, 255, 130), "[FRUIT] " .. f.name, nil, f.pos)
            end
        end
        PX.syncESPGroup("fruit", w)
    end

    if PX.due("sea", 0.9) then
        local w = {}
        if F.ESPSea then
            for _, folder in ipairs({ workspace:FindFirstChild("SeaBeasts"), PX.enemiesFolder(), workspace }) do
                if folder then
                    for _, m in ipairs(folder:GetChildren()) do
                        if m:IsA("Model") and PX.isSeaName(m.Name) and PX.isAliveModel(m) then
                            local p = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
                            if p then
                                local hp = PX.modelHPPercent(m)
                                local txt = hp and ("[SEA] " .. m.Name .. " " .. hp .. "%") or ("[SEA] " .. m.Name)
                                w[m] = true
                                PX.setESPEntry(m, "sea", p, Color3.fromRGB(255, 168, 52), txt, nil)
                            end
                        end
                    end
                end
            end
        end
        PX.syncESPGroup("sea", w)
    end

    if PX.due("island", 2.0) then
        local w = {}
        if F.ESPIsland then
            for _, sp in ipairs({
                { "mirage", "Mirage Island", Color3.fromRGB(0, 238, 255) },
                { "kitsune", "Kitsune Island", Color3.fromRGB(255, 140, 230) },
                { "prehistoric", "Prehistoric Island", Color3.fromRGB(255, 120, 60) },
                { "frozen", "Frozen Dimension", Color3.fromRGB(150, 220, 255) },
            }) do
                local pos, inst = PX.findSpecialIsland(sp[1])
                if pos and inst then
                    w[inst] = true
                    PX.setESPEntry(inst, "island", inst, sp[3], sp[2], nil, pos)
                end
            end
        end
        PX.syncESPGroup("island", w)
    end
end

--====================== LIGHTING / NOFOG / LOWCPU / FPS BOOST ======================
PX.oldLight = nil
PX.oldFog   = nil

function PX.setFullbright(on)
    if not Lighting then return end
    if on then
        if not PX.oldLight then
            PX.oldLight = {
                Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime,
                Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, FogEnd = Lighting.FogEnd,
            }
        end
        safe(function()
            Lighting.Brightness = 3
            Lighting.ClockTime = 12
            Lighting.Ambient = Color3.fromRGB(175, 175, 175)
            Lighting.OutdoorAmbient = Color3.fromRGB(175, 175, 175)
            Lighting.FogEnd = 100000
        end)
    elseif PX.oldLight then
        safe(function()
            Lighting.Brightness = PX.oldLight.Brightness
            Lighting.ClockTime = PX.oldLight.ClockTime
            Lighting.Ambient = PX.oldLight.Ambient
            Lighting.OutdoorAmbient = PX.oldLight.OutdoorAmbient
            Lighting.FogEnd = PX.oldLight.FogEnd
        end)
        PX.oldLight = nil
    end
end

function PX.setNoFog(on)
    if not Lighting then return end
    if on then
        if not PX.oldFog then
            PX.oldFog = { FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart }
        end
        safe(function()
            Lighting.FogEnd = 1e6
            Lighting.FogStart = 1e6
            for _, v in ipairs(Lighting:GetChildren()) do
                if v:IsA("Atmosphere") then v.Density = 0; v.Haze = 0 end
            end
        end)
    elseif PX.oldFog then
        safe(function()
            Lighting.FogEnd = PX.oldFog.FogEnd
            Lighting.FogStart = PX.oldFog.FogStart
        end)
        PX.oldFog = nil
    end
end

PX.lcSaved = nil
function PX.setLowCPU(on)
    if not Lighting then return end
    if on then
        if PX.lcSaved then return end
        PX.lcSaved = {
            shadows = safe(function() return Lighting.GlobalShadows end),
            fog     = safe(function() return Lighting.FogEnd end),
            envD    = safe(function() return Lighting.EnvironmentDiffuseScale end),
            envS    = safe(function() return Lighting.EnvironmentSpecularScale end),
        }
        safe(function() Lighting.GlobalShadows = false end)
        safe(function() Lighting.FogEnd = 100000 end)
        safe(function() Lighting.EnvironmentDiffuseScale = 0 end)
        safe(function() Lighting.EnvironmentSpecularScale = 0 end)
        safe(function()
            local st = settings()
            if st and st.Rendering then st.Rendering.QualityLevel = Enum.QualityLevel.Level01 end
        end)
    elseif PX.lcSaved then
        safe(function() Lighting.GlobalShadows = PX.lcSaved.shadows end)
        safe(function() Lighting.FogEnd = PX.lcSaved.fog or 100000 end)
        safe(function() Lighting.EnvironmentDiffuseScale = PX.lcSaved.envD or 0 end)
        safe(function() Lighting.EnvironmentSpecularScale = PX.lcSaved.envS or 0 end)
        safe(function()
            local st = settings()
            if st and st.Rendering then st.Rendering.QualityLevel = Enum.QualityLevel.Level06 end
        end)
        PX.lcSaved = nil
    end
end

function PX.fpsBoost()
    safe(function()
        local t = workspace:FindFirstChildOfClass("Terrain")
        if t then
            t.WaterWaveSize = 0
            t.WaterWaveSpeed = 0
            t.WaterReflectance = 0
            t.WaterTransparency = 0
        end
        for _, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
                v.Enabled = false
            elseif v:IsA("Decal") or v:IsA("Texture") then
                v.Transparency = 1
            elseif v:IsA("Explosion") then
                v.BlastPressure = 0
                v.BlastRadius = 0
            end
        end
        if Lighting then
            Lighting.GlobalShadows = false
            for _, e in ipairs(Lighting:GetChildren()) do
                if e:IsA("BlurEffect") or e:IsA("SunRaysEffect") or e:IsA("ColorCorrectionEffect") or e:IsA("BloomEffect") or e:IsA("DepthOfFieldEffect") then
                    e.Enabled = false
                end
            end
        end
    end)
    PX.toast(F.Lang == "en" and "FPS Boost applied!" or "Da toi uu FPS (xoa hieu ung)!", "ok")
end

--====================== REMOTES & SEA DETECTION ======================
function PX.commF()
    if not RServ then return nil end
    local remotes = RServ:FindFirstChild("Remotes")
    return remotes and remotes:FindFirstChild("CommF_") or nil
end
function PX.invoke(...)
    local f = PX.commF()
    if not f then return nil end
    local args = { ... }
    return safe(function() return f:InvokeServer(table.unpack(args)) end)
end
function PX.invokeMulti(...)
    local f = PX.commF()
    if not f then return false end
    local args = { ... }
    return pcall(function() return f:InvokeServer(table.unpack(args)) end)
end

function PX.getSea()
    local pid = game.PlaceId
    if pid == 2753915549 or pid == 85211729168715 then return 1 end
    if pid == 4442272183 or pid == 79091703265657 then return 2 end
    if pid == 7449423635 or pid == 100117331123089 then return 3 end
    local map = workspace:FindFirstChild("Map")
    if map then
        if map:FindFirstChild("TikiOutpost") or map:FindFirstChild("Turtle") or map:FindFirstChild("CakeLoaf") then return 3 end
        if map:FindFirstChild("Dressrosa") or map:FindFirstChild("GreenZone") or map:FindFirstChild("Cursed Ship")
            or map:FindFirstChild("IceCastle") or map:FindFirstChild("Ice Castle") or map:FindFirstChild("Graveyard")
            or map:FindFirstChild("Dark Arena") or map:FindFirstChild("Forgotten Island") then return 2 end
    end
    return 1
end

--====================== QUEST TABLES (SEA 1 / SEA 2 / SEA 3 / SUBMERGED) ======================
-- [PX-PATCH v7.1] Every quest entry includes exact Quest Giver NPC name (q[5])
PX.QUEST_MARINE_S1 = { 1, "Trainee", "MarineQuest", 1, "Marine Leader" }

PX.QUESTS_S1 = {
    { 1,   "Bandit",             "BanditQuest1",      1, "Bandit Quest Giver" },
    { 10,  "Monkey",             "JungleQuest",       1, "Adventurer" },
    { 15,  "Gorilla",            "JungleQuest",       2, "Adventurer" },
    { 30,  "Pirate",             "BuggyQuest1",       1, "Pirate Adventurer" },
    { 40,  "Brute",              "BuggyQuest1",       2, "Pirate Adventurer" },
    { 60,  "Desert Bandit",      "DesertQuest",       1, "Desert Adventurer" },
    { 75,  "Desert Officer",     "DesertQuest",       2, "Desert Adventurer" },
    { 90,  "Snow Bandit",        "SnowQuest",         1, "Villager" },
    { 100, "Snowman",            "SnowQuest",         2, "Villager" },
    { 120, "Chief Petty Officer","MarineQuest2",      1, "Marine" },
    { 150, "Sky Bandit",         "SkyQuest",          1, "Sky Adventurer" },
    { 175, "Dark Master",        "SkyQuest",          2, "Sky Adventurer" },
    { 190, "Prisoner",           "PrisonerQuest",     1, "Jail Keeper" },
    { 210, "Dangerous Prisoner", "PrisonerQuest",     2, "Jail Keeper" },
    { 250, "Toga Warrior",       "ColosseumQuest",    1, "Colosseum Quest Giver" },
    { 275, "Gladiator",          "ColosseumQuest",    2, "Colosseum Quest Giver" },
    { 300, "Military Soldier",   "MagmaQuest",        1, "The Mayor" },
    { 325, "Military Spy",       "MagmaQuest",        2, "The Mayor" },
    { 375, "Fishman Warrior",    "FishmanQuest",      1, "King Neptune" },
    { 400, "Fishman Commando",   "FishmanQuest",      2, "King Neptune" },
    { 450, "God's Guard",        "SkyExp1Quest",      1, "Mole" },
    { 475, "Shanda",             "SkyExp1Quest",      2, "Mole" },
    { 525, "Royal Squad",        "SkyExp2Quest",      1, "Sky Quest Giver 2" },
    { 550, "Royal Soldier",      "SkyExp2Quest",      2, "Sky Quest Giver 2" },
    { 625, "Galley Pirate",      "FountainQuest",     1, "Freebooter Quest Giver" },
    { 650, "Galley Captain",     "FountainQuest",     2, "Freebooter Quest Giver" },
}

PX.QUESTS_S2 = {
    { 700,  "Raider",                "Area1Quest",        1, "Area 1 Quest Giver" },
    { 725,  "Mercenary",             "Area1Quest",        2, "Area 1 Quest Giver" },
    { 775,  "Swan Pirate",           "Area2Quest",        1, "Area 2 Quest Giver" },
    { 800,  "Factory Staff",         "Area2Quest",        2, "Area 2 Quest Giver" },
    { 875,  "Marine Lieutenant",     "MarineQuest3",      1, "Marine Quest Giver" },
    { 900,  "Marine Captain",        "MarineQuest3",      2, "Marine Quest Giver" },
    { 950,  "Zombie",                "ZombieQuest",       1, "Graveyard Quest Giver" },
    { 975,  "Vampire",               "ZombieQuest",       2, "Graveyard Quest Giver" },
    { 1000, "Snow Trooper",          "SnowMountainQuest", 1, "Snow Mountain Quest Giver" },
    { 1050, "Winter Warrior",        "SnowMountainQuest", 2, "Snow Mountain Quest Giver" },
    { 1100, "Lab Subordinate",       "IceSideQuest",      1, "Ice-Fire Quest Giver 1" },
    { 1125, "Horned Warrior",        "IceSideQuest",      2, "Ice-Fire Quest Giver 1" },
    { 1175, "Magma Ninja",           "FireSideQuest",     1, "Ice-Fire Quest Giver 2" },
    { 1200, "Lava Pirate",           "FireSideQuest",     2, "Ice-Fire Quest Giver 2" },
    { 1250, "Ship Deckhand",         "ShipQuest1",        1, "Rear Crew Quest Giver" },
    { 1275, "Ship Engineer",         "ShipQuest1",        2, "Rear Crew Quest Giver" },
    { 1300, "Ship Steward",          "ShipQuest2",        1, "Front Crew Quest Giver" },
    { 1325, "Ship Officer",          "ShipQuest2",        2, "Front Crew Quest Giver" },
    { 1350, "Arctic Warrior",        "FrostQuest",        1, "Frost Quest Giver" },
    { 1375, "Snow Lurker",           "FrostQuest",        2, "Frost Quest Giver" },
    { 1425, "Sea Soldier",           "ForgottenQuest",    1, "Forgotten Quest Giver" },
    { 1450, "Water Fighter",         "ForgottenQuest",    2, "Forgotten Quest Giver" },
}

PX.QUESTS_S3 = {
    { 1500, "Pirate Millionaire",    "PiratePortQuest",     1, "Pirate Port Quest Giver" },
    { 1525, "Pistol Billionaire",    "PiratePortQuest",     2, "Pirate Port Quest Giver" },
    { 1575, "Dragon Crew Warrior",   "AmazonQuest",         1, "Dragon Crew Quest Giver" },
    { 1600, "Dragon Crew Archer",    "AmazonQuest",         2, "Dragon Crew Quest Giver" },
    { 1625, "Female Islander",       "AmazonQuest2",        1, "Hydra Town Quest Giver" },
    { 1650, "Giant Islander",        "AmazonQuest2",        2, "Hydra Town Quest Giver" },
    { 1700, "Marine Commodore",      "MarineTreeIsland",    1, "Marine Tree Quest Giver" },
    { 1725, "Marine Rear Admiral",   "MarineTreeIsland",    2, "Marine Tree Quest Giver" },
    { 1775, "Fishman Raider",        "DeepForestIsland3",   1, "Turtle Adventure Quest Giver" },
    { 1800, "Fishman Captain",       "DeepForestIsland3",   2, "Turtle Adventure Quest Giver" },
    { 1825, "Forest Pirate",         "DeepForestIsland",    1, "Deep Forest Quest Giver" },
    { 1850, "Mythological Pirate",   "DeepForestIsland",    2, "Deep Forest Quest Giver" },
    { 1900, "Jungle Pirate",         "DeepForestIsland2",   1, "Deep Forest Area 2 Quest Giver" },
    { 1925, "Musketeer Pirate",      "DeepForestIsland2",   2, "Deep Forest Area 2 Quest Giver" },
    { 1975, "Reborn Skeleton",       "HauntedQuest1",       1, "Haunted Castle Quest Giver 1" },
    { 2000, "Living Zombie",         "HauntedQuest1",       2, "Haunted Castle Quest Giver 1" },
    { 2025, "Demonic Soul",          "HauntedQuest2",       1, "Haunted Castle Quest Giver 2" },
    { 2050, "Posessed Mummy",        "HauntedQuest2",       2, "Haunted Castle Quest Giver 2" },
    { 2075, "Peanut Scout",          "NutsIslandQuest",     1, "Peanut Quest Giver" },
    { 2100, "Peanut President",      "NutsIslandQuest",     2, "Peanut Quest Giver" },
    { 2125, "Ice Cream Chef",        "IceCreamIslandQuest", 1, "Ice Cream Quest Giver" },
    { 2150, "Ice Cream Commander",   "IceCreamIslandQuest", 2, "Ice Cream Quest Giver" },
    { 2200, "Cookie Crafter",        "CakeQuest1",          1, "Cake Quest Giver 1" },
    { 2225, "Cake Guard",            "CakeQuest1",          2, "Cake Quest Giver 1" },
    { 2250, "Baking Staff",          "CakeQuest2",          1, "Cake Quest Giver 2" },
    { 2275, "Head Baker",            "CakeQuest2",          2, "Cake Quest Giver 2" },
    { 2300, "Cocoa Warrior",         "ChocQuest1",          1, "Chocolate Quest Giver 1" },
    { 2325, "Chocolate Bar Battler", "ChocQuest1",          2, "Chocolate Quest Giver 1" },
    { 2350, "Sweet Thief",           "ChocQuest2",          1, "Chocolate Quest Giver 2" },
    { 2375, "Candy Rebel",           "ChocQuest2",          2, "Chocolate Quest Giver 2" },
    { 2400, "Candy Pirate",          "CandyQuest1",         1, "Candy Quest Giver" },
    { 2425, "Snow Demon",            "CandyQuest1",         2, "Candy Quest Giver" },
    { 2450, "Isle Outlaw",           "TikiQuest1",          1, "Tiki Quest Giver 1" },
    { 2475, "Island Boy",            "TikiQuest1",          2, "Tiki Quest Giver 1" },
    { 2500, "Sun-kissed Warrior",    "TikiQuest2",          1, "Tiki Quest Giver 2" },
    { 2525, "Isle Champion",         "TikiQuest2",          2, "Tiki Quest Giver 2" },
    { 2550, "Serpent Hunter",        "TikiQuest3",          1, "Tiki Quest Giver 3" },
    { 2575, "Skull Slayer",          "TikiQuest3",          2, "Tiki Quest Giver 3" },
    { 2600, "Reef Bandit",           "SubmergedQuest1",     1, "Submerged Quest Giver 1" },
    { 2625, "Coral Pirate",          "SubmergedQuest1",     2, "Submerged Quest Giver 1" },
    { 2650, "Sea Chanter",           "SubmergedQuest2",     1, "Submerged Quest Giver 2" },
    { 2675, "Ocean Prophet",         "SubmergedQuest2",     2, "Submerged Quest Giver 2" },
    { 2700, "High Disciple",         "SubmergedQuest3",     1, "Submerged Quest Giver 3" },
    { 2725, "Grand Devotee",         "SubmergedQuest3",     2, "Submerged Quest Giver 3" },
}

PX.BONE_MOBS = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
PX.CAKE_MOBS = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }

-- [PX-PATCH v7.1] Exact Quest Giver NPC coordinates per quest key (Sea 1 / Sea 2 / Sea 3)
PX.QUEST_NPC_POS = {
    -- Sea 1
    BanditQuest1   = Vector3.new(1059.4, 16.4, 1550.4),
    MarineQuest    = Vector3.new(-2708.2, 24.5, 2104.2),
    JungleQuest    = Vector3.new(-1598.1, 36.8, 153.4),
    BuggyQuest1    = Vector3.new(-1141.1, 4.8, 3831.5),
    DesertQuest    = Vector3.new(894.5, 6.4, 4392.4),
    SnowQuest      = Vector3.new(1389.7, 87.3, -1298.9),
    MarineQuest2   = Vector3.new(-5039.6, 28.6, 4324.7),
    SkyQuest       = Vector3.new(-4839.5, 717.7, -2619.4),
    PrisonerQuest  = Vector3.new(5308.9, 1.7, 475.1),
    ColosseumQuest = Vector3.new(-1580.0, 7.4, -2986.5),
    MagmaQuest     = Vector3.new(-5313.4, 12.3, 8515.3),
    FishmanQuest   = Vector3.new(61122.7, 18.5, 1569.4),
    SkyExp1Quest   = Vector3.new(-4721.9, 845.3, -1953.8),
    SkyExp2Quest   = Vector3.new(-7859.1, 5545.5, -381.5),
    FountainQuest  = Vector3.new(5259.8, 38.5, 4050.0),
    -- Sea 2
    Area1Quest        = Vector3.new(-429.5, 73.0, 1836.2),
    Area2Quest        = Vector3.new(638.4, 73.1, 918.2),
    MarineQuest3      = Vector3.new(-2440.8, 73.0, -3216.5),
    ZombieQuest       = Vector3.new(-5497.1, 48.5, -795.2),
    SnowMountainQuest = Vector3.new(609.9, 401.5, -5372.3),
    IceSideQuest      = Vector3.new(-6064.1, 16.0, -4902.8),
    FireSideQuest     = Vector3.new(-5428.0, 16.0, -5299.4),
    ShipQuest1        = Vector3.new(1037.8, 125.1, 32911.6),
    ShipQuest2        = Vector3.new(968.8, 125.1, 33244.1),
    FrostQuest        = Vector3.new(5667.7, 28.5, -6486.1),
    ForgottenQuest    = Vector3.new(-3054.4, 238.9, -10142.8),
    -- Sea 3
    PiratePortQuest     = Vector3.new(-290.1, 43.8, 5581.6),
    AmazonQuest         = Vector3.new(5832.8, 51.6, -1101.5),
    AmazonQuest2        = Vector3.new(5448.9, 601.5, 751.1),
    MarineTreeIsland    = Vector3.new(2179.9, 28.7, -6740.1),
    DeepForestIsland3   = Vector3.new(-10581.7, 332.3, -8761.2),
    DeepForestIsland    = Vector3.new(-13234.0, 332.5, -7626.5),
    DeepForestIsland2   = Vector3.new(-12680.4, 389.9, -9902.0),
    HauntedQuest1       = Vector3.new(-9479.2, 142.1, 5566.1),
    HauntedQuest2       = Vector3.new(-9516.9, 172.1, 6078.5),
    NutsIslandQuest     = Vector3.new(-2104.4, 38.1, -10194.2),
    IceCreamIslandQuest = Vector3.new(-820.6, 65.8, -10965.8),
    CakeQuest1          = Vector3.new(-2021.3, 37.8, -12028.7),
    CakeQuest2          = Vector3.new(-1927.9, 37.8, -12842.5),
    ChocQuest1          = Vector3.new(233.2, 29.9, -12201.2),
    ChocQuest2          = Vector3.new(150.3, 30.7, -12774.5),
    CandyQuest1         = Vector3.new(-1150.0, 20.4, -14446.3),
    TikiQuest1          = Vector3.new(-16547.7, 61.1, -173.4),
    TikiQuest2          = Vector3.new(-16539.1, 55.7, 1051.6),
    TikiQuest3          = Vector3.new(-16665.2, 105.4, 1579.7),
    -- SubmergedQuest1/2/3 omitted intentionally so resolveQuestNPCPos uses live NPC or underwater spawn
}

-- [PX-PATCH v7.1] Exact mob-cluster camp coordinates for fast landing before EnemySpawns streams
PX.MOB_CAMP_POS = {
    -- Sea 1
    ["Bandit"]              = Vector3.new(1145, 17, 1634),
    ["Trainee"]             = Vector3.new(-2709, 25, 2104),
    ["Monkey"]              = Vector3.new(-1619, 21, 142),
    ["Gorilla"]             = Vector3.new(-1239, 7, -488),
    ["Pirate"]              = Vector3.new(-1115, 14, 3938),
    ["Brute"]               = Vector3.new(-1145, 15, 4350),
    ["Desert Bandit"]       = Vector3.new(932, 7, 4484),
    ["Desert Officer"]      = Vector3.new(1572, 11, 4373),
    ["Snow Bandit"]         = Vector3.new(1289, 106, -1442),
    ["Snowman"]             = Vector3.new(1289, 106, -1442),
    ["Chief Petty Officer"] = Vector3.new(-4855, 23, 4308),
    ["Sky Bandit"]          = Vector3.new(-4981, 278, -2830),
    ["Dark Master"]         = Vector3.new(-5250, 388, -2272),
    ["Prisoner"]            = Vector3.new(5411, 96, 690),
    ["Dangerous Prisoner"]  = Vector3.new(5411, 96, 690),
    ["Toga Warrior"]        = Vector3.new(-1770, 8, -2745),
    ["Gladiator"]           = Vector3.new(-1274, 58, -3245),
    ["Military Soldier"]    = Vector3.new(-5363, 41, 8548),
    ["Military Spy"]        = Vector3.new(-5787, 120, 8762),
    ["Fishman Warrior"]     = Vector3.new(60859, 19, 1501),
    ["Fishman Commando"]    = Vector3.new(61891, 19, 1470),
    ["God's Guard"]         = Vector3.new(-4698, 845, -1912),
    ["Shanda"]              = Vector3.new(-7685, 5567, -502),
    ["Royal Squad"]         = Vector3.new(-7654, 5637, -1407),
    ["Royal Soldier"]       = Vector3.new(-7828, 5607, -1744),
    ["Galley Pirate"]       = Vector3.new(5589, 45, 3996),
    ["Galley Captain"]      = Vector3.new(5677, 92, 4966),
    -- Sea 2
    ["Raider"]              = Vector3.new(-746, 39, 2390),
    ["Mercenary"]           = Vector3.new(-972, 73, 1419),
    ["Swan Pirate"]         = Vector3.new(1057, 138, 1242),
    ["Factory Staff"]       = Vector3.new(295, 73, -55),
    ["Marine Lieutenant"]   = Vector3.new(-2806, 73, -3038),
    ["Marine Captain"]      = Vector3.new(-1868, 73, -3321),
    ["Zombie"]              = Vector3.new(-5634, 126, -697),
    ["Vampire"]             = Vector3.new(-6033, 7, -1317),
    ["Snow Trooper"]        = Vector3.new(535, 402, -5329),
    ["Winter Warrior"]      = Vector3.new(1223, 454, -5170),
    ["Lab Subordinate"]     = Vector3.new(-5769, 41, -4468),
    ["Horned Warrior"]      = Vector3.new(-6400, 25, -5818),
    ["Magma Ninja"]         = Vector3.new(-5461, 51, -5885),
    ["Lava Pirate"]         = Vector3.new(-5169, 34, -4669),
    ["Ship Deckhand"]       = Vector3.new(1185, 126, 32979),
    ["Ship Engineer"]       = Vector3.new(916, 44, 32970),
    ["Ship Steward"]        = Vector3.new(919, 129, 33436),
    ["Ship Officer"]        = Vector3.new(916, 181, 33335),
    ["Arctic Warrior"]      = Vector3.new(5995, 57, -6183),
    ["Snow Lurker"]         = Vector3.new(5518, 61, -6828),
    ["Sea Soldier"]         = Vector3.new(-3028, 65, -9775),
    ["Water Fighter"]       = Vector3.new(-3262, 299, -10552),
    -- Sea 3
    ["Pirate Millionaire"]    = Vector3.new(-245, 47, 5584),
    ["Pistol Billionaire"]    = Vector3.new(-187, 86, 6013),
    ["Dragon Crew Warrior"]   = Vector3.new(6341, 56, -1249),
    ["Dragon Crew Archer"]    = Vector3.new(6625, 378, 244),
    ["Female Islander"]       = Vector3.new(4685, 735, 815),
    ["Giant Islander"]        = Vector3.new(4530, 656, -131),
    ["Marine Commodore"]      = Vector3.new(2401, 123, -7589),
    ["Marine Rear Admiral"]   = Vector3.new(3588, 229, -7085),
    ["Fishman Raider"]        = Vector3.new(-10407, 332, -8368),
    ["Fishman Captain"]       = Vector3.new(-10994, 352, -9002),
    ["Forest Pirate"]         = Vector3.new(-13479, 332, -7625),
    ["Mythological Pirate"]   = Vector3.new(-13545, 470, -6917),
    ["Jungle Pirate"]         = Vector3.new(-12256, 332, -10485),
    ["Musketeer Pirate"]      = Vector3.new(-13282, 496, -9565),
    ["Reborn Skeleton"]       = Vector3.new(-8763, 166, 6159),
    ["Living Zombie"]         = Vector3.new(-10144, 139, 5838),
    ["Demonic Soul"]          = Vector3.new(-9505, 172, 6158),
    ["Posessed Mummy"]        = Vector3.new(-9582, 6, 6205),
    ["Peanut Scout"]          = Vector3.new(-2143, 48, -10029),
    ["Peanut President"]      = Vector3.new(-1859, 38, -10422),
    ["Ice Cream Chef"]        = Vector3.new(-872, 66, -10919),
    ["Ice Cream Commander"]   = Vector3.new(-558, 112, -11290),
    ["Cookie Crafter"]        = Vector3.new(-2374, 38, -12125),
    ["Cake Guard"]            = Vector3.new(-1598, 44, -12244),
    ["Baking Staff"]          = Vector3.new(-1887, 78, -12998),
    ["Head Baker"]            = Vector3.new(-2216, 83, -12869),
    ["Cocoa Warrior"]         = Vector3.new(23, 81, -12295),
    ["Chocolate Bar Battler"] = Vector3.new(647, 42, -12401),
    ["Sweet Thief"]           = Vector3.new(116, 36, -12478),
    ["Candy Rebel"]           = Vector3.new(47, 61, -12889),
    ["Candy Pirate"]          = Vector3.new(-1310, 26, -14562),
    ["Snow Demon"]            = Vector3.new(-880, 71, -14538),
    ["Isle Outlaw"]           = Vector3.new(-16442, 116, -264),
    ["Island Boy"]            = Vector3.new(-16901, 84, -192),
    ["Sun-kissed Warrior"]    = Vector3.new(-16347, 64, 984),
    ["Isle Champion"]         = Vector3.new(-16641, 235, 1031),
    ["Serpent Hunter"]        = Vector3.new(-16521, 106, 1488),
    ["Skull Slayer"]          = Vector3.new(-16855, 122, 1478),
}

-- [PX-PATCH v7.1] Corrected fallback area coordinates per Quest (synced with exact NPC positions)
PX.QUEST_AREA = {
    -- Sea 1
    BanditQuest1   = Vector3.new(1059, 16, 1550),
    MarineQuest    = Vector3.new(-2708, 25, 2104),
    JungleQuest    = Vector3.new(-1598, 37, 153),
    BuggyQuest1    = Vector3.new(-1141, 5, 3832),
    DesertQuest    = Vector3.new(895, 6, 4392),
    SnowQuest      = Vector3.new(1390, 87, -1299),
    MarineQuest2   = Vector3.new(-5040, 29, 4325),
    SkyQuest       = Vector3.new(-4840, 718, -2619),
    PrisonerQuest  = Vector3.new(5309, 2, 475),
    ColosseumQuest = Vector3.new(-1580, 7, -2987),
    MagmaQuest     = Vector3.new(-5313, 12, 8515),
    FishmanQuest   = Vector3.new(61123, 19, 1569),
    SkyExp1Quest   = Vector3.new(-4722, 845, -1954),
    SkyExp2Quest   = Vector3.new(-7859, 5546, -382),
    FountainQuest  = Vector3.new(5260, 39, 4050),
    -- Sea 2
    Area1Quest        = Vector3.new(-430, 73, 1836),
    Area2Quest        = Vector3.new(638, 73, 918),
    MarineQuest3      = Vector3.new(-2441, 73, -3217),
    ZombieQuest       = Vector3.new(-5497, 49, -795),
    SnowMountainQuest = Vector3.new(610, 402, -5372),
    IceSideQuest      = Vector3.new(-6064, 16, -4903),
    FireSideQuest     = Vector3.new(-5428, 16, -5299),
    ShipQuest1        = Vector3.new(1038, 125, 32912),
    ShipQuest2        = Vector3.new(969, 125, 33244),
    FrostQuest        = Vector3.new(5668, 29, -6486),
    ForgottenQuest    = Vector3.new(-3054, 239, -10143),
    -- Sea 3
    PiratePortQuest     = Vector3.new(-290, 44, 5582),
    AmazonQuest         = Vector3.new(5833, 52, -1102),
    AmazonQuest2        = Vector3.new(5449, 602, 751),
    MarineTreeIsland    = Vector3.new(2180, 29, -6740),
    DeepForestIsland    = Vector3.new(-13234, 333, -7627),
    DeepForestIsland2   = Vector3.new(-12680, 390, -9902),
    DeepForestIsland3   = Vector3.new(-10582, 332, -8761),
    HauntedQuest1       = Vector3.new(-9479, 142, 5566),
    HauntedQuest2       = Vector3.new(-9517, 172, 6079),
    NutsIslandQuest     = Vector3.new(-2104, 38, -10194),
    IceCreamIslandQuest = Vector3.new(-821, 66, -10966),
    CakeQuest1          = Vector3.new(-2021, 38, -12029),
    CakeQuest2          = Vector3.new(-1928, 38, -12843),
    ChocQuest1          = Vector3.new(233, 30, -12201),
    ChocQuest2          = Vector3.new(150, 31, -12775),
    CandyQuest1         = Vector3.new(-1150, 20, -14446),
    TikiQuest1          = Vector3.new(-16548, 61, -173),
    TikiQuest2          = Vector3.new(-16539, 56, 1052),
    TikiQuest3          = Vector3.new(-16665, 105, 1580),
    -- (v6.3n) Submerged: KHONG co toa do mat nuoc. NPC va bai quai deu duoi nuoc nen
    -- resolveQuestNPCPos se tra ve spawn point cua quai (de lot xuong dao), khong phai dock tau ngam.
}
PX.subTryAt, PX.subSkipT, PX.subTries = 0, 0, 0
PX.questFailName, PX.questFailT, PX.questFailCnt = nil, 0, 0
PX.npcPosCache, PX.npcPosCacheSea = {}, nil
PX.campCache, PX.campCacheSea = {}, nil
PX.abandonTick, PX.remoteQuestTryT, PX.questDoneSince, PX.lastFarmWant = 0, 0, nil, nil

function PX.questTableForSea()
    local s = PX.getSea()
    if s == 1 then return PX.QUESTS_S1 end
    if s == 2 then return PX.QUESTS_S2 end
    return PX.QUESTS_S3
end

function PX.bestSpawnMobForLevel(lvl)
    if (lvl or 0) < 2750 then return nil end
    local wo = workspace:FindFirstChild("_WorldOrigin")
    local es = wo and wo:FindFirstChild("EnemySpawns")
    local bestName, bestLv = "Skull Slayer", 2575
    if es then
        for _, s in ipairs(es:GetChildren()) do
            if s:IsA("BasePart") then
                local mob, lvStr = s.Name:match("^(.-)%s*%[[Ll][Vv]%.?%s*(%d+)%]")
                if not mob then mob, lvStr = s.Name:match("^(.-)%s*%[.-(%d+)%]") end
                local lvNum = tonumber(lvStr)
                if mob and lvNum and lvNum > bestLv and lvNum <= lvl and not PX.isBossName(mob)
                    and not (PX.questIsSubmerged and PX.questIsSubmerged(mob)) then
                    bestLv = lvNum
                    bestName = mob:gsub("%s+$", "")
                end
            end
        end
    end
    return bestName
end

function PX.currentQuest()
    local ov = tostring(F.QuestOverride or "")
    if ov ~= "" then
        local qn, num, mob = ov:match("^%s*([^,]+)%s*,%s*(%d+)%s*,?%s*(.-)%s*$")
        if qn and num then
            return { 0, (mob ~= "" and mob) or F.MobName or "", qn, tonumber(num) }
        end
    end
    local sea = PX.getSea()
    local lvl = safe(function() return plr.Data.Level.Value end) or 0
    -- [PX-PATCH v7.1] Sea 1 Marines starter quest (Lv 1-9)
    if sea == 1 and lvl < 10 then
        local teamName = safe(function() return plr and plr.Team and plr.Team.Name end)
        if teamName == "Marines" and PX.QUEST_MARINE_S1 then
            return PX.QUEST_MARINE_S1
        end
    end
    local tbl = PX.questTableForSea()
    local pick = tbl[1]
    for _, q in ipairs(tbl) do
        if lvl >= q[1] then pick = q end
    end
    return pick
end

-- [PX-PATCH v7.1] Next quest threshold level for live status display
function PX.nextQuestLevel()
    local sea = PX.getSea()
    local lvl = safe(function() return plr.Data.Level.Value end) or 0
    local tbl = PX.questTableForSea()
    for _, q in ipairs(tbl) do
        if q[1] > lvl then return q[1] end
    end
    if sea == 1 and lvl >= 700 then return 700 end
    if sea == 2 and lvl >= 1500 then return 1500 end
    return nil
end

function PX.questMobFromUI()
    local ok, txt = pcall(function()
        local q = plr.PlayerGui.Main.Quest
        if not q.Visible then return nil end
        return q.Container.QuestTitle.Title.Text
    end)
    if not ok or type(txt) ~= "string" then return nil end
    txt = txt:gsub("<[^>]+>", "")
    local mob = txt:match("[Dd]efeat%s+%d+%s+(.-)%s*[%(%[]")
        or txt:match("Đánh bại%s+%d+%s+(.-)%s*[%(%[]")
        or txt:match("đánh bại%s+%d+%s+(.-)%s*[%(%[]")
        or txt:match("Tiêu diệt%s+%d+%s+(.-)%s*[%(%[]")
        or txt:match("tiêu diệt%s+%d+%s+(.-)%s*[%(%[]")
        or txt:match("%d+%s+(.-)%s*[%(%[]")
        or txt:match("[Dd]efeat%s+%d+%s+(.+)")
        or txt:match("Đánh bại%s+%d+%s+(.+)")
    if not mob then return nil end
    return mob:gsub("%s+$", "")
end

function PX.hasQuest()
    local ok, vis = pcall(function()
        local q = plr.PlayerGui.Main.Quest
        if not q then return false end
        if q.Visible then return true end
        local c = q:FindFirstChild("Container")
        return c ~= nil and c.Visible == true
    end)
    return ok and vis == true
end

PX.questNPCPos = nil
-- [PX-PATCH v7.1] Priority NPC resolver: live exact NPC -> cached NPC -> QUEST_NPC_POS -> Submerged spawn -> QUEST_AREA -> GetBestQuestNPC
function PX.resolveQuestNPCPos(q)
    if not q then return PX.questNPCPos end
    local sea = PX.getSea()
    if PX.npcPosCacheSea ~= sea then
        PX.npcPosCache, PX.npcPosCacheSea = {}, sea
    end
    local qKey = q[3] and tostring(q[3]) or nil
    if q[5] then
        local p = PX.findNPCPos({ q[5] })
        if p then
            if qKey then PX.npcPosCache[qKey] = p end
            return p
        end
    end
    if qKey and PX.npcPosCache[qKey] then
        return PX.npcPosCache[qKey]
    end
    if qKey and PX.QUEST_NPC_POS and PX.QUEST_NPC_POS[qKey] then
        return PX.QUEST_NPC_POS[qKey]
    end
    -- (v6.3n) Quest Submerged: NPC duoi nuoc chua stream -> nhay toi spawn point cua quai truoc
    if qKey and qKey:find("Submerged", 1, true) then
        local sp = PX.spawnPointFor(q[2])
        local p = sp and safe(function() return sp:IsA("BasePart") and sp.Position or sp:GetPivot().Position end)
        if p then return p end
        return nil
    end
    local area = qKey and PX.QUEST_AREA[qKey]
    if area then return area end
    if qKey then
        local p = PX.findNPCPos({ qKey })
        if p then PX.npcPosCache[qKey] = p; return p end
    end
    if RServ then
        local bestRF = safe(function() return RServ:FindFirstChild("GetBestQuestNPC", true) end)
        if bestRF and bestRF:IsA("RemoteFunction") then
            local res = safe(function() return bestRF:InvokeServer() end)
            local p = nil
            if typeof(res) == "Vector3" then p = res
            elseif typeof(res) == "CFrame" then p = res.Position
            elseif typeof(res) == "Instance" then p = safe(function() return res:GetPivot().Position end)
            elseif type(res) == "table" then
                local v = res.Position or res.pos or res.CFrame or res.position
                if typeof(v) == "Vector3" then p = v
                elseif typeof(v) == "CFrame" then p = v.Position
                elseif type(v) == "table" and type(v[1]) == "number" then
                    p = Vector3.new(v[1], v[2] or 0, v[3] or 0)
                end
            end
            if p and p.Magnitude > 10 then return p end
        end
    end
    return PX.questNPCPos
end

-- [PX-PATCH v6.3n] PX.submergedAlreadyIn() duoc dinh nghia lai trong block ROUTER + SUBMARINE
-- (kiem tra Y <-35 / gan NPC duoi nuoc theo 3D thay vi "NPC trong 1600 studs la coi nhu da xuong").
-- Ban cu da bi xoa de chi con 1 nguon su that.

function PX.tryEnterSubmerged(force)
    if PX.getSea() ~= 3 then return false end
    local r = PX.hrp()
    if not r then return false end
    if PX.submergedAlreadyIn() then
        PX.subSkipT, PX.subTries = 0, 0
        return true
    end
    local now = os.clock()
    if not force and (now - (PX.subTryAt or 0)) < 3.5 then return false end
    PX.subTryAt = now
    PX.subTries = (PX.subTries or 0) + 1
    local rfs = {
        { PX.netRemote("RF/SubmarineWorkerSpeak"), "TravelToSubmergedIsland" },
        { PX.netRemote("RF/SubmarineWorkerSpeak"), "Submerged Island" },
        { PX.netRemote("RF/SubmarineWorkerSpeak"), "Submerged" },
        { PX.netRemote("RF/SubmarineWorkerSpeak"), "Travel" },
        { PX.netRemote("RF/SubmarineTransportation"), "TravelToSubmergedIsland" },
        { PX.netRemote("RF/SubmarineTransportation"), "Submerged Island" },
        { PX.netRemote("RF/SubmarineTransportation"), "Submerged" },
        { PX.netRemote("RF/SubmarineTransportation"), "Enter" },
        { PX.netRemote("RF/SubmarineTransportation"), nil },
    }
    for _, item in ipairs(rfs) do
        local rf, arg = item[1], item[2]
        if rf and rf:IsA("RemoteFunction") then
            if arg then safe(function() rf:InvokeServer(arg) end)
            else safe(function() rf:InvokeServer() end) end
        end
    end
    PX.invoke("TravelSubmerged")
    local caveRE = PX.netRemote("RE/FishmenCaveEntry")
    if caveRE and caveRE:IsA("RemoteEvent") then safe(function() caveRE:FireServer() end) end
    if PX.Quest3000 and PX.Quest3000.interactNearby then
        safe(function() PX.Quest3000.interactNearby(r, 45) end)
    end
    -- [PX-PATCH v6.9] Auto-confirm NPC dialogue Option1 when visible
    safe(function()
        local pg = plr and plr:FindFirstChild("PlayerGui")
        local main = pg and pg:FindFirstChild("Main")
        local dlg = main and main:FindFirstChild("Dialogue")
        if dlg and dlg.Visible and type(firesignal) == "function" then
            local opt1 = dlg:FindFirstChild("Option1", true)
            if opt1 and opt1:IsA("GuiButton") then
                safe(function() firesignal(opt1.MouseButton1Click) end)
                safe(function() firesignal(opt1.Activated) end)
            end
        end
    end)
    task.wait(0.25)
    if PX.submergedAlreadyIn() then
        PX.subSkipT, PX.subTries = 0, 0
        return true
    end
    -- [PX-PATCH v6.3n] bo co che "2 lan loi -> bo quest 120s": gio PX.stepSubTrip
    -- quan ly cooldown ngan va khong bao gio roi xuong nuoc bang cach bay xuyen.
    return false
end

--====================== [PX-PATCH v6.3n] ROUTER + SUBMARINE ======================
-- 1 cua duy nhat cho moi duong di: PX.routeTo(dest, opts)
--   * dich duoi nuoc (Dao Ca Tiki / Submerged) -> BAT BUOC di tau ngam NPC Submarine Worker
--   * xa (> 900 studs) + UsePortal              -> 3 cong dich chuyen cua sea hien tai (requestEntrance)
--   * con lai                                   -> bay muot, khong warp / snap
-- Truoc day farm goi thang PX.moveTo nen: (a) khong bao gio dung cong, (b) bay xuyen nuoc
-- xuong day bien khi quest nam o Submerged, (c) tuong "da xuong" chi vi NPC o gan 1600 studs.
PX.SUB_DOCK = Vector3.new(-16270, 25, 1370)
PX.SUB_NPC  = { "Submarine Worker" }
PX.SUB_MOBS = { "Reef Bandit", "Coral Pirate", "Sea Chanter", "Ocean Prophet", "High Disciple", "Grand Devotee" }
PX.Sub = { phase = "idle", dest = nil, t = 0, tries = 0, cool = 0 }
PX.subEntered, PX.subCheckT, PX.subCheckV = false, 0, false

-- Dang o duoi nuoc THAT SU? (Y <-35, hoac dang o dao sau khi da xuong bang tau ngam)
function PX.inSubmergedZone()
    local r = PX.hrp()
    if not r then return false end
    if r.Position.Y < -35 then
        PX.subEntered, PX.subCheckV = true, true
        return true
    end
    if PX.subEntered then
        -- chi coi la da len mat nuoc khi ve lai dock tau ngam hoac len cao Tiki Outpost
        if (r.Position - PX.SUB_DOCK).Magnitude < 320 or r.Position.Y > 200 then
            PX.subEntered = false
        else
            return true
        end
    end
    local now = os.clock()
    if (now - (PX.subCheckT or 0)) < 0.75 then return PX.subCheckV end
    PX.subCheckT, PX.subCheckV = now, false
    local npc = PX.findNPCPos({ "Submerged Quest Giver" })
    if npc and npc.Y < -20 and (npc - r.Position).Magnitude < 150 then
        PX.subEntered, PX.subCheckV = true, true
        return true
    end
    for _, nm in ipairs(PX.SUB_MOBS) do
        local sp = PX.spawnPointFor(nm)
        local p = sp and safe(function() return sp:IsA("BasePart") and sp.Position or sp:GetPivot().Position end)
        if p and p.Y < -20 and (p - r.Position).Magnitude < 200 then
            PX.subEntered, PX.subCheckV = true, true
            return true
        end
    end
    return false
end

-- ten cu, giu de khong vo cho khac
function PX.submergedAlreadyIn()
    return PX.inSubmergedZone()
end

-- [PX-PATCH v6.9] Recognize Submerged quests for all endgame levels (2600..3000)
function PX.questIsSubmerged(want, cq)
    local function isSub(q) return q ~= nil and tostring(q[3] or ""):find("Submerged", 1, true) ~= nil end
    if F.FarmSelectedMob and F.SelectedMob ~= "" then
        return isSub(PX.questForMob(F.SelectedMob))
    end
    if want and want ~= "" then
        return isSub(PX.questForMob(want))
    end
    return isSub(cq)
end

function PX.isUnderwaterDest(dest)
    return dest ~= nil and dest.Y < -20
end

function PX.subCooling()
    return (os.clock() - (PX.Sub.cool or 0)) < 12
end

function PX.cancelSubTrip()
    if PX.Sub then
        PX.Sub.phase = "idle"
        PX.Sub.dest = nil
    end
end

-- Chu trinh tau ngam: bay toi NPC -> noi chuyen -> cho toi khi o duoi nuoc
function PX.beginSubTrip(dest, label, force)
    local r = PX.hrp()
    if not r then return false end
    if PX.getSea() ~= 3 then return false end
    if F.UseSub == false then
        PX.setAction("Tau ngam dang tat - khong bay xuong")
        return true
    end
    if not force and (PX.subSkipT or 0) ~= 0 and (os.clock() - PX.subSkipT) < 180 and not PX.inSubmergedZone() then
        PX.setAction("Tau ngam loi - tam bo qua quest duoi nuoc")
        return true
    end
    if PX.inSubmergedZone() then
        PX.Sub.phase = "idle"
        if dest then PX.moveTo(dest, F.FlySpeed or 330, nil, 0) end
        return true
    end
    local s = PX.Sub
    if s.phase ~= "toDock" and s.phase ~= "board" then
        if PX.subCooling() then
            PX.setAction("Tau ngam loi gan day - cho " .. math.ceil(12 - (os.clock() - s.cool)) .. "s")
            return true
        end
        s.phase, s.dest, s.tries, s.t = "toDock", dest, 0, os.clock()
    end
    if dest then s.dest = dest end
    if s.phase == "toDock" then
        local dock = PX.findNPCPos(PX.SUB_NPC, PX.SUB_DOCK) or PX.SUB_DOCK
        local dd = (dock - r.Position).Magnitude
        if dd > 42 then
            if not PX.portalBusy and (not PX.Move.target or (PX.Move.target - dock).Magnitude > 70) then
                PX.clearHold()
                -- [PX-PATCH v6.3o] neu dock xa (> 900 st, vd tu Port Town) -> di cong dich chuyen truoc!
                if dd > 900 then
                    PX.routeTo(dock, { label = "tau ngam NPC", yOff = 8 })
                else
                    PX.moveTo(dock, F.FlySpeed or 330, nil, 8)
                end
            end
            PX.setAction("Bay toi tau ngam NPC (" .. math.floor(dd) .. "m)")
            return true
        end
        s.phase, s.t, s.tries = "board", os.clock(), 0
    end
    return PX.stepSubTrip()
end

-- Goi moi vong farm: tra true khi dang ban di tau ngam (farm phai dung yen cho)
function PX.stepSubTrip()
    local s = PX.Sub
    if not s or s.phase == "idle" then return false end
    local r = PX.hrp()
    if not r then s.phase, s.dest = "idle", nil; return false end
    if PX.inSubmergedZone() then
        local dest = s.dest
        s.phase, s.dest, s.tries = "idle", nil, 0
        PX.subSkipT, PX.subEntered = 0, true
        if PX.Move.target then PX.stopMove() end
        if dest then PX.moveTo(dest, F.FlySpeed or 330, nil, 0) end
        PX.setAction("Da xuong Dao Ca Tiki")
        PX.toast("Da xuong Dao Ca Tiki (tau ngam)", "ok")
        return true
    end
    if s.phase == "toDock" then return PX.beginSubTrip(s.dest) end
    if (os.clock() - (s.t or 0)) < 1.2 then return true end
    s.t = os.clock()
    s.tries = (s.tries or 0) + 1
    if PX.Move.target then PX.stopMove() end
    PX.setAction("Noi chuyen tau ngam (" .. s.tries .. "/6)")
    safe(function() PX.tryEnterSubmerged(true) end)
    task.wait(0.5)
    if PX.inSubmergedZone() then return PX.stepSubTrip() end
    if s.tries >= 6 then
        s.phase, s.dest, s.cool = "idle", nil, os.clock()
        -- Khong bao gio bay xuyen nuoc: bo qua 3 phut va doi sang quai tren can
        PX.subSkipT = os.clock()
        PX.subEntered = false
        PX.setAction("Tau ngam khong chay - bo qua 3 phut, KHONG bay xuyen nuoc")
        PX.toast("Tau ngam loi - bo qua (khong bay xuong), farm quai tren can", "err")
        return true
    end
    return true
end

-- Driver rieng cho nut bam / luong khong co vong farm: day chu trinh tau ngam toi khi xong
function PX.driveSubTrip(maxSec)
    task.spawn(function()
        local t0 = os.clock()
        while PX.Sub.phase ~= "idle" and (os.clock() - t0) < (maxSec or 25) do
            if not PX.stepSubTrip() then break end
            task.wait(0.15)
        end
    end)
end

-- [PX-PATCH v6.8] Single-flight portal attempt (no coroutine spam, 1 warning per Sea)
function PX.gateHop(dest, g, opts)
    opts = opts or {}
    if PX.portalBusy then return true end
    local myGen = (PX.portalGen or 0) + 1
    PX.portalGen = myGen
    PX.portalBusy = true
    PX.portalFail[g] = os.clock() -- reserve immediately against re-selection
    task.spawn(function()
        local sea = (PX.getSea and PX.getSea()) or 3
        PX.setAction("Cong: " .. tostring(g.name))
        local ok = PX.useGate(g)
        if F.Stop or PX.portalGen ~= myGen then return end
        if ok then
            PX.portalFail[g] = nil
            PX.portalWarnedSea[sea] = nil
            task.wait(0.15)
        else
            local now = os.clock()
            PX.portalFail[g] = now
            -- [PX-PATCH v7.1] Only Sea 3 travel portals share rip_indra unlock state
            if sea == 3 then
                for _, other in ipairs(PX.gateList()) do
                    if other.travel then PX.portalFail[other] = now end
                end
            end
        end
        if F.Stop or PX.portalGen ~= myGen then return end
        PX.portalBusy = false
        local cr = PX.hrp()
        if cr and (dest - cr.Position).Magnitude > 35 then
            PX.moveTo(dest, opts.speed or F.FlySpeed, opts.follow, opts.yOff or 6)
        end
        if ok then
            PX.setAction("Qua cong: " .. tostring(g.name))
        elseif not PX.portalWarnedSea[sea] then
            PX.portalWarnedSea[sea] = true
            PX.toast("Cong chua mo - tu dong bay thang", "err")
        end
    end)
    return true
end

-- [PX-PATCH v7.1] Dedicated Sea 1 / Sea 2 zone transition portals (independent of Sea 3 rip_indra lock)
PX.zonePortalCool = {}
function PX.zonePortal(pos, label)
    if not pos or PX.portalBusy then return false end
    local now = os.clock()
    if (now - (PX.zonePortalCool[label] or 0)) < 2.5 then return false end
    PX.zonePortalCool[label] = now
    PX.portalBusy = true
    PX.setAction("Chuyen khu: " .. tostring(label))
    local ok = PX.useGate({ name = label, pos = { pos } })
    PX.portalBusy = false
    if ok then
        PX.clearHold()
        if PX.Move.target then PX.stopMove() end
        task.wait(0.12)
        return true
    end
    return false
end

function PX.ensureQuestZone(r, dest, cq)
    if not r or not dest then return false end
    local sea = PX.getSea()
    local rp = r.Position
    local qKey = cq and tostring(cq[3] or "") or ""
    if sea == 1 then
        if (dest.X > 40000 or qKey == "FishmanQuest") and rp.X < 40000 then
            return PX.zonePortal(Vector3.new(61163.8, 11.7, 1819.7), "Underwater City")
        end
        if rp.X > 40000 and dest.X < 40000 then
            return PX.zonePortal(Vector3.new(3864.6, 6.7, -1926.2), "Whirlpool (Ra)")
        end
        if (dest.Y > 4000 or qKey == "SkyExp2Quest") and rp.Y < 3500 then
            return PX.zonePortal(Vector3.new(-7894.6, 5547.1, -380.2), "Sky Island (Tren)")
        end
        if rp.Y > 4000 and dest.Y < 2000 then
            return PX.zonePortal(Vector3.new(-4607.8, 872.5, -1667.5), "Sky Island (Duoi)")
        end
    elseif sea == 2 then
        if (dest.Z > 20000 or qKey == "ShipQuest1" or qKey == "ShipQuest2") and rp.Z < 20000 then
            return PX.zonePortal(Vector3.new(923.2, 127.0, 32852.8), "Cursed Ship (Trong)")
        end
        if rp.Z > 20000 and dest.Z < 20000 then
            return PX.zonePortal(Vector3.new(-6508.6, 89.0, -132.8), "Cursed Ship (Ngoai)")
        end
    end
    return false
end

-- ROUTER: tat ca di chuyen dai deu di qua day
function PX.routeTo(dest, opts)
    opts = opts or {}
    if typeof(dest) == "CFrame" then dest = dest.Position end
    if typeof(dest) ~= "Vector3" then return false end
    if PX.portalBusy then return true end
    local r = PX.hrp()
    if not r then return false end
    local lbl = tostring(opts.label or "diem den")
    -- 1) Dich duoi nuoc -> tau ngam, khong bao gio bay thang xuong
    if (opts.underwater or PX.isUnderwaterDest(dest)) and not PX.inSubmergedZone() then
        if PX.getSea() == 3 then return PX.beginSubTrip(dest, lbl) end
    end
    -- 1b) Dang o duoi nuoc ma can len mat nuoc -> noi len truoc, khong bay xuyen qua dao
    if PX.inSubmergedZone() and dest.Y > 20 then
        local exitPos = Vector3.new(PX.SUB_DOCK.X, PX.SUB_DOCK.Y + 30, PX.SUB_DOCK.Z)
        local de = (exitPos - r.Position).Magnitude
        if (dest - r.Position).Magnitude > 400 and de > 90 then
            PX.moveTo(exitPos, F.FlySpeed or 260, nil, 0)
            PX.setAction("Noi len mat nuoc...")
            return true
        end
    end
    -- [PX-PATCH v7.1] Sea 1 Underwater City / Upper Sky & Sea 2 Cursed Ship zone transitions
    if PX.ensureQuestZone(r, dest, opts.cq) then return true end
    local d = (dest - r.Position).Magnitude
    -- 2) Gan: bay muot bang TweenService o toc do day du
    if d <= 900 then
        PX.moveTo(dest, opts.speed or F.FlySpeed or 330, opts.follow, opts.yOff or 6)
        PX.setAction("Bay toi " .. lbl .. " (" .. math.floor(d) .. "m)")
        return true
    end
    -- 3) Xa: cong dich chuyen cua sea (3 cong sea 3) roi bay not
    local g = (F.UsePortal ~= false and not opts.noGate) and PX.pickGate(dest, r.Position) or nil
    if g then return PX.gateHop(dest, g, opts) end
    PX.moveTo(dest, opts.speed or F.FlySpeed or 330, opts.follow, opts.yOff or 6)
    PX.setAction("Bay toi " .. lbl .. " (" .. math.floor(d) .. "m)")
    return true
end

-- Giu ten cu: gio chi la vo boc cua router (farm goi khi khong tim thay quai)
function PX.enterSubmergedIfNeeded(r, want)
    if not r or PX.getSea() ~= 3 then return false end
    if PX.inSubmergedZone() then return false end
    local cq = PX.currentQuest()
    local wantQ = want and PX.questForMob(want)
    local sp = PX.spawnPointFor(want) or (wantQ and PX.spawnPointFor(wantQ[2]))
    local spPos = sp and safe(function() return sp:IsA("BasePart") and sp.Position or sp:GetPivot().Position end)
    if not (PX.questIsSubmerged(want, cq) or (spPos and spPos.Y < -20)) then return false end
    -- (v6.3n) neu dang skip / cooldown / tat tau ngam thi KHONG chan farm tren can
    if F.UseSub == false or PX.subCooling() then return false end
    if (PX.subSkipT or 0) ~= 0 and (os.clock() - PX.subSkipT) < 180 then return false end
    return PX.beginSubTrip(spPos)
end

-- [PX-PATCH v7.1] Fast StartQuest with optional quest override and adaptive fail count
function PX.startQuest(cqOpt)
    local q = cqOpt or PX.currentQuest()
    if not q then return false end
    PX.invoke("StartQuest", q[3], q[4])
    task.wait(0.25)
    if not PX.hasQuest() then task.wait(0.2) end
    if PX.hasQuest() then
        local r = PX.hrp()
        if r then PX.questNPCPos = PX.resolveQuestNPCPos(q) or r.Position end
        PX.questFailName = nil
        PX.questFailCnt = 0
        PX.questDoneSince = nil
        PX.setAction("Quest: " .. tostring(q[2]))
        return true
    end
    PX.questFailName = q[3]
    PX.questFailT = os.clock()
    PX.questFailCnt = (PX.questFailCnt or 0) + 1
    PX.setAction("Quest fail (" .. tostring(q[3]) .. ")")
    return false
end

--====================== [PX-PATCH v6.3m] QUEST-AWARE FARM ======================
-- Truoc day hub chi biet "co quest hay khong" (hasQuest) va khong bao gio tra quest:
-- farm Level se dung im o moc 100% kill vi XP chi duoc cong khi tra NPC. Block nay doc
-- tien do tu UI (VI/EN), biet luc nao xong, bay ve NPC, CompleteQuest roi nhan quest moi.
function PX.questUIText()
    local ok, txt = pcall(function()
        local q = plr.PlayerGui.Main.Quest
        if not q then return "" end
        local c = q:FindFirstChild("Container") or q
        local parts = {}
        for _, d in ipairs(c:GetDescendants()) do
            if d:IsA("TextLabel") and d.Text ~= "" then parts[#parts + 1] = d.Text end
        end
        return table.concat(parts, " ")
    end)
    if not ok or type(txt) ~= "string" then return "" end
    return (txt:gsub("<[^>]+>", " "))
end

-- Tra ve: done, cur, max, raw
function PX.questProgress()
    local t = PX.questUIText()
    local cs, ms = t:match("(%d+)%s*/%s*(%d+)")
    local cur, mx = tonumber(cs) or 0, tonumber(ms) or 0
    local done = (mx > 0 and cur >= mx)
    local low = t:lower()
    for _, kw in ipairs({ "hoan thanh", "hoàn thành", "complete", "completed", "da xong", "đã xong" }) do
        if low:find(kw, 1, true) then done = true; break end
    end
    return done, cur, mx, t
end

-- Ten quai CHUAN theo quest dang co (uu tien UI -> map ve bang quest -> fallback)
function PX.questTargetMob()
    local ui = PX.questMobFromUI()
    if ui and ui ~= "" then
        local q = PX.questForMob(ui)
        return q and q[2] or ui
    end
    local cq = PX.currentQuest()
    return cq and cq[2] or ""
end

-- Tra quest: bay ve NPC -> CompleteQuest -> nhan tiep quest ke (vong farm level dung)
function PX.turnInQuest(r)
    if not r or not PX.hasQuest() then return false end
    if os.clock() - (PX.turnTick or 0) < 0.8 then return true end
    local cq = PX.currentQuest()
    -- [PX-PATCH v6.3n] NPC tra quest o duoi nuoc -> phai xuong bang tau ngam truoc (khong lao xuong)
    if PX.questIsSubmerged(nil, cq) and not PX.inSubmergedZone() then
        PX.beginSubTrip(nil, "NPC tra quest")
        return true
    end
    local npc = PX.resolveQuestNPCPos(cq) or PX.questNPCPos
    if not npc then return false end
    if (npc - r.Position).Magnitude > 32 then
        PX.clearHold()
        if not PX.Move.target then PX.routeTo(npc, { label = "NPC tra quest", yOff = 6 }) end
        PX.setAction(F.Lang == "en" and "Return to quest NPC" or "Bay ve NPC tra quest")
        return true
    end
    if PX.Move.target then PX.stopMove() end
    PX.turnTick = os.clock()
    -- [PX-PATCH v6.3m] thu lan luot cac signature CompleteQuest da tung gap trong Blox Fruits
    PX.invoke("CompleteQuest", cq and cq[3], cq and cq[4])
    task.wait(0.3)
    if PX.hasQuest() then PX.invoke("CompleteQuest", cq and cq[3]); task.wait(0.3) end
    if PX.hasQuest() then PX.invoke("CompleteQuest"); task.wait(0.3) end
    if PX.hasQuest() then
        PX.setAction("Tra quest that bai - farm tiep")
        return false
    end
    PX.questNPCPos = npc
    PX.questTick = 0
    PX.setAction("Da tra quest, nhan quest moi")
    task.wait(0.15)
    PX.startQuest()
    return true
end

--====================== ISLAND LISTS (PER SEA) ======================
PX.ISLANDS_BY_SEA = {
    [1] = {
        { "Starter Pirate",  Vector3.new(1070, 16, 1450) },
        { "Starter Marine",  Vector3.new(-2573, 7, 2046) },
        { "Jungle",          Vector3.new(-1612, 37, 150) },
        { "Pirate Village",  Vector3.new(-1181, 5, 3803) },
        { "Desert",          Vector3.new(944, 21, 4373) },
        { "Frozen Village",  Vector3.new(1347, 104, -1319) },
        { "Marineford",      Vector3.new(-4914, 51, 4281) },
        { "Skylands",        Vector3.new(-4607, 874, -1667) },
        { "Prison",          Vector3.new(4875, 6, 734) },
        { "Colosseum",       Vector3.new(-1427, 7, -2792) },
        { "Magma Village",   Vector3.new(-5247, 12, 8504) },
        { "Underwater City", Vector3.new(61163, 12, 1819) },
        { "Fountain City",   Vector3.new(5127, 59, 4105) },
    },
    [2] = {
        { "Kingdom of Rose", Vector3.new(-387, 73, 297) },
        { "Cafe",            Vector3.new(-380, 77, 255) },
        { "Mansion",         Vector3.new(-390, 331, 673) },
        { "Green Zone",      Vector3.new(-2448, 73, -3210) },
        { "Graveyard",       Vector3.new(-5411, 48, -721) },
        { "Snow Mountain",   Vector3.new(753, 408, -5274) },
        { "Hot and Cold",    Vector3.new(-5430, 16, -5246) },
        { "Cursed Ship",     Vector3.new(923, 125, 32852) },
        { "Ice Castle",      Vector3.new(5560, 28, -6225) },
        { "Forgotten Island",Vector3.new(-3050, 240, -10145) },
    },
    [3] = {
        { "Submerged Island (Dao Ca Tiki)", nil },
        { "Tiki Outpost",      Vector3.new(-16641, 215, 435) },
        { "Floating Turtle",   Vector3.new(-12164, 340, -8454) },
        { "Castle on the Sea", Vector3.new(-5436, 320, -2701) },
        { "Haunted Castle",    Vector3.new(-9530, 145, 5763) },
        { "Cake Loaf",         Vector3.new(-2037, 65, -12550) },
        { "Chocolate Island",  Vector3.new(112, 65, -12794) },
        { "Peanut Island",     Vector3.new(-2128, 55, -10312) },
        { "Candy Cane",        Vector3.new(-1141, 65, -14480) },
        { "Port Town",         Vector3.new(-610, 65, 6436) },
        { "Hydra / Waterfall", Vector3.new(5298, 605, 344) },
        { "Great Tree",        Vector3.new(2179, 28, -6740) },
        { "Ice Cream Land",    Vector3.new(-820, 66, -10965) },
    },
}

function PX.islandNamesForSea()
    local list = PX.ISLANDS_BY_SEA[PX.getSea()] or PX.ISLANDS_BY_SEA[3]
    local names = {}
    for _, v in ipairs(list) do names[#names + 1] = v[1] end
    return names
end

function PX.flyToIsland(name)
    local list = PX.ISLANDS_BY_SEA[PX.getSea()] or PX.ISLANDS_BY_SEA[3]
    local pos = nil
    for _, v in ipairs(list) do
        if v[1] == name then pos = v[2]; break end
    end
    if not pos and tostring(name):find("Submerged", 1, true) then
        local sp = PX.spawnPointFor("Grand Devotee") or PX.spawnPointFor("Reef Bandit")
        local spPos = sp and safe(function() return sp:IsA("BasePart") and sp.Position or sp:GetPivot().Position end)
        pos = spPos or PX.findNPCPos({ "Submerged Quest Giver 1", "Submarine Worker" }, Vector3.new(-16270, 25, 1370))
        task.spawn(function() safe(PX.tryEnterSubmerged) end)
    end
    if pos then
        PX.travelTo(pos, name)
        PX.toast("Di toi: " .. tostring(name), "ok")
    else
        PX.toast("Khong tim thay dao!", "err")
    end
end

--====================== RAID v2 (ENTER FROM ANYWHERE) & KILL AURA ======================
PX.CHIP_LIST = { "Flame", "Ice", "Quake", "Light", "Dark", "Spider", "Rumble", "Magma", "Buddha", "Sand", "Phoenix", "Dough" }
PX.raidStage   = 1
PX.raidEmptyT  = 0
PX.wasInRaid   = false
PX.raidEnterT  = 0

-- [PX-PATCH v6.5] Raid entry state (in-place trigger with exponential backoff)
PX.raidBackoff   = PX.CFG.RAID.baseBackoff
PX.raidFailCount = 0
PX.raidStreamT   = 0
PX.raidLastErr   = nil

function PX.hasRaidChip()
    local kws = PX.CFG.RAID.chipKeywords
    for _, src in ipairs({ PX.char(), plr and plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if t:IsA("Tool") then
                    local nm = string.lower(t.Name)
                    for _, kw in ipairs(kws) do
                        if nm:find(kw, 1, true) then return t end
                    end
                end
            end
        end
    end
    return nil
end

function PX.getRaidIslandPos(idx, refPos)
    local locs = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Locations")
    if not locs then return nil end
    local targetName = "Island " .. tostring(idx)
    local bestPos, bestD = nil, 4500
    for _, v in ipairs(locs:GetChildren()) do
        if v.Name == targetName then
            local p = safe(function() return v:IsA("BasePart") and v.Position or v:GetPivot().Position end)
            if p then
                local d = refPos and (p - refPos).Magnitude or 0
                if d <= bestD then bestPos, bestD = p, d end
            end
        end
    end
    return bestPos
end

function PX.inRaid()
    local ok, res = pcall(function()
        local pg = plr and plr:FindFirstChild("PlayerGui")
        if pg and pg:FindFirstChild("Main") then
            local hud = pg.Main:FindFirstChild("TopHUDList")
            if hud then
                local rt = hud:FindFirstChild("RaidTimer")
                if rt and rt.Visible then return true end
            end
            local t = pg.Main:FindFirstChild("Timer")
            if t and t.Visible then return true end
        end
        local r = PX.hrp()
        if r then
            local locs = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Locations")
            if locs then
                for _, v in ipairs(locs:GetChildren()) do
                    if tostring(v.Name):match("^Island %d$") then
                        local p = safe(function() return v:IsA("BasePart") and v.Position or v:GetPivot().Position end)
                        if p and (p - r.Position).Magnitude <= 2500 then return true end
                    end
                end
            end
        end
        return false
    end)
    return ok and res == true
end

function PX.findRaidLabPos()
    local sea = PX.getSea()
    if sea == 2 then return Vector3.new(-6438.7, 250.6, -4501.5) end
    return Vector3.new(-5017.4, 315.0, -2823.0)
end

-- [PX-PATCH v6.5] Returns (btnPart, clickDetector, teleporterPadsTable, fallbackPos)
function PX.findRaidButton()
    local fallback = PX.findRaidLabPos()
    local pads = {}
    local map = workspace:FindFirstChild("Map")
    if map then
        local labParent = map:FindFirstChild("Boat Castle") or map:FindFirstChild("CircleIsland")
        if labParent then
            local btnModel = labParent:FindFirstChild("RaidSummon2", true)
            if btnModel then
                local mainPart = (btnModel:FindFirstChild("Button") and btnModel.Button:FindFirstChild("Main"))
                    or btnModel:FindFirstChildWhichIsA("BasePart", true)
                local cd = (mainPart and mainPart:FindFirstChildWhichIsA("ClickDetector", true))
                    or btnModel:FindFirstChildWhichIsA("ClickDetector", true)
                for _, d in ipairs(btnModel:GetDescendants()) do
                    if d:IsA("BasePart") and tostring(d.Name):lower():find("teleporter", 1, true) then
                        pads[#pads + 1] = d
                    end
                end
                if mainPart or cd or #pads > 0 then return mainPart, cd, pads, fallback end
            end
        end
    end
    return nil, nil, pads, fallback
end

function PX.raidBuyChip()
    local chip = F.RaidChip or "Flame"
    local r1 = PX.invoke("RaidsNpc", "Select", chip)
    if r1 ~= nil or PX.hasRaidChip() ~= nil then return true end
    return PX.invoke("Raids", "Chip") ~= nil or PX.hasRaidChip() ~= nil
end

-- [PX-PATCH v6.5] In-place Raid entry when chip exists (no flight, no manual insert, exponential backoff)
function PX.stepEnterRaid(r)
    if PX.inRaid() then
        PX.raidBackoff = PX.CFG.RAID.baseBackoff
        PX.raidFailCount = 0
        PX.raidLastErr = nil
        return true
    end
    if not r then return false end
    local chip = PX.hasRaidChip()
    if not chip then
        -- Preserve legacy no-chip flow (wait or auto-buy)
        if F.RaidAutoBuy and (os.clock() - PX.raidEnterT) > PX.CFG.RAID.buyInterval then
            PX.raidEnterT = os.clock()
            PX.raidBuyChip()
            PX.setAction("Auto Buy Chip: " .. tostring(F.RaidChip))
        else
            PX.setAction(F.Lang == "en" and "Waiting for Raid Chip..." or "Cho Chip Raid...")
        end
        return false
    end

    -- Enforce exponential backoff to prevent remote/trigger spam
    if (os.clock() - PX.raidEnterT) < (PX.raidBackoff or PX.CFG.RAID.baseBackoff) then
        return false
    end
    PX.raidEnterT = os.clock()

    local _, cd, pads, fallback = PX.findRaidButton()
    if not cd and (os.clock() - PX.raidStreamT) >= PX.CFG.RAID.streamInterval then
        PX.raidStreamT = os.clock()
        task.spawn(function()
            safe(function() plr:RequestStreamAroundAsync(fallback) end)
        end)
    end

    -- Keep Special Microchip inside Backpack (required by Blox Fruits Raid button)
    local h = PX.hum()
    if h then safe(function() h:UnequipTools() end) end

    local errs = {}
    local function tryStep(tag, fn)
        local ok, err = pcall(fn)
        if not ok then errs[#errs + 1] = tag .. ":" .. tostring(err) end
    end

    if cd and type(fireclickdetector) == "function" then
        tryStep("CD", function() fireclickdetector(cd) end)
    end
    if type(firetouchinterest) == "function" then
        for i, pad in ipairs(pads) do
            if pad and pad.Parent then
                tryStep("Pad" .. i, function()
                    firetouchinterest(pad, r, 0)
                    task.wait(0.05)
                    firetouchinterest(pad, r, 1)
                end)
            end
        end
    end
    tryStep("RaidsNpc", function() PX.invoke("RaidsNpc", "Start") end)
    tryStep("Raids", function() PX.invoke("Raids", "Start", F.RaidType) end)

    PX.setAction(F.Lang == "en" and "Starting Raid in-place..." or "Dang vao Raid tai cho...")

    -- Verify shortly after and apply backoff if still outside Raid
    local attemptSnap = PX.raidEnterT
    task.delay(0.8, function()
        if F.Stop or PX.raidEnterT ~= attemptSnap then return end
        if PX.inRaid() then
            PX.raidBackoff = PX.CFG.RAID.baseBackoff
            PX.raidFailCount = 0
            PX.raidLastErr = nil
            return
        end
        PX.raidFailCount = PX.raidFailCount + 1
        PX.raidBackoff = math.min((PX.raidBackoff or PX.CFG.RAID.baseBackoff) * 1.8, PX.CFG.RAID.maxBackoff)
        local errMsg = (#errs > 0) and table.concat(errs, " | ") or "not teleported yet"
        PX.raidLastErr = errMsg
        safe(function()
            warn(string.format("[PulseX][Raid] In-place retry #%d (next %.1fs): %s", PX.raidFailCount, PX.raidBackoff, errMsg))
        end)
        PX.setAction(string.format("Raid retry #%d (%.1fs)...", PX.raidFailCount, PX.raidBackoff))
    end)
    return true
end

function PX.raidStart()
    local r = PX.hrp()
    if not r then return false end
    PX.raidBackoff = PX.CFG.RAID.baseBackoff
    PX.raidEnterT = 0
    if not PX.hasRaidChip() and F.RaidAutoBuy then
        PX.raidBuyChip()
        task.wait(0.4)
    end
    local ok = PX.stepEnterRaid(r)
    PX.toast(ok and "Dang vao Raid tai cho!" or "Chua co chip Raid (bat Auto Buy hoac mua thu cong)", ok and "ok" or "err")
    return ok
end

function PX.raidLeave()
    PX.invoke("Raids", "Leave")
    PX.wasInRaid = false
end

-- Kill Aura: multi-target RegisterHit + safe client-owned instant finish + optional pull directly underneath stationary player
function PX.stepKillAura(maxR, pullUnderPos)
    local r = PX.hrp()
    local folder = PX.enemiesFolder()
    if not r or not folder then return false end
    maxR = maxR or F.AuraRange or 450
    if type(sethiddenproperty) == "function" then
        safe(function() sethiddenproperty(plr, "SimulationRadius", math.huge) end)
        safe(function() sethiddenproperty(plr, "MaxSimulationRadius", math.huge) end)
    end
    local hits, main = {}, nil
    local underCF = pullUnderPos and CFrame.new(pullUnderPos - Vector3.new(0, 26, 0)) or nil
    for _, m in ipairs(folder:GetChildren()) do
        if m:IsA("Model") then
            local h = m:FindFirstChildOfClass("Humanoid")
            local p = m:FindFirstChild("HumanoidRootPart")
            if h and p and h.Health > 0 and (p.Position - r.Position).Magnitude <= maxR then
                local part = m:FindFirstChild("Head") or p
                main = main or part
                if #hits < 15 then hits[#hits + 1] = { m, part } end
                safe(function()
                    p.CanCollide = false
                    p.AssemblyLinearVelocity = Vector3.zero
                    h.WalkSpeed = 0
                    if underCF then p.CFrame = underCF end
                end)
                local owned = false
                if type(isnetworkowner) == "function" then
                    owned = safe(isnetworkowner, p) == true
                else
                    owned = safe(function() return p.ReceiveAge == 0 end) == true
                end
                if owned then
                    safe(function() h.Health = 0 end)
                end
            end
        end
    end
    if main then
        PX.equipTool(F.Weapon)
        local ra, rh = PX.netRemote("RE/RegisterAttack"), PX.netRemote("RE/RegisterHit")
        if ra and rh then
            safe(function()
                ra:FireServer(0)
                rh:FireServer(main, hits)
            end)
        end
        return true
    end
    return false
end

function PX.stepRaidCombat(r)
    if not r then return end
    if not PX.wasInRaid then
        PX.wasInRaid = true
        PX.raidEmptyT = 0
        PX.raidStage = 1
        local bestI, bestD = 1, math.huge
        for i = 1, 5 do
            local p = PX.getRaidIslandPos(i, r.Position)
            if p then
                local d = (p - r.Position).Magnitude
                if d < bestD then bestI, bestD = i, d end
            end
        end
        PX.raidStage = bestI
    end

    local islPos = PX.getRaidIslandPos(PX.raidStage, r.Position)
    local hoverY = math.max(F.RaidHeight or 65, 30)
    local skyPos = (islPos and (islPos + Vector3.new(0, hoverY, 0))) or Vector3.new(r.Position.X, math.max(r.Position.Y, hoverY + 20), r.Position.Z)

    -- Fly once to the fixed high-air anchor for this island, then stay 100% stationary!
    if (skyPos - r.Position).Magnitude > 16 then
        PX.Hold.staticPos = nil
        if not PX.Move.target then
            PX.moveTo(skyPos, F.FlySpeed, nil, 0)
        end
        PX.setAction("Raid I" .. PX.raidStage .. " -> Sky Hover")
        return
    end

    if PX.Move.target then PX.stopMove() end
    PX.Hold.staticPos = skyPos
    PX.Hold.part, PX.Hold.model = nil, nil

    local hitAny = false
    if F.RaidKillAura or F.KillAura then
        hitAny = PX.stepKillAura(1500, skyPos)
    end
    local aliveMob = PX.nearestMob(1400, "", true)
    if aliveMob or hitAny then
        PX.raidEmptyT = 0
        PX.setAction("Raid I" .. PX.raidStage .. " Sky Kill Aura")
        if F.Skill then PX.doSkill(F.Weapon) end
        return
    end

    if PX.raidEmptyT == 0 then
        PX.raidEmptyT = os.clock()
        PX.setAction("Raid I" .. PX.raidStage .. " clearing...")
        return
    end
    if (os.clock() - PX.raidEmptyT) >= 1.5 and PX.raidStage < 5 then
        local nxt = PX.raidStage + 1
        local nxtPos = PX.getRaidIslandPos(nxt, r.Position)
        if nxtPos then
            PX.raidStage = nxt
            PX.raidEmptyT = 0
            PX.Hold.staticPos = nil
            PX.moveTo(nxtPos + Vector3.new(0, hoverY, 0), F.FlySpeed, nil, 0)
            PX.setAction("Raid -> Island " .. PX.raidStage)
        end
    end
end

--====================== [PX-PATCH v6.5] QUEST LV 3000 & COMBAT V2 MODULE ======================
PX.Quest3000 = {
    state = {
        route = nil,
        savedOrder = nil,
        idx = 1,
        dwellT = 0,
        missT = 0,
        promptT = 0,
        lastStep = "Idle",
    },
}

-- Greedy nearest-neighbor route optimizer; caches best waypoint order
function PX.Quest3000.buildOptimalRoute(startPos)
    local src = PX.CFG.QUEST_3000.waypoints
    local unused, ordered, orderNames = {}, {}, {}
    for i, wp in ipairs(src) do unused[i] = wp end
    local cur = startPos or Vector3.new(0, 0, 0)
    while next(unused) ~= nil do
        local bestKey, bestDist = nil, math.huge
        for k, wp in pairs(unused) do
            if wp and wp.pos then
                local d = (wp.pos - cur).Magnitude
                if d < bestDist then bestDist, bestKey = d, k end
            end
        end
        if not bestKey then break end
        local chosen = unused[bestKey]
        unused[bestKey] = nil
        ordered[#ordered + 1] = chosen
        orderNames[#orderNames + 1] = chosen.name
        cur = chosen.pos
    end
    PX.Quest3000.state.savedOrder = orderNames
    return ordered
end

-- Find alive Awakened / First Sea secret boss (prioritizes names containing "Awakened")
function PX.Quest3000.findBoss()
    local folder = PX.enemiesFolder()
    if not folder then return nil, nil end
    local bossNames = PX.CFG.QUEST_3000.bossNames
    local bestAwak, bestAwakM, bestP, bestM = nil, nil, nil, nil
    for _, m in ipairs(folder:GetChildren()) do
        if m:IsA("Model") and PX.isAliveModel(m) then
            local p = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
            if p then
                local low = string.lower(m.Name)
                if low:find("awakened", 1, true) then
                    bestAwak, bestAwakM = p, m
                    break
                end
                for _, bn in ipairs(bossNames) do
                    if low:find(string.lower(bn), 1, true) then
                        if not bestP then bestP, bestM = p, m end
                        break
                    end
                end
            end
        end
    end
    if bestAwak then return bestAwak, bestAwakM end
    return bestP, bestM
end

-- Check if Marine Fortress Battle Plans event is active
function PX.Quest3000.hasBattlePlans()
    local mf = PX.CFG.QUEST_3000.marineFortress
    local okGui = safe(function()
        local pg = plr and plr:FindFirstChild("PlayerGui")
        if not pg then return false end
        for _, d in ipairs(pg:GetDescendants()) do
            if d:IsA("TextLabel") and d.Visible and d.Text ~= "" then
                local low = string.lower(d.Text)
                if low:find("enemy ships", 1, true) or low:find("battle plans", 1, true) then
                    return true
                end
            end
        end
        return false
    end)
    if okGui then return true end
    local enemies = PX.enemiesFolder()
    if enemies then
        for _, m in ipairs(enemies:GetChildren()) do
            local p = m:IsA("Model") and (m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart)
            if p and (p.Position - mf).Magnitude < 650 and PX.isAliveModel(m) then
                local low = string.lower(m.Name)
                if low:find("ship", 1, true) or low:find("raider", 1, true) or low:find("pirate", 1, true) then
                    return true
                end
            end
        end
    end
    return false
end

function PX.Quest3000.hopBattlePlans()
    if PX.getSea() ~= PX.CFG.QUEST_3000.requiredSea then
        PX.toast("Can ve Sea 1 de san Battle Plans (Marine Fortress)!", "err")
        return
    end
    if PX.Quest3000.hasBattlePlans() then
        PX.routeTo(PX.CFG.QUEST_3000.marineFortress, { label = "Battle Plans (Marine Fortress)", yOff = 12 })
        PX.toast("Tim thay Battle Plans -> bay toi Marine Fortress!", "ok")
    else
        PX.toast("Chua co Battle Plans -> Hop server...", nil)
        PX.hopServer(false)
    end
end

-- Throttled interaction for nearby ProximityPrompts and ClickDetectors
function PX.Quest3000.interactNearby(r, maxDist)
    if not r then return 0 end
    local st = PX.Quest3000.state
    if (os.clock() - (st.promptT or 0)) < PX.CFG.QUEST_3000.promptCooldown then return 0 end
    st.promptT = os.clock()
    local dist = maxDist or PX.CFG.QUEST_3000.interactDist
    local fired = 0
    local containers = { workspace:FindFirstChild("Map"), workspace:FindFirstChild("NPCs"), workspace:FindFirstChild("Secrets") }
    for _, root in ipairs(containers) do
        if root then
            for _, obj in ipairs(root:GetDescendants()) do
                if fired >= 6 then break end
                if obj:IsA("ProximityPrompt") and obj.Enabled and type(fireproximityprompt) == "function" then
                    local par = obj.Parent
                    local pos = par and safe(function() return par:IsA("BasePart") and par.Position or par:GetPivot().Position end)
                    if pos and (pos - r.Position).Magnitude <= dist then
                        safe(function() fireproximityprompt(obj) end)
                        fired = fired + 1
                    end
                elseif obj:IsA("ClickDetector") and type(fireclickdetector) == "function" then
                    local par = obj.Parent
                    local pos = par and safe(function() return par:IsA("BasePart") and par.Position or par:GetPivot().Position end)
                    if pos and (pos - r.Position).Magnitude <= dist then
                        safe(function() fireclickdetector(obj) end)
                        fired = fired + 1
                    end
                end
            end
        end
    end
    return fired
end

function PX.Quest3000.isFullMoon()
    return safe(function()
        local id = Lighting and Lighting:FindFirstChild("Sky") and tostring(Lighting.Sky.MoonTextureId or "") or ""
        return id:find(PX.CFG.QUEST_3000.fullMoonId, 1, true) ~= nil
    end) == true
end

function PX.Quest3000.step(r)
    if not r then return false end
    local cfg = PX.CFG.QUEST_3000
    local st = PX.Quest3000.state
    if PX.getSea() ~= cfg.requiredSea then
        st.lastStep = "Can ve Sea 1"
        PX.setAction("Quest Lv 3000: Can ve Sea 1")
        return false
    end

    -- Priority 1: Active Awakened / First Sea secret boss
    local bp, bm = PX.Quest3000.findBoss()
    if bp and bm then
        st.missT = 0
        st.lastStep = "Boss: " .. tostring(bm.Name)
        if not PX.farmApproach(r, bp, bm, function()
            local p2 = PX.Quest3000.findBoss()
            return p2 and p2.Position or nil
        end) then
            PX.setAction("Q3000 Boss: " .. tostring(bm.Name))
            PX.doAttack(F.Weapon)
            if F.Skill then PX.doSkill(F.Weapon) end
        end
        return true
    end

    -- Priority 2: Battle Plans event at Marine Fortress
    if PX.Quest3000.hasBattlePlans() then
        st.missT = 0
        st.lastStep = "Battle Plans (Marine Fortress)"
        local parlus = PX.findNPCPos({ "Parlus" }, cfg.marineFortress) or cfg.marineFortress
        if (parlus - r.Position).Magnitude > 65 then
            if not PX.Move.target then
                PX.routeTo(parlus, { label = "Battle Plans / Parlus", yOff = 10 })
            end
        else
            if PX.Move.target then PX.stopMove() end
            PX.Quest3000.interactNearby(r, cfg.interactDist)
            local mp = PX.nearestMob(400, "")
            if mp then
                PX.doAttack(F.Weapon)
                if F.Skill then PX.doSkill(F.Weapon) end
            end
        end
        PX.setAction("Q3000: Battle Plans Event")
        return true
    end

    -- Priority 3: Nearest-neighbor secret island tour
    if not st.route or #st.route == 0 then
        st.route = PX.Quest3000.buildOptimalRoute(r.Position)
        st.idx = 1
        st.dwellT = 0
    end
    local wp = st.route[st.idx]
    if not wp then
        st.idx = 1
        return false
    end
    local targetPos = (wp.npc and PX.findNPCPos(wp.npc, wp.pos)) or wp.pos
    local dist = (targetPos - r.Position).Magnitude
    if dist > 48 then
        if not PX.Move.target then
            PX.routeTo(targetPos, { label = "Q3000: " .. tostring(wp.name), yOff = 12 })
        end
        st.lastStep = "Di toi " .. tostring(wp.name)
        PX.setAction(string.format("Q3000 [%d/%d] -> %s", st.idx, #st.route, tostring(wp.name)))
    else
        if PX.Move.target then PX.stopMove() end
        if st.dwellT == 0 then st.dwellT = os.clock() end
        PX.Quest3000.interactNearby(r, cfg.interactDist)
        st.lastStep = "Quet " .. tostring(wp.name)
        PX.setAction("Q3000: Quet secret tai " .. tostring(wp.name))
        if (os.clock() - st.dwellT) >= cfg.islandDwellSec then
            st.dwellT = 0
            st.idx = (st.idx % #st.route) + 1
            if st.idx == 1 then
                st.route = PX.Quest3000.buildOptimalRoute(r.Position)
            end
        end
    end

    -- Priority 4: Optional server hop when no secret boss/event found
    if st.missT == 0 then st.missT = os.clock() end
    if F.AutoHopSecretHint and (os.clock() - st.missT) >= cfg.hopMissTimeout then
        st.missT = os.clock()
        PX.setAction("Q3000: No secret hint -> Hop server...")
        PX.hopServer(false)
    end
    return true
end

function PX.Quest3000.stepCombatV2(r)
    if not r then return false end
    local cfg = PX.CFG.QUEST_3000
    if PX.getSea() ~= cfg.requiredSea then
        PX.setAction("Combat V2: Can ve Sea 1")
        return false
    end
    -- Priority 1: Full Moon energy step at Fountain City
    if PX.Quest3000.isFullMoon() then
        local fc = cfg.fountainCity
        if (fc - r.Position).Magnitude > 36 then
            if not PX.Move.target then
                PX.routeTo(fc, { label = "Fountain City (Full Moon)", yOff = 6 })
            end
            PX.setAction("Combat V2: Full Moon -> Fountain City")
            return true
        end
        if PX.Move.target then PX.stopMove() end
        PX.Quest3000.interactNearby(r, cfg.interactDist)
        if VIM then
            safe(function()
                VIM:SendKeyEvent(true, Enum.KeyCode.E, false, game)
                task.wait(0.8)
                VIM:SendKeyEvent(false, Enum.KeyCode.E, false, game)
            end)
        end
        PX.setAction("Combat V2: Full Moon -> Giu [E]")
        return true
    end
    -- Priority 2: Hunt Awakened / First Sea bosses
    local bp, bm = PX.Quest3000.findBoss()
    if bp and bm then
        if not PX.farmApproach(r, bp, bm, function()
            local p2 = PX.Quest3000.findBoss()
            return p2 and p2.Position or nil
        end) then
            PX.setAction("Combat V2 Boss: " .. tostring(bm.Name))
            PX.doAttack(F.Weapon)
            if F.Skill then PX.doSkill(F.Weapon) end
        end
        return true
    end
    return PX.Quest3000.step(r)
end

--====================== [PX-PATCH v6.5] AUTO YORU V2 / V3 MODULE ======================
PX.Yoru = {
    v2 = { stage = 1, stageT = 0, retries = 0, lastPos = nil, stuckT = 0, done = false, status = "Idle" },
    v3 = { stuckT = 0, lastPos = nil, done = false, status = "Idle" },
}

function PX.Yoru.findDarkBlade()
    local names = PX.CFG.YORU_V2.weaponNames
    for _, src in ipairs({ PX.char(), plr and plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if t:IsA("Tool") then
                    local low = string.lower(t.Name)
                    for _, wn in ipairs(names) do
                        if low:find(string.lower(wn), 1, true) then return t end
                    end
                end
            end
        end
    end
    return nil
end

function PX.Yoru.hasFist()
    local target = string.lower(PX.CFG.YORU_V3.itemName)
    for _, src in ipairs({ PX.char(), plr and plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if t:IsA("Tool") and string.lower(t.Name):find(target, 1, true) then
                    return t
                end
            end
        end
    end
    return nil
end

function PX.Yoru.resetV2()
    PX.Yoru.v2 = { stage = 1, stageT = 0, retries = 0, lastPos = nil, stuckT = 0, done = false, status = "Starting..." }
end

function PX.Yoru.resetV3()
    PX.Yoru.v3 = { stuckT = 0, lastPos = nil, done = false, status = "Starting..." }
end

-- Sweep nearby Love Letter touch parts / prompts after Dark Blade [Z]
function PX.Yoru.collectNearbyLetters(r, radius)
    if not r then return end
    local rad = radius or PX.CFG.YORU_V2.letterRadius
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local low = string.lower(obj.Name)
            if (low:find("letter", 1, true) or low:find("love", 1, true)) and (obj.Position - r.Position).Magnitude <= rad then
                if type(firetouchinterest) == "function" then
                    safe(function()
                        firetouchinterest(obj, r, 0)
                        task.wait(0.05)
                        firetouchinterest(obj, r, 1)
                    end)
                end
            end
        end
    end
    PX.Quest3000.interactNearby(r, rad)
end

function PX.Yoru.stepV2(r)
    if not r then return false end
    local cfg = PX.CFG.YORU_V2
    local st = PX.Yoru.v2
    if PX.getSea() ~= cfg.requiredSea then
        st.status = "Can ve Sea 1"
        PX.setAction("Yoru V2: Can ve Sea 1")
        return false
    end
    local db = PX.Yoru.findDarkBlade()
    if not db then
        st.status = "Khong tim thay Dark Blade"
        PX.setAction("Yoru V2: Khong tim thay Dark Blade trong tui!")
        return false
    end
    local wp = cfg.waypoints[st.stage]
    if not wp then
        st.done = true
        st.status = "Hoan thanh!"
        F.AutoYoruV2 = false
        PX.stopMove()
        PX.syncAll()
        PX.toast("Yoru V2 flow completed - auto stopped!", "ok")
        return true
    end

    -- Stuck / timeout retry guard
    local now = os.clock()
    if not st.lastPos or (r.Position - st.lastPos).Magnitude > 8 then
        st.lastPos = r.Position
        st.stuckT = now
    elseif (now - st.stuckT) >= cfg.stepTimeout then
        st.stuckT = now
        st.retries = st.retries + 1
        PX.stopMove()
        if st.retries > cfg.maxRetries then
            st.retries = 0
            st.stage = st.stage + 1
            PX.setAction("Yoru V2: Qua thoi gian -> sang buoc " .. st.stage)
            return true
        end
        PX.setAction(string.format("Yoru V2: Retry %d/%d tai %s", st.retries, cfg.maxRetries, wp.label))
        return true
    end

    local dest = (wp.npc and PX.findNPCPos(wp.npc, wp.pos)) or wp.pos
    local dist = (dest - r.Position).Magnitude
    if dist > 26 then
        if not PX.Move.target then
            PX.routeTo(dest, { label = "Yoru V2: " .. wp.label, yOff = 6 })
        end
        st.status = string.format("[%d/%d] -> %s (%dm)", st.stage, #cfg.waypoints, wp.label, math.floor(dist))
        PX.setAction("Yoru V2 " .. st.status)
        return true
    end

    if PX.Move.target then PX.stopMove() end
    if st.stageT == 0 then st.stageT = now end

    if wp.kind == "npc" then
        PX.invoke("SonQuest", "Talk")
        PX.Quest3000.interactNearby(r, 28)
        st.status = string.format("[%d/%d] Noi chuyen: %s", st.stage, #cfg.waypoints, wp.label)
        PX.setAction("Yoru V2: " .. wp.label)
        if (now - st.stageT) >= 1.5 then
            st.stageT, st.retries = 0, 0
            st.stage = st.stage + 1
        end
    else
        local h = PX.hum()
        if h and db.Parent ~= PX.char() then safe(function() h:EquipTool(db) end) end
        PX.pressKey(Enum.KeyCode.Z)
        task.wait(0.35)
        PX.Yoru.collectNearbyLetters(r, cfg.letterRadius)
        st.status = string.format("[%d/%d] Dark Blade Z: %s", st.stage, #cfg.waypoints, wp.label)
        PX.setAction("Yoru V2: " .. wp.label)
        if (now - st.stageT) >= 2.0 then
            st.stageT, st.retries = 0, 0
            st.stage = st.stage + 1
        end
    end
    return true
end

function PX.Yoru.spawnDarkbeard()
    if PX.getSea() ~= PX.CFG.YORU_V3.requiredSea then
        PX.toast("Can sang Sea 2 de Spawn Darkbeard!", "err")
        return
    end
    local fist = PX.Yoru.hasFist()
    if not fist then
        PX.toast("Chua co Fist of Darkness trong tui!", "err")
        return
    end
    local r = PX.hrp()
    local altar = PX.CFG.YORU_V3.arenaAltarPos
    if r and (altar - r.Position).Magnitude > 25 then
        PX.routeTo(altar, { label = "Dark Arena Altar", yOff = 6 })
        PX.toast("Dang bay toi Dark Arena...", "ok")
        return
    end
    local h = PX.hum()
    if h then safe(function() h:EquipTool(fist) end) end
    if r then PX.Quest3000.interactNearby(r, 30) end
    PX.toast("Da kich hoat Dark Arena Altar!", "ok")
end

function PX.Yoru.stepV3(r)
    if not r then return false end
    local cfg = PX.CFG.YORU_V3
    local st = PX.Yoru.v3
    if PX.getSea() ~= cfg.requiredSea then
        st.status = "Can sang Sea 2"
        PX.setAction("Yoru V3: Can sang Sea 2")
        return false
    end

    local fist = PX.Yoru.hasFist()
    local darkbeard = PX.nearestMobAny(12000, { cfg.bossName })

    -- Stage 1: No Fist of Darkness yet -> farm Sea Beasts first, fallback to chests
    if not fist then
        local sb, sbd, sbm = PX.findSeaEvent()
        if sb then
            st.status = "Farm Fist (Sea Event)"
            local hoverY = math.max(F.SeaHeight or 42, 24)
            if (sbd or 999) > hoverY + 32 then
                PX.clearHold()
                if not PX.Move.target then PX.routeTo(sb.Position, { label = "Sea Event (Fist)", yOff = hoverY }) end
            else
                if PX.Move.target then PX.stopMove() end
                PX.Hold.part, PX.Hold.model, PX.Hold.customY = sb, sbm, hoverY
                PX.doSeaCombat()
            end
            PX.setAction("Yoru V3: Farm Fist (Sea Beast)")
            return true
        end
        local chests = PX.findChests()
        local c = chests and chests[1]
        if c then
            st.status = "Farm Fist (Ruong)"
            if (c.pos - r.Position).Magnitude > 14 then
                if not PX.Move.target then PX.routeTo(c.pos, { label = "Chest (Fist)", yOff = 2 }) end
            else
                if PX.Move.target then PX.stopMove() end
                PX.openChest(c)
            end
            PX.setAction("Yoru V3: Farm Fist (Ruong)")
            return true
        end
        st.status = "Cho Sea Beast / Ruong..."
        PX.setAction("Yoru V3: Cho Sea Beast / Ruong de farm Fist")
        return true
    end

    -- Stage 2: Have Fist, waiting for Darkbeard to spawn
    if not darkbeard then
        local hover = cfg.safeHoverPos
        if (hover - r.Position).Magnitude > 22 then
            if not PX.Move.target then PX.routeTo(hover, { label = "Yoru V3 Safe Hover", yOff = 0 }) end
        elseif PX.Move.target then
            PX.stopMove()
        end
        st.status = "Co Fist! Cho Darkbeard (can 2 Fist)"
        PX.setAction("Yoru V3: Co Fist - hover an toan cho Darkbeard")
        return true
    end

    -- Stage 3: Have Fist AND Darkbeard is alive -> unequip all tools & trigger Graveyard secret door
    local doorPos = PX.findNPCPos({ "rip_indra" }, cfg.secretDoorPos) or cfg.secretDoorPos
    if (doorPos - r.Position).Magnitude > 24 then
        if not PX.Move.target then
            PX.routeTo(doorPos, { label = "Graveyard Secret Door", yOff = 4 })
        end
        st.status = "Darkbeard LIVE -> bay toi Cua Bi Mat"
        PX.setAction("Yoru V3: Bay toi Cua Bi Mat (Graveyard)")
        return true
    end
    if PX.Move.target then PX.stopMove() end
    local h = PX.hum()
    if h then safe(function() h:UnequipTools() end) end
    local fired = PX.Quest3000.interactNearby(r, 45)
    st.status = "Kich hoat Cua Bi Mat (tay khong)!"
    PX.setAction("Yoru V3: Mo Cua Bi Mat Slayer Skin...")
    if fired > 0 then
        -- Check completion message/title asynchronously
        local gotSlayer = safe(function()
            local pg = plr and plr:FindFirstChild("PlayerGui")
            if not pg then return false end
            for _, d in ipairs(pg:GetDescendants()) do
                if d:IsA("TextLabel") and d.Visible and tostring(d.Text):upper():find("NEW SLAYER", 1, true) then
                    return true
                end
            end
            return false
        end)
        if gotSlayer then
            st.done = true
            st.status = "Hoan thanh Slayer Skin!"
            F.AutoYoruV3 = false
            PX.syncAll()
            PX.toast("Yoru V3 (Slayer Skin) completed - auto stopped!", "ok")
        end
    end
    return true
end

--====================== [PX-PATCH v6.9] TIKI OUTPOST POT SMASHER & TYRANT BOSS ======================
PX.TikiBoss = {
    state = {
        status = "Idle",
        eyes = 0,
        curPot = nil,
        curPotStartT = 0,
        potCooldown = {},
        forcePots = false,
        forceStartT = 0,
    },
}

function PX.TikiBoss.findBoss()
    local folder = PX.enemiesFolder()
    if not folder then return nil, nil end
    for _, m in ipairs(folder:GetChildren()) do
        if m:IsA("Model") and PX.isAliveModel(m) then
            local low = string.lower(m.Name)
            for _, bn in ipairs(PX.CFG.TIKI_BOSS.bossNames) do
                if low:find(string.lower(bn), 1, true) then
                    local p = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
                    if p then return p, m end
                end
            end
        end
    end
    return nil, nil
end

function PX.TikiBoss.countEyes()
    local count = 0
    safe(function()
        local map = workspace:FindFirstChild("Map")
        local tiki = map and map:FindFirstChild("TikiOutpost")
        if not tiki then return end
        for _, obj in ipairs(tiki:GetDescendants()) do
            if obj:IsA("BasePart") then
                local low = string.lower(obj.Name)
                if low:find("eye", 1, true) then
                    local col = obj.Color
                    local isLit = (obj.Material == Enum.Material.Neon) or (col.R > 0.65 and col.G < 0.45)
                    if isLit then count = count + 1 end
                end
            end
        end
    end)
    count = math.clamp(count, 0, 4)
    PX.TikiBoss.state.eyes = count
    return count
end

-- Word-boundary matcher so "Spot" / "Outpost" never false-match as a pot
function PX.TikiBoss.isPotName(s)
    local low = string.lower(tostring(s or ""))
    if low == "" then return false end
    for _, pat in ipairs({
        "%f[%a]pots?%f[%A]",
        "%f[%a]jars?%f[%A]",
        "%f[%a]vases?%f[%A]",
        "%f[%a]urns?%f[%A]",
        "%f[%a]vessels?%f[%A]",
        "claypot", "amphora", "chum", "breakable",
    }) do
        if low:find(pat) then return true end
    end
    return false
end

function PX.TikiBoss.scanPots()
    local out, seenModel = {}, {}
    safe(function()
        local map = workspace:FindFirstChild("Map")
        local tiki = map and map:FindFirstChild("TikiOutpost")
        if not tiki then return end
        for _, obj in ipairs(tiki:GetDescendants()) do
            local key = nil
            local part = nil
            if obj:IsA("BasePart") then
                local par = obj.Parent
                if PX.TikiBoss.isPotName(obj.Name) or (par and PX.TikiBoss.isPotName(par.Name)) then
                    if obj.Transparency < 0.85 and obj.Size.Magnitude > 0.5 and obj.Size.Magnitude < 32 then
                        key = (par and par:IsA("Model") and par ~= tiki) and par or obj
                        part = obj
                    end
                end
            elseif obj:IsA("Model") and PX.TikiBoss.isPotName(obj.Name) then
                local p = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
                if p and p.Transparency < 0.85 and p.Size.Magnitude > 0.5 and p.Size.Magnitude < 32 then
                    key = obj
                    part = p
                end
            end
            if key and part and not seenModel[key] then
                seenModel[key] = true
                out[#out + 1] = part
            end
        end
    end)
    return out
end

function PX.TikiBoss.pickNextPot(r)
    local st = PX.TikiBoss.state
    local now = os.clock()
    st.potCooldown = st.potCooldown or {}
    for p, exp in pairs(st.potCooldown) do
        if now >= exp or not p or not p.Parent then st.potCooldown[p] = nil end
    end
    local pots = PX.TikiBoss.scanPots()
    if #pots == 0 then return nil, 0 end

    local best, bestD = nil, math.huge
    for _, p in ipairs(pots) do
        if not st.potCooldown[p] and p.Parent and p.Transparency < 0.85 then
            local d = r and (p.Position - r.Position).Magnitude or 0
            if d < bestD then best, bestD = p, d end
        end
    end
    -- Second/third pass for 3x pot smashing requirement when eyes >= 4 or forcePots is active
    if not best then
        st.potCooldown = {}
        for _, p in ipairs(pots) do
            if p.Parent and p.Transparency < 0.85 then
                local d = r and (p.Position - r.Position).Magnitude or 0
                if d < bestD then best, bestD = p, d end
            end
        end
    end
    return best, #pots
end

function PX.TikiBoss.step(r)
    if not r then return false end
    local cfg = PX.CFG.TIKI_BOSS
    local st = PX.TikiBoss.state
    if PX.getSea() ~= cfg.requiredSea then
        st.status = "Can sang Sea 3"
        PX.setAction("Tiki Boss: Can sang Sea 3")
        return false
    end

    -- Priority 1: Fight Tyrant of the Skies stationary in 1 spot if spawned
    local bp, bm = PX.TikiBoss.findBoss()
    if bp and bm then
        st.forcePots = false
        st.curPot = nil
        st.status = "Fighting " .. tostring(bm.Name)
        if not PX.farmApproach(r, bp, bm, nil, "__TYRANT__", bp.Position) then
            PX.setAction("Tiki Boss: " .. tostring(bm.Name))
            PX.doAttack(F.Weapon)
            if F.Skill then PX.doSkill(F.Weapon) end
        end
        return true
    end

    -- Priority 2: Smash every arena pot at close range (eyes >= 4 or manual forcePots)
    local eyes = PX.TikiBoss.countEyes()
    if (F.AutoBreakTikiPots and eyes >= 4) or st.forcePots then
        if st.forcePots and eyes < 4 and st.forceStartT and (os.clock() - st.forceStartT) >= 25 then
            st.forcePots = false
            st.curPot = nil
        else
            local pot = st.curPot
            if not pot or not pot.Parent or pot.Transparency >= 0.85 then
                local np, total = PX.TikiBoss.pickNextPot(r)
                st.curPot = np
                st.curPotStartT = os.clock()
                pot = np
                if not pot and (cfg.arenaPos - r.Position).Magnitude > 60 then
                    PX.clearHold()
                    if not PX.Move.target then
                        PX.routeTo(cfg.arenaPos, { label = "Tiki Arena (Chum)", yOff = 6 })
                    end
                    st.status = "Bay ve san Tiki quet chum..."
                    PX.setAction("Tiki Boss: Bay ve san quet chum...")
                    return true
                end
                if not pot and total == 0 and st.forcePots then
                    st.forcePots = false
                end
            end

            if pot then
                local dPot = (pot.Position - r.Position).Magnitude
                if dPot > 16 then
                    PX.clearHold()
                    if not PX.Move.target then
                        PX.routeTo(pot.Position + Vector3.new(0, 3, 0), { label = "Chum Tiki", yOff = 0 })
                    end
                    st.status = string.format("Toi chum Tiki (%dm)", math.floor(dPot))
                    PX.setAction("Tiki Boss -> Toi chum (" .. math.floor(dPot) .. "m)")
                    return true
                end

                if PX.Move.target then PX.stopMove() end
                PX.clearHold()
                local stand = pot.Position + Vector3.new(0, 2.6, 2.2)
                safe(function()
                    r.CFrame = CFrame.lookAt(stand, pot.Position)
                    r.AssemblyLinearVelocity = Vector3.zero
                    r.AssemblyAngularVelocity = Vector3.zero
                end)
                PX.equipTool(F.Weapon)
                local tool = PX.char() and PX.char():FindFirstChildOfClass("Tool")
                if tool then safe(function() tool:Activate() end) end
                if VU then
                    safe(function()
                        local cam = workspace.CurrentCamera
                        local vp = cam and cam.ViewportSize or Vector2.new(800, 600)
                        VU:CaptureController()
                        VU:ClickButton1(Vector2.new(vp.X / 2, vp.Y / 2))
                    end)
                end
                PX.doAttack(F.Weapon)
                PX.doSkill(F.Weapon)
                st.status = "Dang pha chum trieu hoi..."
                PX.setAction("Tiki Boss: Pha chum trieu hoi...")

                if (not pot.Parent) or pot.Transparency >= 0.85 or (os.clock() - (st.curPotStartT or 0)) >= (cfg.potHitDuration or 1.8) then
                    st.potCooldown = st.potCooldown or {}
                    st.potCooldown[pot] = os.clock() + (cfg.potCooldownSec or 18)
                    st.curPot = nil
                end
                return true
            end
        end
    end

    -- Priority 3: Farm Tiki mobs stationary in 1 spot to reach 4/4 glowing eyes
    local mp, mm = PX.nearestMobAny(4500, cfg.mobs)
    if not mp then
        PX.clearHold()
        if not PX.Move.target then
            PX.routeTo(cfg.centerPos, { label = "Tiki Outpost", yOff = 22 })
        end
        st.status = string.format("Toi Tiki Outpost (%d/4 eyes)", eyes)
        PX.setAction("Tiki Boss -> Tiki Outpost")
        return true
    end
    st.status = string.format("Farm %s (%d/4 eyes)", tostring(mm and mm.Name or "Tiki Mob"), eyes)
    local camp = PX.campCenterForMob and PX.campCenterForMob(mm and mm.Name) or mp.Position
    if not PX.farmApproach(r, mp, mm, nil, "__TIKI_MOBS__", camp) then
        PX.setAction("Tiki Farm: " .. tostring(mm and mm.Name or "Mob"))
        PX.doAttack(F.Weapon)
        if F.Skill then PX.doSkill(F.Weapon) end
    end
    return true
end

--====================== [PX-PATCH v7.0] CHRISTMAS EVENT MODULE ======================
PX.Christmas = {
    state = {
        status     = "Idle",
        curChimney = nil,
        chimneyCD  = {},
        curBox     = nil,
        boxStartT  = 0,
        boxCD      = {},
        lastGachaT = 0,
        lastSantaT = 0,
        travelT    = 0,
        giftsFound = 0,
        boxesFound = 0,
    },
}

local function PX_matchAnyKW(text, kws)
    local low = string.lower(tostring(text or ""))
    if low == "" then return false end
    for _, kw in ipairs(kws or {}) do
        if low:find(string.lower(kw), 1, true) then return true end
    end
    return false
end

local function PX_interactTarget(r, part, prompt, cd)
    if r and part and part.Parent and type(firetouchinterest) == "function" then
        safe(function()
            firetouchinterest(part, r, 0)
            task.wait(0.04)
            firetouchinterest(part, r, 1)
        end)
    end
    if prompt and prompt.Enabled then
        local ok = safe(function() fireproximityprompt(prompt); return true end)
        if not ok then
            safe(function()
                prompt:InputHoldBegin()
                task.wait(0.1)
                prompt:InputHoldEnd()
            end)
        end
    end
    if cd then
        safe(function()
            if type(fireclickdetector) == "function" then fireclickdetector(cd) else cd:Fire() end
        end)
    end
end

function PX.Christmas.findIsland()
    local kws = PX.CFG.CHRISTMAS.islandKeywords
    local loc = workspace:FindFirstChild("_WorldOrigin")
    local locs = loc and loc:FindFirstChild("Locations")
    if locs then
        for _, v in ipairs(locs:GetChildren()) do
            if PX_matchAnyKW(v.Name, kws) then
                local pos = safe(function() return v:IsA("BasePart") and v.Position or v:GetPivot().Position end)
                if pos then return pos, v end
            end
        end
    end
    local map = workspace:FindFirstChild("Map")
    if map then
        for _, v in ipairs(map:GetChildren()) do
            if PX_matchAnyKW(v.Name, kws) then
                local pos = safe(function() return v:IsA("BasePart") and v.Position or v:GetPivot().Position end)
                if pos then return pos, v end
            end
        end
    end
    return nil, nil
end

function PX.Christmas.travelToNorthPole()
    local now = os.clock()
    PX.Christmas.state.travelT = now
    -- 1. Try clicking the Compass Gift / Sleigh button in PlayerGui
    local clickedGui = false
    safe(function()
        local pg = plr and plr:FindFirstChild("PlayerGui")
        local main = pg and pg:FindFirstChild("Main")
        if not main then return end
        for _, d in ipairs(main:GetDescendants()) do
            if d:IsA("GuiButton") and d.Visible then
                local label = string.lower(tostring(d.Name))
                if d:IsA("TextButton") then label = label .. " " .. string.lower(tostring(d.Text or "")) end
                if label:find("christmas", 1, true) or label:find("northpole", 1, true)
                    or label:find("sleigh", 1, true) or label:find("gift", 1, true) then
                    if type(firesignal) == "function" then
                        safe(function() firesignal(d.MouseButton1Click) end)
                        safe(function() firesignal(d.Activated) end)
                        clickedGui = true
                        break
                    end
                end
            end
        end
    end)
    -- 2. Try holiday travel remotes when available
    local xmasRF = PX.netRemote("RF/ChristmasTeleport")
    if xmasRF and xmasRF:IsA("RemoteFunction") then
        safe(function() xmasRF:InvokeServer() end)
    end
    PX.invoke("Christmas", "Teleport")
    PX.invoke("TravelChristmas")

    -- 3. Fly directly if North Pole island is already loaded in workspace
    local pos = PX.Christmas.findIsland()
    if pos then
        PX.routeTo(pos + Vector3.new(0, 28, 0), { label = "North Pole", yOff = 0 })
        PX.Christmas.state.status = "Dang di toi North Pole..."
        return true
    end
    if clickedGui then
        PX.Christmas.state.status = "Da kich hoat xe tuan loc toi North Pole"
        return true
    end
    PX.Christmas.state.status = "Chua thay su kien North Pole trong server"
    return false
end

function PX.Christmas.findGifts(r)
    local out, seen = {}, {}
    local kws = PX.CFG.CHRISTMAS.giftKeywords
    local function addObj(obj)
        if not obj or not obj.Parent then return end
        local part = obj:IsA("BasePart") and obj
            or obj:FindFirstChild("Handle")
            or (obj:IsA("Model") and obj.PrimaryPart)
            or obj:FindFirstChildWhichIsA("BasePart", true)
        if not part or seen[part] or part.Transparency >= 0.95 then return end
        if part.Size.Magnitude >= 26 then return end
        local hasInteract = obj:IsA("Tool")
            or obj:FindFirstChildWhichIsA("Highlight", true) ~= nil
            or part:FindFirstChildOfClass("TouchTransmitter") ~= nil
            or obj:FindFirstChildWhichIsA("ProximityPrompt", true) ~= nil
            or obj:FindFirstChildWhichIsA("ClickDetector", true) ~= nil
        if not hasInteract then return end
        seen[part] = true
        out[#out + 1] = {
            obj    = obj,
            part   = part,
            pos    = part.Position,
            prompt = obj:FindFirstChildWhichIsA("ProximityPrompt", true),
            cd     = obj:FindFirstChildWhichIsA("ClickDetector", true),
            hasHL  = obj:FindFirstChildWhichIsA("Highlight", true) ~= nil,
        }
    end
    local roots = { workspace, workspace:FindFirstChild("_WorldOrigin") }
    local _, isl = PX.Christmas.findIsland()
    if isl and isl:IsA("Instance") then roots[#roots + 1] = isl end
    for _, root in ipairs(roots) do
        if root then
            local list = (root == workspace) and root:GetChildren() or root:GetDescendants()
            for _, obj in ipairs(list) do
                if (obj:IsA("Tool") or obj:IsA("Model") or obj:IsA("BasePart")) and PX_matchAnyKW(obj.Name, kws) then
                    addObj(obj)
                end
            end
        end
    end
    if r then
        table.sort(out, function(a, b)
            if a.hasHL ~= b.hasHL then return a.hasHL end
            return (a.pos - r.Position).Magnitude < (b.pos - r.Position).Magnitude
        end)
    end
    PX.Christmas.state.giftsFound = #out
    return out
end

function PX.Christmas.findBreakableBoxes(r)
    local st = PX.Christmas.state
    local now = os.clock()
    st.boxCD = st.boxCD or {}
    for p, exp in pairs(st.boxCD) do
        if now >= exp or not p or not p.Parent then st.boxCD[p] = nil end
    end
    local _, isl = PX.Christmas.findIsland()
    if not isl then st.boxesFound = 0; return {} end
    local kws = PX.CFG.CHRISTMAS.giftKeywords
    local out, seen = {}, {}
    safe(function()
        for _, obj in ipairs(isl:GetDescendants()) do
            if (obj:IsA("Model") or obj:IsA("BasePart")) and PX_matchAnyKW(obj.Name, kws) then
                local part = obj:IsA("BasePart") and obj or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
                local key = obj:IsA("Model") and obj or (part and part.Parent:IsA("Model") and part.Parent ~= isl and part.Parent or part)
                if part and key and not seen[key] and not st.boxCD[part] and part.Transparency < 0.85 and part.Size.Magnitude > 0.6 and part.Size.Magnitude < 28 then
                    seen[key] = true
                    out[#out + 1] = part
                end
            end
        end
    end)
    if r then
        table.sort(out, function(a, b) return (a.Position - r.Position).Magnitude < (b.Position - r.Position).Magnitude end)
    end
    st.boxesFound = #out
    return out
end

function PX.Christmas.findChimneys(r)
    local st = PX.Christmas.state
    local now = os.clock()
    st.chimneyCD = st.chimneyCD or {}
    for p, exp in pairs(st.chimneyCD) do
        if now >= exp or not p or not p.Parent then st.chimneyCD[p] = nil end
    end
    local _, isl = PX.Christmas.findIsland()
    if not isl then return {} end
    local kws = PX.CFG.CHRISTMAS.chimneyKeywords
    local out, seen = {}, {}
    safe(function()
        for _, obj in ipairs(isl:GetDescendants()) do
            if (obj:IsA("Model") or obj:IsA("BasePart")) and PX_matchAnyKW(obj.Name, kws) then
                local part = obj:IsA("BasePart") and obj or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
                local key = obj:IsA("Model") and obj or (part and part.Parent:IsA("Model") and part.Parent ~= isl and part.Parent or part)
                if part and key and not seen[key] and not st.chimneyCD[part] then
                    seen[key] = true
                    out[#out + 1] = {
                        part   = part,
                        pos    = part.Position + Vector3.new(0, part.Size.Y * 0.5 + 2.5, 0),
                        prompt = (key ~= part and key:FindFirstChildWhichIsA("ProximityPrompt", true)) or part:FindFirstChildWhichIsA("ProximityPrompt", true),
                        cd     = (key ~= part and key:FindFirstChildWhichIsA("ClickDetector", true)) or part:FindFirstChildWhichIsA("ClickDetector", true),
                    }
                end
            end
        end
    end)
    if r then
        table.sort(out, function(a, b) return (a.pos - r.Position).Magnitude < (b.pos - r.Position).Magnitude end)
    end
    return out
end

function PX.Christmas.findBoss()
    local folder = PX.enemiesFolder()
    if not folder then return nil, nil end
    local kws = PX.CFG.CHRISTMAS.bossNames
    for _, m in ipairs(folder:GetChildren()) do
        if m:IsA("Model") and PX.isAliveModel(m) and PX_matchAnyKW(m.Name, kws) then
            local p = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
            if p then return p, m end
        end
    end
    return nil, nil
end

function PX.Christmas.findCandyMob(r)
    local folder = PX.enemiesFolder()
    if not folder then return nil, nil end
    local kws = PX.CFG.CHRISTMAS.mobKeywords
    local bestP, bestM, bestD = nil, nil, math.huge
    for _, m in ipairs(folder:GetChildren()) do
        if m:IsA("Model") and PX.isAliveModel(m) then
            local h = m:FindFirstChildOfClass("Humanoid")
            local p = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
            if p and h then
                local isElfAttr = safe(function() return m:GetAttribute("Elf") == true or m:FindFirstChild("Elf") ~= nil end) == true
                if isElfAttr or PX_matchAnyKW(m.Name, kws) or PX_matchAnyKW(h.DisplayName, kws) then
                    local d = r and (p.Position - r.Position).Magnitude or 0
                    if d < bestD then bestP, bestM, bestD = p, m, d end
                end
            end
        end
    end
    return bestP, bestM
end

function PX.Christmas.summonKrampus()
    local npcPos = PX.findNPCPos(PX.CFG.CHRISTMAS.treeElfNames)
    local r = PX.hrp()
    if npcPos and r and (npcPos - r.Position).Magnitude > 28 then
        PX.routeTo(npcPos, { label = "Tree Elf (Krampus)", yOff = 4 })
        PX.Christmas.state.status = "Dang bay toi Tree Elf..."
        return false
    end
    if r and PX.Quest3000 and PX.Quest3000.interactNearby then
        safe(function() PX.Quest3000.interactNearby(r, 42) end)
    end
    safe(function()
        local pg = plr and plr:FindFirstChild("PlayerGui")
        local main = pg and pg:FindFirstChild("Main")
        local dlg = main and main:FindFirstChild("Dialogue")
        if dlg and dlg.Visible and type(firesignal) == "function" then
            local opt1 = dlg:FindFirstChild("Option1", true)
            if opt1 and opt1:IsA("GuiButton") then
                safe(function() firesignal(opt1.MouseButton1Click) end)
                safe(function() firesignal(opt1.Activated) end)
            end
        end
    end)
    PX.invoke("Candies", "Krampus")
    PX.Christmas.state.status = "Da goi lenh trieu hoi Krampus"
    return true
end

function PX.Christmas.rollGacha()
    PX.invoke("Candies", "Gacha")
    PX.invoke("ChristmasGacha")
    PX.invoke("Candies", "Buy", "Gacha")
    local r = PX.hrp()
    if r and PX.Quest3000 and PX.Quest3000.interactNearby then
        safe(function() PX.Quest3000.interactNearby(r, 25) end)
    end
    PX.Christmas.state.status = "Da quay Festive Winter Gacha"
end

function PX.Christmas.step(r)
    if not r then return false end
    local cfg = PX.CFG.CHRISTMAS
    local st = PX.Christmas.state
    local now = os.clock()

    if F.AutoXmasGacha and (now - (st.lastGachaT or 0)) >= cfg.gachaInterval then
        st.lastGachaT = now
        task.spawn(PX.Christmas.rollGacha)
    end

    -- Priority 1: Collect dropped Gifts / Presents
    if F.AutoXmasGifts then
        local gifts = PX.Christmas.findGifts(r)
        local g = gifts and gifts[1]
        if g then
            local dg = (g.pos - r.Position).Magnitude
            if dg > 12 then
                PX.clearHold()
                if not PX.Move.target then
                    PX.routeTo(g.pos, { label = "Qua Giang Sinh", yOff = 2 })
                end
                st.status = string.format("Toi qua Giang Sinh (%dm)", math.floor(dg))
                PX.setAction("Xmas -> Qua (" .. math.floor(dg) .. "m)")
                return true
            end
            if PX.Move.target then PX.stopMove() end
            PX_interactTarget(r, g.part, g.prompt, g.cd)
            if F.AutoStoreFruit then task.delay(0.4, PX.autoStoreFruits) end
            st.status = "Da nhat qua Giang Sinh!"
            PX.setAction("Xmas: Nhat qua...")
            return true
        end
    end

    -- Priority 2: Fight Krampus boss stationary in 1 spot
    if F.AutoXmasKrampus then
        local bp, bm = PX.Christmas.findBoss()
        if bp and bm then
            st.status = "Danh Krampus: " .. tostring(bm.Name)
            if not PX.farmApproach(r, bp, bm, nil, "__KRAMPUS__", bp.Position) then
                PX.setAction("Xmas Boss: " .. tostring(bm.Name))
                PX.doAttack(F.Weapon)
                if F.Skill then PX.doSkill(F.Weapon) end
            end
            return true
        end
    end

    local islPos = PX.Christmas.findIsland()

    -- Priority 3: Santa Chimney Gift Deliveries (8 chimneys)
    if F.AutoXmasChimney and islPos then
        local chimneys = PX.Christmas.findChimneys(r)
        if #chimneys > 0 then
            local santaPos = PX.findNPCPos(cfg.santaNames)
            if santaPos and (now - (st.lastSantaT or 0)) >= 45 then
                if (santaPos - r.Position).Magnitude > 22 then
                    PX.clearHold()
                    if not PX.Move.target then PX.routeTo(santaPos, { label = "Santa Claus", yOff = 4 }) end
                    st.status = "Toi gap Santa nhan qua..."
                    PX.setAction("Xmas -> Santa Claus")
                    return true
                end
                if PX.Move.target then PX.stopMove() end
                if PX.Quest3000 and PX.Quest3000.interactNearby then
                    safe(function() PX.Quest3000.interactNearby(r, 32) end)
                end
                PX.invoke("Santa", "Quest")
                st.lastSantaT = now
                return true
            end
            local ch = chimneys[1]
            if (ch.pos - r.Position).Magnitude > 14 then
                PX.clearHold()
                if not PX.Move.target then PX.routeTo(ch.pos, { label = "Ong khoi Giang Sinh", yOff = 2 }) end
                st.status = "Giao qua ong khoi..."
                PX.setAction("Xmas -> Ong khoi")
                return true
            end
            if PX.Move.target then PX.stopMove() end
            safe(function()
                r.CFrame = CFrame.new(ch.pos)
                r.AssemblyLinearVelocity = Vector3.zero
            end)
            PX_interactTarget(r, ch.part, ch.prompt, ch.cd)
            st.chimneyCD[ch.part] = now + (cfg.chimneyCooldownSec or 35)
            st.status = "Da giao qua 1 ong khoi!"
            PX.setAction("Xmas: Giao qua ong khoi")
            return true
        end
    end

    -- Priority 4: Break Gift Boxes & Farm Elf/Candy mobs stationary in 1 spot
    if F.AutoXmasCandy then
        local box = st.curBox
        if not box or not box.Parent or box.Transparency >= 0.85 then
            local boxes = PX.Christmas.findBreakableBoxes(r)
            box = boxes and boxes[1]
            st.curBox = box
            st.boxStartT = now
        end
        if box then
            local db = (box.Position - r.Position).Magnitude
            if db > 16 then
                PX.clearHold()
                if not PX.Move.target then PX.routeTo(box.Position + Vector3.new(0, 3, 0), { label = "Hop qua", yOff = 0 }) end
                st.status = string.format("Toi hop qua (%dm)", math.floor(db))
                PX.setAction("Xmas -> Hop qua (" .. math.floor(db) .. "m)")
                return true
            end
            if PX.Move.target then PX.stopMove() end
            PX.clearHold()
            local stand = box.Position + Vector3.new(0, 2.5, 2.2)
            safe(function()
                r.CFrame = CFrame.lookAt(stand, box.Position)
                r.AssemblyLinearVelocity = Vector3.zero
                r.AssemblyAngularVelocity = Vector3.zero
            end)
            PX.doAttack(F.Weapon)
            if F.Skill then PX.doSkill(F.Weapon) end
            st.status = "Dang mo/pha hop qua..."
            PX.setAction("Xmas: Pha hop qua...")
            if (not box.Parent) or box.Transparency >= 0.85 or (now - (st.boxStartT or 0)) >= (cfg.boxHitDuration or 1.6) then
                st.boxCD[box] = now + (cfg.boxCooldownSec or 16)
                st.curBox = nil
            end
            return true
        end

        local mp, mm = PX.Christmas.findCandyMob(r)
        if mp and mm then
            st.status = "Farm kẹo: " .. tostring(mm.Name)
            if not PX.farmApproach(r, mp, mm, nil, "__XMAS_MOB__", mp.Position) then
                PX.setAction("Xmas Candy: " .. tostring(mm.Name))
                PX.doAttack(F.Weapon)
                if F.Skill then PX.doSkill(F.Weapon) end
            end
            return true
        end
    end

    -- Fallback: travel to North Pole if event island not loaded / no target nearby
    if (now - (st.travelT or 0)) >= 8 then
        PX.Christmas.travelToNorthPole()
    else
        st.status = islPos and "Cho qua / quai tai North Pole..." or "Cho su kien Giang Sinh..."
        PX.setAction("Xmas: " .. st.status)
    end
    return true
end

--====================== [PX-PATCH v7.0] VOLCANO / PREHISTORIC ISLAND MODULE ======================
PX.VOLCANO_WEAPONS = { "Auto (Skull Guitar)", "Gun", "Blox Fruit", "Sword", "Melee" }
PX.Volcano = {
    state = {
        status      = "Idle",
        curCrack    = nil,
        crackStartT = 0,
        crackCD     = {},
        startedT    = 0,
        noBoatWarnT = 0,
        cracksLeft  = 0,
        rewardsLeft = 0,
    },
}

function PX.Volcano.findIsland()
    local pos, inst = PX.findSpecialIsland("prehistoric")
    if pos and inst then return pos, inst end
    local kws = PX.CFG.VOLCANO.islandKeywords
    local map = workspace:FindFirstChild("Map")
    if map then
        for _, v in ipairs(map:GetChildren()) do
            if PX_matchAnyKW(v.Name, kws) then
                local p = safe(function() return v:IsA("BasePart") and v.Position or v:GetPivot().Position end)
                if p then return p, v end
            end
        end
    end
    return nil, nil
end

function PX.Volcano.findRelic(isl)
    local kws = PX.CFG.VOLCANO.relicKeywords
    local roots = {}
    if isl and isl:IsA("Instance") then roots[#roots + 1] = isl end
    local map = workspace:FindFirstChild("Map")
    if map then
        local pre = map:FindFirstChild("PrehistoricIsland") or map:FindFirstChild("Prehistoric Island")
        if pre and pre ~= isl then roots[#roots + 1] = pre end
    end
    local bestPart, bestPrompt, bestCD = nil, nil, nil
    for _, root in ipairs(roots) do
        safe(function()
            for _, obj in ipairs(root:GetDescendants()) do
                if (obj:IsA("Model") or obj:IsA("BasePart")) and PX_matchAnyKW(obj.Name, kws) then
                    local p = obj:IsA("BasePart") and obj or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
                    local pr = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
                    local cd = obj:FindFirstChildWhichIsA("ClickDetector", true)
                    if p then
                        if pr or cd then
                            bestPart, bestPrompt, bestCD = p, pr, cd
                            return
                        elseif not bestPart then
                            bestPart = p
                        end
                    end
                end
            end
        end)
        if bestPrompt or bestCD then break end
    end
    return bestPart, bestPrompt, bestCD
end

function PX.Volcano.findRewards(isl, r)
    local kws = PX.CFG.VOLCANO.rewardKeywords
    local out, seen = {}, {}
    local roots = { workspace }
    if isl and isl:IsA("Instance") then roots[#roots + 1] = isl end
    for _, root in ipairs(roots) do
        if root then
            local list = (root == workspace) and root:GetChildren() or root:GetDescendants()
            for _, obj in ipairs(list) do
                if (obj:IsA("Tool") or obj:IsA("Model") or obj:IsA("BasePart")) and PX_matchAnyKW(obj.Name, kws) then
                    local part = obj:IsA("BasePart") and obj
                        or obj:FindFirstChild("Handle")
                        or (obj:IsA("Model") and obj.PrimaryPart)
                        or obj:FindFirstChildWhichIsA("BasePart", true)
                    if part and not seen[part] and part.Transparency < 0.9 and part.Size.Magnitude < 20 then
                        seen[part] = true
                        out[#out + 1] = {
                            part   = part,
                            pos    = part.Position,
                            prompt = obj:FindFirstChildWhichIsA("ProximityPrompt", true),
                            cd     = obj:FindFirstChildWhichIsA("ClickDetector", true),
                        }
                    end
                end
            end
        end
    end
    if r then
        table.sort(out, function(a, b) return (a.pos - r.Position).Magnitude < (b.pos - r.Position).Magnitude end)
    end
    PX.Volcano.state.rewardsLeft = #out
    return out
end

function PX.Volcano.findCracks(isl, r)
    local st = PX.Volcano.state
    local now = os.clock()
    st.crackCD = st.crackCD or {}
    for p, exp in pairs(st.crackCD) do
        if now >= exp or not p or not p.Parent then st.crackCD[p] = nil end
    end
    if not isl or not isl:IsA("Instance") then st.cracksLeft = 0; return {} end
    local kws = PX.CFG.VOLCANO.crackKeywords
    local out, seen = {}, {}
    safe(function()
        for _, obj in ipairs(isl:GetDescendants()) do
            if obj:IsA("BasePart") and not st.crackCD[obj] and obj.Transparency < 0.85 then
                local named = PX_matchAnyKW(obj.Name, kws) or (obj.Parent and PX_matchAnyKW(obj.Parent.Name, kws))
                local col = obj.Color
                local glowingOrange = (obj.Material == Enum.Material.Neon) and (col.R > 0.65 and col.G < 0.55)
                if (named or glowingOrange) and obj.Size.Magnitude > 0.5 and obj.Size.Magnitude < 35 and not seen[obj] then
                    seen[obj] = true
                    out[#out + 1] = obj
                end
            end
        end
    end)
    if r then
        table.sort(out, function(a, b) return (a.Position - r.Position).Magnitude < (b.Position - r.Position).Magnitude end)
    end
    st.cracksLeft = #out
    return out
end

function PX.Volcano.findGolem(relicPos)
    local folder = PX.enemiesFolder()
    if not folder then return nil, nil end
    local kws = PX.CFG.VOLCANO.golemNames
    local bestP, bestM, bestD = nil, nil, math.huge
    for _, m in ipairs(folder:GetChildren()) do
        if m:IsA("Model") and PX.isAliveModel(m) and PX_matchAnyKW(m.Name, kws) then
            local p = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
            if p then
                local d = relicPos and (p.Position - relicPos).Magnitude or 0
                if d < bestD then bestP, bestM, bestD = p, m, d end
            end
        end
    end
    return bestP, bestM
end

function PX.Volcano.equipCrackWeapon()
    local choice = tostring(F.VolcanoWeapon or "Auto (Skull Guitar)")
    if choice == "Auto (Skull Guitar)" then
        local sgTool = PX.findToolByNames({ "Skull Guitar", "Soul Guitar", "Đàn Đầu Lâu" })
        if sgTool then
            local h = PX.hum()
            if h then safe(function() h:EquipTool(sgTool) end) end
            return sgTool
        end
        return PX.equipTool("Blox Fruit") or PX.equipTool(F.Weapon)
    end
    return PX.equipTool(choice)
end

function PX.Volcano.safeStandPos(targetPos, islPos)
    local offset = Vector3.new(0, 2.5, 9)
    local stand = targetPos + offset
    if islPos then
        local maxY = islPos.Y + (PX.CFG.VOLCANO.safeRoofOffset or 88)
        if stand.Y > maxY then stand = Vector3.new(stand.X, maxY, stand.Z) end
    end
    return stand
end

function PX.Volcano.step(r)
    if not r then return false end
    local cfg = PX.CFG.VOLCANO
    local st = PX.Volcano.state
    if PX.getSea() ~= cfg.requiredSea then
        st.status = "Can sang Sea 3"
        PX.setAction("Volcano: Can sang Sea 3")
        return false
    end

    local islPos, islInst = PX.Volcano.findIsland()

    -- Step 1: No Prehistoric Island yet -> auto sail boat to Sea Danger Level 6
    if not islPos then
        if F.AutoVolcanoSail then
            local _, seat = PX.findMyBoat()
            local h = PX.hum()
            if not seat or not h then
                st.status = "Can mua thuyen de ra Sea Danger 6"
                PX.setAction("Volcano: Can mua thuyen!")
                if (os.clock() - (st.noBoatWarnT or 0)) >= 20 then
                    st.noBoatWarnT = os.clock()
                    PX.toast("Hay mua 1 thuyen de tu lai ra Sea Danger 6 tim dao Volcano!", "err")
                end
                return true
            end
            if h.SeatPart ~= seat then
                if (seat.Position - r.Position).Magnitude > 14 then
                    if not PX.Move.target then PX.moveTo(seat.Position + Vector3.new(0, 4, 0), F.FlySpeed, nil, 0) end
                    st.status = "Dang quay ve thuyen..."
                    PX.setAction("Volcano -> Thuyen")
                else
                    if PX.Move.target then PX.stopMove() end
                    safe(function() seat:Sit(h) end)
                end
                return true
            end
            local target = cfg.zone6Pos
            if (seat.Position - target).Magnitude > 180 then
                local dir = Vector3.new(target.X - seat.Position.X, 0, target.Z - seat.Position.Z).Unit
                local spd = math.clamp(F.BoatSpeed or 320, 100, 500)
                safe(function()
                    seat.MaxSpeed = spd
                    seat.CFrame = CFrame.new(seat.Position, seat.Position + dir * 20)
                    seat.AssemblyLinearVelocity = dir * math.min(spd, 240)
                end)
                st.status = "Dang lai thuyen ra Sea Danger 6 tim Volcano..."
                PX.setAction("Volcano: Lai thuyen ra Zone 6...")
            else
                st.status = "Dang cho dao Volcano (Prehistoric) xuat hien..."
                PX.setAction("Volcano: Cho dao xuat hien tai Zone 6")
            end
            return true
        end
        st.status = "Chua co dao Prehistoric / Volcano"
        PX.setAction("Volcano: Chua tim thay dao")
        return false
    end

    -- Step 2: Prehistoric Island spawned!
    -- Priority 1: Collect Dragon Eggs & Dinosaur Bones immediately
    if F.AutoVolcanoLoot then
        local rewards = PX.Volcano.findRewards(islInst, r)
        local rew = rewards and rewards[1]
        if rew then
            local dr = (rew.pos - r.Position).Magnitude
            if dr > 12 then
                PX.clearHold()
                if not PX.Move.target then PX.routeTo(rew.pos, { label = "Dragon Egg / Bone", yOff = 2 }) end
                st.status = string.format("Toi nhat Trung/Xuong (%dm)", math.floor(dr))
                PX.setAction("Volcano -> Nhat thuong (" .. math.floor(dr) .. "m)")
                return true
            end
            if PX.Move.target then PX.stopMove() end
            PX_interactTarget(r, rew.part, rew.prompt, rew.cd)
            st.status = "Dang nhat Dragon Egg / Dino Bone!"
            PX.setAction("Volcano: Nhat Dragon Egg / Bone")
            return true
        end
    end

    local relicPart, relicPrompt, relicCD = PX.Volcano.findRelic(islInst)
    local relicPos = (relicPart and relicPart.Position) or islPos

    -- Priority 2: Seal glowing volcanic pressure cracks (stay below lethal roof)
    if F.AutoVolcanoPressure then
        local crack = st.curCrack
        if not crack or not crack.Parent or crack.Transparency >= 0.85 then
            local cracks = PX.Volcano.findCracks(islInst, r)
            crack = cracks and cracks[1]
            st.curCrack = crack
            st.crackStartT = os.clock()
        end
        if crack then
            local stand = PX.Volcano.safeStandPos(crack.Position, islPos)
            local dc = (stand - r.Position).Magnitude
            if dc > 18 then
                PX.clearHold()
                if not PX.Move.target then PX.routeTo(stand, { label = "Vết nứt núi lửa", yOff = 0 }) end
                st.status = string.format("Toi va vet nut (%dm)", math.floor(dc))
                PX.setAction("Volcano -> Vet nut (" .. math.floor(dc) .. "m)")
                return true
            end
            if PX.Move.target then PX.stopMove() end
            PX.clearHold()
            safe(function()
                r.CFrame = CFrame.lookAt(stand, crack.Position)
                r.AssemblyLinearVelocity = Vector3.zero
                r.AssemblyAngularVelocity = Vector3.zero
            end)
            local tool = PX.Volcano.equipCrackWeapon()
            if tool then safe(function() tool:Activate() end) end
            if VU then
                safe(function()
                    local cam = workspace.CurrentCamera
                    local vp = cam and cam.ViewportSize or Vector2.new(800, 600)
                    VU:CaptureController()
                    VU:ClickButton1(Vector2.new(vp.X / 2, vp.Y / 2))
                end)
            end
            PX.pressKey(Enum.KeyCode.Z)
            PX.pressKey(Enum.KeyCode.X)
            PX.pressKey(Enum.KeyCode.C)
            st.status = "Dang han ap suat nui lua..."
            PX.setAction("Volcano: Han vet nut ap suat...")
            if (not crack.Parent) or crack.Transparency >= 0.85 or (os.clock() - (st.crackStartT or 0)) >= (cfg.crackHitDuration or 1.6) then
                st.crackCD[crack] = os.clock() + (cfg.crackCooldownSec or 8)
                st.curCrack = nil
            end
            return true
        end
    end

    -- Priority 3: Defend Relic from Lava Golems stationary in 1 spot
    if F.AutoVolcanoGolems then
        local gp, gm = PX.Volcano.findGolem(relicPos)
        if gp and gm then
            st.status = "Diet Lava Golem bao ve Relic"
            if not PX.farmApproach(r, gp, gm, nil, "__VOLCANO_GOLEM__", gp.Position) then
                PX.setAction("Volcano Golem: " .. tostring(gm.Name))
                PX.doAttack(F.Weapon)
                if F.Skill then PX.doSkill(F.Weapon) end
            end
            return true
        end
    end

    -- Priority 4: Start the 5-minute event at the Fossil Relic & guard above it
    if F.AutoVolcanoStart then
        local dRel = (relicPos - r.Position).Magnitude
        if dRel > 18 then
            PX.clearHold()
            if not PX.Move.target then PX.routeTo(relicPos + Vector3.new(0, 6, 0), { label = "Fossil Relic", yOff = 0 }) end
            st.status = string.format("Toi Fossil Relic (%dm)", math.floor(dRel))
            PX.setAction("Volcano -> Fossil Relic")
            return true
        end
        if PX.Move.target then PX.stopMove() end
        if (os.clock() - (st.startedT or 0)) >= 3 then
            st.startedT = os.clock()
            PX_interactTarget(r, relicPart, relicPrompt, relicCD)
            PX.pressKey(Enum.KeyCode.E)
        end
        st.status = "Dang gac tai Fossil Relic..."
        PX.setAction("Volcano: Gac tai Relic...")
        return true
    end

    st.status = "Da toi dao Prehistoric / Volcano"
    PX.setAction("Volcano: Idle tren dao")
    return true
end

--====================== SEA EVENT v2 & BOAT AUTO-SAIL ======================
PX.SEA_NAMES = { "Sea Beast", "Terrorshark", "Piranha", "Shark", "Sea King", "Kraken", "Leviathan", "Ghost Ship", "Pirate Brigade", "Grand Brigade", "Haunted Ship" }
PX.DANGER_ZONES = {
    ["Zone 2"]             = Vector3.new(-21500, 12, 1800),
    ["Zone 3"]             = Vector3.new(-25000, 12, 2200),
    ["Zone 4"]             = Vector3.new(-28500, 12, 2600),
    ["Zone 5"]             = Vector3.new(-32000, 12, 3000),
    ["Zone 6 (Rough Sea)"] = Vector3.new(-36500, 12, 3400),
}
PX.ZONE_NAMES = { "Zone 2", "Zone 3", "Zone 4", "Zone 5", "Zone 6 (Rough Sea)" }
PX.SEA_TARGETS = { "All", "Sea Beast", "Terrorshark", "Shark & Piranha", "Ghost / Pirate Ship" }
PX.seaWeaponIdx = 0

function PX.isSeaName(n)
    n = tostring(n or "")
    for _, k in ipairs(PX.SEA_NAMES) do
        if string.find(n, k, 1, true) then return true end
    end
    return false
end

function PX.isSeaEventAllowed(name)
    local t = tostring(F.SeaTarget or "All")
    if t == "" or t == "All" then return true end
    local low = string.lower(tostring(name or ""))
    if t == "Sea Beast" then return low:find("sea beast", 1, true) ~= nil or low:find("seabeast", 1, true) ~= nil end
    if t == "Terrorshark" then return low:find("terrorshark", 1, true) ~= nil end
    if t == "Shark & Piranha" then return low:find("piranha", 1, true) ~= nil or low:find("shark", 1, true) ~= nil end
    if t == "Ghost / Pirate Ship" then return low:find("ship", 1, true) ~= nil or low:find("brigade", 1, true) ~= nil end
    return true
end

function PX.findSeaEvent(maxRange)
    local r = PX.hrp()
    if not r then return nil, nil, nil end
    maxRange = maxRange or F.SeaRange or 1200
    local bestPart, bestModel, bestD = nil, nil, maxRange
    for _, folder in ipairs({ workspace:FindFirstChild("SeaBeasts"), PX.enemiesFolder(), workspace }) do
        if folder then
            for _, v in ipairs(folder:GetChildren()) do
                if v:IsA("Model") and PX.isSeaName(v.Name) and PX.isSeaEventAllowed(v.Name) and PX.isAliveModel(v) then
                    local root = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart")
                    if root then
                        local d = (root.Position - r.Position).Magnitude
                        if d < bestD then bestPart, bestModel, bestD = root, v, d end
                    end
                end
            end
        end
    end
    return bestPart, bestD, bestModel
end
PX.findSeaBeast = PX.findSeaEvent

function PX.findMyBoat()
    local boats = workspace:FindFirstChild("Boats")
    if not boats or not plr then return nil end
    local r = PX.hrp()
    local best, bestD = nil, math.huge
    for _, b in ipairs(boats:GetChildren()) do
        if b:IsA("Model") then
            local owner = b:FindFirstChild("Owner")
            local isMine = (owner and tostring(owner.Value) == plr.Name)
            local seat = b:FindFirstChildWhichIsA("VehicleSeat", true)
            if seat then
                if isMine then return b, seat end
                if r then
                    local d = (seat.Position - r.Position).Magnitude
                    if d < bestD then best, bestD = b, d end
                end
            end
        end
    end
    if best then return best, best:FindFirstChildWhichIsA("VehicleSeat", true) end
    return nil, nil
end

function PX.doSeaCombat()
    if F.SeaCycleWeapon then
        PX.seaWeaponIdx = PX.seaWeaponIdx % #PX.WEAPONS + 1
        local w = PX.WEAPONS[PX.seaWeaponIdx]
        PX.doAttack(w)
        PX.doSkill(w)
    else
        PX.doAttack(F.Weapon)
        if F.Skill then PX.doSkill(F.Weapon) end
    end
end

function PX.applyBoatSpeed()
    if not F.BoatSpeedOn then return end
    local h = PX.hum()
    if not h or not h.SeatPart then return end
    local seat = h.SeatPart
    if seat:IsA("VehicleSeat") then
        safe(function() seat.MaxSpeed = math.clamp(F.BoatSpeed or 320, 100, 600) end)
    end
end

function PX.stepAutoSail()
    if not F.AutoSailSea then return false end
    -- Pause automatically if Mirage / Kitsune / Prehistoric Island appears
    if PX.findSpecialIsland("mirage") or PX.findSpecialIsland("kitsune") or PX.findSpecialIsland("prehistoric") then
        PX.setAction("Special Island Spawned!")
        return false
    end
    local _, seat = PX.findMyBoat()
    local r = PX.hrp()
    local h = PX.hum()
    if not seat or not r or not h then return false end
    if h.SeatPart ~= seat then
        if (seat.Position - r.Position).Magnitude > 14 then
            if not PX.Move.target then PX.moveTo(seat.Position + Vector3.new(0, 4, 0), F.FlySpeed, nil, 0) end
            PX.setAction("Return to Boat...")
        else
            if PX.Move.target then PX.stopMove() end
            safe(function() seat:Sit(h) end)
        end
        return true
    end
    local target = PX.DANGER_ZONES[F.SeaZone] or PX.DANGER_ZONES["Zone 6 (Rough Sea)"]
    local boat = seat:FindFirstAncestorOfClass("Model") or seat.Parent
    if boat and (seat.Position - target).Magnitude > 150 then
        local dir = Vector3.new(target.X - seat.Position.X, 0, target.Z - seat.Position.Z).Unit
        local spd = math.clamp(F.BoatSpeed or 320, 100, 500)
        safe(function()
            seat.MaxSpeed = spd
            seat.CFrame = CFrame.new(seat.Position, seat.Position + dir * 20)
            seat.AssemblyLinearVelocity = dir * math.min(spd, 240)
        end)
        PX.setAction("Auto Sail -> " .. tostring(F.SeaZone))
        return true
    end
    return false
end

--====================== PVP ======================
function PX.listPlayerNames()
    local out = { "Nearest" }
    if Players then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= plr then out[#out + 1] = p.Name end
        end
    end
    return out
end

function PX.findPvPTarget(maxRange)
    local r = PX.hrp()
    if not r or not Players then return nil, nil end
    if F.SelectedPlayer and F.SelectedPlayer ~= "" and F.SelectedPlayer ~= "Nearest" then
        local tp = Players:FindFirstChild(F.SelectedPlayer)
        if tp and tp.Character then
            local ph = tp.Character:FindFirstChild("HumanoidRootPart")
            local hh = tp.Character:FindFirstChildOfClass("Humanoid")
            if ph and hh and hh.Health > 0 then
                return ph, (ph.Position - r.Position).Magnitude
            end
        end
    end
    local best, bestD = nil, maxRange or F.PvPRange or 300
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= plr and p.Character then
            local ph = p.Character:FindFirstChild("HumanoidRootPart")
            local hh = p.Character:FindFirstChildOfClass("Humanoid")
            if ph and hh and hh.Health > 0 then
                local d = (ph.Position - r.Position).Magnitude
                if d < bestD then best, bestD = ph, d end
            end
        end
    end
    return best, bestD
end

function PX.behindPlayer(target)
    if not target then return nil end
    return safe(function() return target.CFrame.Position - target.CFrame.LookVector * 6 end)
end

function PX.resetChar()
    safe(function()
        local h = PX.hum()
        if h then h.Health = 0 end
    end)
end

--====================== SERVER HOP / TRAVEL / CODES ======================
function PX.httpGet(url)
    local ok, body = pcall(function() return game:HttpGet(url) end)
    if ok and type(body) == "string" and #body > 10 then return body end
    local req = (type(syn) == "table" and syn.request)
        or (type(fluxus) == "table" and fluxus.request)
        or (type(http) == "table" and http.request)
        or http_request or request
    if type(req) == "function" then
        local ok2, res = pcall(req, { Url = url, Method = "GET" })
        if ok2 and type(res) == "table" and type(res.Body) == "string" then return res.Body end
    end
    return nil
end

-- [PX-PATCH v6.4] Ho tro Lowest Player Server hop
function PX.hopServer(lowestOnly)
    local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
    local body = PX.httpGet(url)
    if not body or not HttpS then return false end
    local data = safe(function() return HttpS:JSONDecode(body) end)
    if type(data) ~= "table" or type(data.data) ~= "table" then return false end
    local cands, bestId, bestPlay = {}, nil, math.huge
    for _, s in ipairs(data.data) do
        local pl = tonumber(s.playing) or 0
        local mx = tonumber(s.maxPlayers) or 12
        if s.id ~= game.JobId and pl >= 1 and pl < mx then
            cands[#cands + 1] = s.id
            if pl < bestPlay then bestPlay, bestId = pl, s.id end
        end
    end
    if #cands == 0 then return false end
    local pick = lowestOnly and bestId or cands[math.random(1, #cands)]
    safe(function() TP:TeleportToPlaceInstance(game.PlaceId, pick, plr) end)
    return true
end

PX.CODES = {
    "KITT_RESET", "SUB2CAPTAINMAUI", "SUB2FER999", "ENYU_IS_PRO", "JCWK",
    "STARCODEHEO", "MAGICBUS", "BLUXXY", "THEGREATACE", "SUB2NOOBMASTER123",
    "SUB2UNCLEKIZARU", "SUB2DAIGROCK", "AXIORE", "TANTAIGAMING", "STRAWHATMAINE",
    "SUB2OFFICIALNOOBIE", "BIGNEWS", "THEGREATACE", "FUDD10_V2", "FUDD10",
    "CHANDLER", "EARN_FRUITS", "FIGHT4FRUIT", "NOEXPLOIT", "NOOB2ADMIN",
    "CODESLIDE", "ADMINHACKED", "ADMINDARES", "LIGHTNINGABUSE", "KITT_RESET",
}
function PX.redeemAllCodes()
    local r = RServ and safe(function() return RServ:FindFirstChild("Redeem", true) end)
    if not r then PX.toast("Khong thay Remote Redeem", "err"); return end
    task.spawn(function()
        local seen = {}
        for _, code in ipairs(PX.CODES) do
            if not seen[code] then
                seen[code] = true
                safe(function() r:InvokeServer(code) end)
                task.wait(0.25)
            end
        end
        PX.toast(F.Lang == "en" and "Finished redeeming codes!" or "Da nhap xong toan bo Code!", "ok")
    end)
end

--====================== CONFIG SAVE / LOAD & WEBHOOK ======================
PX.CONFIG_FILE = "PulseX_Config.json"
PX.CONFIG_KEY  = "PulseX_Config"
PX.CFG_SKIP    = { Action = true, Stop = true }

function PX.cfgTable()
    local t = {}
    for k, v in pairs(F) do
        if not PX.CFG_SKIP[k] then
            local tv = type(v)
            if tv == "boolean" or tv == "number" or tv == "string" then t[k] = v end
        end
    end
    return t
end
function PX.saveConfig()
    local data = (HttpS and safe(function() return HttpS:JSONEncode(PX.cfgTable()) end)) or "{}"
    if type(writefile) == "function" and safe(function() writefile(PX.CONFIG_FILE, data); return true end) then
        return "file"
    end
    if getgenv then getgenv()[PX.CONFIG_KEY] = data; return "memory" end
    return nil
end
function PX.loadConfig()
    local data
    if type(readfile) == "function" then data = safe(function() return readfile(PX.CONFIG_FILE) end) end
    if not data and getgenv then data = getgenv()[PX.CONFIG_KEY] end
    if not data or not HttpS then return false end
    local t = safe(function() return HttpS:JSONDecode(data) end)
    if type(t) ~= "table" then return false end
    for k, v in pairs(t) do
        if F[k] ~= nil and not PX.CFG_SKIP[k] and type(v) == type(F[k]) then F[k] = v end
    end
    F.FlySpeed = math.clamp(tonumber(F.FlySpeed) or 295, 120, 305)
    if F.FlySpeed > 305 then F.FlySpeed = 295 end
    F.FlyHeight = math.clamp(F.FlyHeight or 120, 40, 350)
    -- [PX-PATCH v6.6] Always auto-enable water support, portal routing & submarine on startup
    F.WalkOnWater = true
    F.UsePortal = true
    F.UseSub = true
    F.Height = math.clamp(tonumber(F.Height) or 19, 10, 80)
    if (tonumber(F.BringRing) or 9) == 9 then F.BringRing = 1.2 end
    if (tonumber(F.BringDrop) or 3) == 3 then F.BringDrop = 14 end
    F.ChestDelay = math.clamp(F.ChestDelay or 8, 0, 40)
    F.WindowTrans = math.clamp(tonumber(F.WindowTrans) or 2, 0, 50)
    PX.applyTheme(F.Theme)
    PX.applyWindowTrans(F.WindowTrans)
    PX.setFullbright(F.Fullbright)
    PX.setNoFog(F.NoFog)
    PX.setLowCPU(F.LowCPU)
    if F.NoClip then PX.applyNoClip() else PX.restoreNoClip() end
    PX.syncAll()
    PX.refreshLang()
    return true
end

PX.lastHook = 0
function PX.hook(text, force)
    if not F.HookURL or F.HookURL == "" or not HttpS then return end
    if not force and (os.clock() - PX.lastHook) < 2 then return end
    PX.lastHook = os.clock()
    local url = tostring(F.HookURL):gsub("%s+", "")
    local uid = tostring(F.DiscordUserId or ""):gsub("%D+", "")
    local mention = (uid ~= "") and ("<@" .. uid .. "> ") or ""
    local body = safe(function() return HttpS:JSONEncode({ content = mention .. "**PulseX Hub** | " .. tostring(text) }) end)
    if not body or url == "" then return end
    local fn = (type(syn) == "table" and syn.request)
        or (type(fluxus) == "table" and fluxus.request)
        or (type(http) == "table" and http.request)
        or http_request or request
    if type(fn) == "function" then
        safe(function()
            fn({ Url = url, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = body })
        end)
    end
end
function PX.sendProfileReport()
    local lvl, beli, frag, race = PX.statValue("Level"), PX.statValue("Beli"), PX.statValue("Fragments"), PX.statValue("Race")
    local act = (F.Action ~= "" and F.Action) or "Idle"
    PX.hook(string.format("Profile | Lv.%s | Beli: %s | Frag: %s | Race: %s | Sea %d | Action: %s",
        tostring(lvl), tostring(beli), tostring(frag), tostring(race), PX.getSea(), tostring(act)), true)
end

--====================== IN-PLACE RANDOM FRUIT v3 (ROBUST) ======================
PX.rollingGacha = false

function PX.snapshotFruits()
    local set = {}
    for _, src in ipairs({ PX.char(), plr and plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if PX.isToolKind(t, "Blox Fruit") then
                    set[t.Name] = (set[t.Name] or 0) + 1
                end
            end
        end
    end
    return set
end

function PX.findNewFruit(before)
    local seen = {}
    for _, src in ipairs({ PX.char(), plr and plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if PX.isToolKind(t, "Blox Fruit") then
                    seen[t.Name] = (seen[t.Name] or 0) + 1
                    if seen[t.Name] > (before[t.Name] or 0) then return t end
                end
            end
        end
    end
    return nil
end

function PX.droppedFruitSet()
    local set = {}
    for _, v in ipairs(workspace:GetChildren()) do
        if safe(function() return v:IsA("Tool") end) and PX.isToolKind(v, "Blox Fruit") then
            set[v] = true
        end
    end
    return set
end

function PX.findNewDroppedFruit(before)
    for _, v in ipairs(workspace:GetChildren()) do
        if not before[v] and safe(function() return v:IsA("Tool") end) and PX.isToolKind(v, "Blox Fruit") then
            local h = v:FindFirstChild("Handle") or v:FindFirstChildWhichIsA("BasePart")
            if h then return v, h end
        end
    end
    return nil, nil
end

function PX.grabFruitTool(tool, handle)
    local r = PX.hrp()
    if not r or not handle then return tool and tool.Name or "Devil Fruit" end
    local nm = tool and tool.Name or "Devil Fruit"
    safe(function() plr:RequestStreamAroundAsync(handle.Position) end)
    for _ = 1, 7 do
        local cr = PX.hrp()
        if not cr then break end
        safe(function()
            cr.CFrame = CFrame.new(handle.Position)
            cr.AssemblyLinearVelocity = Vector3.zero
        end)
        task.wait(0.12)
        if not tool or tool.Parent ~= workspace then break end
        local h2 = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart")
        if not h2 then break end
        handle = h2
    end
    return nm
end

function PX.gachaNPCPos()
    local p = PX.findNPCPos({ "Dealer Cousin", "Cousin", "Zioles", "Blox Fruit Gacha" })
    if p then return p end
    local sea = PX.getSea()
    if sea == 2 then return Vector3.new(-380, 82, 250) end
    -- [PX-PATCH v6.3o] Sea 3 Zioles o Mansion (Floating Turtle), ban cu de nham toa do Sea 2 (-390,336,670)!
    if sea == 3 then return Vector3.new(-12550, 337, -7500) end
    return Vector3.new(-1181, 20, 3803)
end

-- [PX-PATCH v6.3o] RANDOM FRUIT 100% DUNG TAI CHO (KHONG DICH CHUYEN)
-- 1) Snapshot tat ca Tool (khong phai Melee/Sword/Gun) -> bat duoc moi loai trai VI/EN
-- 2) Kiem tra Beli truc tiep tu plr.Data.Beli.Value
-- 3) Goi Cousin Check (doc cooldown that) -> Cousin Buy -> quet cac RF Gacha trong ReplicatedStorage
-- 4) Tuyet doi KHONG doi CFrame nhan vat (chi dung firetouchinterest neu trai roi ngay ben canh)
function PX.getBeliNum()
    local ok, v = pcall(function() return tonumber(plr.Data.Beli.Value) end)
    return (ok and v) or (tonumber(PX.statValue("Beli")) or 0)
end

function PX.snapshotNonWeaponTools()
    local set = {}
    for _, src in ipairs({ PX.char(), plr and plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if t:IsA("Tool") and not PX.isToolKind(t, "Melee")
                    and not PX.isToolKind(t, "Sword") and not PX.isToolKind(t, "Gun") then
                    set[t.Name] = (set[t.Name] or 0) + 1
                end
            end
        end
    end
    return set
end

function PX.findNewRolledTool(before)
    local seen = {}
    for _, src in ipairs({ PX.char(), plr and plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if t:IsA("Tool") and not PX.isToolKind(t, "Melee")
                    and not PX.isToolKind(t, "Sword") and not PX.isToolKind(t, "Gun") then
                    seen[t.Name] = (seen[t.Name] or 0) + 1
                    if seen[t.Name] > (before[t.Name] or 0) then return t end
                end
            end
        end
    end
    return nil
end

function PX.discoverGachaRemotes()
    local out, seen = {}, {}
    local function addRF(obj)
        if obj and obj:IsA("RemoteFunction") and not seen[obj] then
            seen[obj] = true
            out[#out + 1] = obj
        end
    end
    for _, nm in ipairs({ "RF/GachaNetworkRF", "RF/BloxFruitGacha", "RF/FruitGacha", "RF/Gacha", "RF/RollGacha" }) do
        addRF(PX.netRemote(nm))
    end
    if RServ then
        local roots = {
            RServ:FindFirstChild("Modules") and RServ.Modules:FindFirstChild("Net"),
            RServ:FindFirstChild("Remotes"),
        }
        for _, root in ipairs(roots) do
            if root then
                for _, obj in ipairs(root:GetDescendants()) do
                    if obj:IsA("RemoteFunction") then
                        local low = string.lower(obj.Name)
                        if low:find("gacha", 1, true) or low:find("cousin", 1, true) then
                            addRF(obj)
                        end
                    end
                end
            end
        end
    end
    return out
end

function PX.touchFruitInPlace(tool, handle)
    local r = PX.hrp()
    if not r or not handle then return end
    if (handle.Position - r.Position).Magnitude > 35 then return end
    if type(firetouchinterest) == "function" then
        safe(function()
            firetouchinterest(r, handle, 0)
            task.wait(0.05)
            firetouchinterest(r, handle, 1)
        end)
    end
end

function PX.waitGachaInPlace(beforeTools, beforeDrop, beliBefore, polls)
    for i = 1, (polls or 10) do
        task.wait(0.12)
        if F.Stop then break end
        local got = PX.findNewRolledTool(beforeTools)
        if got then return "got", got.Name end
        local dropTool, dropHandle = PX.findNewDroppedFruit(beforeDrop)
        if dropTool and dropHandle then
            PX.touchFruitInPlace(dropTool, dropHandle)
            return "got", dropTool.Name
        end
        if i >= 4 and PX.getBeliNum() <= beliBefore - 20000 then
            local got2 = PX.findNewRolledTool(beforeTools)
            return "got", (got2 and got2.Name) or "Devil Fruit"
        end
    end
    return "none", nil
end

function PX.looksGachaMsg(v)
    if type(v) ~= "string" or v == "" then return false end
    local low = v:lower()
    for _, kw in ipairs({ "time", "wait", "cool", "later", "hour", "min", "sec", "beli", "money", "level", "chua", "cho", "phut", "gio", "tien", "du" }) do
        if low:find(kw, 1, true) then return true end
    end
    return false
end

function PX.tryRollRemote(beforeTools)
    local beliBefore = PX.getBeliNum()
    local beforeDrop = PX.droppedFruitSet()
    local lastMsg = nil

    -- Buoc 1: Hoi trang thai Cousin Check (tra ve cooldown that neu chua toi gio)
    local okC, c1, c2 = PX.invokeMulti("Cousin", "Check")
    if okC then
        local cm = (type(c1) == "string" and c1 ~= "" and c1) or (type(c2) == "string" and c2 ~= "" and c2)
        if cm and PX.looksGachaMsg(cm) then return "msg", cm end
    end

    -- Buoc 2: Goi CommF_("Cousin", "Buy") truc tiep tai cho (100% khong dich chuyen)
    local ok, r1, r2 = PX.invokeMulti("Cousin", "Buy")
    local st, nm = PX.waitGachaInPlace(beforeTools, beforeDrop, beliBefore, 10)
    if st == "got" then return "got", nm end
    if PX.getBeliNum() <= beliBefore - 20000 then return "got", "Devil Fruit" end
    local m1 = (type(r1) == "string" and r1 ~= "" and r1) or (type(r2) == "string" and r2 ~= "" and r2)
    if m1 then
        if PX.looksGachaMsg(m1) then return "msg", m1 end
        lastMsg = m1
    end

    -- Buoc 3: Fallback quet cac RemoteFunction Gacha trong ReplicatedStorage.Modules.Net (van dung tai cho!)
    local rfs = PX.discoverGachaRemotes()
    local argSets = { { "Buy" }, { "Cousin", "Buy" }, { "Roll" }, { "BuyRandomFruit" }, {} }
    for _, rf in ipairs(rfs) do
        for _, args in ipairs(argSets) do
            if F.Stop then return "fail", "Da dung" end
            local ok2, g1, g2 = pcall(function() return rf:InvokeServer(table.unpack(args)) end)
            if ok2 and (g1 ~= nil and g1 ~= false) then
                local st2, nm2 = PX.waitGachaInPlace(beforeTools, beforeDrop, beliBefore, 8)
                if st2 == "got" then return "got", nm2 end
                if PX.getBeliNum() <= beliBefore - 20000 then return "got", "Devil Fruit" end
                local m2 = (type(g1) == "string" and g1 ~= "" and g1) or (type(g2) == "string" and g2 ~= "" and g2)
                if m2 then
                    if PX.looksGachaMsg(m2) then return "msg", m2 end
                    lastMsg = m2
                end
            end
        end
    end

    if lastMsg then return "msg", lastMsg end
    local dbg = (c1 ~= nil and ("Check=" .. tostring(c1)) or "")
    if r1 ~= nil then dbg = dbg .. (dbg ~= "" and " | " or "") .. "Buy=" .. tostring(r1) end
    return "fail", "Chua random duoc (co the dang cooldown 2h" .. (dbg ~= "" and (" | " .. dbg) or "") .. ")"
end

-- 100% In-Place Random Fruit (KHONG bay, KHONG dich chuyen, dung nguyen tai cho)
function PX.rollGacha(silent)
    if PX.rollingGacha then return end
    PX.rollingGacha = true
    local ok, err = pcall(function()
        local before = PX.snapshotNonWeaponTools()
        local status, val = PX.tryRollRemote(before)
        if status == "got" then
            PX.toast((F.Lang == "en" and "Rolled: " or "Random ra: ") .. tostring(val) .. "!", "ok")
            if F.HookFruit then PX.hook("Random Fruit: " .. tostring(val)) end
            if F.AutoStoreFruit then task.delay(0.6, PX.autoStoreFruits) end
        elseif not silent then
            PX.toast("Gacha: " .. tostring(val or "Loi random fruit"), "err")
        end
    end)
    PX.rollingGacha = false
    if not ok and not silent then PX.toast("Gacha err: " .. tostring(err), "err") end
end

-- [PX-PATCH v6.4] Sword shop table (standard NPC swords)
PX.SWORDS_SHOP = {
    { "Cutlass [ 1,000 Beli ]", "Cutlass" },
    { "Katana [ 1,000 Beli ]", "Katana" },
    { "Iron Mace [ 25,000 Beli ]", "Iron Mace" },
    { "Dual Katana [ 12,000 Beli ]", "Dual Katana" },
    { "Triple Katana [ 60,000 Beli ]", "Triple Katana" },
    { "Pipe [ 100,000 Beli ]", "Pipe" },
    { "Dual-Headed Blade [ 400,000 Beli ]", "Dual-Headed Blade" },
    { "Bisento [ 1,200,000 Beli ]", "Bisento" },
    { "Soul Cane [ 750,000 Beli ]", "Soul Cane" },
}

--====================== FIGHTING STYLES ======================
PX.STYLES = {
    { label = "Black Leg (Dark Step)",   tools = { "Dark Step", "Black Leg", "Cước Hắc Ám", "cuoc hac am", "blackleg", "darkstep" }, cmd = "BuyBlackLeg", npcs = { "Dark Step Teacher" }, pos = Vector3.new(-5035, 315, -2980) },
    { label = "Electro (Electric)",      tools = { "Electric", "Electro", "Điện", "electro" }, cmd = "BuyElectro", npcs = { "Mad Scientist" }, pos = Vector3.new(-5035, 315, -2980) },
    { label = "Fishman (Water Kung Fu)", tools = { "Water Kung Fu", "Fishman", "Karate Người Cá", "karate nguoi ca", "waterkungfu", "fishmankarate" }, cmd = "BuyFishmanKarate", npcs = { "Water Kung Fu Teacher" }, pos = Vector3.new(-5035, 315, -2980) },
    { label = "Dragon Claw (Breath)",    tools = { "Dragon Breath", "Dragon Claw", "Hơi thở Rồng", "Hơi Thở Rồng", "hoi tho rong", "dragonclaw", "dragonbreath" }, bb = "DragonClaw", npcs = { "Sabi" }, pos = Vector3.new(-4980, 315, -3010) },
    { label = "Superhuman",              tools = { "Superhuman", "Siêu Nhân", "sieu nhan", "superhuman" }, cmd = "BuySuperhuman", npcs = { "Martial Arts Master" }, pos = Vector3.new(-5035, 315, -2980) },
    { label = "Death Step",              tools = { "Death Step", "Tử Cước", "tu cuoc", "deathstep" }, cmd = "BuyDeathStep", npcs = { "Phoeyu" }, pos = Vector3.new(-5005, 315, -2990) },
    { label = "Sharkman Karate",         tools = { "Sharkman Karate", "Karate Cá Mập", "karate ca map", "sharkmankarate" }, cmd = "BuySharkmanKarate", rf = "RF/SharkmanMaster", npcs = { "Sharkman Teacher" }, pos = Vector3.new(-5035, 315, -2980) },
    { label = "Electric Claw",           tools = { "Electric Claw", "Điện Trảo", "dien trao", "electricclaw" }, cmd = "BuyElectricClaw", startArg = "Start", npcs = { "Previous Hero" }, pos = Vector3.new(-12521, 333, -7481) },
    { label = "Dragon Talon",            tools = { "Dragon Talon", "Hỏa Long Quyền", "Vuốt Rồng", "hoa long quyen", "dragontalon" }, cmd = "BuyDragonTalon", npcs = { "Uzoth" }, pos = Vector3.new(5670, 1045, -638) },
    { label = "Godhuman",                tools = { "Godhuman", "Thần Quyền", "than quyen", "godhuman" }, cmd = "BuyGodhuman", npcs = { "Ancient Monk" }, pos = Vector3.new(-12550, 338, -7500) },
    { label = "Sanguine Art",            tools = { "Sanguine Art", "Huyết Thuật", "huyet thuat", "sanguineart" }, cmd = "BuySanguineArt", npcs = { "Shafi" }, pos = Vector3.new(-16518, 10, 1045) },
}

PX.STYLE_NAMES = {}
for _, st in ipairs(PX.STYLES) do PX.STYLE_NAMES[#PX.STYLE_NAMES + 1] = st.label end

function PX.tryInvokeStyle(st, checkSwitched)
    local res1, res2
    if st.bb then
        res1 = PX.invoke("BlackbeardReward", st.bb, "1")
        res2 = PX.invoke("BlackbeardReward", st.bb, "2")
        return res1, res2
    end
    res1 = PX.invoke(st.cmd)
    task.wait(0.22)
    if not checkSwitched() then
        local chk = PX.invoke(st.cmd, true)
        task.wait(0.1)
        res2 = PX.invoke(st.cmd)
        if res2 == nil then res2 = chk end
    end
    if st.startArg and not checkSwitched() then
        PX.invoke(st.cmd, st.startArg); task.wait(0.1); PX.invoke(st.cmd)
    end
    if st.rf and not checkSwitched() then
        local rf = PX.netRemote(st.rf)
        if rf then
            safe(function() rf:InvokeServer("Learn") end)
            safe(function() rf:InvokeServer("Equip") end)
            safe(function() rf:InvokeServer("Buy") end)
        end
    end
    return res1, res2
end

function PX.buyOrEquipStyle(st)
    if type(st) == "string" then
        for _, item in ipairs(PX.STYLES) do
            if item.label == st then st = item; break end
        end
    end
    if type(st) ~= "table" then return end
    local already = PX.findToolByNames(st.tools)
    if already then
        local h = PX.hum()
        if h then safe(function() h:EquipTool(already) end) end
        PX.toast((F.Lang == "en" and "Already equipped: " or "Dang co san: ") .. already.Name, "ok")
        return
    end
    local beforeSig = PX.toolSignature(PX.findTool("Melee"))
    local h = PX.hum()
    if h then safe(function() h:UnequipTools() end) end
    local function checkSwitched()
        local byName = PX.findToolByNames(st.tools)
        if byName then return byName end
        local curM = PX.findTool("Melee")
        if curM and PX.toolSignature(curM) ~= beforeSig then return curM end
        return nil
    end
    local res1, res2 = PX.tryInvokeStyle(st, checkSwitched)
    local got = nil
    for _ = 1, 5 do
        got = checkSwitched()
        if got then break end
        task.wait(0.1)
    end
    if not got and st.npcs then
        local r = PX.hrp()
        local npcPos = PX.findNPCPos(st.npcs, st.pos)
        if r and npcPos and (npcPos - r.Position).Magnitude > 30 then
            PX.toast("Bay toi NPC " .. st.label .. "...")
            PX.moveTo(npcPos, F.FlySpeed, nil, 0)
            local t0 = os.clock()
            while not F.Stop and os.clock() - t0 < 75 do
                local cr = PX.hrp()
                if not cr or (npcPos - cr.Position).Magnitude <= 22 or not PX.Move.active then break end
                task.wait(0.2)
            end
            task.wait(0.25)
            local cr = PX.hrp()
            if cr and (npcPos - cr.Position).Magnitude <= 35 then
                res1, res2 = PX.tryInvokeStyle(st, checkSwitched)
                for _ = 1, 10 do
                    got = checkSwitched()
                    if got then break end
                    task.wait(0.1)
                end
            end
        end
    end
    if got then
        local h2 = PX.hum()
        if h2 then safe(function() h2:EquipTool(got) end) end
        PX.toast((F.Lang == "en" and "Switched to: " or "Da doi vo: ") .. got.Name, "ok")
        return
    end
    local raw = (type(res2) == "string" and res2 ~= "" and res2)
        or (type(res1) == "string" and res1 ~= "" and res1)
        or tostring(res2 ~= nil and res2 or res1)
    PX.toast(st.label .. " -> " .. raw, "err")
end

--====================== BUILD 12 STREAMLINED TABS ======================
PX.STATS = { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }
PX.FARM_MODES = { "Level", "Quest", "Nearest", "Name", "Bones", "Katakuri", "Mastery" }
PX.WEAPONS = { "Melee", "Sword", "Gun", "Blox Fruit" }
PX.RAID_TYPES = { "Normal", "Advanced" }

-- [PX-PATCH v6.4] 15-Tab Video-Aligned Layout (continuous sidebar, zero dead controls)
function PX.renderQuickTP(host)
    if not host then return end
    for _, c in ipairs(host:GetChildren()) do
        if c:IsA("GuiObject") then c:Destroy() end
    end
    local order = 1
    for _, e in ipairs(PX.quickTPList()) do
        PX.button(host, e[1], function() PX.quickTP(e) end, order, nil, e[2])
        order = order + 1
    end
end

-- 1. Overview (QUICK ACTIONS removed per v6.6; Walk on Water lives in Settings only)
function PX.buildTabOverview()
    local pg = PX.newTab("Overview", "Overview", 1)
    PX.section(pg, "CHECKING FARM", 1)
    PX.chkFarmLbl = PX.infoRow(pg, "● Hien tai khong co chuc nang nao duoc kich hoat.", 2)

    PX.section(pg, "ACCOUNT INFO", 5)
    PX.homeLv  = PX.infoRow(pg, "Level: ... | Beli: ...", 6)
    PX.homeSea = PX.infoRow(pg, "Sea ... | Race: ...", 7)
    PX.homeAct = PX.infoRow(pg, "Dang lam: San sang", 8)

    PX.section(pg, "EMERGENCY", 15)
    PX.button(pg, "TAT KHAN CAP (PANIC)", PX.panic, 16, THEME.Danger, "Tat ngay toan bo chuc nang & dung bay")
end

-- 2. Server
function PX.buildTabServer()
    local pg = PX.newTab("Server", "Server", 2)
    PX.section(pg, "SERVER STATUS", 1)
    PX.stTimeLbl    = PX.infoRow(pg, "Time: 0h 0m 0s", 2)
    PX.stAccountLbl = PX.infoRow(pg, "Level: ... | Beli: ... | Frag: ...", 3)
    PX.stMoonLbl    = PX.infoRow(pg, "Moon Phase: ...", 4)
    PX.stMirageLbl  = PX.infoRow(pg, "Mirage Island: ❌", 5)
    PX.stKitLbl     = PX.infoRow(pg, "Kitsune Island: ❌", 6)
    PX.stPreLbl     = PX.infoRow(pg, "Prehistoric Island: ❌", 7)
    PX.stFrozenLbl  = PX.infoRow(pg, "Frozen Dimension: ❌", 8)
    PX.stBossLbl    = PX.infoRow(pg, "Active Bosses: ❌", 9)
    PX.stFruitLbl   = PX.infoRow(pg, "Dropped Fruit: ❌", 10)
    PX.stMetaLbl    = PX.infoRow(pg, "Ping: 0ms | Players: 0", 11)
    PX.infoRow(pg, "PlaceId: " .. tostring(game.PlaceId), 12)

    PX.section(pg, "JOB ID", 20)
    PX.button(pg, "Sao Chep Job ID", function()
        safe(function() setclipboard(tostring(game.JobId)) end)
        PX.toast("Copied JobId!", "ok")
    end, 21, nil, "Copy Job ID vao clipboard")
    PX.textbox(pg, "Nhap Job ID", "InputJobId", 22)
    PX.button(pg, "Join Job ID", function()
        local j = tostring(F.InputJobId or ""):gsub("%s+", "")
        if j == "" then PX.toast("Chua nhap JobId!", "err"); return end
        safe(function() TP:TeleportToPlaceInstance(game.PlaceId, j, plr) end)
    end, 23, nil, "Vao server theo Job ID da nhap")
    PX.toggle(pg, "Spam Join Job ID", "SpamJoin", nil, 24)

    PX.section(pg, "CHUYEN SERVER", 30)
    PX.button(pg, "Rejoin Server", function()
        safe(function() TP:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr) end)
    end, 31, nil, "Vao lai server hien tai cua ban")
    PX.button(pg, "Random Server Hop", function()
        PX.toast("Dang tim server...")
        if not PX.hopServer(false) then PX.toast("Khong tim thay server", "err") end
    end, 32, nil, "Chuyen sang mot server cong khai ngau nhien")
    PX.button(pg, "Lowest Player Server", function()
        PX.toast("Dang tim server it nguoi...")
        if not PX.hopServer(true) then PX.toast("Khong tim thay server", "err") end
    end, 33, nil, "Chuyen den server co it nguoi choi nhat")

    PX.section(pg, "SEA TRAVEL", 40)
    PX.button(pg, "Ve Sea 1", function() PX.invoke("TravelMain"); PX.toast("Travel Sea 1...") end, 41)
    PX.button(pg, "Sang Sea 2", function() PX.invoke("TravelDressrosa"); PX.toast("Travel Sea 2...") end, 42)
    PX.button(pg, "Sang Sea 3", function() PX.invoke("TravelZou"); PX.toast("Travel Sea 3...") end, 43)
end

-- 3. Shop
function PX.buildTabShop()
    local pg = PX.newTab("Shop", "Shop", 3)
    PX.section(pg, "MELEE", 1)
    PX.dropdown(pg, "Chon Fighting Style", "SelectedStyle", PX.STYLE_NAMES, 2)
    PX.button(pg, "Mua / Doi Fighting Style", function()
        task.spawn(PX.buyOrEquipStyle, F.SelectedStyle)
    end, 3, nil, "Mua hoac trang bi style dang chon")
    PX.toggle(pg, "Auto Buy Fighting Style", "AutoBuyStyle", nil, 4, "Tu dong mua style da chon")

    PX.section(pg, "SWORD", 10)
    for i, sw in ipairs(PX.SWORDS_SHOP) do
        PX.button(pg, sw[1], function()
            PX.invoke("BuyItem", sw[2])
            PX.toast("Buy: " .. sw[2], "ok")
        end, 10 + i)
    end

    PX.section(pg, "ABILITIES", 30)
    PX.button(pg, "Geppo (Air Jump)", function() PX.invoke("BuyHaki", "Geppo"); PX.toast("Geppo!", "ok") end, 31)
    PX.button(pg, "Buso Haki", function() PX.invoke("BuyHaki", "Buso"); PX.toast("Buso Haki!", "ok") end, 32)
    PX.button(pg, "Soru (Flash Step)", function() PX.invoke("BuyHaki", "Soru"); PX.toast("Soru!", "ok") end, 33)
    PX.button(pg, "Observation Haki (Ken)", function() PX.invoke("KenTalk", "Buy"); PX.toast("Ken Haki!", "ok") end, 34)

    PX.section(pg, "MISC SHOP", 40)
    PX.button(pg, "Buy Refund Stat [ 2,500 Fragments ]", function()
        task.spawn(function()
            PX.invoke("BlackbeardReward", "Refund", "1")
            local res = PX.invoke("BlackbeardReward", "Refund", "2")
            PX.toast("Refund: " .. tostring(res or "OK"), "ok")
        end)
    end, 41)
    PX.button(pg, "Buy Reroll Race [ 3,000 Fragments ]", function()
        task.spawn(function()
            PX.invoke("BlackbeardReward", "Reroll", "1")
            local res = PX.invoke("BlackbeardReward", "Reroll", "2")
            PX.toast("Reroll: " .. tostring(res or "OK"), "ok")
        end)
    end, 42)
    PX.button(pg, "Buy Ghoul Race", function()
        PX.invoke("Ectoplasm", "BuyCheck", 4)
        PX.invoke("Ectoplasm", "Change", 4)
        PX.toast("Ghoul!", "ok")
    end, 43)
    PX.button(pg, "Buy Cyborg Race [ 2,500 Fragments ]", function()
        PX.invoke("CyborgTrainer", "Buy")
        PX.toast("Cyborg!", "ok")
    end, 44)
    PX.button(pg, "Redeem All 2x EXP Codes", PX.redeemAllCodes, 45, nil, "Nhap toan bo code con han")
    PX.button(pg, "Open Titles", function() PX.invoke("getTitles"); PX.toast("Opened Titles") end, 46)
end

-- 4. Farm
function PX.buildTabFarm()
    local pg = PX.newTab("Farm", "Farm", 4)
    PX.section(pg, "WEAPON & POSITION", 1)
    PX.dropdown(pg, "Choose Weapon", "Weapon", PX.WEAPONS, 2)
    PX.numbox(pg, "Do cao Farm", "Height", 2, 10, 80, 3)

    PX.section(pg, "AUTO FARM", 10)
    -- [PX-PATCH v7.1] Live quest status & auto-abandon outdated quest on level up
    PX.farmQuestLbl = PX.infoRow(pg, "Quest: San sang", 10)
    PX.dropdown(pg, "Che do Farm", "FarmMode", PX.FARM_MODES, 11, function()
        PX.clearHold(); PX.stopMove()
    end)
    PX.toggle(pg, "Auto Farm", "Farm", function(v)
        if not v then PX.cancelSubTrip(); PX.clearHold(); PX.stopMove(); PX.safeSkyActive = false end
    end, 12, "Tu dong farm theo che do dang chon")
    PX.toggle(pg, "Auto Accept Quest", "Quest", nil, 13, "Tu dong nhan/tra nhiem vu tu NPC")
    PX.toggle(pg, "Tu bo Quest cu khi len cap", "AutoAbandonWrongQuest", nil, 14, "Tu dong huy quest cap thap khi len moc lv moi")
    PX.toggle(pg, "Auto Cake Dimension", "AutoCakeDim", nil, 15, "Tu vao chieu Cake Prince")
    PX.button(pg, "Nhan Quest ngay", function()
        if PX.startQuest() then PX.toast("Da nhan quest!", "ok") else PX.toast("Nhan that bai", "err") end
    end, 16)
    PX.textbox(pg, "Quest tuy chinh (Ten,So,Quai)", "QuestOverride", 17)
    PX.button(pg, "Luu vi tri NPC Quest", function()
        local r = PX.hrp()
        if r then PX.questNPCPos = r.Position; PX.toast("Da luu NPC Quest!", "ok") end
    end, 18)

    -- [PX-PATCH v6.9] Tiki Outpost Boss (Tyrant of the Skies) + Manual Pot Smasher
    PX.section(pg, "TIKI BOSS (TYRANT OF THE SKIES)", 20)
    PX.tyrantStatusLbl = PX.infoRow(pg, "Tyrant of the Skies: Khong co", 21)
    PX.tyrantEyesLbl = PX.infoRow(pg, "Eyes Tyrant Status: 0/4", 22)
    PX.toggle(pg, "Farm Tyrant + Tiki Mobs", "AutoTikiBoss", function(v)
        if not v then PX.TikiBoss.state.forcePots = false; PX.TikiBoss.state.curPot = nil; PX.clearHold(); PX.stopMove() end
    end, 23, "Tu farm quai Tiki len 4 mat & danh Tyrant of the Skies")
    PX.toggle(pg, "Break Pots & Summon Boss", "AutoBreakTikiPots", nil, 24, "Du 4 mat tu pha chum trieu hoi Tyrant")
    PX.button(pg, "Pha Chum Trieu Hoi Ngay", function()
        PX.TikiBoss.state.forcePots = true
        PX.TikiBoss.state.forceStartT = os.clock()
        PX.TikiBoss.state.potCooldown = {}
        PX.TikiBoss.state.curPot = nil
        F.AutoTikiBoss = true
        PX.syncAll()
        PX.toast("Dang quet & pha toan bo Chum Tiki!", "ok")
    end, 25, nil, "Quet toan bo chum/binh o san Tiki va pha lien tiep de goi Boss")

    PX.section(pg, "SELECT MOB", 27)
    PX.mobDrop = PX.dropdown(pg, "Chon Quai", "SelectedMob", PX.listMobNames, 28, function(v)
        if v ~= "No mobs found" then F.MobName = v; PX.syncAll() end
    end)
    PX.button(pg, "Lam moi danh sach Quai", function() if PX.mobDrop then PX.mobDrop.refresh() end; PX.toast("Refreshed Mobs") end, 29)
    PX.toggle(pg, "Auto Farm Quai da chon", "FarmSelectedMob", function(v)
        if v and (F.SelectedMob == "" or F.SelectedMob == "No mobs found") then
            local all = PX.listMobNames()
            if all[1] and all[1] ~= "No mobs found" then
                F.SelectedMob = all[1]; F.MobName = all[1]; PX.syncAll()
            end
        elseif not v then
            PX.clearHold(); PX.stopMove()
        end
    end, 30)
    PX.textbox(pg, "Loc ten quai", "MobName", 31)

    PX.section(pg, "BOSS FARM", 35)
    PX.bossStatusLbl = PX.infoRow(pg, "Boss Status: Chua chon Boss", 36)
    PX.bossDrop = PX.dropdown(pg, "Chon Boss", "SelectedBoss", PX.listBossNames, 37)
    PX.button(pg, "Lam moi danh sach Boss", function() if PX.bossDrop then PX.bossDrop.refresh() end; PX.toast("Refreshed Bosses") end, 38)
    PX.toggle(pg, "Auto Farm Boss", "BossAuto", function(v) if not v then PX.clearHold(); PX.stopMove() end end, 39)
    PX.toggle(pg, "Hop After Boss", "HopAfterBoss", nil, 40, "Tu doi server neu khong thay Boss trong 10s")
    PX.numbox(pg, "Ban kinh tim Boss", "BossRange", 500, 500, 12000, 41)
    PX.textbox(pg, "Loc ten Boss (cach dau phay)", "BossName", 42)
    PX.button(pg, "Bay toi Boss gan nhat", function()
        local b, d = PX.findBoss(12000)
        if b then PX.moveTo(b.Position, F.FlySpeed, nil, F.Height); PX.toast("Boss: " .. math.floor(d or 0) .. "m")
        else PX.toast("Khong thay Boss", "err") end
    end, 43)

    PX.section(pg, "CHEST & MASTERY", 50)
    PX.toggle(pg, "Auto Collect Chest", "Chest", function(v) if not v then PX.stopMove() end end, 51)
    PX.toggle(pg, "Auto Hop Server (Het Ruong)", "ChestHop", nil, 52)
    PX.numbox(pg, "Delay moi Ruong (x0.05s)", "ChestDelay", 2, 0, 40, 53)
    PX.button(pg, "Bay toi Ruong gan nhat", function()
        local c = PX.findChests(true, true)[1]
        if c then PX.moveTo(c.pos, F.FlySpeed, nil, 0); PX.toast("Bay toi ruong")
        else PX.toast("Khong con ruong", "err") end
    end, 54)
    PX.button(pg, "Dem so Ruong", function() PX.toast("Chests: " .. tostring(#PX.findChests(true, true))) end, 55)
    PX.numbox(pg, "Choose Health Percent (%)", "MasteryHP", 5, 5, 95, 56)
    PX.dropdown(pg, "Mastery Weapon", "MasteryWeapon", PX.WEAPONS, 57)
    PX.button(pg, "Bat Mastery Blox Fruit", function()
        F.FarmMode = "Mastery"; F.MasteryWeapon = "Blox Fruit"; F.Farm = true
        PX.syncAll(); PX.toast("Mastery Fruit ON", "ok")
    end, 58, nil, "Chuyen che do Farm -> Mastery voi Trai Ac Quy")
    PX.button(pg, "Bat Mastery Gun", function()
        F.FarmMode = "Mastery"; F.MasteryWeapon = "Gun"; F.Farm = true
        PX.syncAll(); PX.toast("Mastery Gun ON", "ok")
    end, 59, nil, "Chuyen che do Farm -> Mastery voi Sung")
end

-- 5. Quest Lv 3000 (Update 30 — RealKid Hub style layout)
-- [PX-PATCH v6.5]
function PX.buildTabQuest3000()
    local pg = PX.newTab("Quest3000", "Quest Lv 3000", 5)
    PX.section(pg, "SECRET QUEST (40/40)", 1)
    PX.secretQuestLbl = PX.infoRow(pg, "Upcoming Secret Quest: Can ve Sea 1", 2)
    PX.toggle(pg, "Auto Secret Quest", "AutoSecretQuest", function(v)
        if v then
            local r = PX.hrp()
            PX.Quest3000.state.route = r and PX.Quest3000.buildOptimalRoute(r.Position) or nil
            PX.Quest3000.state.idx = 1
            PX.Quest3000.state.missT = 0
        else
            PX.clearHold(); PX.stopMove()
        end
    end, 3, "Ho tro lam nhiem vu bi mat 40/40 quest (toi uu waypoint gan nhat)")
    PX.toggle(pg, "Auto Hop Secret Hint", "AutoHopSecretHint", nil, 4, "Chi tim quest hint chua xong moi gio khi co. Can bat Auto Secret Quest.")
    PX.button(pg, "Hop Battle Plans Event", PX.Quest3000.hopBattlePlans, 5, nil, "Hop event ban thuyen o phao dai hai quan")
    PX.button(pg, "Ve Sea 1 (First Sea)", function()
        PX.invoke("TravelMain")
        PX.toast("Travel Sea 1...", "ok")
    end, 6, nil, "Chuyen ve Sea 1 de lam Quest Lv 3000")

    PX.section(pg, "COMBAT V2", 15)
    PX.combatV2Lbl = PX.infoRow(pg, "Combat V2 Status: Idle", 16)
    PX.toggle(pg, "Auto Combat V2 (Awakened Boss)", "AutoCombatV2", function(v)
        if not v then PX.clearHold(); PX.stopMove() end
    end, 17, "Tu san Awakened Boss Sea 1 + Full Moon Fountain City")
end

-- 6. Christmas Event (North Pole, Presents, Santa Chimneys, Candy, Krampus, Gacha)
-- [PX-PATCH v7.0]
function PX.buildTabChristmas()
    local pg = PX.newTab("Christmas", "Christmas Event", 6)
    PX.section(pg, "TRANG THAI GIANG SINH", 1)
    PX.xmasStatusLbl = PX.infoRow(pg, "Christmas: San sang", 2)
    PX.xmasDetailLbl = PX.infoRow(pg, "Gifts: 0 | Boxes: 0", 3)

    PX.section(pg, "TU DONG SU KIEN GIANG SINH", 10)
    PX.toggle(pg, "Auto Christmas Event (All-in-One)", "AutoChristmas", function(v)
        if not v then PX.Christmas.state.curBox = nil; PX.Christmas.state.curChimney = nil; PX.clearHold(); PX.stopMove() end
    end, 11, "Tu di North Pole, nhat qua, giao ong khoi, farm keo & san Krampus")
    PX.toggle(pg, "Auto Collect Gifts / Presents", "AutoXmasGifts", nil, 12, "Tu bay nhat hop qua / trai roi moi gio")
    PX.toggle(pg, "Auto Santa Chimney Deliveries", "AutoXmasChimney", nil, 13, "Tu nhan qua Santa & giao du 8 ong khoi")
    PX.toggle(pg, "Auto Candy & Gift Boxes", "AutoXmasCandy", nil, 14, "Tu pha hop qua & farm quai Elf/Candy 1 cho")
    PX.toggle(pg, "Auto Kill Krampus Boss", "AutoXmasKrampus", nil, 15, "Tu khoa 1 cho danh ha Krampus")
    PX.toggle(pg, "Auto Festive Winter Gacha", "AutoXmasGacha", nil, 16, "Tu quay gacha Giang Sinh bang Candy")

    PX.section(pg, "HANH DONG NHANH", 25)
    PX.button(pg, "Di toi North Pole (Xe tuan loc)", function()
        PX.Christmas.travelToNorthPole()
        PX.toast("Dang di toi North Pole...", "ok")
    end, 26, nil, "Bam nut qua tren la ban hoac bay toi dao Giang Sinh")
    PX.button(pg, "Trieu hoi Krampus (Tree Elf)", function()
        task.spawn(PX.Christmas.summonKrampus)
        PX.toast("Dang toi Tree Elf goi Krampus!", "ok")
    end, 27, nil, "Can 10 Christmas Stockings & 30 Ornaments")
    PX.button(pg, "Quay Festive Gacha (1x)", function()
        task.spawn(PX.Christmas.rollGacha)
        PX.toast("Da gui lenh quay Festive Gacha!", "ok")
    end, 28)
end

-- 7. Quest & Item
function PX.buildTabQuestItem()
    local pg = PX.newTab("QuestItem", "Quest & Item", 7)
    PX.section(pg, "BONES & GRAVESTONE", 1)
    PX.button(pg, "Auto Farm Bones", function()
        F.FarmMode = "Bones"; F.Farm = true
        PX.syncAll(); PX.toast("Farm Bones ON", "ok")
    end, 2, nil, "Chuyen nhanh sang farm xuong Haunted Castle")
    PX.button(pg, "Roll Bone (1x)", function() PX.invoke("Bones", "Buy", 1, 1); PX.toast("Roll Bone!", "ok") end, 3)
    PX.button(pg, "Trade nhanh 10 lan Xuong", function()
        task.spawn(function()
            for _ = 1, 10 do
                if F.Stop then break end
                local r = PX.invoke("Bones", "Buy", 1, 1)
                if r == 0 or r == false then break end
                task.wait(0.1)
            end
            PX.toast("Done 10x Bone!", "ok")
        end)
    end, 4)
    PX.toggle(pg, "Auto Random Bones", "AutoBone", nil, 5, "Tu dong quay xuong lien tuc")
    PX.button(pg, "Pray Gravestone", function()
        local res = PX.invoke("gravestoneEvent", 2)
        PX.toast("Pray: " .. tostring(res or "Sent"), "ok")
    end, 6, nil, "Cau nguyen bia da (gravestoneEvent 2)")
    PX.button(pg, "Try Luck Gravestone", function()
        local res = PX.invoke("gravestoneEvent", 1)
        PX.toast("Try Luck: " .. tostring(res or "Sent"), "ok")
    end, 7, nil, "Thu van may bia da (gravestoneEvent 1)")

    PX.section(pg, "ELITE HUNTER", 15)
    PX.toggle(pg, "Auto Elite Quest", "AutoElite", function(v) if not v then PX.clearHold(); PX.stopMove() end end, 16, "Tu bay san Elite Pirate / Elite Hunter")

    -- [PX-PATCH v6.5] Yoru V2 / V3 section
    PX.section(pg, "YORU V2 / V3 (DARK BLADE)", 20)
    PX.yoruStatusLbl = PX.infoRow(pg, "Yoru Status: Idle", 21)
    PX.toggle(pg, "Auto Yoru V2 (Love Letters - Sea 1)", "AutoYoruV2", function(v)
        if v then PX.Yoru.resetV2() else PX.clearHold(); PX.stopMove() end
    end, 22, "Robotmega -> Indra -> 3 Love Letters (Dark Blade Z) -> Robotmega")
    PX.toggle(pg, "Auto Yoru V3 (Slayer Skin - Sea 2)", "AutoYoruV3", function(v)
        if v then PX.Yoru.resetV3() else PX.clearHold(); PX.stopMove() end
    end, 23, "Farm Fist -> cho Darkbeard -> mo Cua Bi Mat tay khong")
    PX.button(pg, "Bay toi Robotmega (Yoru V2 - Sea 1)", function()
        local pos = PX.findNPCPos({ "Robotmega" }, PX.CFG.YORU_V2.waypoints[1].pos)
        PX.routeTo(pos, { label = "Robotmega", yOff = 6 })
    end, 24)
    PX.button(pg, "Bay toi Cua Bi Mat / rip_indra (Yoru V3 - Sea 2)", function()
        local pos = PX.findNPCPos({ "rip_indra" }, PX.CFG.YORU_V3.secretDoorPos)
        PX.routeTo(pos, { label = "Graveyard Secret Door", yOff = 6 })
    end, 25)
    PX.button(pg, "Spawn Darkbeard (Dark Arena - Sea 2)", PX.Yoru.spawnDarkbeard, 26)

    PX.section(pg, "SEA TRAVEL", 35)
    PX.button(pg, "Ve Sea 1", function() PX.invoke("TravelMain"); PX.toast("Travel Sea 1...") end, 36)
    PX.button(pg, "Sang Sea 2", function() PX.invoke("TravelDressrosa"); PX.toast("Travel Sea 2...") end, 37)
    PX.button(pg, "Sang Sea 3", function() PX.invoke("TravelZou"); PX.toast("Travel Sea 3...") end, 38)
end

-- 6. Combat Settings
function PX.buildTabCombat()
    local pg = PX.newTab("Combat", "Combat Settings", 8)
    PX.section(pg, "ATTACK & BRING MOB", 1)
    PX.toggle(pg, "Fast Attack (RegisterHit)", "FastAttack", nil, 2)
    PX.toggle(pg, "Kill Aura (Quet quai quanh minh)", "KillAura", nil, 3)
    PX.numbox(pg, "Ban kinh Kill Aura", "AuraRange", 50, 100, 1000, 4)
    PX.toggle(pg, "Auto Click M1", "AutoClick", nil, 5)
    PX.toggle(pg, "Gom quai (Bring Mob)", "BringMob", nil, 6)
    PX.numbox(pg, "Ban kinh gom quai", "BringRange", 25, 50, 500, 7)
    PX.numbox(pg, "Khoang cach tim quai", "Range", 50, 50, 3000, 8)
    PX.numbox(pg, "Khoang cach danh", "AttackDist", 2, 6, 40, 9)
    PX.toggle(pg, "Auto Attack tai cho", "Attack", nil, 10)

    PX.section(pg, "GLOBAL SKILL SPAM", 20)
    PX.toggle(pg, "Auto dung Skill", "Skill", nil, 21)
    PX.toggle(pg, "Skill Z", "SkZ", nil, 22)
    PX.toggle(pg, "Skill X", "SkX", nil, 23)
    PX.toggle(pg, "Skill C", "SkC", nil, 24)
    PX.toggle(pg, "Skill V", "SkV", nil, 25)
    PX.toggle(pg, "Skill F", "SkF", nil, 26)

    PX.section(pg, "AUTO ABILITIES", 35)
    PX.toggle(pg, "Auto Turn on Buso", "Buso", nil, 36, "Bat Haki Tay")
    PX.toggle(pg, "Auto Turn on Ken", "AutoKen", nil, 37, "Bat Haki Quan Sat")
    PX.toggle(pg, "Auto Turn on Race V3", "AutoV3", nil, 38, "Bat toc V3")
    PX.toggle(pg, "Auto Turn on Race V4", "AutoV4", nil, 39, "Bat toc V4")
    PX.toggle(pg, "Safe Sky (Thoat len troi khi yeu mau)", "SafeSky", nil, 40)
    PX.numbox(pg, "Nguong mau Safe Sky (%)", "SafeSkyHP", 5, 5, 85, 41)
end

-- 7. PVP
function PX.buildTabPvP()
    local pg = PX.newTab("PvP", "PVP", 9)
    PX.section(pg, "COMBAT / TARGET", 1)
    PX.pvpCountLbl = PX.infoRow(pg, "All Players : 0 / 12", 2)
    PX.plrDrop = PX.dropdown(pg, "Choose Players", "SelectedPlayer", PX.listPlayerNames, 3)
    PX.button(pg, "Refresh Players", function() if PX.plrDrop then PX.plrDrop.refresh() end; PX.toast("Refreshed Players") end, 4)
    PX.toggle(pg, "Auto PVP", "PvPAuto", function(v) if not v then PX.stopMove() end end, 5)
    PX.toggle(pg, "Luon o sau lung dich", "PvPBehind", nil, 6)
    PX.numbox(pg, "Ban kinh PVP", "PvPRange", 50, 50, 3000, 7)
    PX.button(pg, "Bay toi muc tieu", function()
        local p = PX.findPvPTarget(5000)
        if p then PX.moveTo(p.Position, F.FlySpeed, nil, 0); PX.toast("Flying to player") else PX.toast("No target", "err") end
    end, 8)
    PX.button(pg, "TP sau lung muc tieu", function()
        local p = PX.findPvPTarget(5000)
        local bp = p and PX.behindPlayer(p)
        if bp then PX.moveTo(bp, F.FlySpeed, nil, 0); PX.toast("TP behind!") else PX.toast("No target", "err") end
    end, 9)
    PX.button(pg, "Enable PvP", function() PX.invoke("EnablePvP"); PX.toast("Enable PvP!") end, 10)
    PX.button(pg, "Reset Nhan vat", PX.resetChar, 11, THEME.Danger)
end

-- 8. Esp
function PX.buildTabESP()
    local pg = PX.newTab("ESP", "Esp", 10)
    PX.section(pg, "ESP / DINH VI", 1)
    PX.toggle(pg, "Esp Players", "ESPPlayer", PX.forceESP, 2, "Hien thi vi tri nguoi choi")
    PX.toggle(pg, "Esp Mobs", "ESPMob", PX.forceESP, 3, "Hien thi vi tri quai thuong")
    PX.toggle(pg, "Esp Boss", "ESPBoss", PX.forceESP, 4, "Hien thi vi tri Boss")
    PX.toggle(pg, "Esp Chests", "ESPChest", PX.forceESP, 5, "Hien thi vi tri ruong")
    PX.toggle(pg, "Esp Fruits", "ESPFruit", PX.forceESP, 6, "Hien thi vi tri Trai Ac Quy tren ban do")
    PX.toggle(pg, "Esp Sea Event", "ESPSea", PX.forceESP, 7, "Hien thi vi tri su kien tren bien")
    PX.toggle(pg, "Esp Island Location", "ESPIsland", PX.forceESP, 8, "Hien thi vi tri cac hon dao")
    PX.toggle(pg, "Hien ten & khoang cach", "ESPDist", PX.forceESP, 9)
    PX.button(pg, "Xoa sach ESP", function() PX.clearESP(); PX.toast("Cleared ESP") end, 10, THEME.Danger)
end

-- 9. Fruits / Raid
function PX.buildTabFruitsRaid()
    local pg = PX.newTab("FruitsRaid", "Fruits / Raid", 11)
    PX.section(pg, "FRUIT GACHA & STOCK", 1)
    PX.button(pg, "Open Fruit Shop", function() PX.invoke("GetFruits"); PX.toast("Da mo Shop Trai", "ok") end, 2, nil, "Mo cua hang ban Trai Ac Quy")
    PX.button(pg, "Random Fruits (Dung tai cho)", function() task.spawn(PX.rollGacha, false) end, 3, nil, "Mua ngau nhien trai, 100% khong dich chuyen")
    PX.toggle(pg, "Auto Buy Random Fruits", "AutoGacha", nil, 4, "Tu dong mua trai ac quy ngau nhien")
    PX.toggle(pg, "Auto Collect Fruits", "Fruit", function(v) if not v then PX.stopMove() end end, 5, "Tu bay nhat trai roi tren ban do")
    PX.toggle(pg, "Auto Store Fruits", "AutoStoreFruit", nil, 6, "Tu dong cat trai vao tui")
    PX.numbox(pg, "Ban kinh tim Fruit", "FruitRange", 500, 500, 12000, 7)
    PX.button(pg, "Bay toi Fruit gan nhat", function()
        local f = PX.findFruits(true)[1]
        if f then PX.moveTo(f.pos, F.FlySpeed, nil, 0); PX.toast("Fruit: " .. tostring(f.name), "ok")
        else PX.toast("Khong thay Fruit", "err") end
    end, 8)
    PX.button(pg, "Store Held Fruits", function()
        PX.autoStoreFruits(); PX.toast("Da cat Fruit vao tui", "ok")
    end, 9, nil, "Cat het trai dang cam vao tui do")
    PX.button(pg, "Dem Fruit dang roi", function()
        PX.toast("Fruits: " .. tostring(#PX.findFruits(true)))
    end, 10)

    PX.section(pg, "RAID / DUNGEON", 20)
    PX.dropdown(pg, "Select Chip", "RaidChip", PX.CHIP_LIST, 21)
    PX.dropdown(pg, "Loai Raid", "RaidType", PX.RAID_TYPES, 22)
    PX.toggle(pg, "Auto Buy Dungeon Chips", "RaidAutoBuy", nil, 23, "Tu dong mua chip Raid")
    PX.button(pg, "Buy Dungeon Chips", function()
        PX.raidBuyChip(); PX.toast("Sent Buy Chip: " .. tostring(F.RaidChip), "ok")
    end, 24)
    PX.button(pg, "Di toi Phong Raid", function()
        local pos = PX.findRaidLabPos()
        if pos then PX.travelTo(pos, "Raid Lobby") else PX.toast("Khong thay phong Raid", "err") end
    end, 25)
    PX.toggle(pg, "Auto Raid Dungeon", "RaidAuto", function(v)
        if not v then PX.clearHold(); PX.stopMove(); PX.wasInRaid = false end
    end, 26, "Co chip la tu vao tai cho (khong can bay, backoff chong spam) + farm 5 dao")
    PX.toggle(pg, "Kill Aura trong Raid", "RaidKillAura", nil, 27)
    PX.numbox(pg, "Do cao Raid", "RaidHeight", 5, 30, 150, 28)
    PX.button(pg, "Vao Raid ngay", function() task.spawn(PX.raidStart) end, 29, nil, "Tu mua chip (neu bat Auto Buy) & vao tai cho")
    PX.button(pg, "Roi khoi Raid", function() PX.raidLeave(); PX.toast("Left Raid") end, 30)
end

-- 10. Teleport Island (streamlined v6.6: portals & submarine run automatically via PX.routeTo)
function PX.buildTabTeleport()
    local pg = PX.newTab("Teleport", "Teleport Island", 12)
    PX.section(pg, "TRAVEL - ISLAND", 1)
    local isls = PX.islandNamesForSea()
    if F.SelectedIsland == "" and isls[1] then F.SelectedIsland = isls[1] end
    PX.dropdown(pg, "Select Travelling", "SelectedIsland", PX.islandNamesForSea, 2, function()
        if F.AutoTravel then PX.autoTravelStarted = false end
    end)
    PX.toggle(pg, "Auto Travel", "AutoTravel", function(v)
        PX.autoTravelStarted = false
        if not v then PX.cancelSubTrip(); PX.stopMove() end
    end, 3, "Tu dong di chuyen den dao da chon (cong dich chuyen tu dong)")

    PX.section(pg, "SPECIAL ISLANDS", 10)
    PX.button(pg, "Mirage Island", function()
        local p = PX.findSpecialIsland("mirage")
        if p then PX.travelTo(p + Vector3.new(0, 60, 0), "Mirage") else PX.toast("Khong co Mirage", "err") end
    end, 11)
    PX.button(pg, "Kitsune Island", function()
        local p = PX.findSpecialIsland("kitsune")
        if p then PX.travelTo(p + Vector3.new(0, 60, 0), "Kitsune") else PX.toast("Khong co Kitsune", "err") end
    end, 12)
    PX.button(pg, "Prehistoric Island", function()
        local p = PX.findSpecialIsland("prehistoric")
        if p then PX.travelTo(p + Vector3.new(0, 60, 0), "Prehistoric") else PX.toast("Khong co Prehistoric", "err") end
    end, 13)
    PX.button(pg, "Submerged Island (Tau ngam NPC)", function()
        PX.stopMove(); PX.clearHold()
        PX.Sub.phase, PX.Sub.cool, PX.Sub.tries = "idle", 0, 0
        PX.subSkipT = 0
        PX.beginSubTrip(nil, "Xuong Submerged", true)
        PX.driveSubTrip(30)
        PX.toast("Dang bay toi tau ngam NPC...", "ok")
    end, 14, nil, "Dao Ca Tiki - tu dong qua Submarine Worker")

    PX.section(pg, "QUICK TP", 20)
    local host = PX.mk("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BorderSizePixel = 0,
        LayoutOrder = 21,
    }, pg)
    PX.mk("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, host)
    PX.renderQuickTP(host)
    PX.button(pg, "Refresh Quick TP", function() PX.renderQuickTP(host); PX.toast("Da lam moi TP", "ok") end, 22)
end

-- 11. Stats
function PX.buildTabStats()
    local pg = PX.newTab("Stats", "Stats", 13)
    PX.section(pg, "POINTS & LEVEL", 1)
    PX.statsInfoLbl = PX.infoRow(pg, "Points: 0   |   Level: ...", 2)

    PX.section(pg, "AUTO STATS", 10)
    PX.toggle(pg, "Auto Tang Chi So", "StatAuto", nil, 11, "Tu cong diem vao chi so uu tien")
    PX.dropdown(pg, "Chi so uu tien", "StatPriority", PX.STATS, 12)
    for i, st in ipairs({ "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }) do
        PX.button(pg, "+10 " .. st, function()
            PX.invoke("AddPoint", st, 10)
            PX.toast("+10 " .. st, "ok")
        end, 12 + i)
    end
end

-- 12. Sea Event (compact RealKid-style layout v6.6)
function PX.buildTabSea()
    local pg = PX.newTab("Sea", "Sea Event", 14)
    PX.section(pg, "SEA EVENT / SETTING SAIL", 1)
    PX.button(pg, "Remove Sky Fog", function()
        F.NoFog = true; PX.setNoFog(true); PX.syncAll(); PX.toast("Da xoa suong mu!", "ok")
    end, 2, nil, "Xoa suong mu, hieu ung troi de tang FPS")
    PX.dropdown(pg, "Choose Sea Level", "SeaZone", PX.ZONE_NAMES, 3)
    PX.numbox(pg, "Boat Speed", "BoatSpeed", 20, 100, 500, 4, function() F.BoatSpeedOn = true end)
    PX.toggle(pg, "Auto Sail Boat", "AutoSailSea", function(v) if not v then PX.stopMove() end end, 5, "Tu di ra bien bang thuyen")
    PX.toggle(pg, "Auto Return To Boat", "SeaReturnBoat", nil, 6, "Tu quay ve thuyen khi danh xong")
    PX.button(pg, "Go To My Boat", function()
        local _, seat = PX.findMyBoat()
        if seat then PX.travelTo(seat.Position + Vector3.new(0, 4, 0), "Thuyen") else PX.toast("Khong thay Thuyen!", "err") end
    end, 7)
    PX.dropdown(pg, "Choose Sea Event", "SeaTarget", PX.SEA_TARGETS, 8)
    PX.toggle(pg, "Auto Escape Low HP", "SeaDodge", nil, 9, "Auto ne khi yeu mau")
    PX.numbox(pg, "Escape HP (%)", "SeaHP", 5, 5, 90, 10)
    PX.toggle(pg, "Cycle Weapons & Skills", "SeaCycleWeapon", nil, 11)
    PX.numbox(pg, "Hover Height", "SeaHeight", 4, 24, 90, 12)
    PX.toggle(pg, "Auto Farm Sea Event", "SeaKill", function(v) if not v then PX.clearHold(); PX.stopMove() end end, 13, "Tu dong farm muc tieu da chon")

    PX.section(pg, "SPECIAL STATUS", 20)
    PX.seaMoonLbl   = PX.infoRow(pg, "Moon Phase: ...", 21)
    PX.seaMirageLbl = PX.infoRow(pg, "Mirage Island: ❌", 22)
    PX.seaKitLbl    = PX.infoRow(pg, "Kitsune Island: ❌", 23)
    PX.seaPreLbl    = PX.infoRow(pg, "Prehistoric Island: ❌", 24)
    PX.seaFrozenLbl = PX.infoRow(pg, "Frozen Dimension: ❌", 25)
end

-- 15. Volcano Island (Prehistoric Island Event)
-- [PX-PATCH v7.0]
function PX.buildTabVolcano()
    local pg = PX.newTab("Volcano", "Volcano Island", 15)
    PX.section(pg, "TRANG THAI VOLCANO / PREHISTORIC", 1)
    PX.volcStatusLbl = PX.infoRow(pg, "Prehistoric Island: ❌", 2)
    PX.volcDetailLbl = PX.infoRow(pg, "Cracks: 0 | Rewards: 0", 3)

    PX.section(pg, "TU DONG DAO VOLCANO", 10)
    PX.toggle(pg, "Auto Volcano / Prehistoric Event", "AutoVolcano", function(v)
        if not v then PX.Volcano.state.curCrack = nil; PX.clearHold(); PX.stopMove() end
    end, 11, "Tu ra Zone 6 tim dao, khoi dong Relic, han vet nut, diet Golem & nhat Trung")
    PX.toggle(pg, "Auto Sail Sea Danger 6 (Zone 6)", "AutoVolcanoSail", nil, 12, "Tu lai thuyen ra vung bien nguy hiem de goi dao")
    PX.toggle(pg, "Auto Start Fossil Relic", "AutoVolcanoStart", nil, 13, "Tu bam kich hoat su kien 5 phut tai xuong T-Rex")
    PX.toggle(pg, "Auto Seal Pressure Cracks", "AutoVolcanoPressure", nil, 14, "Tu han vet nut cam duoi tran dung nham an toan")
    PX.toggle(pg, "Auto Defend Lava Golems", "AutoVolcanoGolems", nil, 15, "Uu tien ha Lava Golem gan Relic nhat")
    PX.toggle(pg, "Auto Collect Dragon Egg & Bones", "AutoVolcanoLoot", nil, 16, "Tu nhat Trung Rong & Xuong Khung Long ngay khi roi")
    PX.dropdown(pg, "Vu khi han vet nut", "VolcanoWeapon", PX.VOLCANO_WEAPONS, 17)

    PX.section(pg, "HANH DONG NHANH", 25)
    PX.button(pg, "Bay toi Dao Prehistoric / Volcano", function()
        local p = PX.Volcano.findIsland()
        if p then PX.travelTo(p + Vector3.new(0, 60, 0), "Prehistoric Island") else PX.toast("Chua co dao Prehistoric trong server!", "err") end
    end, 26)
    PX.button(pg, "Bay toi Fossil Relic (Start)", function()
        local _, isl = PX.Volcano.findIsland()
        local rp = PX.Volcano.findRelic(isl)
        if rp then PX.travelTo(rp.Position + Vector3.new(0, 6, 0), "Fossil Relic") else PX.toast("Khong thay Fossil Relic!", "err") end
    end, 27)
    PX.button(pg, "Nhat ngay Trung Rong & Xuong", function()
        local r = PX.hrp()
        local _, isl = PX.Volcano.findIsland()
        local list = PX.Volcano.findRewards(isl, r)
        if list and list[1] then PX.travelTo(list[1].pos + Vector3.new(0, 2, 0), "Dragon Egg / Bone")
        else PX.toast("Chua thay Trung / Xuong roi!", "err") end
    end, 28)
end

-- 16. Settings
function PX.buildTabSettings()
    local pg = PX.newTab("Settings", "Settings", 16)
    PX.section(pg, "MOVEMENT & WATER", 1)
    PX.toggle(pg, "Walk on Water (Tu dong dung tren nuoc)", "WalkOnWater", function(v)
        if not v then PX.cleanupWalkOnWater() end
    end, 2, "Tu dong bat san - dung/di tren mat bien khong chim, khong mat mau")
    PX.numbox(pg, "Toc do bay (120-305)", "FlySpeed", 10, 120, 305, 3)
    PX.numbox(pg, "Do cao bay mac dinh", "FlyHeight", 20, 40, 350, 4)
    PX.toggle(pg, "Bay tu do (WASD)", "Fly", function(v) if not v then PX.stopMove() end end, 5)
    PX.toggle(pg, "Tu cuu khi ket (Anti-Stuck)", "AntiStuck", nil, 6)
    PX.button(pg, "Dung bay ngay lap tuc", function()
        if PX.cancelPortalHop then PX.cancelPortalHop() end
        PX.cancelSubTrip(); PX.stopMove(); PX.clearHold(); PX.toast("Da dung bay")
    end, 7)

    PX.section(pg, "CHARACTER", 15)
    PX.toggle(pg, "Character Noclip", "NoClip", nil, 16, "Cho nhan vat di xuyen vat can")
    PX.numbox(pg, "WalkSpeed", "Speed", 5, 16, 400, 17, function(v)
        local h = PX.hum(); if h and F.SpeedOn then safe(function() h.WalkSpeed = v end) end
    end)
    PX.toggle(pg, "Bat WalkSpeed tuy chinh", "SpeedOn", nil, 18)
    PX.numbox(pg, "JumpPower", "Jump", 5, 50, 400, 19, function(v)
        local h = PX.hum(); if h and F.JumpOn then safe(function() h.JumpPower = v; h.UseJumpPower = true end) end
    end)
    PX.toggle(pg, "Bat JumpPower tuy chinh", "JumpOn", nil, 20)

    PX.section(pg, "TEAM & PERFORMANCE", 30)
    PX.dropdown(pg, "Choose Team", "SelectedTeam", { "Marines", "Pirates" }, 31)
    PX.button(pg, "Join Selected Team", function()
        PX.invoke("SetTeam", F.SelectedTeam or "Marines")
        PX.toast("Team: " .. tostring(F.SelectedTeam), "ok")
    end, 32, nil, "Doi sang team dang chon")
    PX.toggle(pg, "Low CPU / Fix Lag", "LowCPU", function(v) PX.setLowCPU(v) end, 33)
    PX.toggle(pg, "Remove Fog", "NoFog", function(v) PX.setNoFog(v) end, 34)
    PX.toggle(pg, "Fullbright", "Fullbright", function(v) PX.setFullbright(v) end, 35)
    PX.button(pg, "FPS Boost (Xoa hieu ung)", PX.fpsBoost, 36)
    PX.toggle(pg, "Anti AFK", "AntiAFK", nil, 37)
    PX.toggle(pg, "Stop when got God's Chalice / Fist of Darkness", "StopOnSpecialItem", nil, 38, "Dung moi thu khi nhat duoc item hiem")
end

-- 14. Discord Webhook
function PX.buildTabWebhook()
    local pg = PX.newTab("Webhook", "Discord Webhook", 17)
    PX.section(pg, "CONFIG", 1)
    PX.textbox(pg, "URL Webhook Discord", "HookURL", 2)
    PX.textbox(pg, "Discord User ID (mention)", "DiscordUserId", 3)

    PX.section(pg, "ACCOUNT REPORTS", 10)
    PX.toggle(pg, "Account Profile Alert (5m)", "HookProfile", nil, 11, "Gui bao cao tai khoan moi 5 phut")
    PX.button(pg, "Gui bao cao tai khoan ngay", function()
        if not F.HookURL or F.HookURL == "" then PX.toast("Chua dan URL Webhook!", "err"); return end
        PX.sendProfileReport()
        PX.toast("Da gui bao cao tai khoan!", "ok")
    end, 12, nil, "Kiem tra thong tin va ket noi Webhook")
    PX.toggle(pg, "Stored Fruit / Gacha Alert", "HookFruit", nil, 13)
    PX.toggle(pg, "Boss / Mirage Alert", "HookEvent", nil, 14)
    PX.toggle(pg, "Level Up Alert", "HookLevel", nil, 15)
    PX.toggle(pg, "Death Alert", "HookDeath", nil, 16)
end

-- 15. UI Settings
function PX.buildTabUISettings()
    local pg = PX.newTab("UISettings", "UI Settings", 18)
    PX.section(pg, "INTERFACE", 1)
    PX.dropdown(pg, "Language", "Lang", { "vi", "en" }, 2, function() PX.refreshLang() end)
    PX.dropdown(pg, "Theme", "Theme", PX.THEME_NAMES, 3, function(v)
        PX.applyTheme(v)
        PX.toast("Theme: " .. v, "ok")
    end)
    PX.numbox(pg, "Window Transparency (%)", "WindowTrans", 5, 0, 50, 4, function(v)
        PX.applyWindowTrans(v)
    end)

    PX.section(pg, "CONFIG", 15)
    PX.button(pg, "Save Config", function()
        local how = PX.saveConfig()
        PX.toast(how and ("Saved (" .. how .. ")") or "Save failed", how and "ok" or "err")
    end, 16)
    PX.button(pg, "Load Config", function()
        local ok = PX.loadConfig()
        PX.toast(ok and "Config Loaded!" or "No config found", ok and "ok" or "err")
    end, 17)
    PX.button(pg, "Delete Config", function()
        if type(delfile) == "function" then safe(function() delfile(PX.CONFIG_FILE) end) end
        if getgenv then getgenv()[PX.CONFIG_KEY] = nil end
        PX.toast("Config Deleted!")
    end, 18)

    PX.section(pg, "MENU", 25)
    PX.button(pg, "Unload UI", function()
        for k, v in pairs(F) do if type(v) == "boolean" then F[k] = false end end
        F.Stop = true
        PX.safeSkyActive = false
        safe(function() if RS then RS:UnbindFromRenderStep("PulseX_Move") end end)
        PX.cancelSubTrip(); PX.cleanupWalkOnWater()
        PX.clearHold(); PX.clearESP(); PX.setFullbright(false); PX.setNoFog(false)
        PX.setLowCPU(false); PX.restoreNoClip(); PX.stopMove(); PX.releaseFlightRig()
        safe(function() sg:Destroy() end)
    end, 26, THEME.Danger, "Completely removes the menu from the game")
end

-- Build all 18 continuous sidebar tabs (v7.0)
PX.buildTabOverview()
PX.buildTabServer()
PX.buildTabShop()
PX.buildTabFarm()
PX.buildTabQuest3000()
PX.buildTabChristmas()
PX.buildTabQuestItem()
PX.buildTabCombat()
PX.buildTabPvP()
PX.buildTabESP()
PX.buildTabFruitsRaid()
PX.buildTabTeleport()
PX.buildTabStats()
PX.buildTabSea()
PX.buildTabVolcano()
PX.buildTabSettings()
PX.buildTabWebhook()
PX.buildTabUISettings()
PX.showPage("Overview")


--====================== FLOATING TOGGLE BUTTON & RIGHTSHIFT ======================
PX.uiVisible = false
PX.FloatBtn = PX.mk("TextButton", {
    BackgroundColor3 = THEME.Panel,
    BackgroundTransparency = 0.04,
    Position = UDim2.new(0, 14, 1, -68),
    Size = UDim2.new(0, 48, 0, 48),
    BorderSizePixel = 0,
    Text = "",
    AutoButtonColor = false,
    Visible = false,
}, sg)
PX.corner(PX.FloatBtn, 24)
PX.FloatStroke = PX.mk("UIStroke", { Color = THEME.Accent, Thickness = 2, Transparency = 0.08 }, PX.FloatBtn)
PX.buildCrestIcon(PX.FloatBtn, "orb")
PX.bindAccent(function()
    PX.FloatBtn.BackgroundColor3 = THEME.Panel
    PX.FloatStroke.Color = THEME.Accent
end)

PX.fDrag, PX.fMoved, PX.fStart, PX.fPos = false, false, nil, nil
PX.FloatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        PX.fDrag, PX.fMoved, PX.fStart, PX.fPos = true, false, input.Position, PX.FloatBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then PX.fDrag = false end
        end)
    end
end)
if UIS then
    UIS.InputChanged:Connect(function(input)
        if PX.fDrag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - PX.fStart
            if d.Magnitude > 5 then PX.fMoved = true end
            PX.FloatBtn.Position = UDim2.new(PX.fPos.X.Scale, PX.fPos.X.Offset + d.X, PX.fPos.Y.Scale, PX.fPos.Y.Offset + d.Y)
        end
    end)
end

function PX.setVisible(v)
    if v == PX.uiVisible then return end
    PX.uiVisible = v
    if v then
        PX.FloatBtn.Visible = false
        PX.Main.Visible = true
        PX.fit()
        PX.scr.Scale = PX.baseScale * 0.9
        PX.tw(PX.scr, 0.2, { Scale = PX.baseScale }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    else
        local t = PX.tw(PX.scr, 0.15, { Scale = PX.baseScale * 0.9 }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        if t then
            t.Completed:Connect(function()
                if not PX.uiVisible then PX.Main.Visible = false; PX.FloatBtn.Visible = true end
            end)
        else
            PX.Main.Visible = false; PX.FloatBtn.Visible = true
        end
    end
end

PX.FloatBtn.MouseButton1Click:Connect(function() if not PX.fMoved then PX.setVisible(true) end end)
PX.HideBtn.MouseButton1Click:Connect(function()
    PX.setVisible(false)
    PX.toast(F.Lang == "en" and "UI Hidden - LeftCtrl or floating icon" or "Da an UI - Ctrl Trai / nut icon goc trai")
end)
if UIS then
    safe(function()
        UIS.InputBegan:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.LeftControl and not UIS:GetFocusedTextBox() then
                PX.setVisible(not PX.uiVisible)
            end
        end)
    end)
end

--====================== RESPAWN & RENDERSTEP / STEPPED ======================
function PX.bindChar(c)
    if not c then return end
    local h = c:WaitForChild("Humanoid", 10)
    if h then
        safe(function()
            h.Died:Connect(function()
                if F.HookDeath then PX.hook("Character died | Lv." .. tostring(PX.statValue("Level"))) end
            end)
        end)
    end
end
if plr and plr.Character then task.spawn(function() safe(PX.bindChar, plr.Character) end) end
if plr then
    safe(function()
        plr.CharacterAdded:Connect(function(c)
            task.wait(1)
            if PX.cancelPortalHop then PX.cancelPortalHop() end
            PX.cancelSubTrip(); PX.stopMove(); PX.clearHold(); PX.safeSkyActive = false
            PX.origCollide, PX.noclipParts, PX.noclipChar = {}, {}, nil
            local h = PX.hum()
            if h then
                if F.SpeedOn then safe(function() h.WalkSpeed = F.Speed end) end
                if F.JumpOn then safe(function() h.JumpPower = F.Jump; h.UseJumpPower = true end) end
            end
            task.spawn(function() safe(PX.bindChar, c) end)
        end)
    end)
end

if RS then
    -- [PX-PATCH v6.7] Step PBD flight in Heartbeat and lock WaterPad + NoClip pre-physics in Stepped
    safe(function() RS:UnbindFromRenderStep("PulseX_Move") end)
    safe(function()
        RS.Heartbeat:Connect(function(dt)
            if not F.Stop then
                safe(PX.stepMove, dt)
                safe(PX.stepWalkOnWater)
            end
        end)
    end)
    safe(function()
        RS.Stepped:Connect(function()
            if F.Stop then return end
            safe(PX.stepWalkOnWater)
            local need = F.NoClip or PX.Move.target ~= nil or PX.Hold.part ~= nil or PX.Hold.staticPos ~= nil or F.Fly or PX.safeSkyActive
            if need then PX.applyNoClip() elseif PX.noclipActive then PX.restoreNoClip() end
        end)
    end)
end

--====================== FARM LOGIC & MAIN LOOP ======================
PX.questTick = 0

function PX.farmWant()
    if F.FarmSelectedMob and F.SelectedMob ~= "" and F.SelectedMob ~= "No mobs found" then
        return F.SelectedMob
    end
    local m = F.FarmMode
    if m == "Name" or m == "Mastery" then return (F.MobName ~= "" and F.MobName) or F.SelectedMob or "" end
    if m == "Quest" then
        local q = PX.questTargetMob()
        if q ~= "" then return q end
        return ""
    end
    -- [PX-PATCH v6.9] Allow Submerged endgame quests (Lv 2600..3000) via submarine
    local subUnavailable = (F.UseSub == false) or PX.subCooling()
        or ((PX.subSkipT or 0) ~= 0 and (os.clock() - PX.subSkipT) < 180)
    if m == "Level" then
        if PX.hasQuest() then
            local q = PX.questTargetMob()
            if q and q ~= "" then
                local qq = PX.questForMob(q)
                local isSubQ = qq and tostring(qq[3]):find("Submerged", 1, true) ~= nil
                if not (isSubQ and subUnavailable and not PX.inSubmergedZone()) then
                    return q
                end
            end
        end
        local cq = PX.currentQuest()
        local isSub = cq and tostring(cq[3]):find("Submerged", 1, true) ~= nil
        if isSub and subUnavailable and not PX.inSubmergedZone() then
            local hi = PX.bestSpawnMobForLevel(2749)
            if hi then return hi end
            return "Skull Slayer"
        end
        return cq and cq[2] or ""
    end
    return ""
end

-- [PX-PATCH v7.1] Cached densest camp centroid per sea:mob (30s TTL) to eliminate per-tick scans
function PX.campCenterForMob(want, cq)
    local target = (want and want ~= "" and want) or (cq and cq[2])
    if target and target ~= "" then
        local sea = PX.getSea()
        if PX.campCacheSea ~= sea then
            PX.campCache, PX.campCacheSea = {}, sea
        end
        local cKey = tostring(sea) .. ":" .. target
        local cached = PX.campCache[cKey]
        if cached and (os.clock() - cached.t) < 30 then
            return cached.pos
        end
        local wo = workspace:FindFirstChild("_WorldOrigin")
        local es = wo and wo:FindFirstChild("EnemySpawns")
        if es then
            local pts = {}
            for _, s in ipairs(es:GetChildren()) do
                if PX.nameMatch(s.Name, target) then
                    local pos = safe(function()
                        if s:IsA("BasePart") then return s.Position end
                        local p = s:FindFirstChild("HumanoidRootPart") or s.PrimaryPart
                        return p and p.Position or s:GetPivot().Position
                    end)
                    if pos then pts[#pts + 1] = pos end
                end
            end
            if #pts > 0 then
                local bestSeed, bestCnt = pts[1], -1
                for _, a in ipairs(pts) do
                    local cnt = 0
                    for _, b in ipairs(pts) do
                        if (a - b).Magnitude <= 260 then cnt = cnt + 1 end
                    end
                    if cnt > bestCnt then bestSeed, bestCnt = a, cnt end
                end
                local sumX, sumZ, maxY, n = 0, 0, -math.huge, 0
                for _, p in ipairs(pts) do
                    if (p - bestSeed).Magnitude <= 240 then
                        sumX, sumZ, n = sumX + p.X, sumZ + p.Z, n + 1
                        if p.Y > maxY then maxY = p.Y end
                    end
                end
                if n > 0 then
                    local res = Vector3.new(sumX / n, maxY, sumZ / n)
                    PX.campCache[cKey] = { pos = res, t = os.clock() }
                    return res
                end
            end
        end
    end
    return PX.areaForMob(want, cq)
end

-- [PX-PATCH v7.1] Smart Quest Handler: auto-abandon outdated quest, Sea zone routing, remote-first accept, adaptive backoff
function PX.handleQuest(r)
    local cq = (F.FarmSelectedMob and PX.questForMob(F.SelectedMob)) or PX.currentQuest()
    if PX.hasQuest() then
        if F.FarmMode == "Level" and not F.FarmSelectedMob and F.AutoAbandonWrongQuest ~= false and cq then
            local activeMob = PX.questTargetMob()
            if activeMob ~= "" and not PX.nameMatch(activeMob, cq[2]) then
                if (os.clock() - (PX.abandonTick or 0)) >= 3.0 then
                    PX.abandonTick = os.clock()
                    PX.invoke("AbandonQuest")
                    PX.clearHold()
                    if PX.Move.target then PX.stopMove() end
                    PX.questFailName = nil
                    PX.questFailCnt = 0
                    PX.questDoneSince = nil
                    PX.setAction("Huy quest cu -> nhan " .. tostring(cq[2]))
                    task.wait(0.25)
                end
                if PX.hasQuest() then return false end
            else
                return false
            end
        else
            return false
        end
    end
    if PX.stepSubTrip() then return true end
    if os.clock() - PX.questTick < 2.0 then return false end
    if not cq then return false end
    local qName = tostring(cq[3] or "")
    if PX.questIsSubmerged(nil, cq) and not PX.inSubmergedZone() then
        local subUnavailable = (F.UseSub == false) or PX.subCooling()
            or ((PX.subSkipT or 0) ~= 0 and (os.clock() - PX.subSkipT) < 180)
        if subUnavailable then
            local fallbackQ = PX.questForMob("Skull Slayer")
            if fallbackQ then cq = fallbackQ; qName = tostring(cq[3] or "") else return false end
        else
            PX.beginSubTrip(nil)
            return true
        end
    end
    local backoff = ((PX.questFailCnt or 0) >= 3) and 15 or 6
    if PX.questFailName == qName and (os.clock() - (PX.questFailT or 0) < backoff) then return false end
    local npcPos = PX.resolveQuestNPCPos(cq) or PX.questNPCPos
    if not npcPos then return false end
    if PX.ensureQuestZone(r, npcPos, cq) then return true end
    local dist = (npcPos - r.Position).Magnitude
    -- Remote-first StartQuest when already on the same island (<= 600 studs) to skip unnecessary travel
    if dist <= 600 and (os.clock() - (PX.remoteQuestTryT or 0)) >= 4.0 then
        PX.remoteQuestTryT = os.clock()
        PX.invoke("StartQuest", cq[3], cq[4])
        task.wait(0.22)
        if PX.hasQuest() then
            PX.questNPCPos = npcPos
            PX.questFailName = nil
            PX.questFailCnt = 0
            PX.questTick = 0
            PX.questDoneSince = nil
            PX.setAction("Quest (nhanh): " .. tostring(cq[2]))
            return false
        end
    end
    if dist > 32 then
        PX.clearHold()
        if not PX.Move.target then
            PX.routeTo(npcPos, { label = "NPC " .. tostring(cq[5] or cq[3]), yOff = 6, cq = cq })
        end
        PX.setAction("Bay ve NPC " .. tostring(cq[5] or "Quest"))
        return true
    end
    PX.questTick = os.clock()
    if PX.Move.target then PX.stopMove() end
    PX.invoke("StartQuest", cq[3], cq[4])
    task.wait(0.25)
    if not PX.hasQuest() then task.wait(0.2) end
    local ok = PX.hasQuest()
    if ok then
        PX.questNPCPos = PX.resolveQuestNPCPos(cq) or r.Position
        PX.questFailName = nil
        PX.questFailCnt = 0
        PX.questTick = 0
        PX.questDoneSince = nil
        PX.setAction("Quest: " .. tostring(cq[2]))
    else
        PX.questFailName = qName
        PX.questFailT = os.clock()
        PX.questFailCnt = (PX.questFailCnt or 0) + 1
    end
    return false
end

-- [PX-PATCH v6.9] Lock stationary at 1 fixed camp spot, stack all mobs tightly right beneath player
function PX.farmApproach(r, part, model, followFn, mobKey, campPos)
    local hgt = math.clamp(tonumber(F.Height) or 19, 10, 80)
    local key = tostring(mobKey or (model and model.Name) or "")
    local inSub = PX.inSubmergedZone and PX.inSubmergedZone()
    local follow = followFn
    if not campPos and followFn then
        follow = function()
            local v = safe(followFn)
            if typeof(v) == "Vector3" and F.BringMob and not inSub then
                local wyf = PX.waterSurfaceY(v)
                if wyf then return Vector3.new(v.X, wyf + 20, v.Z) end
            end
            return v
        end
    end
    local sp = PX.Hold.staticPos
    if sp then
        local reach = math.max(tonumber(F.BringRange) or 340, 360)
        if PX.Hold.mobKey ~= key or PX.planarDist(part.Position, sp) > reach then
            PX.clearHold()
            sp = nil
        end
    end
    if not sp then
        local anchorBase = campPos or part.Position
        local wy0 = (F.BringMob and not inSub and PX.waterSurfaceY(anchorBase)) or nil
        if wy0 then anchorBase = Vector3.new(anchorBase.X, wy0 + 20, anchorBase.Z) end
        local targetSpot = Vector3.new(anchorBase.X, anchorBase.Y + hgt, anchorBase.Z)
        if (targetSpot - r.Position).Magnitude > 34 then
            PX.clearHold()
            if not PX.Move.target then
                PX.routeTo(anchorBase, { label = tostring(model and model.Name or key), yOff = hgt, follow = (campPos and nil or follow) })
            end
            return true
        end
        if PX.Move.target then PX.stopMove() end
        sp = targetSpot
        PX.Hold.staticPos = sp
        PX.Hold.anchor = sp
        PX.Hold.mobKey = key
        PX.Hold.emptyT = nil
        PX.Hold.locked = false
        PX.Hold.part, PX.Hold.model, PX.Hold.customY = nil, model, hgt
    else
        if PX.Move.target then PX.stopMove() end
        PX.Hold.emptyT = nil
        PX.Hold.part, PX.Hold.model, PX.Hold.customY = nil, model, hgt
    end
    if F.BringMob then
        PX.bringMobs(model, PX.Hold.staticPos)
    end
    return false
end

function PX.farmStep(r)
    local m = F.FarmSelectedMob and "Name" or F.FarmMode
    if m == "Bones" then
        local bonesCamp = Vector3.new(-9500, 145, 5780)
        local part, model = PX.nearestMobAny(4000, PX.BONE_MOBS)
        if not part then
            if PX.Hold.staticPos and PX.Hold.mobKey == "__BONES__" and (PX.Hold.staticPos - r.Position).Magnitude <= 65 then
                PX.Hold.emptyT = PX.Hold.emptyT or os.clock()
                if (os.clock() - PX.Hold.emptyT) < 14 then
                    PX.setAction("Cho quai Bones hoi sinh tai cho...")
                    return
                end
            end
            PX.clearHold()
            if not PX.Move.target then PX.routeTo(bonesCamp, { label = "Haunted Castle", yOff = 22 }) end
            PX.setAction("Bones -> Haunted Castle")
            return
        end
        if PX.farmApproach(r, part, model, nil, "__BONES__", bonesCamp) then return end
        PX.setAction("Farm Bones: " .. model.Name)
        PX.doAttack(F.Weapon)
        if F.Skill then PX.doSkill(F.Weapon) end
        return
    end

    if m == "Katakuri" then
        local cakeCamp = Vector3.new(-2037, 65, -12550)
        local boss = PX.nearestMobAny(4000, { "Cake Prince", "Dough King", "Katakuri" })
        local part, model
        if boss then
            part = boss
            model = boss.Parent
        else
            part, model = PX.nearestMobAny(4000, PX.CAKE_MOBS)
        end
        if not part then
            if F.AutoCakeDim then PX.invoke("CakePrinceSpawner") end
            if PX.Hold.staticPos and PX.Hold.mobKey == "__CAKE__" and (PX.Hold.staticPos - r.Position).Magnitude <= 65 then
                PX.Hold.emptyT = PX.Hold.emptyT or os.clock()
                if (os.clock() - PX.Hold.emptyT) < 14 then
                    PX.setAction("Cho quai Cake hoi sinh tai cho...")
                    return
                end
            end
            PX.clearHold()
            if not PX.Move.target then PX.routeTo(cakeCamp, { label = "Cake Loaf", yOff = 22 }) end
            PX.setAction("Katakuri -> Cake Loaf")
            return
        end
        if PX.farmApproach(r, part, model, nil, "__CAKE__", cakeCamp) then return end
        PX.setAction("Farm Katakuri: " .. model.Name)
        PX.doAttack(F.Weapon)
        if F.Skill then PX.doSkill(F.Weapon) end
        return
    end

    -- [PX-PATCH v7.1] Smart turn-in grace (1.2s) + instant camp switch on level up + wide-island relocation
    if PX.stepSubTrip() then return end
    if F.Quest and (m == "Quest" or m == "Level" or (F.FarmSelectedMob and PX.questForMob(F.SelectedMob) ~= nil)) then
        if PX.hasQuest() and PX.questProgress() then
            PX.questDoneSince = PX.questDoneSince or os.clock()
            if (os.clock() - PX.questDoneSince) >= 1.2 then
                if PX.turnInQuest(r) then return end
            end
        else
            PX.questDoneSince = nil
        end
        if PX.handleQuest(r) then return end
    end

    local want = PX.farmWant()
    local cq = (F.FarmSelectedMob and PX.questForMob(F.SelectedMob)) or PX.currentQuest()
    if want ~= "" and PX.lastFarmWant and PX.lastFarmWant ~= want then
        PX.clearHold()
        if PX.Move.target then PX.stopMove() end
    end
    PX.lastFarmWant = want
    local rng = (want ~= "") and math.max(F.Range, 3000) or F.Range
    local part, model = PX.nearestMob(rng, want)

    if not part then
        -- Stay completely still at camp anchor for up to 14s waiting for current wave to respawn
        if PX.Hold.staticPos and PX.Hold.mobKey == tostring(want) and (PX.Hold.staticPos - r.Position).Magnitude <= 65 then
            PX.Hold.emptyT = PX.Hold.emptyT or os.clock()
            if (os.clock() - PX.Hold.emptyT) < 14 then
                PX.setAction("Cho quai hoi sinh tai cho: " .. tostring(want))
                return
            end
        end
        PX.clearHold()
        if PX.enterSubmergedIfNeeded(r, want) then return end
        if PX.stepSubTrip() then return end
        if PX.questIsSubmerged(want, cq) and not PX.inSubmergedZone()
            and F.UseSub ~= false and not PX.subCooling()
            and not ((PX.subSkipT or 0) ~= 0 and (os.clock() - PX.subSkipT) < 180) then
            PX.setAction("Cho tau ngam xuong Dao Ca Tiki")
            return
        end
        local dest = PX.campCenterForMob(want, cq)
        if dest then
            local wyD = F.BringMob and not PX.inSubmergedZone() and PX.waterSurfaceY(dest) or nil
            if wyD then dest = Vector3.new(dest.X, wyD + 20, dest.Z) end
            if not PX.Move.target then
                PX.routeTo(dest, { label = "bai " .. tostring(want), yOff = math.clamp(tonumber(F.Height) or 19, 10, 80), cq = cq })
            end
            PX.setAction("Toi bai: " .. tostring(want))
        end
        return
    end

    local campPos = PX.campCenterForMob(want, cq)
    if campPos and PX.planarDist(part.Position, campPos) > 340 then
        campPos = part.Position
    end
    if PX.farmApproach(r, part, model, nil, want, campPos) then return end

    if m == "Mastery" then
        local mh = model:FindFirstChildOfClass("Humanoid")
        local pct = (mh and mh.MaxHealth > 0) and (mh.Health / mh.MaxHealth * 100) or 100
        if pct <= F.MasteryHP then
            PX.setAction("Mastery Skill (" .. math.floor(pct) .. "%)")
            PX.doSkill(F.MasteryWeapon)
        else
            PX.setAction("Mastery M1 (" .. math.floor(pct) .. "%)")
            PX.doAttack(F.Weapon)
        end
    else
        PX.setAction("Farm: " .. model.Name)
        PX.doAttack(F.Weapon)
        if F.Skill then PX.doSkill(F.Weapon) end
    end
end

function PX.updateStatusUI(r, lastLvl)
    local elapsed = os.clock() - PX.SessionStart
    local eh, em, es = math.floor(elapsed / 3600), math.floor((elapsed % 3600) / 60), math.floor(elapsed % 60)
    local lvl, beli, frag, race = PX.statValue("Level"), PX.statValue("Beli"), PX.statValue("Fragments"), PX.statValue("Race")
    if F.HookLevel and tonumber(lvl) and tonumber(lastLvl) and tonumber(lvl) > tonumber(lastLvl) then
        PX.hook("Level Up: " .. tostring(lastLvl) .. " -> " .. tostring(lvl))
    end
    local moon = safe(function()
        local id = Lighting and Lighting:FindFirstChild("Sky") and Lighting.Sky.MoonTextureId or ""
        if tostring(id):find("9709149431") then return "Full Moon! ✅" end
        if tostring(id):find("9709149052") then return "7/8 Moon" end
        return "Normal"
    end) or "Normal"
    local hasMir = PX.findSpecialIsland("mirage") ~= nil
    local hasKit = PX.findSpecialIsland("kitsune") ~= nil
    local hasPre = PX.findSpecialIsland("prehistoric") ~= nil
    local hasFro = PX.findSpecialIsland("frozen") ~= nil
    local bossN = #PX.listBossNames() - 1
    local fruitN = #PX.findFruits()
    if PX.stTimeLbl then PX.stTimeLbl.Text = string.format("Session: %dh %dm %ds | Sea %d", eh, em, es, PX.getSea()) end
    if PX.TopLvLbl then PX.TopLvLbl.Text = "Lv. " .. tostring(lvl) .. "  •  " .. tostring(race) end
    if PX.TopBeliLbl then PX.TopBeliLbl.Text = "Beli: " .. tostring(beli) .. "  |  Frag: " .. tostring(frag) end
    if PX.StatusLbl then
        PX.StatusLbl.Text = string.format("Sea %d  •  %dms  •  %d players", PX.getSea(), PX.pingValue(), Players and #Players:GetPlayers() or 0)
    end
    if PX.stAccountLbl then PX.stAccountLbl.Text = string.format("Lv.%s | Beli: %s | Frag: %s | %s", tostring(lvl), tostring(beli), tostring(frag), tostring(race)) end
    if PX.stMoonLbl then PX.stMoonLbl.Text = "Moon Phase: " .. tostring(moon) end
    if PX.homeLv then PX.homeLv.Text = "Level " .. tostring(lvl) .. "   |   Beli: " .. tostring(beli) end
    if PX.homeSea then PX.homeSea.Text = string.format("Sea %d   |   Race: %s", PX.getSea(), tostring(race)) end
    if PX.homeAct then PX.homeAct.Text = "Dang lam: " .. ((F.Action ~= "" and F.Action) or "San sang") end
    if PX.stMirageLbl then PX.stMirageLbl.Text = "Mirage Island: " .. (hasMir and "✅" or "❌") end
    if PX.stKitLbl then PX.stKitLbl.Text = "Kitsune Island: " .. (hasKit and "✅" or "❌") end
    if PX.stPreLbl then PX.stPreLbl.Text = "Prehistoric Island: " .. (hasPre and "✅" or "❌") end
    if PX.stFrozenLbl then PX.stFrozenLbl.Text = "Frozen Dimension: " .. (hasFro and "✅" or "❌") end
    if PX.stBossLbl then PX.stBossLbl.Text = "Active Bosses: " .. (bossN > 0 and (bossN .. " ✅") or "❌") end
    if PX.stFruitLbl then PX.stFruitLbl.Text = "Dropped Fruit: " .. (fruitN > 0 and (fruitN .. " ✅") or "❌") end
    if PX.stMetaLbl then
        PX.stMetaLbl.Text = string.format("Ping: %dms | Players: %d", PX.pingValue(), Players and #Players:GetPlayers() or 0)
    end
    -- [PX-PATCH v6.4] Live status updates for new video-aligned tabs
    if PX.chkFarmLbl then
        local active = {}
        if F.Farm then active[#active + 1] = "Auto Farm (" .. tostring(F.FarmMode) .. ")" end
        if F.FarmSelectedMob then active[#active + 1] = "Farm Mob" end
        if F.BossAuto then active[#active + 1] = "Auto Boss" end
        if F.AutoElite then active[#active + 1] = "Elite" end
        if F.Chest then active[#active + 1] = "Chest" end
        if F.Fruit then active[#active + 1] = "Fruit" end
        if F.RaidAuto or F.RaidKill then active[#active + 1] = "Raid" end
        if F.SeaKill then active[#active + 1] = "Sea Event" end
        if F.AutoSailSea then active[#active + 1] = "Auto Sail" end
        if F.AutoBone then active[#active + 1] = "Bone" end
        if F.AutoGacha then active[#active + 1] = "Gacha" end
        if F.PvPAuto then active[#active + 1] = "PvP" end
        if F.AutoSecretQuest then active[#active + 1] = "Quest Lv 3000" end
        if F.AutoCombatV2 then active[#active + 1] = "Combat V2" end
        if F.AutoYoruV2 then active[#active + 1] = "Yoru V2" end
        if F.AutoYoruV3 then active[#active + 1] = "Yoru V3" end
        if F.AutoTikiBoss then active[#active + 1] = "Tiki Boss" end
        if F.AutoChristmas then active[#active + 1] = "Christmas" end
        if F.AutoVolcano then active[#active + 1] = "Volcano" end
        if F.AutoTravel then active[#active + 1] = "Auto Travel" end
        if #active > 0 then
            PX.chkFarmLbl.Text = "● Dang chay: " .. table.concat(active, ", ")
            PX.chkFarmLbl.TextColor3 = THEME.Ok
        else
            PX.chkFarmLbl.Text = "● Hien tai khong co chuc nang nao duoc kich hoat."
            PX.chkFarmLbl.TextColor3 = THEME.Muted
        end
    end
    if PX.bossStatusLbl then
        local b, bd = PX.findBoss(F.BossRange)
        if b then
            local bm = b.Parent and b.Parent.Name or "Boss"
            PX.bossStatusLbl.Text = string.format("Boss: %s (%dm)", bm, math.floor(bd or 0))
            PX.bossStatusLbl.TextColor3 = THEME.Ok
        else
            PX.bossStatusLbl.Text = "Boss Status: Chua co Boss trong pham vi"
            PX.bossStatusLbl.TextColor3 = THEME.Muted
        end
    end
    if PX.pvpCountLbl and Players then
        PX.pvpCountLbl.Text = string.format("All Players : %d / %d", #Players:GetPlayers(), Players.MaxPlayers or 12)
    end
    if PX.statsInfoLbl then
        local pts = safe(function() return plr.Data.Points.Value end) or 0
        PX.statsInfoLbl.Text = string.format("Points: %s   |   Level: %s", tostring(pts), tostring(lvl))
    end
    if PX.seaMoonLbl then PX.seaMoonLbl.Text = "Moon Phase: " .. tostring(moon) end
    if PX.seaMirageLbl then PX.seaMirageLbl.Text = "Mirage Island: " .. (hasMir and "✅" or "❌") end
    if PX.seaKitLbl then PX.seaKitLbl.Text = "Kitsune Island: " .. (hasKit and "✅" or "❌") end
    if PX.seaPreLbl then PX.seaPreLbl.Text = "Prehistoric Island: " .. (hasPre and "✅" or "❌") end
    if PX.seaFrozenLbl then PX.seaFrozenLbl.Text = "Frozen Dimension: " .. (hasFro and "✅" or "❌") end
    -- [PX-PATCH v6.5] Quest Lv 3000 / Combat V2 / Yoru live status labels
    if PX.secretQuestLbl then
        if PX.getSea() ~= PX.CFG.QUEST_3000.requiredSea then
            PX.secretQuestLbl.Text = "Upcoming Secret Quest: Can ve Sea 1"
            PX.secretQuestLbl.TextColor3 = THEME.Warn
        else
            PX.secretQuestLbl.Text = "Upcoming Secret Quest: " .. tostring(PX.Quest3000.state.lastStep or "Ready")
            PX.secretQuestLbl.TextColor3 = F.AutoSecretQuest and THEME.Ok or THEME.Text
        end
    end
    if PX.combatV2Lbl then
        local fm = PX.Quest3000.isFullMoon() and "Full Moon!" or "No Full Moon"
        PX.combatV2Lbl.Text = string.format("Combat V2 Status: Sea %d | %s", PX.getSea(), fm)
        PX.combatV2Lbl.TextColor3 = PX.Quest3000.isFullMoon() and THEME.Ok or THEME.Muted
    end
    if PX.yoruStatusLbl then
        local hasDB = PX.Yoru.findDarkBlade() ~= nil
        local hasFist = PX.Yoru.hasFist() ~= nil
        local stTxt = F.AutoYoruV2 and PX.Yoru.v2.status or (F.AutoYoruV3 and PX.Yoru.v3.status or "Idle")
        PX.yoruStatusLbl.Text = string.format("DB: %s | Fist: %s | %s", hasDB and "✅" or "❌", hasFist and "✅" or "❌", tostring(stTxt))
    end
    -- [PX-PATCH v6.6] Tiki Boss live status labels
    if PX.tyrantStatusLbl then
        local tb, tbm = PX.TikiBoss.findBoss()
        if tb and tbm then
            PX.tyrantStatusLbl.Text = "Tyrant of the Skies: SPAWNED! ✅"
            PX.tyrantStatusLbl.TextColor3 = THEME.Ok
        else
            PX.tyrantStatusLbl.Text = "Tyrant of the Skies: " .. tostring(PX.TikiBoss.state.status or "Khong co")
            PX.tyrantStatusLbl.TextColor3 = F.AutoTikiBoss and THEME.Text or THEME.Muted
        end
    end
    if PX.tyrantEyesLbl then
        local ec = PX.TikiBoss.countEyes()
        PX.tyrantEyesLbl.Text = string.format("Eyes Tyrant Status: %d/4", ec)
        PX.tyrantEyesLbl.TextColor3 = (ec >= 4) and THEME.Ok or THEME.Muted
    end
    -- [PX-PATCH v7.1] Live quest progress & next bracket status in Farm tab
    if PX.farmQuestLbl then
        local sea = PX.getSea()
        local lvlNum = tonumber(lvl) or 0
        local cq = PX.currentQuest()
        local nextLv = PX.nextQuestLevel and PX.nextQuestLevel() or nil
        local nxtTxt = ""
        if sea == 1 and lvlNum >= 700 then
            nxtTxt = " | Du cap sang Sea 2!"
        elseif sea == 2 and lvlNum >= 1500 then
            nxtTxt = " | Du cap sang Sea 3!"
        elseif nextLv then
            nxtTxt = " | Next Lv." .. tostring(nextLv)
        end
        if PX.hasQuest() then
            local _, cur, mx = PX.questProgress()
            local mob = PX.questTargetMob()
            PX.farmQuestLbl.Text = string.format("Quest: %s (%d/%d) | Sea %d%s", tostring(mob ~= "" and mob or (cq and cq[2] or "?")), cur, mx, sea, nxtTxt)
            PX.farmQuestLbl.TextColor3 = THEME.Ok
        else
            PX.farmQuestLbl.Text = string.format("Quest: %s (Chua nhan) | Sea %d%s", tostring(cq and cq[2] or "San sang"), sea, nxtTxt)
            PX.farmQuestLbl.TextColor3 = THEME.Muted
        end
    end
    -- [PX-PATCH v7.0] Christmas & Volcano live status labels
    if PX.xmasStatusLbl then
        local xIsl = PX.Christmas.findIsland()
        PX.xmasStatusLbl.Text = (xIsl and "North Pole: ACTIVE | " or "North Pole: Standby | ") .. tostring(PX.Christmas.state.status or "Idle")
        PX.xmasStatusLbl.TextColor3 = F.AutoChristmas and THEME.Ok or (xIsl and THEME.Text or THEME.Muted)
    end
    if PX.xmasDetailLbl then
        PX.xmasDetailLbl.Text = string.format("Gifts: %d | Boxes: %d", PX.Christmas.state.giftsFound or 0, PX.Christmas.state.boxesFound or 0)
    end
    if PX.volcStatusLbl then
        local vIsl = PX.Volcano.findIsland()
        PX.volcStatusLbl.Text = (vIsl and "Prehistoric: SPAWNED! ✅ | " or "Prehistoric: ❌ | ") .. tostring(PX.Volcano.state.status or "Idle")
        PX.volcStatusLbl.TextColor3 = vIsl and THEME.Ok or (F.AutoVolcano and THEME.Text or THEME.Muted)
    end
    if PX.volcDetailLbl then
        PX.volcDetailLbl.Text = string.format("Cracks: %d | Rewards: %d", PX.Volcano.state.cracksLeft or 0, PX.Volcano.state.rewardsLeft or 0)
    end
    return lvl
end

-- Dedicated Turbo Bone Auto-Trade Loop (~8 trades/sec, auto-sleeps 3s when out of bones/limit)
task.spawn(function()
    while not F.Stop do
        if F.AutoBone then
            local ok, res = pcall(function() return PX.invoke("Bones", "Buy", 1, 1) end)
            if ok and (res == 0 or res == false) then
                task.wait(3)
            else
                task.wait(0.12)
            end
        else
            task.wait(0.4)
        end
    end
end)

-- Main loop (optimized ticks)
task.spawn(function()
    local tickN, lastLvl, notifiedMirage = 0, nil, false
    local busoT, kenT, raceT, storeT, gachaT = 0, 0, 0, 0, 0
    local styleT, rareT, profT, bossMissT = 0, 0, 0, 0
    while not F.Stop do
        pcall(function()
            tickN = tickN + 1
            local r = PX.hrp()
            local h = PX.hum()
            if h then
                if F.SpeedOn and math.abs(h.WalkSpeed - F.Speed) > 0.5 then h.WalkSpeed = F.Speed end
                if F.JumpOn and math.abs(h.JumpPower - F.Jump) > 0.5 then safe(function() h.JumpPower = F.Jump; h.UseJumpPower = true end) end
            end
            PX.applyBoatSpeed()

            local now = os.clock()
            -- Auto Buso / Ken / Race V3 / V4
            if F.Buso and now - busoT > 1.8 then
                busoT = now
                local c = PX.char(); if c and not c:FindFirstChild("HasBuso") then PX.invoke("Buso") end
            end
            if F.AutoKen and now - kenT > 2.5 then
                kenT = now
                local rf = PX.netRemote("IsObservationActive")
                if not rf then PX.invoke("Ken", true) end
            end
            if (F.AutoV3 or F.AutoV4) and now - raceT > 3 then
                raceT = now
                if F.AutoV3 then
                    local re = RServ and RServ:FindFirstChild("Remotes") and RServ.Remotes:FindFirstChild("CommE")
                    if re then safe(function() re:FireServer("ActivateAbility") end) end
                end
                if F.AutoV4 then
                    local v4 = PX.netRemote("ActivateRaceV4")
                    if v4 then safe(function() v4:FireServer() end) end
                end
            end

            -- Auto Stat / StoreFruit / In-Place Gacha (no timer) / Standalone Kill Aura
            if F.StatAuto and tickN % 5 == 0 then PX.invoke("AddPoint", F.StatPriority or "Melee", 1) end
            if F.AutoStoreFruit and now - storeT > 3 then storeT = now; PX.autoStoreFruits() end
            if F.AutoGacha and now - gachaT > 20 then gachaT = now; task.spawn(PX.rollGacha, true) end
            if F.KillAura and r then PX.stepKillAura(F.AuraRange or 450) end
            if F.SpamJoin and tostring(F.InputJobId or "") ~= "" and tickN % 15 == 0 then
                safe(function() TP:TeleportToPlaceInstance(game.PlaceId, F.InputJobId:gsub("%s+", ""), plr) end)
            end
            -- [PX-PATCH v6.4] Auto Buy Fighting Style / Stop on Chalice or Fist / Profile Webhook
            if F.AutoBuyStyle and F.SelectedStyle ~= "" and now - styleT > 15 then
                styleT = now
                task.spawn(PX.buyOrEquipStyle, F.SelectedStyle)
            end
            if F.StopOnSpecialItem and now - rareT > 2 then
                rareT = now
                local foundSpecial = nil
                for _, src in ipairs({ plr and plr:FindFirstChild("Backpack"), PX.char() }) do
                    if src then
                        for _, it in ipairs(src:GetChildren()) do
                            if it:IsA("Tool") then
                                local nm = string.lower(it.Name)
                                if nm:find("god's chalice", 1, true) or nm:find("fist of darkness", 1, true) then
                                    foundSpecial = it.Name
                                    break
                                end
                            end
                        end
                    end
                    if foundSpecial then break end
                end
                if foundSpecial then
                    PX.panic()
                    PX.toast("Da co " .. foundSpecial .. " - DUNG TOAN BO!", "ok")
                    if F.HookEvent then PX.hook("Found " .. foundSpecial .. " - paused all!") end
                    return
                end
            end
            if F.HookProfile and now - profT > 300 then
                profT = now
                task.spawn(PX.sendProfileReport)
            end
            if F.BossAuto and r and F.HopAfterBoss then
                if PX.findBoss(F.BossRange) then
                    bossMissT = 0
                else
                    if bossMissT == 0 then bossMissT = now
                    elseif now - bossMissT >= 10 then
                        bossMissT = now
                        PX.setAction("No Boss -> Hopping...")
                        PX.hopServer(false)
                    end
                end
            else
                bossMissT = 0
            end

            -- Safe Sky Escape on Low HP
            local hpPct = PX.hpPercent()
            if F.SafeSky and r and hpPct <= (F.SafeSkyHP or 30) and (F.Farm or F.FarmSelectedMob or F.BossAuto or F.RaidAuto or F.RaidKill) then
                PX.safeSkyActive = true
                PX.clearHold()
                PX.setAction("Safe Sky (" .. math.floor(hpPct) .. "% HP)")
                return
            elseif PX.safeSkyActive and hpPct >= math.min(90, (F.SafeSkyHP or 30) + 35) then
                PX.safeSkyActive = false
            end

            -- Priorities: Dodge > Boss > Fruit > Farm/SelectedMob > Chest > Raid > Sea > Sail > PvP
            local dodging = F.SeaDodge and r and hpPct < F.SeaHP and PX.findSeaEvent() ~= nil
            local bossHere = F.BossAuto and r and PX.findBoss(F.BossRange) ~= nil
            local fruitHere = F.Fruit and r and (PX.findFruits()[1] ~= nil) and ((PX.findFruits()[1].pos - r.Position).Magnitude < F.FruitRange)
            local busy = dodging or bossHere or fruitHere
            if busy and (PX.Hold.part or PX.Hold.staticPos) and not (bossHere and PX.Hold.model) then PX.clearHold() end

            if dodging then
                local b = PX.findSeaEvent()
                if b and not PX.Move.target then
                    local dir = (r.Position - b.Position)
                    PX.moveTo(r.Position + (dir.Magnitude < 1 and Vector3.new(0, 1, 0) or dir.Unit) * 180, F.FlySpeed, nil, 30)
                    PX.setAction("Sea Dodge!")
                end
            elseif bossHere then
                local b, bd = PX.findBoss(F.BossRange)
                if b then
                    if bd > F.AttackDist + 10 then
                        PX.clearHold()
                        if not PX.Move.target then PX.moveTo(b.Position, F.FlySpeed, nil, F.Height) end
                        PX.setAction("Boss -> " .. math.floor(bd) .. "m")
                    else
                        if PX.Move.target then PX.stopMove() end
                        PX.Hold.part, PX.Hold.model, PX.Hold.customY = b, b.Parent, F.Height
                        PX.setAction("Fighting Boss")
                        PX.doAttack(F.Weapon)
                        if F.Skill then PX.doSkill(F.Weapon) end
                    end
                end
            elseif fruitHere then
                local f = PX.findFruits()[1]
                if f then
                    if (f.pos - r.Position).Magnitude > 8 then
                        if not PX.Move.target then PX.moveTo(f.pos, F.FlySpeed, nil, 0) end
                        PX.setAction("Fruit -> " .. f.name)
                    else
                        if PX.Move.target then PX.stopMove() end
                        safe(function() r.CFrame = CFrame.new(f.pos) end)
                        if F.HookFruit then PX.hook("Collected Fruit: " .. tostring(f.name)) end
                    end
                end
            elseif F.AutoYoruV2 and r then
                busy = PX.Yoru.stepV2(r)
            elseif F.AutoYoruV3 and r then
                busy = PX.Yoru.stepV3(r)
            elseif F.AutoSecretQuest and r then
                busy = PX.Quest3000.step(r)
            elseif F.AutoCombatV2 and r then
                busy = PX.Quest3000.stepCombatV2(r)
            elseif F.AutoTikiBoss and r then
                busy = PX.TikiBoss.step(r)
            elseif F.AutoChristmas and r then
                busy = PX.Christmas.step(r)
            elseif F.AutoVolcano and r then
                busy = PX.Volcano.step(r)
            elseif F.AutoTravel and r then
                if not PX.autoTravelStarted then
                    if not PX.Move.active and not PX.portalBusy then
                        PX.autoTravelStarted = true
                        PX.flyToIsland(F.SelectedIsland)
                    end
                elseif not PX.Move.active and not PX.portalBusy and (not PX.Sub or PX.Sub.phase == "idle") then
                    PX.autoTravelStarted = false
                    F.AutoTravel = false
                    PX.syncAll()
                end
                busy = true
            elseif F.AutoElite and r then
                local ep, em = PX.nearestMobAny(4000, { "Elite Pirate", "Elite", "Elite Hunter" })
                if ep then
                    busy = true
                    if PX.farmApproach(r, ep, em, function()
                        local e2 = PX.nearestMobAny(4000, { "Elite Pirate", "Elite", "Elite Hunter" })
                        return e2 and e2.Position or nil
                    end) then
                        -- flying to elite
                    else
                        PX.setAction("Elite: " .. tostring(em and em.Name or "Elite"))
                        PX.doAttack(F.Weapon)
                        if F.Skill then PX.doSkill(F.Weapon) end
                    end
                end
            elseif (F.Farm or F.FarmSelectedMob) and r then
                PX.farmStep(r)
                busy = true
            elseif F.Attack then
                PX.doAttack(F.Weapon)
                if F.Skill then PX.doSkill(F.Weapon) end
            elseif F.Skill then
                PX.doSkill(F.Weapon)
            end

            -- Chest
            if F.Chest and r and not busy then
                local target = nil
                for _, c in ipairs(PX.findChests()) do
                    if not PX.isBlacklisted(c.pos) then target = c; break end
                end
                if target then
                    if (target.pos - r.Position).Magnitude > 12 then
                        if not PX.Move.target then PX.moveTo(target.pos, F.FlySpeed, nil, 0) end
                        PX.setAction("Chest -> " .. math.floor((target.pos - r.Position).Magnitude) .. "m")
                    else
                        if PX.Move.target then PX.stopMove() end
                        PX.openChest(target)
                        task.wait(math.max(0.15, (F.ChestDelay or 8) * 0.05))
                    end
                elseif F.ChestHop then
                    PX.setAction("No Chest -> Hopping...")
                    PX.hopServer()
                    task.wait(3)
                end
            end

            -- Raid v2 (Enter from anywhere with chip + Island 1->5 + Kill Aura)
            local currentlyInRaid = (F.RaidAuto or F.RaidKill) and PX.inRaid() or false
            if currentlyInRaid and r and not busy then
                busy = true
                PX.stepRaidCombat(r)
            else
                if not currentlyInRaid then PX.wasInRaid = false end
                if F.RaidAuto and r and not busy and not currentlyInRaid then
                    busy = true
                    PX.stepEnterRaid(r)
                end
            end

            -- Sea Event v2 (Air-Hold + Weapon/Skill Cycle + Auto-Sail + Return to Boat)
            if F.SeaKill and r and not busy then
                local b, bd, bm = PX.findSeaEvent()
                if b then
                    busy = true
                    local hoverY = math.max(F.SeaHeight or 42, 24)
                    if bd > hoverY + 32 then
                        PX.clearHold()
                        if not PX.Move.target then PX.moveTo(b.Position, F.FlySpeed, nil, hoverY) end
                        PX.setAction("Sea -> " .. (bm and bm.Name or "Target") .. " " .. math.floor(bd) .. "m")
                    else
                        if PX.Move.target then PX.stopMove() end
                        PX.Hold.part, PX.Hold.model, PX.Hold.customY = b, bm, hoverY
                        PX.setAction("Hunting " .. (bm and bm.Name or "Sea Event"))
                        PX.doSeaCombat()
                    end
                elseif F.AutoSailSea then
                    PX.clearHold()
                    PX.stepAutoSail()
                elseif F.SeaReturnBoat then
                    PX.clearHold()
                    local _, seat = PX.findMyBoat()
                    if seat and (seat.Position - r.Position).Magnitude > 18 then
                        if not PX.Move.target then PX.moveTo(seat.Position + Vector3.new(0, 4, 0), F.FlySpeed, nil, 0) end
                        PX.setAction("Returning to Boat...")
                    end
                end
            elseif F.AutoSailSea and r and not busy then
                PX.stepAutoSail()
            end
            if F.PvPAuto and r and not busy then
                local p, pd = PX.findPvPTarget(F.PvPRange)
                if p then
                    if F.PvPBehind and pd > 10 then
                        local bp = PX.behindPlayer(p)
                        if bp and not PX.Move.target then PX.moveTo(bp, F.FlySpeed, nil, 0) end
                    elseif pd > F.AttackDist then
                        if not PX.Move.target then PX.moveTo(p.Position, F.FlySpeed, nil, 0) end
                    else
                        if PX.Move.target then PX.stopMove() end
                        PX.doAttack(F.Weapon)
                        if F.Skill then PX.doSkill(F.Weapon) end
                    end
                end
            end

            -- Status & Mirage webhook
            if tickN % 6 == 0 then
                lastLvl = PX.updateStatusUI(r, lastLvl)
                if F.HookEvent then
                    local hasMir = PX.findSpecialIsland("mirage") ~= nil
                    if hasMir and not notifiedMirage then
                        notifiedMirage = true
                        PX.hook("Mirage Island spawned in server!")
                    elseif not hasMir then
                        notifiedMirage = false
                    end
                end
            end

            PX.tickESP()
        end)
        task.wait(F.Farm and 0.1 or 0.18)
    end
end)

--====================== ANTI AFK ======================
if plr then
    safe(function()
        plr.Idled:Connect(function()
            if F.AntiAFK and VU then
                VU:CaptureController()
                VU:ClickButton2(Vector2.new())
            end
        end)
    end)
end

--====================== SNAPPY STARTUP REVEAL ======================
function PX.playIntro()
    local card = PX.mk("Frame", {
        BackgroundColor3 = THEME.Panel,
        BackgroundTransparency = 0.04,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 260, 0, 128),
        BorderSizePixel = 0,
        ZIndex = 50,
    }, sg)
    PX.introOverlay = card
    PX.corner(card, 12)
    PX.mk("UIStroke", { Color = THEME.Accent, Thickness = 1.6, Transparency = 0.15 }, card)
    local sc = PX.mk("UIScale", { Scale = 0.8 }, card)
    local introCrest = PX.mk("Frame", {
        BackgroundColor3 = THEME.Accent,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 14),
        Size = UDim2.new(0, 32, 0, 32),
        BorderSizePixel = 0,
        ZIndex = 51,
    }, card)
    PX.corner(introCrest, 9)
    PX.buildCrestIcon(introCrest, "filled")
    PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 52),
        Size = UDim2.new(1, 0, 0, 24),
        Font = Enum.Font.GothamBlack,
        Text = "PULSEX HUB",
        TextColor3 = THEME.Text,
        TextSize = 18,
        ZIndex = 51,
    }, card)
    PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 76),
        Size = UDim2.new(1, 0, 0, 16),
        Font = Enum.Font.GothamMedium,
        Text = "Blox Fruits  •  v7.1",
        TextColor3 = THEME.Accent,
        TextSize = 11,
        ZIndex = 51,
    }, card)
    local barBg = PX.mk("Frame", {
        BackgroundColor3 = THEME.Input,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 102),
        Size = UDim2.new(0, 190, 0, 5),
        BorderSizePixel = 0,
        ZIndex = 51,
    }, card)
    PX.corner(barBg, 3)
    local barFill = PX.mk("Frame", {
        BackgroundColor3 = THEME.Accent,
        Size = UDim2.new(0, 0, 1, 0),
        BorderSizePixel = 0,
        ZIndex = 52,
    }, barBg)
    PX.corner(barFill, 3)
    PX.tw(sc, 0.25, { Scale = 1 }, Enum.EasingStyle.Back)
    PX.tw(barFill, 0.65, { Size = UDim2.new(1, 0, 1, 0) }, Enum.EasingStyle.Quint)
    task.wait(0.75)
    PX.tw(sc, 0.18, { Scale = 1.08 })
    PX.tw(card, 0.18, { BackgroundTransparency = 1 })
    task.wait(0.18)
    safe(function() card:Destroy() end)
    PX.introOverlay = nil
    PX.setVisible(true)
end

--====================== START ======================
PX.setAction("PulseX v7.1")
task.spawn(function()
    safe(PX.playIntro)
    safe(function() if PX.introOverlay then PX.introOverlay:Destroy(); PX.introOverlay = nil end end)
    if not PX.uiVisible and not PX.FloatBtn.Visible then
        PX.uiVisible = true
        PX.FloatBtn.Visible = false
        PX.Main.Visible = true
        PX.fit()
        PX.scr.Scale = PX.baseScale
    end
    PX.toast(F.Lang == "en" and "PulseX Hub v7.1 Ready! (LeftCtrl)" or "PulseX Hub v7.1 San sang! (Ctrl Trai)", "ok")
end)
safe(function()
    print("[PulseX] v7.1 loaded OK | Parent:", sg.Parent and sg.Parent:GetFullName() or "nil")
end)
