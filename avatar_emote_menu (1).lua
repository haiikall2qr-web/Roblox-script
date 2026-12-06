--[[
  Avatar Copy + Emote Menu (VISUAL ONLY / CLIENT-SIDE)
  - Meniru avatar pemain lain (cuma kamu yang lihat)
  - Mainkan animasi / emote apa saja lewat ID
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local lp = Players.LocalPlayer

------------------------------------------------------------
-- Helper
------------------------------------------------------------
local function new(class, props, parent)
	local inst = Instance.new(class)
	for k, v in pairs(props) do inst[k] = v end
	inst.Parent = parent
	return inst
end

local function getHum()
	local c = lp.Character
	return c and c:FindFirstChildOfClass("Humanoid")
end

local guiParent = (gethui and gethui()) or game:GetService("CoreGui")
pcall(function()
	local old = guiParent:FindFirstChild("AvatarEmoteMenu")
	if old then old:Destroy() end
end)

------------------------------------------------------------
-- UI
------------------------------------------------------------
local BG, PANEL, ACCENT = Color3.fromRGB(28, 28, 34), Color3.fromRGB(42, 42, 52), Color3.fromRGB(90, 120, 255)
local GREEN, RED = Color3.fromRGB(46, 160, 90), Color3.fromRGB(190, 60, 60)

local gui = new("ScreenGui", {Name = "AvatarEmoteMenu", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, guiParent)
local main = new("Frame", {Size = UDim2.new(0, 300, 0, 420), Position = UDim2.new(0.5, -150, 0.5, -210), BackgroundColor3 = BG, BorderSizePixel = 0}, gui)
new("UICorner", {CornerRadius = UDim.new(0, 10)}, main)

local title = new("Frame", {Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = ACCENT, BorderSizePixel = 0}, main)
new("UICorner", {CornerRadius = UDim.new(0, 10)}, title)
new("TextLabel", {Size = UDim2.new(1, -70, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = "Avatar & Emote Menu", TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left}, title)

local function smallBtn(text, x, color)
	return new("TextButton", {Size = UDim2.new(0, 26, 0, 24), Position = UDim2.new(1, x, 0, 5), BackgroundColor3 = color, Text = text, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 14, BorderSizePixel = 0}, title)
end
local minBtn = smallBtn("-", -62, Color3.fromRGB(70, 90, 200))
local closeBtn = smallBtn("X", -32, RED)
new("UICorner", {CornerRadius = UDim.new(0, 6)}, minBtn)
new("UICorner", {CornerRadius = UDim.new(0, 6)}, closeBtn)

local body = new("Frame", {Size = UDim2.new(1, 0, 1, -34), Position = UDim2.new(0, 0, 0, 34), BackgroundTransparency = 1}, main)

-- Status
local status = new("TextLabel", {Size = UDim2.new(1, -20, 0, 22), Position = UDim2.new(0, 10, 1, -26), BackgroundTransparency = 1, Text = "Siap digunakan", TextColor3 = Color3.fromRGB(170, 170, 190), Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left}, body)
local function setStatus(t) status.Text = t end

-- Tabs
local tabBar = new("Frame", {Size = UDim2.new(1, -20, 0, 30), Position = UDim2.new(0, 10, 0, 6), BackgroundTransparency = 1}, body)
local pages = {}
local tabBtns = {}
local function makePage()
	return new("Frame", {Size = UDim2.new(1, -20, 1, -80), Position = UDim2.new(0, 10, 0, 42), BackgroundTransparency = 1, Visible = false}, body)
end
local function showPage(name)
	for n, p in pairs(pages) do p.Visible = (n == name) end
	for n, b in pairs(tabBtns) do b.BackgroundColor3 = (n == name) and ACCENT or PANEL end
end
local function makeTab(name, text, x)
	local b = new("TextButton", {Size = UDim2.new(1/3, -4, 1, 0), Position = UDim2.new(x, x == 0 and 0 or 2, 0, 0), BackgroundColor3 = PANEL, Text = text, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 13, BorderSizePixel = 0}, tabBar)
	new("UICorner", {CornerRadius = UDim.new(0, 8)}, b)
	tabBtns[name] = b
	pages[name] = makePage()
	b.MouseButton1Click:Connect(function() showPage(name) end)
end
makeTab("avatar", "Avatar", 0)
makeTab("emote", "Emote", 1/3)
makeTab("pack", "Pack", 2/3)

local function button(parent, text, color, size, pos)
	local b = new("TextButton", {Size = size, Position = pos, BackgroundColor3 = color, Text = text, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 13, BorderSizePixel = 0, AutoButtonColor = true}, parent)
	new("UICorner", {CornerRadius = UDim.new(0, 8)}, b)
	return b
end
local function textbox(parent, placeholder, pos)
	local t = new("TextBox", {Size = UDim2.new(1, 0, 0, 32), Position = pos, BackgroundColor3 = PANEL, PlaceholderText = placeholder, PlaceholderColor3 = Color3.fromRGB(130, 130, 145), Text = "", TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.Gotham, TextSize = 13, ClearTextOnFocus = false, BorderSizePixel = 0}, parent)
	new("UICorner", {CornerRadius = UDim.new(0, 8)}, t)
	return t
end

------------------------------------------------------------
-- AVATAR
------------------------------------------------------------
local pa = pages.avatar
local nameBox = textbox(pa, "Username (boleh yang tidak di server)", UDim2.new(0, 0, 0, 0))

local list = new("ScrollingFrame", {Size = UDim2.new(1, 0, 0, 150), Position = UDim2.new(0, 0, 0, 38), BackgroundColor3 = PANEL, BorderSizePixel = 0, ScrollBarThickness = 4, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y}, pa)
new("UICorner", {CornerRadius = UDim.new(0, 8)}, list)
new("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.Name}, list)
new("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 8)}, list)

local function refreshList()
	for _, c in ipairs(list:GetChildren()) do
		if c:IsA("TextButton") then c:Destroy() end
	end
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= lp then
			local b = new("TextButton", {Name = p.Name, Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = Color3.fromRGB(58, 58, 72), Text = p.DisplayName .. " (@" .. p.Name .. ")", TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.Gotham, TextSize = 12, BorderSizePixel = 0}, list)
			new("UICorner", {CornerRadius = UDim.new(0, 6)}, b)
			b.MouseButton1Click:Connect(function() nameBox.Text = p.Name end)
		end
	end
end
refreshList()
Players.PlayerAdded:Connect(refreshList)
Players.PlayerRemoving:Connect(function() task.delay(0.2, refreshList) end)

local copyBtn = button(pa, "Tiru Avatar", GREEN, UDim2.new(0.5, -3, 0, 36), UDim2.new(0, 0, 0, 196))
local resetBtn = button(pa, "Kembalikan", RED, UDim2.new(0.5, -3, 0, 36), UDim2.new(0.5, 3, 0, 196))
new("TextLabel", {Size = UDim2.new(1, 0, 0, 30), Position = UDim2.new(0, 0, 0, 238), BackgroundTransparency = 1, Text = "Pilih pemain / ketik username lalu tekan Tiru Avatar. Hanya terlihat olehmu.", TextWrapped = true, TextColor3 = Color3.fromRGB(140, 140, 160), Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left}, pa)

local original, lastUid, lastTarget

local function cloneFrom(tc)
	local char, hum = lp.Character, getHum()
	if not (char and hum and tc) then return false end
	for _, v in ipairs(char:GetChildren()) do
		if v:IsA("Accessory") or v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") or v:IsA("BodyColors") then v:Destroy() end
	end
	for _, v in ipairs(tc:GetChildren()) do
		if v:IsA("Accessory") then
			hum:AddAccessory(v:Clone())
		elseif v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") or v:IsA("BodyColors") then
			v:Clone().Parent = char
		end
	end
	local th, mh = tc:FindFirstChild("Head"), char:FindFirstChild("Head")
	if th and mh then
		local tf, mf = th:FindFirstChildOfClass("Decal"), mh:FindFirstChildOfClass("Decal")
		if tf and mf then mf.Texture = tf.Texture end
	end
	return true
end

-- cek apakah avatar benar-benar sudah berubah sesuai target
local function sameLook(hum, desc)
	local ok, now = pcall(function() return hum:GetAppliedDescription() end)
	if not ok or not now then return false end
	for _, f in ipairs({"Shirt", "Pants", "GraphicTShirt", "Face", "HatAccessory", "HairAccessory", "BackAccessory", "FaceAccessory", "NeckAccessory", "ShouldersAccessory", "FrontAccessory", "WaistAccessory"}) do
		if now[f] ~= desc[f] then return false end
	end
	return true
end

local function applyAvatar(uid, target)
	local hum = getHum()
	if not hum then setStatus("Karakter belum siap") return end
	if not original then
		pcall(function() original = hum:GetAppliedDescription() end)
	end

	local desc
	local okD, errD = pcall(function() desc = Players:GetHumanoidDescriptionFromUserId(uid) end)
	local applied = false
	if okD and desc then
		local okA = pcall(function() hum:ApplyDescription(desc) end)
		applied = okA and sameLook(hum, desc)
	end

	if not applied then
		-- cara utama tidak mengubah apa-apa: salin langsung item target
		setStatus("Memakai cara cadangan...")
		local src, tmp
		if target and target.Character then
			src = target.Character
		else
			local ok3, model = pcall(function() return Players:GetCharacterAppearanceAsync(uid) end)
			if ok3 and model then src, tmp = model, model end
		end
		local ok2 = src and cloneFrom(src)
		if tmp then tmp:Destroy() end
		if not ok2 then
			setStatus("Gagal: " .. tostring(errD or "avatar tidak bisa dimuat"):sub(1, 60))
			return
		end
	end

	lastUid, lastTarget = uid, target
	setStatus(applied and "Berhasil meniru avatar" or "Avatar ditiru (cara cadangan)")
end

copyBtn.MouseButton1Click:Connect(function()
	local name = (nameBox.Text:gsub("[%s@]", ""))
	if name == "" then setStatus("Isi username dulu") return end
	task.spawn(function()
		setStatus("Memuat avatar...")
		local target
		for _, p in ipairs(Players:GetPlayers()) do
			if p.Name:lower() == name:lower() or p.DisplayName:lower() == name:lower() then target = p break end
		end
		local uid = target and target.UserId
		if not uid then
			local ok, res = pcall(function() return Players:GetUserIdFromNameAsync(name) end)
			if ok then
				uid = res
			else
				setStatus("Username gagal dicari: " .. tostring(res):sub(1, 50))
				return
			end
		end
		if not uid then setStatus("User tidak ditemukan") return end
		applyAvatar(uid, target)
	end)
end)

resetBtn.MouseButton1Click:Connect(function()
	local hum = getHum()
	if hum and original then
		task.spawn(function()
			pcall(function() hum:ApplyDescription(original) end)
			lastUid, lastTarget = nil, nil
			setStatus("Avatar dikembalikan")
		end)
	else
		setStatus("Belum ada avatar yang ditiru")
	end
end)

-- Terapkan lagi setelah respawn
lp.CharacterAdded:Connect(function(char)
	if lastUid then
		char:WaitForChild("Humanoid")
		task.wait(1.5)
		task.spawn(applyAvatar, lastUid, lastTarget)
	end
end)

------------------------------------------------------------
-- EMOTE
------------------------------------------------------------
local pe = pages.emote
local presets = {
	{"Wave", 507770239}, {"Point", 507770453}, {"Cheer", 507770677},
	{"Laugh", 507770818}, {"Dance 1", 507771019}, {"Dance 2", 507776043},
	{"Dance 3", 507777268}, {"Salute", 3333474484}, {"Stadium", 3360686498},
	{"Tilt", 3360692915}, {"Shrug", 3576968026}, {"Hello", 3576686446},
}

local grid = new("ScrollingFrame", {Size = UDim2.new(1, 0, 0, 120), BackgroundColor3 = PANEL, BorderSizePixel = 0, ScrollBarThickness = 4, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y}, pe)
new("UICorner", {CornerRadius = UDim.new(0, 8)}, grid)
new("UIGridLayout", {CellSize = UDim2.new(0, 84, 0, 28), CellPadding = UDim2.new(0, 4, 0, 4)}, grid)
new("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4)}, grid)

local idBox = textbox(pe, "ID animasi / emote (angka)", UDim2.new(0, 0, 0, 126))
local playBtn = button(pe, "Play", GREEN, UDim2.new(0.5, -3, 0, 34), UDim2.new(0, 0, 0, 164))
local stopBtn = button(pe, "Stop", RED, UDim2.new(0.5, -3, 0, 34), UDim2.new(0.5, 3, 0, 164))

local loopOn, moveStopOn, privateOn = true, true, true
local function toggle(text, y, default, cb)
	local b = button(pe, "", PANEL, UDim2.new(1, 0, 0, 28), UDim2.new(0, 0, 0, y))
	local state = default
	local function upd()
		b.Text = text .. ": " .. (state and "ON" or "OFF")
		b.BackgroundColor3 = state and Color3.fromRGB(60, 100, 70) or PANEL
	end
	upd()
	b.MouseButton1Click:Connect(function() state = not state upd() cb(state) end)
end
toggle("Ulangi (Loop)", 204, true, function(s) loopOn = s end)
toggle("Berhenti saat jalan", 236, true, function(s) moveStopOn = s end)
toggle("Mode Pribadi (hanya aku)", 268, true, function(s) privateOn = s end)

local track
local ghost

local function destroyGhost()
	if ghost then ghost:Destroy() ghost = nil end
	local char = lp.Character
	if char then
		for _, d in ipairs(char:GetDescendants()) do
			if d:IsA("BasePart") then d.LocalTransparencyModifier = 0 end
		end
	end
end

local function makeGhost()
	local char = lp.Character
	if not (char and char:FindFirstChild("HumanoidRootPart")) then return nil end
	char.Archivable = true
	local g = char:Clone()
	if not g then return nil end
	g.Name = "GhostClone"
	for _, d in ipairs(g:GetDescendants()) do
		if d:IsA("LuaSourceContainer") then
			d:Destroy()
		elseif d:IsA("BasePart") then
			d.CanCollide = false
			d.CanTouch = false
			d.LocalTransparencyModifier = 0
		end
	end
	local gh = g:FindFirstChildOfClass("Humanoid")
	local gr = g:FindFirstChild("HumanoidRootPart")
	if not (gh and gr) then g:Destroy() return nil end
	gh.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	gr.Anchored = true
	g.Parent = workspace
	g:PivotTo(char:GetPivot())
	return g
end

local function stopEmote()
	local t = track
	track = nil
	if t then pcall(function() t:Stop() t:Destroy() end) end
	destroyGhost()
end

-- klon mengikuti karakter asli, karakter asli disembunyikan (hanya di sisimu)
local ghostConn = RunService.RenderStepped:Connect(function()
	local char = lp.Character
	if not (ghost and char) then return end
	pcall(function() ghost:PivotTo(char:GetPivot()) end)
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("BasePart") then d.LocalTransparencyModifier = 1 end
	end
end)

lp.CharacterAdded:Connect(function() stopEmote() end)

local function tryLoad(animator, animId)
	local a = Instance.new("Animation")
	a.AnimationId = animId
	local ok, t = pcall(function() return animator:LoadAnimation(a) end)
	if not ok or not t then return nil end
	local s = tick()
	while t.Length == 0 and tick() - s < 2 do task.wait() end
	if t.Length == 0 then t:Destroy() return nil end
	return t
end

local function playEmote(id)
	id = tonumber(id)
	if not id then setStatus("ID tidak valid") return end
	local hum = getHum()
	if not hum then setStatus("Karakter belum siap") return end
	stopEmote()
	local animHum = hum
	if privateOn then
		ghost = makeGhost()
		if ghost then
			animHum = ghost:FindFirstChildOfClass("Humanoid") or hum
		else
			setStatus("Mode pribadi gagal, pakai mode biasa")
		end
	end
	local animator = animHum:FindFirstChildOfClass("Animator") or new("Animator", {}, animHum)
	setStatus("Memuat animasi...")

	local t = tryLoad(animator, "rbxassetid://" .. id)
	if not t then
		-- ID dari katalog emote: ambil Animation di dalamnya
		pcall(function()
			for _, o in ipairs(game:GetObjects("rbxassetid://" .. id)) do
				local an = o:IsA("Animation") and o or o:FindFirstChildWhichIsA("Animation", true)
				if an then t = tryLoad(animator, an.AnimationId) if t then break end end
			end
		end)
	end
	if not t then stopEmote() setStatus("Animasi gagal dimuat (ID salah?)") return end

	t.Priority = Enum.AnimationPriority.Action4
	t.Looped = loopOn
	t:Play()
	track = t
	t.Stopped:Connect(function()
		if track == t then stopEmote() end
	end)
	setStatus("Memainkan: " .. id .. (ghost and " (pribadi)" or ""))
end

for _, e in ipairs(presets) do
	local b = new("TextButton", {Text = e[1], BackgroundColor3 = Color3.fromRGB(58, 58, 72), TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.Gotham, TextSize = 12, BorderSizePixel = 0}, grid)
	new("UICorner", {CornerRadius = UDim.new(0, 6)}, b)
	b.MouseButton1Click:Connect(function()
		idBox.Text = tostring(e[2])
		task.spawn(playEmote, e[2])
	end)
end

playBtn.MouseButton1Click:Connect(function() task.spawn(playEmote, idBox.Text) end)
stopBtn.MouseButton1Click:Connect(function() stopEmote() setStatus("Emote dihentikan") end)

local moveConn = RunService.Heartbeat:Connect(function()
	if track and moveStopOn then
		local hum = getHum()
		if hum and hum.MoveDirection.Magnitude > 0 then
			stopEmote()
			setStatus("Emote berhenti (bergerak)")
		end
	end
end)

------------------------------------------------------------
-- PACK ANIMASI (idle / jalan / lari / lompat, dll)
------------------------------------------------------------
local pk = pages.pack
local bundleBox = textbox(pk, "Bundle ID animasi", UDim2.new(0, 0, 0, 0))
bundleBox.Text = "2623795" -- adidas Community Animation Pack
local applyPackBtn = button(pk, "Pasang Pack", GREEN, UDim2.new(0.5, -3, 0, 36), UDim2.new(0, 0, 0, 38))
local resetPackBtn = button(pk, "Reset", RED, UDim2.new(0.5, -3, 0, 36), UDim2.new(0.5, 3, 0, 38))
local packInfo = new("TextLabel", {Size = UDim2.new(1, 0, 0, 170), Position = UDim2.new(0, 0, 0, 82), BackgroundColor3 = PANEL, BorderSizePixel = 0, Text = "Bundle ID bawaan = adidas Community Animation Pack. Tekan Pasang Pack.", TextWrapped = true, TextColor3 = Color3.fromRGB(190, 190, 205), Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top}, pk)
new("UICorner", {CornerRadius = UDim.new(0, 8)}, packInfo)
new("UIPadding", {PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}, packInfo)

local function classify(n)
	n = n:lower()
	if n:find("swim") and n:find("idle") then return "swimidle" end
	for _, k in ipairs({"swim", "climb", "fall", "jump", "run", "walk", "idle"}) do
		if n:find(k) then return k end
	end
end

local function slotObjs(animate)
	local function g(folder, name)
		local f = animate:FindFirstChild(folder)
		return f and f:FindFirstChild(name)
	end
	return {
		idle1 = g("idle", "Animation1"), idle2 = g("idle", "Animation2"),
		walk = g("walk", "WalkAnim"), run = g("run", "RunAnim"),
		jump = g("jump", "JumpAnim"), fall = g("fall", "FallAnim"),
		climb = g("climb", "ClimbAnim"), swim = g("swim", "Swim"),
		swimidle = g("swimidle", "SwimIdle"),
	}
end

local function restartAnimate(animate)
	animate.Disabled = true
	local hum = getHum()
	local an = hum and hum:FindFirstChildOfClass("Animator")
	if an then
		for _, t in ipairs(an:GetPlayingAnimationTracks()) do t:Stop() end
	end
	task.wait()
	animate.Disabled = false
end

local origIds, packFound = {}, nil

local function applyPack(found)
	local char = lp.Character
	local animate = char and char:FindFirstChild("Animate")
	if not animate then return false end
	local slots = slotObjs(animate)
	local function setId(key, id)
		local obj = slots[key]
		if not (obj and id) then return end
		if origIds[key] == nil then origIds[key] = obj.AnimationId end
		obj.AnimationId = "rbxassetid://" .. id
	end
	if found.idle then
		setId("idle1", found.idle[1])
		setId("idle2", found.idle[2] or found.idle[1])
	end
	for _, k in ipairs({"walk", "run", "jump", "fall", "climb", "swim", "swimidle"}) do
		if found[k] then setId(k, found[k][1]) end
	end
	restartAnimate(animate)
	return true
end

local function restorePack()
	local char = lp.Character
	local animate = char and char:FindFirstChild("Animate")
	if not animate then return end
	local slots = slotObjs(animate)
	for key, id in pairs(origIds) do
		if slots[key] then slots[key].AnimationId = id end
	end
	restartAnimate(animate)
end

applyPackBtn.MouseButton1Click:Connect(function()
	local id = tonumber((bundleBox.Text:gsub("%D", "")))
	if not id then setStatus("Bundle ID tidak valid") return end
	task.spawn(function()
		setStatus("Mengambil data pack...")
		local ok, res = pcall(function() return game:GetService("AssetService"):GetBundleDetailsAsync(id) end)
		if not ok or type(res) ~= "table" then
			setStatus("Gagal ambil pack: " .. tostring(res):sub(1, 50))
			return
		end
		local found, lines = {}, {"Pack: " .. tostring(res.Name)}
		for _, it in ipairs(res.Items or {}) do
			local k = classify(it.Name or "")
			if k then
				found[k] = found[k] or {}
				table.insert(found[k], it.Id)
			end
			table.insert(lines, (k or "?") .. " | " .. tostring(it.Name) .. " | " .. tostring(it.Id))
		end
		packInfo.Text = table.concat(lines, "\n")
		if next(found) == nil then setStatus("Tidak ada animasi terdeteksi") return end
		if applyPack(found) then
			packFound = found
			setStatus("Pack terpasang")
		else
			setStatus("Script Animate tidak ada di game ini")
		end
	end)
end)

resetPackBtn.MouseButton1Click:Connect(function()
	packFound = nil
	task.spawn(restorePack)
	setStatus("Animasi dikembalikan")
end)

lp.CharacterAdded:Connect(function(char)
	if packFound then
		char:WaitForChild("Animate", 10)
		task.wait(1)
		applyPack(packFound)
	end
end)

------------------------------------------------------------
-- Drag, minimize, close
------------------------------------------------------------
local dragging, dragStart, startPos
title.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		dragging, dragStart, startPos = true, i.Position, main.Position
	end
end)
UIS.InputChanged:Connect(function(i)
	if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
		local d = i.Position - dragStart
		main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end
end)
UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

local minimized = false
minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	body.Visible = not minimized
	main.Size = minimized and UDim2.new(0, 300, 0, 34) or UDim2.new(0, 300, 0, 420)
end)
closeBtn.MouseButton1Click:Connect(function()
	stopEmote()
	moveConn:Disconnect()
	ghostConn:Disconnect()
	gui:Destroy()
end)

showPage("avatar")
