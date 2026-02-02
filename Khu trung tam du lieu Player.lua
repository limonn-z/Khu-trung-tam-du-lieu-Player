local PlayerContext = {}

-- Service
PlayerContext.RunService = game:GetService("RunService") -- L?y service qu?n lý vòng l?p game
PlayerContext.UIS = game:GetService("UserInputService") -- Nh?n input bàn phím, chu?t, tay c?m, ...

-- Player
PlayerContext.Player = game.Players.LocalPlayer -- L?y ngu?i choi client

-- Character
PlayerContext.Character = PlayerContext.Player.Character or PlayerContext.Player.CharacterAdded:Wait() -- L?y nhân v?t c?a player (gi?ng l?y gameObject) 
PlayerContext.RootPart = PlayerContext.Character:WaitForChild("HumanoidRootPart") -- Tham chi?u d?n 
PlayerContext.Humanoid = PlayerContext.Character:WaitForChild("Humanoid") -- Tham chi?u t?i component di?u khi?n nhân v?t
PlayerContext.Player.CharacterAdded:Connect(function(char) -- C?p nh?t character n?u character du?c reset l?i
	PlayerContext.Character = char
	PlayerContext.Humanoid = char:WaitForChild("Humanoid")
	PlayerContext.RootPart = char:WaitForChild("HumanoidRootPart")
end)
	
--[[ Attribute ]] -----------------------------------------------
-- Speed --
PlayerContext.MoveSpeed = 20
PlayerContext.SpeedMultiplier = 1

-- Teleport --
PlayerContext.TeleDistance = 15 
PlayerContext.DistanceMultiplier = 1

return PlayerContext
-- //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////