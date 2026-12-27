local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local Debris = game:GetService("Debris")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local HubStartClock = os.clock()
local Config = {
HubName = "SSS Hub",
Version = "V3.0",
ToggleKey = Enum.KeyCode.RightShift,
GuiImage = "rbxthumb://type=Asset&id=98790516710402&w=420&h=420",
WorldImage = "rbxthumb://type=Asset&id=98790516710402&w=420&h=420",
Accent = Color3.fromRGB(50, 120, 220),
AccentLight = Color3.fromRGB(90, 170, 255),
Gold = Color3.fromRGB(255, 215, 0),
}
local CustomImageID = Config.GuiImage
local CatImage = Config.WorldImage
local TweenFast   = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local TweenSmooth = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local TweenClose  = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
pcall(function()
local oldSnd = game:GetService("SoundService"):FindFirstChild("SSS_Music")
if oldSnd then oldSnd:Destroy() end
end)
for _, n in ipairs({ "SSSHub_V2", "SSSHub_V3", "SangFly", "SSS_BackpackMeo" }) do
local old = PlayerGui:FindFirstChild(n)
if old then old:Destroy() end
end
local function New(class, props, parent)
local o = Instance.new(class)
if props then
for k, v in pairs(props) do o[k] = v end
end
if parent then o.Parent = parent end
return o
end
local function CatIcon(parent, size, position, anchor)
local img = New("ImageLabel", {
Name = "CatIcon",
Size = UDim2.new(0, size, 0, size),
Position = position,
AnchorPoint = anchor or Vector2.zero,
BackgroundTransparency = 1,
Image = CustomImageID,
ScaleType = Enum.ScaleType.Crop,
}, parent)
New("UICorner", { CornerRadius = UDim.new(1, 0) }, img)
return img
end
local OnDestroyHooks = {}
local Maid = { list = {} }
function Maid.add(conn)
table.insert(Maid.list, conn)
return conn
end
function Maid.clean()
for _, c in ipairs(Maid.list) do
pcall(function() c:Disconnect() end)
end
table.clear(Maid.list)
end
local function MakeDraggable(handle, target)
target = target or handle
local dragging, dragStart, startPos = false, nil, nil
local moved = false
handle.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
moved = false
dragStart = input.Position
startPos = target.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
end
end)
end
end)
local conn = UserInputService.InputChanged:Connect(function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch) then
local d = input.Position - dragStart
if d.Magnitude > 6 then moved = true end
if moved then
target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
startPos.Y.Scale, startPos.Y.Offset + d.Y)
end
end
end)
return function() return moved end, conn
end
local ScreenGui = New("ScreenGui", {
Name = "SSSHub_V3",
ResetOnSpawn = false,
DisplayOrder = 10,
}, PlayerGui)
local NotifyHolder = New("Frame", {
Name = "NotifyHolder",
AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 16),
Size = UDim2.new(0, 280, 0, 200),
BackgroundTransparency = 1,
ZIndex = 50,
}, ScreenGui)
New("UIListLayout", {
Padding = UDim.new(0, 6),
HorizontalAlignment = Enum.HorizontalAlignment.Center,
SortOrder = Enum.SortOrder.LayoutOrder,
}, NotifyHolder)
local function Notify(text)
local lbl = New("TextLabel", {
Size = UDim2.new(0, 280, 0, 34),
BackgroundColor3 = Color3.fromRGB(25, 25, 35),
BackgroundTransparency = 0.15,
Text = text,
TextColor3 = Color3.fromRGB(255, 255, 255),
TextSize = 14,
Font = Enum.Font.GothamBold,
TextWrapped = true,
}, NotifyHolder)
New("UICorner", { CornerRadius = UDim.new(0, 8) }, lbl)
New("UIStroke", { Color = Config.Gold, Thickness = 1, Transparency = 0.5 }, lbl)
task.delay(2.2, function()
if lbl then lbl:Destroy() end
end)
end
local Loading = { done = false }
do
local green = Color3.fromRGB(0, 255, 70)
local greenDim = Color3.fromRGB(0, 110, 40)
local greenHead = Color3.fromRGB(190, 255, 200)
local lg = New("ScreenGui", { Name = "SSS_Loading", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 100 }, PlayerGui)
local bg = New("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Active = true }, lg)
local glyphs = "01ABCDEFXYZ#$%@!?[]{}~^*+-="
local COLS = 20
local cols = {}
for i = 1, COLS do
local l = New("TextLabel", {
Size = UDim2.new(1 / COLS, 0, 0, 360), BackgroundTransparency = 1,
RichText = true, Font = Enum.Font.Code, TextSize = 16, Text = "",
TextYAlignment = Enum.TextYAlignment.Top,
}, bg)
cols[i] = { label = l, y = -math.random(0, 600), speed = math.random(140, 360), x = (i - 1) / COLS }
end
local function hexLine(n)
local t = {}
for k = 1, n do t[k] = ("%X"):format(math.random(0, 15)) end
return table.concat(t)
end
local acc = 0
local rain = RunService.RenderStepped:Connect(function(dt)
acc += dt
local reroll = acc > 0.09
if reroll then acc = 0 end
local h = bg.AbsoluteSize.Y
for _, c in ipairs(cols) do
c.y += c.speed * dt
if c.y > h then c.y = -360 c.speed = math.random(140, 360) end
c.label.Position = UDim2.new(c.x, 0, 0, c.y)
if reroll then
local t = {}
for k = 1, 18 do
local r = math.random(#glyphs)
local hex = (k == 1) and "BEFFC8" or (k <= 4 and "00FF46" or "006E28")
t[k] = "<font color=\"#" .. hex .. "\">" .. glyphs:sub(r, r) .. "</font>"
end
c.label.Text = table.concat(t, "\n")
end
end
end)
local box = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 440, 0, 210),
BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.08,
}, bg)
New("UIStroke", { Color = green, Thickness = 2 }, box)
New("UICorner", { CornerRadius = UDim.new(0, 6) }, box)
local head = New("TextLabel", {
Position = UDim2.new(0, 12, 0, 6), Size = UDim2.new(1, -24, 0, 22), BackgroundTransparency = 1,
TextColor3 = greenHead, Font = Enum.Font.Code, TextSize = 17, Text = "S S S   H U B   / /   N E T W O R K   B R E A C H",
TextXAlignment = Enum.TextXAlignment.Left,
}, box)
local log = New("TextLabel", {
Position = UDim2.new(0, 12, 0, 34), Size = UDim2.new(1, -24, 1, -86), BackgroundTransparency = 1,
TextColor3 = green, Font = Enum.Font.Code, TextSize = 14, Text = "",
TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
}, box)
local pct = New("TextLabel", {
AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, -34), Size = UDim2.new(1, -24, 0, 18),
BackgroundTransparency = 1, TextColor3 = green, Font = Enum.Font.Code, TextSize = 14, Text = "0%",
TextXAlignment = Enum.TextXAlignment.Left,
}, box)
local barBg = New("Frame", {
AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, -12), Size = UDim2.new(1, -24, 0, 14),
BackgroundTransparency = 1,
}, box)
New("UIStroke", { Color = green, Thickness = 1 }, barBg)
local fill = New("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = green, BorderSizePixel = 0 }, barBg)
task.spawn(function()
while bg.Parent do
task.wait(math.random(8, 16) / 10)
if not bg.Parent then break end
head.TextColor3 = Color3.fromRGB(255, 60, 60)
task.wait(0.05)
if head.Parent then head.TextColor3 = greenHead end
end
end)
local skip = false
bg.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then skip = true end
end)
local function pause(t) if not skip then task.wait(t) end end
task.spawn(function()
local steps = {
"> SSS HUB // booting kernel...",
"> giai ma payload ........ 0x" .. hexLine(10),
"> mount giao dien ........ OK",
"> nap visual engine ...... OK",
"> nap shader ............. OK",
"> mount backpack meo ..... OK",
"> sync camera + pov ...... OK",
"> xac thuc chu ky ........ " .. hexLine(8),
"> ACCESS GRANTED",
}
local text = ""
for i, line in ipairs(steps) do
if skip then break end
for c = 1, #line do
if skip then break end
log.Text = text .. line:sub(1, c) .. "_"
task.wait(0.01)
end
text = text .. line .. "\n"
log.Text = text
local p = i / #steps
fill.Size = UDim2.new(p, 0, 1, 0)
pct.Text = math.floor(p * 100) .. "%"
pause(0.14)
end
log.Text = text
fill.Size = UDim2.new(1, 0, 1, 0)
pct.Text = "100%"
pause(0.35)
rain:Disconnect()
TweenService:Create(bg, TweenInfo.new(0.4), { BackgroundTransparency = 1 }):Play()
for _, d in ipairs(bg:GetDescendants()) do
if d:IsA("TextLabel") then TweenService:Create(d, TweenInfo.new(0.4), { TextTransparency = 1 }):Play() end
end
box.Visible = false
task.wait(0.45)
lg:Destroy()
Loading.done = true
end)
end
local FloatingBtn = New("ImageButton", {
Name = "FloatingBtn",
Position = UDim2.new(0, 20, 0.5, -25),
Size = UDim2.new(0, 50, 0, 50),
BackgroundColor3 = Color3.fromRGB(25, 25, 35),
Image = CustomImageID,
ScaleType = Enum.ScaleType.Crop,
Active = true,
}, ScreenGui)
New("UICorner", { CornerRadius = UDim.new(1, 0) }, FloatingBtn)
New("UIStroke", { Thickness = 2, Color = Config.Gold }, FloatingBtn)
local Background = New("ImageLabel", {
Name = "Background",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Size = UDim2.new(0, 0, 0, 0),
BackgroundColor3 = Color3.fromRGB(25, 25, 35),
BackgroundTransparency = 0.1,
BorderSizePixel = 0,
Image = CustomImageID,
ScaleType = Enum.ScaleType.Crop,
ClipsDescendants = true,
Active = true,
}, ScreenGui)
New("UICorner", { CornerRadius = UDim.new(0, 12) }, Background)
local TitleFont = Enum.Font.GothamBlack
pcall(function() TitleFont = Font.fromName("Double Feature") end)
local Title = New("TextLabel", {
Name = "Title",
Size = UDim2.new(0, 200, 0, 40),
Position = UDim2.new(0, 52, 0, 5),
BackgroundTransparency = 1,
Text = Config.HubName .. " " .. Config.Version,
TextColor3 = Config.Gold,
TextSize = 22,
Font = TitleFont,
TextXAlignment = Enum.TextXAlignment.Left,
}, Background)
New("UIStroke", { Thickness = 2, Color = Color3.fromRGB(0, 0, 0) }, Title)
CatIcon(Background, 34, UDim2.new(0, 12, 0, 8), Vector2.zero)
local DragHandle = New("Frame", {
Name = "DragHandle",
Size = UDim2.new(1, -130, 0, 45),
BackgroundTransparency = 1,
Active = true,
}, Background)
Title.Parent = nil
Title.Parent = Background
local _, bgDragConn = MakeDraggable(DragHandle, Background)
Maid.add(bgDragConn)
local floatMoved, floatDragConn = MakeDraggable(FloatingBtn)
Maid.add(floatDragConn)
local function CreateTopBtn(text, posOffset, color)
local btn = New("TextButton", {
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, posOffset, 0, 10),
Size = UDim2.new(0, 30, 0, 30),
BackgroundColor3 = color,
Text = text,
TextColor3 = Color3.fromRGB(255, 255, 255),
TextSize = 15,
Font = Enum.Font.GothamBold,
}, Background)
New("UICorner", { CornerRadius = UDim.new(0, 6) }, btn)
return btn
end
local CloseBtn = CreateTopBtn("X", -10, Color3.fromRGB(200, 50, 50))
local ZoomBtn  = CreateTopBtn("+", -46, Color3.fromRGB(50, 130, 200))
local HideBtn  = CreateTopBtn("-", -82, Color3.fromRGB(100, 100, 115))
local TabSidebar = New("ScrollingFrame", {
Name = "TabSidebar",
BorderSizePixel = 0,
ScrollBarThickness = 3,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
Position = UDim2.new(0, 10, 0, 50),
Size = UDim2.new(0, 135, 1, -60),
BackgroundColor3 = Color3.fromRGB(15, 15, 20),
BackgroundTransparency = 0.35,
}, Background)
New("UICorner", { CornerRadius = UDim.new(0, 8) }, TabSidebar)
New("UIListLayout", {
Padding = UDim.new(0, 6),
HorizontalAlignment = Enum.HorizontalAlignment.Center,
SortOrder = Enum.SortOrder.LayoutOrder,
}, TabSidebar)
New("UIPadding", { PaddingTop = UDim.new(0, 8) }, TabSidebar)
local ContentContainer = New("Frame", {
Name = "ContentContainer",
Position = UDim2.new(0, 155, 0, 50),
Size = UDim2.new(1, -165, 1, -60),
BackgroundColor3 = Color3.fromRGB(15, 15, 20),
BackgroundTransparency = 0.45,
ClipsDescendants = true,
}, Background)
New("UICorner", { CornerRadius = UDim.new(0, 8) }, ContentContainer)
local SangFly = {
gui = nil, flying = false, up = false, down = false,
speed = 1, bv = nil, bg = nil, flyConn = nil, dragConn = nil,
}
local function SangFly_StopFly()
SangFly.flying = false
if SangFly.flyConn then SangFly.flyConn:Disconnect() SangFly.flyConn = nil end
if SangFly.bv then SangFly.bv:Destroy() SangFly.bv = nil end
if SangFly.bg then SangFly.bg:Destroy() SangFly.bg = nil end
local char = LocalPlayer.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum then hum.PlatformStand = false end
end
local function SangFly_StartFly()
local char = LocalPlayer.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not hrp or not hum then return end
SangFly_StopFly()
SangFly.flying = true
hum.PlatformStand = true
local bv = New("BodyVelocity", { MaxForce = Vector3.new(1e9, 1e9, 1e9), Velocity = Vector3.zero }, hrp)
SangFly.bv = bv
local bg = New("BodyGyro", { MaxTorque = Vector3.new(1e9, 1e9, 1e9), P = 9e4 }, hrp)
SangFly.bg = bg
SangFly.flyConn = RunService.RenderStepped:Connect(function()
local cam = workspace.CurrentCamera
bg.CFrame = cam.CFrame
local vel = Vector3.zero
local dir = hum.MoveDirection
if dir.Magnitude > 0 then
local look = cam.CFrame.LookVector
local right = cam.CFrame.RightVector
local flatLook = Vector3.new(look.X, 0, look.Z)
local flatRight = Vector3.new(right.X, 0, right.Z)
local fwd = flatLook.Magnitude > 0 and dir:Dot(flatLook.Unit) or 0
local side = flatRight.Magnitude > 0 and dir:Dot(flatRight.Unit) or 0
vel = look * fwd + right * side
end
if SangFly.up then vel = vel + Vector3.new(0, 1, 0) end
if SangFly.down then vel = vel - Vector3.new(0, 1, 0) end
bv.Velocity = vel * SangFly.speed * 50
end)
end
local function CloseSangFly()
SangFly_StopFly()
SangFly.up = false
SangFly.down = false
if SangFly.dragConn then SangFly.dragConn:Disconnect() SangFly.dragConn = nil end
if SangFly.gui then SangFly.gui:Destroy() SangFly.gui = nil end
end
Maid.add(LocalPlayer.CharacterAdded:Connect(function()
SangFly_StopFly()
if SangFly.gui then
local fb = SangFly.gui:FindFirstChild("FlyBtnRef")
if fb and fb.Value then fb.Value.Text = "fly" end
end
end))
local function OpenSangFly()
if SangFly.gui then return end
local gui = New("ScreenGui", { Name = "SangFly", ResetOnSpawn = false }, PlayerGui)
SangFly.gui = gui
local main = New("ImageLabel", {
Size = UDim2.new(0, 240, 0, 120),
Position = UDim2.new(0, 90, 0.4, 0),
BackgroundColor3 = Color3.fromRGB(25, 25, 35),
BackgroundTransparency = 0.1,
BorderSizePixel = 0,
Image = CustomImageID,
ScaleType = Enum.ScaleType.Crop,
ClipsDescendants = true,
}, gui)
New("UICorner", { CornerRadius = UDim.new(0, 10) }, main)
local function makeBtn(parent, text, x, y, w, color, textSize)
local b = New("TextButton", {
Size = UDim2.new(0, w, 0, 40),
Position = UDim2.new(0, x, 0, y),
BackgroundColor3 = color,
BackgroundTransparency = 0.75,
Text = text,
TextColor3 = Color3.new(1, 1, 1),
TextStrokeTransparency = 0.3,
TextStrokeColor3 = Color3.new(0, 0, 0),
TextSize = textSize or 18,
Font = Enum.Font.GothamBold,
BorderSizePixel = 0,
}, parent)
New("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1, Transparency = 0.4 }, b)
return b
end
local closeBtn = makeBtn(main, "X", 0, 0, 60, Color3.fromRGB(220, 30, 0), 24)
local miniBtn  = makeBtn(main, "-", 60, 0, 60, Color3.fromRGB(190, 150, 230), 24)
local dragBar  = makeBtn(main, "SANG FLY (kéo)", 120, 0, 120, Color3.fromRGB(240, 40, 240), 12)
dragBar.AutoButtonColor = false
local body = New("Frame", {
Size = UDim2.new(0, 240, 0, 80),
Position = UDim2.new(0, 0, 0, 40),
BackgroundTransparency = 1,
}, main)
local upBtn   = makeBtn(body, "UP", 0, 0, 60, Color3.fromRGB(80, 255, 150))
local plusBtn = makeBtn(body, "+", 60, 0, 60, Color3.fromRGB(120, 140, 255), 24)
local title   = makeBtn(body, "SANG FLY V1.0", 120, 0, 120, Color3.fromRGB(240, 40, 240), 14)
title.Active = false
title.AutoButtonColor = false
local downBtn    = makeBtn(body, "DOWN", 0, 40, 60, Color3.fromRGB(220, 255, 100))
local minusBtn   = makeBtn(body, "-", 60, 40, 60, Color3.fromRGB(120, 255, 255), 24)
local speedLabel = makeBtn(body, tostring(SangFly.speed), 120, 40, 60, Color3.fromRGB(255, 90, 0), 24)
speedLabel.Active = false
speedLabel.AutoButtonColor = false
local flyBtn = makeBtn(body, "fly", 180, 40, 60, Color3.fromRGB(255, 240, 40))
New("ObjectValue", { Name = "FlyBtnRef", Value = flyBtn }, gui)
local _, dconn = MakeDraggable(dragBar, main)
SangFly.dragConn = dconn
flyBtn.MouseButton1Click:Connect(function()
if SangFly.flying then
SangFly_StopFly()
flyBtn.Text = "fly"
else
SangFly_StartFly()
if SangFly.flying then flyBtn.Text = "ON" end
end
end)
plusBtn.MouseButton1Click:Connect(function()
SangFly.speed = math.min(SangFly.speed + 1, 20)
speedLabel.Text = tostring(SangFly.speed)
end)
minusBtn.MouseButton1Click:Connect(function()
SangFly.speed = math.max(SangFly.speed - 1, 1)
speedLabel.Text = tostring(SangFly.speed)
end)
upBtn.MouseButton1Down:Connect(function() SangFly.up = true end)
upBtn.MouseButton1Up:Connect(function() SangFly.up = false end)
upBtn.MouseLeave:Connect(function() SangFly.up = false end)
downBtn.MouseButton1Down:Connect(function() SangFly.down = true end)
downBtn.MouseButton1Up:Connect(function() SangFly.down = false end)
downBtn.MouseLeave:Connect(function() SangFly.down = false end)
miniBtn.MouseButton1Click:Connect(function()
body.Visible = not body.Visible
miniBtn.Text = body.Visible and "-" or "+"
end)
closeBtn.MouseButton1Click:Connect(CloseSangFly)
end
local function ToggleSangFly()
if SangFly.gui then CloseSangFly() else OpenSangFly() end
end
local RespawnHooks = {}
local function OnRespawn(fn) table.insert(RespawnHooks, fn) end
Maid.add(LocalPlayer.CharacterAdded:Connect(function()
task.wait(1)
for _, fn in ipairs(RespawnHooks) do
task.spawn(function() pcall(fn) end)
end
end))
local function GetHumanoid()
local char = LocalPlayer.Character
return char and char:FindFirstChildOfClass("Humanoid")
end
local function GetRoot()
local char = LocalPlayer.Character
return char and char:FindFirstChild("HumanoidRootPart")
end
local Features = { speed = nil, jump = nil, invisible = false, god = false }
local origTransparency = setmetatable({}, { __mode = "k" })
Maid.add(RunService.Heartbeat:Connect(function()
local hum = GetHumanoid()
if not hum then return end
if Features.speed then hum.WalkSpeed = Features.speed end
if Features.jump then
hum.UseJumpPower = true
hum.JumpPower = Features.jump
end
if Features.god then
hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
hum.MaxHealth = math.huge
hum.Health = math.huge
end
end))
local function SetSpeed(v)
local hum = GetHumanoid()
if v <= 16 then
Features.speed = nil
if hum then hum.WalkSpeed = 16 end
else
Features.speed = v
end
end
local function SetJump(v)
local hum = GetHumanoid()
if v <= 50 then
Features.jump = nil
if hum then hum.UseJumpPower = true hum.JumpPower = 50 end
else
Features.jump = v
end
end
local function ApplyInvisible(on)
local char = LocalPlayer.Character
if not char then return end
for _, d in ipairs(char:GetDescendants()) do
if d:IsA("BasePart") or d:IsA("Decal") then
if on then
if origTransparency[d] == nil then origTransparency[d] = d.Transparency end
d.Transparency = 1
elseif origTransparency[d] ~= nil then
d.Transparency = origTransparency[d]
origTransparency[d] = nil
end
end
end
end
OnRespawn(function()
if Features.invisible then ApplyInvisible(true) end
end)
local function SetGod(on)
Features.god = on
local hum = GetHumanoid()
if not hum then return end
if not on then
hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
hum.MaxHealth = 100
hum.Health = 100
end
end
local aimConn = nil
local AimFov = 200
local function GetAimTarget()
local cam = workspace.CurrentCamera
local center = cam.ViewportSize / 2
local best, bestDist = nil, AimFov
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= LocalPlayer and plr.Character then
local head = plr.Character:FindFirstChild("Head")
local hum = plr.Character:FindFirstChildOfClass("Humanoid")
if head and hum and hum.Health > 0 then
local pos, onScreen = cam:WorldToViewportPoint(head.Position)
if onScreen then
local d = (Vector2.new(pos.X, pos.Y) - center).Magnitude
if d < bestDist then
best, bestDist = head, d
end
end
end
end
end
return best
end
local function SetAimbot(on)
if aimConn then aimConn:Disconnect() aimConn = nil end
if on then
aimConn = RunService.RenderStepped:Connect(function()
local target = GetAimTarget()
if target then
local cam = workspace.CurrentCamera
cam.CFrame = cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position, target.Position), 0.35)
end
end)
end
end
local function CleanupFeatures()
SetAimbot(false)
SetGod(false)
SetSpeed(16)
SetJump(50)
Features.invisible = false
ApplyInvisible(false)
end
local ShaderOrig = {}
for _, k in ipairs({ "Brightness", "ClockTime", "Ambient", "OutdoorAmbient", "FogEnd", "FogStart", "FogColor" }) do
ShaderOrig[k] = Lighting[k]
end
local function ClearShaderFx()
for _, n in ipairs({ "SSS_CC", "SSS_Bloom", "SSS_Rays" }) do
local o = Lighting:FindFirstChild(n)
if o then o:Destroy() end
end
end
local function ResetShader()
ClearShaderFx()
for k, v in pairs(ShaderOrig) do Lighting[k] = v end
end
local function ApplyShader(p)
ClearShaderFx()
Lighting.Brightness = p.brightness
Lighting.ClockTime = p.clock
Lighting.Ambient = p.ambient
Lighting.OutdoorAmbient = p.ambient
if p.fogEnd then
Lighting.FogStart = 0
Lighting.FogEnd = p.fogEnd
Lighting.FogColor = p.fogColor or p.ambient
else
Lighting.FogStart = ShaderOrig.FogStart
Lighting.FogEnd = ShaderOrig.FogEnd
Lighting.FogColor = ShaderOrig.FogColor
end
New("ColorCorrectionEffect", {
Name = "SSS_CC", TintColor = p.tint, Saturation = p.saturation, Contrast = p.contrast,
}, Lighting)
New("BloomEffect", {
Name = "SSS_Bloom", Intensity = p.bloom, Size = 24, Threshold = 1.5,
}, Lighting)
if p.rays and p.rays > 0 then
New("SunRaysEffect", { Name = "SSS_Rays", Intensity = p.rays, Spread = 0.8 }, Lighting)
end
end
local ShaderPresets = {
{ name = "Hoàng Hôn", brightness = 2, clock = 17.5, ambient = Color3.fromRGB(120, 80, 70),
tint = Color3.fromRGB(255, 200, 160), saturation = 0.2, contrast = 0.1, bloom = 0.6, rays = 0.1 },
{ name = "Đêm Trăng", brightness = 1, clock = 0, ambient = Color3.fromRGB(40, 50, 90),
tint = Color3.fromRGB(170, 190, 255), saturation = -0.1, contrast = 0.15, bloom = 0.4, rays = 0 },
{ name = "Rực Rỡ", brightness = 3, clock = 14, ambient = Color3.fromRGB(110, 110, 110),
tint = Color3.fromRGB(255, 255, 255), saturation = 0.5, contrast = 0.1, bloom = 0.8, rays = 0.15 },
{ name = "Điện Ảnh (Cinematic)", brightness = 2, clock = 15, ambient = Color3.fromRGB(90, 85, 80),
tint = Color3.fromRGB(255, 235, 210), saturation = -0.15, contrast = 0.25, bloom = 0.5, rays = 0.05 },
{ name = "Vaporwave", brightness = 2, clock = 19, ambient = Color3.fromRGB(150, 80, 200),
tint = Color3.fromRGB(255, 170, 255), saturation = 0.6, contrast = 0.15, bloom = 0.9, rays = 0.1 },
{ name = "Kinh Dị", brightness = 0.5, clock = 0, ambient = Color3.fromRGB(30, 10, 10),
tint = Color3.fromRGB(255, 170, 170), saturation = -0.4, contrast = 0.3, bloom = 0.3, rays = 0,
fogEnd = 150, fogColor = Color3.fromRGB(20, 0, 0) },
{ name = "Hoạt Hình (Cartoon)", brightness = 3, clock = 13, ambient = Color3.fromRGB(140, 140, 140),
tint = Color3.fromRGB(255, 255, 255), saturation = 0.8, contrast = 0.2, bloom = 0.3, rays = 0.1 },
{ name = "Sương Mù Buổi Sáng", brightness = 2, clock = 7, ambient = Color3.fromRGB(150, 150, 160),
tint = Color3.fromRGB(230, 240, 255), saturation = -0.05, contrast = 0.05, bloom = 0.3, rays = 0.2,
fogEnd = 400, fogColor = Color3.fromRGB(200, 210, 225) },
}
local SparkleTex = "rbxasset://textures/particles/sparkles_main.dds"
local Visual = { fire = false, aura = nil, sky = false, decal = false }
local visualFires = {}
local rainbowConn = nil
local savedSkies = {}
local decalList = {}
local function ClearFire()
for _, f in ipairs(visualFires) do
if f then f:Destroy() end
end
table.clear(visualFires)
if rainbowConn then rainbowConn:Disconnect() rainbowConn = nil end
end
local function ApplyFire()
ClearFire()
local char = LocalPlayer.Character
if not char then return end
for _, part in ipairs(char:GetChildren()) do
if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
local fire = New("Fire", { Name = "SSS_Fire", Size = 6, Heat = 10 }, part)
table.insert(visualFires, fire)
end
end
rainbowConn = RunService.RenderStepped:Connect(function()
local h = (os.clock() * 0.5) % 1
for _, f in ipairs(visualFires) do
if f.Parent then
f.Color = Color3.fromHSV(h, 1, 1)
f.SecondaryColor = Color3.fromHSV((h + 0.2) % 1, 1, 1)
end
end
end)
end
local AuraPresets = {
{ name = "Aura Cầu Vồng", rainbow = true, wings = true, halo = true, spin = 1.3, radius = 3.2 },
{ name = "Aura Mèo", c1 = Color3.fromRGB(255, 200, 230), c2 = Color3.fromRGB(255, 120, 180),
texture = CatImage, dustTexture = CatImage, wings = false, halo = true, spin = 0.9, radius = 2.7, dustRate = 7 },
{ name = "Aura Thiên Hà", c1 = Color3.fromRGB(150, 70, 255), c2 = Color3.fromRGB(60, 180, 255),
wings = true, halo = true, spin = 1.1, radius = 3.4 },
{ name = "Aura Vàng Thần Thánh", c1 = Color3.fromRGB(255, 225, 90), c2 = Color3.fromRGB(255, 150, 30),
wings = true, halo = true, spin = 1.0, radius = 3.0 },
{ name = "Aura Tuyết Rơi", c1 = Color3.fromRGB(255, 255, 255), c2 = Color3.fromRGB(170, 215, 255),
wings = false, halo = true, spin = 0.6, radius = 2.9, dustAccel = -6 },
{ name = "Aura Địa Ngục", c1 = Color3.fromRGB(255, 60, 0), c2 = Color3.fromRGB(110, 0, 0),
wings = true, halo = true, spin = 1.7, radius = 3.1, dustAccel = 7 },
{ name = "Aura Mưa Mèo", c1 = Color3.fromRGB(255, 190, 220), c2 = Color3.fromRGB(255, 140, 200),
texture = CatImage, dustTexture = CatImage, wings = false, halo = false, spin = 0.8, radius = 2.6, dustAccel = -5, dustRate = 10 },
{ name = "Aura Hoa Anh Đào", c1 = Color3.fromRGB(255, 185, 210), c2 = Color3.fromRGB(255, 120, 170),
wings = true, halo = true, spin = 0.9, radius = 3.0, dustAccel = -3 },
}
local AuraActive = { parts = {}, conns = {} }
local function Aura_Track(obj)
table.insert(AuraActive.parts, obj)
return obj
end
local function ClearAura()
for _, c in ipairs(AuraActive.conns) do
if c then pcall(function() c:Disconnect() end) end
end
table.clear(AuraActive.conns)
for _, p in ipairs(AuraActive.parts) do
if p then p:Destroy() end
end
table.clear(AuraActive.parts)
end
local function Aura_MakeAnchor()
return Aura_Track(New("Part", {
Name = "SSS_AuraAnchor", Size = Vector3.new(0.2, 0.2, 0.2), Transparency = 1,
Anchored = false, CanCollide = false, CanQuery = false, CanTouch = false, Massless = true,
}, workspace))
end
local function Aura_MakeRing(anchor, radius, thick, segs, texture)
local atts, beams = {}, {}
for i = 1, segs do
atts[i] = New("Attachment", {
Name = "SSS_RingPt",
CFrame = CFrame.Angles(0, (i - 1) / segs * math.pi * 2, 0) * CFrame.new(radius, 0, 0),
}, anchor)
end
for i = 1, segs do
local beam = New("Beam", {
Name = "SSS_RingBeam",
Attachment0 = atts[i], Attachment1 = atts[i % segs + 1],
Width0 = thick, Width1 = thick * 0.35, FaceCamera = true,
Texture = texture or "", TextureMode = Enum.TextureMode.Wrap, TextureSpeed = 1.6, TextureLength = 1.6,
CurveSize0 = radius * 0.55, CurveSize1 = -radius * 0.55,
LightEmission = 1, Segments = 8, Transparency = NumberSequence.new(0.05, 0.3),
}, anchor)
Aura_Track(beam)
table.insert(beams, beam)
end
return beams
end
local function Aura_MakeWing(side, col)
local spikes = {}
for i = 1, 4 do
local len = 1.3 + i * 0.6
local wedge = Aura_Track(New("WedgePart", {
Name = "SSS_WingSpike", Size = Vector3.new(0.16, 0.45, len),
Material = Enum.Material.Neon, Color = col,
Anchored = false, CanCollide = false, CanQuery = false, CanTouch = false, Massless = true,
}, workspace))
table.insert(spikes, { part = wedge, len = len, i = i })
end
return spikes
end
local function Aura_UpdateWing(spikes, hrp, side, t)
for _, s in ipairs(spikes) do
local frac = s.i / 4
local flutter = math.sin(t * 3 + s.i) * 0.06
local a = math.rad(18 + frac * 65 + flutter * 40)
local dir = (hrp.CFrame.UpVector * math.cos(a) + hrp.CFrame.RightVector * side * math.sin(a) - hrp.CFrame.LookVector * 0.3)
dir = dir.Unit
local basePos = hrp.Position + hrp.CFrame.RightVector * side * 0.55 + hrp.CFrame.UpVector * 0.4
local tip = basePos + dir * s.len
s.part.CFrame = CFrame.lookAt(basePos + (tip - basePos) / 2, basePos + (tip - basePos) / 2 - dir)
end
end
local function ApplyAura(preset)
ClearAura()
Visual.aura = preset
local hrp = GetRoot()
local head = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Head")
if not hrp then return end
local function colors(t)
if preset.rainbow then
local h = (t * 0.25) % 1
return Color3.fromHSV(h, 1, 1), Color3.fromHSV((h + 0.5) % 1, 1, 1)
end
return preset.c1 or Color3.fromRGB(150, 180, 255), preset.c2 or Color3.fromRGB(255, 255, 255)
end
local groundAnchor = Aura_MakeAnchor()
local groundBeams = Aura_MakeRing(groundAnchor, preset.radius or 3, 0.55, 10, preset.texture)
local haloBeams
local haloAnchor
if preset.halo and head then
haloAnchor = Aura_MakeAnchor()
haloBeams = Aura_MakeRing(haloAnchor, (preset.radius or 3) * 0.42, 0.3, 8, preset.texture)
end
local leftWing, rightWing
if preset.wings then
local c1 = colors(0)
leftWing = Aura_MakeWing(-1, c1)
rightWing = Aura_MakeWing(1, c1)
end
local dust = New("ParticleEmitter", {
Name = "SSS_AuraDust",
Texture = preset.dustTexture or SparkleTex,
Rate = preset.dustRate or 18,
Lifetime = NumberRange.new(1, 1.7),
Speed = NumberRange.new(1, 2.5),
SpreadAngle = Vector2.new(180, 180),
Acceleration = Vector3.new(0, preset.dustAccel or 2, 0),
LightEmission = 1,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(1, 0) }),
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) }),
})
do
local c1, c2 = colors(0)
dust.Color = ColorSequence.new(c1, c2)
end
dust.Parent = hrp
Aura_Track(dust)
local burst = New("ParticleEmitter", {
Name = "SSS_AuraBurst", Texture = SparkleTex, Rate = 0,
Lifetime = NumberRange.new(0.5, 0.9), Speed = NumberRange.new(14, 24),
SpreadAngle = Vector2.new(180, 180), LightEmission = 1,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.3), NumberSequenceKeypoint.new(1, 0) }),
}, groundAnchor)
Aura_Track(burst)
local t0 = os.clock()
local groundAngle, haloAngle, pulse, nextPulse = 0, 0, 0, 3
local conn = RunService.RenderStepped:Connect(function(dt)
if not hrp.Parent then return end
local t = os.clock() - t0
pulse = math.max(0, pulse - dt / 0.6)
if t > nextPulse then
pulse = 1
nextPulse = t + 3 + math.random() * 2
burst:Emit(26)
end
local spin = (preset.spin or 1) * (1 + pulse * 1.6)
groundAngle += dt * spin
haloAngle -= dt * spin * 1.4
groundAnchor.CFrame = hrp.CFrame * CFrame.new(0, -2.9, 0) * CFrame.Angles(0, groundAngle, 0)
if haloAnchor and head then
haloAnchor.CFrame = head.CFrame * CFrame.new(0, 1.6, 0) * CFrame.Angles(math.rad(72), haloAngle, 0)
end
local c1, c2 = colors(t)
local flashC1 = c1:Lerp(Color3.new(1, 1, 1), pulse * 0.55)
local flashC2 = c2:Lerp(Color3.new(1, 1, 1), pulse * 0.55)
local cseq = ColorSequence.new(flashC1, flashC2)
for _, b in ipairs(groundBeams) do b.Color = cseq end
if haloBeams then for _, b in ipairs(haloBeams) do b.Color = cseq end end
dust.Color = ColorSequence.new(c1, c2)
if leftWing then
Aura_UpdateWing(leftWing, hrp, -1, t)
Aura_UpdateWing(rightWing, hrp, 1, t)
for _, s in ipairs(leftWing) do s.part.Color = flashC1 end
for _, s in ipairs(rightWing) do s.part.Color = flashC1 end
end
end)
table.insert(AuraActive.conns, conn)
end
local function SetSky(on)
Visual.sky = on
local old = Lighting:FindFirstChild("SSS_Sky")
if old then old:Destroy() end
if on then
for _, s in ipairs(Lighting:GetChildren()) do
if s:IsA("Sky") then
table.insert(savedSkies, s)
s.Parent = nil
end
end
New("Sky", {
Name = "SSS_Sky",
SkyboxBk = CatImage, SkyboxDn = CatImage, SkyboxFt = CatImage,
SkyboxLf = CatImage, SkyboxRt = CatImage, SkyboxUp = CatImage,
StarCount = 0,
}, Lighting)
else
for _, s in ipairs(savedSkies) do s.Parent = Lighting end
table.clear(savedSkies)
end
end
local function ClearDecals()
for _, d in ipairs(decalList) do
if d then d:Destroy() end
end
table.clear(decalList)
end
local function SetDecals(on)
Visual.decal = on
ClearDecals()
if not on then return end
task.spawn(function()
local faces = Enum.NormalId:GetEnumItems()
local parts = 0
for _, obj in ipairs(workspace:GetDescendants()) do
if not Visual.decal or parts >= 200 then break end
if obj:IsA("BasePart") and not obj:IsA("Terrain")
and obj.Size.Magnitude > 2 and obj.Name:sub(1, 4) ~= "SSS_" then
local model = obj:FindFirstAncestorOfClass("Model")
local isCharacter = model and model:FindFirstChildOfClass("Humanoid")
if not isCharacter then
for _, face in ipairs(faces) do
local d = New("Decal", { Name = "SSS_Decal", Texture = CatImage, Face = face }, obj)
table.insert(decalList, d)
end
parts += 1
if parts % 20 == 0 then task.wait() end
end
end
end
end)
end
local TrailFx = { on = false, objs = {} }
local function ClearTrail()
for _, o in ipairs(TrailFx.objs) do
if o then o:Destroy() end
end
table.clear(TrailFx.objs)
end
local function ApplyTrail()
ClearTrail()
local hrp = GetRoot()
if not hrp then return end
local a0 = New("Attachment", { Name = "SSS_TrailA0", Position = Vector3.new(0, 1.2, 0) }, hrp)
local a1 = New("Attachment", { Name = "SSS_TrailA1", Position = Vector3.new(0, -1.8, 0) }, hrp)
local trail = New("Trail", {
Name = "SSS_Trail",
Attachment0 = a0,
Attachment1 = a1,
Lifetime = 0.9,
LightEmission = 1,
MinLength = 0.05,
Transparency = NumberSequence.new(0.1, 1),
WidthScale = NumberSequence.new(1, 0),
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255, 200, 0)),
ColorSequenceKeypoint.new(0.40, Color3.fromRGB(0, 255, 60)),
ColorSequenceKeypoint.new(0.60, Color3.fromRGB(0, 200, 255)),
ColorSequenceKeypoint.new(0.80, Color3.fromRGB(80, 80, 255)),
ColorSequenceKeypoint.new(1.00, Color3.fromRGB(190, 60, 255)),
}),
}, hrp)
TrailFx.objs = { a0, a1, trail }
end
local RainbowBody = { on = false, conn = nil, parts = {} }
local function StopRainbowBody()
if RainbowBody.conn then RainbowBody.conn:Disconnect() RainbowBody.conn = nil end
for _, rec in ipairs(RainbowBody.parts) do
if rec.part.Parent then
rec.part.Color = rec.color
rec.part.Material = rec.material
end
end
table.clear(RainbowBody.parts)
end
local function StartRainbowBody()
StopRainbowBody()
local char = LocalPlayer.Character
if not char then return end
for _, d in ipairs(char:GetDescendants()) do
if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" and d:FindFirstAncestor("SSS_Rod") == nil then
table.insert(RainbowBody.parts, { part = d, color = d.Color, material = d.Material })
d.Material = Enum.Material.Neon
end
end
RainbowBody.conn = RunService.RenderStepped:Connect(function()
local h = (os.clock() * 0.4) % 1
for i, rec in ipairs(RainbowBody.parts) do
if rec.part.Parent then
rec.part.Color = Color3.fromHSV((h + i * 0.04) % 1, 1, 1)
end
end
end)
end
local CharScale = 1
local function SetCharScale(v)
CharScale = v
local hum = GetHumanoid()
if not hum then return end
if hum.RigType ~= Enum.HumanoidRigType.R15 then
Notify("Đổi kích cỡ chỉ dùng được với R15")
return
end
for _, n in ipairs({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
local val = hum:FindFirstChild(n)
if val then val.Value = v end
end
end
local Spin = { conn = nil, speed = 6 }
local function SetSpin(on)
if Spin.conn then Spin.conn:Disconnect() Spin.conn = nil end
if on then
Spin.conn = RunService.RenderStepped:Connect(function(dt)
local root = GetRoot()
if root and not SangFly.flying then
root.CFrame = root.CFrame * CFrame.Angles(0, dt * Spin.speed, 0)
end
end)
end
end
local function SetFov(v)
local cam = workspace.CurrentCamera
if cam then cam.FieldOfView = v end
end
local function SetHideRobloxUi(on)
pcall(function()
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, not on)
end)
end
local Esp = { on = false, items = {}, conns = {}, updateConn = nil }
local function EspRemove(plr)
local it = Esp.items[plr]
if it then
if it.hl then it.hl:Destroy() end
if it.gui then it.gui:Destroy() end
Esp.items[plr] = nil
end
end
local function EspAdd(plr)
if plr == LocalPlayer then return end
EspRemove(plr)
local char = plr.Character
local head = char and char:FindFirstChild("Head")
if not char or not head then return end
local hl = New("Highlight", {
Name = "SSS_ESP",
Adornee = char,
FillColor = Color3.fromRGB(255, 60, 60),
FillTransparency = 0.6,
OutlineColor = Color3.new(1, 1, 1),
DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
}, char)
local gui = New("BillboardGui", {
Name = "SSS_ESP_Tag",
Adornee = head,
Size = UDim2.new(0, 140, 0, 30),
StudsOffset = Vector3.new(0, 2.5, 0),
AlwaysOnTop = true,
}, head)
local label = New("TextLabel", {
Position = UDim2.new(0, 26, 0, 0),
Size = UDim2.new(1, -26, 1, 0),
BackgroundTransparency = 1,
Text = plr.DisplayName,
TextColor3 = Color3.new(1, 1, 1),
TextStrokeTransparency = 0.3,
TextSize = 14,
Font = Enum.Font.GothamBold,
}, gui)
CatIcon(gui, 22, UDim2.new(0, 0, 0.5, 0), Vector2.new(0, 0.5))
Esp.items[plr] = { hl = hl, gui = gui, label = label }
end
local function SetEsp(on)
Esp.on = on
for _, c in ipairs(Esp.conns) do c:Disconnect() end
table.clear(Esp.conns)
if Esp.updateConn then Esp.updateConn:Disconnect() Esp.updateConn = nil end
for plr in pairs(Esp.items) do EspRemove(plr) end
if not on then return end
local function hook(plr)
if plr == LocalPlayer then return end
EspAdd(plr)
table.insert(Esp.conns, plr.CharacterAdded:Connect(function()
task.wait(0.5)
if Esp.on then EspAdd(plr) end
end))
end
for _, plr in ipairs(Players:GetPlayers()) do hook(plr) end
table.insert(Esp.conns, Players.PlayerAdded:Connect(hook))
table.insert(Esp.conns, Players.PlayerRemoving:Connect(EspRemove))
Esp.updateConn = RunService.RenderStepped:Connect(function()
local myRoot = GetRoot()
for plr, it in pairs(Esp.items) do
local root = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
if root and myRoot and it.label.Parent then
local d = (root.Position - myRoot.Position).Magnitude
it.label.Text = plr.DisplayName .. " [" .. math.floor(d) .. "m]"
end
end
end)
end
local originalDesc = nil
local function CopyAvatar(plr)
local hum = GetHumanoid()
if not hum then return end
task.spawn(function()
if not originalDesc then
pcall(function() originalDesc = hum:GetAppliedDescription() end)
end
local ok, desc = pcall(function()
return Players:GetHumanoidDescriptionFromUserId(plr.UserId)
end)
if ok and desc then
pcall(function() hum:ApplyDescription(desc) end)
else
Notify("Không lấy được avatar của " .. plr.Name)
end
end)
end
local function RestoreAvatar()
if not originalDesc then return end
local hum = GetHumanoid()
if hum then
pcall(function() hum:ApplyDescription(originalDesc) end)
end
end
local HeadCat = { on = false, gui = nil }
local function ClearHeadCat()
if HeadCat.gui then HeadCat.gui:Destroy() HeadCat.gui = nil end
end
local function ApplyHeadCat()
ClearHeadCat()
local char = LocalPlayer.Character
local head = char and char:FindFirstChild("Head")
if not head then return end
local gui = New("BillboardGui", {
Name = "SSS_HeadCat",
Adornee = head,
Size = UDim2.new(0, 70, 0, 70),
StudsOffset = Vector3.new(0, 3.2, 0),
AlwaysOnTop = true,
}, head)
local img = New("ImageLabel", {
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Image = CustomImageID,
ScaleType = Enum.ScaleType.Crop,
}, gui)
New("UICorner", { CornerRadius = UDim.new(1, 0) }, img)
New("UIStroke", { Color = Config.Gold, Thickness = 2 }, img)
HeadCat.gui = gui
task.spawn(function()
local t = 0
while gui.Parent do
t += task.wait()
gui.StudsOffset = Vector3.new(0, 3.2 + math.sin(t * 3) * 0.3, 0)
end
end)
end
OnRespawn(function()
if Visual.fire then ApplyFire() end
if Visual.aura then ApplyAura(Visual.aura) end
if TrailFx.on then ApplyTrail() end
if RainbowBody.on then StartRainbowBody() end
if HeadCat.on then ApplyHeadCat() end
if CharScale ~= 1 then SetCharScale(CharScale) end
end)
local Pov = { target = nil, conn = nil, first = false, buttons = {}, label = nil }
local function StopPov()
if Pov.conn then Pov.conn:Disconnect() Pov.conn = nil end
Pov.target = nil
local cam = workspace.CurrentCamera
if cam then
cam.CameraType = Enum.CameraType.Custom
local hum = GetHumanoid()
if hum then cam.CameraSubject = hum end
end
if Pov.label then Pov.label.Text = "Đang xem: chính bạn" end
end
local function StartPov(plr)
if plr == LocalPlayer then StopPov() return end
if Pov.conn then Pov.conn:Disconnect() Pov.conn = nil end
Pov.target = plr
if Pov.label then Pov.label.Text = "Đang xem: " .. plr.DisplayName end
Pov.conn = RunService.RenderStepped:Connect(function()
local cam = workspace.CurrentCamera
if not cam or not Pov.target then return end
if not Pov.target.Parent then
Notify("Người chơi đã rời game")
StopPov()
return
end
local char = Pov.target.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
local head = char and char:FindFirstChild("Head")
if not hum then return end
if Pov.first and head then
cam.CameraType = Enum.CameraType.Scriptable
cam.CFrame = head.CFrame * CFrame.new(0, 0.1, -0.6)
else
cam.CameraType = Enum.CameraType.Custom
if cam.CameraSubject ~= hum then cam.CameraSubject = hum end
end
end)
end
local function CyclePov(step)
local list = {}
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= LocalPlayer then table.insert(list, plr) end
end
if #list == 0 then
Notify("Không có người chơi khác")
return
end
local idx = table.find(list, Pov.target) or (step > 0 and 0 or #list + 1)
idx = (idx - 1 + step) % #list + 1
StartPov(list[idx])
end
local Timer = { label = nil, running = false, elapsed = 0, last = 0, conn = nil }
local function FormatTime(t)
local m = math.floor(t / 60)
return string.format("%02d:%05.2f", m, t - m * 60)
end
local function SetTimerVisible(on)
if Timer.conn then Timer.conn:Disconnect() Timer.conn = nil end
if Timer.label then Timer.label:Destroy() Timer.label = nil end
if not on then return end
local label = New("TextLabel", {
Name = "SSS_Timer",
AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 60),
Size = UDim2.new(0, 250, 0, 44),
BackgroundColor3 = Color3.fromRGB(15, 15, 20),
BackgroundTransparency = 0.35,
Text = FormatTime(Timer.elapsed),
TextColor3 = Config.Gold,
TextSize = 28,
Font = Enum.Font.GothamBlack,
}, ScreenGui)
New("UICorner", { CornerRadius = UDim.new(0, 10) }, label)
New("UIStroke", { Color = Config.Gold, Thickness = 2 }, label)
CatIcon(label, 34, UDim2.new(0, 6, 0.5, 0), Vector2.new(0, 0.5))
CatIcon(label, 34, UDim2.new(1, -6, 0.5, 0), Vector2.new(1, 0.5))
Timer.label = label
Timer.conn = RunService.RenderStepped:Connect(function()
if Timer.running then
local now = os.clock()
Timer.elapsed += now - Timer.last
Timer.last = now
end
label.Text = FormatTime(Timer.elapsed)
end)
end
local function ToggleTimerRun()
Timer.running = not Timer.running
if Timer.running then Timer.last = os.clock() end
Notify(Timer.running and "Đồng hồ: đang chạy" or "Đồng hồ: tạm dừng")
end
local function ResetTimer()
Timer.running = false
Timer.elapsed = 0
Notify("Đã đặt lại đồng hồ")
end
local function CleanupVisuals()
SetEsp(false)
RestoreAvatar()
Visual.fire = false
Visual.aura = nil
ClearFire()
ClearAura()
SetSky(false)
SetDecals(false)
TrailFx.on = false
ClearTrail()
RainbowBody.on = false
StopRainbowBody()
HeadCat.on = false
ClearHeadCat()
StopPov()
SetCharScale(1)
SetSpin(false)
SetFov(70)
SetHideRobloxUi(false)
SetTimerVisible(false)
end
local isExpanded = false
local isHubOpen = true
local isAnimating = false
local NormalSize = UDim2.new(0, 480, 0, 300)
local ExpandedSize = UDim2.new(0, 620, 0, 380)
task.spawn(function()
while not Loading.done do task.wait() end
TweenService:Create(Background, TweenSmooth, { Size = NormalSize }):Play()
end)
local function OpenHub()
if isAnimating or isHubOpen then return end
isAnimating = true
isHubOpen = true
Background.Visible = true
local targetSize = isExpanded and ExpandedSize or NormalSize
local tween = TweenService:Create(Background, TweenSmooth, { Size = targetSize })
tween:Play()
tween.Completed:Wait()
isAnimating = false
end
local function CloseHub()
if isAnimating or not isHubOpen then return end
isAnimating = true
isHubOpen = false
local tween = TweenService:Create(Background, TweenClose, { Size = UDim2.new(0, 0, 0, 0) })
tween:Play()
tween.Completed:Wait()
Background.Visible = false
isAnimating = false
end
local function DestroyHub()
if isAnimating then return end
isAnimating = true
CloseSangFly()
CleanupFeatures()
CleanupVisuals()
for _, fn in ipairs(OnDestroyHooks) do pcall(fn) end
ResetShader()
TweenService:Create(FloatingBtn, TweenClose, { Size = UDim2.new(0, 0, 0, 0) }):Play()
local tween = TweenService:Create(Background, TweenClose, { Size = UDim2.new(0, 0, 0, 0) })
tween:Play()
tween.Completed:Wait()
Maid.clean()
ScreenGui:Destroy()
end
HideBtn.MouseButton1Click:Connect(CloseHub)
FloatingBtn.MouseButton1Click:Connect(function()
if floatMoved() then return end
local bounce = TweenService:Create(FloatingBtn, TweenInfo.new(0.1), { Size = UDim2.new(0, 42, 0, 42) })
bounce:Play()
bounce.Completed:Connect(function()
TweenService:Create(FloatingBtn, TweenInfo.new(0.15, Enum.EasingStyle.Back),
{ Size = UDim2.new(0, 50, 0, 50) }):Play()
end)
if isHubOpen then CloseHub() else OpenHub() end
end)
ZoomBtn.MouseButton1Click:Connect(function()
if not isHubOpen then return end
isExpanded = not isExpanded
if isExpanded then
TweenService:Create(Background, TweenSmooth, { Size = ExpandedSize }):Play()
ZoomBtn.Text = "□"
else
TweenService:Create(Background, TweenSmooth, { Size = NormalSize }):Play()
ZoomBtn.Text = "+"
end
end)
CloseBtn.MouseButton1Click:Connect(DestroyHub)
Maid.add(UserInputService.InputBegan:Connect(function(input, processed)
if processed then return end
if input.KeyCode == Config.ToggleKey then
if isHubOpen then CloseHub() else OpenHub() end
end
end))
local Tabs = {}
local TabButtons = {}
local TabIdle = Color3.fromRGB(40, 40, 50)
local function SelectTab(index)
for i, page in ipairs(Tabs) do page.Visible = (i == index) end
for i, btn in ipairs(TabButtons) do
TweenService:Create(btn, TweenFast, {
BackgroundColor3 = i == index and Config.Accent or TabIdle,
TextColor3 = i == index and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200),
}):Play()
end
local page = Tabs[index]
page.Position = UDim2.new(0, 0, 0.08, 0)
TweenService:Create(page, TweenFast, { Position = UDim2.new(0, 0, 0, 0) }):Play()
end
local function CreateTab(tabName)
local TabBtn = New("TextButton", {
Name = tabName .. "_Btn",
Size = UDim2.new(0, 120, 0, 36),
BackgroundColor3 = TabIdle,
Text = tabName,
TextColor3 = Color3.fromRGB(200, 200, 200),
TextSize = 12,
Font = Enum.Font.GothamBold,
}, TabSidebar)
New("UICorner", { CornerRadius = UDim.new(0, 6) }, TabBtn)
local TabPage = New("ScrollingFrame", {
Name = tabName .. "_Page",
Size = UDim2.new(1, 0, 1, 0),
Position = UDim2.new(0, 0, 0, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ScrollBarThickness = 4,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
Visible = false,
}, ContentContainer)
New("UIListLayout", {
Padding = UDim.new(0, 8),
HorizontalAlignment = Enum.HorizontalAlignment.Center,
SortOrder = Enum.SortOrder.LayoutOrder,
}, TabPage)
New("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10) }, TabPage)
table.insert(Tabs, TabPage)
table.insert(TabButtons, TabBtn)
local index = #Tabs
TabBtn.MouseButton1Click:Connect(function() SelectTab(index) end)
return TabPage
end
local function AddSection(parentTab, titleText)
local lbl = New("TextLabel", {
Size = UDim2.new(0.92, 0, 0, 24),
BackgroundTransparency = 1,
Text = "— " .. titleText .. " —",
TextColor3 = Config.Gold,
TextSize = 12,
Font = Enum.Font.GothamBlack,
}, parentTab)
end
local function AddBanner(parentTab)
local img = New("ImageLabel", {
Size = UDim2.new(0, 96, 0, 96),
BackgroundColor3 = Color3.fromRGB(20, 20, 25),
Image = CustomImageID,
ScaleType = Enum.ScaleType.Crop,
}, parentTab)
New("UICorner", { CornerRadius = UDim.new(0, 14) }, img)
New("UIStroke", { Color = Config.Gold, Thickness = 2 }, img)
end
local function AddInfo(parentTab, text)
return New("TextLabel", {
Size = UDim2.new(0.92, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1,
Text = text,
TextColor3 = Color3.fromRGB(210, 210, 220),
TextSize = 12,
Font = Enum.Font.Gotham,
TextWrapped = true,
TextXAlignment = Enum.TextXAlignment.Left,
}, parentTab)
end
local function AddButton(parentTab, text, callback)
local btn = New("TextButton", {
Size = UDim2.new(0.92, 0, 0, 38),
BackgroundColor3 = Config.Accent,
Text = text,
TextColor3 = Color3.fromRGB(255, 255, 255),
TextSize = 14,
Font = Enum.Font.GothamBold,
}, parentTab)
New("UICorner", { CornerRadius = UDim.new(0, 8) }, btn)
btn.MouseButton1Click:Connect(function()
local flash = TweenService:Create(btn, TweenInfo.new(0.1), { BackgroundColor3 = Config.AccentLight })
flash:Play()
flash.Completed:Connect(function()
TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundColor3 = Config.Accent }):Play()
end)
callback()
end)
return btn
end
local function AddToggle(parentTab, text, callback)
local state = false
local btn = New("TextButton", {
Size = UDim2.new(0.92, 0, 0, 38),
BackgroundColor3 = Color3.fromRGB(60, 60, 75),
Text = text .. ": TẮT",
TextColor3 = Color3.fromRGB(255, 255, 255),
TextSize = 14,
Font = Enum.Font.GothamBold,
}, parentTab)
New("UICorner", { CornerRadius = UDim.new(0, 8) }, btn)
local function render()
btn.Text = text .. (state and ": BẬT" or ": TẮT")
TweenService:Create(btn, TweenFast, {
BackgroundColor3 = state and Color3.fromRGB(40, 170, 90) or Color3.fromRGB(60, 60, 75),
}):Play()
end
local ctl = {}
function ctl.Set(on, silent)
if state == on then return end
state = on
if not silent and callback(state) == false then
state = not state
end
render()
end
btn.MouseButton1Click:Connect(function() ctl.Set(not state) end)
return ctl
end
local function AddStepper(parentTab, label, minV, maxV, step, default, onChange)
local value = default
local row = New("Frame", {
Size = UDim2.new(0.92, 0, 0, 40),
BackgroundColor3 = Color3.fromRGB(35, 45, 65),
}, parentTab)
New("UICorner", { CornerRadius = UDim.new(0, 8) }, row)
local lbl = New("TextLabel", {
Position = UDim2.new(0, 10, 0, 0),
Size = UDim2.new(1, -100, 1, 0),
BackgroundTransparency = 1,
Text = label .. ": " .. tostring(value),
TextColor3 = Color3.fromRGB(255, 255, 255),
TextSize = 13,
Font = Enum.Font.GothamBold,
TextXAlignment = Enum.TextXAlignment.Left,
}, row)
local function makeStepBtn(text, xOffset)
local b = New("TextButton", {
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, xOffset, 0.5, 0),
Size = UDim2.new(0, 36, 0, 28),
BackgroundColor3 = Config.Accent,
Text = text,
TextColor3 = Color3.fromRGB(255, 255, 255),
TextSize = 18,
Font = Enum.Font.GothamBold,
}, row)
New("UICorner", { CornerRadius = UDim.new(0, 6) }, b)
return b
end
local minusB = makeStepBtn("-", -50)
local plusB = makeStepBtn("+", -8)
local function setValue(v)
value = math.clamp(v, minV, maxV)
lbl.Text = label .. ": " .. tostring(value)
onChange(value)
end
minusB.MouseButton1Click:Connect(function() setValue(value - step) end)
plusB.MouseButton1Click:Connect(function() setValue(value + step) end)
end
local function AddTextBox(parentTab, placeholder, buttonText, onSubmit)
local row = New("Frame", {
Size = UDim2.new(0.92, 0, 0, 40),
BackgroundColor3 = Color3.fromRGB(35, 45, 65),
}, parentTab)
New("UICorner", { CornerRadius = UDim.new(0, 8) }, row)
local box = New("TextBox", {
Position = UDim2.new(0, 8, 0, 5),
Size = UDim2.new(1, -96, 1, -10),
BackgroundColor3 = Color3.fromRGB(20, 20, 25),
Text = "",
PlaceholderText = placeholder,
PlaceholderColor3 = Color3.fromRGB(140, 140, 150),
TextColor3 = Color3.fromRGB(255, 255, 255),
TextSize = 13,
Font = Enum.Font.GothamBold,
ClearTextOnFocus = false,
}, row)
New("UICorner", { CornerRadius = UDim.new(0, 6) }, box)
local go = New("TextButton", {
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -8, 0.5, 0),
Size = UDim2.new(0, 72, 0, 28),
BackgroundColor3 = Config.Accent,
Text = buttonText,
TextColor3 = Color3.fromRGB(255, 255, 255),
TextSize = 13,
Font = Enum.Font.GothamBold,
}, row)
New("UICorner", { CornerRadius = UDim.new(0, 6) }, go)
go.MouseButton1Click:Connect(function() onSubmit(box.Text) end)
box.FocusLost:Connect(function(enterPressed)
if enterPressed then onSubmit(box.Text) end
end)
end
local function AddImageButton(parentTab, text, assetId, callback)
local btn = New("TextButton", {
Size = UDim2.new(0.92, 0, 0, 54),
BackgroundColor3 = Color3.fromRGB(35, 45, 65),
Text = "",
}, parentTab)
New("UICorner", { CornerRadius = UDim.new(0, 8) }, btn)
New("UIStroke", { Thickness = 1, Color = Color3.fromRGB(80, 130, 220) }, btn)
local thumb = New("ImageLabel", {
Position = UDim2.new(0, 6, 0.5, -21),
Size = UDim2.new(0, 42, 0, 42),
BackgroundColor3 = Color3.fromRGB(20, 20, 25),
Image = "rbxthumb://type=Asset&id=" .. tostring(assetId) .. "&w=150&h=150",
ScaleType = Enum.ScaleType.Fit,
}, btn)
New("UICorner", { CornerRadius = UDim.new(0, 6) }, thumb)
New("TextLabel", {
Position = UDim2.new(0, 56, 0, 0),
Size = UDim2.new(1, -64, 1, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Color3.fromRGB(255, 255, 255),
TextSize = 13,
Font = Enum.Font.GothamBold,
TextXAlignment = Enum.TextXAlignment.Left,
TextWrapped = true,
}, btn)
btn.MouseButton1Click:Connect(function()
local flash = TweenService:Create(btn, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(65, 95, 140) })
flash:Play()
flash.Completed:Connect(function()
TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(35, 45, 65) }):Play()
end)
callback()
end)
end
local TabHome     = CreateTab("Trang Chủ")
local TabMain     = CreateTab("Main")
local TabEmote    = CreateTab("Emote & Anim Pack")
local TabVisual   = CreateTab("Visual")
local TabShader   = CreateTab("Shader")
local TabPack     = CreateTab("Backpack Mèo")
local TabFilm     = CreateTab("Quay Phim")
local TabMusic    = CreateTab("Nhạc")
local TabSet      = CreateTab("Cài Đặt")
local TabBanned = CreateTab("18+ (Cấm)")
TabButtons[#TabButtons].MouseButton1Click:Connect(function()
LocalPlayer:Kick("Bạn đã vào khu vực cấm và bị đá khỏi game!")
end)
local Placeholders = {}
for _, t in ipairs({ TabHome, TabEmote, TabPack, TabMusic }) do
table.insert(Placeholders, AddInfo(t, "Tab này nằm ở PHẦN 2. Hãy chạy file PHẦN 2 sau khi chạy xong PHẦN 1."))
end
_G.SSS_API = {
Config = Config,
GuiImage = CustomImageID,
WorldImage = CatImage,
SparkleTex = SparkleTex,
New = New,
CatIcon = CatIcon,
Maid = Maid,
MakeDraggable = MakeDraggable,
Notify = Notify,
GetHumanoid = GetHumanoid,
GetRoot = GetRoot,
OnRespawn = OnRespawn,
OnDestroy = OnDestroyHooks,
Placeholders = Placeholders,
Tabs = { Home = TabHome, Emote = TabEmote, Pack = TabPack, Music = TabMusic },
StartClock = HubStartClock,
AddSection = AddSection,
AddButton = AddButton,
AddToggle = AddToggle,
AddStepper = AddStepper,
AddInfo = AddInfo,
AddBanner = AddBanner,
AddTextBox = AddTextBox,
AddImageButton = AddImageButton,
}
SelectTab(1)
AddBanner(TabMain)
AddSection(TabMain, "TÍNH NĂNG")
AddButton(TabMain, "Sang Fly", ToggleSangFly)
AddSection(TabMain, "DI CHUYỂN")
AddStepper(TabMain, "Tốc độ chạy", 16, 200, 8, 16, SetSpeed)
AddStepper(TabMain, "Sức nhảy", 50, 300, 25, 50, SetJump)
AddSection(TabMain, "NHÂN VẬT")
AddToggle(TabMain, "Tàng hình", function(on)
Features.invisible = on
ApplyInvisible(on)
end)
AddToggle(TabMain, "God Mode", SetGod)
AddSection(TabMain, "NGẮM (TEST TRONG MAP)")
AddToggle(TabMain, "Aimbot", SetAimbot)
AddStepper(TabMain, "Vùng ngắm (FOV)", 100, 500, 50, 200, function(v) AimFov = v end)
AddSection(TabVisual, "SKYBOX & DECAL MÈO")
AddToggle(TabVisual, "Skybox Mèo", SetSky)
AddToggle(TabVisual, "Spam Decal Mèo", SetDecals)
AddSection(TabVisual, "LỬA & CẦU VỒNG")
AddToggle(TabVisual, "Lửa Bảy Màu", function(on)
Visual.fire = on
if on then ApplyFire() else ClearFire() end
end)
AddToggle(TabVisual, "Thân Cầu Vồng", function(on)
RainbowBody.on = on
if on then StartRainbowBody() else StopRainbowBody() end
end)
AddToggle(TabVisual, "Vệt Sáng (Trail)", function(on)
TrailFx.on = on
if on then ApplyTrail() else ClearTrail() end
end)
AddToggle(TabVisual, "Mèo Trên Đầu", function(on)
HeadCat.on = on
if on then ApplyHeadCat() else ClearHeadCat() end
end)
AddSection(TabVisual, "AURA")
for _, preset in ipairs(AuraPresets) do
AddButton(TabVisual, preset.name, function() ApplyAura(preset) end)
end
AddButton(TabVisual, "Tắt Aura", function()
Visual.aura = nil
ClearAura()
end)
AddSection(TabVisual, "ESP")
AddToggle(TabVisual, "ESP Người Chơi", SetEsp)
AddSection(TabVisual, "COPY AVATAR")
local avatarButtons = {}
local function RefreshAvatarList()
for _, b in ipairs(avatarButtons) do b:Destroy() end
table.clear(avatarButtons)
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= LocalPlayer then
local b = AddButton(TabVisual, "Copy: " .. plr.DisplayName .. " (@" .. plr.Name .. ")", function()
CopyAvatar(plr)
end)
b.TextSize = 12
table.insert(avatarButtons, b)
end
end
end
AddButton(TabVisual, "Làm mới danh sách người chơi", RefreshAvatarList)
AddButton(TabVisual, "Khôi phục avatar của mình", RestoreAvatar)
RefreshAvatarList()
AddSection(TabShader, "SHADER ÁNH SÁNG")
AddButton(TabShader, "Mặc Định (Tắt Shader)", ResetShader)
for _, preset in ipairs(ShaderPresets) do
AddButton(TabShader, preset.name, function() ApplyShader(preset) end)
end
AddSection(TabShader, "GIỜ TRONG NGÀY")
AddStepper(TabShader, "Giờ", 0, 24, 1, math.floor(Lighting.ClockTime), function(v)
Lighting.ClockTime = v
end)
AddSection(TabFilm, "ĐỒNG HỒ THỬ THÁCH")
AddToggle(TabFilm, "Hiện đồng hồ", SetTimerVisible)
AddButton(TabFilm, "Bắt đầu / Tạm dừng", ToggleTimerRun)
AddButton(TabFilm, "Đặt lại đồng hồ", ResetTimer)
AddSection(TabFilm, "CAMERA")
AddStepper(TabFilm, "FOV camera", 40, 120, 10, 70, SetFov)
AddToggle(TabFilm, "Ẩn UI Roblox", SetHideRobloxUi)
AddSection(TabFilm, "POV NGƯỜI CHƠI")
Pov.label = New("TextLabel", {
Size = UDim2.new(0.92, 0, 0, 28),
BackgroundColor3 = Color3.fromRGB(35, 45, 65),
Text = "Đang xem: chính bạn",
TextColor3 = Config.Gold,
TextSize = 13,
Font = Enum.Font.GothamBold,
}, TabFilm)
New("UICorner", { CornerRadius = UDim.new(0, 8) }, Pov.label)
AddToggle(TabFilm, "Góc nhìn thứ nhất", function(on) Pov.first = on end)
AddButton(TabFilm, "◀ Người trước", function() CyclePov(-1) end)
AddButton(TabFilm, "Người sau ▶", function() CyclePov(1) end)
AddButton(TabFilm, "Về góc nhìn của mình", StopPov)
AddSection(TabFilm, "NHÂN VẬT")
AddStepper(TabFilm, "Kích cỡ (R15)", 0.5, 3, 0.25, 1, SetCharScale)
AddToggle(TabFilm, "Xoay nhân vật", SetSpin)
AddStepper(TabFilm, "Tốc độ xoay", 2, 20, 2, 6, function(v) Spin.speed = v end)
AddSection(TabFilm, "CHỌN NGƯỜI ĐỂ XEM POV")
local function RefreshPovList()
for _, b in ipairs(Pov.buttons) do b:Destroy() end
table.clear(Pov.buttons)
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= LocalPlayer then
local b = AddButton(TabFilm, "POV: " .. plr.DisplayName .. " (@" .. plr.Name .. ")", function()
StartPov(plr)
end)
b.TextSize = 12
table.insert(Pov.buttons, b)
end
end
end
AddButton(TabFilm, "Làm mới danh sách POV", RefreshPovList)
RefreshPovList()
Maid.add(Players.PlayerAdded:Connect(function() task.wait(1) RefreshPovList() end))
Maid.add(Players.PlayerRemoving:Connect(function() task.wait(0.5) RefreshPovList() end))
AddSection(TabSet, "THÔNG TIN")
AddInfo(TabSet, Config.HubName .. " " .. Config.Version .. "\nPhím tắt ẩn / hiện Hub: " .. Config.ToggleKey.Name)
AddSection(TabSet, "HUB")
AddButton(TabSet, "Xóa Hub Khỏi Màn Hình", DestroyHub)
