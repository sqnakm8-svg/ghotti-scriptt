-- Ghoti ULTRA Menu 👑🔥

local player = game.Players.LocalPlayer
local uis = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local players = game:GetService("Players")
local camera = workspace.CurrentCamera
local lighting = game:GetService("Lighting")

-- قيم
local speed = 1.5
local fly, aim, aura, noclip, jump = false,false,false,false,false
local bv, bg

-- GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,400,0,360)
main.Position = UDim2.new(0.5,-200,0.5,-180)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
main.Active = true
main.Draggable = true

local mini = Instance.new("TextButton", gui)
mini.Size = UDim2.new(0,60,0,30)
mini.Position = UDim2.new(0,10,0,10)
mini.Text = "Ghoti"
mini.Visible = false

-- RGB
spawn(function()
	while true do
		for i=0,255,5 do
			main.BackgroundColor3 = Color3.fromRGB(i,0,255-i)
			wait()
		end
	end
end)

-- Toggle قائمة
mini.MouseButton1Click:Connect(function()
	main.Visible = true
	mini.Visible = false
end)

-- إغلاق
local close = Instance.new("TextButton", main)
close.Size = UDim2.new(0,40,0,30)
close.Position = UDim2.new(1,-45,0,5)
close.Text = "X"

close.MouseButton1Click:Connect(function()
	main.Visible = false
	mini.Visible = true
end)

-- زر
local function btn(text,y)
	local b = Instance.new("TextButton", main)
	b.Size = UDim2.new(0,360,0,30)
	b.Position = UDim2.new(0,20,0,y)
	b.Text = text
	return b
end

-- Speed
local speedBox = Instance.new("TextBox", main)
speedBox.Size = UDim2.new(0,360,0,30)
speedBox.Position = UDim2.new(0,20,0,50)
speedBox.Text = "Speed: "..speed

speedBox.FocusLost:Connect(function()
	local v = tonumber(speedBox.Text:match("%d+%.?%d*"))
	if v then speed = v end
end)

-- Fly
local flyBtn = btn("Fly OFF",90)
flyBtn.MouseButton1Click:Connect(function()
	fly = not fly
	flyBtn.Text = "Fly "..(fly and "ON" or "OFF")

	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	if fly then
		bv = Instance.new("BodyVelocity", hrp)
		bv.MaxForce = Vector3.new(9e9,9e9,9e9)
		bg = Instance.new("BodyGyro", hrp)
		bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
	else
		if bv then bv:Destroy() end
		if bg then bg:Destroy() end
	end
end)

-- Aim
local aimBtn = btn("Aim OFF",130)
aimBtn.MouseButton1Click:Connect(function()
	aim = not aim
	aimBtn.Text = "Aim "..(aim and "ON" or "OFF")
end)

-- Aura
local auraBtn = btn("Aura OFF",170)
auraBtn.MouseButton1Click:Connect(function()
	aura = not aura
	auraBtn.Text = "Aura "..(aura and "ON" or "OFF")
end)

-- NoClip
local noclipBtn = btn("NoClip OFF",210)
noclipBtn.MouseButton1Click:Connect(function()
	noclip = not noclip
	noclipBtn.Text = "NoClip "..(noclip and "ON" or "OFF")
end)

-- Jump
local jumpBtn = btn("Super Jump OFF",250)
jumpBtn.MouseButton1Click:Connect(function()
	jump = not jump
	jumpBtn.Text = "Jump "..(jump and "ON" or "OFF")
end)

-- Night
local nightBtn = btn("Night Mode",290)
nightBtn.MouseButton1Click:Connect(function()
	lighting.ClockTime = 0
end)

-- Loop
runService.RenderStepped:Connect(function()
	local char = player.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChild("Humanoid")
	if not hrp or not hum then return end

	hum.WalkSpeed = speed*16

	-- Fly
	if fly and bv and bg then
		local move = Vector3.new()
		if uis:IsKeyDown(Enum.KeyCode.W) then move += camera.CFrame.LookVector end
		if uis:IsKeyDown(Enum.KeyCode.S) then move -= camera.CFrame.LookVector end
		if uis:IsKeyDown(Enum.KeyCode.A) then move -= camera.CFrame.RightVector end
		if uis:IsKeyDown(Enum.KeyCode.D) then move += camera.CFrame.RightVector end
		bv.Velocity = move * (speed * 70)
		bg.CFrame = camera.CFrame
	end

	-- Aim
	if aim then
		local closest,dist=nil,math.huge
		for _,plr in pairs(players:GetPlayers()) do
			if plr~=player and plr.Character and plr.Character:FindFirstChild("Head") then
				local pos,_=camera:WorldToViewportPoint(plr.Character.Head.Position)
				local mag=(Vector2.new(pos.X,pos.Y)-uis:GetMouseLocation()).Magnitude
				if mag<dist then dist=mag closest=plr end
			end
		end
		if closest then
			camera.CFrame = CFrame.new(camera.CFrame.Position, closest.Character.Head.Position)
		end
	end

	-- Aura
	if aura then
		for _,plr in pairs(players:GetPlayers()) do
			if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
				if (plr.Character.HumanoidRootPart.Position - hrp.Position).Magnitude < 10 then
					firetouchinterest(hrp, plr.Character.HumanoidRootPart, 0)
					firetouchinterest(hrp, plr.Character.HumanoidRootPart, 1)
				end
			end
		end
	end

	-- NoClip
	if noclip then
		for _,v in pairs(char:GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide = false
			end
		end
	end

	-- Jump
	if jump then
		hum.UseJumpPower = true
		hum.JumpPower = 100
	end
end)

-- زر اخفاء
uis.InputBegan:Connect(function(i)
	if i.KeyCode == Enum.KeyCode.RightShift then
		main.Visible = not main.Visible
	end
end)

print("Ghoti ULTRA Loaded 👑🔥")
