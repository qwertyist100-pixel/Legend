-- ⚡ FANTOM v2 | Muscle Legends | Delta Executor

local Players      = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService   = game:GetService("RunService")
local UIS          = game:GetService("UserInputService")
local LP           = Players.LocalPlayer
local PGui         = LP:WaitForChild("PlayerGui")

-- Удалить старый GUI если есть
if PGui:FindFirstChild("FANTOM_V2") then
    PGui.FANTOM_V2:Destroy()
end

-- ═══════════════════════════════════════
--  УТИЛИТЫ
-- ═══════════════════════════════════════
local function Tween(obj, props, t, style, dir)
    TweenService:Create(obj,
        TweenInfo.new(t or 0.25, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out),
        props):Play()
end

local function Shadow(parent)
    local s = Instance.new("ImageLabel")
    s.Name = "Shadow"
    s.AnchorPoint = Vector2.new(0.5, 0.5)
    s.BackgroundTransparency = 1
    s.Position = UDim2.new(0.5, 0, 0.5, 6)
    s.Size = UDim2.new(1, 30, 1, 30)
    s.ZIndex = parent.ZIndex - 1
    s.Image = "rbxassetid://6014261993"
    s.ImageColor3 = Color3.fromRGB(0, 0, 0)
    s.ImageTransparency = 0.55
    s.ScaleType = Enum.ScaleType.Slice
    s.SliceCenter = Rect.new(49, 49, 450, 450)
    s.Parent = parent
    return s
end

local function Glow(parent, color)
    local g = Instance.new("ImageLabel")
    g.Name = "Glow"
    g.AnchorPoint = Vector2.new(0.5, 0.5)
    g.BackgroundTransparency = 1
    g.Position = UDim2.new(0.5, 0, 0.5, 0)
    g.Size = UDim2.new(1, 20, 1, 20)
    g.ZIndex = parent.ZIndex - 1
    g.Image = "rbxassetid://5028857084"
    g.ImageColor3 = color or Color3.fromRGB(120, 0, 255)
    g.ImageTransparency = 0.6
    g.ScaleType = Enum.ScaleType.Slice
    g.SliceCenter = Rect.new(24, 24, 276, 276)
    g.Parent = parent
    return g
end

local function Label(parent, text, size, color, font, ax, pos, sz)
    local l = Instance.new("TextLabel")
    l.Text = text
    l.TextSize = size or 13
    l.TextColor3 = color or Color3.fromRGB(255,255,255)
    l.Font = font or Enum.Font.GothamBold
    l.BackgroundTransparency = 1
    l.TextXAlignment = ax or Enum.TextXAlignment.Left
    l.Position = pos or UDim2.new(0,0,0,0)
    l.Size = sz or UDim2.new(1,0,0,24)
    l.TextWrapped = true
    l.ZIndex = parent.ZIndex + 1
    l.Parent = parent
    return l
end

-- ═══════════════════════════════════════
--  КОРЕНЬ GUI
-- ═══════════════════════════════════════
local SG = Instance.new("ScreenGui")
SG.Name = "FANTOM_V2"
SG.ResetOnSpawn = false
SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
SG.DisplayOrder = 999
SG.Parent = PGui

-- ═══════════════════════════════════════
--  ГЛАВНОЕ ОКНО
-- ═══════════════════════════════════════
local WIN_W, WIN_H = 400, 310
local WIN = Instance.new("Frame")
WIN.Name = "Window"
WIN.Size = UDim2.new(0, WIN_W, 0, WIN_H)
WIN.Position = UDim2.new(0.5, -WIN_W/2, 0.5, -WIN_H/2)
WIN.BackgroundColor3 = Color3.fromRGB(10, 8, 18)
WIN.BorderSizePixel = 0
WIN.ZIndex = 10
WIN.ClipsDescendants = false
WIN.Parent = SG

Instance.new("UICorner", WIN).CornerRadius = UDim.new(0, 16)
Shadow(WIN)

-- Обводка с градиентом
local stroke = Instance.new("UIStroke", WIN)
stroke.Thickness = 1.5
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local strokeGrad = Instance.new("UIGradient", stroke)
strokeGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(140, 0, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(60,  0, 180)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(140, 0, 255)),
})
strokeGrad.Rotation = 45

-- Внутренний клипающий контейнер
local CLIP = Instance.new("Frame", WIN)
CLIP.Size = UDim2.new(1,0,1,0)
CLIP.BackgroundTransparency = 1
CLIP.ClipsDescendants = true
CLIP.ZIndex = 10
Instance.new("UICorner", CLIP).CornerRadius = UDim.new(0, 16)

-- ─── ШАПКА ───────────────────────────
local HEADER = Instance.new("Frame", CLIP)
HEADER.Size = UDim2.new(1, 0, 0, 52)
HEADER.BackgroundColor3 = Color3.fromRGB(18, 8, 36)
HEADER.BorderSizePixel = 0
HEADER.ZIndex = 12

Instance.new("UICorner", HEADER).CornerRadius = UDim.new(0, 16)

-- Скруглить только верх
local hFix = Instance.new("Frame", HEADER)
hFix.Size = UDim2.new(1,0,0.5,0)
hFix.Position = UDim2.new(0,0,0.5,0)
hFix.BackgroundColor3 = Color3.fromRGB(18, 8, 36)
hFix.BorderSizePixel = 0
hFix.ZIndex = 12

-- Градиент шапки
local hGrad = Instance.new("UIGradient", HEADER)
hGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(30, 5, 60)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(12, 5, 28)),
})
hGrad.Rotation = 90

-- Иконка молнии (декор)
local iconDot = Instance.new("Frame", HEADER)
iconDot.Size = UDim2.new(0, 6, 0, 6)
iconDot.Position = UDim2.new(0, 18, 0.5, -3)
iconDot.BackgroundColor3 = Color3.fromRGB(160, 60, 255)
iconDot.BorderSizePixel = 0
iconDot.ZIndex = 14
Instance.new("UICorner", iconDot).CornerRadius = UDim.new(1, 0)
Glow(iconDot, Color3.fromRGB(160, 60, 255))

-- Название
local TITLE = Instance.new("TextLabel", HEADER)
TITLE.Text = "  FANTOM"
TITLE.Size = UDim2.new(1, -110, 1, 0)
TITLE.Position = UDim2.new(0, 28, 0, 0)
TITLE.BackgroundTransparency = 1
TITLE.TextColor3 = Color3.fromRGB(255, 255, 255)
TITLE.TextSize = 18
TITLE.Font = Enum.Font.GothamBold
TITLE.TextXAlignment = Enum.TextXAlignment.Left
TITLE.ZIndex = 14

-- Градиент текста через UIGradient на TextLabel
local tGrad = Instance.new("UIGradient", TITLE)
tGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(190, 100, 255)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(130, 60, 255)),
})
tGrad.Rotation = 0

-- Подзаголовок
local SUBTITLE = Instance.new("TextLabel", HEADER)
SUBTITLE.Text = "Muscle Legends  •  v2.0"
SUBTITLE.Size = UDim2.new(1, -110, 0, 14)
SUBTITLE.Position = UDim2.new(0, 30, 1, -16)
SUBTITLE.BackgroundTransparency = 1
SUBTITLE.TextColor3 = Color3.fromRGB(100, 70, 150)
SUBTITLE.TextSize = 10
SUBTITLE.Font = Enum.Font.Gotham
SUBTITLE.TextXAlignment = Enum.TextXAlignment.Left
SUBTITLE.ZIndex = 14

-- Кнопка HIDE
local HIDE_BTN = Instance.new("TextButton", HEADER)
HIDE_BTN.Size = UDim2.new(0, 32, 0, 32)
HIDE_BTN.Position = UDim2.new(1, -44, 0.5, -16)
HIDE_BTN.BackgroundColor3 = Color3.fromRGB(30, 10, 60)
HIDE_BTN.TextColor3 = Color3.fromRGB(180, 130, 255)
HIDE_BTN.Text = "–"
HIDE_BTN.TextSize = 20
HIDE_BTN.Font = Enum.Font.GothamBold
HIDE_BTN.BorderSizePixel = 0
HIDE_BTN.ZIndex = 16
Instance.new("UICorner", HIDE_BTN).CornerRadius = UDim.new(0, 8)

-- ─── ТЕЛО ОКНА ───────────────────────
local BODY = Instance.new("Frame", CLIP)
BODY.Name = "Body"
BODY.Size = UDim2.new(1, 0, 1, -52)
BODY.Position = UDim2.new(0, 0, 0, 52)
BODY.BackgroundTransparency = 1
BODY.ZIndex = 11

-- Панель вкладок (справа)
local TABBAR = Instance.new("Frame", BODY)
TABBAR.Size = UDim2.new(0, 90, 1, 0)
TABBAR.Position = UDim2.new(1, -90, 0, 0)
TABBAR.BackgroundColor3 = Color3.fromRGB(14, 6, 28)
TABBAR.BorderSizePixel = 0
TABBAR.ZIndex = 12

-- Разделитель
local divLine = Instance.new("Frame", BODY)
divLine.Size = UDim2.new(0, 1, 1, -20)
divLine.Position = UDim2.new(1, -91, 0, 10)
divLine.BorderSizePixel = 0
divLine.ZIndex = 13

local divGrad = Instance.new("UIGradient", divLine)
divGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(80, 0, 180)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(140, 60, 255)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(80, 0, 180)),
})
divGrad.Rotation = 90

local tabLayout = Instance.new("UIListLayout", TABBAR)
tabLayout.Padding = UDim.new(0, 4)
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local tabPad = Instance.new("UIPadding", TABBAR)
tabPad.PaddingTop = UDim.new(0, 12)

-- Область страниц
local PAGES = Instance.new("Frame", BODY)
PAGES.Name = "Pages"
PAGES.Size = UDim2.new(1, -96, 1, 0)
PAGES.Position = UDim2.new(0, 6, 0, 0)
PAGES.BackgroundTransparency = 1
PAGES.ClipsDescendants = true
PAGES.ZIndex = 12

-- ═══════════════════════════════════════
--  СИСТЕМА ВКЛАДОК
-- ═══════════════════════════════════════
local Tabs = {}
local currentTab = nil

local function makeTab(icon, label)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 72, 0, 64)
    btn.BackgroundColor3 = Color3.fromRGB(20, 8, 42)
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.ZIndex = 14
    btn.Parent = TABBAR
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

    -- Иконка
    local ic = Instance.new("TextLabel", btn)
    ic.Text = icon
    ic.Size = UDim2.new(1, 0, 0, 28)
    ic.Position = UDim2.new(0, 0, 0, 8)
    ic.BackgroundTransparency = 1
    ic.TextSize = 22
    ic.Font = Enum.Font.GothamBold
    ic.TextXAlignment = Enum.TextXAlignment.Center
    ic.ZIndex = 15

    -- Текст
    local lbl = Instance.new("TextLabel", btn)
    lbl.Text = label
    lbl.Size = UDim2.new(1, -4, 0, 14)
    lbl.Position = UDim2.new(0, 2, 0, 38)
    lbl.BackgroundTransparency = 1
    lbl.TextSize = 9.5
    lbl.Font = Enum.Font.GothamBold
    lbl.TextColor3 = Color3.fromRGB(130, 100, 180)
    lbl.TextXAlignment = Enum.TextXAlignment.Center
    lbl.ZIndex = 15

    -- Индикатор активности
    local dot = Instance.new("Frame", btn)
    dot.Size = UDim2.new(0, 3, 0, 30)
    dot.Position = UDim2.new(0, 0, 0.5, -15)
    dot.BackgroundColor3 = Color3.fromRGB(160, 60, 255)
    dot.BorderSizePixel = 0
    dot.Visible = false
    dot.ZIndex = 16
    Instance.new("UICorner", dot).CornerRadius = UDim.new(0, 4)

    -- Страница
    local page = Instance.new("Frame", PAGES)
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.ZIndex = 13

    local pagePad = Instance.new("UIPadding", page)
    pagePad.PaddingTop = UDim.new(0, 10)
    pagePad.PaddingLeft = UDim.new(0, 8)
    pagePad.PaddingRight = UDim.new(0, 6)

    local tab = {btn=btn, page=page, ic=ic, lbl=lbl, dot=dot}
    table.insert(Tabs, tab)

    btn.MouseButton1Click:Connect(function()
        for _, t in pairs(Tabs) do
            t.page.Visible = false
            t.dot.Visible = false
            t.btn.BackgroundColor3 = Color3.fromRGB(20, 8, 42)
            t.ic.TextColor3 = Color3.fromRGB(140, 100, 200)
            t.lbl.TextColor3 = Color3.fromRGB(100, 70, 140)
        end
        page.Visible = true
        dot.Visible = true
        btn.BackgroundColor3 = Color3.fromRGB(35, 10, 70)
        ic.TextColor3 = Color3.fromRGB(210, 140, 255)
        lbl.TextColor3 = Color3.fromRGB(200, 140, 255)
        currentTab = tab
    end)

    btn.MouseEnter:Connect(function()
        if currentTab ~= tab then
            Tween(btn, {BackgroundColor3 = Color3.fromRGB(28, 10, 55)}, 0.15)
        end
    end)
    btn.MouseLeave:Connect(function()
        if currentTab ~= tab then
            Tween(btn, {BackgroundColor3 = Color3.fromRGB(20, 8, 42)}, 0.15)
        end
    end)

    return page, tab
end

-- ─── КНОПКА ──────────────────────────
local function makeButton(parent, text, color, yPos)
    color = color or Color3.fromRGB(90, 0, 200)

    local wrap = Instance.new("Frame", parent)
    wrap.Size = UDim2.new(1, 0, 0, 40)
    wrap.Position = UDim2.new(0, 0, 0, yPos or 0)
    wrap.BackgroundTransparency = 1
    wrap.ZIndex = parent.ZIndex

    local btn = Instance.new("TextButton", wrap)
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundColor3 = color
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = text
    btn.TextSize = 13
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.ZIndex = wrap.ZIndex + 1
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

    -- Градиент кнопки
    local bGrad = Instance.new("UIGradient", btn)
    bGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.new(1,1,1):Lerp(color, 0.6)),
        ColorSequenceKeypoint.new(1, color),
    })
    bGrad.Rotation = 90

    btn.MouseEnter:Connect(function()
        Tween(btn, {BackgroundColor3 = color:Lerp(Color3.fromRGB(255,255,255), 0.1)}, 0.15)
    end)
    btn.MouseLeave:Connect(function()
        Tween(btn, {BackgroundColor3 = color}, 0.15)
    end)
    btn.MouseButton1Down:Connect(function()
        Tween(btn, {BackgroundColor3 = color:Lerp(Color3.fromRGB(0,0,0), 0.2)}, 0.08)
    end)
    btn.MouseButton1Up:Connect(function()
        Tween(btn, {BackgroundColor3 = color}, 0.1)
    end)

    return btn
end

-- Статус-бейдж
local function makeBadge(parent, textOn, textOff, yPos)
    local badge = Instance.new("Frame", parent)
    badge.Size = UDim2.new(1, 0, 0, 28)
    badge.Position = UDim2.new(0, 0, 0, yPos or 0)
    badge.BackgroundColor3 = Color3.fromRGB(20, 8, 40)
    badge.BorderSizePixel = 0
    badge.ZIndex = parent.ZIndex + 1
    Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 8)

    local dot2 = Instance.new("Frame", badge)
    dot2.Size = UDim2.new(0, 8, 0, 8)
    dot2.Position = UDim2.new(0, 12, 0.5, -4)
    dot2.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    dot2.BorderSizePixel = 0
    dot2.ZIndex = badge.ZIndex + 1
    Instance.new("UICorner", dot2).CornerRadius = UDim.new(1, 0)

    local txt = Instance.new("TextLabel", badge)
    txt.Text = textOff
    txt.Size = UDim2.new(1, -30, 1, 0)
    txt.Position = UDim2.new(0, 28, 0, 0)
    txt.BackgroundTransparency = 1
    txt.TextColor3 = Color3.fromRGB(120, 100, 150)
    txt.TextSize = 11
    txt.Font = Enum.Font.Gotham
    txt.TextXAlignment = Enum.TextXAlignment.Left
    txt.ZIndex = badge.ZIndex + 1

    return badge, dot2, txt, textOn, textOff
end

-- ═══════════════════════════════════════
--  ВКЛАДКА 1 — AUTO FARM
-- ═══════════════════════════════════════
local AF_PAGE, AF_TAB = makeTab("💪", "Auto Farm")

Label(AF_PAGE, "AUTO FARM", 14,
    Color3.fromRGB(200, 140, 255), Enum.Font.GothamBold,
    Enum.TextXAlignment.Left, UDim2.new(0,0,0,0), UDim2.new(1,0,0,18))

Label(AF_PAGE, "Автоматическое нажатие на гантели и тренажёры", 10,
    Color3.fromRGB(90, 70, 120), Enum.Font.Gotham,
    Enum.TextXAlignment.Left, UDim2.new(0,0,0,20), UDim2.new(1,0,0,16))

-- Разделитель
local div1 = Instance.new("Frame", AF_PAGE)
div1.Size = UDim2.new(1, 0, 0, 1)
div1.Position = UDim2.new(0,0,0,40)
div1.BorderSizePixel = 0
div1.ZIndex = AF_PAGE.ZIndex + 1
local dg1 = Instance.new("UIGradient", div1)
dg1.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(10,5,20)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(120,40,200)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10,5,20)),
})

local AF_BTN = makeButton(AF_PAGE, "▶  ЗАПУСТИТЬ AUTO FARM",
    Color3.fromRGB(90, 0, 200), 50)

local _, afDot, afTxt, _, _ = makeBadge(AF_PAGE, "", "Выключено", 100)
afTxt.Text = "⛔  Выключено"

-- Статистика
local statsFrame = Instance.new("Frame", AF_PAGE)
statsFrame.Size = UDim2.new(1, 0, 0, 46)
statsFrame.Position = UDim2.new(0, 0, 0, 136)
statsFrame.BackgroundColor3 = Color3.fromRGB(14, 6, 28)
statsFrame.BorderSizePixel = 0
statsFrame.ZIndex = AF_PAGE.ZIndex + 1
Instance.new("UICorner", statsFrame).CornerRadius = UDim.new(0, 10)

local clicksLbl = Label(statsFrame, "Нажатий: 0", 12,
    Color3.fromRGB(180, 120, 255), Enum.Font.GothamBold,
    Enum.TextXAlignment.Center, UDim2.new(0,0,0,6), UDim2.new(1,0,0,18))

local rangeLbl = Label(statsFrame, "Радиус поиска: 20 studs", 10,
    Color3.fromRGB(80, 60, 110), Enum.Font.Gotham,
    Enum.TextXAlignment.Center, UDim2.new(0,0,0,26), UDim2.new(1,0,0,14))

-- ═══ ЛОГИКА AUTO FARM ═══════════════
local farmEnabled = false
local farmConn = nil
local clickCount = 0

local FARM_KEYS = {
    "dumbbell","barbell","weight","lift","bench","press",
    "squat","deadlift","gym","machine","equipment","train",
    "exercise","curl","row","pull","push","workout","iron",
    "гантел","штанг","тренаж","качат"
}

local function nameMatch(name)
    name = name:lower()
    for _, k in pairs(FARM_KEYS) do
        if name:find(k) then return true end
    end
    return false
end

local function doFarm()
    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local pos = root.Position

    for _, obj in pairs(workspace:GetDescendants()) do
        pcall(function()
            -- ClickDetector (гантели в Muscle Legends используют это)
            if obj:IsA("ClickDetector") then
                local part = obj.Parent
                if part and part:IsA("BasePart") then
                    if (pos - part.Position).Magnitude < 20 then
                        fireclickdetector(obj)
                        clickCount += 1
                        clicksLbl.Text = "Нажатий: " .. clickCount
                    end
                end
            end

            -- ProximityPrompt
            if obj:IsA("ProximityPrompt") and not obj.Disabled then
                local part = obj.Parent
                if part and part:IsA("BasePart") then
                    if (pos - part.Position).Magnitude < obj.MaxActivationDistance + 5 then
                        fireproximityprompt(obj)
                        clickCount += 1
                        clicksLbl.Text = "Нажатий: " .. clickCount
                    end
                end
            end

            -- RemoteEvent / кастомные части по имени
            if obj:IsA("BasePart") and nameMatch(obj.Name) then
                if (pos - obj.Position).Magnitude < 20 then
                    for _, cd in pairs(obj:GetDescendants()) do
                        if cd:IsA("ClickDetector") then
                            fireclickdetector(cd)
                            clickCount += 1
                            clicksLbl.Text = "Нажатий: " .. clickCount
                        end
                    end
                end
            end
        end)
    end
end

AF_BTN.MouseButton1Click:Connect(function()
    farmEnabled = not farmEnabled
    if farmEnabled then
        AF_BTN.Text = "⏹  ОСТАНОВИТЬ AUTO FARM"
        Tween(AF_BTN, {BackgroundColor3 = Color3.fromRGB(160, 0, 60)}, 0.2)
        afDot.BackgroundColor3 = Color3.fromRGB(80, 255, 80)
        afTxt.Text = "✅  Работает"
        afTxt.TextColor3 = Color3.fromRGB(100, 220, 100)
        farmConn = RunService.Heartbeat:Connect(doFarm)
    else
        AF_BTN.Text = "▶  ЗАПУСТИТЬ AUTO FARM"
        Tween(AF_BTN, {BackgroundColor3 = Color3.fromRGB(90, 0, 200)}, 0.2)
        afDot.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
        afTxt.Text = "⛔  Выключено"
        afTxt.TextColor3 = Color3.fromRGB(120, 100, 150)
        if farmConn then farmConn:Disconnect(); farmConn = nil end
    end
end)

-- ═══════════════════════════════════════
--  ВКЛАДКА 2 — TELEPORT
-- ═══════════════════════════════════════
local TP_PAGE, TP_TAB = makeTab("🌍", "Teleport")

Label(TP_PAGE, "TELEPORT", 14,
    Color3.fromRGB(200, 140, 255), Enum.Font.GothamBold,
    Enum.TextXAlignment.Left, UDim2.new(0,0,0,0), UDim2.new(1,0,0,18))

Label(TP_PAGE, "Выбери остров — телепортируешься мгновенно", 10,
    Color3.fromRGB(90, 70, 120), Enum.Font.Gotham,
    Enum.TextXAlignment.Left, UDim2.new(0,0,0,20), UDim2.new(1,0,0,16))

local div2 = Instance.new("Frame", TP_PAGE)
div2.Size = UDim2.new(1, 0, 0, 1)
div2.Position = UDim2.new(0,0,0,40)
div2.BorderSizePixel = 0
div2.ZIndex = TP_PAGE.ZIndex + 1
local dg2 = Instance.new("UIGradient", div2)
dg2.Color = dg1.Color

-- Скролл
local scroll = Instance.new("ScrollingFrame", TP_PAGE)
scroll.Size = UDim2.new(1, 0, 1, -48)
scroll.Position = UDim2.new(0, 0, 0, 48)
scroll.BackgroundTransparency = 1
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = Color3.fromRGB(120, 0, 220)
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ZIndex = TP_PAGE.ZIndex + 1

local scrollList = Instance.new("UIListLayout", scroll)
scrollList.Padding = UDim.new(0, 5)

local islands = {
    {name="🏠  Spawn Island",     pos=Vector3.new(0,    5,   0)},
    {name="🌋  Volcano Island",   pos=Vector3.new(500,  15,  500)},
    {name="❄️  Ice Island",       pos=Vector3.new(-500, 15,  500)},
    {name="🌊  Ocean Island",     pos=Vector3.new(0,    5,   900)},
    {name="🏔  Mountain Island",  pos=Vector3.new(900,  60,  0)},
    {name="🌙  Moon Island",      pos=Vector3.new(-900, 15, -900)},
    {name="🔥  Fire Zone",        pos=Vector3.new(700,  20,  -700)},
    {name="⚡  Thunder Island",   pos=Vector3.new(-700, 15,  -700)},
}

scroll.CanvasSize = UDim2.new(0, 0, 0, #islands * 44)

for _, isl in pairs(islands) do
    local row = Instance.new("TextButton", scroll)
    row.Size = UDim2.new(1, -4, 0, 38)
    row.BackgroundColor3 = Color3.fromRGB(18, 7, 36)
    row.TextColor3 = Color3.fromRGB(210, 170, 255)
    row.Text = isl.name
    row.TextSize = 12
    row.Font = Enum.Font.GothamBold
    row.BorderSizePixel = 0
    row.AutoButtonColor = false
    row.ZIndex = scroll.ZIndex + 1
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 9)

    -- Стрелочка
    local arrow = Instance.new("TextLabel", row)
    arrow.Text = "›"
    arrow.Size = UDim2.new(0, 20, 1, 0)
    arrow.Position = UDim2.new(1, -22, 0, 0)
    arrow.BackgroundTransparency = 1
    arrow.TextColor3 = Color3.fromRGB(130, 60, 220)
    arrow.TextSize = 18
    arrow.Font = Enum.Font.GothamBold
    arrow.ZIndex = row.ZIndex + 1

    row.MouseEnter:Connect(function()
        Tween(row, {BackgroundColor3 = Color3.fromRGB(35, 12, 65)}, 0.12)
    end)
    row.MouseLeave:Connect(function()
        Tween(row, {BackgroundColor3 = Color3.fromRGB(18, 7, 36)}, 0.12)
    end)

    row.MouseButton1Click:Connect(function()
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then
            root.CFrame = CFrame.new(isl.pos)
            Tween(row, {BackgroundColor3 = Color3.fromRGB(80, 0, 180)}, 0.1)
            task.wait(0.35)
            Tween(row, {BackgroundColor3 = Color3.fromRGB(18, 7, 36)}, 0.2)
        end
    end)
end

-- ═══════════════════════════════════════
--  СКРЫТЬ / ПОКАЗАТЬ (фиксированный)
-- ═══════════════════════════════════════
local isOpen = true
local openH  = WIN_H
local closedH = 52

HIDE_BTN.MouseButton1Click:Connect(function()
    isOpen = not isOpen
    if isOpen then
        HIDE_BTN.Text = "–"
        Tween(WIN, {Size = UDim2.new(0, WIN_W, 0, openH)}, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        task.wait(0.05)
        BODY.Visible = true
    else
        HIDE_BTN.Text = "+"
        BODY.Visible = false
        Tween(WIN, {Size = UDim2.new(0, WIN_W, 0, closedH)}, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    end
end)

-- ═══════════════════════════════════════
--  ПЕРЕТАСКИВАНИЕ
-- ═══════════════════════════════════════
local dragging, dragStart, dragOrigin = false, nil, nil

HEADER.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or
       inp.UserInputType == Enum.UserInputType.Touch then
        dragging  = true
        dragStart  = inp.Position
        dragOrigin = WIN.Position
    end
end)

UIS.InputChanged:Connect(function(inp)
    if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or
       inp.UserInputType == Enum.UserInputType.Touch) then
        local d = inp.Position - dragStart
        WIN.Position = UDim2.new(
            dragOrigin.X.Scale, dragOrigin.X.Offset + d.X,
            dragOrigin.Y.Scale, dragOrigin.Y.Offset + d.Y)
    end
end)

UIS.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or
       inp.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- ═══════════════════════════════════════
--  ОТКРЫТЬ ПЕРВУЮ ВКЛАДКУ
-- ═══════════════════════════════════════
AF_TAB.btn.MouseButton1Click:Fire()

print("⚡ FANTOM v2 | Загружен успешно")
