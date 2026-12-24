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
    Theme          = "PulseX Cyan",  -- live theme key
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
    Height         = 22,
    FastAttack     = true,
    BringMob       = true,
    BringRange     = 280,
    -- [PX-PATCH v6.3m] ban kinh vong xep quai + do sau ha quai (chinh 2 so nay neu quai bi xa/gan qua)
    BringRing      = 9,
    BringDrop      = 3,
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
    -- quest / stat
    Quest          = true,
    StatAuto       = false,
    StatPriority   = "Melee",
    -- moving
    FlySpeed       = 260,
    FlyHeight      = 120,
    UsePortal      = true,
    UseSub         = true,            -- (v6.3n) diem duoi nuoc: di tau ngam NPC, khong bay xuyen nuoc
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
    BossRange      = 5000,
    BossName       = "",
    SelectedBoss   = "",
    -- webhook
    HookURL        = "",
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

--====================== THEMES (2-LAYER SMOKED GLASS) ======================
PX.THEMES = {
    ["PulseX Cyan"] = {
        Accent    = Color3.fromRGB(0, 224, 255),
        AccentBtn = Color3.fromRGB(0, 178, 212),
        AccentSel = Color3.fromRGB(0, 138, 170),
        AccentDim = Color3.fromRGB(0, 132, 158),
    },
    ["Banana Gold"] = {
        Accent    = Color3.fromRGB(228, 198, 90),
        AccentBtn = Color3.fromRGB(198, 176, 102),
        AccentSel = Color3.fromRGB(168, 148, 76),
        AccentDim = Color3.fromRGB(155, 142, 96),
    },
    ["Neon Violet"] = {
        Accent    = Color3.fromRGB(165, 110, 255),
        AccentBtn = Color3.fromRGB(132, 82, 220),
        AccentSel = Color3.fromRGB(108, 66, 185),
        AccentDim = Color3.fromRGB(115, 86, 172),
    },
    ["Crimson Pulse"] = {
        Accent    = Color3.fromRGB(255, 86, 112),
        AccentBtn = Color3.fromRGB(214, 62, 88),
        AccentSel = Color3.fromRGB(168, 48, 68),
        AccentDim = Color3.fromRGB(165, 72, 88),
    },
    ["Emerald"] = {
        Accent    = Color3.fromRGB(52, 232, 158),
        AccentBtn = Color3.fromRGB(36, 186, 126),
        AccentSel = Color3.fromRGB(28, 146, 98),
        AccentDim = Color3.fromRGB(48, 150, 110),
    },
}
PX.THEME_NAMES = { "PulseX Cyan", "Banana Gold", "Neon Violet", "Crimson Pulse", "Emerald" }

local THEME = {
    Shell     = Color3.fromRGB(20, 23, 30),
    ShellRim  = Color3.fromRGB(185, 192, 208),
    Panel     = Color3.fromRGB(14, 16, 20),
    Row       = Color3.fromRGB(24, 27, 33),
    RowHover  = Color3.fromRGB(31, 35, 44),
    RowStroke = Color3.fromRGB(39, 43, 52),
    Input     = Color3.fromRGB(33, 37, 45),
    InputDim  = Color3.fromRGB(22, 25, 31),
    TabActive = Color3.fromRGB(27, 31, 39),
    Text      = Color3.fromRGB(240, 243, 248),
    Muted     = Color3.fromRGB(142, 148, 162),
    BoxOff    = Color3.fromRGB(19, 21, 26),
    DropBg    = Color3.fromRGB(18, 20, 25),
    Danger    = Color3.fromRGB(235, 72, 96),
    Ok        = Color3.fromRGB(52, 232, 158),
    Warn      = Color3.fromRGB(255, 202, 86),
    Accent    = PX.THEMES["PulseX Cyan"].Accent,
    AccentBtn = PX.THEMES["PulseX Cyan"].AccentBtn,
    AccentSel = PX.THEMES["PulseX Cyan"].AccentSel,
    AccentDim = PX.THEMES["PulseX Cyan"].AccentDim,
}

PX.accentHooks = {}
function PX.bindAccent(fn)
    PX.accentHooks[#PX.accentHooks + 1] = fn
    safe(fn)
end
function PX.applyTheme(name)
    local p = PX.THEMES[name] or PX.THEMES["PulseX Cyan"]
    F.Theme = PX.THEMES[name] and name or "PulseX Cyan"
    THEME.Accent    = p.Accent
    THEME.AccentBtn = p.AccentBtn
    THEME.AccentSel = p.AccentSel
    THEME.AccentDim = p.AccentDim
    for _, fn in ipairs(PX.accentHooks) do safe(fn) end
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

-- Liquid glass: gradient do dam (sang o tren, mo o duoi) + vet sang mo
function PX.liquid(obj, flip)
    local g = PX.mk("UIGradient", {
        Rotation = flip and -90 or 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.18),
            NumberSequenceKeypoint.new(0.55, 0.62),
            NumberSequenceKeypoint.new(1, 0.9),
        }),
    }, obj)
    return g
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

--====================== TWO-LAYER SMOKED GLASS WINDOW ======================
PX.Main = PX.mk("Frame", {
    BackgroundColor3 = THEME.Shell,
    BackgroundTransparency = 0.36,
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 620, 0, 410),
    ClipsDescendants = true,
    Visible = false,
}, sg)
PX.corner(PX.Main, 9)
PX.MainSheen = PX.mk("Frame", {
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.94,
    Size = UDim2.new(1, 0, 0, 140),
    BorderSizePixel = 0,
    Active = false,
    ZIndex = 0,
}, PX.Main)
PX.corner(PX.MainSheen, 9)
PX.MainSheenGrad = PX.mk("UIGradient", {
    Rotation = 100,
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.42, 0.55),
        NumberSequenceKeypoint.new(0.58, 0.3),
        NumberSequenceKeypoint.new(1, 1),
    }),
}, PX.MainSheen)
PX.sheenT = 0
task.spawn(function()
    while sg and sg.Parent do
        PX.sheenT = (PX.sheenT + 0.02) % 1
        safe(function() PX.MainSheenGrad.Offset = Vector2.new(0, -PX.sheenT) end)
        task.wait(0.1)
    end
end)
PX.MainStroke = PX.mk("UIStroke", {
    Color = THEME.ShellRim,
    Thickness = 1,
    Transparency = 0.72,
}, PX.Main)

PX.baseScale = 1
PX.scr = PX.mk("UIScale", { Scale = 1 }, PX.Main)
function PX.fit()
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    PX.baseScale = math.clamp(math.min((vp.X - 24) / 620, (vp.Y - 24) / 410), 0.5, 1.05)
    if PX.Main.Visible then PX.scr.Scale = PX.baseScale end
end
PX.fit()
safe(function()
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(PX.fit)
end)

-- Outer Top Bar (40px) with brand block, live player chip and window controls
PX.Top = PX.mk("Frame", {
    BackgroundColor3 = THEME.Panel,
    BackgroundTransparency = 0.72,
    Size = UDim2.new(1, 0, 0, 40),
    BorderSizePixel = 0,
}, PX.Main)
PX.mk("Frame", {
    BackgroundColor3 = THEME.Accent,
    BackgroundTransparency = 0.25,
    Position = UDim2.new(0, 0, 1, -1),
    Size = UDim2.new(1, 0, 0, 1),
    BorderSizePixel = 0,
}, PX.Top)

PX.TopEmblem = PX.mk("Frame", {
    BackgroundColor3 = THEME.Accent,
    Position = UDim2.new(0, 10, 0.5, -11),
    Size = UDim2.new(0, 22, 0, 22),
    BorderSizePixel = 0,
}, PX.Top)
PX.corner(PX.TopEmblem, 11)
PX.embGlow = PX.mk("UIStroke", { Color = THEME.Accent, Thickness = 2, Transparency = 0.72 }, PX.TopEmblem)
PX.bindAccent(function()
    PX.TopEmblem.BackgroundColor3 = THEME.Accent
    PX.embGlow.Color = THEME.Accent
end)
PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 1, 0),
    Font = Enum.Font.GothamBlack,
    Text = "PX",
    TextColor3 = THEME.Panel,
    TextSize = 10,
}, PX.TopEmblem)

PX.TopTitle = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 40, 0, 6),
    Size = UDim2.new(0, 190, 0, 16),
    Font = Enum.Font.GothamBlack,
    Text = "PulseX Hub",
    TextColor3 = Color3.fromRGB(248, 250, 255),
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
}, PX.Top)
PX.TopSub = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 42, 0, 21),
    Size = UDim2.new(0, 190, 0, 12),
    Font = Enum.Font.GothamMedium,
    Text = "BLOX FRUITS  •  v6.3",
    TextColor3 = THEME.Muted,
    TextSize = 8.5,
    TextXAlignment = Enum.TextXAlignment.Left,
}, PX.Top)
PX.bindAccent(function() PX.TopSub.TextColor3 = THEME.AccentDim end)

-- Live player chip (Level + Beli)
PX.TopChip = PX.mk("Frame", {
    BackgroundColor3 = THEME.InputDim,
    BackgroundTransparency = 0.15,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -104, 0.5, 0),
    Size = UDim2.new(0, 132, 0, 24),
    BorderSizePixel = 0,
}, PX.Top)
PX.corner(PX.TopChip, 5)
PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1, Transparency = 0.25 }, PX.TopChip)
PX.TopLvLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 8, 0, 3),
    Size = UDim2.new(1, -16, 0, 10),
    Font = Enum.Font.GothamBold,
    Text = "Lv. ---",
    TextColor3 = THEME.Text,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left,
}, PX.TopChip)
PX.TopBeliLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 8, 0, 13),
    Size = UDim2.new(1, -16, 0, 10),
    Font = Enum.Font.GothamMedium,
    Text = "Beli: ---",
    TextColor3 = THEME.Muted,
    TextSize = 8.5,
    TextXAlignment = Enum.TextXAlignment.Left,
}, PX.TopChip)

PX.LangPill = PX.mk("TextButton", {
    BackgroundColor3 = THEME.Panel,
    BackgroundTransparency = 0.2,
    Position = UDim2.new(1, -64, 0.5, -10),
    Size = UDim2.new(0, 30, 0, 20),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "VI",
    TextColor3 = THEME.Accent,
    TextSize = 9,
    AutoButtonColor = false,
}, PX.Top)
PX.corner(PX.LangPill, 4)
PX.LangStroke = PX.mk("UIStroke", { Color = THEME.AccentDim, Thickness = 1, Transparency = 0.35 }, PX.LangPill)
PX.bindAccent(function()
    PX.LangPill.TextColor3 = THEME.Accent
    PX.LangStroke.Color = THEME.AccentDim
end)

PX.HideBtn = PX.mk("TextButton", {
    BackgroundColor3 = THEME.Panel,
    BackgroundTransparency = 0.2,
    Position = UDim2.new(1, -30, 0.5, -10),
    Size = UDim2.new(0, 22, 0, 20),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "—",
    TextColor3 = THEME.Muted,
    TextSize = 12,
    AutoButtonColor = false,
}, PX.Top)
PX.corner(PX.HideBtn, 4)
PX.HideBtn.MouseEnter:Connect(function() PX.tw(PX.HideBtn, 0.12, { TextColor3 = THEME.Text }) end)
PX.HideBtn.MouseLeave:Connect(function() PX.tw(PX.HideBtn, 0.12, { TextColor3 = THEME.Muted }) end)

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

-- Left Sidebar Panel (152px, opaque charcoal inside glass shell)
PX.SidebarWrap = PX.mk("Frame", {
    BackgroundColor3 = THEME.Panel,
    BackgroundTransparency = 0.08,
    Position = UDim2.new(0, 7, 0, 46),
    Size = UDim2.new(0, 168, 1, -54),
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, PX.Main)
PX.corner(PX.SidebarWrap, 6)
PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1, Transparency = 0.55 }, PX.SidebarWrap)

PX.SearchBox = PX.mk("Frame", {
    BackgroundColor3 = THEME.InputDim,
    Position = UDim2.new(0, 7, 0, 7),
    Size = UDim2.new(1, -14, 0, 26),
    BorderSizePixel = 0,
}, PX.SidebarWrap)
PX.corner(PX.SearchBox, 5)
PX.SearchStroke = PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, PX.SearchBox)
PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 6, 0, 0),
    Size = UDim2.new(0, 14, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "?",
    TextColor3 = THEME.Muted,
    TextSize = 10,
}, PX.SearchBox)
PX.NavSearch = PX.mk("TextBox", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 20, 0, 0),
    Size = UDim2.new(1, -24, 1, 0),
    Font = Enum.Font.GothamMedium,
    PlaceholderText = "Search section...",
    Text = "",
    TextColor3 = THEME.Text,
    PlaceholderColor3 = THEME.Muted,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    ClearTextOnFocus = false,
}, PX.SearchBox)
PX.bindLang(function()
    PX.NavSearch.PlaceholderText = (F.Lang == "en") and "Search section or Fun..." or "Tim muc / chuc nang..."
end)

PX.Sidebar = PX.mk("ScrollingFrame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 5, 0, 39),
    Size = UDim2.new(1, -10, 1, -45),
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = THEME.Accent,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
}, PX.SidebarWrap)
PX.mk("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, PX.Sidebar)
PX.mk("UIPadding", { PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 4) }, PX.Sidebar)

-- Right Content Panel (5px gap exposing smoked glass)
PX.RightWrap = PX.mk("Frame", {
    BackgroundColor3 = THEME.Panel,
    BackgroundTransparency = 0.08,
    Position = UDim2.new(0, 181, 0, 46),
    Size = UDim2.new(1, -188, 1, -54),
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, PX.Main)
PX.corner(PX.RightWrap, 6)
PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1, Transparency = 0.55 }, PX.RightWrap)

PX.SubHeader = PX.mk("Frame", {
    BackgroundColor3 = THEME.TabActive,
    BackgroundTransparency = 0.55,
    Size = UDim2.new(1, 0, 0, 30),
    BorderSizePixel = 0,
}, PX.RightWrap)
PX.PageBar = PX.mk("Frame", {
    BackgroundColor3 = THEME.Accent,
    Position = UDim2.new(0, 9, 0.5, -8),
    Size = UDim2.new(0, 3, 0, 16),
    BorderSizePixel = 0,
}, PX.SubHeader)
PX.corner(PX.PageBar, 2)
PX.bindAccent(function() PX.PageBar.BackgroundColor3 = THEME.Accent end)
PX.PageTitleLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 17, 0, 0),
    Size = UDim2.new(0, 190, 1, 0),
    Font = Enum.Font.GothamBlack,
    Text = "Shop",
    TextColor3 = THEME.Text,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, PX.SubHeader)
PX.StatusLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -212, 0, 0),
    Size = UDim2.new(0, 186, 1, 0),
    Font = Enum.Font.GothamMedium,
    Text = "Sea 3  •  0ms  •  0 players",
    TextColor3 = THEME.Muted,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Right,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, PX.SubHeader)
PX.SearchIconBtn = PX.mk("TextButton", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -26, 0.5, -10),
    Size = UDim2.new(0, 20, 0, 20),
    Font = Enum.Font.GothamBold,
    Text = "X",
    TextColor3 = THEME.Muted,
    TextSize = 10,
    Visible = false,
}, PX.SubHeader)
PX.SearchIconBtn.MouseButton1Click:Connect(function()
    PX.NavSearch.Text = ""
end)

PX.Content = PX.mk("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 0, 0, 30),
    Size = UDim2.new(1, 0, 1, -48),
}, PX.RightWrap)

-- Bottom status strip: live action (left) + version (right)
PX.BottomBar = PX.mk("Frame", {
    BackgroundColor3 = THEME.InputDim,
    BackgroundTransparency = 0.5,
    Position = UDim2.new(0, 0, 1, -18),
    Size = UDim2.new(1, 0, 0, 18),
    BorderSizePixel = 0,
}, PX.RightWrap)
PX.ActionLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 10, 0, 0),
    Size = UDim2.new(1, -110, 1, 0),
    Font = Enum.Font.GothamMedium,
    Text = "San sang",
    TextColor3 = THEME.Muted,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, PX.BottomBar)
PX.VerLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -96, 0, 0),
    Size = UDim2.new(0, 88, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "PulseX v6.3",
    TextColor3 = THEME.AccentDim,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Right,
}, PX.BottomBar)
PX.bindAccent(function() PX.VerLbl.TextColor3 = THEME.AccentDim end)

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

function PX.toast(msg, kind)
    local ac = (kind == "err" and THEME.Danger) or (kind == "ok" and THEME.Ok) or THEME.Accent
    local holder = PX.mk("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 40),
        LayoutOrder = -math.floor(os.clock() * 100),
    }, PX.ToastBox)
    local card = PX.mk("Frame", {
        BackgroundColor3 = THEME.Panel,
        BackgroundTransparency = 0.08,
        Position = UDim2.new(1, 30, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, holder)
    PX.corner(card, 6)
    local st = PX.mk("UIStroke", { Color = ac, Thickness = 1, Transparency = 0.4 }, card)
    PX.mk("Frame", {
        BackgroundColor3 = ac,
        Size = UDim2.new(0, 3, 1, 0),
        BorderSizePixel = 0,
    }, card)
    PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 4),
        Size = UDim2.new(1, -16, 0, 11),
        Font = Enum.Font.GothamBlack,
        Text = "PULSEX HUB",
        TextColor3 = ac,
        TextSize = 8,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 16),
        Size = UDim2.new(1, -16, 0, 18),
        Font = Enum.Font.GothamMedium,
        Text = tostring(msg),
        TextColor3 = THEME.Text,
        TextSize = 10,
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
PX.pages, PX.tabBtns, PX.tabBars, PX.tabTitles, PX.tabOrder = {}, {}, {}, {}, {}
PX.tabDots = {}
PX.tabGroups = {}
PX.tabOrderNum = {}
PX.TAB_PALETTE = {
    Color3.fromRGB(0, 224, 255),
    Color3.fromRGB(255, 176, 74),
    Color3.fromRGB(120, 224, 140),
    Color3.fromRGB(190, 140, 255),
    Color3.fromRGB(255, 110, 130),
    Color3.fromRGB(110, 190, 255),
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
        if n == name then
            b.BackgroundColor3 = THEME.TabActive
            b.BackgroundTransparency = 0
            b.TextColor3 = Color3.fromRGB(255, 255, 255)
            b.Font = Enum.Font.GothamBold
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
            b.BackgroundTransparency = 1
            b.TextColor3 = Color3.fromRGB(196, 202, 214)
            b.Font = Enum.Font.GothamSemibold
            if bar then bar.Visible = false end
            local dot = PX.tabDots[n]
            if dot then
                dot.BackgroundTransparency = 0.55
                dot.Size = UDim2.new(0, 5, 0, 5)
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
PX.NavSearch.FocusLost:Connect(function() PX.SearchStroke.Color = THEME.RowStroke end)

function PX.tabGroup(title, order)
    local t = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 18),
        Font = Enum.Font.GothamBold,
        Text = tr(title),
        TextColor3 = THEME.Muted,
        TextSize = 8.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        LayoutOrder = order * 2 - 1,
    }, PX.Sidebar)
    PX.mk("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingTop = UDim.new(0, 4) }, t)
    PX.bindLang(function() t.Text = tr(title) end)
    PX.tabGroups[#PX.tabGroups + 1] = { frame = t, order = order }
    return t
end

function PX.newTab(name, label, order)
    local col = PX.TAB_PALETTE[(#PX.tabOrder % #PX.TAB_PALETTE) + 1]
    local b = PX.mk("TextButton", {
        BackgroundColor3 = THEME.TabActive,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 25),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamSemibold,
        Text = "       " .. tr(label),
        TextColor3 = Color3.fromRGB(196, 202, 214),
        TextSize = 10.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        LayoutOrder = order * 2,
        AutoButtonColor = false,
    }, PX.Sidebar)
    PX.corner(b, 5)
    PX.bindLang(function() b.Text = "       " .. tr(label) end)

    local dot = PX.mk("Frame", {
        BackgroundColor3 = col,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 9, 0.5, 0),
        Size = UDim2.new(0, 5, 0, 5),
        BorderSizePixel = 0,
        BackgroundTransparency = 0.55,
    }, b)
    PX.corner(dot, 3)
    PX.tabDots[name] = dot

    local bar = PX.mk("Frame", {
        BackgroundColor3 = col,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 1, 0.5, 0),
        Size = UDim2.new(0, 2, 0, 16),
        BorderSizePixel = 0,
        Visible = false,
    }, b)
    PX.corner(bar, 1)

    PX.tabBtns[name] = b
    PX.tabBars[name] = bar
    PX.tabTitles[name] = label
    PX.tabOrderNum[name] = order or 0
    PX.tabOrder[#PX.tabOrder + 1] = name

    b.MouseEnter:Connect(function()
        if PX.activeTab ~= name then
            b.BackgroundTransparency = 0.55
            b.TextColor3 = Color3.fromRGB(240, 244, 250)
        end
    end)
    b.MouseLeave:Connect(function()
        if PX.activeTab ~= name then
            b.BackgroundTransparency = 1
            b.TextColor3 = Color3.fromRGB(196, 202, 214)
        end
    end)
    b.MouseButton1Click:Connect(function() PX.showPage(name) end)

    local pg = PX.mk("ScrollingFrame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Color3.fromRGB(200, 204, 212),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Visible = false,
    }, PX.Content)
    pg:SetAttribute("PXTab", name)
    PX.mk("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, pg)
    PX.mk("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 10) }, pg)
    PX.pages[name] = pg
    return pg
end

--====================== BANANA-STYLE WIDGETS ======================
-- Centered bold section title + full-width accent underline
function PX.section(parent, text, order)
    local row = PX.mk("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 26),
        LayoutOrder = order or 1,
    }, parent)
    local bar = PX.mk("Frame", {
        BackgroundColor3 = THEME.Accent,
        Position = UDim2.new(0, 0, 0.5, -7),
        Size = UDim2.new(0, 3, 0, 14),
        BorderSizePixel = 0,
    }, row)
    PX.corner(bar, 2)
    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 11, 0, 4),
        Size = UDim2.new(1, -26, 0, 18),
        Font = Enum.Font.GothamBold,
        Text = tr(text),
        TextColor3 = THEME.Text,
        TextSize = 11.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    PX.mk("Frame", {
        BackgroundColor3 = THEME.RowStroke,
        BackgroundTransparency = 0.35,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 1),
        BorderSizePixel = 0,
    }, row)
    PX.bindLang(function() lbl.Text = tr(text) end)
    PX.bindAccent(function() bar.BackgroundColor3 = THEME.Accent end)
    return row
end

-- Read-only live status row
function PX.infoRow(parent, initText, order)
    local row = PX.mk("Frame", {
        BackgroundColor3 = THEME.Row,
        Size = UDim2.new(1, 0, 0, 26),
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(row, 6)
    PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)
    PX.liquid(row)
    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -18, 1, 0),
        Font = Enum.Font.GothamMedium,
        Text = tostring(initText or ""),
        TextColor3 = Color3.fromRGB(216, 222, 232),
        TextSize = 10.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    return lbl, row
end

-- Toggle row with right-aligned rounded-square checkbox
function PX.toggle(parent, label, key, cb, order, desc)
    local h = desc and 44 or 31
    local row = PX.mk("TextButton", {
        BackgroundColor3 = THEME.Row,
        Size = UDim2.new(1, 0, 0, h),
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(row, 6)
    PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)
    PX.liquid(row)

    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, desc and 5 or 0),
        Size = UDim2.new(1, -52, 0, desc and 17 or h),
        Font = Enum.Font.GothamSemibold,
        Text = tr(label),
        TextColor3 = THEME.Text,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    PX.bindLang(function() lbl.Text = tr(label) end)

    if desc then
        PX.mk("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 10, 0, 22),
            Size = UDim2.new(1, -42, 0, 18),
            Font = Enum.Font.Gotham,
            Text = tostring(desc),
            TextColor3 = THEME.Muted,
            TextSize = 9,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, row)
    end

    local track = PX.mk("Frame", {
        BackgroundColor3 = THEME.BoxOff,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 32, 0, 16),
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, row)
    PX.corner(track, 8)
    local bst = PX.mk("UIStroke", { Color = THEME.AccentDim, Thickness = 1, Transparency = 0.4 }, track)
    local knob = PX.mk("Frame", {
        BackgroundColor3 = Color3.fromRGB(238, 241, 247),
        Position = UDim2.new(0, 2, 0.5, -6),
        Size = UDim2.new(0, 12, 0, 12),
        BorderSizePixel = 0,
    }, track)
    PX.corner(knob, 6)

    local function paint(anim)
        local on = F[key] == true
        local bgCol = on and THEME.Accent or THEME.BoxOff
        local sCol  = on and THEME.Accent or THEME.AccentDim
        local pos   = on and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
        local kCol  = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(150, 156, 168)
        if anim then
            PX.tw(track, 0.16, { BackgroundColor3 = bgCol })
            PX.tw(bst, 0.16, { Color = sCol, Transparency = on and 0.15 or 0.4 })
            PX.tw(knob, 0.16, { Position = pos, BackgroundColor3 = kCol })
        else
            track.BackgroundColor3 = bgCol
            bst.Color = sCol
            bst.Transparency = on and 0.15 or 0.4
            knob.Position = pos
            knob.BackgroundColor3 = kCol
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

-- Action button row with right-aligned compact accent "Click" button
function PX.button(parent, label, cb, order, customColor)
    local row = PX.mk("Frame", {
        BackgroundColor3 = THEME.Row,
        Size = UDim2.new(1, 0, 0, 31),
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(row, 6)
    PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)
    PX.liquid(row)

    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -100, 1, 0),
        Font = Enum.Font.GothamSemibold,
        Text = tr(label),
        TextColor3 = THEME.Text,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    PX.bindLang(function() lbl.Text = tr(label) end)

    local btn = PX.mk("TextButton", {
        BackgroundColor3 = customColor or THEME.AccentBtn,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -8, 0.5, 0),
        Size = UDim2.new(0, 76, 0, 20),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        Text = "Click",
        TextColor3 = Color3.fromRGB(252, 252, 255),
        TextSize = 10.5,
        AutoButtonColor = false,
    }, row)
    PX.corner(btn, 6)
    PX.liquid(btn)
    if not customColor then
        PX.bindAccent(function() btn.BackgroundColor3 = THEME.AccentBtn end)
    end
    btn.MouseEnter:Connect(function() PX.tw(btn, 0.1, { BackgroundTransparency = 0.2 }) end)
    btn.MouseLeave:Connect(function() PX.tw(btn, 0.1, { BackgroundTransparency = 0 }) end)
    btn.MouseButton1Click:Connect(function() safe(cb) end)

    PX.regSearch(parent:GetAttribute("PXTab"), row, label)
    return btn, row
end

-- Recessed numeric input row (Banana style TextBox + subtle -/+ buttons)
function PX.numbox(parent, label, key, step, minv, maxv, order, cb)
    local row = PX.mk("Frame", {
        BackgroundColor3 = THEME.Row,
        Size = UDim2.new(1, 0, 0, 31),
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(row, 6)
    PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)
    PX.liquid(row)

    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -124, 1, 0),
        Font = Enum.Font.GothamSemibold,
        Text = tr(label),
        TextColor3 = THEME.Text,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    PX.bindLang(function() lbl.Text = tr(label) end)

    local wrap = PX.mk("Frame", {
        BackgroundColor3 = THEME.Input,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -8, 0.5, 0),
        Size = UDim2.new(0, 104, 0, 21),
        BorderSizePixel = 0,
    }, row)
    PX.corner(wrap, 4)
    local wst = PX.mk("UIStroke", { Color = Color3.fromRGB(50, 55, 66), Thickness = 1 }, wrap)

    local minus = PX.mk("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 20, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = "-",
        TextColor3 = THEME.Muted,
        TextSize = 12,
    }, wrap)
    local tb = PX.mk("TextBox", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 20, 0, 0),
        Size = UDim2.new(1, -40, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = tostring(F[key]),
        TextColor3 = THEME.Text,
        TextSize = 10.5,
        ClearTextOnFocus = false,
    }, wrap)
    local plus = PX.mk("TextButton", {
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -20, 0, 0),
        Size = UDim2.new(0, 20, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = "+",
        TextColor3 = THEME.Muted,
        TextSize = 12,
    }, wrap)

    local function apply(v)
        local n = math.clamp(tonumber(v) or F[key] or minv, minv, maxv)
        F[key] = n
        tb.Text = tostring(n)
        if cb then safe(cb, n) end
    end
    tb.Focused:Connect(function() wst.Color = THEME.Accent end)
    tb.FocusLost:Connect(function()
        wst.Color = Color3.fromRGB(50, 55, 66)
        apply(tb.Text)
    end)
    minus.MouseButton1Click:Connect(function() apply((F[key] or 0) - (step or 1)) end)
    plus.MouseButton1Click:Connect(function() apply((F[key] or 0) + (step or 1)) end)
    PX.addSync("n_" .. key, function() tb.Text = tostring(F[key]) end)

    PX.regSearch(parent:GetAttribute("PXTab"), row, label)
    return row
end

-- Two-line text input row ("Title" + recessed "Type here" TextBox)
function PX.textbox(parent, label, key, order, cb)
    local row = PX.mk("Frame", {
        BackgroundColor3 = THEME.Row,
        Size = UDim2.new(1, 0, 0, 48),
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(row, 6)
    PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)
    PX.liquid(row)

    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 4),
        Size = UDim2.new(1, -20, 0, 16),
        Font = Enum.Font.GothamSemibold,
        Text = tr(label),
        TextColor3 = THEME.Text,
        TextSize = 10.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    PX.bindLang(function() lbl.Text = tr(label) end)

    local box = PX.mk("TextBox", {
        BackgroundColor3 = THEME.Input,
        Position = UDim2.new(0, 10, 0, 22),
        Size = UDim2.new(1, -20, 0, 20),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamMedium,
        PlaceholderText = "Type here",
        Text = tostring(F[key] or ""),
        TextColor3 = THEME.Text,
        PlaceholderColor3 = THEME.Muted,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
    }, row)
    PX.corner(box, 4)
    PX.mk("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) }, box)
    local st = PX.mk("UIStroke", { Color = Color3.fromRGB(50, 55, 66), Thickness = 1 }, box)
    box.Focused:Connect(function() st.Color = THEME.Accent end)
    box.FocusLost:Connect(function()
        st.Color = Color3.fromRGB(50, 55, 66)
        F[key] = box.Text
        if cb then safe(cb, box.Text) end
    end)
    PX.addSync("b_" .. key, function() box.Text = tostring(F[key] or "") end)

    PX.regSearch(parent:GetAttribute("PXTab"), row, label)
    return box, row
end

-- Inline expanding dropdown ("Label: Value  >") -> expands inline downward
function PX.dropdown(parent, label, key, optionsOrFn, order, cb)
    local open = false
    local wrap = PX.mk("Frame", {
        BackgroundColor3 = THEME.Row,
        Size = UDim2.new(1, 0, 0, 31),
        BorderSizePixel = 0,
        ClipsDescendants = true,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(wrap, 4)
    PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, wrap)

    local head = PX.mk("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 31),
        Text = "",
        AutoButtonColor = false,
    }, wrap)
    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -34, 1, 0),
        Font = Enum.Font.GothamSemibold,
        Text = "",
        TextColor3 = THEME.Text,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, head)
    local chev = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 16, 0, 16),
        Font = Enum.Font.GothamBold,
        Text = ">",
        TextColor3 = THEME.Muted,
        TextSize = 12,
    }, head)

    local list = PX.mk("ScrollingFrame", {
        BackgroundColor3 = THEME.DropBg,
        Position = UDim2.new(0, 6, 0, 33),
        Size = UDim2.new(1, -12, 0, 0),
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = THEME.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
    }, wrap)
    PX.corner(list, 4)
    PX.mk("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, list)
    PX.mk("UIPadding", { PaddingTop = UDim.new(0, 3), PaddingBottom = UDim.new(0, 3), PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 3) }, list)

    local function updateTitle()
        local v = tostring(F[key] or "")
        lbl.Text = (v ~= "") and (tr(label) .. ": " .. v) or tr(label)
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
                Size = UDim2.new(1, -2, 0, 23),
                BorderSizePixel = 0,
                Font = sel and Enum.Font.GothamBold or Enum.Font.GothamMedium,
                Text = "  " .. optStr,
                TextColor3 = sel and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(214, 218, 226),
                TextSize = 10.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                LayoutOrder = i,
                AutoButtonColor = false,
            }, list)
            PX.corner(b, 3)
            b.MouseButton1Click:Connect(function()
                F[key] = optStr
                updateTitle()
                open = false
                chev.Text = ">"
                wrap.Size = UDim2.new(1, 0, 0, 31)
                list.Size = UDim2.new(1, -12, 0, 0)
                if cb then safe(cb, optStr) end
            end)
        end
        local lh = math.min(math.max(count, 1) * 25 + 6, 134)
        list.Size = UDim2.new(1, -12, 0, lh)
        wrap.Size = UDim2.new(1, 0, 0, 38 + lh)
    end

    head.MouseButton1Click:Connect(function()
        open = not open
        if open then
            chev.Text = "v"
            buildOptions()
        else
            chev.Text = ">"
            wrap.Size = UDim2.new(1, 0, 0, 31)
            list.Size = UDim2.new(1, -12, 0, 0)
        end
    end)

    PX.bindAccent(function()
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
        if type(v) == "boolean" and k ~= "Stop" and k ~= "AntiAFK" and k ~= "AntiStuck" then F[k] = false end
    end
    F.AntiStuck = true
    PX.safeSkyActive = false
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
                        if #hits >= 8 then break end
                    end
                end
            end
        end
        if #hits >= 8 then break end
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
    local b = PX.stripLevelTag(want)
    if b == "" then return false end
    local a = PX.stripLevelTag(modelName)
    if a ~= "" and (a:find(b, 1, true) ~= nil or b:find(a, 1, true) ~= nil) then return true end
    if displayName and displayName ~= "" then
        local d = PX.stripLevelTag(displayName)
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

-- Gom quai ve 1 diem co dinh duoi nhan vat (khong keo nhan vat theo quai)
function PX.bringMobs(model, clusterPos)
    local folder = PX.enemiesFolder()
    local root = model and model:FindFirstChild("HumanoidRootPart")
    if not folder then return end
    if type(sethiddenproperty) == "function" then
        safe(function() sethiddenproperty(plr, "SimulationRadius", math.huge) end)
        safe(function() sethiddenproperty(plr, "MaxSimulationRadius", math.huge) end)
    end
    local r = PX.hrp()
    local center = clusterPos or (PX.Hold.anchor) or (r and r.Position) or (root and root.Position)
    if not center then return end
    local targetName = model and model.Name
    local range = tonumber(F.BringRange) or 280
    -- [PX-PATCH v6.3m] Xep quai thanh VONG tron quanh diem giu, moi con 1 slot co dinh,
    -- va chi dat lai khi no da troi xa slot (hysteresis). Truoc day moi tick (10Hz)
    -- dat TAT CA quai ve dung 1 diem = nhieu part chong nhau -> physics solver rung
    -- -> ca man hinh giat. So lan ghi CFrame gio chi con 1 lan/con.
    local ring = math.clamp(tonumber(F.BringRing) or 9, 4, 30)
    local drop = math.clamp(tonumber(F.BringDrop) or 3, 0, 20)
    local slotY = center.Y - drop
    local i = 0
    for _, m in ipairs(folder:GetChildren()) do
        if m:IsA("Model") then
            local p = m:FindFirstChild("HumanoidRootPart")
            local h = m:FindFirstChildOfClass("Humanoid")
            if p and h and h.Health > 0 then
                local sameName = (not targetName) or (m.Name == targetName)
                if sameName and (PX.planarDist(p.Position, center) <= range or (p.Position - center).Magnitude <= range) then
                    i = i + 1
                    local ang = (i % 8) * (math.pi / 4)
                    local slot = Vector3.new(center.X + math.cos(ang) * ring, slotY, center.Z + math.sin(ang) * ring)
                    local drifted = (p.Position - slot).Magnitude > (ring + 8)
                    if drifted then
                        safe(function()
                            p.CFrame = CFrame.new(slot)
                            p.CanCollide = false
                            p.AssemblyLinearVelocity = Vector3.zero
                            p.AssemblyAngularVelocity = Vector3.zero
                            h.WalkSpeed = 0
                            h.JumpPower = 0
                        end)
                    else
                        if p.CanCollide then safe(function() p.CanCollide = false end) end
                        if h.WalkSpeed ~= 0 then safe(function() h.WalkSpeed = 0; h.JumpPower = 0 end) end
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
PX.portalFail = {}      -- [gate] = os.clock() khi that bai (bo qua 90s)
PX.GATE_COST  = 320     -- chi phi quy doi (studs) cho moi lan dich chuyen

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
        if not failT or (now - failT) > 90 then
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
function PX.useGate(g)
    if not g then return false end
    for _, cand in ipairs(g.pos) do
        local r = PX.hrp()
        if not r then return false end
        local start = r.Position
        if (start - cand).Magnitude < 450 then return true end
        safe(function() plr:RequestStreamAroundAsync(cand) end)
        PX.invoke("requestEntrance", cand)
        -- Kiem tra ngay sau khi invoke; chi cho vai frame neu server chua kip doi vi tri
        for i = 1, 18 do
            local cr = PX.hrp()
            if not cr then return false end
            if (cr.Position - start).Magnitude > 300 and (cr.Position - cand).Magnitude < 900 then
                PX.lastPortalT = os.clock()
                PX.Move.virtualPos = cr.Position
                PX.Move.lastPos = cr.Position
                PX.Move.t, PX.Move.stuck = 0, 0
                return true
            end
            if i < 18 then task.wait() end
        end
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
    target = nil, speed = 260, t = 0, lastPos = nil,
    stuck = 0, active = false, reT = 0, follow = nil,
    yOffset = 0, streamT = 0, climbed = false,
    useCruise = false, virtualPos = nil, look = Vector3.new(0, 0, -1), portaling = false,
}
PX.Hold = { part = nil, model = nil, anchor = nil, customY = nil, staticPos = nil, look = Vector3.new(0, 0, -1) }

function PX.clearHold()
    PX.Hold.part, PX.Hold.model, PX.Hold.anchor, PX.Hold.customY, PX.Hold.staticPos = nil, nil, nil, nil, nil
end

function PX.releaseFlightRig()
    if PX.flyBV then safe(function() PX.flyBV:Destroy() end); PX.flyBV = nil end
    local h = PX.hum()
    if h then
        safe(function()
            h.PlatformStand = false
            h:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
            h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
        end)
    end
end

function PX.ensureZeroBV()
    local r = PX.hrp()
    if not r then return nil end
    if PX.flyBV and PX.flyBV.Parent == r then return PX.flyBV end
    PX.releaseFlightRig()
    local h = PX.hum()
    if h then
        safe(function()
            h.Sit = false
            h.PlatformStand = true
            h:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
            h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        end)
    end
    PX.flyBV = safe(function()
        local bv = Instance.new("BodyVelocity")
        bv.Name = "PulseX_ZeroBV"
        bv.MaxForce = Vector3.new(60000, 60000, 60000)
        bv.P = 6000
        bv.Velocity = Vector3.zero
        bv.Parent = r
        return bv
    end)
    return PX.flyBV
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
    PX.Move.target = nil
    PX.Move.follow = nil
    PX.Move.t, PX.Move.stuck, PX.Move.reT, PX.Move.streamT = 0, 0, 0, 0
    PX.Move.active = false
    PX.Move.climbed = false
    PX.Move.useCruise = false
    PX.Move.virtualPos = nil
    PX.Move.portaling = false
    local farmHold = F.Farm or F.FarmSelectedMob or F.BossAuto or F.RaidAuto or F.RaidKill or F.SeaKill
    -- [PX-PATCH v6.3m] dang farm thi GIU rig bay: truoc day stopMove() go rig -> PlatformStand
    -- bat/tat lien tuc moi lan toi quai -> nhan vat "tut" 1 frame = giat.
    if not PX.Hold.part and not PX.Hold.staticPos and not F.Fly and not PX.safeSkyActive and not farmHold then
        PX.releaseFlightRig()
    elseif PX.flyBV then
        safe(function() PX.flyBV.Velocity = Vector3.zero end)
    end
    local r = PX.hrp()
    if r then
        safe(function()
            r.AssemblyLinearVelocity = Vector3.zero
            r.AssemblyAngularVelocity = Vector3.zero
        end)
    end
end

function PX.moveTo(pos, speed, follow, yOffset)
    if not pos then return end
    local r = PX.hrp()
    if not r then return end
    local oy = yOffset or 0
    local dest = pos + Vector3.new(0, oy, 0)
    -- (v6.3) Khong con dich chuyen tuc thoi: moi duong dai deu bay muot hoac qua cong
    -- Avoid restarting flight when already smoothly gliding to virtually the same point
    if PX.Move.active and PX.Move.target and (PX.Move.target - dest).Magnitude < 4 and not follow then
        return
    end
    local lookFlat = Vector3.new(r.CFrame.LookVector.X, 0, r.CFrame.LookVector.Z)
    PX.Move.look = (lookFlat.Magnitude > 0.05) and lookFlat.Unit or Vector3.new(0, 0, -1)
    PX.Move.virtualPos = r.Position
    PX.Move.target = dest
    PX.Move.follow = follow
    PX.Move.yOffset = oy
    PX.Move.speed = math.clamp(speed or F.FlySpeed or 260, 120, 300)
    PX.Move.t, PX.Move.stuck, PX.Move.reT, PX.Move.streamT = 0, 0, 0, 0
    PX.Move.lastPos = r.Position
    PX.Move.active = true
    PX.Move.climbed = false
    PX.Move.useCruise = (Vector3.new(dest.X - r.Position.X, 0, dest.Z - r.Position.Z).Magnitude > 95 and dest.Y >= -30)
    PX.Move.portaling = PX.portalBusy
    PX.applyNoClip()
    PX.ensureZeroBV()
    -- (v6.4) KHONG tu dong qua cong o day nua: chi PX.travelTo moi dung cong -> farm khong bi warp giua duong
    if (dest - r.Position).Magnitude > 1400 then
        task.spawn(function() safe(function() plr:RequestStreamAroundAsync(dest) end) end)
    end
end

function PX.stepMove(dt)
    local r = PX.hrp()
    if not r then
        if PX.Move.target then PX.stopMove() end
        return
    end
    if F.Stop then
        if PX.Move.target or PX.flyBV then PX.stopMove(); PX.releaseFlightRig() end
        return
    end

    -- Pause stepping cleanly while portal requestEntrance executes
    if PX.Move.portaling then
        PX.ensureZeroBV()
        return
    end

    -- Safe Sky Escape when HP is low
    if PX.safeSkyActive then
        PX.ensureZeroBV()
        local skyY = math.max(r.Position.Y, 450)
        safe(function()
            r.CFrame = CFrame.new(r.Position.X, skyY, r.Position.Z)
            r.AssemblyLinearVelocity = Vector3.zero
            r.AssemblyAngularVelocity = Vector3.zero
        end)
        return
    end

    -- Free Fly (WASD + Space / LeftShift to descend; LeftCtrl reserved for menu toggle)
    if F.Fly and not PX.Move.target then
        local bv = PX.ensureZeroBV()
        if bv and UIS then
            local cam = workspace.CurrentCamera
            local dir = Vector3.zero
            if cam then
                if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
                if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
                if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
                if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, 1, 0) end
            end
            bv.Velocity = Vector3.zero
            if dir.Magnitude > 0 then
                local step = math.clamp(F.FlySpeed or 260, 120, 300) * math.min(dt, 0.036)
                local rot = r.CFrame - r.CFrame.Position
                safe(function() r.CFrame = CFrame.new(r.Position + dir.Unit * step) * rot end)
            end
        end
        return
    end

    -- Stationary high-air hold (used by Raid Kill Aura / Farm high hold / smooth hold)
    if not PX.Move.target then
        if PX.Hold.staticPos and (F.RaidAuto or F.RaidKill or F.Farm or F.FarmSelectedMob or F.BossAuto) then
            PX.ensureZeroBV()
            local sp = PX.Hold.staticPos
            local wy = PX.waterSurfaceY()
            if wy and sp.Y < wy + 20 and F.BringMob then
                sp = Vector3.new(sp.X, wy + 20, sp.Z)
                PX.Hold.staticPos = sp
            end
            local diff = sp - r.Position
            local dHold = diff.Magnitude
            safe(function()
                -- [PX-PATCH v6.3m] bo cu snap 36 studs + bo ghi CFrame khi da dung yen
                local step = math.clamp(F.FlySpeed or 260, 120, 300) * math.min(dt, 0.036)
                if dHold > 0.15 then
                    local np = (dHold <= step) and sp or (r.Position + diff.Unit * step)
                    r.CFrame = CFrame.new(np, sp + PX.Hold.look * 10)
                end
                r.AssemblyLinearVelocity = Vector3.zero
                r.AssemblyAngularVelocity = Vector3.zero
            end)
            return
        end
        local activeHold = (F.Farm or F.FarmSelectedMob or F.BossAuto or F.RaidAuto or F.RaidKill or F.SeaKill)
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
            local anchor = PX.Hold.anchor
            local diff = anchor - r.Position
            local dHold = diff.Magnitude
            local lookFlat = Vector3.new(r.CFrame.LookVector.X, 0, r.CFrame.LookVector.Z)
            if lookFlat.Magnitude > 0.1 then PX.Hold.look = lookFlat.Unit end
            safe(function()
                -- [PX-PATCH v6.3m] cung vay: khong con snap 36 studs, quay mat ve anchor cho khong bi xoay
                local step = math.clamp(F.FlySpeed or 260, 120, 300) * math.min(dt, 0.036)
                if dHold > 0.15 then
                    local np = (dHold <= step) and anchor or (r.Position + diff.Unit * step)
                    r.CFrame = CFrame.new(np, anchor + PX.Hold.look * 10)
                end
                r.AssemblyLinearVelocity = Vector3.zero
                r.AssemblyAngularVelocity = Vector3.zero
            end)
        else
            if PX.Hold.part or PX.Hold.staticPos then PX.clearHold() end
            -- [PX-PATCH v6.3m] dang farm thi khong go rig: day chinh la cho bat/tat PlatformStand
            -- moi lan doi quai (clearHold -> release -> ensure lai) lam nhan vat giat tung frame.
            local keepRig = F.Farm or F.FarmSelectedMob or F.BossAuto or F.RaidAuto or F.RaidKill or F.SeaKill
            if PX.flyBV and not keepRig then PX.releaseFlightRig() end
        end
        return
    end

    PX.Move.reT = PX.Move.reT + dt
    if PX.Move.reT > 0.25 and PX.Move.follow then
        PX.Move.reT = 0
        local np = safe(PX.Move.follow)
        if np then PX.Move.target = np + Vector3.new(0, PX.Move.yOffset or 0, 0) end
    end

    local bv = PX.ensureZeroBV()
    if bv then bv.Velocity = Vector3.zero end

    -- Step a clean virtual position to avoid physics-solver jitter; resync only on real server teleport (> 45 studs)
    local curPos = PX.Move.virtualPos
    if not curPos or (r.Position - curPos).Magnitude > 45 then
        curPos = r.Position
    end
    local dest = PX.Move.target
    local realDist = (dest - curPos).Magnitude

    if realDist <= 4 then
        safe(function()
            r.CFrame = CFrame.new(dest, dest + PX.Move.look * 10)
            r.AssemblyLinearVelocity = Vector3.zero
            r.AssemblyAngularVelocity = Vector3.zero
        end)
        PX.stopMove()
        return
    end

    -- 3-stage smooth flight with locked useCruise and climb hysteresis (no Y flip-flop!)
    local horizDist = Vector3.new(dest.X - curPos.X, 0, dest.Z - curPos.Z).Magnitude
    local cruiseY = math.max(F.FlyHeight or 120, dest.Y + 12)
    local steerTarget = dest
    if PX.Move.useCruise and horizDist > 45 then
        if not PX.Move.climbed then
            if curPos.Y >= cruiseY - 3 then
                PX.Move.climbed = true
            else
                steerTarget = Vector3.new(curPos.X, cruiseY, curPos.Z)
            end
        end
        if PX.Move.climbed then
            if curPos.Y < cruiseY - 22 then
                PX.Move.climbed = false
                steerTarget = Vector3.new(curPos.X, cruiseY, curPos.Z)
            else
                steerTarget = Vector3.new(dest.X, cruiseY, dest.Z)
            end
        end
    end

    local delta = steerTarget - curPos
    local deltaMag = delta.Magnitude
    local spd = math.clamp(PX.Move.speed or F.FlySpeed or 260, 120, 300)
    local step = spd * math.min(dt, 0.036)
    local nextPos
    if deltaMag < 0.01 then
        nextPos = steerTarget
    elseif step >= realDist and steerTarget == dest then
        nextPos = dest
    else
        nextPos = curPos + delta.Unit * math.min(step, deltaMag)
    end
    PX.Move.virtualPos = nextPos

    safe(function()
        r.CFrame = CFrame.new(nextPos, nextPos + PX.Move.look * 10)
        r.AssemblyLinearVelocity = Vector3.zero
        r.AssemblyAngularVelocity = Vector3.zero
    end)

    PX.Move.streamT = PX.Move.streamT + dt
    if PX.Move.streamT > 1.8 and realDist > 1200 then
        PX.Move.streamT = 0
        local ahead = curPos + (dest - curPos).Unit * 900
        task.spawn(function() safe(function() plr:RequestStreamAroundAsync(ahead) end) end)
    end

    PX.Move.t = PX.Move.t + dt
    if PX.Move.t > 1.8 then
        local moved = PX.Move.lastPos and (curPos - PX.Move.lastPos).Magnitude or 999
        if moved < 2 then PX.Move.stuck = PX.Move.stuck + 1 else PX.Move.stuck = 0 end
        PX.Move.lastPos = curPos
        PX.Move.t = 0
        if PX.Move.stuck >= 3 then
            if F.AntiStuck and not PX.waterSurfaceY() then
                PX.Move.stuck = 0
                PX.Move.virtualPos = curPos + Vector3.new(0, 16, 0)
                PX.Move.lastPos = curPos
                safe(function()
                    r.CFrame = CFrame.new(PX.Move.virtualPos, PX.Move.virtualPos + PX.Move.look * 10)
                    r.AssemblyLinearVelocity = Vector3.zero
                end)
                PX.setAction("Anti-stuck: nhay len")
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
PX.QUESTS_S1 = {
    { 1,   "Bandit",             "BanditQuest1",      1 },
    { 10,  "Monkey",             "JungleQuest",       1 },
    { 15,  "Gorilla",            "JungleQuest",       2 },
    { 30,  "Pirate",             "BuggyQuest1",       1 },
    { 40,  "Brute",              "BuggyQuest1",       2 },
    { 60,  "Desert Bandit",      "DesertQuest",       1 },
    { 75,  "Desert Officer",     "DesertQuest",       2 },
    { 90,  "Snow Bandit",        "SnowQuest",         1 },
    { 100, "Snowman",            "SnowQuest",         2 },
    { 120, "Chief Petty Officer","MarineQuest2",      1 },
    { 150, "Sky Bandit",         "SkyQuest",          1 },
    { 175, "Dark Master",        "SkyQuest",          2 },
    { 190, "Prisoner",           "PrisonerQuest",     1 },
    { 210, "Dangerous Prisoner", "PrisonerQuest",     2 },
    { 250, "Toga Warrior",       "ColosseumQuest",    1 },
    { 275, "Gladiator",          "ColosseumQuest",    2 },
    { 300, "Military Soldier",   "MagmaQuest",        1 },
    { 325, "Military Spy",       "MagmaQuest",        2 },
    { 375, "Fishman Warrior",    "FishmanQuest",      1 },
    { 400, "Fishman Commando",   "FishmanQuest",      2 },
    { 450, "God's Guard",        "SkyExp1Quest",      1 },
    { 475, "Shanda",             "SkyExp1Quest",      2 },
    { 525, "Royal Squad",        "SkyExp2Quest",      1 },
    { 550, "Royal Soldier",      "SkyExp2Quest",      2 },
    { 625, "Galley Pirate",      "FountainQuest",     1 },
    { 650, "Galley Captain",     "FountainQuest",     2 },
}

PX.QUESTS_S2 = {
    { 700,  "Raider",                "Area1Quest",        1 },
    { 725,  "Mercenary",             "Area1Quest",        2 },
    { 775,  "Swan Pirate",           "Area2Quest",        1 },
    { 800,  "Factory Staff",         "Area2Quest",        2 },
    { 875,  "Marine Lieutenant",     "MarineQuest3",      1 },
    { 900,  "Marine Captain",        "MarineQuest3",      2 },
    { 950,  "Zombie",                "ZombieQuest",       1 },
    { 975,  "Vampire",               "ZombieQuest",       2 },
    { 1000, "Snow Trooper",          "SnowMountainQuest", 1 },
    { 1050, "Winter Warrior",        "SnowMountainQuest", 2 },
    { 1100, "Lab Subordinate",       "IceSideQuest",      1 },
    { 1125, "Horned Warrior",        "IceSideQuest",      2 },
    { 1175, "Magma Ninja",           "FireSideQuest",     1 },
    { 1200, "Lava Pirate",           "FireSideQuest",     2 },
    { 1250, "Ship Deckhand",         "ShipQuest1",        1 },
    { 1275, "Ship Engineer",         "ShipQuest1",        2 },
    { 1300, "Ship Steward",          "ShipQuest2",        1 },
    { 1325, "Ship Officer",          "ShipQuest2",        2 },
    { 1350, "Arctic Warrior",        "FrostQuest",        1 },
    { 1375, "Snow Lurker",           "FrostQuest",        2 },
    { 1425, "Sea Soldier",           "ForgottenQuest",    1 },
    { 1450, "Water Fighter",         "ForgottenQuest",    2 },
}

PX.QUESTS_S3 = {
    { 1500, "Pirate Millionaire",    "PiratePortQuest",     1 },
    { 1525, "Pistol Billionaire",    "PiratePortQuest",     2 },
    { 1575, "Dragon Crew Warrior",   "AmazonQuest",         1 },
    { 1600, "Dragon Crew Archer",    "AmazonQuest",         2 },
    { 1625, "Female Islander",       "AmazonQuest2",        1 },
    { 1650, "Giant Islander",        "AmazonQuest2",        2 },
    { 1700, "Marine Commodore",      "MarineTreeIsland",    1 },
    { 1725, "Marine Rear Admiral",   "MarineTreeIsland",    2 },
    { 1775, "Fishman Raider",        "DeepForestIsland3",   1 },
    { 1800, "Fishman Captain",       "DeepForestIsland3",   2 },
    { 1825, "Forest Pirate",         "DeepForestIsland",    1 },
    { 1850, "Mythological Pirate",   "DeepForestIsland",    2 },
    { 1900, "Jungle Pirate",         "DeepForestIsland2",   1 },
    { 1925, "Musketeer Pirate",      "DeepForestIsland2",   2 },
    { 1975, "Reborn Skeleton",       "HauntedQuest1",       1 },
    { 2000, "Living Zombie",         "HauntedQuest1",       2 },
    { 2025, "Demonic Soul",          "HauntedQuest2",       1 },
    { 2050, "Posessed Mummy",        "HauntedQuest2",       2 },
    { 2075, "Peanut Scout",          "NutsIslandQuest",     1 },
    { 2100, "Peanut President",      "NutsIslandQuest",     2 },
    { 2125, "Ice Cream Chef",        "IceCreamIslandQuest", 1 },
    { 2150, "Ice Cream Commander",   "IceCreamIslandQuest", 2 },
    { 2200, "Cookie Crafter",        "CakeQuest1",          1 },
    { 2225, "Cake Guard",            "CakeQuest1",          2 },
    { 2250, "Baking Staff",          "CakeQuest2",          1 },
    { 2275, "Head Baker",            "CakeQuest2",          2 },
    { 2300, "Cocoa Warrior",         "ChocQuest1",          1 },
    { 2325, "Chocolate Bar Battler", "ChocQuest1",          2 },
    { 2350, "Sweet Thief",           "ChocQuest2",          1 },
    { 2375, "Candy Rebel",           "ChocQuest2",          2 },
    { 2400, "Candy Pirate",          "CandyQuest1",         1 },
    { 2425, "Snow Demon",            "CandyQuest1",         2 },
    { 2450, "Isle Outlaw",           "TikiQuest1",          1 },
    { 2475, "Island Boy",            "TikiQuest1",          2 },
    { 2500, "Sun-kissed Warrior",    "TikiQuest2",          1 },
    { 2525, "Isle Champion",         "TikiQuest2",          2 },
    { 2550, "Serpent Hunter",        "TikiQuest3",          1 },
    { 2575, "Skull Slayer",          "TikiQuest3",          2 },
    { 2600, "Reef Bandit",           "SubmergedQuest1",     1, "Submerged Quest Giver 1" },
    { 2625, "Coral Pirate",          "SubmergedQuest1",     2, "Submerged Quest Giver 1" },
    { 2650, "Sea Chanter",           "SubmergedQuest2",     1, "Submerged Quest Giver 2" },
    { 2675, "Ocean Prophet",         "SubmergedQuest2",     2, "Submerged Quest Giver 2" },
    { 2700, "High Disciple",         "SubmergedQuest3",     1, "Submerged Quest Giver 3" },
    { 2725, "Grand Devotee",         "SubmergedQuest3",     2, "Submerged Quest Giver 3" },
}

PX.BONE_MOBS = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
PX.CAKE_MOBS = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }

-- Vi tri du phong theo Quest (dung khi EnemySpawns chua stream / khong tim thay)
PX.QUEST_AREA = {
    -- Sea 1
    BanditQuest1 = Vector3.new(1070, 26, 1450),
    JungleQuest = Vector3.new(-1612, 50, 150),
    BuggyQuest1 = Vector3.new(-1181, 20, 3803),
    DesertQuest = Vector3.new(944, 36, 4373),
    SnowQuest = Vector3.new(1347, 120, -1319),
    MarineQuest2 = Vector3.new(-4914, 66, 4281),
    SkyQuest = Vector3.new(-4607, 884, -1667),
    PrisonerQuest = Vector3.new(4875, 26, 734),
    ColosseumQuest = Vector3.new(-1427, 22, -2792),
    MagmaQuest = Vector3.new(-5247, 32, 8504),
    FishmanQuest = Vector3.new(61163, 32, 1819),
    SkyExp1Quest = Vector3.new(-7894, 5556, -380),
    SkyExp2Quest = Vector3.new(-7894, 5556, -380),
    FountainQuest = Vector3.new(5127, 74, 4105),
    -- Sea 2
    Area1Quest = Vector3.new(-387, 90, 297),
    Area2Quest = Vector3.new(-390, 346, 673),
    MarineQuest3 = Vector3.new(-2448, 90, -3210),
    ZombieQuest = Vector3.new(-5411, 64, -721),
    SnowMountainQuest = Vector3.new(753, 422, -5274),
    IceSideQuest = Vector3.new(5560, 44, -6225),
    FireSideQuest = Vector3.new(-5430, 32, -5246),
    ShipQuest1 = Vector3.new(923, 142, 32852),
    ShipQuest2 = Vector3.new(923, 142, 32852),
    FrostQuest = Vector3.new(5560, 44, -6225),
    ForgottenQuest = Vector3.new(-3050, 256, -10145),
    -- Sea 3
    PiratePortQuest = Vector3.new(-610, 82, 6436),
    AmazonQuest = Vector3.new(5298, 622, 344),
    AmazonQuest2 = Vector3.new(5298, 622, 344),
    MarineTreeIsland = Vector3.new(-12164, 356, -8454),
    DeepForestIsland = Vector3.new(-12164, 356, -8454),
    DeepForestIsland2 = Vector3.new(-12164, 356, -8454),
    DeepForestIsland3 = Vector3.new(-12164, 356, -8454),
    HauntedQuest1 = Vector3.new(-9530, 162, 5763),
    HauntedQuest2 = Vector3.new(-9530, 162, 5763),
    NutsIslandQuest = Vector3.new(-2128, 72, -10312),
    IceCreamIslandQuest = Vector3.new(112, 82, -12794),
    CakeQuest1 = Vector3.new(-2037, 82, -12550),
    CakeQuest2 = Vector3.new(-2037, 82, -12550),
    ChocQuest1 = Vector3.new(112, 82, -12794),
    ChocQuest2 = Vector3.new(112, 82, -12794),
    CandyQuest1 = Vector3.new(-1141, 82, -14480),
    TikiQuest1 = Vector3.new(-16641, 232, 435),
    TikiQuest2 = Vector3.new(-16641, 232, 435),
    TikiQuest3 = Vector3.new(-16641, 232, 435),
    -- (v6.3n) Submerged: KHONG co toa do mat nuoc. NPC va bai quai deu duoi nuoc nen
    -- resolveQuestNPCPos se tra ve spawn point cua quai (de lot xuong dao), khong phai dock tau ngam.
}
PX.subTryAt, PX.subSkipT, PX.subTries = 0, 0, 0
PX.questFailName, PX.questFailT = nil, 0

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
    local tbl = PX.questTableForSea()
    local lvl = safe(function() return plr.Data.Level.Value end) or 0
    local pick = tbl[1]
    for _, q in ipairs(tbl) do
        if lvl >= q[1] then pick = q end
    end
    return pick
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
function PX.resolveQuestNPCPos(q)
    if not q then return PX.questNPCPos end
    if q[5] then
        local p = PX.findNPCPos({ q[5] })
        if p then return p end
    end
    if q[3] then
        local p = PX.findNPCPos({ q[3] })
        if p then return p end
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
    -- (v6.3n) Quest Submerged: NPC duoi nuoc chua stream -> nhay toi spawn point cua quai truoc
    if tostring(q[3] or ""):find("Submerged", 1, true) then
        local sp = PX.spawnPointFor(q[2])
        local p = sp and safe(function() return sp:IsA("BasePart") and sp.Position or sp:GetPivot().Position end)
        if p then return p end
        return nil
    end
    local area = q[3] and PX.QUEST_AREA[q[3]]
    if area then return area end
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
        { PX.netRemote("RF/SubmarineWorkerSpeak"), "Submerged" },
        { PX.netRemote("RF/SubmarineWorkerSpeak"), "Travel" },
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
    local caveRE = PX.netRemote("RE/FishmenCaveEntry")
    if caveRE and caveRE:IsA("RemoteEvent") then safe(function() caveRE:FireServer() end) end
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

function PX.questIsSubmerged(want, cq)
    local function isSub(q) return q ~= nil and tostring(q[3] or ""):find("Submerged", 1, true) ~= nil end
    if isSub(cq) then return true end
    if want and want ~= "" and isSub(PX.questForMob(want)) then return true end
    if F.FarmSelectedMob and F.SelectedMob ~= "" and isSub(PX.questForMob(F.SelectedMob)) then return true end
    return false
end

function PX.isUnderwaterDest(dest)
    return dest ~= nil and dest.Y < -20
end

function PX.subCooling()
    return (os.clock() - (PX.Sub.cool or 0)) < 12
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
        if dest then PX.moveTo(dest, math.min(F.FlySpeed or 260, 220), nil, 0) end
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
            if not PX.Move.target or (PX.Move.target - dock).Magnitude > 70 then
                PX.clearHold()
                PX.moveTo(dock, F.FlySpeed or 260, nil, 8)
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
        if dest then PX.moveTo(dest, math.min(F.FlySpeed or 260, 240), nil, 0) end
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

-- Qua cong (toi da 3 chang) roi bay not doan cuoi
function PX.gateHop(dest, g, opts)
    opts = opts or {}
    PX.portalBusy = true
    task.spawn(function()
        local ok, used, cur, hops = false, nil, g, 0
        while cur and hops < 3 do
            hops = hops + 1
            used = (used and (used .. " > ") or "") .. cur.name
            PX.setAction("Cong: " .. cur.name)
            ok = PX.useGate(cur)
            task.wait(0.35)
            local cr = PX.hrp()
            if not cr then break end
            if (dest - cr.Position).Magnitude <= 900 then break end
            local nxt = (F.UsePortal ~= false) and PX.pickGate(dest, cr.Position) or nil
            if nxt and nxt.name == cur.name then nxt = nil end
            cur = nxt
        end
        PX.portalBusy = false
        local cr = PX.hrp()
        if cr and (dest - cr.Position).Magnitude > 60 then
            PX.moveTo(dest, opts.speed or F.FlySpeed or 260, opts.follow, opts.yOff or 6)
        end
        PX.toast((ok and "Qua cong: " or "Cong loi, bay thang: ") .. tostring(used or (g and g.name) or "?"), ok and "ok" or "err")
    end)
    return true
end

-- ROUTER: tat ca di chuyen dai deu di qua day
function PX.routeTo(dest, opts)
    opts = opts or {}
    if typeof(dest) == "CFrame" then dest = dest.Position end
    if typeof(dest) ~= "Vector3" then return false end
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
    local d = (dest - r.Position).Magnitude
    -- 2) Gan: bay muot o do cao thap de vao tam danh ngay
    if d <= 900 then
        PX.moveTo(dest, opts.speed or math.min(F.FlySpeed or 260, 240), opts.follow, opts.yOff or 6)
        PX.setAction("Bay toi " .. lbl .. " (" .. math.floor(d) .. "m)")
        return true
    end
    -- 3) Xa: cong dich chuyen cua sea (3 cong sea 3) roi bay not
    local g = (F.UsePortal ~= false and not opts.noGate) and PX.pickGate(dest, r.Position) or nil
    if g then return PX.gateHop(dest, g, opts) end
    PX.moveTo(dest, opts.speed or F.FlySpeed or 260, opts.follow, opts.yOff or 6)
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

function PX.startQuest()
    local q = PX.currentQuest()
    if not q then return false end
    PX.invoke("StartQuest", q[3], q[4])
    task.wait(0.5)
    if PX.hasQuest() then
        local r = PX.hrp()
        if r then PX.questNPCPos = PX.resolveQuestNPCPos(q) or r.Position end
        PX.questFailName = nil
        PX.setAction("Quest: " .. tostring(q[2]))
        return true
    end
    PX.questFailName = q[3]
    PX.questFailT = os.clock()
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

function PX.hasRaidChip()
    for _, src in ipairs({ PX.char(), plr and plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if t:IsA("Tool") then
                    local nm = string.lower(t.Name)
                    if nm:find("microchip", 1, true) or nm:find("vi mạch", 1, true) or nm:find("vi mach", 1, true) then
                        return t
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

function PX.findRaidButton()
    local fallback = PX.findRaidLabPos()
    local map = workspace:FindFirstChild("Map")
    if map then
        local labParent = map:FindFirstChild("Boat Castle") or map:FindFirstChild("CircleIsland")
        if labParent then
            local btnModel = labParent:FindFirstChild("RaidSummon2", true)
            if btnModel then
                local mainPart = (btnModel:FindFirstChild("Button") and btnModel.Button:FindFirstChild("Main"))
                    or btnModel:FindFirstChildWhichIsA("BasePart", true)
                local cd = btnModel:FindFirstChildWhichIsA("ClickDetector", true)
                if mainPart then return mainPart, cd, fallback end
            end
        end
    end
    return nil, nil, fallback
end

function PX.raidBuyChip()
    local chip = F.RaidChip or "Flame"
    local r1 = PX.invoke("RaidsNpc", "Select", chip)
    if r1 ~= nil then return true end
    return PX.invoke("Raids", "Chip") ~= nil
end

function PX.stepEnterRaid(r)
    if PX.inRaid() then return true end
    if not r then return false end
    local chip = PX.hasRaidChip()
    if not chip then
        if F.RaidAutoBuy and (os.clock() - PX.raidEnterT) > 4 then
            PX.raidEnterT = os.clock()
            PX.raidBuyChip()
            PX.setAction("Auto Buy Chip: " .. tostring(F.RaidChip))
        else
            PX.setAction(F.Lang == "en" and "Waiting for Raid Chip..." or "Cho Chip Raid...")
        end
        return false
    end
    local btnPart, cd, fallback = PX.findRaidButton()
    local dest = (btnPart and btnPart.Position) or fallback
    local dist = (dest - r.Position).Magnitude
    if dist > 20 then
        if not PX.Move.target then
            PX.moveTo(dest, F.FlySpeed, nil, 0)
        end
        PX.setAction((F.Lang == "en" and "Flying to Raid Lab " or "Bay toi phong Raid ") .. math.floor(dist) .. "m")
        return false
    end
    if PX.Move.target then PX.stopMove() end
    if (os.clock() - PX.raidEnterT) < 1.2 then return false end
    PX.raidEnterT = os.clock()
    -- Unequip tools so Special Microchip stays in Backpack (required by Blox Fruits Raid button)
    local h = PX.hum()
    if h then safe(function() h:UnequipTools() end) end
    if cd and type(fireclickdetector) == "function" then
        safe(function() fireclickdetector(cd) end)
    end
    PX.invoke("Raids", "Start", F.RaidType)
    -- Also touch Teleporter1 pad inside Raid lab if present
    local map = workspace:FindFirstChild("Map")
    if map then
        local labParent = map:FindFirstChild("Boat Castle") or map:FindFirstChild("CircleIsland")
        local rs2 = labParent and labParent:FindFirstChild("RaidSummon2", true)
        local pad = rs2 and rs2:FindFirstChild("Teleporter1", true)
        if pad and pad:IsA("BasePart") and type(firetouchinterest) == "function" then
            safe(function()
                firetouchinterest(pad, r, 0)
                task.wait(0.05)
                firetouchinterest(pad, r, 1)
            end)
        end
    end
    PX.setAction(F.Lang == "en" and "Starting Raid..." or "Dang vao Raid...")
    return true
end

function PX.raidStart()
    local r = PX.hrp()
    if r then return PX.stepEnterRaid(r) end
    return false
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
PX.seaWeaponIdx = 0

function PX.isSeaName(n)
    n = tostring(n or "")
    for _, k in ipairs(PX.SEA_NAMES) do
        if string.find(n, k, 1, true) then return true end
    end
    return false
end

function PX.isSeaEventAllowed(name)
    local low = string.lower(tostring(name or ""))
    if low:find("sea beast", 1, true) or low:find("seabeast", 1, true) then return F.SeaHuntSB end
    if low:find("terrorshark", 1, true) then return F.SeaHuntTS end
    if low:find("piranha", 1, true) or low:find("shark", 1, true) then return F.SeaHuntMobs end
    if low:find("ship", 1, true) or low:find("brigade", 1, true) then return F.SeaHuntShip end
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

function PX.hopServer()
    local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
    local body = PX.httpGet(url)
    if not body or not HttpS then return false end
    local data = safe(function() return HttpS:JSONDecode(body) end)
    if type(data) ~= "table" or type(data.data) ~= "table" then return false end
    local cands = {}
    for _, s in ipairs(data.data) do
        if s.id ~= game.JobId and (s.playing or 0) < (s.maxPlayers or 12) then
            cands[#cands + 1] = s.id
        end
    end
    if #cands == 0 then return false end
    local pick = cands[math.random(1, #cands)]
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
    F.FlySpeed = math.clamp(F.FlySpeed or 260, 120, 300)
    F.FlyHeight = math.clamp(F.FlyHeight or 120, 40, 350)
    F.Height = math.clamp(tonumber(F.Height) or 22, 10, 80)
    if F.Height < 22 then F.Height = 22 end
    F.ChestDelay = math.clamp(F.ChestDelay or 8, 0, 40)
    PX.applyTheme(F.Theme)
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
    local body = safe(function() return HttpS:JSONEncode({ content = "**PulseX Hub** | " .. tostring(text) }) end)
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
    if sea == 3 then return Vector3.new(-390, 336, 670) end
    return Vector3.new(-1181, 20, 3803)
end

function PX.waitGachaResult(beforeInv, beforeDrop, restoreCF, beliBefore)
    for i = 1, 14 do
        task.wait(0.12)
        if F.Stop then break end
        local got = PX.findNewFruit(beforeInv)
        if got then return "got", got.Name end
        local dropTool, dropHandle = PX.findNewDroppedFruit(beforeDrop)
        if dropTool and dropHandle then
            local nm = PX.grabFruitTool(dropTool, dropHandle)
            if restoreCF then
                local cr = PX.hrp()
                if cr then
                    safe(function()
                        cr.CFrame = restoreCF
                        cr.AssemblyLinearVelocity = Vector3.zero
                    end)
                end
            end
            return "got", nm
        end
        if i >= 6 and (tonumber(PX.statValue("Beli")) or 0) < beliBefore - 100000 then
            return "got", "Devil Fruit"
        end
    end
    return "none", nil
end

function PX.callGachaBuy()
    local ok, r1, r2 = PX.invokeMulti("Cousin", "Buy")
    if not ok or r1 == nil or r1 == false then
        local gRF = PX.netRemote("RF/GachaNetworkRF")
        if gRF and gRF:IsA("RemoteFunction") then
            local ok2, g1, g2 = pcall(function() return gRF:InvokeServer("Buy") end)
            if ok2 and g1 ~= nil and g1 ~= false then return ok2, g1, g2 end
        end
    end
    return ok, r1, r2
end

function PX.tryRollRemote(before)
    local baseCF = PX.hrp() and PX.hrp().CFrame or nil
    local beliBefore = tonumber(PX.statValue("Beli")) or 0
    local beforeDrop = PX.droppedFruitSet()
    local ok, r1, r2 = PX.callGachaBuy()
    local st, nm = PX.waitGachaResult(before, beforeDrop, baseCF, beliBefore)
    if st == "got" then return "got", nm end
    if (tonumber(PX.statValue("Beli")) or 0) < beliBefore - 100000 then return "got", "Devil Fruit" end

    local msg = (type(r1) == "string" and r1 ~= "" and r1) or (type(r2) == "string" and r2 ~= "" and r2)
    local lowMsg = tostring(msg or ""):lower()
    local looksCooldown = lowMsg ~= "" and (lowMsg:find("time", 1, true) or lowMsg:find("wait", 1, true)
        or lowMsg:find("cool", 1, true) or lowMsg:find("later", 1, true) or lowMsg:find("chua", 1, true))
    if msg and looksCooldown then return "msg", msg end

    -- Thu truc tiep tai Gacha NPC (dich chuyen tuc thoi, khong bay)
    local r = PX.hrp()
    if r then
        local origCF = r.CFrame
        local wasTarget = PX.Move.target
        local wasActive = PX.Move.active
        local wasPortaling = PX.Move.portaling
        PX.Move.portaling = true
        local nearPos = PX.gachaNPCPos() + Vector3.new(0, 4, 6)
        safe(function() plr:RequestStreamAroundAsync(nearPos) end)
        safe(function()
            r.CFrame = CFrame.new(nearPos)
            r.AssemblyLinearVelocity = Vector3.zero
            r.AssemblyAngularVelocity = Vector3.zero
        end)
        task.wait(0.2)
        local before2 = PX.snapshotFruits()
        local beforeDrop2 = PX.droppedFruitSet()
        local beli2 = tonumber(PX.statValue("Beli")) or 0
        local ok2, g1, g2 = PX.callGachaBuy()
        local st2, nm2 = PX.waitGachaResult(before2, beforeDrop2, origCF, beli2)
        local cr = PX.hrp()
        if cr then
            safe(function()
                cr.CFrame = origCF
                cr.AssemblyLinearVelocity = Vector3.zero
                cr.AssemblyAngularVelocity = Vector3.zero
            end)
        end
        PX.Move.virtualPos = origCF.Position
        PX.Move.lastPos = origCF.Position
        PX.Move.target = wasTarget
        PX.Move.active = wasActive and (wasTarget ~= nil)
        PX.Move.t, PX.Move.stuck = 0, 0
        PX.Move.portaling = wasPortaling
        if st2 == "got" then return "got", nm2 end
        if (tonumber(PX.statValue("Beli")) or 0) < beli2 - 100000 then return "got", "Devil Fruit" end
        local m2 = (type(g1) == "string" and g1 ~= "" and g1) or (type(g2) == "string" and g2 ~= "" and g2)
        if m2 then return "msg", m2 end
    end
    return "fail", tostring(msg or "Chua random duoc (cooldown / khong du Beli)")
end

-- 100% In-Place Random Fruit (no flight, auto-retry at NPC, auto-grab fruit)
function PX.rollGacha(silent)
    if PX.rollingGacha then return end
    PX.rollingGacha = true
    local ok, err = pcall(function()
        local before = PX.snapshotFruits()
        local status, val = PX.tryRollRemote(before)
        if status == "got" then
            PX.toast((F.Lang == "en" and "Rolled: " or "Random ra: ") .. tostring(val) .. "!", "ok")
            if F.HookFruit then PX.hook("Random Fruit: " .. tostring(val)) end
            if F.AutoStoreFruit then task.delay(0.5, PX.autoStoreFruits) end
        elseif not silent then
            PX.toast("Gacha: " .. tostring(val or "Loi random fruit"), "err")
        end
    end)
    PX.rollingGacha = false
    if not ok and not silent then PX.toast("Gacha err: " .. tostring(err), "err") end
end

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

function PX.buildTabHome()
    local pg = PX.newTab("Home", "Bang dieu khien", 0)
    PX.section(pg, "Trang thai nhanh", 1)
    PX.homeLv  = PX.infoRow(pg, "Level: ... | Beli: ...", 2)
    PX.homeSea = PX.infoRow(pg, "Sea ... | Race: ...", 3)
    PX.homeAct = PX.infoRow(pg, "Dang lam: San sang", 4)

    PX.section(pg, "Bat nhanh (1 cham)", 10)
    PX.toggle(pg, "Auto Farm", "Farm", function(v)
        if not v then PX.clearHold(); PX.stopMove(); PX.safeSkyActive = false end
    end, 11)
    PX.toggle(pg, "Farm quai da chon", "FarmSelectedMob", nil, 12)
    PX.toggle(pg, "Auto Raid (co chip la vao)", "RaidAuto", nil, 13)
    PX.toggle(pg, "Auto nhat Ruong", "Chest", nil, 14)
    PX.toggle(pg, "Auto nhat Trai", "Fruit", nil, 15)
    PX.toggle(pg, "Auto san Sea Event", "SeaKill", nil, 16)

    PX.section(pg, "Combo nhanh & Khan cap", 20)
    PX.button(pg, "BAT COMBO FARM (Farm + Ruong + Trai + Aura)", function()
        F.Farm, F.Chest, F.Fruit, F.KillAura = true, true, true, true
        PX.syncAll(); PX.toast("Combo Farm ON", "ok")
    end, 21)
    PX.button(pg, "BAT COMBO BIEN (Sea + Sail + Aura)", function()
        F.SeaKill, F.AutoSailSea, F.KillAura = true, true, true
        PX.syncAll(); PX.toast("Combo Bien ON", "ok")
    end, 22)
    PX.button(pg, "BAT COMBO RAID (Raid + Aura)", function()
        F.RaidAuto, F.RaidKillAura, F.KillAura = true, true, true
        PX.syncAll(); PX.toast("Combo Raid ON", "ok")
    end, 23)
    PX.button(pg, "TAT KHAN CAP (Panic - tat het)", PX.panic, 24, THEME.Danger)

    PX.section(pg, "Di chuyen nhanh", 30)
    local tpHost = PX.mk("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BorderSizePixel = 0,
        LayoutOrder = 31,
    }, pg)
    PX.mk("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, tpHost)
    PX.renderQuickTP(tpHost)
    PX.button(pg, "Lam moi diem den", function() PX.renderQuickTP(tpHost); PX.toast("Da lam moi", "ok") end, 32)
end

function PX.renderQuickTP(host)
    if not host then return end
    for _, c in ipairs(host:GetChildren()) do
        if c:IsA("GuiObject") then c:Destroy() end
    end
    local order = 1
    for _, e in ipairs(PX.quickTPList()) do
        PX.button(host, e[1] .. "  (" .. e[2] .. ")", function() PX.quickTP(e) end, order)
        order = order + 1
    end
end

function PX.buildTabIslands()
    local pg = PX.newTab("Islands", "Dao & Dich chuyen", 8)
    PX.section(pg, "Dich chuyen nhanh (Cong dich chuyen + bay)", 1)
    local host = PX.mk("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BorderSizePixel = 0,
        LayoutOrder = 2,
    }, pg)
    PX.mk("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, host)
    PX.renderQuickTP(host)
    PX.button(pg, "Lam moi danh sach diem TP", function() PX.renderQuickTP(host); PX.toast("Da lam moi TP", "ok") end, 20)

    PX.section(pg, "Cong dich chuyen", 21)
    PX.toggle(pg, "Tu dong qua cong khi di xa", "UsePortal", nil, 22, "Bay xa se tu chon cong tot nhat (requestEntrance) roi bay not doan cuoi")
    PX.toggle(pg, "Dung tau ngam cho dao duoi nuoc", "UseSub", nil, 23, "Dao Ca Tiki / Submerged: bay toi NPC tau ngam roi xuong, KHONG bay xuyen nuoc")
    PX.dropdown(pg, "Chon Cong dich chuyen", "SelectedGate", PX.gateNames, 24)
    PX.button(pg, "Dich chuyen toi Cong da chon", function()
        local n = F.SelectedGate
        if n == "" then n = PX.gateNames()[1] or "" end
        PX.gotoGate(n)
    end, 25)

    PX.section(pg, "Bay toi Dao", 31)
    local isls = PX.islandNamesForSea()
    if F.SelectedIsland == "" and isls[1] then F.SelectedIsland = isls[1] end
    PX.dropdown(pg, "Chon Dao", "SelectedIsland", PX.islandNamesForSea, 32)
    PX.button(pg, "Bay toi Dao da chon", function() PX.flyToIsland(F.SelectedIsland) end, 33)
    PX.button(pg, "Bay ve Spawn", function()
        local pos = Vector3.new(0, 60, 0)
        local sp = workspace:FindFirstChild("SpawnLocation", true)
        if sp and sp:IsA("BasePart") then pos = sp.Position end
        PX.moveTo(pos, F.FlySpeed, nil, 0)
        PX.toast("Bay ve Spawn")
    end, 34)

    PX.section(pg, "Dao dac biet & Submerged", 41)
    PX.button(pg, "Di toi Mirage Island", function()
        local p = PX.findSpecialIsland("mirage")
        if p then PX.travelTo(p + Vector3.new(0, 60, 0), "Mirage") else PX.toast("Khong co Mirage", "err") end
    end, 42)
    PX.button(pg, "Di toi Kitsune Island", function()
        local p = PX.findSpecialIsland("kitsune")
        if p then PX.travelTo(p + Vector3.new(0, 60, 0), "Kitsune") else PX.toast("Khong co Kitsune", "err") end
    end, 43)
    PX.button(pg, "Di toi Prehistoric Island", function()
        local p = PX.findSpecialIsland("prehistoric")
        if p then PX.travelTo(p + Vector3.new(0, 60, 0), "Prehistoric") else PX.toast("Khong co Prehistoric", "err") end
    end, 44)
    PX.button(pg, "Xuong Submerged (Dao Ca Tiki)", function()
        PX.stopMove()
        PX.clearHold()
        PX.Sub.phase, PX.Sub.cool, PX.Sub.tries = "idle", 0, 0
        PX.subSkipT = 0
        PX.beginSubTrip(nil, "Xuong Submerged", true)
        PX.driveSubTrip(30)
        PX.toast("Dang bay toi tau ngam NPC...", "ok")
    end, 45)
end
function PX.buildTabShop()
    local pg = PX.newTab("Shop", "Cua hang", 4)
    PX.section(pg, "Cua hang & Tien ich", 1)
    PX.button(pg, "Random Fruit (Gacha)", function() task.spawn(PX.rollGacha, false) end, 2)
    PX.toggle(pg, "Tu dong Random Fruit", "AutoGacha", nil, 3)
    PX.button(pg, "Doi Xuong (Roll Bone)", function() PX.invoke("Bones", "Buy", 1, 1); PX.toast("Roll Bone!", "ok") end, 4)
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
    end, 8)
    PX.toggle(pg, "Tu dong Doi Xuong", "AutoBone", nil, 9)
    PX.button(pg, "Mua Geppo (Nhay khong)", function() PX.invoke("BuyHaki", "Geppo"); PX.toast("Geppo!", "ok") end, 10)
    PX.button(pg, "Mua Buso Haki", function() PX.invoke("BuyHaki", "Buso"); PX.toast("Buso Haki!", "ok") end, 11)
    PX.button(pg, "Mua Soru (Toc bien)", function() PX.invoke("BuyHaki", "Soru"); PX.toast("Soru!", "ok") end, 12)
    PX.button(pg, "Mua Ken Haki", function() PX.invoke("KenTalk", "Buy"); PX.toast("Ken Haki!", "ok") end, 13)
    PX.button(pg, "Reset Stat (2500 Frag)", function()
        task.spawn(function()
            PX.invoke("BlackbeardReward", "Refund", "1")
            local res = PX.invoke("BlackbeardReward", "Refund", "2")
            PX.toast("Refund: " .. tostring(res or "OK"), "ok")
        end)
    end, 14)
    PX.button(pg, "Doi Toc (3000 Frag)", function()
        task.spawn(function()
            PX.invoke("BlackbeardReward", "Reroll", "1")
            local res = PX.invoke("BlackbeardReward", "Reroll", "2")
            PX.toast("Reroll: " .. tostring(res or "OK"), "ok")
        end)
    end, 15)
    PX.button(pg, "Mua Toc Cyborg", function() PX.invoke("CyborgTrainer", "Buy"); PX.toast("Cyborg!", "ok") end, 16)
    PX.button(pg, "Mua Toc Ghoul", function() PX.invoke("Ectoplasm", "BuyCheck", 4); PX.invoke("Ectoplasm", "Change", 4); PX.toast("Ghoul!", "ok") end, 17)
    PX.button(pg, "Vao phe Hai Tac", function() PX.invoke("SetTeam", "Pirates"); PX.toast("Pirates!", "ok") end, 18)
    PX.button(pg, "Vao phe Hai Quan", function() PX.invoke("SetTeam", "Marines"); PX.toast("Marines!", "ok") end, 19)
    PX.button(pg, "Nhap toan bo Code 2x EXP", PX.redeemAllCodes, 20)
    PX.button(pg, "Mo Shop Trai Ac Quy", function() PX.invoke("GetFruits"); PX.toast("Opened Fruit Shop") end, 21)
    PX.button(pg, "Mo Bang Danh Hieu", function() PX.invoke("getTitles"); PX.toast("Opened Titles") end, 22)

    PX.section(pg, "Vo thuat (Fighting Style)", 30)
    PX.dropdown(pg, "Chon Vo Thuat", "SelectedStyle", PX.STYLE_NAMES, 31)
    PX.button(pg, "Mua / Doi Vo da chon", function() task.spawn(PX.buyOrEquipStyle, F.SelectedStyle) end, 32)
    for i, st in ipairs(PX.STYLES) do
        PX.button(pg, st.label, function() task.spawn(PX.buyOrEquipStyle, st) end, 32 + i)
    end
end

function PX.buildTabStatus()
    local pg = PX.newTab("Status", "Trang thai & SV", 12)
    PX.section(pg, "Thong tin Server", 1)
    PX.stTimeLbl    = PX.infoRow(pg, "Time: 0h 0m 0s", 2)
    PX.stAccountLbl = PX.infoRow(pg, "Level: ... | Beli: ... | Frag: ...", 3)
    PX.stMoonLbl    = PX.infoRow(pg, "Moon Phase: ...", 4)
    PX.stMirageLbl  = PX.infoRow(pg, "Mirage Island: ❌", 6)
    PX.stKitLbl     = PX.infoRow(pg, "Kitsune Island: ❌", 7)
    PX.stPreLbl     = PX.infoRow(pg, "Prehistoric Island: ❌", 8)
    PX.stFrozenLbl  = PX.infoRow(pg, "Frozen Dimension: ❌", 9)
    PX.stBossLbl    = PX.infoRow(pg, "Active Bosses: ❌", 10)
    PX.stFruitLbl   = PX.infoRow(pg, "Dropped Fruit: ❌", 11)
    PX.stMetaLbl    = PX.infoRow(pg, "Ping: 0ms | Players: 0 | Sea " .. PX.getSea(), 12)

    PX.section(pg, "Dieu khien Server", 20)
    PX.button(pg, "Ve Sea 1", function() PX.invoke("TravelMain"); PX.toast("Travel Sea 1...") end, 21)
    PX.button(pg, "Sang Sea 2", function() PX.invoke("TravelDressrosa"); PX.toast("Travel Sea 2...") end, 22)
    PX.button(pg, "Sang Sea 3", function() PX.invoke("TravelZou"); PX.toast("Travel Sea 3...") end, 23)
    PX.infoRow(pg, "PlaceId: " .. tostring(game.PlaceId), 24)
    PX.textbox(pg, "Nhap JobId", "InputJobId", 25)
    PX.toggle(pg, "Spam Join JobId", "SpamJoin", nil, 26)
    PX.button(pg, "Vao JobId", function()
        local j = tostring(F.InputJobId or ""):gsub("%s+", "")
        if j == "" then PX.toast("Chua nhap JobId!", "err"); return end
        safe(function() TP:TeleportToPlaceInstance(game.PlaceId, j, plr) end)
    end, 27)
    PX.button(pg, "Copy JobId", function()
        safe(function() setclipboard(tostring(game.JobId)) end)
        PX.toast("Copied JobId!", "ok")
    end, 28)
    PX.button(pg, "Doi Server (Hop)", function()
        PX.toast("Dang tim server...")
        if not PX.hopServer() then PX.toast("Khong tim thay server", "err") end
    end, 29)
    PX.button(pg, "Vao lai Server (Rejoin)", function()
        safe(function() TP:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr) end)
    end, 30)
end

function PX.buildTabLocal()
    local pg = PX.newTab("Local", "Nhan vat", 9)
    PX.section(pg, "Bay & Di chuyen", 1)
    PX.button(pg, "Dung bay ngay lap tuc", function() PX.stopMove(); PX.clearHold(); PX.toast("Da dung bay") end, 2)
    PX.numbox(pg, "Toc do bay (120-300)", "FlySpeed", 15, 120, 300, 4)
    PX.numbox(pg, "Do cao bay mac dinh", "FlyHeight", 20, 40, 350, 5)
    PX.toggle(pg, "Bay tu do (WASD)", "Fly", function(v) if not v then PX.stopMove() end end, 6)
    PX.toggle(pg, "Tu cuu khi ket (Anti-Stuck)", "AntiStuck", nil, 7, "Ket duong se tu nhay len thay vi bo muc tieu")

    PX.section(pg, "Chi so & Toc", 20)
    PX.numbox(pg, "WalkSpeed", "Speed", 5, 16, 400, 21, function(v)
        local h = PX.hum(); if h and F.SpeedOn then safe(function() h.WalkSpeed = v end) end
    end)
    PX.toggle(pg, "Bat WalkSpeed tuy chinh", "SpeedOn", nil, 22)
    PX.numbox(pg, "JumpPower", "Jump", 5, 50, 400, 23, function(v)
        local h = PX.hum(); if h and F.JumpOn then safe(function() h.JumpPower = v; h.UseJumpPower = true end) end
    end)
    PX.toggle(pg, "Bat JumpPower tuy chinh", "JumpOn", nil, 24)
    PX.toggle(pg, "NoClip (Xuyen tuong)", "NoClip", nil, 25)

    PX.section(pg, "Toc do & Suc manh", 30)
    PX.toggle(pg, "Auto Bat Toc V3", "AutoV3", nil, 31)
    PX.toggle(pg, "Auto Bat Toc V4", "AutoV4", nil, 32)
    PX.toggle(pg, "Auto Buso Haki", "Buso", nil, 33)
    PX.toggle(pg, "Auto Ken Haki", "AutoKen", nil, 34)
    PX.button(pg, "Reset Nhan vat (Hoi sinh)", PX.resetChar, 35, THEME.Danger)
end

function PX.buildTabSetFarm()
    local pg = PX.newTab("SetFarm", "Cai dat Farm", 1)
    PX.section(pg, "Cau hinh danh & vu khi", 1)
    PX.dropdown(pg, "Chon Vu Khi", "Weapon", PX.WEAPONS, 2)
    PX.toggle(pg, "Fast Attack (RegisterHit)", "FastAttack", nil, 3)
    PX.toggle(pg, "Kill Aura (Quet quai quanh minh)", "KillAura", nil, 4)
    PX.numbox(pg, "Ban kinh Kill Aura", "AuraRange", 50, 100, 1000, 5)
    PX.toggle(pg, "Auto Click M1", "AutoClick", nil, 6)
    PX.toggle(pg, "Gom quai (Bring Mob)", "BringMob", nil, 7)
    PX.numbox(pg, "Ban kinh gom quai", "BringRange", 25, 50, 500, 8)
    PX.numbox(pg, "Do cao tren dau quai", "Height", 2, 10, 80, 9)
    PX.numbox(pg, "Khoang cach tim quai", "Range", 50, 50, 3000, 10)
    PX.numbox(pg, "Khoang cach danh", "AttackDist", 2, 6, 40, 11)

    PX.section(pg, "An toan & Chi so", 20)
    PX.toggle(pg, "Thoat len troi khi yeu mau", "SafeSky", nil, 21, "HP thap tu bay len cao hoi mau")
    PX.numbox(pg, "Nguong mau (%)", "SafeSkyHP", 5, 5, 85, 22)
    PX.toggle(pg, "Auto tang chi so (Stat)", "StatAuto", nil, 23)
    PX.dropdown(pg, "Chi so uu tien", "StatPriority", PX.STATS, 24)

    PX.section(pg, "Chon & Giu Skill", 30)
    PX.toggle(pg, "Auto dung Skill", "Skill", nil, 31)
    PX.dropdown(pg, "Vu khi ket lieu (Mastery)", "MasteryWeapon", PX.WEAPONS, 32)
    PX.numbox(pg, "Xa skill khi quai con (% HP)", "MasteryHP", 5, 5, 95, 33)
    PX.toggle(pg, "Skill Z", "SkZ", nil, 34)
    PX.toggle(pg, "Skill X", "SkX", nil, 35)
    PX.toggle(pg, "Skill C", "SkC", nil, 36)
    PX.toggle(pg, "Skill V", "SkV", nil, 37)
    PX.toggle(pg, "Skill F", "SkF", nil, 38)
end

function PX.buildTabFarming()
    local pg = PX.newTab("Farming", "Auto Farm", 2)
    PX.section(pg, "Che do Farm chinh", 1)
    PX.dropdown(pg, "Che do Farm", "FarmMode", PX.FARM_MODES, 2, function()
        PX.clearHold(); PX.stopMove()
    end)
    PX.toggle(pg, "Auto Farm", "Farm", function(v)
        if not v then PX.clearHold(); PX.stopMove(); PX.safeSkyActive = false end
    end, 3)
    PX.toggle(pg, "Auto vao chieu Cake Prince", "AutoCakeDim", nil, 4)
    PX.toggle(pg, "Auto Attack tai cho", "Attack", nil, 5)

    PX.section(pg, "Nhiem vu (Quest)", 10)
    PX.toggle(pg, "Tu nhan Quest", "Quest", nil, 11)
    PX.textbox(pg, "Quest tuy chinh (Ten,So,Quai)", "QuestOverride", 12)
    PX.button(pg, "Nhan Quest ngay", function()
        if PX.startQuest() then PX.toast("Da nhan quest!", "ok") else PX.toast("Nhan that bai", "err") end
    end, 13)
    PX.button(pg, "Luu vi tri NPC Quest", function()
        local r = PX.hrp()
        if r then PX.questNPCPos = r.Position; PX.toast("Da luu NPC Quest!", "ok") end
    end, 14)

    PX.section(pg, "Quai & Tuy chon", 20)
    PX.mobDrop = PX.dropdown(pg, "Chon Quai", "SelectedMob", PX.listMobNames, 21, function(v)
        if v ~= "No mobs found" then F.MobName = v; PX.syncAll() end
    end)
    PX.toggle(pg, "Auto Farm Quai da chon", "FarmSelectedMob", function(v)
        if v and (F.SelectedMob == "" or F.SelectedMob == "No mobs found") then
            local all = PX.listMobNames()
            if all[1] and all[1] ~= "No mobs found" then
                F.SelectedMob = all[1]
                F.MobName = all[1]
                PX.syncAll()
            end
        elseif not v then
            PX.clearHold(); PX.stopMove()
        end
    end, 22)
    PX.button(pg, "Lam moi danh sach Quai", function() if PX.mobDrop then PX.mobDrop.refresh() end; PX.toast("Refreshed Mobs") end, 23)
    PX.textbox(pg, "Loc ten quai", "MobName", 24)
end

function PX.buildTabBossChest()
    local pg = PX.newTab("BossChest", "Boss & Ruong", 3)
    PX.section(pg, "Auto Boss", 1)
    PX.bossDrop = PX.dropdown(pg, "Chon Boss", "SelectedBoss", PX.listBossNames, 2)
    PX.button(pg, "Lam moi danh sach Boss", function() if PX.bossDrop then PX.bossDrop.refresh() end; PX.toast("Refreshed Bosses") end, 3)
    PX.toggle(pg, "Auto danh Boss", "BossAuto", function(v) if not v then PX.clearHold(); PX.stopMove() end end, 4)
    PX.toggle(pg, "Auto Elite Hunter (Elite Pirate)", "AutoElite", function(v) if not v then PX.clearHold(); PX.stopMove() end end, 8, "Tu bay san Elite Pirate / Elite Hunter bang nhau")
    PX.numbox(pg, "Ban kinh tim Boss", "BossRange", 500, 500, 12000, 5)
    PX.textbox(pg, "Loc ten Boss (cach dau phay)", "BossName", 6)
    PX.button(pg, "Bay toi Boss gan nhat", function()
        local b, d = PX.findBoss(12000)
        if b then PX.moveTo(b.Position, F.FlySpeed, nil, F.Height); PX.toast("Boss: " .. math.floor(d or 0) .. "m")
        else PX.toast("Khong thay Boss", "err") end
    end, 7)

    PX.section(pg, "Auto Nhat Ruong", 20)
    PX.toggle(pg, "Auto nhat Ruong", "Chest", function(v) if not v then PX.stopMove() end end, 21)
    PX.toggle(pg, "Het Ruong tu doi Server", "ChestHop", nil, 22)
    PX.numbox(pg, "Delay moi Ruong (x0.05s)", "ChestDelay", 2, 0, 40, 23)
    PX.button(pg, "Bay toi Ruong gan nhat", function()
        local c = PX.findChests(true, true)[1]
        if c then PX.moveTo(c.pos, F.FlySpeed, nil, 0); PX.toast("Bay toi ruong")
        else PX.toast("Khong con ruong", "err") end
    end, 24)
    PX.button(pg, "Dem so Ruong", function() PX.toast("Chests: " .. tostring(#PX.findChests(true, true))) end, 25)
end

function PX.buildTabFruit()
    local pg = PX.newTab("Fruit", "Trai Ac Quy", 5)
    PX.section(pg, "Random Fruit (Gacha)", 1)
    PX.button(pg, "Random Fruit ngay (tai cho)", function() task.spawn(PX.rollGacha, false) end, 2)
    PX.toggle(pg, "Tu dong Random Fruit", "AutoGacha", nil, 3)
    PX.button(pg, "Mo Shop Trai Ac Quy", function() PX.invoke("GetFruits"); PX.toast("Da mo Shop Trai", "ok") end, 4)
    PX.button(pg, "Nhap Code 2x EXP", PX.redeemAllCodes, 5)

    PX.section(pg, "Nhat & Cat Trai", 10)
    PX.toggle(pg, "Auto nhat Devil Fruit", "Fruit", function(v) if not v then PX.stopMove() end end, 11)
    PX.toggle(pg, "Auto cat Fruit vao tui", "AutoStoreFruit", nil, 12)
    PX.numbox(pg, "Ban kinh tim Fruit", "FruitRange", 500, 500, 12000, 13)
    PX.button(pg, "Bay toi Fruit gan nhat", function()
        local f = PX.findFruits(true)[1]
        if f then PX.moveTo(f.pos, F.FlySpeed, nil, 0); PX.toast("Fruit: " .. tostring(f.name), "ok")
        else PX.toast("Khong thay Fruit", "err") end
    end, 14)
    PX.button(pg, "Dem Fruit dang roi", function()
        PX.toast("Fruits: " .. tostring(#PX.findFruits(true)))
    end, 15)
    PX.button(pg, "Cat het Fruit dang cam vao tui", function()
        PX.autoStoreFruits(); PX.toast("Da cat Fruit vao tui", "ok")
    end, 16)
end

function PX.buildTabRaid()
    local pg = PX.newTab("Raid", "Raid", 6)
    PX.section(pg, "Chip & Loai Raid", 1)
    PX.dropdown(pg, "Chon Chip Raid", "RaidChip", PX.CHIP_LIST, 2)
    PX.dropdown(pg, "Loai Raid", "RaidType", PX.RAID_TYPES, 3)
    PX.toggle(pg, "Auto Mua Chip Raid", "RaidAutoBuy", nil, 4)
    PX.button(pg, "Mua Chip Raid", function() PX.raidBuyChip(); PX.toast("Sent Buy Chip: " .. tostring(F.RaidChip), "ok") end, 5)
    PX.button(pg, "Di toi Phong Raid", function()
        local pos = PX.findRaidLabPos()
        if pos then PX.travelTo(pos, "Raid Lobby") else PX.toast("Khong thay phong Raid", "err") end
    end, 6)

    PX.section(pg, "Tu dong Raid", 10)
    PX.toggle(pg, "Auto Di Raid (Co chip o dau cung vao)", "RaidAuto", function(v)
        if not v then PX.clearHold(); PX.stopMove(); PX.wasInRaid = false end
    end, 11)
    PX.toggle(pg, "Kill Aura trong Raid", "RaidKillAura", nil, 12)
    PX.numbox(pg, "Do cao dung yen Raid", "RaidHeight", 5, 30, 150, 13)
    PX.toggle(pg, "Kill Aura (Quet quai quanh minh)", "KillAura", nil, 14)
    PX.numbox(pg, "Ban kinh Kill Aura", "AuraRange", 50, 100, 1000, 15)
    PX.button(pg, "Vao Raid ngay (Tu moi vi tri)", function() task.spawn(PX.raidStart) end, 16)
    PX.button(pg, "Roi khoi Raid", function() PX.raidLeave(); PX.toast("Left Raid") end, 17)
end
function PX.buildTabSea()
    local pg = PX.newTab("Sea", "Su kien Bien", 7)
    PX.section(pg, "San Su kien Bien", 1)
    PX.toggle(pg, "Auto san Sea Event", "SeaKill", function(v) if not v then PX.clearHold(); PX.stopMove() end end, 2)
    PX.toggle(pg, "Xoay vong full Vu khi & Skill", "SeaCycleWeapon", nil, 3)
    PX.toggle(pg, "San Sea Beast", "SeaHuntSB", nil, 4)
    PX.toggle(pg, "San Terrorshark", "SeaHuntTS", nil, 5)
    PX.toggle(pg, "San Ca Map & Piranha", "SeaHuntMobs", nil, 6)
    PX.toggle(pg, "San Thuyen Ma / Hai Tac", "SeaHuntShip", nil, 7)
    PX.toggle(pg, "Auto ne khi yeu mau", "SeaDodge", nil, 8)
    PX.numbox(pg, "Nguong mau (%)", "SeaHP", 5, 5, 90, 9)
    PX.numbox(pg, "Do cao lo lung tren bien", "SeaHeight", 4, 24, 90, 10)
    PX.numbox(pg, "Ban kinh tim Sea Event", "SeaRange", 100, 300, 6000, 11)
    PX.button(pg, "Bay toi Sea Event gan nhat", function()
        local b = PX.findSeaEvent()
        if b then PX.moveTo(b.Position, F.FlySpeed, nil, F.SeaHeight); PX.toast("Bay toi Sea Event!")
        else PX.toast("Khong thay Sea Event", "err") end
    end, 12)
    PX.button(pg, "Quet Sea Event quanh day", function()
        local b, d, m = PX.findSeaEvent()
        PX.toast(b and ((m and m.Name or "Sea Event") .. ": " .. math.floor(d or 0) .. "m") or "None")
    end, 13)

    PX.section(pg, "Ho tro san bien", 20)
    PX.toggle(pg, "Auto lai Thuyen ra vung bien", "AutoSailSea", function(v) if not v then PX.stopMove() end end, 21)
    PX.dropdown(pg, "Chon Vung Bien", "SeaZone", PX.ZONE_NAMES, 22)
    PX.toggle(pg, "Tu quay ve Thuyen khi danh xong", "SeaReturnBoat", nil, 23)
    PX.button(pg, "Di toi Thuyen cua minh", function()
        local _, seat = PX.findMyBoat()
        if seat then PX.travelTo(seat.Position + Vector3.new(0, 4, 0), "Thuyen") else PX.toast("Khong thay Thuyen!", "err") end
    end, 24)
end
function PX.buildTabESP()
    local pg = PX.newTab("ESP", "ESP", 11)
    PX.section(pg, "Hien thi Xuyen tuong", 1)
    PX.toggle(pg, "ESP Nguoi choi", "ESPPlayer", PX.forceESP, 2)
    PX.toggle(pg, "ESP Quai thuong", "ESPMob", PX.forceESP, 3)
    PX.toggle(pg, "ESP Boss", "ESPBoss", PX.forceESP, 4)
    PX.toggle(pg, "ESP Ruong", "ESPChest", PX.forceESP, 5)
    PX.toggle(pg, "ESP Devil Fruit", "ESPFruit", PX.forceESP, 6)
    PX.toggle(pg, "ESP Su kien Bien", "ESPSea", PX.forceESP, 7)
    PX.toggle(pg, "ESP Dao Bi An / Kitsune", "ESPIsland", PX.forceESP, 8)
    PX.toggle(pg, "Hien ten & khoang cach", "ESPDist", PX.forceESP, 9)
    PX.button(pg, "Xoa sach ESP", function() PX.clearESP(); PX.toast("Cleared ESP") end, 10, THEME.Danger)
end

function PX.buildTabPvP()
    local pg = PX.newTab("PvP", "PVP", 10)
    PX.section(pg, "Auto PVP", 1)
    PX.plrDrop = PX.dropdown(pg, "Chon Nguoi choi", "SelectedPlayer", PX.listPlayerNames, 2)
    PX.button(pg, "Lam moi Nguoi choi", function() if PX.plrDrop then PX.plrDrop.refresh() end; PX.toast("Refreshed Players") end, 3)
    PX.toggle(pg, "Auto danh Nguoi choi", "PvPAuto", function(v) if not v then PX.stopMove() end end, 4)
    PX.toggle(pg, "Luon o sau lung dich", "PvPBehind", nil, 5)
    PX.numbox(pg, "Ban kinh PVP", "PvPRange", 50, 50, 3000, 6)

    PX.section(pg, "Hanh dong PVP", 15)
    PX.button(pg, "Bay toi muc tieu", function()
        local p = PX.findPvPTarget(5000)
        if p then PX.moveTo(p.Position, F.FlySpeed, nil, 0); PX.toast("Flying to player") else PX.toast("No target", "err") end
    end, 16)
    PX.button(pg, "TP sau lung muc tieu", function()
        local p = PX.findPvPTarget(5000)
        local bp = p and PX.behindPlayer(p)
        if bp then PX.moveTo(bp, F.FlySpeed, nil, 0); PX.toast("TP behind!") else PX.toast("No target", "err") end
    end, 17)
    PX.button(pg, "Bat PvP", function() PX.invoke("EnablePvP"); PX.toast("Enable PvP!") end, 18)
    PX.button(pg, "Reset Nhan vat", PX.resetChar, 19, THEME.Danger)
end

function PX.buildTabWebhook()
    local pg = PX.newTab("Webhook", "Webhook", 13)
    PX.section(pg, "Thong bao Discord", 1)
    PX.textbox(pg, "URL Webhook Discord", "HookURL", 2)
    PX.toggle(pg, "Bao nhat Fruit / Gacha", "HookFruit", nil, 3)
    PX.toggle(pg, "Bao Boss / Dao Bi An", "HookEvent", nil, 4)
    PX.toggle(pg, "Bao khi len Level", "HookLevel", nil, 5)
    PX.toggle(pg, "Bao khi chet", "HookDeath", nil, 6)
    PX.button(pg, "Gui thu Webhook", function()
        if not F.HookURL or F.HookURL == "" then PX.toast("Chua dan URL Webhook!", "err"); return end
        PX.hook("Test webhook tu PulseX Hub v6.3!", true)
        PX.toast("Da gui thu Webhook!", "ok")
    end, 7)
end

function PX.buildTabSetting()
    local pg = PX.newTab("Setting", "Cai dat", 14)
    PX.section(pg, "Giao dien & Ngon ngu", 1)
    PX.dropdown(pg, "Ngon ngu", "Lang", { "vi", "en" }, 2, function() PX.refreshLang() end)
    PX.dropdown(pg, "Mau giao dien (Theme)", "Theme", PX.THEME_NAMES, 3, function(v)
        PX.applyTheme(v)
        PX.toast("Theme: " .. v, "ok")
    end)

    PX.section(pg, "Toi uu FPS / Fix Lag", 10)
    PX.toggle(pg, "Che do Low CPU / Fix Lag", "LowCPU", function(v) PX.setLowCPU(v) end, 11)
    PX.toggle(pg, "Xoa suong mu (Remove Fog)", "NoFog", function(v) PX.setNoFog(v) end, 12)
    PX.toggle(pg, "Fullbright (Sang map)", "Fullbright", function(v) PX.setFullbright(v) end, 13)
    PX.button(pg, "Xoa hieu ung tang FPS", PX.fpsBoost, 14)
    PX.toggle(pg, "Anti AFK", "AntiAFK", nil, 15)

    PX.section(pg, "Cau hinh & Thoat", 25)
    PX.button(pg, "Luu cau hinh", function()
        local how = PX.saveConfig()
        PX.toast(how and ("Saved (" .. how .. ")") or "Save failed", how and "ok" or "err")
    end, 26)
    PX.button(pg, "Tai cau hinh", function()
        local ok = PX.loadConfig()
        PX.toast(ok and "Config Loaded!" or "No config found", ok and "ok" or "err")
    end, 27)
    PX.button(pg, "Xoa cau hinh", function()
        if type(delfile) == "function" then safe(function() delfile(PX.CONFIG_FILE) end) end
        if getgenv then getgenv()[PX.CONFIG_KEY] = nil end
        PX.toast("Config Deleted!")
    end, 28)
    PX.button(pg, "TAT & Go PulseX", function()
        for k, v in pairs(F) do if type(v) == "boolean" then F[k] = false end end
        F.Stop = true
        PX.safeSkyActive = false
        safe(function() if RS then RS:UnbindFromRenderStep("PulseX_Move") end end)
        PX.clearHold(); PX.clearESP(); PX.setFullbright(false); PX.setNoFog(false)
        PX.setLowCPU(false); PX.restoreNoClip(); PX.stopMove(); PX.releaseFlightRig()
        safe(function() sg:Destroy() end)
    end, 29, THEME.Danger)
end

-- Build all 15 tabs (v6.3 split layout, grouped sidebar)
PX.tabGroup("TONG QUAN", 0)
PX.buildTabHome()
PX.tabGroup("FARM", 1)
PX.buildTabSetFarm()
PX.buildTabFarming()
PX.buildTabBossChest()
PX.tabGroup("VAT PHAM", 4)
PX.buildTabShop()
PX.buildTabFruit()
PX.buildTabRaid()
PX.tabGroup("THE GIOI", 7)
PX.buildTabSea()
PX.buildTabIslands()
PX.tabGroup("NHAN VAT", 9)
PX.buildTabLocal()
PX.buildTabPvP()
PX.buildTabESP()
PX.tabGroup("HE THONG", 12)
PX.buildTabStatus()
PX.buildTabWebhook()
PX.buildTabSetting()
PX.showPage("Home")

--====================== FLOATING TOGGLE BUTTON & RIGHTSHIFT ======================
PX.uiVisible = false
PX.FloatBtn = PX.mk("TextButton", {
    BackgroundColor3 = THEME.Panel,
    BackgroundTransparency = 0.08,
    Position = UDim2.new(0, 14, 1, -64),
    Size = UDim2.new(0, 42, 0, 42),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBlack,
    Text = "PX",
    TextColor3 = THEME.Accent,
    TextSize = 14,
    AutoButtonColor = false,
    Visible = false,
}, sg)
PX.corner(PX.FloatBtn, 22)
PX.FloatStroke = PX.mk("UIStroke", { Color = THEME.Accent, Thickness = 1.6, Transparency = 0.1 }, PX.FloatBtn)
PX.bindAccent(function()
    PX.FloatBtn.TextColor3 = THEME.Accent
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
    PX.toast(F.Lang == "en" and "UI Hidden - LeftCtrl or PX button" or "Da an UI - Ctrl Trai / nut PX")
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
            PX.stopMove(); PX.clearHold(); PX.safeSkyActive = false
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
    safe(function() RS:UnbindFromRenderStep("PulseX_Move") end)
    PX.boundOK = safe(function()
        RS:BindToRenderStep("PulseX_Move", Enum.RenderPriority.Camera.Value - 1, function(dt)
            if not F.Stop then safe(PX.stepMove, dt) end
        end)
        return true
    end)
    if not PX.boundOK then
        safe(function() RS.Heartbeat:Connect(function(dt) if not F.Stop then safe(PX.stepMove, dt) end end) end)
    end
    safe(function()
        RS.Stepped:Connect(function()
            if F.Stop then return end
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
        -- [PX-PATCH v6.3m] dung ten quai chuan tu bang quest (tranh lech so nhieu/ten hien thi)
        local q = PX.questTargetMob()
        if q ~= "" then return q end
        return ""
    end
    if m == "Level" then
        local lvl = safe(function() return plr.Data.Level.Value end) or 0
        if PX.hasQuest() then
            local q = PX.questTargetMob()
            if q and q ~= "" then
                local qq = PX.questForMob(q)
                local isSubQ = qq and tostring(qq[3]):find("Submerged", 1, true) ~= nil
                if not (isSubQ and (lvl >= 2750 or PX.subCooling())) then
                    return q
                end
            end
        end
        local cq = PX.currentQuest()
        local isSub = cq and tostring(cq[3]):find("Submerged", 1, true) ~= nil
        local subBlocked = isSub and (lvl >= 2750
            or PX.subCooling()
            or ((PX.subSkipT or 0) ~= 0 and (os.clock() - PX.subSkipT) < 180))
        if subBlocked or (lvl >= 2750 and tostring(F.QuestOverride or "") == "") then
            local hi = PX.bestSpawnMobForLevel(math.max(lvl, 2750))
            if hi then return hi end
            return "Skull Slayer"
        end
        return cq and cq[2] or ""
    end
    return ""
end

function PX.areaForMob(want, cq)
    if want and want ~= "" then
        local qt = safe(PX.questTableForSea)
        if type(qt) == "table" then
            for _, q in ipairs(qt) do
                if PX.nameMatch(q[2], want) and PX.QUEST_AREA[q[3]] then
                    return PX.QUEST_AREA[q[3]]
                end
            end
        end
    end
    if cq and cq[3] and PX.QUEST_AREA[cq[3]] then return PX.QUEST_AREA[cq[3]] end
    return nil
end

function PX.handleQuest(r)
    if PX.hasQuest() then return false end
    -- [PX-PATCH v6.3n] dang di tau ngam -> cho, khong bao gio bay xuyen nuoc
    if PX.stepSubTrip() then return true end
    if os.clock() - PX.questTick < 2.5 then return false end
    local cq = (F.FarmSelectedMob and PX.questForMob(F.SelectedMob)) or PX.currentQuest()
    if not cq then return false end
    local qName = tostring(cq[3] or "")
    -- Quest o Submerged: xuong bang tau ngam truoc da, roi moi noi chuyen NPC
    if PX.questIsSubmerged(nil, cq) and not PX.inSubmergedZone() then
        if F.UseSub == false or PX.subCooling()
            or ((PX.subSkipT or 0) ~= 0 and (os.clock() - PX.subSkipT) < 180) then
            return false
        end
        PX.beginSubTrip(nil)
        return true
    end
    if PX.questFailName == qName and (os.clock() - (PX.questFailT or 0) < 25) then return false end
    local npcPos = PX.resolveQuestNPCPos(cq) or PX.questNPCPos
    if not npcPos then return false end
    if (npcPos - r.Position).Magnitude > 30 then
        PX.clearHold()
        if not PX.Move.target then
            PX.routeTo(npcPos, { label = "NPC quest", yOff = 6 })
        end
        PX.setAction("Bay ve NPC Quest")
        return true
    end
    PX.questTick = os.clock()
    if PX.Move.target then PX.stopMove() end
    local ok = false
    if F.FarmSelectedMob and cq then
        PX.invoke("StartQuest", cq[3], cq[4])
        task.wait(0.45)
        ok = PX.hasQuest()
        if not ok then PX.questFailName = qName; PX.questFailT = os.clock() end
    else
        ok = PX.startQuest()
    end
    if ok then PX.questTick = 0 end
    return false
end

-- Bay toi quai roi giu 1 vi tri co dinh tren cao, gom quai xuong duoi (khong lock theo quai)
function PX.farmApproach(r, part, model, followFn)
    local hgt = math.clamp(tonumber(F.Height) or 22, 10, 80)
    -- Neu quai o duoi nuoc: moi diem bay/follow deu duoc nang len mat nuoc (khong lan xuong day)
    local follow = followFn
    if followFn then
        follow = function()
            local v = safe(followFn)
            if typeof(v) == "Vector3" and F.BringMob then
                local wyf = PX.waterSurfaceY(v)
                if wyf then return Vector3.new(v.X, wyf + 20, v.Z) end
            end
            return v
        end
    end
    local sp = PX.Hold.staticPos
    if sp then
        local reach = math.max(tonumber(F.BringRange) or 280, hgt + 45)
        if PX.planarDist(part.Position, sp) > reach then
            PX.clearHold()
            sp = nil
        end
    end
    if not sp then
        local flyPos = part.Position
        local wy0 = (F.BringMob and PX.waterSurfaceY(part.Position)) or nil
        if wy0 then flyPos = Vector3.new(part.Position.X, wy0 + 20, part.Position.Z) end
        if (flyPos - r.Position).Magnitude > hgt + 30 then
            PX.clearHold()
            if not PX.Move.target then
                -- [PX-PATCH v6.3n] quai o khac dao (>900 studs) -> cong dich chuyen truoc, roi bay muot
                PX.routeTo(flyPos, { label = tostring(model and model.Name or "Quai"), yOff = hgt, follow = follow })
            end
            return true
        end
        if PX.Move.target then PX.stopMove() end
        local sy = part.Position.Y + hgt
        local wy = F.BringMob and PX.waterSurfaceY(part.Position) or nil
        if wy and sy < wy + 20 then sy = wy + 20 end
        sp = Vector3.new(part.Position.X, sy, part.Position.Z)
        PX.Hold.staticPos = sp
        PX.Hold.anchor = sp
        PX.Hold.part, PX.Hold.model, PX.Hold.customY = nil, model, hgt
    else
        if PX.Move.target then PX.stopMove() end
        PX.Hold.part, PX.Hold.model, PX.Hold.customY = nil, model, hgt
    end
    if F.BringMob then
        local cluster = Vector3.new(PX.Hold.staticPos.X, PX.Hold.staticPos.Y, PX.Hold.staticPos.Z)
        PX.bringMobs(model, cluster)
    end
    return false
end

function PX.farmStep(r)
    local m = F.FarmSelectedMob and "Name" or F.FarmMode
    if m == "Bones" then
        local part, model = PX.nearestMobAny(4000, PX.BONE_MOBS)
        if not part then
            PX.clearHold()
            if not PX.Move.target then PX.moveTo(Vector3.new(-9500, 145, 5780), F.FlySpeed, nil, 25) end
            PX.setAction("Bones -> Haunted Castle")
            return
        end
        if PX.farmApproach(r, part, model, function()
            local p2 = PX.nearestMobAny(4000, PX.BONE_MOBS)
            return p2 and p2.Position or nil
        end) then return end
        PX.setAction("Farm Bones: " .. model.Name)
        PX.doAttack(F.Weapon)
        if F.Skill then PX.doSkill(F.Weapon) end
        return
    end

    if m == "Katakuri" then
        local boss = PX.nearestMobAny(4000, { "Cake Prince", "Dough King", "Katakuri" })
        local part, model
        if boss then
            part = boss
            model = boss.Parent
        else
            part, model = PX.nearestMobAny(4000, PX.CAKE_MOBS)
        end
        if not part then
            PX.clearHold()
            if F.AutoCakeDim then PX.invoke("CakePrinceSpawner") end
            if not PX.Move.target then PX.moveTo(Vector3.new(-2037, 65, -12550), F.FlySpeed, nil, 25) end
            PX.setAction("Katakuri -> Cake Loaf")
            return
        end
        if PX.farmApproach(r, part, model, function()
            local b2 = PX.nearestMobAny(4000, { "Cake Prince", "Dough King", "Katakuri" })
            if b2 then return b2.Position end
            local p2 = PX.nearestMobAny(4000, PX.CAKE_MOBS)
            return p2 and p2.Position or nil
        end) then return end
        PX.setAction("Farm Katakuri: " .. model.Name)
        PX.doAttack(F.Weapon)
        if F.Skill then PX.doSkill(F.Weapon) end
        return
    end

    local lvlNow = safe(function() return plr.Data.Level.Value end) or 0
    -- [PX-PATCH v6.3n] dang di tau ngam -> dung yen cho, khong bay xuyen nuoc
    if PX.stepSubTrip() then return end
    local skipQuest = (m == "Level" and lvlNow >= 2750 and not PX.hasQuest())
    if F.Quest and not skipQuest and (m == "Quest" or m == "Level" or (F.FarmSelectedMob and PX.questForMob(F.SelectedMob) ~= nil)) then
        -- [PX-PATCH v6.3m] quest xong -> ve NPC tra -> nhan quest moi, khong farm tiep vo ich
        if PX.hasQuest() and PX.questProgress() then
            if PX.turnInQuest(r) then return end
        end
        if PX.handleQuest(r) then return end
    end

    local want = PX.farmWant()
    local cq = (F.FarmSelectedMob and PX.questForMob(F.SelectedMob)) or PX.currentQuest()
    local rng = (want ~= "") and math.max(F.Range, 3000) or F.Range
    local part, model = PX.nearestMob(rng, want)

    if not part then
        PX.clearHold()
        if PX.enterSubmergedIfNeeded(r, want) then return end
        if PX.stepSubTrip() then return end
        if PX.questIsSubmerged(want, cq) and not PX.inSubmergedZone()
            and F.UseSub ~= false and not PX.subCooling()
            and not ((PX.subSkipT or 0) ~= 0 and (os.clock() - PX.subSkipT) < 180) then
            PX.setAction("Cho tau ngam xuong Dao Ca Tiki")
            return
        end
        local sp = PX.spawnPointFor(want) or (cq and PX.spawnPointFor(cq[2]))
        local spPos = sp and safe(function() return sp:IsA("BasePart") and sp.Position or sp:GetPivot().Position end)
        local dest = spPos or PX.areaForMob(want, cq)
        if dest then
            local wyD = F.BringMob and PX.waterSurfaceY(dest) or nil
            if wyD then dest = Vector3.new(dest.X, wyD + 20, dest.Z) end
            if not PX.Move.target then
                -- [PX-PATCH v6.3n] di qua router: xa thi dung cong, gan thi bay muot
                PX.routeTo(dest, { label = "bai " .. tostring(want), yOff = math.min(tonumber(F.Height) or 22, 35) })
            end
            PX.setAction("Toi bai: " .. tostring(want))
        end
        return
    end

    if PX.farmApproach(r, part, model, function()
        local p2 = PX.nearestMob(rng, want)
        return p2 and p2.Position or nil
    end) then return end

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
        BackgroundTransparency = 0.08,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 240, 0, 96),
        BorderSizePixel = 0,
        ZIndex = 50,
    }, sg)
    PX.introOverlay = card
    PX.corner(card, 10)
    PX.mk("UIStroke", { Color = THEME.Accent, Thickness = 1.4, Transparency = 0.2 }, card)
    local sc = PX.mk("UIScale", { Scale = 0.8 }, card)
    PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 18),
        Size = UDim2.new(1, 0, 0, 26),
        Font = Enum.Font.GothamBlack,
        Text = "PULSEX HUB",
        TextColor3 = THEME.Text,
        TextSize = 18,
        ZIndex = 51,
    }, card)
    PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 44),
        Size = UDim2.new(1, 0, 0, 16),
        Font = Enum.Font.GothamMedium,
        Text = "Blox Fruits  •  v6.3",
        TextColor3 = THEME.Accent,
        TextSize = 10,
        ZIndex = 51,
    }, card)
    local barBg = PX.mk("Frame", {
        BackgroundColor3 = THEME.Input,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 70),
        Size = UDim2.new(0, 180, 0, 5),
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
PX.setAction("PulseX v6.3")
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
    PX.toast(F.Lang == "en" and "PulseX Hub v6.3 Ready! (LeftCtrl)" or "PulseX Hub v6.3 San sang! (Ctrl Trai)", "ok")
end)
safe(function()
    print("[PulseX] v6.3 loaded OK | Parent:", sg.Parent and sg.Parent:GetFullName() or "nil")
end)
