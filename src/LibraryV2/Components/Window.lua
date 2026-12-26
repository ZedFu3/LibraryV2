--!strict
--[[
	LibraryV2 / Components / Window
	STEP 1: Shell window saja (drag, minimize, maximize, close, open animation).
	Belum ada Tab / Group / Toggle / Slider — itu step berikutnya, satu per satu.
	Desain: Windows 11 — radius 12, border tipis, surface berlapis, animasi spring.
]]

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Config = require(script.Parent.Parent.Config)

export type WindowConfig = {
	Title: string,
	Subtitle: string?,
	Size: UDim2?,
	Position: UDim2?,
	Draggable: boolean?,
}

local Window = {}

local function create(className: string, props: { [string]: any }, parent: Instance?): Instance
	local inst = Instance.new(className)
	for k, v in props do
		(inst :: any)[k] = v
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function tween(inst: Instance, info: TweenInfo, props: { [string]: any })
	local tw = TweenService:Create(inst, info, props)
	tw:Play()
	return tw
end

function Window.new(parent: Instance, cfg: WindowConfig)
	local C = Config.Colors
	local R = Config.Radius
	local S = Config.Size

	local size = cfg.Size or UDim2.fromOffset(S.WindowWidth, S.WindowHeight)
	-- AnchorPoint adalah 0.5, jadi Position memang titik tengah window.
	local pos = cfg.Position or UDim2.new(0.5, 0, 0.5, 0)

	-- Root
	local root = create("Frame", {
		Name = "Window",
		Size = size,
		Position = pos,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = C.Surface0,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Visible = false,
	}, parent)

	create("UICorner", { CornerRadius = UDim.new(0, R.Window) }, root)
	create("UIStroke", {
		Color = C.Border,
		Transparency = Config.BorderTransparency,
		Thickness = 1,
	}, root)

	-- Topbar
	local topbar = create("Frame", {
		Name = "Topbar",
		Size = UDim2.new(1, 0, 0, S.TopbarHeight),
		BackgroundColor3 = C.Surface1,
		BorderSizePixel = 0,
	}, root)
	create("UICorner", { CornerRadius = UDim.new(0, R.Window) }, topbar)
	-- Tutup radius bawah topbar biar menyatu dengan body
	create("Frame", {
		Name = "TopbarSquare",
		Size = UDim2.new(1, 0, 0, R.Window),
		Position = UDim2.new(0, 0, 1, -R.Window),
		BackgroundColor3 = C.Surface1,
		BorderSizePixel = 0,
	}, topbar)

	local titleLabel = create("TextLabel", {
		Name = "Title",
		Size = UDim2.new(0.5, 0, 1, 0),
		Position = UDim2.new(0, Config.Spacing.XL, 0, 0),
		BackgroundTransparency = 1,
		Font = Config.Font.Title,
		TextSize = 18,
		TextColor3 = C.TextPrimary,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = cfg.Title,
	}, topbar)

	local subtitleLabel = create("TextLabel", {
		Name = "Subtitle",
		Size = UDim2.new(0.5, 0, 0, 16),
		Position = UDim2.new(0, Config.Spacing.XL, 1, -22),
		BackgroundTransparency = 1,
		Font = Config.Font.Body,
		TextSize = 12,
		TextColor3 = C.TextSecondary,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = cfg.Subtitle or "",
	}, topbar)

	-- Window buttons (minimize / maximize / close) — ala Windows 11
	local btnContainer = create("Frame", {
		Name = "WindowButtons",
		Size = UDim2.new(0, 138, 0, 32),
		Position = UDim2.new(1, -Config.Spacing.LG - 138, 0.5, -16),
		BackgroundTransparency = 1,
	}, topbar)
	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 6),
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		VerticalAlignment = Enum.VerticalAlignment.Center,
	}, btnContainer)

	local function makeButton(name: string, glyph: string, isClose: boolean)
		local b = create("TextButton", {
			Name = name,
			Size = UDim2.new(0, 42, 0, 32),
			BackgroundColor3 = C.Surface2,
			BorderSizePixel = 0,
			Font = Config.Font.Body,
			TextSize = 14,
			TextColor3 = C.TextSecondary,
			Text = glyph,
			AutoButtonColor = false,
		}, btnContainer)
		create("UICorner", { CornerRadius = UDim.new(0, R.Control) }, b)
		b.MouseEnter:Connect(function()
			tween(b, TweenInfo.new(Config.Animation.HoverTime), {
				BackgroundColor3 = if isClose then C.Danger else C.Surface3,
				TextColor3 = if isClose then Color3.fromRGB(255, 255, 255) else C.TextPrimary,
			})
		end)
		b.MouseLeave:Connect(function()
			tween(b, TweenInfo.new(Config.Animation.HoverTime), {
				BackgroundColor3 = C.Surface2,
				TextColor3 = C.TextSecondary,
			})
		end)
		return b
	end

	local minimizeBtn = makeButton("Minimize", "—", false)
	local maximizeBtn = makeButton("Maximize", "▢", false)
	local closeBtn = makeButton("Close", "✕", true)

	-- Body (sidebar + content diisi oleh Sidebar / Tab di step berikutnya)
	local body = create("Frame", {
		Name = "Body",
		Size = UDim2.new(1, 0, 1, -S.TopbarHeight),
		Position = UDim2.new(0, 0, 0, S.TopbarHeight),
		BackgroundTransparency = 1,
	}, root)

	-- Drag logic. Position root adalah titik tengah karena AnchorPoint = 0.5.
	local draggable = cfg.Draggable ~= false
	local dragging = false
	local maximized = false
	local dragStart: Vector2? = nil
	local startPos: UDim2? = nil
	local rootTween: any = nil

	local function animateRoot(info: TweenInfo, props: { [string]: any })
		if rootTween then
			rootTween:Cancel()
		end
		rootTween = TweenService:Create(root, info, props)
		rootTween:Play()
		return rootTween
	end

	local function scaleSize(value: UDim2, factor: number): UDim2
		return UDim2.new(
			value.X.Scale * factor,
			value.X.Offset * factor,
			value.Y.Scale * factor,
			value.Y.Offset * factor
		)
	end

	if draggable then
		topbar.InputBegan:Connect(function(input: InputObject)
			if input.UserInputType == Enum.UserInputType.MouseButton1 and not maximized then
				dragging = true
				dragStart = input.Position
				startPos = root.Position
			end
		end)
		UserInputService.InputChanged:Connect(function(input: InputObject)
			if dragging and input.UserInputType == Enum.UserInputType.MouseMovement and dragStart and startPos then
				local delta = input.Position - dragStart
				root.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
		end)
		UserInputService.InputEnded:Connect(function(input: InputObject)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = false
				dragStart = nil
				startPos = nil
			end
		end)
	end

	-- API tumbuh step per step; any di sini agar field baru bisa ditambahkan tanpa memecah strict mode.
	local api: any = {
		Root = root,
		Body = body,
		Topbar = topbar,
		IsOpen = false,
		IsMaximized = false,
		_normalSize = size,
		_normalPosition = pos,
	}

	function api:Open()
		self.IsOpen = true
		-- Simpan target sebelum animasi, supaya close/open cepat tidak kehilangan ukuran.
		local targetSize = root.Size
		local targetPosition = root.Position
		root.Visible = true
		root.GroupTransparency = 1
		root.Size = scaleSize(targetSize, 0.96)
		animateRoot(TweenInfo.new(Config.Animation.WindowOpenTime, Config.Animation.WindowOpenStyle, Config.Animation.WindowOpenDirection), {
			GroupTransparency = 0,
			Size = targetSize,
			Position = targetPosition,
		})
	end

	function api:Close()
		self.IsOpen = false
		local closingTween = animateRoot(TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			GroupTransparency = 1,
		})
		closingTween.Completed:Connect(function()
			-- Callback lama tidak boleh menutup window yang sudah dibuka lagi.
			if not self.IsOpen then
				root.Visible = false
			end
		end)
	end

	function api:ToggleMaximize()
		if not maximized then
			self._normalSize = root.Size
			self._normalPosition = root.Position
			maximized = true
			self.IsMaximized = true
			animateRoot(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				Size = UDim2.new(1, -16, 1, -16),
				Position = UDim2.new(0.5, 0, 0.5, 0),
			})
		else
			maximized = false
			self.IsMaximized = false
			animateRoot(TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				Size = self._normalSize,
				Position = self._normalPosition,
			})
		end
	end

	minimizeBtn.MouseButton1Click:Connect(function()
		-- Step 1: minimize = close dulu. Nanti diganti minimize ke floating bar.
		api:Close()
	end)
	maximizeBtn.MouseButton1Click:Connect(function()
		api:ToggleMaximize()
	end)
	closeBtn.MouseButton1Click:Connect(function()
		api:Close()
	end)

	return api
end

return Window
