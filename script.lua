local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local plr = Players.LocalPlayer

local defaultFov = workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView or 70

local cfg = {
    active = true,
    aimKey = Enum.KeyCode.E,
    aimFov = 150,
    smooth = 0.15,
    part = "Head",
    fov = defaultFov,
    fovLock = false,
    spd = false, spdval = 50,
    jmp = false, jmpval = 100,
    wh = false,
    noclip = false, -- НОВАЯ ФУНКЦИЯ
    
    snow = false,
    snowAmount = 250,
    snowSens = 20,
    
    bgSnow = false,
    bgSnowAmount = 100,
    
    allowHighSnow = false,
    lang = "ru"
}

-- ================= ЛОКАЛИЗАЦИЯ И ОПИСАНИЯ =================
local locales = {
    ru = {
        title = "дынька", tab_main = "основное", tab_snow = "снег", tab_lang = "языки",
        aim = "аим (hold): [", aim_fov = "аим фов: ", smooth = "плавность: ", part = "часть: ", fov = "фов: ",
        speed = "скорость: ", speed_val = "скорость: ", jump = "прыжок: ", jump_val = "высота: ", wh = "вх: ",
        noclip = "ноклип: ",
        rejoin = "реджоин", srv_small = "сервер: малый", srv_med = "сервер: средний", srv_large = "сервер: большой",
        snow = "снег: ", snow_amt = "кол-во снега: ", sens = "чувствительность: ", snow_hint = "черпай снизу / тряси в стороны",
        bg_snow = "фон снег: ", bg_amt = "кол-во фона: ", bg_hint = "без коллизий",
        on = "вкл", off = "выкл", press_key = "нажми клавишу...",
        warn = "ВНИМАНИЕ!\nСнег > 1000 может вызвать\nСИЛЬНЫЕ ЛАГИ. Вы уверены?", yes = "Согласен", no = "Отмена",
        
        desc_aim = "Зажми клавишу, чтобы камера наводилась на ближайшую цель.",
        desc_aim_fov = "Радиус (в пикселях) вокруг центра экрана, в котором ищется цель.",
        desc_smooth = "Плавность наводки. Чем меньше значение, тем резче и быстрее аим.",
        desc_part = "Выбери часть тела, на которую будет наводиться камера (Голова, Торс).",
        desc_fov = "Изменяет стандартный угол обзора камеры (FOV).",
        desc_speed = "Увеличивает скорость передвижения вашего персонажа.",
        desc_speed_val = "Настройка значения скорости (WalkSpeed).",
        desc_jump = "Увеличивает высоту прыжка вашего персонажа.",
        desc_jump_val = "Настройка значения высоты прыжка (JumpPower).",
        desc_wh = "Подсвечивает игроков сквозь стены (WallHack).",
        desc_noclip = "Позволяет проходить сквозь стены (Noclip).",
        desc_rejoin = "Перезайти на текущий сервер.",
        desc_srv_small = "Перейти на сервер с наименьшим количеством игроков.",
        desc_srv_med = "Перейти на сервер со средним онлайном (~15 человек).",
        desc_srv_large = "Перейти на сервер с максимальным онлайном.",
        desc_snow = "Включает интерактивный снег, который ложится на меню.",
        desc_snow_amt = "Количество снежинок. Больше 1000 может вызвать лаги!",
        desc_sens = "Насколько сильно нужно тряхнуть меню, чтобы сдуть снег.",
        desc_bg_snow = "Включает фоновый снег, который пролетает сквозь меню.",
        desc_bg_amt = "Количество фоновых снежинок."
    },
    en = {
        title = "dyinka", tab_main = "main", tab_snow = "snow", tab_lang = "langs",
        aim = "aim (hold): [", aim_fov = "aim fov: ", smooth = "smooth: ", part = "part: ", fov = "fov: ",
        speed = "speed: ", speed_val = "speed val: ", jump = "jump: ", jump_val = "jump val: ", wh = "wh: ",
        noclip = "noclip: ",
        rejoin = "rejoin", srv_small = "server: small", srv_med = "server: medium", srv_large = "server: large",
        snow = "snow: ", snow_amt = "snow amount: ", sens = "shake sens: ", snow_hint = "scoop bottom / shake sideways",
        bg_snow = "bg snow: ", bg_amt = "bg amount: ", bg_hint = "no collisions",
        on = "on", off = "off", press_key = "press key...",
        warn = "WARNING!\nSnow > 1000 can cause\nSEVERE LAGS. Are you sure?", yes = "Agree", no = "Cancel",
        
        desc_aim = "Hold the key to aim at the nearest target.",
        desc_aim_fov = "The radius (in pixels) around the screen center to find targets.",
        desc_smooth = "Aim smoothness. Lower value means faster and snappier aim.",
        desc_part = "Select the body part to aim at (Head, Torso).",
        desc_fov = "Changes the camera's Field of View.",
        desc_speed = "Increases your character's movement speed.",
        desc_speed_val = "Set the WalkSpeed value.",
        desc_jump = "Increases your character's jump height.",
        desc_jump_val = "Set the JumpPower value.",
        desc_wh = "Highlights players through walls (WallHack).",
        desc_noclip = "Allows you to walk through walls (Noclip).",
        desc_rejoin = "Rejoin the current server.",
        desc_srv_small = "Hop to a server with the fewest players.",
        desc_srv_med = "Hop to a server with medium player count (~15).",
        desc_srv_large = "Hop to a server with maximum players.",
        desc_snow = "Toggles interactive snow that lands on the menu.",
        desc_snow_amt = "Amount of snowflakes. Over 1000 may cause lag!",
        desc_sens = "How hard you need to shake the menu to blow the snow off.",
        desc_bg_snow = "Toggles background snow that passes through the menu.",
        desc_bg_amt = "Amount of background snowflakes."
    },
    ua = {
        title = "динька", tab_main = "основне", tab_snow = "сніг", tab_lang = "мови",
        aim = "аім (hold): [", aim_fov = "аім фов: ", smooth = "плавність: ", part = "частина: ", fov = "фов: ",
        speed = "швидкість: ", speed_val = "швидкість: ", jump = "стрибок: ", jump_val = "висота: ", wh = "вх: ",
        noclip = "нокліп: ",
        rejoin = "реджоін", srv_small = "сервер: малий", srv_med = "сервер: середній", srv_large = "сервер: великий",
        snow = "сніг: ", snow_amt = "кількість снігу: ", sens = "чутливість: ", snow_hint = "черпай знизу / труси в сторони",
        bg_snow = "фон сніг: ", bg_amt = "кількість фону: ", bg_hint = "без колізій",
        on = "увімк", off = "вимк", press_key = "натисни клавішу...",
        warn = "УВАГА!\nСніг > 1000 може викликати\nСИЛЬНІ ЛАГИ. Ви впевнені?", yes = "Згоден", no = "Скасувати",
        
        desc_aim = "Затисни клавішу, щоб камера наводилася на найближчу ціль.",
        desc_aim_fov = "Радіус (у пікселях) навколо центру екрана, де шукається ціль.",
        desc_smooth = "Плавність наведення. Чим менше значення, тим різкіше аім.",
        desc_part = "Обери частину тіла для наведення (Голова, Торс).",
        desc_fov = "Змінює стандартний кут огляду камери (FOV).",
        desc_speed = "Збільшує швидкість пересування вашого персонажа.",
        desc_speed_val = "Налаштування значення швидкості (WalkSpeed).",
        desc_jump = "Збільшує висоту стрибка вашого персонажа.",
        desc_jump_val = "Налаштування значення висоти стрибка (JumpPower).",
        desc_wh = "Підсвічує гравців крізь стіни (WallHack).",
        desc_noclip = "Дозволяє проходити крізь стіни (Noclip).",
        desc_rejoin = "Перезайти на поточний сервер.",
        desc_srv_small = "Перейти на сервер з найменшою кількістю гравців.",
        desc_srv_med = "Перейти на сервер із середнім онлайном (~15 осіб).",
        desc_srv_large = "Перейти на сервер з максимальним онлайном.",
        desc_snow = "Вмикає інтерактивний сніг, який лягає на меню.",
        desc_snow_amt = "Кількість сніжинок. Більше 1000 може викликати лаги!",
        desc_sens = "Наскільки сильно потрібно труснути меню, щоб здути сніг.",
        desc_bg_snow = "Вмикає фоновий сніг, який пролітає крізь меню.",
        desc_bg_amt = "Кількість фонових сніжинок."
    }
}

local L = locales[cfg.lang]
local aiming = false
local drag = nil
local rebinding = false
local aimFovHover = false
local warningOpen = false
local hoverThread = nil
local currentHoveredDesc = nil

-- ================= СНЕГ =================
local snowGui = Instance.new("ScreenGui")
snowGui.ResetOnSpawn = false
snowGui.IgnoreGuiInset = true
snowGui.DisplayOrder = 20
snowGui.Parent = plr:WaitForChild("PlayerGui")

local snowContainer = Instance.new("Frame")
snowContainer.Size = UDim2.new(1, 0, 1, 0)
snowContainer.BackgroundTransparency = 1
snowContainer.Active = false
snowContainer.Parent = snowGui

-- ================= МЕНЮ =================
local menuGui = Instance.new("ScreenGui")
menuGui.ResetOnSpawn = false
menuGui.IgnoreGuiInset = true
menuGui.DisplayOrder = 10
menuGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
menuGui.Parent = plr:WaitForChild("PlayerGui")

local fovCircle = Instance.new("Frame")
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
fovCircle.Size = UDim2.new(0, cfg.aimFov * 2, 0, cfg.aimFov * 2)
fovCircle.BackgroundTransparency = 1
fovCircle.BorderSizePixel = 0
fovCircle.Visible = false
fovCircle.ZIndex = 0
fovCircle.Parent = menuGui

local fcCorner = Instance.new("UICorner")
fcCorner.CornerRadius = UDim.new(1, 0)
fcCorner.Parent = fovCircle

local fcStroke = Instance.new("UIStroke")
fcStroke.Color = Color3.fromRGB(255, 255, 255)
fcStroke.Thickness = 1.5
fcStroke.Transparency = 0.25
fcStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
fcStroke.Parent = fovCircle

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 420, 0, 390)
main.Position = UDim2.new(0, 15, 0, 50)
main.BackgroundColor3 = Color3.fromRGB(35, 40, 45)
main.BorderColor3 = Color3.fromRGB(60, 70, 80)
main.BorderSizePixel = 1
main.ZIndex = 3
main.ClipsDescendants = true
main.Visible = false 
main.Parent = menuGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 6)
mainCorner.Parent = main

local uiScale = Instance.new("UIScale")
uiScale.Scale = 1
uiScale.Parent = main

local hdr = Instance.new("TextLabel")
hdr.Size = UDim2.new(1, 0, 0, 25)
hdr.BackgroundColor3 = Color3.fromRGB(160, 50, 60)
hdr.BorderSizePixel = 0
hdr.Text = L.title
hdr.TextColor3 = Color3.fromRGB(240, 240, 240)
hdr.Font = Enum.Font.Code
hdr.TextSize = 14
hdr.Active = true
hdr.ZIndex = 4
hdr.Parent = main

local hdrCorner = Instance.new("UICorner")
hdrCorner.CornerRadius = UDim.new(0, 6)
hdrCorner.Parent = hdr

local hdrCover = Instance.new("Frame")
hdrCover.Size = UDim2.new(1, 0, 0, 10)
hdrCover.Position = UDim2.new(0, 0, 1, -10)
hdrCover.BackgroundColor3 = Color3.fromRGB(160, 50, 60)
hdrCover.BorderSizePixel = 0
hdrCover.ZIndex = 4
hdrCover.Parent = hdr

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 25)
closeBtn.Position = UDim2.new(1, -22, 0, 0)
closeBtn.BackgroundTransparency = 1
closeBtn.BorderSizePixel = 0
closeBtn.Text = "x"
closeBtn.TextColor3 = Color3.fromRGB(240, 240, 240)
closeBtn.Font = Enum.Font.Code
closeBtn.TextSize = 16
closeBtn.ZIndex = 5
closeBtn.Parent = hdr

local resizeHandle = Instance.new("TextButton")
resizeHandle.Size = UDim2.new(0, 15, 0, 15)
resizeHandle.Position = UDim2.new(1, -15, 1, -15)
resizeHandle.BackgroundColor3 = Color3.fromRGB(160, 50, 60)
resizeHandle.BackgroundTransparency = 0.5
resizeHandle.Text = ""
resizeHandle.ZIndex = 4
resizeHandle.Parent = main

-- ================= ВКЛАДКИ (3 ШТУКИ) =================
local btnMainTab = Instance.new("TextButton")
btnMainTab.Size = UDim2.new(0, 140, 0, 25)
btnMainTab.Position = UDim2.new(0, 0, 0, 25)
btnMainTab.BackgroundColor3 = Color3.fromRGB(160, 50, 60)
btnMainTab.BorderSizePixel = 1
btnMainTab.BorderColor3 = Color3.fromRGB(60, 70, 80)
btnMainTab.Text = L.tab_main
btnMainTab.TextColor3 = Color3.fromRGB(240, 240, 240)
btnMainTab.Font = Enum.Font.Code
btnMainTab.TextSize = 12
btnMainTab.TextScaled = true
btnMainTab.ZIndex = 4
btnMainTab.Parent = main

local btnSnowTab = Instance.new("TextButton")
btnSnowTab.Size = UDim2.new(0, 140, 0, 25)
btnSnowTab.Position = UDim2.new(0, 140, 0, 25)
btnSnowTab.BackgroundColor3 = Color3.fromRGB(45, 55, 60)
btnSnowTab.BorderSizePixel = 1
btnSnowTab.BorderColor3 = Color3.fromRGB(60, 70, 80)
btnSnowTab.Text = L.tab_snow
btnSnowTab.TextColor3 = Color3.fromRGB(240, 240, 240)
btnSnowTab.Font = Enum.Font.Code
btnSnowTab.TextSize = 12
btnSnowTab.TextScaled = true
btnSnowTab.ZIndex = 4
btnSnowTab.Parent = main

local btnLangTab = Instance.new("TextButton")
btnLangTab.Size = UDim2.new(0, 140, 0, 25)
btnLangTab.Position = UDim2.new(0, 280, 0, 25)
btnLangTab.BackgroundColor3 = Color3.fromRGB(45, 55, 60)
btnLangTab.BorderSizePixel = 1
btnLangTab.BorderColor3 = Color3.fromRGB(60, 70, 80)
btnLangTab.Text = L.tab_lang
btnLangTab.TextColor3 = Color3.fromRGB(240, 240, 240)
btnLangTab.Font = Enum.Font.Code
btnLangTab.TextSize = 12
btnLangTab.TextScaled = true
btnLangTab.ZIndex = 4
btnLangTab.Parent = main

local page1 = Instance.new("Frame")
page1.Size = UDim2.new(1, 0, 1, -50)
page1.Position = UDim2.new(0, 0, 0, 50)
page1.BackgroundTransparency = 1
page1.ZIndex = 3
page1.Parent = main

local page2 = Instance.new("Frame")
page2.Size = UDim2.new(1, 0, 1, -50)
page2.Position = UDim2.new(0, 0, 0, 50)
page2.BackgroundTransparency = 1
page2.Visible = false
page2.ZIndex = 3
page2.Parent = main

local page3 = Instance.new("Frame")
page3.Size = UDim2.new(1, 0, 1, -50)
page3.Position = UDim2.new(0, 0, 0, 50)
page3.BackgroundTransparency = 1
page3.Visible = false
page3.ZIndex = 3
page3.Parent = main

local function switchTab(activeBtn, pageToShow)
    page1.Visible = false
    page2.Visible = false
    page3.Visible = false
    pageToShow.Visible = true
    
    btnMainTab.BackgroundColor3 = Color3.fromRGB(45, 55, 60)
    btnSnowTab.BackgroundColor3 = Color3.fromRGB(45, 55, 60)
    btnLangTab.BackgroundColor3 = Color3.fromRGB(45, 55, 60)
    
    activeBtn.BackgroundColor3 = Color3.fromRGB(160, 50, 60)
    
    if hoverThread then task.cancel(hoverThread) end
    tooltip.Visible = false
end

btnMainTab.MouseButton1Click:Connect(function() switchTab(btnMainTab, page1) end)
btnSnowTab.MouseButton1Click:Connect(function() switchTab(btnSnowTab, page2) end)
btnLangTab.MouseButton1Click:Connect(function() switchTab(btnLangTab, page3) end)

-- ================= СИСТЕМА ПОДСКАЗОК (TOOLTIPS) =================
local tooltip = Instance.new("TextLabel")
tooltip.Size = UDim2.new(0, 220, 0, 40)
tooltip.BackgroundColor3 = Color3.fromRGB(20, 25, 30)
tooltip.BorderColor3 = Color3.fromRGB(80, 90, 100)
tooltip.BorderSizePixel = 1
tooltip.TextColor3 = Color3.fromRGB(220, 230, 240)
tooltip.Font = Enum.Font.Code
tooltip.TextSize = 11
tooltip.TextWrapped = true
tooltip.TextXAlignment = Enum.TextXAlignment.Left
tooltip.TextYAlignment = Enum.TextYAlignment.Top
tooltip.Visible = false
tooltip.ZIndex = 100
tooltip.Parent = menuGui

local tCorner = Instance.new("UICorner")
tCorner.CornerRadius = UDim.new(0, 4)
tCorner.Parent = tooltip

local tPad = Instance.new("UIPadding")
tPad.PaddingTop = UDim.new(0, 4)
tPad.PaddingBottom = UDim.new(0, 4)
tPad.PaddingLeft = UDim.new(0, 6)
tPad.PaddingRight = UDim.new(0, 6)
tPad.Parent = tooltip

local function setupTooltip(guiObject, descKey)
    guiObject.MouseEnter:Connect(function()
        if hoverThread then task.cancel(hoverThread) end
        currentHoveredDesc = descKey
        if descKey and L[descKey] then
            hoverThread = task.delay(0.5, function()
                local mouse = UIS:GetMouseLocation()
                tooltip.Position = UDim2.fromOffset(mouse.X + 15, mouse.Y + 15)
                tooltip.Text = L[descKey]
                tooltip.Visible = true
            end)
        end
    end)
    
    guiObject.MouseLeave:Connect(function()
        if hoverThread then task.cancel(hoverThread) end
        tooltip.Visible = false
        currentHoveredDesc = nil
    end)
end

UIS.InputChanged:Connect(function(i)
    if tooltip.Visible and i.UserInputType == Enum.UserInputType.MouseMovement then
        local mouse = UIS:GetMouseLocation()
        local clampX = math.min(mouse.X + 15, workspace.CurrentCamera.ViewportSize.X - tooltip.AbsoluteSize.X - 10)
        local clampY = math.min(mouse.Y + 15, workspace.CurrentCamera.ViewportSize.Y - tooltip.AbsoluteSize.Y - 10)
        tooltip.Position = UDim2.fromOffset(clampX, clampY)
    end
end)

-- ================= ПРЕДУПРЕЖДЕНИЕ =================
local warningFrame = Instance.new("Frame")
warningFrame.Size = UDim2.new(0, 320, 0, 140)
warningFrame.Position = UDim2.new(0.5, -160, 0.5, -70)
warningFrame.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
warningFrame.BorderSizePixel = 2
warningFrame.BorderColor3 = Color3.fromRGB(255, 100, 100)
warningFrame.Visible = false
warningFrame.ZIndex = 10
warningFrame.Parent = main
Instance.new("UICorner", warningFrame).CornerRadius = UDim.new(0, 6)

local warnText = Instance.new("TextLabel")
warnText.Size = UDim2.new(1, -20, 0.6, 0)
warnText.Position = UDim2.new(0, 10, 0, 10)
warnText.BackgroundTransparency = 1
warnText.Text = L.warn
warnText.TextColor3 = Color3.fromRGB(255, 255, 255)
warnText.Font = Enum.Font.Code
warnText.TextSize = 14
warnText.ZIndex = 11
warnText.Parent = warningFrame

local btnYes = Instance.new("TextButton")
btnYes.Size = UDim2.new(0, 130, 0, 30)
btnYes.Position = UDim2.new(0, 15, 0.7, 0)
btnYes.BackgroundColor3 = Color3.fromRGB(40, 150, 60)
btnYes.Text = L.yes
btnYes.TextColor3 = Color3.fromRGB(255, 255, 255)
btnYes.Font = Enum.Font.Code
btnYes.ZIndex = 11
btnYes.Parent = warningFrame
Instance.new("UICorner", btnYes).CornerRadius = UDim.new(0, 6)

local btnNo = Instance.new("TextButton")
btnNo.Size = UDim2.new(0, 130, 0, 30)
btnNo.Position = UDim2.new(1, -145, 0.7, 0)
btnNo.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
btnNo.Text = L.no
btnNo.TextColor3 = Color3.fromRGB(255, 255, 255)
btnNo.Font = Enum.Font.Code
btnNo.ZIndex = 11
btnNo.Parent = warningFrame
Instance.new("UICorner", btnNo).CornerRadius = UDim.new(0, 6)

-- ================= ЭКРАН ВЫБОРА ЯЗЫКА (SPLASH) =================
local splash = Instance.new("Frame")
splash.Size = UDim2.new(0, 300, 0, 200)
splash.Position = UDim2.new(0.5, -150, 0.5, -100)
splash.BackgroundColor3 = Color3.fromRGB(35, 40, 45)
splash.BorderColor3 = Color3.fromRGB(60, 70, 80)
splash.BorderSizePixel = 1
splash.ZIndex = 50
splash.Parent = menuGui
Instance.new("UICorner", splash).CornerRadius = UDim.new(0, 6)

local splashTitle = Instance.new("TextLabel")
splashTitle.Size = UDim2.new(1, 0, 0, 30)
splashTitle.Position = UDim2.new(0, 0, 0, 10)
splashTitle.BackgroundTransparency = 1
splashTitle.Text = "Выберите язык / Select language"
splashTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
splashTitle.Font = Enum.Font.Code
splashTitle.TextSize = 14
splashTitle.ZIndex = 51
splashTitle.Parent = splash

local btnSplashRU = Instance.new("TextButton")
btnSplashRU.Size = UDim2.new(0, 240, 0, 30)
btnSplashRU.Position = UDim2.new(0, 30, 0, 50)
btnSplashRU.BackgroundColor3 = Color3.fromRGB(50, 60, 65)
btnSplashRU.BorderColor3 = Color3.fromRGB(80, 90, 100)
btnSplashRU.BorderSizePixel = 1
btnSplashRU.Text = "Русский (RU)"
btnSplashRU.TextColor3 = Color3.fromRGB(240, 240, 240)
btnSplashRU.Font = Enum.Font.Code
btnSplashRU.TextSize = 14
btnSplashRU.ZIndex = 51
btnSplashRU.Parent = splash
Instance.new("UICorner", btnSplashRU).CornerRadius = UDim.new(0, 6)

local btnSplashEN = Instance.new("TextButton")
btnSplashEN.Size = UDim2.new(0, 240, 0, 30)
btnSplashEN.Position = UDim2.new(0, 30, 0, 90)
btnSplashEN.BackgroundColor3 = Color3.fromRGB(50, 60, 65)
btnSplashEN.BorderColor3 = Color3.fromRGB(80, 90, 100)
btnSplashEN.BorderSizePixel = 1
btnSplashEN.Text = "English (EN)"
btnSplashEN.TextColor3 = Color3.fromRGB(240, 240, 240)
btnSplashEN.Font = Enum.Font.Code
btnSplashEN.TextSize = 14
btnSplashEN.ZIndex = 51
btnSplashEN.Parent = splash
Instance.new("UICorner", btnSplashEN).CornerRadius = UDim.new(0, 6)

local btnSplashUA = Instance.new("TextButton")
btnSplashUA.Size = UDim2.new(0, 240, 0, 30)
btnSplashUA.Position = UDim2.new(0, 30, 0, 130)
btnSplashUA.BackgroundColor3 = Color3.fromRGB(50, 60, 65)
btnSplashUA.BorderColor3 = Color3.fromRGB(80, 90, 100)
btnSplashUA.BorderSizePixel = 1
btnSplashUA.Text = "Українська (UA)"
btnSplashUA.TextColor3 = Color3.fromRGB(240, 240, 240)
btnSplashUA.Font = Enum.Font.Code
btnSplashUA.TextSize = 14
btnSplashUA.ZIndex = 51
btnSplashUA.Parent = splash
Instance.new("UICorner", btnSplashUA).CornerRadius = UDim.new(0, 6)

-- ================= ПЕРЕТАСКИВАНИЕ И МАСШТАБ =================
local dragging, dragStart, startPos
local resizing, resizeStart, startScale

hdr.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

resizeHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        resizing = true
        resizeStart = input.Position
        startScale = uiScale.Scale
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then resizing = false end
        end)
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    elseif resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - resizeStart
        local newScale = startScale + (delta.X / 420)
        uiScale.Scale = math.clamp(newScale, 0.8, 1.8)
    end
end)

-- ================= ХЕЛПЕРЫ =================
local function btn(parent, x, y, w, txt, descKey)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, w, 0, 26)
    b.Position = UDim2.new(0, x, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(50, 60, 65)
    b.BorderColor3 = Color3.fromRGB(80, 90, 100)
    b.BorderSizePixel = 1
    b.Text = txt
    b.TextColor3 = Color3.fromRGB(240, 240, 240)
    b.Font = Enum.Font.Code
    b.TextSize = 13
    b.TextTruncate = Enum.TextTruncate.AtEnd
    b.ZIndex = 4
    b.Parent = parent
    
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 6)
    c.Parent = b
    
    if descKey then
        setupTooltip(b, descKey)
    end
    return b
end

local function lbl(parent, x, y, w, txt, descKey)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(0, w, 0, 14)
    l.Position = UDim2.new(0, x, 0, y)
    l.BackgroundTransparency = 1
    l.Text = txt
    l.TextColor3 = Color3.fromRGB(200, 210, 220)
    l.Font = Enum.Font.Code
    l.TextSize = 12
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextTruncate = Enum.TextTruncate.AtEnd
    l.ZIndex = 4
    l.Parent = parent
    
    if descKey then
        setupTooltip(l, descKey)
    end
    return l
end

local allSliders = {}

local function ytSlider(parent, x, y, w, key, min, max, init, cb, onHover, isSnow)
    local l = lbl(parent, x, y, w, L[key] .. tostring(init))
    table.insert(allSliders, {label = l, key = key, getValue = function() return init end})

    local cont = Instance.new("Frame")
    cont.Size = UDim2.new(0, w, 0, 20)
    cont.Position = UDim2.new(0, x, 0, y + 16)
    cont.BackgroundTransparency = 1
    cont.ClipsDescendants = false
    cont.ZIndex = 4
    cont.Parent = parent

    local track = Instance.new("Frame")
    track.Size = UDim2.new(1, 0, 0, 3)
    track.Position = UDim2.new(0, 0, 0.5, 0)
    track.AnchorPoint = Vector2.new(0, 0.5)
    track.BackgroundColor3 = Color3.fromRGB(40, 45, 50)
    track.BorderSizePixel = 0
    track.ZIndex = 4
    track.Parent = cont
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(100, 180, 130)
    fill.BorderSizePixel = 0
    fill.ZIndex = 4
    fill.Parent = track

    local thumb = Instance.new("Frame")
    thumb.Size = UDim2.new(0, 0, 0, 0)
    thumb.AnchorPoint = Vector2.new(0.5, 0.5)
    thumb.Position = UDim2.new(0, 0, 0.5, 0)
    thumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    thumb.BorderSizePixel = 0
    thumb.ZIndex = 4
    thumb.Parent = track
    Instance.new("UICorner", thumb).CornerRadius = UDim.new(1, 0)

    local pct = (init - min) / (max - min)
    fill.Size = UDim2.new(pct, 0, 1, 0)
    thumb.Position = UDim2.new(pct, 0, 0.5, 0)
    
    local currentVal = init
    allSliders[#allSliders].getValue = function() return currentVal end

    local function hover(on)
        local th = on and 5 or 3
        local sz = on and 12 or 0
        TweenService:Create(track, TweenInfo.new(0.15), {Size = UDim2.new(1, 0, 0, th)}):Play()
        TweenService:Create(thumb, TweenInfo.new(0.15), {Size = UDim2.new(0, sz, 0, sz)}):Play()
    end

    cont.MouseEnter:Connect(function()
        hover(true)
        if onHover then onHover(true) end
    end)
    cont.MouseLeave:Connect(function()
        if drag and drag.cont == cont then return end
        hover(false)
        if onHover then onHover(false) end
    end)

    cont.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = {cont = cont, fill = fill, thumb = thumb, track = track,
                    min = min, max = max, cb = cb, l = l, key = key, isSnow = isSnow}
            hover(true)
            local rx = UIS:GetMouseLocation().X - track.AbsolutePosition.X
            local p = math.clamp(rx / track.AbsoluteSize.X, 0, 1)
            local v = math.floor(min + (max - min) * p + 0.5)
            
            if drag.isSnow and v > 1000 and not cfg.allowHighSnow then
                v = 1000
                p = (1000 - min) / (max - min)
                if not warningOpen then
                    warningOpen = true
                    warningFrame.Visible = true
                end
            end
            
            fill.Size = UDim2.new(p, 0, 1, 0)
            thumb.Position = UDim2.new(p, 0, 0.5, 0)
            cb(v)
            currentVal = v
            l.Text = L[key] .. v
        end
    end)
    
    setupTooltip(l, "desc_" .. key)
    setupTooltip(cont, "desc_" .. key)
end

-- ================= СТРАНИЦА 1 =================
local keyBtn = btn(page1, 15, 5, 190, L.aim .. cfg.aimKey.Name .. "]", "desc_aim")
keyBtn.MouseButton1Click:Connect(function()
    rebinding = true
    aiming = false
    keyBtn.Text = L.press_key
    keyBtn.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
end)

ytSlider(page1, 15, 35, 190, "aim_fov", 20, 400, cfg.aimFov, function(v)
    cfg.aimFov = v
    fovCircle.Size = UDim2.new(0, v * 2, 0, v * 2)
end, function(h) aimFovHover = h end)

ytSlider(page1, 15, 75, 190, "smooth", 1, 100, math.floor(cfg.smooth * 100), function(v)
    cfg.smooth = v / 100
end)

local partLbl = lbl(page1, 15, 115, 190, L.part .. cfg.part, "desc_part")
partLbl.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        local t = {"Head", "Torso", "HumanoidRootPart"}
        local n = table.find(t, cfg.part) or 1
        cfg.part = t[(n % #t) + 1]
        partLbl.Text = L.part .. cfg.part
    end
end)

ytSlider(page1, 15, 135, 190, "fov", 30, 120, cfg.fov, function(v)
    cfg.fov = v
    cfg.fovLock = true
end)

local spdBtn = btn(page1, 15, 175, 190, L.speed .. L.off, "desc_speed")
ytSlider(page1, 15, 205, 190, "speed_val", 16, 200, cfg.spdval, function(v)
    cfg.spdval = v
    if cfg.spd then
        local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
        if h then h.WalkSpeed = v end
    end
end)

local jmpBtn = btn(page1, 15, 245, 190, L.jump .. L.off, "desc_jump")
ytSlider(page1, 15, 275, 190, "jump_val", 50, 500, cfg.jmpval, function(v)
    cfg.jmpval = v
    if cfg.jmp then
        local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
        if h then h.JumpPower = v end
    end
end)

local whBtn = btn(page1, 15, 315, 190, L.wh .. L.off, "desc_wh")
local rejoinBtn = btn(page1, 215, 5, 190, L.rejoin, "desc_rejoin")
local smallBtn = btn(page1, 215, 35, 190, L.srv_small, "desc_srv_small")
local medBtn = btn(page1, 215, 65, 190, L.srv_med, "desc_srv_med")
local largeBtn = btn(page1, 215, 95, 190, L.srv_large, "desc_srv_large")
local noclipBtn = btn(page1, 215, 135, 190, L.noclip .. L.off, "desc_noclip") -- НОВАЯ КНОПКА

-- ================= СТРАНИЦА 2 =================
local snowBtn = btn(page2, 15, 5, 190, L.snow .. L.off, "desc_snow")
ytSlider(page2, 15, 35, 190, "snow_amt", 10, 2000, cfg.snowAmount, function(v)
    cfg.snowAmount = v
end, nil, true)

ytSlider(page2, 15, 75, 190, "sens", 5, 100, cfg.snowSens, function(v)
    cfg.snowSens = v
end)

local snowHint = lbl(page2, 15, 115, 190, L.snow_hint)
snowHint.TextSize = 10

local bgSnowBtn = btn(page2, 215, 5, 190, L.bg_snow .. L.off, "desc_bg_snow")
ytSlider(page2, 215, 35, 190, "bg_amt", 10, 2000, cfg.bgSnowAmount, function(v)
    cfg.bgSnowAmount = v
end, nil, true)
local bgHint = lbl(page2, 215, 75, 190, L.bg_hint)
bgHint.TextSize = 10

-- ================= СТРАНИЦА 3 =================
local btnRU = btn(page3, 115, 25, 190, "Русский (RU)")
local btnEN = btn(page3, 115, 65, 190, "English (EN)")
local btnUA = btn(page3, 115, 105, 190, "Українська (UA)")

-- ================= ОБНОВЛЕНИЕ ЯЗЫКА =================
local function updateLanguage(newLang)
    cfg.lang = newLang
    L = locales[newLang]
    
    hdr.Text = L.title
    btnMainTab.Text = L.tab_main
    btnSnowTab.Text = L.tab_snow
    btnLangTab.Text = L.tab_lang
    
    keyBtn.Text = L.aim .. cfg.aimKey.Name .. "]"
    partLbl.Text = L.part .. cfg.part
    spdBtn.Text = L.speed .. (cfg.spd and L.on or L.off)
    jmpBtn.Text = L.jump .. (cfg.jmp and L.on or L.off)
    whBtn.Text = L.wh .. (cfg.wh and L.on or L.off)
    noclipBtn.Text = L.noclip .. (cfg.noclip and L.on or L.off)
    rejoinBtn.Text = L.rejoin
    smallBtn.Text = L.srv_small
    medBtn.Text = L.srv_med
    largeBtn.Text = L.srv_large
    
    snowBtn.Text = L.snow .. (cfg.snow and L.on or L.off)
    bgSnowBtn.Text = L.bg_snow .. (cfg.bgSnow and L.on or L.off)
    snowHint.Text = L.snow_hint
    bgHint.Text = L.bg_hint
    
    warnText.Text = L.warn
    btnYes.Text = L.yes
    btnNo.Text = L.no
    
    for _, s in ipairs(allSliders) do
        s.label.Text = L[s.key] .. tostring(s.getValue())
    end
end

local function startMainMenu()
    splash.Visible = false
    main.Visible = true
end

btnSplashRU.MouseButton1Click:Connect(function() updateLanguage("ru"); startMainMenu() end)
btnSplashEN.MouseButton1Click:Connect(function() updateLanguage("en"); startMainMenu() end)
btnSplashUA.MouseButton1Click:Connect(function() updateLanguage("ua"); startMainMenu() end)

btnRU.MouseButton1Click:Connect(function() updateLanguage("ru") end)
btnEN.MouseButton1Click:Connect(function() updateLanguage("en") end)
btnUA.MouseButton1Click:Connect(function() updateLanguage("ua") end)

-- ================= ПУЛЛЫ СНЕЖИНОК =================
local flakes = {}
for i = 1, 2000 do
    local f = Instance.new("Frame")
    local sz = math.random(2, 4)
    f.Size = UDim2.fromOffset(sz, sz)
    f.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    f.BackgroundTransparency = math.random(20, 60) / 100
    f.BorderSizePixel = 0
    f.Visible = false
    f.Active = false
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(1, 0)
    c.Parent = f
    f.Parent = snowContainer
    
    table.insert(flakes, {
        frame = f, x = 0, y = 0, lastX = -1000, lastY = -1000,
        vx = 0, vy = 0, sway = math.random() * 10, size = sz, active = false, stuck = false, offsetX = 0
    })
end

local bgFlakes = {}
for i = 1, 2000 do
    local f = Instance.new("Frame")
    local sz = math.random(2, 4)
    f.Size = UDim2.fromOffset(sz, sz)
    f.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    f.BackgroundTransparency = math.random(40, 80) / 100
    f.BorderSizePixel = 0
    f.Visible = false
    f.Active = false
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(1, 0)
    c.Parent = f
    f.Parent = snowContainer
    
    table.insert(bgFlakes, {
        frame = f, x = 0, y = 0, lastX = -1000, lastY = -1000,
        vy = 0, sway = math.random() * 10, size = sz, active = false
    })
end

-- ================= ТОГГЛЫ =================
local function toggleSpd()
    cfg.spd = not cfg.spd
    spdBtn.Text = L.speed .. (cfg.spd and L.on or L.off)
    spdBtn.BackgroundColor3 = cfg.spd and Color3.fromRGB(70, 160, 90) or Color3.fromRGB(50, 60, 65)
    local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = cfg.spd and cfg.spdval or 16 end
end

local function toggleJmp()
    cfg.jmp = not cfg.jmp
    jmpBtn.Text = L.jump .. (cfg.jmp and L.on or L.off)
    jmpBtn.BackgroundColor3 = cfg.jmp and Color3.fromRGB(70, 160, 90) or Color3.fromRGB(50, 60, 65)
    local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
    if h then
        if cfg.jmp then h.UseJumpPower = true; h.JumpPower = cfg.jmpval
        else h.JumpPower = 50 end
    end
end

local function clearWH()
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character then
            local hl = p.Character:FindFirstChild("whl")
            if hl then hl:Destroy() end
        end
    end
end

local function toggleWh()
    cfg.wh = not cfg.wh
    whBtn.Text = L.wh .. (cfg.wh and L.on or L.off)
    whBtn.BackgroundColor3 = cfg.wh and Color3.fromRGB(70, 160, 90) or Color3.fromRGB(50, 60, 65)
    if cfg.wh then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= plr and p.Character then
                if not p.Character:FindFirstChild("whl") then
                    local hl = Instance.new("Highlight")
                    hl.Name = "whl"
                    hl.FillColor = Color3.fromRGB(255, 60, 60)
                    hl.FillTransparency = 0.5
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    hl.Parent = p.Character
                end
            end
        end
    else
        clearWH()
    end
end

local function toggleNoclip()
    cfg.noclip = not cfg.noclip
    noclipBtn.Text = L.noclip .. (cfg.noclip and L.on or L.off)
    noclipBtn.BackgroundColor3 = cfg.noclip and Color3.fromRGB(70, 160, 90) or Color3.fromRGB(50, 60, 65)
end

local function toggleSnow()
    cfg.snow = not cfg.snow
    snowBtn.Text = L.snow .. (cfg.snow and L.on or L.off)
    snowBtn.BackgroundColor3 = cfg.snow and Color3.fromRGB(200, 60, 60) or Color3.fromRGB(50, 60, 65)
    
    if cfg.snow then
        for i, f in ipairs(flakes) do
            if i <= cfg.snowAmount then
                f.x = math.random() * snowContainer.AbsoluteSize.X
                f.y = -math.random() * 500
                f.vx = 0
                f.vy = math.random(20, 100)
                f.frame.Visible = true
                f.active = true
                f.stuck = false
                f.lastX = -1000
                f.lastY = -1000
            end
        end
    else
        for _, f in ipairs(flakes) do
            f.frame.Visible = false
            f.active = false
        end
    end
end

local function toggleBgSnow()
    cfg.bgSnow = not cfg.bgSnow
    bgSnowBtn.Text = L.bg_snow .. (cfg.bgSnow and L.on or L.off)
    bgSnowBtn.BackgroundColor3 = cfg.bgSnow and Color3.fromRGB(70, 160, 90) or Color3.fromRGB(50, 60, 65)
    
    if cfg.bgSnow then
        for i, f in ipairs(bgFlakes) do
            if i <= cfg.bgSnowAmount then
                f.x = math.random() * snowContainer.AbsoluteSize.X
                f.y = math.random() * snowContainer.AbsoluteSize.Y
                f.vy = math.random(30, 100)
                f.frame.Visible = true
                f.active = true
                f.lastX = -1000
                f.lastY = -1000
            end
        end
    else
        for _, f in ipairs(bgFlakes) do
            f.frame.Visible = false
            f.active = false
        end
    end
end

spdBtn.MouseButton1Click:Connect(toggleSpd)
jmpBtn.MouseButton1Click:Connect(toggleJmp)
whBtn.MouseButton1Click:Connect(toggleWh)
noclipBtn.MouseButton1Click:Connect(toggleNoclip)
snowBtn.MouseButton1Click:Connect(toggleSnow)
bgSnowBtn.MouseButton1Click:Connect(toggleBgSnow)

btnYes.MouseButton1Click:Connect(function()
    cfg.allowHighSnow = true
    warningOpen = false
    warningFrame.Visible = false
end)

btnNo.MouseButton1Click:Connect(function()
    cfg.allowHighSnow = false
    warningOpen = false
    warningFrame.Visible = false
    cfg.snowAmount = math.min(cfg.snowAmount, 1000)
    cfg.bgSnowAmount = math.min(cfg.bgSnowAmount, 1000)
end)

-- ================= ВВОД =================
UIS.InputBegan:Connect(function(i, gp)
    if rebinding then
        if i.KeyCode == Enum.KeyCode.Escape then
            rebinding = false
            keyBtn.Text = L.aim .. cfg.aimKey.Name .. "]"
            keyBtn.BackgroundColor3 = Color3.fromRGB(50, 60, 65)
            return
        end
        if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode ~= Enum.KeyCode.Unknown then
            cfg.aimKey = i.KeyCode
            keyBtn.Text = L.aim .. i.KeyCode.Name .. "]"
            keyBtn.BackgroundColor3 = Color3.fromRGB(50, 60, 65)
            rebinding = false
        end
        return
    end

    if gp or not cfg.active then return end

    if i.KeyCode == cfg.aimKey then
        aiming = true
        keyBtn.BackgroundColor3 = Color3.fromRGB(70, 160, 90)
    elseif i.KeyCode == Enum.KeyCode.Q then
        toggleSpd()
    elseif i.KeyCode == Enum.KeyCode.F then
        toggleJmp()
    elseif i.KeyCode == Enum.KeyCode.X then
        toggleWh()
    elseif i.KeyCode == Enum.KeyCode.V then
        toggleNoclip()
    end
end)

UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        if drag then
            TweenService:Create(drag.track, TweenInfo.new(0.15), {Size = UDim2.new(1, 0, 0, 3)}):Play()
            TweenService:Create(drag.thumb, TweenInfo.new(0.15), {Size = UDim2.new(0, 0, 0, 0)}):Play()
        end
        drag = nil
    end
    
    if i.KeyCode == cfg.aimKey then
        aiming = false
        if not rebinding then
            keyBtn.BackgroundColor3 = Color3.fromRGB(50, 60, 65)
        end
    end
end)

UIS.InputChanged:Connect(function(i)
    if drag and i.UserInputType == Enum.UserInputType.MouseMovement then
        local rx = UIS:GetMouseLocation().X - drag.track.AbsolutePosition.X
        local p = math.clamp(rx / drag.track.AbsoluteSize.X, 0, 1)
        local v = math.floor(drag.min + (drag.max - drag.min) * p + 0.5)
        
        if drag.isSnow and v > 1000 and not cfg.allowHighSnow then
            v = 1000
            p = (1000 - drag.min) / (drag.max - drag.min)
            if not warningOpen then
                warningOpen = true
                warningFrame.Visible = true
            end
        end
        
        drag.fill.Size = UDim2.new(p, 0, 1, 0)
        drag.thumb.Position = UDim2.new(p, 0, 0.5, 0)
        drag.cb(v)
        drag.l.Text = L[drag.key] .. v
    end
end)

-- ================= ОСНОВНЫЕ ЦИКЛЫ =================
RunService.RenderStepped:Connect(function()
    -- ЛОГИКА NOCLIP (Постоянно выключает коллизию)
    if cfg.noclip and plr.Character then
        for _, v in ipairs(plr.Character:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide then
                v.CanCollide = false
            end
        end
    end

    if not cfg.active then
        fovCircle.Visible = false
        return
    end

    fovCircle.Visible = aiming or aimFovHover
    local cam = workspace.CurrentCamera
    if cam then
        if cfg.fovLock and cam.FieldOfView ~= cfg.fov then
            cam.FieldOfView = cfg.fov
        end

        if aiming then
            local cen = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
            local best, bd = nil, cfg.aimFov

            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= plr and p.Character then
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    local tgt = p.Character:FindFirstChild(cfg.part) or p.Character:FindFirstChild("HumanoidRootPart")
                    if hum and hum.Health > 0 and tgt then
                        local sp, on = cam:WorldToViewportPoint(tgt.Position)
                        if on and sp.Z > 0 then
                            local d = (Vector2.new(sp.X, sp.Y) - cen).Magnitude
                            if d < bd then bd = d; best = tgt end
                        end
                    end
                end
            end
            if best then
                local want = CFrame.lookAt(cam.CFrame.Position, best.Position)
                cam.CFrame = cam.CFrame:Lerp(want, cfg.smooth)
            end
        end
    end
end)

local lastWinX, lastWinY = main.AbsolutePosition.X, main.AbsolutePosition.Y

RunService.Heartbeat:Connect(function(dt)
    if not cfg.active or (not cfg.snow and not cfg.bgSnow) then return end
    
    local baseX = snowContainer.AbsolutePosition.X
    local baseY = snowContainer.AbsolutePosition.Y
    
    local winX = main.AbsolutePosition.X - baseX
    local winY = main.AbsolutePosition.Y - baseY
    local winW = main.AbsoluteSize.X
    local winH = main.AbsoluteSize.Y
    
    local deltaX = winX - lastWinX
    local deltaY = winY - lastWinY
    lastWinX, lastWinY = winX, winY
    
    local isShaking = math.abs(deltaX) > cfg.snowSens 
    
    local screenW = snowContainer.AbsoluteSize.X
    local screenH = snowContainer.AbsoluteSize.Y
    if screenW == 0 or screenH == 0 then return end

    if cfg.snow then
        for i, f in ipairs(flakes) do
            if i > cfg.snowAmount then
                if f.frame.Visible then
                    f.frame.Visible = false
                    f.active = false
                end
                continue
            end
            
            if not f.active then
                f.active = true
                f.x = math.random() * screenW
                f.y = -math.random() * 100
                f.vx = 0
                f.vy = math.random(20, 100)
                f.stuck = false
                f.frame.Visible = true
                f.lastX = -1000
                f.lastY = -1000
            end
            
            if f.stuck then
                local newX = winX + f.offsetX
                local newY = winY - f.size + 1
                
                if isShaking then
                    f.stuck = false
                    f.vx = math.random(-300, 300)
                    f.vy = -math.random(200, 600)
                else
                    if math.abs(f.x - newX) > 0.1 or math.abs(f.y - newY) > 0.1 then
                        f.x = newX
                        f.y = newY
                        f.lastX = newX
                        f.lastY = newY
                        f.frame.Position = UDim2.fromOffset(f.x, f.y)
                    end
                    continue
                end
            end
            
            local oldY = f.y
            
            f.vy = f.vy + 600 * dt
            f.vx = f.vx + math.sin(os.clock() * 2 + f.sway) * 5 * dt
            f.vx = f.vx * 0.99
            f.vy = f.vy * 0.99
            
            f.x = f.x + f.vx * dt
            f.y = f.y + f.vy * dt
            
            local overlapX = f.x + f.size > winX and f.x < winX + winW
            local overlapY = f.y + f.size > winY and f.y < winY + winH
            local crossedTop = (oldY + f.size <= winY) and (f.y + f.size >= winY)
            
            if overlapX and (overlapY or crossedTop) then
                f.y = winY - f.size + 1
                f.stuck = true
                f.offsetX = f.x - winX
                f.vx = 0
                f.vy = 0
            else
                if f.x < 0 then f.x = 0; f.vx = -f.vx * 0.5 end
                if f.x > screenW - f.size then f.x = screenW - f.size; f.vx = -f.vx * 0.5 end
                if f.y < 0 then f.y = 0; f.vy = -f.vy * 0.5 end
                
                if f.y > screenH - f.size then
                    f.y = screenH - f.size
                    f.vy = -f.vy * 0.3
                    f.vx = f.vx * 0.8
                    if math.abs(f.vy) < 15 then f.vy = 0 end
                    if math.abs(f.vx) < 5 then f.vx = 0 end
                end
            end
            
            if math.abs(f.x - f.lastX) > 0.1 or math.abs(f.y - f.lastY) > 0.1 then
                f.lastX = f.x
                f.lastY = f.y
                f.frame.Position = UDim2.fromOffset(f.x, f.y)
            end
        end
    end

    if cfg.bgSnow then
        for i, f in ipairs(bgFlakes) do
            if i > cfg.bgSnowAmount then
                if f.frame.Visible then
                    f.frame.Visible = false
                    f.active = false
                end
                continue
            end
            
            if not f.active then
                f.active = true
                f.x = math.random() * screenW
                f.y = math.random() * screenH
                f.vy = math.random(30, 100)
                f.frame.Visible = true
                f.lastX = -1000
                f.lastY = -1000
            end

            f.y = f.y + f.vy * dt
            f.x = f.x + math.sin(os.clock() * 1.5 + f.sway) * 15 * dt

            if f.y > screenH then
                f.y = -10
                f.x = math.random() * screenW
            end

            if math.abs(f.x - f.lastX) > 0.1 or math.abs(f.y - f.lastY) > 0.1 then
                f.lastX = f.x
                f.lastY = f.y
                f.frame.Position = UDim2.fromOffset(f.x, f.y)
            end
        end
    end
end)

-- ================= RESPAWN & SERVERS =================
Players.PlayerAdded:Connect(function(p)
    p.CharacterAdded:Connect(function(c)
        if cfg.wh and p ~= plr then
            task.wait(0.5)
            if c:FindFirstChildOfClass("Humanoid") and not c:FindFirstChild("whl") then
                local hl = Instance.new("Highlight")
                hl.Name = "whl"
                hl.FillColor = Color3.fromRGB(255, 60, 60)
                hl.FillTransparency = 0.5
                hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                hl.Parent = c
            end
        end
    end)
end)

plr.CharacterAdded:Connect(function(c)
    task.wait(0.5)
    local h = c:FindFirstChildOfClass("Humanoid")
    if h then
        if cfg.spd then h.WalkSpeed = cfg.spdval end
        if cfg.jmp then h.UseJumpPower = true; h.JumpPower = cfg.jmpval end
    end
end)

local function rejoin()
    if game.JobId and game.JobId ~= "" then
        TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr)
    else
        TeleportService:Teleport(game.PlaceId, plr)
    end
end

local function hopServer(mode)
    local ok, res = pcall(function()
        return HttpService:JSONDecode(game:HttpGet(
            "https://games.roblox.com/v1/games/" .. game.PlaceId ..
            "/servers/Public?sortOrder=Asc&limit=100"
        ))
    end)
    if not ok or not res or not res.data then return end

    local list = {}
    for _, s in ipairs(res.data) do
        if s.id ~= game.JobId and s.playing < s.maxPlayers and s.playing > 0 then
            table.insert(list, s)
        end
    end
    if #list == 0 then return end

    local pick = nil
    if mode == "small" then
        local lo = math.huge
        for _, s in ipairs(list) do
            if s.playing < lo then lo = s.playing; pick = s end
        end
    elseif mode == "medium" then
        local bd = math.huge
        for _, s in ipairs(list) do
            local d = math.abs(s.playing - 15)
            if d < bd then bd = d; pick = s end
        end
    elseif mode == "large" then
        local hi = -1
        for _, s in ipairs(list) do
            if s.playing > hi then hi = s.playing; pick = s end
        end
    end

    if pick then
        TeleportService:TeleportToPlaceInstance(game.PlaceId, pick.id, plr)
    end
end

rejoinBtn.MouseButton1Click:Connect(rejoin)
smallBtn.MouseButton1Click:Connect(function() hopServer("small") end)
medBtn.MouseButton1Click:Connect(function() hopServer("medium") end)
largeBtn.MouseButton1Click:Connect(function() hopServer("large") end)

-- ================= CLOSE =================
closeBtn.MouseButton1Click:Connect(function()
    cfg.active = false
    aiming = false
    rebinding = false
    aimFovHover = false
    warningOpen = false
    fovCircle.Visible = false
    warningFrame.Visible = false
    tooltip.Visible = false
    if hoverThread then task.cancel(hoverThread) end
    
    cfg.spd = false; cfg.jmp = false; cfg.wh = false; cfg.fovLock = false; 
    cfg.snow = false; cfg.bgSnow = false; cfg.noclip = false;
    
    spdBtn.Text = L.speed .. L.off; spdBtn.BackgroundColor3 = Color3.fromRGB(50, 60, 65)
    jmpBtn.Text = L.jump .. L.off;  jmpBtn.BackgroundColor3 = Color3.fromRGB(50, 60, 65)
    whBtn.Text  = L.wh .. L.off;    whBtn.BackgroundColor3  = Color3.fromRGB(50, 60, 65)
    noclipBtn.Text = L.noclip .. L.off; noclipBtn.BackgroundColor3 = Color3.fromRGB(50, 60, 65)
    snowBtn.Text = L.snow .. L.off; snowBtn.BackgroundColor3 = Color3.fromRGB(50, 60, 65)
    bgSnowBtn.Text = L.bg_snow .. L.off; bgSnowBtn.BackgroundColor3 = Color3.fromRGB(50, 60, 65)

    local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
    if h then
        h.WalkSpeed = 16
        h.JumpPower = 50
    end
    if workspace.CurrentCamera then
        workspace.CurrentCamera.FieldOfView = defaultFov
    end

    clearWH()
    for _, f in ipairs(flakes) do f.frame.Visible = false; f.active = false end
    for _, f in ipairs(bgFlakes) do f.frame.Visible = false; f.active = false end
    
    main.Visible = false
end)
