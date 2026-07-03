local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")

local Player = Players.LocalPlayer

local Gui = Instance.new("ScreenGui")
Gui.Name = "AltizenLoading"
Gui.IgnoreGuiInset = true
Gui.ResetOnSpawn = false
Gui.Parent = Player:WaitForChild("PlayerGui")

local Background = Instance.new("Frame")
Background.Size = UDim2.fromScale(1,1)
Background.BackgroundColor3 = Color3.fromRGB(220,220,220)
Background.BorderSizePixel = 0
Background.Parent = Gui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0,850,0,320)
Main.Position = UDim2.new(0.5,-425,0.5,-160)
Main.BackgroundColor3 = Color3.fromRGB(0,0,0)
Main.BorderSizePixel = 0
Main.Parent = Background

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0,40)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Thickness = 12
Stroke.Parent = Main
local UIGradient = Instance.new("UIGradient")
UIGradient.Color = ColorSequence.new{
ColorSequenceKeypoint.new(0, Color3.fromRGB(255,0,0)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0,255,255)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(255,0,255))
}
UIGradient.Parent = Stroke
task.spawn(function()
local hue = 0

while Main.Parent do
hue = (hue + 0.005) % 1
Stroke.Color = Color3.fromHSV(hue,1,1)
task.wait()
end
end)

-- LOGO
local Logo = Instance.new("ImageLabel")
Logo.BackgroundTransparency = 1
Logo.Size = UDim2.new(0,190,0,190)
Logo.Position = UDim2.new(0,25,0,25)
Logo.Image = "rbxassetid://132025614296441"
Logo.ScaleType = Enum.ScaleType.Fit
Logo.Parent = Main

-- TITLE
local Title = Instance.new("TextLabel")
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(0,560,0,80)
Title.Position = UDim2.new(0,220,0,35)
Title.Font = Enum.Font.GothamBlack
Title.Text = "ALTIZENLOOPERS"
Title.TextScaled = true
Title.TextColor3 = Color3.fromRGB(255,190,60)
Title.Parent = Main

-- LOADING TEXT
local LoadingText = Instance.new("TextLabel")
LoadingText.BackgroundTransparency = 1
LoadingText.Size = UDim2.new(0,430,0,60)
LoadingText.Position = UDim2.new(0,330,0,105)
LoadingText.Font = Enum.Font.GothamBold
LoadingText.Text = "WAIT FOR LOADING"
LoadingText.TextScaled = true
LoadingText.TextColor3 = Color3.fromRGB(255,255,255)
LoadingText.Parent = Main

-- BAR BACKGROUND
local BarBG = Instance.new("Frame")
BarBG.Size = UDim2.new(0.88,0,0,50)
BarBG.Position = UDim2.new(0.06,0,0.70,0)
BarBG.BackgroundColor3 = Color3.fromRGB(35,35,35)
BarBG.BorderSizePixel = 0
BarBG.Parent = Main

local BarBGCorner = Instance.new("UICorner")
BarBGCorner.CornerRadius = UDim.new(0,20)
BarBGCorner.Parent = BarBG

-- GOLD BAR
local Bar = Instance.new("Frame")
Bar.Size = UDim2.new(0,0,1,0)
Bar.BackgroundColor3 = Color3.fromRGB(255,215,0)
Bar.BorderSizePixel = 0
Bar.Parent = BarBG

local BarCorner = Instance.new("UICorner")
BarCorner.CornerRadius = UDim.new(0,20)
BarCorner.Parent = Bar

-- PERCENT
local Percent = Instance.new("TextLabel")
Percent.BackgroundTransparency = 1
Percent.Size = UDim2.new(0,100,0,30)
Percent.Position = UDim2.new(0.85,0,0.58,0)
Percent.Font = Enum.Font.GothamBold
Percent.TextScaled = true
Percent.TextColor3 = Color3.fromRGB(255,255,255)
Percent.Text = "0%"
Percent.Parent = Main

-- STATUS
local Status = Instance.new("TextLabel")
Status.BackgroundTransparency = 1
Status.Size = UDim2.new(0.8,0,0,25)
Status.Position = UDim2.new(0.1,0,0.90,0)
Status.Font = Enum.Font.Gotham
Status.TextScaled = true
Status.TextColor3 = Color3.fromRGB(255,255,255)
Status.Text = "Starting..."
Status.Parent = Main

local Duration = 75

for i = 0,99 do
Bar.Size = UDim2.new(i/100,0,1,0)
Percent.Text = i .. "%"

if i <= 35 then
Status.Text = "Load for LockAim"
elseif i <= 50 then
Status.Text = "Initializing Head&Body"
elseif i <= 75 then
Status.Text = "Search Server And Player"
else
Status.Text = "Last Research Status"
end

task.wait(Duration / 100)
end

-- Berhenti di 99%
Bar.Size = UDim2.new(0.99,0,1,0)
Percent.Text = "99%"
Status.Text = "Last Research Status"

while true do
task.wait(1)
end

local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
Name = "ALTIZENLOCK100%",
LoadingTitle = "ALTIZENLOCK100%",
LoadingSubtitle = "by You",
ConfigurationSaving = {
Enabled = false,
},
Discord = {
Enabled = false,
},
KeySystem = false,
})

local AimTab = Window:CreateTab("AIM", 4483362458)
local EspTab = Window:CreateTab("Esp", 4483362458)

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- Variables (ALL OFF BY DEFAULT)
local lockEnabled = false
local autoAimbot = false
local espEnabled = false
local showFov = false
local currentTarget = nil
local Smoothness = 0.25
local FovSize = 150
local MaxLockDistance = 1000
local SwitchThreshold = 30
local FovColor = Color3.fromRGB(255, 255, 255)
local FillColor = Color3.fromRGB(255, 0, 0)
local ChamsColor = Color3.fromRGB(255, 0, 0)
local ChamsOutlineColor = Color3.fromRGB(255, 255, 255)
local HealthBarColor = Color3.fromRGB(0, 255, 0)
local HealthBarBgColor = Color3.fromRGB(255, 0, 0)
local HealthTextColor = Color3.fromRGB(255, 255, 255)
local TeamColor = Color3.fromRGB(0, 100, 255)
local EnemyColor = Color3.fromRGB(255, 0, 0)
local NPCColor = Color3.fromRGB(255, 165, 0)
local FillTransparency = 0.35
local UseColorTable = false
local UseChams = false
local UseFillBox = false
local TeamCheck = false
local AimPlayers = false
local AimNPCs = false
local EspNPCs = false

-- Color Table
local ColorTable = {
Color3.fromRGB(255, 0, 0),
Color3.fromRGB(255, 128, 0),
Color3.fromRGB(255, 255, 0),
Color3.fromRGB(0, 255, 0),
Color3.fromRGB(0, 255, 255),
Color3.fromRGB(0, 128, 255),
Color3.fromRGB(128, 0, 255),
Color3.fromRGB(255, 0, 255),
Color3.fromRGB(255, 100, 100),
Color3.fromRGB(255, 200, 100),
}
local playerColors = {}

-- ESP Toggles (ALL OFF BY DEFAULT)
local ShowLine = false
local ShowName = false
local ShowHealth = false
local ShowDistance = false

-- FOV Circle
local FovCircle = Drawing.new("Circle")
FovCircle.Visible = false
FovCircle.Thickness = 1.5
FovCircle.Color = FovColor
FovCircle.Transparency = 1
FovCircle.Filled = false
FovCircle.NumSides = 64

-- ESP Storage
local espObjects = {}
local npcEspObjects = {}
local npcChams = {}

-- Update FOV circle
local function UpdateFovCircle()
local viewportSize = Camera.ViewportSize
FovCircle.Position = Vector2.new(viewportSize.X / 2, viewportSize.Y / 2)
FovCircle.Radius = FovSize
FovCircle.Color = FovColor
end

-- Check if player is on same team
local function IsTeammate(player)
if not TeamCheck then return false end
if not player.Team or not LocalPlayer.Team then return false end
return player.Team == LocalPlayer.Team
end

-- Get color for player (team vs enemy)
local function GetPlayerColor(player)
if IsTeammate(player) then
return TeamColor
end
if UseColorTable then
if not playerColors[player] then
local colorIndex = (#playerColors % #ColorTable) + 1
playerColors[player] = ColorTable[colorIndex]
end
return playerColors[player]
end
return EnemyColor
end

-- Get chams color for player
local function GetChamsColor(player)
if IsTeammate(player) then
return TeamColor
end
if UseColorTable then
if not playerColors[player] then
local colorIndex = (#playerColors % #ColorTable) + 1
playerColors[player] = ColorTable[colorIndex]
end
return playerColors[player]
end
return ChamsColor
end

local function RemovePlayerColor(player)
playerColors[player] = nil
end

-- Create/Update Chams on character
local function ApplyChams(player)
if player == LocalPlayer then return end
if not player.Character then return end

local existing = player.Character:FindFirstChild("ESPChams")
if existing then
existing:Destroy()
end

if not espEnabled or not UseChams then return end
if TeamCheck and IsTeammate(player) then return end

local highlight = Instance.new("Highlight")
highlight.Name = "ESPChams"
highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
highlight.FillColor = GetChamsColor(player)
highlight.FillTransparency = FillTransparency
highlight.OutlineColor = ChamsOutlineColor
highlight.OutlineTransparency = 0.1
highlight.Parent = player.Character
end

-- Remove chams from character
local function RemoveChams(player)
if player.Character then
local existing = player.Character:FindFirstChild("ESPChams")
if existing then
existing:Destroy()
end
end
RemovePlayerColor(player)
end

-- Remove all chams
local function HideAllChams()
for _, player in ipairs(Players:GetPlayers()) do
if player.Character then
local existing = player.Character:FindFirstChild("ESPChams")
if existing then
existing:Destroy()
end
end
end
for _, highlight in pairs(npcChams) do
if highlight then
highlight:Destroy()
end
end
table.clear(npcChams)
end

-- ==================== NPC ESP FUNCTIONS ====================

local function IsValidNPC(model)
if not model or not model:IsA("Model") then return false end
if model == LocalPlayer.Character then return false end
if Players:GetPlayerFromCharacter(model) then return false end
if not model:FindFirstChild("Humanoid") then return false end
if not model:FindFirstChild("Head") then return false end
if not model:FindFirstChild("HumanoidRootPart") then return false end
return true
end

local function ApplyNPCChams(npc)
if not espEnabled or not UseChams or not EspNPCs then return end

local existing = npc:FindFirstChild("NPCESPChams")
if existing then
existing:Destroy()
end

local highlight = Instance.new("Highlight")
highlight.Name = "NPCESPChams"
highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
highlight.FillColor = NPCColor
highlight.FillTransparency = FillTransparency
highlight.OutlineColor = ChamsOutlineColor
highlight.OutlineTransparency = 0.1
highlight.Parent = npc

npcChams[npc] = highlight
end

local function RemoveNPCChams(npc)
local existing = npc:FindFirstChild("NPCESPChams")
if existing then
existing:Destroy()
end
if npcChams[npc] then
npcChams[npc] = nil
end
end

local function CreateNPCESP(npc)
if npcEspObjects[npc] then return end

local glowBox = Drawing.new("Square")
glowBox.Visible = false
glowBox.Thickness = 0
glowBox.Filled = true

local fillBox = Drawing.new("Square")
fillBox.Visible = false
fillBox.Thickness = 0
fillBox.Filled = true

local innerOutline = Drawing.new("Square")
innerOutline.Visible = false
innerOutline.Thickness = 1.5
innerOutline.Color = Color3.fromRGB(255, 255, 255)
innerOutline.Transparency = 1
innerOutline.Filled = false

local outerOutline = Drawing.new("Square")
outerOutline.Visible = false
outerOutline.Thickness = 3
outerOutline.Color = Color3.fromRGB(255, 255, 255)
outerOutline.Transparency = 0.5
outerOutline.Filled = false

local line = Drawing.new("Line")
line.Visible = false
line.Thickness = 1

local nameText = Drawing.new("Text")
nameText.Visible = false
nameText.Size = 13
nameText.Center = true
nameText.Outline = true
nameText.OutlineColor = Color3.fromRGB(0, 0, 0)

local healthText = Drawing.new("Text")
healthText.Visible = false
healthText.Size = 12
healthText.Center = true
healthText.Outline = true
healthText.OutlineColor = Color3.fromRGB(0, 0, 0)

local distText = Drawing.new("Text")
distText.Visible = false
distText.Size = 12
distText.Color = Color3.fromRGB(255, 255, 255)
distText.Center = true
distText.Outline = true
distText.OutlineColor = Color3.fromRGB(0, 0, 0)

local healthBar = Drawing.new("Square")
healthBar.Visible = false
healthBar.Thickness = 1
healthBar.Transparency = 0.35
healthBar.Filled = true

local healthBarBg = Drawing.new("Square")
healthBarBg.Visible = false
healthBarBg.Thickness = 1
healthBarBg.Transparency = 0.35
healthBarBg.Filled = true

local healthBarOutline = Drawing.new("Square")
healthBarOutline.Visible = false
healthBarOutline.Thickness = 1
healthBarOutline.Color = Color3.fromRGB(0, 0, 0)
healthBarOutline.Transparency = 1
healthBarOutline.Filled = false

npcEspObjects[npc] = {
GlowBox = glowBox,
FillBox = fillBox,
InnerOutline = innerOutline,
OuterOutline = outerOutline,
Line = line,
Name = nameText,
Health = healthText,
Distance = distText,
HealthBar = healthBar,
HealthBarBg = healthBarBg,
HealthBarOutline = healthBarOutline
}
end

local function RemoveNPCESP(npc)
if npcEspObjects[npc] then
for _, obj in pairs(npcEspObjects[npc]) do
obj:Remove()
end
npcEspObjects[npc] = nil
end
RemoveNPCChams(npc)
end

local function HideAllNPCESP()
for _, objects in pairs(npcEspObjects) do
objects.GlowBox.Visible = false
objects.FillBox.Visible = false
objects.InnerOutline.Visible = false
objects.OuterOutline.Visible = false
objects.Line.Visible = false
objects.Name.Visible = false
objects.Health.Visible = false
objects.Distance.Visible = false
objects.HealthBar.Visible = false
objects.HealthBarBg.Visible = false
objects.HealthBarOutline.Visible = false
end
end

local function UpdateNPCESP()
if not espEnabled or not EspNPCs then
HideAllNPCESP()
for npc, _ in pairs(npcChams) do
RemoveNPCChams(npc)
end
return
end

local npcs = {}
for _, obj in ipairs(Workspace:GetDescendants()) do
if IsValidNPC(obj) then
table.insert(npcs, obj)
if not npcEspObjects[obj] then
CreateNPCESP(obj)
end
ApplyNPCChams(obj)
end
end

for npc, _ in pairs(npcEspObjects) do
if not npc.Parent then
RemoveNPCESP(npc)
end
end

for npc, objects in pairs(npcEspObjects) do
if not npc.Parent then
RemoveNPCESP(npc)
continue
end

local hrp = npc:FindFirstChild("HumanoidRootPart")
local head = npc:FindFirstChild("Head")
local humanoid = npc:FindFirstChildOfClass("Humanoid")

if hrp and head and humanoid and humanoid.Health > 0 then
local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
local headPos = Camera:WorldToViewportPoint(head.Position)
local feetPos = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))

if onScreen then
local boxHeight = math.abs(headPos.Y - feetPos.Y)
local boxWidth = boxHeight * 0.55
local npcColor = NPCColor

if UseFillBox then
objects.GlowBox.Visible = true
objects.GlowBox.Size = Vector2.new(boxWidth + 12, boxHeight + 12)
objects.GlowBox.Position = Vector2.new(pos.X - (boxWidth + 12) / 2, headPos.Y - boxHeight * 0.05 - 6)
objects.GlowBox.Color = npcColor
objects.GlowBox.Transparency = 0.1

objects.FillBox.Visible = true
objects.FillBox.Size = Vector2.new(boxWidth, boxHeight)
objects.FillBox.Position = Vector2.new(pos.X - boxWidth / 2, headPos.Y - boxHeight * 0.05)
objects.FillBox.Color = npcColor
objects.FillBox.Transparency = FillTransparency

objects.OuterOutline.Visible = true
objects.OuterOutline.Size = Vector2.new(boxWidth + 6, boxHeight + 6)
objects.OuterOutline.Position = Vector2.new(pos.X - (boxWidth + 6) / 2, headPos.Y - boxHeight * 0.05 - 3)
objects.OuterOutline.Color = Color3.fromRGB(255, 255, 255)
objects.OuterOutline.Transparency = 0.4

objects.InnerOutline.Visible = true
objects.InnerOutline.Size = Vector2.new(boxWidth, boxHeight)
objects.InnerOutline.Position = Vector2.new(pos.X - boxWidth / 2, headPos.Y - boxHeight * 0.05)
objects.InnerOutline.Color = Color3.fromRGB(255, 255, 255)
objects.InnerOutline.Transparency = 1
else
objects.GlowBox.Visible = false
objects.FillBox.Visible = false
objects.InnerOutline.Visible = false
objects.OuterOutline.Visible = false
end

if ShowLine then
objects.Line.Visible = true
objects.Line.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
objects.Line.To = Vector2.new(pos.X, feetPos.Y)
objects.Line.Color = npcColor
objects.Line.Transparency = 1
else
objects.Line.Visible = false
end

if ShowName then
objects.Name.Visible = true
objects.Name.Text = npc.Name
objects.Name.Position = Vector2.new(pos.X, headPos.Y - boxHeight * 0.05 - 18)
objects.Name.Color = npcColor
objects.Name.Transparency = 1
else
objects.Name.Visible = false
end

if ShowHealth then
local healthPercent = math.clamp(humanoid.Health / humanoid.MaxHealth, 0, 1)
local barHeight = boxHeight * 0.8
local barWidth = 4
local barY = headPos.Y + boxHeight * 0.1
local barX = pos.X - boxWidth / 2 - 12

objects.HealthBarBg.Visible = true
objects.HealthBarBg.Size = Vector2.new(barWidth, barHeight)
objects.HealthBarBg.Position = Vector2.new(barX, barY)
objects.HealthBarBg.Color = HealthBarBgColor
objects.HealthBarBg.Transparency = 0.35

objects.HealthBar.Visible = true
objects.HealthBar.Size = Vector2.new(barWidth, barHeight * healthPercent)
objects.HealthBar.Position = Vector2.new(barX, barY + barHeight * (1 - healthPercent))
objects.HealthBar.Color = HealthBarColor
objects.HealthBar.Transparency = 0.35

objects.HealthBarOutline.Visible = true
objects.HealthBarOutline.Size = Vector2.new(barWidth + 2, barHeight + 2)
objects.HealthBarOutline.Position = Vector2.new(barX - 1, barY - 1)
objects.HealthBarOutline.Color = Color3.fromRGB(0, 0, 0)
objects.HealthBarOutline.Transparency = 1

objects.Health.Visible = true
objects.Health.Text = tostring(math.floor(humanoid.Health)) .. " HP"
objects.Health.Position = Vector2.new(pos.X + boxWidth / 2 + 5, headPos.Y + boxHeight * 0.1)
objects.Health.Color = HealthTextColor
objects.Health.Transparency = 1
else
objects.Health.Visible = false
objects.HealthBar.Visible = false
objects.HealthBarBg.Visible = false
objects.HealthBarOutline.Visible = false
end

if ShowDistance then
local dist = math.floor((hrp.Position - Camera.CFrame.Position).Magnitude)
objects.Distance.Visible = true
objects.Distance.Text = tostring(dist) .. " studs"
objects.Distance.Position = Vector2.new(pos.X, feetPos.Y + 5)
objects.Distance.Transparency = 1
else
objects.Distance.Visible = false
end
else
objects.GlowBox.Visible = false
objects.FillBox.Visible = false
objects.InnerOutline.Visible = false
objects.OuterOutline.Visible = false
objects.Line.Visible = false
objects.Name.Visible = false
objects.Health.Visible = false
objects.Distance.Visible = false
objects.HealthBar.Visible = false
objects.HealthBarBg.Visible = false
objects.HealthBarOutline.Visible = false
end
else
objects.GlowBox.Visible = false
objects.FillBox.Visible = false
objects.InnerOutline.Visible = false
objects.OuterOutline.Visible = false
objects.Line.Visible = false
objects.Name.Visible = false
objects.Health.Visible = false
objects.Distance.Visible = false
objects.HealthBar.Visible = false
objects.HealthBarBg.Visible = false
objects.HealthBarOutline.Visible = false
end
end
end

-- ==================== PLAYER ESP FUNCTIONS ====================

local function CreateESP(player)
if player == LocalPlayer then return end
if espObjects[player] then return end

local glowBox = Drawing.new("Square")
glowBox.Visible = false
glowBox.Thickness = 0
glowBox.Filled = true

local fillBox = Drawing.new("Square")
fillBox.Visible = false
fillBox.Thickness = 0
fillBox.Filled = true

local innerOutline = Drawing.new("Square")
innerOutline.Visible = false
innerOutline.Thickness = 1.5
innerOutline.Color = Color3.fromRGB(255, 255, 255)
innerOutline.Transparency = 1
innerOutline.Filled = false

local outerOutline = Drawing.new("Square")
outerOutline.Visible = false
outerOutline.Thickness = 3
outerOutline.Color = Color3.fromRGB(255, 255, 255)
outerOutline.Transparency = 0.5
outerOutline.Filled = false

local line = Drawing.new("Line")
line.Visible = false
line.Thickness = 1

local nameText = Drawing.new("Text")
nameText.Visible = false
nameText.Size = 13
nameText.Center = true
nameText.Outline = true
nameText.OutlineColor = Color3.fromRGB(0, 0, 0)

local healthText = Drawing.new("Text")
healthText.Visible = false
healthText.Size = 12
healthText.Center = true
healthText.Outline = true
healthText.OutlineColor = Color3.fromRGB(0, 0, 0)

local distText = Drawing.new("Text")
distText.Visible = false
distText.Size = 12
distText.Color = Color3.fromRGB(255, 255, 255)
distText.Center = true
distText.Outline = true
distText.OutlineColor = Color3.fromRGB(0, 0, 0)

local healthBar = Drawing.new("Square")
healthBar.Visible = false
healthBar.Thickness = 1
healthBar.Transparency = 0.35
healthBar.Filled = true

local healthBarBg = Drawing.new("Square")
healthBarBg.Visible = false
healthBarBg.Thickness = 1
healthBarBg.Transparency = 0.35
healthBarBg.Filled = true

local healthBarOutline = Drawing.new("Square")
healthBarOutline.Visible = false
healthBarOutline.Thickness = 1
healthBarOutline.Color = Color3.fromRGB(0, 0, 0)
healthBarOutline.Transparency = 1
healthBarOutline.Filled = false

espObjects[player] = {
GlowBox = glowBox,
FillBox = fillBox,
InnerOutline = innerOutline,
OuterOutline = outerOutline,
Line = line,
Name = nameText,
Health = healthText,
Distance = distText,
HealthBar = healthBar,
HealthBarBg = healthBarBg,
HealthBarOutline = healthBarOutline
}
end

local function RemoveESP(player)
if espObjects[player] then
for _, obj in pairs(espObjects[player]) do
obj:Remove()
end
espObjects[player] = nil
end
end

local function HideAllESP()
for _, objects in pairs(espObjects) do
objects.GlowBox.Visible = false
objects.FillBox.Visible = false
objects.InnerOutline.Visible = false
objects.OuterOutline.Visible = false
objects.Line.Visible = false
objects.Name.Visible = false
objects.Health.Visible = false
objects.Distance.Visible = false
objects.HealthBar.Visible = false
objects.HealthBarBg.Visible = false
objects.HealthBarOutline.Visible = false
end
end

local function UpdateESP()
if not espEnabled then
HideAllESP()
HideAllChams()
return
end

for _, player in ipairs(Players:GetPlayers()) do
if player ~= LocalPlayer then
ApplyChams(player)
end
end

for player, objects in pairs(espObjects) do
if not player.Parent or not player.Character then
objects.GlowBox.Visible = false
objects.FillBox.Visible = false
objects.InnerOutline.Visible = false
objects.OuterOutline.Visible = false
objects.Line.Visible = false
objects.Name.Visible = false
objects.Health.Visible = false
objects.Distance.Visible = false
objects.HealthBar.Visible = false
objects.HealthBarBg.Visible = false
objects.HealthBarOutline.Visible = false
continue
end

if TeamCheck and IsTeammate(player) then
objects.GlowBox.Visible = false
objects.FillBox.Visible = false
objects.InnerOutline.Visible = false
objects.OuterOutline.Visible = false
objects.Line.Visible = false
objects.Name.Visible = false
objects.Health.Visible = false
objects.Distance.Visible = false
objects.HealthBar.Visible = false
objects.HealthBarBg.Visible = false
objects.HealthBarOutline.Visible = false
continue
end

local hrp = player.Character:FindFirstChild("HumanoidRootPart")
local head = player.Character:FindFirstChild("Head")
local humanoid = player.Character:FindFirstChildOfClass("Humanoid")

if hrp and head and humanoid and humanoid.Health > 0 then
local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
local headPos = Camera:WorldToViewportPoint(head.Position)
local feetPos = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))

if onScreen then
local boxHeight = math.abs(headPos.Y - feetPos.Y)
local boxWidth = boxHeight * 0.55
local playerColor = GetPlayerColor(player)

if UseFillBox then
objects.GlowBox.Visible = true
objects.GlowBox.Size = Vector2.new(boxWidth + 12, boxHeight + 12)
objects.GlowBox.Position = Vector2.new(pos.X - (boxWidth + 12) / 2, headPos.Y - boxHeight * 0.05 - 6)
objects.GlowBox.Color = playerColor
objects.GlowBox.Transparency = 0.1

objects.FillBox.Visible = true
objects.FillBox.Size = Vector2.new(boxWidth, boxHeight)
objects.FillBox.Position = Vector2.new(pos.X - boxWidth / 2, headPos.Y - boxHeight * 0.05)
objects.FillBox.Color = playerColor
objects.FillBox.Transparency = FillTransparency

objects.OuterOutline.Visible = true
objects.OuterOutline.Size = Vector2.new(boxWidth + 6, boxHeight + 6)
objects.OuterOutline.Position = Vector2.new(pos.X - (boxWidth + 6) / 2, headPos.Y - boxHeight * 0.05 - 3)
objects.OuterOutline.Color = Color3.fromRGB(255, 255, 255)
objects.OuterOutline.Transparency = 0.4

objects.InnerOutline.Visible = true
objects.InnerOutline.Size = Vector2.new(boxWidth, boxHeight)
objects.InnerOutline.Position = Vector2.new(pos.X - boxWidth / 2, headPos.Y - boxHeight * 0.05)
objects.InnerOutline.Color = Color3.fromRGB(255, 255, 255)
objects.InnerOutline.Transparency = 1
else
objects.GlowBox.Visible = false
objects.FillBox.Visible = false
objects.InnerOutline.Visible = false
objects.OuterOutline.Visible = false
end

if ShowLine then
objects.Line.Visible = true
objects.Line.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
objects.Line.To = Vector2.new(pos.X, feetPos.Y)
objects.Line.Color = playerColor
objects.Line.Transparency = 1
else
objects.Line.Visible = false
end

if ShowName then
objects.Name.Visible = true
objects.Name.Text = player.Name
objects.Name.Position = Vector2.new(pos.X, headPos.Y - boxHeight * 0.05 - 18)
objects.Name.Color = playerColor
objects.Name.Transparency = 1
else
objects.Name.Visible = false
end

if ShowHealth then
local healthPercent = math.clamp(humanoid.Health / humanoid.MaxHealth, 0, 1)
local barHeight = boxHeight * 0.8
local barWidth = 4
local barY = headPos.Y + boxHeight * 0.1
local barX = pos.X - boxWidth / 2 - 12

objects.HealthBarBg.Visible = true
objects.HealthBarBg.Size = Vector2.new(barWidth, barHeight)
objects.HealthBarBg.Position = Vector2.new(barX, barY)
objects.HealthBarBg.Color = HealthBarBgColor
objects.HealthBarBg.Transparency = 0.35

objects.HealthBar.Visible = true
objects.HealthBar.Size = Vector2.new(barWidth, barHeight * healthPercent)
objects.HealthBar.Position = Vector2.new(barX, barY + barHeight * (1 - healthPercent))
objects.HealthBar.Color = HealthBarColor
objects.HealthBar.Transparency = 0.35

objects.HealthBarOutline.Visible = true
objects.HealthBarOutline.Size = Vector2.new(barWidth + 2, barHeight + 2)
objects.HealthBarOutline.Position = Vector2.new(barX - 1, barY - 1)
objects.HealthBarOutline.Color = Color3.fromRGB(0, 0, 0)
objects.HealthBarOutline.Transparency = 1

objects.Health.Visible = true
objects.Health.Text = tostring(math.floor(humanoid.Health)) .. " HP"
objects.Health.Position = Vector2.new(pos.X + boxWidth / 2 + 5, headPos.Y + boxHeight * 0.1)
objects.Health.Color = HealthTextColor
objects.Health.Transparency = 1
else
objects.Health.Visible = false
objects.HealthBar.Visible = false
objects.HealthBarBg.Visible = false
objects.HealthBarOutline.Visible = false
end

if ShowDistance then
local dist = math.floor((hrp.Position - Camera.CFrame.Position).Magnitude)
objects.Distance.Visible = true
objects.Distance.Text = tostring(dist) .. " studs"
objects.Distance.Position = Vector2.new(pos.X, feetPos.Y + 5)
objects.Distance.Transparency = 1
else
objects.Distance.Visible = false
end
else
objects.GlowBox.Visible = false
objects.FillBox.Visible = false
objects.InnerOutline.Visible = false
objects.OuterOutline.Visible = false
objects.Line.Visible = false
objects.Name.Visible = false
objects.Health.Visible = false
objects.Distance.Visible = false
objects.HealthBar.Visible = false
objects.HealthBarBg.Visible = false
objects.HealthBarOutline.Visible = false
end
else
objects.GlowBox.Visible = false
objects.FillBox.Visible = false
objects.InnerOutline.Visible = false
objects.OuterOutline.Visible = false
objects.Line.Visible = false
objects.Name.Visible = false
objects.Health.Visible = false
objects.Distance.Visible = false
objects.HealthBar.Visible = false
objects.HealthBarBg.Visible = false
objects.HealthBarOutline.Visible = false
end
end
end

-- ==================== AIMBOT: PLAYERS + NPCs ====================

local function IsValidAimTarget(character)
if not character then return false end
if character == LocalPlayer.Character then return false end

local head = character:FindFirstChild("Head")
local humanoid = character:FindFirstChildOfClass("Humanoid")
local hrp = character:FindFirstChild("HumanoidRootPart")

if not head or not humanoid or not hrp then return false end
if humanoid.Health <= 0 then return false end

local player = Players:GetPlayerFromCharacter(character)
if player then
if not AimPlayers then return false end
if TeamCheck and IsTeammate(player) then return false end
else
if not AimNPCs then return false end
end

return true, head, hrp
end

-- Get nearest head inside FOV (players + NPCs)
local function GetNearestHeadInFov()
local nearestHead = nil
local shortestDistance = FovSize
local viewportCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

if AimPlayers then
for _, player in ipairs(Players:GetPlayers()) do
if player ~= LocalPlayer and player.Character then
if TeamCheck and IsTeammate(player) then
continue
end

local head = player.Character:FindFirstChild("Head")
local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
local hrp = player.Character:FindFirstChild("HumanoidRootPart")

if head and humanoid and hrp and humanoid.Health > 0 then
local worldDistance = (hrp.Position - Camera.CFrame.Position).Magnitude
if worldDistance <= MaxLockDistance then
local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
if onScreen then
local screenDistance = (Vector2.new(screenPos.X, screenPos.Y) - viewportCenter).Magnitude
if screenDistance <= FovSize then
if screenDistance < shortestDistance then
shortestDistance = screenDistance
nearestHead = head
end
end
end
end
end
end
end
end

if AimNPCs then
for _, obj in ipairs(Workspace:GetDescendants()) do
if obj:IsA("Model") and obj:FindFirstChild("Humanoid") and obj:FindFirstChild("Head") and obj:FindFirstChild("HumanoidRootPart") then
local isPlayerChar = false
for _, player in ipairs(Players:GetPlayers()) do
if player.Character == obj then
isPlayerChar = true
break
end
end

if not isPlayerChar and obj ~= LocalPlayer.Character then
local head = obj:FindFirstChild("Head")
local humanoid = obj:FindFirstChildOfClass("Humanoid")
local hrp = obj:FindFirstChild("HumanoidRootPart")

if head and humanoid and hrp and humanoid.Health > 0 then
local worldDistance = (hrp.Position - Camera.CFrame.Position).Magnitude
if worldDistance <= MaxLockDistance then
local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
if onScreen then
local screenDistance = (Vector2.new(screenPos.X, screenPos.Y) - viewportCenter).Magnitude
if screenDistance <= FovSize then
if screenDistance < shortestDistance then
shortestDistance = screenDistance
nearestHead = head
end
end
end
end
end
end
end
end
end

return nearestHead
end

-- ==================== ORIGINAL 98% LOCK LOGIC ====================
-- Sticky lock: once locked, stays locked until target dies/leaves/goes way off screen

local function IsTargetStillValid(targetHead)
if not targetHead or not targetHead.Parent then return false end
local character = targetHead.Parent
local humanoid = character:FindFirstChildOfClass("Humanoid")
if not humanoid or humanoid.Health <= 0 then return false end

local player = Players:GetPlayerFromCharacter(character)
if player then
if not AimPlayers then return false end
if TeamCheck and IsTeammate(player) then return false end
else
if not AimNPCs then return false end
end

-- Check if still on screen
local screenPos, onScreen = Camera:WorldToViewportPoint(targetHead.Position)
if not onScreen then return false end

-- Check if still within FOV + generous threshold (98% lock style)
local viewportCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
local screenDistance = (Vector2.new(screenPos.X, screenPos.Y) - viewportCenter).Magnitude

-- 98% lock: target can go slightly outside FOV before breaking lock
if screenDistance > FovSize + SwitchThreshold then return false end

return true
end

-- Initialize for existing players
for _, player in ipairs(Players:GetPlayers()) do
CreateESP(player)
if player.Character then
ApplyChams(player)
end
end

Players.PlayerAdded:Connect(function(player)
CreateESP(player)
player.CharacterAdded:Connect(function()
task.wait(0.5)
ApplyChams(player)
end)
if player.Character then
ApplyChams(player)
end
end)

Players.PlayerRemoving:Connect(function(player)
RemoveESP(player)
RemoveChams(player)
end)

-- Team change detection
LocalPlayer:GetPropertyChangedSignal("Team"):Connect(function()
for _, player in ipairs(Players:GetPlayers()) do
if player ~= LocalPlayer then
RemoveChams(player)
task.wait(0.1)
if player.Character then
ApplyChams(player)
end
end
end
end)

-- ==================== AIM TAB ====================
AimTab:CreateToggle({
Name = "HEAD LOCK",
CurrentValue = false,
Flag = "HeadLockToggle",
Callback = function(Value)
lockEnabled = Value
if not Value then
currentTarget = nil
end
end,
})

AimTab:CreateToggle({
Name = "AUTO AIMBOT",
CurrentValue = false,
Flag = "AutoAimbotToggle",
Callback = function(Value)
autoAimbot = Value
if not Value then
currentTarget = nil
end
end,
})

AimTab:CreateToggle({
Name = "Aim Players",
CurrentValue = false,
Flag = "AimPlayersToggle",
Callback = function(Value)
AimPlayers = Value
if not Value and not AimNPCs then
currentTarget = nil
end
end,
})

AimTab:CreateToggle({
Name = "Aim NPCs",
CurrentValue = false,
Flag = "AimNPCsToggle",
Callback = function(Value)
AimNPCs = Value
if not Value and not AimPlayers then
currentTarget = nil
end
end,
})

AimTab:CreateToggle({
Name = "Show AIM FOV CIRCLE",
CurrentValue = false,
Flag = "ShowFovToggle",
Callback = function(Value)
showFov = Value
end,
})

AimTab:CreateSlider({
Name = "Smoothness",
Range = {0.05, 1},
Increment = 0.01,
Suffix = "",
CurrentValue = 0.25,
Flag = "SmoothnessSlider",
Callback = function(Value)
Smoothness = Value
end,
})

AimTab:CreateSlider({
Name = "Aim Fov Circle Size",
Range = {30, 400},
Increment = 5,
Suffix = " px",
CurrentValue = 150,
Flag = "FovSizeSlider",
Callback = function(Value)
FovSize = Value
end,
})

AimTab:CreateSlider({
Name = "Switch Threshold",
Range = {0, 200},
Increment = 5,
Suffix = " px",
CurrentValue = 30,
Flag = "SwitchThresholdSlider",
Callback = function(Value)
SwitchThreshold = Value
end,
})

AimTab:CreateColorPicker({
Name = "Aim Fov Circle Color",
Color = Color3.fromRGB(255, 255, 255),
Flag = "FovColorPicker",
Callback = function(Value)
FovColor = Value
end,
})

-- ==================== ESP TAB ====================
EspTab:CreateToggle({
Name = "ESP PLAYER",
CurrentValue = false,
Flag = "EspToggle",
Callback = function(Value)
espEnabled = Value
if not Value then
HideAllESP()
HideAllNPCESP()
HideAllChams()
end
end,
})

EspTab:CreateToggle({
Name = "ESP NPCs",
CurrentValue = false,
Flag = "EspNPCsToggle",
Callback = function(Value)
EspNPCs = Value
if not Value then
HideAllNPCESP()
for npc, _ in pairs(npcChams) do
RemoveNPCChams(npc)
end
end
end,
})

EspTab:CreateToggle({
Name = "Team Check",
CurrentValue = false,
Flag = "TeamCheckToggle",
Callback = function(Value)
TeamCheck = Value
end,
})

EspTab:CreateToggle({
Name = "Use Color Table",
CurrentValue = false,
Flag = "UseColorTableToggle",
Callback = function(Value)
UseColorTable = Value
end,
})

EspTab:CreateToggle({
Name = "Character Chams",
CurrentValue = false,
Flag = "UseChamsToggle",
Callback = function(Value)
UseChams = Value
if not Value then
HideAllChams()
end
end,
})

EspTab:CreateToggle({
Name = "Fill Box",
CurrentValue = false,
Flag = "UseFillBoxToggle",
Callback = function(Value)
UseFillBox = Value
end,
})

EspTab:CreateSlider({
Name = "Chams Transparency",
Range = {0, 1},
Increment = 0.01,
Suffix = "",
CurrentValue = 0.35,
Flag = "ChamsTransparencySlider",
Callback = function(Value)
FillTransparency = Value
end,
})

EspTab:CreateToggle({
Name = "Line",
CurrentValue = false,
Flag = "ShowLineToggle",
Callback = function(Value)
ShowLine = Value
end,
})

EspTab:CreateToggle({
Name = "Name",
CurrentValue = false,
Flag = "ShowNameToggle",
Callback = function(Value)
ShowName = Value
end,
})

EspTab:CreateToggle({
Name = "Health",
CurrentValue = false,
Flag = "ShowHealthToggle",
Callback = function(Value)
ShowHealth = Value
end,
})

EspTab:CreateToggle({
Name = "Distance",
CurrentValue = false,
Flag = "ShowDistanceToggle",
Callback = function(Value)
ShowDistance = Value
end,
})

EspTab:CreateColorPicker({
Name = "Team Color",
Color = Color3.fromRGB(0, 100, 255),
Flag = "TeamColorPicker",
Callback = function(Value)
TeamColor = Value
end,
})

EspTab:CreateColorPicker({
Name = "Enemy Color",
Color = Color3.fromRGB(255, 0, 0),
Flag = "EnemyColorPicker",
Callback = function(Value)
EnemyColor = Value
end,
})

EspTab:CreateColorPicker({
Name = "NPC Color",
Color = Color3.fromRGB(255, 165, 0),
Flag = "NPCColorPicker",
Callback = function(Value)
NPCColor = Value
for npc, highlight in pairs(npcChams) do
if highlight and highlight.Parent then
highlight.FillColor = NPCColor
end
end
end,
})

EspTab:CreateColorPicker({
Name = "Chams Fill Color",
Color = Color3.fromRGB(255, 0, 0),
Flag = "ChamsFillColorPicker",
Callback = function(Value)
ChamsColor = Value
end,
})

EspTab:CreateColorPicker({
Name = "Chams Outline Color",
Color = Color3.fromRGB(255, 255, 255),
Flag = "ChamsOutlineColorPicker",
Callback = function(Value)
ChamsOutlineColor = Value
end,
})

EspTab:CreateColorPicker({
Name = "Health Bar Color",
Color = Color3.fromRGB(0, 255, 0),
Flag = "HealthBarColorPicker",
Callback = function(Value)
HealthBarColor = Value
end,
})

EspTab:CreateColorPicker({
Name = "Health Bar Bg Color",
Color = Color3.fromRGB(255, 0, 0),
Flag = "HealthBarBgColorPicker",
Callback = function(Value)
HealthBarBgColor = Value
end,
})

EspTab:CreateColorPicker({
Name = "Health Text Color",
Color = Color3.fromRGB(255, 255, 255),
Flag = "HealthTextColorPicker",
Callback = function(Value)
HealthTextColor = Value
end,
})

-- Main loop - ESP on Heartbeat
RunService.Heartbeat:Connect(function()
UpdateESP()
UpdateNPCESP()
end)

-- Main loop - Aim on RenderStepped
RunService.RenderStepped:Connect(function()
UpdateFovCircle()
FovCircle.Visible = showFov

if autoAimbot then
-- AUTO AIMBOT: Always picks the closest target every frame
local target = GetNearestHeadInFov()
if target then
currentTarget = target
local targetCFrame = CFrame.new(Camera.CFrame.Position, currentTarget.Position)
Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, Smoothness)
else
currentTarget = nil
end
elseif lockEnabled then
-- HEAD LOCK (98% STICKY): Lock onto target and STAY locked
local targetValid = IsTargetStillValid(currentTarget)

if not targetValid then
-- Only find new target if current one is completely invalid
currentTarget = GetNearestHeadInFov()
end

if currentTarget then
local targetCFrame = CFrame.new(Camera.CFrame.Position, currentTarget.Position)
Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, Smoothness)
end
else
currentTarget = nil
end
end)

Rayfield:Notify({
Title = "ALTIZENLOCK100%",
Content = "98% Sticky Lock restored! All OFF by default.",
Duration = 3,
})
