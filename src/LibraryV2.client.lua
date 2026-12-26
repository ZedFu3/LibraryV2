-- LocalScript hanya memanggil entry point library.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LibraryV2 = require(ReplicatedStorage:WaitForChild("LibraryV2"))

LibraryV2:Create()
