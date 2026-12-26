-- LibraryV2
-- Satu file ModuleScript untuk seluruh library.
-- Sync ke ReplicatedStorage dengan Rojo, lalu gunakan dari LocalScript di Studio.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LibraryV2 = {}
LibraryV2.__index = LibraryV2
LibraryV2.Version = "0.1.0"

-- Desain awal. Warna dan radius dapat diperluas tanpa memecah file library.
local Designs = {
	dark = {
		Id = "dark",
		Name = "Lunex Dark",
		Description = "Hitam keabuan, aksen ungu",
		Background = Color3.fromRGB(11, 11, 14),
		Surface = Color3.fromRGB(16, 16, 20),
		Sidebar = Color3.fromRGB(22, 22, 28),
		Card = Color3.fromRGB(22, 22, 28),
		Control = Color3.fromRGB(30, 30, 38),
		Hover = Color3.fromRGB(38, 38, 51),
		Border = Color3.fromRGB(255, 255, 255),
		BorderTransparency = 0.92,
		Text = Color3.fromRGB(242, 242, 245),
		Muted = Color3.fromRGB(154, 154, 168),
		Accent = Color3.fromRGB(139, 92, 246),
		AccentHover = Color3.fromRGB(167, 139, 250),
		AccentSoftTransparency = 0.82,
		Success = Color3.fromRGB(52, 211, 153),
		Warning = Color3.fromRGB(251, 191, 36),
		Danger = Color3.fromRGB(248, 113, 113),
		Radius = 12,
		ControlRadius = 8,
	},
	neon = {
		Id = "neon",
		Name = "Lunex Neon",
		Description = "Gelap dengan glow ungu",
		Background = Color3.fromRGB(8, 7, 13),
		Surface = Color3.fromRGB(15, 12, 24),
		Sidebar = Color3.fromRGB(20, 16, 31),
		Card = Color3.fromRGB(24, 19, 37),
		Control = Color3.fromRGB(35, 27, 52),
		Hover = Color3.fromRGB(48, 35, 70),
		Border = Color3.fromRGB(168, 85, 247),
		BorderTransparency = 0.86,
		Text = Color3.fromRGB(245, 240, 255),
		Muted = Color3.fromRGB(178, 164, 196),
		Accent = Color3.fromRGB(168, 85, 247),
		AccentHover = Color3.fromRGB(192, 132, 252),
		AccentSoftTransparency = 0.76,
		Success = Color3.fromRGB(52, 211, 153),
		Warning = Color3.fromRGB(251, 191, 36),
		Danger = Color3.fromRGB(248, 113, 113),
		Radius = 14,
		ControlRadius = 9,
	},
	mica = {
		Id = "mica",
		Name = "Windows Mica",
		Description = "Minimal, tipis, Windows 11",
		Background = Color3.fromRGB(23, 23, 26),
		Surface = Color3.fromRGB(32, 32, 36),
		Sidebar = Color3.fromRGB(39, 39, 44),
		Card = Color3.fromRGB(45, 45, 51),
		Control = Color3.fromRGB(55, 55, 62),
		Hover = Color3.fromRGB(68, 68, 77),
		Border = Color3.fromRGB(255, 255, 255),
		BorderTransparency = 0.90,
		Text = Color3.fromRGB(245, 245, 247),
		Muted = Color3.fromRGB(174, 174, 184),
		Accent = Color3.fromRGB(124, 92, 252),
		AccentHover = Color3.fromRGB(147, 123, 255),
		AccentSoftTransparency = 0.80,
		Success = Color3.fromRGB(52, 211, 153),
		Warning = Color3.fromRGB(251, 191, 36),
		Danger = Color3.fromRGB(248, 113, 113),
		Radius = 10,
		ControlRadius = 7,
	},
}

local function copyDesign(base)
	local copy = {}
	for key, value in pairs(base) do
		copy[key] = value
	end
	return copy
end

local function registerDesign(id, name, description, layout, baseId, overrides)
	local design = copyDesign(Designs[baseId] or Designs.dark)
	design.Id = id
	design.Name = name
	design.Description = description
	design.Layout = layout
	for key, value in pairs(overrides or {}) do
		design[key] = value
	end
	Designs[id] = design
end

Designs.dark.Layout = "sidebar"
Designs.neon.Layout = "hero"
Designs.mica.Layout = "minimal"

registerDesign("obsidian", "Obsidian", "Gelap, kontras tinggi", "grid", "dark", {
	Background = Color3.fromRGB(5, 5, 7),
	Surface = Color3.fromRGB(12, 12, 15),
	Sidebar = Color3.fromRGB(17, 17, 21),
	Card = Color3.fromRGB(20, 20, 25),
	Control = Color3.fromRGB(28, 28, 34),
	Hover = Color3.fromRGB(38, 38, 46),
	Accent = Color3.fromRGB(99, 102, 241),
	AccentHover = Color3.fromRGB(129, 140, 248),
	BorderTransparency = 0.94,
})

registerDesign("midnight", "Midnight", "Biru gelap ala dashboard", "split", "mica", {
	Background = Color3.fromRGB(10, 14, 24),
	Surface = Color3.fromRGB(16, 22, 35),
	Sidebar = Color3.fromRGB(21, 29, 45),
	Card = Color3.fromRGB(27, 36, 54),
	Control = Color3.fromRGB(35, 45, 65),
	Hover = Color3.fromRGB(45, 57, 80),
	Accent = Color3.fromRGB(96, 165, 250),
	AccentHover = Color3.fromRGB(147, 197, 253),
})

registerDesign("accent", "Accent Lab", "Floating bar dan aksen cyan", "floating", "neon", {
	Background = Color3.fromRGB(7, 12, 18),
	Surface = Color3.fromRGB(13, 21, 29),
	Sidebar = Color3.fromRGB(18, 28, 38),
	Card = Color3.fromRGB(23, 35, 46),
	Control = Color3.fromRGB(31, 46, 59),
	Hover = Color3.fromRGB(40, 59, 74),
	Accent = Color3.fromRGB(56, 189, 248),
	AccentHover = Color3.fromRGB(125, 211, 252),
	Border = Color3.fromRGB(56, 189, 248),
	BorderTransparency = 0.88,
})

registerDesign("minimal", "Minimal", "Bersih tanpa sidebar", "minimal", "mica", {
	Background = Color3.fromRGB(18, 18, 20),
	Surface = Color3.fromRGB(27, 27, 30),
	Sidebar = Color3.fromRGB(34, 34, 38),
	Card = Color3.fromRGB(42, 42, 47),
	Control = Color3.fromRGB(52, 52, 58),
	Hover = Color3.fromRGB(65, 65, 72),
	Accent = Color3.fromRGB(163, 163, 175),
	AccentHover = Color3.fromRGB(212, 212, 220),
})

registerDesign("glass", "Glass", "Surface terang dan border tipis", "sidebar", "dark", {
	Background = Color3.fromRGB(24, 24, 29),
	Surface = Color3.fromRGB(35, 35, 42),
	Sidebar = Color3.fromRGB(43, 43, 51),
	Card = Color3.fromRGB(51, 51, 61),
	Control = Color3.fromRGB(62, 62, 73),
	Hover = Color3.fromRGB(76, 76, 89),
	BorderTransparency = 0.86,
})

registerDesign("studio", "Studio", "Hero banner dan navigasi atas", "hero", "neon", {
	Background = Color3.fromRGB(10, 8, 18),
	Surface = Color3.fromRGB(18, 14, 30),
	Sidebar = Color3.fromRGB(25, 19, 40),
	Card = Color3.fromRGB(31, 23, 48),
	Control = Color3.fromRGB(42, 31, 63),
	Hover = Color3.fromRGB(55, 41, 82),
})

registerDesign("violet", "Violet Grid", "Grid dashboard ungu", "grid", "dark", {
	Background = Color3.fromRGB(13, 10, 20),
	Surface = Color3.fromRGB(21, 16, 32),
	Sidebar = Color3.fromRGB(28, 21, 42),
	Card = Color3.fromRGB(35, 26, 52),
	Control = Color3.fromRGB(45, 34, 65),
	Hover = Color3.fromRGB(58, 44, 82),
	Accent = Color3.fromRGB(139, 92, 246),
	AccentHover = Color3.fromRGB(196, 181, 253),
	Border = Color3.fromRGB(139, 92, 246),
	BorderTransparency = 0.90,
})

LibraryV2.Designs = Designs
LibraryV2.DesignOrder = {
	"dark", "neon", "mica", "obsidian", "midnight",
	"accent", "minimal", "glass", "studio", "violet",
}

local function getDesign(design)
	if type(design) == "table" then
		return design
	end
	return Designs[design] or Designs.dark
end

local function make(className, properties, parent)
	local object = Instance.new(className)
	for key, value in pairs(properties or {}) do
		object[key] = value
	end
	if parent then
		object.Parent = parent
	end
	return object
end

local function corner(parent, radius)
	return make("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
end

local function stroke(parent, color, transparency)
	return make("UIStroke", {
		Color = color,
		Transparency = transparency,
		Thickness = 1,
	}, parent)
end

local function list(parent, direction, padding)
	return make("UIListLayout", {
		FillDirection = direction or Enum.FillDirection.Vertical,
		Padding = UDim.new(0, padding or 0),
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Top,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
	}, parent)
end

local function padding(parent, left, top, right, bottom)
	return make("UIPadding", {
		PaddingLeft = UDim.new(0, left or 0),
		PaddingTop = UDim.new(0, top or 0),
		PaddingRight = UDim.new(0, right or 0),
		PaddingBottom = UDim.new(0, bottom or 0),
	}, parent)
end

local function label(parent, value, size, color, font)
	return make("TextLabel", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Font = font or Enum.Font.Gotham,
		Text = value or "",
		TextSize = size or 13,
		TextColor3 = color or Color3.fromRGB(255, 255, 255),
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, parent)
end

local function button(parent, value, background, color, size)
	return make("TextButton", {
		AutoButtonColor = false,
		BackgroundColor3 = background,
		BorderSizePixel = 0,
		Font = Enum.Font.Gotham,
		Text = value or "",
		TextSize = size or 13,
		TextColor3 = color or Color3.fromRGB(255, 255, 255),
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, parent)
end

local function scaleSize(size, factor)
	return UDim2.new(
		size.X.Scale * factor,
		size.X.Offset * factor,
		size.Y.Scale * factor,
		size.Y.Offset * factor
	)
end

local function resolveGui(parent)
	if parent and parent:IsA("ScreenGui") then
		return parent
	end
	if not parent then
		local player = Players.LocalPlayer
		if player then
			parent = player:WaitForChild("PlayerGui")
		end
	end
	return make("ScreenGui", {
		Name = "LibraryV2Gui",
		ResetOnSpawn = false,
		IgnoreGuiInset = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, parent)
end

local Window = {}
Window.__index = Window
local Tab = {}
Tab.__index = Tab
local Group = {}
Group.__index = Group

-- Group adalah card di dalam tab. Toggle adalah kontrol pertama yang tersedia.
function Group.new(window, tab, config)
	config = config or {}
	local theme = window.Theme
	local frame = make("Frame", {
		Name = config.Title or "Group",
		Size = UDim2.new(1, 0, 0, 88),
		BackgroundColor3 = theme.Card,
		BorderSizePixel = 0,
		ClipsDescendants = true,
	}, tab.Page)
	frame.LayoutOrder = config.LayoutOrder or (#tab.Groups + 1)
	corner(frame, theme.Radius)
	stroke(frame, theme.Border, theme.BorderTransparency)

	local header = make("Frame", {
		Name = "Header",
		Size = UDim2.new(1, 0, 0, 64),
		BackgroundTransparency = 1,
	}, frame)
	local icon = make("TextLabel", {
		Name = "Icon",
		Size = UDim2.new(0, 36, 0, 36),
		Position = UDim2.new(0, 14, 0.5, -18),
		BackgroundColor3 = theme.Accent,
		BackgroundTransparency = theme.AccentSoftTransparency,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = config.Icon or "L",
		TextSize = 16,
		TextColor3 = theme.AccentHover,
	}, header)
	corner(icon, theme.ControlRadius)
	local title = label(header, config.Title or "Group", 15, theme.Text, Enum.Font.GothamBold)
	title.Size = UDim2.new(1, -82, 0, 22)
	title.Position = UDim2.new(0, 62, 0, 10)
	local subtitle = label(header, config.Subtitle or "", 11, theme.Muted)
	subtitle.Size = UDim2.new(1, -82, 0, 18)
	subtitle.Position = UDim2.new(0, 62, 0, 34)

	local body = make("Frame", {
		Name = "Body",
		Size = UDim2.new(1, 0, 1, -64),
		Position = UDim2.new(0, 0, 0, 64),
		BackgroundTransparency = 1,
	}, frame)
	list(body, Enum.FillDirection.Vertical, 8)
	padding(body, 12, 12, 12, 12)

	local group = setmetatable({
		Frame = frame,
		Body = body,
		Window = window,
		Tab = tab,
		Rows = {},
	}, Group)

	function group:RefreshHeight()
		local count = #self.Rows
		local height = 64 + 24 + (count * 48) + (math.max(count - 1, 0) * 8)
		self.Frame.Size = UDim2.new(1, 0, 0, height)
		self.Body.Size = UDim2.new(1, 0, 1, -64)
	end

	function group:AddToggle(toggleConfig)
		toggleConfig = toggleConfig or {}
		local row = button(self.Body, "", theme.Control, theme.Text)
		row.Name = toggleConfig.Name or "Toggle"
		row.Size = UDim2.new(1, 0, 0, 48)
		row.LayoutOrder = #self.Rows + 1
		corner(row, theme.ControlRadius)
		padding(row, 12, 0, 12, 0)

		local nameLabel = label(row, toggleConfig.Name or "Toggle", 13, theme.Text)
		nameLabel.Size = UDim2.new(1, -100, 0, 18)
		nameLabel.Position = UDim2.new(0, 12, 0, 7)
		local description = label(row, toggleConfig.Description or "", 10, theme.Muted)
		description.Size = UDim2.new(1, -100, 0, 16)
		description.Position = UDim2.new(0, 12, 0, 25)

		local switch = button(row, "", theme.Hover, theme.Text)
		switch.Name = "Switch"
		switch.Size = UDim2.new(0, 44, 0, 24)
		switch.Position = UDim2.new(1, -56, 0.5, -12)
		corner(switch, 12)
		local knob = make("Frame", {
			Name = "Knob",
			Size = UDim2.new(0, 18, 0, 18),
			Position = UDim2.new(0, 3, 0, 3),
			BackgroundColor3 = theme.Text,
			BorderSizePixel = 0,
		}, switch)
		corner(knob, 9)

		local toggle = {
			Value = not not toggleConfig.Value,
			Row = row,
			Switch = switch,
			Knob = knob,
		}
		switch.BackgroundColor3 = toggle.Value and theme.Accent or theme.Hover
		knob.Position = UDim2.new(0, toggle.Value and 23 or 3, 0, 3)

		function toggle:SetValue(value)
			self.Value = not not value
			local x = self.Value and 23 or 3
			TweenService:Create(self.Knob, TweenInfo.new(0.15), {
				Position = UDim2.new(0, x, 0, 3),
			}):Play()
			TweenService:Create(self.Switch, TweenInfo.new(0.15), {
				BackgroundColor3 = self.Value and theme.Accent or theme.Hover,
			}):Play()
			if toggleConfig.Callback then
				toggleConfig.Callback(self.Value)
			end
		end

		function toggle:GetValue()
			return self.Value
		end

		switch.MouseButton1Click:Connect(function()
			toggle:SetValue(not toggle.Value)
		end)

		table.insert(self.Rows, row)
		self:RefreshHeight()
		return toggle
	end

	group:RefreshHeight()
	return group
end

-- Tab membuat halaman dan tombol navigasi di sidebar.
function Tab.new(window, config)
	config = config or {}
	local theme = window.Theme
	local page = make("ScrollingFrame", {
		Name = (config.Name or "Tab") .. " Page",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Visible = false,
	}, window.Content)
	list(page, Enum.FillDirection.Vertical, 12)
	padding(page, 20, 20, 20, 20)

	local tab = setmetatable({
		Window = window,
		Name = config.Name or "Tab",
		Page = page,
		Groups = {},
	}, Tab)

	if window.NavList then
		local navButton = button(window.NavList, tab.Name, theme.Sidebar, theme.Muted)
		navButton.Size = UDim2.new(1, 0, 0, 38)
		navButton.LayoutOrder = #window.Tabs + 1
		navButton.TextXAlignment = Enum.TextXAlignment.Left
		corner(navButton, theme.ControlRadius)
		padding(navButton, 12, 0, 12, 0)
		navButton.MouseEnter:Connect(function()
			if window.CurrentTab ~= tab then
				TweenService:Create(navButton, TweenInfo.new(0.12), {
					BackgroundColor3 = theme.Control,
					BackgroundTransparency = 0,
				}):Play()
			end
		end)
		navButton.MouseLeave:Connect(function()
			if window.CurrentTab ~= tab then
				TweenService:Create(navButton, TweenInfo.new(0.12), {
					BackgroundTransparency = 1,
				}):Play()
			end
		end)
		navButton.MouseButton1Click:Connect(function()
			tab:Select()
		end)
		tab.Button = navButton
	end

	function tab:Select()
		self.Window.CurrentTab = self
		for _, other in ipairs(self.Window.Tabs) do
			other.Page.Visible = other == self
			if other.Button then
				local active = other == self
				other.Button.BackgroundColor3 = active and self.Window.Theme.Accent or self.Window.Theme.Sidebar
				other.Button.BackgroundTransparency = active and self.Window.Theme.AccentSoftTransparency or 1
				other.Button.TextColor3 = active and self.Window.Theme.Text or self.Window.Theme.Muted
			end
		end
	end

	function tab:AddGroup(groupConfig)
		local group = Group.new(self.Window, self, groupConfig)
		table.insert(self.Groups, group)
		return group
	end

	return tab
end

-- Window adalah shell: topbar, sidebar, content, drag, minimize, maximize, close.
function Window.new(library, parent, config)
	config = config or {}
	local theme = getDesign(config.Design)
	local gui = resolveGui(parent)
	local size = config.Size or UDim2.fromOffset(980, 620)
	local position = config.Position or UDim2.new(0.5, 0, 0.5, 0)
	local showSidebar = config.Sidebar ~= false

	local root = make("Frame", {
		Name = "Window",
		Size = size,
		Position = position,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = theme.Surface,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Visible = false,
	}, gui)
	corner(root, theme.Radius)
	stroke(root, theme.Border, theme.BorderTransparency)

	local topbar = make("Frame", {
		Name = "Topbar",
		Size = UDim2.new(1, 0, 0, 64),
		BackgroundColor3 = theme.Sidebar,
		BorderSizePixel = 0,
	}, root)
	corner(topbar, theme.Radius)
	make("Frame", {
		Name = "TopbarSquare",
		Size = UDim2.new(1, 0, 0, theme.Radius),
		Position = UDim2.new(0, 0, 1, -theme.Radius),
		BackgroundColor3 = theme.Sidebar,
		BorderSizePixel = 0,
	}, topbar)

	local titleRightPadding = config.ShowOnline == false and 160 or 300
	local title = label(topbar, config.Title or "LibraryV2", 18, theme.Text, Enum.Font.GothamBold)
	title.Name = "Title"
	title.Size = UDim2.new(1, -titleRightPadding, 0, 24)
	title.Position = UDim2.new(0, 20, 0, 10)
	local subtitle = label(topbar, config.Subtitle or "", 11, theme.Muted)
	subtitle.Name = "Subtitle"
	subtitle.Size = UDim2.new(1, -titleRightPadding, 0, 18)
	subtitle.Position = UDim2.new(0, 20, 0, 36)

	if config.ShowOnline ~= false then
		local online = make("Frame", {
			Name = "Online",
			Size = UDim2.new(0, 86, 0, 28),
			Position = UDim2.new(1, -270, 0.5, -14),
			BackgroundColor3 = theme.Control,
			BorderSizePixel = 0,
		}, topbar)
		corner(online, theme.ControlRadius)
		local dot = make("Frame", {
			Size = UDim2.new(0, 8, 0, 8),
			Position = UDim2.new(0, 10, 0.5, -4),
			BackgroundColor3 = theme.Success,
			BorderSizePixel = 0,
		}, online)
		corner(dot, 4)
		local onlineLabel = label(online, "Online", 12, theme.Text)
		onlineLabel.Size = UDim2.new(1, -34, 1, 0)
		onlineLabel.Position = UDim2.new(0, 24, 0, 0)
	end

	local windowButtons = make("Frame", {
		Name = "WindowButtons",
		Size = UDim2.new(0, 126, 0, 32),
		Position = UDim2.new(1, -142, 0.5, -16),
		BackgroundTransparency = 1,
	}, topbar)
	list(windowButtons, Enum.FillDirection.Horizontal, 6)

	local function windowButton(name, glyph, isClose)
		local item = button(windowButtons, glyph, theme.Control, theme.Muted, 14)
		item.Name = name
		item.Size = UDim2.new(0, 38, 0, 32)
		corner(item, theme.ControlRadius)
		item.MouseEnter:Connect(function()
			TweenService:Create(item, TweenInfo.new(0.12), {
				BackgroundColor3 = isClose and theme.Danger or theme.Hover,
				TextColor3 = isClose and Color3.fromRGB(255, 255, 255) or theme.Text,
			}):Play()
		end)
		item.MouseLeave:Connect(function()
			TweenService:Create(item, TweenInfo.new(0.12), {
				BackgroundColor3 = theme.Control,
				TextColor3 = theme.Muted,
			}):Play()
		end)
		return item
	end

	local minimizeButton = windowButton("Minimize", "-", false)
	local maximizeButton = windowButton("Maximize", "[]", false)
	local closeButton = windowButton("Close", "X", true)

	local body = make("Frame", {
		Name = "Body",
		Size = UDim2.new(1, 0, 1, -64),
		Position = UDim2.new(0, 0, 0, 64),
		BackgroundTransparency = 1,
	}, root)

	local navList
	if showSidebar then
		local sidebar = make("Frame", {
			Name = "Sidebar",
			Size = UDim2.new(0, 224, 1, 0),
			BackgroundColor3 = theme.Sidebar,
			BorderSizePixel = 0,
		}, body)
		stroke(sidebar, theme.Border, theme.BorderTransparency)
		local logo = make("TextLabel", {
			Name = "Logo",
			Size = UDim2.new(0, 36, 0, 36),
			Position = UDim2.new(0, 12, 0, 12),
			BackgroundColor3 = theme.Accent,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			Text = "L",
			TextSize = 21,
			TextColor3 = Color3.fromRGB(255, 255, 255),
		}, sidebar)
		corner(logo, theme.ControlRadius)
		local brand = label(sidebar, "LUNEX", 16, theme.Text, Enum.Font.GothamBold)
		brand.Size = UDim2.new(1, -64, 0, 22)
		brand.Position = UDim2.new(0, 58, 0, 12)
		local brandSub = label(sidebar, "SCRIPT HUB", 9, theme.Muted)
		brandSub.Size = UDim2.new(1, -64, 0, 16)
		brandSub.Position = UDim2.new(0, 58, 0, 34)

		local search = make("TextBox", {
			Name = "Search",
			Size = UDim2.new(1, -24, 0, 34),
			Position = UDim2.new(0, 12, 0, 64),
			BackgroundColor3 = theme.Control,
			BorderSizePixel = 0,
			Font = Enum.Font.Gotham,
			Text = "",
			PlaceholderText = "Search...",
			TextColor3 = theme.Text,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, sidebar)
		corner(search, theme.ControlRadius)
		padding(search, 10, 0, 10, 0)

		navList = make("Frame", {
			Name = "NavList",
			Size = UDim2.new(1, -24, 1, -224),
			Position = UDim2.new(0, 12, 0, 116),
			BackgroundTransparency = 1,
		}, sidebar)
		list(navList, Enum.FillDirection.Vertical, 4)

		local connected = make("Frame", {
			Name = "Connected",
			Size = UDim2.new(1, -24, 0, 58),
			Position = UDim2.new(0, 12, 1, -70),
			BackgroundColor3 = theme.Control,
			BorderSizePixel = 0,
		}, sidebar)
		corner(connected, theme.Radius)
		local connectedTitle = label(connected, "Studio Preview", 12, theme.Text)
		connectedTitle.Size = UDim2.new(1, -24, 0, 20)
		connectedTitle.Position = UDim2.new(0, 12, 0, 8)
		local connectedSub = label(connected, "Rojo > Roblox Studio", 10, theme.Muted)
		connectedSub.Size = UDim2.new(1, -24, 0, 16)
		connectedSub.Position = UDim2.new(0, 12, 0, 30)
	end

	local content = make("Frame", {
		Name = "Content",
		Size = UDim2.new(1, showSidebar and -224 or 0, 1, 0),
		Position = UDim2.new(0, showSidebar and 224 or 0, 0, 0),
		BackgroundColor3 = theme.Background,
		BorderSizePixel = 0,
		ClipsDescendants = true,
	}, body)

	local window = setmetatable({
		Library = library,
		Gui = gui,
		Root = root,
		Topbar = topbar,
		Body = body,
		Content = content,
		NavList = navList,
		Theme = theme,
		Config = config,
		Tabs = {},
		IsOpen = false,
		IsMaximized = false,
		NormalSize = size,
		NormalPosition = position,
		InputConnections = {},
	}, Window)

	function window:AddTab(tabConfig)
		tabConfig = tabConfig or {}
		local tab = Tab.new(self, tabConfig)
		table.insert(self.Tabs, tab)
		if tabConfig.Active or #self.Tabs == 1 then
			tab:Select()
		end
		return tab
	end

	function window:Open()
		self.IsOpen = true
		self.Root.Visible = true
		self.Root.GroupTransparency = 1
		self.Root.Size = scaleSize(self.NormalSize, 0.97)
		TweenService:Create(self.Root, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Size = self.NormalSize,
			GroupTransparency = 0,
		}):Play()
	end

	function window:Close()
		if not self.IsOpen then
			return
		end
		self.IsOpen = false
		self.Root.Visible = false
		if self.Config.OnClose then
			self.Config.OnClose()
		end
	end

	function window:Destroy()
		for _, connection in ipairs(self.InputConnections) do
			connection:Disconnect()
		end
		self.InputConnections = {}
		self.Root:Destroy()
		self.IsOpen = false
	end

	function window:ToggleMaximize()
		if not self.IsMaximized then
			self.NormalSize = self.Root.Size
			self.NormalPosition = self.Root.Position
			self.IsMaximized = true
			TweenService:Create(self.Root, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				Size = UDim2.new(1, -16, 1, -16),
				Position = UDim2.new(0.5, 0, 0.5, 0),
			}):Play()
		else
			self.IsMaximized = false
			TweenService:Create(self.Root, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				Size = self.NormalSize,
				Position = self.NormalPosition,
			}):Play()
		end
	end

	local dragging = false
	local dragStart
	local dragPosition
	table.insert(window.InputConnections, topbar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 and not window.IsMaximized then
			dragging = true
			dragStart = input.Position
			dragPosition = root.Position
		end
	end))
	table.insert(window.InputConnections, UserInputService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement and dragStart and dragPosition then
			local delta = input.Position - dragStart
			root.Position = UDim2.new(
				dragPosition.X.Scale,
				dragPosition.X.Offset + delta.X,
				dragPosition.Y.Scale,
				dragPosition.Y.Offset + delta.Y
			)
		end
	end))
	table.insert(window.InputConnections, UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
			dragStart = nil
			dragPosition = nil
		end
	end))

	minimizeButton.MouseButton1Click:Connect(function()
		window:Close()
	end)
	maximizeButton.MouseButton1Click:Connect(function()
		window:ToggleMaximize()
	end)
	closeButton.MouseButton1Click:Connect(function()
		window:Close()
	end)

	window:Open()
	return window
end

function LibraryV2:CreateWindow(parent, config)
	return Window.new(self, parent, config)
end

-- Preview dummy: hanya tab, group, dan toggle. Fitur lain ditambahkan satu per satu di file ini.
function LibraryV2:CreatePreview(parent, designId, onClose)
	local gui = resolveGui(parent)
	local design = getDesign(designId)
	local window = self:CreateWindow(gui, {
		Title = "Christmas Event",
		Subtitle = "Manage Christmas event features",
		Design = design,
		Size = UDim2.fromOffset(980, 620),
		ShowOnline = true,
		Sidebar = design.Layout ~= "minimal",
		OnClose = onClose,
	})

	local christmas = window:AddTab({ Name = "Christmas", Active = true })
	if design.Layout == "hero" then
		local banner = make("Frame", {
			Name = "HeroBanner",
			Size = UDim2.new(1, 0, 0, 100),
			BackgroundColor3 = design.Accent,
			BackgroundTransparency = 0.72,
			BorderSizePixel = 0,
		}, christmas.Page)
		banner.LayoutOrder = 0
		corner(banner, design.Radius)
		local bannerTitle = label(banner, "LUNEX Script Hub", 24, design.Text, Enum.Font.GothamBold)
		bannerTitle.Size = UDim2.new(1, -32, 0, 32)
		bannerTitle.Position = UDim2.fromOffset(16, 18)
		local bannerSub = label(banner, "The best script hub for your Roblox experience.", 12, design.Muted)
		bannerSub.Size = UDim2.new(1, -32, 0, 20)
		bannerSub.Position = UDim2.fromOffset(16, 54)
	elseif design.Layout == "floating" then
		local pill = make("Frame", {
			Name = "FloatingStatus",
			Size = UDim2.fromOffset(240, 36),
			Position = UDim2.new(0.5, -120, 1, -48),
			BackgroundColor3 = design.Control,
			BorderSizePixel = 0,
		}, window.Root)
		corner(pill, 18)
		stroke(pill, design.Border, design.BorderTransparency)
		local status = label(pill, "Player  |  60 FPS  |  24 ms", 12, design.Text)
		status.Size = UDim2.new(1, -24, 1, 0)
		status.Position = UDim2.fromOffset(12, 0)
	end
	local giftBoxes = christmas:AddGroup({
		Title = "Gift Boxes",
		Subtitle = "Collect and manage gift boxes",
		Icon = "G",
	})
	giftBoxes:AddToggle({ Name = "Auto Gift Box", Description = "Breaks boxes, beats thieves" })
	giftBoxes:AddToggle({ Name = "Ignore Mobs", Description = "Only break boxes, no fighting" })
	giftBoxes:AddToggle({ Name = "ESP Gift Box", Description = "Shows where the gift boxes are" })

	local deliveries = christmas:AddGroup({
		Title = "Santa Deliveries",
		Subtitle = "Deliver gifts to earn Candy",
		Icon = "S",
	})
	deliveries:AddToggle({ Name = "Auto Deliver Gifts", Description = "Earns Candy" })
	deliveries:AddToggle({ Name = "Restock With Stockings", Description = "Uses 10 Stockings" })

	local presents = christmas:AddGroup({
		Title = "Christmas Present",
		Subtitle = "Collect Christmas presents",
		Icon = "P",
	})
	presents:AddToggle({ Name = "Auto Christmas Present", Description = "Every hour, on Candy Cane Island" })

	local general = window:AddTab({ Name = "General" })
	local generalGroup = general:AddGroup({
		Title = "General Settings",
		Subtitle = "Dummy preview untuk LibraryV2",
		Icon = "G",
	})
	generalGroup:AddToggle({ Name = "Dark Mode", Description = "Preview tema gelap", Value = true })
	generalGroup:AddToggle({ Name = "Blur Effect", Description = "Preview efek blur" })

	return window
end

-- Mini window untuk gallery referensi. Ini bukan web preview; semuanya Instance Roblox.
local function makeThumbnail(parent, design, width, height)
	local root = make("Frame", {
		Size = UDim2.fromOffset(width, height),
		BackgroundColor3 = design.Surface,
		BorderSizePixel = 0,
		ClipsDescendants = true,
	}, parent)
	corner(root, 6)
	stroke(root, design.Border, design.BorderTransparency)

	local top = make("Frame", {
		Size = UDim2.new(1, 0, 0, 14),
		BackgroundColor3 = design.Sidebar,
		BorderSizePixel = 0,
	}, root)
	local brand = make("Frame", {
		Size = UDim2.fromOffset(18, 4),
		Position = UDim2.fromOffset(6, 5),
		BackgroundColor3 = design.Accent,
		BorderSizePixel = 0,
	}, top)
	corner(brand, 2)

	local layout = design.Layout or "sidebar"
	if layout == "hero" then
		local hero = make("Frame", {
			Size = UDim2.fromOffset(width - 12, 32),
			Position = UDim2.fromOffset(6, 20),
			BackgroundColor3 = design.Accent,
			BackgroundTransparency = 0.25,
			BorderSizePixel = 0,
		}, root)
		corner(hero, 4)
		local heroTitle = make("Frame", {
			Size = UDim2.fromOffset(70, 5),
			Position = UDim2.fromOffset(10, 9),
			BackgroundColor3 = design.Text,
			BorderSizePixel = 0,
		}, hero)
		corner(heroTitle, 2)
		local heroSub = make("Frame", {
			Size = UDim2.fromOffset(42, 3),
			Position = UDim2.fromOffset(10, 19),
			BackgroundColor3 = design.Text,
			BackgroundTransparency = 0.5,
			BorderSizePixel = 0,
		}, hero)
		for i = 1, 3 do
			local cardWidth = (width - 24) / 3
			local card = make("Frame", {
				Size = UDim2.fromOffset(cardWidth, 22),
				Position = UDim2.fromOffset(6 + (i - 1) * (cardWidth + 6), 58),
				BackgroundColor3 = design.Card,
				BorderSizePixel = 0,
			}, root)
			corner(card, 3)
		end
	elseif layout == "minimal" then
		for i = 1, 3 do
			local row = make("Frame", {
				Size = UDim2.fromOffset(width - 12, 14),
				Position = UDim2.fromOffset(6, 20 + (i - 1) * 20),
				BackgroundColor3 = design.Card,
				BorderSizePixel = 0,
			}, root)
			corner(row, 3)
			local line = make("Frame", {
				Size = UDim2.fromOffset(60 + i * 8, 3),
				Position = UDim2.fromOffset(8, 5),
				BackgroundColor3 = i == 1 and design.Accent or design.Muted,
				BorderSizePixel = 0,
			}, row)
			corner(line, 1)
		end
	else
		local sidebarWidth = 42
		local side = make("Frame", {
			Size = UDim2.fromOffset(sidebarWidth, height - 14),
			Position = UDim2.fromOffset(0, 14),
			BackgroundColor3 = design.Sidebar,
			BorderSizePixel = 0,
		}, root)
		for i = 1, 3 do
			local nav = make("Frame", {
				Size = UDim2.fromOffset(24, 4),
				Position = UDim2.fromOffset(9, 10 + (i - 1) * 12),
				BackgroundColor3 = i == 1 and design.Accent or design.Control,
				BorderSizePixel = 0,
			}, side)
			corner(nav, 2)
		end

		local contentX = sidebarWidth + 6
		local contentWidth = width - contentX - 6
		local rightWidth = layout == "split" and 48 or 0
		local cardsWidth = contentWidth - rightWidth - (rightWidth > 0 and 6 or 0)
		for i = 1, 4 do
			local column = (i - 1) % 2
			local row = math.floor((i - 1) / 2)
			local cardWidth = (cardsWidth - 6) / 2
			local card = make("Frame", {
				Size = UDim2.fromOffset(cardWidth, 22),
				Position = UDim2.fromOffset(contentX + column * (cardWidth + 6), 20 + row * 28),
				BackgroundColor3 = design.Card,
				BorderSizePixel = 0,
			}, root)
			corner(card, 3)
			local line = make("Frame", {
				Size = UDim2.fromOffset(math.max(cardWidth - 12, 8), 3),
				Position = UDim2.fromOffset(6, 7),
				BackgroundColor3 = i == 1 and design.Accent or design.Muted,
				BackgroundTransparency = i == 1 and 0.2 or 0.5,
				BorderSizePixel = 0,
			}, card)
			corner(line, 1)
		end

		if rightWidth > 0 then
			local right = make("Frame", {
				Size = UDim2.fromOffset(rightWidth, height - 34),
				Position = UDim2.fromOffset(width - rightWidth - 6, 20),
				BackgroundColor3 = design.Card,
				BorderSizePixel = 0,
			}, root)
			corner(right, 3)
		end
		if layout == "floating" then
			local pill = make("Frame", {
				Size = UDim2.fromOffset(70, 10),
				Position = UDim2.fromOffset((width - 70) / 2, height - 12),
				BackgroundColor3 = design.Control,
				BorderSizePixel = 0,
			}, root)
			corner(pill, 5)
		end
	end

	return root
end

-- Admin Panel adalah gallery pemilih banyak referensi window LibraryV2.
function LibraryV2:CreateAdminPanel(parent)
	local gui = resolveGui(parent)
	local selected = "dark"
	local previewWindow
	local cards = {}
	local selectDesign

	local admin = self:CreateWindow(gui, {
		Title = "LibraryV2 / Window Designer",
		Subtitle = "Pilih referensi window 01-10 untuk LibraryV2",
		Design = "mica",
		Size = UDim2.fromOffset(1100, 720),
		Sidebar = false,
		ShowOnline = false,
	})

	padding(admin.Content, 20, 20, 20, 20)
	list(admin.Content, Enum.FillDirection.Vertical, 12)

	local heading = label(admin.Content, "WINDOW REFERENCES", 11, admin.Theme.Muted)
	heading.Size = UDim2.new(1, 0, 0, 20)
	heading.LayoutOrder = 1
	local subheading = label(admin.Content, "10 desain window. Klik referensi untuk memilih.", 12, admin.Theme.Text)
	subheading.Size = UDim2.new(1, 0, 0, 20)
	subheading.LayoutOrder = 2

	local gallery = make("ScrollingFrame", {
		Name = "DesignGallery",
		Size = UDim2.new(1, 0, 0, 390),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		CanvasSize = UDim2.new(0, 0, 0, 1200),
	}, admin.Content)
	gallery.LayoutOrder = 3
	padding(gallery, 4, 4, 4, 4)
	make("UIGridLayout", {
		CellSize = UDim2.fromOffset(240, 160),
		CellPadding = UDim2.fromOffset(12, 12),
		FillDirection = Enum.FillDirection.Horizontal,
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Top,
	}, gallery)

	for index, id in ipairs(self.DesignOrder) do
		local design = Designs[id]
		local card = button(gallery, "", admin.Theme.Card, admin.Theme.Text)
		card.Size = UDim2.fromOffset(240, 160)
		card.LayoutOrder = index
		corner(card, 10)
		local cardStroke = stroke(card, admin.Theme.Border, admin.Theme.BorderTransparency)

		local thumbnail = makeThumbnail(card, design, 220, 90)
		thumbnail.Position = UDim2.fromOffset(10, 10)
		local number = label(card, string.format("%02d", index), 11, admin.Theme.AccentHover, Enum.Font.GothamBold)
		number.Size = UDim2.fromOffset(30, 18)
		number.Position = UDim2.fromOffset(10, 104)
		local name = label(card, design.Name, 13, admin.Theme.Text, Enum.Font.GothamBold)
		name.Size = UDim2.fromOffset(188, 20)
		name.Position = UDim2.fromOffset(42, 104)
		local description = label(card, design.Description, 10, admin.Theme.Muted)
		description.Size = UDim2.fromOffset(220, 18)
		description.Position = UDim2.fromOffset(10, 128)

		table.insert(cards, { Id = id, Button = card, Stroke = cardStroke })
		card.MouseButton1Click:Connect(function()
			if selectDesign then
				selectDesign(id)
			end
		end)
	end

	local detail = label(admin.Content, "", 12, admin.Theme.Muted)
	detail.Size = UDim2.new(1, 0, 0, 20)
	detail.LayoutOrder = 4

	local previewButton = button(admin.Content, "Preview Window", admin.Theme.Accent, Color3.fromRGB(255, 255, 255), 14)
	previewButton.Size = UDim2.new(1, 0, 0, 42)
	previewButton.LayoutOrder = 5
	corner(previewButton, admin.Theme.ControlRadius)

	local printButton = button(admin.Content, "Print Config", admin.Theme.Control, admin.Theme.Text, 13)
	printButton.Size = UDim2.new(1, 0, 0, 38)
	printButton.LayoutOrder = 6
	corner(printButton, admin.Theme.ControlRadius)

	selectDesign = function(id)
		selected = id
		for _, item in ipairs(cards) do
			local active = item.Id == id
			item.Button.BackgroundColor3 = active and admin.Theme.Accent or admin.Theme.Card
			item.Button.BackgroundTransparency = active and 0.86 or 0
			item.Stroke.Color = active and admin.Theme.AccentHover or admin.Theme.Border
			item.Stroke.Transparency = active and 0.25 or admin.Theme.BorderTransparency
			item.Stroke.Thickness = active and 2 or 1
		end
		local design = Designs[id]
		detail.Text = string.format("Terpilih: %s [%s] - %s", design.Name, id, design.Description)
	end

	previewButton.MouseButton1Click:Connect(function()
		if previewWindow then
			previewWindow:Destroy()
		end
		admin:Close()
		previewWindow = self:CreatePreview(gui, selected, function()
			admin:Open()
		end)
	end)

	printButton.MouseButton1Click:Connect(function()
		local design = Designs[selected]
		print("[LibraryV2] Selected window: " .. design.Name .. " (" .. selected .. ")")
	end)

	selectDesign(selected)
	return admin
end

return LibraryV2
