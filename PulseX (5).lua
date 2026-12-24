--[[
=====================================================================
    PulseX  v3.4   |   Blox Fruits        (24/12/2026)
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

    v3.4 (ban nay) - SUA BAY + FARM + SEA 3:
      * BAY MUOT: bo tween tung doan, day nhan vat moi frame trong
        RenderStepped -> het con giat/nhay khi bay 1 doan xa, khong con
        khoang nghi giua 2 doan, huong nhin xoay muot theo duong bay
      * FARM LV ON DINH HON:
        - Khoa 1 muc tieu quai cho den khi no chet / qua xa (het canh
          doi qua doi lai lam nhan vat giat)
        - Quay mat vao quai truoc khi danh (danh trung hon nhieu)
        - Nhip danh chinh duoc (AttackDelay), khong spam tran lan
        - Tu nhan lai quest khi len level (co cho, khong spam remote)
        - Khong thay quai trong tam -> tu bay ve NPC quest de ve dung dao
      * TAB FARM: them nut CHON CHE DO (Level / Chest / Boss / Fruit / Sea / Raid)
      * SEA 3: them muc CONG DICH CHUYEN SEA 3:
        - Nut "Di cong Sea 3": tu tim cong/teleporter gan nhat, bay toi,
          tu bam prompt / cham vao cong de qua Sea 3
        - Chon dao Sea 3 (Port Town, Haunted Castle, Tiki Outpost, Turtle,
          Sea of Treats...) + nut bay/tp toi dao
        - Tu nhan biet da o Sea 3 chua (dua vao cac model cua map Sea 3)

    v3.3 - rap DU LIEU THAT lay tu dump game:
      * Lop remote thong minh: tu tim CommF_ / CommF / CommE, tu biet no la
        RemoteFunction hay RemoteEvent -> het loi goi sai kieu / index nil
      * Quest: nhan dung ten + level, nhap tay duoc (o trong tab Farm)
      * Auto stat: doc LevelCap that tren Player, dung khi het point
        hoac da cham cap
      * Inventory that: RF/GetAllItemValues + getInventory -> biet dang co
        fruit gi, hien so luong trong tab Status
      * Raid: dung RaidsNpc Select <loai> (Flame/Ice/Quake/Light/Dark...)
      * Status: them LevelCap / Point con lai / Bounty / Race / Sea clear /
        so fruit / vu khi dang cam (Level + Exp doc tu attribute cua Tool)
      * Sea: them Prehistoric / Sea Serpent / Dehydrated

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
    FarmMode    = "Level",    -- Level | Chest | Boss | Fruit | Sea | Raid | Aura
    Attack      = false,
    Skill       = false,
    Range       = 300,
    AttackDist  = 14,
    AttackDelay = 0.18,       -- giay giua 2 lan danh
    TargetName  = "",
    MobName     = "",
    -- chest / fruit
    Chest       = false,
    ChestDelay  = 0.4,
    Fruit       = false,
    FruitRange  = 4000,
    -- quest / stat
    Quest       = false,
    QuestName   = "",
    StatAuto    = false,
    -- moving
    FlySpeed    = 320,
    TPMode      = "fly",      -- "fly" | "instant"
    MoveMode    = "Tween",    -- Tween | Instant | Walk
    Fly         = false,      -- bay tu do
    KeepPhysics = true,       -- giu BodyClip khi bay (khong roi giua duong)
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
    RaidType    = "Flame",      -- Flame/Ice/Quake/Light/Dark...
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
    Text = "PulseX  v3.4",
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

local function equipTool()
    local c = char()
    if not c then return end
    if c:FindFirstChildOfClass("Tool") then return end
    local bp = plr:FindFirstChild("Backpack")
    if not bp then return end
    local t = bp:FindFirstChildOfClass("Tool")
    local h = c:FindFirstChildOfClass("Humanoid")
    if t and h then safe(function() h:EquipTool(t) end) end
end

local function doAttack()
    local c = char()
    if not c then return end
    equipTool()
    local tool = c:FindFirstChildOfClass("Tool")
    if tool then safe(function() tool:Activate() end) end
    safe(function()
        VU:CaptureController()
        VU:ClickButton1(Vector2.new(420, 320))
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

-- danh sach quai (loc theo ten neu co nhap)
local function enemiesFolder()
    for _, v in ipairs(workspace:GetChildren()) do
        if v.Name == "Enemies" then return v end
    end
    return nil
end

local function nearestMobEx(maxRange)
    local r = hrp()
    if not r then return nil, nil, nil end
    local folder = enemiesFolder()
    if not folder then return nil, nil, nil end
    local filter = (F.MobName or ""):lower()
    local best, bestD, bestM = nil, maxRange or 400, nil
    for _, m in ipairs(folder:GetChildren()) do
        local h = m:FindFirstChildOfClass("Humanoid")
        local p = m:FindFirstChild("HumanoidRootPart")
        if h and p and h.Health > 0 then
            local okName = (filter == "" or m.Name:lower():find(filter, 1, true) ~= nil)
            if okName then
                local d = (p.Position - r.Position).Magnitude
                if d < bestD then best, bestD, bestM = p, d, m end
            end
        end
    end
    return best, bestD, bestM
end

local function nearestMob(maxRange)
    local p = nearestMobEx(maxRange)
    return p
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

--====================== MOVEMENT (RENDER-STEP, MUOT) ======================
-- v3.4: BO tween tung doan. Bat dau bay la di lien tuc, moi frame day nhan vat
--       1 buoc nho trong RenderStepped -> KHONG con giat/nhay khi bay 1 doan,
--       khong co khoang nghi giua 2 doan, huong xoay muot theo duong bay.
local moveBV     = nil      -- BodyVelocity: bay tu do (WASD)
local origCollide = {}

local Move = {
    target = nil, speed = 320, follow = nil,
    active = false,
    checkT = 0, lastDist = 1e9, stuck = 0, followT = 0,
}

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
    Move.checkT, Move.stuck, Move.followT = 0, 0, 0
    Move.active = false
    local r = hrp()
    if r then safe(function() r.AssemblyLinearVelocity = Vector3.zero end) end
end

-- quay mat ve 1 diem (giu nguyen do cao) - dung truoc khi danh cho trung
local function facePos(pos)
    local r = hrp()
    if not r or not pos then return end
    local flat = Vector3.new(pos.X - r.Position.X, 0, pos.Z - r.Position.Z)
    if flat.Magnitude < 0.5 then return end
    safe(function()
        r.CFrame = CFrame.lookAt(r.Position, r.Position + flat.Unit)
    end)
end

-- bat dau bay toi 1 diem. RenderStepped se day nhan vat moi frame (muot)
-- follow: ham tra ve Vector3 moi (muc tieu di dong, vd quai dang chay)
local function moveTo(pos, speed, follow)
    if not pos then return end
    local r = hrp()
    if not r then return end

    if F.TPMode == "instant" then
        safe(function() r.CFrame = CFrame.new(pos + Vector3.new(0, 4, 0)) end)
        Move.target = nil
        return
    end

    releaseBV()
    Move.target = pos + Vector3.new(0, 4, 0)
    Move.follow = follow
    Move.speed = math.clamp(tonumber(speed) or F.FlySpeed, 1, 900)
    Move.active = true
    Move.checkT, Move.stuck, Move.followT = 0, 0, 0
    Move.lastDist = (Move.target - r.Position).Magnitude
end

-- day nhan vat moi frame -> muot, khong giat
local function stepRender(dt)
    if F.Stop then return end
    if not Move.active or not Move.target then return end
    local r = hrp()
    if not r then stopMove(); return end

    -- muc tieu di dong: cap nhat diem den (KHONG reset tween -> khong giat)
    Move.followT = Move.followT + dt
    if Move.follow and Move.followT >= 0.18 then
        Move.followT = 0
        local np = safe(Move.follow)
        if np then Move.target = np + Vector3.new(0, 4, 0) end
    end

    local delta = Move.target - r.Position
    local dist = delta.Magnitude
    if dist <= 1 then stopMove(); return end

    local step = math.min(dist, Move.speed * dt)
    local newPos = r.Position + delta.Unit * step

    -- giu huong, xoay muot ve phia diem den
    local base = CFrame.new(newPos) * (r.CFrame - r.Position)
    local flat = Vector3.new(delta.X, 0, delta.Z)
    if flat.Magnitude > 0.5 then
        local want = CFrame.lookAt(newPos, newPos + flat.Unit)
        base = base:Lerp(want, math.min(1, dt * 8))
    end

    safe(function()
        r.CFrame = base
        r.AssemblyLinearVelocity = Vector3.zero
    end)

    -- phat hien ket (moi ~0.8s)
    Move.checkT = Move.checkT + dt
    if Move.checkT >= 0.8 then
        Move.checkT = 0
        if (Move.lastDist - dist) < 2.5 then
            Move.stuck = Move.stuck + 1
        else
            Move.stuck = 0
        end
        Move.lastDist = dist
        if Move.stuck >= 4 then
            blacklistAdd(Move.target)
            stopMove()
            setAction("Bo qua muc tieu khong toi duoc")
        end
    end
end

-- bay tu do (WASD) - chay o Heartbeat (can vat ly)
local function stepMove(dt)
    if F.Fly and not Move.target and not Move.active then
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
    if not F.Fly then releaseBV() end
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
-- v3.3: Blox Fruits co ca CommF_ / CommF / CommE va moi ban game mot kieu
-- (RemoteFunction hoac RemoteEvent). Lop nay tu tim va tu goi dung kieu.
local remotesFolder
local function getRemotes()
    if remotesFolder and remotesFolder.Parent then return remotesFolder end
    remotesFolder = RServ:FindFirstChild("Remotes")
    return remotesFolder
end

local commCache
local function commF()
    local r = getRemotes()
    if not r then return nil end
    if commCache and commCache.Parent then return commCache end
    for _, name in ipairs({ "CommF_", "CommF", "CommE" }) do
        local f = r:FindFirstChild(name)
        if f and (f:IsA("RemoteFunction") or f:IsA("RemoteEvent")) then
            commCache = f
            return f
        end
    end
    for _, f in ipairs(r:GetChildren()) do
        if (f:IsA("RemoteFunction") or f:IsA("RemoteEvent"))
            and tostring(f.Name):sub(1, 4) == "Comm" then
            commCache = f
            return f
        end
    end
    return nil
end

-- lay 1 remote bat ky theo ten (vd "RF/GetAllItemValues", "RE/RegisterAttack")
local function remoteByName(name)
    local r = getRemotes()
    if not r then return nil end
    local f = r:FindFirstChild(name)
    if f then return f end
    return safe(function() return r:FindFirstChild(name, true) end)
end

-- goi remote: tu biet la Function (InvokeServer) hay Event (FireServer)
local function callRemote(f, ...)
    if not f then return nil end
    local args = { ... }
    if f:IsA("RemoteFunction") then
        return safe(function() return f:InvokeServer(table.unpack(args)) end)
    end
    safe(function() f:FireServer(table.unpack(args)) end)
    return nil
end

local function invoke(...)
    return callRemote(commF(), ...)
end

local function fireNamed(name, ...)
    local f = remoteByName(name)
    if not f then return false end
    callRemote(f, ...)
    return true
end

--====================== INVENTORY THAT ======================
-- dump cho thay game co RF/GetAllItemValues + ItemReplicationService
local invCache, invTime = {}, 0
local invMissingUntil = 0
local function getInventory(force)
    local now = os.clock()
    if not force and (now - invTime) < 6 then return invCache end
    if not force and now < invMissingUntil then return invCache end
    invTime = now
    local out, got = {}, false
    local raw = safe(function()
        local f = remoteByName("RF/GetAllItemValues")
        if f and f:IsA("RemoteFunction") then return f:InvokeServer() end
    end)
    if type(raw) ~= "table" then raw = invoke("getInventory") end
    if type(raw) == "table" then
        got = true
        for k, v in pairs(raw) do
            if type(k) == "string" then out[k] = v end
        end
    end
    if next(out) == nil then
        safe(function()
            local fr = plr:FindFirstChild("Fruits")
            if fr then
                got = true
                for _, v in ipairs(fr:GetChildren()) do
                    out[v.Name] = (tonumber(out[v.Name]) or 0) + 1
                end
            end
        end)
    end
    -- khong remote nao ton tai -> 30s sau moi thu lai (dung spam vo ich)
    if not got then invMissingUntil = now + 30 end
    invCache = out
    return out
end

local function fruitCount()
    local n = 0
    for k, v in pairs(getInventory()) do
        if tostring(k):lower():find("fruit", 1, true) then
            n = n + (tonumber(v) or 1)
        end
    end
    return n
end

-- thong tin vu khi dang cam (Level / Exp nam trong attribute cua Tool)
local function equippedInfo()
    local c = safe(function() return plr.Character end)
    if not c then return "-" end
    local tool = safe(function() return c:FindFirstChildOfClass("Tool") end)
    if not tool then return "khong cam gi" end
    local lv  = safe(function() return tool:GetAttribute("Level") end)
    local exp = safe(function() return tool:GetAttribute("Exp") end)
    local nm  = safe(function() return tool:GetAttribute("WeaponName") end) or tool.Name
    if lv then
        return string.format("%s Lv%s%s", tostring(nm), tostring(lv),
            exp and (" / " .. tostring(exp) .. " exp") or "")
    end
    return tostring(tool.Name)
end

-- LevelCap that (dump: Player co attribute LevelCap = 2810)
local function levelCap()
    local c = tonumber(safe(function() return plr:GetAttribute("LevelCap") end))
    return c
end

-- -1 = khong doc duoc (ban game khong co Data.Points) -> cu gui AddPoint
local function statPointsLeft()
    local v = safe(function() return plr.Data.Points.Value end)
    if v == nil then return -1 end
    return tonumber(v) or -1
end

-- quest theo level (ten quest Blox Fruits)
local QUESTS = {
    { 1,    "Bandit" },
    { 10,   "Monkey" },
    { 30,   "Gorilla" },
    { 50,   "Pirate" },
    { 75,   "Brute" },
    { 90,   "Desert Bandit" },
    { 105,  "Desert Officer" },
    { 120,  "Snow Bandit" },
    { 135,  "Snowman" },
    { 150,  "Snow Trooper" },
    { 175,  "Chief Petty Officer" },
    { 190,  "Sky Bandit" },
    { 210,  "Dark Master" },
    { 225,  "Toga Warrior" },
    { 245,  "Gladiator" },
    { 265,  "Military Soldier" },
    { 275,  "Military Spy" },
    { 300,  "Fishman Warrior" },
    { 330,  "Fishman Commando" },
    { 375,  "God's Guard" },
    { 400,  "Shanda" },
    { 450,  "Royal Guard" },
    { 500,  "Magma Ninja" },
    { 525,  "Lava Pirate" },
    { 550,  "Pirate Millionaire" },
    { 600,  "Pistol Billionaire" },
    { 625,  "Dragon Crew Warrior" },
    { 650,  "Dragon Crew Archer" },
    { 675,  "Female Islander" },
    { 700,  "Islander" },
    { 725,  "Giant Warrior" },
    { 750,  "Titanic Scientist" },
    { 775,  "Mercenary" },
    { 800,  "Marine Captain" },
    { 875,  "Dual-Blade Pirate" },
    { 900,  "Undead" },
    { 950,  "Snow Lurker" },
    { 975,  "Arctic Warrior" },
    { 1000, "Snow Trooper" },
    { 1050, "Winter Warrior" },
    { 1100, "Marine Commodore" },
    { 1125, "Marine Rear Admiral" },
    { 1150, "Reborn Skeleton" },
    { 1175, "Living Zombie" },
    { 1200, "Demonic Soul" },
    { 1225, "Posessed Mummy" },
    { 1250, "Elite Pirate" },
    { 1275, "Snow Trooper" },
    { 1300, "Pirate Master" },
}

local function currentQuest()
    local lvl = safe(function() return plr.Data.Level.Value end) or 0
    local pick = QUESTS[1]
    for _, q in ipairs(QUESTS) do
        if lvl >= q[1] then pick = q end
    end
    return pick
end

-- v3.3: cho nhap tay ten quest (phong khi ban game doi ten quest)
local function startQuest()
    local q = currentQuest()
    if not q then return end
    local manual = tostring(F.QuestName or "")
    if manual ~= "" then
        local lv = tonumber(safe(function() return plr.Data.Level.Value end)) or q[1]
        q = { lv, manual }
    end
    invoke("AbandonQuest")
    task.wait(0.15)
    invoke("StartQuest", q[2], q[1])
    setAction("Nhan quest: " .. tostring(q[2]) .. " (lv " .. tostring(q[1]) .. ")")
end

-- v3.4: tu nhan lai quest khi len level (co cho, khong spam remote)
local lastQuestLvl, lastQuestT, questForce = nil, 0, false

local function tryRetakeQuest()
    if not F.Quest then return end
    local lvl = tonumber(safe(function() return plr.Data.Level.Value end)) or 0
    if not (questForce or lvl ~= lastQuestLvl) then return end
    local now = os.clock()
    if not questForce and (now - lastQuestT) < 2 then return end
    questForce = false
    lastQuestT = now
    lastQuestLvl = lvl
    local manual = tostring(F.QuestName or "")
    if lvl > 1300 and manual == "" then
        setAction("Lv > 1300: nhap ten quest vao o Farm")
        return
    end
    startQuest()
end

-- tim NPC quest de bay ve dung dao khi khong thay quai
local function findQuestNpcPart()
    local q = currentQuest()
    local nm = (F.QuestName and F.QuestName ~= "") and F.QuestName or (q and q[2])
    if not nm then return nil end
    local folder = workspace:FindFirstChild("NPCs")
    if not folder then return nil end
    local low = string.lower(nm)
    for _, v in ipairs(folder:GetChildren()) do
        if string.lower(v.Name) == low then
            local p = v:FindFirstChild("HumanoidRootPart") or v:FindFirstChildWhichIsA("BasePart", true)
            if p then return p end
        end
    end
    return nil
end

local STATS = { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }
local statIdx = 1
local function addStatPoint()
    -- chi gui khi con point (hoac khong doc duoc = -1 thi cu gui)
    local p = statPointsLeft()
    if p == 0 then return end
    invoke("AddPoint", STATS[statIdx], 1)
end

--====================== RAID ======================
-- v3.3: Blox Fruits dung RaidsNpc Select <loai> de mua chip + vao raid.
-- Cac loai chip that: Flame / Ice / Quake / Light / Dark / String / Rumble / Magma...
local RAID_TYPES = {
    "Flame", "Ice", "Quake", "Light", "Dark",
    "String", "Rumble", "Magma", "Buddha", "Human",
}

local function raidList()
    local res = invoke("Raids")
    if type(res) == "table" then return res end
    local res2 = invoke("RaidsNpc")
    if type(res2) == "table" then return res2 end
    return {}
end

local function inRaid()
    return safe(function()
        if workspace:FindFirstChild("Raid Island") then return true end
        if workspace:FindFirstChild("Raid") then return true end
        local pg = plr:FindFirstChild("PlayerGui")
        if pg and pg:FindFirstChild("Raid") then return true end
        return false
    end) == true
end

-- mua chip: RaidsNpc Select <loai>
local function raidBuyChip(kind)
    kind = kind or F.RaidType or "Flame"
    invoke("RaidsNpc", "Select", kind)
    task.wait(0.25)
    local res = invoke("RaidsNpc", "Buy", kind)
    if res == nil then invoke("Raids", "Select", kind) end
    return true
end

-- start raid: Select la du (game tu teleport vao), sau do goi Start cho chac
local function raidStart(kind)
    kind = kind or F.RaidType or "Flame"
    if not commF() then return false end
    invoke("RaidsNpc", "Select", kind)
    task.wait(0.3)
    invoke("Raids", "Start", kind)
    invoke("Raids", "Start")
    return true
end

local function raidLeave()
    invoke("Raids", "Leave")
    invoke("Raids", "Leave", true)
    invoke("RaidsNpc", "Leave")
end

--====================== SEA EVENT ======================
local SEA_NAMES = {
    "Sea Beast", "Terrorshark", "Terror Shark", "Piranha", "Shark",
    "Sea King", "Kraken", "Leviathan", "Sea Serpent",
    "Prehistoric", "Dehydrated",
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
local pgFarm = newTab("Farm", "FARM", 1)
header(pgFarm, "AUTO", 1)
toggle(pgFarm, "Auto Farm (bay toi quai + danh)", "Farm", nil, 2)
local FARM_MODES = { "Level", "Chest", "Boss", "Fruit", "Sea", "Raid" }
local farmModeIdx = 1
for i, m in ipairs(FARM_MODES) do if m == F.FarmMode then farmModeIdx = i end end
local farmModeBtn
farmModeBtn = button(pgFarm, "Che do farm: " .. F.FarmMode, function()
    farmModeIdx = farmModeIdx + 1
    if farmModeIdx > #FARM_MODES then farmModeIdx = 1 end
    F.FarmMode = FARM_MODES[farmModeIdx]
    farmModeBtn.Text = "Che do farm: " .. F.FarmMode
    toast("Che do farm: " .. F.FarmMode)
end, 2.5)
toggle(pgFarm, "Auto Attack (danh tai cho)", "Attack", nil, 3)
toggle(pgFarm, "Auto Skill (farm mastery)", "Skill", nil, 4)
toggle(pgFarm, "Nhan Quest theo level", "Quest", function(v)
    if v then questForce = true end
end, 5)
textbox(pgFarm, "Ten quest tu nhap (de trong = tu chon theo level)", "QuestName", 6.4)
toggle(pgFarm, "Auto tang stat", "StatAuto", nil, 6)

header(pgFarm, "CAI DAT", 7)
stepper(pgFarm, "Khoang cach tim quai", "Range", 50, 50, 3000, 8)
stepper(pgFarm, "Khoang cach danh", "AttackDist", 2, 6, 40, 9)
stepper(pgFarm, "Nhip danh (giay)", "AttackDelay", 0.05, 0.05, 0.6, 9.5, nil, function(v) return string.format("%.2f", v) end)
button(pgFarm, "Toi quai gan nhat", function()
    local m = nearestMob(6000)
    if m then
        moveTo(m.Position)
        setAction("Bay toi quai")
        toast("Bay toi quai gan nhat")
    else
        toast("Khong tim thay quai trong tam")
    end
end, 10)
textbox(pgFarm, "Loc ten quai (de trong = moi quai)", "MobName", 11, function()
    toast("Loc quai: " .. ((F.MobName ~= "" and F.MobName) or "tat ca"))
end)
local statBtn
statBtn = button(pgFarm, "Stat uu tien: " .. STATS[1], function()
    statIdx = statIdx + 1
    if statIdx > #STATS then statIdx = 1 end
    if statBtn then statBtn.Text = "Stat uu tien: " .. STATS[statIdx] end
    toast("Uu tien: " .. STATS[statIdx])
end, 12)
note(pgFarm, "Quest tu chon theo level (bang toi lv1300). Level cao hon thi nhap ten quest that vao o tren.", 13)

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

header(pgTP, "SEA 3 / CONG DICH CHUYEN", 6.35)
local SEA3_ISLANDS = {
    { "Port Town",       Vector3.new(-610, 90, 6436) },
    { "Haunted Castle",  Vector3.new(-9530, 40, 5763) },
    { "Tiki Outpost",    Vector3.new(-16641, 300, 435) },
    { "Turtle",          Vector3.new(-12164, -450, -8454) },
    { "Sea of Treats",   Vector3.new(-2037, 130, -12550) },
    { "Chocolate Island",Vector3.new(112, 130, -12794) },
    { "Candy Cane",      Vector3.new(-1141, 130, -14480) },
    { "Peanut Island",   Vector3.new(-2128, 110, -10312) },
    { "Boat Castle",     Vector3.new(-5436, 880, -2701) },
    { "Waterfall",       Vector3.new(5298, -900, 344) },
    { "Great Tree",      Vector3.new(30, 60, -9500) },
    { "Castle on the Sea",Vector3.new(-5000, 120, -1200) },
}
local SEA3_MARKERS = { "CakeLoaf", "ChocolateIsland", "CandyCane", "TikiOutpost", "Haunted Castle", "Peanut Island", "Boat Castle" }

local function isSea3Map()
    for _, n in ipairs(SEA3_MARKERS) do
        if workspace:FindFirstChild(n) then return true end
    end
    return false
end

local function tpDirect(pos)
    local r = hrp()
    if not r then return end
    stopMove()
    safe(function() workspace:RequestStreamAroundAsync(pos) end)
    task.wait(0.6)
    safe(function() r.CFrame = CFrame.new(pos) end)
    safe(function() r.AssemblyLinearVelocity = Vector3.zero end)
end

local function findPortalPart()
    local r = hrp()
    if not r then return nil end
    local best, bestD = nil, 1e9
    local pats = { "portal", "teleport", "sea3", "sea 3", "thirdsea", "third sea", "dichchuyen", "dich chuyen", "warp" }
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then
            local nm = string.lower(v.Name)
            local pn = v.Parent and string.lower(v.Parent.Name) or ""
            for _, p in ipairs(pats) do
                if nm:find(p, 1, true) or pn:find(p, 1, true) then
                    local d = (v.Position - r.Position).Magnitude
                    if d < bestD then best, bestD = v, d end
                    break
                end
            end
        end
    end
    return best
end

local function triggerPart(part)
    if not part then return false end
    local prompt = part:FindFirstChildWhichIsA("ProximityPrompt", true)
    if prompt then
        safe(function() fireproximityprompt(prompt) end)
        return true
    end
    local cd = part:FindFirstChildWhichIsA("ClickDetector", true)
    if cd then
        safe(function() cd:Fire() end)
        return true
    end
    local r = hrp()
    if r and firetouchinterest then
        safe(function()
            firetouchinterest(part, r, 0)
            task.wait(0.08)
            firetouchinterest(part, r, 1)
        end)
        return true
    end
    return false
end

local sea3Going = false
local function goSea3Portal()
    if sea3Going then toast("Dang di cong..."); return end
    local already = isSea3Map()
    local portal = findPortalPart()
    if not portal then
        if already then
            toast("Ban dang o Sea 3 roi (khong thay cong/teleporter quanh day)")
        else
            toast("Khong thay cong dich chuyen quanh day")
        end
        return
    end
    sea3Going = true
    task.spawn(function()
        moveTo(portal.Position, F.FlySpeed)
        setAction(already and "Bay toi cong / teleporter gan nhat" or "Bay toi cong Sea 3")
        local t0 = os.clock()
        while os.clock() - t0 < 30 do
            local rr = hrp()
            if not rr then break end
            if (portal.Position - rr.Position).Magnitude < 12 then break end
            if os.clock() - t0 > 3 and not Move.target and not Move.active then
                moveTo(portal.Position, F.FlySpeed)
            end
            task.wait(0.1)
        end
        local rr = hrp()
        if rr then
            stopMove()
            safe(function() rr.CFrame = CFrame.new(portal.Position + Vector3.new(0, 2, 0)) end)
            task.wait(0.1)
            triggerPart(portal)
        end
        if already then
            toast("Da bam cong / teleporter gan nhat")
            setAction("Da bam cong")
            sea3Going = false
            return
        end
        local t1 = os.clock()
        while os.clock() - t1 < 15 do
            if isSea3Map() then
                toast("Da vao Sea 3")
                setAction("Da o Sea 3")
                break
            end
            task.wait(0.3)
        end
        if not isSea3Map() then
            toast("Chua vao duoc - thu lai hoac dung 'Dao Sea 3'")
        end
        sea3Going = false
    end)
end

local sea3Btn
sea3Btn = button(pgTP, "Di cong Sea 3 (tu tim cong)", goSea3Portal, 6.4)
local sea3Idx = 1
local sea3PickBtn
sea3PickBtn = button(pgTP, "Dao Sea 3: " .. SEA3_ISLANDS[1][1], function()
    local r = hrp()
    if r and isSea3Map() then
        sea3Idx = sea3Idx + 1
        if sea3Idx > #SEA3_ISLANDS then sea3Idx = 1 end
        sea3PickBtn.Text = "Dao Sea 3: " .. SEA3_ISLANDS[sea3Idx][1]
        toast("Chon dao: " .. SEA3_ISLANDS[sea3Idx][1])
    elseif r then
        -- dang o Sea khac -> bay/di toi goc Sea 3 truoc
        local c = SEA3_ISLANDS[1][2]
        local d = (c - r.Position).Magnitude
        if d > 1500 then
            tpDirect(c)
            toast("TP toi Port Town (Sea 3)")
        else
            moveTo(c, F.FlySpeed)
            toast("Bay toi Port Town (Sea 3)")
        end
    end
end, 6.5)
button(pgTP, "Bay / TP toi dao Sea 3 dang chon", function()
    local isl = SEA3_ISLANDS[sea3Idx]
    local r = hrp()
    if not r then return end
    local pos = isl[2]
    if (pos - r.Position).Magnitude > 1200 or F.TPMode == "instant" then
        tpDirect(pos)
        setAction("TP toi " .. isl[1])
        toast("Da TP toi " .. isl[1])
    else
        moveTo(pos, F.FlySpeed)
        setAction("Bay toi " .. isl[1])
        toast("Bay toi " .. isl[1])
    end
end, 6.6)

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
    if h then safe(function() h.WalkSpeed = v end) end
end)
stepper(pgMisc, "JumpPower", "Jump", 5, 50, 400, 3, function(v)
    local h = hum()
    if h then safe(function() h.JumpPower = v; h.UseJumpPower = true end) end
end)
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
local raidIdx = 1
raidTypeBtn = button(pgRaid, "Loai chip: Flame", function()
    raidIdx = raidIdx + 1
    if raidIdx > #RAID_TYPES then raidIdx = 1 end
    F.RaidType = RAID_TYPES[raidIdx]
    if raidTypeBtn then raidTypeBtn.Text = "Loai chip: " .. F.RaidType end
    toast("Loai chip raid: " .. F.RaidType)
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
note(pgRaid, "Bam Loai chip de doi loai. Can chip truoc khi Start Raid.", 11)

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
            safe(function() h.WalkSpeed = F.Speed end)
            safe(function() h.JumpPower = F.Jump; h.UseJumpPower = true end)
        end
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

-- v3.4: day nhan vat moi frame o RenderStepped -> bay muot, khong giat
safe(function()
    RS.RenderStepped:Connect(function(dt)
        if F.Stop then return end
        safe(stepRender, dt)
    end)
end)

--====================== SKILL / ATTACK ======================
local skillKeys = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V }
local skillIdx = 1

local function doSkill()
    local c = char()
    if not c then return end
    equipTool()
    local k = skillKeys[skillIdx]
    skillIdx = skillIdx + 1
    if skillIdx > #skillKeys then skillIdx = 1 end
    if k then pressKey(k) end
end

--====================== FARM HELPERS (v3.4) ======================
local nextAtkT = 0
local function attackTick()
    local now = os.clock()
    if now < nextAtkT then return end
    nextAtkT = now + (tonumber(F.AttackDelay) or 0.18)
    doAttack()
    if F.Skill then doSkill() end
end

-- khoa 1 muc tieu quai cho den khi no chet / di qua xa
local lockedMob = nil
local function lockedMobPart()
    if lockedMob and lockedMob.Parent then
        local h = lockedMob:FindFirstChildOfClass("Humanoid")
        local p = lockedMob:FindFirstChild("HumanoidRootPart")
        if h and p and h.Health > 0 then return p end
    end
    lockedMob = nil
    return nil
end

local function farmMobPick()
    local r = hrp()
    if not r then return nil, 0 end
    local p = lockedMobPart()
    if p then
        local d = (p.Position - r.Position).Magnitude
        if d <= F.Range * 1.8 and not isBlacklisted(p.Position) then
            return p, d
        end
        lockedMob = nil
    end
    local bp, bd, bm = nearestMobEx(F.Range)
    if bp then
        lockedMob = bm
        return bp, bd or 0
    end
    return nil, 0
end

--====================== MAIN LOOP ======================
task.spawn(function()
    local statTick = 0
    local statusTick = 0
    local lastLvl = nil
    local fruitNoti = {}

    while not F.Stop do
        local ok = pcall(function()
            -- speed / jump giu nguyen sau respawn
            local h = hum()
            if h then
                if math.abs(h.WalkSpeed - F.Speed) > 0.5 then h.WalkSpeed = F.Speed end
                if F.Jump ~= 50 and math.abs(h.JumpPower - F.Jump) > 0.5 then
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

            -- FARM (theo che do da chon: Level / Chest / Boss / Fruit / Sea / Raid)
            if F.Farm and r then
                local mode = F.FarmMode or "Level"
                if mode == "Level" then
                    local part, dist = farmMobPick()
                    if part then
                        if dist > F.AttackDist then
                            if not Move.target and not Move.active then
                                moveTo(part.Position, F.FlySpeed, function()
                                    local lp = lockedMobPart()
                                    return lp and lp.Position or nil
                                end)
                            end
                            setAction("Farm lv - bay toi quai con " .. tostring(math.floor(dist)) .. " studs")
                        else
                            if Move.target or Move.active then stopMove() end
                            facePos(part.Position)
                            setAction("Dang danh quai")
                            attackTick()
                        end
                    else
                        setAction("Khong thay quai trong tam")
                        if F.Quest then
                            local npc = findQuestNpcPart()
                            if npc and (npc.Position - r.Position).Magnitude > 30 and not Move.target then
                                moveTo(npc.Position, F.FlySpeed)
                                setAction("Bay ve NPC quest")
                            end
                        end
                    end
                elseif mode == "Boss" then
                    local b, bd = findBoss(F.BossRange)
                    if b then
                        local dist = (b.Position - r.Position).Magnitude
                        if dist > F.AttackDist then
                            if not Move.target and not isBlacklisted(b.Position) then
                                moveTo(b.Position, F.FlySpeed, function()
                                    local b2 = findBoss(F.BossRange)
                                    return b2 and b2.Position or nil
                                end)
                            end
                            setAction("Farm boss - con " .. tostring(math.floor(dist)) .. " studs")
                        else
                            if Move.target or Move.active then stopMove() end
                            facePos(b.Position)
                            setAction("Dang danh boss")
                            attackTick()
                        end
                    else
                        setAction("Khong thay boss trong tam")
                    end
                elseif mode == "Chest" then
                    local list = findChests()
                    local target = list[1]
                    if target and not isBlacklisted(target.pos) then
                        local dist = (target.pos - r.Position).Magnitude
                        if dist > 10 then
                            if not Move.target and not Move.active then
                                moveTo(target.pos, F.FlySpeed)
                                setAction("Bay toi chest - con " .. tostring(math.floor(dist)) .. " studs")
                            end
                        else
                            if Move.target or Move.active then stopMove() end
                            setAction("Dang nhat chest")
                            openChest(target)
                            task.wait(F.ChestDelay * 0.05)
                        end
                    else
                        setAction("Khong co chest trong map")
                    end
                elseif mode == "Fruit" then
                    local f = findFruits()[1]
                    if f and (f.pos - r.Position).Magnitude < F.FruitRange and not isBlacklisted(f.pos) then
                        if (f.pos - r.Position).Magnitude > 8 then
                            if not Move.target and not Move.active then
                                moveTo(f.pos, F.FlySpeed)
                                setAction("Bay toi fruit: " .. f.name)
                            end
                        else
                            if Move.target or Move.active then stopMove() end
                            if F.HookFruit and not fruitNoti[f.name] then
                                fruitNoti[f.name] = true
                                hook("Nhat duoc Devil Fruit: " .. tostring(f.name))
                            end
                        end
                    else
                        setAction("Khong thay fruit trong tam")
                    end
                elseif mode == "Sea" then
                    local b = findSeaBeast()
                    if b then
                        local dist = (b.Position - r.Position).Magnitude
                        if dist > F.AttackDist then
                            if not Move.target and not isBlacklisted(b.Position) then
                                moveTo(b.Position, F.FlySpeed)
                            end
                            setAction("Farm Sea - con " .. tostring(math.floor(dist)) .. " studs")
                        else
                            if Move.target or Move.active then stopMove() end
                            facePos(b.Position)
                            setAction("Dang danh Sea Beast")
                            attackTick()
                        end
                    else
                        setAction("Khong thay Sea Beast trong tam")
                    end
                elseif mode == "Raid" then
                    local t = nearestMob(F.Range)
                    if t then
                        local dist = (t.Position - r.Position).Magnitude
                        if dist > F.AttackDist then
                            if not Move.target and not isBlacklisted(t.Position) then
                                moveTo(t.Position, F.FlySpeed)
                            end
                            setAction("Raid - bay toi quai con " .. tostring(math.floor(dist)))
                        else
                            if Move.target or Move.active then stopMove() end
                            facePos(t.Position)
                            setAction("Raid - dang danh quai")
                            attackTick()
                        end
                    else
                        setAction("Raid - khong thay quai")
                    end
                end
            elseif F.Attack then
                setAction("Auto attack")
                attackTick()
            elseif F.Skill then
                doSkill()
                setAction("Farm skill")
            end

            -- CHEST
            if F.Chest and r then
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

            -- QUEST: tu nhan lai khi len level (co cho, khong spam)
            if F.Quest then tryRetakeQuest() end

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
            if F.BossAuto and r then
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
                local cap   = levelCap()
                local pts   = statPointsLeft()
                if pts < 0 then pts = "?" end
                local bounty = statValue("Bounty/Honor")
                local race  = tostring(statValue("Race") or "?")
                local sea   = statValue("SeaEventsCleared")
                local nfruit = fruitCount()
                local gear  = equippedInfo()
                statusLbl.Text = string.format(
                    "Level      : %s / %s\nPoint con  : %s\nBeli       : %s\nFragments  : %s\nBounty     : %s\nRace       : %s\nSea clear  : %s\nFruit co   : %s\nVu khi     : %s\nPing       : %s ms\nPlayers    : %s\nJobID      : %s\nVi tri     : %s\nTrang thai : %s",
                    tostring(lvl), cap and tostring(cap) or "?",
                    tostring(pts), tostring(beli), tostring(frag),
                    tostring(bounty), race, tostring(sea), tostring(nfruit),
                    tostring(gear), tostring(pg2), tostring(cnt), jid, pos,
                    tostring(F.Action)
                )
            end

            -- ESP: ticker, moi module co interval rieng
            tickESP()
        end)

        task.wait((F.Farm or F.Attack or F.RaidKill or F.BossAuto or F.PvPAuto or F.SeaKill) and 0.08 or 0.2)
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
setAction("PulseX v3.4 da chay")
toast("PulseX v3.4 - da chay")
safe(function() print("[PulseX] v3.4 loaded OK") end)
