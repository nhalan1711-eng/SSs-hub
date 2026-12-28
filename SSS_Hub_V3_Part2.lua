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
local TabVisual = SSS.Tabs.Visual
local Visual = SSS.Visual
local AuraHooks = SSS.AuraHooks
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
if hum then
hum.AutoRotate = true
if hum:GetState() == Enum.HumanoidStateType.Physics then
hum:ChangeState(Enum.HumanoidStateType.Freefall)
end
end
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
RigidityEnabled = false, MaxTorque = 400000, Responsiveness = 10,
}, hrp)
local pos = New("AlignPosition", {
Attachment0 = att, Mode = Enum.PositionAlignmentMode.OneAttachment,
MaxForce = 0, Responsiveness = 16, MaxVelocity = 40,
}, hrp)
WallWalk.align, WallWalk.pos = align, pos
local smoothN = Vector3.new(0, 1, 0)
local stick = 0
local attached = false
local targetPos = nil
WallWalk.conn = RunService.Heartbeat:Connect(function(dt)
if not WallWalk.on then return end
local h, r = GetHumanoid(), GetRoot()
if not h or not r then return end
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = { h.Parent }
local dirs = {
r.CFrame.LookVector, -r.CFrame.UpVector, r.CFrame.RightVector, -r.CFrame.RightVector,
}
local found
for _, d in ipairs(dirs) do
local res = workspace:Raycast(r.Position, d.Unit * 6, params)
if res then found = res break end
end
if found then
stick = math.min(stick + 1, 10)
else
stick = math.max(stick - 1, 0)
end
if found and stick >= 2 then
if not attached then
attached = true
h:ChangeState(Enum.HumanoidStateType.Physics)
targetPos = r.Position
end
smoothN = (smoothN + (found.Normal - smoothN) * 0.3)
if smoothN.Magnitude > 0 then smoothN = smoothN.Unit end
pos.MaxForce = 9000
local mv = h.MoveDirection
local tangent = Vector3.new(0, 0, 0)
if mv.Magnitude > 0.05 then
local t = mv - smoothN * mv:Dot(smoothN)
if t.Magnitude > 0.01 then tangent = t.Unit * h.WalkSpeed end
end
targetPos = targetPos + tangent * dt
local snap = workspace:Raycast(targetPos + smoothN * 3, -smoothN * 6, params)
if snap then targetPos = snap.Position + smoothN * 2.2 end
pos.Position = targetPos
local look = r.CFrame.LookVector - smoothN * r.CFrame.LookVector:Dot(smoothN)
if look.Magnitude < 0.05 then look = r.CFrame.RightVector - smoothN * r.CFrame.RightVector:Dot(smoothN) end
align.CFrame = CFrame.lookAt(r.Position, r.Position + look.Unit, smoothN)
else
if attached then
attached = false
h:ChangeState(Enum.HumanoidStateType.Freefall)
end
pos.MaxForce = 0
targetPos = nil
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
local AuraPresets = {
{ name = "Aura Cầu Vồng", kind = "cubes", rainbow = true, wings = true, halo = true, spin = 1.3, radius = 3.2 },
{ name = "Aura Mèo", kind = "cathead", c1 = Color3.fromRGB(255, 200, 230), c2 = Color3.fromRGB(255, 120, 180),
texture = CatImage, wings = false, halo = true, spin = 0.9, radius = 2.7 },
{ name = "Aura Thiên Hà", kind = "galaxy", c1 = Color3.fromRGB(150, 70, 255), c2 = Color3.fromRGB(60, 180, 255),
wings = false, halo = false, spin = 1.1, radius = 3.4 },
{ name = "Aura Vàng Thần Thánh", kind = "rays", c1 = Color3.fromRGB(255, 225, 90), c2 = Color3.fromRGB(255, 150, 30),
wings = true, halo = true, spin = 1.0, radius = 3.0 },
{ name = "Aura Tuyết Rơi", kind = "snow", c1 = Color3.fromRGB(255, 255, 255), c2 = Color3.fromRGB(170, 215, 255),
wings = false, halo = true, spin = 0.6, radius = 2.9 },
{ name = "Aura Địa Ngục", kind = "fire", c1 = Color3.fromRGB(255, 60, 0), c2 = Color3.fromRGB(110, 0, 0),
wings = true, halo = true, spin = 1.7, radius = 3.1 },
{ name = "Aura Mưa Mèo", kind = "catrain", c1 = Color3.fromRGB(255, 190, 220), c2 = Color3.fromRGB(255, 140, 200),
texture = CatImage, wings = false, halo = false, spin = 0.8, radius = 2.6 },
{ name = "Aura Hoa Anh Đào", kind = "petals", c1 = Color3.fromRGB(255, 185, 210), c2 = Color3.fromRGB(255, 120, 170),
wings = false, halo = true, spin = 0.9, radius = 3.0 },
}
local AuraActive = { parts = {}, conns = {} }
local function Aura_Track(obj) table.insert(AuraActive.parts, obj) return obj end
local function ClearAura()
for _, c in ipairs(AuraActive.conns) do if c then pcall(function() c:Disconnect() end) end end
table.clear(AuraActive.conns)
for _, p in ipairs(AuraActive.parts) do if p then p:Destroy() end end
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
atts[i] = New("Attachment", { Name = "SSS_RingPt",
CFrame = CFrame.Angles(0, (i - 1) / segs * math.pi * 2, 0) * CFrame.new(radius, 0, 0) }, anchor)
end
for i = 1, segs do
local beam = New("Beam", {
Name = "SSS_RingBeam", Attachment0 = atts[i], Attachment1 = atts[i % segs + 1],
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
local dir = (hrp.CFrame.UpVector * math.cos(a) + hrp.CFrame.RightVector * side * math.sin(a) - hrp.CFrame.LookVector * 0.3).Unit
local basePos = hrp.Position + hrp.CFrame.RightVector * side * 0.55 + hrp.CFrame.UpVector * 0.4
local tip = basePos + dir * s.len
s.part.CFrame = CFrame.lookAt(basePos + (tip - basePos) / 2, basePos + (tip - basePos) / 2 - dir)
end
end
local function Aura_MakeOrbiters(n, col, size)
local objs = {}
for i = 1, n do
local p = Aura_Track(New("Part", {
Name = "SSS_AuraOrbit", Size = size, Material = Enum.Material.Neon, Color = col,
Anchored = false, CanCollide = false, CanQuery = false, CanTouch = false, Massless = true,
}, workspace))
table.insert(objs, { part = p, i = i })
end
return objs
end
local function Aura_UpdateOrbiters(objs, hrp, t, radius, height, speed, spinSelf)
local n = #objs
for _, o in ipairs(objs) do
local a = t * speed + (o.i / n) * math.pi * 2
local y = height + math.sin(t * 1.3 + o.i) * 0.4
local p = hrp.Position + Vector3.new(math.cos(a) * radius, y, math.sin(a) * radius)
o.part.CFrame = CFrame.new(p) * CFrame.Angles(t * spinSelf, t * spinSelf * 0.7, 0)
end
end
local function AuraReveal(hrp)
local att = Aura_Track(New("Attachment", {}, hrp))
local alignPos = Aura_Track(New("AlignPosition", {
Attachment0 = att, Mode = Enum.PositionAlignmentMode.OneAttachment,
MaxForce = 70000, Responsiveness = 18,
}, hrp))
local flash = New("ParticleEmitter", {
Name = "SSS_AuraFlash", Texture = SparkleTex, Rate = 0,
Lifetime = NumberRange.new(0.6, 1), Speed = NumberRange.new(20, 34),
SpreadAngle = Vector2.new(180, 180), LightEmission = 1,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 2), NumberSequenceKeypoint.new(1, 0) }),
}, att)
flash:Emit(40)
Debris:AddItem(flash, 1.2)
task.spawn(function()
local t0 = os.clock()
local base = hrp.Position
while os.clock() - t0 < 1.0 and hrp.Parent do
local t = os.clock() - t0
local lift
if t < 0.35 then lift = (t / 0.35) * 5.5
elseif t < 0.65 then lift = 5.5
else lift = 5.5 * (1 - (t - 0.65) / 0.35) end
alignPos.Position = base + Vector3.new(0, math.max(lift, 0), 0)
task.wait()
end
end)
end
local function ApplyAura(preset)
ClearAura()
Visual.aura = preset
local hrp = GetRoot()
local head = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Head")
if not hrp then return end
AuraReveal(hrp)
local function colors(t)
if preset.rainbow then
local h = (t * 0.25) % 1
return Color3.fromHSV(h, 1, 1), Color3.fromHSV((h + 0.5) % 1, 1, 1)
end
return preset.c1 or Color3.fromRGB(150, 180, 255), preset.c2 or Color3.fromRGB(255, 255, 255)
end
local groundAnchor = Aura_MakeAnchor()
local groundBeams = Aura_MakeRing(groundAnchor, preset.radius or 3, 0.55, 10, preset.texture)
local haloBeams, haloAnchor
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
local c1_0, c2_0 = colors(0)
local orbiters, galaxyRings, pillars, timerState
if preset.kind == "cubes" then
orbiters = Aura_MakeOrbiters(6, c1_0, Vector3.new(0.6, 0.6, 0.6))
elseif preset.kind == "cathead" then
orbiters = Aura_MakeOrbiters(3, c1_0, Vector3.new(0.9, 0.9, 0.9))
for _, o in ipairs(orbiters) do o.part.Shape = Enum.PartType.Ball end
elseif preset.kind == "galaxy" then
galaxyRings = {}
for i = 1, 3 do
local a = Aura_MakeAnchor()
local b = Aura_MakeRing(a, (preset.radius or 3) * 0.5, 0.25, 10, nil)
table.insert(galaxyRings, { anchor = a, beams = b, tilt = i * 60 })
end
orbiters = Aura_MakeOrbiters(2, c1_0, Vector3.new(0.8, 0.8, 0.8))
elseif preset.kind == "rays" then
pillars = {}
for i = 1, 6 do
local a0 = Aura_Track(New("Attachment", { CFrame = CFrame.Angles(0, (i - 1) / 6 * math.pi * 2, 0) * CFrame.new(preset.radius or 3, 0, 0) }, groundAnchor))
local a1 = Aura_Track(New("Attachment", { CFrame = CFrame.Angles(0, (i - 1) / 6 * math.pi * 2, 0) * CFrame.new(preset.radius or 3, 14, 0) }, groundAnchor))
local beam = Aura_Track(New("Beam", {
Name = "SSS_RayBeam", Attachment0 = a0, Attachment1 = a1,
Width0 = 0.25, Width1 = 0.05, LightEmission = 1, Texture = "",
Transparency = NumberSequence.new(0.1, 1),
}, groundAnchor))
table.insert(pillars, beam)
end
elseif preset.kind == "snow" then
Aura_Track(New("ParticleEmitter", {
Name = "SSS_Snow", Texture = SparkleTex, Rate = 26,
Lifetime = NumberRange.new(2, 3), Speed = NumberRange.new(2, 4),
SpreadAngle = Vector2.new(60, 60), Acceleration = Vector3.new(0, -4, 0), LightEmission = 0.4,
Color = ColorSequence.new(Color3.new(1, 1, 1)),
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0.1) }),
}, head or hrp))
elseif preset.kind == "fire" or preset.kind == "catrain" then
timerState = { nextTime = 0 }
elseif preset.kind == "petals" then
orbiters = Aura_MakeOrbiters(10, c1_0, Vector3.new(0.4, 0.08, 0.4))
end
local dust = Aura_Track(New("ParticleEmitter", {
Name = "SSS_AuraDust", Texture = preset.texture or SparkleTex, Rate = 16,
Lifetime = NumberRange.new(1, 1.7), Speed = NumberRange.new(1, 2.5),
SpreadAngle = Vector2.new(180, 180), Acceleration = Vector3.new(0, 2, 0), LightEmission = 1,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(1, 0) }),
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) }),
}, hrp))
local burst = Aura_Track(New("ParticleEmitter", {
Name = "SSS_AuraBurst", Texture = SparkleTex, Rate = 0,
Lifetime = NumberRange.new(0.5, 0.9), Speed = NumberRange.new(14, 24),
SpreadAngle = Vector2.new(180, 180), LightEmission = 1,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.3), NumberSequenceKeypoint.new(1, 0) }),
}, groundAnchor))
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
if preset.kind == "cubes" and orbiters then
Aura_UpdateOrbiters(orbiters, hrp, t, (preset.radius or 3) * 0.9, 3, 2.4, 3)
for _, o in ipairs(orbiters) do o.part.Color = flashC1 end
elseif preset.kind == "cathead" and orbiters then
Aura_UpdateOrbiters(orbiters, hrp, t, (preset.radius or 3) * 0.8, 3.2, 1.6, 0.5)
for _, o in ipairs(orbiters) do o.part.Color = flashC1 end
elseif preset.kind == "galaxy" then
for _, g in ipairs(galaxyRings) do
g.anchor.CFrame = (head and head.CFrame or hrp.CFrame) * CFrame.new(0, 2.6, 0) * CFrame.Angles(math.rad(g.tilt), -haloAngle * (1 + g.tilt * 0.01), 0)
for _, b in ipairs(g.beams) do b.Color = cseq end
end
if orbiters then
Aura_UpdateOrbiters(orbiters, hrp, t, (preset.radius or 3) * 1.1, 4, 1.1, 2)
for _, o in ipairs(orbiters) do o.part.Color = flashC2 end
end
elseif preset.kind == "rays" and pillars then
for _, b in ipairs(pillars) do b.Color = cseq end
elseif preset.kind == "fire" and timerState then
if t > timerState.nextTime then
timerState.nextTime = t + 0.4 + math.random() * 0.4
local ang = math.random() * math.pi * 2
local fire = New("ParticleEmitter", {
Name = "SSS_FirePop", Texture = SparkleTex, Rate = 0,
Lifetime = NumberRange.new(0.4, 0.7), Speed = NumberRange.new(8, 14),
SpreadAngle = Vector2.new(25, 25), Acceleration = Vector3.new(0, 18, 0), LightEmission = 1,
Color = ColorSequence.new(c1, c2),
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }),
}, groundAnchor)
fire.Position = Vector3.new(math.cos(ang), 0, math.sin(ang)) * (preset.radius or 3) * 0.8
fire:Emit(10)
Debris:AddItem(fire, 1)
end
elseif preset.kind == "catrain" and timerState then
if t > timerState.nextTime then
timerState.nextTime = t + 0.3
local ang = math.random() * math.pi * 2
local r = math.random() * (preset.radius or 3)
local cat = New("Part", {
Name = "SSS_CatDrop", Size = Vector3.new(1, 1, 1), Shape = Enum.PartType.Ball,
Material = Enum.Material.Neon, Color = c1_0, Anchored = true,
CanCollide = false, CanQuery = false, CanTouch = false,
CFrame = CFrame.new(hrp.Position + Vector3.new(math.cos(ang) * r, 8, math.sin(ang) * r)),
}, workspace)
New("Decal", { Texture = preset.texture or SparkleTex, Face = Enum.NormalId.Front }, cat)
task.spawn(function()
for i = 1, 16 do
if not cat.Parent then break end
cat.CFrame = cat.CFrame - Vector3.new(0, 0.5, 0)
task.wait()
end
end)
Debris:AddItem(cat, 1.2)
end
elseif preset.kind == "petals" and orbiters then
for _, o in ipairs(orbiters) do
local a = t * 1.2 + (o.i / #orbiters) * math.pi * 2
local y = ((t * 0.6 + o.i * 0.3) % 3) - 1
local r = (preset.radius or 3) * (0.6 + 0.4 * math.sin(t + o.i))
o.part.CFrame = CFrame.new(hrp.Position + Vector3.new(math.cos(a) * r, y + 2, math.sin(a) * r)) * CFrame.Angles(t, a, 0)
o.part.Color = c1_0:Lerp(c2_0, (math.sin(t + o.i) + 1) / 2)
end
end
end)
table.insert(AuraActive.conns, conn)
end
AuraHooks.apply = ApplyAura
AuraHooks.clear = ClearAura
AddSection(TabVisual, "AURA")
for _, preset in ipairs(AuraPresets) do
AddButton(TabVisual, preset.name, function() ApplyAura(preset) end)
end
AddButton(TabVisual, "Tắt Aura", function()
Visual.aura = nil
ClearAura()
end)
