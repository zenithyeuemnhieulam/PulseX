--[[
=====================================================================
    PulseX  v4.7   |   Blox Fruits        (21/12/2026)
    ---------------------------------------------------------------
    - Khong Rayfield / khong Drawing / khong loadstring
    - Chay: Velocity, Volcano, Solara, Delta, Fluxus, Arceus X, CodeX, Hydrogen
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

local PX = {}

local function safe(fn, ...)
    local ok, res = pcall(fn, ...)
    if ok then return res end
    return nil
end

safe(function() print("[PulseX] Booting v4.7...") end)

if not safe(function() return game:IsLoaded() end) then
    safe(function() game.Loaded:Wait() end)
end

--====================== SERVICES ======================
function PX.svc(name)
    return safe(function() return game:GetService(name) end)
        or safe(function() return game:FindService(name) end)
end

local Players    = PX.svc("Players")
local UIS        = PX.svc("UserInputService")
local RS         = PX.svc("RunService")
local TS         = PX.svc("TweenService")
local Lighting   = PX.svc("Lighting")
local VU         = PX.svc("VirtualUser")
local TP         = PX.svc("TeleportService")
local VIM        = PX.svc("VirtualInputManager")
local RServ      = PX.svc("ReplicatedStorage")
local CollS      = PX.svc("CollectionService")

local plr = Players and Players.LocalPlayer or nil
if not plr and Players then
    local t0 = os.clock()
    while not plr and (os.clock() - t0) < 15 do
        task.wait(0.1)
        plr = Players.LocalPlayer
    end
end

--====================== GUI ROOT ======================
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

    for _, p in ipairs(cands) do
        PX.cleanOldGui(p)
    end
    for _, p in ipairs(cands) do
        safe(function() gui.Parent = p end)
        if gui.Parent == p then break end
    end

    -- Self-healing watchdog: if gethui/CoreGui container does not actually render (AbsoluteSize == 0), move to CoreGui/PlayerGui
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

PX.langHooks = {}
function PX.bindLang(fn)
    PX.langHooks[#PX.langHooks + 1] = fn
    safe(fn)
end
function PX.refreshLang()
    for _, fn in ipairs(PX.langHooks) do safe(fn) end
end

--====================== UI HELPERS ======================
function PX.mk(class, props, parent)
    local o = Instance.new(class)
    if props then
        for k, v in pairs(props) do o[k] = v end
    end
    if parent then o.Parent = parent end
    return o
end

function PX.corner(obj, r)
    PX.mk("UICorner", { CornerRadius = UDim.new(0, r or 6) }, obj)
end

function PX.pulseGrad(parent, rot)
    return PX.mk("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ACCENT),
            ColorSequenceKeypoint.new(0.5, ACCENT2),
            ColorSequenceKeypoint.new(1, ACCENT),
        }),
        Rotation = rot or 45,
    }, parent)
end

function PX.tw(obj, dur, props, style, dir)
    local t = TS:Create(
        obj,
        TweenInfo.new(dur or 0.2, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out),
        props
    )
    t:Play()
    return t
end

--====================== WINDOW ======================
PX.Main = PX.mk("Frame", {
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 540, 0, 360),
    ClipsDescendants = true,
    Visible = false,
}, sg)
PX.corner(PX.Main, 12)
PX.MainStroke = PX.mk("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.6, Transparency = 0.2 }, PX.Main)
PX.MainGrad = PX.pulseGrad(PX.MainStroke, 0)

-- nen glow nhe o goc tren cua so
PX.BgGlow = PX.mk("Frame", {
    BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 0.94,
    Size = UDim2.new(1, 0, 0, 120),
    BorderSizePixel = 0,
    ZIndex = 0,
}, PX.Main)
PX.mk("UIGradient", {
    Color = ColorSequence.new(ACCENT, ACCENT2),
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(1, 1),
    }),
    Rotation = 90,
}, PX.BgGlow)

PX.baseScale = 1
PX.scr = PX.mk("UIScale", { Scale = 1 }, PX.Main)
function PX.fit()
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    PX.baseScale = math.clamp(math.min(vp.X / 580, vp.Y / 400), 0.55, 1)
    if PX.Main.Visible then PX.scr.Scale = PX.baseScale end
end
PX.fit()
safe(function()
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(PX.fit)
end)

-- Title bar
PX.Top = PX.mk("Frame", {
    BackgroundColor3 = BG2,
    Size = UDim2.new(1, 0, 0, 40),
    BorderSizePixel = 0,
}, PX.Main)
PX.corner(PX.Top, 12)
PX.mk("Frame", {
    BackgroundColor3 = BG2,
    Position = UDim2.new(0, 0, 0, 26),
    Size = UDim2.new(1, 0, 0, 14),
    BorderSizePixel = 0,
}, PX.Top)

-- duong vien neon phat sang duoi title bar
PX.TopLine = PX.mk("Frame", {
    BackgroundColor3 = Color3.new(1, 1, 1),
    Position = UDim2.new(0, 0, 1, -1),
    Size = UDim2.new(1, 0, 0, 1),
    BorderSizePixel = 0,
}, PX.Top)
PX.pulseGrad(PX.TopLine, 0)

-- Logo badge PX
PX.LogoBadge = PX.mk("Frame", {
    BackgroundColor3 = Color3.new(1, 1, 1),
    Position = UDim2.new(0, 10, 0.5, -12),
    Size = UDim2.new(0, 24, 0, 24),
    BorderSizePixel = 0,
}, PX.Top)
PX.corner(PX.LogoBadge, 7)
PX.pulseGrad(PX.LogoBadge, 45)
PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 1, 0),
    Font = Enum.Font.GothamBlack,
    Text = "PX",
    TextColor3 = Color3.fromRGB(10, 12, 20),
    TextSize = 11,
}, PX.LogoBadge)

PX.TitleLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 42, 0, 0),
    Size = UDim2.new(0, 90, 1, 0),
    Font = Enum.Font.GothamBlack,
    Text = "PULSEX",
    TextColor3 = TXT,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
}, PX.Top)

PX.VerPill = PX.mk("TextLabel", {
    BackgroundColor3 = BG3,
    Position = UDim2.new(0, 114, 0.5, -9),
    Size = UDim2.new(0, 38, 0, 18),
    Font = Enum.Font.GothamBold,
    Text = "v4.7",
    TextColor3 = ACCENT,
    TextSize = 10,
}, PX.Top)
PX.corner(PX.VerPill, 9)
PX.mk("UIStroke", { Color = ACCENT, Thickness = 1, Transparency = 0.65 }, PX.VerPill)

-- Nut chuyen ngon ngu nhanh VI / EN ngay thanh tieu de
PX.LangPill = PX.mk("TextButton", {
    BackgroundColor3 = BG3,
    Position = UDim2.new(1, -120, 0.5, -12),
    Size = UDim2.new(0, 44, 0, 24),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBlack,
    Text = "VI",
    TextColor3 = ACCENT,
    TextSize = 10,
    AutoButtonColor = false,
}, PX.Top)
PX.corner(PX.LangPill, 6)
PX.mk("UIStroke", { Color = ACCENT2, Thickness = 1, Transparency = 0.45 }, PX.LangPill)
PX.LangPill.MouseEnter:Connect(function() PX.tw(PX.LangPill, 0.12, { BackgroundColor3 = HOVER }) end)
PX.LangPill.MouseLeave:Connect(function() PX.tw(PX.LangPill, 0.12, { BackgroundColor3 = BG3 }) end)

PX.HideBtn = PX.mk("TextButton", {
    BackgroundColor3 = BG3,
    Position = UDim2.new(1, -68, 0.5, -12),
    Size = UDim2.new(0, 26, 0, 24),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "—",
    TextColor3 = MUTED,
    TextSize = 13,
    AutoButtonColor = false,
}, PX.Top)
PX.corner(PX.HideBtn, 6)
PX.HideBtn.MouseEnter:Connect(function() PX.tw(PX.HideBtn, 0.14, { BackgroundColor3 = HOVER, TextColor3 = TXT }) end)
PX.HideBtn.MouseLeave:Connect(function() PX.tw(PX.HideBtn, 0.14, { BackgroundColor3 = BG3, TextColor3 = MUTED }) end)

PX.CloseBtn = PX.mk("TextButton", {
    BackgroundColor3 = BG3,
    Position = UDim2.new(1, -36, 0.5, -12),
    Size = UDim2.new(0, 26, 0, 24),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "×",
    TextColor3 = RED,
    TextSize = 16,
    AutoButtonColor = false,
}, PX.Top)
PX.corner(PX.CloseBtn, 6)
PX.CloseBtn.MouseEnter:Connect(function() PX.tw(PX.CloseBtn, 0.14, { BackgroundColor3 = RED, TextColor3 = Color3.new(1, 1, 1) }) end)
PX.CloseBtn.MouseLeave:Connect(function() PX.tw(PX.CloseBtn, 0.14, { BackgroundColor3 = BG3, TextColor3 = RED }) end)

-- Drag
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
UIS.InputChanged:Connect(function(input)
    if PX.dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - PX.dragStart
        PX.Main.Position = UDim2.new(PX.startPos.X.Scale, PX.startPos.X.Offset + d.X, PX.startPos.Y.Scale, PX.startPos.Y.Offset + d.Y)
    end
end)

-- Status bar (day cua so + cham nhip dap Pulse Dot)
PX.StatusBar = PX.mk("Frame", {
    BackgroundColor3 = BG2,
    Position = UDim2.new(0, 0, 1, -24),
    Size = UDim2.new(1, 0, 0, 24),
    BorderSizePixel = 0,
}, PX.Main)
PX.mk("Frame", {
    BackgroundColor3 = BORDER,
    BackgroundTransparency = 0.5,
    Size = UDim2.new(1, 0, 0, 1),
    BorderSizePixel = 0,
}, PX.StatusBar)

PX.PulseDot = PX.mk("Frame", {
    BackgroundColor3 = ACCENT,
    Position = UDim2.new(0, 10, 0.5, -3),
    Size = UDim2.new(0, 6, 0, 6),
    BorderSizePixel = 0,
}, PX.StatusBar)
PX.corner(PX.PulseDot, 3)

PX.StatusLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 22, 0, 0),
    Size = UDim2.new(1, -30, 1, 0),
    Font = Enum.Font.GothamMedium,
    Text = "San sang",
    TextColor3 = MUTED,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, PX.StatusBar)

function PX.setAction(s)
    F.Action = s
    safe(function() PX.StatusLbl.Text = s end)
end

--====================== TOAST ======================
PX.ToastBox = PX.mk("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -255, 0, 14),
    Size = UDim2.new(0, 242, 0, 260),
    ClipsDescendants = false,
}, sg)
PX.mk("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, PX.ToastBox)

function PX.toast(msg, kind)
    local accentCol = (kind == "err" and RED) or (kind == "ok" and Color3.fromRGB(52, 232, 158)) or ACCENT
    local holder = PX.mk("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 42),
        LayoutOrder = -math.floor(os.clock() * 100),
    }, PX.ToastBox)
    local card = PX.mk("Frame", {
        BackgroundColor3 = BG2,
        Position = UDim2.new(1, 34, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        BackgroundTransparency = 0.05,
        ClipsDescendants = true,
    }, holder)
    PX.corner(card, 9)
    local st = PX.mk("UIStroke", { Color = accentCol, Thickness = 1.1, Transparency = 0.35 }, card)
    local bar = PX.mk("Frame", {
        BackgroundColor3 = accentCol,
        Size = UDim2.new(0, 3, 1, 0),
        BorderSizePixel = 0,
    }, card)
    if not kind then PX.pulseGrad(bar, 90) end
    PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 4),
        Size = UDim2.new(1, -18, 0, 12),
        Font = Enum.Font.GothamBlack,
        Text = "PULSEX",
        TextColor3 = accentCol,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    local lbl = PX.mk("TextLabel", {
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
    local prog = PX.mk("Frame", {
        BackgroundColor3 = accentCol,
        BackgroundTransparency = 0.25,
        Position = UDim2.new(0, 0, 1, -2),
        Size = UDim2.new(1, 0, 0, 2),
        BorderSizePixel = 0,
    }, card)
    PX.tw(card, 0.28, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Quint)
    PX.tw(prog, 2.5, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)
    task.delay(2.5, function()
        safe(function()
            PX.tw(card, 0.24, { Position = UDim2.new(1, 34, 0, 0), BackgroundTransparency = 1 })
            PX.tw(lbl, 0.2, { TextTransparency = 1 })
            PX.tw(st, 0.2, { Transparency = 1 })
            task.wait(0.26)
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

--====================== TABS ======================
PX.Sidebar = PX.mk("ScrollingFrame", {
    BackgroundColor3 = BG2,
    Position = UDim2.new(0, 0, 0, 40),
    Size = UDim2.new(0, 114, 1, -64),
    BorderSizePixel = 0,
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = ACCENT,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
}, PX.Main)
PX.mk("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, PX.Sidebar)
PX.mk("UIPadding", {
    PaddingTop = UDim.new(0, 8),
    PaddingBottom = UDim.new(0, 8),
    PaddingLeft = UDim.new(0, 8),
    PaddingRight = UDim.new(0, 8),
}, PX.Sidebar)

-- duong chia doc giua sidebar va noi dung
PX.mk("Frame", {
    BackgroundColor3 = BORDER,
    BackgroundTransparency = 0.5,
    Position = UDim2.new(0, 114, 0, 40),
    Size = UDim2.new(0, 1, 1, -64),
    BorderSizePixel = 0,
}, PX.Main)

PX.Content = PX.mk("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 122, 0, 48),
    Size = UDim2.new(1, -130, 1, -78),
}, PX.Main)

PX.pages, PX.tabBtns, PX.tabBars = {}, {}, {}
PX.activeTab = nil

function PX.showPage(name)
    PX.activeTab = name
    for n, p in pairs(PX.pages) do p.Visible = (n == name) end
    for n, b in pairs(PX.tabBtns) do
        local bar = PX.tabBars[n]
        if n == name then
            PX.tw(b, 0.16, { BackgroundColor3 = HOVER, TextColor3 = ACCENT })
            if bar then PX.tw(bar, 0.18, { BackgroundTransparency = 0, Size = UDim2.new(0, 3, 0, 16) }) end
        else
            PX.tw(b, 0.16, { BackgroundColor3 = BG, TextColor3 = MUTED })
            if bar then PX.tw(bar, 0.16, { BackgroundTransparency = 1, Size = UDim2.new(0, 3, 0, 4) }) end
        end
    end
end

function PX.newTab(name, label, order)
    local b = PX.mk("TextButton", {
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
    }, PX.Sidebar)
    PX.corner(b, 7)
    PX.bindLang(function() b.Text = "  " .. tr(label) end)
    local bar = PX.mk("Frame", {
        BackgroundColor3 = ACCENT,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 3, 0.5, 0),
        Size = UDim2.new(0, 3, 0, 4),
        BorderSizePixel = 0,
    }, b)
    PX.corner(bar, 2)
    PX.tabBtns[name] = b
    PX.tabBars[name] = bar
    b.MouseEnter:Connect(function()
        if PX.activeTab ~= name then PX.tw(b, 0.12, { BackgroundColor3 = BG3, TextColor3 = TXT }) end
    end)
    b.MouseLeave:Connect(function()
        if PX.activeTab ~= name then PX.tw(b, 0.12, { BackgroundColor3 = BG, TextColor3 = MUTED }) end
    end)
    b.MouseButton1Click:Connect(function() PX.showPage(name) end)

    local pg = PX.mk("ScrollingFrame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = ACCENT,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
    }, PX.Content)
    PX.mk("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, pg)
    PX.mk("UIPadding", { PaddingBottom = UDim.new(0, 8), PaddingRight = UDim.new(0, 4) }, pg)
    PX.pages[name] = pg
    return pg
end

--====================== WIDGETS ======================
function PX.header(parent, text, order)
    local row = PX.mk("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -4, 0, 20),
        LayoutOrder = order or 1,
    }, parent)
    local bar = PX.mk("Frame", {
        BackgroundColor3 = Color3.new(1, 1, 1),
        Position = UDim2.new(0, 2, 0.5, -5),
        Size = UDim2.new(0, 3, 0, 10),
        BorderSizePixel = 0,
    }, row)
    PX.corner(bar, 2)
    PX.pulseGrad(bar, 90)
    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -12, 1, 0),
        Font = Enum.Font.GothamBlack,
        Text = tr(text),
        TextColor3 = ACCENT2,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    PX.bindLang(function() lbl.Text = tr(text) end)
end

function PX.note(parent, text, order)
    PX.mk("TextLabel", {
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

PX.uiSync = {}

function PX.toggle(parent, label, key, cb, order)
    local row = PX.mk("TextButton", {
        BackgroundColor3 = BG2,
        Size = UDim2.new(1, -4, 0, 32),
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(row, 8)
    local st = PX.mk("UIStroke", { Color = BORDER, Thickness = 1, Transparency = 0.55 }, row)

    local lbl = PX.mk("TextLabel", {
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
    PX.bindLang(function() lbl.Text = tr(label) end)

    -- Cong tac gat truot (Sliding Pill Switch)
    local track = PX.mk("Frame", {
        BackgroundColor3 = OFF,
        Position = UDim2.new(1, -48, 0.5, -10),
        Size = UDim2.new(0, 38, 0, 20),
        BorderSizePixel = 0,
    }, row)
    PX.corner(track, 10)

    local knob = PX.mk("Frame", {
        BackgroundColor3 = Color3.new(1, 1, 1),
        Position = UDim2.new(0, 3, 0.5, -7),
        Size = UDim2.new(0, 14, 0, 14),
        BorderSizePixel = 0,
    }, track)
    PX.corner(knob, 7)

    local function paint(anim)
        local on = F[key] == true
        local tCol = on and ACCENT or OFF
        local kPos = on and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
        local sCol = on and ACCENT or BORDER
        local sTr  = on and 0.45 or 0.55
        if anim then
            PX.tw(track, 0.18, { BackgroundColor3 = tCol })
            PX.tw(knob, 0.18, { Position = kPos }, Enum.EasingStyle.Back)
            PX.tw(st, 0.18, { Color = sCol, Transparency = sTr })
        else
            track.BackgroundColor3 = tCol
            knob.Position = kPos
            st.Color = sCol
            st.Transparency = sTr
        end
    end
    paint(false)

    PX.uiSync["t_" .. key] = function() paint(false) end

    row.MouseEnter:Connect(function() PX.tw(row, 0.12, { BackgroundColor3 = BG3 }) end)
    row.MouseLeave:Connect(function() PX.tw(row, 0.12, { BackgroundColor3 = BG2 }) end)
    row.MouseButton1Click:Connect(function()
        F[key] = not F[key]
        paint(true)
        if cb then safe(cb, F[key]) end
        local stTxt = F[key] and (F.Lang == "en" and "ON" or "BAT") or (F.Lang == "en" and "OFF" or "TAT")
        PX.toast(tr(label) .. ": " .. stTxt, F[key] and "ok" or nil)
    end)
    return row
end

function PX.button(parent, label, cb, order, color)
    local baseCol = color or BG3
    local b = PX.mk("TextButton", {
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
    PX.corner(b, 8)
    PX.bindLang(function()
        if EN_MAP[label] then b.Text = tr(label) end
    end)
    local st = PX.mk("UIStroke", { Color = color and color or BORDER, Thickness = 1, Transparency = 0.45 }, b)
    b.MouseEnter:Connect(function()
        if not color then PX.tw(b, 0.12, { BackgroundColor3 = HOVER }) end
        PX.tw(st, 0.12, { Color = color or ACCENT, Transparency = 0.25 })
    end)
    b.MouseLeave:Connect(function()
        PX.tw(b, 0.12, { BackgroundColor3 = baseCol })
        PX.tw(st, 0.12, { Color = color or BORDER, Transparency = 0.45 })
    end)
    b.MouseButton1Click:Connect(function() safe(cb) end)
    return b
end

function PX.stepper(parent, label, key, step, minv, maxv, order, setter, fmt)
    local row = PX.mk("Frame", {
        BackgroundColor3 = BG2,
        Size = UDim2.new(1, -4, 0, 32),
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
    }, parent)
    PX.corner(row, 8)
    PX.mk("UIStroke", { Color = BORDER, Thickness = 1, Transparency = 0.55 }, row)
    local lbl = PX.mk("TextLabel", {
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
    PX.bindLang(function() lbl.Text = tr(label) end)
    local val = PX.mk("TextLabel", {
        BackgroundColor3 = BG,
        Position = UDim2.new(1, -108, 0.5, -10),
        Size = UDim2.new(0, 46, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = fmt and fmt(F[key]) or tostring(F[key]),
        TextColor3 = ACCENT,
        TextSize = 10,
    }, row)
    PX.corner(val, 6)
    local minus = PX.mk("TextButton", {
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
    PX.corner(minus, 6)
    local plus = PX.mk("TextButton", {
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
    PX.corner(plus, 6)

    for _, btn in ipairs({ minus, plus }) do
        btn.MouseEnter:Connect(function() PX.tw(btn, 0.1, { BackgroundColor3 = ACCENT, TextColor3 = BG }) end)
        btn.MouseLeave:Connect(function() PX.tw(btn, 0.1, { BackgroundColor3 = BG3, TextColor3 = TXT }) end)
    end

    local function apply()
        F[key] = math.clamp(F[key], minv, maxv)
        val.Text = fmt and fmt(F[key]) or tostring(F[key])
        if setter then safe(setter, F[key]) end
    end
    PX.uiSync["s_" .. key] = function()
        val.Text = fmt and fmt(F[key]) or tostring(F[key])
    end
    minus.MouseButton1Click:Connect(function() F[key] = F[key] - step; apply() end)
    plus.MouseButton1Click:Connect(function() F[key] = F[key] + step; apply() end)
end

function PX.textbox(parent, placeholder, key, order, cb)
    local box = PX.mk("TextBox", {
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
    PX.corner(box, 8)
    PX.bindLang(function() box.PlaceholderText = tr(placeholder) end)
    local st = PX.mk("UIStroke", { Color = BORDER, Thickness = 1, Transparency = 0.55 }, box)
    PX.mk("UIPadding", { PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 8) }, box)
    box.Focused:Connect(function() PX.tw(st, 0.15, { Color = ACCENT, Transparency = 0.15 }) end)
    PX.uiSync["b_" .. key] = function()
        box.Text = F[key] or ""
    end
    box.FocusLost:Connect(function()
        PX.tw(st, 0.15, { Color = BORDER, Transparency = 0.55 })
        F[key] = box.Text
        if cb then safe(cb, box.Text) end
    end)
    return box
end

function PX.syncAll()
    for _, fn in pairs(PX.uiSync) do safe(fn) end
end

--====================== GAME HELPERS ======================
function PX.char() return plr.Character end
function PX.hrp()
    local c = PX.char()
    return c and c:FindFirstChild("HumanoidRootPart") or nil
end
function PX.hum()
    local c = PX.char()
    return c and c:FindFirstChildOfClass("Humanoid") or nil
end

-- tim tool theo loai (ho tro ca ToolTip tieng Anh & tieng Viet + ten vo thuat thuc te)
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
    local bp = plr:FindFirstChild("Backpack")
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
    local bp = plr:FindFirstChild("Backpack")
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
    -- khong co loai do -> cam tam tool bat ky
    if not cur then
        local bp = plr:FindFirstChild("Backpack")
        local any = bp and bp:FindFirstChildOfClass("Tool")
        if any then safe(function() h:EquipTool(any) end) end
        return any
    end
    return cur
end

function PX.findNPCPos(names, fallbackPos)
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
PX.netCache, PX.netMiss = {}, {}
function PX.netRemote(name)
    local v = PX.netCache[name]
    if v and v.Parent then return v end
    if PX.netMiss[name] and os.clock() - PX.netMiss[name] < 10 then return nil end
    v = RServ:FindFirstChild(name, true)
    PX.netCache[name] = v
    PX.netMiss[name] = (not v) and os.clock() or nil
    return v
end

function PX.enemiesFolder()
    return workspace:FindFirstChild("Enemies")
end

-- Fast attack: danh toi da 8 quai trong tam 1 luc
function PX.fastAttack(range)
    local r = PX.hrp()
    local folder = PX.enemiesFolder()
    if not r or not folder then return false end
    local ra, rh = PX.netRemote("RE/RegisterAttack"), PX.netRemote("RE/RegisterHit")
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

function PX.doAttack(kind)
    local c = PX.char()
    if not c then return end
    PX.equipTool(kind)
    if F.FastAttack and PX.fastAttack((F.Height or 10) + 50) then return end
    local tool = c:FindFirstChildOfClass("Tool")
    if tool then safe(function() tool:Activate() end) end
    safe(function()
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(800, 600)
        if VU then
            VU:CaptureController()
            VU:ClickButton1(Vector2.new(vp.X / 2, vp.Y / 2))
        end
    end)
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

-- so khop ten quai (ho tro tieng Viet DisplayName, so nhieu, bo "[Lv. xxx]" / "[Cap xxx]")
function PX.stripLevelTag(s)
    return tostring(s or ""):lower():gsub("%s*%[.-%]", ""):gsub("^%s*(.-)%s*$", "%1")
end

function PX.nameMatch(modelName, want, displayName)
    if not want or want == "" then return true end
    local b = PX.stripLevelTag(want)
    if b == "" then return false end
    local a = PX.stripLevelTag(modelName)
    if a ~= "" and (a:find(b, 1, true) ~= nil or b:find(a, 1, true) ~= nil) then
        return true
    end
    if displayName and displayName ~= "" then
        local d = PX.stripLevelTag(displayName)
        if d ~= "" and (d:find(b, 1, true) ~= nil or b:find(d, 1, true) ~= nil) then
            return true
        end
    end
    return false
end

-- blacklist: bo qua muc tieu khong toi duoc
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

-- quai gan nhat. filter = nil -> dung F.MobName ; "" -> moi quai
-- tra ve: HumanoidRootPart, Model
function PX.nearestMob(maxRange, filter, ignoreBL)
    local r = PX.hrp()
    if not r then return nil end
    local folder = PX.enemiesFolder()
    if not folder then return nil end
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

-- diem spawn quai (khi quai chua load trong tam nhin)
function PX.spawnPointFor(name)
    if not name or name == "" then return nil end
    local r = PX.hrp()
    local wo = workspace:FindFirstChild("_WorldOrigin")
    local es = wo and wo:FindFirstChild("EnemySpawns")
    if not es or not r then return nil end
    local best, bestD = nil, math.huge
    for _, s in ipairs(es:GetChildren()) do
        if s:IsA("BasePart") and PX.nameMatch(s.Name, name) then
            local d = (s.Position - r.Position).Magnitude
            if d < bestD then best, bestD = s, d end
        end
    end
    return best
end

-- gom quai cung ten ve 1 cho (uu tien neo vao Hold.anchor de khong day muc tieu chinh)
function PX.bringMobs(model)
    local folder = PX.enemiesFolder()
    local root = model and model:FindFirstChild("HumanoidRootPart")
    if not folder or not root then return end
    local targetCF = (PX.Hold.anchor and CFrame.new(PX.Hold.anchor.X, root.Position.Y, PX.Hold.anchor.Z)) or root.CFrame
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
PX.chestCache, PX.chestTime = {}, 0
PX.chestTried = {} -- [part] = os.clock() + cooldown (tranh ket 1 ruong)

function PX.isChestReady(obj, part)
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

function PX.findChests(force, includeTried)
    local now = os.clock()
    if not force and not includeTried and (now - PX.chestTime) < 0.6 then return PX.chestCache end
    if not includeTried then PX.chestTime = now end

    -- don cooldown cu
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
    PX.chestTried[entry.part] = os.clock() + 6
    PX.chestTime = 0 -- ep refresh danh sach ruong ngay sau khi nhat
    return true
end

-- fruit
PX.fruitCache, PX.fruitTime = {}, 0
function PX.findFruits(force)
    local now = os.clock()
    if not force and (now - PX.fruitTime) < 1 then return PX.fruitCache end
    PX.fruitTime = now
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
    local r = PX.hrp()
    if r then
        table.sort(out, function(a, b)
            return (a.pos - r.Position).Magnitude < (b.pos - r.Position).Magnitude
        end)
    end
    PX.fruitCache = out
    return out
end

-- (blacklist da duoc chuyen len tren truoc nearestMob)

--====================== BOSS ======================
PX.BOSS_LIST = {
    "gorilla king", "yeti", "snow lurker", "ice admiral", "thunder god",
    "cyborg", "saber expert", "magma admiral", "fishman lord", "wysper",
    "hydra leader", "kilo admiral", "captain cern", "cursed captain",
    "darkbeard", "greybeard", "longma", "soul reaper", "cake queen",
    "cake prince", "don swan", "dough king", "rip indra", "katakuri",
    "big mom", "kaido", "leviathan", "indra",
}

function PX.isBossName(name)
    local s2 = string.lower(tostring(name))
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
    if not r then return nil, nil end
    local folder = PX.enemiesFolder()
    if not folder then return nil, nil end
    local best, bestD = nil, maxRange or 4000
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

--====================== MOVEMENT (RENDERSTEPPED + ZERO-VEL + ANTI-WATER) ======================
-- v4.3:
--   * BodyVelocity(0,0,0) -> AssemblyLinearVelocity = 0 (khong bi AttributeCounterMovement / nuoc bien day nguoc)
--   * RenderStepped muot 60-144FPS theo buoc deu (khong nhay vot nhu TweenService khi lag)
--   * Tu nang do cao tranh mat nuoc bien (Y >= 55 khi bay xa) + tat trang thai Swimming khi bay
PX.flyBV        = nil
PX.origCollide  = {}
PX.noclipParts  = {}
PX.noclipChar   = nil
PX.noclipActive = false

PX.Move = {
    target = nil, speed = 220, t = 0, lastPos = nil,
    stuck = 0, active = false, reT = 0, follow = nil,
    yOffset = 0, streamT = 0, climbed = false,
}

-- Hold: giu nhan vat lo lung tren dau quai bang diem neo co dinh (khong rung lac camera khi danh M1)
PX.Hold = { part = nil, model = nil, anchor = nil, look = Vector3.new(0, 0, -1) }
function PX.clearHold()
    PX.Hold.part, PX.Hold.model, PX.Hold.anchor = nil, nil, nil
end

function PX.releaseFlightRig()
    if PX.flyBV then safe(function() PX.flyBV:Destroy() end); PX.flyBV = nil end
    local h = PX.hum()
    if h then
        safe(function()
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
            h:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
            h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        end)
    end

    PX.flyBV = safe(function()
        local bv = Instance.new("BodyVelocity")
        bv.Name = "PulseX_ZeroBV"
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        bv.P = 15000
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

-- NoClip: dung cache parts -> cuc nhe, khong gay khung FPS khi bay
function PX.applyNoClip()
    local c = PX.char()
    if not c then return end
    if c ~= PX.noclipChar or #PX.noclipParts == 0 then
        PX.refreshNoClipCache()
    end
    for i = 1, #PX.noclipParts do
        local p = PX.noclipParts[i]
        if p and p.Parent and p.CanCollide then
            p.CanCollide = false
        end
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
    PX.origCollide = {}
    PX.noclipParts = {}
    PX.noclipChar = nil
    PX.noclipActive = false
end

function PX.stopMove()
    PX.Move.target = nil
    PX.Move.follow = nil
    PX.Move.t, PX.Move.stuck, PX.Move.reT, PX.Move.streamT = 0, 0, 0, 0
    PX.Move.active = false
    PX.Move.climbed = false
    if not PX.Hold.part and not F.Fly then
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

-- bay toi 1 diem bang RenderStepped + Zero-Velocity (muot, tranh nuoc, khong bi giat lui)
function PX.moveTo(pos, speed, follow, yOffset)
    if not pos then return end
    local r = PX.hrp()
    if not r then return end
    local oy = yOffset or 0
    local dest = pos + Vector3.new(0, oy, 0)

    if F.TPMode == "instant" then
        PX.releaseFlightRig()
        safe(function()
            r.CFrame = CFrame.new(dest)
            r.AssemblyLinearVelocity = Vector3.zero
        end)
        return
    end

    local spd = math.clamp(speed or F.FlySpeed or 220, 100, 300)
    PX.Move.target = dest
    PX.Move.follow = follow
    PX.Move.yOffset = oy
    PX.Move.speed = spd
    PX.Move.t, PX.Move.stuck, PX.Move.reT, PX.Move.streamT = 0, 0, 0, 0
    PX.Move.lastPos = r.Position
    PX.Move.active = true
    PX.Move.climbed = false

    PX.applyNoClip()
    PX.ensureZeroBV()

    -- Nap truoc map o diem den neu bay xa
    if (dest - r.Position).Magnitude > 1200 then
        task.spawn(function()
            safe(function() plr:RequestStreamAroundAsync(dest) end)
        end)
    end
end

-- xu ly moi frame truoc khi render (RenderStepped -> 60-144 FPS cuc muot)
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

    -- bay tu do (WASD)
    if F.Fly and not PX.Move.target then
        local bv = PX.ensureZeroBV()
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

    if not PX.Move.target then
        -- dang danh quai -> giu neo lo lung em tren dau quai (khong giat theo rung lac cua quai)
        local hh = PX.Hold.model and PX.Hold.model:FindFirstChildOfClass("Humanoid")
        if F.Farm and PX.Hold.part and PX.Hold.part.Parent and hh and hh.Health > 0 then
            PX.ensureZeroBV()
            local targetAbove = PX.Hold.part.Position + Vector3.new(0, F.Height, 0)
            if not PX.Hold.anchor or (targetAbove - PX.Hold.anchor).Magnitude > 45 then
                PX.Hold.anchor = targetAbove
            elseif (targetAbove - PX.Hold.anchor).Magnitude > 6 then
                PX.Hold.anchor = PX.Hold.anchor:Lerp(targetAbove, math.min(dt * 6, 1))
            end
            local anchor = PX.Hold.anchor
            local diff = anchor - r.Position
            local dHold = diff.Magnitude
            local lookFlat = Vector3.new(r.CFrame.LookVector.X, 0, r.CFrame.LookVector.Z)
            if lookFlat.Magnitude > 0.1 then PX.Hold.look = lookFlat.Unit end
            safe(function()
                if dHold <= 30 then
                    r.CFrame = CFrame.new(anchor, anchor + PX.Hold.look * 10)
                else
                    local step = math.clamp(F.FlySpeed or 220, 100, 300) * math.min(dt, 0.033)
                    local np = r.Position + diff.Unit * math.min(step, dHold)
                    r.CFrame = CFrame.new(np, np + PX.Hold.look * 10)
                end
                r.AssemblyLinearVelocity = Vector3.zero
                r.AssemblyAngularVelocity = Vector3.zero
            end)
        else
            if PX.Hold.part then PX.clearHold() end
            if PX.flyBV then PX.releaseFlightRig() end
        end
        return
    end

    -- muc tieu di dong: cap nhat diem den lien tuc
    PX.Move.reT = PX.Move.reT + dt
    if PX.Move.reT > 0.25 and PX.Move.follow then
        PX.Move.reT = 0
        local np = safe(PX.Move.follow)
        if np then
            PX.Move.target = np + Vector3.new(0, PX.Move.yOffset or 0, 0)
        end
    end

    local bv = PX.ensureZeroBV()
    if bv then bv.Velocity = Vector3.zero end

    local curPos = r.Position
    local dest = PX.Move.target
    local realDist = (dest - curPos).Magnitude

    -- da toi noi
    if realDist <= 4 then
        local rot = r.CFrame - r.CFrame.Position
        safe(function()
            r.CFrame = CFrame.new(dest) * rot
            r.AssemblyLinearVelocity = Vector3.zero
            r.AssemblyAngularVelocity = Vector3.zero
        end)
        PX.stopMove()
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
        if not PX.Move.climbed then
            if curPos.Y >= cruiseY - 3 then
                PX.Move.climbed = true
            else
                steerTarget = Vector3.new(curPos.X, cruiseY, curPos.Z)
            end
        end
        if PX.Move.climbed then
            if curPos.Y < cruiseY - 20 then
                PX.Move.climbed = false
                steerTarget = Vector3.new(curPos.X, cruiseY, curPos.Z)
            else
                steerTarget = Vector3.new(dest.X, cruiseY, dest.Z)
            end
        end
    end

    local delta = steerTarget - curPos
    local deltaMag = delta.Magnitude
    local spd = math.clamp(PX.Move.speed or F.FlySpeed or 220, 100, 300)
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
    PX.Move.streamT = PX.Move.streamT + dt
    if PX.Move.streamT > 1.8 and realDist > 1200 then
        PX.Move.streamT = 0
        local ahead = curPos + (dest - curPos).Unit * 900
        task.spawn(function()
            safe(function() plr:RequestStreamAroundAsync(ahead) end)
        end)
    end

    -- Phat hien ket theo quang duong di chuyen thuc te (khong bao ket nham khi dang bay len cao)
    PX.Move.t = PX.Move.t + dt
    if PX.Move.t > 1.8 then
        local moved = PX.Move.lastPos and (curPos - PX.Move.lastPos).Magnitude or 999
        if moved < 2 then
            PX.Move.stuck = PX.Move.stuck + 1
        else
            PX.Move.stuck = 0
        end
        PX.Move.lastPos = curPos
        PX.Move.t = 0
        if PX.Move.stuck >= 3 then
            PX.blacklistAdd(dest, 8)
            PX.stopMove()
            PX.setAction("Bo qua muc tieu khong toi duoc")
        end
    end
end

--====================== ESP (TICKER) ======================
PX.espMap, PX.espOwner, PX.espLabel = {}, {}, {}

function PX.setHighlight(inst, color)
    if not inst or not inst.Parent then return end
    local h = PX.espMap[inst]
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
    if nh then PX.espMap[inst] = nh end
end

function PX.setDistLabel(inst, color, txt)
    if not inst or not inst.Parent then return end
    local bb = PX.espLabel[inst]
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
        if bb then PX.espLabel[inst] = bb end
    end
    if bb then
        local t = bb:FindFirstChildOfClass("TextLabel")
        if t then t.Text = txt or ""; t.TextColor3 = color end
    end
end

-- cap nhat 1 nhom ESP (list = { [instance] = {color=..., text=...} })
function PX.updateGroup(group, list)
    for inst, owner in pairs(PX.espOwner) do
        if owner == group and (not list[inst] or not inst.Parent) then
            local hl = PX.espMap[inst]
            if hl then safe(function() hl:Destroy() end) end
            local lb = PX.espLabel[inst]
            if lb then safe(function() lb:Destroy() end) end
            PX.espMap[inst] = nil
            PX.espLabel[inst] = nil
            PX.espOwner[inst] = nil
        end
    end
    for inst, info in pairs(list) do
        PX.setHighlight(inst, info.color)
        PX.espOwner[inst] = group
        if F.ESPDist and info.text then
            PX.setDistLabel(inst, info.color, info.text)
        else
            local lb = PX.espLabel[inst]
            if lb then safe(function() lb:Destroy() end); PX.espLabel[inst] = nil end
        end
    end
end

PX.espNext = { player = 0, mob = 0, chest = 0, fruit = 0, boss = 0 }

function PX.due(key, iv)
    local now = os.clock()
    if now >= (PX.espNext[key] or 0) then
        PX.espNext[key] = now + iv
        return true
    end
    return false
end

function PX.tickESP()
    local r = PX.hrp()

    if PX.due("player", 1.0) then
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
        PX.updateGroup("player", list)
    end

    if PX.due("mob", 0.7) then
        local list = {}
        if F.ESPMob then
            local folder = PX.enemiesFolder()
            if folder then
                for _, m in ipairs(folder:GetChildren()) do
                    local h = m:FindFirstChild("HumanoidRootPart")
                    local hh = m:FindFirstChildOfClass("Humanoid")
                    if h and hh and hh.Health > 0 and not (F.ESPBoss and PX.isBossName(m.Name)) then
                        local d = r and math.floor((h.Position - r.Position).Magnitude) or 0
                        list[h] = { color = Color3.fromRGB(255, 75, 75), text = m.Name .. "  " .. d .. "m" }
                    end
                end
            end
        end
        PX.updateGroup("mob", list)
    end

    if PX.due("boss", 1.0) then
        local list = {}
        if F.ESPBoss then
            local folder = PX.enemiesFolder()
            if folder then
                for _, m in ipairs(folder:GetChildren()) do
                    local h = m:FindFirstChild("HumanoidRootPart")
                    local hh = m:FindFirstChildOfClass("Humanoid")
                    if h and hh and hh.Health > 0 and PX.isBossName(m.Name) then
                        local d = r and math.floor((h.Position - r.Position).Magnitude) or 0
                        list[h] = { color = Color3.fromRGB(200, 120, 255), text = m.Name .. "  " .. d .. "m" }
                    end
                end
            end
        end
        PX.updateGroup("boss", list)
    end

    if PX.due("chest", 0.5) then
        local list = {}
        if F.ESPChest then
            for _, c in ipairs(PX.findChests()) do
                local d = r and math.floor((c.pos - r.Position).Magnitude) or 0
                list[c.part] = { color = Color3.fromRGB(255, 210, 60), text = "Chest " .. d .. "m" }
            end
        end
        PX.updateGroup("chest", list)
    end

    if PX.due("fruit", 1.5) then
        local list = {}
        if F.ESPFruit then
            for _, f in ipairs(PX.findFruits()) do
                local d = r and math.floor((f.pos - r.Position).Magnitude) or 0
                list[f.part] = { color = Color3.fromRGB(120, 255, 140), text = f.name .. "  " .. d .. "m" }
            end
        end
        PX.updateGroup("fruit", list)
    end
end

function PX.clearESP()
    for _, hl in pairs(PX.espMap) do safe(function() hl:Destroy() end) end
    for _, lb in pairs(PX.espLabel) do safe(function() lb:Destroy() end) end
    PX.espMap, PX.espOwner, PX.espLabel = {}, {}, {}
    PX.espNext = { player = 0, mob = 0, chest = 0, fruit = 0, boss = 0 }
end

--====================== LIGHTING ======================
PX.oldLight = nil
function PX.setFullbright(on)
    if on then
        if not PX.oldLight then
            PX.oldLight = {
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
        if PX.oldLight then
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
end

--====================== REMOTES (quest / stat / haki) ======================
function PX.commF()
    local remotes = RServ:FindFirstChild("Remotes")
    if not remotes then return nil end
    return remotes:FindFirstChild("CommF_")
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

-- ============ QUEST (Sea 3 + Dao Ca Tiki / Submerged Island) ============
-- { level, ten quai, ten quest NPC, so thu tu, ten NPC quest model }
PX.QUESTS = {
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
function PX.bestSpawnMobForLevel(lvl)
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
            if mob and lvNum and lvNum > bestLv and lvNum <= lvl and not PX.isBossName(mob) then
                bestLv = lvNum
                bestName = mob:gsub("%s+$", "")
            end
        end
    end
    return bestName
end

-- quest theo level (hoac theo o nhap tay "TenQuest,So,TenQuai")
function PX.currentQuest()
    local ov = tostring(F.QuestOverride or "")
    if ov ~= "" then
        local qn, num, mob = ov:match("^%s*([^,]+)%s*,%s*(%d+)%s*,?%s*(.-)%s*$")
        if qn and num then
            return { 0, (mob ~= "" and mob) or F.MobName or "", qn, tonumber(num) }
        end
    end
    local lvl = safe(function() return plr.Data.Level.Value end) or 0
    local pick = PX.QUESTS[1]
    for _, q in ipairs(PX.QUESTS) do
        if lvl >= q[1] then pick = q end
    end
    return pick
end

-- doc ten quai cua quest dang nhan tu UI (ho tro ca tieng Anh & tieng Viet)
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
    mob = mob:gsub("%s+$", "")
    return mob
end

function PX.hasQuest()
    local ok, vis = pcall(function()
        return plr.PlayerGui.Main.Quest.Visible == true
    end)
    return ok and vis == true
end

-- vi tri NPC quest: tu ghi lai lan dau nhan quest thanh cong hoac quet NPC trong workspace
PX.questNPCPos = nil
PX.subTryTick = 0

function PX.resolveQuestNPCPos(q)
    if q and q[5] then
        local p = PX.findNPCPos({ q[5], q[3] })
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
    return PX.questNPCPos
end

function PX.enterSubmergedIfNeeded(r, want)
    if not r then return false end
    local cq = PX.currentQuest()
    local isSubQuest = cq and tostring(cq[3]):find("Submerged", 1, true) ~= nil
    local sp = PX.spawnPointFor(want) or (cq and PX.spawnPointFor(cq[2]))
    if not isSubQuest and not sp then return false end
    if sp and sp.Position.Y >= -20 then return false end

    -- Neu da o duoi dao ca (Y < -50) thi khong can goi tau ngam
    if r.Position.Y < -50 then return false end

    local subDest = (sp and sp.Position)
        or PX.findNPCPos({ "Submerged Quest Giver 3", "Submerged Quest Giver 1", "Submarine Worker" }, Vector3.new(-16270, 25, 1370))
    local horiz = Vector3.new(subDest.X - r.Position.X, 0, subDest.Z - r.Position.Z).Magnitude

    if not sp or horiz > 1500 then
        if os.clock() - PX.subTryTick > 6 then
            PX.subTryTick = os.clock()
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
        if not PX.Move.target then
            local dockPos = PX.findNPCPos({ "Submarine Worker" }, Vector3.new(-16270, 25, 1370))
            PX.moveTo(sp and sp.Position or dockPos, F.FlySpeed, nil, 0)
            PX.setAction(F.Lang == "en" and "Entering Submerged Island..." or "Dang di xuong Dao Ca Tiki...")
        end
        return true
    end
    return false
end

function PX.startQuest()
    local q = PX.currentQuest()
    if not q then return false end
    PX.invoke("StartQuest", q[3], q[4])
    task.wait(0.4)
    if PX.hasQuest() then
        local r = PX.hrp()
        if r then PX.questNPCPos = PX.resolveQuestNPCPos(q) or r.Position end
        PX.setAction("Da nhan quest: " .. q[2])
        return true
    end
    PX.setAction("Nhan quest that bai (" .. q[3] .. "," .. q[4] .. ") - dung gan NPC quest")
    return false
end

PX.STATS = { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }
PX.statIdx = 1
function PX.addStatPoint()
    PX.invoke("AddPoint", PX.STATS[PX.statIdx], 1)
end

--====================== RAID ======================
-- Raid trong Blox Fruits chay qua CommF_ voi vai key khac nhau
-- tuy ban game, nen minh thu lan luot va bo qua cai nao loi
function PX.raidList()
    local res = PX.invoke("Raids")
    if type(res) == "table" then return res end
    return {}
end

function PX.inRaid()
    local ok, res = pcall(function()
        if workspace:FindFirstChild("Raid Island") then return true end
        if workspace:FindFirstChild("Raid") then return true end
        local pg = plr:FindFirstChild("PlayerGui")
        if pg and pg:FindFirstChild("Raid") then return true end
        return false
    end)
    return ok and res == true
end

function PX.raidStart(kind)
    local ok = safe(function()
        local f = PX.commF()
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

function PX.raidLeave()
    safe(function()
        local f = PX.commF()
        if not f then return end
        pcall(function() f:InvokeServer("Raids", "Leave") end)
        pcall(function() f:InvokeServer("Raids", "Leave", true) end)
    end)
end

function PX.raidBuyChip()
    -- Chip raid mua qua NPC, remote ten khac nhau tuy ban
    local ok = safe(function()
        local f = PX.commF()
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
PX.SEA_NAMES = {
    "Sea Beast", "Terrorshark", "Piranha", "Shark",
    "Sea King", "Kraken", "Leviathan",
}

function PX.isSeaName(n)
    n = tostring(n or "")
    for _, key in ipairs(PX.SEA_NAMES) do
        if string.find(n, key, 1, true) then return true end
    end
    return false
end

function PX.findSeaBeast(maxRange)
    local r = PX.hrp()
    if not r then return nil end
    maxRange = maxRange or F.SeaRange
    local best, bestD = nil, maxRange
    for _, v in ipairs(workspace:GetChildren()) do
        if v:IsA("Model") and PX.isSeaName(v.Name) then
            local root = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart
            if root then
                local d = (root.Position - r.Position).Magnitude
                if d < bestD then best, bestD = root, d end
            end
        end
    end
    return best, bestD
end

function PX.hpPercent()
    local h = PX.hum()
    if not h then return 100 end
    if h.MaxHealth <= 0 then return 100 end
    return (h.Health / h.MaxHealth) * 100
end

--====================== PVP ======================
function PX.nearestPlayer(maxRange)
    local r = PX.hrp()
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

function PX.behindPlayer(target)
    if not target then return nil end
    local ok, pos = pcall(function()
        return target.CFrame * CFrame.new(0, 0, 4.5).Position
    end)
    if ok then return pos end
    return nil
end

function PX.resetChar()
    safe(function()
        local c = PX.char()
        if not c then return end
        local h = c:FindFirstChildOfClass("Humanoid")
        if h then h.Health = 0 end
    end)
end

--====================== STATUS ======================
function PX.statValue(name)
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

function PX.pingValue()
    local ok, res = pcall(function()
        return math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
    end)
    if ok and res then return res end
    return 0
end

function PX.hopServer()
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
PX.HttpS = PX.svc("HttpService")
PX.CONFIG_FILE = "PulseX_Config.json"
PX.CONFIG_KEY  = "PulseX_Config"
PX.CFG_SKIP = { Action = true, Stop = true }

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

function PX.fileWrite(name, data)
    if type(writefile) == "function" then
        return safe(function() writefile(name, data); return true end) == true
    end
    return false
end

function PX.fileRead(name)
    if type(isfile) == "function" then
        if safe(function() return isfile(name) end) ~= true then return nil end
    end
    if type(readfile) == "function" then
        return safe(function() return readfile(name) end)
    end
    return nil
end

function PX.saveConfig()
    local data = safe(function() return PX.HttpS:JSONEncode(PX.cfgTable()) end)
    if not data then data = "{}" end
    if PX.fileWrite(PX.CONFIG_FILE, data) then return "file" end
    if getgenv then
        getgenv()[PX.CONFIG_KEY] = data
        return "memory"
    end
    return nil
end

PX.setLowCPU = nil   -- forward declare (dinh nghia o duoi)

function PX.loadConfig()
    local data = PX.fileRead(PX.CONFIG_FILE)
    if not data and getgenv then data = getgenv()[PX.CONFIG_KEY] end
    if not data then return false end
    local t = safe(function() return PX.HttpS:JSONDecode(data) end)
    if type(t) ~= "table" then return false end
    for k, v in pairs(t) do
        if F[k] ~= nil and not PX.CFG_SKIP[k] then
            local tv, fv = type(v), type(F[k])
            if tv == fv then F[k] = v end
        end
    end
    F.FlySpeed = math.clamp(F.FlySpeed or 220, 100, 300)
    F.FlyHeight = math.clamp(F.FlyHeight or 120, 40, 350)
    if F.ChestDelay > 0 and F.ChestDelay < 1 then F.ChestDelay = 8 end
    F.ChestDelay = math.clamp(F.ChestDelay or 8, 0, 40)
    safe(function() PX.setFullbright(F.Fullbright) end)
    safe(function() if F.NoClip then PX.applyNoClip() else PX.restoreNoClip() end end)
    safe(function() PX.setLowCPU(F.LowCPU) end)
    safe(PX.syncAll)
    safe(PX.refreshLang)
    return true
end

--====================== WEBHOOK DISCORD ======================
PX.lastHook = 0

function PX.httpPost(url, body)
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

function PX.hook(text, force)
    if not F.HookURL or F.HookURL == "" then return end
    if not force and (os.clock() - PX.lastHook) < 2 then return end
    PX.lastHook = os.clock()
    local body = safe(function()
        return PX.HttpS:JSONEncode({ content = "**PulseX** | " .. tostring(text) })
    end)
    if not body then return end
    PX.httpPost(F.HookURL, body)
end

--====================== LOW CPU ======================
PX.lcSaved = nil

function PX.setLowCPU(on)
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
            if st and st.Rendering then
                st.Rendering.QualityLevel = Enum.QualityLevel.Level01
            end
        end)
        PX.setAction("Low CPU: BAT")
    else
        if not PX.lcSaved then return end
        safe(function() Lighting.GlobalShadows = PX.lcSaved.shadows end)
        safe(function() Lighting.FogEnd = PX.lcSaved.fog or 100000 end)
        safe(function() Lighting.EnvironmentDiffuseScale = PX.lcSaved.envD or 0 end)
        safe(function() Lighting.EnvironmentSpecularScale = PX.lcSaved.envS or 0 end)
        safe(function()
            local st = settings()
            if st and st.Rendering then
                st.Rendering.QualityLevel = Enum.QualityLevel.Level06
            end
        end)
        PX.lcSaved = nil
        PX.setAction("Low CPU: TAT")
    end
end

--====================== BUILD TABS ======================
-- ---------- FARM ----------
-- nut xoay vong lua chon (luu vao F[key])
function PX.cycle(parent, label, key, options, names, order, cb)
    local b
    local function txt()
        local raw = (names and names[F[key]]) or tostring(F[key])
        return tr(label) .. ": " .. tr(raw)
    end
    b = PX.button(parent, txt(), function()
        local idx = table.find(options, F[key]) or 0
        F[key] = options[idx % #options + 1]
        b.Text = txt()
        if cb then safe(cb, F[key]) end
        PX.toast(txt())
    end, order)
    PX.uiSync["c_" .. key] = function() b.Text = txt() end
    PX.bindLang(function() b.Text = txt() end)
    return b
end

PX.FARM_MODES = { "Nearest", "Name", "Quest", "Level", "Mastery" }
PX.FARM_MODE_TXT = {
    Nearest = "Quai gan nhat",
    Name    = "Theo ten quai",
    Quest   = "Theo Quest",
    Level   = "Theo Level",
    Mastery = "Farm Mastery",
}
PX.WEAPONS = { "Melee", "Sword", "Gun", "Blox Fruit" }

PX.pgFarm = PX.newTab("Farm", "FARM", 1)
PX.header(PX.pgFarm, "AUTO FARM", 1)
PX.toggle(PX.pgFarm, "Auto Farm", "Farm", function(v)
    if not v then PX.clearHold(); PX.stopMove() end
end, 2)
PX.cycle(PX.pgFarm, "Che do", "FarmMode", PX.FARM_MODES, PX.FARM_MODE_TXT, 3, function()
    PX.clearHold(); PX.stopMove()
end)
PX.cycle(PX.pgFarm, "Vu khi danh", "Weapon", PX.WEAPONS, nil, 4)
PX.toggle(PX.pgFarm, "Fast Attack (RegisterHit)", "FastAttack", nil, 5)
PX.toggle(PX.pgFarm, "Bring Mob (gom quai)", "BringMob", nil, 6)
PX.toggle(PX.pgFarm, "Auto Skill khi danh", "Skill", nil, 7)
PX.toggle(PX.pgFarm, "Auto Attack (danh tai cho)", "Attack", nil, 8)
PX.toggle(PX.pgFarm, "Auto Buso Haki", "Buso", nil, 9)
PX.toggle(PX.pgFarm, "Auto tang stat", "StatAuto", nil, 10)
PX.note(PX.pgFarm, "Gan nhat: danh moi quai quanh day | Theo ten: loc theo o ten quai | Theo Quest: farm quai cua quest dang nhan | Theo Level: tu chon bai theo level | Mastery: M1 toi X% HP roi xa skill", 11)

PX.header(PX.pgFarm, "CAI DAT FARM", 12)
PX.stepper(PX.pgFarm, "Khoang cach tim quai", "Range", 50, 50, 3000, 13)
PX.stepper(PX.pgFarm, "Do cao tren dau quai", "Height", 2, 0, 40, 14)
PX.stepper(PX.pgFarm, "Ban kinh gom quai", "BringRange", 25, 50, 500, 15)
PX.stepper(PX.pgFarm, "Khoang cach danh (raid/sea/boss)", "AttackDist", 2, 6, 40, 16)
PX.textbox(PX.pgFarm, "Loc ten quai (de trong = moi quai)", "MobName", 17, function()
    PX.toast("Loc quai: " .. ((F.MobName ~= "" and F.MobName) or "tat ca"))
end)

PX.header(PX.pgFarm, "MASTERY", 18)
PX.cycle(PX.pgFarm, "Vu khi ket lieu", "MasteryWeapon", PX.WEAPONS, nil, 19)
PX.stepper(PX.pgFarm, "Xa skill khi quai con (% HP)", "MasteryHP", 5, 5, 90, 20)
PX.textbox(PX.pgFarm, "Phim skill (vd: ZXCV, ZX, ZXCVF)", "SkillKeys", 21)

PX.header(PX.pgFarm, "QUEST", 22)
PX.toggle(PX.pgFarm, "Tu nhan quest (Quest / Level)", "Quest", nil, 23)
PX.textbox(PX.pgFarm, "Quest tuy chinh: TenQuest,So,TenQuai", "QuestOverride", 24, function()
    PX.toast("Quest: " .. ((F.QuestOverride ~= "" and F.QuestOverride) or "theo level"))
end)
PX.button(PX.pgFarm, "Nhan quest ngay (dung gan NPC)", function()
    if PX.startQuest() then PX.toast("Da nhan quest") else PX.toast("Nhan quest that bai") end
end, 25)
PX.button(PX.pgFarm, "Ghi vi tri NPC quest = vi tri dang dung", function()
    local r = PX.hrp()
    if r then PX.questNPCPos = r.Position; PX.toast("Da ghi vi tri NPC quest") end
end, 26)
PX.note(PX.pgFarm, "Lan dau: bay toi NPC quest roi bam 'Nhan quest ngay'. Script nho vi tri NPC, het quest tu bay ve nhan lai.", 27)

PX.header(PX.pgFarm, "KHAC", 28)
PX.button(PX.pgFarm, "Toi quai gan nhat", function()
    local m = PX.nearestMob(6000, "")
    if m then
        PX.moveTo(m.Position)
        PX.setAction("Bay toi quai")
        PX.toast("Bay toi quai gan nhat")
    else
        PX.toast("Khong tim thay quai trong tam")
    end
end, 29)
PX.statBtn = nil
PX.statBtn = PX.button(PX.pgFarm, "Stat uu tien: " .. PX.STATS[1], function()
    PX.statIdx = PX.statIdx + 1
    if PX.statIdx > #PX.STATS then PX.statIdx = 1 end
    if PX.statBtn then PX.statBtn.Text = "Stat uu tien: " .. PX.STATS[PX.statIdx] end
    PX.toast("Uu tien: " .. PX.STATS[PX.statIdx])
end, 30)

-- ---------- CHEST ----------
PX.pgChest = PX.newTab("Chest", "CHEST", 2)
PX.header(PX.pgChest, "CHEST", 1)
PX.toggle(PX.pgChest, "Auto nhat chest", "Chest", function(v)
    if not v then PX.stopMove() end
end, 2)
PX.stepper(PX.pgChest, "Delay moi chest (giay)", "ChestDelay", 2, 0, 40, 3, nil, function(v) return string.format("%.1fs", v * 0.05) end)
PX.button(PX.pgChest, "Toi chest gan nhat", function()
    local list = PX.findChests(true, true)
    if list[1] then
        PX.moveTo(list[1].pos, F.FlySpeed, nil, 0)
        PX.setAction("Bay toi chest")
        PX.toast("Bay toi chest gan nhat")
    else
        PX.toast("Khong co chest trong map")
    end
end, 4)
PX.button(PX.pgChest, "Dem so chest", function()
    PX.toast("Co " .. tostring(#PX.findChests(true, true)) .. " chest kha dung")
end, 5)

PX.header(PX.pgChest, "DEVIL FRUIT", 6)
PX.toggle(PX.pgChest, "Auto nhat Devil Fruit", "Fruit", function(v)
    if not v then PX.stopMove() end
end, 7)
PX.stepper(PX.pgChest, "Ban kinh tim fruit", "FruitRange", 500, 500, 10000, 8)
PX.button(PX.pgChest, "Toi fruit gan nhat", function()
    local f = PX.findFruits(true)[1]
    if f then
        PX.moveTo(f.pos)
        PX.setAction("Bay toi fruit")
        PX.toast("Bay toi fruit: " .. f.name)
    else
        PX.toast("Khong thay fruit nao roi")
    end
end, 9)

-- ---------- TELEPORT ----------
PX.pgTP = PX.newTab("Teleport", "BAY / TP", 3)
PX.header(PX.pgTP, "BAY TOI", 1)
PX.button(PX.pgTP, "Toi quai gan nhat", function()
    local m = PX.nearestMob(6000)
    if m then PX.moveTo(m.Position); PX.setAction("Bay toi quai"); else PX.toast("Khong thay quai") end
end, 2)
PX.button(PX.pgTP, "Toi chest gan nhat", function()
    local c = PX.findChests(true)[1]
    if c then PX.moveTo(c.pos); PX.setAction("Bay toi chest"); else PX.toast("Khong co chest") end
end, 3)
PX.button(PX.pgTP, "Toi fruit gan nhat", function()
    local f = PX.findFruits(true)[1]
    if f then PX.moveTo(f.pos); PX.setAction("Bay toi fruit"); else PX.toast("Khong thay fruit") end
end, 4)
PX.button(PX.pgTP, "Toi player gan nhat", function()
    local r = PX.hrp()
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
    if best then PX.moveTo(best.Position); PX.setAction("Bay toi player"); else PX.toast("Khong co player khac") end
end, 5)
PX.button(PX.pgTP, "Ve Spawn", function()
    local pos = Vector3.new(0, 60, 0)
    safe(function()
        local sp = workspace:FindFirstChild("SpawnLocation", true)
        if sp and sp:IsA("BasePart") then pos = sp.Position end
    end)
    PX.moveTo(pos)
    PX.setAction("Bay ve spawn")
    PX.toast("Bay ve spawn")
end, 6)

PX.header(PX.pgTP, "CAI DAT BAY", 7)
PX.stepper(PX.pgTP, "Toc do bay (an toan)", "FlySpeed", 20, 100, 300, 8)
PX.stepper(PX.pgTP, "Do cao bay mac dinh", "FlyHeight", 20, 40, 350, 9)
PX.modeBtn = nil
PX.modeBtn = PX.button(PX.pgTP, "Che do: Bay muot", function()
    F.TPMode = (F.TPMode == "fly") and "instant" or "fly"
    if PX.modeBtn then
        PX.modeBtn.Text = "Che do: " .. (F.TPMode == "fly" and "Bay muot" or "Dich chuyen tuc thi")
    end
    PX.toast("Che do: " .. (F.TPMode == "fly" and "Bay muot" or "Dich chuyen tuc thi"))
end, 10)
PX.toggle(PX.pgTP, "Bay tu do (WASD + Space/Ctrl)", "Fly", function(v)
    if v then PX.setAction("Bay tu do: WASD di chuyen, Space len, Ctrl xuong") else PX.stopMove() end
end, 11)
PX.button(PX.pgTP, "Dung bay / dung di chuyen", function()
    PX.stopMove()
    PX.toast("Da dung bay")
end, 12)
PX.note(PX.pgTP, "Bay tu do chi dung duoc khi co ban phim (PC). Tren dien thoai dung nut 'Bay toi ...'", 13)

PX.header(PX.pgTP, "TELEPORT DAO (SEA 3)", 14)
PX.SEA3_ISLANDS = {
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
for i, isl in ipairs(PX.SEA3_ISLANDS) do
    PX.button(PX.pgTP, isl[1], function()
        local pos = isl[2]
        if not pos then
            local sp = PX.spawnPointFor("Grand Devotee") or PX.spawnPointFor("Reef Bandit")
            pos = (sp and sp.Position)
                or PX.findNPCPos({ "Submerged Quest Giver 1", "Submerged Quest Giver 3", "Submarine Worker" }, Vector3.new(-16270, 25, 1370))
            local subRF = RServ:FindFirstChild("RF/SubmarineTransportation", true)
            if subRF and subRF:IsA("RemoteFunction") then
                task.spawn(function()
                    safe(function() subRF:InvokeServer("Submerged") end)
                    safe(function() subRF:InvokeServer("Enter") end)
                end)
            end
        end
        PX.moveTo(pos, F.FlySpeed, nil, 0)
        PX.setAction((F.Lang == "en" and "Flying to " or "Bay toi ") .. isl[1])
        PX.toast((F.Lang == "en" and "Flying to " or "Bay toi ") .. isl[1])
    end, 14 + i)
end

-- ---------- ESP ----------
PX.pgESP = PX.newTab("ESP", "ESP", 4)
PX.header(PX.pgESP, "HIGHLIGHT", 1)
PX.toggle(PX.pgESP, "ESP Player (xanh duong)", "ESPPlayer", nil, 2)
PX.toggle(PX.pgESP, "ESP Quai (do)", "ESPMob", nil, 3)
PX.toggle(PX.pgESP, "ESP Chest (vang)", "ESPChest", nil, 4)
PX.toggle(PX.pgESP, "ESP Fruit (xanh la)", "ESPFruit", nil, 5)
PX.toggle(PX.pgESP, "ESP Boss (tim)", "ESPBoss", nil, 6)
PX.toggle(PX.pgESP, "Hien khoang cach tren dau", "ESPDist", nil, 7)
PX.button(PX.pgESP, "Xoa het ESP", function() PX.clearESP(); PX.toast("Da xoa ESP") end, 8, ACCENT2)
PX.note(PX.pgESP, "ESP chay theo ticker: moi loai co nhip cap nhat rieng nen khong nhay, do tut FPS.", 9)

-- ---------- MISC ----------
PX.pgMisc = PX.newTab("Misc", "MISC", 5)
PX.header(PX.pgMisc, "NHAN VAT", 1)
PX.stepper(PX.pgMisc, "WalkSpeed", "Speed", 5, 16, 400, 2, function(v)
    local h = PX.hum()
    if h and F.SpeedOn then safe(function() h.WalkSpeed = v end) end
end)
PX.stepper(PX.pgMisc, "JumpPower", "Jump", 5, 50, 400, 3, function(v)
    local h = PX.hum()
    if h and F.JumpOn then safe(function() h.JumpPower = v; h.UseJumpPower = true end) end
end)
PX.toggle(PX.pgMisc, "Ap WalkSpeed tuy chinh", "SpeedOn", nil, 3)
PX.toggle(PX.pgMisc, "Ap JumpPower tuy chinh", "JumpOn", nil, 3)
PX.toggle(PX.pgMisc, "NoClip (xuyen tuong)", "NoClip", nil, 4)
PX.toggle(PX.pgMisc, "Anti AFK", "AntiAFK", nil, 5)
PX.toggle(PX.pgMisc, "Fullbright (sang map)", "Fullbright", function(v)
    PX.setFullbright(v)
    PX.toast("Fullbright: " .. (v and "BAT" or "TAT"))
end, 6)
PX.toggle(PX.pgMisc, "Low CPU (may yeu, do giat)", "LowCPU", function(v)
    PX.setLowCPU(v)
    PX.toast("Low CPU: " .. (v and "BAT" or "TAT"))
end, 7)
PX.button(PX.pgMisc, "Bat / tat Buso Haki", function()
    PX.invoke("Buso")
    PX.toast("Da doi Buso Haki")
end, 8)

PX.header(PX.pgMisc, "SERVER", 9)
PX.button(PX.pgMisc, "Rejoin server", function()
    PX.toast("Dang rejoin...")
    safe(function() TP:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr) end)
end, 10)
PX.button(PX.pgMisc, "Copy JobID", function()
    safe(function() setclipboard(tostring(game.JobId)) end)
    PX.toast("Da copy JobID")
end, 11)

PX.header(PX.pgMisc, "TAT SCRIPT", 12)
PX.button(PX.pgMisc, "STOP PulseX", function()
    for k, _ in pairs(F) do
        if type(F[k]) == "boolean" then F[k] = false end
    end
    F.Stop = true
    safe(function() RS:UnbindFromRenderStep("PulseX_Move") end)
    PX.clearHold()
    PX.clearESP()
    PX.setFullbright(false)
    PX.setLowCPU(false)
    PX.restoreNoClip()
    PX.stopMove()
    PX.releaseFlightRig()
    safe(function()
        local h = PX.hum()
        if h then
            h.WalkSpeed = 16
            h.JumpPower = 50
            h.UseJumpPower = true
        end
    end)
    safe(function()
        for _, c in ipairs(PX.char() and PX.char():GetDescendants() or {}) do
            if c:IsA("BasePart") then c.CanCollide = true end
        end
    end)
    PX.toast("Da tat PulseX")
    safe(function() sg:Destroy() end)
end, 13, RED)
PX.note(PX.pgMisc, "Bam RightShift de an/hien UI", 14)

-- ---------- RAID ----------
PX.pgRaid = PX.newTab("Raid", "RAID", 6)
PX.header(PX.pgRaid, "AUTO RAID", 1)
PX.toggle(PX.pgRaid, "Auto vao raid (tu start)", "RaidAuto", function(v)
    if v then
        if PX.inRaid() then
            PX.toast("Dang trong raid roi")
        else
            PX.setAction("Dang gui lenh start raid...")
            if PX.raidStart(F.RaidType) then
                PX.toast("Da gui lenh start raid " .. F.RaidType)
            else
                PX.toast("Start that bai - kiem tra chip")
            end
        end
    end
end, 2)
PX.toggle(PX.pgRaid, "Auto danh quai trong raid", "RaidKill", function(v)
    if not v then PX.stopMove() end
end, 3)
PX.raidTypeBtn = nil
PX.raidTypeBtn = PX.button(PX.pgRaid, "Loai raid: Normal", function()
    F.RaidType = (F.RaidType == "Normal") and "Advanced" or "Normal"
    if PX.raidTypeBtn then PX.raidTypeBtn.Text = "Loai raid: " .. F.RaidType end
    PX.toast("Loai raid: " .. F.RaidType)
end, 4)

PX.header(PX.pgRaid, "THAO TAC", 5)
PX.button(PX.pgRaid, "Mua chip raid", function()
    if PX.raidBuyChip() then PX.toast("Da gui lenh mua chip") else PX.toast("Khong mua duoc chip") end
end, 6)
PX.button(PX.pgRaid, "Start Raid", function()
    if PX.raidStart(F.RaidType) then PX.toast("Da start raid " .. F.RaidType) else PX.toast("Start that bai") end
end, 7)
PX.button(PX.pgRaid, "Leave Raid", function()
    PX.raidLeave()
    PX.toast("Da roi raid")
end, 8)
PX.button(PX.pgRaid, "Kiem tra dang trong raid", function()
    PX.toast(PX.inRaid() and "Dang trong raid" or "Khong trong raid")
end, 9)
PX.button(PX.pgRaid, "Liet ke raid co san", function()
    local l = PX.raidList()
    if type(l) == "table" and #l > 0 then
        PX.toast("Raid: " .. table.concat(l, ", "))
    else
        PX.toast("Khong lay duoc danh sach raid")
    end
end, 10)
PX.note(PX.pgRaid, "Raid can chip. Mua chip truoc roi bam Start Raid.", 11)

-- ---------- SEA EVENT ----------
PX.pgSea = PX.newTab("Sea", "SEA EVENT", 7)
PX.header(PX.pgSea, "SEA BEAST", 1)
PX.toggle(PX.pgSea, "Auto danh Sea Beast", "SeaKill", function(v)
    if not v then PX.stopMove() end
end, 2)
PX.stepper(PX.pgSea, "Ban kinh tim", "SeaRange", 100, 200, 5000, 3)
PX.button(PX.pgSea, "Toi Sea Beast gan nhat", function()
    local b = PX.findSeaBeast()
    if b then
        PX.moveTo(b.Position)
        PX.setAction("Bay toi Sea Beast")
        PX.toast("Bay toi Sea Beast")
    else
        PX.toast("Khong thay Sea Beast trong tam")
    end
end, 4)
PX.button(PX.pgSea, "Quet Sea Beast quanh day", function()
    local b, d = PX.findSeaBeast()
    if b then
        PX.toast("Co Sea Beast cach " .. tostring(math.floor(d or 0)) .. " studs")
    else
        PX.toast("Khong thay con nao")
    end
end, 5)

PX.header(PX.pgSea, "AN TOAN", 6)
PX.toggle(PX.pgSea, "Auto ne khi HP thap", "SeaDodge", nil, 7)
PX.stepper(PX.pgSea, "HP % de ne", "SeaHP", 5, 5, 90, 8)
PX.note(PX.pgSea, "HP tut duoi nguong -> tu bay ra xa + tat farm de hoi mau", 9)

-- ---------- PVP ----------
PX.pgPvP = PX.newTab("PvP", "PVP", 8)
PX.header(PX.pgPvP, "AUTO PVP", 1)
PX.toggle(PX.pgPvP, "Auto danh player gan nhat", "PvPAuto", function(v)
    if not v then PX.stopMove() end
end, 2)
PX.stepper(PX.pgPvP, "Ban kinh", "PvPRange", 25, 50, 2000, 3)
PX.toggle(PX.pgPvP, "TP sau lung truoc khi danh", "PvPBehind", nil, 4)

PX.header(PX.pgPvP, "HANH DONG", 5)
PX.button(PX.pgPvP, "Toi player gan nhat", function()
    local p = PX.nearestPlayer(3000)
    if p then
        PX.moveTo(p.Position)
        PX.setAction("Bay toi player")
        PX.toast("Bay toi player")
    else
        PX.toast("Khong co player nao")
    end
end, 6)
PX.button(PX.pgPvP, "TP sau lung player gan nhat", function()
    local p = PX.nearestPlayer(3000)
    if not p then
        PX.toast("Khong co player nao")
        return
    end
    local pos = PX.behindPlayer(p)
    if pos then
        PX.moveTo(pos)
        PX.setAction("TP sau lung")
        PX.toast("Da TP sau lung")
    else
        PX.toast("Khong TP duoc")
    end
end, 7)
PX.button(PX.pgPvP, "Reset nhan vat", function()
    PX.resetChar()
    PX.toast("Da reset nhan vat")
end, 8)
PX.note(PX.pgPvP, "Chi co tac dung o khu PVP, khu an toan thi khong danh duoc", 9)

-- ---------- STATUS ----------
PX.pgStatus = PX.newTab("Status", "STATUS", 9)
PX.header(PX.pgStatus, "THONG TIN", 1)
PX.statusLbl = PX.mk("TextLabel", {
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
}, PX.pgStatus)
PX.corner(PX.statusLbl, 7)
PX.mk("UIPadding", {
    PaddingTop = UDim.new(0, 8),
    PaddingBottom = UDim.new(0, 8),
    PaddingLeft = UDim.new(0, 10),
    PaddingRight = UDim.new(0, 10),
}, PX.statusLbl)

PX.header(PX.pgStatus, "SERVER", 3)
PX.button(PX.pgStatus, "Server hop (doi server)", function()
    PX.toast("Dang tim server...")
    if not PX.hopServer() then
        PX.toast("Khong tim duoc server, thu lai sau")
    end
end, 4)
PX.button(PX.pgStatus, "Rejoin server hien tai", function()
    PX.toast("Dang rejoin...")
    safe(function() TP:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr) end)
end, 5)
PX.button(PX.pgStatus, "Copy JobID", function()
    safe(function() setclipboard(tostring(game.JobId)) end)
    PX.toast("Da copy JobID")
end, 6)
PX.note(PX.pgStatus, "Server hop chi chay khi game cho phep teleport", 7)

-- ---------- BOSS ----------
PX.pgBoss = PX.newTab("Boss", "BOSS", 10)
PX.header(PX.pgBoss, "AUTO BOSS", 1)
PX.toggle(PX.pgBoss, "Auto tim + danh boss", "BossAuto", function(v)
    if not v then PX.stopMove() end
end, 2)
PX.stepper(PX.pgBoss, "Ban kinh tim boss", "BossRange", 200, 500, 10000, 3)
PX.textbox(PX.pgBoss, "Ten boss (cach nhau dau phay, de trong = mac dinh)", "BossName", 4, function()
    PX.toast("Loc boss: " .. ((F.BossName ~= "" and F.BossName) or "danh sach mac dinh"))
end)
PX.button(PX.pgBoss, "Toi boss gan nhat", function()
    local b, d = PX.findBoss(10000)
    if b then
        PX.moveTo(b.Position, F.FlySpeed)
        PX.setAction("Bay toi boss")
        PX.toast("Bay toi boss - " .. tostring(math.floor(d or 0)) .. " studs")
    else
        PX.toast("Khong thay boss trong map")
    end
end, 5)
PX.button(PX.pgBoss, "Quet boss quanh day", function()
    local list = {}
    local folder = PX.enemiesFolder()
    local r = PX.hrp()
    if folder and r then
        for _, m in ipairs(folder:GetChildren()) do
            local hh = m:FindFirstChildOfClass("Humanoid")
            local p = m:FindFirstChild("HumanoidRootPart")
            if hh and p and hh.Health > 0 and PX.isBossName(m.Name) then
                local d = math.floor((p.Position - r.Position).Magnitude)
                if d <= F.BossRange then list[#list + 1] = m.Name .. " (" .. d .. ")" end
            end
        end
    end
    if #list == 0 then
        PX.toast("Khong thay boss trong " .. F.BossRange .. " studs")
    else
        if #list > 4 then list = { list[1], list[2], list[3], list[4] } end
        PX.toast("Boss: " .. table.concat(list, " | "))
    end
end, 6)
PX.note(PX.pgBoss, "Mac dinh nhan dien: Gorilla King, Yeti, Ice Admiral, Cyborg, Don Swan, Dough King, Rip Indra, Kaido, Katakuri... Nhap ten rieng neu boss cua ban khac.", 7)

-- ---------- SHOP ----------
PX.pgShop = PX.newTab("Shop", "SHOP", 11)
PX.header(PX.pgShop, "KY NANG & TIEN ICH", 1)

PX.gachaLbl = PX.mk("TextLabel", {
    BackgroundColor3 = BG2,
    Size = UDim2.new(1, -4, 0, 28),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "Gacha: ...",
    TextColor3 = ACCENT,
    TextSize = 11,
    LayoutOrder = 2,
}, PX.pgShop)
PX.corner(PX.gachaLbl, 8)
PX.mk("UIStroke", { Color = BORDER, Thickness = 1, Transparency = 0.55 }, PX.gachaLbl)

PX.gachaNotified = false

function PX.formatGachaTime(sec)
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

function PX.parseCooldownSeconds(...)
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

function PX.snapshotFruits()
    local set = {}
    for _, src in ipairs({ PX.char(), plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if PX.isToolKind(t, "Blox Fruit") then
                    set[t] = t.Name
                end
            end
        end
    end
    return set
end

function PX.findNewFruit(before)
    for _, src in ipairs({ PX.char(), plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if PX.isToolKind(t, "Blox Fruit") and not before[t] then
                    return t
                end
            end
        end
    end
    return nil
end

function PX.updateGachaLabel()
    if not PX.gachaLbl then return end
    local rem = (F.GachaReadyUnix or 0) - os.time()
    if rem > 0 then
        PX.gachaLbl.Text = (F.Lang == "en" and "Gacha Ready In: " or "Random Fruit sau: ") .. PX.formatGachaTime(rem)
        PX.gachaLbl.TextColor3 = Color3.fromRGB(255, 200, 90)
    else
        PX.gachaLbl.Text = (F.Lang == "en" and "Gacha: Ready to Roll!" or "Random Fruit: San sang quay!")
        PX.gachaLbl.TextColor3 = Color3.fromRGB(52, 232, 158)
    end
end
PX.bindLang(PX.updateGachaLabel)

function PX.checkGachaTime(silent)
    local ok1, r1, r2, r3 = PX.invokeMulti("Cousin", "CheckTime")
    local rem = ok1 and PX.parseCooldownSeconds(r1, r2, r3) or nil
    if not rem then
        local ok2, a1, a2, a3 = PX.invokeMulti("Cousin", "Check")
        rem = ok2 and PX.parseCooldownSeconds(a1, a2, a3) or nil
    end
    if not rem then
        local gRF = PX.netRemote("RF/GachaNetworkRF")
        if gRF and gRF:IsA("RemoteFunction") then
            local ok3, g1, g2 = pcall(function() return gRF:InvokeServer("CheckTime") end)
            rem = ok3 and PX.parseCooldownSeconds(g1, g2) or nil
        end
    end

    if rem and rem > 0 then
        F.GachaReadyUnix = os.time() + math.floor(rem)
        PX.gachaNotified = false
        PX.updateGachaLabel()
        if not silent then
            PX.toast((F.Lang == "en" and "Gacha ready in: " or "Con ") .. PX.formatGachaTime(rem) .. (F.Lang == "en" and "" or " nua random duoc!"))
        end
        return rem
    end

    local cached = (F.GachaReadyUnix or 0) - os.time()
    if cached > 0 then
        PX.updateGachaLabel()
        if not silent then
            PX.toast((F.Lang == "en" and "Gacha ready in: " or "Con ") .. PX.formatGachaTime(cached) .. (F.Lang == "en" and "" or " nua random duoc!"))
        end
        return cached
    end

    PX.updateGachaLabel()
    if not silent then
        PX.toast(F.Lang == "en" and "Gacha looks ready! Click Random Fruit." or "Co ve da den gio hoac bam Random Fruit de kiem tra!", "ok")
    end
    return 0
end

function PX.tryRollRemote(before)
    local ok, r1, r2, r3 = PX.invokeMulti("Cousin", "Buy")
    task.wait(0.35)
    local got = PX.findNewFruit(before)
    if got then return "got", got.Name, nil end

    local rem = ok and PX.parseCooldownSeconds(r1, r2, r3) or nil
    if rem and rem > 0 then return "cooldown", rem, nil end

    if r1 == true or r1 == 1 then
        return "got", "Devil Fruit", nil
    end

    local msg = (type(r1) == "string" and r1 ~= "" and r1) or (type(r2) == "string" and r2 ~= "" and r2)
    return "fail", msg or tostring(r1), nil
end

function PX.rollGacha()
    local before = PX.snapshotFruits()
    local status, val = PX.tryRollRemote(before)

    if status == "fail" then
        -- Neu dung xa Zioles (Blox Fruit Gacha), thu bay toi Zioles roi quay lai
        local r = PX.hrp()
        local zPos = PX.findNPCPos({ "Blox Fruit Gacha", "Zioles", "Dealer Cousin" }, Vector3.new(-5040, 315, -3030))
        if r and (zPos - r.Position).Magnitude > 250 then
            PX.toast(F.Lang == "en" and "Flying to Zioles (Gacha NPC)..." or "Dang bay toi Zioles (Blox Fruit Gacha)...")
            PX.moveTo(zPos, F.FlySpeed, nil, 0)
            local t0 = os.clock()
            while not F.Stop and os.clock() - t0 < 75 do
                local cr = PX.hrp()
                if not cr or (zPos - cr.Position).Magnitude <= 22 or not PX.Move.active then break end
                task.wait(0.2)
            end
            task.wait(0.25)
            local cr = PX.hrp()
            if cr and (zPos - cr.Position).Magnitude <= 35 then
                status, val = PX.tryRollRemote(before)
            end
        end
    end

    if status == "got" then
        F.GachaReadyUnix = os.time() + 7200
        PX.gachaNotified = false
        PX.updateGachaLabel()
        safe(PX.saveConfig)
        PX.toast((F.Lang == "en" and "Rolled: " or "Random ra: ") .. tostring(val) .. "!", "ok")
        if F.HookFruit then PX.hook("Random Fruit: " .. tostring(val)) end
        return
    end

    if status == "cooldown" then
        F.GachaReadyUnix = os.time() + math.floor(val)
        PX.gachaNotified = false
        PX.updateGachaLabel()
        safe(PX.saveConfig)
        PX.toast((F.Lang == "en" and "Cooldown: " or "Con ") .. PX.formatGachaTime(val) .. (F.Lang == "en" and "" or " nua random duoc!"), "err")
        return
    end

    -- Fallback: hoi lai thoi gian cooldown
    local rem = PX.checkGachaTime(true)
    if rem and rem > 0 then
        PX.toast((F.Lang == "en" and "Cooldown: " or "Con ") .. PX.formatGachaTime(rem) .. (F.Lang == "en" and "" or " nua random duoc!"), "err")
    else
        PX.toast("Gacha: " .. tostring(val or "Khong du Beli / dung gan Zioles"), "err")
    end
end

PX.button(PX.pgShop, "Random Fruit (Blox Fruit Gacha)", function()
    task.spawn(PX.rollGacha)
end, 3)
PX.button(PX.pgShop, "Xem thoi gian Random Fruit", function()
    task.spawn(PX.checkGachaTime, false)
end, 4)
PX.toggle(PX.pgShop, "Bao khi den gio Random Fruit", "GachaNotify", nil, 5)
PX.button(PX.pgShop, "Doi Xuong (Roll Bone)", function()
    PX.invoke("Bones", "Buy", 1, 1)
    PX.toast("Roll Bone!", "ok")
end, 6)
PX.button(PX.pgShop, "Mua Geppo (Nhay tren khong)", function() PX.invoke("BuyHaki", "Geppo"); PX.toast("Geppo!") end, 7)
PX.button(PX.pgShop, "Mua Buso Haki (Vu trang)", function() PX.invoke("BuyHaki", "Buso"); PX.toast("Buso Haki!") end, 8)
PX.button(PX.pgShop, "Mua Soru (Toc bien)", function() PX.invoke("BuyHaki", "Soru"); PX.toast("Soru!") end, 9)
PX.button(PX.pgShop, "Mua Ken Haki (Quan sat)", function() PX.invoke("KenTalk", "Buy"); PX.toast("Ken Haki!") end, 10)
PX.button(PX.pgShop, "Reset Stat (2500 Fragments)", function()
    task.spawn(function()
        PX.invoke("BlackbeardReward", "Refund", "1")
        local res = PX.invoke("BlackbeardReward", "Refund", "2")
        PX.toast("Stat Refund: " .. tostring(res or "OK"), "ok")
    end)
end, 11)
PX.button(PX.pgShop, "Doi Toc (3000 Fragments)", function()
    task.spawn(function()
        PX.invoke("BlackbeardReward", "Reroll", "1")
        local res = PX.invoke("BlackbeardReward", "Reroll", "2")
        PX.toast("Race Reroll: " .. tostring(res or "OK"), "ok")
    end)
end, 12)

PX.header(PX.pgShop, "VO THUAT (FIGHTING STYLE)", 13)
-- Map ten hien thi -> ten Tool (EN + VI) + WeaponName + NPC giao vien (Sea 3)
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

function PX.tryInvokeStyle(st, checkSwitched)
    local res1, res2 = nil, nil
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
        PX.invoke(st.cmd, st.startArg)
        task.wait(0.1)
        PX.invoke(st.cmd)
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
    -- 1. Neu dang co san trong tui/tren tay -> cam len ngay
    local already = PX.findToolByNames(st.tools)
    if already then
        local h = PX.hum()
        if h then safe(function() h:EquipTool(already) end) end
        PX.toast((F.Lang == "en" and "Already equipped: " or "Dang co san: ") .. already.Name, "ok")
        return
    end

    local beforeTool = PX.findTool("Melee")
    local beforeSig = PX.toolSignature(beforeTool)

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

    -- 2. Neu server tu choi doi tu xa -> tu bay toi NPC vo thuat roi doi lai
    if not got and st.npcs then
        local r = PX.hrp()
        local npcPos = PX.findNPCPos(st.npcs, st.pos)
        if r and npcPos and (npcPos - r.Position).Magnitude > 30 then
            PX.toast((F.Lang == "en" and "Flying to NPC for " or "Dang bay toi NPC ") .. st.label .. "...")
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
    safe(function() print("[PulseX Shop]", st.label, "res1=", res1, "res2=", res2) end)
    PX.toast(st.label .. " -> " .. raw, "err")
end

for i, st in ipairs(PX.STYLES) do
    PX.button(PX.pgShop, st.label, function()
        task.spawn(PX.buyOrEquipStyle, st)
    end, 13 + i)
end

PX.header(PX.pgShop, "NPC VO THUAT (SEA 3)", 28)
PX.STYLE_NPCS = {
    { "NPC Vo (Castle on the Sea)", { "Martial Arts Master", "Dark Step Teacher" }, Vector3.new(-5035, 315, -2980) },
    { "Uzoth (Dragon Talon - Hydra)", { "Uzoth" }, Vector3.new(5670, 1045, -638) },
    { "Godhuman / Electric Claw (Turtle)", { "Ancient Monk", "Previous Hero" }, Vector3.new(-12550, 338, -7500) },
    { "Shafi (Sanguine Art - Tiki)", { "Shafi" }, Vector3.new(-16518, 10, 1045) },
}
for i, npc in ipairs(PX.STYLE_NPCS) do
    PX.button(PX.pgShop, npc[1], function()
        local pos = PX.findNPCPos(npc[2], npc[3])
        PX.moveTo(pos, F.FlySpeed, nil, 0)
        PX.setAction((F.Lang == "en" and "Flying to " or "Bay toi ") .. npc[1])
        PX.toast((F.Lang == "en" and "Flying to " or "Bay toi ") .. npc[1])
    end, 28 + i)
end

-- ---------- CONFIG ----------
PX.pgCfg = PX.newTab("Config", "CONFIG", 12)
PX.header(PX.pgCfg, "LUU / TAI CAU HINH", 1)
PX.langBtn = PX.button(PX.pgCfg, "Ngon ngu: Tieng Viet (Bam de doi EN)", PX.switchLanguage, 2, ACCENT2)
PX.bindLang(function()
    PX.langBtn.Text = (F.Lang == "en") and "Language: English (Click for VI)" or "Ngon ngu: Tieng Viet (Bam de doi EN)"
end)
PX.button(PX.pgCfg, "Luu cau hinh hien tai", function()
    local how = PX.saveConfig()
    if how == "file" then
        PX.toast((F.Lang == "en" and "Saved to " or "Da luu ra file ") .. PX.CONFIG_FILE, "ok")
    elseif how == "memory" then
        PX.toast(F.Lang == "en" and "Saved to memory" or "Da luu tam (executor khong cho ghi file)")
    else
        PX.toast(F.Lang == "en" and "Save failed" or "Khong luu duoc cau hinh", "err")
    end
end, 3)
PX.button(PX.pgCfg, "Tai cau hinh da luu", function()
    if PX.loadConfig() then
        PX.toast(F.Lang == "en" and "Config loaded!" or "Da tai cau hinh", "ok")
    else
        PX.toast(F.Lang == "en" and "No saved config" or "Chua co cau hinh nao", "err")
    end
end, 4)
PX.button(PX.pgCfg, "Xoa cau hinh da luu", function()
    local done = false
    if type(delfile) == "function" then
        done = safe(function() delfile(PX.CONFIG_FILE); return true end) == true
    end
    if getgenv then getgenv()[PX.CONFIG_KEY] = nil; done = true end
    PX.toast(done and (F.Lang == "en" and "Config deleted" or "Da xoa cau hinh") or "Error")
end, 5, RED)

PX.header(PX.pgCfg, "WEBHOOK DISCORD", 5)
PX.textbox(PX.pgCfg, "Dan URL webhook Discord vao day", "HookURL", 6)
PX.toggle(PX.pgCfg, "Bao khi nhat duoc Devil Fruit", "HookFruit", nil, 7)
PX.toggle(PX.pgCfg, "Bao khi nhan vat chet", "HookDeath", nil, 8)
PX.toggle(PX.pgCfg, "Bao khi len level", "HookLevel", nil, 9)
PX.button(PX.pgCfg, "Gui thu webhook", function()
    if not F.HookURL or F.HookURL == "" then PX.toast("Chua co URL webhook"); return end
    PX.hook("Test webhook tu PulseX v4.7", true)
    PX.toast("Da gui thu (khong thay gi = executor chan POST)")
end, 10)
PX.note(PX.pgCfg, "Webhook can executor ho tro request / http_request. Velocity PC co the chan POST, luc do se khong thay tin nhan nao.", 11)

PX.showPage("Farm")

--====================== HIDE / SHOW & PULSE FX ======================
PX.uiVisible = false
PX.FloatBtn = PX.mk("TextButton", {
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
PX.corner(PX.FloatBtn, 23)
PX.FloatStroke = PX.mk("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2, Transparency = 0.15 }, PX.FloatBtn)
PX.FloatGrad = PX.pulseGrad(PX.FloatStroke, 45)

-- Keo tha nut noi PX (phan biet keo vs bam)
PX.fDrag, PX.fMoved, PX.fStart, PX.fPos = false, false, nil, nil
PX.FloatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        PX.fDrag = true
        PX.fMoved = false
        PX.fStart = input.Position
        PX.fPos = PX.FloatBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then PX.fDrag = false end
        end)
    end
end)
UIS.InputChanged:Connect(function(input)
    if PX.fDrag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - PX.fStart
        if d.Magnitude > 5 then PX.fMoved = true end
        PX.FloatBtn.Position = UDim2.new(PX.fPos.X.Scale, PX.fPos.X.Offset + d.X, PX.fPos.Y.Scale, PX.fPos.Y.Offset + d.Y)
    end
end)

function PX.setVisible(v)
    if v == PX.uiVisible then return end
    PX.uiVisible = v
    if v then
        PX.FloatBtn.Visible = false
        PX.Main.Visible = true
        PX.scr.Scale = PX.baseScale * 0.88
        PX.tw(PX.scr, 0.24, { Scale = PX.baseScale }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    else
        local t = PX.tw(PX.scr, 0.16, { Scale = PX.baseScale * 0.88 }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        t.Completed:Connect(function()
            if not PX.uiVisible then
                PX.Main.Visible = false
                PX.FloatBtn.Visible = true
            end
        end)
    end
end

PX.FloatBtn.MouseButton1Click:Connect(function()
    if PX.fMoved then return end
    PX.setVisible(true)
end)

PX.HideBtn.MouseButton1Click:Connect(function()
    PX.setVisible(false)
    PX.toast("Da an UI - bam RightShift hoac nut PX de mo lai")
end)
PX.CloseBtn.MouseButton1Click:Connect(function()
    PX.setVisible(false)
    PX.toast("Da an UI - bam RightShift hoac nut PX de mo lai")
end)

safe(function()
    UIS.InputBegan:Connect(function(input, gpe)
        if input.KeyCode == Enum.KeyCode.RightShift then
            PX.setVisible(not PX.uiVisible)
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
        if PX.Main.Visible then
            safe(function()
                PX.MainGrad.Rotation = rot
                PX.PulseDot.BackgroundTransparency = 0.15 + 0.45 * (0.5 + 0.5 * math.sin(pulse))
            end)
        elseif PX.FloatBtn.Visible then
            safe(function() PX.FloatGrad.Rotation = rot end)
        end
        task.wait(0.04)
    end
end)

--====================== RESPAWN HOOK ======================
PX.noClipApplied = false

function PX.bindChar(c)
    if not c then return end
    local h = c:WaitForChild("Humanoid", 10)
    if h then
        safe(function()
            h.Died:Connect(function()
                if F.HookDeath then
                    PX.hook("Nhan vat da chet | Level " .. tostring(PX.statValue("Level")))
                end
            end)
        end)
    end
end

if plr.Character then
    task.spawn(function() safe(PX.bindChar, plr.Character) end)
end

safe(function()
    plr.CharacterAdded:Connect(function(c)
        task.wait(1)
        PX.stopMove()
        PX.noClipApplied = false
        PX.origCollide = {}
        local h = PX.hum()
        if h then
            if F.SpeedOn then safe(function() h.WalkSpeed = F.Speed end) end
            if F.JumpOn then safe(function() h.JumpPower = F.Jump; h.UseJumpPower = true end) end
        end
        PX.clearHold()
        task.spawn(function() safe(PX.bindChar, c) end)
        PX.setAction("Da hoi sinh - tiep tuc")
    end)
end)

--====================== RENDERSTEPPED & STEPPED (movement + noclip) ======================
-- Chay o RenderPriority.Character (truoc Camera update = 200) -> camera bam theo muot 0 giat
safe(function() RS:UnbindFromRenderStep("PulseX_Move") end)
PX.boundOK = safe(function()
    RS:BindToRenderStep("PulseX_Move", Enum.RenderPriority.Camera.Value - 1, function(dt)
        if F.Stop then return end
        safe(PX.stepMove, dt)
    end)
    return true
end)
if not PX.boundOK then
    safe(function()
        RS.Heartbeat:Connect(function(dt)
            if F.Stop then return end
            safe(PX.stepMove, dt)
        end)
    end)
end

safe(function()
    RS.Stepped:Connect(function()
        if F.Stop then return end
        local need = F.NoClip or PX.Move.target ~= nil or PX.Hold.part ~= nil or F.Fly
        if need then
            PX.applyNoClip()
        elseif PX.noclipActive then
            PX.restoreNoClip()
        end
    end)
end)

--====================== SKILL / ATTACK ======================
PX.skillKeys = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V }
PX.skillIdx = 0

function PX.doSkill(kind)
    local c = PX.char()
    if not c then return end
    PX.equipTool(kind)
    local keys = {}
    for ch in tostring(F.SkillKeys or "ZXCV"):upper():gmatch("[ZXCVF]") do
        keys[#keys + 1] = Enum.KeyCode[ch]
    end
    if #keys == 0 then return end
    PX.skillIdx = PX.skillIdx % #keys + 1
    PX.pressKey(keys[PX.skillIdx])
end

-- ten quai muc tieu theo che do farm
function PX.farmWant()
    local m = F.FarmMode
    if m == "Name" or m == "Mastery" then return F.MobName or "" end
    if m == "Quest" then
        local q = PX.questMobFromUI()
        if q then return q end
        local cq = PX.currentQuest()
        return cq and cq[2] or ""
    end
    if m == "Level" then
        if PX.hasQuest() then
            local q = PX.questMobFromUI()
            if q then return q end
        end
        local cq = PX.currentQuest()
        local lvl = safe(function() return plr.Data.Level.Value end) or 0
        if not F.Quest and tostring(F.QuestOverride or "") == "" and lvl >= 2750 then
            local hi = PX.bestSpawnMobForLevel(lvl)
            if hi then return hi end
        end
        return cq and cq[2] or ""
    end
    return ""
end

-- het quest -> bay ve NPC (neu da biet vi tri) roi nhan lai
PX.questTick = 0
function PX.handleQuest(r)
    if PX.hasQuest() then return false end
    if os.clock() - PX.questTick < 3 then return false end
    local cq = PX.currentQuest()
    local npcPos = PX.resolveQuestNPCPos(cq) or PX.questNPCPos
    if npcPos and (npcPos - r.Position).Magnitude > 25 then
        PX.clearHold()
        if not PX.Move.target then PX.moveTo(npcPos, F.FlySpeed) end
        PX.setAction("Het quest - bay ve NPC quest")
        return true
    end
    PX.questTick = os.clock()
    if PX.Move.target then PX.stopMove() end
    PX.startQuest()
    return false -- nhan xong (hoac loi) van farm tiep
end

function PX.farmStep(r)
    -- tu nhan quest (che do Quest / Level)
    if F.Quest and (F.FarmMode == "Quest" or F.FarmMode == "Level") then
        if PX.handleQuest(r) then return end
    end

    local want = PX.farmWant()
    local cq = PX.currentQuest()
    local rng = (want ~= "") and math.max(F.Range, 3000) or F.Range
    local part, model = PX.nearestMob(rng, want)

    if not part then
        PX.clearHold()
        if PX.enterSubmergedIfNeeded(r, want) then return end
        local sp = PX.spawnPointFor(want) or (cq and PX.spawnPointFor(cq[2]))
        if sp and not PX.Move.target then
            PX.moveTo(sp.Position, F.FlySpeed, nil, F.Height)
            PX.setAction("Bay toi bai quai: " .. want)
        elseif not sp then
            PX.setAction("Khong thay quai" .. (want ~= "" and (": " .. want) or " trong tam"))
        end
        return
    end

    local dist = (part.Position - r.Position).Magnitude
    if dist > F.Height + 25 then
        PX.clearHold()
        if not PX.Move.target then
            PX.moveTo(part.Position, F.FlySpeed, function()
                local p2 = PX.nearestMob(rng, want)
                return p2 and p2.Position or nil
            end, F.Height)
            PX.setAction("Bay toi " .. model.Name .. " - con " .. math.floor(dist) .. " studs")
        end
        return
    end

    if PX.Move.target then PX.stopMove() end
    PX.Hold.part, PX.Hold.model = part, model
    if F.BringMob then PX.bringMobs(model) end

    if F.FarmMode == "Mastery" then
        local mh = model:FindFirstChildOfClass("Humanoid")
        local pct = (mh and mh.MaxHealth > 0) and (mh.Health / mh.MaxHealth * 100) or 100
        if pct <= F.MasteryHP then
            PX.setAction("Mastery - xa skill " .. F.MasteryWeapon .. " (" .. math.floor(pct) .. "%)")
            PX.doSkill(F.MasteryWeapon)
        else
            PX.setAction("Mastery - danh M1 (" .. math.floor(pct) .. "%)")
            PX.doAttack(F.Weapon)
        end
    else
        PX.setAction("Dang danh " .. model.Name)
        PX.doAttack(F.Weapon)
        if F.Skill then PX.doSkill(F.Weapon) end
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
            local h = PX.hum()
            if h then
                if F.SpeedOn and math.abs(h.WalkSpeed - F.Speed) > 0.5 then h.WalkSpeed = F.Speed end
                if F.JumpOn and math.abs(h.JumpPower - F.Jump) > 0.5 then
                    safe(function() h.JumpPower = F.Jump; h.UseJumpPower = true end)
                end
            end

            -- noclip da duoc giu lien tuc trong RS.Stepped khi bay/farm/bat NoClip

            local r = PX.hrp()

            -- AUTO BUSO (1.5s / lan)
            if F.Buso and os.clock() - busoTick > 1.5 then
                busoTick = os.clock()
                local c = PX.char()
                if c and not c:FindFirstChild("HasBuso") then PX.invoke("Buso") end
            end

            -- UU TIEN: ne HP thap > boss > fruit > farm > chest
            local dodging = F.SeaDodge and r and PX.hpPercent() < F.SeaHP and PX.findSeaBeast() ~= nil
            local bossHere = F.BossAuto and r and PX.findBoss(F.BossRange) ~= nil
            local fruitHere = false
            if F.Fruit and r then
                local f0 = PX.findFruits()[1]
                fruitHere = f0 ~= nil and (f0.pos - r.Position).Magnitude < F.FruitRange
            end
            local busy = dodging or bossHere or fruitHere
            if busy and PX.Hold.part then PX.clearHold() end

            -- FARM
            if F.Farm and r and not busy then
                PX.farmStep(r)
                busy = true
            elseif F.Attack then
                PX.setAction("Auto attack")
                PX.doAttack()
                if F.Skill then PX.doSkill() end
            elseif F.Skill then
                PX.doSkill()
                PX.setAction("Farm skill")
            end

            -- CHEST
            if F.Chest and r and not busy then
                local list = PX.findChests()
                local target = nil
                for _, c in ipairs(list) do
                    if not PX.isBlacklisted(c.pos) then
                        target = c
                        break
                    end
                end
                if target then
                    busy = true
                    local dist = (target.pos - r.Position).Magnitude
                    if dist > 12 then
                        if not PX.Move.target then
                            PX.moveTo(target.pos, F.FlySpeed, nil, 0)
                            PX.setAction("Bay toi chest - con " .. tostring(math.floor(dist)) .. " studs")
                        end
                    else
                        if PX.Move.target then PX.stopMove() end
                        PX.setAction("Dang nhat chest")
                        PX.openChest(target)
                        task.wait(math.max(0.15, F.ChestDelay * 0.05))
                    end
                else
                    PX.setAction("Khong con chest (dang cho respawn)")
                end
            end

            -- FRUIT
            if F.Fruit and r and not dodging and not bossHere then
                local f = nil
                for _, item in ipairs(PX.findFruits()) do
                    if (item.pos - r.Position).Magnitude < F.FruitRange and not PX.isBlacklisted(item.pos) then
                        f = item
                        break
                    end
                end
                if f then
                    if (f.pos - r.Position).Magnitude > 8 then
                        if not PX.Move.target then
                            PX.moveTo(f.pos, F.FlySpeed, nil, 0)
                            PX.setAction("Bay toi fruit: " .. f.name)
                        end
                    else
                        if PX.Move.target then PX.stopMove() end
                        safe(function() r.CFrame = CFrame.new(f.pos) end)
                        if F.HookFruit and not fruitNoti[f.name] then
                            fruitNoti[f.name] = true
                            PX.hook("Nhat duoc Devil Fruit: " .. tostring(f.name))
                        end
                    end
                end
            end

            -- QUEST: da chuyen vao farmStep (tu nhan lai khi het quest)

            -- STAT (throttle 1s/lan)
            statTick = statTick + 1
            if F.StatAuto and statTick % 5 == 0 then
                PX.invoke("AddPoint", PX.STATS[PX.statIdx], 1)
            end

            -- RAID KILL
            if F.RaidKill and r and not busy then
                local t = PX.nearestMob(F.Range)
                if t then
                    busy = true
                    local dist = (t.Position - r.Position).Magnitude
                    if dist > F.AttackDist then
                        if not PX.Move.target then
                            PX.moveTo(t.Position, F.FlySpeed, nil, F.Height)
                            PX.setAction("Raid - bay toi quai con " .. tostring(math.floor(dist)))
                        end
                    else
                        if PX.Move.target then PX.stopMove() end
                        PX.setAction("Raid - dang danh quai")
                        PX.doAttack()
                        if F.Skill then PX.doSkill() end
                    end
                end
            end

            -- SEA BEAST
            if F.SeaKill and r and not busy then
                local b = PX.findSeaBeast()
                if b then
                    busy = true
                    local dist = (b.Position - r.Position).Magnitude
                    if dist > F.AttackDist then
                        if not PX.Move.target and not PX.isBlacklisted(b.Position) then
                            PX.moveTo(b.Position, F.FlySpeed, nil, F.Height)
                            PX.setAction("Bay toi Sea Beast con " .. tostring(math.floor(dist)))
                        end
                    else
                        if PX.Move.target then PX.stopMove() end
                        PX.setAction("Dang danh Sea Beast")
                        PX.doAttack()
                        if F.Skill then PX.doSkill() end
                    end
                end
            end

            -- SEA DODGE (HP thap -> bay ra xa bang toc do an toan)
            if dodging then
                local b = PX.findSeaBeast()
                if b and not PX.Move.target then
                    local dir = (r.Position - b.Position)
                    if dir.Magnitude < 1 then dir = Vector3.new(0, 1, 0) end
                    local away = r.Position + dir.Unit * 140
                    PX.moveTo(away, F.FlySpeed, nil, 15)
                    PX.setAction("HP thap - dang ne!")
                end
            end

            -- PVP
            if F.PvPAuto and r and not busy then
                local p, pd = PX.nearestPlayer(F.PvPRange)
                if p then
                    if F.PvPBehind and pd > 12 then
                        local pos = PX.behindPlayer(p)
                        if pos and not PX.Move.target then
                            PX.moveTo(pos, F.FlySpeed)
                            PX.setAction("TP sau lung player")
                        end
                    elseif pd > F.AttackDist then
                        if not PX.Move.target then
                            PX.moveTo(p.Position, F.FlySpeed)
                            PX.setAction("Bay toi player con " .. tostring(math.floor(pd)))
                        end
                    else
                        if PX.Move.target then PX.stopMove() end
                        PX.setAction("Dang danh player")
                        PX.doAttack()
                        if F.Skill then PX.doSkill() end
                    end
                else
                    PX.setAction("Khong co player trong tam")
                end
            end

            -- BOSS
            if F.BossAuto and r and not dodging then
                local b, bd = PX.findBoss(F.BossRange)
                if b then
                    local dist = (b.Position - r.Position).Magnitude
                    if dist > F.AttackDist then
                        if not PX.Move.target and not PX.isBlacklisted(b.Position) then
                            PX.moveTo(b.Position, F.FlySpeed, function()
                                local b2 = PX.findBoss(F.BossRange)
                                return b2 and b2.Position or nil
                            end)
                            PX.setAction("Bay toi boss - con " .. tostring(math.floor(dist)))
                        end
                    else
                        if PX.Move.target then PX.stopMove() end
                        PX.setAction("Dang danh boss")
                        PX.doAttack()
                        if F.Skill then PX.doSkill() end
                    end
                else
                    PX.setAction("Khong thay boss trong tam")
                end
            end

            -- STATUS & GACHA TIMER (moi ~0.5s)
            statusTick = statusTick + 1
            if statusTick % 5 == 0 then
                PX.updateGachaLabel()
                if F.GachaNotify and (F.GachaReadyUnix or 0) > 0 and os.time() >= F.GachaReadyUnix and not PX.gachaNotified then
                    PX.gachaNotified = true
                    F.GachaReadyUnix = 0
                    PX.updateGachaLabel()
                    PX.toast(F.Lang == "en" and "Blox Fruit Gacha is READY!" or "Den gio Random Fruit roi!", "ok")
                    if F.HookFruit then PX.hook("Blox Fruit Gacha is READY!") end
                end
                local lvl  = PX.statValue("Level")
                if F.HookLevel and lvl and lastLvl and tonumber(lvl) and tonumber(lastLvl)
                   and tonumber(lvl) > tonumber(lastLvl) then
                    PX.hook("Len level: " .. tostring(lastLvl) .. " -> " .. tostring(lvl))
                end
                if lvl then lastLvl = lvl end
                local beli = PX.statValue("Beli")
                local frag = PX.statValue("Fragments")
                local pg2  = PX.pingValue()
                local cnt  = #Players:GetPlayers()
                local jid  = tostring(game.JobId)
                if #jid > 10 then jid = jid:sub(1, 10) .. "..." end
                local pos  = "?"
                if r then
                    pos = string.format("%.0f, %.0f, %.0f", r.Position.X, r.Position.Y, r.Position.Z)
                end
                PX.statusLbl.Text = string.format(
                    "Level      : %s\nBeli       : %s\nFragments  : %s\nPing       : %s ms\nPlayers    : %s\nJobID      : %s\nVi tri     : %s\nTrang thai : %s",
                    tostring(lvl), tostring(beli), tostring(frag), tostring(pg2),
                    tostring(cnt), jid, pos, tostring(F.Action)
                )
            end

            -- ESP: ticker, moi module co interval rieng
            PX.tickESP()
        end)

        task.wait(F.Farm and 0.1 or 0.2)
    end
end)

--====================== ANTI AFK ======================
safe(function()
    plr.Idled:Connect(function()
        if F.AntiAFK and VU then
            VU:CaptureController()
            VU:ClickButton2(Vector2.new())
        end
    end)
end)

--====================== STARTUP PULSE INTRO ======================
function PX.playIntro()
    local overlay = PX.mk("Frame", {
        BackgroundColor3 = Color3.fromRGB(6, 8, 14),
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        ZIndex = 50,
    }, sg)

    PX.introOverlay = overlay

    local function spawnRing(col, delayT, maxSz, dur)
        task.delay(delayT or 0, function()
            if not overlay or not overlay.Parent then return end
            local ring = PX.mk("Frame", {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0, 36, 0, 36),
                ZIndex = 51,
            }, overlay)
            PX.corner(ring, 999)
            local st = PX.mk("UIStroke", { Color = col, Thickness = 2.6, Transparency = 0 }, ring)
            PX.tw(ring, dur or 0.9, { Size = UDim2.new(0, maxSz or 300, 0, maxSz or 300) }, Enum.EasingStyle.Expo)
            PX.tw(st, dur or 0.9, { Transparency = 1, Thickness = 0.5 }, Enum.EasingStyle.Quad)
            task.delay((dur or 0.9) + 0.05, function() safe(function() ring:Destroy() end) end)
        end)
    end

    local card = PX.mk("Frame", {
        BackgroundColor3 = BG,
        BackgroundTransparency = 0.05,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 270, 0, 138),
        BorderSizePixel = 0,
        ZIndex = 52,
    }, overlay)
    PX.corner(card, 14)
    local cScale = PX.mk("UIScale", { Scale = 0.6 }, card)
    local cStroke = PX.mk("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.8, Transparency = 0.1 }, card)
    PX.pulseGrad(cStroke, 30)

    local badge = PX.mk("Frame", {
        BackgroundColor3 = Color3.new(1, 1, 1),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 14),
        Size = UDim2.new(0, 42, 0, 42),
        BorderSizePixel = 0,
        ZIndex = 53,
    }, card)
    PX.corner(badge, 12)
    PX.pulseGrad(badge, 45)
    PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Font = Enum.Font.GothamBlack,
        Text = "PX",
        TextColor3 = BG,
        TextSize = 18,
        ZIndex = 54,
    }, badge)

    local title = PX.mk("TextLabel", {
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

    local sub = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 86),
        Size = UDim2.new(1, 0, 0, 16),
        Font = Enum.Font.GothamMedium,
        Text = "BLOX FRUITS  •  v4.7",
        TextColor3 = ACCENT,
        TextTransparency = 1,
        TextSize = 10,
        ZIndex = 53,
    }, card)

    local bootLbl = PX.mk("TextLabel", {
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

    local barBg = PX.mk("Frame", {
        BackgroundColor3 = BG3,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 108),
        Size = UDim2.new(0, 210, 0, 6),
        BorderSizePixel = 0,
        ZIndex = 53,
    }, card)
    PX.corner(barBg, 3)

    local barFill = PX.mk("Frame", {
        BackgroundColor3 = Color3.new(1, 1, 1),
        Size = UDim2.new(0, 0, 1, 0),
        BorderSizePixel = 0,
        ZIndex = 54,
    }, barBg)
    PX.corner(barFill, 3)
    PX.pulseGrad(barFill, 0)

    -- Chay chuoi hieu ung PulseX (~1.7s)
    PX.tw(overlay, 0.25, { BackgroundTransparency = 0.42 })
    PX.tw(cScale, 0.42, { Scale = 1 }, Enum.EasingStyle.Back)
    spawnRing(ACCENT, 0.04, 340, 0.95)
    spawnRing(ACCENT2, 0.20, 290, 0.9)
    spawnRing(ACCENT, 0.38, 240, 0.85)
    task.wait(0.18)
    PX.tw(title, 0.32, { TextTransparency = 0 })
    PX.tw(sub, 0.36, { TextTransparency = 0 })
    PX.tw(bootLbl, 0.3, { TextTransparency = 0 })
    PX.tw(barFill, 0.55, { Size = UDim2.new(0.55, 0, 1, 0) }, Enum.EasingStyle.Quad)
    task.wait(0.52)
    bootLbl.Text = F.Lang == "en" and "Loading Modules (VI / EN)..." or "Dang nap Module (VI / EN)..."
    PX.tw(barFill, 0.5, { Size = UDim2.new(1, 0, 1, 0) }, Enum.EasingStyle.Quint)
    task.wait(0.52)
    bootLbl.Text = F.Lang == "en" and "System Online!" or "San sang hoat dong!"
    bootLbl.TextColor3 = Color3.fromRGB(52, 232, 158)
    task.wait(0.18)

    -- Song xung kich cuoi -> mo cua so chinh
    spawnRing(ACCENT, 0, 440, 0.65)
    PX.tw(cScale, 0.26, { Scale = 1.12 }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
    PX.tw(card, 0.24, { BackgroundTransparency = 1 })
    PX.tw(title, 0.2, { TextTransparency = 1 })
    PX.tw(sub, 0.2, { TextTransparency = 1 })
    PX.tw(bootLbl, 0.2, { TextTransparency = 1 })
    PX.tw(cStroke, 0.2, { Transparency = 1 })
    PX.tw(overlay, 0.32, { BackgroundTransparency = 1 })
    task.wait(0.24)
    PX.setVisible(true)
    task.wait(0.3)
    safe(function() overlay:Destroy() end)
end

--====================== START ======================
PX.setAction("PulseX v4.7")
task.spawn(function()
    safe(PX.playIntro)
    safe(function()
        if PX.introOverlay then
            PX.introOverlay:Destroy()
            PX.introOverlay = nil
        end
    end)
    if not PX.uiVisible and not PX.FloatBtn.Visible then
        safe(function()
            PX.uiVisible = true
            PX.FloatBtn.Visible = false
            PX.Main.Visible = true
            PX.fit()
            PX.scr.Scale = PX.baseScale
        end)
    end
    PX.toast(F.Lang == "en" and "PulseX v4.7 - Ready!" or "PulseX v4.7 - San sang!", "ok")
    task.wait(1)
    safe(PX.checkGachaTime, true)
end)
safe(function()
    print("[PulseX] v4.7 loaded OK | Parent:", sg.Parent and sg.Parent:GetFullName() or "nil")
end)
