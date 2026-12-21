--[[
=====================================================================
    PulseX Hub  v5.0   |   Blox Fruits        (21/12/2026)
    ---------------------------------------------------------------
    - Pure Roblox ScreenGui (No Rayfield / No Drawing / No external lib)
    - Compatible: Velocity, Volcano, Solara, Delta, Fluxus, Arceus X, CodeX, Hydrogen
    - Two-layer Smoked Glass UI + Sidebar Search + 12 Streamlined Tabs
    - Bilingual VI / EN + 5 Live Themes (PulseX Cyan, Banana Gold, Violet, Crimson, Emerald)
    - RightShift to toggle UI (or draggable floating PX emblem)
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
    Height         = 12,
    FastAttack     = true,
    BringMob       = true,
    BringRange     = 280,
    MasteryHP      = 30,
    MasteryWeapon  = "Blox Fruit",
    SkillKeys      = "ZXCV",
    QuestOverride  = "",
    AutoCakeDim    = false,
    SafeSky        = false,
    SafeSkyHP      = 30,
    AutoV3         = false,
    AutoV4         = false,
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
    GachaNotify    = true,
    GachaReadyUnix = 0,
    AutoBone       = false,
    SelectedStyle  = "Dragon Talon",
    -- quest / stat
    Quest          = true,
    StatAuto       = false,
    StatPriority   = "Melee",
    -- moving
    FlySpeed       = 220,
    FlyHeight      = 120,
    TPMode         = "fly",          -- "fly" | "instant"
    Fly            = false,
    SelectedIsland = "",
    -- esp
    ESPPlayer      = false,
    ESPMob         = false,
    ESPChest       = false,
    ESPFruit       = false,
    ESPBoss        = false,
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
    -- raid
    RaidAuto       = false,
    RaidKill       = false,
    RaidType       = "Normal",       -- "Normal" | "Advanced"
    RaidChip       = "Flame",
    -- sea event
    SeaKill        = false,
    SeaDodge       = false,
    SeaHP          = 30,
    SeaRange       = 800,
    BoatSpeedOn    = false,
    BoatSpeed      = 300,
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

safe(function() print("[PulseX] Booting v5.0...") end)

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
    -- Controls
    ["Random Fruit (Gacha)"] = "Random Fruit (Gacha)",
    ["Tu dong Random Fruit"] = "Auto Random Fruit",
    ["Bao khi den gio Random"] = "Notify When Gacha Ready",
    ["Xem thoi gian Random"] = "Check Gacha Cooldown",
    ["Doi Xuong (Roll Bone)"] = "Roll Bones",
    ["Tu dong Doi Xuong"] = "Auto Roll Bones",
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
    Size = UDim2.new(0, 560, 0, 375),
    ClipsDescendants = true,
    Visible = false,
}, sg)
PX.corner(PX.Main, 7)
PX.MainStroke = PX.mk("UIStroke", {
    Color = THEME.ShellRim,
    Thickness = 1,
    Transparency = 0.72,
}, PX.Main)

PX.baseScale = 1
PX.scr = PX.mk("UIScale", { Scale = 1 }, PX.Main)
function PX.fit()
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    PX.baseScale = math.clamp(math.min((vp.X - 24) / 560, (vp.Y - 24) / 375), 0.55, 1.05)
    if PX.Main.Visible then PX.scr.Scale = PX.baseScale end
end
PX.fit()
safe(function()
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(PX.fit)
end)

-- Outer Top Bar (30px)
PX.Top = PX.mk("Frame", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 0, 30),
    BorderSizePixel = 0,
}, PX.Main)

PX.TopEmblem = PX.mk("Frame", {
    BackgroundColor3 = THEME.Accent,
    Position = UDim2.new(0, 8, 0.5, -10),
    Size = UDim2.new(0, 20, 0, 20),
    BorderSizePixel = 0,
}, PX.Top)
PX.corner(PX.TopEmblem, 10)
PX.bindAccent(function() PX.TopEmblem.BackgroundColor3 = THEME.Accent end)
PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 1, 0),
    Font = Enum.Font.GothamBlack,
    Text = "PX",
    TextColor3 = THEME.Panel,
    TextSize = 9,
}, PX.TopEmblem)

PX.TopTitle = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 280, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "PulseX Hub - Blox Fruits",
    TextColor3 = Color3.fromRGB(246, 248, 252),
    TextSize = 13,
}, PX.Top)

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
    Position = UDim2.new(0, 6, 0, 32),
    Size = UDim2.new(0, 152, 1, -38),
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, PX.Main)
PX.corner(PX.SidebarWrap, 5)

PX.SearchBox = PX.mk("Frame", {
    BackgroundColor3 = THEME.InputDim,
    Position = UDim2.new(0, 6, 0, 6),
    Size = UDim2.new(1, -12, 0, 24),
    BorderSizePixel = 0,
}, PX.SidebarWrap)
PX.corner(PX.SearchBox, 4)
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
    Position = UDim2.new(0, 4, 0, 35),
    Size = UDim2.new(1, -8, 1, -40),
    BorderSizePixel = 0,
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = Color3.fromRGB(190, 195, 205),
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
    Position = UDim2.new(0, 163, 0, 32),
    Size = UDim2.new(1, -169, 1, -38),
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, PX.Main)
PX.corner(PX.RightWrap, 5)

PX.SubHeader = PX.mk("Frame", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 0, 28),
    BorderSizePixel = 0,
}, PX.RightWrap)
PX.PageTitleLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 10, 0, 0),
    Size = UDim2.new(0, 180, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "Shop",
    TextColor3 = THEME.Text,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, PX.SubHeader)
PX.StatusLbl = PX.mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 165, 0, 0),
    Size = UDim2.new(1, -196, 1, 0),
    Font = Enum.Font.GothamMedium,
    Text = "San sang",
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
PX.mk("Frame", {
    BackgroundColor3 = THEME.RowStroke,
    BackgroundTransparency = 0.35,
    Position = UDim2.new(0, 8, 1, -1),
    Size = UDim2.new(1, -16, 0, 1),
    BorderSizePixel = 0,
}, PX.SubHeader)

PX.Content = PX.mk("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 0, 0, 30),
    Size = UDim2.new(1, 0, 1, -34),
}, PX.RightWrap)

function PX.setAction(s)
    F.Action = tostring(s or "")
    safe(function() if PX.StatusLbl then PX.StatusLbl.Text = F.Action end end)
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
PX.searchItems = {}
PX.activeTab = nil
PX.uiSync = {}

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
        else
            b.BackgroundTransparency = 1
            b.TextColor3 = Color3.fromRGB(196, 202, 214)
            b.Font = Enum.Font.GothamSemibold
            if bar then bar.Visible = false end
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
    if q == "" then
        for _, it in ipairs(PX.searchItems) do
            if it.row then it.row.Visible = true end
        end
        return
    end
    local hitsByTab = {}
    for _, it in ipairs(PX.searchItems) do
        local m = it.text:find(q, 1, true) ~= nil
        if it.row then it.row.Visible = m end
        if m then hitsByTab[it.tab] = (hitsByTab[it.tab] or 0) + 1 end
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

function PX.newTab(name, label, order)
    local b = PX.mk("TextButton", {
        BackgroundColor3 = THEME.TabActive,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 25),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamSemibold,
        Text = "   " .. tr(label),
        TextColor3 = Color3.fromRGB(196, 202, 214),
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        LayoutOrder = order,
        AutoButtonColor = false,
    }, PX.Sidebar)
    PX.corner(b, 4)
    PX.bindLang(function() b.Text = "   " .. tr(label) end)

    local bar = PX.mk("Frame", {
        BackgroundColor3 = THEME.Accent,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 2, 0.5, 0),
        Size = UDim2.new(0, 3, 0, 14),
        BorderSizePixel = 0,
        Visible = false,
    }, b)
    PX.corner(bar, 2)

    PX.tabBtns[name] = b
    PX.tabBars[name] = bar
    PX.tabTitles[name] = label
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
        Size = UDim2.new(1, 0, 0, 24),
        LayoutOrder = order or 1,
    }, parent)
    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 2),
        Size = UDim2.new(1, 0, 0, 18),
        Font = Enum.Font.GothamBold,
        Text = tr(text),
        TextColor3 = THEME.Text,
        TextSize = 11.5,
        TextXAlignment = Enum.TextXAlignment.Center,
    }, row)
    local line = PX.mk("Frame", {
        BackgroundColor3 = THEME.Accent,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -1),
        Size = UDim2.new(0.96, 0, 0, 1.5),
        BorderSizePixel = 0,
    }, row)
    PX.bindLang(function() lbl.Text = tr(text) end)
    PX.bindAccent(function() line.BackgroundColor3 = THEME.Accent end)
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
    PX.corner(row, 4)
    PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)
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
    PX.corner(row, 4)
    PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)

    local lbl = PX.mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, desc and 5 or 0),
        Size = UDim2.new(1, -40, 0, desc and 17 or h),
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

    local box = PX.mk("Frame", {
        BackgroundColor3 = THEME.BoxOff,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 17, 0, 17),
        BorderSizePixel = 0,
    }, row)
    PX.corner(box, 3)
    local bst = PX.mk("UIStroke", { Color = THEME.AccentDim, Thickness = 1.5 }, box)

    local function paint(anim)
        local on = F[key] == true
        local bgCol = on and THEME.Accent or THEME.BoxOff
        local sCol  = on and THEME.Accent or THEME.AccentDim
        if anim then
            PX.tw(box, 0.14, { BackgroundColor3 = bgCol })
            PX.tw(bst, 0.14, { Color = sCol })
        else
            box.BackgroundColor3 = bgCol
            bst.Color = sCol
        end
    end
    paint(false)
    PX.bindAccent(function() paint(false) end)
    PX.uiSync["t_" .. key] = function() paint(false) end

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
    PX.corner(row, 4)
    PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)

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
    PX.corner(btn, 4)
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
    PX.corner(row, 4)
    PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)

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
    PX.uiSync["n_" .. key] = function() tb.Text = tostring(F[key]) end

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
    PX.corner(row, 4)
    PX.mk("UIStroke", { Color = THEME.RowStroke, Thickness = 1 }, row)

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
    PX.uiSync["b_" .. key] = function() box.Text = tostring(F[key] or "") end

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
    PX.uiSync["d_" .. key] = updateTitle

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
    for _, fn in pairs(PX.uiSync) do safe(fn) end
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

-- Fast Attack (hits up to 8 mobs simultaneously)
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
        if h and p and h.Health > 0 and (p.Position - r.Position).Magnitude <= (range or 65) then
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
    local folder = PX.enemiesFolder()
    if folder then
        for _, m in ipairs(folder:GetChildren()) do
            local nm = m.Name:gsub("%s*%[.-%]", ""):gsub("%s+$", "")
            if nm ~= "" and not seen[nm] then
                seen[nm] = true
                out[#out + 1] = nm
            end
        end
    end
    table.sort(out)
    return (#out > 0) and out or { "No mobs nearby" }
end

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

-- Bring Mob (with SimulationRadius boost for smoother clustering)
function PX.bringMobs(model)
    local folder = PX.enemiesFolder()
    local root = model and model:FindFirstChild("HumanoidRootPart")
    if not folder or not root then return end
    if type(sethiddenproperty) == "function" then
        safe(function() sethiddenproperty(plr, "SimulationRadius", math.huge) end)
    end
    local targetCF = (PX.Hold.anchor and CFrame.new(PX.Hold.anchor.X, root.Position.Y, PX.Hold.anchor.Z)) or root.CFrame
    for _, m in ipairs(folder:GetChildren()) do
        if m ~= model and m.Name == model.Name then
            local p = m:FindFirstChild("HumanoidRootPart")
            local h = m:FindFirstChildOfClass("Humanoid")
            if p and h and h.Health > 0 and (p.Position - root.Position).Magnitude <= (F.BringRange or 280) then
                safe(function()
                    p.CFrame = targetCF
                    p.CanCollide = false
                    p.AssemblyLinearVelocity = Vector3.zero
                    h.WalkSpeed = 0
                    h.JumpPower = 0
                end)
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

--====================== 3-STAGE ZERO-VELOCITY FLIGHT ENGINE ======================
PX.flyBV        = nil
PX.origCollide  = {}
PX.noclipParts  = {}
PX.noclipChar   = nil
PX.noclipActive = false
PX.safeSkyActive = false

PX.Move = {
    target = nil, speed = 220, t = 0, lastPos = nil,
    stuck = 0, active = false, reT = 0, follow = nil,
    yOffset = 0, streamT = 0, climbed = false,
}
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
    if not PX.Hold.part and not F.Fly and not PX.safeSkyActive then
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
    if F.TPMode == "instant" then
        PX.releaseFlightRig()
        safe(function()
            r.CFrame = CFrame.new(dest)
            r.AssemblyLinearVelocity = Vector3.zero
        end)
        return
    end
    PX.Move.target = dest
    PX.Move.follow = follow
    PX.Move.yOffset = oy
    PX.Move.speed = math.clamp(speed or F.FlySpeed or 220, 100, 300)
    PX.Move.t, PX.Move.stuck, PX.Move.reT, PX.Move.streamT = 0, 0, 0, 0
    PX.Move.lastPos = r.Position
    PX.Move.active = true
    PX.Move.climbed = false
    PX.applyNoClip()
    PX.ensureZeroBV()
    if (dest - r.Position).Magnitude > 1200 then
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

    -- Free Fly (WASD + Space / Ctrl)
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
                if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0, 1, 0) end
            end
            bv.Velocity = Vector3.zero
            if dir.Magnitude > 0 then
                local step = math.clamp(F.FlySpeed or 220, 100, 300) * math.min(dt, 0.033)
                local rot = r.CFrame - r.CFrame.Position
                safe(function() r.CFrame = CFrame.new(r.Position + dir.Unit * step) * rot end)
            end
        end
        return
    end

    -- Hold smoothly above mob while attacking
    if not PX.Move.target then
        local hh = PX.Hold.model and PX.Hold.model:FindFirstChildOfClass("Humanoid")
        if (F.Farm or F.BossAuto or F.RaidKill) and PX.Hold.part and PX.Hold.part.Parent and hh and hh.Health > 0 then
            PX.ensureZeroBV()
            local targetAbove = PX.Hold.part.Position + Vector3.new(0, F.Height or 12, 0)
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

    PX.Move.reT = PX.Move.reT + dt
    if PX.Move.reT > 0.25 and PX.Move.follow then
        PX.Move.reT = 0
        local np = safe(PX.Move.follow)
        if np then PX.Move.target = np + Vector3.new(0, PX.Move.yOffset or 0, 0) end
    end

    local bv = PX.ensureZeroBV()
    if bv then bv.Velocity = Vector3.zero end

    local curPos = r.Position
    local dest = PX.Move.target
    local realDist = (dest - curPos).Magnitude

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

    local look = r.CFrame.LookVector
    local flat = Vector3.new(look.X, 0, look.Z)
    if flat.Magnitude < 0.05 then flat = Vector3.new(0, 0, -1) end
    safe(function()
        r.CFrame = CFrame.new(nextPos, nextPos + flat.Unit * 10)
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
            PX.blacklistAdd(dest, 8)
            PX.stopMove()
            PX.setAction("Bo qua muc tieu ket")
        end
    end
end

--====================== TICKER ESP (WITH SPECIAL ISLANDS) ======================
PX.espMap, PX.espOwner, PX.espLabel = {}, {}, {}
PX.espNext = { player = 0, mob = 0, chest = 0, fruit = 0, boss = 0, island = 0 }

function PX.setHighlight(inst, color)
    if not inst or not inst.Parent then return end
    local h = PX.espMap[inst]
    if h and h.Parent then
        if h.FillColor ~= color then
            safe(function() h.FillColor = color; h.OutlineColor = color end)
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
            b.Size = UDim2.new(0, 125, 0, 18)
            b.StudsOffset = Vector3.new(0, 3, 0)
            b.AlwaysOnTop = true
            b.MaxDistance = 12000
            b.Adornee = inst
            b.Parent = inst
            local t = Instance.new("TextLabel")
            t.BackgroundTransparency = 1
            t.Size = UDim2.new(1, 0, 1, 0)
            t.Font = Enum.Font.GothamBold
            t.TextSize = 11
            t.TextColor3 = color
            t.TextStrokeTransparency = 0.35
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

function PX.updateGroup(group, list)
    for inst, owner in pairs(PX.espOwner) do
        if owner == group and (not list[inst] or not inst.Parent) then
            local hl = PX.espMap[inst]
            if hl then safe(function() hl:Destroy() end) end
            local lb = PX.espLabel[inst]
            if lb then safe(function() lb:Destroy() end) end
            PX.espMap[inst], PX.espLabel[inst], PX.espOwner[inst] = nil, nil, nil
        end
    end
    for inst, info in pairs(list) do
        if not info.noHL then PX.setHighlight(inst, info.color) end
        PX.espOwner[inst] = group
        if F.ESPDist and info.text then
            PX.setDistLabel(inst, info.color, info.text)
        else
            local lb = PX.espLabel[inst]
            if lb then safe(function() lb:Destroy() end); PX.espLabel[inst] = nil end
        end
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

function PX.tickESP()
    local r = PX.hrp()
    if PX.due("player", 1.0) then
        local list = {}
        if F.ESPPlayer and Players then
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
    if PX.due("island", 2.0) then
        local list = {}
        if F.ESPIsland then
            for _, sp in ipairs({
                { "mirage", "Mirage Island", Color3.fromRGB(0, 235, 255) },
                { "kitsune", "Kitsune Island", Color3.fromRGB(255, 140, 230) },
                { "prehistoric", "Prehistoric Island", Color3.fromRGB(255, 120, 60) },
                { "frozen", "Frozen Dimension", Color3.fromRGB(150, 220, 255) },
            }) do
                local pos, inst = PX.findSpecialIsland(sp[1])
                if pos and inst then
                    local d = r and math.floor((pos - r.Position).Magnitude) or 0
                    list[inst] = { color = sp[3], text = sp[2] .. " " .. d .. "m", noHL = true }
                end
            end
        end
        PX.updateGroup("island", list)
    end
end

function PX.clearESP()
    for _, hl in pairs(PX.espMap) do safe(function() hl:Destroy() end) end
    for _, lb in pairs(PX.espLabel) do safe(function() lb:Destroy() end) end
    PX.espMap, PX.espOwner, PX.espLabel = {}, {}, {}
    PX.espNext = { player = 0, mob = 0, chest = 0, fruit = 0, boss = 0, island = 0 }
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
    if pid == 2753915549 then return 1 end
    if pid == 4442272183 then return 2 end
    if pid == 7449423635 or pid == 100117331123089 then return 3 end
    local map = workspace:FindFirstChild("Map")
    if map then
        if map:FindFirstChild("TikiOutpost") or map:FindFirstChild("Turtle") or map:FindFirstChild("CakeLoaf") then return 3 end
        if map:FindFirstChild("Dressrosa") or map:FindFirstChild("GreenZone") then return 2 end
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
    if not es then return nil end
    local bestName, bestLv = nil, 2725
    for _, s in ipairs(es:GetChildren()) do
        if s:IsA("BasePart") then
            local mob, lvStr = s.Name:match("^(.-)%s*%[[Ll][Vv]%.?%s*(%d+)%]")
            if not mob then mob, lvStr = s.Name:match("^(.-)%s*%[.-(%d+)%]") end
            local lvNum = tonumber(lvStr)
            if mob and lvNum and lvNum > bestLv and lvNum <= lvl and not PX.isBossName(mob) then
                bestLv = lvNum
                bestName = mob:gsub("%s+$", "")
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
    local ok, vis = pcall(function() return plr.PlayerGui.Main.Quest.Visible == true end)
    return ok and vis == true
end

PX.questNPCPos, PX.subTryTick = nil, 0
function PX.resolveQuestNPCPos(q)
    if q and q[5] then
        local p = PX.findNPCPos({ q[5], q[3] })
        if p then return p end
    end
    if RServ then
        local bestRF = safe(function() return RServ:FindFirstChild("GetBestQuestNPC", true) end)
        if bestRF and bestRF:IsA("RemoteFunction") then
            local res = safe(function() return bestRF:InvokeServer() end)
            if typeof(res) == "Vector3" then return res end
            if typeof(res) == "CFrame" then return res.Position end
            if typeof(res) == "Instance" then
                local p = safe(function() return res:GetPivot().Position end)
                if p then return p end
            end
        end
    end
    return PX.questNPCPos
end

function PX.enterSubmergedIfNeeded(r, want)
    if not r or PX.getSea() ~= 3 then return false end
    local cq = PX.currentQuest()
    local isSubQuest = cq and tostring(cq[3]):find("Submerged", 1, true) ~= nil
    local sp = PX.spawnPointFor(want) or (cq and PX.spawnPointFor(cq[2]))
    if not isSubQuest and not sp then return false end
    if sp and sp.Position.Y >= -20 then return false end
    if r.Position.Y < -50 then return false end

    local subDest = (sp and sp.Position)
        or PX.findNPCPos({ "Submerged Quest Giver 3", "Submerged Quest Giver 1", "Submarine Worker" }, Vector3.new(-16270, 25, 1370))
    local horiz = Vector3.new(subDest.X - r.Position.X, 0, subDest.Z - r.Position.Z).Magnitude
    if not sp or horiz > 1500 then
        if os.clock() - PX.subTryTick > 6 then
            PX.subTryTick = os.clock()
            local subRF = PX.netRemote("RF/SubmarineTransportation")
            if subRF then
                safe(function() subRF:InvokeServer("Submerged") end)
                safe(function() subRF:InvokeServer("Enter") end)
                safe(function() subRF:InvokeServer() end)
            end
            local caveRE = PX.netRemote("RE/FishmenCaveEntry")
            if caveRE then safe(function() caveRE:FireServer() end) end
        end
        if not PX.Move.target then
            local dockPos = PX.findNPCPos({ "Submarine Worker" }, Vector3.new(-16270, 25, 1370))
            PX.moveTo(sp and sp.Position or dockPos, F.FlySpeed, nil, 0)
            PX.setAction(F.Lang == "en" and "Entering Submerged Island..." or "Di xuong Dao Ca Tiki...")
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
        PX.setAction("Quest: " .. q[2])
        return true
    end
    PX.setAction("Quest fail (" .. q[3] .. ")")
    return false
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
        pos = (sp and sp.Position)
            or PX.findNPCPos({ "Submerged Quest Giver 1", "Submarine Worker" }, Vector3.new(-16270, 25, 1370))
        local subRF = PX.netRemote("RF/SubmarineTransportation")
        if subRF then
            task.spawn(function()
                safe(function() subRF:InvokeServer("Submerged") end)
                safe(function() subRF:InvokeServer("Enter") end)
            end)
        end
    end
    if pos then
        PX.moveTo(pos, F.FlySpeed, nil, 0)
        PX.setAction("Bay toi " .. tostring(name))
        PX.toast("Bay toi: " .. tostring(name), "ok")
    else
        PX.toast("Khong tim thay dao!", "err")
    end
end

--====================== RAID ======================
PX.CHIP_LIST = { "Flame", "Ice", "Quake", "Light", "Dark", "Spider", "Rumble", "Magma", "Buddha", "Sand", "Phoenix", "Dough" }

function PX.inRaid()
    local ok, res = pcall(function()
        local locs = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Locations")
        if locs then
            for _, v in ipairs(locs:GetChildren()) do
                if tostring(v.Name):find("Island ", 1, true) then return true end
            end
        end
        local pg = plr and plr:FindFirstChild("PlayerGui")
        if pg and pg:FindFirstChild("Main") and pg.Main:FindFirstChild("TopHUDList") then
            local timer = pg.Main.TopHUDList:FindFirstChild("RaidTimer")
            if timer and timer.Visible then return true end
        end
        return false
    end)
    return ok and res == true
end

function PX.nextRaidIslandPos()
    local locs = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Locations")
    if not locs then return nil end
    for i = 5, 1, -1 do
        local isl = locs:FindFirstChild("Island " .. i)
        if isl then
            return safe(function() return isl:IsA("BasePart") and isl.Position or isl:GetPivot().Position end)
        end
    end
    return nil
end

function PX.raidBuyChip()
    local chip = F.RaidChip or "Flame"
    local r1 = PX.invoke("RaidsNpc", "Select", chip)
    if r1 ~= nil then return true end
    return PX.invoke("Raids", "Chip") ~= nil
end

function PX.raidStart()
    local ok = safe(function()
        if RServ and RServ:FindFirstChild("Remotes") then
            PX.invoke("Raids", "Start", F.RaidType)
        end
        local cd = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Boat Castle")
        if cd then
            local btn = cd:FindFirstChild("RaidSummon2", true)
            if btn and btn:FindFirstChild("Button") and btn.Button:FindFirstChild("Main") then
                local click = btn.Button.Main:FindFirstChildOfClass("ClickDetector")
                if click and type(fireclickdetector) == "function" then fireclickdetector(click) end
            end
        end
        return true
    end)
    return ok == true
end

function PX.raidLeave()
    PX.invoke("Raids", "Leave")
end

--====================== SEA EVENT & BOAT SPEED ======================
PX.SEA_NAMES = { "Sea Beast", "Terrorshark", "Piranha", "Shark", "Sea King", "Kraken", "Leviathan" }
function PX.isSeaName(n)
    n = tostring(n or "")
    for _, k in ipairs(PX.SEA_NAMES) do
        if string.find(n, k, 1, true) then return true end
    end
    return false
end
function PX.findSeaBeast(maxRange)
    local r = PX.hrp()
    if not r then return nil, nil end
    maxRange = maxRange or F.SeaRange or 800
    local best, bestD = nil, maxRange
    for _, folder in ipairs({ workspace:FindFirstChild("SeaBeasts"), workspace:FindFirstChild("Enemies"), workspace }) do
        if folder then
            for _, v in ipairs(folder:GetChildren()) do
                if v:IsA("Model") and PX.isSeaName(v.Name) then
                    local root = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart
                    if root then
                        local d = (root.Position - r.Position).Magnitude
                        if d < bestD then best, bestD = root, d end
                    end
                end
            end
        end
    end
    return best, bestD
end

function PX.applyBoatSpeed()
    if not F.BoatSpeedOn then return end
    local h = PX.hum()
    if not h or not h.SeatPart then return end
    local seat = h.SeatPart
    local boat = seat:FindFirstAncestorOfClass("Model")
    if boat and seat:IsA("VehicleSeat") then
        safe(function()
            seat.MaxSpeed = math.clamp(F.BoatSpeed or 300, 100, 600)
        end)
    end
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
    F.FlySpeed = math.clamp(F.FlySpeed or 220, 100, 300)
    F.FlyHeight = math.clamp(F.FlyHeight or 120, 40, 350)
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

--====================== GACHA TIMER & ROLL ======================
PX.gachaNotified = false
PX.gachaLbl = nil

function PX.formatGachaTime(sec)
    sec = math.max(0, math.floor(sec))
    local h = math.floor(sec / 3600)
    local m = math.floor((sec % 3600) / 60)
    local s = sec % 60
    if F.Lang == "en" then
        return (h > 0) and string.format("%dh %dm %ds", h, m, s) or string.format("%dm %ds", m, s)
    end
    return (h > 0) and string.format("%d gio %d phut %d giay", h, m, s) or string.format("%d phut %d giay", m, s)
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
            if hh and mm and ss then return tonumber(hh) * 3600 + tonumber(mm) * 60 + tonumber(ss) end
            local m2, s2 = low:match("(%d+):(%d+)")
            if m2 and s2 then return tonumber(m2) * 60 + tonumber(s2) end
            local h = tonumber(low:match("(%d+)%s*h") or low:match("(%d+)%s*hour") or low:match("(%d+)%s*giờ") or low:match("(%d+)%s*gio")) or 0
            local m = tonumber(low:match("(%d+)%s*m") or low:match("(%d+)%s*min") or low:match("(%d+)%s*phút") or low:match("(%d+)%s*phut")) or 0
            local s = tonumber(low:match("(%d+)%s*s") or low:match("(%d+)%s*sec") or low:match("(%d+)%s*giây") or low:match("(%d+)%s*giay")) or 0
            local total = h * 3600 + m * 60 + s
            if total > 0 and total <= 7200 then return total end
        end
    end
    return nil
end

function PX.updateGachaLabel()
    local rem = (F.GachaReadyUnix or 0) - os.time()
    local txt
    if rem > 0 then
        txt = (F.Lang == "en" and "Gacha Ready In: " or "Random Fruit sau: ") .. PX.formatGachaTime(rem)
    else
        txt = (F.Lang == "en" and "Gacha: Ready to Roll! ✅" or "Random Fruit: San sang! ✅")
    end
    if PX.gachaLbl then PX.gachaLbl.Text = txt end
    if PX.stGachaLbl then PX.stGachaLbl.Text = txt end
end
PX.bindLang(PX.updateGachaLabel)

function PX.snapshotFruits()
    local set = {}
    for _, src in ipairs({ PX.char(), plr and plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if PX.isToolKind(t, "Blox Fruit") then set[t] = t.Name end
            end
        end
    end
    return set
end
function PX.findNewFruit(before)
    for _, src in ipairs({ PX.char(), plr and plr:FindFirstChild("Backpack") }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if PX.isToolKind(t, "Blox Fruit") and not before[t] then return t end
            end
        end
    end
    return nil
end

function PX.checkGachaTime(silent)
    local ok1, r1, r2, r3 = PX.invokeMulti("Cousin", "CheckTime")
    local rem = ok1 and PX.parseCooldownSeconds(r1, r2, r3) or nil
    if not rem then
        local ok2, a1, a2, a3 = PX.invokeMulti("Cousin", "Check")
        rem = ok2 and PX.parseCooldownSeconds(a1, a2, a3) or nil
    end
    if not rem then
        local gRF = PX.netRemote("RF/GachaNetworkRF")
        if gRF then
            local ok3, g1, g2 = pcall(function() return gRF:InvokeServer("CheckTime") end)
            rem = ok3 and PX.parseCooldownSeconds(g1, g2) or nil
        end
    end
    if rem and rem > 0 then
        F.GachaReadyUnix = os.time() + math.floor(rem)
        PX.gachaNotified = false
        PX.updateGachaLabel()
        if not silent then PX.toast((F.Lang == "en" and "Gacha in: " or "Con ") .. PX.formatGachaTime(rem)) end
        return rem
    end
    PX.updateGachaLabel()
    if not silent then PX.toast(F.Lang == "en" and "Gacha looks ready!" or "San sang Random Fruit!", "ok") end
    return 0
end

function PX.tryRollRemote(before)
    local ok, r1, r2, r3 = PX.invokeMulti("Cousin", "Buy")
    task.wait(0.35)
    local got = PX.findNewFruit(before)
    if got then return "got", got.Name end
    local rem = ok and PX.parseCooldownSeconds(r1, r2, r3) or nil
    if rem and rem > 0 then return "cooldown", rem end
    if r1 == true or r1 == 1 then return "got", "Devil Fruit" end
    local msg = (type(r1) == "string" and r1 ~= "" and r1) or (type(r2) == "string" and r2 ~= "" and r2)
    return "fail", msg or tostring(r1)
end

function PX.rollGacha()
    local before = PX.snapshotFruits()
    local status, val = PX.tryRollRemote(before)
    if status == "fail" then
        local r = PX.hrp()
        local zPos = PX.findNPCPos({ "Blox Fruit Gacha", "Zioles", "Dealer Cousin" }, Vector3.new(-5040, 315, -3030))
        if r and (zPos - r.Position).Magnitude > 250 then
            PX.toast(F.Lang == "en" and "Flying to Zioles..." or "Dang bay toi Zioles...")
            PX.moveTo(zPos, F.FlySpeed, nil, 0)
            local t0 = os.clock()
            while not F.Stop and os.clock() - t0 < 75 do
                local cr = PX.hrp()
                if not cr or (zPos - cr.Position).Magnitude <= 22 or not PX.Move.active then break end
                task.wait(0.2)
            end
            task.wait(0.25)
            local cr = PX.hrp()
            if cr and (zPos - cr.Position).Magnitude <= 35 then status, val = PX.tryRollRemote(before) end
        end
    end
    if status == "got" then
        F.GachaReadyUnix = os.time() + 7200
        PX.gachaNotified = false
        PX.updateGachaLabel()
        safe(PX.saveConfig)
        PX.toast("Random: " .. tostring(val) .. "!", "ok")
        if F.HookFruit then PX.hook("Random Fruit: " .. tostring(val)) end
        if F.AutoStoreFruit then task.delay(0.5, PX.autoStoreFruits) end
    elseif status == "cooldown" then
        F.GachaReadyUnix = os.time() + math.floor(val)
        PX.gachaNotified = false
        PX.updateGachaLabel()
        PX.toast("Cooldown: " .. PX.formatGachaTime(val), "err")
    else
        PX.toast("Gacha: " .. tostring(val or "Error"), "err")
    end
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
PX.TP_MODES = { "fly", "instant" }
PX.RAID_TYPES = { "Normal", "Advanced" }

function PX.buildTabShop()
    local pg = PX.newTab("Shop", "Cua hang", 1)
    PX.section(pg, "Cua hang & Tien ich", 1)
    PX.gachaLbl = PX.infoRow(pg, "Random Fruit: ...", 2)
    PX.button(pg, "Random Fruit (Gacha)", function() task.spawn(PX.rollGacha) end, 3)
    PX.toggle(pg, "Tu dong Random Fruit", "AutoGacha", nil, 4)
    PX.toggle(pg, "Bao khi den gio Random", "GachaNotify", nil, 5)
    PX.button(pg, "Xem thoi gian Random", function() task.spawn(PX.checkGachaTime, false) end, 6)
    PX.button(pg, "Doi Xuong (Roll Bone)", function() PX.invoke("Bones", "Buy", 1, 1); PX.toast("Roll Bone!", "ok") end, 7)
    PX.toggle(pg, "Tu dong Doi Xuong", "AutoBone", nil, 8)
    PX.button(pg, "Mua Geppo (Nhay khong)", function() PX.invoke("BuyHaki", "Geppo"); PX.toast("Geppo!", "ok") end, 9)
    PX.button(pg, "Mua Buso Haki", function() PX.invoke("BuyHaki", "Buso"); PX.toast("Buso Haki!", "ok") end, 10)
    PX.button(pg, "Mua Soru (Toc bien)", function() PX.invoke("BuyHaki", "Soru"); PX.toast("Soru!", "ok") end, 11)
    PX.button(pg, "Mua Ken Haki", function() PX.invoke("KenTalk", "Buy"); PX.toast("Ken Haki!", "ok") end, 12)
    PX.button(pg, "Reset Stat (2500 Frag)", function()
        task.spawn(function()
            PX.invoke("BlackbeardReward", "Refund", "1")
            local res = PX.invoke("BlackbeardReward", "Refund", "2")
            PX.toast("Refund: " .. tostring(res or "OK"), "ok")
        end)
    end, 13)
    PX.button(pg, "Doi Toc (3000 Frag)", function()
        task.spawn(function()
            PX.invoke("BlackbeardReward", "Reroll", "1")
            local res = PX.invoke("BlackbeardReward", "Reroll", "2")
            PX.toast("Reroll: " .. tostring(res or "OK"), "ok")
        end)
    end, 14)
    PX.button(pg, "Mua Toc Cyborg", function() PX.invoke("CyborgTrainer", "Buy"); PX.toast("Cyborg!", "ok") end, 15)
    PX.button(pg, "Mua Toc Ghoul", function() PX.invoke("Ectoplasm", "BuyCheck", 4); PX.invoke("Ectoplasm", "Change", 4); PX.toast("Ghoul!", "ok") end, 16)
    PX.button(pg, "Vao phe Hai Tac", function() PX.invoke("SetTeam", "Pirates"); PX.toast("Pirates!", "ok") end, 17)
    PX.button(pg, "Vao phe Hai Quan", function() PX.invoke("SetTeam", "Marines"); PX.toast("Marines!", "ok") end, 18)
    PX.button(pg, "Nhap toan bo Code 2x EXP", PX.redeemAllCodes, 19)
    PX.button(pg, "Mo Shop Trai Ac Quy", function() PX.invoke("GetFruits"); PX.toast("Opened Fruit Shop") end, 20)
    PX.button(pg, "Mo Bang Danh Hieu", function() PX.invoke("getTitles"); PX.toast("Opened Titles") end, 21)

    PX.section(pg, "Vo thuat (Fighting Style)", 30)
    PX.dropdown(pg, "Chon Vo Thuat", "SelectedStyle", PX.STYLE_NAMES, 31)
    PX.button(pg, "Mua / Doi Vo da chon", function() task.spawn(PX.buyOrEquipStyle, F.SelectedStyle) end, 32)
    for i, st in ipairs(PX.STYLES) do
        PX.button(pg, st.label, function() task.spawn(PX.buyOrEquipStyle, st) end, 32 + i)
    end
end

function PX.buildTabStatus()
    local pg = PX.newTab("Status", "Trang thai & SV", 2)
    PX.section(pg, "Thong tin Server", 1)
    PX.stTimeLbl    = PX.infoRow(pg, "Time: 0h 0m 0s", 2)
    PX.stAccountLbl = PX.infoRow(pg, "Level: ... | Beli: ... | Frag: ...", 3)
    PX.stGachaLbl   = PX.infoRow(pg, "Random Fruit: ...", 4)
    PX.stMoonLbl    = PX.infoRow(pg, "Moon Phase: ...", 5)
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
    local pg = PX.newTab("Local", "Nhan vat", 3)
    PX.section(pg, "Di chuyen & Dao", 1)
    PX.button(pg, "Dung bay ngay lap tuc", function() PX.stopMove(); PX.clearHold(); PX.toast("Da dung bay") end, 2)
    PX.dropdown(pg, "Che do di chuyen", "TPMode", PX.TP_MODES, 3)
    PX.numbox(pg, "Toc do bay (100-300)", "FlySpeed", 20, 100, 300, 4)
    PX.numbox(pg, "Do cao bay mac dinh", "FlyHeight", 20, 40, 350, 5)
    PX.toggle(pg, "Bay tu do (WASD)", "Fly", function(v)
        if not v then PX.stopMove() end
    end, 6)
    local isls = PX.islandNamesForSea()
    if F.SelectedIsland == "" and isls[1] then F.SelectedIsland = isls[1] end
    PX.dropdown(pg, "Chon Dao", "SelectedIsland", PX.islandNamesForSea, 7)
    PX.button(pg, "Bay toi Dao da chon", function() PX.flyToIsland(F.SelectedIsland) end, 8)
    PX.button(pg, "Bay ve Spawn", function()
        local pos = Vector3.new(0, 60, 0)
        safe(function()
            local sp = workspace:FindFirstChild("SpawnLocation", true)
            if sp and sp:IsA("BasePart") then pos = sp.Position end
        end)
        PX.moveTo(pos, F.FlySpeed, nil, 0)
        PX.toast("Bay ve Spawn")
    end, 9)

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
    PX.toggle(pg, "Auto Bat Toc V3", "AutoV3", nil, 26)
    PX.toggle(pg, "Auto Bat Toc V4", "AutoV4", nil, 27)
end

function PX.buildTabSetFarm()
    local pg = PX.newTab("SetFarm", "Cai dat Farm", 4)
    PX.section(pg, "Cau hinh danh & vu khi", 1)
    PX.dropdown(pg, "Chon Vu Khi", "Weapon", PX.WEAPONS, 2)
    PX.toggle(pg, "Fast Attack (RegisterHit)", "FastAttack", nil, 3)
    PX.toggle(pg, "Auto Click M1", "AutoClick", nil, 4)
    PX.toggle(pg, "Auto Buso Haki", "Buso", nil, 5)
    PX.toggle(pg, "Auto Ken Haki", "AutoKen", nil, 6)
    PX.toggle(pg, "Gom quai (Bring Mob)", "BringMob", nil, 7)
    PX.numbox(pg, "Ban kinh gom quai", "BringRange", 25, 50, 500, 8)
    PX.numbox(pg, "Do cao tren dau quai", "Height", 2, 0, 45, 9)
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
    local pg = PX.newTab("Farming", "Auto Farm", 5)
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
        if v ~= "No mobs nearby" then F.MobName = v; F.FarmMode = "Name"; PX.syncAll() end
    end)
    PX.button(pg, "Lam moi danh sach Quai", function() if PX.mobDrop then PX.mobDrop.refresh() end; PX.toast("Refreshed Mobs") end, 22)
    PX.textbox(pg, "Loc ten quai", "MobName", 23)
end

function PX.buildTabBossChest()
    local pg = PX.newTab("BossChest", "Boss & Ruong", 6)
    PX.section(pg, "Auto Boss", 1)
    PX.bossDrop = PX.dropdown(pg, "Chon Boss", "SelectedBoss", PX.listBossNames, 2)
    PX.button(pg, "Lam moi danh sach Boss", function() if PX.bossDrop then PX.bossDrop.refresh() end; PX.toast("Refreshed Bosses") end, 3)
    PX.toggle(pg, "Auto danh Boss", "BossAuto", function(v) if not v then PX.clearHold(); PX.stopMove() end end, 4)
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

function PX.buildTabFruitRaid()
    local pg = PX.newTab("FruitRaid", "Trai & Raid", 7)
    PX.section(pg, "Trai Ac Quy", 1)
    PX.toggle(pg, "Auto nhat Devil Fruit", "Fruit", function(v) if not v then PX.stopMove() end end, 2)
    PX.toggle(pg, "Auto cat Fruit vao tui", "AutoStoreFruit", nil, 3)
    PX.numbox(pg, "Ban kinh tim Fruit", "FruitRange", 500, 500, 12000, 4)
    PX.button(pg, "Bay toi Fruit gan nhat", function()
        local f = PX.findFruits(true)[1]
        if f then PX.moveTo(f.pos, F.FlySpeed, nil, 0); PX.toast("Fruit: " .. f.name, "ok")
        else PX.toast("Khong thay Fruit", "err") end
    end, 5)

    PX.section(pg, "Auto Raid", 20)
    PX.dropdown(pg, "Chon Chip Raid", "RaidChip", PX.CHIP_LIST, 21)
    PX.dropdown(pg, "Loai Raid", "RaidType", PX.RAID_TYPES, 22)
    PX.button(pg, "Mua Chip Raid", function() PX.raidBuyChip(); PX.toast("Sent Buy Chip: " .. F.RaidChip, "ok") end, 23)
    PX.toggle(pg, "Auto vao Raid", "RaidAuto", nil, 24)
    PX.toggle(pg, "Auto danh & qua dao Raid", "RaidKill", function(v) if not v then PX.clearHold(); PX.stopMove() end end, 25)
    PX.button(pg, "Bat dau Raid", function() PX.raidStart(); PX.toast("Start Raid!") end, 26)
    PX.button(pg, "Roi khoi Raid", function() PX.raidLeave(); PX.toast("Left Raid") end, 27)
end

function PX.buildTabSea()
    local pg = PX.newTab("Sea", "Su kien Bien", 8)
    PX.section(pg, "San Su kien Bien", 1)
    PX.toggle(pg, "Auto san Sea Event", "SeaKill", function(v) if not v then PX.stopMove() end end, 2)
    PX.toggle(pg, "Auto ne khi yeu mau", "SeaDodge", nil, 3)
    PX.numbox(pg, "Nguong mau (%)", "SeaHP", 5, 5, 90, 4)
    PX.numbox(pg, "Ban kinh tim Sea Event", "SeaRange", 100, 200, 6000, 5)
    PX.button(pg, "Bay toi Sea Event gan nhat", function()
        local b = PX.findSeaBeast()
        if b then PX.moveTo(b.Position, F.FlySpeed, nil, F.Height); PX.toast("Bay toi Sea Event!")
        else PX.toast("Khong thay Sea Event", "err") end
    end, 6)
    PX.button(pg, "Quet Sea Event quanh day", function()
        local b, d = PX.findSeaBeast()
        PX.toast(b and ("Sea Event: " .. math.floor(d or 0) .. "m") or "None")
    end, 7)

    PX.section(pg, "Dao Bi An & Thuyen", 20)
    PX.button(pg, "Bay toi Dao Bi An (Mirage)", function()
        local p = PX.findSpecialIsland("mirage")
        if p then PX.moveTo(p, F.FlySpeed, nil, 80); PX.toast("Mirage Island!", "ok") else PX.toast("Khong co Mirage", "err") end
    end, 21)
    PX.button(pg, "Bay toi Dao Cao (Kitsune)", function()
        local p = PX.findSpecialIsland("kitsune")
        if p then PX.moveTo(p, F.FlySpeed, nil, 60); PX.toast("Kitsune Island!", "ok") else PX.toast("Khong co Kitsune", "err") end
    end, 22)
    PX.button(pg, "Bay toi Dao Nui Lua", function()
        local p = PX.findSpecialIsland("prehistoric")
        if p then PX.moveTo(p, F.FlySpeed, nil, 60); PX.toast("Prehistoric Island!", "ok") else PX.toast("Khong co Prehistoric", "err") end
    end, 23)
    PX.toggle(pg, "Tang toc do Thuyen", "BoatSpeedOn", nil, 24)
    PX.numbox(pg, "Toc do Thuyen", "BoatSpeed", 25, 100, 600, 25)
end

function PX.buildTabESP()
    local pg = PX.newTab("ESP", "ESP", 9)
    PX.section(pg, "Hien thi Xuyen tuong", 1)
    PX.toggle(pg, "ESP Nguoi choi", "ESPPlayer", nil, 2)
    PX.toggle(pg, "ESP Quai thuong", "ESPMob", nil, 3)
    PX.toggle(pg, "ESP Boss", "ESPBoss", nil, 4)
    PX.toggle(pg, "ESP Ruong", "ESPChest", nil, 5)
    PX.toggle(pg, "ESP Devil Fruit", "ESPFruit", nil, 6)
    PX.toggle(pg, "ESP Dao Bi An / Kitsune", "ESPIsland", nil, 7)
    PX.toggle(pg, "Hien ten & khoang cach", "ESPDist", nil, 8)
    PX.button(pg, "Xoa sach ESP", function() PX.clearESP(); PX.toast("Cleared ESP") end, 9, THEME.Danger)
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
    local pg = PX.newTab("Webhook", "Webhook", 11)
    PX.section(pg, "Thong bao Discord", 1)
    PX.textbox(pg, "URL Webhook Discord", "HookURL", 2)
    PX.toggle(pg, "Bao nhat Fruit / Gacha", "HookFruit", nil, 3)
    PX.toggle(pg, "Bao Boss / Dao Bi An", "HookEvent", nil, 4)
    PX.toggle(pg, "Bao khi len Level", "HookLevel", nil, 5)
    PX.toggle(pg, "Bao khi chet", "HookDeath", nil, 6)
    PX.button(pg, "Gui thu Webhook", function()
        if not F.HookURL or F.HookURL == "" then PX.toast("Chua dan URL Webhook!", "err"); return end
        PX.hook("Test webhook tu PulseX Hub v5.0!", true)
        PX.toast("Da gui thu Webhook!", "ok")
    end, 7)
end

function PX.buildTabSetting()
    local pg = PX.newTab("Setting", "Cai dat", 12)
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

-- Build all 12 tabs cleanly
PX.buildTabShop()
PX.buildTabStatus()
PX.buildTabLocal()
PX.buildTabSetFarm()
PX.buildTabFarming()
PX.buildTabBossChest()
PX.buildTabFruitRaid()
PX.buildTabSea()
PX.buildTabESP()
PX.buildTabPvP()
PX.buildTabWebhook()
PX.buildTabSetting()
PX.showPage("Farming")

--====================== FLOATING TOGGLE BUTTON & RIGHTSHIFT ======================
PX.uiVisible = false
PX.FloatBtn = PX.mk("TextButton", {
    BackgroundColor3 = THEME.Panel,
    BackgroundTransparency = 0.08,
    Position = UDim2.new(0, 18, 0.36, 0),
    Size = UDim2.new(0, 44, 0, 44),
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
    PX.toast(F.Lang == "en" and "UI Hidden - RightShift or PX button" or "Da an UI - RightShift / nut PX")
end)
if UIS then
    safe(function()
        UIS.InputBegan:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.RightShift then PX.setVisible(not PX.uiVisible) end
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
            local need = F.NoClip or PX.Move.target ~= nil or PX.Hold.part ~= nil or F.Fly or PX.safeSkyActive
            if need then PX.applyNoClip() elseif PX.noclipActive then PX.restoreNoClip() end
        end)
    end)
end

--====================== FARM LOGIC & MAIN LOOP ======================
PX.questTick = 0

function PX.farmWant()
    local m = F.FarmMode
    if m == "Name" or m == "Mastery" then return (F.MobName ~= "" and F.MobName) or F.SelectedMob or "" end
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

function PX.handleQuest(r)
    if PX.hasQuest() then return false end
    if os.clock() - PX.questTick < 3 then return false end
    local cq = PX.currentQuest()
    local npcPos = PX.resolveQuestNPCPos(cq) or PX.questNPCPos
    if npcPos and (npcPos - r.Position).Magnitude > 25 then
        PX.clearHold()
        if not PX.Move.target then PX.moveTo(npcPos, F.FlySpeed) end
        PX.setAction("Bay ve NPC Quest")
        return true
    end
    PX.questTick = os.clock()
    if PX.Move.target then PX.stopMove() end
    PX.startQuest()
    return false
end

function PX.farmStep(r)
    local m = F.FarmMode
    if m == "Bones" then
        local part, model = PX.nearestMobAny(4000, PX.BONE_MOBS)
        if not part then
            PX.clearHold()
            if not PX.Move.target then PX.moveTo(Vector3.new(-9500, 145, 5780), F.FlySpeed, nil, 25) end
            PX.setAction("Bones -> Haunted Castle")
            return
        end
        if (part.Position - r.Position).Magnitude > (F.Height or 12) + 25 then
            PX.clearHold()
            if not PX.Move.target then PX.moveTo(part.Position, F.FlySpeed, nil, F.Height) end
            PX.setAction("Bones -> " .. model.Name)
            return
        end
        if PX.Move.target then PX.stopMove() end
        PX.Hold.part, PX.Hold.model = part, model
        if F.BringMob then PX.bringMobs(model) end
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
        if (part.Position - r.Position).Magnitude > (F.Height or 12) + 25 then
            PX.clearHold()
            if not PX.Move.target then PX.moveTo(part.Position, F.FlySpeed, nil, F.Height) end
            PX.setAction("Katakuri -> " .. model.Name)
            return
        end
        if PX.Move.target then PX.stopMove() end
        PX.Hold.part, PX.Hold.model = part, model
        if F.BringMob and not boss then PX.bringMobs(model) end
        PX.setAction("Farm Katakuri: " .. model.Name)
        PX.doAttack(F.Weapon)
        if F.Skill then PX.doSkill(F.Weapon) end
        return
    end

    if F.Quest and (m == "Quest" or m == "Level") then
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
            PX.setAction("Toi bai: " .. want)
        end
        return
    end

    if (part.Position - r.Position).Magnitude > (F.Height or 12) + 25 then
        PX.clearHold()
        if not PX.Move.target then
            PX.moveTo(part.Position, F.FlySpeed, function()
                local p2 = PX.nearestMob(rng, want)
                return p2 and p2.Position or nil
            end, F.Height)
            PX.setAction("Bay toi " .. model.Name)
        end
        return
    end

    if PX.Move.target then PX.stopMove() end
    PX.Hold.part, PX.Hold.model = part, model
    if F.BringMob then PX.bringMobs(model) end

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
    if PX.stAccountLbl then PX.stAccountLbl.Text = string.format("Lv.%s | Beli: %s | Frag: %s | %s", tostring(lvl), tostring(beli), tostring(frag), tostring(race)) end
    if PX.stMoonLbl then PX.stMoonLbl.Text = "Moon Phase: " .. tostring(moon) end
    if PX.stMirageLbl then PX.stMirageLbl.Text = "Mirage Island: " .. (hasMir and "✅" or "❌") end
    if PX.stKitLbl then PX.stKitLbl.Text = "Kitsune Island: " .. (hasKit and "✅" or "❌") end
    if PX.stPreLbl then PX.stPreLbl.Text = "Prehistoric Island: " .. (hasPre and "✅" or "❌") end
    if PX.stFrozenLbl then PX.stFrozenLbl.Text = "Frozen Dimension: " .. (hasFro and "✅" or "❌") end
    if PX.stBossLbl then PX.stBossLbl.Text = "Active Bosses: " .. (bossN > 0 and (bossN .. " ✅") or "❌") end
    if PX.stFruitLbl then PX.stFruitLbl.Text = "Dropped Fruit: " .. (fruitN > 0 and (fruitN .. " ✅") or "❌") end
    if PX.stMetaLbl then
        PX.stMetaLbl.Text = string.format("Ping: %dms | Players: %d", PX.pingValue(), Players and #Players:GetPlayers() or 0)
    end
    PX.updateGachaLabel()
    return lvl
end

-- Main loop (optimized ticks)
task.spawn(function()
    local tickN, lastLvl, notifiedMirage = 0, nil, false
    local busoT, kenT, raceT, boneT, storeT, raidT = 0, 0, 0, 0, 0, 0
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

            -- Auto Stat / Bone / StoreFruit / Gacha
            if F.StatAuto and tickN % 5 == 0 then PX.invoke("AddPoint", F.StatPriority or "Melee", 1) end
            if F.AutoBone and now - boneT > 2 then boneT = now; PX.invoke("Bones", "Buy", 1, 1) end
            if F.AutoStoreFruit and now - storeT > 3 then storeT = now; PX.autoStoreFruits() end
            if F.AutoGacha and (F.GachaReadyUnix or 0) <= os.time() and tickN % 50 == 0 then task.spawn(PX.rollGacha) end
            if F.SpamJoin and tostring(F.InputJobId or "") ~= "" and tickN % 15 == 0 then
                safe(function() TP:TeleportToPlaceInstance(game.PlaceId, F.InputJobId:gsub("%s+", ""), plr) end)
            end

            -- Safe Sky Escape on Low HP
            local hpPct = PX.hpPercent()
            if F.SafeSky and r and hpPct <= (F.SafeSkyHP or 30) and (F.Farm or F.BossAuto or F.RaidKill) then
                PX.safeSkyActive = true
                PX.clearHold()
                PX.setAction("Safe Sky (" .. math.floor(hpPct) .. "% HP)")
                return
            elseif PX.safeSkyActive and hpPct >= math.min(90, (F.SafeSkyHP or 30) + 35) then
                PX.safeSkyActive = false
            end

            -- Priorities: Dodge > Boss > Fruit > Farm > Chest > Raid > Sea > PvP
            local dodging = F.SeaDodge and r and hpPct < F.SeaHP and PX.findSeaBeast() ~= nil
            local bossHere = F.BossAuto and r and PX.findBoss(F.BossRange) ~= nil
            local fruitHere = F.Fruit and r and (PX.findFruits()[1] ~= nil) and ((PX.findFruits()[1].pos - r.Position).Magnitude < F.FruitRange)
            local busy = dodging or bossHere or fruitHere
            if busy and PX.Hold.part then PX.clearHold() end

            if dodging then
                local b = PX.findSeaBeast()
                if b and not PX.Move.target then
                    local dir = (r.Position - b.Position)
                    PX.moveTo(r.Position + (dir.Magnitude < 1 and Vector3.new(0, 1, 0) or dir.Unit) * 160, F.FlySpeed, nil, 25)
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
                        PX.Hold.part, PX.Hold.model = b, b.Parent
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
            elseif F.Farm and r then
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

            -- Raid Auto Start & Kill + Next Island
            if F.RaidAuto and not PX.inRaid() and now - raidT > 5 then
                raidT = now; PX.raidStart()
            end
            if F.RaidKill and r and not busy and PX.inRaid() then
                local part, model = PX.nearestMob(2500, "")
                if part then
                    if (part.Position - r.Position).Magnitude > (F.Height or 12) + 25 then
                        PX.clearHold()
                        if not PX.Move.target then PX.moveTo(part.Position, F.FlySpeed, nil, F.Height) end
                    else
                        if PX.Move.target then PX.stopMove() end
                        PX.Hold.part, PX.Hold.model = part, model
                        if F.BringMob then PX.bringMobs(model) end
                        PX.doAttack(F.Weapon)
                        if F.Skill then PX.doSkill(F.Weapon) end
                    end
                else
                    local ni = PX.nextRaidIslandPos()
                    if ni and not PX.Move.target then
                        PX.moveTo(ni, F.FlySpeed, nil, 60)
                        PX.setAction("Raid -> Next Island")
                    end
                end
            end

            -- Sea Beast & PvP
            if F.SeaKill and r and not busy then
                local b, bd = PX.findSeaBeast()
                if b then
                    if bd > F.AttackDist + 15 then
                        if not PX.Move.target then PX.moveTo(b.Position, F.FlySpeed, nil, F.Height + 10) end
                    else
                        if PX.Move.target then PX.stopMove() end
                        PX.doAttack(F.Weapon)
                        if F.Skill then PX.doSkill(F.Weapon) end
                    end
                end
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

            -- Status, Mirage webhook & Gacha ready toast
            if tickN % 6 == 0 then
                lastLvl = PX.updateStatusUI(r, lastLvl)
                if F.GachaNotify and (F.GachaReadyUnix or 0) > 0 and os.time() >= F.GachaReadyUnix and not PX.gachaNotified then
                    PX.gachaNotified = true
                    F.GachaReadyUnix = 0
                    PX.updateGachaLabel()
                    PX.toast(F.Lang == "en" and "Gacha is READY!" or "Den gio Random Fruit roi!", "ok")
                    if F.HookFruit then PX.hook("Blox Fruit Gacha is READY!") end
                end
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
        Text = "Blox Fruits  •  v5.0",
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
PX.setAction("PulseX v5.0")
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
    PX.toast(F.Lang == "en" and "PulseX Hub v5.0 Ready!" or "PulseX Hub v5.0 San sang!", "ok")
    task.wait(1)
    safe(PX.checkGachaTime, true)
end)
safe(function()
    print("[PulseX] v5.0 loaded OK | Parent:", sg.Parent and sg.Parent:GetFullName() or "nil")
end)
