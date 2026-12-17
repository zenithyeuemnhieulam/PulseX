--[[
=====================================================================
    PulseX  v3.3   |   Blox Fruits        (17/12/2026)
    ---------------------------------------------------------------
    - Khong Rayfield / khong Drawing / khong loadstring
    - Chay: Velocity (PC), Delta, Fluxus, Arceus X, CodeX, Hydrogen
    - Bam RightShift de an/hien UI  (an UI se co nut PX de mo lai)

    v3.1 them so voi 3.0:
      * Tab RAID   : auto vao raid, auto danh, mua chip, start/leave
      * Tab SEA    : auto danh Sea Beast / Terrorshark, auto ne khi HP thap
      * Tab PVP    : auto danh player gan nhat, TP sau lung, reset nhan vat
      * Tab STATUS : Level / Beli / Fragment / Ping / Players realtime,
                     server hop, rejoin, copy JobID
      * Fix: quest chi nhan lai khi doi level (khong spam remote)
      * Fix: tu tat farm khi HP thap (tab Sea) de khoi chet
      * Fix: ESP chi refresh khi co bat, do lag hon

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
    ChestDelay  = 0.4,
    Fruit       = false,
    FruitRange  = 4000,
    -- quest / stat
    Quest       = false,
    StatAuto    = false,
    -- moving
    FlySpeed    = 320,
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

--====================== COLORS ======================
local BG      = Color3.fromRGB(20, 20, 28)
local BG2     = Color3.fromRGB(29, 29, 41)
local BG3     = Color3.fromRGB(40, 40, 56)
local ACCENT  = Color3.fromRGB(0, 220, 210)
local ACCENT2 = Color3.fromRGB(130, 100, 255)
local TXT     = Color3.fromRGB(233, 233, 246)
local MUTED   = Color3.fromRGB(150, 150, 172)
local OFF     = Color3.fromRGB(68, 68, 88)
local RED     = Color3.fromRGB(210, 75, 88)

--====================== HELPERS ======================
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

--====================== WINDOW ======================
local Main = mk("Frame", {
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
    Position = UDim2.new(0, 70, 0, 60),
    Size = UDim2.new(0, 500, 0, 330),
    ClipsDescendants = true,
}, sg)
corner(Main, 10)
mk("UIStroke", { Color = ACCENT, Thickness = 1.2, Transparency = 0.45 }, Main)

local scr = mk("UIScale", { Scale = 1 }, Main)
local function fit()
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    scr.Scale = math.clamp(math.min(vp.X / 540, vp.Y / 380), 0.55, 1)
end
fit()
safe(function()
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit)
end)

-- Title bar
local Top = mk("Frame", {
    BackgroundColor3 = BG2,
    Size = UDim2.new(1, 0, 0, 34),
    BorderSizePixel = 0,
}, Main)
corner(Top, 10)
mk("Frame", {
    BackgroundColor3 = BG2,
    Position = UDim2.new(0, 0, 0, 20),
    Size = UDim2.new(1, 0, 0, 14),
    BorderSizePixel = 0,
}, Top)

local TitleLbl = mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 12, 0, 0),
    Size = UDim2.new(1, -110, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "PulseX  v3.3",
    TextColor3 = ACCENT,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
}, Top)

local HideBtn = mk("TextButton", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -74, 0, 0),
    Size = UDim2.new(0, 30, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "—",
    TextColor3 = MUTED,
    TextSize = 15,
}, Top)

local CloseBtn = mk("TextButton", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -40, 0, 0),
    Size = UDim2.new(0, 30, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "X",
    TextColor3 = RED,
    TextSize = 13,
}, Top)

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

-- Status bar (day cua so)
local StatusBar = mk("Frame", {
    BackgroundColor3 = BG2,
    Position = UDim2.new(0, 0, 1, -22),
    Size = UDim2.new(1, 0, 0, 22),
    BorderSizePixel = 0,
}, Main)
local StatusLbl = mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 10, 0, 0),
    Size = UDim2.new(1, -20, 1, 0),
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
    Position = UDim2.new(1, -235, 0, 10),
    Size = UDim2.new(0, 225, 0, 240),
}, sg)
mk("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, ToastBox)

local function toast(msg)
    local card = mk("Frame", {
        BackgroundColor3 = BG3,
        Size = UDim2.new(1, 0, 0, 30),
        BorderSizePixel = 0,
        BackgroundTransparency = 0.1,
        LayoutOrder = -math.floor(tick()),
    }, ToastBox)
    corner(card, 7)
    mk("UIStroke", { Color = ACCENT, Thickness = 1, Transparency = 0.5 }, card)
    mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -16, 1, 0),
        Font = Enum.Font.GothamMedium,
        Text = tostring(msg),
        TextColor3 = TXT,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, card)
    task.delay(2.4, function()
        safe(function()
            TS:Create(card, TweenInfo.new(0.3), { BackgroundTransparency = 1 }):Play()
            task.wait(0.32)
            card:Destroy()
        end)
    end)
end

--====================== TABS ======================
local Sidebar = mk("ScrollingFrame", {
    BackgroundColor3 = BG2,
    Position = UDim2.new(0, 0, 0, 34),
    Size = UDim2.new(0, 106, 1, -56),
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
}, Main)
mk("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, Sidebar)
mk("UIPadding", {
    PaddingTop = UDim.new(0, 8),
    PaddingLeft = UDim.new(0, 7),
    PaddingRight = UDim.new(0, 7),
}, Sidebar)

local Content = mk("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 112, 0, 42),
    Size = UDim2.new(1, -120, 1, -70),
}, Main)

local pages, tabBtns = {}, {}

local function showPage(name)
    for n, p in pairs(pages) do p.Visible = (n == name) end
    for n, b in pairs(tabBtns) do
        if n == name then
            b.BackgroundColor3 = ACCENT
            b.TextColor3 = Color3.fromRGB(8, 22, 22)
        else
            b.BackgroundColor3 = BG3
            b.TextColor3 = MUTED
        end
    end
end

local function newTab(name, label, order)
    local b = mk("TextButton", {
        BackgroundColor3 = BG3,
        Size = UDim2.new(1, 0, 0, 26),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        Text = label,
        TextColor3 = MUTED,
        TextSize = 11,
        LayoutOrder = order,
    }, Sidebar)
    corner(b, 6)
    tabBtns[name] = b
    b.MouseButton1Click:Connect(function() showPage(name) end)

    local pg = mk("ScrollingFrame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
    }, Content)
    mk("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, pg)
    pages[name] = pg
    return pg
end

--====================== WIDGETS ======================
local function header(parent, text, order)
    mk("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -6, 0, 18),
        Font = Enum.Font.GothamBold,
        Text = text,
        TextColor3 = ACCENT2,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = order or 1,
    }, parent)
end

local function note(parent, text, order)
    mk("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -6, 0, 0),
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
    local row = mk("Frame", {
        BackgroundColor3 = BG2,
        Size = UDim2.new(1, -6, 0, 30),
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
    }, parent)
    corner(row, 7)
    mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -80, 1, 0),
        Font = Enum.Font.GothamMedium,
        Text = label,
        TextColor3 = TXT,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)

    local btn = mk("TextButton", {
        BackgroundColor3 = OFF,
        Position = UDim2.new(1, -58, 0, 6),
        Size = UDim2.new(0, 50, 0, 18),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        Text = F[key] and "BAT" or "TAT",
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 10,
    }, row)
    corner(btn, 9)

    local function paint()
        if F[key] then
            btn.BackgroundColor3 = ACCENT
            btn.TextColor3 = Color3.fromRGB(8, 22, 22)
            btn.Text = "BAT"
        else
            btn.BackgroundColor3 = OFF
            btn.TextColor3 = Color3.new(1, 1, 1)
            btn.Text = "TAT"
        end
    end
    paint()

    uiSync["t_" .. key] = paint

    btn.MouseButton1Click:Connect(function()
        F[key] = not F[key]
        paint()
        if cb then safe(cb, F[key]) end
        toast(label .. ": " .. (F[key] and "BAT" or "TAT"))
    end)
    return btn
end

local function button(parent, label, cb, order, color)
    local b = mk("TextButton", {
        BackgroundColor3 = color or BG3,
        Size = UDim2.new(1, -6, 0, 30),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        Text = label,
        TextColor3 = TXT,
        TextSize = 11,
        LayoutOrder = order or 1,
    }, parent)
    corner(b, 7)
    b.MouseButton1Click:Connect(function() safe(cb) end)
    return b
end

local function stepper(parent, label, key, step, minv, maxv, order, setter, fmt)
    local row = mk("Frame", {
        BackgroundColor3 = BG2,
        Size = UDim2.new(1, -6, 0, 30),
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
    }, parent)
    corner(row, 7)
    mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -100, 1, 0),
        Font = Enum.Font.GothamMedium,
        Text = label,
        TextColor3 = TXT,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    local val = mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -96, 0, 0),
        Size = UDim2.new(0, 38, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = tostring(F[key]),
        TextColor3 = ACCENT,
        TextSize = 11,
    }, row)
    local minus = mk("TextButton", {
        BackgroundColor3 = BG3,
        Position = UDim2.new(1, -54, 0, 6),
        Size = UDim2.new(0, 22, 0, 18),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        Text = "-",
        TextColor3 = TXT,
        TextSize = 12,
    }, row)
    corner(minus, 5)
    local plus = mk("TextButton", {
        BackgroundColor3 = BG3,
        Position = UDim2.new(1, -28, 0, 6),
        Size = UDim2.new(0, 22, 0, 18),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        Text = "+",
        TextColor3 = TXT,
        TextSize = 12,
    }, row)
    corner(plus, 5)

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
        Size = UDim2.new(1, -6, 0, 30),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamMedium,
        PlaceholderText = placeholder,
        Text = F[key] or "",
        TextColor3 = TXT,
        PlaceholderColor3 = MUTED,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        LayoutOrder = order or 1,
    }, parent)
    corner(box, 7)
    mk("UIPadding", { PaddingLeft = UDim.new(0, 10) }, box)
    uiSync["b_" .. key] = function()
        box.Text = F[key] or ""
    end
    box.FocusLost:Connect(function()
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

-- tim tool theo loai (ToolTip): "Melee" | "Sword" | "Gun" | "Blox Fruit"
local function findTool(kind)
    local c = char()
    local bp = plr:FindFirstChild("Backpack")
    for _, src in ipairs({ c, bp }) do
        if src then
            for _, t in ipairs(src:GetChildren()) do
                if t:IsA("Tool") and t.ToolTip == kind then return t end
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
    if cur and cur.ToolTip == kind then return cur end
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

-- so khop ten quai (ho tro so nhieu: "Isle Outlaws" ~ "Isle Outlaw", bo "[Lv. xxx]")
local function nameMatch(modelName, want)
    if not want or want == "" then return true end
    local a = tostring(modelName):lower():gsub("%s*%[.-%]", "")
    local b = tostring(want):lower():gsub("%s*%[.-%]", "")
    if a == "" or b == "" then return false end
    return a:find(b, 1, true) ~= nil or b:find(a, 1, true) ~= nil
end

-- quai gan nhat. filter = nil -> dung F.MobName ; "" -> moi quai
-- tra ve: HumanoidRootPart, Model
local function nearestMob(maxRange, filter)
    local r = hrp()
    if not r then return nil end
    local folder = enemiesFolder()
    if not folder then return nil end
    if filter == nil then filter = F.MobName or "" end
    local best, bestM, bestD = nil, nil, maxRange or 400
    for _, m in ipairs(folder:GetChildren()) do
        local h = m:FindFirstChildOfClass("Humanoid")
        local p = m:FindFirstChild("HumanoidRootPart")
        if h and p and h.Health > 0 and nameMatch(m.Name, filter) then
            local d = (p.Position - r.Position).Magnitude
            if d < bestD then best, bestM, bestD = p, m, d end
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

-- gom quai cung ten ve 1 cho
local function bringMobs(model)
    local folder = enemiesFolder()
    local root = model and model:FindFirstChild("HumanoidRootPart")
    if not folder or not root then return end
    for _, m in ipairs(folder:GetChildren()) do
        if m ~= model and m.Name == model.Name then
            local p = m:FindFirstChild("HumanoidRootPart")
            local h = m:FindFirstChildOfClass("Humanoid")
            if p and h and h.Health > 0 and (p.Position - root.Position).Magnitude <= F.BringRange then
                safe(function()
                    p.CFrame = root.CFrame
                    p.CanCollide = false
                    p.AssemblyLinearVelocity = Vector3.zero
                    h.WalkSpeed = 0
                end)
            end
        end
    end
end

-- chest (cache 0.5s cho nhe)
local chestCache, chestTime = {}, 0
local function findChests(force)
    local now = os.clock()
    if not force and (now - chestTime) < 0.5 then return chestCache end
    chestTime = now
    local out = {}
    local r = hrp()
    for _, v in ipairs(workspace:GetDescendants()) do
        local nm = string.lower(v.Name)
        if nm:find("chest", 1, true) then
            local part = nil
            if v:IsA("BasePart") then
                part = v
            else
                part = v:FindFirstChildWhichIsA("BasePart", true)
            end
            if part then
                local prompt = part:FindFirstChildWhichIsA("ProximityPrompt", true)
                local cd = part:FindFirstChildWhichIsA("ClickDetector", true)
                if not prompt and not v:IsA("BasePart") then
                    prompt = v:FindFirstChildWhichIsA("ProximityPrompt", true)
                    cd = v:FindFirstChildWhichIsA("ClickDetector", true)
                end
                out[#out + 1] = { part = part, pos = part.Position, prompt = prompt, cd = cd }
            end
        end
    end
    if r then
        table.sort(out, function(a, b)
            return (a.pos - r.Position).Magnitude < (b.pos - r.Position).Magnitude
        end)
    end
    chestCache = out
    return out
end

local function openChest(entry)
    if not entry then return false end
    if entry.prompt and entry.prompt.Enabled then
        local ok = safe(function() fireproximityprompt(entry.prompt); return true end)
        if ok then return true end
        safe(function()
            entry.prompt:InputHoldBegin()
            task.wait(0.15)
            entry.prompt:InputHoldEnd()
        end)
        return true
    end
    if entry.cd then
        safe(function() entry.cd:Fire() end)
        return true
    end
    local r = hrp()
    if r and entry.part and firetouchinterest then
        safe(function() firetouchinterest(entry.part, r, 0); task.wait(0.05); firetouchinterest(entry.part, r, 1) end)
        return true
    end
    return false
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
local function blacklistAdd(pos)
    blacklist[#blacklist + 1] = { pos = pos, expires = os.clock() + 6 }
    if #blacklist > 12 then table.remove(blacklist, 1) end
end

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
        if hh and p and hh.Health > 0 and isBossName(m.Name) then
            local d = (p.Position - r.Position).Magnitude
            if d < bestD then best, bestD = p, d end
        end
    end
    return best, bestD
end

--====================== MOVEMENT (TWEEN + NOCLIP) ======================
-- v3.2: bay bang Tween + NoClip + BodyClip (khong di cung CFrame tung buoc)
local moveBV   = nil      -- BodyVelocity: bay tu do (WASD)
local clipBV   = nil      -- BodyClip: triet tieu luc roi khi dang tween
local tweenObj = nil
local tweenVal = Instance.new("CFrameValue")
local origCollide = {}

local Move = {
    target = nil, speed = 320, t = 0, lastDist = 1e9,
    stuck = 0, active = false, reT = 0, follow = nil,
}

-- Hold: giu nhan vat lo lung tren dau quai khi dang danh
local Hold = { part = nil, model = nil }
local function clearHold()
    Hold.part, Hold.model = nil, nil
end

local function releaseBV()
    if moveBV then safe(function() moveBV:Destroy() end); moveBV = nil end
end

local function ensureBV()
    local r = hrp()
    if not r then return nil end
    if moveBV and moveBV.Parent == r then return moveBV end
    releaseBV()
    moveBV = safe(function()
        local b = Instance.new("BodyVelocity")
        b.Name = "PulseX_Fly"
        b.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        b.Velocity = Vector3.zero
        b.Parent = r
        return b
    end)
    return moveBV
end

local function ensureClip()
    local r = hrp()
    if not r then return nil end
    if clipBV and clipBV.Parent == r then return clipBV end
    if clipBV then safe(function() clipBV:Destroy() end); clipBV = nil end
    clipBV = safe(function()
        local b = Instance.new("BodyVelocity")
        b.Name = "PulseX_Clip"
        b.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        b.Velocity = Vector3.zero
        b.Parent = r
        return b
    end)
    return clipBV
end

local function releaseClip()
    if clipBV then safe(function() clipBV:Destroy() end); clipBV = nil end
end

-- NoClip: ap 1 lan + giu trang thai, khong quet descendant moi frame
local function applyNoClip()
    local c = char()
    if not c then return end
    for _, p in ipairs(c:GetDescendants()) do
        if p:IsA("BasePart") then
            if origCollide[p] == nil then origCollide[p] = p.CanCollide end
            if p.CanCollide then safe(function() p.CanCollide = false end) end
        end
    end
end

local function restoreNoClip()
    for p, v in pairs(origCollide) do
        if p and p.Parent then safe(function() p.CanCollide = v end) end
    end
    origCollide = {}
end

local function stopMove()
    Move.target = nil
    Move.follow = nil
    Move.t, Move.stuck, Move.reT = 0, 0, 0
    Move.active = false
    if tweenObj then safe(function() tweenObj:Cancel() end) end
    tweenObj = nil
    releaseClip()
    local r = hrp()
    if r then safe(function() r.AssemblyLinearVelocity = Vector3.zero end) end
end

-- bay toi 1 diem bang Tween
-- follow: ham tra ve Vector3 moi (muc tieu di dong, vd quai dang chay)
local function moveTo(pos, speed, follow)
    if not pos then return end
    local r = hrp()
    if not r then return end

    if F.TPMode == "instant" then
        safe(function() r.CFrame = CFrame.new(pos + Vector3.new(0, 4, 0)) end)
        return
    end

    local dest = pos + Vector3.new(0, 4, 0)
    Move.target = dest
    Move.follow = follow
    Move.speed = speed or F.FlySpeed
    Move.t, Move.stuck, Move.reT, Move.lastDist = 0, 0, 0, 1e9
    Move.active = true

    local look = r.CFrame.LookVector
    local flat = Vector3.new(look.X, 0, look.Z)
    if flat.Magnitude < 0.05 then flat = Vector3.new(0, 0, -1) end
    local cf = CFrame.new(dest, dest + flat.Unit * 10)
    local dist = (cf.Position - r.Position).Magnitude
    -- toc do tween qua cao de bi server keo nguoc -> gioi han 500 studs/s
    local spd = math.clamp(Move.speed, 1, 500)
    local dur = math.clamp(dist / spd, 0.06, 6)

    tweenVal.Value = r.CFrame
    if tweenObj then safe(function() tweenObj:Cancel() end) end
    ensureClip()
    tweenObj = TS:Create(tweenVal, TweenInfo.new(dur, Enum.EasingStyle.Linear), { Value = cf })
    tweenObj:Play()
end

-- xu ly moi frame
local function stepMove(dt)
    -- bay tu do (WASD)
    if F.Fly and not Move.target then
        local b = ensureBV()
        if b then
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
            if dir.Magnitude > 0 then
                b.Velocity = dir.Unit * F.FlySpeed
            else
                b.Velocity = Vector3.zero
            end
        end
        return
    end

    if not Move.target then
        if not F.Fly then releaseBV() end
        -- dang danh quai -> khoa vi tri tren dau quai moi frame
        local hh = Hold.model and Hold.model:FindFirstChildOfClass("Humanoid")
        if F.Farm and not F.Stop and Hold.part and Hold.part.Parent and hh and hh.Health > 0 then
            local r = hrp()
            if r then
                safe(function()
                    local above = Hold.part.Position + Vector3.new(0, F.Height, 0)
                    r.CFrame = CFrame.new(above)
                    r.AssemblyLinearVelocity = Vector3.zero
                    local b = ensureClip()
                    if b then b.Velocity = Vector3.zero end
                end)
            end
        else
            if Hold.part then clearHold() end
            if clipBV then releaseClip() end
        end
        return
    end

    local r = hrp()
    if not r then stopMove(); return end
    if F.Stop then stopMove(); return end

    -- ap CFrame tu tween + giu van toc = 0 (khong bi roi / truot)
    if Move.active then
        safe(function()
            r.CFrame = tweenVal.Value
            local b = ensureClip()
            if b then b.Velocity = Vector3.zero end
        end)
    end

    -- tween chay xong ma chua toi noi -> nha ra, de loop goi lai
    if tweenObj and tweenObj.PlaybackState == Enum.PlaybackState.Completed then
        if (Move.target - r.Position).Magnitude > 6 then
            stopMove()
            return
        end
    end

    local dist = (Move.target - r.Position).Magnitude

    -- muc tieu di dong: cu 0.4s cap nhat diem den
    Move.reT = Move.reT + dt
    if Move.reT > 0.4 and Move.follow then
        Move.reT = 0
        local np = safe(Move.follow)
        if np and (np - Move.target).Magnitude > 14 then
            moveTo(np, Move.speed, Move.follow)
            return
        end
    end

    if dist < 6 then stopMove(); return end

    -- phat hien ket
    Move.t = Move.t + dt
    if Move.t > 0.9 then
        if (Move.lastDist - dist) < 3 then
            Move.stuck = Move.stuck + 1
        else
            Move.stuck = 0
        end
        Move.lastDist = dist
        Move.t = 0
        if Move.stuck >= 3 then
            blacklistAdd(Move.target)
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

-- ============ QUEST (Sea 3) ============
-- { level, ten quai, ten quest NPC, so thu tu }
-- StartQuest can TEN QUEST + so (vd "TikiQuest1", 1), KHONG phai ten quai.
-- Neu game update doi ten -> nhap tay o o "Quest tuy chinh" (tab Farm).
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
}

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

-- doc ten quai cua quest dang nhan tu UI ("Defeat 7 Isle Outlaws (0/7)")
local function questMobFromUI()
    local ok, txt = pcall(function()
        local q = plr.PlayerGui.Main.Quest
        if not q.Visible then return nil end
        return q.Container.QuestTitle.Title.Text
    end)
    if not ok or type(txt) ~= "string" then return nil end
    txt = txt:gsub("<[^>]+>", "")
    local mob = txt:match("Defeat%s+%d+%s+(.-)%s*[%(%[]") or txt:match("Defeat%s+%d+%s+(.+)")
    if not mob then return nil end
    mob = mob:gsub("%s+$", "")
    return mob
end

local function hasQuest()
    return questMobFromUI() ~= nil
end

-- vi tri NPC quest: tu ghi lai lan dau nhan quest thanh cong
local questNPCPos = nil

local function startQuest()
    local q = currentQuest()
    if not q then return false end
    invoke("StartQuest", q[3], q[4])
    task.wait(0.4)
    if hasQuest() then
        local r = hrp()
        if r and not questNPCPos then questNPCPos = r.Position end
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
    safe(function() setFullbright(F.Fullbright) end)
    safe(function() if F.NoClip then applyNoClip() else restoreNoClip() end end)
    safe(function() setLowCPU(F.LowCPU) end)
    safe(syncAll)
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
        return label .. ": " .. ((names and names[F[key]]) or tostring(F[key]))
    end
    b = button(parent, txt(), function()
        local idx = table.find(options, F[key]) or 0
        F[key] = options[idx % #options + 1]
        b.Text = txt()
        if cb then safe(cb, F[key]) end
        toast(txt())
    end, order)
    uiSync["c_" .. key] = function() b.Text = txt() end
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
toggle(pgChest, "Auto nhat chest", "Chest", nil, 2)
stepper(pgChest, "Delay moi chest (x0.05s)", "ChestDelay", 2, 0, 40, 3, nil, function(v) return string.format("%.1f", v * 0.05) end)
button(pgChest, "Toi chest gan nhat", function()
    local list = findChests(true)
    if list[1] then
        moveTo(list[1].pos)
        setAction("Bay toi chest")
        toast("Bay toi chest gan nhat")
    else
        toast("Khong co chest trong map")
    end
end, 4)
button(pgChest, "Dem so chest", function()
    toast("Co " .. tostring(#findChests(true)) .. " chest trong map")
end, 5)

header(pgChest, "DEVIL FRUIT", 6)
toggle(pgChest, "Auto nhat Devil Fruit", "Fruit", nil, 7)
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
stepper(pgTP, "Toc do bay", "FlySpeed", 40, 80, 900, 8)
local modeBtn
modeBtn = button(pgTP, "Che do: Bay muot", function()
    F.TPMode = (F.TPMode == "fly") and "instant" or "fly"
    if modeBtn then
        modeBtn.Text = "Che do: " .. (F.TPMode == "fly" and "Bay muot" or "Dich chuyen tuc thi")
    end
    toast("Che do: " .. (F.TPMode == "fly" and "Bay muot" or "Dich chuyen tuc thi"))
end, 9)
toggle(pgTP, "Bay tu do (WASD + Space/Ctrl)", "Fly", function(v)
    if v then setAction("Bay tu do: WASD di chuyen, Space len, Ctrl xuong") else stopMove() end
end, 10)
button(pgTP, "Dung bay / dung di chuyen", function()
    stopMove()
    toast("Da dung bay")
end, 11)
note(pgTP, "Bay tu do chi dung duoc khi co ban phim (PC). Tren dien thoai dung nut 'Bay toi ...'", 12)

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
    clearHold()
    clearESP()
    setFullbright(false)
    setLowCPU(false)
    restoreNoClip()
    stopMove()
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
toggle(pgRaid, "Auto danh quai trong raid", "RaidKill", nil, 3)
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
toggle(pgSea, "Auto danh Sea Beast", "SeaKill", nil, 2)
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
toggle(pgPvP, "Auto danh player gan nhat", "PvPAuto", nil, 2)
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
toggle(pgBoss, "Auto tim + danh boss", "BossAuto", nil, 2)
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

-- ---------- CONFIG ----------
local pgCfg = newTab("Config", "CONFIG", 11)
header(pgCfg, "LUU / TAI CAU HINH", 1)
button(pgCfg, "Luu cau hinh hien tai", function()
    local how = saveConfig()
    if how == "file" then
        toast("Da luu ra file " .. CONFIG_FILE)
    elseif how == "memory" then
        toast("Da luu tam (executor khong cho ghi file)")
    else
        toast("Khong luu duoc cau hinh")
    end
end, 2)
button(pgCfg, "Tai cau hinh da luu", function()
    if loadConfig() then toast("Da tai cau hinh") else toast("Chua co cau hinh nao") end
end, 3)
button(pgCfg, "Xoa cau hinh da luu", function()
    local done = false
    if type(delfile) == "function" then
        done = safe(function() delfile(CONFIG_FILE); return true end) == true
    end
    if getgenv then getgenv()[CONFIG_KEY] = nil; done = true end
    toast(done and "Da xoa cau hinh" or "Khong xoa duoc")
end, 4, RED)

header(pgCfg, "WEBHOOK DISCORD", 5)
textbox(pgCfg, "Dan URL webhook Discord vao day", "HookURL", 6)
toggle(pgCfg, "Bao khi nhat duoc Devil Fruit", "HookFruit", nil, 7)
toggle(pgCfg, "Bao khi nhan vat chet", "HookDeath", nil, 8)
toggle(pgCfg, "Bao khi len level", "HookLevel", nil, 9)
button(pgCfg, "Gui thu webhook", function()
    if not F.HookURL or F.HookURL == "" then toast("Chua co URL webhook"); return end
    hook("Test webhook tu PulseX v3.3", true)
    toast("Da gui thu (khong thay gi = executor chan POST)")
end, 10)
note(pgCfg, "Webhook can executor ho tro request / http_request. Velocity PC co the chan POST, luc do se khong thay tin nhan nao.", 11)

showPage("Farm")

--====================== HIDE / SHOW ======================
local uiVisible = true
local FloatBtn = mk("TextButton", {
    BackgroundColor3 = BG3,
    Position = UDim2.new(0, 8, 0, 140),
    Size = UDim2.new(0, 42, 0, 42),
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    Text = "PX",
    TextColor3 = ACCENT,
    TextSize = 13,
    Visible = false,
}, sg)
corner(FloatBtn, 21)
mk("UIStroke", { Color = ACCENT, Thickness = 1, Transparency = 0.4 }, FloatBtn)
FloatBtn.MouseButton1Click:Connect(function()
    uiVisible = true
    Main.Visible = true
    FloatBtn.Visible = false
end)

local function setVisible(v)
    uiVisible = v
    Main.Visible = v
    FloatBtn.Visible = not v
end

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

--====================== HEARTBEAT (movement) ======================
safe(function()
    RS.Heartbeat:Connect(function(dt)
        if F.Stop then return end
        safe(stepMove, dt)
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
        local cq = currentQuest()
        return cq and cq[2] or ""
    end
    return ""
end

-- het quest -> bay ve NPC (neu da biet vi tri) roi nhan lai
local questTick = 0
local function handleQuest(r)
    if hasQuest() then return false end
    if os.clock() - questTick < 3 then return false end
    if questNPCPos and (questNPCPos - r.Position).Magnitude > 25 then
        clearHold()
        if not Move.target then moveTo(questNPCPos, F.FlySpeed) end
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
    local rng = (want ~= "") and math.max(F.Range, 3000) or F.Range
    local part, model = nearestMob(rng, want)

    if not part then
        clearHold()
        local sp = spawnPointFor(want)
        if sp and not Move.target then
            moveTo(sp.Position + Vector3.new(0, F.Height, 0), F.FlySpeed)
            setAction("Bay toi bai quai: " .. want)
        elseif not sp then
            setAction("Khong thay quai" .. (want ~= "" and (": " .. want) or " trong tam"))
        end
        return
    end

    local dist = (part.Position - r.Position).Magnitude
    if dist > F.Height + 25 then
        clearHold()
        if not Move.target and not isBlacklisted(part.Position) then
            moveTo(part.Position + Vector3.new(0, F.Height - 4, 0), F.FlySpeed, function()
                local p2 = nearestMob(rng, want)
                return p2 and (p2.Position + Vector3.new(0, F.Height - 4, 0)) or nil
            end)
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

            -- noclip: chi ap khi doi trang thai (khong quet moi frame)
            if F.NoClip then
                if not noClipApplied then applyNoClip(); noClipApplied = true end
            elseif noClipApplied then
                restoreNoClip(); noClipApplied = false
            end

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
                local target = list[1]
                if target and not isBlacklisted(target.pos) then
                    local dist = (target.pos - r.Position).Magnitude
                    if dist > 10 then
                        if not Move.target then
                            moveTo(target.pos, F.FlySpeed)
                            setAction("Bay toi chest - con " .. tostring(math.floor(dist)) .. " studs")
                        end
                    else
                        if Move.target then stopMove() end
                        setAction("Dang nhat chest")
                        openChest(target)
                        task.wait(F.ChestDelay * 0.05)
                    end
                end
            end

            -- FRUIT
            if F.Fruit and r then
                local f = findFruits()[1]
                if f and (f.pos - r.Position).Magnitude < F.FruitRange and not isBlacklisted(f.pos) then
                    if (f.pos - r.Position).Magnitude > 8 then
                        if not Move.target then
                            moveTo(f.pos, F.FlySpeed)
                            setAction("Bay toi fruit: " .. f.name)
                        end
                    else
                        if Move.target then stopMove() end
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
            if F.RaidKill and r then
                local t = nearestMob(F.Range)
                if t then
                    local dist = (t.Position - r.Position).Magnitude
                    if dist > F.AttackDist then
                        if not Move.target and not isBlacklisted(t.Position) then
                            moveTo(t.Position, F.FlySpeed)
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
            if F.SeaKill and r then
                local b = findSeaBeast()
                if b then
                    local dist = (b.Position - r.Position).Magnitude
                    if dist > F.AttackDist then
                        if not Move.target and not isBlacklisted(b.Position) then
                            moveTo(b.Position, F.FlySpeed)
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

            -- SEA DODGE (HP thap -> bay ra xa)
            if F.SeaDodge and r and hpPercent() < F.SeaHP then
                local b = findSeaBeast()
                if b then
                    local dir = (r.Position - b.Position)
                    if dir.Magnitude < 1 then dir = Vector3.new(0, 1, 0) end
                    local away = r.Position + dir.Unit * 140
                    moveTo(away, F.FlySpeed * 1.6)
                    setAction("HP thap - dang ne!")
                end
            end

            -- PVP
            if F.PvPAuto and r then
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

            -- STATUS (moi ~0.5s)
            statusTick = statusTick + 1
            if statusTick % 5 == 0 then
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

--====================== START ======================
setAction("PulseX v3.3 da chay")
toast("PulseX v3.3 - da chay")
safe(function() print("[PulseX] v3.3 loaded OK") end)
