--!strict
--[[
	LibraryV2 / Config
	Design tokens — satu sumber kebenaran untuk warna, radius, spacing.
	Preview web (preview/style.css) HARUS mirror nilai di sini 1:1.
	Referensi: Windows 11 (Mica/Acrylic) + web modern. Hitam keabuan, bukan ungu total.
]]

export type ColorTokens = {
	Background: Color3,
	Surface0: Color3,
	Surface1: Color3,
	Surface2: Color3,
	Surface3: Color3,
	Border: Color3,
	BorderStrong: Color3,
	TextPrimary: Color3,
	TextSecondary: Color3,
	TextTertiary: Color3,
	Accent: Color3,
	AccentHover: Color3,
	AccentSoft: Color3,
	Success: Color3,
	Warning: Color3,
	Danger: Color3,
}

local Config = {}

Config.Colors = {
	-- Base: hitam keabuan (bukan pure black, bukan ungu)
	Background = Color3.fromRGB(11, 11, 14), -- #0B0B0E
	Surface0 = Color3.fromRGB(16, 16, 20), -- #101014  (window)
	Surface1 = Color3.fromRGB(22, 22, 28), -- #16161C  (sidebar / card)
	Surface2 = Color3.fromRGB(30, 30, 38), -- #1E1E26  (control bg)
	Surface3 = Color3.fromRGB(38, 38, 51), -- #262633  (hover / pressed)

	-- Border: putih transparan tipis ala Windows 11
	Border = Color3.fromRGB(255, 255, 255), -- pakai transparency terpisah
	BorderStrong = Color3.fromRGB(255, 255, 255),

	-- Text
	TextPrimary = Color3.fromRGB(242, 242, 245), -- #F2F2F5
	TextSecondary = Color3.fromRGB(154, 154, 168), -- #9A9AA8
	TextTertiary = Color3.fromRGB(107, 107, 122), -- #6B6B7A

	-- Accent: ungu Lunex, tapi dipakai hemat (bukan di semua tempat)
	Accent = Color3.fromRGB(139, 92, 246), -- #8B5CF6
	AccentHover = Color3.fromRGB(167, 139, 250), -- #A78BFA
	AccentSoft = Color3.fromRGB(139, 92, 246),

	-- Status
	Success = Color3.fromRGB(52, 211, 153), -- #34D399
	Warning = Color3.fromRGB(251, 191, 36), -- #FBBF24
	Danger = Color3.fromRGB(248, 113, 113), -- #F87171
} :: ColorTokens

-- Opacity untuk border & accent-soft (Roblox tidak punya rgba, jadi terpisah)
Config.BorderTransparency = 0.93 -- ~ rgba(255,255,255,0.07)
Config.BorderStrongTransparency = 0.88 -- ~ rgba(255,255,255,0.12)
Config.AccentSoftTransparency = 0.85 -- ~ rgba(139,92,246,0.15)

Config.Radius = {
	Window = 12, -- Windows 11: 8-12. Kita pakai 12 biar modern tapi tidak "bubble"
	Card = 10,
	Control = 8,
	Pill = 999,
	Small = 6,
}

Config.Spacing = {
	XS = 4,
	SM = 8,
	MD = 12,
	LG = 16,
	XL = 24,
	XXL = 32,
}

Config.Size = {
	SidebarWidth = 224,
	TopbarHeight = 64,
	WindowWidth = 980,
	WindowHeight = 620,
	FloatingHeight = 52,
}

Config.Animation = {
	WindowOpenTime = 0.35,
	WindowOpenStyle = Enum.EasingStyle.Quint,
	WindowOpenDirection = Enum.EasingDirection.Out,
	HoverTime = 0.15,
	FloatingTime = 0.3,
}

Config.Font = {
	Title = Enum.Font.GothamBold,
	Heading = Enum.Font.GothamSemibold,
	Body = Enum.Font.Gotham,
	Caption = Enum.Font.Gotham,
}

return Config
