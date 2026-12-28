local SSS = _G.SSS_API
if not SSS then
warn("SSS Hub: Hãy chạy PHẦN 1 trước, rồi mới chạy PHẦN 2.")
return
end
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Debris = game:GetService("Debris")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Config = SSS.Config
local CustomImageID = SSS.GuiImage
local CatImage = SSS.WorldImage
local SparkleTex = SSS.SparkleTex
local New, Maid, MakeDraggable, Notify = SSS.New, SSS.Maid, SSS.MakeDraggable, SSS.Notify
local CatIcon = SSS.CatIcon
local GetHumanoid, GetRoot, OnRespawn = SSS.GetHumanoid, SSS.GetRoot, SSS.OnRespawn
local AddSection, AddButton, AddToggle, AddStepper = SSS.AddSection, SSS.AddButton, SSS.AddToggle, SSS.AddStepper
local AddInfo, AddBanner, AddTextBox, AddImageButton = SSS.AddInfo, SSS.AddBanner, SSS.AddTextBox, SSS.AddImageButton
local TabEmote, TabPack, TabMusic = SSS.Tabs.Emote, SSS.Tabs.Pack, SSS.Tabs.Music
local TabHome = SSS.Tabs.Home
local TabMain = SSS.Tabs.Main
for _, p in ipairs(SSS.Placeholders) do
if p then p:Destroy() end
end
table.clear(SSS.Placeholders)
local GuiService = game:GetService("GuiService")
local MarketplaceService = game:GetService("MarketplaceService")
local function FormatPlaytime(t)
t = math.max(0, math.floor(t))
local h, m, s = t // 3600, (t % 3600) // 60, t % 60
if h > 0 then return string.format("%02d:%02d:%02d", h, m, s) end
return string.format("%02d:%02d", m, s)
end
local function DetectPlatform()
local okTv, isTv = pcall(function() return GuiService:IsTenFootInterface() end)
if okTv and isTv then return "Console" end
if UserInputService.VREnabled then return "VR" end
if UserInputService.TouchEnabled and not UserInputService.MouseEnabled and not UserInputService.KeyboardEnabled then
return "Điện thoại / Máy tính bảng"
end
return "Máy tính"
end
local function DetectExecutor()
local ok, name = pcall(function()
local f = (getgenv and getgenv().identifyexecutor) or identifyexecutor or getexecutorname
if f then return (f()) end
return nil
end)
if ok and name and tostring(name) ~= "" then return tostring(name) end
return "Không có"
end
local function MakeCard(parent, h)
local card = New("Frame", {
Size = UDim2.new(0.92, 0, 0, h),
BackgroundColor3 = Color3.fromRGB(35, 45, 65),
BackgroundTransparency = 0.1,
}, parent)
New("UICorner", { CornerRadius = UDim.new(0, 10) }, card)
New("UIStroke", { Color = Config.Gold, Thickness = 1, Transparency = 0.6 }, card)
return card
end
do
local pcard = MakeCard(TabHome, 74)
local avatar = New("ImageLabel", {
Position = UDim2.new(0, 10, 0.5, -27),
Size = UDim2.new(0, 54, 0, 54),
BackgroundColor3 = Color3.fromRGB(20, 20, 25),
ScaleType = Enum.ScaleType.Crop,
}, pcard)
New("UICorner", { CornerRadius = UDim.new(1, 0) }, avatar)
task.spawn(function()
local ok, img = pcall(function()
return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
end)
if ok then avatar.Image = img end
end)
New("TextLabel", {
Position = UDim2.new(0, 76, 0, 8), Size = UDim2.new(1, -86, 0, 20),
BackgroundTransparency = 1, Text = LocalPlayer.DisplayName,
TextColor3 = Color3.fromRGB(255, 255, 255), TextSize = 16, Font = Enum.Font.GothamBold,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
}, pcard)
New("TextLabel", {
Position = UDim2.new(0, 76, 0, 30), Size = UDim2.new(1, -86, 0, 16),
BackgroundTransparency = 1,
Text = "@" .. LocalPlayer.Name .. "  •  ID: " .. tostring(LocalPlayer.UserId),
TextColor3 = Color3.fromRGB(190, 190, 200), TextSize = 12, Font = Enum.Font.Gotham,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
}, pcard)
New("TextLabel", {
Position = UDim2.new(0, 76, 0, 50), Size = UDim2.new(1, -86, 0, 16),
BackgroundTransparency = 1,
Text = "Tuổi tài khoản: " .. tostring(LocalPlayer.AccountAge) .. " ngày",
TextColor3 = Color3.fromRGB(190, 190, 200), TextSize = 12, Font = Enum.Font.Gotham,
TextXAlignment = Enum.TextXAlignment.Left,
}, pcard)
local gcard = MakeCard(TabHome, 74)
local gameName = New("TextLabel", {
Position = UDim2.new(0, 12, 0, 8), Size = UDim2.new(1, -24, 0, 20),
BackgroundTransparency = 1, Text = "Trải nghiệm không có tên",
TextColor3 = Color3.fromRGB(255, 255, 255), TextSize = 15, Font = Enum.Font.GothamBold,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
}, gcard)
New("TextLabel", {
Position = UDim2.new(0, 12, 0, 30), Size = UDim2.new(1, -24, 0, 16),
BackgroundTransparency = 1, Text = "Place ID: " .. tostring(game.PlaceId),
TextColor3 = Color3.fromRGB(190, 190, 200), TextSize = 12, Font = Enum.Font.Gotham,
TextXAlignment = Enum.TextXAlignment.Left,
}, gcard)
local playerCount = New("TextLabel", {
Position = UDim2.new(0, 12, 0, 50), Size = UDim2.new(1, -24, 0, 16),
BackgroundTransparency = 1,
Text = "Người trong server: " .. #Players:GetPlayers() .. "/" .. Players.MaxPlayers,
TextColor3 = Color3.fromRGB(190, 190, 200), TextSize = 12, Font = Enum.Font.Gotham,
TextXAlignment = Enum.TextXAlignment.Left,
}, gcard)
task.spawn(function()
local ok, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
if ok and info and info.Name then gameName.Text = info.Name end
end)
local function RefreshCount()
playerCount.Text = "Người trong server: " .. #Players:GetPlayers() .. "/" .. Players.MaxPlayers
end
Maid.add(Players.PlayerAdded:Connect(RefreshCount))
Maid.add(Players.PlayerRemoving:Connect(function() task.wait(0.2) RefreshCount() end))
local row = New("Frame", { Size = UDim2.new(0.92, 0, 0, 46), BackgroundTransparency = 1 }, TabHome)
local devBox = MakeCard(row, 46)
devBox.Size = UDim2.new(0.48, 0, 1, 0)
devBox.Position = UDim2.new(0, 0, 0, 0)
New("TextLabel", {
Size = UDim2.new(1, -16, 1, 0), Position = UDim2.new(0, 8, 0, 0), BackgroundTransparency = 1,
Text = "💻 " .. DetectPlatform(), TextColor3 = Color3.fromRGB(230, 230, 235), TextSize = 13,
Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left,
}, devBox)
local timeBox = MakeCard(row, 46)
timeBox.Size = UDim2.new(0.48, 0, 1, 0)
timeBox.Position = UDim2.new(0.52, 0, 0, 0)
local timeLbl = New("TextLabel", {
Size = UDim2.new(1, -16, 1, 0), Position = UDim2.new(0, 8, 0, 0), BackgroundTransparency = 1,
Text = "⏱ Đã chơi 00:00", TextColor3 = Color3.fromRGB(230, 230, 235), TextSize = 13,
Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left,
}, timeBox)
local lastTick = 0
Maid.add(RunService.Heartbeat:Connect(function()
local now = os.clock()
if now - lastTick < 1 then return end
lastTick = now
timeLbl.Text = "⏱ Đã chơi " .. FormatPlaytime(os.clock() - (SSS.StartClock or now))
end))
local ecard = MakeCard(TabHome, 40)
New("TextLabel", {
Size = UDim2.new(1, -16, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1,
Text = "🚀 Executor: " .. DetectExecutor(), TextColor3 = Color3.fromRGB(230, 230, 235), TextSize = 13,
Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left,
}, ecard)
end
local WallWalk = { on = false, conn = nil, align = nil, pos = nil }
local function WallWalk_Clear()
if WallWalk.conn then WallWalk.conn:Disconnect() WallWalk.conn = nil end
if WallWalk.align then WallWalk.align:Destroy() WallWalk.align = nil end
if WallWalk.pos then WallWalk.pos:Destroy() WallWalk.pos = nil end
local hum = GetHumanoid()
if hum then hum.AutoRotate = true end
end
local function SetWallWalk(on)
WallWalk.on = on
WallWalk_Clear()
if not on then return end
local hum, hrp = GetHumanoid(), GetRoot()
if not hum or not hrp then WallWalk.on = false return end
hum.AutoRotate = false
local att = hrp:FindFirstChild("SSS_WallAtt") or New("Attachment", { Name = "SSS_WallAtt" }, hrp)
local align = New("AlignOrientation", {
Attachment0 = att, Mode = Enum.OrientationAlignmentMode.OneAttachment,
RigidityEnabled = false, MaxTorque = 400000, Responsiveness = 25,
}, hrp)
local pos = New("AlignPosition", {
Attachment0 = att, Mode = Enum.PositionAlignmentMode.OneAttachment,
MaxForce = 0, Responsiveness = 30,
}, hrp)
WallWalk.align, WallWalk.pos = align, pos
WallWalk.conn = RunService.Heartbeat:Connect(function(dt)
if not WallWalk.on then return end
local h, r = GetHumanoid(), GetRoot()
if not h or not r then return end
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = { h.Parent }
local dirs = {
r.CFrame.LookVector, -r.CFrame.UpVector, r.CFrame.RightVector,
-r.CFrame.RightVector, -r.CFrame.LookVector,
}
local found
for _, d in ipairs(dirs) do
local res = workspace:Raycast(r.Position, d.Unit * 6.5, params)
if res then found = res break end
end
if found then
local n = found.Normal
pos.MaxForce = 25000
pos.Position = found.Position + n * 2.2
local look = r.CFrame.LookVector - n * r.CFrame.LookVector:Dot(n)
if look.Magnitude < 0.05 then look = r.CFrame.RightVector - n * r.CFrame.RightVector:Dot(n) end
align.CFrame = CFrame.lookAt(r.Position, r.Position + look.Unit, n)
local mv = h.MoveDirection
if mv.Magnitude > 0.05 then
local tangent = mv - n * mv:Dot(n)
if tangent.Magnitude > 0.01 then
r.CFrame = r.CFrame + tangent.Unit * (h.WalkSpeed * dt)
end
end
r.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
else
pos.MaxForce = 0
end
end)
end
OnRespawn(function()
if WallWalk.on then
task.wait(0.3)
SetWallWalk(true)
end
end)
table.insert(SSS.OnDestroy, function() SetWallWalk(false) end)
AddSection(TabMain, "BÁM TƯỜNG (TEST TRONG MAP)")
AddToggle(TabMain, "Chạy Bám Tường", SetWallWalk)
local Pack = {
on = false, gui = nil, list = nil, store = nil,
tools = {}, conns = {}, deathConns = {}, slotConns = {}, itemToggles = {},
}
local TaiChi = { on = false, rod = nil, shoulder = nil, c0 = nil, conn = nil }
local function StopTaiChi()
if TaiChi.conn then TaiChi.conn:Disconnect() TaiChi.conn = nil end
if TaiChi.shoulder and TaiChi.shoulder.Parent and TaiChi.c0 then
TaiChi.shoulder.C0 = TaiChi.c0
end
TaiChi.shoulder = nil
TaiChi.c0 = nil
if TaiChi.rod then TaiChi.rod:Destroy() TaiChi.rod = nil end
TaiChi.on = false
end
local function MakePart(parent, size, color, material)
return New("Part", {
Size = size,
Color = color,
Material = material or Enum.Material.SmoothPlastic,
CanCollide = false,
Massless = true,
}, parent)
end
local function WeldTo(part0, part1)
New("WeldConstraint", { Part0 = part0, Part1 = part1 }, part1)
end
local function NewTool(name, tip)
return New("Tool", {
Name = name,
ToolTip = tip,
RequiresHandle = false,
CanBeDropped = false,
TextureId = CatImage,
})
end
local function StartTaiChi()
StopTaiChi()
local char = LocalPlayer.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not char or not hum then return end
local isR15 = hum.RigType == Enum.HumanoidRigType.R15
local hand, shoulder
if isR15 then
hand = char:FindFirstChild("RightHand")
local arm = char:FindFirstChild("RightUpperArm")
shoulder = arm and arm:FindFirstChild("RightShoulder")
else
hand = char:FindFirstChild("Right Arm")
local torso = char:FindFirstChild("Torso")
shoulder = torso and torso:FindFirstChild("Right Shoulder")
end
if not hand or not shoulder then
Notify("Không tìm thấy tay phải của nhân vật")
return
end
local rod = New("Model", { Name = "SSS_Rod" }, char)
local shaft = MakePart(rod, Vector3.new(0.25, 0.25, 5), Color3.fromRGB(120, 80, 40), Enum.Material.Wood)
shaft.Name = "Shaft"
shaft.CFrame = hand.CFrame * CFrame.new(0, -1.7, 0) * CFrame.Angles(math.pi / 2, 0, 0)
WeldTo(hand, shaft)
local tip = MakePart(rod, Vector3.new(0.6, 0.6, 0.6), Color3.fromRGB(255, 140, 0), Enum.Material.Neon)
tip.Shape = Enum.PartType.Ball
tip.CFrame = shaft.CFrame * CFrame.new(0, 0, 2.5)
WeldTo(shaft, tip)
New("PointLight", { Color = Color3.fromRGB(255, 140, 40), Range = 14, Brightness = 2 }, tip)
for _, z in ipairs({ -1.5, -0.5, 0.5, 1.5, 2.5 }) do
local anchor = MakePart(rod, Vector3.new(0.5, 0.5, 0.5), Color3.new(1, 1, 1))
anchor.Transparency = 1
anchor.CFrame = shaft.CFrame * CFrame.new(0, 0, z)
WeldTo(shaft, anchor)
New("Fire", {
Size = 4, Heat = 10,
Color = Color3.fromRGB(255, 140, 0),
SecondaryColor = Color3.fromRGB(255, 40, 0),
}, anchor)
end
local c0 = shoulder.C0
TaiChi.rod = rod
TaiChi.shoulder = shoulder
TaiChi.c0 = c0
TaiChi.on = true
local angle = 0
TaiChi.conn = RunService.RenderStepped:Connect(function(dt)
angle += dt * 7
if isR15 then
shoulder.C0 = c0 * CFrame.Angles(angle, 0, 0)
else
shoulder.C0 = c0 * CFrame.Angles(0, 0, angle)
end
end)
end
local function ToggleTaiChi()
if TaiChi.on then StopTaiChi() else StartTaiChi() end
end
local function BuildTaiChiTool()
local tool = NewTool("Thái Cực Quyền Pháp", "Bấm để cầm cần câu và xoay tay")
tool.Activated:Connect(ToggleTaiChi)
tool.Unequipped:Connect(StopTaiChi)
return tool
end
local Portals = { A = nil, B = nil, conn = nil, cooldown = 0 }
local function DestroyPortal(key)
local p = Portals[key]
if p and p.part then p.part:Destroy() end
Portals[key] = nil
end
local function ClearPortals()
DestroyPortal("A")
DestroyPortal("B")
if Portals.conn then Portals.conn:Disconnect() Portals.conn = nil end
end
local function CreatePortal(key, groundPos)
local color = key == "A" and Color3.fromRGB(60, 160, 255) or Color3.fromRGB(255, 140, 0)
local root = GetRoot()
local pos = groundPos + Vector3.new(0, 3.5, 0)
local dir = Vector3.new(0, 0, -1)
if root then
local d = Vector3.new(root.Position.X - pos.X, 0, root.Position.Z - pos.Z)
if d.Magnitude > 0.1 then dir = d.Unit end
end
local part = New("Part", {
Name = "SSS_Portal_" .. key,
Shape = Enum.PartType.Cylinder,
Size = Vector3.new(0.5, 7, 7),
Anchored = true,
CanCollide = false,
Material = Enum.Material.Neon,
Color = color,
Transparency = 0.3,
CFrame = CFrame.lookAt(pos, pos + dir) * CFrame.Angles(0, math.pi / 2, 0),
}, workspace)
New("PointLight", { Color = color, Range = 16, Brightness = 2 }, part)
New("ParticleEmitter", {
Texture = SparkleTex,
Color = ColorSequence.new(color),
Rate = 30,
Lifetime = NumberRange.new(0.8, 1.4),
Speed = NumberRange.new(2, 4),
SpreadAngle = Vector2.new(180, 180),
LightEmission = 1,
Size = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.8),
NumberSequenceKeypoint.new(1, 0),
}),
}, part)
New("ParticleEmitter", {
Texture = CatImage,
Color = ColorSequence.new(Color3.new(1, 1, 1)),
Rate = 3,
Lifetime = NumberRange.new(1.5, 2.2),
Speed = NumberRange.new(2, 3),
SpreadAngle = Vector2.new(60, 60),
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-40, 40),
LightEmission = 0.3,
Size = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1.6),
NumberSequenceKeypoint.new(1, 0.4),
}),
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(1, 1),
}),
}, part)
local tag = New("BillboardGui", {
Adornee = part,
Size = UDim2.new(0, 90, 0, 24),
StudsOffset = Vector3.new(0, 5, 0),
AlwaysOnTop = true,
}, part)
New("TextLabel", {
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Text = "Cổng " .. key,
TextColor3 = color,
TextStrokeTransparency = 0.3,
TextSize = 16,
Font = Enum.Font.GothamBlack,
}, tag)
Portals[key] = { part = part, dir = dir }
end
local function EnsurePortalLoop()
if Portals.conn then return end
Portals.conn = RunService.Heartbeat:Connect(function()
if not (Portals.A and Portals.B) then return end
if os.clock() < Portals.cooldown then return end
local root = GetRoot()
if not root then return end
for key, other in pairs({ A = "B", B = "A" }) do
local p = Portals[key]
local o = Portals[other]
if p and o and (root.Position - p.part.Position).Magnitude < 3.8 then
local exitPos = o.part.Position + o.dir * 5
root.CFrame = CFrame.lookAt(exitPos, exitPos + o.dir)
root.AssemblyLinearVelocity = Vector3.zero
Portals.cooldown = os.clock() + 1.5
break
end
end
end)
end
local function BuildPortalTool()
local tool = NewTool("Cổng Dịch Chuyển", "Bấm 1 chỗ tạo cổng A, chỗ khác tạo cổng B, bấm vào cổng để xóa")
tool.Activated:Connect(function()
local mouse = LocalPlayer:GetMouse()
local target = mouse.Target
local hit = mouse.Hit
if target then
for _, key in ipairs({ "A", "B" }) do
local p = Portals[key]
if p and target == p.part then
DestroyPortal(key)
Notify("Đã xóa cổng " .. key)
return
end
end
end
if not hit then return end
local root = GetRoot()
if root and (hit.Position - root.Position).Magnitude > 400 then
Notify("Chỗ bấm quá xa")
return
end
if not Portals.A then
CreatePortal("A", hit.Position)
Notify("Đã tạo cổng A")
elseif not Portals.B then
CreatePortal("B", hit.Position)
Notify("Đã tạo cổng B")
else
Notify("Đã đủ 2 cổng. Bấm vào cổng để xóa")
end
EnsurePortalLoop()
end)
return tool
end
local function BuildFlashlightTool()
local tool = NewTool("Đèn Pin", "Bấm để bật / tắt đèn pin")
local light = nil
local function off()
if light then light:Destroy() light = nil end
end
tool.Activated:Connect(function()
if light then off() return end
local char = LocalPlayer.Character
local head = char and char:FindFirstChild("Head")
if not head then return end
light = New("SpotLight", {
Name = "SSS_Flashlight",
Brightness = 6,
Range = 60,
Angle = 70,
Face = Enum.NormalId.Front,
Color = Color3.fromRGB(255, 245, 220),
}, head)
end)
tool.Unequipped:Connect(off)
return tool
end
local function LaunchFirework(groundPos)
local color = Color3.fromHSV(math.random(), 1, 1)
local top = groundPos + Vector3.new(0, 32, 0)
local anchor = New("Part", {
Name = "SSS_Firework",
Anchored = true,
CanCollide = false,
Transparency = 1,
Size = Vector3.one,
Position = groundPos,
}, workspace)
Debris:AddItem(anchor, 5)
task.spawn(function()
local rise = New("ParticleEmitter", {
Texture = SparkleTex,
Color = ColorSequence.new(Color3.fromRGB(255, 230, 150)),
Rate = 80,
Lifetime = NumberRange.new(0.4, 0.7),
Speed = NumberRange.new(1, 3),
SpreadAngle = Vector2.new(30, 30),
LightEmission = 1,
Size = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(1, 0),
}),
}, anchor)
TweenService:Create(anchor, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
{ Position = top }):Play()
task.wait(0.8)
rise.Enabled = false
local burst = New("ParticleEmitter", {
Texture = SparkleTex,
Color = ColorSequence.new(color),
Rate = 0,
Lifetime = NumberRange.new(1.2, 2),
Speed = NumberRange.new(25, 40),
SpreadAngle = Vector2.new(180, 180),
Drag = 2,
Acceleration = Vector3.new(0, -10, 0),
LightEmission = 1,
Size = NumberSequence.new({
NumberSequenceKeypoint.new(0, 2),
NumberSequenceKeypoint.new(1, 0),
}),
}, anchor)
burst:Emit(140)
local catBurst = New("ParticleEmitter", {
Texture = CatImage,
Color = ColorSequence.new(Color3.new(1, 1, 1)),
Rate = 0,
Lifetime = NumberRange.new(1.6, 2.4),
Speed = NumberRange.new(18, 32),
SpreadAngle = Vector2.new(180, 180),
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-120, 120),
Drag = 1.5,
Acceleration = Vector3.new(0, -14, 0),
LightEmission = 0.2,
Size = NumberSequence.new({
NumberSequenceKeypoint.new(0, 3),
NumberSequenceKeypoint.new(1, 1),
}),
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(0.8, 0),
NumberSequenceKeypoint.new(1, 1),
}),
}, anchor)
catBurst:Emit(24)
end)
end
local function BuildFireworkTool()
local tool = NewTool("Pháo Hoa", "Bấm vào đâu thì pháo hoa bắn lên từ đó")
tool.Activated:Connect(function()
local hit = LocalPlayer:GetMouse().Hit
if hit then LaunchFirework(hit.Position) end
end)
return tool
end
local kp = NumberSequenceKeypoint.new
local function GetRightHand()
local char = LocalPlayer.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not hum then return nil end
if hum.RigType == Enum.HumanoidRigType.R15 then
return char:FindFirstChild("RightHand")
end
return char:FindFirstChild("Right Arm")
end
local function GetTorso()
local char = LocalPlayer.Character
if not char then return nil end
return char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
end
local EquipStates = {}
local function Wipe(state)
if state.conn then state.conn:Disconnect() state.conn = nil end
if state.model then state.model:Destroy() state.model = nil end
end
local function WipeEquip(name)
local s = EquipStates[name]
if s then Wipe(s) end
end
local function NewEquipTool(name, tip, onEquip)
local tool = NewTool(name, tip)
local state = {}
EquipStates[name] = state
tool.Equipped:Connect(function()
Wipe(state)
local ok, err = pcall(onEquip, state)
if not ok then warn("SSS Hub: " .. tostring(err)) end
end)
tool.Unequipped:Connect(function() Wipe(state) end)
return tool, state
end
local SaberColors = {
Color3.fromRGB(60, 160, 255),
Color3.fromRGB(255, 50, 50),
Color3.fromRGB(70, 255, 120),
Color3.fromRGB(190, 80, 255),
Color3.fromRGB(255, 220, 60),
}
local function BuildSaberTool()
local colorIdx = 1
local tool, state = NewEquipTool("Kiếm Ánh Sáng", "Cầm để rút kiếm, bấm để đổi màu", function(s)
local hand = GetRightHand()
local hum = GetHumanoid()
if not hand or not hum then
Notify("Không tìm thấy tay phải")
return
end
local yOff = hum.RigType == Enum.HumanoidRigType.R15 and -0.3 or -1
local model = New("Model", { Name = "SSS_Saber" }, LocalPlayer.Character)
local hilt = MakePart(model, Vector3.new(0.35, 0.35, 1.1), Color3.fromRGB(40, 40, 45), Enum.Material.Metal)
New("Weld", { Part0 = hand, Part1 = hilt, C0 = CFrame.new(0, yOff, -0.4) }, hilt)
local blade = MakePart(model, Vector3.new(0.25, 0.25, 0.1), SaberColors[colorIdx], Enum.Material.Neon)
local bw = New("Weld", { Part0 = hilt, Part1 = blade, C0 = CFrame.new(0, 0, -0.6) }, blade)
New("PointLight", { Color = SaberColors[colorIdx], Range = 14, Brightness = 3 }, blade)
s.model = model
s.blade = blade
task.spawn(function()
for i = 1, 12 do
if not blade.Parent then return end
local len = 4.5 * i / 12
blade.Size = Vector3.new(0.25, 0.25, len)
bw.C0 = CFrame.new(0, 0, -(0.55 + len / 2))
task.wait(0.02)
end
end)
end)
tool.Activated:Connect(function()
if not state.blade or not state.blade.Parent then return end
colorIdx = colorIdx % #SaberColors + 1
state.blade.Color = SaberColors[colorIdx]
local light = state.blade:FindFirstChildOfClass("PointLight")
if light then light.Color = SaberColors[colorIdx] end
end)
return tool
end
local function BuildWingsTool()
return (NewEquipTool("Cánh Thiên Thần", "Cầm để mọc cánh, cất đi để thu cánh", function(s)
local torso = GetTorso()
if not torso then
Notify("Không tìm thấy thân nhân vật")
return
end
local baseY = torso.Name == "UpperTorso" and 0.6 or 0.5
local model = New("Model", { Name = "SSS_Wings" }, LocalPlayer.Character)
local pivots = {}
for _, side in ipairs({ -1, 1 }) do
local pivot = MakePart(model, Vector3.new(0.2, 0.2, 0.2), Color3.new(1, 1, 1))
pivot.Transparency = 1
local pw = New("Weld", { Part0 = torso, Part1 = pivot }, pivot)
for i = 0, 3 do
local feather = MakePart(model, Vector3.new(2.6 - i * 0.45, 0.15, 0.65), Color3.fromRGB(255, 255, 255), Enum.Material.Neon)
feather.Transparency = 0.15
New("Weld", {
Part0 = pivot,
Part1 = feather,
C0 = CFrame.new(side * (1.3 - i * 0.2), -i * 0.55 + 0.4, 0)
* CFrame.Angles(0, 0, side * -i * 0.12),
}, feather)
end
table.insert(pivots, { weld = pw, side = side })
end
local t0 = os.clock()
s.model = model
s.conn = RunService.RenderStepped:Connect(function()
local flap = math.sin((os.clock() - t0) * 5) * 0.35
for _, p in ipairs(pivots) do
p.weld.C0 = CFrame.new(p.side * 0.35, baseY, 0.55)
* CFrame.Angles(0, p.side * (-0.7 - flap), 0)
end
end)
end))
end
local function BuildCrownTool()
return (NewEquipTool("Vương Miện", "Cầm để đội vương miện", function(s)
local char = LocalPlayer.Character
local head = char and char:FindFirstChild("Head")
if not head then return end
local topY = head.Size.Y / 2
local gold = Color3.fromRGB(255, 205, 40)
local model = New("Model", { Name = "SSS_Crown" }, char)
local base = MakePart(model, Vector3.new(0.4, 1.35, 1.35), gold, Enum.Material.Neon)
base.Shape = Enum.PartType.Cylinder
New("Weld", { Part0 = head, Part1 = base, C0 = CFrame.new(0, topY + 0.05, 0) * CFrame.Angles(0, 0, math.pi / 2) }, base)
New("PointLight", { Color = gold, Range = 8, Brightness = 1.5 }, base)
for i = 0, 5 do
local a = i / 6 * math.pi * 2
local x, z = math.cos(a) * 0.6, math.sin(a) * 0.6
local spike = MakePart(model, Vector3.new(0.22, 0.55, 0.22), gold, Enum.Material.Neon)
New("Weld", { Part0 = head, Part1 = spike, C0 = CFrame.new(x, topY + 0.4, z) }, spike)
local gem = MakePart(model, Vector3.new(0.24, 0.24, 0.24), Color3.fromHSV(i / 6, 1, 1), Enum.Material.Neon)
gem.Shape = Enum.PartType.Ball
New("Weld", { Part0 = head, Part1 = gem, C0 = CFrame.new(x, topY + 0.75, z) }, gem)
end
s.model = model
end))
end
local function BuildLanternTool()
return (NewEquipTool("Đèn Lồng", "Cầm để thắp đèn lồng", function(s)
local hand = GetRightHand()
local hum = GetHumanoid()
if not hand or not hum then return end
local yOff = hum.RigType == Enum.HumanoidRigType.R15 and -0.3 or -1
local model = New("Model", { Name = "SSS_Lantern" }, LocalPlayer.Character)
local body = MakePart(model, Vector3.new(0.9, 1.2, 0.9), Color3.fromRGB(255, 150, 50), Enum.Material.Neon)
body.Transparency = 0.15
New("Weld", { Part0 = hand, Part1 = body, C0 = CFrame.new(0, yOff - 0.9, 0) }, body)
local cap = MakePart(model, Vector3.new(1.05, 0.18, 1.05), Color3.fromRGB(60, 40, 30), Enum.Material.Wood)
New("Weld", { Part0 = body, Part1 = cap, C0 = CFrame.new(0, 0.66, 0) }, cap)
local foot = MakePart(model, Vector3.new(1.05, 0.18, 1.05), Color3.fromRGB(60, 40, 30), Enum.Material.Wood)
New("Weld", { Part0 = body, Part1 = foot, C0 = CFrame.new(0, -0.66, 0) }, foot)
local light = New("PointLight", { Color = Color3.fromRGB(255, 170, 80), Range = 30, Brightness = 3 }, body)
New("ParticleEmitter", {
Texture = SparkleTex,
Color = ColorSequence.new(Color3.fromRGB(255, 190, 90)),
Rate = 6,
Lifetime = NumberRange.new(0.8, 1.4),
Speed = NumberRange.new(0.5, 1.5),
SpreadAngle = Vector2.new(180, 180),
LightEmission = 1,
Size = NumberSequence.new({ kp(0, 0.4), kp(1, 0) }),
}, body)
s.model = model
s.conn = RunService.Heartbeat:Connect(function()
light.Brightness = 2.6 + math.sin(os.clock() * 9) * 0.4 + (math.random() - 0.5) * 0.3
end)
end))
end
local function BuildBubbleTool()
local tool = NewTool("Bong Bóng", "Bấm để thổi bong bóng")
tool.Activated:Connect(function()
for i = 1, 5 do
task.delay(i * 0.06, function()
local r = GetRoot()
if not r then return end
local size = math.random(15, 40) / 10
local bubble = New("Part", {
Name = "SSS_Bubble",
Shape = Enum.PartType.Ball,
Size = Vector3.one * size,
Anchored = true,
CanCollide = false,
CanQuery = false,
CanTouch = false,
Material = Enum.Material.Glass,
Transparency = 0.55,
Color = Color3.fromHSV(math.random(), 0.35, 1),
CFrame = r.CFrame * CFrame.new(math.random(-15, 15) / 10, 1, -3),
}, workspace)
local dest = bubble.Position
+ r.CFrame.LookVector * math.random(8, 16)
+ Vector3.new(math.random(-4, 4), math.random(6, 14), math.random(-4, 4))
local life = math.random(25, 45) / 10
TweenService:Create(bubble, TweenInfo.new(life, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
{ Position = dest }):Play()
task.delay(life, function()
if not bubble.Parent then return end
local pop = New("ParticleEmitter", {
Texture = SparkleTex,
Color = ColorSequence.new(bubble.Color),
Rate = 0,
Lifetime = NumberRange.new(0.3, 0.6),
Speed = NumberRange.new(5, 9),
SpreadAngle = Vector2.new(180, 180),
LightEmission = 1,
Size = NumberSequence.new({ kp(0, 0.6), kp(1, 0) }),
}, bubble)
bubble.Transparency = 1
pop:Emit(10)
Debris:AddItem(bubble, 0.8)
end)
end)
end
end)
return tool
end
local function BuildStarWandTool()
local tool = NewTool("Đũa Sao Băng", "Bấm vào đâu thì sao băng rơi xuống đó")
tool.Activated:Connect(function()
local hit = LocalPlayer:GetMouse().Hit
if not hit then return end
local target = hit.Position
local star = New("Part", {
Name = "SSS_Star",
Shape = Enum.PartType.Ball,
Size = Vector3.one * 2,
Anchored = true,
CanCollide = false,
CanQuery = false,
CanTouch = false,
Material = Enum.Material.Neon,
Color = Color3.fromRGB(255, 240, 150),
Position = target + Vector3.new(30, 60, 30),
}, workspace)
New("PointLight", { Color = Color3.fromRGB(255, 230, 140), Range = 25, Brightness = 3 }, star)
local trail = New("ParticleEmitter", {
Texture = SparkleTex,
Color = ColorSequence.new(Color3.fromRGB(255, 230, 120), Color3.fromRGB(255, 120, 200)),
Rate = 120,
Lifetime = NumberRange.new(0.5, 0.9),
Speed = NumberRange.new(0, 2),
SpreadAngle = Vector2.new(180, 180),
LightEmission = 1,
Size = NumberSequence.new({ kp(0, 1.6), kp(1, 0) }),
}, star)
local tw = TweenService:Create(star, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
{ Position = target })
tw:Play()
tw.Completed:Connect(function()
star.Transparency = 1
trail.Enabled = false
local boom = New("ParticleEmitter", {
Texture = SparkleTex,
Color = ColorSequence.new(Color3.fromRGB(255, 220, 120), Color3.fromRGB(255, 100, 180)),
Rate = 0,
Lifetime = NumberRange.new(0.8, 1.4),
Speed = NumberRange.new(15, 28),
SpreadAngle = Vector2.new(180, 180),
Drag = 2,
LightEmission = 1,
Size = NumberSequence.new({ kp(0, 1.5), kp(1, 0) }),
}, star)
boom:Emit(80)
Debris:AddItem(star, 2)
end)
end)
return tool
end
local Pet = { part = nil, conn = nil }
local function StopPet()
if Pet.conn then Pet.conn:Disconnect() Pet.conn = nil end
if Pet.part then Pet.part:Destroy() Pet.part = nil end
end
local function StartPet()
StopPet()
local root = GetRoot()
if not root then return end
local part = New("Part", {
Name = "SSS_Pet",
Size = Vector3.one,
Transparency = 1,
Anchored = true,
CanCollide = false,
CanQuery = false,
CanTouch = false,
CFrame = root.CFrame * CFrame.new(3, 2, 3),
}, workspace)
local gui = New("BillboardGui", { Adornee = part, Size = UDim2.new(0, 64, 0, 64) }, part)
local img = New("ImageLabel", {
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Image = CustomImageID,
ScaleType = Enum.ScaleType.Crop,
}, gui)
New("UICorner", { CornerRadius = UDim.new(1, 0) }, img)
New("UIStroke", { Color = Config.Gold, Thickness = 2 }, img)
New("ParticleEmitter", {
Texture = SparkleTex,
Color = ColorSequence.new(Color3.fromRGB(255, 190, 220)),
Rate = 6,
Lifetime = NumberRange.new(0.6, 1),
Speed = NumberRange.new(0.5, 1.5),
SpreadAngle = Vector2.new(180, 180),
LightEmission = 1,
Size = NumberSequence.new({ kp(0, 0.5), kp(1, 0) }),
}, part)
Pet.part = part
Pet.conn = RunService.Heartbeat:Connect(function()
local r = GetRoot()
if not r or not part.Parent then return end
local bob = math.sin(os.clock() * 3) * 0.5
local goal = r.Position + r.CFrame.RightVector * 3 - r.CFrame.LookVector * 2.5 + Vector3.new(0, 2 + bob, 0)
part.Position = part.Position:Lerp(goal, 0.1)
end)
end
local function BuildPetTool()
local tool = NewTool("Thú Cưng Mèo", "Bấm để gọi / cho mèo về")
tool.Activated:Connect(function()
if Pet.part then StopPet() else StartPet() end
end)
return tool
end
local ItemDefs = {
{ name = "Thái Cực Quyền Pháp", build = BuildTaiChiTool, onRemove = StopTaiChi },
{ name = "Cổng Dịch Chuyển", build = BuildPortalTool, onRemove = ClearPortals },
{ name = "Đèn Pin", build = BuildFlashlightTool, onRemove = function()
local char = LocalPlayer.Character
local head = char and char:FindFirstChild("Head")
local l = head and head:FindFirstChild("SSS_Flashlight")
if l then l:Destroy() end
end },
{ name = "Pháo Hoa", build = BuildFireworkTool },
{ name = "Kiếm Ánh Sáng", build = BuildSaberTool, onRemove = function() WipeEquip("Kiếm Ánh Sáng") end },
{ name = "Cánh Thiên Thần", build = BuildWingsTool, onRemove = function() WipeEquip("Cánh Thiên Thần") end },
{ name = "Vương Miện", build = BuildCrownTool, onRemove = function() WipeEquip("Vương Miện") end },
{ name = "Đèn Lồng", build = BuildLanternTool, onRemove = function() WipeEquip("Đèn Lồng") end },
{ name = "Bong Bóng", build = BuildBubbleTool },
{ name = "Đũa Sao Băng", build = BuildStarWandTool },
{ name = "Thú Cưng Mèo", build = BuildPetTool, onRemove = StopPet },
}
local function RefreshPackSlots()
if not Pack.list then return end
for _, c in ipairs(Pack.slotConns) do c:Disconnect() end
table.clear(Pack.slotConns)
for _, c in ipairs(Pack.list:GetChildren()) do
if c:IsA("TextButton") then c:Destroy() end
end
for _, tool in ipairs(Pack.tools) do
local slot = New("TextButton", {
Size = UDim2.new(1, -10, 0, 44),
BackgroundColor3 = Color3.fromRGB(35, 45, 65),
Text = "",
}, Pack.list)
New("UICorner", { CornerRadius = UDim.new(0, 8) }, slot)
local thumb = New("ImageLabel", {
Position = UDim2.new(0, 6, 0.5, -16),
Size = UDim2.new(0, 32, 0, 32),
BackgroundColor3 = Color3.fromRGB(20, 20, 25),
Image = CustomImageID,
ScaleType = Enum.ScaleType.Crop,
}, slot)
New("UICorner", { CornerRadius = UDim.new(0, 6) }, thumb)
New("TextLabel", {
Position = UDim2.new(0, 44, 0, 0),
Size = UDim2.new(1, -50, 1, 0),
BackgroundTransparency = 1,
Text = tool.Name,
TextColor3 = Color3.fromRGB(255, 255, 255),
TextSize = 12,
Font = Enum.Font.GothamBold,
TextXAlignment = Enum.TextXAlignment.Left,
TextWrapped = true,
}, slot)
local function paint()
local equipped = tool.Parent == LocalPlayer.Character
slot.BackgroundColor3 = equipped and Color3.fromRGB(40, 170, 90) or Color3.fromRGB(35, 45, 65)
end
paint()
table.insert(Pack.slotConns, tool:GetPropertyChangedSignal("Parent"):Connect(paint))
slot.MouseButton1Click:Connect(function()
local char = LocalPlayer.Character
if not char then return end
if tool.Parent == char then
tool.Parent = Pack.store
else
for _, other in ipairs(Pack.tools) do
if other ~= tool and other.Parent == char then other.Parent = Pack.store end
end
tool.Parent = char
end
end)
end
end
local function StashTools()
StopTaiChi()
if not Pack.store then return end
for _, t in ipairs(Pack.tools) do
if t.Parent ~= Pack.store then t.Parent = Pack.store end
end
end
local function HookPackDeath()
for _, c in ipairs(Pack.deathConns) do c:Disconnect() end
table.clear(Pack.deathConns)
local hum = GetHumanoid()
if hum then
table.insert(Pack.deathConns, hum.Died:Connect(StashTools))
end
end
OnRespawn(function()
if Pack.on then
HookPackDeath()
RefreshPackSlots()
end
end)
local function CreatePackGui()
local g = New("ScreenGui", { Name = "SSS_BackpackMeo", ResetOnSpawn = false }, PlayerGui)
Pack.gui = g
Pack.store = New("Folder", { Name = "Store" }, g)
local catBtn = New("ImageButton", {
Position = UDim2.new(0, 20, 0.5, 45),
Size = UDim2.new(0, 50, 0, 50),
BackgroundColor3 = Color3.fromRGB(25, 25, 35),
Image = CustomImageID,
ScaleType = Enum.ScaleType.Crop,
Active = true,
}, g)
New("UICorner", { CornerRadius = UDim.new(1, 0) }, catBtn)
New("UIStroke", { Thickness = 2, Color = Color3.fromRGB(255, 150, 200) }, catBtn)
local moved, dconn = MakeDraggable(catBtn)
table.insert(Pack.conns, dconn)
local panel = New("Frame", {
Position = UDim2.new(1, 10, 0, 0),
Size = UDim2.new(0, 210, 0, 190),
BackgroundColor3 = Color3.fromRGB(15, 15, 20),
BackgroundTransparency = 0.2,
}, catBtn)
New("UICorner", { CornerRadius = UDim.new(0, 10) }, panel)
New("TextLabel", {
Size = UDim2.new(1, 0, 0, 28),
BackgroundTransparency = 1,
Text = "BACKPACK MÈO",
TextColor3 = Color3.fromRGB(255, 150, 200),
TextSize = 14,
Font = Enum.Font.GothamBlack,
}, panel)
CatIcon(panel, 22, UDim2.new(0, 8, 0, 3), Vector2.zero)
CatIcon(panel, 22, UDim2.new(1, -8, 0, 3), Vector2.new(1, 0))
local list = New("ScrollingFrame", {
Position = UDim2.new(0, 0, 0, 30),
Size = UDim2.new(1, 0, 1, -34),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ScrollBarThickness = 3,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, panel)
Pack.list = list
New("UIListLayout", {
Padding = UDim.new(0, 6),
HorizontalAlignment = Enum.HorizontalAlignment.Center,
}, list)
catBtn.MouseButton1Click:Connect(function()
if moved() then return end
panel.Visible = not panel.Visible
end)
end
local function SetBackpackMeo(on)
if on == Pack.on then return end
Pack.on = on
if on then
CreatePackGui()
table.insert(Pack.conns, LocalPlayer.CharacterRemoving:Connect(StashTools))
HookPackDeath()
else
StopTaiChi()
for _, c in ipairs(Pack.conns) do c:Disconnect() end
table.clear(Pack.conns)
for _, c in ipairs(Pack.deathConns) do c:Disconnect() end
table.clear(Pack.deathConns)
for _, c in ipairs(Pack.slotConns) do c:Disconnect() end
table.clear(Pack.slotConns)
for _, t in ipairs(Pack.tools) do t:Destroy() end
table.clear(Pack.tools)
for _, def in ipairs(ItemDefs) do
if def.onRemove then def.onRemove() end
end
if Pack.gui then Pack.gui:Destroy() Pack.gui = nil end
Pack.list = nil
Pack.store = nil
for _, ctl in pairs(Pack.itemToggles) do ctl.Set(false, true) end
end
end
local function GiveItem(def)
if not Pack.on then
Notify("Hãy bật Backpack Mèo trước!")
return false
end
for _, t in ipairs(Pack.tools) do
if t.Name == def.name then return true end
end
local tool = def.build()
tool.Parent = Pack.store
table.insert(Pack.tools, tool)
RefreshPackSlots()
Notify("Đã thêm " .. def.name)
return true
end
local function RemoveItem(def)
for i, t in ipairs(Pack.tools) do
if t.Name == def.name then
t:Destroy()
table.remove(Pack.tools, i)
break
end
end
if def.onRemove then def.onRemove() end
RefreshPackSlots()
end
local function CleanupBackpack()
SetBackpackMeo(false)
end
local SoundService = game:GetService("SoundService")
local Playlist = {
{ name = "Nhạc chính", id = "89230561016330" },
}
local Music = {
sound = nil,
wanted = false,
id = Playlist[1].id,
volume = 5,
speed = 1,
looped = true,
status = nil,
}
local function FormatClock(t)
t = math.max(0, math.floor(t))
return string.format("%02d:%02d", math.floor(t / 60), t % 60)
end
local function EnsureSound()
if Music.sound then return Music.sound end
Music.sound = New("Sound", {
Name = "SSS_Music",
SoundId = "rbxassetid://" .. Music.id,
Volume = Music.volume / 10,
PlaybackSpeed = Music.speed,
Looped = Music.looped,
}, SoundService)
return Music.sound
end
local function PlayMusic()
local s = EnsureSound()
Music.wanted = true
s:Play()
task.delay(6, function()
if Music.sound == s and Music.wanted and not s.IsLoaded then
Notify("Không tải được nhạc (ID sai hoặc âm thanh riêng tư)")
end
end)
end
local function PauseMusic()
Music.wanted = false
if Music.sound then Music.sound:Pause() end
end
local function StopMusic()
Music.wanted = false
if Music.sound then Music.sound:Stop() end
end
local function ToggleMusic()
if Music.wanted then PauseMusic() else PlayMusic() end
end
local function SetMusicId(rawId)
local id = (tostring(rawId):gsub("%D", ""))
if id == "" then
Notify("ID nhạc không hợp lệ")
return
end
Music.id = id
local s = EnsureSound()
s:Stop()
s.SoundId = "rbxassetid://" .. id
PlayMusic()
end
local function CleanupMusic()
Music.wanted = false
if Music.sound then Music.sound:Destroy() Music.sound = nil end
end
local function PlayDefaultEmote(emoteName)
local command = "/e " .. emoteName
local sent = false
pcall(function()
if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
local textChannels = TextChatService:FindFirstChild("TextChannels")
local rbxGeneral = textChannels and textChannels:FindFirstChild("RBXGeneral")
if rbxGeneral then
rbxGeneral:SendAsync(command)
sent = true
end
end
end)
if not sent then
pcall(function()
local defaultChatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
local sayMessageRequest = defaultChatEvents and defaultChatEvents:FindFirstChild("SayMessageRequest")
if sayMessageRequest then
sayMessageRequest:FireServer(command, "All")
sent = true
end
end)
end
if not sent then
local hum = GetHumanoid()
if hum then
pcall(function() hum:PlayEmote(emoteName) end)
end
end
end
local function ApplyAnimPack(pack)
local char = LocalPlayer.Character
local animate = char and char:FindFirstChild("Animate")
local hum = GetHumanoid()
if not animate or not hum or hum.RigType ~= Enum.HumanoidRigType.R15 then
Notify("Animation Pack chỉ hoạt động trên nhân vật R15!")
return
end
animate.Disabled = true
for _, track in pairs(hum:GetPlayingAnimationTracks()) do track:Stop() end
pcall(function()
animate.idle.Animation1.AnimationId = "rbxassetid://" .. pack.idle1
animate.idle.Animation2.AnimationId = "rbxassetid://" .. pack.idle2
animate.walk.WalkAnim.AnimationId   = "rbxassetid://" .. pack.walk
animate.run.RunAnim.AnimationId     = "rbxassetid://" .. pack.run
animate.jump.JumpAnim.AnimationId   = "rbxassetid://" .. pack.jump
animate.climb.ClimbAnim.AnimationId = "rbxassetid://" .. pack.climb
animate.fall.FallAnim.AnimationId   = "rbxassetid://" .. pack.fall
end)
animate.Disabled = false
hum:ChangeState(Enum.HumanoidStateType.Jumping)
end
local AnimPacks = {
{name = "Dáng Mặc Định (Default R15)", iconId = "2510196951", idle1 = "2510196951", idle2 = "2510197257", walk = "2510202577", run = "2510198475", jump = "2510197830", climb = "2510192778", fall = "2510195892"},
{name = "Gói Ninja Animation", iconId = "656117400", idle1 = "656117400", idle2 = "656118341", walk = "656121766", run = "656118852", jump = "656117878", climb = "656114359", fall = "656115606"},
{name = "Gói Zombie Animation", iconId = "616158929", idle1 = "616158929", idle2 = "616160636", walk = "616168032", run = "616163682", jump = "616161997", climb = "616156119", fall = "616157476"},
{name = "Gói Vampire Animation", iconId = "1083445855", idle1 = "1083445855", idle2 = "1083450166", walk = "1083473930", run = "1083462077", jump = "1083455352", climb = "1083439238", fall = "1083443587"},
{name = "Gói Superhero Animation", iconId = "616111295", idle1 = "616111295", idle2 = "616113536", walk = "616122287", run = "616117076", jump = "616115533", climb = "616104706", fall = "616108001"},
{name = "Gói Toy (Đồ Chơi) Animation", iconId = "782841498", idle1 = "782841498", idle2 = "782845736", walk = "782843345", run = "782842708", jump = "782847020", climb = "782843869", fall = "782846423"},
{name = "Gói Robot Animation", iconId = "616088211", idle1 = "616088211", idle2 = "616089559", walk = "616095330", run = "616091570", jump = "616090535", climb = "616086039", fall = "616087089"},
{name = "Gói Levitation (Bay Lơ Lửng)", iconId = "616006778", idle1 = "616006778", idle2 = "616008087", walk = "616013216", run = "616010382", jump = "616008936", climb = "616003713", fall = "616005863"},
{name = "Gói Astronaut (Phi Hành Gia)", iconId = "891621366", idle1 = "891621366", idle2 = "891633237", walk = "891667138", run = "891636393", jump = "891627522", climb = "891609353", fall = "891617961"},
{name = "Gói Werewolf (Người Sói)", iconId = "1083195517", idle1 = "1083195517", idle2 = "1083214717", walk = "1083178339", run = "1083216690", jump = "1083218792", climb = "1083182000", fall = "1083189019"},
{name = "Gói Pirate (Cướp Biển)", iconId = "750781874", idle1 = "750781874", idle2 = "750782770", walk = "750785693", run = "750783738", jump = "750782230", climb = "750779899", fall = "750780242"},
{name = "Gói Bubbly (Vui Nhộn)", iconId = "910004836", idle1 = "910004836", idle2 = "910009958", walk = "910034870", run = "910025107", jump = "910016857", climb = "909997997", fall = "910001910"}
}
AddSection(TabEmote, "EMOTE MẶC ĐỊNH (R6 & R15)")
local DefaultEmotes = {
{ "Nhảy Kiểu 1 (Dance)", "dance" },
{ "Nhảy Kiểu 2 (Dance 2)", "dance2" },
{ "Nhảy Kiểu 3 (Dance 3)", "dance3" },
{ "Vẫy Tay (Wave)", "wave" },
{ "Chỉ Tay (Point)", "point" },
{ "Cười Lớn (Laugh)", "laugh" },
{ "Cổ Vũ (Cheer)", "cheer" },
}
for _, item in ipairs(DefaultEmotes) do
AddButton(TabEmote, item[1], function() PlayDefaultEmote(item[2]) end)
end
AddSection(TabEmote, "ANIMATION PACK (CHỈ R15)")
for _, pack in ipairs(AnimPacks) do
AddImageButton(TabEmote, pack.name, pack.iconId, function() ApplyAnimPack(pack) end)
end
AddSection(TabPack, "KHO ĐỒ")
AddToggle(TabPack, "Backpack Mèo", SetBackpackMeo)
AddInfo(TabPack, "Bật Backpack Mèo rồi bật từng vật phẩm bên dưới. Bấm nút hình con mèo để mở kho, bấm ô để cầm / cất. Vật phẩm được giữ lại khi bạn chết hoặc hồi sinh.")
AddSection(TabPack, "VẬT PHẨM")
for _, def in ipairs(ItemDefs) do
Pack.itemToggles[def.name] = AddToggle(TabPack, def.name, function(on)
if on then
return GiveItem(def)
else
RemoveItem(def)
end
end)
end
Music.status = New("TextLabel", {
Size = UDim2.new(0.92, 0, 0, 48),
BackgroundColor3 = Color3.fromRGB(35, 45, 65),
Text = "Chưa phát  •  ID " .. Music.id,
TextColor3 = Config.Gold,
TextSize = 13,
Font = Enum.Font.GothamBold,
TextWrapped = true,
}, TabMusic)
New("UICorner", { CornerRadius = UDim.new(0, 8) }, Music.status)
New("UIStroke", { Color = Config.Gold, Thickness = 1, Transparency = 0.5 }, Music.status)
local lastMusicUpdate = 0
Maid.add(RunService.Heartbeat:Connect(function()
local lbl = Music.status
if not lbl or not lbl.Parent then return end
local now = os.clock()
if now - lastMusicUpdate < 0.25 then return end
lastMusicUpdate = now
local s = Music.sound
if not s then
lbl.Text = "Chưa phát  •  ID " .. Music.id
return
end
local state = "Chưa phát"
if s.IsPlaying then
state = "Đang phát"
elseif Music.wanted then
state = "Đang tải..."
elseif s.TimePosition > 0 then
state = "Tạm dừng"
end
lbl.Text = string.format("%s  •  ID %s\n%s / %s", state, Music.id,
FormatClock(s.TimePosition), FormatClock(s.TimeLength))
end))
AddSection(TabMusic, "ĐIỀU KHIỂN")
AddButton(TabMusic, "Phát / Tạm dừng", ToggleMusic)
AddButton(TabMusic, "Dừng (về đầu bài)", StopMusic)
AddSection(TabMusic, "CÀI ĐẶT NHẠC")
local loopCtl = AddToggle(TabMusic, "Lặp lại", function(on)
Music.looped = on
if Music.sound then Music.sound.Looped = on end
end)
loopCtl.Set(true, true)
AddStepper(TabMusic, "Âm lượng", 0, 10, 1, 5, function(v)
Music.volume = v
if Music.sound then Music.sound.Volume = v / 10 end
end)
AddStepper(TabMusic, "Tốc độ phát", 0.5, 2, 0.25, 1, function(v)
Music.speed = v
if Music.sound then Music.sound.PlaybackSpeed = v end
end)
AddSection(TabMusic, "DANH SÁCH BÀI")
for _, track in ipairs(Playlist) do
AddButton(TabMusic, "Phát: " .. track.name, function() SetMusicId(track.id) end)
end
AddSection(TabMusic, "NHẬP ID KHÁC")
AddTextBox(TabMusic, "Dán ID nhạc vào đây", "Phát", SetMusicId)
table.insert(SSS.OnDestroy, function()
CleanupBackpack()
CleanupMusic()
end)
