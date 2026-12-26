--!strict
-- Dummy preview untuk Roblox Studio. Library tetap satu file di ReplicatedStorage.
-- Sync dengan Rojo, lalu tekan Play di Studio.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local library = require(ReplicatedStorage:WaitForChild("LibraryV2"))

library:CreateAdminPanel(playerGui)
