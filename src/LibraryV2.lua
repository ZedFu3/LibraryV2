-- LibraryV2
-- Remaster UI dengan referensi Arvyn: navy gelap, accent biru muda,
-- radius lembut, gradient halus, dan spacing yang lebih rapat.
-- Tidak memakai license, ads, telemetry, atau fungsi khusus executor.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LibraryV2 = {}
LibraryV2.__index = LibraryV2
LibraryV2.Version = "2.0.0"

local Theme = {
	Background = Color3.fromRGB(5, 8, 12),
	Window = Color3.fromRGB(9, 12, 17),
	Panel = Color3.fromRGB(14, 19, 26),
	Card = Color3.fromRGB(25, 32, 43),
	CardHover = Color3.fromRGB(32, 41, 55),
	Stroke = Color3.fromRGB(30, 38, 50),
	StrokeHover = Color3.fromRGB(78, 104, 138),
	Accent = Color3.fromRGB(150, 205, 255),
	AccentLight = Color3.fromRGB(200, 230, 255),
	AccentDark = Color3.fromRGB(8, 16, 28),
	Text = Color3.fromRGB(238, 243, 250),
	Muted = Color3.fromRGB(120, 134, 154),
	Dim = Color3.fromRGB(76, 90, 110),
	Success = Color3.fromRGB(84, 214, 156),
	Warning = Color3.fromRGB(251, 191, 36),
	Error = Color3.fromRGB(255, 96, 112),
}
LibraryV2.Theme = Theme

local function new(className, properties, parent)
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
	return new("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
end

local function stroke(parent, color, transparency)
	return new("UIStroke", {
		Color = color or Theme.Stroke,
		Transparency = transparency or 0,
		Thickness = 1,
	}, parent)
end

local function gradient(parent, first, second, rotation)
	return new("UIGradient", {
		Color = ColorSequence.new(first, second),
		Rotation = rotation or 0,
	}, parent)
end

local function list(parent, direction, padding)
	return new("UIListLayout", {
		FillDirection = direction or Enum.FillDirection.Vertical,
		Padding = UDim.new(0, padding or 0),
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Top,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
	}, parent)
end

local function padding(parent, left, top, right, bottom)
	return new("UIPadding", {
		PaddingLeft = UDim.new(0, left or 0),
		PaddingTop = UDim.new(0, top or 0),
		PaddingRight = UDim.new(0, right or 0),
		PaddingBottom = UDim.new(0, bottom or 0),
	}, parent)
end

local function text(parent, value, size, color, font)
	return new("TextLabel", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Font = font or Enum.Font.Gotham,
		Text = value or "",
		TextSize = size or 12,
		TextColor3 = color or Theme.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, parent)
end

local function button(parent, value, background, color, size)
	return new("TextButton", {
		AutoButtonColor = false,
		BackgroundColor3 = background or Theme.Card,
		BorderSizePixel = 0,
		Font = Enum.Font.Gotham,
		Text = value or "",
		TextSize = size or 12,
		TextColor3 = color or Theme.Text,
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

	local playerGui = parent
	if not playerGui then
		local player = Players.LocalPlayer
		if player then
			playerGui = player:WaitForChild("PlayerGui")
		end
	end

	-- Create() boleh dipanggil lebih dari satu kali tanpa menumpuk ScreenGui.
	if playerGui then
		local oldGui = playerGui:FindFirstChild("LibraryV2Gui")
		if oldGui then
			oldGui:Destroy()
		end
	end

	return new("ScreenGui", {
		Name = "LibraryV2Gui",
		ResetOnSpawn = false,
		IgnoreGuiInset = false,
		DisplayOrder = 9999,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, playerGui)
end

local Window = {}
Window.__index = Window
local Tab = {}
Tab.__index = Tab
local Group = {}
Group.__index = Group

-- Group/card dengan toggle. Ukuran group mengikuti jumlah row.
function Group.new(window, tab, config)
	config = config or {}
	local frame = new("Frame", {
		Name = config.Title or "Group",
		Size = UDim2.new(1, 0, 0, 68),
		BackgroundColor3 = Theme.Card,
		BorderSizePixel = 0,
		ClipsDescendants = true,
	}, tab.Page)
	frame.LayoutOrder = config.LayoutOrder or (#tab.Groups + 1)
	corner(frame, 12)
	stroke(frame, Theme.Stroke, 0.25)

	local header = new("Frame", {
		Name = "Header",
		Size = UDim2.new(1, 0, 0, 52),
		BackgroundTransparency = 1,
	}, frame)
	local icon = new("TextLabel", {
		Name = "Icon",
		Size = UDim2.fromOffset(32, 32),
		Position = UDim2.fromOffset(14, 10),
		BackgroundColor3 = Theme.Accent,
		BackgroundTransparency = 0.82,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = config.Icon or "L",
		TextSize = 14,
		TextColor3 = Theme.AccentLight,
	}, header)
	corner(icon, 9)
	gradient(icon, Theme.AccentLight, Theme.Accent, 90)

	local title = text(header, config.Title or "Group", 14, Theme.Text, Enum.Font.GothamBold)
	title.Size = UDim2.new(1, -82, 0, 20)
	title.Position = UDim2.fromOffset(58, 8)
	local subtitle = text(header, config.Subtitle or "", 10, Theme.Muted)
	subtitle.Size = UDim2.new(1, -82, 0, 16)
	subtitle.Position = UDim2.fromOffset(58, 29)

	local body = new("Frame", {
		Name = "Body",
		Size = UDim2.new(1, 0, 1, -52),
		Position = UDim2.fromOffset(0, 52),
		BackgroundTransparency = 1,
	}, frame)
	list(body, Enum.FillDirection.Vertical, 6)
	padding(body, 12, 8, 12, 8)

	local group = setmetatable({
		Frame = frame,
		Body = body,
		Window = window,
		Tab = tab,
		Rows = {},
	}, Group)

	function group:RefreshHeight()
		local count = #self.Rows
		local height = 52 + 16 + (count * 38) + (math.max(count - 1, 0) * 6)
		self.Frame.Size = UDim2.new(1, 0, 0, height)
		self.Body.Size = UDim2.new(1, 0, 1, -52)
	end

	function group:AddToggle(toggleConfig)
		toggleConfig = toggleConfig or {}
		local row = button(self.Body, "", Theme.Panel, Theme.Text)
		row.Name = toggleConfig.Name or "Toggle"
		row.Size = UDim2.new(1, 0, 0, 38)
		row.LayoutOrder = #self.Rows + 1
		corner(row, 9)
		stroke(row, Theme.Stroke, 0.45)
		row.MouseEnter:Connect(function()
			TweenService:Create(row, TweenInfo.new(0.15), {
				BackgroundColor3 = Theme.CardHover,
			}):Play()
		end)
		row.MouseLeave:Connect(function()
			TweenService:Create(row, TweenInfo.new(0.15), {
				BackgroundColor3 = Theme.Panel,
			}):Play()
		end)

		local nameLabel = text(row, toggleConfig.Name or "Toggle", 12, Theme.Text)
		nameLabel.Size = UDim2.new(1, -100, 0, 16)
		nameLabel.Position = UDim2.fromOffset(12, 5)
		local description = text(row, toggleConfig.Description or "", 9, Theme.Muted)
		description.Size = UDim2.new(1, -100, 0, 14)
		description.Position = UDim2.fromOffset(12, 21)

		local switch = button(row, "", Theme.StrokeHover, Theme.Text)
		switch.Name = "Switch"
		switch.Size = UDim2.fromOffset(40, 22)
		switch.Position = UDim2.new(1, -52, 0, 8)
		corner(switch, 11)
		local knob = new("Frame", {
			Name = "Knob",
			Size = UDim2.fromOffset(16, 16),
			Position = UDim2.fromOffset(3, 3),
			BackgroundColor3 = Theme.Text,
			BorderSizePixel = 0,
		}, switch)
		corner(knob, 8)

		local toggle = {
			Value = not not toggleConfig.Value,
			Row = row,
			Switch = switch,
			Knob = knob,
		}
		switch.BackgroundColor3 = toggle.Value and Theme.Accent or Theme.StrokeHover
		knob.Position = UDim2.fromOffset(toggle.Value and 21 or 3, 3)

		function toggle:SetValue(value)
			self.Value = not not value
			TweenService:Create(self.Knob, TweenInfo.new(0.16), {
				Position = UDim2.fromOffset(self.Value and 21 or 3, 3),
			}):Play()
			TweenService:Create(self.Switch, TweenInfo.new(0.16), {
				BackgroundColor3 = self.Value and Theme.Accent or Theme.StrokeHover,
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

-- Tab membuat halaman scroll dan tombol navigasi.
function Tab.new(window, config)
	config = config or {}
	local page = new("ScrollingFrame", {
		Name = (config.Name or "Tab") .. " Page",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		ScrollBarImageColor3 = Theme.Accent,
		ScrollBarImageTransparency = 0.35,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Visible = false,
	}, window.Content)
	list(page, Enum.FillDirection.Vertical, 10)
	padding(page, 16, 16, 16, 16)

	local tab = setmetatable({
		Window = window,
		Name = config.Name or "Tab",
		Page = page,
		Groups = {},
	}, Tab)

	if window.NavList then
		local navButton = button(window.NavList, tab.Name, Theme.Panel, Theme.Muted)
		navButton.Size = UDim2.new(1, 0, 0, 36)
		navButton.LayoutOrder = #window.Tabs + 1
		navButton.TextXAlignment = Enum.TextXAlignment.Left
		corner(navButton, 9)
		padding(navButton, 12, 0, 12, 0)
		navButton.MouseEnter:Connect(function()
			if window.CurrentTab ~= tab then
				TweenService:Create(navButton, TweenInfo.new(0.15), {
					BackgroundColor3 = Theme.Card,
					BackgroundTransparency = 0,
				}):Play()
			end
		end)
		navButton.MouseLeave:Connect(function()
			if window.CurrentTab ~= tab then
				TweenService:Create(navButton, TweenInfo.new(0.15), {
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
				other.Button.BackgroundColor3 = active and Theme.Accent or Theme.Panel
				other.Button.BackgroundTransparency = active and 0.82 or 1
				other.Button.TextColor3 = active and Theme.AccentLight or Theme.Muted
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

-- Window shell dengan topbar, sidebar, drag, minimize, maximize, dan close.
function Window.new(parent, config)
	config = config or {}
	local gui = resolveGui(parent)
	local size = config.Size or UDim2.fromOffset(800, 540)
	local position = config.Position or UDim2.new(0.5, 0, 0.5, 0)
	local showSidebar = config.Sidebar ~= false

	local root = new("Frame", {
		Name = "Window",
		Size = size,
		Position = position,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Theme.Window,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Visible = false,
	}, gui)
	corner(root, 16)
	stroke(root, Theme.Stroke, 0.15)
	gradient(root, Theme.Window, Theme.Background, 90)

	local topbar = new("Frame", {
		Name = "Topbar",
		Size = UDim2.new(1, 0, 0, 60),
		BackgroundColor3 = Theme.Panel,
		BorderSizePixel = 0,
	}, root)
	corner(topbar, 16)
	new("Frame", {
		Name = "TopbarSquare",
		Size = UDim2.new(1, 0, 0, 16),
		Position = UDim2.new(0, 0, 1, -16),
		BackgroundColor3 = Theme.Panel,
		BorderSizePixel = 0,
	}, topbar)

	local titleRightPadding = 280
	local title = text(topbar, config.Title or "LUNEX Script Hub", 17, Theme.Text, Enum.Font.GothamBold)
	title.Name = "Title"
	title.Size = UDim2.new(1, -titleRightPadding, 0, 22)
	title.Position = UDim2.fromOffset(18, 8)
	local subtitle = text(topbar, config.Subtitle or "", 10, Theme.Muted)
	subtitle.Name = "Subtitle"
	subtitle.Size = UDim2.new(1, -titleRightPadding, 0, 16)
	subtitle.Position = UDim2.fromOffset(18, 32)

	if config.ShowOnline ~= false then
		local online = new("Frame", {
			Name = "Online",
			Size = UDim2.fromOffset(86, 28),
			Position = UDim2.new(1, -250, 0.5, -14),
			BackgroundColor3 = Theme.Card,
			BorderSizePixel = 0,
		}, topbar)
		corner(online, 9)
		stroke(online, Theme.Stroke, 0.25)
		local dot = new("Frame", {
			Size = UDim2.fromOffset(7, 7),
			Position = UDim2.fromOffset(10, 10),
			BackgroundColor3 = Theme.Success,
			BorderSizePixel = 0,
		}, online)
		corner(dot, 4)
		local onlineLabel = text(online, "Online", 11, Theme.Text)
		onlineLabel.Size = UDim2.new(1, -32, 1, 0)
		onlineLabel.Position = UDim2.fromOffset(23, 0)
	end

	local windowButtons = new("Frame", {
		Name = "WindowButtons",
		Size = UDim2.fromOffset(126, 30),
		Position = UDim2.new(1, -142, 0.5, -15),
		BackgroundTransparency = 1,
	}, topbar)
	list(windowButtons, Enum.FillDirection.Horizontal, 6)
	local buttonOrder = 0
	local function windowButton(name, glyph, isClose)
		buttonOrder = buttonOrder + 1
		local item = button(windowButtons, glyph, Theme.Card, Theme.Muted, 13)
		item.Name = name
		item.LayoutOrder = buttonOrder
		item.Size = UDim2.fromOffset(38, 30)
		corner(item, 9)
		item.MouseEnter:Connect(function()
			TweenService:Create(item, TweenInfo.new(0.15), {
				BackgroundColor3 = isClose and Theme.Error or Theme.CardHover,
				TextColor3 = isClose and Color3.fromRGB(255, 255, 255) or Theme.Text,
			}):Play()
		end)
		item.MouseLeave:Connect(function()
			TweenService:Create(item, TweenInfo.new(0.15), {
				BackgroundColor3 = Theme.Card,
				TextColor3 = Theme.Muted,
			}):Play()
		end)
		return item
	end

	local minimizeButton = windowButton("Minimize", "-", false)
	local maximizeButton = windowButton("Maximize", "[]", false)
	local closeButton = windowButton("Close", "X", true)

	local body = new("Frame", {
		Name = "Body",
		Size = UDim2.new(1, 0, 1, -60),
		Position = UDim2.fromOffset(0, 60),
		BackgroundTransparency = 1,
	}, root)

	local navList
	if showSidebar then
		local sidebar = new("Frame", {
			Name = "Sidebar",
			Size = UDim2.fromOffset(190, 0),
			Position = UDim2.fromOffset(0, 0),
			BackgroundColor3 = Theme.Panel,
			BorderSizePixel = 0,
		}, body)
		sidebar.Size = UDim2.new(0, 190, 1, 0)
		stroke(sidebar, Theme.Stroke, 0.35)

		local logo = new("TextLabel", {
			Name = "Logo",
			Size = UDim2.fromOffset(34, 34),
			Position = UDim2.fromOffset(12, 12),
			BackgroundColor3 = Theme.Accent,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			Text = "L",
			TextSize = 19,
			TextColor3 = Theme.AccentDark,
		}, sidebar)
		corner(logo, 10)
		gradient(logo, Theme.AccentLight, Theme.Accent, 90)
		local brand = text(sidebar, "LUNEX", 15, Theme.Text, Enum.Font.GothamBold)
		brand.Size = UDim2.new(1, -58, 0, 20)
		brand.Position = UDim2.fromOffset(54, 12)
		local brandSub = text(sidebar, "SCRIPT HUB", 8, Theme.Muted)
		brandSub.Size = UDim2.new(1, -58, 0, 14)
		brandSub.Position = UDim2.fromOffset(54, 32)

		local search = new("TextBox", {
			Name = "Search",
			Size = UDim2.new(1, -20, 0, 32),
			Position = UDim2.fromOffset(10, 60),
			BackgroundColor3 = Theme.Card,
			BorderSizePixel = 0,
			Font = Enum.Font.Gotham,
			Text = "",
			PlaceholderText = "Search scripts...",
			PlaceholderColor3 = Theme.Dim,
			TextColor3 = Theme.Text,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
		}, sidebar)
		corner(search, 9)
		stroke(search, Theme.Stroke, 0.25)
		padding(search, 10, 0, 10, 0)

		navList = new("Frame", {
			Name = "NavList",
			Size = UDim2.new(1, -20, 1, -190),
			Position = UDim2.fromOffset(10, 104),
			BackgroundTransparency = 1,
		}, sidebar)
		list(navList, Enum.FillDirection.Vertical, 4)

		local connected = new("Frame", {
			Name = "Connected",
			Size = UDim2.new(1, -20, 0, 52),
			Position = UDim2.new(0, 10, 1, -62),
			BackgroundColor3 = Theme.Card,
			BorderSizePixel = 0,
		}, sidebar)
		corner(connected, 10)
		stroke(connected, Theme.Stroke, 0.25)
		local connectedTitle = text(connected, "Connected", 11, Theme.Text)
		connectedTitle.Size = UDim2.new(1, -24, 0, 18)
		connectedTitle.Position = UDim2.fromOffset(12, 7)
		local connectedSub = text(connected, "Roblox Studio | v2.0", 9, Theme.Muted)
		connectedSub.Size = UDim2.new(1, -24, 0, 14)
		connectedSub.Position = UDim2.fromOffset(12, 27)
		local connectedDot = new("Frame", {
			Size = UDim2.fromOffset(7, 7),
			Position = UDim2.new(1, -20, 0.5, -3.5),
			BackgroundColor3 = Theme.Success,
			BorderSizePixel = 0,
		}, connected)
		corner(connectedDot, 4)
	end

	local content = new("Frame", {
		Name = "Content",
		Size = UDim2.new(1, showSidebar and -190 or 0, 1, 0),
		Position = UDim2.fromOffset(showSidebar and 190 or 0, 0),
		BackgroundColor3 = Theme.Background,
		BorderSizePixel = 0,
		ClipsDescendants = true,
	}, body)

	local window = setmetatable({
		Gui = gui,
		Root = root,
		Topbar = topbar,
		Body = body,
		Content = content,
		NavList = navList,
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
		self.Root.Size = scaleSize(self.NormalSize, 0.98)
		TweenService:Create(self.Root, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Size = self.NormalSize,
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
	return Window.new(parent, config)
end

-- Entry point yang dipanggil LocalScript. UI dummy sengaja dibuat di library.
function LibraryV2:Create(parent, config)
	config = type(config) == "table" and config or {}
	local window = self:CreateWindow(parent, {
		Title = config.Title or "Christmas Event",
		Subtitle = config.Subtitle or "Manage Christmas event features",
		Size = config.Size or UDim2.fromOffset(800, 540),
	})

	local christmas = window:AddTab({ Name = "Christmas", Active = true })
	local banner = new("Frame", {
		Name = "WelcomeBanner",
		Size = UDim2.new(1, 0, 0, 60),
		BackgroundColor3 = Theme.AccentDark,
		BorderSizePixel = 0,
	}, christmas.Page)
	banner.LayoutOrder = 0
	corner(banner, 12)
	stroke(banner, Theme.Stroke, 0.25)
	gradient(banner, Theme.AccentDark, Theme.Panel, 90)
	local bannerTitle = text(banner, "Welcome to LUNEX", 18, Theme.Text, Enum.Font.GothamBold)
	bannerTitle.Size = UDim2.new(1, -130, 0, 24)
	bannerTitle.Position = UDim2.fromOffset(14, 8)
	local bannerSub = text(banner, "The best script hub for your Roblox experience.", 10, Theme.Muted)
	bannerSub.Size = UDim2.new(1, -130, 0, 16)
	bannerSub.Position = UDim2.fromOffset(14, 34)
	local bannerTag = text(banner, "SCRIPT HUB", 9, Theme.AccentLight, Enum.Font.GothamBold)
	bannerTag.Size = UDim2.fromOffset(90, 18)
	bannerTag.Position = UDim2.new(1, -104, 0.5, -9)
	bannerTag.TextXAlignment = Enum.TextXAlignment.Center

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

	local general = window:AddTab({ Name = "General" })
	local presents = general:AddGroup({
		Title = "Christmas Present",
		Subtitle = "Collect Christmas presents",
		Icon = "P",
	})
	presents:AddToggle({ Name = "Auto Christmas Present", Description = "Every hour, on Candy Cane Island" })
	local settings = general:AddGroup({
		Title = "Appearance",
		Subtitle = "Studio preview settings",
		Icon = "S",
	})
	settings:AddToggle({ Name = "Dark Mode", Description = "Dark navy interface", Value = true })
	settings:AddToggle({ Name = "Blur Effect", Description = "Background blur" })

	return window
end

return LibraryV2
