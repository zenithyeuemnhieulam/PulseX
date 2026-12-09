--[[
=====================================================================
    PulseX  v2.0   |   Blox Fruits
    Custom UI - no Rayfield / no Drawing / no loadstring
    Executor: Delta / Fluxus / Arceus X / CodeX / Hydrogen / PC
    Toggle UI : RightShift      (doi trong tab Settings)
    Tat script: Settings -> Stop PulseX
=====================================================================
]]

-- PulseX v2.0 | 10/12/2026

--==================== ANTI DOUBLE LOAD ====================
if getgenv and getgenv().PulseX_Loaded then
    pcall(function()
        if getgenv().PulseX_Close then getgenv().PulseX_Close() end
    end)
end
if getgenv then getgenv().PulseX_Loaded = true end

--==================== SERVICES ====================
local Players      = game:GetService("Players")
local Replicated   = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInput    = game:GetService("UserInputService")
local HttpService  = game:GetService("HttpService")
local TeleportSvc  = game:GetService("TeleportService")
local Lighting     = game:GetService("Lighting")
local StarterGui   = game:GetService("StarterGui")
local VirtualUser  = game:GetService("VirtualUser")
local Stats        = game:GetService("Stats")
local CoreGui      = game:GetService("CoreGui")

local plr    = Players.LocalPlayer
local camera = workspace.CurrentCamera

local PX = {}          -- shared bridge between core and UI

--==================== FLAGS / SETTINGS ====================
local Flags = {
    FarmLevel    = false,
    AutoQuest    = true,
    AutoAttack   = true,
    AutoChest    = false,
    AutoFruit    = false,
    AutoSeaBeast = false,
    AutoDodge    = false,
    AutoKill     = false,
    AutoSkill    = false,
    AutoStats    = false,
    NoClip       = false,
    PlayerESP    = false,
    FruitESP     = false,
    MobESP       = false,
    ChestESP     = false,
    AntiAFK      = true,
    Fullbright   = false,
    AutoRejoin   = false,
    FPSBoost     = false,
}

local Settings = {
    MobName     = "Nearest",
    AttackRange = 12,
    ChestDelay  = 0.35,
    DodgeHP     = 35,
    WalkSpeed   = 20,
    JumpPower   = 50,
    StatName    = "Melee",
    ToggleKey   = Enum.KeyCode.RightShift,
}

local ESP_OBJECTS = {}

--==================== UTILS ====================
local function new(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    if parent then obj.Parent = parent end
    return obj
end

local function getChar()
    return plr.Character or plr.CharacterAdded:Wait()
end

local function getHRP()
    local c = plr.Character
    if not c then return nil end
    return c:FindFirstChild("HumanoidRootPart")
end

local function getHum()
    local c = plr.Character
    if not c then return nil end
    return c:FindFirstChildOfClass("Humanoid")
end

local function notify(text)
    if PX.toast then
        pcall(PX.toast, tostring(text))
    else
        pcall(function()
            StarterGui:SetCore("SendNotification", {
                Title = "PulseX", Text = tostring(text), Duration = 3,
            })
        end)
    end
end

local function dist(a, b)
    if not a or not b then return math.huge end
    return (a - b).Magnitude
end

local function fireProximity(prompt)
    if not prompt then return end
    local ok = pcall(function()
        if fireproximityprompt then
            fireproximityprompt(prompt)
        else
            error("no fireproximityprompt")
        end
    end)
    if not ok then
        pcall(function()
            prompt:InputHoldBegin()
            task.wait(0.15)
            prompt:InputHoldEnd()
        end)
    end
end

local function tpTo(pos)
    local hrp = getHRP()
    if hrp and pos then
        pcall(function()
            hrp.CFrame = CFrame.new(pos + Vector3.new(0, 5, 0))
        end)
    end
end

local function attack()
    local char = plr.Character
    if not char then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton1(Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2))
    end)
end

local function getRemotes()
    return Replicated:FindFirstChild("Remotes")
end

local function commF(...)
    local r = getRemotes()
    if not r then return nil end
    local ev = r:FindFirstChild("CommF_")
    if not ev then return nil end
    local ok, res = pcall(function(...) return ev:InvokeServer(...) end, ...)
    if ok then return res end
    return nil
end

--==================== WORLD SCAN ====================
local function getEnemiesFolder()
    for _, v in ipairs(workspace:GetChildren()) do
        if v.Name == "Enemies" then return v end
    end
    return nil
end

local function getMobs()
    local list = {}
    local folder = getEnemiesFolder()
    if not folder then return list end
    for _, mob in ipairs(folder:GetChildren()) do
        local hum = mob:FindFirstChildOfClass("Humanoid")
        local hrp = mob:FindFirstChild("HumanoidRootPart")
        if hum and hrp and hum.Health > 0 then
            list[#list + 1] = { model = mob, hum = hum, hrp = hrp, name = mob.Name, pos = hrp.Position }
        end
    end
    return list
end

local function nearestMob(range, nameFilter)
    local hrp = getHRP()
    if not hrp then return nil end
    local best, bestD = nil, range or math.huge
    for _, m in ipairs(getMobs()) do
        local okName = (not nameFilter) or nameFilter == "" or nameFilter == "Nearest"
            or m.name:lower():find(nameFilter:lower(), 1, true)
        if okName then
            local d = dist(hrp.Position, m.pos)
            if d < bestD then best, bestD = m, d end
        end
    end
    return best
end

local FRUIT_NAMES = {
    "Rocket","Spin","Chop","Spring","Bomb","Smoke","Spike","Flame","Falcon","Ice",
    "Sand","Dark","Diamond","Light","Rubber","Barrier","Ghost","Magma","Quake","Buddha",
    "Love","Spider","Sound","Phoenix","Rumble","Pain","Blizzard","Gravity","Mammoth","T-Rex",
    "Dough","Shadow","Venom","Control","Spirit","Dragon","Leopard","Kitsune","Yeti","Gas",
    "Portal","Revive","Creation","Eagle","Lightning","Dough","Soul","Saw","Candy","Dough",
}

local function isFruit(name)
    for _, f in ipairs(FRUIT_NAMES) do
        if name == f or name:find(f, 1, true) then return true end
    end
    return false
end

local _cache = { fruit = { t = 0, list = {} }, chest = { t = 0, list = {} } }

local function findFruits()
    if os.clock() - _cache.fruit.t < 1 then return _cache.fruit.list end
    local out = {}
    local function scan(container, depth)
        for _, obj in ipairs(container:GetChildren()) do
            local ok, isMO = pcall(function() return obj:IsA("Model") or obj:IsA("Tool") end)
            if ok and isMO and isFruit(obj.Name) and not obj:IsA("Player") then
                local part = obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart")
                if part then out[#out + 1] = { model = obj, part = part, pos = part.Position } end
            end
            if depth < 2 then
                local n = obj.Name:lower()
                if obj:IsA("Folder") or (n:find("fruit") or n:find("drop")) then
                    if n:find("fruit") or n:find("drop") or obj:IsA("Folder") then
                        pcall(scan, obj, depth + 1)
                    end
                end
            end
        end
    end
    pcall(scan, workspace, 0)
    _cache.fruit.t = os.clock()
    _cache.fruit.list = out
    return out
end

local function findChests()
    if os.clock() - _cache.chest.t < 1 then return _cache.chest.list end
    local out = {}
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj.Name:lower():find("chest", 1, true) then
            local prompt = obj:FindFirstChildOfClass("ProximityPrompt")
            local part = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart")
            if prompt and part then
                out[#out + 1] = { obj = obj, prompt = prompt, pos = part.Position }
            end
        end
    end
    _cache.chest.t = os.clock()
    _cache.chest.list = out
    return out
end

--==================== PLAYER DATA ====================
local function getStat(name)
    local v
    pcall(function() v = plr.Data[name].Value end)
    if v ~= nil then return v end
    pcall(function()
        local g = plr.PlayerGui.Main.Info[name]
        if g then v = g.Text end
    end)
    return v
end

local function getPoints()
    local v = getStat("Points")
    if type(v) == "string" then v = tonumber(v:gsub("%D", "")) end
    return v
end

--==================== QUEST DATA ====================
local QUEST_MAP = {
    Bandit = { q = "Bandit", l = 1 },
    ["Young Bandit"] = { q = "Bandit", l = 1 },
    Monkey = { q = "Monkey", l = 1 },
    Pirate = { q = "Pirate", l = 15 },
    Brute = { q = "Brute", l = 25 },
    ["Desert Bandit"] = { q = "Desert Bandit", l = 45 },
    ["Desert Officer"] = { q = "Desert Officer", l = 60 },
    ["Snow Bandit"] = { q = "Snow Bandit", l = 80 },
    Snowman = { q = "Snowman", l = 100 },
    ["Sky Bandit"] = { q = "Sky Bandit", l = 150 },
    Prisoner = { q = "Prisoner", l = 190 },
    ["Dangerous Prisoner"] = { q = "Dangerous Prisoner", l = 210 },
    Gladiator = { q = "Gladiator", l = 265 },
    ["Military Soldier"] = { q = "Military Soldier", l = 300 },
    ["Military Spy"] = { q = "Military Spy", l = 320 },
    Fishman = { q = "Fishman", l = 380 },
    ["Fishman Captain"] = { q = "Fishman Captain", l = 400 },
    Raider = { q = "Raider", l = 450 },
    Mercenary = { q = "Mercenary", l = 500 },
    ["Advanced Raider"] = { q = "Raider", l = 550 },
    Trainee = { q = "Trainee", l = 600 },
    Zombie = { q = "Zombie", l = 650 },
    ["Reborn Skeleton"] = { q = "Reborn Skeleton", l = 750 },
    ["Living Zombie"] = { q = "Living Zombie", l = 850 },
    ["Demonic Soul"] = { q = "Demonic Soul", l = 950 },
    ["Pirate Millionaire"] = { q = "Pirate Millionaire", l = 1200 },
    ["Pistol Billionaire"] = { q = "Pistol Billionaire", l = 1300 },
    ["Dragon Crew Warrior"] = { q = "Dragon Crew Warrior", l = 1450 },
    ["Dragon Crew Archer"] = { q = "Dragon Crew Archer", l = 1500 },
    ["Hydra Enforcer"] = { q = "Hydra Enforcer", l = 1575 },
    ["Insane Soldier"] = { q = "Insane Soldier", l = 1650 },
    ["Reborn Pirate"] = { q = "Reborn Pirate", l = 1725 },
    Citizen = { q = "Citizen", l = 1800 },
    Marine = { q = "Marine", l = 1900 },
    ["Water Fighter"] = { q = "Water Fighter", l = 2000 },
    ["Sea Sentry"] = { q = "Sea Sentry", l = 2100 },
    ["Forest Pirate"] = { q = "Forest Pirate", l = 2200 },
    ["Mythological Pirate"] = { q = "Mythological Pirate", l = 2300 },
    ["Jungle Pirate"] = { q = "Jungle Pirate", l = 2350 },
    ["Musketeer Pirate"] = { q = "Musketeer Pirate", l = 2400 },
    ["Reborn Skeleton King"] = { q = "Reborn Skeleton", l = 2500 },
    ["Cursed Skeleton"] = { q = "Cursed Skeleton", l = 2550 },
    ["Cursed Captain"] = { q = "Cursed Captain", l = 2600 },
    Ghost = { q = "Ghost", l = 2700 },
    Revenant = { q = "Revenant", l = 2750 },
    ["Snow Trooper"] = { q = "Snow Trooper", l = 2800 },
    Terrorshark = { q = "Terrorshark", l = 2900 },
}

local function ensureQuest(mobName)
    local info = QUEST_MAP[mobName]
    if not info then return false end
    local active = commF("getActiveQuests")
    if type(active) == "table" and #active > 0 then
        local q = active[1]
        if q and q.QuestTitle == info.q then return true end
        commF("AbandonQuest")
        task.wait(0.4)
    end
    commF("StartQuest", info.q, info.l)
    task.wait(0.6)
    return true
end

--==================== ESP ====================
local function addHighlight(inst, fill)
    if typeof(inst) == "Instance" and not ESP_OBJECTS[inst] then
        local h = Instance.new("Highlight")
        h.FillColor = fill
        h.OutlineColor = fill
        h.FillTransparency = 0.55
        h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        h.Adornee = inst
        if CoreGui then h.Parent = CoreGui end
        if not h.Parent then pcall(function() h.Parent = plr.PlayerGui end) end
        ESP_OBJECTS[inst] = h
    end
end

local function clearESP()
    for inst, h in pairs(ESP_OBJECTS) do
        pcall(function() h:Destroy() end)
        ESP_OBJECTS[inst] = nil
    end
end

PX.clearESP = clearESP

task.spawn(function()
    while true do
        task.wait(0.7)
        pcall(function()
            if Flags.PlayerESP then
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= plr and p.Character then addHighlight(p.Character, Color3.fromRGB(255, 70, 70)) end
                end
            end
            if Flags.MobESP then
                local f = getEnemiesFolder()
                if f then
                    for _, m in ipairs(f:GetChildren()) do
                        if m:FindFirstChildOfClass("Humanoid") then addHighlight(m, Color3.fromRGB(110, 130, 255)) end
                    end
                end
            end
            if Flags.FruitESP then
                for _, fr in ipairs(findFruits()) do addHighlight(fr.model, Color3.fromRGB(255, 200, 0)) end
            end
            if Flags.ChestESP then
                for _, c in ipairs(findChests()) do addHighlight(c.obj, Color3.fromRGB(0, 255, 150)) end
            end
            if not (Flags.PlayerESP or Flags.MobESP or Flags.FruitESP or Flags.ChestESP) then
                if next(ESP_OBJECTS) then clearESP() end
            end
        end)
    end
end)

--==================== FEATURE LOOPS ====================
task.spawn(function()
    while true do
        task.wait(0.1)
        pcall(function()
            if Flags.FarmLevel or Flags.AutoKill or Flags.AutoSkill then
                local hrp, hum = getHRP(), getHum()
                if hrp and hum and hum.Health > 0 then
                    local filter = nil
                    if Flags.FarmLevel and Settings.MobName ~= "Nearest" then filter = Settings.MobName end
                    local mob = nearestMob(Flags.FarmLevel and 4000 or 60, filter)
                    if mob then
                        if Flags.FarmLevel then
                            tpTo(mob.pos)
                        elseif dist(hrp.Position, mob.pos) > 8 then
                            tpTo(mob.pos)
                        end
                        if Flags.AutoAttack or Flags.AutoKill or Flags.AutoSkill then attack() end
                    elseif Flags.FarmLevel and Flags.AutoQuest and Settings.MobName ~= "Nearest" then
                        ensureQuest(Settings.MobName)
                    end
                end
            end
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(Settings.ChestDelay)
        pcall(function()
            if Flags.AutoChest then
                local hrp = getHRP()
                if hrp then
                    local best, bestD = nil, math.huge
                    for _, c in ipairs(findChests()) do
                        if c.obj.Parent then
                            local d = dist(hrp.Position, c.pos)
                            if d < bestD then best, bestD = c, d end
                        end
                    end
                    if best then
                        tpTo(best.pos)
                        task.wait(0.12)
                        fireProximity(best.prompt)
                    end
                end
            end
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.8)
        pcall(function()
            if Flags.AutoFruit then
                local hrp = getHRP()
                if hrp then
                    local best, bestD = nil, math.huge
                    for _, f in ipairs(findFruits()) do
                        if f.model.Parent then
                            local d = dist(hrp.Position, f.pos)
                            if d < bestD then best, bestD = f, d end
                        end
                    end
                    if best then
                        tpTo(best.pos)
                        task.wait(0.2)
                        fireProximity(best.model:FindFirstChildOfClass("ProximityPrompt"))
                    end
                end
            end
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.25)
        pcall(function()
            local hum, hrp = getHum(), getHRP()
            if not (hum and hrp) then return end
            if Flags.AutoDodge and (hum.Health / math.max(hum.MaxHealth, 1) * 100) <= Settings.DodgeHP then
                local back = hrp.CFrame
                hrp.CFrame = CFrame.new(hrp.Position + Vector3.new(0, 250, 0))
                task.wait(1)
                local h2 = getHRP()
                if h2 then h2.CFrame = back end
            end
            if Flags.AutoSeaBeast then
                local folder = getEnemiesFolder()
                if folder then
                    for _, m in ipairs(folder:GetChildren()) do
                        local n = m.Name:lower()
                        local mh = m:FindFirstChildOfClass("Humanoid")
                        local mp = m:FindFirstChild("HumanoidRootPart")
                        if mh and mp and mh.Health > 0
                            and (n:find("sea") or n:find("shark") or n:find("terror") or n:find("fishron") or n:find("leviathan") or n:find("beast")) then
                            tpTo(mp.Position)
                            attack()
                            break
                        end
                    end
                end
            end
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(30)
        pcall(function()
            if Flags.AntiAFK then
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end
        end)
    end
end)

task.spawn(function()
    local t = 0
    while true do
        task.wait(1)
        pcall(function()
            if Flags.AutoRejoin then
                if plr.Character then t = 0 else t = t + 1 end
                if t >= 8 then
                    t = 0
                    TeleportSvc:Teleport(game.PlaceId, plr)
                end
            else
                t = 0
            end
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.5)
        pcall(function()
            local hum = getHum()
            if hum then
                if hum.WalkSpeed ~= Settings.WalkSpeed then hum.WalkSpeed = Settings.WalkSpeed end
                if hum.JumpPower ~= Settings.JumpPower then hum.JumpPower = Settings.JumpPower end
            end
            if Flags.NoClip then
                local c = plr.Character
                if c then
                    for _, v in ipairs(c:GetDescendants()) do
                        if v:IsA("BasePart") and v.CanCollide then v.CanCollide = false end
                    end
                end
            end
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.4)
        pcall(function()
            if Flags.AutoStats then
                local pts = getPoints()
                if pts and pts > 0 then
                    commF("AddPoint", Settings.StatName, 1)
                end
            end
        end)
    end
end)

task.spawn(function()
    local restored = false
    while true do
        task.wait(1)
        pcall(function()
            if Flags.Fullbright then
                restored = false
                Lighting.Brightness = 2
                Lighting.ClockTime = 12
                Lighting.GlobalShadows = false
                Lighting.FogEnd = 1e6
                for _, v in ipairs(Lighting:GetChildren()) do
                    if v:IsA("Atmosphere") then v.Density = 0 end
                end
            elseif not restored then
                restored = true
                Lighting.GlobalShadows = true
            end
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(10)
        pcall(function()
            if Flags.FPSBoost then
                for _, v in ipairs(workspace:GetDescendants()) do
                    if v:IsA("ParticleEmitter") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
                        v.Enabled = false
                    end
                end
                Lighting.GlobalShadows = false
            end
        end)
    end
end)

--==================== UI THEME ====================
local ACCENT  = Color3.fromRGB(150, 90, 255)
local ACCENT2 = Color3.fromRGB(0, 220, 210)
local BG      = Color3.fromRGB(15, 15, 21)
local BG2     = Color3.fromRGB(23, 23, 32)
local BG3     = Color3.fromRGB(33, 33, 45)
local TXT     = Color3.fromRGB(235, 235, 245)
local SUB     = Color3.fromRGB(145, 145, 165)
local RED     = Color3.fromRGB(235, 70, 80)

--==================== ROOT ====================
if getgenv and getgenv().PulseX_Gui then
    pcall(function() getgenv().PulseX_Gui:Destroy() end)
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PulseX"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() ScreenGui.Parent = CoreGui end)
if not ScreenGui.Parent then ScreenGui.Parent = plr:WaitForChild("PlayerGui") end
if getgenv then getgenv().PulseX_Gui = ScreenGui end

local Main = new("Frame", {
    Name = "Main",
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
    Position = UDim2.new(0, 70, 0, 70),
    Size = UDim2.new(0, 520, 0, 340),
    ClipsDescendants = true,
}, ScreenGui)
new("UICorner", { CornerRadius = UDim.new(0, 10) }, Main)
new("UIStroke", { Color = ACCENT, Thickness = 1.5, Transparency = 0.35 }, Main)

local Scale = new("UIScale", { Scale = 1 }, Main)
local function fitScreen()
    local vp = (camera and camera.ViewportSize) or Vector2.new(1280, 720)
    local s = math.clamp(math.min(vp.X / 580, vp.Y / 420), 0.62, 1)
    Scale.Scale = s
    Main.Position = UDim2.new(0, 40, 0, 40)
end
fitScreen()

--==================== TOAST ====================
local ToastHolder = new("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -260, 0, 12),
    Size = UDim2.new(0, 250, 0, 300),
}, ScreenGui)
new("UIListLayout", { Parent = ToastHolder, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Top }, ToastHolder)

PX.toast = function(text)
    local card = new("Frame", {
        BackgroundColor3 = BG2,
        Size = UDim2.new(1, 0, 0, 34),
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
    }, ToastHolder)
    new("UICorner", { CornerRadius = UDim.new(0, 8) }, card)
    local stroke = new("UIStroke", { Color = ACCENT2, Thickness = 1, Transparency = 1 }, card)
    local bar = new("Frame", {
        BackgroundColor3 = ACCENT2,
        Size = UDim2.new(0, 3, 1, -10),
        Position = UDim2.new(0, 6, 0, 5),
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
    }, card)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, bar)
    local lbl = new("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 16, 0, 0),
        Size = UDim2.new(1, -22, 1, 0),
        Font = Enum.Font.GothamMedium,
        Text = "PulseX  |  " .. tostring(text),
        TextColor3 = TXT,
        TextSize = 12,
        TextTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
    }, card)

    local ti = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(card, ti, { BackgroundTransparency = 0.05 }):Play()
    TweenService:Create(stroke, ti, { Transparency = 0.4 }):Play()
    TweenService:Create(bar, ti, { BackgroundTransparency = 0 }):Play()
    TweenService:Create(lbl, ti, { TextTransparency = 0 }):Play()

    task.delay(2.6, function()
        local to = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        TweenService:Create(card, to, { BackgroundTransparency = 1 }):Play()
        TweenService:Create(stroke, to, { Transparency = 1 }):Play()
        TweenService:Create(bar, to, { BackgroundTransparency = 1 }):Play()
        TweenService:Create(lbl, to, { TextTransparency = 1 }):Play()
        task.wait(0.32)
        pcall(function() card:Destroy() end)
    end)
end

--==================== TITLE BAR ====================
local TopBar = new("Frame", {
    BackgroundColor3 = BG2,
    Size = UDim2.new(1, 0, 0, 36),
    BorderSizePixel = 0,
}, Main)
new("UICorner", { CornerRadius = UDim.new(0, 10) }, TopBar)

local TopGrad = new("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, ACCENT),
        ColorSequenceKeypoint.new(1, ACCENT2),
    }),
    Rotation = 0,
}, TopBar)
TopGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.65),
    NumberSequenceKeypoint.new(1, 0.92),
})

local LogoDot = new("Frame", {
    BackgroundColor3 = ACCENT2,
    Position = UDim2.new(0, 12, 0, 13),
    Size = UDim2.new(0, 10, 0, 10),
    BorderSizePixel = 0,
}, TopBar)
new("UICorner", { CornerRadius = UDim.new(1, 0) }, LogoDot)

new("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 28, 0, 0),
    Size = UDim2.new(0, 300, 1, 0),
    Font = Enum.Font.GothamBlack,
    Text = "PulseX",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left,
}, TopBar)

local verLbl = new("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 86, 0, 2),
    Size = UDim2.new(0, 90, 1, 0),
    Font = Enum.Font.GothamMedium,
    Text = "v2.0",
    TextColor3 = Color3.fromRGB(210, 200, 255),
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
}, TopBar)

local function topBtn(txt, x, col, cb)
    local b = new("TextButton", {
        BackgroundColor3 = col,
        Position = UDim2.new(1, x, 0, 8),
        Size = UDim2.new(0, 22, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = txt,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 12,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        BackgroundTransparency = 0.25,
    }, TopBar)
    new("UICorner", { CornerRadius = UDim.new(0, 5) }, b)
    b.MouseButton1Click:Connect(cb)
    return b
end

local ReopenBtn
local function setWindowVisible(v)
    Main.Visible = v
    if ReopenBtn then ReopenBtn.Visible = not v end
end

topBtn("—", -56, Color3.fromRGB(70, 70, 92), function() setWindowVisible(false) end)
topBtn("X", -30, RED, function() setWindowVisible(false) end)

ReopenBtn = new("TextButton", {
    BackgroundColor3 = ACCENT,
    Position = UDim2.new(0, 30, 0, 120),
    Size = UDim2.new(0, 46, 0, 30),
    Font = Enum.Font.GothamBlack,
    Text = "PX",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13,
    BorderSizePixel = 0,
    Visible = false,
    AutoButtonColor = false,
}, ScreenGui)
new("UICorner", { CornerRadius = UDim.new(0, 8) }, ReopenBtn)
new("UIStroke", { Color = ACCENT2, Thickness = 1, Transparency = 0.4 }, ReopenBtn)
ReopenBtn.MouseButton1Click:Connect(function() setWindowVisible(true) end)

--==================== LAYOUT ====================
local TabBar = new("Frame", {
    BackgroundColor3 = BG2,
    Position = UDim2.new(0, 0, 0, 36),
    Size = UDim2.new(0, 124, 1, -36),
    BorderSizePixel = 0,
}, Main)

local TabList = new("ScrollingFrame", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 1, 0),
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ScrollBarThickness = 2,
    BorderSizePixel = 0,
}, TabBar)
new("UIListLayout", { Parent = TabList, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, TabList)
new("UIPadding", { Parent = TabList, PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }, TabList)
pcall(function() TabList.AutomaticCanvasSize = Enum.AutomaticSize.Y end)

local Content = new("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 124, 0, 36),
    Size = UDim2.new(1, -124, 1, -36),
}, Main)

local Pages = {}
local CurrentTab = nil

local function makeTab(name, order, color)
    color = color or ACCENT
    local btn = new("TextButton", {
        BackgroundColor3 = BG3,
        Size = UDim2.new(1, -4, 0, 27),
        Font = Enum.Font.GothamSemibold,
        Text = "  " .. name,
        TextColor3 = SUB,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        BorderSizePixel = 0,
        LayoutOrder = order,
        AutoButtonColor = false,
    }, TabList)
    new("UICorner", { CornerRadius = UDim.new(0, 6) }, btn)
    local dot = new("Frame", {
        BackgroundColor3 = color,
        Position = UDim2.new(1, -12, 0, 10),
        Size = UDim2.new(0, 6, 0, 6),
        BorderSizePixel = 0,
    }, btn)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)

    local page = new("ScrollingFrame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 3,
        BorderSizePixel = 0,
        Visible = false,
        ScrollBarImageColor3 = color,
    }, Content)
    new("UIListLayout", { Parent = page, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, page)
    new("UIPadding", { Parent = page, PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 12) }, page)
    pcall(function() page.AutomaticCanvasSize = Enum.AutomaticSize.Y end)

    Pages[name] = { btn = btn, page = page, color = color, order = 0 }

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do
            p.page.Visible = false
            p.btn.BackgroundColor3 = BG3
            p.btn.TextColor3 = SUB
        end
        page.Visible = true
        btn.BackgroundColor3 = color
        btn.TextColor3 = Color3.new(1, 1, 1)
        CurrentTab = name
    end)

    return page
end

local elemCount = {}
local function nextOrder(page)
    elemCount[page] = (elemCount[page] or 0) + 1
    return elemCount[page]
end

local function tabColor(page)
    for _, p in pairs(Pages) do
        if p.page == page then return p.color end
    end
    return ACCENT
end

--==================== ELEMENTS ====================
local function addSection(page, text)
    local holder = new("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -4, 0, 22),
        LayoutOrder = nextOrder(page),
    }, page)
    local col = tabColor(page)
    new("Frame", {
        BackgroundColor3 = col,
        Size = UDim2.new(0, 3, 0, 14),
        Position = UDim2.new(0, 2, 0, 4),
        BorderSizePixel = 0,
    }, holder)
    new("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 0),
        Size = UDim2.new(1, -12, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = text,
        TextColor3 = col,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, holder)
    return holder
end

local function addLabel(page, text, color)
    return new("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -4, 0, 18),
        Font = Enum.Font.Gotham,
        Text = text,
        TextColor3 = color or SUB,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
        LayoutOrder = nextOrder(page),
    }, page)
end

local function addToggle(page, text, key, callback)
    local col = tabColor(page)
    local row = new("Frame", {
        BackgroundColor3 = BG3,
        Size = UDim2.new(1, -4, 0, 30),
        BorderSizePixel = 0,
        LayoutOrder = nextOrder(page),
    }, page)
    new("UICorner", { CornerRadius = UDim.new(0, 6) }, row)

    new("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -70, 1, 0),
        Font = Enum.Font.Gotham,
        Text = text,
        TextColor3 = TXT,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)

    local track = new("Frame", {
        BackgroundColor3 = Color3.fromRGB(18, 18, 26),
        Position = UDim2.new(1, -52, 0, 7),
        Size = UDim2.new(0, 42, 0, 16),
        BorderSizePixel = 0,
    }, row)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, track)

    local knob = new("Frame", {
        BackgroundColor3 = Color3.fromRGB(110, 110, 130),
        Position = UDim2.new(0, 2, 0, 2),
        Size = UDim2.new(0, 12, 0, 12),
        BorderSizePixel = 0,
    }, track)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)

    local ti = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local function render()
        local on = Flags[key]
        TweenService:Create(knob, ti, {
            Position = on and UDim2.new(0, 28, 0, 2) or UDim2.new(0, 2, 0, 2),
            BackgroundColor3 = on and col or Color3.fromRGB(110, 110, 130),
        }):Play()
        TweenService:Create(track, ti, {
            BackgroundColor3 = on and col:Lerp(Color3.new(0, 0, 0), 0.62) or Color3.fromRGB(18, 18, 26),
        }):Play()
        track.UIStroke.Transparency = on and 0.2 or 1
    end

    new("UIStroke", { Color = col, Thickness = 1, Transparency = 1 }, track)

    local hit = new("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Text = "",
    }, row)
    hit.MouseButton1Click:Connect(function()
        Flags[key] = not Flags[key]
        render()
        if callback then pcall(callback, Flags[key]) end
    end)

    render()
    return row
end

local function addButton(page, text, callback, color)
    local btn = new("TextButton", {
        BackgroundColor3 = color or tabColor(page),
        BackgroundTransparency = 0.72,
        Size = UDim2.new(1, -4, 0, 30),
        Font = Enum.Font.GothamSemibold,
        Text = text,
        TextColor3 = TXT,
        TextSize = 12,
        BorderSizePixel = 0,
        AutoButtonColor = true,
        LayoutOrder = nextOrder(page),
    }, page)
    new("UICorner", { CornerRadius = UDim.new(0, 6) }, btn)
    new("UIStroke", { Color = color or tabColor(page), Thickness = 1, Transparency = 0.45 }, btn)
    btn.MouseButton1Click:Connect(function()
        local ok, err = pcall(callback)
        if not ok then notify("Loi: " .. tostring(err)) end
    end)
    return btn
end

local function addSlider(page, text, min, max, default, callback)
    local col = tabColor(page)
    local row = new("Frame", {
        BackgroundColor3 = BG3,
        Size = UDim2.new(1, -4, 0, 44),
        BorderSizePixel = 0,
        LayoutOrder = nextOrder(page),
    }, page)
    new("UICorner", { CornerRadius = UDim.new(0, 6) }, row)

    local lbl = new("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 3),
        Size = UDim2.new(1, -20, 0, 16),
        Font = Enum.Font.Gotham,
        Text = text .. ": " .. tostring(default),
        TextColor3 = TXT,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)

    local bar = new("Frame", {
        BackgroundColor3 = Color3.fromRGB(18, 18, 26),
        Position = UDim2.new(0, 10, 0, 26),
        Size = UDim2.new(1, -20, 0, 8),
        BorderSizePixel = 0,
    }, row)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, bar)
    local fill = new("Frame", {
        BackgroundColor3 = col,
        Size = UDim2.new((default - min) / math.max(max - min, 1), 0, 1, 0),
        BorderSizePixel = 0,
    }, bar)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, fill)

    local dragging = false
    local function set(fromX)
        local rel = math.clamp((fromX - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        local val = math.floor(min + (max - min) * rel + 0.5)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        lbl.Text = text .. ": " .. tostring(val)
        if callback then pcall(callback, val) end
    end

    local hit = new("TextButton", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Text = "" }, bar)
    hit.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            set(i.Position.X)
        end
    end)
    UserInput.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            set(i.Position.X)
        end
    end)
    UserInput.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    return row
end

local function addBox(page, placeholder, default, callback)
    local tb = new("TextBox", {
        BackgroundColor3 = BG3,
        Size = UDim2.new(1, -4, 0, 30),
        Font = Enum.Font.Gotham,
        PlaceholderText = placeholder,
        Text = default or "",
        TextColor3 = TXT,
        PlaceholderColor3 = Color3.fromRGB(120, 120, 140),
        TextSize = 12,
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        LayoutOrder = nextOrder(page),
    }, page)
    new("UICorner", { CornerRadius = UDim.new(0, 6) }, tb)
    new("UIPadding", { Parent = tb, PaddingLeft = UDim.new(0, 8) }, tb)
    new("UIStroke", { Color = tabColor(page), Thickness = 1, Transparency = 0.6 }, tb)
    tb.FocusLost:Connect(function()
        if callback then pcall(callback, tb.Text) end
    end)
    return tb
end

local function addDropdown(page, title, options, default, callback)
    local col = tabColor(page)
    local row = new("Frame", {
        BackgroundColor3 = BG3,
        Size = UDim2.new(1, -4, 0, 30),
        BorderSizePixel = 0,
        LayoutOrder = nextOrder(page),
    }, page)
    new("UICorner", { CornerRadius = UDim.new(0, 6) }, row)

    local btn = new("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Font = Enum.Font.Gotham,
        Text = "  " .. title .. ": " .. tostring(default),
        TextColor3 = TXT,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)

    btn.MouseButton1Click:Connect(function()
        local popup = new("Frame", {
            BackgroundColor3 = BG2,
            Position = UDim2.fromOffset(btn.AbsolutePosition.X, btn.AbsolutePosition.Y + 34),
            Size = UDim2.new(0, 200, 0, 170),
            BorderSizePixel = 0,
            ZIndex = 60,
        }, ScreenGui)
        new("UICorner", { CornerRadius = UDim.new(0, 7) }, popup)
        new("UIStroke", { Color = col, Thickness = 1, Transparency = 0.3 }, popup)

        local sf = new("ScrollingFrame", {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 4, 0, 4),
            Size = UDim2.new(1, -8, 1, -8),
            ScrollBarThickness = 3,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            ZIndex = 61,
            ScrollBarImageColor3 = col,
        }, popup)
        new("UIListLayout", { Parent = sf, Padding = UDim.new(0, 3) }, sf)
        pcall(function() sf.AutomaticCanvasSize = Enum.AutomaticSize.Y end)

        for _, opt in ipairs(options) do
            local ob = new("TextButton", {
                BackgroundColor3 = BG3,
                Size = UDim2.new(1, -4, 0, 24),
                Font = Enum.Font.Gotham,
                Text = tostring(opt),
                TextColor3 = TXT,
                TextSize = 12,
                BorderSizePixel = 0,
                ZIndex = 62,
                AutoButtonColor = false,
            }, sf)
            new("UICorner", { CornerRadius = UDim.new(0, 5) }, ob)
            ob.MouseEnter:Connect(function() ob.BackgroundColor3 = col:Lerp(BG3, 0.6) end)
            ob.MouseLeave:Connect(function() ob.BackgroundColor3 = BG3 end)
            ob.MouseButton1Click:Connect(function()
                btn.Text = "  " .. title .. ": " .. tostring(opt)
                popup:Destroy()
                if callback then pcall(callback, opt) end
            end)
        end
        task.delay(10, function() pcall(function() popup:Destroy() end) end)
    end)
    return row
end

local function addKeybind(page, text, keyName, callback)
    local row = new("Frame", {
        BackgroundColor3 = BG3,
        Size = UDim2.new(1, -4, 0, 30),
        BorderSizePixel = 0,
        LayoutOrder = nextOrder(page),
    }, page)
    new("UICorner", { CornerRadius = UDim.new(0, 6) }, row)
    new("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -110, 1, 0),
        Font = Enum.Font.Gotham,
        Text = text,
        TextColor3 = TXT,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    local btn = new("TextButton", {
        BackgroundColor3 = Color3.fromRGB(18, 18, 26),
        Position = UDim2.new(1, -96, 0, 5),
        Size = UDim2.new(0, 86, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = keyName,
        TextColor3 = tabColor(page),
        TextSize = 11,
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, row)
    new("UICorner", { CornerRadius = UDim.new(0, 5) }, btn)
    btn.MouseButton1Click:Connect(function()
        btn.Text = "Nhan phim..."
        local conn
        conn = UserInput.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                btn.Text = input.KeyCode.Name
                conn:Disconnect()
                if callback then pcall(callback, input.KeyCode) end
            end
        end)
        task.delay(5, function()
            if conn then conn:Disconnect() btn.Text = keyName end
        end)
    end)
    return row
end

--==================== TAB: FARM ====================
local MOB_LIST = {
    "Nearest","Bandit","Monkey","Pirate","Brute","Desert Bandit","Desert Officer","Snow Bandit","Snowman",
    "Sky Bandit","Prisoner","Dangerous Prisoner","Gladiator","Military Soldier","Military Spy","Fishman",
    "Fishman Captain","Raider","Mercenary","Advanced Raider","Trainee","Zombie","Reborn Skeleton",
    "Living Zombie","Demonic Soul","Pirate Millionaire","Pistol Billionaire","Dragon Crew Warrior",
    "Dragon Crew Archer","Hydra Enforcer","Insane Soldier","Reborn Pirate","Citizen","Marine",
    "Water Fighter","Sea Sentry","Forest Pirate","Mythological Pirate","Jungle Pirate","Musketeer Pirate",
    "Cursed Skeleton","Cursed Captain","Ghost","Revenant","Snow Trooper","Terrorshark",
}

local F = makeTab("Farm", 1, Color3.fromRGB(160, 100, 255))

addSection(F, "AUTO FARM LEVEL")
addToggle(F, "Auto Farm Level", "FarmLevel", function(v)
    notify(v and "Auto Farm: BAT" or "Auto Farm: TAT")
end)
addDropdown(F, "Mob", MOB_LIST, "Nearest", function(v) Settings.MobName = v end)
addToggle(F, "Auto Quest (nhan / tra quest)", "AutoQuest")
addToggle(F, "Auto Attack (danh tu dong)", "AutoAttack")
addSlider(F, "Attack Range", 5, 60, 12, function(v) Settings.AttackRange = v end)

addSection(F, "QUEST")
addButton(F, "Nhan quest ngay", function()
    if Settings.MobName == "Nearest" then
        notify("Chon mob cu the truoc da")
        return
    end
    if ensureQuest(Settings.MobName) then
        notify("Da nhan quest: " .. Settings.MobName)
    else
        notify("Mob nay chua co trong bang quest")
    end
end)
addButton(F, "Huy quest", function()
    commF("AbandonQuest")
    notify("Da huy quest")
end)

addSection(F, "AUTO STATS (nang diem)")
addDropdown(F, "Stat", { "Melee", "Defense", "Sword", "Gun", "Blox Fruit" }, "Melee", function(v)
    Settings.StatName = v
end)
addToggle(F, "Auto tang stat", "AutoStats")

--==================== TAB: CHEST ====================
local C = makeTab("Chest", 2, Color3.fromRGB(255, 195, 60))

addSection(C, "AUTO CHEST")
addToggle(C, "Auto nhat chest", "AutoChest", function(v)
    notify(v and "Auto Chest: BAT" or "Auto Chest: TAT")
end)
addSlider(C, "Delay (x0.01s)", 10, 200, 35, function(v) Settings.ChestDelay = v / 100 end)

addSection(C, "THU CONG")
addButton(C, "Toi chest gan nhat", function()
    local hrp = getHRP()
    if not hrp then return end
    local best, bestD = nil, math.huge
    for _, c in ipairs(findChests()) do
        local d = dist(hrp.Position, c.pos)
        if d < bestD then best, bestD = c, d end
    end
    if best then
        tpTo(best.pos)
        task.wait(0.15)
        fireProximity(best.prompt)
        notify("Da toi chest, cach " .. math.floor(bestD) .. " studs")
    else
        notify("Khong tim thay chest quanh day")
    end
end)
addButton(C, "Dem so chest", function()
    notify("Tim thay " .. #findChests() .. " chest trong map")
end)

--==================== TAB: FRUIT ====================
local FR = makeTab("Fruit", 3, Color3.fromRGB(255, 120, 80))

addSection(FR, "AUTO FRUIT")
addToggle(FR, "Auto nhat Devil Fruit", "AutoFruit", function(v)
    notify(v and "Auto Fruit: BAT" or "Auto Fruit: TAT")
end)

addSection(FR, "THU CONG")
addButton(FR, "Toi fruit gan nhat", function()
    local hrp = getHRP()
    if not hrp then return end
    local best, bestD = nil, math.huge
    for _, f in ipairs(findFruits()) do
        local d = dist(hrp.Position, f.pos)
        if d < bestD then best, bestD = f, d end
    end
    if best then
        tpTo(best.pos)
        task.wait(0.2)
        fireProximity(best.model:FindFirstChildOfClass("ProximityPrompt"))
        notify("Da toi: " .. best.model.Name)
    else
        notify("Khong co fruit nao dang roi")
    end
end)
addButton(FR, "Liet ke fruit dang roi", function()
    local list = findFruits()
    if #list == 0 then
        notify("Khong co fruit nao dang roi tren map")
        return
    end
    local names = {}
    for i = 1, math.min(#list, 5) do
        names[#names + 1] = list[i].model.Name
    end
    notify(#list .. " fruit: " .. table.concat(names, ", "))
end)

--==================== TAB: RAID ====================
local R = makeTab("Raid", 4, Color3.fromRGB(255, 70, 90))

addSection(R, "AUTO RAID")
addToggle(R, "Auto kill trong raid", "AutoKill", function(v)
    notify(v and "Auto Kill: BAT" or "Auto Kill: TAT")
end)
addButton(R, "Mua raid chip (thuong)", function()
    commF("Raids", "Buy", "Normal")
    notify("Da gui lenh mua chip thuong")
end)
addButton(R, "Mua raid chip (nang cao)", function()
    commF("Raids", "Buy", "Expert")
    notify("Da gui lenh mua chip nang cao")
end)
addButton(R, "Start Raid", function()
    commF("Raids", "Start", "Normal")
    notify("Da gui lenh start raid")
end)
addButton(R, "Roi khoi raid", function()
    commF("Raids", "Leave")
    notify("Da roi khoi raid")
end)
addLabel(R, "Luu y: phan raid phu thuoc phien ban game, lenh remote co the lech. Bao loi la minh sua.", nil)

--==================== TAB: SEA ====================
local S = makeTab("Sea", 5, Color3.fromRGB(0, 215, 200))

addSection(S, "SEA EVENT")
addToggle(S, "Auto danh Sea Beast", "AutoSeaBeast", function(v)
    notify(v and "Auto Sea Beast: BAT" or "Auto Sea Beast: TAT")
end)
addToggle(S, "Auto ne khi HP thap", "AutoDodge")
addSlider(S, "Neo khi HP duoi (%)", 5, 80, 35, function(v) Settings.DodgeHP = v end)
addLabel(S, "Ne chet: bay len cao 1s roi quay lai vi tri cu. Dung khi farm sea event.", nil)

--==================== TAB: TELEPORT ====================
local T = makeTab("Teleport", 6, Color3.fromRGB(80, 160, 255))

addSection(T, "DI CHUYEN NHANH")
addButton(T, "Ve Spawn", function()
    local char = plr.Character
    if char then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.CFrame = CFrame.new(workspace:FindFirstChild("SpawnLocation") and workspace.SpawnLocation.Position or Vector3.new(0, 50, 0)) end
    end
    notify("Da ve spawn")
end)
addButton(T, "Toi mob gan nhat", function()
    local mob = nearestMob(5000, nil)
    if mob then
        tpTo(mob.pos)
        notify("Da toi: " .. mob.name)
    else
        notify("Khong tim thay mob nao")
    end
end)
addButton(T, "Toi chest gan nhat", function()
    local hrp = getHRP()
    if not hrp then return end
    local best, bestD = nil, math.huge
    for _, c in ipairs(findChests()) do
        local d = dist(hrp.Position, c.pos)
        if d < bestD then best, bestD = c, d end
    end
    if best then tpTo(best.pos) notify("Da toi chest") else notify("Khong co chest") end
end)
addButton(T, "Toi fruit gan nhat", function()
    local hrp = getHRP()
    if not hrp then return end
    local best, bestD = nil, math.huge
    for _, f in ipairs(findFruits()) do
        local d = dist(hrp.Position, f.pos)
        if d < bestD then best, bestD = f, d end
    end
    if best then tpTo(best.pos) notify("Da toi: " .. best.model.Name) else notify("Khong co fruit") end
end)

addSection(T, "TOI PLAYER")
addBox(T, "Nhap ten player...", "", function(v) PX.targetPlayer = v end)
addButton(T, "Toi player do", function()
    local name = PX.targetPlayer
    if not name or name == "" then notify("Nhap ten player truoc") return end
    local p = Players:FindFirstChild(name)
    if p and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
        tpTo(p.Character.HumanoidRootPart.Position)
        notify("Da toi: " .. p.Name)
    else
        notify("Khong thay player do trong server")
    end
end)

addSection(T, "TOA DO")
addBox(T, "X", "0", function(v) PX.x = tonumber(v) end)
addBox(T, "Y", "50", function(v) PX.y = tonumber(v) end)
addBox(T, "Z", "0", function(v) PX.z = tonumber(v) end)
addButton(T, "Di toi toa do", function()
    local x, y, z = PX.x or 0, PX.y or 50, PX.z or 0
    local hrp = getHRP()
    if hrp then
        hrp.CFrame = CFrame.new(Vector3.new(x, y, z))
        notify("Da di toi " .. x .. ", " .. y .. ", " .. z)
    end
end)

--==================== TAB: STATUS ====================
local ST = makeTab("Status", 7, Color3.fromRGB(90, 230, 130))

addSection(ST, "THONG TIN NHAN VAT")
local lvlLbl = addLabel(ST, "Level: ...", TXT)
local beliLbl = addLabel(ST, "Beli: ...", TXT)
local fragLbl = addLabel(ST, "Fragments: ...", TXT)
local pingLbl = addLabel(ST, "Ping: ...", TXT)
local plrLbl = addLabel(ST, "Players: ...", TXT)
local jobLbl = addLabel(ST, "JobID: ...", SUB)

addSection(ST, "SERVER")
addButton(ST, "Server hop (doi server)", function()
    notify("Dang tim server khac...")
    local ok = pcall(function()
        local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
        local res = HttpService:JSONDecode(game:HttpGet(url))
        if res and res.data then
            for _, s in ipairs(res.data) do
                if s.id ~= game.JobId and s.playing < s.maxPlayers then
                    TeleportSvc:TeleportToPlaceInstance(game.PlaceId, s.id, plr)
                    return
                end
            end
        end
        error("khong co server trong")
    end)
    if not ok then notify("Khong tim duoc server, thu lai sau") end
end)
addButton(ST, "Rejoin server nay", function()
    pcall(function() TeleportSvc:Teleport(game.PlaceId, plr) end)
    notify("Dang rejoin...")
end)
addButton(ST, "Copy JobID", function()
    local id = game.JobId
    local ok = pcall(function() if setclipboard then setclipboard(id) end end)
    notify(ok and "Da copy JobID" or ("JobID: " .. id))
end)

task.spawn(function()
    while true do
        task.wait(1)
        pcall(function()
            lvlLbl.Text = "Level: " .. tostring(getStat("Level") or "?")
            beliLbl.Text = "Beli: " .. tostring(getStat("Beli") or "?")
            fragLbl.Text = "Fragments: " .. tostring(getStat("Fragments") or "?")
            local ping = "?"
            pcall(function()
                ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            pingLbl.Text = "Ping: " .. tostring(ping) .. " ms"
            plrLbl.Text = "Players: " .. #Players:GetPlayers() .. "/" .. Players.MaxPlayers
            jobLbl.Text = "JobID: " .. tostring(game.JobId)
        end)
    end
end)

--==================== TAB: ESP ====================
local E = makeTab("ESP", 8, Color3.fromRGB(255, 100, 200))

addSection(E, "ESP (nhin xuyen)")
addToggle(E, "ESP Player", "PlayerESP")
addToggle(E, "ESP Mob / Quai", "MobESP")
addToggle(E, "ESP Fruit", "FruitESP")
addToggle(E, "ESP Chest", "ChestESP")
addButton(E, "Tat toan bo ESP", function()
    Flags.PlayerESP = false
    Flags.MobESP = false
    Flags.FruitESP = false
    Flags.ChestESP = false
    clearESP()
    notify("Da tat ESP")
end)

--==================== TAB: PVP ====================
local P = makeTab("PvP", 9, Color3.fromRGB(255, 110, 60))

addSection(P, "PVP")
addToggle(P, "Auto danh player gan nhat", "AutoSkill", function(v)
    notify(v and "Auto PvP: BAT" or "Auto PvP: TAT")
end)
addButton(P, "Teleport sau lung player gan nhat", function()
    local hrp = getHRP()
    if not hrp then return end
    local best, bestD = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= plr and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local d = dist(hrp.Position, p.Character.HumanoidRootPart.Position)
            if d < bestD then best, bestD = p, d end
        end
    end
    if best then
        local pos = best.Character.HumanoidRootPart.Position
        local look = best.Character.HumanoidRootPart.CFrame.LookVector
        hrp.CFrame = CFrame.new(pos - look * 4 + Vector3.new(0, 2, 0))
        notify("Da teleport sau lung: " .. best.Name)
    else
        notify("Khong co player khac")
    end
end)
addButton(P, "Reset nhan vat", function()
    local hum = getHum()
    if hum then hum.Health = 0 end
    notify("Da reset nhan vat")
end)

--==================== TAB: MISC ====================
local M = makeTab("Misc", 10, Color3.fromRGB(120, 220, 150))

addSection(M, "NHAN VAT")
addSlider(M, "WalkSpeed", 16, 300, 20, function(v) Settings.WalkSpeed = v end)
addSlider(M, "JumpPower", 50, 300, 50, function(v) Settings.JumpPower = v end)
addToggle(M, "NoClip (di xuyen vat)", "NoClip")
addButton(M, "Reset ve mac dinh", function()
    Settings.WalkSpeed = 20
    Settings.JumpPower = 50
    notify("Da reset speed / jump")
end)

addSection(M, "TU DONG")
addToggle(M, "Anti AFK (chong kick)", "AntiAFK")
addToggle(M, "Auto Rejoin khi bi kick", "AutoRejoin")
addToggle(M, "Fullbright (sang map)", "Fullbright")
addToggle(M, "FPS Boost (giam lag)", "FPSBoost")

addSection(M, "REDEEM CODE")
addBox(M, "Nhap code...", "", function(v) PX.code = v end)
addButton(M, "Redeem code", function()
    local code = PX.code
    if not code or code == "" then notify("Nhap code truoc") return end
    local ok = pcall(function()
        local r = getRemotes()
        if r then
            local rc = r:FindFirstChild("RedeemCode") or r:FindFirstChild("Redeem")
            if rc then rc:InvokeServer(code) return end
        end
        commF("RedeemCode", code)
    end)
    notify(ok and ("Da gui code: " .. code) or "Khong gui duoc code")
end)

--==================== TAB: SETTINGS ====================
local SE = makeTab("Settings", 11, Color3.fromRGB(150, 170, 255))

addSection(SE, "UI")
addKeybind(SE, "Phim an / hien UI", Settings.ToggleKey.Name, function(k)
    Settings.ToggleKey = k
    notify("Phim tat UI: " .. k.Name)
end)
addButton(SE, "An UI (bam nut PX de mo lai)", function()
    setWindowVisible(false)
end)
addButton(SE, "Reset vi tri cua so", function()
    Main.Position = UDim2.new(0, 40, 0, 40)
    fitScreen()
    notify("Da reset vi tri UI")
end)

addSection(SE, "TRANG THAI")
local flagLbl = addLabel(SE, "Dang bat: ...", TXT)

task.spawn(function()
    while true do
        task.wait(1)
        pcall(function()
            local on = {}
            for k, v in pairs(Flags) do
                if v then on[#on + 1] = k end
            end
            flagLbl.Text = "Dang bat: " .. (#on > 0 and table.concat(on, ", ") or "khong co")
        end)
    end
end)

addSection(SE, "TAT SCRIPT")
addButton(SE, "Stop PulseX", function()
    PX.Close()
end, Color3.fromRGB(220, 60, 70))
addLabel(SE, "PulseX v2.0  |  Blox Fruits  |  custom UI, khong can Rayfield", SUB)

--==================== DRAG WINDOW ====================
do
    local dragging = false
    local dragStart, startPos

    local function beginDrag(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end

    TopBar.InputBegan:Connect(beginDrag)

    UserInput.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

--==================== KEYBIND UI ====================
UserInput.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Settings.ToggleKey then
        setWindowVisible(not Main.Visible)
    end
end)

--==================== CLOSE / CLEANUP ====================
PX.Close = function()
    pcall(function() clearESP() end)
    pcall(function() ScreenGui:Destroy() end)
    if getgenv then
        getgenv().PulseX_Loaded = false
        getgenv().PulseX_Gui = nil
        getgenv().PulseX_Close = nil
    end
end
if getgenv then getgenv().PulseX_Close = PX.Close end

--==================== OPEN DEFAULT TAB ====================
do
    local def = Pages["Farm"]
    if def then
        for _, p in pairs(Pages) do
            p.page.Visible = false
            p.btn.BackgroundColor3 = BG3
            p.btn.TextColor3 = SUB
        end
        def.page.Visible = true
        def.btn.BackgroundColor3 = def.color
        def.btn.TextColor3 = Color3.new(1, 1, 1)
        CurrentTab = "Farm"
    end
end

notify("PulseX v2.0 da san sang")
