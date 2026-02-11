-- LocalScript (z.B. in StarterPlayer > StarterPlayerScripts)

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local SPEED = 50      -- Standard ist 16
local JUMP_POWER = 100 -- Standard ist ~50

local function applyBoost(character)
	local humanoid = character:WaitForChild("Humanoid")
	humanoid.WalkSpeed = SPEED
	humanoid.JumpPower = JUMP_POWER
	humanoid.UseJumpPower = true
end

if player.Character then
	applyBoost(player.Character)
end

player.CharacterAdded:Connect(applyBoost)