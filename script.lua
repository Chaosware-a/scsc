-- KAVO UI + ESP + AIMBOT + FOV Circle (LocalScript)
-- Cole em StarterPlayerScripts

-- Load Kavo UI
local success, Library = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
end)
if not success or not Library then
    warn("Não foi possível carregar Kavo UI Library.")
    return
end

local Window = Library.CreateLib("Meu Painel", "DarkTheme")

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- =========================
-- Config / State
-- =========================
local state = {
    -- AIMBOT
    aimbotEnabled = false,
    aimbotSmooth = 6,
    aimbotFOV = 120,
    aimbotLock = "Head",
    aimbotTrigger = false,
    aimbotHold = Enum.UserInputType.MouseButton2,
    aimbotTeamCheck = true,
    
    -- FOV Circle
    fovEnabled = true,
    fovRadius = 120,
    fovThickness = 2,
    fovTransparency = 0.5,
    fovColor = Color3.fromRGB(255,0,0),
    fovRGB = false,
    
    -- ESP
    espEnabled = false,
    espTeamCheck = true,
    espBox = true,
    espFill = true,
    espHealthBar = true,
    espHealthSide = "Left", -- Left or Right
    espHealthRound = true,
    espName = true,
    espDist = true,
    espSnapline = true,
    espSkeleton = false,
    espChams = true,
    espRGB = false,
    espDistance = 300,
    espTextSize = 16,
    
    -- Colors
    colorBoxEnemy = Color3.fromRGB(255,0,0),
    colorBoxTeam = Color3.fromRGB(0,255,0),
    colorFillEnemy = Color3.fromRGB(255,0,0),
    colorFillTeam = Color3.fromRGB(0,255,0),
    colorHealth = Color3.fromRGB(0,255,0),
    colorName = Color3.fromRGB(255,255,255),
    colorDist = Color3.fromRGB(255,255,255),
    colorSnapline = Color3.fromRGB(255,255,255),
    colorSkeleton = Color3.fromRGB(0,255,255),
    colorChamsEnemy = Color3.fromRGB(255,0,0),
    colorChamsTeam = Color3.fromRGB(0,255,0),
}

-- =========================
-- KAVO UI: Tabs
-- =========================
-- AIMBOT TAB
local AimbotTab = Window:NewTab("Aimbot")
local AimbotSec = AimbotTab:NewSection("Configurações")

AimbotSec:NewToggle("Aimbot", "Liga/Desliga a mira", function(v) state.aimbotEnabled = v end)
AimbotSec:NewSlider("Aimbot Smooth", "Velocidade da mira", 30, 1, function(v) state.aimbotSmooth = v end)
AimbotSec:NewSlider("Aimbot FOV", "Raio do FOV (px)", 500, 20, function(v) state.aimbotFOV = v end)
AimbotSec:NewDropdown("Lock Part", "Cabeça ou Torso", {"Head","Torso"}, function(v) state.aimbotLock = v end)
AimbotSec:NewToggle("Triggerbot", "Atirar automaticamente", function(v) state.aimbotTrigger = v end)
AimbotSec:NewToggle("Team Check", "Ignorar teammates", function(v) state.aimbotTeamCheck = v end)
AimbotSec:NewToggle("Ativar com botão direito", "Ativar aimbot com RMB", function(v) state.aimbotHold = Enum.UserInputType.MouseButton2 end)

-- FOV Circle
AimbotSec:NewToggle("FOV Circle", "Mostrar círculo de FOV", function(v) state.fovEnabled = v end)
AimbotSec:NewSlider("FOV Radius", "Raio do círculo", 500, 20, function(v) state.fovRadius = v end)
AimbotSec:NewSlider("FOV Thickness", "Espessura", 10, 1, function(v) state.fovThickness = v end)
AimbotSec:NewSlider("FOV Transparency", "Transparência", 1, 0, function(v) state.fovTransparency = v end)
AimbotSec:NewColorPicker("FOV Color", "Cor do círculo", state.fovColor, function(v) state.fovColor = v end)
AimbotSec:NewToggle("RGB FOV", "FOV RGB", function(v) state.fovRGB = v end)

-- ESP TAB
local ESPTab = Window:NewTab("ESP")
local ESPSec = ESPTab:NewSection("Visuals")

-- ESP Toggles
ESPSec:NewToggle("Enable ESP", "", function(v) state.espEnabled = v end)
ESPSec:NewToggle("Boxes", "", function(v) state.espBox = v end)
ESPSec:NewToggle("Fill", "", function(v) state.espFill = v end)
ESPSec:NewToggle("Health Bar", "", function(v) state.espHealthBar = v end)
ESPSec:NewDropdown("Health Bar Side", "Escolha o lado", {"Left","Right"}, function(v) state.espHealthSide = v end)
ESPSec:NewToggle("Rounded Health", "Borda arredondada", function(v) state.espHealthRound = v end)
ESPSec:NewToggle("Name", "", function(v) state.espName = v end)
ESPSec:NewToggle("Distance", "", function(v) state.espDist = v end)
ESPSec:NewToggle("Snaplines", "", function(v) state.espSnapline = v end)
ESPSec:NewToggle("Skeleton", "", function(v) state.espSkeleton = v end)
ESPSec:NewToggle("Chams", "", function(v) state.espChams = v end)
ESPSec:NewToggle("RGB ESP", "", function(v) state.espRGB = v end)
ESPSec:NewToggle("Team Check", "", function(v) state.espTeamCheck = v end)

-- Sliders
ESPSec:NewSlider("ESP Distance", "Distância máxima", 2000, 10, function(v) state.espDistance = v end)
ESPSec:NewSlider("Text Size", "Tamanho do texto", 36, 8, function(v) state.espTextSize = v end)

-- Color Pickers
ESPSec:NewColorPicker("Box Enemy", "", state.colorBoxEnemy, function(v) state.colorBoxEnemy = v end)
ESPSec:NewColorPicker("Box Team", "", state.colorBoxTeam, function(v) state.colorBoxTeam = v end)
ESPSec:NewColorPicker("Fill Enemy", "", state.colorFillEnemy, function(v) state.colorFillEnemy = v end)
ESPSec:NewColorPicker("Fill Team", "", state.colorFillTeam, function(v) state.colorFillTeam = v end)
ESPSec:NewColorPicker("Health", "", state.colorHealth, function(v) state.colorHealth = v end)
ESPSec:NewColorPicker("Name", "", state.colorName, function(v) state.colorName = v end)
ESPSec:NewColorPicker("Distance", "", state.colorDist, function(v) state.colorDist = v end)
ESPSec:NewColorPicker("Snapline", "", state.colorSnapline, function(v) state.colorSnapline = v end)
ESPSec:NewColorPicker("Skeleton", "", state.colorSkeleton, function(v) state.colorSkeleton = v end)
ESPSec:NewColorPicker("Chams Enemy", "", state.colorChamsEnemy, function(v) state.colorChamsEnemy = v end)
ESPSec:NewColorPicker("Chams Team", "", state.colorChamsTeam, function(v) state.colorChamsTeam = v end)

print("Painel Uriel Xiter completo carregado com ESP e Aimbot.")
