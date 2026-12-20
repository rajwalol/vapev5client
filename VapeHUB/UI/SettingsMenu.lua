local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local SessionInfo = require(script.Parent.Parent.Modules.SessionInfo)

local SettingsMenu = {}

local COLORS = {
	background = Color3.fromRGB(15, 17, 23),
	surface = Color3.fromRGB(23, 26, 34),
	surfaceRaised = Color3.fromRGB(31, 35, 45),
	border = Color3.fromRGB(48, 53, 66),
	text = Color3.fromRGB(239, 241, 247),
	muted = Color3.fromRGB(146, 153, 170),
	accent = Color3.fromRGB(143, 119, 255),
	success = Color3.fromRGB(116, 218, 174),
}

local function create(className, properties, parent)
	local instance = Instance.new(className)

	for property, value in pairs(properties) do
		instance[property] = value
	end

	instance.Parent = parent
	return instance
end

local function addCorner(parent, radius)
	create("UICorner", {
		CornerRadius = UDim.new(0, radius),
	}, parent)
end

local function addStroke(parent, color, transparency)
	create("UIStroke", {
		Color = color,
		Transparency = transparency or 0,
		Thickness = 1,
	}, parent)
end

local function makeLabel(parent, text, size, color, font)
	return create("TextLabel", {
		BackgroundTransparency = 1,
		Font = font or Enum.Font.Gotham,
		Text = text,
		TextColor3 = color or COLORS.text,
		TextSize = size,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		AutomaticSize = Enum.AutomaticSize.None,
	}, parent)
end

local function makePage(parent, title, description)
	local page = create("Frame", {
		Name = title,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Visible = false,
	}, parent)

	local heading = makeLabel(page, title, 25, COLORS.text, Enum.Font.GothamBold)
	heading.Position = UDim2.fromOffset(0, 0)
	heading.Size = UDim2.new(1, 0, 0, 34)

	local subtitle = makeLabel(page, description, 13, COLORS.muted)
	subtitle.Position = UDim2.fromOffset(0, 37)
	subtitle.Size = UDim2.new(1, 0, 0, 22)

	local content = create("Frame", {
		Name = "Content",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 76),
		Size = UDim2.new(1, 0, 1, -76),
	}, page)

	create("UIListLayout", {
		Padding = UDim.new(0, 10),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, content)

	return page, content
end

local function makeSettingRow(parent, title, description, initialValue, onChanged)
	local row = create("Frame", {
		BackgroundColor3 = COLORS.surface,
		Size = UDim2.new(1, 0, 0, 68),
	}, parent)
	addCorner(row, 10)
	addStroke(row, COLORS.border, 0.3)

	local titleLabel = makeLabel(row, title, 14, COLORS.text, Enum.Font.GothamMedium)
	titleLabel.Position = UDim2.fromOffset(15, 11)
	titleLabel.Size = UDim2.new(1, -100, 0, 21)

	local descriptionLabel = makeLabel(row, description, 11, COLORS.muted)
	descriptionLabel.Position = UDim2.fromOffset(15, 34)
	descriptionLabel.Size = UDim2.new(1, -100, 0, 18)

	local toggle = create("TextButton", {
		AutoButtonColor = false,
		BackgroundColor3 = initialValue and COLORS.accent or COLORS.surfaceRaised,
		Position = UDim2.new(1, -61, 0.5, -12),
		Size = UDim2.fromOffset(44, 24),
		Text = "",
	}, row)
	addCorner(toggle, 12)

	local knob = create("Frame", {
		BackgroundColor3 = COLORS.text,
		Position = UDim2.fromOffset(initialValue and 23 or 3, 3),
		Size = UDim2.fromOffset(18, 18),
	}, toggle)
	addCorner(knob, 9)

	local enabled = initialValue
	toggle.Activated:Connect(function()
		enabled = not enabled
		toggle.BackgroundColor3 = enabled and COLORS.accent or COLORS.surfaceRaised
		knob.Position = UDim2.fromOffset(enabled and 23 or 3, 3)
		onChanged(enabled)
	end)

	return row
end

function SettingsMenu.mount()
	local player = Players.LocalPlayer
	assert(player, "SettingsMenu.mount() must be called from a client")

	local playerGui = player:WaitForChild("PlayerGui")
	local screenGui = create("ScreenGui", {
		Name = "LocalSettingsMenu",
		DisplayOrder = 20,
		Enabled = false,
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, playerGui)

	local scale = create("UIScale", {
		Scale = 1,
	}, screenGui)

	local panel = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = COLORS.background,
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(760, 470),
	}, screenGui)
	addCorner(panel, 16)
	addStroke(panel, COLORS.border, 0)
	local panelScale = create("UIScale", {
		Scale = 0.94,
	}, panel)

	local maxSize = create("UISizeConstraint", {
		MaxSize = Vector2.new(900, 600),
		MinSize = Vector2.new(340, 300),
	}, panel)
	maxSize.Name = "ResponsiveBounds"

	local sidebar = create("Frame", {
		BackgroundColor3 = COLORS.surface,
		BorderSizePixel = 0,
		Size = UDim2.new(0, 190, 1, 0),
	}, panel)
	addCorner(sidebar, 16)

	create("Frame", {
		BackgroundColor3 = COLORS.surface,
		BorderSizePixel = 0,
		Position = UDim2.new(1, -16, 0, 0),
		Size = UDim2.new(0, 16, 1, 0),
	}, sidebar)

	local brand = makeLabel(sidebar, "VAPE  /  SETTINGS", 12, COLORS.text, Enum.Font.GothamBold)
	brand.Position = UDim2.fromOffset(22, 23)
	brand.Size = UDim2.new(1, -38, 0, 22)

	local brandAccent = create("Frame", {
		BackgroundColor3 = COLORS.accent,
		Position = UDim2.fromOffset(22, 58),
		Size = UDim2.fromOffset(34, 3),
	}, sidebar)
	addCorner(brandAccent, 2)

	local nav = create("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(12, 86),
		Size = UDim2.new(1, -24, 0, 142),
	}, sidebar)
	create("UIListLayout", {
		Padding = UDim.new(0, 7),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, nav)

	local footer = makeLabel(sidebar, "LOCAL UI  |  NO GAME ACTIONS", 9, COLORS.muted)
	footer.Position = UDim2.new(0, 20, 1, -33)
	footer.Size = UDim2.new(1, -32, 0, 18)

	local main = create("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(218, 25),
		Size = UDim2.new(1, -243, 1, -50),
	}, panel)

	local closeButton = create("TextButton", {
		AutoButtonColor = false,
		BackgroundColor3 = COLORS.surfaceRaised,
		Position = UDim2.new(1, -34, 0, 0),
		Size = UDim2.fromOffset(30, 30),
		Font = Enum.Font.Gotham,
		Text = "x",
		TextColor3 = COLORS.muted,
		TextSize = 21,
	}, main)
	addCorner(closeButton, 8)

	local pages = {}
	local navButtons = {}
	local activePage

	local function selectPage(name)
		for pageName, page in pairs(pages) do
			page.Visible = pageName == name
		end

		for buttonName, button in pairs(navButtons) do
			local selected = buttonName == name
			button.BackgroundColor3 = selected and COLORS.surfaceRaised or COLORS.surface
			button.TextColor3 = selected and COLORS.text or COLORS.muted
		end

		activePage = name
	end

	local function addTab(name, icon)
		local button = create("TextButton", {
			AutoButtonColor = false,
			BackgroundColor3 = COLORS.surface,
			Size = UDim2.new(1, 0, 0, 40),
			Font = Enum.Font.GothamMedium,
			Text = "   " .. icon .. "    " .. name,
			TextColor3 = COLORS.muted,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, nav)
		addCorner(button, 9)
		navButtons[name] = button
		button.Activated:Connect(function()
			selectPage(name)
		end)
	end

	local homePage, homeContent = makePage(main, "Welcome back", "A clean space for local interface preferences.")
	pages.Home = homePage
	local statusCard = create("Frame", {
		BackgroundColor3 = COLORS.surface,
		Size = UDim2.new(1, 0, 0, 106),
	}, homeContent)
	addCorner(statusCard, 12)
	addStroke(statusCard, COLORS.border, 0.3)
	local statusTitle = makeLabel(statusCard, "Everything is ready", 15, COLORS.text, Enum.Font.GothamBold)
	statusTitle.Position = UDim2.fromOffset(17, 18)
	statusTitle.Size = UDim2.new(1, -34, 0, 24)
	local statusDescription = makeLabel(statusCard, "This menu only changes its own appearance.", 12, COLORS.muted)
	statusDescription.Position = UDim2.fromOffset(17, 48)
	statusDescription.Size = UDim2.new(1, -34, 0, 22)
	local statusDot = create("Frame", {
		BackgroundColor3 = COLORS.success,
		Position = UDim2.new(1, -28, 0, 22),
		Size = UDim2.fromOffset(8, 8),
	}, statusCard)
	addCorner(statusDot, 4)
	local session = SessionInfo.getCurrent()
	local sessionCard = create("Frame", {
		BackgroundColor3 = COLORS.surface,
		Size = UDim2.new(1, 0, 0, 76),
	}, homeContent)
	addCorner(sessionCard, 12)
	addStroke(sessionCard, COLORS.border, 0.3)
	local sessionTitle = makeLabel(
		sessionCard,
		session.displayName .. " (@" .. session.username .. ")",
		14,
		COLORS.text,
		Enum.Font.GothamMedium
	)
	sessionTitle.Position = UDim2.fromOffset(17, 12)
	sessionTitle.Size = UDim2.new(1, -34, 0, 22)
	local sessionDescription = makeLabel(
		sessionCard,
		"User ID " .. session.userId .. "  ·  Place ID " .. session.placeId,
		11,
		COLORS.muted
	)
	sessionDescription.Position = UDim2.fromOffset(17, 39)
	sessionDescription.Size = UDim2.new(1, -34, 0, 18)
	makeSettingRow(homeContent, "Show welcome card", "Show or hide the status card on this page.", true, function(enabled)
		statusCard.Visible = enabled
	end)

	local appearancePage, appearanceContent =
		makePage(main, "Appearance", "Adjust how this interface is displayed.")
	pages.Appearance = appearancePage
	makeSettingRow(appearanceContent, "Compact spacing", "Use a denser layout for menu rows.", false, function(enabled)
		local layout = appearanceContent:FindFirstChildOfClass("UIListLayout")
		if layout then
			layout.Padding = UDim.new(0, enabled and 6 or 10)
		end
	end)

	local aboutPage, aboutContent = makePage(main, "About", "A small, self-contained Roblox UI module.")
	pages.About = aboutPage
	local aboutCard = create("Frame", {
		BackgroundColor3 = COLORS.surface,
		Size = UDim2.new(1, 0, 0, 126),
	}, aboutContent)
	addCorner(aboutCard, 12)
	addStroke(aboutCard, COLORS.border, 0.3)
	local aboutTitle = makeLabel(aboutCard, "Settings Menu", 15, COLORS.text, Enum.Font.GothamBold)
	aboutTitle.Position = UDim2.fromOffset(17, 18)
	aboutTitle.Size = UDim2.new(1, -34, 0, 22)
	local aboutText = makeLabel(aboutCard, "Client-side presentation only. No remotes, gameplay changes, or external assets.", 12, COLORS.muted)
	aboutText.Position = UDim2.fromOffset(17, 49)
	aboutText.Size = UDim2.new(1, -34, 0, 48)
	aboutText.TextWrapped = true

	addTab("Home", "[+]")
	addTab("Appearance", "[~]")
	addTab("About", "i")
	selectPage("Home")

	local function updateScale()
		local camera = workspace.CurrentCamera
		if camera then
			local viewport = camera.ViewportSize
			scale.Scale = math.clamp(math.min(viewport.X / 820, viewport.Y / 530), 0.65, 1)
		end
	end

	updateScale()
	local cameraConnection
	if workspace.CurrentCamera then
		cameraConnection = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
	end

	local visible = false
	local animationToken = 0
	local function setVisible(nextVisible)
		if visible == nextVisible then
			return
		end

		visible = nextVisible
		animationToken += 1
		local token = animationToken

		if nextVisible then
			screenGui.Enabled = true
			task.spawn(function()
				local inhale = TweenService:Create(
					panelScale,
					TweenInfo.new(0.16, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
					{ Scale = 1.035 }
				)
				inhale:Play()
				if inhale.Completed:Wait() ~= Enum.PlaybackState.Completed or token ~= animationToken then
					return
				end

				local exhale = TweenService:Create(
					panelScale,
					TweenInfo.new(0.12, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
					{ Scale = 1 }
				)
				exhale:Play()
			end)
		else
			task.spawn(function()
				local exhale = TweenService:Create(
					panelScale,
					TweenInfo.new(0.14, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
					{ Scale = 0.94 }
				)
				exhale:Play()
				if exhale.Completed:Wait() == Enum.PlaybackState.Completed and token == animationToken then
					screenGui.Enabled = false
				end
			end)
		end
	end

	closeButton.Activated:Connect(function()
		setVisible(false)
	end)

	local inputConnection = UserInputService.InputBegan:Connect(function(input, processed)
		if not processed and input.KeyCode == Enum.KeyCode.RightShift then
			setVisible(not visible)
		end
	end)

	setVisible(true)

	return {
		Destroy = function()
			animationToken += 1
			inputConnection:Disconnect()
			if cameraConnection then
				cameraConnection:Disconnect()
			end
			screenGui:Destroy()
		end,
		SetVisible = function(_, visible)
			setVisible(visible == true)
		end,
		GetActivePage = function()
			return activePage
		end,
	}
end

return SettingsMenu
