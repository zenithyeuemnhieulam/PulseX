--[[
=====================================================================
    PulseX  v4.5   |   Blox Fruits        (17/12/2026)
    ---------------------------------------------------------------
    - Khong Rayfield / khong Drawing / khong loadstring
    - Chay: Velocity (PC), Delta, Fluxus, Arceus X, CodeX, Hydrogen
    - Bam RightShift de an/hien UI  (an UI se co nut PX de mo lai)

    v4.5 them / fix so voi 4.4:
      * HET GIAT KHI BAY & KHI DANH QUAI:
        - dung BindToRenderStep truoc Camera (khong bi lech 1 frame giua nhan vat va camera)
        - them vung dem do cao bay mac dinh (khong dao dong len xuong) + diem neo Hold muot khi danh M1
      * QUEST DAO CA TIKI (SUBMERGED ISLAND Lv 2600-2810) & HO TRO CLIENT TIENG VIET:
        - bo sung full quest Submerged Island (Reef Bandit -> Grand Devotee) + tu quet EnemySpawns cho Lv 2750-2810
        - ho tro Quest UI Tieng Viet ("Danh bai 8 ...") + DisplayName quai + tu tim vi tri NPC Quest / tau ngam
      * FIX RANDOM FRUIT (GACHA) + DEM NGUOC THOI GIAN & THONG BAO:
        - xem con bao nhieu phut nua random duoc, tu bay toi Zioles neu dung qua xa, tu bao xanh khi den gio
      * FIX DOI VO (FIGHTING STYLE) & TOOLTIP TIENG VIET:
        - nhan dien dung ToolTip Tieng Viet ("Can chien", "Kiem", "Sung", "Trai Ac Quy") va ten vo Viet hoa
        - neu server tu choi doi vo tu xa (0 / 2) -> tu bay toi dung NPC vo thuat roi doi + cam len tay

    v3.1 them so voi 3.0:
      * Tab RAID   : auto vao raid, auto danh, mua chip, start/leave
      * Tab SEA    : auto danh Sea Beast / Terrorshark, auto ne khi HP thap
      * Tab PVP    : auto danh player gan nhat, TP sau lung, reset nhan vat
      * Tab STATUS : Level / Beli / Fragment / Ping / Players realtime,
                     server hop, rejoin, copy JobID
      * Fix: quest chi nhan lai khi doi level (khong spam remote)
      * Fix: tu tat farm khi HP thap (tab Sea) de khoi chet
      * Fix: ESP chi refresh khi co bat, do lag hon

    v4.0 them so voi 3.5:
      * SONG NGU (Tieng Viet / English): nut VI/EN ngay thanh tieu de, doi ngon ngu toan bo UI tuc thi
      * HIEU UNG MO SCRIPT & THONG BAO MOI:
        - Intro PulseX 3 vong song xung kich + dong trang thai khoi dong + thanh nang luong gradient
        - Toast thong bao co tieu de PULSEX + thanh dem nguoc thoi gian duoi day
      * THEM TELEPORT DAO (Sea 3) & TAB SHOP (mua nhanh ky nang, Gacha, Roll Bone, Reset Stat, Doi Toc)

    v3.5 them so voi 3.4:
      * HIEU UNG KHOI DONG PULSEX (Intro Splash):
        - vong song xung kich (Pulse Rings) bung tu tam + logo PX neon + thanh tai gradient -> mo cua so chinh bang hieu ung zoom muot
      * UI MOI (Neon Cyber-Glass PulseX):
        - bang mau Obsidian + Electric Cyan / Neon Violet, vien cua so gradient xoay nhe lien tuc
        - cong tac gat truot (Sliding Switch) muot thay cho nut BAT/TAT cu
        - nut bam co hover + hieu ung nhan, o nhap tu phat sang vien khi focus
        - tab dang chon co thanh chi bao neon, status bar co cham nhip dap (Pulse Dot)
        - toast truot tu phai vao, nut noi PX keo tha duoc + hieu ung an/hien cua so muot

    v3.4 fix so voi 3.3:
      * LOI BAY TOC DO DEU (xa hay gan cung 1 toc do, khong bi tele nguoc):
        - bo kẹp thoi gian tween 6s (ban cu bay xa bi tang toc len >1000 studs/s -> anti-cheat keo nguoc)
        - di chuyen theo buoc deu moi frame (step = speed * min(dt, 0.05)), gioi han an toan 100-350 studs/s
        - tu bat NoClip lien tuc (RunService.Stepped) khi dang bay/farm/chest -> khong dam tuong bi day nguoc
      * FIX LUM RUONG (CHEST):
        - dung CollectionService("_ChestTagged") + ChestModels thay vi GetDescendants (het lag, het bat nham do trang tri / ruong da mo)
        - bay thang vao tam ruong (khong cong +4 Y, khong dung cach 10 studs) + cham vat ly + firetouchinterest + prompt
        - tu bo qua ruong loi / da thu (chestCooldown) de chuyen sang ruong tiep theo, khong dung im khi list[1] bi blacklist
        - fix don vi ChestDelay (mac dinh 0.4s) va hien thi dung format tren stepper
      * FIX CHI TIET KHAC:
        - tat Chest / Fruit / Boss / Raid / Sea / PvP la dung bay ngay
        - uu tien di chuyen khong de Fruit / Raid / Sea / PvP gianh nhau voi Farm / Boss / Dodge
        - nearestMob / findChests / findFruits / findBoss tu bo qua muc tieu dang bi blacklist

    v3.3 them / fix so voi 3.2:
      * FARM CO CHE DO: Quai gan nhat / Theo ten / Theo Quest / Theo Level / Mastery
      * Dung LO LUNG tren dau quai (chinh do cao) - khong bi quai dam
      * Fast Attack qua RE/RegisterAttack + RE/RegisterHit (loi -> tu ve danh thuong)
      * Bring Mob: gom quai cung ten lai 1 cho
      * Chon vu khi: Melee / Sword / Gun / Blox Fruit (truoc day cam bua tool dau tien)
      * Mastery: danh M1 toi khi quai con X% HP roi doi vu khi + xa skill ket lieu
      * Quest: bang quest Sea 3 dung ten NPC quest, tu nho vi tri NPC, het quest tu nhan lai
        (ban cu goi StartQuest bang TEN QUAI -> khong bao gio nhan duoc)
      * Doc quest dang nhan tu UI -> farm dung quai cua quest
      * Khong co quai trong tam -> tu bay toi diem spawn (workspace._WorldOrigin.EnemySpawns)
      * Auto Buso Haki that su (ban cu co bien Buso nhung khong dung)
      * Fix: WalkSpeed/JumpPower bi ep ve 20/50 lien tuc -> gio phai bat moi ap
      * Fix: Farm / Boss / Fruit / Chest gianh nhau di chuyen -> co thu tu uu tien
      * Fix: bo click VirtualUser vao toa do co dinh (bam nham UI)

    v3.2 them so voi 3.1:
      * LOI DI CHUYEN MOI: Tween + NoClip + BodyClip (het truot/xuyen map)
        - tween CFrame muot, BodyClip triet tieu luc roi, NoClip khong ket tuong
        - tu cap nhat diem den khi quai di chuyen (follow target)
      * ESP thanh he TICKER: moi module 1 interval rieng -> khong nhay, do lag
        - them ESP Boss, hien khoang cach tren dau muc tieu
      * Tab BOSS: auto tim + danh boss, loc ten boss, quet boss quanh day
      * Tab CONFIG: luu / tai cau hinh (file hoac bo nho), xoa cau hinh
      * Webhook Discord: bao khi nhat fruit / chet / len level
      * Low CPU Mode: tat shadow, fog, giam quality -> may yeu do giat
      * Sidebar thanh thanh cuon (11 tab khong bi tran)
      * Fix: STOP tra lai CanCollide + tat Low CPU sach se

    v3.0:
      * DI CHUYEN BANG BAY (BodyVelocity) thay vi di cung CFrame
        -> khong bi roi xuyen map, khong bi teleport nguoc
      * Tu bo qua muc tieu khong toi duoc (khong bi ket 1 cho)
      * Chest nhat 3 cach (Prompt -> ClickDetector -> Touch)
      * ESP khong con nhap nhay
      * Chet / respawn van chay tiep, tu equip lai tool
      * Them: bay tu do, auto skill (farm mastery), auto quest,
        auto tang stat, auto Buso Haki
=====================================================================
]]

--====================== STATE ======================
local F = {
    Lang        = "vi",       -- "vi" | "en"
    -- farm
    Farm        = false,
    Attack      = false,
    Skill       = false,
    Range       = 300,
    AttackDist  = 14,
    TargetName  = "",
    MobName     = "",
    FarmMode    = "Nearest",  -- Nearest | Name | Quest | Level | Mastery
    Weapon      = "Melee",    -- Melee | Sword | Gun | Blox Fruit
    Height      = 10,         -- do cao lo lung tren dau quai
    FastAttack  = true,
    BringMob    = true,
    BringRange  = 250,
    MasteryHP   = 30,         -- % HP quai de bat dau xa skill
    MasteryWeapon = "Blox Fruit",
    SkillKeys   = "ZXCV",
    QuestOverride = "",       -- vd: "TikiQuest3,2,Skull Slayer"
    SpeedOn     = false,
    JumpOn      = false,
    -- chest / fruit
    Chest       = false,
    ChestDelay  = 8,          -- x0.05s = 0.4s
    Fruit       = false,
    FruitRange  = 4000,
    GachaNotify = true,
    GachaReadyUnix = 0,
    -- quest / stat
    Quest       = false,
    StatAuto    = false,
    -- moving
    FlySpeed    = 220,        -- mac dinh 220 (100..300) an toan tuyet doi, khong bi keo nguoc
    FlyHeight   = 120,        -- do cao bay mac dinh (40..350): luon len cao roi moi bay ngang
    TPMode      = "fly",      -- "fly" | "instant"
    Fly         = false,      -- bay tu do
    -- esp
    ESPPlayer   = false,
    ESPMob      = false,
    ESPChest    = false,
    ESPFruit    = false,
    ESPBoss     = false,
    ESPDist     = false,
    -- misc
    Speed       = 20,
    Jump        = 50,
    NoClip      = false,
    AntiAFK     = true,
    Fullbright  = false,
    Buso        = false,
    -- raid
    RaidAuto    = false,
    RaidKill    = false,
    RaidType    = "Normal",     -- "Normal" | "Advanced"
    -- sea event
    SeaKill     = false,
    SeaDodge    = false,
    SeaHP       = 30,           -- % HP de ne
    SeaRange    = 600,
    -- pvp
    PvPAuto     = false,
    PvPRange    = 200,
    PvPBehind   = false,
    -- status
    HopDelay    = 3,
    -- boss
    BossAuto    = false,
    BossRange   = 4000,
    BossName    = "",
    -- webhook / config / perf
    HookURL     = "",
    HookFruit   = true,
    HookDeath   = true,
    HookLevel   = true,
    LowCPU      = false,
    -- system
    Action      = "San sang",
    Stop        = false,
}

--====================== SERVICES ======================
local Players    = game:GetService("Players")
local UIS        = game:GetService("UserInputService")
local RS         = game:GetService("RunService")
local TS         = game:GetService("TweenService")
local Lighting   = game:GetService("Lighting")
local VU         = game:GetService("VirtualUser")
local TP         = game:GetService("TeleportService")
local VIM        = game:GetService("VirtualInputManager")
local RServ      = game:GetService("ReplicatedStorage")
local CollS      = game:GetService("CollectionService")

local plr = Players.LocalPlayer

local function safe(fn, ...)
    local ok, res = pcall(fn, ...)
    if ok then return res end
    return nil
end

--====================== GUI ROOT ======================
local function guiParent()
    local p
    p = safe(function() return gethui() end)
    if p then return p end
    p = safe(function() return game:GetService("CoreGui") end)
    if p then return p end
    p = safe(function() return plr:FindFirstChildOfClass("PlayerGui") end)
    if p then return p end
    return safe(function() return plr:WaitForChild("PlayerGui", 10) end)
end

if getgenv and getgenv().PulseX_Gui then
    safe(function() getgenv().PulseX_Gui:Destroy() end)
end
safe(function() RS:UnbindFromRenderStep("PulseX_Move") end)

local sg = Instance.new("ScreenGui")
sg.Name = "PulseX_" .. tostring(math.random(100000, 999999))
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.DisplayOrder = 999999
sg.Enabled = true
safe(function() sg.Parent = guiParent() end)
if not sg.Parent then
    safe(function() sg.Parent = plr:WaitForChild("PlayerGui", 10) end)
end
if getgenv then getgenv().PulseX_Gui = sg end

--====================== COLORS (PulseX Neon) ======================
local BG      = Color3.fromRGB(11, 13, 20)
local BG2     = Color3.fromRGB(18, 22, 34)
local BG3     = Color3.fromRGB(28, 34, 52)
local HOVER   = Color3.fromRGB(36, 44, 68)
local BORDER  = Color3.fromRGB(45, 54, 82)
local ACCENT  = Color3.fromRGB(0, 240, 255)
local ACCENT2 = Color3.fromRGB(145, 95, 255)
local TXT     = Color3.fromRGB(240, 244, 255)
local MUTED   = Color3.fromRGB(138, 148, 178)
local OFF     = Color3.fromRGB(46, 52, 74)
local RED     = Color3.fromRGB(235, 72, 96)

--====================== BILINGUAL (VI / EN) ======================
local EN_MAP = {
    -- Tabs
    ["FARM"] = "FARM", ["CHEST"] = "CHEST", ["BAY / TP"] = "TELEPORT",
    ["ESP"] = "ESP", ["MISC"] = "MISC", ["RAID"] = "RAID",
    ["SEA EVENT"] = "SEA EVENT", ["PVP"] = "PVP", ["STATUS"] = "STATUS",
    ["BOSS"] = "BOSS", ["SHOP"] = "SHOP", ["CONFIG"] = "SETTINGS",
    -- Headers
    ["AUTO FARM"] = "AUTO FARM", ["CAI DAT FARM"] = "FARM SETTINGS",
    ["MASTERY"] = "MASTERY FARM", ["QUEST"] = "QUEST SYSTEM", ["KHAC"] = "OTHER",
    ["DEVIL FRUIT"] = "DEVIL FRUIT", ["BAY TOI"] = "FLY TO",
    ["TELEPORT DAO (SEA 3)"] = "ISLAND TELEPORT (SEA 3)",
    ["CAI DAT BAY"] = "FLIGHT SETTINGS", ["HIGHLIGHT"] = "ESP OVERLAY",
    ["NHAN VAT"] = "CHARACTER & VISUAL", ["SERVER"] = "SERVER",
    ["TAT SCRIPT"] = "TERMINATE", ["AUTO RAID"] = "AUTO RAID",
    ["THAO TAC"] = "ACTIONS", ["SEA BEAST"] = "SEA EVENTS",
    ["AN TOAN"] = "SAFETY", ["AUTO PVP"] = "AUTO PVP",
    ["HANH DONG"] = "ACTIONS", ["THONG TIN"] = "ACCOUNT STATUS",
    ["AUTO BOSS"] = "AUTO BOSS", ["LUU / TAI CAU HINH"] = "LANGUAGE & CONFIG",
    ["WEBHOOK DISCORD"] = "DISCORD WEBHOOK",
    ["KY NANG & TIEN ICH"] = "ABILITIES & UTILITIES",
    ["VO THUAT (FIGHTING STYLE)"] = "FIGHTING STYLES",
    -- Toggles & Buttons
    ["Auto Farm"] = "Auto Farm",
    ["Fast Attack (RegisterHit)"] = "Fast Attack (RegisterHit)",
    ["Bring Mob (gom quai)"] = "Bring Mob (Group Mobs)",
    ["Auto Skill khi danh"] = "Auto Skill while Farming",
    ["Auto Attack (danh tai cho)"] = "Auto Attack (Stationary)",
    ["Auto Buso Haki"] = "Auto Buso Haki",
    ["Auto tang stat"] = "Auto Add Stats",
    ["Tu nhan quest (Quest / Level)"] = "Auto Accept Quest (Quest / Level)",
    ["Nhan quest ngay (dung gan NPC)"] = "Accept Quest Now (near NPC)",
    ["Ghi vi tri NPC quest = vi tri dang dung"] = "Save Current Pos as Quest NPC",
    ["Toi quai gan nhat"] = "Fly to Nearest Mob",
    ["Auto nhat chest"] = "Auto Collect Chests",
    ["Toi chest gan nhat"] = "Fly to Nearest Chest",
    ["Dem so chest"] = "Count Available Chests",
    ["Auto nhat Devil Fruit"] = "Auto Collect Devil Fruits",
    ["Toi fruit gan nhat"] = "Fly to Nearest Fruit",
    ["Toi player gan nhat"] = "Fly to Nearest Player",
    ["Ve Spawn"] = "Fly to Spawn",
    ["Bay tu do (WASD + Space/Ctrl)"] = "Free Fly (WASD + Space/Ctrl)",
    ["Dung bay / dung di chuyen"] = "Stop Moving Immediately",
    ["ESP Player (xanh duong)"] = "Player ESP (Blue)",
    ["ESP Quai (do)"] = "Mob ESP (Red)",
    ["ESP Chest (vang)"] = "Chest ESP (Gold)",
    ["ESP Fruit (xanh la)"] = "Devil Fruit ESP (Green)",
    ["ESP Boss (tim)"] = "Boss ESP (Purple)",
    ["Hien khoang cach tren dau"] = "Show Name & Distance",
    ["Xoa het ESP"] = "Clear All ESP",
    ["Ap WalkSpeed tuy chinh"] = "Enable Custom WalkSpeed",
    ["Ap JumpPower tuy chinh"] = "Enable Custom JumpPower",
    ["NoClip (xuyen tuong)"] = "NoClip (Walk Through Walls)",
    ["Anti AFK"] = "Anti-AFK",
    ["Fullbright (sang map)"] = "Fullbright",
    ["Low CPU (may yeu, do giat)"] = "Low CPU Mode (FPS Boost)",
    ["Bat / tat Buso Haki"] = "Toggle Buso Haki",
    ["Rejoin server"] = "Rejoin Server",
    ["Copy JobID"] = "Copy JobID",
    ["STOP PulseX"] = "STOP & CLOSE PulseX",
    ["Auto vao raid (tu start)"] = "Auto Start Raid",
    ["Auto danh quai trong raid"] = "Auto Kill Raid Mobs",
    ["Mua chip raid"] = "Buy Raid Chip",
    ["Start Raid"] = "Start Raid",
    ["Leave Raid"] = "Leave Raid",
    ["Kiem tra dang trong raid"] = "Check Raid Status",
    ["Liet ke raid co san"] = "List Available Raids",
    ["Auto danh Sea Beast"] = "Auto Kill Sea Beast",
    ["Toi Sea Beast gan nhat"] = "Fly to Nearest Sea Beast",
    ["Quet Sea Beast quanh day"] = "Scan Nearby Sea Beasts",
    ["Auto ne khi HP thap"] = "Auto Dodge on Low HP",
    ["Auto danh player gan nhat"] = "Auto Attack Nearest Player",
    ["TP sau lung truoc khi danh"] = "Stay Behind Target",
    ["TP sau lung player gan nhat"] = "TP Behind Nearest Player",
    ["Reset nhan vat"] = "Reset Character",
    ["Server hop (doi server)"] = "Server Hop",
    ["Rejoin server hien tai"] = "Rejoin Current Server",
    ["Auto tim + danh boss"] = "Auto Find & Kill Boss",
    ["Toi boss gan nhat"] = "Fly to Nearest Boss",
    ["Quet boss quanh day"] = "Scan Nearby Bosses",
    ["Luu cau hinh hien tai"] = "Save Current Config",
    ["Tai cau hinh da luu"] = "Load Saved Config",
    ["Xoa cau hinh da luu"] = "Delete Saved Config",
    ["Bao khi nhat duoc Devil Fruit"] = "Notify on Devil Fruit Pickup",
    ["Bao khi nhan vat chet"] = "Notify on Character Death",
    ["Bao khi len level"] = "Notify on Level Up",
    ["Gui thu webhook"] = "Send Test Webhook",
    ["Random Fruit (Blox Fruit Gacha)"] = "Random Fruit (Blox Fruit Gacha)",
    ["Xem thoi gian Random Fruit"] = "Check Gacha Cooldown",
    ["Bao khi den gio Random Fruit"] = "Notify When Gacha Ready",
    ["Submerged Island (Dao Ca Tiki)"] = "Submerged Island (Tiki Underwater)",
    ["Doi Xuong (Roll Bone)"] = "Roll Bones (Random Surprise)",
    ["Mua Geppo (Nhay tren khong)"] = "Buy Air Jump (Geppo)",
    ["Mua Buso Haki (Vu trang)"] = "Buy Aura (Buso Haki)",
    ["Mua Soru (Toc bien)"] = "Buy Flash Step (Soru)",
    ["Mua Ken Haki (Quan sat)"] = "Buy Instinct (Ken Haki)",
    ["Reset Stat (2500 Fragments)"] = "Stat Refund (2500 Fragments)",
    ["Doi Toc (3000 Fragments)"] = "Race Reroll (3000 Fragments)",
    -- Steppers & TextBoxes
    ["Khoang cach tim quai"] = "Mob Search Range",
    ["Do cao tren dau quai"] = "Hover Height Above Mob",
    ["Ban kinh gom quai"] = "Bring Mob Radius",
    ["Khoang cach danh (raid/sea/boss)"] = "Attack Distance (Raid/Sea/Boss)",
    ["Xa skill khi quai con (% HP)"] = "Use Skills Below (% HP)",
    ["Delay moi chest (giay)"] = "Delay Per Chest",
    ["Ban kinh tim fruit"] = "Fruit Search Range",
    ["Toc do bay (an toan)"] = "Flight Speed (Safe)",
    ["Do cao bay mac dinh"] = "Default Flight Altitude",
    ["NPC VO THUAT (SEA 3)"] = "FIGHTING STYLE NPCS (SEA 3)",
    ["Ban kinh tim"] = "Search Range",
    ["HP % de ne"] = "Dodge HP (%)",
    ["Ban kinh"] = "PvP Range",
    ["Ban kinh tim boss"] = "Boss Search Range",
    ["Loc ten quai (de trong = moi quai)"] = "Filter mob name (empty = all)",
    ["Phim skill (vd: ZXCV, ZX, ZXCVF)"] = "Skill keys (e.g. ZXCV, ZXCVF)",
    ["Quest tuy chinh: TenQuest,So,TenQuai"] = "Custom Quest: QuestName,Num,MobName",
    ["Ten boss (cach nhau dau phay, de trong = mac dinh)"] = "Boss names (comma-separated, empty = default)",
    ["Dan URL webhook Discord vao day"] = "Paste Discord Webhook URL here",
    -- Cycle labels / values
    ["Che do"] = "Farm Mode",
    ["Vu khi danh"] = "Main Weapon",
    ["Vu khi ket lieu"] = "Finisher Weapon",
    ["Quai gan nhat"] = "Nearest Mob",
    ["Theo ten quai"] = "By Mob Name",
    ["Theo Quest"] = "Active Quest",
    ["Theo Level"] = "Auto Level",
    ["Farm Mastery"] = "Mastery Farm",
    ["San sang"] = "Ready",
}

local function tr(s)
    if F.Lang == "en" then
        return EN_MAP[s] or s
    end
    return s
end

local langHooks = {}
local function bindLang(fn)
    langHooks[#langHooks + 1] = fn
    safe(fn)
end
local function refreshLang()
    for _, fn in ipairs(langHooks) do safe(fn) end
end

--====================== UI HELPERS ======================
local function mk(class, props, parent)
    local o = Instance.new(class)
    if props then
        for k, v in pairs(props) do o[k] = v end
    end
    if parent then o.Parent = parent end
    return o
end

local function corner(obj, r)
    mk("UICorner", { CornerRadius = UDim.new(0, r or 6) }, obj)
end

local function pulseGrad(parent, rot)
    return mk("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ACCENT),
            ColorSequenceKeypoint.new(0.5, ACCENT2),
            ColorSequenceKeypoint.new(1, ACCENT),
        }),
        Rotation = rot or 45,
    }, parent)
end

local function tw(obj, dur, props, style, dir)
    local t = TS:Create(
        obj,
        TweenInfo.new(dur or 0.2, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out),
        props
    )
    t:Play()
    return t
end

--====================== WINDOW ======================
local Main = mk("Frame", {
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 540, 0, 360),
    ClipsDescendants = true,
    Visible = false,
}, sg)
corner(Main, 12)
local MainStroke = mk("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.6, Transparency = 0.2 }, Main)
local MainGrad = pulseGrad(MainStroke, 0)

-- nen glow nhe o goc tren cua so
local BgGlow = mk("Frame", {
    BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 0.94,
    Size = UDim2.new(1, 0, 0, 120),
    BorderSizePixel = 0,
    ZIndex = 0,
}, Main)
mk("UIGradient", {
    Color = ColorSequence.new(ACCENT, ACCENT2),
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(1, 1),
    }),
    Rotation = 90,
}, BgGlow)

local baseScale = 1
local scr = mk("UIScale", { Scale = 1 }, Main)
local function fit()
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    baseScale = math.clamp(math.min(vp.X / 580, vp.Y / 400), 0.55, 1)
    if Main.Visible then scr.Scale = baseScale end
end
fit()
safe(function()
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit)
end)

-- Title bar
local Top = mk("Frame", {
    BackgroundColor3 = BG2,
    Size = UDim2.new(1, 0, 0, 40),
    BorderSizePixel = 0,
}, Main)
corner(Top, 12)
mk("Frame", {
    BackgroundColor3 = BG2,
    Position = UDim2.new(0, 0, 0, 26),
    Size = UDim2.new(1, 0, 0, 14),
    BorderSizePixel = 0,
}, Top)

-- duong vien neon phat sang duoi title bar
local TopLine = mk("Frame", {
    BackgroundColor3 = Color3.new(1, 1, 1),
    Position = UDim2.new(0, 0, 1, -1),
    Size = UDim2.new(1, 0, 0, 1),
    BorderSizePixel = 0,
}, Top)
pulseGrad(TopLine, 0)

-- Logo badge PX
local LogoBadge = mk("Frame", {
    BackgroundColor3 = Color3.new(1, 1, 1),
    Position = UDim2.new(0, 10, 0.5, -12),
    Size = UDim2.new(0, 24, 0, 24),
    BorderSizePixel = 0,
}, Top)
corner(LogoBadge, 7)
pulseGrad(LogoBadge, 45)
mk("TextLabel", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 1, 0),
    Font = Enum.Font.GothamBlack,
    Text = "PX",
    TextColor3 = Color3.fromRGB(10, 12, 20),
    TextSize = 11,
}, LogoBadge)

local TitleLbl = mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 42, 0, 0),
    Size = UDim2.new(0, 90, 1, 0),
    Font = Enum.Font.GothamBlack,
    Text = "PULSEX",
    TextColor3 = TXT,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
}, Top)

local VerPill = mk("TextLabel", {
    BackgroundColor3 = BG3,
    Position = UDim2.new(0, 114, 0.5, -9),
    Size = UDim2.new(0, 38, 0, 18),
    Font = Enum.Font.GothamBold,
    Text = "v4.5",
    TextColor3 = ACCENT,
    TextSize = 10,
}, Top)
corner(VerPill, 9)
mk("UIStroke", { Color = ACCENT, Thickness = 1, Transparency = 0.65 }, VerPill)

-- Nut chuyen ngon ngu nhanh VI / EN ngay thanh tieu de
local LangPill = mk("TextButton", {
    BackgroundColor3 = BG3,
    Position = UDim2.new(1, -120, 0.5, -12),
    Size = UDim2.new(0, 44, 0, 24),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBlack,
    Text = "VI",
    TextColor3 = ACCENT,
    TextSize = 10,
    AutoButtonColor = false,
}, Top)
corner(LangPill, 6)
mk("UIStroke", { Color = ACCENT2, Thickness = 1, Transparency = 0.45 }, LangPill)
LangPill.MouseEnter:Connect(function() tw(LangPill, 0.12, { BackgroundColor3 = HOVER }) end)
LangPill.MouseLeave:Connect(function() tw(LangPill, 0.12, { BackgroundColor3 = BG3 }) end)

local HideBtn = mk("TextButton", {
    BackgroundColor3 = BG3,
    Position = UDim2.new(1, -68, 0.5, -12),
    Size = UDim2.new(0, 26, 0, 24),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "—",
    TextColor3 = MUTED,
    TextSize = 13,
    AutoButtonColor = false,
}, Top)
corner(HideBtn, 6)
HideBtn.MouseEnter:Connect(function() tw(HideBtn, 0.14, { BackgroundColor3 = HOVER, TextColor3 = TXT }) end)
HideBtn.MouseLeave:Connect(function() tw(HideBtn, 0.14, { BackgroundColor3 = BG3, TextColor3 = MUTED }) end)

local CloseBtn = mk("TextButton", {
    BackgroundColor3 = BG3,
    Position = UDim2.new(1, -36, 0.5, -12),
    Size = UDim2.new(0, 26, 0, 24),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "×",
    TextColor3 = RED,
    TextSize = 16,
    AutoButtonColor = false,
}, Top)
corner(CloseBtn, 6)
CloseBtn.MouseEnter:Connect(function() tw(CloseBtn, 0.14, { BackgroundColor3 = RED, TextColor3 = Color3.new(1, 1, 1) }) end)
CloseBtn.MouseLeave:Connect(function() tw(CloseBtn, 0.14, { BackgroundColor3 = BG3, TextColor3 = RED }) end)

-- Drag
local dragging, dragStart, startPos = false, nil, nil
Top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

-- Status bar (day cua so + cham nhip dap Pulse Dot)
local StatusBar = mk("Frame", {
    BackgroundColor3 = BG2,
    Position = UDim2.new(0, 0, 1, -24),
    Size = UDim2.new(1, 0, 0, 24),
    BorderSizePixel = 0,
}, Main)
mk("Frame", {
    BackgroundColor3 = BORDER,
    BackgroundTransparency = 0.5,
    Size = UDim2.new(1, 0, 0, 1),
    BorderSizePixel = 0,
}, StatusBar)

local PulseDot = mk("Frame", {
    BackgroundColor3 = ACCENT,
    Position = UDim2.new(0, 10, 0.5, -3),
    Size = UDim2.new(0, 6, 0, 6),
    BorderSizePixel = 0,
}, StatusBar)
corner(PulseDot, 3)

local StatusLbl = mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 22, 0, 0),
    Size = UDim2.new(1, -30, 1, 0),
    Font = Enum.Font.GothamMedium,
    Text = "San sang",
    TextColor3 = MUTED,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, StatusBar)

local function setAction(s)
    F.Action = s
    safe(function() StatusLbl.Text = s end)
end

--====================== TOAST ======================
local ToastBox = mk("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -255, 0, 14),
    Size = UDim2.new(0, 242, 0, 260),
    ClipsDescendants = false,
}, sg)
mk("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, ToastBox)

local function toast(msg, kind)
    local accentCol = (kind == "err" and RED) or (kind == "ok" and Color3.fromRGB(52, 232, 158)) or ACCENT
    local holder = mk("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 42),
        LayoutOrder = -math.floor(os.clock() * 100),
    }, ToastBox)
    local card = mk("Frame", {
        BackgroundColor3 = BG2,
        Position = UDim2.new(1, 34, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        BackgroundTransparency = 0.05,
        ClipsDescendants = true,
    }, holder)
    corner(card, 9)
    local st = mk("UIStroke", { Color = accentCol, Thickness = 1.1, Transparency = 0.35 }, card)
    local bar = mk("Frame", {
        BackgroundColor3 = accentCol,
        Size = UDim2.new(0, 3, 1, 0),
        BorderSizePixel = 0,
    }, card)
    if not kind then pulseGrad(bar, 90) end
    mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 4),
        Size = UDim2.new(1, -18, 0, 12),
        Font = Enum.Font.GothamBlack,
        Text = "PULSEX",
        TextColor3 = accentCol,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    local lbl = mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 17),
        Size = UDim2.new(1, -18, 0, 18),
        Font = Enum.Font.GothamMedium,
        Text = tostring(msg),
        TextColor3 = TXT,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, card)
    local prog = mk("Frame", {
        BackgroundColor3 = accentCol,
        BackgroundTransparency = 0.25,
        Position = UDim2.new(0, 0, 1, -2),
        Size = UDim2.new(1, 0, 0, 2),
        BorderSizePixel = 0,
    }, card)
    tw(card, 0.28, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Quint)
    tw(prog, 2.5, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)
    task.delay(2.5, function()
        safe(function()
            tw(card, 0.24, { Position = UDim2.new(1, 34, 0, 0), BackgroundTransparency = 1 })
            tw(lbl, 0.2, { TextTransparency = 1 })
            tw(st, 0.2, { Transparency = 1 })
            task.wait(0.26)
            holder:Destroy()
        end)
    end)
end

local function switchLanguage()
    F.Lang = (F.Lang == "vi") and "en" or "vi"
    refreshLang()
    toast(F.Lang == "en" and "Language: English" or "Ngon ngu: Tieng Viet", "ok")
end
LangPill.MouseButton1Click:Connect(switchLanguage)
bindLang(function() LangPill.Text = F.Lang:upper() end)

--====================== TABS ======================
local Sidebar = mk("ScrollingFrame", {
    BackgroundColor3 = BG2,
    Position = UDim2.new(0, 0, 0, 40),
    Size = UDim2.new(0, 114, 1, -64),
    BorderSizePixel = 0,
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = ACCENT,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
}, Main)
mk("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, Sidebar)
mk("UIPadding", {
    PaddingTop = UDim.new(0, 8),
    PaddingBottom = UDim.new(0, 8),
    PaddingLeft = UDim.new(0, 8),
    PaddingRight = UDim.new(0, 8),
}, Sidebar)

-- duong chia doc giua sidebar va noi dung
mk("Frame", {
    BackgroundColor3 = BORDER,
    BackgroundTransparency = 0.5,
    Position = UDim2.new(0, 114, 0, 40),
    Size = UDim2.new(0, 1, 1, -64),
    BorderSizePixel = 0,
}, Main)

local Content = mk("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 122, 0, 48),
    Size = UDim2.new(1, -130, 1, -78),
}, Main)

local pages, tabBtns, tabBars = {}, {}, {}
local activeTab = nil

local function showPage(name)
    activeTab = name
    for n, p in pairs(pages) do p.Visible = (n == name) end
    for n, b in pairs(tabBtns) do
        local bar = tabBars[n]
        if n == name then
            tw(b, 0.16, { BackgroundColor3 = HOVER, TextColor3 = ACCENT })
            if bar then tw(bar, 0.18, { BackgroundTransparency = 0, Size = UDim2.new(0, 3, 0, 16) }) end
        else
            tw(b, 0.16, { BackgroundColor3 = BG, TextColor3 = MUTED })
            if bar then tw(bar, 0.16, { BackgroundTransparency = 1, Size = UDim2.new(0, 3, 0, 4) }) end
        end
    end
end

local function newTab(name, label, order)
    local b = mk("TextButton", {
        BackgroundColor3 = BG,
        Size = UDim2.new(1, 0, 0, 28),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        Text = "  " .. tr(label),
        TextColor3 = MUTED,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = order,
        AutoButtonColor = false,
    }, Sidebar)
    corner(b, 7)
    bindLang(function() b.Text = "  " .. tr(label) end)
    local bar = mk("Frame", {
        BackgroundColor3 = ACCENT,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 3, 0.5, 0),
        Size = UDim2.new(0, 3, 0, 4),
        BorderSizePixel = 0,
    }, b)
    corner(bar, 2)
    tabBtns[name] = b
    tabBars[name] = bar
    b.MouseEnter:Connect(function()
        if activeTab ~= name then tw(b, 0.12, { BackgroundColor3 = BG3, TextColor3 = TXT }) end
    end)
    b.MouseLeave:Connect(function()
        if activeTab ~= name then tw(b, 0.12, { BackgroundColor3 = BG, TextColor3 = MUTED }) end
    end)
    b.MouseButton1Click:Connect(function() showPage(name) end)

    local pg = mk("ScrollingFrame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = ACCENT,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
    }, Content)
    mk("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, pg)
    mk("UIPadding", { PaddingBottom = UDim.new(0, 8), PaddingRight = UDim.new(0, 4) }, pg)
    pages[name] = pg
    return pg
end

--====================== WIDGETS ======================
local function header(parent, text, order)
    local row = mk("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -4, 0, 20),
        LayoutOrder = order or 1,
    }, parent)
    local bar = mk("Frame", {
        BackgroundColor3 = Color3.new(1, 1, 1),
        Position = UDim2.new(0, 2, 0.5, -5),
        Size = UDim2.new(0, 3, 0, 10),
        BorderSizePixel = 0,
    }, row)
    corner(bar, 2)
    pulseGrad(bar, 90)
    local lbl = mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -12, 1, 0),
        Font = Enum.Font.GothamBlack,
        Text = tr(text),
        TextColor3 = ACCENT2,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    bindLang(function() lbl.Text = tr(text) end)
end

local function note(parent, text, order)
    mk("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -4, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Font = Enum.Font.Gotham,
        Text = text,
        TextColor3 = MUTED,
        TextSize = 9,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = order or 1,
    }, parent)
end

local uiSync = {}

local function toggle(parent, label, key, cb, order)
    local row = mk("TextButton", {
        BackgroundColor3 = BG2,
        Size = UDim2.new(1, -4, 0, 32),
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = order or 1,
    }, parent)
    corner(row, 8)
    local st = mk("UIStroke", { Color = BORDER, Thickness = 1, Transparency = 0.55 }, row)

    local lbl = mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 11, 0, 0),
        Size = UDim2.new(1, -64, 1, 0),
        Font = Enum.Font.GothamMedium,
        Text = tr(label),
        TextColor3 = TXT,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    bindLang(function() lbl.Text = tr(label) end)

    -- Cong tac gat truot (Sliding Pill Switch)
    local track = mk("Frame", {
        BackgroundColor3 = OFF,
        Position = UDim2.new(1, -48, 0.5, -10),
        Size = UDim2.new(0, 38, 0, 20),
        BorderSizePixel = 0,
    }, row)
    corner(track, 10)

    local knob = mk("Frame", {
        BackgroundColor3 = Color3.new(1, 1, 1),
        Position = UDim2.new(0, 3, 0.5, -7),
        Size = UDim2.new(0, 14, 0, 14),
        BorderSizePixel = 0,
    }, track)
    corner(knob, 7)

    local function paint(anim)
        local on = F[key] == true
        local tCol = on and ACCENT or OFF
        local kPos = on and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
        local sCol = on and ACCENT or BORDER
        local sTr  = on and 0.45 or 0.55
        if anim then
            tw(track, 0.18, { BackgroundColor3 = tCol })
            tw(knob, 0.18, { Position = kPos }, Enum.EasingStyle.Back)
            tw(st, 0.18, { Color = sCol, Transparency = sTr })
        else
            track.BackgroundColor3 = tCol
            knob.Position = kPos
            st.Color = sCol
            st.Transparency = sTr
        end
    end
    paint(false)

    uiSync["t_" .. key] = function() paint(false) end

    row.MouseEnter:Connect(function() tw(row, 0.12, { BackgroundColor3 = BG3 }) end)
    row.MouseLeave:Connect(function() tw(row, 0.12, { BackgroundColor3 = BG2 }) end)
    row.MouseButton1Click:Connect(function()
        F[key] = not F[key]
        paint(true)
        if cb then safe(cb, F[key]) end
        local stTxt = F[key] and (F.Lang == "en" and "ON" or "BAT") or (F.Lang == "en" and "OFF" or "TAT")
        toast(tr(label) .. ": " .. stTxt, F[key] and "ok" or nil)
    end)
    return row
end

local function button(parent, label, cb, order, color)
    local baseCol = color or BG3
    local b = mk("TextButton", {
        BackgroundColor3 = baseCol,
        Size = UDim2.new(1, -4, 0, 32),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        Text = tr(label),
        TextColor3 = TXT,
        TextSize = 11,
        AutoButtonColor = false,
        LayoutOrder = order or 1,
    }, parent)
    corner(b, 8)
    bindLang(function()
        if EN_MAP[label] then b.Text = tr(label) end
    end)
    local st = mk("UIStroke", { Color = color and color or BORDER, Thickness = 1, Transparency = 0.45 }, b)
    b.MouseEnter:Connect(function()
        if not color then tw(b, 0.12, { BackgroundColor3 = HOVER }) end
        tw(st, 0.12, { Color = color or ACCENT, Transparency = 0.25 })
    end)
    b.MouseLeave:Connect(function()
        tw(b, 0.12, { BackgroundColor3 = baseCol })
        tw(st, 0.12, { Color = color or BORDER, Transparency = 0.45 })
    end)
    b.MouseButton1Click:Connect(function() safe(cb) end)
    return b
end

local function stepper(parent, label, key, step, minv, maxv, order, setter, fmt)
    local row = mk("Frame", {
        BackgroundColor3 = BG2,
        Size = UDim2.new(1, -4, 0, 32),
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
    }, parent)
    corner(row, 8)
    mk("UIStroke", { Color = BORDER, Thickness = 1, Transparency = 0.55 }, row)
    local lbl = mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 11, 0, 0),
        Size = UDim2.new(1, -120, 1, 0),
        Font = Enum.Font.GothamMedium,
        Text = tr(label),
        TextColor3 = TXT,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    bindLang(function() lbl.Text = tr(label) end)
    local val = mk("TextLabel", {
        BackgroundColor3 = BG,
        Position = UDim2.new(1, -108, 0.5, -10),
        Size = UDim2.new(0, 46, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = fmt and fmt(F[key]) or tostring(F[key]),
        TextColor3 = ACCENT,
        TextSize = 10,
    }, row)
    corner(val, 6)
    local minus = mk("TextButton", {
        BackgroundColor3 = BG3,
        Position = UDim2.new(1, -56, 0.5, -10),
        Size = UDim2.new(0, 22, 0, 20),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        Text = "-",
        TextColor3 = TXT,
        TextSize = 13,
        AutoButtonColor = false,
    }, row)
    corner(minus, 6)
    local plus = mk("TextButton", {
        BackgroundColor3 = BG3,
        Position = UDim2.new(1, -30, 0.5, -10),
        Size = UDim2.new(0, 22, 0, 20),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        Text = "+",
        TextColor3 = TXT,
        TextSize = 13,
        AutoButtonColor = false,
    }, row)
    corner(plus, 6)

    for _, btn in ipairs({ minus, plus }) do
        btn.MouseEnter:Connect(function() tw(btn, 0.1, { BackgroundColor3 = ACCENT, TextColor3 = BG }) end)
        btn.MouseLeave:Connect(function() tw(btn, 0.1, { BackgroundColor3 = BG3, TextColor3 = TXT }) end)
    end

    local function apply()
        F[key] = math.clamp(F[key], minv, maxv)
        val.Text = fmt and fmt(F[key]) or tostring(F[key])
        if setter then safe(setter, F[key]) end
    end
    uiSync["s_" .. key] = function()
        val.Text = fmt and fmt(F[key]) or tostring(F[key])
    end
    minus.MouseButton1Click:Connect(function() F[key] = F[key] - step; apply() end)
    plus.MouseButton1Click:Connect(function() F[key] = F[key] + step; apply() end)
end

local function textbox(parent, placeholder, key, order, cb)
    local box = mk("TextBox", {
        BackgroundColor3 = BG2,
        Size = UDim2.new(1, -4, 0, 32),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamMedium,
        PlaceholderText = tr(placeholder),
        Text = F[key] or "",
        TextColor3 = TXT,
        PlaceholderColor3 = MUTED,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        LayoutOrder = order or 1,
    }, parent)
    corner(box, 8)
    bindLang(function() box.PlaceholderText = tr(placeholder) end)
    local st = mk("UIStroke", { Color = BORDER, Thickness = 1, Transparency = 0.55 }, box)
    mk("UIPadding", { PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 8) }, box)
    box.Focused:Connect(function() tw(st, 0.15, { Color = ACCENT, Transparency = 0.15 }) end)
    uiSync["b_" .. key] = function()
        box.Text = F[key] or ""
    end
    box.FocusLost:Connect(function()
        tw(st, 0.15, { Color = BORDER, Transparency = 0.55 })
        F[key] = box.Text
        if cb then safe(cb, box.Text) end
    end)
    return box
end

local function syncAll()
    for _, fn in pairs(uiSync) do safe(fn) end
end

--====================== GAME HELPERS ======================
local function char() return plr.Character end
local function hrp()
    local c = char()
    return c and c:FindFirstChild("HumanoidRootPart") or nil
end
local function hum()
    local c = char()
    return c and c:FindFirstChildOfClass("Humanoid") or nil
end

-- tim tool theo loai (ho tro ca ToolTip tieng Anh & tieng Viet + ten vo thuat thuc te)
local MELEE_NAMES = {
    "combat", "dark step", "black leg", "cuoc hac am", "electric", "electro", "dien",
    "water kung fu", "fishman karate", "karate nguoi ca", "dragon breath", "dragon claw",
    "hoi tho rong", "superhuman", "sieu nhan", "death step", "tu cuoc", "sharkman karate",
    "karate ca map", "electric claw", "dien trao", "dragon talon", "hoa long quyen",
    "vuot rong", "godhuman", "than quyen", "sanguine art", "huyet thuat",
    "waterkungfu", "sharkmankarate", "dragonclaw", "dragontalon", "electricclaw",
    "sanguineart", "deathstep", "blackleg", "dragonbreath",
}

local function toolSignature(t)
    if not t then return "" end
    local wn = safe(function() return t:GetAttribute("WeaponName") end)
    return string.lower(tostring(t.Name) .. "|" .. tostring(wn or ""))
end

local function isMeleeTool(t)
    if not t or not t:IsA("Tool") then return false end
    local tip = tostring(t.ToolTip or "")
    if tip == "Melee" or tip == "Cận chiến" or string.lower(tip):find("melee", 1, true) then
        return true
    end
    local sig = toolSignature(t)
    for _, k in ipairs(MELEE_NAMES) do
        if sig:find(k, 1, true) then return true end
    end
    return false
end

local function isToolKind(t, kind)
    if not t or not t:IsA("Tool") then return false end
    local tip = tostring(t.ToolTip or "")
    if kind == "Melee" then
        return isMeleeTool(t)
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

local function findTool(kind)
    local c = char()
    local bp = plr:FindFirstChild("Backpack")
    for _, src in ipairs({ c, bp }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if isToolKind(t, kind) then return t end
            end
        end
    end
    return nil
end

local function findToolByNames(names)
    local c = char()
    local bp = plr:FindFirstChild("Backpack")
    for _, src in ipairs({ c, bp }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if t:IsA("Tool") then
                    local sig = toolSignature(t)
                    for _, want in ipairs(names) do
                        if sig:find(string.lower(want), 1, true) then return t end
                    end
                end
            end
        end
    end
    return nil
end

local function equipTool(kind)
    kind = kind or F.Weapon
    local c = char()
    if not c then return nil end
    local h = c:FindFirstChildOfClass("Humanoid")
    if not h then return nil end
    local cur = c:FindFirstChildOfClass("Tool")
    if cur and isToolKind(cur, kind) then return cur end
    local t = findTool(kind)
    if t then
        safe(function() h:EquipTool(t) end)
        return t
    end
    -- khong co loai do -> cam tam tool bat ky
    if not cur then
        local bp = plr:FindFirstChild("Backpack")
        local any = bp and bp:FindFirstChildOfClass("Tool")
        if any then safe(function() h:EquipTool(any) end) end
        return any
    end
    return cur
end

local function findNPCPos(names, fallbackPos)
    local containers = {
        workspace:FindFirstChild("NPCs"),
        RServ:FindFirstChild("NPCs"),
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

-- remote Net (RE/RegisterAttack, RE/RegisterHit) - cache, tim lai sau 10s neu thieu
local netCache, netMiss = {}, {}
local function netRemote(name)
    local v = netCache[name]
    if v and v.Parent then return v end
    if netMiss[name] and os.clock() - netMiss[name] < 10 then return nil end
    v = RServ:FindFirstChild(name, true)
    netCache[name] = v
    netMiss[name] = (not v) and os.clock() or nil
    return v
end

local function enemiesFolder()
    return workspace:FindFirstChild("Enemies")
end

-- Fast attack: danh toi da 8 quai trong tam 1 luc
local function fastAttack(range)
    local r = hrp()
    local folder = enemiesFolder()
    if not r or not folder then return false end
    local ra, rh = netRemote("RE/RegisterAttack"), netRemote("RE/RegisterHit")
    if not ra or not rh then return false end
    local hits, main = {}, nil
    for _, m in ipairs(folder:GetChildren()) do
        local h = m:FindFirstChildOfClass("Humanoid")
        local p = m:FindFirstChild("HumanoidRootPart")
        if h and p and h.Health > 0 and (p.Position - r.Position).Magnitude <= (range or 60) then
            local part = m:FindFirstChild("Head") or p
            main = main or part
            hits[#hits + 1] = { m, part }
            if #hits >= 8 then break end
        end
    end
    if not main then return false end
    return safe(function()
        ra:FireServer(0)
        rh:FireServer(main, hits)
        return true
    end) == true
end

local function doAttack(kind)
    local c = char()
    if not c then return end
    equipTool(kind)
    if F.FastAttack and fastAttack((F.Height or 10) + 50) then return end
    local tool = c:FindFirstChildOfClass("Tool")
    if tool then safe(function() tool:Activate() end) end
    safe(function()
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(800, 600)
        VU:CaptureController()
        VU:ClickButton1(Vector2.new(vp.X / 2, vp.Y / 2))
    end)
end

local function pressKey(key)
    local ok = safe(function()
        VIM:SendKeyEvent(true, key, false, game)
        task.wait(0.03)
        VIM:SendKeyEvent(false, key, false, game)
        return true
    end)
    if not ok and type(keypress) == "function" then
        safe(function() keypress(key) end)
    end
end

-- so khop ten quai (ho tro tieng Viet DisplayName, so nhieu, bo "[Lv. xxx]" / "[Cap xxx]")
local function stripLevelTag(s)
    return tostring(s or ""):lower():gsub("%s*%[.-%]", ""):gsub("^%s*(.-)%s*$", "%1")
end

local function nameMatch(modelName, want, displayName)
    if not want or want == "" then return true end
    local b = stripLevelTag(want)
    if b == "" then return false end
    local a = stripLevelTag(modelName)
    if a ~= "" and (a:find(b, 1, true) ~= nil or b:find(a, 1, true) ~= nil) then
        return true
    end
    if displayName and displayName ~= "" then
        local d = stripLevelTag(displayName)
        if d ~= "" and (d:find(b, 1, true) ~= nil or b:find(d, 1, true) ~= nil) then
            return true
        end
    end
    return false
end

-- blacklist: bo qua muc tieu khong toi duoc
local blacklist = {}
local function isBlacklisted(pos)
    local now = os.clock()
    for i = #blacklist, 1, -1 do
        local b = blacklist[i]
        if now > b.expires then
            table.remove(blacklist, i)
        elseif (b.pos - pos).Magnitude < 12 then
            return true
        end
    end
    return false
end
local function blacklistAdd(pos, dur)
    blacklist[#blacklist + 1] = { pos = pos, expires = os.clock() + (dur or 8) }
    if #blacklist > 20 then table.remove(blacklist, 1) end
end

-- quai gan nhat. filter = nil -> dung F.MobName ; "" -> moi quai
-- tra ve: HumanoidRootPart, Model
local function nearestMob(maxRange, filter, ignoreBL)
    local r = hrp()
    if not r then return nil end
    local folder = enemiesFolder()
    if not folder then return nil end
    if filter == nil then filter = F.MobName or "" end
    local best, bestM, bestD = nil, nil, maxRange or 400
    for _, m in ipairs(folder:GetChildren()) do
        local h = m:FindFirstChildOfClass("Humanoid")
        local p = m:FindFirstChild("HumanoidRootPart")
        if h and p and h.Health > 0 and nameMatch(m.Name, filter, h.DisplayName) then
            if ignoreBL or not isBlacklisted(p.Position) then
                local d = (p.Position - r.Position).Magnitude
                if d < bestD then best, bestM, bestD = p, m, d end
            end
        end
    end
    return best, bestM
end

-- diem spawn quai (khi quai chua load trong tam nhin)
local function spawnPointFor(name)
    if not name or name == "" then return nil end
    local r = hrp()
    local wo = workspace:FindFirstChild("_WorldOrigin")
    local es = wo and wo:FindFirstChild("EnemySpawns")
    if not es or not r then return nil end
    local best, bestD = nil, math.huge
    for _, s in ipairs(es:GetChildren()) do
        if s:IsA("BasePart") and nameMatch(s.Name, name) then
            local d = (s.Position - r.Position).Magnitude
            if d < bestD then best, bestD = s, d end
        end
    end
    return best
end

-- gom quai cung ten ve 1 cho (uu tien neo vao Hold.anchor de khong day muc tieu chinh)
local function bringMobs(model)
    local folder = enemiesFolder()
    local root = model and model:FindFirstChild("HumanoidRootPart")
    if not folder or not root then return end
    local targetCF = (Hold.anchor and CFrame.new(Hold.anchor.X, root.Position.Y, Hold.anchor.Z)) or root.CFrame
    for _, m in ipairs(folder:GetChildren()) do
        if m ~= model and m.Name == model.Name then
            local p = m:FindFirstChild("HumanoidRootPart")
            local h = m:FindFirstChildOfClass("Humanoid")
            if p and h and h.Health > 0 and (p.Position - root.Position).Magnitude <= F.BringRange then
                safe(function()
                    p.CFrame = targetCF
                    p.CanCollide = false
                    p.AssemblyLinearVelocity = Vector3.zero
                    h.WalkSpeed = 0
                end)
            end
        end
    end
end

-- chest (dung CollectionService("_ChestTagged") + ChestModels, khong quet GetDescendants gay lag)
local chestCache, chestTime = {}, 0
local chestTried = {} -- [part] = os.clock() + cooldown (tranh ket 1 ruong)

local function isChestReady(obj, part)
    if not obj or not obj.Parent or not part or not part.Parent then return false end
    if safe(function() return obj:GetAttribute("IsDisabled") end) == true then return false end
    if safe(function() return part:GetAttribute("IsDisabled") end) == true then return false end
    -- ruong da nhat thuong bi an (Transparency >= 1 va khong con TouchInterest/Prompt)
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

local function findChests(force, includeTried)
    local now = os.clock()
    if not force and not includeTried and (now - chestTime) < 0.6 then return chestCache end
    if not includeTried then chestTime = now end

    -- don cooldown cu
    for p, exp in pairs(chestTried) do
        if now >= exp or not p or not p.Parent then chestTried[p] = nil end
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
        if not includeTried and chestTried[part] then return end
        local ok, prompt, cd = isChestReady(v, part)
        if not ok then return end
        out[#out + 1] = { obj = v, part = part, pos = part.Position, prompt = prompt, cd = cd }
    end

    -- Nguon 1: Blox Fruits tag chinh thuc "_ChestTagged"
    local tagged = safe(function() return CollS:GetTagged("_ChestTagged") end)
    if type(tagged) == "table" then
        for _, v in ipairs(tagged) do addCandidate(v) end
    end

    -- Nguon 2: folder ChestModels (neu co)
    local cm = workspace:FindFirstChild("ChestModels")
    if cm then
        for _, v in ipairs(cm:GetChildren()) do addCandidate(v) end
    end

    -- Nguon 3: Chest1 / Chest2 / Chest3 truc tiep trong workspace
    if #out == 0 then
        for _, v in ipairs(workspace:GetChildren()) do
            local nm = string.lower(v.Name)
            if nm == "chest1" or nm == "chest2" or nm == "chest3" or nm:match("^chest%d*$") then
                addCandidate(v)
            end
        end
    end

    local r = hrp()
    if r then
        table.sort(out, function(a, b)
            return (a.pos - r.Position).Magnitude < (b.pos - r.Position).Magnitude
        end)
    end
    if not includeTried then chestCache = out end
    return out
end

local function openChest(entry)
    if not entry or not entry.part or not entry.part.Parent then return false end
    local r = hrp()
    -- 1. Dua nhan vat cham truc tiep vao tam ruong (Blox Fruits mo ruong bang Touched)
    if r then
        safe(function()
            r.CFrame = CFrame.new(entry.part.Position)
            r.AssemblyLinearVelocity = Vector3.zero
        end)
    end
    -- 2. Kich hoat TouchInterest neu executor ho tro
    if r and firetouchinterest then
        safe(function()
            firetouchinterest(entry.part, r, 0)
            task.wait(0.05)
            firetouchinterest(entry.part, r, 1)
        end)
    end
    -- 3. Prompt / ClickDetector (neu ruong dang co)
    if entry.prompt and entry.prompt.Enabled then
        local ok = safe(function() fireproximityprompt(entry.prompt); return true end)
        if not ok then
            safe(function()
                entry.prompt:InputHoldBegin()
                task.wait(0.15)
                entry.prompt:InputHoldEnd()
            end)
        end
    end
    if entry.cd then
        safe(function()
            if fireclickdetector then fireclickdetector(entry.cd) else entry.cd:Fire() end
        end)
    end
    -- danh dau da thu de khong bi ket mai 1 ruong neu ruong khong mo duoc
    chestTried[entry.part] = os.clock() + 6
    chestTime = 0 -- ep refresh danh sach ruong ngay sau khi nhat
    return true
end

-- fruit
local fruitCache, fruitTime = {}, 0
local function findFruits(force)
    local now = os.clock()
    if not force and (now - fruitTime) < 1 then return fruitCache end
    fruitTime = now
    local out = {}
    for _, v in ipairs(workspace:GetChildren()) do
        local isTool = safe(function() return v:IsA("Tool") end)
        if isTool then
            local nm = string.lower(v.Name)
            local tip = safe(function() return v.ToolTip end) or ""
            local handle = v:FindFirstChild("Handle") or v:FindFirstChildWhichIsA("BasePart")
            if handle and (nm:find("fruit", 1, true) or string.lower(tostring(tip)):find("fruit", 1, true)) then
                out[#out + 1] = { part = handle, pos = handle.Position, name = v.Name }
            end
        end
    end
    local r = hrp()
    if r then
        table.sort(out, function(a, b)
            return (a.pos - r.Position).Magnitude < (b.pos - r.Position).Magnitude
        end)
    end
    fruitCache = out
    return out
end

-- (blacklist da duoc chuyen len tren truoc nearestMob)

--====================== BOSS ======================
local BOSS_LIST = {
    "gorilla king", "yeti", "snow lurker", "ice admiral", "thunder god",
    "cyborg", "saber expert", "magma admiral", "fishman lord", "wysper",
    "hydra leader", "kilo admiral", "captain cern", "cursed captain",
    "darkbeard", "greybeard", "longma", "soul reaper", "cake queen",
    "cake prince", "don swan", "dough king", "rip indra", "katakuri",
    "big mom", "kaido", "leviathan", "indra",
}

local function isBossName(name)
    local s2 = string.lower(tostring(name))
    if F.BossName and F.BossName ~= "" then
        for part in string.gmatch(string.lower(F.BossName), "[^,]+") do
            local p2 = tostring(part):gsub("^%s*(.-)%s*$", "%1")
            if p2 ~= "" and string.find(s2, p2, 1, true) then return true end
        end
        return false
    end
    for _, b in ipairs(BOSS_LIST) do
        if string.find(s2, b, 1, true) then return true end
    end
    return false
end

local function findBoss(maxRange)
    local r = hrp()
    if not r then return nil, nil end
    local folder = enemiesFolder()
    if not folder then return nil, nil end
    local best, bestD = nil, maxRange or 4000
    for _, m in ipairs(folder:GetChildren()) do
        local hh = m:FindFirstChildOfClass("Humanoid")
        local p = m:FindFirstChild("HumanoidRootPart")
        if hh and p and hh.Health > 0 and isBossName(m.Name) and not isBlacklisted(p.Position) then
            local d = (p.Position - r.Position).Magnitude
            if d < bestD then best, bestD = p, d end
        end
    end
    return best, bestD
end

--====================== MOVEMENT (RENDERSTEPPED + ZERO-VEL + ANTI-WATER) ======================
-- v4.3:
--   * BodyVelocity(0,0,0) -> AssemblyLinearVelocity = 0 (khong bi AttributeCounterMovement / nuoc bien day nguoc)
--   * RenderStepped muot 60-144FPS theo buoc deu (khong nhay vot nhu TweenService khi lag)
--   * Tu nang do cao tranh mat nuoc bien (Y >= 55 khi bay xa) + tat trang thai Swimming khi bay
local flyBV        = nil
local origCollide  = {}
local noclipParts  = {}
local noclipChar   = nil
local noclipActive = false

local Move = {
    target = nil, speed = 220, t = 0, lastPos = nil,
    stuck = 0, active = false, reT = 0, follow = nil,
    yOffset = 0, streamT = 0, climbed = false,
}

-- Hold: giu nhan vat lo lung tren dau quai bang diem neo co dinh (khong rung lac camera khi danh M1)
local Hold = { part = nil, model = nil, anchor = nil, look = Vector3.new(0, 0, -1) }
local function clearHold()
    Hold.part, Hold.model, Hold.anchor = nil, nil, nil
end

local function releaseFlightRig()
    if flyBV then safe(function() flyBV:Destroy() end); flyBV = nil end
    local h = hum()
    if h then
        safe(function()
            h:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
            h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
        end)
    end
end

local function ensureZeroBV()
    local r = hrp()
    if not r then return nil end
    if flyBV and flyBV.Parent == r then return flyBV end
    releaseFlightRig()

    local h = hum()
    if h then
        safe(function()
            h.Sit = false
            h:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
            h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        end)
    end

    flyBV = safe(function()
        local bv = Instance.new("BodyVelocity")
        bv.Name = "PulseX_ZeroBV"
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        bv.P = 15000
        bv.Velocity = Vector3.zero
        bv.Parent = r
        return bv
    end)
    return flyBV
end

local function refreshNoClipCache()
    local c = char()
    if not c then noclipParts = {}; noclipChar = nil; return end
    noclipChar = c
    noclipParts = {}
    for _, p in ipairs(c:GetDescendants()) do
        if p:IsA("BasePart") then
            noclipParts[#noclipParts + 1] = p
            if origCollide[p] == nil then origCollide[p] = p.CanCollide end
        end
    end
end

-- NoClip: dung cache parts -> cuc nhe, khong gay khung FPS khi bay
local function applyNoClip()
    local c = char()
    if not c then return end
    if c ~= noclipChar or #noclipParts == 0 then
        refreshNoClipCache()
    end
    for i = 1, #noclipParts do
        local p = noclipParts[i]
        if p and p.Parent and p.CanCollide then
            p.CanCollide = false
        end
    end
    local h = hum()
    if h and h.Sit then safe(function() h.Sit = false end) end
    noclipActive = true
end

local function restoreNoClip()
    if not noclipActive then return end
    for p, v in pairs(origCollide) do
        if p and p.Parent then safe(function() p.CanCollide = v end) end
    end
    origCollide = {}
    noclipParts = {}
    noclipChar = nil
    noclipActive = false
end

local function stopMove()
    Move.target = nil
    Move.follow = nil
    Move.t, Move.stuck, Move.reT, Move.streamT = 0, 0, 0, 0
    Move.active = false
    Move.climbed = false
    if not Hold.part and not F.Fly then
        releaseFlightRig()
    elseif flyBV then
        safe(function() flyBV.Velocity = Vector3.zero end)
    end
    local r = hrp()
    if r then
        safe(function()
            r.AssemblyLinearVelocity = Vector3.zero
            r.AssemblyAngularVelocity = Vector3.zero
        end)
    end
end

-- bay toi 1 diem bang RenderStepped + Zero-Velocity (muot, tranh nuoc, khong bi giat lui)
local function moveTo(pos, speed, follow, yOffset)
    if not pos then return end
    local r = hrp()
    if not r then return end
    local oy = yOffset or 0
    local dest = pos + Vector3.new(0, oy, 0)

    if F.TPMode == "instant" then
        releaseFlightRig()
        safe(function()
            r.CFrame = CFrame.new(dest)
            r.AssemblyLinearVelocity = Vector3.zero
        end)
        return
    end

    local spd = math.clamp(speed or F.FlySpeed or 220, 100, 300)
    Move.target = dest
    Move.follow = follow
    Move.yOffset = oy
    Move.speed = spd
    Move.t, Move.stuck, Move.reT, Move.streamT = 0, 0, 0, 0
    Move.lastPos = r.Position
    Move.active = true
    Move.climbed = false

    applyNoClip()
    ensureZeroBV()

    -- Nap truoc map o diem den neu bay xa
    if (dest - r.Position).Magnitude > 1200 then
        task.spawn(function()
            safe(function() plr:RequestStreamAroundAsync(dest) end)
        end)
    end
end

-- xu ly moi frame truoc khi render (RenderStepped -> 60-144 FPS cuc muot)
local function stepMove(dt)
    local r = hrp()
    if not r then
        if Move.target then stopMove() end
        return
    end
    if F.Stop then
        if Move.target or flyBV then stopMove(); releaseFlightRig() end
        return
    end

    -- bay tu do (WASD)
    if F.Fly and not Move.target then
        local bv = ensureZeroBV()
        if bv then
            local cam = workspace.CurrentCamera
            local dir = Vector3.zero
            if cam then
                if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
                if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
                if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
                if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0, 1, 0) end
            end
            local spd = math.clamp(F.FlySpeed or 220, 100, 300)
            bv.Velocity = Vector3.zero
            if dir.Magnitude > 0 then
                local step = spd * math.min(dt, 0.033)
                local rot = r.CFrame - r.CFrame.Position
                safe(function() r.CFrame = CFrame.new(r.Position + dir.Unit * step) * rot end)
            end
        end
        return
    end

    if not Move.target then
        -- dang danh quai -> giu neo lo lung em tren dau quai (khong giat theo rung lac cua quai)
        local hh = Hold.model and Hold.model:FindFirstChildOfClass("Humanoid")
        if F.Farm and Hold.part and Hold.part.Parent and hh and hh.Health > 0 then
            ensureZeroBV()
            local targetAbove = Hold.part.Position + Vector3.new(0, F.Height, 0)
            if not Hold.anchor or (targetAbove - Hold.anchor).Magnitude > 45 then
                Hold.anchor = targetAbove
            elseif (targetAbove - Hold.anchor).Magnitude > 6 then
                Hold.anchor = Hold.anchor:Lerp(targetAbove, math.min(dt * 6, 1))
            end
            local anchor = Hold.anchor
            local diff = anchor - r.Position
            local dHold = diff.Magnitude
            local lookFlat = Vector3.new(r.CFrame.LookVector.X, 0, r.CFrame.LookVector.Z)
            if lookFlat.Magnitude > 0.1 then Hold.look = lookFlat.Unit end
            safe(function()
                if dHold <= 30 then
                    r.CFrame = CFrame.new(anchor, anchor + Hold.look * 10)
                else
                    local step = math.clamp(F.FlySpeed or 220, 100, 300) * math.min(dt, 0.033)
                    local np = r.Position + diff.Unit * math.min(step, dHold)
                    r.CFrame = CFrame.new(np, np + Hold.look * 10)
                end
                r.AssemblyLinearVelocity = Vector3.zero
                r.AssemblyAngularVelocity = Vector3.zero
            end)
        else
            if Hold.part then clearHold() end
            if flyBV then releaseFlightRig() end
        end
        return
    end

    -- muc tieu di dong: cap nhat diem den lien tuc
    Move.reT = Move.reT + dt
    if Move.reT > 0.25 and Move.follow then
        Move.reT = 0
        local np = safe(Move.follow)
        if np then
            Move.target = np + Vector3.new(0, Move.yOffset or 0, 0)
        end
    end

    local bv = ensureZeroBV()
    if bv then bv.Velocity = Vector3.zero end

    local curPos = r.Position
    local dest = Move.target
    local realDist = (dest - curPos).Magnitude

    -- da toi noi
    if realDist <= 4 then
        local rot = r.CFrame - r.CFrame.Position
        safe(function()
            r.CFrame = CFrame.new(dest) * rot
            r.AssemblyLinearVelocity = Vector3.zero
            r.AssemblyAngularVelocity = Vector3.zero
        end)
        stopMove()
        return
    end

    -- Bay 3 buoc theo do cao mac dinh (F.FlyHeight) co vung dem hysteresis (khong rung len xuong):
    --   1. Neu dich xa (khoang cach ngang > 45) va chua leo du cao -> bay thang len do cao mac dinh
    --   2. Da du cao -> bay ngang muot tren khong toi phia tren dich (khong cham nuoc/tuong)
    --   3. Toi gan phia tren dich (ngang <= 45) -> ha thang em xuong dich
    local horizDist = Vector3.new(dest.X - curPos.X, 0, dest.Z - curPos.Z).Magnitude
    local cruiseY = math.max(F.FlyHeight or 120, dest.Y + 10)
    local steerTarget = dest
    if horizDist > 45 then
        if not Move.climbed then
            if curPos.Y >= cruiseY - 3 then
                Move.climbed = true
            else
                steerTarget = Vector3.new(curPos.X, cruiseY, curPos.Z)
            end
        end
        if Move.climbed then
            if curPos.Y < cruiseY - 20 then
                Move.climbed = false
                steerTarget = Vector3.new(curPos.X, cruiseY, curPos.Z)
            else
                steerTarget = Vector3.new(dest.X, cruiseY, dest.Z)
            end
        end
    end

    local delta = steerTarget - curPos
    local deltaMag = delta.Magnitude
    local spd = math.clamp(Move.speed or F.FlySpeed or 220, 100, 300)
    local step = spd * math.min(dt, 0.033)
    local nextPos
    if deltaMag < 0.01 then
        nextPos = steerTarget
    elseif step >= realDist and steerTarget == dest then
        nextPos = dest
    else
        nextPos = curPos + delta.Unit * math.min(step, deltaMag)
    end

    -- Giu nguyen goc quay thang dung (khong xoay camera/nhan vat lung tung)
    local look = r.CFrame.LookVector
    local flat = Vector3.new(look.X, 0, look.Z)
    if flat.Magnitude < 0.05 then flat = Vector3.new(0, 0, -1) end
    local upright = CFrame.new(nextPos, nextPos + flat.Unit * 10)

    safe(function()
        r.CFrame = upright
        r.AssemblyLinearVelocity = Vector3.zero
        r.AssemblyAngularVelocity = Vector3.zero
    end)

    -- Nap truoc chunk map phia truoc khi bay xa
    Move.streamT = Move.streamT + dt
    if Move.streamT > 1.8 and realDist > 1200 then
        Move.streamT = 0
        local ahead = curPos + (dest - curPos).Unit * 900
        task.spawn(function()
            safe(function() plr:RequestStreamAroundAsync(ahead) end)
        end)
    end

    -- Phat hien ket theo quang duong di chuyen thuc te (khong bao ket nham khi dang bay len cao)
    Move.t = Move.t + dt
    if Move.t > 1.8 then
        local moved = Move.lastPos and (curPos - Move.lastPos).Magnitude or 999
        if moved < 2 then
            Move.stuck = Move.stuck + 1
        else
            Move.stuck = 0
        end
        Move.lastPos = curPos
        Move.t = 0
        if Move.stuck >= 3 then
            blacklistAdd(dest, 8)
            stopMove()
            setAction("Bo qua muc tieu khong toi duoc")
        end
    end
end

--====================== ESP (TICKER) ======================
local espMap, espOwner, espLabel = {}, {}, {}

local function setHighlight(inst, color)
    if not inst or not inst.Parent then return end
    local h = espMap[inst]
    if h and h.Parent then
        if h.FillColor ~= color then
            safe(function()
                h.FillColor = color
                h.OutlineColor = color
            end)
        end
        return
    end
    local nh = safe(function()
        local hl = Instance.new("Highlight")
        hl.FillColor = color
        hl.FillTransparency = 0.6
        hl.OutlineColor = color
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Parent = inst
        return hl
    end)
    if nh then espMap[inst] = nh end
end

local function setDistLabel(inst, color, txt)
    if not inst or not inst.Parent then return end
    local bb = espLabel[inst]
    if not bb or not bb.Parent then
        bb = safe(function()
            local b = Instance.new("BillboardGui")
            b.Name = "PulseX_Dist"
            b.Size = UDim2.new(0, 110, 0, 18)
            b.StudsOffset = Vector3.new(0, 3, 0)
            b.AlwaysOnTop = true
            b.MaxDistance = 3000
            b.Adornee = inst
            b.Parent = inst
            local t = Instance.new("TextLabel")
            t.BackgroundTransparency = 1
            t.Size = UDim2.new(1, 0, 1, 0)
            t.Font = Enum.Font.GothamBold
            t.TextSize = 11
            t.TextColor3 = color
            t.TextStrokeTransparency = 0.4
            t.Text = ""
            t.Parent = b
            return b
        end)
        if bb then espLabel[inst] = bb end
    end
    if bb then
        local t = bb:FindFirstChildOfClass("TextLabel")
        if t then t.Text = txt or ""; t.TextColor3 = color end
    end
end

-- cap nhat 1 nhom ESP (list = { [instance] = {color=..., text=...} })
local function updateGroup(group, list)
    for inst, owner in pairs(espOwner) do
        if owner == group and (not list[inst] or not inst.Parent) then
            local hl = espMap[inst]
            if hl then safe(function() hl:Destroy() end) end
            local lb = espLabel[inst]
            if lb then safe(function() lb:Destroy() end) end
            espMap[inst] = nil
            espLabel[inst] = nil
            espOwner[inst] = nil
        end
    end
    for inst, info in pairs(list) do
        setHighlight(inst, info.color)
        espOwner[inst] = group
        if F.ESPDist and info.text then
            setDistLabel(inst, info.color, info.text)
        else
            local lb = espLabel[inst]
            if lb then safe(function() lb:Destroy() end); espLabel[inst] = nil end
        end
    end
end

local espNext = { player = 0, mob = 0, chest = 0, fruit = 0, boss = 0 }

local function due(key, iv)
    local now = os.clock()
    if now >= (espNext[key] or 0) then
        espNext[key] = now + iv
        return true
    end
    return false
end

local function tickESP()
    local r = hrp()

    if due("player", 1.0) then
        local list = {}
        if F.ESPPlayer then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= plr and p.Character then
                    local h = p.Character:FindFirstChild("HumanoidRootPart")
                    if h then
                        local d = r and math.floor((h.Position - r.Position).Magnitude) or 0
                        list[h] = { color = Color3.fromRGB(80, 165, 255), text = p.Name .. "  " .. d .. "m" }
                    end
                end
            end
        end
        updateGroup("player", list)
    end

    if due("mob", 0.7) then
        local list = {}
        if F.ESPMob then
            local folder = enemiesFolder()
            if folder then
                for _, m in ipairs(folder:GetChildren()) do
                    local h = m:FindFirstChild("HumanoidRootPart")
                    local hh = m:FindFirstChildOfClass("Humanoid")
                    if h and hh and hh.Health > 0 and not (F.ESPBoss and isBossName(m.Name)) then
                        local d = r and math.floor((h.Position - r.Position).Magnitude) or 0
                        list[h] = { color = Color3.fromRGB(255, 75, 75), text = m.Name .. "  " .. d .. "m" }
                    end
                end
            end
        end
        updateGroup("mob", list)
    end

    if due("boss", 1.0) then
        local list = {}
        if F.ESPBoss then
            local folder = enemiesFolder()
            if folder then
                for _, m in ipairs(folder:GetChildren()) do
                    local h = m:FindFirstChild("HumanoidRootPart")
                    local hh = m:FindFirstChildOfClass("Humanoid")
                    if h and hh and hh.Health > 0 and isBossName(m.Name) then
                        local d = r and math.floor((h.Position - r.Position).Magnitude) or 0
                        list[h] = { color = Color3.fromRGB(200, 120, 255), text = m.Name .. "  " .. d .. "m" }
                    end
                end
            end
        end
        updateGroup("boss", list)
    end

    if due("chest", 0.5) then
        local list = {}
        if F.ESPChest then
            for _, c in ipairs(findChests()) do
                local d = r and math.floor((c.pos - r.Position).Magnitude) or 0
                list[c.part] = { color = Color3.fromRGB(255, 210, 60), text = "Chest " .. d .. "m" }
            end
        end
        updateGroup("chest", list)
    end

    if due("fruit", 1.5) then
        local list = {}
        if F.ESPFruit then
            for _, f in ipairs(findFruits()) do
                local d = r and math.floor((f.pos - r.Position).Magnitude) or 0
                list[f.part] = { color = Color3.fromRGB(120, 255, 140), text = f.name .. "  " .. d .. "m" }
            end
        end
        updateGroup("fruit", list)
    end
end

local function clearESP()
    for _, hl in pairs(espMap) do safe(function() hl:Destroy() end) end
    for _, lb in pairs(espLabel) do safe(function() lb:Destroy() end) end
    espMap, espOwner, espLabel = {}, {}, {}
    espNext = { player = 0, mob = 0, chest = 0, fruit = 0, boss = 0 }
end

--====================== LIGHTING ======================
local oldLight = nil
local function setFullbright(on)
    if on then
        if not oldLight then
            oldLight = {
                Brightness = Lighting.Brightness,
                ClockTime = Lighting.ClockTime,
                Ambient = Lighting.Ambient,
                OutdoorAmbient = Lighting.OutdoorAmbient,
                FogEnd = Lighting.FogEnd,
            }
        end
        safe(function()
            Lighting.Brightness = 3
            Lighting.ClockTime = 12
            Lighting.Ambient = Color3.fromRGB(170, 170, 170)
            Lighting.OutdoorAmbient = Color3.fromRGB(170, 170, 170)
            Lighting.FogEnd = 100000
        end)
    else
        if oldLight then
            safe(function()
                Lighting.Brightness = oldLight.Brightness
                Lighting.ClockTime = oldLight.ClockTime
                Lighting.Ambient = oldLight.Ambient
                Lighting.OutdoorAmbient = oldLight.OutdoorAmbient
                Lighting.FogEnd = oldLight.FogEnd
            end)
            oldLight = nil
        end
    end
end

--====================== REMOTES (quest / stat / haki) ======================
local function commF()
    local remotes = RServ:FindFirstChild("Remotes")
    if not remotes then return nil end
    return remotes:FindFirstChild("CommF_")
end

local function invoke(...)
    local f = commF()
    if not f then return nil end
    local args = { ... }
    return safe(function() return f:InvokeServer(table.unpack(args)) end)
end

local function invokeMulti(...)
    local f = commF()
    if not f then return false end
    local args = { ... }
    return pcall(function() return f:InvokeServer(table.unpack(args)) end)
end

-- ============ QUEST (Sea 3 + Dao Ca Tiki / Submerged Island) ============
-- { level, ten quai, ten quest NPC, so thu tu, ten NPC quest model }
local QUESTS = {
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
    -- Dao Ca Tiki / Submerged Island (Lv 2600 - 2810)
    { 2600, "Reef Bandit",           "SubmergedQuest1",     1, "Submerged Quest Giver 1" },
    { 2625, "Coral Pirate",          "SubmergedQuest1",     2, "Submerged Quest Giver 1" },
    { 2650, "Sea Chanter",           "SubmergedQuest2",     1, "Submerged Quest Giver 2" },
    { 2675, "Ocean Prophet",         "SubmergedQuest2",     2, "Submerged Quest Giver 2" },
    { 2700, "High Disciple",         "SubmergedQuest3",     1, "Submerged Quest Giver 3" },
    { 2725, "Grand Devotee",         "SubmergedQuest3",     2, "Submerged Quest Giver 3" },
}

-- Quet EnemySpawns de tim bai quai cap cao nhat (neu game mo rong Lv 2750-2810 tren Submerged)
local function bestSpawnMobForLevel(lvl)
    if (lvl or 0) < 2750 then return nil end
    local wo = workspace:FindFirstChild("_WorldOrigin")
    local es = wo and wo:FindFirstChild("EnemySpawns")
    if not es then return nil end
    local bestName, bestLv = nil, 2725
    for _, s in ipairs(es:GetChildren()) do
        if s:IsA("BasePart") then
            local mob, lvStr = s.Name:match("^(.-)%s*%[[Ll][Vv]%.?%s*(%d+)%]")
            if not mob then
                mob, lvStr = s.Name:match("^(.-)%s*%[.-(%d+)%]")
            end
            local lvNum = tonumber(lvStr)
            if mob and lvNum and lvNum > bestLv and lvNum <= lvl and not isBossName(mob) then
                bestLv = lvNum
                bestName = mob:gsub("%s+$", "")
            end
        end
    end
    return bestName
end

-- quest theo level (hoac theo o nhap tay "TenQuest,So,TenQuai")
local function currentQuest()
    local ov = tostring(F.QuestOverride or "")
    if ov ~= "" then
        local qn, num, mob = ov:match("^%s*([^,]+)%s*,%s*(%d+)%s*,?%s*(.-)%s*$")
        if qn and num then
            return { 0, (mob ~= "" and mob) or F.MobName or "", qn, tonumber(num) }
        end
    end
    local lvl = safe(function() return plr.Data.Level.Value end) or 0
    local pick = QUESTS[1]
    for _, q in ipairs(QUESTS) do
        if lvl >= q[1] then pick = q end
    end
    return pick
end

-- doc ten quai cua quest dang nhan tu UI (ho tro ca tieng Anh & tieng Viet)
local function questMobFromUI()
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
    mob = mob:gsub("%s+$", "")
    return mob
end

local function hasQuest()
    local ok, vis = pcall(function()
        return plr.PlayerGui.Main.Quest.Visible == true
    end)
    return ok and vis == true
end

-- vi tri NPC quest: tu ghi lai lan dau nhan quest thanh cong hoac quet NPC trong workspace
local questNPCPos = nil
local subTryTick = 0

local function resolveQuestNPCPos(q)
    if q and q[5] then
        local p = findNPCPos({ q[5], q[3] })
        if p then return p end
    end
    local bestRF = RServ:FindFirstChild("GetBestQuestNPC", true)
    if bestRF and bestRF:IsA("RemoteFunction") then
        local res = safe(function() return bestRF:InvokeServer() end)
        if typeof(res) == "Vector3" then return res end
        if typeof(res) == "CFrame" then return res.Position end
        if typeof(res) == "Instance" then
            local p = safe(function() return res:GetPivot().Position end)
            if p then return p end
        end
    end
    return questNPCPos
end

local function enterSubmergedIfNeeded(r, want)
    if not r then return false end
    local cq = currentQuest()
    local isSubQuest = cq and tostring(cq[3]):find("Submerged", 1, true) ~= nil
    local sp = spawnPointFor(want) or (cq and spawnPointFor(cq[2]))
    if not isSubQuest and not sp then return false end
    if sp and sp.Position.Y >= -20 then return false end

    -- Neu da o duoi dao ca (Y < -50) thi khong can goi tau ngam
    if r.Position.Y < -50 then return false end

    local subDest = (sp and sp.Position)
        or findNPCPos({ "Submerged Quest Giver 3", "Submerged Quest Giver 1", "Submarine Worker" }, Vector3.new(-16270, 25, 1370))
    local horiz = Vector3.new(subDest.X - r.Position.X, 0, subDest.Z - r.Position.Z).Magnitude

    if not sp or horiz > 1500 then
        if os.clock() - subTryTick > 6 then
            subTryTick = os.clock()
            local subRF = RServ:FindFirstChild("RF/SubmarineTransportation", true)
            if subRF and subRF:IsA("RemoteFunction") then
                safe(function() subRF:InvokeServer("Submerged") end)
                safe(function() subRF:InvokeServer("Enter") end)
                safe(function() subRF:InvokeServer() end)
            end
            local caveRE = RServ:FindFirstChild("RE/FishmenCaveEntry", true)
            if caveRE and caveRE:IsA("RemoteEvent") then
                safe(function() caveRE:FireServer() end)
            end
        end
        if not Move.target then
            local dockPos = findNPCPos({ "Submarine Worker" }, Vector3.new(-16270, 25, 1370))
            moveTo(sp and sp.Position or dockPos, F.FlySpeed, nil, 0)
            setAction(F.Lang == "en" and "Entering Submerged Island..." or "Dang di xuong Dao Ca Tiki...")
        end
        return true
    end
    return false
end

local function startQuest()
    local q = currentQuest()
    if not q then return false end
    invoke("StartQuest", q[3], q[4])
    task.wait(0.4)
    if hasQuest() then
        local r = hrp()
        if r then questNPCPos = resolveQuestNPCPos(q) or r.Position end
        setAction("Da nhan quest: " .. q[2])
        return true
    end
    setAction("Nhan quest that bai (" .. q[3] .. "," .. q[4] .. ") - dung gan NPC quest")
    return false
end

local STATS = { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }
local statIdx = 1
local function addStatPoint()
    invoke("AddPoint", STATS[statIdx], 1)
end

--====================== RAID ======================
-- Raid trong Blox Fruits chay qua CommF_ voi vai key khac nhau
-- tuy ban game, nen minh thu lan luot va bo qua cai nao loi
local function raidList()
    local res = invoke("Raids")
    if type(res) == "table" then return res end
    return {}
end

local function inRaid()
    local ok, res = pcall(function()
        if workspace:FindFirstChild("Raid Island") then return true end
        if workspace:FindFirstChild("Raid") then return true end
        local pg = plr:FindFirstChild("PlayerGui")
        if pg and pg:FindFirstChild("Raid") then return true end
        return false
    end)
    return ok and res == true
end

local function raidStart(kind)
    local ok = safe(function()
        local f = commF()
        if not f then return false end
        -- thu cac kieu goi pho bien
        local tries = {
            function() return f:InvokeServer("Raids", "Start", kind) end,
            function() return f:InvokeServer("Raids", kind) end,
            function() return f:InvokeServer("Raids", "Start", kind, 1) end,
        }
        for _, fn in ipairs(tries) do
            local good = pcall(fn)
            if good then return true end
        end
        return false
    end)
    return ok == true
end

local function raidLeave()
    safe(function()
        local f = commF()
        if not f then return end
        pcall(function() f:InvokeServer("Raids", "Leave") end)
        pcall(function() f:InvokeServer("Raids", "Leave", true) end)
    end)
end

local function raidBuyChip()
    -- Chip raid mua qua NPC, remote ten khac nhau tuy ban
    local ok = safe(function()
        local f = commF()
        if not f then return false end
        local tries = {
            function() return f:InvokeServer("Raids", "Chip") end,
            function() return f:InvokeServer("BuyChip") end,
            function() return f:InvokeServer("Raids", "Buy", "Normal") end,
        }
        for _, fn in ipairs(tries) do
            if pcall(fn) then return true end
        end
        return false
    end)
    return ok == true
end

--====================== SEA EVENT ======================
local SEA_NAMES = {
    "Sea Beast", "Terrorshark", "Piranha", "Shark",
    "Sea King", "Kraken", "Leviathan",
}

local function isSeaName(n)
    n = tostring(n or "")
    for _, key in ipairs(SEA_NAMES) do
        if string.find(n, key, 1, true) then return true end
    end
    return false
end

local function findSeaBeast(maxRange)
    local r = hrp()
    if not r then return nil end
    maxRange = maxRange or F.SeaRange
    local best, bestD = nil, maxRange
    for _, v in ipairs(workspace:GetChildren()) do
        if v:IsA("Model") and isSeaName(v.Name) then
            local root = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart
            if root then
                local d = (root.Position - r.Position).Magnitude
                if d < bestD then best, bestD = root, d end
            end
        end
    end
    return best, bestD
end

local function hpPercent()
    local h = hum()
    if not h then return 100 end
    if h.MaxHealth <= 0 then return 100 end
    return (h.Health / h.MaxHealth) * 100
end

--====================== PVP ======================
local function nearestPlayer(maxRange)
    local r = hrp()
    if not r then return nil end
    maxRange = maxRange or F.PvPRange
    local best, bestD = nil, maxRange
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

local function behindPlayer(target)
    if not target then return nil end
    local ok, pos = pcall(function()
        return target.CFrame * CFrame.new(0, 0, 4.5).Position
    end)
    if ok then return pos end
    return nil
end

local function resetChar()
    safe(function()
        local c = char()
        if not c then return end
        local h = c:FindFirstChildOfClass("Humanoid")
        if h then h.Health = 0 end
    end)
end

--====================== STATUS ======================
local function statValue(name)
    local ok, res = pcall(function()
        local d = plr:FindFirstChild("Data")
        if not d then return 0 end
        local v = d:FindFirstChild(name)
        if v then return v.Value end
        return 0
    end)
    if ok then return res end
    return 0
end

local function pingValue()
    local ok, res = pcall(function()
        return math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
    end)
    if ok and res then return res end
    return 0
end

local function hopServer()
    local ok, res = pcall(function()
        local url = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId)
            .. "/servers/Public?sortOrder=Asc&limit=100"
        return game:HttpGet(url)
    end)
    if not ok or not res then return false end
    local decoded = safe(function()
        return game:GetService("HttpService"):JSONDecode(res)
    end)
    if type(decoded) ~= "table" or type(decoded.data) ~= "table" then return false end
    local pool = {}
    for _, s in ipairs(decoded.data) do
        if s.id and s.id ~= game.JobId and (s.playing or 0) < (s.maxPlayers or 0) then
            table.insert(pool, s.id)
        end
    end
    if #pool == 0 then return false end
    local pick = pool[math.random(1, #pool)]
    safe(function()
        TP:TeleportToPlaceInstance(game.PlaceId, pick, plr)
    end)
    return true
end

--====================== CONFIG SAVE / LOAD ======================
local HttpS = game:GetService("HttpService")
local CONFIG_FILE = "PulseX_Config.json"
local CONFIG_KEY  = "PulseX_Config"
local CFG_SKIP = { Action = true, Stop = true }

local function cfgTable()
    local t = {}
    for k, v in pairs(F) do
        if not CFG_SKIP[k] then
            local tv = type(v)
            if tv == "boolean" or tv == "number" or tv == "string" then t[k] = v end
        end
    end
    return t
end

local function fileWrite(name, data)
    if type(writefile) == "function" then
        return safe(function() writefile(name, data); return true end) == true
    end
    return false
end

local function fileRead(name)
    if type(isfile) == "function" then
        if safe(function() return isfile(name) end) ~= true then return nil end
    end
    if type(readfile) == "function" then
        return safe(function() return readfile(name) end)
    end
    return nil
end

local function saveConfig()
    local data = safe(function() return HttpS:JSONEncode(cfgTable()) end)
    if not data then data = "{}" end
    if fileWrite(CONFIG_FILE, data) then return "file" end
    if getgenv then
        getgenv()[CONFIG_KEY] = data
        return "memory"
    end
    return nil
end

local setLowCPU   -- forward declare (dinh nghia o duoi)

local function loadConfig()
    local data = fileRead(CONFIG_FILE)
    if not data and getgenv then data = getgenv()[CONFIG_KEY] end
    if not data then return false end
    local t = safe(function() return HttpS:JSONDecode(data) end)
    if type(t) ~= "table" then return false end
    for k, v in pairs(t) do
        if F[k] ~= nil and not CFG_SKIP[k] then
            local tv, fv = type(v), type(F[k])
            if tv == fv then F[k] = v end
        end
    end
    F.FlySpeed = math.clamp(F.FlySpeed or 220, 100, 300)
    F.FlyHeight = math.clamp(F.FlyHeight or 120, 40, 350)
    if F.ChestDelay > 0 and F.ChestDelay < 1 then F.ChestDelay = 8 end
    F.ChestDelay = math.clamp(F.ChestDelay or 8, 0, 40)
    safe(function() setFullbright(F.Fullbright) end)
    safe(function() if F.NoClip then applyNoClip() else restoreNoClip() end end)
    safe(function() setLowCPU(F.LowCPU) end)
    safe(syncAll)
    safe(refreshLang)
    return true
end

--====================== WEBHOOK DISCORD ======================
local lastHook = 0

local function httpPost(url, body)
    url = tostring(url or ""):gsub("%s+", "")
    if url == "" then return false end
    local opts = {
        Url = url,
        Method = "POST",
        Headers = { ["Content-Type"] = "application/json" },
        Body = body,
    }
    local fn
    fn = (type(syn) == "table" and syn.request)
        or (type(fluxus) == "table" and fluxus.request)
        or (type(http) == "table" and http.request)
        or http_request
        or request
    if type(fn) ~= "function" then return false end
    return safe(function() fn(opts); return true end) == true
end

local function hook(text, force)
    if not F.HookURL or F.HookURL == "" then return end
    if not force and (os.clock() - lastHook) < 2 then return end
    lastHook = os.clock()
    local body = safe(function()
        return HttpS:JSONEncode({ content = "**PulseX** | " .. tostring(text) })
    end)
    if not body then return end
    httpPost(F.HookURL, body)
end

--====================== LOW CPU ======================
local lcSaved = nil

function setLowCPU(on)
    if on then
        if lcSaved then return end
        lcSaved = {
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
            if st and st.Rendering then
                st.Rendering.QualityLevel = Enum.QualityLevel.Level01
            end
        end)
        setAction("Low CPU: BAT")
    else
        if not lcSaved then return end
        safe(function() Lighting.GlobalShadows = lcSaved.shadows end)
        safe(function() Lighting.FogEnd = lcSaved.fog or 100000 end)
        safe(function() Lighting.EnvironmentDiffuseScale = lcSaved.envD or 0 end)
        safe(function() Lighting.EnvironmentSpecularScale = lcSaved.envS or 0 end)
        safe(function()
            local st = settings()
            if st and st.Rendering then
                st.Rendering.QualityLevel = Enum.QualityLevel.Level06
            end
        end)
        lcSaved = nil
        setAction("Low CPU: TAT")
    end
end

--====================== BUILD TABS ======================
-- ---------- FARM ----------
-- nut xoay vong lua chon (luu vao F[key])
local function cycle(parent, label, key, options, names, order, cb)
    local b
    local function txt()
        local raw = (names and names[F[key]]) or tostring(F[key])
        return tr(label) .. ": " .. tr(raw)
    end
    b = button(parent, txt(), function()
        local idx = table.find(options, F[key]) or 0
        F[key] = options[idx % #options + 1]
        b.Text = txt()
        if cb then safe(cb, F[key]) end
        toast(txt())
    end, order)
    uiSync["c_" .. key] = function() b.Text = txt() end
    bindLang(function() b.Text = txt() end)
    return b
end

local FARM_MODES = { "Nearest", "Name", "Quest", "Level", "Mastery" }
local FARM_MODE_TXT = {
    Nearest = "Quai gan nhat",
    Name    = "Theo ten quai",
    Quest   = "Theo Quest",
    Level   = "Theo Level",
    Mastery = "Farm Mastery",
}
local WEAPONS = { "Melee", "Sword", "Gun", "Blox Fruit" }

local pgFarm = newTab("Farm", "FARM", 1)
header(pgFarm, "AUTO FARM", 1)
toggle(pgFarm, "Auto Farm", "Farm", function(v)
    if not v then clearHold(); stopMove() end
end, 2)
cycle(pgFarm, "Che do", "FarmMode", FARM_MODES, FARM_MODE_TXT, 3, function()
    clearHold(); stopMove()
end)
cycle(pgFarm, "Vu khi danh", "Weapon", WEAPONS, nil, 4)
toggle(pgFarm, "Fast Attack (RegisterHit)", "FastAttack", nil, 5)
toggle(pgFarm, "Bring Mob (gom quai)", "BringMob", nil, 6)
toggle(pgFarm, "Auto Skill khi danh", "Skill", nil, 7)
toggle(pgFarm, "Auto Attack (danh tai cho)", "Attack", nil, 8)
toggle(pgFarm, "Auto Buso Haki", "Buso", nil, 9)
toggle(pgFarm, "Auto tang stat", "StatAuto", nil, 10)
note(pgFarm, "Gan nhat: danh moi quai quanh day | Theo ten: loc theo o ten quai | Theo Quest: farm quai cua quest dang nhan | Theo Level: tu chon bai theo level | Mastery: M1 toi X% HP roi xa skill", 11)

header(pgFarm, "CAI DAT FARM", 12)
stepper(pgFarm, "Khoang cach tim quai", "Range", 50, 50, 3000, 13)
stepper(pgFarm, "Do cao tren dau quai", "Height", 2, 0, 40, 14)
stepper(pgFarm, "Ban kinh gom quai", "BringRange", 25, 50, 500, 15)
stepper(pgFarm, "Khoang cach danh (raid/sea/boss)", "AttackDist", 2, 6, 40, 16)
textbox(pgFarm, "Loc ten quai (de trong = moi quai)", "MobName", 17, function()
    toast("Loc quai: " .. ((F.MobName ~= "" and F.MobName) or "tat ca"))
end)

header(pgFarm, "MASTERY", 18)
cycle(pgFarm, "Vu khi ket lieu", "MasteryWeapon", WEAPONS, nil, 19)
stepper(pgFarm, "Xa skill khi quai con (% HP)", "MasteryHP", 5, 5, 90, 20)
textbox(pgFarm, "Phim skill (vd: ZXCV, ZX, ZXCVF)", "SkillKeys", 21)

header(pgFarm, "QUEST", 22)
toggle(pgFarm, "Tu nhan quest (Quest / Level)", "Quest", nil, 23)
textbox(pgFarm, "Quest tuy chinh: TenQuest,So,TenQuai", "QuestOverride", 24, function()
    toast("Quest: " .. ((F.QuestOverride ~= "" and F.QuestOverride) or "theo level"))
end)
button(pgFarm, "Nhan quest ngay (dung gan NPC)", function()
    if startQuest() then toast("Da nhan quest") else toast("Nhan quest that bai") end
end, 25)
button(pgFarm, "Ghi vi tri NPC quest = vi tri dang dung", function()
    local r = hrp()
    if r then questNPCPos = r.Position; toast("Da ghi vi tri NPC quest") end
end, 26)
note(pgFarm, "Lan dau: bay toi NPC quest roi bam 'Nhan quest ngay'. Script nho vi tri NPC, het quest tu bay ve nhan lai.", 27)

header(pgFarm, "KHAC", 28)
button(pgFarm, "Toi quai gan nhat", function()
    local m = nearestMob(6000, "")
    if m then
        moveTo(m.Position)
        setAction("Bay toi quai")
        toast("Bay toi quai gan nhat")
    else
        toast("Khong tim thay quai trong tam")
    end
end, 29)
local statBtn
statBtn = button(pgFarm, "Stat uu tien: " .. STATS[1], function()
    statIdx = statIdx + 1
    if statIdx > #STATS then statIdx = 1 end
    if statBtn then statBtn.Text = "Stat uu tien: " .. STATS[statIdx] end
    toast("Uu tien: " .. STATS[statIdx])
end, 30)

-- ---------- CHEST ----------
local pgChest = newTab("Chest", "CHEST", 2)
header(pgChest, "CHEST", 1)
toggle(pgChest, "Auto nhat chest", "Chest", function(v)
    if not v then stopMove() end
end, 2)
stepper(pgChest, "Delay moi chest (giay)", "ChestDelay", 2, 0, 40, 3, nil, function(v) return string.format("%.1fs", v * 0.05) end)
button(pgChest, "Toi chest gan nhat", function()
    local list = findChests(true, true)
    if list[1] then
        moveTo(list[1].pos, F.FlySpeed, nil, 0)
        setAction("Bay toi chest")
        toast("Bay toi chest gan nhat")
    else
        toast("Khong co chest trong map")
    end
end, 4)
button(pgChest, "Dem so chest", function()
    toast("Co " .. tostring(#findChests(true, true)) .. " chest kha dung")
end, 5)

header(pgChest, "DEVIL FRUIT", 6)
toggle(pgChest, "Auto nhat Devil Fruit", "Fruit", function(v)
    if not v then stopMove() end
end, 7)
stepper(pgChest, "Ban kinh tim fruit", "FruitRange", 500, 500, 10000, 8)
button(pgChest, "Toi fruit gan nhat", function()
    local f = findFruits(true)[1]
    if f then
        moveTo(f.pos)
        setAction("Bay toi fruit")
        toast("Bay toi fruit: " .. f.name)
    else
        toast("Khong thay fruit nao roi")
    end
end, 9)

-- ---------- TELEPORT ----------
local pgTP = newTab("Teleport", "BAY / TP", 3)
header(pgTP, "BAY TOI", 1)
button(pgTP, "Toi quai gan nhat", function()
    local m = nearestMob(6000)
    if m then moveTo(m.Position); setAction("Bay toi quai"); else toast("Khong thay quai") end
end, 2)
button(pgTP, "Toi chest gan nhat", function()
    local c = findChests(true)[1]
    if c then moveTo(c.pos); setAction("Bay toi chest"); else toast("Khong co chest") end
end, 3)
button(pgTP, "Toi fruit gan nhat", function()
    local f = findFruits(true)[1]
    if f then moveTo(f.pos); setAction("Bay toi fruit"); else toast("Khong thay fruit") end
end, 4)
button(pgTP, "Toi player gan nhat", function()
    local r = hrp()
    if not r then return end
    local best, bestD = nil, 1e9
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= plr and p.Character then
            local ph = p.Character:FindFirstChild("HumanoidRootPart")
            if ph then
                local d = (ph.Position - r.Position).Magnitude
                if d < bestD then best, bestD = ph, d end
            end
        end
    end
    if best then moveTo(best.Position); setAction("Bay toi player"); else toast("Khong co player khac") end
end, 5)
button(pgTP, "Ve Spawn", function()
    local pos = Vector3.new(0, 60, 0)
    safe(function()
        local sp = workspace:FindFirstChild("SpawnLocation", true)
        if sp and sp:IsA("BasePart") then pos = sp.Position end
    end)
    moveTo(pos)
    setAction("Bay ve spawn")
    toast("Bay ve spawn")
end, 6)

header(pgTP, "CAI DAT BAY", 7)
stepper(pgTP, "Toc do bay (an toan)", "FlySpeed", 20, 100, 300, 8)
stepper(pgTP, "Do cao bay mac dinh", "FlyHeight", 20, 40, 350, 9)
local modeBtn
modeBtn = button(pgTP, "Che do: Bay muot", function()
    F.TPMode = (F.TPMode == "fly") and "instant" or "fly"
    if modeBtn then
        modeBtn.Text = "Che do: " .. (F.TPMode == "fly" and "Bay muot" or "Dich chuyen tuc thi")
    end
    toast("Che do: " .. (F.TPMode == "fly" and "Bay muot" or "Dich chuyen tuc thi"))
end, 10)
toggle(pgTP, "Bay tu do (WASD + Space/Ctrl)", "Fly", function(v)
    if v then setAction("Bay tu do: WASD di chuyen, Space len, Ctrl xuong") else stopMove() end
end, 11)
button(pgTP, "Dung bay / dung di chuyen", function()
    stopMove()
    toast("Da dung bay")
end, 12)
note(pgTP, "Bay tu do chi dung duoc khi co ban phim (PC). Tren dien thoai dung nut 'Bay toi ...'", 13)

header(pgTP, "TELEPORT DAO (SEA 3)", 14)
local SEA3_ISLANDS = {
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
}
for i, isl in ipairs(SEA3_ISLANDS) do
    button(pgTP, isl[1], function()
        local pos = isl[2]
        if not pos then
            local sp = spawnPointFor("Grand Devotee") or spawnPointFor("Reef Bandit")
            pos = (sp and sp.Position)
                or findNPCPos({ "Submerged Quest Giver 1", "Submerged Quest Giver 3", "Submarine Worker" }, Vector3.new(-16270, 25, 1370))
            local subRF = RServ:FindFirstChild("RF/SubmarineTransportation", true)
            if subRF and subRF:IsA("RemoteFunction") then
                task.spawn(function()
                    safe(function() subRF:InvokeServer("Submerged") end)
                    safe(function() subRF:InvokeServer("Enter") end)
                end)
            end
        end
        moveTo(pos, F.FlySpeed, nil, 0)
        setAction((F.Lang == "en" and "Flying to " or "Bay toi ") .. isl[1])
        toast((F.Lang == "en" and "Flying to " or "Bay toi ") .. isl[1])
    end, 14 + i)
end

-- ---------- ESP ----------
local pgESP = newTab("ESP", "ESP", 4)
header(pgESP, "HIGHLIGHT", 1)
toggle(pgESP, "ESP Player (xanh duong)", "ESPPlayer", nil, 2)
toggle(pgESP, "ESP Quai (do)", "ESPMob", nil, 3)
toggle(pgESP, "ESP Chest (vang)", "ESPChest", nil, 4)
toggle(pgESP, "ESP Fruit (xanh la)", "ESPFruit", nil, 5)
toggle(pgESP, "ESP Boss (tim)", "ESPBoss", nil, 6)
toggle(pgESP, "Hien khoang cach tren dau", "ESPDist", nil, 7)
button(pgESP, "Xoa het ESP", function() clearESP(); toast("Da xoa ESP") end, 8, ACCENT2)
note(pgESP, "ESP chay theo ticker: moi loai co nhip cap nhat rieng nen khong nhay, do tut FPS.", 9)

-- ---------- MISC ----------
local pgMisc = newTab("Misc", "MISC", 5)
header(pgMisc, "NHAN VAT", 1)
stepper(pgMisc, "WalkSpeed", "Speed", 5, 16, 400, 2, function(v)
    local h = hum()
    if h and F.SpeedOn then safe(function() h.WalkSpeed = v end) end
end)
stepper(pgMisc, "JumpPower", "Jump", 5, 50, 400, 3, function(v)
    local h = hum()
    if h and F.JumpOn then safe(function() h.JumpPower = v; h.UseJumpPower = true end) end
end)
toggle(pgMisc, "Ap WalkSpeed tuy chinh", "SpeedOn", nil, 3)
toggle(pgMisc, "Ap JumpPower tuy chinh", "JumpOn", nil, 3)
toggle(pgMisc, "NoClip (xuyen tuong)", "NoClip", nil, 4)
toggle(pgMisc, "Anti AFK", "AntiAFK", nil, 5)
toggle(pgMisc, "Fullbright (sang map)", "Fullbright", function(v)
    setFullbright(v)
    toast("Fullbright: " .. (v and "BAT" or "TAT"))
end, 6)
toggle(pgMisc, "Low CPU (may yeu, do giat)", "LowCPU", function(v)
    setLowCPU(v)
    toast("Low CPU: " .. (v and "BAT" or "TAT"))
end, 7)
button(pgMisc, "Bat / tat Buso Haki", function()
    invoke("Buso")
    toast("Da doi Buso Haki")
end, 8)

header(pgMisc, "SERVER", 9)
button(pgMisc, "Rejoin server", function()
    toast("Dang rejoin...")
    safe(function() TP:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr) end)
end, 10)
button(pgMisc, "Copy JobID", function()
    safe(function() setclipboard(tostring(game.JobId)) end)
    toast("Da copy JobID")
end, 11)

header(pgMisc, "TAT SCRIPT", 12)
button(pgMisc, "STOP PulseX", function()
    for k, _ in pairs(F) do
        if type(F[k]) == "boolean" then F[k] = false end
    end
    F.Stop = true
    safe(function() RS:UnbindFromRenderStep("PulseX_Move") end)
    clearHold()
    clearESP()
    setFullbright(false)
    setLowCPU(false)
    restoreNoClip()
    stopMove()
    releaseFlightRig()
    safe(function()
        local h = hum()
        if h then
            h.WalkSpeed = 16
            h.JumpPower = 50
            h.UseJumpPower = true
        end
    end)
    safe(function()
        for _, c in ipairs(char() and char():GetDescendants() or {}) do
            if c:IsA("BasePart") then c.CanCollide = true end
        end
    end)
    toast("Da tat PulseX")
    safe(function() sg:Destroy() end)
end, 13, RED)
note(pgMisc, "Bam RightShift de an/hien UI", 14)

-- ---------- RAID ----------
local pgRaid = newTab("Raid", "RAID", 6)
header(pgRaid, "AUTO RAID", 1)
toggle(pgRaid, "Auto vao raid (tu start)", "RaidAuto", function(v)
    if v then
        if inRaid() then
            toast("Dang trong raid roi")
        else
            setAction("Dang gui lenh start raid...")
            if raidStart(F.RaidType) then
                toast("Da gui lenh start raid " .. F.RaidType)
            else
                toast("Start that bai - kiem tra chip")
            end
        end
    end
end, 2)
toggle(pgRaid, "Auto danh quai trong raid", "RaidKill", function(v)
    if not v then stopMove() end
end, 3)
local raidTypeBtn
raidTypeBtn = button(pgRaid, "Loai raid: Normal", function()
    F.RaidType = (F.RaidType == "Normal") and "Advanced" or "Normal"
    if raidTypeBtn then raidTypeBtn.Text = "Loai raid: " .. F.RaidType end
    toast("Loai raid: " .. F.RaidType)
end, 4)

header(pgRaid, "THAO TAC", 5)
button(pgRaid, "Mua chip raid", function()
    if raidBuyChip() then toast("Da gui lenh mua chip") else toast("Khong mua duoc chip") end
end, 6)
button(pgRaid, "Start Raid", function()
    if raidStart(F.RaidType) then toast("Da start raid " .. F.RaidType) else toast("Start that bai") end
end, 7)
button(pgRaid, "Leave Raid", function()
    raidLeave()
    toast("Da roi raid")
end, 8)
button(pgRaid, "Kiem tra dang trong raid", function()
    toast(inRaid() and "Dang trong raid" or "Khong trong raid")
end, 9)
button(pgRaid, "Liet ke raid co san", function()
    local l = raidList()
    if type(l) == "table" and #l > 0 then
        toast("Raid: " .. table.concat(l, ", "))
    else
        toast("Khong lay duoc danh sach raid")
    end
end, 10)
note(pgRaid, "Raid can chip. Mua chip truoc roi bam Start Raid.", 11)

-- ---------- SEA EVENT ----------
local pgSea = newTab("Sea", "SEA EVENT", 7)
header(pgSea, "SEA BEAST", 1)
toggle(pgSea, "Auto danh Sea Beast", "SeaKill", function(v)
    if not v then stopMove() end
end, 2)
stepper(pgSea, "Ban kinh tim", "SeaRange", 100, 200, 5000, 3)
button(pgSea, "Toi Sea Beast gan nhat", function()
    local b = findSeaBeast()
    if b then
        moveTo(b.Position)
        setAction("Bay toi Sea Beast")
        toast("Bay toi Sea Beast")
    else
        toast("Khong thay Sea Beast trong tam")
    end
end, 4)
button(pgSea, "Quet Sea Beast quanh day", function()
    local b, d = findSeaBeast()
    if b then
        toast("Co Sea Beast cach " .. tostring(math.floor(d or 0)) .. " studs")
    else
        toast("Khong thay con nao")
    end
end, 5)

header(pgSea, "AN TOAN", 6)
toggle(pgSea, "Auto ne khi HP thap", "SeaDodge", nil, 7)
stepper(pgSea, "HP % de ne", "SeaHP", 5, 5, 90, 8)
note(pgSea, "HP tut duoi nguong -> tu bay ra xa + tat farm de hoi mau", 9)

-- ---------- PVP ----------
local pgPvP = newTab("PvP", "PVP", 8)
header(pgPvP, "AUTO PVP", 1)
toggle(pgPvP, "Auto danh player gan nhat", "PvPAuto", function(v)
    if not v then stopMove() end
end, 2)
stepper(pgPvP, "Ban kinh", "PvPRange", 25, 50, 2000, 3)
toggle(pgPvP, "TP sau lung truoc khi danh", "PvPBehind", nil, 4)

header(pgPvP, "HANH DONG", 5)
button(pgPvP, "Toi player gan nhat", function()
    local p = nearestPlayer(3000)
    if p then
        moveTo(p.Position)
        setAction("Bay toi player")
        toast("Bay toi player")
    else
        toast("Khong co player nao")
    end
end, 6)
button(pgPvP, "TP sau lung player gan nhat", function()
    local p = nearestPlayer(3000)
    if not p then
        toast("Khong co player nao")
        return
    end
    local pos = behindPlayer(p)
    if pos then
        moveTo(pos)
        setAction("TP sau lung")
        toast("Da TP sau lung")
    else
        toast("Khong TP duoc")
    end
end, 7)
button(pgPvP, "Reset nhan vat", function()
    resetChar()
    toast("Da reset nhan vat")
end, 8)
note(pgPvP, "Chi co tac dung o khu PVP, khu an toan thi khong danh duoc", 9)

-- ---------- STATUS ----------
local pgStatus = newTab("Status", "STATUS", 9)
header(pgStatus, "THONG TIN", 1)
local statusLbl = mk("TextLabel", {
    BackgroundColor3 = BG2,
    Size = UDim2.new(1, -6, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BorderSizePixel = 0,
    Font = Enum.Font.Code,
    Text = "Dang tai...",
    TextColor3 = TXT,
    TextSize = 10,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    LayoutOrder = 2,
}, pgStatus)
corner(statusLbl, 7)
mk("UIPadding", {
    PaddingTop = UDim.new(0, 8),
    PaddingBottom = UDim.new(0, 8),
    PaddingLeft = UDim.new(0, 10),
    PaddingRight = UDim.new(0, 10),
}, statusLbl)

header(pgStatus, "SERVER", 3)
button(pgStatus, "Server hop (doi server)", function()
    toast("Dang tim server...")
    if not hopServer() then
        toast("Khong tim duoc server, thu lai sau")
    end
end, 4)
button(pgStatus, "Rejoin server hien tai", function()
    toast("Dang rejoin...")
    safe(function() TP:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr) end)
end, 5)
button(pgStatus, "Copy JobID", function()
    safe(function() setclipboard(tostring(game.JobId)) end)
    toast("Da copy JobID")
end, 6)
note(pgStatus, "Server hop chi chay khi game cho phep teleport", 7)

-- ---------- BOSS ----------
local pgBoss = newTab("Boss", "BOSS", 10)
header(pgBoss, "AUTO BOSS", 1)
toggle(pgBoss, "Auto tim + danh boss", "BossAuto", function(v)
    if not v then stopMove() end
end, 2)
stepper(pgBoss, "Ban kinh tim boss", "BossRange", 200, 500, 10000, 3)
textbox(pgBoss, "Ten boss (cach nhau dau phay, de trong = mac dinh)", "BossName", 4, function()
    toast("Loc boss: " .. ((F.BossName ~= "" and F.BossName) or "danh sach mac dinh"))
end)
button(pgBoss, "Toi boss gan nhat", function()
    local b, d = findBoss(10000)
    if b then
        moveTo(b.Position, F.FlySpeed)
        setAction("Bay toi boss")
        toast("Bay toi boss - " .. tostring(math.floor(d or 0)) .. " studs")
    else
        toast("Khong thay boss trong map")
    end
end, 5)
button(pgBoss, "Quet boss quanh day", function()
    local list = {}
    local folder = enemiesFolder()
    local r = hrp()
    if folder and r then
        for _, m in ipairs(folder:GetChildren()) do
            local hh = m:FindFirstChildOfClass("Humanoid")
            local p = m:FindFirstChild("HumanoidRootPart")
            if hh and p and hh.Health > 0 and isBossName(m.Name) then
                local d = math.floor((p.Position - r.Position).Magnitude)
                if d <= F.BossRange then list[#list + 1] = m.Name .. " (" .. d .. ")" end
            end
        end
    end
    if #list == 0 then
        toast("Khong thay boss trong " .. F.BossRange .. " studs")
    else
        if #list > 4 then list = { list[1], list[2], list[3], list[4] } end
        toast("Boss: " .. table.concat(list, " | "))
    end
end, 6)
note(pgBoss, "Mac dinh nhan dien: Gorilla King, Yeti, Ice Admiral, Cyborg, Don Swan, Dough King, Rip Indra, Kaido, Katakuri... Nhap ten rieng neu boss cua ban khac.", 7)

-- ---------- SHOP ----------
local pgShop = newTab("Shop", "SHOP", 11)
header(pgShop, "KY NANG & TIEN ICH", 1)

local gachaLbl = mk("TextLabel", {
    BackgroundColor3 = BG2,
    Size = UDim2.new(1, -4, 0, 28),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "Gacha: ...",
    TextColor3 = ACCENT,
    TextSize = 11,
    LayoutOrder = 2,
}, pgShop)
corner(gachaLbl, 8)
mk("UIStroke", { Color = BORDER, Thickness = 1, Transparency = 0.55 }, gachaLbl)

local gachaNotified = false

local function formatGachaTime(sec)
    sec = math.max(0, math.floor(sec))
    local h = math.floor(sec / 3600)
    local m = math.floor((sec % 3600) / 60)
    local s = sec % 60
    if F.Lang == "en" then
        if h > 0 then return string.format("%dh %dm %ds", h, m, s) end
        return string.format("%dm %ds", m, s)
    end
    if h > 0 then return string.format("%d gio %d phut %d giay", h, m, s) end
    return string.format("%d phut %d giay", m, s)
end

local function parseCooldownSeconds(...)
    local args = { ... }
    for _, v in ipairs(args) do
        if type(v) == "number" then
            if v > 1700000000 then
                local diff = v - os.time()
                if diff > 0 and diff <= 7200 then return diff end
            elseif v > 0 and v <= 7200 then
                return v
            end
        elseif type(v) == "string" and v ~= "" then
            local low = v:lower()
            local hh, mm, ss = low:match("(%d+):(%d+):(%d+)")
            if hh and mm and ss then
                return tonumber(hh) * 3600 + tonumber(mm) * 60 + tonumber(ss)
            end
            local m2, s2 = low:match("(%d+):(%d+)")
            if m2 and s2 then
                return tonumber(m2) * 60 + tonumber(s2)
            end
            local h = tonumber(low:match("(%d+)%s*h") or low:match("(%d+)%s*hour") or low:match("(%d+)%s*giờ") or low:match("(%d+)%s*gio")) or 0
            local m = tonumber(low:match("(%d+)%s*m") or low:match("(%d+)%s*min") or low:match("(%d+)%s*phút") or low:match("(%d+)%s*phut")) or 0
            local s = tonumber(low:match("(%d+)%s*s") or low:match("(%d+)%s*sec") or low:match("(%d+)%s*giây") or low:match("(%d+)%s*giay")) or 0
            local total = h * 3600 + m * 60 + s
            if total > 0 and total <= 7200 then return total end
        end
    end
    return nil
end

local function snapshotFruits()
    local set = {}
    for _, src in ipairs({ char(), plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if isToolKind(t, "Blox Fruit") then
                    set[t] = t.Name
                end
            end
        end
    end
    return set
end

local function findNewFruit(before)
    for _, src in ipairs({ char(), plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if isToolKind(t, "Blox Fruit") and not before[t] then
                    return t
                end
            end
        end
    end
    return nil
end

local function updateGachaLabel()
    if not gachaLbl then return end
    local rem = (F.GachaReadyUnix or 0) - os.time()
    if rem > 0 then
        gachaLbl.Text = (F.Lang == "en" and "Gacha Ready In: " or "Random Fruit sau: ") .. formatGachaTime(rem)
        gachaLbl.TextColor3 = Color3.fromRGB(255, 200, 90)
    else
        gachaLbl.Text = (F.Lang == "en" and "Gacha: Ready to Roll!" or "Random Fruit: San sang quay!")
        gachaLbl.TextColor3 = Color3.fromRGB(52, 232, 158)
    end
end
bindLang(updateGachaLabel)

local function checkGachaTime(silent)
    local ok1, r1, r2, r3 = invokeMulti("Cousin", "CheckTime")
    local rem = ok1 and parseCooldownSeconds(r1, r2, r3) or nil
    if not rem then
        local ok2, a1, a2, a3 = invokeMulti("Cousin", "Check")
        rem = ok2 and parseCooldownSeconds(a1, a2, a3) or nil
    end
    if not rem then
        local gRF = netRemote("RF/GachaNetworkRF")
        if gRF and gRF:IsA("RemoteFunction") then
            local ok3, g1, g2 = pcall(function() return gRF:InvokeServer("CheckTime") end)
            rem = ok3 and parseCooldownSeconds(g1, g2) or nil
        end
    end

    if rem and rem > 0 then
        F.GachaReadyUnix = os.time() + math.floor(rem)
        gachaNotified = false
        updateGachaLabel()
        if not silent then
            toast((F.Lang == "en" and "Gacha ready in: " or "Con ") .. formatGachaTime(rem) .. (F.Lang == "en" and "" or " nua random duoc!"))
        end
        return rem
    end

    local cached = (F.GachaReadyUnix or 0) - os.time()
    if cached > 0 then
        updateGachaLabel()
        if not silent then
            toast((F.Lang == "en" and "Gacha ready in: " or "Con ") .. formatGachaTime(cached) .. (F.Lang == "en" and "" or " nua random duoc!"))
        end
        return cached
    end

    updateGachaLabel()
    if not silent then
        toast(F.Lang == "en" and "Gacha looks ready! Click Random Fruit." or "Co ve da den gio hoac bam Random Fruit de kiem tra!", "ok")
    end
    return 0
end

local function tryRollRemote(before)
    local ok, r1, r2, r3 = invokeMulti("Cousin", "Buy")
    task.wait(0.35)
    local got = findNewFruit(before)
    if got then return "got", got.Name, nil end

    local rem = ok and parseCooldownSeconds(r1, r2, r3) or nil
    if rem and rem > 0 then return "cooldown", rem, nil end

    if r1 == true or r1 == 1 then
        return "got", "Devil Fruit", nil
    end

    local msg = (type(r1) == "string" and r1 ~= "" and r1) or (type(r2) == "string" and r2 ~= "" and r2)
    return "fail", msg or tostring(r1), nil
end

local function rollGacha()
    local before = snapshotFruits()
    local status, val = tryRollRemote(before)

    if status == "fail" then
        -- Neu dung xa Zioles (Blox Fruit Gacha), thu bay toi Zioles roi quay lai
        local r = hrp()
        local zPos = findNPCPos({ "Blox Fruit Gacha", "Zioles", "Dealer Cousin" }, Vector3.new(-5040, 315, -3030))
        if r and (zPos - r.Position).Magnitude > 250 then
            toast(F.Lang == "en" and "Flying to Zioles (Gacha NPC)..." or "Dang bay toi Zioles (Blox Fruit Gacha)...")
            moveTo(zPos, F.FlySpeed, nil, 0)
            local t0 = os.clock()
            while not F.Stop and os.clock() - t0 < 75 do
                local cr = hrp()
                if not cr or (zPos - cr.Position).Magnitude <= 22 or not Move.active then break end
                task.wait(0.2)
            end
            task.wait(0.25)
            local cr = hrp()
            if cr and (zPos - cr.Position).Magnitude <= 35 then
                status, val = tryRollRemote(before)
            end
        end
    end

    if status == "got" then
        F.GachaReadyUnix = os.time() + 7200
        gachaNotified = false
        updateGachaLabel()
        safe(saveConfig)
        toast((F.Lang == "en" and "Rolled: " or "Random ra: ") .. tostring(val) .. "!", "ok")
        if F.HookFruit then hook("Random Fruit: " .. tostring(val)) end
        return
    end

    if status == "cooldown" then
        F.GachaReadyUnix = os.time() + math.floor(val)
        gachaNotified = false
        updateGachaLabel()
        safe(saveConfig)
        toast((F.Lang == "en" and "Cooldown: " or "Con ") .. formatGachaTime(val) .. (F.Lang == "en" and "" or " nua random duoc!"), "err")
        return
    end

    -- Fallback: hoi lai thoi gian cooldown
    local rem = checkGachaTime(true)
    if rem and rem > 0 then
        toast((F.Lang == "en" and "Cooldown: " or "Con ") .. formatGachaTime(rem) .. (F.Lang == "en" and "" or " nua random duoc!"), "err")
    else
        toast("Gacha: " .. tostring(val or "Khong du Beli / dung gan Zioles"), "err")
    end
end

button(pgShop, "Random Fruit (Blox Fruit Gacha)", function()
    task.spawn(rollGacha)
end, 3)
button(pgShop, "Xem thoi gian Random Fruit", function()
    task.spawn(checkGachaTime, false)
end, 4)
toggle(pgShop, "Bao khi den gio Random Fruit", "GachaNotify", nil, 5)
button(pgShop, "Doi Xuong (Roll Bone)", function()
    invoke("Bones", "Buy", 1, 1)
    toast("Roll Bone!", "ok")
end, 6)
button(pgShop, "Mua Geppo (Nhay tren khong)", function() invoke("BuyHaki", "Geppo"); toast("Geppo!") end, 7)
button(pgShop, "Mua Buso Haki (Vu trang)", function() invoke("BuyHaki", "Buso"); toast("Buso Haki!") end, 8)
button(pgShop, "Mua Soru (Toc bien)", function() invoke("BuyHaki", "Soru"); toast("Soru!") end, 9)
button(pgShop, "Mua Ken Haki (Quan sat)", function() invoke("KenTalk", "Buy"); toast("Ken Haki!") end, 10)
button(pgShop, "Reset Stat (2500 Fragments)", function()
    task.spawn(function()
        invoke("BlackbeardReward", "Refund", "1")
        local res = invoke("BlackbeardReward", "Refund", "2")
        toast("Stat Refund: " .. tostring(res or "OK"), "ok")
    end)
end, 11)
button(pgShop, "Doi Toc (3000 Fragments)", function()
    task.spawn(function()
        invoke("BlackbeardReward", "Reroll", "1")
        local res = invoke("BlackbeardReward", "Reroll", "2")
        toast("Race Reroll: " .. tostring(res or "OK"), "ok")
    end)
end, 12)

header(pgShop, "VO THUAT (FIGHTING STYLE)", 13)
-- Map ten hien thi -> ten Tool (EN + VI) + WeaponName + NPC giao vien (Sea 3)
local STYLES = {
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

local function tryInvokeStyle(st, checkSwitched)
    local res1, res2 = nil, nil
    if st.bb then
        res1 = invoke("BlackbeardReward", st.bb, "1")
        res2 = invoke("BlackbeardReward", st.bb, "2")
        return res1, res2
    end
    res1 = invoke(st.cmd)
    task.wait(0.22)
    if not checkSwitched() then
        local chk = invoke(st.cmd, true)
        task.wait(0.1)
        res2 = invoke(st.cmd)
        if res2 == nil then res2 = chk end
    end
    if st.startArg and not checkSwitched() then
        invoke(st.cmd, st.startArg)
        task.wait(0.1)
        invoke(st.cmd)
    end
    if st.rf and not checkSwitched() then
        local rf = netRemote(st.rf)
        if rf then
            safe(function() rf:InvokeServer("Learn") end)
            safe(function() rf:InvokeServer("Equip") end)
            safe(function() rf:InvokeServer("Buy") end)
        end
    end
    return res1, res2
end

local function buyOrEquipStyle(st)
    -- 1. Neu dang co san trong tui/tren tay -> cam len ngay
    local already = findToolByNames(st.tools)
    if already then
        local h = hum()
        if h then safe(function() h:EquipTool(already) end) end
        toast((F.Lang == "en" and "Already equipped: " or "Dang co san: ") .. already.Name, "ok")
        return
    end

    local beforeTool = findTool("Melee")
    local beforeSig = toolSignature(beforeTool)

    local h = hum()
    if h then safe(function() h:UnequipTools() end) end

    local function checkSwitched()
        local byName = findToolByNames(st.tools)
        if byName then return byName end
        local curM = findTool("Melee")
        if curM and toolSignature(curM) ~= beforeSig then return curM end
        return nil
    end

    local res1, res2 = tryInvokeStyle(st, checkSwitched)
    local got = nil
    for _ = 1, 5 do
        got = checkSwitched()
        if got then break end
        task.wait(0.1)
    end

    -- 2. Neu server tu choi doi tu xa -> tu bay toi NPC vo thuat roi doi lai
    if not got and st.npcs then
        local r = hrp()
        local npcPos = findNPCPos(st.npcs, st.pos)
        if r and npcPos and (npcPos - r.Position).Magnitude > 30 then
            toast((F.Lang == "en" and "Flying to NPC for " or "Dang bay toi NPC ") .. st.label .. "...")
            moveTo(npcPos, F.FlySpeed, nil, 0)
            local t0 = os.clock()
            while not F.Stop and os.clock() - t0 < 75 do
                local cr = hrp()
                if not cr or (npcPos - cr.Position).Magnitude <= 22 or not Move.active then break end
                task.wait(0.2)
            end
            task.wait(0.25)
            local cr = hrp()
            if cr and (npcPos - cr.Position).Magnitude <= 35 then
                res1, res2 = tryInvokeStyle(st, checkSwitched)
                for _ = 1, 10 do
                    got = checkSwitched()
                    if got then break end
                    task.wait(0.1)
                end
            end
        end
    end

    if got then
        local h2 = hum()
        if h2 then safe(function() h2:EquipTool(got) end) end
        toast((F.Lang == "en" and "Switched to: " or "Da doi vo: ") .. got.Name, "ok")
        return
    end

    local raw = (type(res2) == "string" and res2 ~= "" and res2)
        or (type(res1) == "string" and res1 ~= "" and res1)
        or tostring(res2 ~= nil and res2 or res1)
    safe(function() print("[PulseX Shop]", st.label, "res1=", res1, "res2=", res2) end)
    toast(st.label .. " -> " .. raw, "err")
end

for i, st in ipairs(STYLES) do
    button(pgShop, st.label, function()
        task.spawn(buyOrEquipStyle, st)
    end, 13 + i)
end

header(pgShop, "NPC VO THUAT (SEA 3)", 28)
local STYLE_NPCS = {
    { "NPC Vo (Castle on the Sea)", { "Martial Arts Master", "Dark Step Teacher" }, Vector3.new(-5035, 315, -2980) },
    { "Uzoth (Dragon Talon - Hydra)", { "Uzoth" }, Vector3.new(5670, 1045, -638) },
    { "Godhuman / Electric Claw (Turtle)", { "Ancient Monk", "Previous Hero" }, Vector3.new(-12550, 338, -7500) },
    { "Shafi (Sanguine Art - Tiki)", { "Shafi" }, Vector3.new(-16518, 10, 1045) },
}
for i, npc in ipairs(STYLE_NPCS) do
    button(pgShop, npc[1], function()
        local pos = findNPCPos(npc[2], npc[3])
        moveTo(pos, F.FlySpeed, nil, 0)
        setAction((F.Lang == "en" and "Flying to " or "Bay toi ") .. npc[1])
        toast((F.Lang == "en" and "Flying to " or "Bay toi ") .. npc[1])
    end, 28 + i)
end

-- ---------- CONFIG ----------
local pgCfg = newTab("Config", "CONFIG", 12)
header(pgCfg, "LUU / TAI CAU HINH", 1)
local langBtn = button(pgCfg, "Ngon ngu: Tieng Viet (Bam de doi EN)", switchLanguage, 2, ACCENT2)
bindLang(function()
    langBtn.Text = (F.Lang == "en") and "Language: English (Click for VI)" or "Ngon ngu: Tieng Viet (Bam de doi EN)"
end)
button(pgCfg, "Luu cau hinh hien tai", function()
    local how = saveConfig()
    if how == "file" then
        toast((F.Lang == "en" and "Saved to " or "Da luu ra file ") .. CONFIG_FILE, "ok")
    elseif how == "memory" then
        toast(F.Lang == "en" and "Saved to memory" or "Da luu tam (executor khong cho ghi file)")
    else
        toast(F.Lang == "en" and "Save failed" or "Khong luu duoc cau hinh", "err")
    end
end, 3)
button(pgCfg, "Tai cau hinh da luu", function()
    if loadConfig() then
        toast(F.Lang == "en" and "Config loaded!" or "Da tai cau hinh", "ok")
    else
        toast(F.Lang == "en" and "No saved config" or "Chua co cau hinh nao", "err")
    end
end, 4)
button(pgCfg, "Xoa cau hinh da luu", function()
    local done = false
    if type(delfile) == "function" then
        done = safe(function() delfile(CONFIG_FILE); return true end) == true
    end
    if getgenv then getgenv()[CONFIG_KEY] = nil; done = true end
    toast(done and (F.Lang == "en" and "Config deleted" or "Da xoa cau hinh") or "Error")
end, 5, RED)

header(pgCfg, "WEBHOOK DISCORD", 5)
textbox(pgCfg, "Dan URL webhook Discord vao day", "HookURL", 6)
toggle(pgCfg, "Bao khi nhat duoc Devil Fruit", "HookFruit", nil, 7)
toggle(pgCfg, "Bao khi nhan vat chet", "HookDeath", nil, 8)
toggle(pgCfg, "Bao khi len level", "HookLevel", nil, 9)
button(pgCfg, "Gui thu webhook", function()
    if not F.HookURL or F.HookURL == "" then toast("Chua co URL webhook"); return end
    hook("Test webhook tu PulseX v4.5", true)
    toast("Da gui thu (khong thay gi = executor chan POST)")
end, 10)
note(pgCfg, "Webhook can executor ho tro request / http_request. Velocity PC co the chan POST, luc do se khong thay tin nhan nao.", 11)

showPage("Farm")

--====================== HIDE / SHOW & PULSE FX ======================
local uiVisible = false
local FloatBtn = mk("TextButton", {
    BackgroundColor3 = BG2,
    Position = UDim2.new(0, 14, 0, 140),
    Size = UDim2.new(0, 46, 0, 46),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBlack,
    Text = "PX",
    TextColor3 = ACCENT,
    TextSize = 14,
    AutoButtonColor = false,
    Visible = false,
}, sg)
corner(FloatBtn, 23)
local FloatStroke = mk("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2, Transparency = 0.15 }, FloatBtn)
local FloatGrad = pulseGrad(FloatStroke, 45)

-- Keo tha nut noi PX (phan biet keo vs bam)
local fDrag, fMoved, fStart, fPos = false, false, nil, nil
FloatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        fDrag = true
        fMoved = false
        fStart = input.Position
        fPos = FloatBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then fDrag = false end
        end)
    end
end)
UIS.InputChanged:Connect(function(input)
    if fDrag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - fStart
        if d.Magnitude > 5 then fMoved = true end
        FloatBtn.Position = UDim2.new(fPos.X.Scale, fPos.X.Offset + d.X, fPos.Y.Scale, fPos.Y.Offset + d.Y)
    end
end)

local function setVisible(v)
    if v == uiVisible then return end
    uiVisible = v
    if v then
        FloatBtn.Visible = false
        Main.Visible = true
        scr.Scale = baseScale * 0.88
        tw(scr, 0.24, { Scale = baseScale }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    else
        local t = tw(scr, 0.16, { Scale = baseScale * 0.88 }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        t.Completed:Connect(function()
            if not uiVisible then
                Main.Visible = false
                FloatBtn.Visible = true
            end
        end)
    end
end

FloatBtn.MouseButton1Click:Connect(function()
    if fMoved then return end
    setVisible(true)
end)

HideBtn.MouseButton1Click:Connect(function()
    setVisible(false)
    toast("Da an UI - bam RightShift hoac nut PX de mo lai")
end)
CloseBtn.MouseButton1Click:Connect(function()
    setVisible(false)
    toast("Da an UI - bam RightShift hoac nut PX de mo lai")
end)

safe(function()
    UIS.InputBegan:Connect(function(input, gpe)
        if input.KeyCode == Enum.KeyCode.RightShift then
            setVisible(not uiVisible)
        end
    end)
end)

-- Vong lap hieu ung neon nhe (xoay vien gradient + cham Pulse Dot nhap nhay)
task.spawn(function()
    local rot = 0
    local pulse = 0
    while not F.Stop and sg and sg.Parent do
        rot = (rot + 2) % 360
        pulse = pulse + 0.12
        if Main.Visible then
            safe(function()
                MainGrad.Rotation = rot
                PulseDot.BackgroundTransparency = 0.15 + 0.45 * (0.5 + 0.5 * math.sin(pulse))
            end)
        elseif FloatBtn.Visible then
            safe(function() FloatGrad.Rotation = rot end)
        end
        task.wait(0.04)
    end
end)

--====================== RESPAWN HOOK ======================
local noClipApplied = false

local function bindChar(c)
    if not c then return end
    local h = c:WaitForChild("Humanoid", 10)
    if h then
        safe(function()
            h.Died:Connect(function()
                if F.HookDeath then
                    hook("Nhan vat da chet | Level " .. tostring(statValue("Level")))
                end
            end)
        end)
    end
end

if plr.Character then
    task.spawn(function() safe(bindChar, plr.Character) end)
end

safe(function()
    plr.CharacterAdded:Connect(function(c)
        task.wait(1)
        stopMove()
        noClipApplied = false
        origCollide = {}
        local h = hum()
        if h then
            if F.SpeedOn then safe(function() h.WalkSpeed = F.Speed end) end
            if F.JumpOn then safe(function() h.JumpPower = F.Jump; h.UseJumpPower = true end) end
        end
        clearHold()
        task.spawn(function() safe(bindChar, c) end)
        setAction("Da hoi sinh - tiep tuc")
    end)
end)

--====================== RENDERSTEPPED & STEPPED (movement + noclip) ======================
-- Chay o RenderPriority.Character (truoc Camera update = 200) -> camera bam theo muot 0 giat
safe(function() RS:UnbindFromRenderStep("PulseX_Move") end)
local boundOK = safe(function()
    RS:BindToRenderStep("PulseX_Move", Enum.RenderPriority.Character.Value, function(dt)
        if F.Stop then return end
        safe(stepMove, dt)
    end)
    return true
end)
if not boundOK then
    safe(function()
        RS.Heartbeat:Connect(function(dt)
            if F.Stop then return end
            safe(stepMove, dt)
        end)
    end)
end

safe(function()
    RS.Stepped:Connect(function()
        if F.Stop then return end
        local need = F.NoClip or Move.target ~= nil or Hold.part ~= nil or F.Fly
        if need then
            applyNoClip()
        elseif noclipActive then
            restoreNoClip()
        end
    end)
end)

--====================== SKILL / ATTACK ======================
local skillKeys = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V }
local skillIdx = 0

local function doSkill(kind)
    local c = char()
    if not c then return end
    equipTool(kind)
    local keys = {}
    for ch in tostring(F.SkillKeys or "ZXCV"):upper():gmatch("[ZXCVF]") do
        keys[#keys + 1] = Enum.KeyCode[ch]
    end
    if #keys == 0 then return end
    skillIdx = skillIdx % #keys + 1
    pressKey(keys[skillIdx])
end

-- ten quai muc tieu theo che do farm
local function farmWant()
    local m = F.FarmMode
    if m == "Name" or m == "Mastery" then return F.MobName or "" end
    if m == "Quest" then
        local q = questMobFromUI()
        if q then return q end
        local cq = currentQuest()
        return cq and cq[2] or ""
    end
    if m == "Level" then
        if hasQuest() then
            local q = questMobFromUI()
            if q then return q end
        end
        local cq = currentQuest()
        local lvl = safe(function() return plr.Data.Level.Value end) or 0
        if not F.Quest and tostring(F.QuestOverride or "") == "" and lvl >= 2750 then
            local hi = bestSpawnMobForLevel(lvl)
            if hi then return hi end
        end
        return cq and cq[2] or ""
    end
    return ""
end

-- het quest -> bay ve NPC (neu da biet vi tri) roi nhan lai
local questTick = 0
local function handleQuest(r)
    if hasQuest() then return false end
    if os.clock() - questTick < 3 then return false end
    local cq = currentQuest()
    local npcPos = resolveQuestNPCPos(cq) or questNPCPos
    if npcPos and (npcPos - r.Position).Magnitude > 25 then
        clearHold()
        if not Move.target then moveTo(npcPos, F.FlySpeed) end
        setAction("Het quest - bay ve NPC quest")
        return true
    end
    questTick = os.clock()
    if Move.target then stopMove() end
    startQuest()
    return false -- nhan xong (hoac loi) van farm tiep
end

local function farmStep(r)
    -- tu nhan quest (che do Quest / Level)
    if F.Quest and (F.FarmMode == "Quest" or F.FarmMode == "Level") then
        if handleQuest(r) then return end
    end

    local want = farmWant()
    local cq = currentQuest()
    local rng = (want ~= "") and math.max(F.Range, 3000) or F.Range
    local part, model = nearestMob(rng, want)

    if not part then
        clearHold()
        if enterSubmergedIfNeeded(r, want) then return end
        local sp = spawnPointFor(want) or (cq and spawnPointFor(cq[2]))
        if sp and not Move.target then
            moveTo(sp.Position, F.FlySpeed, nil, F.Height)
            setAction("Bay toi bai quai: " .. want)
        elseif not sp then
            setAction("Khong thay quai" .. (want ~= "" and (": " .. want) or " trong tam"))
        end
        return
    end

    local dist = (part.Position - r.Position).Magnitude
    if dist > F.Height + 25 then
        clearHold()
        if not Move.target then
            moveTo(part.Position, F.FlySpeed, function()
                local p2 = nearestMob(rng, want)
                return p2 and p2.Position or nil
            end, F.Height)
            setAction("Bay toi " .. model.Name .. " - con " .. math.floor(dist) .. " studs")
        end
        return
    end

    if Move.target then stopMove() end
    Hold.part, Hold.model = part, model
    if F.BringMob then bringMobs(model) end

    if F.FarmMode == "Mastery" then
        local mh = model:FindFirstChildOfClass("Humanoid")
        local pct = (mh and mh.MaxHealth > 0) and (mh.Health / mh.MaxHealth * 100) or 100
        if pct <= F.MasteryHP then
            setAction("Mastery - xa skill " .. F.MasteryWeapon .. " (" .. math.floor(pct) .. "%)")
            doSkill(F.MasteryWeapon)
        else
            setAction("Mastery - danh M1 (" .. math.floor(pct) .. "%)")
            doAttack(F.Weapon)
        end
    else
        setAction("Dang danh " .. model.Name)
        doAttack(F.Weapon)
        if F.Skill then doSkill(F.Weapon) end
    end
end

--====================== MAIN LOOP ======================
task.spawn(function()
    local statTick = 0
    local statusTick = 0
    local busoTick = 0
    local lastLvl = nil
    local fruitNoti = {}

    while not F.Stop do
        local ok = pcall(function()
            -- speed / jump giu nguyen sau respawn
            local h = hum()
            if h then
                if F.SpeedOn and math.abs(h.WalkSpeed - F.Speed) > 0.5 then h.WalkSpeed = F.Speed end
                if F.JumpOn and math.abs(h.JumpPower - F.Jump) > 0.5 then
                    safe(function() h.JumpPower = F.Jump; h.UseJumpPower = true end)
                end
            end

            -- noclip da duoc giu lien tuc trong RS.Stepped khi bay/farm/bat NoClip

            local r = hrp()

            -- AUTO BUSO (1.5s / lan)
            if F.Buso and os.clock() - busoTick > 1.5 then
                busoTick = os.clock()
                local c = char()
                if c and not c:FindFirstChild("HasBuso") then invoke("Buso") end
            end

            -- UU TIEN: ne HP thap > boss > fruit > farm > chest
            local dodging = F.SeaDodge and r and hpPercent() < F.SeaHP and findSeaBeast() ~= nil
            local bossHere = F.BossAuto and r and findBoss(F.BossRange) ~= nil
            local fruitHere = false
            if F.Fruit and r then
                local f0 = findFruits()[1]
                fruitHere = f0 ~= nil and (f0.pos - r.Position).Magnitude < F.FruitRange
            end
            local busy = dodging or bossHere or fruitHere
            if busy and Hold.part then clearHold() end

            -- FARM
            if F.Farm and r and not busy then
                farmStep(r)
                busy = true
            elseif F.Attack then
                setAction("Auto attack")
                doAttack()
                if F.Skill then doSkill() end
            elseif F.Skill then
                doSkill()
                setAction("Farm skill")
            end

            -- CHEST
            if F.Chest and r and not busy then
                local list = findChests()
                local target = nil
                for _, c in ipairs(list) do
                    if not isBlacklisted(c.pos) then
                        target = c
                        break
                    end
                end
                if target then
                    busy = true
                    local dist = (target.pos - r.Position).Magnitude
                    if dist > 12 then
                        if not Move.target then
                            moveTo(target.pos, F.FlySpeed, nil, 0)
                            setAction("Bay toi chest - con " .. tostring(math.floor(dist)) .. " studs")
                        end
                    else
                        if Move.target then stopMove() end
                        setAction("Dang nhat chest")
                        openChest(target)
                        task.wait(math.max(0.15, F.ChestDelay * 0.05))
                    end
                else
                    setAction("Khong con chest (dang cho respawn)")
                end
            end

            -- FRUIT
            if F.Fruit and r and not dodging and not bossHere then
                local f = nil
                for _, item in ipairs(findFruits()) do
                    if (item.pos - r.Position).Magnitude < F.FruitRange and not isBlacklisted(item.pos) then
                        f = item
                        break
                    end
                end
                if f then
                    if (f.pos - r.Position).Magnitude > 8 then
                        if not Move.target then
                            moveTo(f.pos, F.FlySpeed, nil, 0)
                            setAction("Bay toi fruit: " .. f.name)
                        end
                    else
                        if Move.target then stopMove() end
                        safe(function() r.CFrame = CFrame.new(f.pos) end)
                        if F.HookFruit and not fruitNoti[f.name] then
                            fruitNoti[f.name] = true
                            hook("Nhat duoc Devil Fruit: " .. tostring(f.name))
                        end
                    end
                end
            end

            -- QUEST: da chuyen vao farmStep (tu nhan lai khi het quest)

            -- STAT (throttle 1s/lan)
            statTick = statTick + 1
            if F.StatAuto and statTick % 5 == 0 then
                invoke("AddPoint", STATS[statIdx], 1)
            end

            -- RAID KILL
            if F.RaidKill and r and not busy then
                local t = nearestMob(F.Range)
                if t then
                    busy = true
                    local dist = (t.Position - r.Position).Magnitude
                    if dist > F.AttackDist then
                        if not Move.target then
                            moveTo(t.Position, F.FlySpeed, nil, F.Height)
                            setAction("Raid - bay toi quai con " .. tostring(math.floor(dist)))
                        end
                    else
                        if Move.target then stopMove() end
                        setAction("Raid - dang danh quai")
                        doAttack()
                        if F.Skill then doSkill() end
                    end
                end
            end

            -- SEA BEAST
            if F.SeaKill and r and not busy then
                local b = findSeaBeast()
                if b then
                    busy = true
                    local dist = (b.Position - r.Position).Magnitude
                    if dist > F.AttackDist then
                        if not Move.target and not isBlacklisted(b.Position) then
                            moveTo(b.Position, F.FlySpeed, nil, F.Height)
                            setAction("Bay toi Sea Beast con " .. tostring(math.floor(dist)))
                        end
                    else
                        if Move.target then stopMove() end
                        setAction("Dang danh Sea Beast")
                        doAttack()
                        if F.Skill then doSkill() end
                    end
                end
            end

            -- SEA DODGE (HP thap -> bay ra xa bang toc do an toan)
            if dodging then
                local b = findSeaBeast()
                if b and not Move.target then
                    local dir = (r.Position - b.Position)
                    if dir.Magnitude < 1 then dir = Vector3.new(0, 1, 0) end
                    local away = r.Position + dir.Unit * 140
                    moveTo(away, F.FlySpeed, nil, 15)
                    setAction("HP thap - dang ne!")
                end
            end

            -- PVP
            if F.PvPAuto and r and not busy then
                local p, pd = nearestPlayer(F.PvPRange)
                if p then
                    if F.PvPBehind and pd > 12 then
                        local pos = behindPlayer(p)
                        if pos and not Move.target then
                            moveTo(pos, F.FlySpeed)
                            setAction("TP sau lung player")
                        end
                    elseif pd > F.AttackDist then
                        if not Move.target then
                            moveTo(p.Position, F.FlySpeed)
                            setAction("Bay toi player con " .. tostring(math.floor(pd)))
                        end
                    else
                        if Move.target then stopMove() end
                        setAction("Dang danh player")
                        doAttack()
                        if F.Skill then doSkill() end
                    end
                else
                    setAction("Khong co player trong tam")
                end
            end

            -- BOSS
            if F.BossAuto and r and not dodging then
                local b, bd = findBoss(F.BossRange)
                if b then
                    local dist = (b.Position - r.Position).Magnitude
                    if dist > F.AttackDist then
                        if not Move.target and not isBlacklisted(b.Position) then
                            moveTo(b.Position, F.FlySpeed, function()
                                local b2 = findBoss(F.BossRange)
                                return b2 and b2.Position or nil
                            end)
                            setAction("Bay toi boss - con " .. tostring(math.floor(dist)))
                        end
                    else
                        if Move.target then stopMove() end
                        setAction("Dang danh boss")
                        doAttack()
                        if F.Skill then doSkill() end
                    end
                else
                    setAction("Khong thay boss trong tam")
                end
            end

            -- STATUS & GACHA TIMER (moi ~0.5s)
            statusTick = statusTick + 1
            if statusTick % 5 == 0 then
                updateGachaLabel()
                if F.GachaNotify and (F.GachaReadyUnix or 0) > 0 and os.time() >= F.GachaReadyUnix and not gachaNotified then
                    gachaNotified = true
                    F.GachaReadyUnix = 0
                    updateGachaLabel()
                    toast(F.Lang == "en" and "Blox Fruit Gacha is READY!" or "Den gio Random Fruit roi!", "ok")
                    if F.HookFruit then hook("Blox Fruit Gacha is READY!") end
                end
                local lvl  = statValue("Level")
                if F.HookLevel and lvl and lastLvl and tonumber(lvl) and tonumber(lastLvl)
                   and tonumber(lvl) > tonumber(lastLvl) then
                    hook("Len level: " .. tostring(lastLvl) .. " -> " .. tostring(lvl))
                end
                if lvl then lastLvl = lvl end
                local beli = statValue("Beli")
                local frag = statValue("Fragments")
                local pg2  = pingValue()
                local cnt  = #Players:GetPlayers()
                local jid  = tostring(game.JobId)
                if #jid > 10 then jid = jid:sub(1, 10) .. "..." end
                local pos  = "?"
                if r then
                    pos = string.format("%.0f, %.0f, %.0f", r.Position.X, r.Position.Y, r.Position.Z)
                end
                statusLbl.Text = string.format(
                    "Level      : %s\nBeli       : %s\nFragments  : %s\nPing       : %s ms\nPlayers    : %s\nJobID      : %s\nVi tri     : %s\nTrang thai : %s",
                    tostring(lvl), tostring(beli), tostring(frag), tostring(pg2),
                    tostring(cnt), jid, pos, tostring(F.Action)
                )
            end

            -- ESP: ticker, moi module co interval rieng
            tickESP()
        end)

        task.wait(F.Farm and 0.1 or 0.2)
    end
end)

--====================== ANTI AFK ======================
safe(function()
    plr.Idled:Connect(function()
        if F.AntiAFK then
            VU:CaptureController()
            VU:ClickButton2(Vector2.new())
        end
    end)
end)

--====================== STARTUP PULSE INTRO ======================
local function playIntro()
    local overlay = mk("Frame", {
        BackgroundColor3 = Color3.fromRGB(6, 8, 14),
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        ZIndex = 50,
    }, sg)

    local function spawnRing(col, delayT, maxSz, dur)
        task.delay(delayT or 0, function()
            if not overlay or not overlay.Parent then return end
            local ring = mk("Frame", {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0, 36, 0, 36),
                ZIndex = 51,
            }, overlay)
            corner(ring, 999)
            local st = mk("UIStroke", { Color = col, Thickness = 2.6, Transparency = 0 }, ring)
            tw(ring, dur or 0.9, { Size = UDim2.new(0, maxSz or 300, 0, maxSz or 300) }, Enum.EasingStyle.Expo)
            tw(st, dur or 0.9, { Transparency = 1, Thickness = 0.5 }, Enum.EasingStyle.Quad)
            task.delay((dur or 0.9) + 0.05, function() safe(function() ring:Destroy() end) end)
        end)
    end

    local card = mk("Frame", {
        BackgroundColor3 = BG,
        BackgroundTransparency = 0.05,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 270, 0, 138),
        BorderSizePixel = 0,
        ZIndex = 52,
    }, overlay)
    corner(card, 14)
    local cScale = mk("UIScale", { Scale = 0.6 }, card)
    local cStroke = mk("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.8, Transparency = 0.1 }, card)
    pulseGrad(cStroke, 30)

    local badge = mk("Frame", {
        BackgroundColor3 = Color3.new(1, 1, 1),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 14),
        Size = UDim2.new(0, 42, 0, 42),
        BorderSizePixel = 0,
        ZIndex = 53,
    }, card)
    corner(badge, 12)
    pulseGrad(badge, 45)
    mk("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Font = Enum.Font.GothamBlack,
        Text = "PX",
        TextColor3 = BG,
        TextSize = 18,
        ZIndex = 54,
    }, badge)

    local title = mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 62),
        Size = UDim2.new(1, 0, 0, 24),
        Font = Enum.Font.GothamBlack,
        Text = "P U L S E  X",
        TextColor3 = TXT,
        TextTransparency = 1,
        TextSize = 18,
        ZIndex = 53,
    }, card)

    local sub = mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 86),
        Size = UDim2.new(1, 0, 0, 16),
        Font = Enum.Font.GothamMedium,
        Text = "BLOX FRUITS  •  v4.5",
        TextColor3 = ACCENT,
        TextTransparency = 1,
        TextSize = 10,
        ZIndex = 53,
    }, card)

    local bootLbl = mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 121),
        Size = UDim2.new(1, 0, 0, 14),
        Font = Enum.Font.Code,
        Text = F.Lang == "en" and "Initializing PulseX Core..." or "Dang khoi tao loi PulseX...",
        TextColor3 = MUTED,
        TextTransparency = 1,
        TextSize = 9,
        ZIndex = 53,
    }, card)

    local barBg = mk("Frame", {
        BackgroundColor3 = BG3,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 108),
        Size = UDim2.new(0, 210, 0, 6),
        BorderSizePixel = 0,
        ZIndex = 53,
    }, card)
    corner(barBg, 3)

    local barFill = mk("Frame", {
        BackgroundColor3 = Color3.new(1, 1, 1),
        Size = UDim2.new(0, 0, 1, 0),
        BorderSizePixel = 0,
        ZIndex = 54,
    }, barBg)
    corner(barFill, 3)
    pulseGrad(barFill, 0)

    -- Chay chuoi hieu ung PulseX (~1.7s)
    tw(overlay, 0.25, { BackgroundTransparency = 0.42 })
    tw(cScale, 0.42, { Scale = 1 }, Enum.EasingStyle.Back)
    spawnRing(ACCENT, 0.04, 340, 0.95)
    spawnRing(ACCENT2, 0.20, 290, 0.9)
    spawnRing(ACCENT, 0.38, 240, 0.85)
    task.wait(0.18)
    tw(title, 0.32, { TextTransparency = 0 })
    tw(sub, 0.36, { TextTransparency = 0 })
    tw(bootLbl, 0.3, { TextTransparency = 0 })
    tw(barFill, 0.55, { Size = UDim2.new(0.55, 0, 1, 0) }, Enum.EasingStyle.Quad)
    task.wait(0.52)
    bootLbl.Text = F.Lang == "en" and "Loading Modules (VI / EN)..." or "Dang nap Module (VI / EN)..."
    tw(barFill, 0.5, { Size = UDim2.new(1, 0, 1, 0) }, Enum.EasingStyle.Quint)
    task.wait(0.52)
    bootLbl.Text = F.Lang == "en" and "System Online!" or "San sang hoat dong!"
    bootLbl.TextColor3 = Color3.fromRGB(52, 232, 158)
    task.wait(0.18)

    -- Song xung kich cuoi -> mo cua so chinh
    spawnRing(ACCENT, 0, 440, 0.65)
    tw(cScale, 0.26, { Scale = 1.12 }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
    tw(card, 0.24, { BackgroundTransparency = 1 })
    tw(title, 0.2, { TextTransparency = 1 })
    tw(sub, 0.2, { TextTransparency = 1 })
    tw(bootLbl, 0.2, { TextTransparency = 1 })
    tw(cStroke, 0.2, { Transparency = 1 })
    tw(overlay, 0.32, { BackgroundTransparency = 1 })
    task.wait(0.24)
    setVisible(true)
    task.wait(0.3)
    safe(function() overlay:Destroy() end)
end

--====================== START ======================
setAction("PulseX v4.5")
task.spawn(function()
    safe(playIntro)
    toast(F.Lang == "en" and "PulseX v4.5 - Ready!" or "PulseX v4.5 - San sang!", "ok")
    task.wait(1)
    safe(checkGachaTime, true)
end)
safe(function() print("[PulseX] v4.5 loaded OK") end)
