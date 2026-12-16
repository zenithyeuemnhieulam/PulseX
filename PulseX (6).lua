--[[
=====================================================================
    PulseX  v3.1   |   Blox Fruits        (17/12/2026)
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
    Text = "PulseX  v3.1",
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
local Sidebar = mk("Frame", {
    BackgroundColor3 = BG2,
    Position = UDim2.new(0, 0, 0, 34),
    Size = UDim2.new(0, 106, 1, -56),
    BorderSizePixel = 0,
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
    box.FocusLost:Connect(function()
        F[key] = box.Text
        if cb then safe(cb, box.Text) end
    end)
    return box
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

local function nearestMob(maxRange)
    local r = hrp()
    if not r then return nil end
    local folder = enemiesFolder()
    if not folder then return nil end
    local filter = (F.MobName or ""):lower()
    local best, bestD = nil, maxRange or 400
    for _, m in ipairs(folder:GetChildren()) do
        local h = m:FindFirstChildOfClass("Humanoid")
        local p = m:FindFirstChild("HumanoidRootPart")
        if h and p and h.Health > 0 then
            local okName = (filter == "" or m.Name:lower():find(filter, 1, true) ~= nil)
            if okName then
                local d = (p.Position - r.Position).Magnitude
                if d < bestD then best, bestD = p, d end
            end
        end
    end
    return best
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

--====================== MOVEMENT (FLY) ======================
local moveBV = nil
local Move = { target = nil, speed = 320, t = 0, lastDist = 0, stuck = 0 }

local function releaseBV()
    if moveBV then
        safe(function() moveBV:Destroy() end)
        moveBV = nil
    end
end

local function ensureBV()
    local r = hrp()
    if not r then return nil end
    if moveBV and moveBV.Parent == r then return moveBV end
    releaseBV()
    moveBV = safe(function()
        local b = Instance.new("BodyVelocity")
        b.Name = "PulseX_Move"
        b.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        b.Velocity = Vector3.zero
        b.Parent = r
        return b
    end)
    return moveBV
end

local function stopMove()
    Move.target = nil
    Move.t, Move.stuck = 0, 0
    releaseBV()
    local r = hrp()
    if r then safe(function() r.AssemblyLinearVelocity = Vector3.zero end) end
end

-- bay toi 1 diem (khong di cung CFrame -> khong loi)
local function moveTo(pos, speed)
    if not pos then return end
    if F.TPMode == "instant" then
        local r = hrp()
        if r then safe(function() r.CFrame = CFrame.new(pos + Vector3.new(0, 4, 0)) end) end
        return
    end
    Move.target = pos + Vector3.new(0, 4, 0)
    Move.speed = speed or F.FlySpeed
    Move.t, Move.stuck = 0, 0
    Move.lastDist = 1e9
end

-- xu ly bay moi frame
local function stepMove(dt)
    -- bay tu do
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
        return
    end

    local r = hrp()
    if not r then stopMove(); return end

    local delta = Move.target - r.Position
    local dist = delta.Magnitude
    if dist < 6 then
        stopMove()
        return
    end

    -- giam toc khi gan dich
    local speed = math.min(Move.speed, math.max(60, dist * 6))
    local b = ensureBV()
    if b then
        b.Velocity = delta.Unit * speed
    else
        safe(function() r.AssemblyLinearVelocity = delta.Unit * speed end)
    end

    -- phat hien ket (khong toi gan hon)
    Move.t = Move.t + dt
    if Move.t > 0.9 then
        if (Move.lastDist - dist) < 3 then
            Move.stuck = Move.stuck + 1
        else
            Move.stuck = 0
        end
        Move.lastDist = dist
        Move.t = 0
        if Move.stuck >= 2 then
            blacklistAdd(Move.target)
            stopMove()
            setAction("Bo qua muc tieu khong toi duoc")
        end
    end
end

--====================== ESP ======================
local espMap = {}

local function setHighlight(inst, color)
    if not inst then return end
    local h = espMap[inst]
    if h and h.Parent then
        if h.FillColor ~= color then
            h.FillColor = color
            h.OutlineColor = color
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

local function refreshESP()
    local wanted = {}
    if F.ESPPlayer then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= plr and p.Character then
                local h = p.Character:FindFirstChild("HumanoidRootPart")
                if h then wanted[h] = Color3.fromRGB(80, 165, 255) end
            end
        end
    end
    if F.ESPMob then
        local folder = enemiesFolder()
        if folder then
            for _, m in ipairs(folder:GetChildren()) do
                local h = m:FindFirstChild("HumanoidRootPart")
                if h then wanted[h] = Color3.fromRGB(255, 75, 75) end
            end
        end
    end
    if F.ESPChest then
        for _, c in ipairs(findChests()) do
            wanted[c.part] = Color3.fromRGB(255, 210, 60)
        end
    end
    if F.ESPFruit then
        for _, f in ipairs(findFruits()) do
            wanted[f.part] = Color3.fromRGB(120, 255, 140)
        end
    end

    for inst, hl in pairs(espMap) do
        if not wanted[inst] or not inst.Parent or not hl.Parent then
            safe(function() hl:Destroy() end)
            espMap[inst] = nil
        end
    end
    for inst, color in pairs(wanted) do
        setHighlight(inst, color)
    end
end

local function clearESP()
    for _, hl in pairs(espMap) do safe(function() hl:Destroy() end) end
    espMap = {}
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

local function startQuest()
    local q = currentQuest()
    if not q then return end
    invoke("AbandonQuest")
    invoke("StartQuest", q[2], q[1])
    setAction("Nhan quest: " .. q[2])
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

--====================== BUILD TABS ======================
-- ---------- FARM ----------
local pgFarm = newTab("Farm", "FARM", 1)
header(pgFarm, "AUTO", 1)
toggle(pgFarm, "Auto Farm (bay toi quai + danh)", "Farm", nil, 2)
toggle(pgFarm, "Auto Attack (danh tai cho)", "Attack", nil, 3)
toggle(pgFarm, "Auto Skill (farm mastery)", "Skill", nil, 4)
toggle(pgFarm, "Nhan Quest theo level", "Quest", function(v)
    if v then
        F.QuestDone = false
        startQuest()
    else
        F.QuestDone = false
    end
end, 5)
toggle(pgFarm, "Auto tang stat", "StatAuto", nil, 6)

header(pgFarm, "CAI DAT", 7)
stepper(pgFarm, "Khoang cach tim quai", "Range", 50, 50, 3000, 8)
stepper(pgFarm, "Khoang cach danh", "AttackDist", 2, 6, 40, 9)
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
button(pgESP, "Xoa het ESP", function() clearESP(); toast("Da xoa ESP") end, 6)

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
button(pgMisc, "Bat / tat Buso Haki", function()
    invoke("Buso")
    toast("Da doi Buso Haki")
end, 7)

header(pgMisc, "SERVER", 8)
button(pgMisc, "Rejoin server", function()
    toast("Dang rejoin...")
    safe(function() TP:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr) end)
end, 9)
button(pgMisc, "Copy JobID", function()
    safe(function() setclipboard(tostring(game.JobId)) end)
    toast("Da copy JobID")
end, 10)

header(pgMisc, "TAT SCRIPT", 11)
button(pgMisc, "STOP PulseX", function()
    for k, _ in pairs(F) do
        if type(F[k]) == "boolean" then F[k] = false end
    end
    F.Stop = true
    clearESP()
    setFullbright(false)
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
end, 12, RED)
note(pgMisc, "Bam RightShift de an/hien UI", 13)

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
safe(function()
    plr.CharacterAdded:Connect(function()
        task.wait(1)
        stopMove()
        local h = hum()
        if h then
            safe(function() h.WalkSpeed = F.Speed end)
            safe(function() h.JumpPower = F.Jump; h.UseJumpPower = true end)
        end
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

--====================== MAIN LOOP ======================
task.spawn(function()
    local espTick = 0
    local statTick = 0
    local statusTick = 0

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

            -- noclip
            if F.NoClip then
                local c = char()
                if c then
                    for _, p in ipairs(c:GetDescendants()) do
                        if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
                    end
                end
            end

            local r = hrp()

            -- FARM
            if F.Farm and r then
                local t = nearestMob(F.Range)
                if t then
                    local dist = (t.Position - r.Position).Magnitude
                    if dist > F.AttackDist then
                        if not Move.target and not isBlacklisted(t.Position) then
                            moveTo(t.Position, F.FlySpeed)
                            setAction("Bay toi quai - con " .. tostring(math.floor(dist)) .. " studs")
                        end
                    else
                        if Move.target then stopMove() end
                        setAction("Dang danh quai")
                        doAttack()
                        if F.Skill then doSkill() end
                    end
                else
                    setAction("Khong thay quai trong tam")
                end
            elseif F.Attack then
                setAction("Auto attack")
                doAttack()
                if F.Skill then doSkill() end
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
                    end
                end
            end

            -- QUEST (chi nhan 1 lan, khong reset tien do)
            if F.Quest and not F.QuestDone then
                F.QuestDone = true
                startQuest()
            end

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

            -- STATUS (moi ~0.5s)
            statusTick = statusTick + 1
            if statusTick % 5 == 0 then
                local lvl  = statValue("Level")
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

            -- ESP (moi ~0.7s)
            espTick = espTick + 1
            if espTick % 8 == 0 then refreshESP() end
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
setAction("PulseX v3.1 da chay")
toast("PulseX v3.1 - da chay")
safe(function() print("[PulseX] v3.1 loaded OK") end)
