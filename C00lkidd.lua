local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local PathfindingService = game:GetService("PathfindingService")

local player = Players.LocalPlayer
while not player do task.wait(0.1) player = Players.LocalPlayer end

local PlayerGui = player:WaitForChild("PlayerGui", 15)
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
if humanoid.RigType ~= Enum.HumanoidRigType.R6 then
    warn("Your rig is R15. The script will not run.")
    return
end
task.spawn(function()
	local assets = {
		{"Walkspeed1.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/Walkspeed1.mp3"},
		{"Walkspeed2.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/Walkspeed2.mp3"},
		{"Walkmiss.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/Walkmiss.mp3"},
		{"WalkspeedHit.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/WalkspeedHit.mp3"},
		{"kill1.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/kill1.mp3"},
		{"kill2.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/kill2.mp3"},
		{"kill3.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/kill3.mp3"},
		{"kill4.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/kill4.mp3"},
		{"kill5.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/kill5.mp3"},
		{"kill6.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/kill6.mp3"},
		{"kill7.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/kill7.mp3"},
		{"kill8.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/kill8.mp3"},
		{"Corrupt.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/Corrupt.mp3"},
		{"Corrupt2.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/Corrupt2.mp3"},
		{"Delivery.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/Delivery.mp3"},
		{"idle1.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/idle1.mp3"},
		{"idle2.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/idle2.mp3"},
		{"idle3.mp3", "https://github.com/ian49972/smth/raw/refs/heads/main/idle3.mp3"},
		{"Layer1.mp3", "https://raw.githubusercontent.com/FoundYou-Alt/Layer1Damnationc00lkidd/main/all20c00lkidd20terror20radius20themes2020forsaken_9We7itUf.mp3"},
		{"Layer2.mp3", "https://raw.githubusercontent.com/FoundYou-Alt/Layer2Damnationc00lkidd/main/all20c00lkidd20terror20radius20themes2020forsaken_jrJ3mPLi.mp3"},
		{"Layer3.mp3", "https://raw.githubusercontent.com/FoundYou-Alt/Layer3Damnationc00lkidd/main/all20c00lkidd20terror20radius20themes2020forsaken_n9JG01Qv.mp3"},
		{"ceaseless-jollity_3PCjEGO8.mp3", "https://github.com/FoundYou-Alt/ReUpload/raw/main/ceaseless-jollity_3PCjEGO8.mp3"},
		{"ClickSound.mp3", "https://github.com/FoundYou-Alt/ClickSoundUIForsaken/raw/main/almost-every-forsaken-sound-effect-ajteektlbwi-t7pmdlkd_7EuVeOor.mp3"},
		{"NewChase.mp3", "https://github.com/FoundYou-Alt/ChaseNew/raw/main/c00lkid-terror-radius-theme-forsaken-ost_Ml6VNQNi.mp3"},
		{"NewLayer1.mp3", "https://github.com/FoundYou-Alt/Layer1New/raw/main/c00lkid-terror-radius-theme-forsaken-ost_HfBgwGDH.mp3"},
		{"NewLayer2.mp3", "https://github.com/FoundYou-Alt/Layer2New/raw/main/c00lkid-terror-radius-theme-forsaken-ost_gJCBBjPx.mp3"},
		{"NewLayer3.mp3", "https://github.com/FoundYou-Alt/Layer3New/raw/main/c00lkid-terror-radius-theme-forsaken-ost_Sbqy9tfa.mp3"}
	}
	for _, v in ipairs(assets) do
		pcall(function()
			writefile(v[1], game:HttpGet(v[2]))
		end)
	end
end)

task.wait(1.5)

local function playSelectionClickSound()
	local click = Instance.new("Sound")
	click.SoundId = getcustomasset("ClickSound.mp3")
	click.Volume = 2
	click.Parent = Workspace
	click:Play()
	click.Ended:Once(function() click:Destroy() end)
end
local SpecialExecution = {
	OnExecution = function(_, p_u_1, p_u_2)
		local v3 = p_u_1.Rig.NewModelC00lGUIRig
		local v_u_4 = v3.Top.A
		local v_u_5 = v3.Bottom.Button
		local v_u_6 = p_u_2.Name == "007n7"

		if v_u_6 then
			pcall(function()
				local v7 = game.ServerScriptService.Server.Systems.Core.RoundManager
				local v8 = require(v7)
				if v8.CurrentSession and v8.CurrentSession.TimePast then
					local v9 = v8.CurrentSession
					v9.TimePast = v9.TimePast - 2.5
				end
			end)
		end

		local function v_u_13(p10, p11)
			for _, v12 in pairs(p10:GetDescendants()) do
				if v12:IsA("ParticleEmitter") or v12:IsA("Beam") then
					if p11 == "Emit" then
						if not (v_u_6 and v12:GetAttribute("DisabledWhenLoved")) then
							v12:Emit(v12:GetAttribute("EmitCount") or 1)
						end
					else
						v12.Enabled = p11
					end
				end
			end
		end

		task.delay(v_u_6 and 1.866 or 2.166, function()
			local v14 = v_u_4
			for _, v15 in pairs(v14:GetDescendants()) do
				if v15:IsA("ParticleEmitter") or v15:IsA("Beam") then
					v15.Enabled = true
				end
			end
		end)
		task.delay(v_u_6 and 2.5 or 3.085, function()
			for _, v16 in pairs(p_u_2:GetDescendants()) do
				local v18
				if v16:IsA("BasePart") and v16.Transparency < 0.5 then
					v18 = {Color = Color3.new()}
					local v19 = Instance.new("Fire")
					v19.Color = Color3.new(1, 0.575, 0.575)
					v19.SecondaryColor = Color3.new(1, 0, 0)
					v19.Heat = 0
					v19.Size = 0
					v19.Parent = v16
					game.TweenService:Create(v19, TweenInfo.new(v_u_6 and 5 or 0.5), {Heat = 3, Size = 3}):Play()
				else
					v18 = (v16:IsA("Shirt") or v16:IsA("Pants")) and {Color3 = Color3.new(0.3, 0.2, 0.2)} or nil
				end
				if v18 then
					game.TweenService:Create(v16, TweenInfo.new(v_u_6 and 4 or 1.25, v_u_6 and Enum.EasingStyle.Linear or Enum.EasingStyle.Quint), v18):Play()
				end
			end
			v_u_13(v_u_5, "Emit")
			local v20 = p_u_1.Rig.PrimaryPart
			local v21 = p_u_2:FindFirstChild("Torso")
			if v21 and v20 then
				local v22 = p_u_1.Config.FireVFX:Clone()
				v22.Parent = workspace.Map.Ingame
				local v23 = v21.Position.X
				local v24 = v20.Position.Y - (v_u_6 and 0 or 3.275)
				local v25 = v21.Position.Z
				v22.Position = Vector3.new(v23, v24, v25)
				game.Debris:AddItem(v22, 5)
				v_u_13(v22, "Emit")
			end
			local v26 = p_u_2:FindFirstChild("Humanoid")
			if v26 then
				v26.Health = 0.01
			end
		end)
		task.delay(v_u_6 and 6.085 or 3.4, function()
			local v27 = p_u_2.PrimaryPart
			local v28 = p_u_2:FindFirstChild("Humanoid")
			local v29 = require(game.ReplicatedStorage.Modules.Rendering.Ragdolls).AddProfile
			local v30 = p_u_2
			local v31 = {}
			local v32 = v_u_6 and 0 or 12
			v31.Velocity = Vector3.new(0, v32, 0)
			v29(v30, v31)
			if v27 then
				v27.Anchored = false
			end
			if v28 then
				v28.BreakJointsOnDeath = false
				v28.Health = 0
			end
		end)
		task.delay(v_u_6 and 3.433 or 3.5, function()
			local v33 = v_u_4
			for _, v34 in pairs(v33:GetDescendants()) do
				if v34:IsA("ParticleEmitter") or v34:IsA("Beam") then
					v34.Enabled = false
				end
			end
		end)
	end
}
local selectGui = Instance.new("ScreenGui")
selectGui.Name = "SelectAvatarGui"
selectGui.ResetOnSpawn = false
selectGui.Enabled = true
selectGui.Parent = PlayerGui

local background = Instance.new("ImageLabel")
background.Size = UDim2.new(0.4, 0, 0.3, 0)
background.Position = UDim2.new(0.3, 0, 0.35, 0)
background.BackgroundTransparency = 1
background.Image = "rbxassetid://0"
background.Parent = selectGui

local chooseLabel = Instance.new("TextLabel")
chooseLabel.Size = UDim2.new(1, 0, 0.3, 0)
chooseLabel.Position = UDim2.new(0, 0, 0, 0)
chooseLabel.BackgroundTransparency = 1
chooseLabel.Text = "Choose Ya Skin"
chooseLabel.TextColor3 = Color3.new(1, 1, 1)
chooseLabel.TextScaled = true
chooseLabel.FontFace = Font.new("rbxasset://fonts/families/AccanthisADFStd.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
chooseLabel.Parent = background

local chooseStroke = Instance.new("UIStroke")
chooseStroke.Thickness = 0.7
chooseStroke.Parent = chooseLabel

local rigButton = Instance.new("ImageButton")
rigButton.Size = UDim2.new(0.45, 0, 0.6, 0)
rigButton.Position = UDim2.new(0.05, 0, 0.35, 0)
rigButton.BackgroundTransparency = 1
rigButton.Image = "rbxassetid://73924447759790"
rigButton.ScaleType = Enum.ScaleType.Fit
rigButton.ZIndex = 2
rigButton.Parent = background

local normalButton = Instance.new("ImageButton")
normalButton.Size = UDim2.new(0.45, 0, 0.6, 0)
normalButton.Position = UDim2.new(0.5, 0, 0.35, 0)
normalButton.BackgroundTransparency = 1
normalButton.Image = "rbxassetid://122940089678550"
normalButton.ScaleType = Enum.ScaleType.Fit
normalButton.ZIndex = 2
normalButton.Parent = background

local useNewChaseTheme = false
local themeButton = Instance.new("TextButton")
themeButton.Name = "ChaseThemeToggle"
themeButton.Size = UDim2.new(0, 320, 0, 65)
themeButton.Position = UDim2.new(0, 30, 1, -90)
themeButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
themeButton.BackgroundTransparency = 1
themeButton.Text = "Chase Theme: Ceaseless(Old)"
themeButton.TextColor3 = Color3.new(1, 1, 1)
themeButton.TextScaled = false
themeButton.TextSize = 26
themeButton.FontFace = Font.new("rbxasset://fonts/families/AccanthisADFStd.json", Enum.FontWeight.Bold)
themeButton.Parent = selectGui

local themeStroke = Instance.new("UIStroke")
themeStroke.Thickness = 0.7
themeStroke.Color = Color3.fromRGB(0, 0, 0)
themeStroke.Parent = themeButton

themeButton.MouseButton1Click:Connect(function()
	playSelectionClickSound()
	useNewChaseTheme = not useNewChaseTheme
	themeButton.Text = "Chase Theme: " .. (useNewChaseTheme and "Ready Or Not(New)" or "Ceaseless(Old)")
end)

local useRig = nil
local connection1, connection2

local function fadeOutSkinSelection()
	local fadeInfo = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	for _, elem in ipairs({background, chooseLabel, rigButton, normalButton}) do
		if elem then
			if elem:IsA("ImageLabel") or elem:IsA("ImageButton") then
				TweenService:Create(elem, fadeInfo, {ImageTransparency = 1}):Play()
			end
			if elem.BackgroundTransparency < 1 then
				TweenService:Create(elem, fadeInfo, {BackgroundTransparency = 1}):Play()
			end
			if elem:IsA("TextLabel") or elem:IsA("TextButton") then
				TweenService:Create(elem, fadeInfo, {TextTransparency = 1}):Play()
			end
		end
	end
	if chooseStroke then TweenService:Create(chooseStroke, fadeInfo, {Transparency = 1}):Play() end
	if themeStroke then TweenService:Create(themeStroke, fadeInfo, {Transparency = 1}):Play() end
	if themeButton and themeButton.Parent then
		TweenService:Create(themeButton, fadeInfo, {BackgroundTransparency = 1, TextTransparency = 1}):Play()
	end
	task.delay(0.6, function()
		if selectGui and selectGui.Parent then selectGui:Destroy() end
	end)
end

connection1 = rigButton.MouseButton1Click:Connect(function()
	playSelectionClickSound()
	useRig = true
	if themeButton and themeButton.Parent then
		TweenService:Create(themeButton, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
	end
	fadeOutSkinSelection()
	connection1:Disconnect()
	connection2:Disconnect()
end)

connection2 = normalButton.MouseButton1Click:Connect(function()
	playSelectionClickSound()
	useRig = false
	if themeButton and themeButton.Parent then
		TweenService:Create(themeButton, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
	end
	fadeOutSkinSelection()
	connection1:Disconnect()
	connection2:Disconnect()
end)

while useRig == nil do task.wait() end
local isVIP = false

local function preventSitting()
	if humanoid then
		humanoid.Sit = false
		humanoid:GetPropertyChangedSignal("Sit"):Connect(function()
			if humanoid.Sit then humanoid.Sit = false end
		end)
	end
end

local DEFAULT_WALKSPEED = 7.75
local DEFAULT_JUMPPOWER = 0
local DEFAULT_MAXHEALTH = 800

local function fullyResetCharacter(newChar)
	character = newChar
	humanoid = newChar:WaitForChild("Humanoid", 5)
	if not humanoid then return end
	humanoid.WalkSpeed = DEFAULT_WALKSPEED
	humanoid.JumpPower = DEFAULT_JUMPPOWER
	humanoid.JumpHeight = 0
	humanoid.UseJumpPower = true
	humanoid.MaxHealth = DEFAULT_MAXHEALTH
	humanoid.Health = DEFAULT_MAXHEALTH
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
	humanoid:GetPropertyChangedSignal("JumpPower"):Connect(function() humanoid.JumpPower = DEFAULT_JUMPPOWER end)
	humanoid:GetPropertyChangedSignal("JumpHeight"):Connect(function() humanoid.JumpHeight = 0 end)
	UserInputService.JumpRequest:Connect(function() if humanoid then humanoid.Jump = false end end)
	removeDefaultSounds(newChar)
	disableDefaultAnimations(newChar)
	if currentStopper then currentStopper() currentStopper = nil end
	currentAnim = nil
	currentState = "Idle"
	isAbilityActive = false
	isKilling = false
	isSprinting = false
	idlePlaying = false
	disableHeadTrack = false
	rotationLocked = false
	stamina = maxStamina
	preventSitting()
	setupHeadTracking()
	updateMovementState()
	character.Name = "C00lkidd"
end

local rotationLocked = false
local lockedLookVector = Vector3.new(0, 0, 1)
local maxStamina = 110
local stamina = maxStamina
local healthLabels = {}
local activePizzaMinions = {}

local function createHealthLabel(targetChar)
	if healthLabels[targetChar] then return end
	local hum = targetChar:FindFirstChild("Humanoid")
	if not hum then return end
	local isClone = targetChar:FindFirstChild("IsKillClone") ~= nil
	if isClone and not targetChar:FindFirstChild("DuringKillAnimation") then return end
	if not isClone and hum.Health <= 0 then return end
	local head = targetChar:FindFirstChild("Head")
	if not head then return end
	local billboard = Instance.new("BillboardGui")
	billboard.Name = "PlayerHealth"
	billboard.Adornee = head
	billboard.Size = UDim2.new(0, 160, 0, 45)
	billboard.StudsOffset = Vector3.new(0, 4, 0)
	billboard.AlwaysOnTop = false
	billboard.MaxDistance = 50
	billboard.LightInfluence = 0
	billboard.Enabled = false
	billboard.Parent = targetChar
	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(1, 0, 1, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.TextScaled = true
	textLabel.FontFace = Font.new("rbxasset://fonts/families/AccanthisADFStd.json", Enum.FontWeight.Bold)
	textLabel.TextStrokeTransparency = 1
	textLabel.TextColor3 = Color3.new(1, 1, 1)
	textLabel.Parent = billboard
	healthLabels[targetChar] = {Billboard = billboard, Label = textLabel}
end

local function updateHealthLabel(targetChar)
	local data = healthLabels[targetChar]
	if not data then return end
	local hum = targetChar:FindFirstChild("Humanoid")
	if not hum then
		if data.Billboard then data.Billboard:Destroy() end
		healthLabels[targetChar] = nil
		return
	end
	local isClone = targetChar:FindFirstChild("IsKillClone") ~= nil
	local health = math.max(0, hum.Health)
	if health <= 0 and not isClone then
		if data.Billboard then data.Billboard:Destroy() end
		healthLabels[targetChar] = nil
		return
	end
	local percent = (health / hum.MaxHealth) * 100
	if isClone then
		data.Label.Text = "0HP"
		data.Label.TextColor3 = Color3.new(0, 0, 0)
		if data.Billboard then data.Billboard.Enabled = true end
	else
		data.Label.Text = math.floor(health) .. "HP"
		if health <= 0 then
			data.Label.TextColor3 = Color3.new(0, 0, 0)
		elseif percent >= 70 then
			data.Label.TextColor3 = Color3.fromRGB(0, 255, 0)
		elseif percent >= 45 then
			data.Label.TextColor3 = Color3.fromRGB(255, 255, 0)
		else
			data.Label.TextColor3 = Color3.fromRGB(255, 0, 0)
		end
	end
end

local function canSeeTarget(targetChar)
	local root = character:FindFirstChild("HumanoidRootPart")
	local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
	if not root or not targetRoot then return false end
	local dist = (targetRoot.Position - root.Position).Magnitude
	return dist <= 50 and dist >= 0.1
end

local function canHitTarget(attackerRoot, targetRoot)
	if not attackerRoot or not targetRoot then return false end
	local direction = (targetRoot.Position - attackerRoot.Position)
	local distance = direction.Magnitude
	if distance < 0.1 then return true end
	local rayParams = RaycastParams.new()
	rayParams.FilterDescendantsInstances = {character}
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	rayParams.IgnoreWater = true
	local result = workspace:Raycast(attackerRoot.Position, direction.Unit * (distance + 1), rayParams)
	return not result or result.Instance:IsDescendantOf(targetRoot.Parent)
end

local lastDamageHitTime = 0
local lastDamageTarget = nil
local accumulatedDamage = 0

local function showDamageText(targetChar, damage, customHitPosition)
	if not targetChar then return end
	local currentTime = tick()
	local isAccumulated = (targetChar == lastDamageTarget and currentTime - lastDamageHitTime < 2)
	if isAccumulated then
		accumulatedDamage = accumulatedDamage + damage
		damage = accumulatedDamage
	else
		accumulatedDamage = damage
	end
	lastDamageHitTime = currentTime
	lastDamageTarget = targetChar
	local billboard = Instance.new("BillboardGui")
	billboard.Name = "DamageText"
	billboard.Size = UDim2.new(0, 200, 0, 100)
	billboard.AlwaysOnTop = true
	billboard.LightInfluence = 0
	billboard.Parent = targetChar
	local adorneePart = nil
	if customHitPosition then
		adorneePart = Instance.new("Part")
		adorneePart.Name = "HitMarkerAdornee"
		adorneePart.Transparency = 1
		adorneePart.CanCollide = false
		adorneePart.Anchored = true
		adorneePart.Size = Vector3.new(0.1, 0.1, 0.1)
		adorneePart.Position = customHitPosition
		adorneePart.Parent = workspace
		billboard.Adornee = adorneePart
		billboard.StudsOffset = Vector3.new(0, 0, 0)
	else
		local head = targetChar:FindFirstChild("Head")
		if not head then
			if adorneePart and adorneePart.Parent then adorneePart:Destroy() end
			return
		end
		billboard.Adornee = head
		billboard.StudsOffset = Vector3.new(0, 2.5, 0)
	end
	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(1, 0, 1, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.TextScaled = false
	textLabel.TextSize = 42
	textLabel.FontFace = Font.new("rbxasset://fonts/families/AccanthisADFStd.json", Enum.FontWeight.Regular)
	textLabel.Text = (damage == math.floor(damage)) and tostring(math.floor(damage)) or string.format("%.1f", damage)
	textLabel.TextColor3 = Color3.new(1, 1, 1)
	textLabel.TextStrokeTransparency = 0
	textLabel.TextStrokeColor3 = Color3.new(0,0,0)
	textLabel.Parent = billboard
	TweenService:Create(billboard, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {StudsOffset = Vector3.new(0, 6, 0)}):Play()
	task.delay(1, function()
		if billboard and billboard.Parent then billboard:Destroy() end
		if adorneePart and adorneePart.Parent then adorneePart:Destroy() end
	end)
end

local function despawnMinion(npc)
	if not npc or not npc.Parent then return end
	local fadeTime = 1.2
	local tweenInfo = TweenInfo.new(fadeTime, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
	for _, descendant in ipairs(npc:GetDescendants()) do
		if (descendant:IsA("BasePart") or descendant:IsA("MeshPart")) and descendant.Transparency < 1 then
			TweenService:Create(descendant, tweenInfo, {Transparency = 1}):Play()
		elseif descendant:IsA("Highlight") then
			TweenService:Create(descendant, tweenInfo, {FillTransparency = 1, OutlineTransparency = 1}):Play()
		end
	end
	task.delay(fadeTime + 0.3, function()
		if npc and npc.Parent then npc:Destroy() end
	end)
end

local function blackenBody(char)
	for _, part in ipairs(char:GetDescendants()) do
		if (part:IsA("BasePart") or part:IsA("MeshPart")) and part.Transparency < 1 then
			part.Color = Color3.fromRGB(0, 0, 0)
			part.Material = Enum.Material.Granite
		end
	end
end

local function RagdollSurvivor(character)
	if not character or not character:FindFirstChild("Humanoid") then return end
	local humanoid = character.Humanoid
	humanoid.Health = 0
	humanoid:ChangeState(Enum.HumanoidStateType.Physics)
	humanoid.PlatformStand = true
	humanoid.AutoRotate = false
	local animate = character:FindFirstChild("Animate")
	if animate then animate.Disabled = true end
	local motors = {}
	for _, motor in ipairs(character:GetDescendants()) do
		if motor:IsA("Motor6D") and motor.Part1 then
			table.insert(motors, motor)
		end
	end
	for _, motor in ipairs(motors) do
		if motor and motor.Parent then
			local socket = Instance.new("BallSocketConstraint")
			local a0 = Instance.new("Attachment")
			local a1 = Instance.new("Attachment")
			a0.CFrame = motor.C0
			a0.Parent = motor.Part0
			a1.CFrame = motor.C1
			a1.Parent = motor.Part1
			socket.Attachment0 = a0
			socket.Attachment1 = a1
			socket.LimitsEnabled = true
			socket.UpperAngle = 90
			socket.TwistLimitsEnabled = true
			socket.TwistUpperAngle = 45
			socket.TwistLowerAngle = -45
			socket.Parent = motor.Part0
			motor:Destroy()
		end
	end
	local root = character:FindFirstChild("HumanoidRootPart")
	if root then root.AssemblyLinearVelocity = root.AssemblyLinearVelocity + Vector3.new(0, -25, 0) end
	for _, clothing in ipairs(character:GetChildren()) do
		if clothing:IsA("Shirt") or clothing:IsA("Pants") then clothing:Destroy() end
	end
	local rootPart = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
	if rootPart then
		local fire = Instance.new("Fire")
		fire.Color = Color3.fromRGB(255, 100, 0)
		fire.SecondaryColor = Color3.fromRGB(255, 200, 0)
		fire.Heat = 15
		fire.Size = 6
		fire.Parent = rootPart
		task.delay(8, function() if fire and fire.Parent then fire:Destroy() end end)
	end
	task.delay(15, function() if character and character.Parent then despawnMinion(character) end end)
end

local function removeDefaultSounds(char)
	for _, obj in pairs(char:GetDescendants()) do
		if obj:IsA("Sound") then obj:Destroy() end
	end
end

local function disableDefaultAnimations(char)
	if not char or not char:FindFirstChild("Humanoid") then return end
	local animate = char:FindFirstChild("Animate")
	if animate then
		animate.Disabled = true
		animate:Destroy()
	end
	local animator = char:FindFirstChildOfClass("Animator") or char.Humanoid:FindFirstChildOfClass("Animator")
	if animator then animator:Destroy() end
	for _, track in ipairs(char.Humanoid:GetPlayingAnimationTracks()) do
		track:Stop(0)
	end
end

local isAbilityActive = false
local function startAbility()
	if isAbilityActive then return false end
	isAbilityActive = true
	task.delay(20, function() if isAbilityActive then isAbilityActive = false end end)
	return true
end

local endAbility = function() isAbilityActive = false end

local cooldowns = {}
local isWalkspeedActive = false
local isKilling = false
local isSprinting = false
local idlePlaying = false
local disableHeadTrack = false
local currentVoicelineSound = nil
local walkspeedVoicePlaying = false

local function isOnCooldown(name) return cooldowns[name] and tick() < cooldowns[name] end
local function setCooldown(name, duration) cooldowns[name] = tick() + duration end

local cooldownDisplays = {}
local function startCooldownDisplay(name)
	local cdText = cooldownDisplays[name]
	if not cdText then return end
	task.spawn(function()
		cdText.TextTransparency = 0
		local popScale = Instance.new("UIScale")
		popScale.Scale = 0.3
		popScale.Parent = cdText
		TweenService:Create(popScale, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
		while true do
			if not isOnCooldown(name) then
				local fadeTween = TweenService:Create(cdText, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1})
				fadeTween:Play()
				fadeTween.Completed:Connect(function() if popScale and popScale.Parent then popScale:Destroy() end end)
				task.wait(0.25)
				cdText.Text = ""
				break
			end
			cdText.Text = math.ceil(cooldowns[name] - tick()) .. "s"
			task.wait(0.1)
		end
	end)
end

local function getNotification(dollars, expAmount, description)
	local dol = math.round(dollars)
	local mult = isVIP and 1.25 or 1
	local expVal = (expAmount > 0) and math.round(expAmount * mult) or 0
	local expStr = (expVal > 0) and (" & " .. expVal .. " EXP") or ""
	return "+ " .. dol .. "$" .. expStr .. ": " .. description
end

local animateScript = character:FindFirstChild("Animate")
if animateScript then animateScript:Destroy() end

removeDefaultSounds(character)
disableDefaultAnimations(character)

local function applyBurn(targetChar)
	local root = targetChar:FindFirstChild("HumanoidRootPart") or targetChar:FindFirstChild("Torso") or targetChar:FindFirstChild("UpperTorso")
	if not root then return end
	if root:FindFirstChild("BurnFire") then return end
	local fire = Instance.new("Fire")
	fire.Name = "BurnFire"
	fire.Color = Color3.fromRGB(255, 100, 0)
	fire.SecondaryColor = Color3.fromRGB(255, 200, 0)
	fire.Heat = 15
	fire.Size = 6
	fire.Parent = root
	task.delay(5, function() if fire and fire.Parent then fire:Destroy() end end)
end

local function applyDoT(humanoid, dps, duration)
	if not humanoid or not humanoid.Parent then return end
	task.spawn(function()
		local elapsed = 0
		local tickInterval = 0.5
		while elapsed < duration and humanoid and humanoid.Parent and humanoid.Health > 0 do
			local tickDmg = dps * tickInterval
			humanoid:TakeDamage(tickDmg)
			if humanoid.Health <= 0 then
				showEXPNotification(getNotification(8, 24, "Killed a Survivor through damage over time"))
				local char = humanoid.Parent
				blackenBody(char)
				RagdollSurvivor(char)
				break
			end
			task.wait(tickInterval)
			elapsed = elapsed + tickInterval
		end
	end)
end

local function createHitboxTrailClone(originalHitbox)
	if not originalHitbox or not originalHitbox.Parent then return end
	local clone = originalHitbox:Clone()
	clone.Name = "HitboxTrailClone"
	clone.CanCollide = false
	clone.Anchored = true
	clone.CFrame = originalHitbox.CFrame
	clone.Transparency = 1
	clone.Parent = workspace
	for _, child in pairs(clone:GetChildren()) do
		if child:IsA("WeldConstraint") then child:Destroy() end
	end
	local fadeInfo = TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
	local fadeTween = TweenService:Create(clone, fadeInfo, {Transparency = 1})
	fadeTween:Play()
	fadeTween.Completed:Connect(function() if clone and clone.Parent then clone:Destroy() end end)
end

local function playVoiceline(soundNames)
	local soundName
	if type(soundNames) == "table" then
		soundName = soundNames[math.random(1, #soundNames)]
	else
		soundName = soundNames
	end
	local isIdle = soundName == "idle1.mp3" or soundName == "idle2.mp3" or soundName == "idle3.mp3"

	local function actuallyPlay()
		local sound = Instance.new("Sound")
		sound.SoundId = getcustomasset(soundName)
		sound.Volume = 20
		local head = character:FindFirstChild("Head")
		sound.Parent = head or workspace

		if soundName:find("Walkspeed") or soundName:find("Walkmiss") or soundName:find("WalkspeedHit") then
			sound.Name = "WalkspeedVoice"
			walkspeedVoicePlaying = true
			sound.Ended:Connect(function() walkspeedVoicePlaying = false sound:Destroy() end)
		else
			if currentVoicelineSound and currentVoicelineSound.Parent then currentVoicelineSound:Stop() currentVoicelineSound = nil end
			currentVoicelineSound = sound
			sound.Ended:Connect(function()
				if currentVoicelineSound == sound then currentVoicelineSound = nil end
				sound:Destroy()
			end)
		end
		sound:Play()
	end

	if walkspeedVoicePlaying and not isIdle then
		local tempSound = Instance.new("Sound")
		tempSound.SoundId = getcustomasset(soundName)
		tempSound.Volume = 0
		tempSound.Parent = workspace
		task.spawn(function()
			while walkspeedVoicePlaying do task.wait(0.1) end
			tempSound:Destroy()
			actuallyPlay()
		end)
	else
		actuallyPlay()
	end

	if isIdle then idlePlaying = true end
end

local function CloneMe(char)
	char.Archivable = true
	local clone = char:Clone()
	char.Archivable = false
	return clone
end

local function createBot()
	local bot = Players:CreateHumanoidModelFromUserId(2850065870)
	bot.Name = ""
	bot.Parent = workspace
	local head = bot:FindFirstChild("Head")
	if head then
		local face = head:FindFirstChild("face") or head:FindFirstChildOfClass("Decal")
		if face then face.Texture = "rbxassetid://140080863229029" end
	end
	for _, obj in ipairs(bot:GetChildren()) do
		if obj:IsA("Shirt") or obj:IsA("Pants") then obj:Destroy() end
	end
	local shirt = Instance.new("Shirt")
	shirt.Name = "Shirt"
	shirt.ShirtTemplate = "rbxassetid://86355439826749"
	shirt.Parent = bot
	local minionHum = bot:FindFirstChild("Humanoid")
	if minionHum then
		minionHum.DisplayName = ""
		minionHum.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
		minionHum.MaxHealth = 20
		minionHum.Health = 20
	end
	if not bot:FindFirstChild("HumanoidRootPart") then
		local hrp = Instance.new("Part")
		hrp.Name = "HumanoidRootPart"
		hrp.Size = Vector3.new(2, 2, 1)
		hrp.Anchored = false
		hrp.CanCollide = true
		hrp.Transparency = 1
		hrp.Parent = bot
		bot:PivotTo(CFrame.new(0, 5, 0))
	end
	for _, part in ipairs(bot:GetDescendants()) do
		if part:IsA("BasePart") or part:IsA("MeshPart") then
			part.CustomPhysicalProperties = PhysicalProperties.new(300, 0.7, 0.2)
		end
	end
	local root = bot:FindFirstChild("HumanoidRootPart")
	if root then root.CustomPhysicalProperties = PhysicalProperties.new(800, 0.7, 0.2) end
	removeDefaultSounds(bot)
	return bot
end

local npcModelAsset = game:GetObjects("rbxassetid://109884809281708")[1]
local fluidForceSensor = npcModelAsset:FindFirstChild("FluidForceSensor")
local mainModule = fluidForceSensor and fluidForceSensor:FindFirstChild("MainModule")
local rig = mainModule and mainModule:FindFirstChild("c00lkidd")
local model = rig and rig:FindFirstChild("Model")
local npcModel = model or npcModelAsset
npcModel:PivotTo(character:GetPivot())

local limbMap = {
	RightArm = "Right Arm",
	LeftArm = "Left Arm",
	RightLeg = "Right Leg",
	LeftLeg = "Left Leg",
	Torso = "Torso",
	Head = "Head"
}

local function weldPartToLimb(limb, partToWeld, originalParentPart)
	partToWeld.Anchored = false
	partToWeld.CanCollide = false
	partToWeld.Massless = true
	local relativeCFrame = originalParentPart.CFrame:ToObjectSpace(partToWeld.CFrame)
	local limbName = partToWeld.Name
	local offset
	if limbName == "Head" then offset = CFrame.new(0, 0.2, 0)
	elseif limbName == "Torso" then offset = CFrame.new(0, 0, 0)
	elseif limbName == "RightArm" or limbName == "LeftArm" then offset = CFrame.new(0, 0, 0.3)
	else offset = CFrame.new(0, 0, 0.2) end
	partToWeld.Parent = limb
	partToWeld.CFrame = limb.CFrame * relativeCFrame * offset
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = limb
	weld.Part1 = partToWeld
	weld.Parent = partToWeld
end

if useRig then
	for _, limb in pairs(character:GetChildren()) do
		if limb:IsA("BasePart") and limb.Name ~= "HumanoidRootPart" then
			limb.Transparency = 1
		elseif limb:IsA("Accessory") then
			limb:Destroy()
		end
	end
	for _, customPart in pairs(npcModel:GetChildren()) do
		if customPart:IsA("BasePart") or customPart:IsA("MeshPart") then
			local limbName = customPart.Name
			local playerLimbName = limbMap[limbName]
			if playerLimbName then
				local playerLimb = character:FindFirstChild(playerLimbName)
				if playerLimb then
					if playerLimbName == "Head" then
						local faceDecal = playerLimb:FindFirstChild("face")
						if faceDecal then faceDecal:Destroy() end
					end
					weldPartToLimb(playerLimb, customPart, customPart)
				end
			end
		end
	end
end

npcModel:Destroy()

local rightArm = character:WaitForChild("Right Arm")
local leftArm = character:WaitForChild("Left Arm")
local torso = character:WaitForChild("Torso")
local head = character:WaitForChild("Head")

local function createOldCoolFlame(arm)
	local effect = Instance.new("ParticleEmitter")
	effect.Name = "CoolFlame"
	effect.Texture = "rbxassetid://122356223802475"
	effect.Color = ColorSequence.new(Color3.fromRGB(255, 82, 82))
	effect.Brightness = 1
	effect.LightEmission = 0.529
	effect.LightInfluence = 0
	effect.Orientation = Enum.ParticleOrientation.FacingCamera
	effect.Size = NumberSequence.new(0.8, 1.5)
	effect.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0), NumberSequenceKeypoint.new(1,1)})
	effect.ZOffset = 0.4
	effect.Drag = 0
	effect.LockedToPart = true
	effect.TimeScale = 0.3
	effect.Lifetime = NumberRange.new(1.1, 1.1)
	effect.Rate = 40
	effect.Speed = NumberRange.new(1.1, 1.1)
	effect.SpreadAngle = Vector2.new(0, 0)
	effect.EmissionDirection = Enum.NormalId.Top
	effect.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
	effect.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid8x8
	effect.Rotation = NumberRange.new(-180, 360)
	effect.RotSpeed = NumberRange.new(50, 50)

	local shoulderName = arm.Name == "Left Arm" and "LeftShoulderAttachment" or "RightShoulderAttachment"
	local shoulder = arm:FindFirstChild(shoulderName) or Instance.new("Attachment", arm)
	shoulder.Name = shoulderName
	effect.Parent = shoulder
end

local function createCoolFlame2(arm)
	local effect = Instance.new("ParticleEmitter")
	effect.Name = "CoolFlame2"
	effect.Texture = "rbxassetid://122356223802475"
	effect.Color = ColorSequence.new(Color3.fromRGB(255, 82, 82))
	effect.Brightness = 1
	effect.LightEmission = 0
	effect.LightInfluence = 0
	effect.Orientation = Enum.ParticleOrientation.FacingCamera
	effect.Size = NumberSequence.new({NumberSequenceKeypoint.new(0,0), NumberSequenceKeypoint.new(1,1.2514)})
	effect.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0), NumberSequenceKeypoint.new(0.5,0.257), NumberSequenceKeypoint.new(1,1)})
	effect.ZOffset = 0.4
	effect.Drag = 0
	effect.LockedToPart = true
	effect.TimeScale = 0.3
	effect.Lifetime = NumberRange.new(1.1, 1.1)
	effect.Rate = 120
	effect.Speed = NumberRange.new(1.1, 1.1)
	effect.SpreadAngle = Vector2.new(0, 0)
	effect.EmissionDirection = Enum.NormalId.Top
	effect.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
	effect.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid8x8
	effect.Rotation = NumberRange.new(-180, 360)
	effect.RotSpeed = NumberRange.new(50, 50)
	effect.FlipbookFramerate = NumberRange.new(14, 23)
	effect.FlipbookStartRandom = true

	effect.Parent = arm
end

if rightArm then
	createOldCoolFlame(rightArm)
	createCoolFlame2(rightArm)
end
if leftArm then
	createOldCoolFlame(leftArm)
	createCoolFlame2(leftArm)
end

if torso then
	local bloom = Instance.new("ParticleEmitter")
	bloom.Name = "bloom"
	bloom.Texture = "rbxassetid://251657030"
	bloom.Color = ColorSequence.new(Color3.fromRGB(255, 80, 80))
	bloom.Brightness = 30
	bloom.LightEmission = 1
	bloom.Size = NumberSequence.new(0.4, 0.4)
	bloom.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0), NumberSequenceKeypoint.new(1,1)})
	bloom.Lifetime = NumberRange.new(0.9, 1.3)
	bloom.Rate = 90
	bloom.Speed = NumberRange.new(0, 0)
	bloom.Parent = torso

	local embers = Instance.new("ParticleEmitter")
	embers.Name = "embers"
	embers.Texture = "rbxassetid://251657030"
	embers.Color = ColorSequence.new(Color3.fromRGB(255, 100, 0))
	embers.Brightness = 20
	embers.LightEmission = 0.8
	embers.Size = NumberSequence.new(0.15, 0.3)
	embers.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0), NumberSequenceKeypoint.new(1,1)})
	embers.Lifetime = NumberRange.new(0.6, 1.1)
	embers.Rate = 35
	embers.Speed = NumberRange.new(1, 3)
	embers.SpreadAngle = Vector2.new(30, 30)
	embers.EmissionDirection = Enum.NormalId.Back
	embers.Parent = torso

	local embers2 = Instance.new("ParticleEmitter")
	embers2.Name = "embers2"
	embers2.Texture = "rbxassetid://251657030"
	embers2.Color = ColorSequence.new(Color3.fromRGB(255, 80, 80))
	embers2.Brightness = 30
	embers2.LightEmission = 0.9
	embers2.Size = NumberSequence.new(1.2, 0.8)
	embers2.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0), NumberSequenceKeypoint.new(1,1)})
	embers2.Lifetime = NumberRange.new(1.2, 2.2)
	embers2.Rate = 65
	embers2.Speed = NumberRange.new(2.5, 4.5)
	embers2.SpreadAngle = Vector2.new(25, 45)
	embers2.EmissionDirection = Enum.NormalId.Back
	embers2.Parent = torso

	local fin = Instance.new("ParticleEmitter")
	fin.Name = "fin"
	fin.Texture = "rbxassetid://122356223802475"
	fin.Color = ColorSequence.new(Color3.fromRGB(255, 82, 82))
	fin.Brightness = 1
	fin.LightEmission = 0.5
	fin.Size = NumberSequence.new(0.8, 1.5)
	fin.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0), NumberSequenceKeypoint.new(1,1)})
	fin.Lifetime = NumberRange.new(1.1, 1.1)
	fin.Rate = 50
	fin.Speed = NumberRange.new(1.1, 1.1)
	fin.Parent = torso
end

if head then
	local eyes = head:FindFirstChild("Eyes")
	if eyes then
		local bloom = Instance.new("ParticleEmitter")
		bloom.Name = "bloom"
		bloom.Texture = "rbxassetid://251657030"
		bloom.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
		bloom.Brightness = 8
		bloom.LightEmission = 1
		bloom.LightInfluence = 0
		bloom.Orientation = Enum.ParticleOrientation.FacingCamera
		bloom.Size = NumberSequence.new(0.12, 0.12)
		bloom.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0.3), NumberSequenceKeypoint.new(1,1)})
		bloom.ZOffset = 0.6
		bloom.LockedToPart = true
		bloom.Lifetime = NumberRange.new(0.9, 0.9)
		bloom.Rate = 90
		bloom.Speed = NumberRange.new(0, 0)
		bloom.Parent = eyes
	end
end

if rightArm then createCoolEffect(rightArm) end
if leftArm then createCoolEffect(leftArm) end

local animModel = game:GetObjects("rbxassetid://102046170699445")[1]
animModel.Parent = workspace
animModel:PivotTo(character:GetPivot())
local animRig = animModel:FindFirstChild("RigCOOLKID")
local animsaves = animRig and animRig:FindFirstChild("AnimSaves")
local executeAnims = rig and rig:FindFirstChild("AnimSaves")
local safe = Instance.new("Folder")
safe.Name = "SafeKeyframes"
safe.Parent = player:WaitForChild("PlayerGui")

local function cloneAnim(name, source)
	local anim = source:FindFirstChild(name)
	if anim then
		local clone = anim:Clone()
		clone.Parent = safe
		return clone
	else
		return nil
	end
end

local idleKF = cloneAnim("idle", animsaves)
local walkKF = cloneAnim("walk", animsaves)
local attackKF = cloneAnim("attack", animsaves)
local killKF = cloneAnim("Execute_KillerRig", executeAnims)
local killvictimKF = cloneAnim("Execute_PlayerRig", executeAnims)
local wostartKF = cloneAnim("wostart", animsaves)
local woloopKF = cloneAnim("woloop", animsaves)
local woconnectedKF = cloneAnim("woconnected", animsaves)
local corruptnatureKF = cloneAnim("corruptnature", animsaves)
local deliverysummonedCOOLKF = cloneAnim("deliverysummonedCOOL", animsaves)
local deliverysummonedKF = cloneAnim("deliverysummoned", animsaves)
local deliverywalkKF = cloneAnim("deliverywalk", animsaves)
local deliveryhitKF = cloneAnim("deliveryhit", animsaves)
local runKF = cloneAnim("run", animsaves)
local bluududKillKF = cloneAnim("kill", animsaves)
local bluududKillVictimKF = cloneAnim("killvictim", animsaves)

animModel:Destroy()

local tStyle = {
	[Enum.PoseEasingStyle.Linear] = Enum.EasingStyle.Linear,
	[Enum.PoseEasingStyle.Bounce] = Enum.EasingStyle.Bounce,
	[Enum.PoseEasingStyle.Cubic] = Enum.EasingStyle.Cubic,
	[Enum.PoseEasingStyle.Elastic] = Enum.EasingStyle.Elastic,
	[Enum.PoseEasingStyle.Constant] = Enum.EasingStyle.Linear,
}

local tDirection = {
	[Enum.PoseEasingDirection.In] = Enum.EasingDirection.In,
	[Enum.PoseEasingDirection.Out] = Enum.EasingDirection.Out,
	[Enum.PoseEasingDirection.InOut] = Enum.EasingDirection.InOut,
}

local function BuildTweens(Model, KeyFrameSequence, forceLinear, forceEasingStyle, speedMultiplier)
	forceLinear = forceLinear or false
	forceEasingStyle = forceEasingStyle or nil
	speedMultiplier = speedMultiplier or 1

	local frames = {}
	local keyframes = KeyFrameSequence:GetKeyframes()
	if not keyframes then return {}, {}, {} end
	for i, kf in ipairs(keyframes) do
		if kf and kf:IsA("Keyframe") and type(kf.Time) == "number" then
			table.insert(frames, {Time = kf.Time, Keyframe = kf})
		end
	end
	if #frames == 0 then return {}, {}, {} end
	table.sort(frames, function(a, b) return a.Time < b.Time end)
	local tweens, motors, values, keyPoses = {}, {}, {}, {}
	local function GetMotorFromPose(pose)
		for _, v in pairs(Model:GetDescendants()) do
			if v:IsA("Motor6D") and v.Part1 and v.Part0 and v.Part1.Name == pose.Name and v.Part0.Name == pose.Parent.Name then
				return v
			end
		end
	end
	for i, frame in ipairs(frames) do
		keyPoses[i] = {Time = frame.Time, Poses = {}}
		for _, pose in ipairs(frame.Keyframe:GetDescendants()) do
			if pose:IsA("Pose") and pose.Weight > 0 then
				local motor = GetMotorFromPose(pose)
				if motor then
					if not motors[pose.Name] then
						motors[pose.Name] = motor
						local cv = Instance.new("CFrameValue")
						cv.Value = motor.Transform
						cv.Parent = motor
						values[pose.Name] = cv
					end
					keyPoses[i].Poses[pose.Name] = {Motor = motor, Pose = pose}
				end
			end
		end
	end
	if #keyPoses > 1 then
		for i = 1, #keyPoses - 1 do
			local k1, k2 = keyPoses[i], keyPoses[i + 1]
			local dur = k2.Time - k1.Time
			if dur > 0 then
				local scaledDur = dur / speedMultiplier
				tweens[i] = {Time = scaledDur, Tweens = {}}
				for poseName, d in pairs(k2.Poses) do
					if k1.Poses[poseName] then
						local easingStyle
						if forceEasingStyle then
							easingStyle = forceEasingStyle
						elseif forceLinear then
							easingStyle = Enum.EasingStyle.Linear
						else
							easingStyle = tStyle[k1.Poses[poseName].Pose.EasingStyle]
						end
						local info = TweenInfo.new(scaledDur, easingStyle, tDirection[k1.Poses[poseName].Pose.EasingDirection])
						tweens[i].Tweens[poseName] = TweenService:Create(values[poseName], info, {Value = d.Pose.CFrame})
					end
				end
			end
		end
	end
	return tweens, motors, values
end

local function PlayKeyframeSequence(Model, KeyFrameSequence, looped, onFinished, preTweens, preMotors, preValues)
	local tweens, motors, values
	if preTweens then
		tweens, motors, values = preTweens, preMotors, preValues
	else
		tweens, motors, values = BuildTweens(Model, KeyFrameSequence)
	end
	if #tweens == 0 then
		if onFinished then onFinished() end
		return function() end
	end
	local stopped = false
	local hb = RunService.Heartbeat:Connect(function()
		if stopped or not Model.Parent then
			hb:Disconnect()
			for _, v in pairs(values) do if v then v:Destroy() end end
			return
		end
		for n, motor in pairs(motors) do
			if motor and motor.Parent then
				motor.Transform = values[n].Value
			end
		end
	end)
	local function loop()
		for _, segment in ipairs(tweens) do
			for _, tw in pairs(segment.Tweens) do
				if tw then tw:Play() end
			end
			task.wait(segment.Time)
			if stopped or not Model.Parent then break end
		end
		if not looped and not stopped then
			stopped = true
			if onFinished then onFinished() end
			if hb then
				hb:Disconnect()
				for _, v in pairs(values) do if v and v.Parent then v:Destroy() end end
			end
		elseif looped and not stopped then
			task.spawn(loop)
		end
	end
	task.spawn(loop)
	return function()
		stopped = true
		for _, segment in ipairs(tweens) do
			for _, tw in pairs(segment.Tweens) do
				if tw then tw:Cancel() end
			end
		end
		if hb then hb:Disconnect() end
	end
end

local idleTweens, idleMotors, idleValues = BuildTweens(character, idleKF)

local currentStopper
local currentAnim
local currentState = "Idle"
local animator = humanoid:FindFirstChildOfClass("Animator")
if animator then animator.Parent = nil end

local function playAnim(model, anim, looped, onFinished)
	if not anim then return end
	if currentAnim == anim then return end
	if currentStopper then currentStopper() currentStopper = nil end
	currentAnim = anim

	local tweens, motors, values
	if anim == idleKF then
		tweens, motors, values = idleTweens, idleMotors, idleValues
	elseif anim == walkKF then
		local speedMultiplier = math.max(0.1, humanoid.WalkSpeed / DEFAULT_WALKSPEED)
		tweens, motors, values = BuildTweens(model, anim, false, nil, speedMultiplier)
	elseif anim == runKF then
		local speedMultiplier = math.max(0.1, humanoid.WalkSpeed / 28)
		tweens, motors, values = BuildTweens(model, anim, true, Enum.EasingStyle.Linear, speedMultiplier)
	else
		tweens, motors, values = BuildTweens(model, anim)
	end

	currentStopper = PlayKeyframeSequence(model, anim, looped, function()
		if onFinished then onFinished() end
		currentAnim = nil
		updateMovementState()
	end, tweens, motors, values)
end

local function updateMovementState()
	if currentState == "Action" then return end
	local intendedWalkSpeed = isSprinting and 28 or DEFAULT_WALKSPEED
	humanoid.WalkSpeed = intendedWalkSpeed
	local speed = humanoid.MoveDirection.Magnitude * humanoid.WalkSpeed
	local moving = speed > 0.1

	if isSprinting and moving then
		if currentState ~= "Sprint" then
			currentState = "Sprint"
			playAnim(character, runKF, true)
		end
	elseif moving and currentState ~= "Walk" then
		currentState = "Walk"
		playAnim(character, walkKF, true)
	elseif not moving and currentState ~= "Idle" then
		currentState = "Idle"
		playAnim(character, idleKF, true)
	end
end

local staminaScreen = Instance.new("ScreenGui")
staminaScreen.Name = "StaminaDisplay"
staminaScreen.ResetOnSpawn = false
staminaScreen.Parent = PlayerGui

local staminaContainer = Instance.new("Frame")
staminaContainer.Name = "StaminaCenter"
staminaContainer.Size = UDim2.new(0, 300, 0, 60)
staminaContainer.Position = UDim2.new(0.5, -150, 0.5, -30)
staminaContainer.BackgroundTransparency = 1
staminaContainer.BorderSizePixel = 0
staminaContainer.Parent = staminaScreen

local staminaLabel = Instance.new("TextLabel")
staminaLabel.Size = UDim2.new(1, 0, 1, 0)
staminaLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
staminaLabel.AnchorPoint = Vector2.new(0.5, 0.5)
staminaLabel.BackgroundTransparency = 1
staminaLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
staminaLabel.FontFace = Font.new("rbxasset://fonts/families/AccanthisADFStd.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
staminaLabel.TextScaled = false
staminaLabel.TextSize = 20
staminaLabel.TextWrapped = true
staminaLabel.Text = "110"
staminaLabel.TextTransparency = 0
staminaLabel.TextXAlignment = Enum.TextXAlignment.Center
staminaLabel.TextYAlignment = Enum.TextYAlignment.Center
staminaLabel.Parent = staminaContainer

local staminaStroke = Instance.new("UIStroke")
staminaStroke.Thickness = 0.7
staminaStroke.Parent = staminaLabel

local function updateStaminaColor()
	local stam = stamina
	local color
	if stam >= 110 then color = Color3.fromRGB(0, 255, 0)
	elseif stam <= 0 then color = Color3.fromRGB(255, 0, 0)
	elseif stam > 60 then local t = (110 - stam) / 50 color = Color3.fromRGB(t * 255, 255, 0)
	elseif stam > 20 then local t = (60 - stam) / 40 color = Color3.fromRGB(255, 255 * (1 - t), 0)
	else color = Color3.fromRGB(255, 0, 0) end
	staminaLabel.TextColor3 = color
end

local notificationsGui = Instance.new("ScreenGui")
notificationsGui.Name = "EXPNotificationsGui"
notificationsGui.ResetOnSpawn = false
notificationsGui.Parent = PlayerGui

local notificationContainer = Instance.new("Frame")
notificationContainer.Name = "NotificationContainer"
notificationContainer.Size = UDim2.new(0.4, 0, 0.2, 0)
notificationContainer.Position = UDim2.new(0.3, 0, 0.05, 0)
notificationContainer.BackgroundTransparency = 1
notificationContainer.Parent = notificationsGui

local listLayout = Instance.new("UIListLayout")
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Padding = UDim.new(0, 6)
listLayout.VerticalAlignment = Enum.VerticalAlignment.Top
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
listLayout.Parent = notificationContainer

local function showEXPNotification(message)
	local notif = Instance.new("TextLabel")
	notif.Size = UDim2.new(1, 0, 0, 38)
	notif.BackgroundTransparency = 1
	notif.TextColor3 = Color3.new(1, 1, 1)
	notif.TextStrokeTransparency = 0
	notif.TextStrokeColor3 = Color3.new(0, 0, 0)
	notif.FontFace = Font.new("rbxasset://fonts/families/AccanthisADFStd.json", Enum.FontWeight.Regular)
	notif.TextSize = 18
	notif.TextWrapped = true
	notif.Text = message
	notif.TextXAlignment = Enum.TextXAlignment.Center
	notif.TextYAlignment = Enum.TextYAlignment.Center
	notif.Parent = notificationContainer
	notif.TextTransparency = 1
	local tweenIn = TweenService:Create(notif, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0})
	tweenIn:Play()
	task.delay(2.5, function()
		if notif and notif.Parent then
			local tweenOut = TweenService:Create(notif, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1})
			tweenOut:Play()
			tweenOut.Completed:Connect(function() if notif and notif.Parent then notif:Destroy() end end)
		end
	end)
end

local fpsGui = Instance.new("ScreenGui")
fpsGui.Name = "FPSPingGui"
fpsGui.ResetOnSpawn = false
fpsGui.Parent = PlayerGui

local fpsLabel = Instance.new("TextLabel")
fpsLabel.Name = "FPSPingLabel"
fpsLabel.Size = UDim2.new(0, 220, 0, 70)
fpsLabel.Position = UDim2.new(1, -230, 0, 10)
fpsLabel.BackgroundTransparency = 1
fpsLabel.TextColor3 = Color3.new(1, 1, 1)
fpsLabel.TextScaled = true
fpsLabel.FontFace = Font.new("rbxasset://fonts/families/AccanthisADFStd.json", Enum.FontWeight.Regular)
fpsLabel.Text = "FPS: 60\nPing: 0ms"
fpsLabel.TextXAlignment = Enum.TextXAlignment.Right
fpsLabel.TextYAlignment = Enum.TextYAlignment.Top
fpsLabel.Parent = fpsGui

local fpsStroke = Instance.new("UIStroke")
fpsStroke.Thickness = 0.7
fpsStroke.Parent = fpsLabel

local function CorruptNature()
	if not startAbility() then return end
	setCooldown("Corrupt Nature", 7)
	startCooldownDisplay("Corrupt Nature")
	rotationLocked = true
	lockedLookVector = character.HumanoidRootPart.CFrame.LookVector
	playVoiceline({"Corrupt.mp3", "Corrupt2.mp3"})
	local previousWalkSpeed = humanoid.WalkSpeed
	humanoid.WalkSpeed = 0
	playAnim(character, corruptnatureKF, false, function()
		currentState = "Idle"
		updateMovementState()
		humanoid.WalkSpeed = previousWalkSpeed
		rotationLocked = false
		endAbility()
	end)
	local cam = workspace.CurrentCamera
	local origin = cam.CFrame.Position
	local lookDir = cam.CFrame.LookVector
	local rayParams = RaycastParams.new()
	rayParams.FilterDescendantsInstances = {character}
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	local rayResult = workspace:Raycast(origin, lookDir * 500, rayParams)
	local targetPosition = rayResult and rayResult.Position or (origin + lookDir * 500)
	local part = Instance.new("Part")
	part.Name = "FlingingBrick"
	part.Size = Vector3.new(2, 1, 2)
	part.Material = Enum.Material.SmoothPlastic
	part.BrickColor = BrickColor.new("Dark grey")
	part.Anchored = false
	part.CanCollide = false
	part.Position = character.HumanoidRootPart.Position + lookDir * 4
	part.Parent = workspace
	local corruptHitboxVisual = Instance.new("Part")
	corruptHitboxVisual.Size = Vector3.new(4.5, 2.5, 2.5)
	corruptHitboxVisual.Transparency = 1
	corruptHitboxVisual.Color = Color3.fromRGB(255, 0, 0)
	corruptHitboxVisual.Material = Enum.Material.SmoothPlastic
	corruptHitboxVisual.CanCollide = false
	corruptHitboxVisual.Anchored = false
	corruptHitboxVisual.Parent = workspace
	local visualWeld = Instance.new("WeldConstraint")
	visualWeld.Part0 = part
	visualWeld.Part1 = corruptHitboxVisual
	visualWeld.Parent = part
	local bodyVelocity = Instance.new("BodyVelocity")
	bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
	bodyVelocity.Velocity = (targetPosition - part.Position).Unit * 160
	bodyVelocity.Parent = part
	task.delay(8, function()
		if part and part.Parent then part:Destroy() end
		if corruptHitboxVisual and corruptHitboxVisual.Parent then corruptHitboxVisual:Destroy() end
	end)
	local hitTargets = {}
	local conn
	conn = part.Touched:Connect(function(hit)
		local targetChar = hit:FindFirstAncestorOfClass("Model")
		if targetChar and targetChar ~= character and targetChar.Name ~= "" then
			if hitTargets[targetChar] then return end
			local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
			if not canHitTarget(character:FindFirstChild("HumanoidRootPart"), targetRoot) then return end
			hitTargets[targetChar] = true
			local targetHum = targetChar:FindFirstChild("Humanoid")
			if targetHum and targetHum.Health > 0 then
				local dmg = 15
				local isLastHit = (targetHum.Health - dmg <= 0)
				targetHum:TakeDamage(dmg)
				if isLastHit or targetHum.Health <= 0 then
					showEXPNotification(getNotification(8, 24, "Killed a Survivor with Corrupt Nature"))
					applyBurn(targetChar)
					RagdollSurvivor(targetChar)
				else
					showEXPNotification(getNotification(8, 24, "Landed Corrupt Nature Hit"))
				end
				showDamageText(targetChar, dmg, part.Position)
				local highlight = Instance.new("Highlight")
				highlight.FillColor = Color3.fromRGB(255, 165, 0)
				highlight.OutlineColor = Color3.fromRGB(255, 215, 0)
				highlight.FillTransparency = 0.35
				highlight.OutlineTransparency = 0
				highlight.Parent = targetChar
				task.delay(2.5, function()
					if highlight and highlight.Parent then
						local fadeInfo = TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
						local fadeTween = TweenService:Create(highlight, fadeInfo, {FillTransparency = 1, OutlineTransparency = 1})
						fadeTween:Play()
						fadeTween.Completed:Connect(function() if highlight and highlight.Parent then highlight:Destroy() end end)
					end
				end)
			end
		end
	end)
end

local function WalkspeedOverride()
	if not startAbility() then return end
	setCooldown("Walkspeed Override", 10)
	startCooldownDisplay("Walkspeed Override")
	currentState = "Action"
	rotationLocked = true
	lockedLookVector = character.HumanoidRootPart.CFrame.LookVector
	disableHeadTrack = true
	playVoiceline({"Walkspeed1.mp3", "Walkspeed2.mp3"})
	playAnim(character, wostartKF, false, function() playAnim(character, woloopKF, true) end)
	humanoid.WalkSpeed = 0
	task.wait(0.55)
	isWalkspeedActive = true
	local direction = character.HumanoidRootPart.CFrame.LookVector
	local speed = 90
	local duration = 1.34
	local bv = Instance.new("BodyVelocity")
	bv.MaxForce = Vector3.new(math.huge, 0, math.huge)
	bv.Velocity = direction * speed
	bv.Parent = character.HumanoidRootPart
	local hitbox = Instance.new("Part")
	hitbox.Size = Vector3.new(11, 5, 6)
	hitbox.Transparency = 1
	hitbox.Color = Color3.fromRGB(255, 0, 0)
	hitbox.Material = Enum.Material.SmoothPlastic
	hitbox.CanCollide = false
	hitbox.CanQuery = false
	hitbox.CFrame = character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -1.5)
	hitbox.Parent = workspace
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = character.HumanoidRootPart
	weld.Part1 = hitbox
	weld.Parent = hitbox
	local trailSpawnerConnection
	local lastTrailTime = tick()
	trailSpawnerConnection = RunService.Heartbeat:Connect(function()
		if not (hitbox and hitbox.Parent and isWalkspeedActive) then
			if trailSpawnerConnection then trailSpawnerConnection:Disconnect() end
			return
		end
		if tick() - lastTrailTime >= 0.005 then
			createHitboxTrailClone(hitbox)
			lastTrailTime = tick()
		end
	end)
	local hitRegistered = false

	local function onTouch(hit)
		if not isWalkspeedActive then return end
		if not hit:IsDescendantOf(character) then
			local targetChar = hit:FindFirstAncestorOfClass("Model")
			if targetChar and targetChar ~= character and targetChar.Name ~= "" then
				local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
				if not canHitTarget(character:FindFirstChild("HumanoidRootPart"), targetRoot) then return end
				local targetHum = targetChar:FindFirstChild("Humanoid")
				if targetHum and targetHum.Health > 0 then
					hitRegistered = true
					local hitSound = Instance.new("Sound")
					hitSound.SoundId = getcustomasset("WalkspeedHit.mp3")
					hitSound.Volume = 20
					hitSound.Parent = character:FindFirstChild("Head") or Workspace
					hitSound:Play()
					hitSound.Ended:Once(function() hitSound:Destroy() end)

					local dmg = 32
					targetHum:TakeDamage(dmg)
					applyBurn(targetChar)
					local notificationMsg = (targetHum.Health <= 0) and getNotification(12, 36, "Killed a Survivor using Walkspeed Override")
						or getNotification(8, 24, "Landed Walkspeed Override Hit")
					showEXPNotification(notificationMsg)
					applyDoT(targetHum, 1.875, 8)
					local root = targetChar:FindFirstChild("HumanoidRootPart")
					if root then
						local kbDir = (root.Position - character.HumanoidRootPart.Position).Unit
						local kbForce = Instance.new("BodyVelocity")
						kbForce.MaxForce = Vector3.new(math.huge, 0, math.huge)
						kbForce.Velocity = kbDir * 20
						kbForce.Parent = root
						task.delay(0.5, function() if kbForce and kbForce.Parent then kbForce:Destroy() end end)
					end
					showDamageText(targetChar, dmg, hitbox.CFrame.Position)
					hitbox:Destroy()
					if bv then bv:Destroy() end
					if trailSpawnerConnection then trailSpawnerConnection:Disconnect() end
					isWalkspeedActive = false
					disableHeadTrack = false
					playAnim(character, woconnectedKF, false, function()
						currentState = "Idle"
						updateMovementState()
						rotationLocked = false
						endAbility()
					end)
					if targetHum.Health <= 0 then RagdollSurvivor(targetChar) end
				end
			end
		end
	end

	local touchConn = hitbox.Touched:Connect(onTouch)

	task.delay(0.05, function()
		if hitbox and hitbox.Parent then
			local params = OverlapParams.new()
			params.FilterDescendantsInstances = {character}
			params.FilterType = Enum.RaycastFilterType.Exclude
			local parts = workspace:GetPartBoundsInBox(hitbox.CFrame, hitbox.Size, params)
			for _, part in ipairs(parts) do onTouch(part) end
		end
	end)

	task.delay(duration, function()
		if isWalkspeedActive then
			if not hitRegistered then
				local missSound = Instance.new("Sound")
				missSound.SoundId = getcustomasset("Walkmiss.mp3")
				missSound.Volume = 20
				missSound.Parent = character:FindFirstChild("Head") or Workspace
				missSound:Play()
				missSound.Ended:Once(function() missSound:Destroy() end)
			end
			if bv and bv.Parent then bv:Destroy() end
			if hitbox and hitbox.Parent then hitbox:Destroy() end
			if touchConn then touchConn:Disconnect() end
			if trailSpawnerConnection then trailSpawnerConnection:Disconnect() end
			isWalkspeedActive = false
			disableHeadTrack = false
			currentState = "Idle"
			updateMovementState()
			rotationLocked = false
			endAbility()
		end
	end)
end

local function Punch()
	if not startAbility() then return end
	setCooldown("Punch", 2)
	startCooldownDisplay("Punch")
	playAnim(character, attackKF, false, function()
		updateMovementState()
		endAbility()
	end)

	local hitbox = Instance.new("Part")
	hitbox.Size = Vector3.new(4, 5, 6)
	hitbox.Transparency = 1
	hitbox.Color = Color3.fromRGB(255, 0, 0)
	hitbox.Material = Enum.Material.SmoothPlastic
	hitbox.CanCollide = false
	hitbox.CanQuery = false
	hitbox.Massless = true
	hitbox.CFrame = character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -4.5)
	hitbox.Parent = workspace

	local weld = Instance.new("WeldConstraint")
	weld.Part0 = character.HumanoidRootPart
	weld.Part1 = hitbox
	weld.Parent = hitbox

	task.spawn(function()
		while hitbox and hitbox.Parent do
			createHitboxTrailClone(hitbox)
			task.wait(0.005)
		end
	end)

	task.delay(0.4, function() if hitbox and hitbox.Parent then hitbox:Destroy() end end)

	local hitTargets = {}

	local function onTouch(hit)
		if isKilling then return end
		if not hit:IsDescendantOf(character) then
			local targetChar = hit:FindFirstAncestorOfClass("Model")
			if targetChar and targetChar ~= character and targetChar.Name ~= "" then
				local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
				if not canHitTarget(character:FindFirstChild("HumanoidRootPart"), targetRoot) then return end
				local targetHum = targetChar:FindFirstChild("Humanoid")
				if targetHum and targetHum.Health > 0 then
					if hitTargets[targetChar] then return end
					hitTargets[targetChar] = true

					local realDamage = 27
					local displayDamage = 26.5
					local hitPosition = hitbox.CFrame.Position
					local isLastHit = (targetHum.Health - realDamage <= 0)

					if isLastHit then
						showEXPNotification(getNotification(15, 45, "Killed a Survivor"))
						targetHum:TakeDamage(realDamage)
						isKilling = true
						currentState = "Action"
						humanoid.WalkSpeed = 0
						playVoiceline({"kill1.mp3", "kill2.mp3", "kill3.mp3", "kill4.mp3", "kill5.mp3", "kill6.mp3", "kill7.mp3", "kill8.mp3"})

						local useBluududKill = math.random() < 0.75
						if not useBluududKill and targetChar.Name == "007n7" then
							SpecialExecution.OnExecution(nil, character, targetChar)
						else
							local selectedKillKF = useBluududKill and bluududKillKF or killKF
							local selectedKillVictimKF = useBluududKill and bluududKillVictimKF or killvictimKF
							local charClone = CloneMe(targetChar)
							charClone.Parent = workspace
							local cloneTag = Instance.new("BoolValue")
							cloneTag.Name = "IsKillClone"
							cloneTag.Value = true
							cloneTag.Parent = charClone
							local duringKillTag = Instance.new("BoolValue")
							duringKillTag.Name = "DuringKillAnimation"
							duringKillTag.Value = true
							duringKillTag.Parent = charClone
							local cloneHRP = charClone:WaitForChild("HumanoidRootPart")
							cloneHRP.CFrame = character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -0)
							for _, part in ipairs(targetChar:GetDescendants()) do
								if part:IsA("BasePart") then part.Transparency = 1
								elseif part:IsA("Accessory") or part:IsA("Decal") then part:Destroy() end
							end
							if healthLabels[targetChar] then
								local data = healthLabels[targetChar]
								if data.Billboard then data.Billboard:Destroy() end
								healthLabels[targetChar] = nil
							end
							createHealthLabel(charClone)
							local cloneWeld = Instance.new("WeldConstraint")
							cloneWeld.Part0 = character.HumanoidRootPart
							cloneWeld.Part1 = cloneHRP
							cloneWeld.Parent = cloneHRP
							playAnim(character, selectedKillKF, false, function()
								humanoid.WalkSpeed = 7.75
								isKilling = false
								currentState = "Idle"
								updateMovementState()
								endAbility()
							end)
							PlayKeyframeSequence(charClone, selectedKillVictimKF, false, function()
								if charClone and charClone.Parent then
									if cloneWeld and cloneWeld.Parent then cloneWeld:Destroy() end
									local realTargetHum = targetChar and targetChar:FindFirstChild("Humanoid")
									if realTargetHum then realTargetHum.Health = 0 end
									if targetChar and targetChar.Parent then targetChar:Destroy() end
									local duringTag = charClone:FindFirstChild("DuringKillAnimation")
									if duringTag then duringTag:Destroy() end
									if not useBluududKill then blackenBody(charClone) end
									RagdollSurvivor(charClone)
								end
							end)
						end

						if hitbox and hitbox.Parent then hitbox:Destroy() end
					else
						targetHum:TakeDamage(realDamage)
						showDamageText(targetChar, displayDamage, hitPosition)
					end
				end
			end
		end
	end

	local connection = hitbox.Touched:Connect(onTouch)

	task.delay(0.05, function()
		if hitbox and hitbox.Parent then
			local params = OverlapParams.new()
			params.FilterDescendantsInstances = {character}
			params.FilterType = Enum.RaycastFilterType.Exclude
			local parts = workspace:GetPartBoundsInBox(hitbox.CFrame, hitbox.Size, params)
			for _, part in ipairs(parts) do onTouch(part) end
		end
	end)
end

local function getNearestTargetForMinion(minionRoot)
	local nearest, dist = nil, math.huge
	for _, p in pairs(Players:GetPlayers()) do
		if p.Character and p ~= player then
			local char = p.Character
			local root = char:FindFirstChild("HumanoidRootPart")
			local hum = char:FindFirstChild("Humanoid")
			if root and hum and hum.Health > 0 then
				local d = (root.Position - minionRoot.Position).Magnitude
				if d < dist then dist = d nearest = char end
			end
		end
	end
	for _, obj in ipairs(workspace:GetChildren()) do
		if obj:IsA("Model") and obj ~= character and obj:FindFirstChild("HumanoidRootPart") and obj:FindFirstChild("Humanoid") then
			if table.find(activePizzaMinions, obj) then continue end
			local root = obj.HumanoidRootPart
			local hum = obj.Humanoid
			if hum.Health > 0 and obj ~= minionRoot.Parent then
				local d = (root.Position - minionRoot.Position).Magnitude
				if d < dist then dist = d nearest = obj end
			end
		end
	end
	return nearest, dist
end

local function PizzaDelivery()
	if not startAbility() then return end
	setCooldown("Pizza Delivery", 15)
	startCooldownDisplay("Pizza Delivery")
	rotationLocked = true
	lockedLookVector = character.HumanoidRootPart.CFrame.LookVector
	disableHeadTrack = true
	playVoiceline("Delivery.mp3")
	currentState = "Action"
	local previousWalkSpeed = humanoid.WalkSpeed
	humanoid.WalkSpeed = 0
	playAnim(character, deliverysummonedCOOLKF, false, function()
		currentState = "Idle"
		updateMovementState()
		humanoid.WalkSpeed = previousWalkSpeed
		rotationLocked = false
		disableHeadTrack = false
		endAbility()
	end)
	if #activePizzaMinions > 0 then
		for _, minion in ipairs(activePizzaMinions) do
			if minion and minion.Parent then despawnMinion(minion) end
		end
		activePizzaMinions = {}
	end
	for i = 1, 2 do
		local offset = (i == 1 and -3 or 3)
		local npc = createBot()
		npc:PivotTo(character.HumanoidRootPart.CFrame * CFrame.new(offset, 0, 0))
		table.insert(activePizzaMinions, npc)
		local minionHighlight = Instance.new("Highlight")
		minionHighlight.Adornee = npc
		minionHighlight.FillColor = Color3.fromRGB(255, 0, 0)
		minionHighlight.OutlineColor = Color3.fromRGB(255, 0, 0)
		minionHighlight.FillTransparency = 0.35
		minionHighlight.OutlineTransparency = 0
		minionHighlight.Parent = npc
		local minionHum = npc:FindFirstChild("Humanoid")
		if minionHum then minionHum.MaxHealth = 20 minionHum.Health = 20 end
		PlayKeyframeSequence(npc, deliverysummonedKF, false, function()
			if not minionHum then return end
			local minionStopper = PlayKeyframeSequence(npc, deliverywalkKF, true)
			task.spawn(function()
				local startTime = tick()
				local usualSpeed = 14
				local boostedSpeed = 19.5
				local maxDist = 70
				while npc and npc.Parent and tick() - startTime < 35 do
					local nearest, dist = getNearestTargetForMinion(npc.HumanoidRootPart)
					if nearest then
						local targetRoot = nearest:FindFirstChild("HumanoidRootPart")
						if targetRoot then
							local currentDist = dist
							local currentSpeed = (currentDist > maxDist) and boostedSpeed or usualSpeed
							minionHum.WalkSpeed = currentSpeed
							if currentDist < 3 then
								local hitSound = Instance.new("Sound")
								hitSound.SoundId = "rbxassetid://87140192543366"
								hitSound.Volume = 3
								hitSound.Parent = npc:FindFirstChild("HumanoidRootPart")
								hitSound:Play()
								hitSound.Ended:Once(function() hitSound:Destroy() end)
								minionStopper()
								PlayKeyframeSequence(npc, deliveryhitKF, false, function() despawnMinion(npc) end)
								local targetHum = nearest:FindFirstChild("Humanoid")
								if targetHum and targetHum.Health > 0 then
									local attackerRoot = npc:FindFirstChild("HumanoidRootPart")
									if not canHitTarget(attackerRoot, targetRoot) then return end
									targetHum:TakeDamage(15)
									applyBurn(nearest)
									applyDoT(targetHum, 0.625, 8)
									showEXPNotification(getNotification(4, 12, "A Pizza Delivery minion attacked a Survivor"))
									local originalWS = targetHum.WalkSpeed
									targetHum.WalkSpeed = originalWS * 0.4
									task.delay(3, function() if targetHum and targetHum.Parent then targetHum.WalkSpeed = originalWS end end)
									local auraHighlight = Instance.new("Highlight")
									auraHighlight.FillColor = Color3.fromRGB(255, 165, 0)
									auraHighlight.OutlineColor = Color3.fromRGB(255, 215, 0)
									auraHighlight.FillTransparency = 0.35
									auraHighlight.OutlineTransparency = 0
									auraHighlight.Parent = nearest
									task.delay(12, function()
										if auraHighlight and auraHighlight.Parent then
											local fadeInfo = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
											local fadeTween = TweenService:Create(auraHighlight, fadeInfo, {FillTransparency = 1, OutlineTransparency = 1})
											fadeTween:Play()
											fadeTween.Completed:Connect(function() if auraHighlight and auraHighlight.Parent then auraHighlight:Destroy() end end)
										end
									end)
									showDamageText(nearest, 15)
									if targetHum.Health <= 0 then RagdollSurvivor(nearest) end
								end
								return
							end
							local path = PathfindingService:CreatePath({AgentRadius = 2.5, AgentHeight = 5, AgentCanJump = true, AgentCanClimb = false, WaypointSpacing = 3, Costs = {Water = 999999, Glass = 8, Neon = 5, ForceField = 10}})
							path:ComputeAsync(npc.HumanoidRootPart.Position, targetRoot.Position)
							if path.Status == Enum.PathStatus.Success then
								local waypoints = path:GetWaypoints()
								for _, waypoint in ipairs(waypoints) do
									if not (npc and npc.Parent) then break end
									minionHum:MoveTo(waypoint.Position)
									local reached = minionHum.MoveToFinished:Wait(1.5)
									if not reached then break end
									if waypoint.Action == Enum.PathWaypointAction.Jump then minionHum.Jump = true task.wait(0.4) end
									if (targetRoot.Position - npc.HumanoidRootPart.Position).Magnitude < 3 then break end
								end
							else
								minionHum:MoveTo(targetRoot.Position)
								task.wait(0.6)
							end
						end
					else
						minionStopper()
						despawnMinion(npc)
						return
					end
					task.wait(0.25)
				end
				minionStopper()
				despawnMinion(npc)
			end)
		end)
	end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AbilityUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui

local buttonClickSounds = {
	["Corrupt Nature"] = "rbxassetid://130562515541162",
	["Punch"] = "rbxassetid://77796082386749",
	["Pizza Delivery"] = "rbxassetid://88445378869172",
}

local decalIds = {
	["Corrupt Nature"] = "rbxassetid://87036098416335",
	["Walkspeed Override"] = "rbxassetid://124520277203507",
	["Punch"] = "rbxassetid://116791858304120",
	["Pizza Delivery"] = "rbxassetid://96956829923418",
	["Sprint"] = "rbxassetid://132640025048316",
}

local abilityLabels = {}

local function makeAbilityButton(name, verticalIndex, imageId, func, cd, lockMovement)
	lockMovement = (lockMovement ~= false)
	local container = Instance.new("Frame")
	container.Size = UDim2.new(0, 76, 0, 96)
	container.Position = UDim2.new(1, -90, 0.5, -167 + (verticalIndex * 98))
	container.BackgroundTransparency = 1
	container.BorderSizePixel = 0
	container.Parent = screenGui
	local button = Instance.new("ImageButton")
	button.Size = UDim2.new(0, 72, 0, 72)
	button.Position = UDim2.new(0, 2, 0, 2)
	button.BackgroundTransparency = 1
	button.BorderSizePixel = 0
	button.Image = "rbxassetid://0"
	button.Parent = container
	local roundcorner = Instance.new("UICorner")
	roundcorner.CornerRadius = UDim.new(0, 100)
	roundcorner.Parent = button
	local icon = Instance.new("ImageLabel")
	icon.Size = UDim2.new(0, 70, 0, 70)
	icon.Position = UDim2.new(0, 1, 0, 1)
	icon.BackgroundTransparency = 1
	icon.BorderSizePixel = 0
	icon.Image = "rbxassetid://" .. imageId
	icon.Parent = button
	local decalOverlay
	if name ~= "Sprint" then
		decalOverlay = Instance.new("ImageLabel")
		decalOverlay.Name = "DecalOverlay"
		decalOverlay.Size = UDim2.new(1, 0, 1, 0)
		decalOverlay.BackgroundTransparency = 1
		decalOverlay.Image = decalIds[name]
		decalOverlay.ImageTransparency = 0
		decalOverlay.ScaleType = Enum.ScaleType.Fit
		decalOverlay.ZIndex = 2
		decalOverlay.Parent = button
	end
	local label = Instance.new("TextLabel")
	if name == "Punch" then
		label.Size = UDim2.new(1.6, 0, 0, 22)
		label.Position = UDim2.new(-0.3, 0, 1, -22)
	elseif name == "Walkspeed Override" then
		label.Size = UDim2.new(2.0, 0, 0, 22)
		label.Position = UDim2.new(-0.5, 0, 1, -22)
	else
		label.Size = UDim2.new(1.2, 0, 0, 22)
		label.Position = UDim2.new(-0.1, 0, 1, -22)
	end
	label.BackgroundTransparency = 1
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.FontFace = Font.new("rbxasset://fonts/families/AccanthisADFStd.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	label.TextScaled = false
	label.TextSize = 12
	label.TextWrapped = true
	label.TextXAlignment = Enum.TextXAlignment.Center
	label.TextYAlignment = Enum.TextYAlignment.Center
	label.ZIndex = 10
	label.Parent = button
	if name == "Sprint" then label.Text = "" else label.Text = name end
	local outline = Instance.new("UIStroke")
	outline.Thickness = 0.7
	outline.Parent = label
	local cooldownText = Instance.new("TextLabel")
	cooldownText.Name = "CooldownDisplay"
	cooldownText.Size = UDim2.new(1, 0, 0.7, 0)
	cooldownText.Position = UDim2.new(0, 0, 0.15, 0)
	cooldownText.BackgroundTransparency = 1
	cooldownText.TextColor3 = Color3.fromRGB(255, 255, 255)
	cooldownText.FontFace = Font.new("rbxasset://fonts/families/AccanthisADFStd.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	cooldownText.TextScaled = false
	cooldownText.TextSize = 32
	cooldownText.TextXAlignment = Enum.TextXAlignment.Center
	cooldownText.TextYAlignment = Enum.TextYAlignment.Center
	cooldownText.TextStrokeTransparency = 0
	cooldownText.TextStrokeColor3 = Color3.new(0, 0, 0)
	cooldownText.Text = ""
	cooldownText.TextTransparency = 1
	cooldownText.ZIndex = 20
	cooldownText.Parent = button

	local cooldownStroke = Instance.new("UIStroke")
	cooldownStroke.Thickness = 2
	cooldownStroke.Color = Color3.new(0, 0, 0)
	cooldownStroke.Transparency = 0.5
	cooldownStroke.Parent = cooldownText

	cooldownDisplays[name] = cooldownText
	abilityLabels[name] = label

	button.MouseButton1Click:Connect(function()
		if isAbilityActive or isOnCooldown(name) then return end
		if name ~= "Sprint" and name ~= "Walkspeed Override" then
			local clickSoundId = buttonClickSounds[name] or "rbxassetid://84923063686841"
			local click = Instance.new("Sound")
			click.SoundId = clickSoundId
			click.Volume = 2.5
			click.Parent = button
			click:Play()
			click.Ended:Once(function() click:Destroy() end)
		end
		if name ~= "Sprint" then
			setCooldown(name, cd)
			startCooldownDisplay(name)
		end
		if lockMovement then currentState = "Action" end
		func()
	end)
end

makeAbilityButton("Corrupt Nature",     0, "138724591950322", CorruptNature, 7, true)
makeAbilityButton("Walkspeed Override", 1, "100096715448530", WalkspeedOverride, 10, true)
makeAbilityButton("Punch",              2, "71750963695466", Punch, 2, false)
makeAbilityButton("Pizza Delivery",     3, "75316486153691", PizzaDelivery, 15, true)
makeAbilityButton("Sprint",             4, "132640025048316", function() end, 0, false)

for _, child in ipairs(screenGui:GetChildren()) do
	if child:IsA("Frame") then
		local btn = child:FindFirstChildOfClass("ImageButton")
		if btn then
			local lbl = btn:FindFirstChildOfClass("TextLabel")
			if lbl then
				if lbl.Text == "Walkspeed Override" then child.Position = UDim2.new(1, -90, 0.5, -10)
				elseif lbl.Text == "Corrupt Nature" then child.Position = UDim2.new(1, -90, 0.5, 70)
				elseif lbl.Text == "Pizza Delivery" then child.Position = UDim2.new(1, -90, 0.5, 150) end
			end
		end
	end
end

local shiftLockButtonUI = Instance.new("ImageButton")
shiftLockButtonUI.Name = "ShiftLockButtonUI"
shiftLockButtonUI.Size = UDim2.new(0, 72, 0, 72)
shiftLockButtonUI.Position = UDim2.new(1, -172, 0.5, 150)
shiftLockButtonUI.BackgroundTransparency = 1
shiftLockButtonUI.Image = "rbxassetid://120277422085085"
shiftLockButtonUI.Parent = screenGui

local shiftCorner = Instance.new("UICorner")
shiftCorner.CornerRadius = UDim.new(0, 100)
shiftCorner.Parent = shiftLockButtonUI

_G.ShiftLockToggled = false
shiftLockButtonUI.MouseButton1Click:Connect(function()
	_G.ShiftLockToggled = not _G.ShiftLockToggled
end)

if UserInputService.KeyboardEnabled then shiftLockButtonUI.Visible = false end

local sprintButton = nil
local sprintContainer = nil
for _, child in ipairs(screenGui:GetChildren()) do
	if child:IsA("Frame") then
		local btn = child:FindFirstChildOfClass("ImageButton")
		if btn then
			local lbl = btn:FindFirstChildOfClass("TextLabel")
			if lbl and lbl.Text == "" then
				sprintContainer = child
				sprintButton = btn
				break
			end
		end
	end
end
if sprintButton then
	if sprintContainer then
		sprintButton.Parent = screenGui
		sprintContainer:Destroy()
	end
	sprintButton.Position = UDim2.new(1, -260, 0.5, 225)
	sprintButton.Size = UDim2.new(0, 72, 0, 72)
	local sizeConstraint = Instance.new("UISizeConstraint")
	sizeConstraint.MinSize = Vector2.new(72, 72)
	sizeConstraint.MaxSize = Vector2.new(72, 72)
	sizeConstraint.Parent = sprintButton
end

for _, child in ipairs(screenGui:GetChildren()) do
	if child:IsA("Frame") then
		local btn = child:FindFirstChildOfClass("ImageButton")
		if btn then
			local lbl = btn:FindFirstChildOfClass("TextLabel")
			if lbl and lbl.Text == "Punch" then
				child.Position = UDim2.new(1, -172, 0.5, 225)
				break
			end
		end
	end
end

local abilityKeybinds = {
	["Corrupt Nature"] = "Q",
	["Walkspeed Override"] = "E",
	["Punch"] = "F",
	["Pizza Delivery"] = "R",
}
if UserInputService.KeyboardEnabled then
	for name, label in pairs(abilityLabels) do
		if abilityKeybinds[name] then label.Text = abilityKeybinds[name] end
	end
end

local versionLabel = Instance.new("TextLabel")
versionLabel.Name = "VersionLabel"
versionLabel.Size = UDim2.new(0, 250, 0, 45)
versionLabel.Position = UDim2.new(1, -15, 1, -15)
versionLabel.AnchorPoint = Vector2.new(1, 1)
versionLabel.BackgroundTransparency = 1
versionLabel.Text = "Version: Hawk Tuah"
versionLabel.TextColor3 = Color3.new(1, 1, 1)
versionLabel.TextTransparency = 0.45
versionLabel.TextScaled = true
versionLabel.FontFace = Font.new("rbxasset://fonts/families/AccanthisADFStd.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
versionLabel.TextXAlignment = Enum.TextXAlignment.Right
versionLabel.Parent = screenGui

local MseGuide = false
local Fctor = 1
local OrgnC0 = nil

local function forceFirstPersonBodyVisibility()
	RunService.RenderStepped:Connect(function()
		local head = character:FindFirstChild("Head")
		if not head or not workspace.CurrentCamera then return end
		local camPos = workspace.CurrentCamera.CFrame.Position
		local headPos = head.Position
		local isFirstPerson = (camPos - headPos).Magnitude < 2.0

		for _, part in ipairs(character:GetDescendants()) do
			if (part:IsA("BasePart") or part:IsA("MeshPart")) and part.Transparency < 0.99 then
				if part.Name == "Head" then
					part.LocalTransparencyModifier = isFirstPerson and 1 or 0
				else
					part.LocalTransparencyModifier = 0
				end
			end
		end
	end)
end
local function setupHeadTracking()
	if not character or not character:FindFirstChild("Head") then return end
	local Head = character.Head
	local Hum = character:FindFirstChild("Humanoid")
	local Core = character:FindFirstChild("HumanoidRootPart")
	if not Hum or not Core then return end
	local Trso = character:FindFirstChild("Torso")
	local Neck = Trso and Trso:FindFirstChild("Neck")
	if not Neck then return end
	OrgnC0 = Neck.C0
	Neck.MaxVelocity = 1/3
	coroutine.resume(coroutine.create(function()
		while RunService.RenderStepped:Wait() and Hum.Health > 0 do
			if disableHeadTrack then
				if Neck and OrgnC0 then Neck.C0 = OrgnC0 end
				continue
			end
			if not character.Parent then break end
			local CamCF = workspace.CurrentCamera.CFrame
			local TrsoLV = Trso.CFrame.LookVector
			local HdPos = Head.CFrame.Position
			if Neck and workspace.CurrentCamera.CameraSubject and (workspace.CurrentCamera.CameraSubject:IsDescendantOf(character) or workspace.CurrentCamera.CameraSubject == Hum) then
				local Dist = (HdPos - CamCF.Position).Magnitude
				local Diff = HdPos.Y - CamCF.Position.Y
				Neck.C0 = OrgnC0 * CFrame.Angles(-math.asin(Diff/Dist)*Fctor, 0, -(((HdPos-CamCF.Position).Unit):Cross(TrsoLV)).Y)
			end
		end
	end))
end

task.spawn(function()
	local function initializeShiftLock(character)
		local camera = workspace.CurrentCamera
		local humanoid = character:WaitForChild("Humanoid")
		local rootPart = character:WaitForChild("HumanoidRootPart")
		local function isFirstPerson()
			local head = character:FindFirstChild("Head")
			return head and (camera.CFrame.Position - head.Position).Magnitude < 1
		end
		local attachment = rootPart:FindFirstChild("RotationAttachment") or Instance.new("Attachment", rootPart)
		attachment.Name = "RotationAttachment"
		local align = rootPart:FindFirstChild("RotationWeld") or Instance.new("AlignOrientation", rootPart)
		align.Name = "RotationWeld"
		align.Mode = Enum.OrientationAlignmentMode.OneAttachment
		align.Attachment0 = attachment
		align.MaxTorque = math.huge
		align.MaxAngularVelocity = math.huge
		align.Responsiveness = 55
		align.Enabled = true
		humanoid.AutoRotate = false
		local conn
		conn = RunService.RenderStepped:Connect(function()
			if not character.Parent or humanoid.Health <= 0 then conn:Disconnect() return end
			local shiftLockActive = _G.ShiftLockToggled or isFirstPerson()
			if shiftLockActive then
				UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
				humanoid.CameraOffset = humanoid.CameraOffset:Lerp(isFirstPerson() and Vector3.zero or Vector3.new(1.75, 0, 0), 0.2)
			else
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
				humanoid.CameraOffset = humanoid.CameraOffset:Lerp(Vector3.zero, 0.2)
			end
			local moveDir = humanoid.MoveDirection
			local lookTarget
			if rotationLocked then
				lookTarget = CFrame.lookAt(Vector3.zero, Vector3.new(lockedLookVector.X, 0, lockedLookVector.Z).Unit)
			elseif shiftLockActive then
				lookTarget = CFrame.lookAt(Vector3.zero, Vector3.new(camera.CFrame.LookVector.X, 0, camera.CFrame.LookVector.Z).Unit)
			elseif moveDir.Magnitude > 0 then
				lookTarget = CFrame.lookAt(Vector3.zero, moveDir)
			else
				lookTarget = CFrame.lookAt(Vector3.zero, Vector3.new(rootPart.CFrame.LookVector.X, 0, rootPart.CFrame.LookVector.Z).Unit)
			end
			align.CFrame = lookTarget
		end)
	end
	if player.Character then 
		initializeShiftLock(player.Character) 
		setupHeadTracking()
		forceFirstPersonBodyVisibility()
	end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		local name = "Punch"
		if isAbilityActive or isOnCooldown(name) then return end
		setCooldown(name, 2)
		startCooldownDisplay(name)
		Punch()
		return
	end
	if input.UserInputType ~= Enum.UserInputType.Gamepad1 then return end
	local name
	if input.KeyCode == Enum.KeyCode.ButtonR1 then name = "Pizza Delivery"
	elseif input.KeyCode == Enum.KeyCode.ButtonR2 then name = "Punch"
	elseif input.KeyCode == Enum.KeyCode.ButtonY then name = "Corrupt Nature"
	elseif input.KeyCode == Enum.KeyCode.ButtonL1 then name = "Walkspeed Override" end
	if not name or isAbilityActive or isOnCooldown(name) then return end
	if name ~= "Sprint" and name ~= "Walkspeed Override" then
		local clickSoundId = buttonClickSounds[name] or "rbxassetid://84923063686841"
		local click = Instance.new("Sound")
		click.SoundId = clickSoundId
		click.Volume = 2.5
		click.Parent = screenGui
		click:Play()
		click.Ended:Once(function() click:Destroy() end)
	end
	if name ~= "Sprint" then
		setCooldown(name, (name == "Pizza Delivery" and 15 or name == "Punch" and 2 or name == "Corrupt Nature" and 7 or name == "Walkspeed Override" and 10))
		startCooldownDisplay(name)
	end
	if name ~= "Punch" then currentState = "Action" end
	if name == "Pizza Delivery" then PizzaDelivery()
	elseif name == "Punch" then Punch()
	elseif name == "Corrupt Nature" then CorruptNature()
	elseif name == "Walkspeed Override" then WalkspeedOverride() end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	local isSprintInput = false
	if input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.RightShift then
		isSprintInput = true
	elseif input.UserInputType == Enum.UserInputType.Gamepad1 and input.KeyCode == Enum.KeyCode.ButtonL2 then
		isSprintInput = true
	end
	if isSprintInput then
		if currentState == "Action" or isAbilityActive then return end
		isSprinting = not isSprinting
		updateMovementState()
	end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.UserInputType ~= Enum.UserInputType.Keyboard then return end

	if input.KeyCode == Enum.KeyCode.LeftControl then
		_G.ShiftLockToggled = not _G.ShiftLockToggled
		return
	end

	local name
	if input.KeyCode == Enum.KeyCode.Q then name = "Corrupt Nature"
	elseif input.KeyCode == Enum.KeyCode.E then name = "Walkspeed Override"
	elseif input.KeyCode == Enum.KeyCode.F then name = "Punch"
	elseif input.KeyCode == Enum.KeyCode.R then name = "Pizza Delivery"
	end

	if not name or isAbilityActive or isOnCooldown(name) then return end

	if name ~= "Sprint" and name ~= "Walkspeed Override" then
		local clickSoundId = buttonClickSounds[name] or "rbxassetid://84923063686841"
		local click = Instance.new("Sound")
		click.SoundId = clickSoundId
		click.Volume = 2.5
		click.Parent = screenGui
		click:Play()
		click.Ended:Once(function() click:Destroy() end)
	end

	if name ~= "Sprint" then
		setCooldown(name, (name == "Pizza Delivery" and 15 or name == "Punch" and 2 or name == "Corrupt Nature" and 7 or name == "Walkspeed Override" and 10))
		startCooldownDisplay(name)
	end

	if name ~= "Punch" then currentState = "Action" end

	if name == "Pizza Delivery" then PizzaDelivery()
	elseif name == "Punch" then Punch()
	elseif name == "Corrupt Nature" then CorruptNature()
	elseif name == "Walkspeed Override" then WalkspeedOverride() end
end)

if sprintButton then
	sprintButton.MouseButton1Click:Connect(function()
		if currentState == "Action" or isAbilityActive then return end
		isSprinting = not isSprinting
		updateMovementState()
	end)
end

local musicSounds = {}
local musicTargetVolumes = { Layer1 = 2, Layer2 = 2, Layer3 = 2, Ceaseless = 2 }
local currentMusicState = "None"

local function createMusicSound(name, assetPath)
	local sound = Instance.new("Sound")
	sound.Name = name
	sound.SoundId = getcustomasset(assetPath)
	sound.Volume = 0
	sound.Looped = true
	sound.Parent = workspace
	sound:Play()
	return sound
end

local layer1Asset = useNewChaseTheme and "NewLayer1.mp3" or "Layer1.mp3"
local layer2Asset = useNewChaseTheme and "NewLayer2.mp3" or "Layer2.mp3"
local layer3Asset = useNewChaseTheme and "NewLayer3.mp3" or "Layer3.mp3"
local ceaselessAsset = useNewChaseTheme and "NewChase.mp3" or "ceaseless-jollity_3PCjEGO8.mp3"

musicSounds.Layer1 = createMusicSound("Layer1", layer1Asset)
musicSounds.Layer2 = createMusicSound("Layer2", layer2Asset)
musicSounds.Layer3 = createMusicSound("Layer3", layer3Asset)
musicSounds.Ceaseless = createMusicSound("Ceaseless", ceaselessAsset)

local function stopAllMusic()
	for _, sound in pairs(musicSounds) do
		if sound and sound.Parent then
			TweenService:Create(sound, TweenInfo.new(0.6, Enum.EasingStyle.Linear), {Volume = 0}):Play()
		end
	end
end

local function switchMusic(newState)
	if newState == currentMusicState then return end
	local oldState = currentMusicState
	currentMusicState = newState
	if oldState ~= "None" and musicSounds[oldState] then
		TweenService:Create(musicSounds[oldState], TweenInfo.new(0.5, Enum.EasingStyle.Linear), {Volume = 0}):Play()
	end
	if newState == "None" then
		stopAllMusic()
	else
		if musicSounds[newState] then
			if newState == "Ceaseless" then musicSounds[newState].TimePosition = 0 end
			local targetVol = musicTargetVolumes[newState] or 2
			TweenService:Create(musicSounds[newState], TweenInfo.new(0.5, Enum.EasingStyle.Linear), {Volume = targetVol}):Play()
		end
	end
end

local function updateTerrorRadius()
	local closestDist = math.huge
	local hrp = character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			local dist = (plr.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
			if dist < closestDist then closestDist = dist end
		end
	end
	local targetState = "None"
	if closestDist <= 90 and closestDist > 65 then targetState = "Layer1"
	elseif closestDist <= 65 and closestDist > 40 then targetState = "Layer2"
	elseif closestDist <= 40 and closestDist > 20 then targetState = "Layer3"
	elseif closestDist <= 20 then targetState = "Ceaseless" end
	if targetState == "Ceaseless" and not musicSounds.Ceaseless then targetState = "Layer3" end
	if targetState ~= currentMusicState then switchMusic(targetState) end
end

local frames = 0
local lastTime = tick()
local currentPing = 0
local lastUpdate = 0
local updateInterval = 0.1
local lastHealthUpdate = 0
local HEALTH_UPDATE_INTERVAL = 0.25
local lastTerrorUpdate = 0
local TERROR_INTERVAL = 0.2

local function onRenderStepped(dt)
	local isMoving = humanoid.MoveDirection.Magnitude > 0.1
	
	if isSprinting and isMoving and stamina > 0 and (not isAbilityActive or isWalkspeedActive) then
		stamina = math.max(0, stamina - 9.5 * dt)
	elseif stamina < maxStamina then
		stamina = math.min(maxStamina, stamina + 21 * dt)
	end
	
	staminaLabel.Text = string.format("%d", math.floor(stamina))
	updateStaminaColor()
	if stamina <= 0 and isSprinting then
		isSprinting = false
		updateMovementState()
	end
	
	frames += 1
	if tick() - lastTime >= 1 then
		local fps = frames
		frames = 0
		lastTime = tick()
		fpsLabel.Text = "FPS: " .. fps .. "\nPing: " .. currentPing .. "ms"
	end
	if tick() - lastUpdate >= updateInterval then
		lastUpdate = tick()
		updateMovementState()
	end
	if tick() - lastHealthUpdate >= HEALTH_UPDATE_INTERVAL then
		lastHealthUpdate = tick()
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player and plr.Character then
				local char = plr.Character
				local hum = char:FindFirstChild("Humanoid")
				if hum then hum.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff end
				if not healthLabels[char] then createHealthLabel(char) end
				local data = healthLabels[char]
				if data then
					local visible = canSeeTarget(char)
					data.Billboard.Enabled = visible
					if visible then updateHealthLabel(char) end
				end
			end
		end
		for _, obj in ipairs(workspace:GetChildren()) do
			if obj:IsA("Model") and obj:FindFirstChild("IsKillClone") and obj:FindFirstChild("Humanoid") then
				local char = obj
				if not healthLabels[char] then createHealthLabel(char) end
				local data = healthLabels[char]
				if data then
					local visible = canSeeTarget(char)
					data.Billboard.Enabled = visible
					if visible then updateHealthLabel(char) end
				end
			end
		end
	end
end

RunService.RenderStepped:Connect(onRenderStepped)

local function onHeartbeat()
	if humanoid and humanoid.Health < math.huge then
		humanoid.Health = math.huge
	end
	if tick() - lastTerrorUpdate >= TERROR_INTERVAL then
		lastTerrorUpdate = tick()
		updateTerrorRadius()
	end
end

RunService.Heartbeat:Connect(onHeartbeat)

task.spawn(function()
	while true do
		task.wait(8 + math.random() * 12)
		if (currentState == "Idle" or currentState == "Walk") and character and character.Parent then
			playVoiceline({"idle1.mp3", "idle2.mp3", "idle3.mp3"})
		end
	end
end)

task.spawn(function()
	while true do
		pcall(function()
			local stats = game:GetService("Stats")
			local network = stats:FindFirstChild("Network")
			if network then
				currentPing = math.round(network.ServerStatsItem("Ping"):GetValue())
			end
		end)
		task.wait(1)
	end
end)

Players.PlayerRemoving:Connect(function(plr)
	if plr.Character then
		local data = healthLabels[plr.Character]
		if data then
			if data.Billboard then data.Billboard:Destroy() end
			healthLabels[plr.Character] = nil
		end
	end
end)

humanoid.Died:Connect(function()
	stopAllMusic()
	if currentStopper then currentStopper() end
	if screenGui then screenGui:Destroy() end
	if notificationsGui then notificationsGui:Destroy() end
	if fpsGui then fpsGui:Destroy() end
end)

fullyResetCharacter(character)
