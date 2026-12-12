local GameId = game.GameId
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local CoreGui = game:GetService("CoreGui")
local Debris = game:GetService("Debris")
local StarterGui = game:GetService("StarterGui")
local ContentProvider = game:GetService("ContentProvider")

repeat task.wait() until game:IsLoaded() and Players.LocalPlayer

plr = Players.LocalPlayer

for _, gui in ipairs(CoreGui:GetChildren()) do
	if gui:IsA("ScreenGui") and (gui.Name:lower():find("key") or gui.Name:lower():find("hoho") or gui:FindFirstChild("GET_KEY", true)) then
		pcall(function() gui:Destroy() end)
	end
end

local isSupport = nil
local GameList = {
	[994732206] = "e4aedc7ccd2bacd83555baa884f3d4b1", -- Blox Fruit
	[7018190066] = "bf149e75708e91ad902bd72e408fae02", -- Dead Rails
	[383310974] = "b83e9255dc81e9392da975a89d26e363", -- Adopt Me
	[4777817887] = "35ad587b07c00b82c218fcf0e55eeea6", -- Blade Ball
	[5477548919] = "0a9bfef9eb03d0cb17dd85451e4be696", -- Honkai Star Rail Simulator
	[5750914919] = "b94343ca266a778e5da8d72e92d4aab5", -- Fisch
	[3359505957] = "095fbd843016a7af1d3a9ee88714c64a", -- Collect All Pets
	[6167925365] = "e220573a9f986e150c6af8d4d1fb9b7c", -- Cong Dong Viet Nam
	[5361032378] = "ff4e04500b94246eaa3f5c5be92a8b4a", -- Sol's RNG
	[7709344486] = "1d5eea7e66ccb5ca4d11c26ff2d4c6b1", -- Steal a Brainrot
	[7326934954] = "0aa67223637322085cfeaf80ae9af69f", -- 99 Nights in the Forest
	[3149100453] = "dbe59157859f6030587fd61ad4faad75", -- Eat Blob Simulator
	[5995470825] = "83363ffca1175ef0c06d4028b77061a4", -- Hypershot
	[358276974] = "23e50d188c7e27477a1c6eacb076e2ba", -- Apocalypse Rising 2
	[7541395924] = "c924e9543f9651c9cc1afabfe1f3de65", -- Build An Island
	[6701277882] = "1c48d56d18692670e5278e1df94997d8", -- Fish It
	[953622098] = "12933a8f18ec406f1ee26bbdc3b73abf", -- Word Bomb
	[7200297228] = "da7549d939f1a496dca0b8d3610196b5", -- Loot Hero
	[7832036655] = "456662bcac892ece28c0062bbe1a7a66", -- Arena Of Blox
	[7061783500] = "2fb6765dd4c0e2894dd107dd9e14c340", -- 2 Player Battle Tycoon
	[9619492068] = "85009d2e16759ccb0fc14e091f75eee3", -- Titan Fishing
	[9186719164] = "282f82c5fbcf3b438888268a4a5fa201", -- Sailor Piece
	[1451439645] = "282f82c5fbcf3b438888268a4a5fa201", -- King Legacy
	[3808081382] = "282f82c5fbcf3b438888268a4a5fa201", -- The Strongest Battleground
	[9338091695] = "282f82c5fbcf3b438888268a4a5fa201", -- Reign Piece
	[66654135] = "282f82c5fbcf3b438888268a4a5fa201", -- Murder Mystery 2
	[6331902150] = "282f82c5fbcf3b438888268a4a5fa201", -- Forsaken
	[8316902627] = "282f82c5fbcf3b438888268a4a5fa201", -- Plant vs Brainrot
	[7671049560] = "282f82c5fbcf3b438888268a4a5fa201", -- The Forge
	[9649298941] = "282f82c5fbcf3b438888268a4a5fa201", -- Survive LAVA for Brainrots!
	[9363735110] = "282f82c5fbcf3b438888268a4a5fa201", -- Escape Tsunami For Brainrot
	[9860860377] = "282f82c5fbcf3b438888268a4a5fa201", -- Anime Limitless
	[9073513091] = "282f82c5fbcf3b438888268a4a5fa201", -- Anime Apocalypse
	[9382839773] = "282f82c5fbcf3b438888268a4a5fa201", -- Lineage Piece
	[9917246399] = "282f82c5fbcf3b438888268a4a5fa201", -- Pirate Piece
	[10200395747] = "e21bc4d95b5db444bf19e8e03a664300", -- Grow A Garden 2
	[7395930870] = "ae046942f7060ae03fe7e55b5a60e8b6", -- Sell Lemons
	[9584852943] = "19a8c4cbd09697c8f9dbc9982ca10393", -- +1 Speed Keyboard Escape
}

for id, scriptid in pairs(GameList) do
	if id == GameId then
		isSupport = scriptid
	end
end

if _G.loadCustomId then
	isSupport = _G.loadCustomId
end

if not isSupport then
	loadstring(game:HttpGet("https://raw.githubusercontent.com/acsu123/HohoV2/refs/heads/main/ScriptLoadButOlder.lua"))()
	wait(9e9)
end

INFO_DOT25_QUAD = TweenInfo.new(.25, Enum.EasingStyle.Quad)

function CoreGuiAdd(gui)
	repeat wait() until pcall(function()
		gui.Parent = CoreGui
	end)
end

PreloadID = {
	"rbxassetid://4560909609",
	"rbxassetid://12187376174",
}
UI_LOCK = true

function isNotLocked(v)
	if not v:GetAttribute("Locked") and UI_LOCK == false then
		return true
	end
end

do
	HOHO_Passcheck = Instance.new("ScreenGui")
	INTRO = Instance.new("CanvasGroup")
	Wallpaper = Instance.new("ImageLabel")
	TextHolder = Instance.new("Frame")
	Status = Instance.new("TextLabel")
	UITextSizeConstraint = Instance.new("UITextSizeConstraint")
	Gradient = Instance.new("Frame")
	UIGradient = Instance.new("UIGradient")
	Pattern = Instance.new("ImageLabel")
	Logo = Instance.new("ImageLabel")
	Main = Instance.new("ImageLabel")
	UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
	Loader = Instance.new("Frame")
	Content = Instance.new("Frame")
	UIStroke = Instance.new("UIStroke")
	ImageLabel = Instance.new("ImageLabel")
	UIAspectRatioConstraint_1 = Instance.new("UIAspectRatioConstraint")
	UICorner = Instance.new("UICorner")

	HOHO_Gen4 = Instance.new("ScreenGui")
	NOTIFICATION_ZONE = Instance.new("Frame")
	UIListLayout_Main = Instance.new("UIListLayout")
	UIAspectRatioConstraint_Main = Instance.new("UIAspectRatioConstraint")

	HOHO_Passcheck.IgnoreGuiInset = true
	HOHO_Passcheck.ResetOnSpawn = false
	HOHO_Passcheck.Name = "Hоhо_раssсhесk"
	HOHO_Passcheck.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
	HOHO_Passcheck.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	CoreGuiAdd(HOHO_Passcheck)
	HOHO_Passcheck.Enabled = true

	INTRO.BorderSizePixel = 0
	INTRO.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	INTRO.AnchorPoint = Vector2.new(0.5, 0.5)
	INTRO.Size = UDim2.new(0.455271, 0, 0.46186, 0)
	INTRO.ZIndex = 990
	INTRO.Name = "INTRO"
	INTRO.Position = UDim2.new(0.5, 0, 0.5, 0)
	INTRO.BorderColor3 = Color3.fromRGB(0, 0, 0)
	INTRO.GroupTransparency = 1
	INTRO.Parent = HOHO_Passcheck

	Wallpaper.BorderSizePixel = 0
	Wallpaper.ScaleType = Enum.ScaleType.Fit
	Wallpaper.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Wallpaper.Position = UDim2.new(-0.0361702, 0, -0.158876, 0)
	Wallpaper.Name = "Wallpaper"
	Wallpaper.Image = IS_CUSTOM_UI_MODE and CUSTOM_UI_MODE_DATA.Background or "rbxassetid://16073585738"
	Wallpaper.Size = UDim2.new(1.11064, 0, 1.59989, 0)
	Wallpaper.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Wallpaper.Parent = INTRO

	TextHolder.BorderSizePixel = 0
	TextHolder.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	TextHolder.Size = UDim2.new(1, 0, 0.284847, 0)
	TextHolder.BorderColor3 = Color3.fromRGB(30, 30, 30)
	TextHolder.Name = "TextHolder"
	TextHolder.Position = UDim2.new(0, 0, 0.753631, 0)
	TextHolder.Parent = INTRO

	Status.TextWrapped = true
	Status.BorderSizePixel = 0
	Status.TextScaled = true
	Status.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Status.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Italic)
	Status.Position = UDim2.new(0.120042, 0, 0.254529, 0)
	Status.Name = "Status"
	Status.TextSize = 20
	Status.Size = UDim2.new(0.79993, 0, 0.464041, 0)
	Status.ZIndex = 2
	Status.TextColor3 = Color3.fromRGB(255, 255, 255)
	Status.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Status.Text = IS_CUSTOM_UI_MODE and CUSTOM_UI_MODE_DATA.IntroText or "Preparing your HUB for an amazing experience."
	Status.BackgroundTransparency = 1
	Status.Parent = TextHolder
	Status:SetAttribute("EngText", Status.Text)

	UITextSizeConstraint.MaxTextSize = 20
	UITextSizeConstraint.Parent = Status

	Gradient.BorderSizePixel = 0
	Gradient.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Gradient.Size = UDim2.new(1, 0, 1, 0)
	Gradient.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Gradient.Name = "Gradient"
	Gradient.Position = UDim2.new(0, 0, 2.11993e-08, 0)
	Gradient.Parent = TextHolder

	UIGradient.Transparency = NumberSequence.new{ NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(1, 0.9) }
	UIGradient.Color = ColorSequence.new{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(157, 2, 31)),
		ColorSequenceKeypoint.new(0.466321, Color3.fromRGB(139.758, 6.07549, 31.0759)),
		ColorSequenceKeypoint.new(0.797927, Color3.fromRGB(46.7098, 28.0691, 31.4853)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 30))
	}
	UIGradient.Rotation = -90
	UIGradient.Parent = Gradient

	Pattern.SliceCenter = Rect.new(0, 256, 0, 256)
	Pattern.ScaleType = Enum.ScaleType.Tile
	Pattern.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Pattern.ImageTransparency = 0.6
	Pattern.Position = UDim2.new(6.64996e-05, 0, 0.00124399, 0)
	Pattern.Name = "Pattern"
	Pattern.Image = "rbxassetid://2151741365"
	Pattern.TileSize = UDim2.new(0, 250, 0, 250)
	Pattern.Size = UDim2.new(1, 0, 1, 0)
	Pattern.ZIndex = 0
	Pattern.BackgroundTransparency = 1
	Pattern.Parent = Gradient

	Logo.ImageColor3 = Color3.fromRGB(0, 0, 0)
	Logo.BorderSizePixel = 0
	Logo.ScaleType = Enum.ScaleType.Fit
	Logo.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Logo.ImageTransparency = 0.5
	Logo.Position = UDim2.new(0.271609, 0, 0.122057, 0)
	Logo.Name = "Logo"
	Logo.Image = IS_CUSTOM_UI_MODE and CUSTOM_UI_MODE_DATA.Logo or "rbxassetid://16073594682"
	Logo.Size = UDim2.new(0.453191, 0, 0.550704, 0)
	Logo.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Logo.ZIndex = 2
	Logo.BackgroundTransparency = 1
	Logo.Parent = INTRO

	Main.BorderSizePixel = 0
	Main.ScaleType = Enum.ScaleType.Fit
	Main.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Main.Position = UDim2.new(0.5, 0, 0.5, 0)
	Main.Name = "Main"
	Main.AnchorPoint = Vector2.new(0.5, 0.5)
	Main.Image = "rbxassetid://16073594682"
	Main.Size = UDim2.new(0.95, 0, 0.95, 0)
	Main.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Main.BackgroundTransparency = 1
	Main.Parent = Logo

	UIAspectRatioConstraint.AspectRatio = 2.08357
	UIAspectRatioConstraint.Parent = INTRO

	Loader.BorderSizePixel = 0
	Loader.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
	Loader.Size = UDim2.new(0.999948, 0, 0.0285966, 0)
	Loader.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Loader.Name = "Loader"
	Loader.Position = UDim2.new(0, 0, 0.751682, 0)
	Loader.ZIndex = 2
	Loader.Parent = INTRO

	Content.BorderSizePixel = 0
	Content.BackgroundColor3 = Color3.fromRGB(255, 51, 51)
	Content.Size = UDim2.new(0.462745, 0, 1, 0)
	Content.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Content.Name = "Content"
	Content.Parent = Loader

	UIStroke.Transparency = 0.5
	UIStroke.Parent = Content

	ImageLabel.ImageColor3 = Color3.fromRGB(255, 46, 46)
	ImageLabel.BorderSizePixel = 0
	ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel.Position = UDim2.new(1, 0, .5, 0)
	ImageLabel.AnchorPoint = Vector2.new(.5, .5)
	ImageLabel.Image = "rbxassetid://16073652319"
	ImageLabel.Size = UDim2.new(0.671884, 0, 15.1201, 0)
	ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ImageLabel.BackgroundTransparency = 1
	ImageLabel.Parent = Content

	UIAspectRatioConstraint_1.AspectRatio = 1.49814
	UIAspectRatioConstraint_1.Parent = ImageLabel

	UICorner.CornerRadius = UDim.new(0, 30)
	UICorner.Parent = INTRO

	HOHO_Gen4.IgnoreGuiInset = true
	HOHO_Gen4.Enabled = true
	HOHO_Gen4.ResetOnSpawn = false
	HOHO_Gen4.Name = "Hоhо_gеn4"
	HOHO_Gen4.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
	HOHO_Gen4.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	CoreGuiAdd(HOHO_Gen4)

	NOTIFICATION_ZONE.BorderSizePixel = 0
	NOTIFICATION_ZONE.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	NOTIFICATION_ZONE.AnchorPoint = Vector2.new(1, 1)
	NOTIFICATION_ZONE.Size = UDim2.new(0.213415, 0, 1, 0)
	NOTIFICATION_ZONE.ClipsDescendants = true
	NOTIFICATION_ZONE.BorderColor3 = Color3.fromRGB(0, 0, 0)
	NOTIFICATION_ZONE.BackgroundTransparency = 1
	NOTIFICATION_ZONE.Name = "NOTIFICATION_ZONE"
	NOTIFICATION_ZONE.Position = UDim2.new(1, 0, 1, 0)
	NOTIFICATION_ZONE.Parent = HOHO_Gen4

	UIListLayout_Main.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout_Main.VerticalAlignment = Enum.VerticalAlignment.Bottom
	UIListLayout_Main.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout_Main.Parent = NOTIFICATION_ZONE

	UIAspectRatioConstraint_Main.AspectRatio = 0.424757
	UIAspectRatioConstraint_Main.Parent = NOTIFICATION_ZONE

	local api = loadstring(game:HttpGet("https://sdkapi-public.luarmor.net/library.lua"))()
	api.script_id = isSupport

	local destroyUI = function()
		HOHO_Passcheck:Destroy()
		HOHO_Gen4:Destroy()
	end

	local bypassKey = _G.MY_KEY_IS or (isfile and isfile("HohoKeyV4.txt") and readfile("HohoKeyV4.txt")) or "BYPASSED"
	bypassKey = tostring(bypassKey):gsub("[\r\n%z]", ""):gsub("[ \t]", "")

	script_key = bypassKey
	getfenv(0).script_key = bypassKey
	getfenv(1).script_key = bypassKey
	getgenv().script_key = bypassKey

	StarterGui:SetCore("SendNotification", {
		Title = "Key System",
		Text = "[KEY_BYPASSED] key ekranı atlandı.",
		Icon = IS_CUSTOM_UI_MODE and CUSTOM_UI_MODE_DATA.CommunityIcon or "rbxassetid://16276677105"
	})

	delay(0.2, destroyUI)

	pcall(function()
		local a = "lowenddevice.hoho"
		local b = false
		local function c(d)
			if d == true then
				_G.lowend_device = true
			else
				_G.lowend_device = nil
			end
			b = true
		end
		if isfile and isfile(a) then
			local e = readfile(a)
			c(e == "true")
		else
			local f = game:GetService("Players")
			local g = game:GetService("TweenService")
			local h = game:GetService("CoreGui")
			local i = f.LocalPlayer
			local j = h:FindFirstChild("HoHo_LowEndPrompt")
			if j then j:Destroy() end
			local k = Instance.new("ScreenGui")
			k.Name = "HoHo_LowEndPrompt"
			k.ResetOnSpawn = false
			k.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			k.IgnoreGuiInset = true
			k.DisplayOrder = 9999
			k.Parent = h
			local l = Instance.new("Frame")
			l.Name = "Backdrop"
			l.Size = UDim2.fromScale(1, 1)
			l.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			l.BackgroundTransparency = 1
			l.BorderSizePixel = 0
			l.ZIndex = 1
			l.Parent = k
			local m = Instance.new("Frame")
			m.Name = "Card"
			m.AnchorPoint = Vector2.new(0.5, 0.5)
			m.Position = UDim2.new(0.5, 0, 0.5, 30)
			m.Size = UDim2.new(0, 420, 0, 260)
			m.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
			m.BorderSizePixel = 0
			m.ZIndex = 2
			m.Parent = k
			local n = Instance.new("Frame")
			n.Name = "TopAccent"
			n.Size = UDim2.new(1, 0, 0, 3)
			n.BackgroundColor3 = Color3.fromRGB(255, 145, 0)
			n.BorderSizePixel = 0
			n.ZIndex = 3
			n.Parent = m
			Instance.new("UICorner", n).CornerRadius = UDim.new(0, 14)
			local o = Instance.new("TextLabel")
			o.Name = "Icon"
			o.Size = UDim2.new(0, 48, 0, 48)
			o.Position = UDim2.new(0, 20, 0, 20)
			o.BackgroundColor3 = Color3.fromRGB(255, 145, 0)
			o.BackgroundTransparency = 0.85
			o.Text = "⚡"
			o.TextSize = 24
			o.Font = Enum.Font.GothamBold
			o.TextColor3 = Color3.fromRGB(255, 145, 0)
			o.TextXAlignment = Enum.TextXAlignment.Center
			o.ZIndex = 3
			o.Parent = m
			Instance.new("UICorner", o).CornerRadius = UDim.new(0, 10)
			local p = Instance.new("TextLabel")
			p.Name = "Title"
			p.Size = UDim2.new(1, -90, 0, 28)
			p.Position = UDim2.new(0, 78, 0, 22)
			p.BackgroundTransparency = 1
			p.Text = "Performance Settings"
			p.TextSize = 18
			p.Font = Enum.Font.GothamBold
			p.TextColor3 = Color3.fromRGB(245, 245, 245)
			p.TextXAlignment = Enum.TextXAlignment.Left
			p.ZIndex = 3
			p.Parent = m
			local q = Instance.new("TextLabel")
			q.Name = "Body"
			q.Size = UDim2.new(1, -40, 0, 70)
			q.Position = UDim2.new(0, 20, 0, 76)
			q.BackgroundTransparency = 1
			q.Text = "Low-End Mode is recommended for smoother gameplay on older or lower-spec devices.\n\nWould you like to enable it now?"
			q.TextSize = 13
			q.Font = Enum.Font.Gotham
			q.TextColor3 = Color3.fromRGB(170, 170, 180)
			q.TextWrapped = true
			q.TextXAlignment = Enum.TextXAlignment.Left
			q.TextYAlignment = Enum.TextYAlignment.Top
			q.ZIndex = 3
			q.Parent = m
			local r = Instance.new("TextLabel")
			r.Name = "Badge"
			r.Size = UDim2.new(0, 110, 0, 22)
			r.Position = UDim2.new(0, 78, 0, 47)
			r.BackgroundColor3 = Color3.fromRGB(255, 145, 0)
			r.BackgroundTransparency = 0.82
			r.Text = "RECOMMENDED"
			r.TextSize = 10
			r.Font = Enum.Font.GothamBold
			r.TextColor3 = Color3.fromRGB(255, 160, 30)
			r.TextXAlignment = Enum.TextXAlignment.Center
			r.ZIndex = 3
			r.Parent = m
			Instance.new("UICorner", r).CornerRadius = UDim.new(0, 5)
			local s = Instance.new("Frame")
			s.Name = "Divider"
			s.Size = UDim2.new(1, -40, 0, 1)
			s.Position = UDim2.new(0, 20, 0, 158)
			s.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
			s.BorderSizePixel = 0
			s.ZIndex = 3
			s.Parent = m
			local t = false
			local u = Instance.new("Frame")
			u.Name = "CheckRow"
			u.Size = UDim2.new(1, -40, 0, 26)
			u.Position = UDim2.new(0, 20, 0, 170)
			u.BackgroundTransparency = 1
			u.ZIndex = 3
			u.Parent = m
			local v = Instance.new("TextButton")
			v.Name = "CheckBox"
			v.Size = UDim2.new(0, 18, 0, 18)
			v.Position = UDim2.new(0, 0, 0.5, -9)
			v.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
			v.Text = ""
			v.BorderSizePixel = 0
			v.ZIndex = 4
			v.Parent = u
			Instance.new("UICorner", v).CornerRadius = UDim.new(0, 5)
			local w = Instance.new("UIStroke")
			w.Color = Color3.fromRGB(80, 80, 100)
			w.Thickness = 1.5
			w.Parent = v
			local x = Instance.new("TextLabel")
			x.Name = "CheckMark"
			x.Size = UDim2.fromScale(1, 1)
			x.BackgroundTransparency = 1
			x.Text = ""
			x.TextSize = 13
			x.Font = Enum.Font.GothamBold
			x.TextColor3 = Color3.fromRGB(255, 145, 0)
			x.ZIndex = 5
			x.Parent = v
			local y = Instance.new("TextLabel")
			y.Name = "CheckLabel"
			y.Size = UDim2.new(1, -26, 1, 0)
			y.Position = UDim2.new(0, 26, 0, 0)
			y.BackgroundTransparency = 1
			y.Text = "Don't ask me again"
			y.TextSize = 12
			y.Font = Enum.Font.Gotham
			y.TextColor3 = Color3.fromRGB(130, 130, 145)
			y.TextXAlignment = Enum.TextXAlignment.Left
			y.ZIndex = 4
			y.Parent = u
			v.MouseButton1Click:Connect(function()
				t = not t
				if t then
					x.Text = "✓"
					v.BackgroundColor3 = Color3.fromRGB(255, 145, 0)
					v.BackgroundTransparency = 0.75
					w.Color = Color3.fromRGB(255, 145, 0)
				else
					x.Text = ""
					v.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
					v.BackgroundTransparency = 0
					w.Color = Color3.fromRGB(80, 80, 100)
				end
			end)
			local z = Instance.new("Frame")
			z.Name = "BtnRow"
			z.Size = UDim2.new(1, -40, 0, 40)
			z.Position = UDim2.new(0, 20, 1, -58)
			z.BackgroundTransparency = 1
			z.ZIndex = 3
			z.Parent = m
			local A = Instance.new("UIListLayout")
			A.FillDirection = Enum.FillDirection.Horizontal
			A.HorizontalAlignment = Enum.HorizontalAlignment.Right
			A.VerticalAlignment = Enum.VerticalAlignment.Center
			A.Padding = UDim.new(0, 10)
			A.Parent = z
			local function B(C, D, E)
				local F = Instance.new("TextButton")
				F.Size = UDim2.new(0, 130, 0, 36)
				F.BackgroundColor3 = D
				F.Text = C
				F.TextSize = 13
				F.Font = Enum.Font.GothamBold
				F.TextColor3 = E
				F.BorderSizePixel = 0
				F.ZIndex = 4
				F.AutoButtonColor = false
				Instance.new("UICorner", F).CornerRadius = UDim.new(0, 8)
				F.MouseEnter:Connect(function()
					g:Create(F, TweenInfo.new(0.15), {BackgroundTransparency = 0.18}):Play()
				end)
				F.MouseLeave:Connect(function()
					g:Create(F, TweenInfo.new(0.15), {BackgroundTransparency = 0}):Play()
				end)
				return F
			end
			local G = B("No, thanks", Color3.fromRGB(35, 35, 45), Color3.fromRGB(160, 160, 175))
			local H = B("Enable", Color3.fromRGB(255, 145, 0), Color3.fromRGB(255, 255, 255))
			G.Parent = z
			H.Parent = z
			local function I(J)
				local K = g:Create(m, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {Position = UDim2.new(0.5, 0, 0.5, 40), BackgroundTransparency = 1})
				local L = g:Create(l, TweenInfo.new(0.25), {BackgroundTransparency = 1})
				K:Play()
				L:Play()
				L.Completed:Connect(function()
					k:Destroy()
				end)
				c(J)
				if t and writefile then
					local M = J and "true" or "false"
					writefile(a, M)
				end
			end
			H.MouseButton1Click:Connect(function() I(true) end)
			G.MouseButton1Click:Connect(function() I(false) end)
			g:Create(l, TweenInfo.new(0.3), {BackgroundTransparency = 0.45}):Play()
			g:Create(m, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, 0, 0.5, 0)}):Play()
		end
		repeat wait() until b
	end)

	task.wait(.25)
	api.load_script()
end
