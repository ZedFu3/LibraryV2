--!strict
--[[
	LibraryV2 — Lunex Script Hub UI Library
	STEP 1: Fondasi saja. Window + FloatingBar.
	API akan tumbuh step per step:
	  Step 2: Tab + Sidebar
	  Step 3: Group / Section
	  Step 4: Toggle
	  Step 5: Slider V1 / V2
	  Step 6: Dropdown / MultiDropdown
	  Step 7: Input / Textbox / Keybind / Colorpicker
	  Step 8: Button / Notification / Dialog
	  Step 9: Admin Panel (pilih desain window 1-10+)
	  Step 10: Polish + executor bridge (nanti, belum sekarang)
]]

local Window = require(script.Components.Window)
local FloatingBar = require(script.Components.FloatingBar)

local LibraryV2 = {}

function LibraryV2:CreateWindow(parent: Instance, config: {
	Title: string,
	Subtitle: string?,
	Size: UDim2?,
	Position: UDim2?,
	Draggable: boolean?,
}): any
	local win = Window.new(parent, config)
	-- Floating bar selalu nempel di ScreenGui yang sama dengan window.
	-- Disimpan di window agar bisa dikontrol oleh pemakai library.
	win.FloatingBar = FloatingBar.new(parent)
	return win
end

return LibraryV2
