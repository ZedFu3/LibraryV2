--!strict
-- Contoh pakai LibraryV2 — STEP 1: cuma window shell.
-- Cara jalanin: Rojo serve -> sync ke Studio -> Play. Lihat README.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LibraryV2 = require(ReplicatedStorage.LibraryV2)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "LibraryV2Gui"
screenGui.ResetOnSpawn = false
screenGui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local window = LibraryV2:CreateWindow(screenGui, {
	Title = "Christmas Event",
	Subtitle = "Manage Christmas event features",
})

window:Open()

-- TODO step berikutnya: window:AddTab(...), tab:AddGroup(...), group:AddToggle(...)
