-- Fly + God Mode
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")

-- God Mode
humanoid.MaxHealth = math.huge
humanoid.Health = math.huge

humanoid.HealthChanged:Connect(function()
	if humanoid.Health < humanoid.MaxHealth then
		humanoid.Health = humanoid.MaxHealth
	end
end)

-- Fly
local flying = false
local speed = 50
local bodyGyro, bodyVelocity

local function startFly()
	if flying then return end
	flying = true

	bodyGyro = Instance.new("BodyGyro")
	bodyGyro.P = 9e4
	bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
	bodyGyro.CFrame = root.CFrame
	bodyGyro.Parent = root

	bodyVelocity = Instance.new("BodyVelocity")
	bodyVelocity.Velocity = Vector3.new(0, 0, 0)
	bodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
	bodyVelocity.Parent = root

	humanoid.PlatformStand = true
end

local function stopFly()
	if not flying then return end
	flying = false

	if bodyGyro then bodyGyro:Destroy() end
	if bodyVelocity then bodyVelocity:Destroy() end

	humanoid.PlatformStand = false
end

UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end

	if input.KeyCode == Enum.KeyCode.F then
		if flying then
			stopFly()
		else
			startFly()
		end
	end
end)

RunService.RenderStepped:Connect(function()
	if not flying or not bodyVelocity or not bodyGyro then return end

	local cam = workspace.CurrentCamera
	local moveDirection = Vector3.zero

	if UserInputService:IsKeyDown(Enum.KeyCode.W) then
		moveDirection = moveDirection + cam.CFrame.LookVector
	end
	if UserInputService:IsKeyDown(Enum.Key
