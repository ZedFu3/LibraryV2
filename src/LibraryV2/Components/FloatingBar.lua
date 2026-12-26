--!strict
--[[
	LibraryV2 / Components / FloatingBar
	STEP 1: Floating pill ala macOS — profil player + FPS + Ping.
	Auto-hide: kalau cursor jauh dari pill, dia turun & transparan.
	Kalau cursor dekat / hover, dia muncul lagi. Bukan copy Apple 100%, tapi feel-nya sama.
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Config = require(script.Parent.Parent.Config)

local FloatingBar = {}

function FloatingBar.new(parent: Instance)
	local C = Config.Colors
	local R = Config.Radius
	local S = Config.Size

	local player = Players.LocalPlayer

	local root = Instance.new("Frame")
	root.Name = "FloatingBar"
	root.Size = UDim2.new(0, 340, 0, S.FloatingHeight)
	root.Position = UDim2.new(0.5, 0, 1, -S.FloatingHeight - 16)
	root.AnchorPoint = Vector2.new(0.5, 0)
	root.BackgroundColor3 = C.Surface1
	root.BackgroundTransparency = 0.1
	root.BorderSizePixel = 0
	root.ClipsDescendants = true
	root.Parent = parent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, R.Pill)
	corner.Parent = root

	local stroke = Instance.new("UIStroke")
	stroke.Color = C.Border
	stroke.Transparency = Config.BorderStrongTransparency
	stroke.Thickness = 1
	stroke.Parent = root

	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.Padding = UDim.new(0, Config.Spacing.MD)
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.Parent = root

	local padding = Instance.new("UIPadding")
	padding.PaddingLeft = UDim.new(0, Config.Spacing.LG)
	padding.PaddingRight = UDim.new(0, Config.Spacing.LG)
	padding.Parent = root

	-- Avatar
	local avatar = Instance.new("ImageLabel")
	avatar.Name = "Avatar"
	avatar.Size = UDim2.new(0, 32, 0, 32)
	avatar.BackgroundColor3 = C.Surface3
	avatar.BorderSizePixel = 0
	avatar.Image = if player then Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48) else ""
	avatar.Parent = root
	Instance.new("UICorner", avatar).CornerRadius = UDim.new(0, R.Pill)

	-- Name + status
	local nameLabel = Instance.new("TextLabel")
	nameLabel.Name = "Name"
	nameLabel.Size = UDim2.new(0, 90, 0, 20)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Font = Config.Font.Heading
	nameLabel.TextSize = 13
	nameLabel.TextColor3 = C.TextPrimary
	nameLabel.TextXAlignment = Enum.TextXAlignment.Left
	nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
	nameLabel.Text = if player then player.DisplayName else "Player"
	nameLabel.Parent = root

	local divider = Instance.new("Frame")
	divider.Size = UDim2.new(0, 1, 0, 24)
	divider.BackgroundColor3 = C.Border
	divider.BackgroundTransparency = Config.BorderTransparency
	divider.BorderSizePixel = 0
	divider.Parent = root

	-- FPS
	local fpsLabel = Instance.new("TextLabel")
	fpsLabel.Name = "FPS"
	fpsLabel.Size = UDim2.new(0, 60, 0, 20)
	fpsLabel.BackgroundTransparency = 1
	fpsLabel.Font = Config.Font.Body
	fpsLabel.TextSize = 12
	fpsLabel.TextColor3 = C.Success
	fpsLabel.TextXAlignment = Enum.TextXAlignment.Left
	fpsLabel.Text = "60 FPS"
	fpsLabel.Parent = root

	-- Ping
	local pingLabel = Instance.new("TextLabel")
	pingLabel.Name = "Ping"
	pingLabel.Size = UDim2.new(0, 60, 0, 20)
	pingLabel.BackgroundTransparency = 1
	pingLabel.Font = Config.Font.Body
	pingLabel.TextSize = 12
	pingLabel.TextColor3 = C.TextSecondary
	pingLabel.TextXAlignment = Enum.TextXAlignment.Left
	pingLabel.Text = "0 ms"
	pingLabel.Parent = root

	-- Auto-hide logic
	local visible = true
	local hovered = false
	local HIDDEN_OFFSET = 70 -- px di bawah layar saat hidden

	local function setVisible(v: boolean)
		if visible == v then
			return
		end
		visible = v
		local targetY = if v then -S.FloatingHeight - 16 else HIDDEN_OFFSET
		TweenService:Create(root, TweenInfo.new(Config.Animation.FloatingTime, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Position = UDim2.new(0.5, 0, 1, targetY),
			BackgroundTransparency = if v then 0.1 else 1,
		}):Play()
	end

	root.MouseEnter:Connect(function()
		hovered = true
		setVisible(true)
	end)
	root.MouseLeave:Connect(function()
		hovered = false
	end)

	-- Cek posisi mouse tiap frame: kalau mouse jauh dari area bawah, sembunyi.
	RunService.RenderStepped:Connect(function()
		if hovered then
			return
		end
		local mousePos = UserInputService:GetMouseLocation()
		local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
		local nearBottom = mousePos.Y > viewport.Y - 120
		local nearCenterX = math.abs(mousePos.X - viewport.X / 2) < 220
		setVisible(nearBottom and nearCenterX)
	end)

	-- Update FPS & Ping
	local frames = 0
	local lastTime = os.clock()
	RunService.RenderStepped:Connect(function()
		frames += 1
		local now = os.clock()
		if now - lastTime >= 0.5 then
			local fps = math.floor(frames / (now - lastTime) + 0.5)
			fpsLabel.Text = `{fps} FPS`
			fpsLabel.TextColor3 = if fps >= 50 then C.Success elseif fps >= 30 then C.Warning else C.Danger
			frames = 0
			lastTime = now
		end
	end)

	task.spawn(function()
		while root.Parent do
			local ping = if player then math.floor(player:GetNetworkPing() * 1000) else 0
			pingLabel.Text = `{ping} ms`
			task.wait(1)
		end
	end)

	return {
		Root = root,
		SetVisible = function(_self: any, value: boolean)
			setVisible(value)
		end,
	}
end

return FloatingBar
