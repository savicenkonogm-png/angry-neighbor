local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local camera = workspace.CurrentCamera

local function safeSetParent(inst, targetParent)
	if not inst or not targetParent then
		return
	end
	if inst == targetParent then
		return
	end
	if targetParent:IsDescendantOf(inst) then
		return
	end
	inst.Parent = targetParent
end

for _, name in ipairs({ "SaverServersGui", "OpenSaverBtnGui" }) do
	local old = playerGui:FindFirstChild(name)
	if old then
		old:Destroy()
	end
end

local savedConfig = {
	autoShowGui = true,
	aimbot = false,
	esp = false,
	fly = false,
	noclip = false,
	speedJump = false,
	autoPickup = false,
	antiKb = false,
	antiKill = false,
	antiBoss = false,
	flySpeed = 60,
	walkSpeed = 32,
	jumpPower = 75
}

local function loadSavedState()
	local okSetting, rawSetting = pcall(function()
		return TeleportService:GetTeleportSetting("EggStealCheatState")
	end)
	if okSetting and type(rawSetting) == "string" and rawSetting ~= "" then
		local okDecode, decoded = pcall(function()
			return HttpService:JSONDecode(rawSetting)
		end)
		if okDecode and type(decoded) == "table" then
			for k, v in pairs(decoded) do
				savedConfig[k] = v
			end
		end
	end

	local okData, tData = pcall(function()
		return TeleportService:GetLocalPlayerTeleportData()
	end)
	if okData and type(tData) == "table" and type(tData.EggStealCheatState) == "table" then
		for k, v in pairs(tData.EggStealCheatState) do
			savedConfig[k] = v
		end
	end
end

loadSavedState()

local gui = Instance.new("ScreenGui")
gui.Name = "SaverServersGui"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
safeSetParent(gui, playerGui)

local reopenGui = Instance.new("ScreenGui")
reopenGui.Name = "OpenSaverBtnGui"
reopenGui.ResetOnSpawn = false
reopenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
safeSetParent(reopenGui, playerGui)

local reopenBtn = Instance.new("TextButton")
reopenBtn.Name = "ReopenBtn"
reopenBtn.Size = UDim2.new(0, 146, 0, 34)
reopenBtn.Position = UDim2.new(0, 14, 0.5, -17)
reopenBtn.BackgroundColor3 = Color3.fromRGB(28, 32, 42)
reopenBtn.BackgroundTransparency = 0.1
reopenBtn.BorderSizePixel = 0
reopenBtn.Text = "ВІДКРИТИ МЕНЮ [E]"
reopenBtn.TextColor3 = Color3.fromRGB(240, 245, 255)
reopenBtn.TextSize = 11
reopenBtn.Font = Enum.Font.GothamBold
reopenBtn.Visible = false
safeSetParent(reopenBtn, reopenGui)

local reopenCorner = Instance.new("UICorner")
reopenCorner.CornerRadius = UDim.new(0, 8)
safeSetParent(reopenCorner, reopenBtn)

local reopenStroke = Instance.new("UIStroke")
reopenStroke.Color = Color3.fromRGB(80, 125, 220)
reopenStroke.Thickness = 1
safeSetParent(reopenStroke, reopenBtn)

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 328, 0, 580)
mainFrame.Position = UDim2.new(0.5, -164, 0.5, -290)
mainFrame.BackgroundColor3 = Color3.fromRGB(19, 21, 27)
mainFrame.BackgroundTransparency = 0.08
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Visible = true
safeSetParent(mainFrame, gui)

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
safeSetParent(mainCorner, mainFrame)

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(75, 85, 110)
mainStroke.Thickness = 1
safeSetParent(mainStroke, mainFrame)

local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 38)
topBar.BackgroundColor3 = Color3.fromRGB(28, 31, 40)
topBar.BackgroundTransparency = 0.1
topBar.BorderSizePixel = 0
safeSetParent(topBar, mainFrame)

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 12)
safeSetParent(topCorner, topBar)

local topFix = Instance.new("Frame")
topFix.Size = UDim2.new(1, 0, 0, 10)
topFix.Position = UDim2.new(0, 0, 1, -10)
topFix.BackgroundColor3 = Color3.fromRGB(28, 31, 40)
topFix.BackgroundTransparency = 0.1
topFix.BorderSizePixel = 0
safeSetParent(topFix, topBar)

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -86, 1, 0)
titleLabel.Position = UDim2.new(0, 12, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "СЕЙВЕРИ ТА ЧИТИ PRO [E]"
titleLabel.TextColor3 = Color3.fromRGB(235, 240, 250)
titleLabel.TextSize = 13
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
safeSetParent(titleLabel, topBar)

local minBtn = Instance.new("TextButton")
minBtn.Name = "MinimizeBtn"
minBtn.Size = UDim2.new(0, 30, 0, 26)
minBtn.Position = UDim2.new(1, -72, 0.5, -13)
minBtn.BackgroundColor3 = Color3.fromRGB(45, 50, 65)
minBtn.BackgroundTransparency = 0.15
minBtn.BorderSizePixel = 0
minBtn.Text = "_"
minBtn.TextColor3 = Color3.fromRGB(240, 240, 240)
minBtn.TextSize = 15
minBtn.Font = Enum.Font.GothamBold
safeSetParent(minBtn, topBar)

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 8)
safeSetParent(minCorner, minBtn)

local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseBtn"
closeBtn.Size = UDim2.new(0, 30, 0, 26)
closeBtn.Position = UDim2.new(1, -36, 0.5, -13)
closeBtn.BackgroundColor3 = Color3.fromRGB(165, 45, 55)
closeBtn.BackgroundTransparency = 0.15
closeBtn.BorderSizePixel = 0
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 17
closeBtn.Font = Enum.Font.GothamBold
safeSetParent(closeBtn, topBar)

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
safeSetParent(closeCorner, closeBtn)

local tabsBar = Instance.new("Frame")
tabsBar.Size = UDim2.new(1, -16, 0, 32)
tabsBar.Position = UDim2.new(0, 8, 0, 42)
tabsBar.BackgroundTransparency = 1
safeSetParent(tabsBar, mainFrame)

local saversTabBtn = Instance.new("TextButton")
saversTabBtn.Size = UDim2.new(0.5, -3, 1, 0)
saversTabBtn.Position = UDim2.new(0, 0, 0, 0)
saversTabBtn.BackgroundColor3 = Color3.fromRGB(48, 95, 210)
saversTabBtn.BorderSizePixel = 0
saversTabBtn.Text = "СЕЙВЕРИ 1-7 + 100"
saversTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
saversTabBtn.TextSize = 11
saversTabBtn.Font = Enum.Font.GothamBold
safeSetParent(saversTabBtn, tabsBar)

local saversTabCorner = Instance.new("UICorner")
saversTabCorner.CornerRadius = UDim.new(0, 8)
safeSetParent(saversTabCorner, saversTabBtn)

local cheatsTabBtn = Instance.new("TextButton")
cheatsTabBtn.Size = UDim2.new(0.5, -3, 1, 0)
cheatsTabBtn.Position = UDim2.new(0.5, 3, 0, 0)
cheatsTabBtn.BackgroundColor3 = Color3.fromRGB(36, 40, 52)
cheatsTabBtn.BorderSizePixel = 0
cheatsTabBtn.Text = "РОЗДІЛ ЧИТИ (10+)"
cheatsTabBtn.TextColor3 = Color3.fromRGB(210, 220, 240)
cheatsTabBtn.TextSize = 11
cheatsTabBtn.Font = Enum.Font.GothamBold
safeSetParent(cheatsTabBtn, tabsBar)

local cheatsTabCorner = Instance.new("UICorner")
cheatsTabCorner.CornerRadius = UDim.new(0, 8)
safeSetParent(cheatsTabCorner, cheatsTabBtn)

local saversPage = Instance.new("Frame")
saversPage.Name = "SaversPage"
saversPage.Size = UDim2.new(1, -16, 1, -84)
saversPage.Position = UDim2.new(0, 8, 0, 78)
saversPage.BackgroundTransparency = 1
saversPage.ClipsDescendants = true
safeSetParent(saversPage, mainFrame)

local cheatsPage = Instance.new("Frame")
cheatsPage.Name = "CheatsPage"
cheatsPage.Size = UDim2.new(1, -16, 1, -84)
cheatsPage.Position = UDim2.new(0, 8, 0, 78)
cheatsPage.BackgroundTransparency = 1
cheatsPage.ClipsDescendants = true
cheatsPage.Visible = false
safeSetParent(cheatsPage, mainFrame)

saversTabBtn.MouseButton1Click:Connect(function()
	saversPage.Visible = true
	cheatsPage.Visible = false
	saversTabBtn.BackgroundColor3 = Color3.fromRGB(48, 95, 210)
	saversTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	cheatsTabBtn.BackgroundColor3 = Color3.fromRGB(36, 40, 52)
	cheatsTabBtn.TextColor3 = Color3.fromRGB(210, 220, 240)
end)

cheatsTabBtn.MouseButton1Click:Connect(function()
	saversPage.Visible = false
	cheatsPage.Visible = true
	cheatsTabBtn.BackgroundColor3 = Color3.fromRGB(165, 55, 75)
	cheatsTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	saversTabBtn.BackgroundColor3 = Color3.fromRGB(36, 40, 52)
	saversTabBtn.TextColor3 = Color3.fromRGB(210, 220, 240)
end)

local statsCard = Instance.new("Frame")
statsCard.Size = UDim2.new(1, 0, 0, 54)
statsCard.BackgroundColor3 = Color3.fromRGB(27, 30, 38)
statsCard.BackgroundTransparency = 0.2
statsCard.BorderSizePixel = 0
safeSetParent(statsCard, saversPage)

local statsCorner = Instance.new("UICorner")
statsCorner.CornerRadius = UDim.new(0, 8)
safeSetParent(statsCorner, statsCard)

local pingPlayersLabel = Instance.new("TextLabel")
pingPlayersLabel.Size = UDim2.new(1, -12, 0, 22)
pingPlayersLabel.Position = UDim2.new(0, 6, 0, 4)
pingPlayersLabel.BackgroundTransparency = 1
pingPlayersLabel.Text = "Пінг: -- ms | Гравців: 0/9"
pingPlayersLabel.TextColor3 = Color3.fromRGB(120, 225, 165)
pingPlayersLabel.TextSize = 12
pingPlayersLabel.Font = Enum.Font.GothamBold
pingPlayersLabel.TextXAlignment = Enum.TextXAlignment.Left
safeSetParent(pingPlayersLabel, statsCard)

local serverInfoLabel = Instance.new("TextLabel")
serverInfoLabel.Size = UDim2.new(1, -12, 0, 20)
serverInfoLabel.Position = UDim2.new(0, 6, 0, 28)
serverInfoLabel.BackgroundTransparency = 1
serverInfoLabel.Text = "Place: " .. tostring(game.PlaceId)
serverInfoLabel.TextColor3 = Color3.fromRGB(185, 198, 225)
serverInfoLabel.TextSize = 10
serverInfoLabel.Font = Enum.Font.Gotham
serverInfoLabel.TextXAlignment = Enum.TextXAlignment.Left
serverInfoLabel.TextTruncate = Enum.TextTruncate.AtEnd
safeSetParent(serverInfoLabel, statsCard)

local refreshBtn = Instance.new("TextButton")
refreshBtn.Name = "RefreshBtn"
refreshBtn.Size = UDim2.new(0.25, -3, 0, 30)
refreshBtn.Position = UDim2.new(0, 0, 0, 60)
refreshBtn.BackgroundColor3 = Color3.fromRGB(42, 130, 90)
refreshBtn.BorderSizePixel = 0
refreshBtn.Text = "ОНОВИТИ"
refreshBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
refreshBtn.TextSize = 9
refreshBtn.Font = Enum.Font.GothamBold
safeSetParent(refreshBtn, saversPage)

local refreshCorner = Instance.new("UICorner")
refreshCorner.CornerRadius = UDim.new(0, 8)
safeSetParent(refreshCorner, refreshBtn)

local zeroNineBtn = Instance.new("TextButton")
zeroNineBtn.Name = "ZeroNineBtn"
zeroNineBtn.Size = UDim2.new(0.25, -3, 0, 30)
zeroNineBtn.Position = UDim2.new(0.25, 1, 0, 60)
zeroNineBtn.BackgroundColor3 = Color3.fromRGB(48, 120, 200)
zeroNineBtn.BorderSizePixel = 0
zeroNineBtn.Text = "ДЕ 0/9"
zeroNineBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
zeroNineBtn.TextSize = 9
zeroNineBtn.Font = Enum.Font.GothamBold
safeSetParent(zeroNineBtn, saversPage)

local zeroNineCorner = Instance.new("UICorner")
zeroNineCorner.CornerRadius = UDim.new(0, 8)
safeSetParent(zeroNineCorner, zeroNineBtn)

local tpPlayerBtn = Instance.new("TextButton")
tpPlayerBtn.Name = "TpPlayerBtn"
tpPlayerBtn.Size = UDim2.new(0.25, -3, 0, 30)
tpPlayerBtn.Position = UDim2.new(0.5, 2, 0, 60)
tpPlayerBtn.BackgroundColor3 = Color3.fromRGB(165, 110, 35)
tpPlayerBtn.BorderSizePixel = 0
tpPlayerBtn.Text = "ТП ГРАВЕЦЬ"
tpPlayerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
tpPlayerBtn.TextSize = 9
tpPlayerBtn.Font = Enum.Font.GothamBold
safeSetParent(tpPlayerBtn, saversPage)

local tpPlayerCorner = Instance.new("UICorner")
tpPlayerCorner.CornerRadius = UDim.new(0, 8)
safeSetParent(tpPlayerCorner, tpPlayerBtn)

local escapeBtn = Instance.new("TextButton")
escapeBtn.Name = "EscapeBtn"
escapeBtn.Size = UDim2.new(0.25, -2, 0, 30)
escapeBtn.Position = UDim2.new(0.75, 2, 0, 60)
escapeBtn.BackgroundColor3 = Color3.fromRGB(175, 50, 70)
escapeBtn.BorderSizePixel = 0
escapeBtn.Text = "ВТЕЧА!"
escapeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
escapeBtn.TextSize = 9
escapeBtn.Font = Enum.Font.GothamBold
safeSetParent(escapeBtn, saversPage)

local escapeCorner = Instance.new("UICorner")
escapeCorner.CornerRadius = UDim.new(0, 8)
safeSetParent(escapeCorner, escapeBtn)

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, 0, 0, 18)
statusLabel.Position = UDim2.new(0, 0, 0, 96)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Статус: усі сейвери 1-7 + 100 готові"
statusLabel.TextColor3 = Color3.fromRGB(220, 185, 110)
statusLabel.TextSize = 11
statusLabel.Font = Enum.Font.GothamSemibold
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
safeSetParent(statusLabel, saversPage)

local saversScroll = Instance.new("ScrollingFrame")
saversScroll.Size = UDim2.new(1, 0, 1, -118)
saversScroll.Position = UDim2.new(0, 0, 0, 118)
saversScroll.BackgroundColor3 = Color3.fromRGB(27, 30, 38)
saversScroll.BackgroundTransparency = 0.25
saversScroll.BorderSizePixel = 0
saversScroll.ScrollBarThickness = 4
saversScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
safeSetParent(saversScroll, saversPage)

local scrollCorner = Instance.new("UICorner")
scrollCorner.CornerRadius = UDim.new(0, 8)
safeSetParent(scrollCorner, saversScroll)

local scrollLayout = Instance.new("UIListLayout")
scrollLayout.Padding = UDim.new(0, 6)
safeSetParent(scrollLayout, saversScroll)

local scrollPadding = Instance.new("UIPadding")
scrollPadding.PaddingTop = UDim.new(0, 6)
scrollPadding.PaddingBottom = UDim.new(0, 6)
scrollPadding.PaddingLeft = UDim.new(0, 6)
scrollPadding.PaddingRight = UDim.new(0, 6)
safeSetParent(scrollPadding, saversScroll)

local cheatStatusLabel = Instance.new("TextLabel")
cheatStatusLabel.Size = UDim2.new(1, 0, 0, 20)
cheatStatusLabel.Position = UDim2.new(0, 0, 0, 0)
cheatStatusLabel.BackgroundTransparency = 1
cheatStatusLabel.Text = "Клавіша E: меню | Розширений набір функцій"
cheatStatusLabel.TextColor3 = Color3.fromRGB(220, 185, 110)
cheatStatusLabel.TextSize = 10
cheatStatusLabel.Font = Enum.Font.GothamBold
cheatStatusLabel.TextXAlignment = Enum.TextXAlignment.Left
safeSetParent(cheatStatusLabel, cheatsPage)

local cheatsScroll = Instance.new("ScrollingFrame")
cheatsScroll.Size = UDim2.new(1, 0, 1, -24)
cheatsScroll.Position = UDim2.new(0, 0, 0, 24)
cheatsScroll.BackgroundTransparency = 1
cheatsScroll.BorderSizePixel = 0
cheatsScroll.ScrollBarThickness = 4
cheatsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
safeSetParent(cheatsScroll, cheatsPage)

local cheatsLayout = Instance.new("UIListLayout")
cheatsLayout.Padding = UDim.new(0, 6)
safeSetParent(cheatsLayout, cheatsScroll)

local function createToggleCard(parentFrame, titleText, descText)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(1, -6, 0, 62)
	card.BackgroundColor3 = Color3.fromRGB(27, 30, 38)
	card.BackgroundTransparency = 0.2
	card.BorderSizePixel = 0
	safeSetParent(card, parentFrame)

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	safeSetParent(corner, card)

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(0.66, -8, 0, 22)
	title.Position = UDim2.new(0, 10, 0, 6)
	title.BackgroundTransparency = 1
	title.Text = titleText
	title.TextColor3 = Color3.fromRGB(240, 245, 255)
	title.TextSize = 12
	title.Font = Enum.Font.GothamBold
	title.TextXAlignment = Enum.TextXAlignment.Left
	safeSetParent(title, card)

	local desc = Instance.new("TextLabel")
	desc.Size = UDim2.new(0.66, -8, 0, 26)
	desc.Position = UDim2.new(0, 10, 0, 28)
	desc.BackgroundTransparency = 1
	desc.Text = descText
	desc.TextColor3 = Color3.fromRGB(165, 178, 205)
	desc.TextSize = 10
	desc.Font = Enum.Font.Gotham
	desc.TextXAlignment = Enum.TextXAlignment.Left
	desc.TextWrapped = true
	safeSetParent(desc, card)

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.31, -8, 0, 34)
	btn.Position = UDim2.new(0.68, 0, 0.5, -17)
	btn.BackgroundColor3 = Color3.fromRGB(55, 62, 78)
	btn.BorderSizePixel = 0
	btn.Text = "ВИМК"
	btn.TextColor3 = Color3.fromRGB(235, 240, 250)
	btn.TextSize = 11
	btn.Font = Enum.Font.GothamBold
	safeSetParent(btn, card)

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 8)
	safeSetParent(btnCorner, btn)

	return btn
end

local autoGuiBtn = createToggleCard(cheatsScroll, "АВТО-ГУІ ПРИ ПЕРЕЗАХОДІ", "ГУІ автоматично з'являється після перезаходу")
local autoPickupBtn = createToggleCard(cheatsScroll, "АВТО-ПІДБІР (Auto Egg/Loot)", "Активує ближні ProximityPrompt та збір яєць")
local speedJumpBtn = createToggleCard(cheatsScroll, "ШВИДКИЙ БІГ + СТРИБОК", "Підвищує швидкість пересування і висоту стрибка")
local noclipBtn = createToggleCard(cheatsScroll, "НОУКЛІП (Noclip)", "Проходження крізь стіни та перешкоди")
local aimbotBtn = createToggleCard(cheatsScroll, "АЇМБОТ (Aimbot)", "Наводить камеру на найближчого гравця")
local espBtn = createToggleCard(cheatsScroll, "ЕСП (ESP Box + Нік)", "Підсвітка гравців крізь стіни та дистанція")
local flyBtn = createToggleCard(cheatsScroll, "ФЛАЙ (Fly)", "Політ за камерою (WASD / джойстик)")
local antiKbBtn = createToggleCard(cheatsScroll, "АНТИ-ВІДКИД (No Knockback)", "Прибирає відкидання та сторонні імпульси")
local antiKillBtn = createToggleCard(cheatsScroll, "АНТИ-ВБИВСТВО (Anti-Kill)", "Захист від смерті, HP та падіння/Ragdoll")
local antiBossBtn = createToggleCard(cheatsScroll, "АНТИ-БОСИ (Egg Thief Safe)", "Боси не чіпають при крадіжці яєць і втечі")

local speedBox = Instance.new("Frame")
speedBox.Size = UDim2.new(1, -6, 0, 46)
speedBox.BackgroundColor3 = Color3.fromRGB(27, 30, 38)
speedBox.BackgroundTransparency = 0.2
speedBox.BorderSizePixel = 0
safeSetParent(speedBox, cheatsScroll)

local speedCorner = Instance.new("UICorner")
speedCorner.CornerRadius = UDim.new(0, 8)
safeSetParent(speedCorner, speedBox)

local flySpeedLabel = Instance.new("TextLabel")
flySpeedLabel.Size = UDim2.new(0.54, -8, 1, 0)
flySpeedLabel.Position = UDim2.new(0, 10, 0, 0)
flySpeedLabel.BackgroundTransparency = 1
flySpeedLabel.Text = "Швидкість Fly: " .. tostring(savedConfig.flySpeed)
flySpeedLabel.TextColor3 = Color3.fromRGB(220, 230, 250)
flySpeedLabel.TextSize = 12
flySpeedLabel.Font = Enum.Font.GothamBold
flySpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
safeSetParent(flySpeedLabel, speedBox)

local speedDownBtn = Instance.new("TextButton")
speedDownBtn.Size = UDim2.new(0.2, -4, 0, 30)
speedDownBtn.Position = UDim2.new(0.56, 0, 0.5, -15)
speedDownBtn.BackgroundColor3 = Color3.fromRGB(50, 56, 72)
speedDownBtn.BorderSizePixel = 0
speedDownBtn.Text = "-15"
speedDownBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
speedDownBtn.TextSize = 11
speedDownBtn.Font = Enum.Font.GothamBold
safeSetParent(speedDownBtn, speedBox)

local sdCorner = Instance.new("UICorner")
sdCorner.CornerRadius = UDim.new(0, 6)
safeSetParent(sdCorner, speedDownBtn)

local speedUpBtn = Instance.new("TextButton")
speedUpBtn.Size = UDim2.new(0.2, -4, 0, 30)
speedUpBtn.Position = UDim2.new(0.78, 0, 0.5, -15)
speedUpBtn.BackgroundColor3 = Color3.fromRGB(48, 95, 210)
speedUpBtn.BorderSizePixel = 0
speedUpBtn.Text = "+15"
speedUpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
speedUpBtn.TextSize = 11
speedUpBtn.Font = Enum.Font.GothamBold
safeSetParent(speedUpBtn, speedBox)

local suCorner = Instance.new("UICorner")
suCorner.CornerRadius = UDim.new(0, 6)
safeSetParent(suCorner, speedUpBtn)

task.wait()
cheatsScroll.CanvasSize = UDim2.new(0, 0, 0, cheatsLayout.AbsoluteContentSize.Y + 10)

local autoShowGuiEnabled = savedConfig.autoShowGui ~= false
local autoPickupEnabled = savedConfig.autoPickup == true
local speedJumpEnabled = savedConfig.speedJump == true
local noclipEnabled = savedConfig.noclip == true
local aimbotEnabled = savedConfig.aimbot == true
local espEnabled = savedConfig.esp == true
local flyEnabled = savedConfig.fly == true
local antiKbEnabled = savedConfig.antiKb == true
local antiKillEnabled = savedConfig.antiKill == true
local antiBossEnabled = savedConfig.antiBoss == true
local flySpeed = tonumber(savedConfig.flySpeed) or 60
local customWalkSpeed = tonumber(savedConfig.walkSpeed) or 32
local customJumpPower = tonumber(savedConfig.jumpPower) or 75

local function syncStateToTeleport()
	local statePayload = {
		autoShowGui = autoShowGuiEnabled,
		autoPickup = autoPickupEnabled,
		speedJump = speedJumpEnabled,
		noclip = noclipEnabled,
		aimbot = aimbotEnabled,
		esp = espEnabled,
		fly = flyEnabled,
		antiKb = antiKbEnabled,
		antiKill = antiKillEnabled,
		antiBoss = antiBossEnabled,
		flySpeed = flySpeed,
		walkSpeed = customWalkSpeed,
		jumpPower = customJumpPower
	}
	savedConfig = statePayload

	pcall(function()
		TeleportService:SetTeleportSetting("EggStealCheatState", HttpService:JSONEncode(statePayload))
	end)

	return statePayload
end

local function showGuiNow()
	if gui and gui.Parent then
		reopenBtn.Visible = false
		mainFrame.Visible = true
	end
end

local function setToggleVisual(btn, state)
	if state then
		btn.BackgroundColor3 = Color3.fromRGB(45, 150, 95)
		btn.Text = "УВІМК"
	else
		btn.BackgroundColor3 = Color3.fromRGB(55, 62, 78)
		btn.Text = "ВИМК"
	end
end

speedDownBtn.MouseButton1Click:Connect(function()
	flySpeed = math.max(15, flySpeed - 15)
	customWalkSpeed = math.max(16, customWalkSpeed - 6)
	flySpeedLabel.Text = "Швидкість Fly: " .. tostring(flySpeed)
	syncStateToTeleport()
end)

speedUpBtn.MouseButton1Click:Connect(function()
	flySpeed = math.min(300, flySpeed + 15)
	customWalkSpeed = math.min(120, customWalkSpeed + 8)
	flySpeedLabel.Text = "Швидкість Fly: " .. tostring(flySpeed)
	syncStateToTeleport()
end)

local function isBossRelatedName(nameStr)
	local lower = string.lower(nameStr or "")
	local keywords = {
		"boss", "бос", "enemy", "guard", "monster", "mutant",
		"egg", "thief", "steal", "охорон", "ворог", "монстр"
	}
	for _, kw in ipairs(keywords) do
		if string.find(lower, kw, 1, true) then
			return true
		end
	end
	return false
end

local function neutralizeNearbyBossParts(rootPos)
	if not rootPos then
		return
	end
	for _, desc in ipairs(workspace:GetDescendants()) do
		if desc:IsA("BasePart") and player.Character and not desc:IsDescendantOf(player.Character) then
			local parentModel = desc:FindFirstAncestorOfClass("Model")
			local isBossModel = false
			if parentModel and parentModel ~= workspace then
				local hasHum = parentModel:FindFirstChildOfClass("Humanoid") ~= nil
				if hasHum or isBossRelatedName(parentModel.Name) then
					isBossModel = true
				end
			end
			if (isBossModel or isBossRelatedName(desc.Name)) and (desc.Position - rootPos).Magnitude <= 45 then
				pcall(function()
					desc.CanTouch = false
				end)
			end
		end
	end
end

local function triggerNearbyPrompts(rootPos)
	if not rootPos then
		return
	end
	for _, desc in ipairs(workspace:GetDescendants()) do
		if desc:IsA("ProximityPrompt") and desc.Enabled then
			local parentObj = desc.Parent
			local pos = nil
			if parentObj and parentObj:IsA("BasePart") then
				pos = parentObj.Position
			elseif parentObj and parentObj:IsA("Model") and parentObj.PrimaryPart then
				pos = parentObj.PrimaryPart.Position
			end
			if pos and (pos - rootPos).Magnitude <= (desc.MaxActivationDistance + 8) then
				pcall(function()
					fireproximityprompt(desc)
				end)
			end
		end
	end
end

local espObjects = {}

local function clearEspForPlayer(plr)
	if espObjects[plr] then
		for _, obj in ipairs(espObjects[plr]) do
			if obj and obj.Parent then
				obj:Destroy()
			end
		end
		espObjects[plr] = nil
	end
end

local function clearAllEsp()
	for plr, _ in pairs(espObjects) do
		clearEspForPlayer(plr)
	end
end

local function applyEspToCharacter(plr, char)
	if not espEnabled or plr == player or not char then
		return
	end
	clearEspForPlayer(plr)

	local created = {}

	local hl = Instance.new("Highlight")
	hl.Name = "CheatEspHighlight"
	hl.FillColor = Color3.fromRGB(255, 65, 85)
	hl.OutlineColor = Color3.fromRGB(255, 235, 120)
	hl.FillTransparency = 0.55
	hl.OutlineTransparency = 0
	hl.Adornee = char
	safeSetParent(hl, char)
	table.insert(created, hl)

	local head = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
	if head then
		local bb = Instance.new("BillboardGui")
		bb.Name = "CheatEspTag"
		bb.Size = UDim2.new(0, 140, 0, 36)
		bb.StudsOffset = Vector3.new(0, 2.8, 0)
		bb.AlwaysOnTop = true
		bb.Adornee = head
		safeSetParent(bb, head)

		local lbl = Instance.new("TextLabel")
		lbl.Name = "Info"
		lbl.Size = UDim2.new(1, 0, 1, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = plr.DisplayName
		lbl.TextColor3 = Color3.fromRGB(255, 240, 140)
		lbl.TextStrokeTransparency = 0.3
		lbl.TextSize = 12
		lbl.Font = Enum.Font.GothamBold
		safeSetParent(lbl, bb)

		table.insert(created, bb)
	end

	espObjects[plr] = created
end

local function refreshAllEsp()
	clearAllEsp()
	if not espEnabled then
		return
	end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character then
			applyEspToCharacter(plr, plr.Character)
		end
	end
end

for _, plr in ipairs(Players:GetPlayers()) do
	if plr ~= player then
		plr.CharacterAdded:Connect(function(char)
			task.wait(0.2)
			if espEnabled then
				applyEspToCharacter(plr, char)
			end
		end)
	end
end

Players.PlayerAdded:Connect(function(plr)
	if plr ~= player then
		plr.CharacterAdded:Connect(function(char)
			task.wait(0.2)
			if espEnabled then
				applyEspToCharacter(plr, char)
			end
		end)
	end
end)

Players.PlayerRemoving:Connect(function(plr)
	clearEspForPlayer(plr)
end)

local flyBv = nil
local flyBg = nil

local function stopFly()
	if flyBv then
		flyBv:Destroy()
		flyBv = nil
	end
	if flyBg then
		flyBg:Destroy()
		flyBg = nil
	end
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.PlatformStand = false
	end
end

local function startFly()
	stopFly()
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not root or not hum then
		return
	end

	hum.PlatformStand = true

	flyBv = Instance.new("BodyVelocity")
	flyBv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
	flyBv.Velocity = Vector3.zero
	safeSetParent(flyBv, root)

	flyBg = Instance.new("BodyGyro")
	flyBg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
	flyBg.P = 9000
	flyBg.CFrame = root.CFrame
	safeSetParent(flyBg, root)
end

autoGuiBtn.MouseButton1Click:Connect(function()
	autoShowGuiEnabled = not autoShowGuiEnabled
	setToggleVisual(autoGuiBtn, autoShowGuiEnabled)
	if autoShowGuiEnabled then
		showGuiNow()
	end
	syncStateToTeleport()
	cheatStatusLabel.Text = autoShowGuiEnabled and "Авто-ГУІ при перезаході: УВІМК" or "Авто-ГУІ при перезаході: ВИМК"
end)

autoPickupBtn.MouseButton1Click:Connect(function()
	autoPickupEnabled = not autoPickupEnabled
	setToggleVisual(autoPickupBtn, autoPickupEnabled)
	syncStateToTeleport()
	cheatStatusLabel.Text = autoPickupEnabled and "Авто-підбір увімкнено" or "Авто-підбір вимкнено"
end)

speedJumpBtn.MouseButton1Click:Connect(function()
	speedJumpEnabled = not speedJumpEnabled
	setToggleVisual(speedJumpBtn, speedJumpEnabled)
	syncStateToTeleport()
	cheatStatusLabel.Text = speedJumpEnabled and "Швидкий біг + стрибок увімкнено" or "Швидкий біг + стрибок вимкнено"
end)

noclipBtn.MouseButton1Click:Connect(function()
	noclipEnabled = not noclipEnabled
	setToggleVisual(noclipBtn, noclipEnabled)
	syncStateToTeleport()
	cheatStatusLabel.Text = noclipEnabled and "Ноукліп увімкнено" or "Ноукліп вимкнено"
end)

espBtn.MouseButton1Click:Connect(function()
	espEnabled = not espEnabled
	setToggleVisual(espBtn, espEnabled)
	refreshAllEsp()
	syncStateToTeleport()
	cheatStatusLabel.Text = espEnabled and "ЕСП увімкнено" or "ЕСП вимкнено"
end)

aimbotBtn.MouseButton1Click:Connect(function()
	aimbotEnabled = not aimbotEnabled
	setToggleVisual(aimbotBtn, aimbotEnabled)
	syncStateToTeleport()
	cheatStatusLabel.Text = aimbotEnabled and "Аїмбот увімкнено" or "Аїмбот вимкнено"
end)

flyBtn.MouseButton1Click:Connect(function()
	flyEnabled = not flyEnabled
	setToggleVisual(flyBtn, flyEnabled)
	if flyEnabled then
		startFly()
		cheatStatusLabel.Text = "Флай увімкнено"
	else
		stopFly()
		cheatStatusLabel.Text = "Флай вимкнено"
	end
	syncStateToTeleport()
end)

antiKbBtn.MouseButton1Click:Connect(function()
	antiKbEnabled = not antiKbEnabled
	setToggleVisual(antiKbBtn, antiKbEnabled)
	syncStateToTeleport()
	cheatStatusLabel.Text = antiKbEnabled and "Анти-відкид увімкнено" or "Анти-відкид вимкнено"
end)

antiKillBtn.MouseButton1Click:Connect(function()
	antiKillEnabled = not antiKillEnabled
	setToggleVisual(antiKillBtn, antiKillEnabled)
	syncStateToTeleport()
	cheatStatusLabel.Text = antiKillEnabled and "Анти-вбивство увімкнено" or "Анти-вбивство вимкнено"
end)

antiBossBtn.MouseButton1Click:Connect(function()
	antiBossEnabled = not antiBossEnabled
	setToggleVisual(antiBossBtn, antiBossEnabled)
	syncStateToTeleport()
	cheatStatusLabel.Text = antiBossEnabled and "Анти-боси увімкнено (яйця в безпеці)" or "Анти-боси вимкнено"
end)

setToggleVisual(autoGuiBtn, autoShowGuiEnabled)
setToggleVisual(autoPickupBtn, autoPickupEnabled)
setToggleVisual(speedJumpBtn, speedJumpEnabled)
setToggleVisual(noclipBtn, noclipEnabled)
setToggleVisual(aimbotBtn, aimbotEnabled)
setToggleVisual(espBtn, espEnabled)
setToggleVisual(flyBtn, flyEnabled)
setToggleVisual(antiKbBtn, antiKbEnabled)
setToggleVisual(antiKillBtn, antiKillEnabled)
setToggleVisual(antiBossBtn, antiBossEnabled)

if autoShowGuiEnabled then
	showGuiNow()
end
if espEnabled then
	refreshAllEsp()
end
if flyEnabled then
	task.defer(startFly)
end

player.CharacterAdded:Connect(function()
	task.wait(0.3)
	if autoShowGuiEnabled then
		showGuiNow()
	end
	if espEnabled then
		refreshAllEsp()
	end
	if flyEnabled then
		startFly()
	end
end)

local function getClosestTargetHead()
	local bestHead = nil
	local bestDist = math.huge
	local viewportCenter = Vector2.new(camera.ViewportSize.X * 0.5, camera.ViewportSize.Y * 0.5)

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character then
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			local head = plr.Character:FindFirstChild("Head")
			if hum and hum.Health > 0 and head then
				local screenPos, onScreen = camera:WorldToViewportPoint(head.Position)
				if onScreen then
					local dist = (Vector2.new(screenPos.X, screenPos.Y) - viewportCenter).Magnitude
					if dist < bestDist and dist < 320 then
						bestDist = dist
						bestHead = head
					end
				end
			end
		end
	end

	return bestHead
end

RunService.Heartbeat:Connect(function()
	if not gui.Parent then
		return
	end

	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")

	if noclipEnabled and char then
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end

	if speedJumpEnabled and hum then
		hum.WalkSpeed = customWalkSpeed
		hum.UseJumpPower = true
		hum.JumpPower = customJumpPower
	end

	if autoPickupEnabled and root then
		triggerNearbyPrompts(root.Position)
	end

	if antiBossEnabled and root then
		neutralizeNearbyBossParts(root.Position)
		if hum and hum.MaxHealth > 0 and hum.Health < hum.MaxHealth then
			hum.Health = hum.MaxHealth
		end
		if not speedJumpEnabled and hum and hum.WalkSpeed < 22 then
			hum.WalkSpeed = 24
		end
		if not flyEnabled and root.AssemblyLinearVelocity.Magnitude > 90 then
			root.AssemblyLinearVelocity = Vector3.new(0, math.clamp(root.AssemblyLinearVelocity.Y, -55, 25), 0)
		end
	end

	if antiKbEnabled and root then
		for _, obj in ipairs(root:GetChildren()) do
			if obj:IsA("BodyVelocity") or obj:IsA("BodyThrust") or obj:IsA("LinearVelocity") or obj:IsA("VectorForce") then
				if not flyEnabled or obj ~= flyBv then
					obj:Destroy()
				end
			end
		end
		if not flyEnabled and root.AssemblyLinearVelocity.Magnitude > 85 then
			root.AssemblyLinearVelocity = Vector3.new(0, math.clamp(root.AssemblyLinearVelocity.Y, -60, 20), 0)
		end
		root.AssemblyAngularVelocity = Vector3.zero
	end

	if antiKillEnabled and hum then
		if hum.MaxHealth > 0 and hum.Health < hum.MaxHealth then
			hum.Health = hum.MaxHealth
		end
		hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
		hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
		hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
		if hum:GetState() == Enum.HumanoidStateType.Dead or hum:GetState() == Enum.HumanoidStateType.Ragdoll then
			hum:ChangeState(Enum.HumanoidStateType.Running)
		end
		if not flyEnabled then
			hum.PlatformStand = false
		end
	end
end)

RunService.RenderStepped:Connect(function()
	if not gui.Parent then
		return
	end

	if aimbotEnabled then
		local isTouch = UserInputService.TouchEnabled
		local isRmb = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
		if isTouch or isRmb then
			local targetHead = getClosestTargetHead()
			if targetHead then
				local goalCf = CFrame.new(camera.CFrame.Position, targetHead.Position)
				camera.CFrame = camera.CFrame:Lerp(goalCf, 0.35)
			end
		end
	end

	if flyEnabled then
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if root and hum and flyBv and flyBg then
			local moveVec = Vector3.zero
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then
				moveVec += camera.CFrame.LookVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then
				moveVec -= camera.CFrame.LookVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then
				moveVec -= camera.CFrame.RightVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then
				moveVec += camera.CFrame.RightVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
				moveVec += Vector3.new(0, 1, 0)
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
				moveVec -= Vector3.new(0, 1, 0)
			end

			if moveVec.Magnitude == 0 and hum.MoveDirection.Magnitude > 0 then
				local camForward = camera.CFrame.LookVector
				local camRight = camera.CFrame.RightVector
				local flatForward = Vector3.new(camForward.X, 0, camForward.Z)
				local flatRight = Vector3.new(camRight.X, 0, camRight.Z)
				if flatForward.Magnitude > 0 and flatRight.Magnitude > 0 then
					flatForward = flatForward.Unit
					flatRight = flatRight.Unit
					local forwardAmount = hum.MoveDirection:Dot(flatForward)
					local rightAmount = hum.MoveDirection:Dot(flatRight)
					moveVec = (camForward * forwardAmount) + (camRight * rightAmount)
				end
			end

			if moveVec.Magnitude > 0 then
				flyBv.Velocity = moveVec.Unit * flySpeed
			else
				flyBv.Velocity = Vector3.zero
			end
			flyBg.CFrame = camera.CFrame
		end
	end
end)

local function getPingMs()
	local ok, pingSec = pcall(function()
		return player:GetNetworkPing()
	end)
	if ok and type(pingSec) == "number" then
		return math.max(1, math.floor(pingSec * 1000))
	end
	return 0
end

local function getMaxSlots()
	if Players.MaxPlayers > 0 then
		return Players.MaxPlayers
	end
	return 9
end

local function updateStats()
	local pingMs = getPingMs()
	local count = #Players:GetPlayers()
	local maxPlr = getMaxSlots()
	local tag = (count == 1) and " [1 ГРАВЕЦЬ]" or ((count == 0) and " [0/9]" or "")
	pingPlayersLabel.Text = "Пінг: " .. tostring(pingMs) .. " ms | Гравців: " .. tostring(count) .. "/" .. tostring(maxPlr) .. tag
	serverInfoLabel.Text = "Place: " .. tostring(game.PlaceId) .. " | JobId: " .. (game.JobId ~= "" and game.JobId or "Studio")

	if espEnabled then
		local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		for plr, objs in pairs(espObjects) do
			local char = plr.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			for _, obj in ipairs(objs) do
				if obj:IsA("BillboardGui") then
					local info = obj:FindFirstChild("Info")
					if info and root and myRoot then
						local dist = math.floor((root.Position - myRoot.Position).Magnitude)
						local hp = hum and math.floor(hum.Health) or 0
						info.Text = plr.DisplayName .. " [" .. tostring(hp) .. " HP | " .. tostring(dist) .. "m]"
					end
				end
			end
		end
	end
end

local function getRootPart(char)
	if not char then
		return nil
	end
	return char:FindFirstChild("HumanoidRootPart")
end

local function teleportToCFrame(targetCf)
	if not targetCf then
		return false
	end
	local char = player.Character
	local myRoot = getRootPart(char)
	if char and myRoot then
		if flyEnabled and flyBv then
			flyBv.Velocity = Vector3.zero
		end
		myRoot.AssemblyLinearVelocity = Vector3.zero
		myRoot.AssemblyAngularVelocity = Vector3.zero
		char:PivotTo(targetCf + Vector3.new(0, 3.5, 0))
		return true
	end
	return false
end

local saverListIds = { 1, 2, 3, 4, 5, 6, 7, 100 }

local function getFallbackSaverCFrame(index)
	local baseCf = CFrame.new(0, 8, 0)
	local spawnObj = workspace:FindFirstChildWhichIsA("SpawnLocation", true)
	if spawnObj then
		baseCf = spawnObj.CFrame + Vector3.new(0, 4, 0)
	else
		local myRoot = getRootPart(player.Character)
		if myRoot then
			baseCf = CFrame.new(myRoot.Position.X, math.max(myRoot.Position.Y, 6), myRoot.Position.Z)
		end
	end

	local angle = (index / 100) * math.pi * 2
	local radius = 14 + ((index % 7) * 6)
	local offset = Vector3.new(math.cos(angle) * radius, 0, math.sin(angle) * radius)
	return baseCf + offset
end

local function findSaverObject(index)
	local namesToCheck = {
		"Saver" .. tostring(index),
		"Saver_" .. tostring(index),
		"Saver " .. tostring(index),
		"Сейвер" .. tostring(index),
		"Сейвер_" .. tostring(index),
		"Сейвер " .. tostring(index),
		"Zone" .. tostring(index),
		"Base" .. tostring(index),
		"Slot" .. tostring(index),
		tostring(index)
	}

	for _, name in ipairs(namesToCheck) do
		local found = workspace:FindFirstChild(name, true)
		if found then
			if found:IsA("BasePart") then
				return found.CFrame, true
			elseif found:IsA("Model") then
				if found.PrimaryPart then
					return found.PrimaryPart.CFrame, true
				end
				local part = found:FindFirstChildWhichIsA("BasePart", true)
				if part then
					return part.CFrame, true
				end
			end
		end
	end

	return getFallbackSaverCFrame(index), false
end

local function countOtherPlayersNear(cf, radius)
	if not cf then
		return 0
	end
	local nearCount = 0
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			local root = getRootPart(plr.Character)
			if root and (root.Position - cf.Position).Magnitude <= radius then
				nearCount += 1
			end
		end
	end
	return nearCount
end

local function hopToNewServer()
	local payload = syncStateToTeleport()
	statusLabel.Text = "Статус: перехід на інший сервер..."

	local options = Instance.new("TeleportOptions")
	options:SetTeleportData({
		EggStealCheatState = payload
	})

	local ok = pcall(function()
		TeleportService:TeleportAsync(game.PlaceId, { player }, options)
	end)
	if not ok then
		local okFallback, errFallback = pcall(function()
			TeleportService:Teleport(game.PlaceId, player)
		end)
		if not okFallback then
			statusLabel.Text = "Помилка переходу: " .. tostring(errFallback)
		end
	end
end

local function rebuildSaversList()
	for _, child in ipairs(saversScroll:GetChildren()) do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end

	local realFoundCount = 0
	local maxPlr = getMaxSlots()
	local currentCount = #Players:GetPlayers()

	for _, saverId in ipairs(saverListIds) do
		local cf, isRealObject = findSaverObject(saverId)
		if isRealObject then
			realFoundCount += 1
		end

		local nearOthers = countOtherPlayersNear(cf, 35)
		local isEmptyZone = (nearOthers == 0)

		local row = Instance.new("Frame")
		row.Name = "SaverRow_" .. tostring(saverId)
		row.Size = UDim2.new(1, 0, 0, 44)
		row.BackgroundColor3 = (saverId == 100) and Color3.fromRGB(48, 42, 66) or (isEmptyZone and Color3.fromRGB(34, 48, 44) or Color3.fromRGB(37, 41, 53))
		row.BorderSizePixel = 0
		safeSetParent(row, saversScroll)

		local rowCorner = Instance.new("UICorner")
		rowCorner.CornerRadius = UDim.new(0, 7)
		safeSetParent(rowCorner, row)

		local infoLbl = Instance.new("TextLabel")
		infoLbl.Name = "InfoLabel"
		infoLbl.Size = UDim2.new(0.68, -6, 1, -4)
		infoLbl.Position = UDim2.new(0, 6, 0, 2)
		infoLbl.BackgroundTransparency = 1
		infoLbl.TextColor3 = Color3.fromRGB(235, 240, 250)
		infoLbl.TextSize = 10
		infoLbl.Font = Enum.Font.GothamSemibold
		infoLbl.TextXAlignment = Enum.TextXAlignment.Left
		infoLbl.TextYAlignment = Enum.TextYAlignment.Center
		infoLbl.TextTruncate = Enum.TextTruncate.AtEnd

		local zoneStatus = isEmptyZone and "0 інших (вільно)" or ("Інших поруч: " .. tostring(nearOthers))
		local modeTag = isRealObject and "Об'єкт мапи" or "Авто-координата"
		infoLbl.Text = "Сейвер " .. tostring(saverId) .. " (" .. modeTag .. ") • " .. zoneStatus .. "\nПінг: " .. tostring(getPingMs()) .. " ms | Гравців: " .. tostring(currentCount) .. "/" .. tostring(maxPlr)
		safeSetParent(infoLbl, row)

		local goBtn = Instance.new("TextButton")
		goBtn.Name = "TeleportSaverBtn_" .. tostring(saverId)
		goBtn.Size = UDim2.new(0.32, -6, 0, 30)
		goBtn.Position = UDim2.new(0.68, 0, 0.5, -15)
		goBtn.BackgroundColor3 = (saverId == 100) and Color3.fromRGB(165, 80, 215) or (isEmptyZone and Color3.fromRGB(45, 145, 95) or Color3.fromRGB(48, 95, 210))
		goBtn.BorderSizePixel = 0
		goBtn.Text = isEmptyZone and "ТП (0/9)" or "ТП"
		goBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		goBtn.TextSize = 10
		goBtn.Font = Enum.Font.GothamBold
		safeSetParent(goBtn, row)

		local goCorner = Instance.new("UICorner")
		goCorner.CornerRadius = UDim.new(0, 6)
		safeSetParent(goCorner, goBtn)

		goBtn.MouseButton1Click:Connect(function()
			local targetCf = findSaverObject(saverId)
			if teleportToCFrame(targetCf) then
				statusLabel.Text = "Статус: ТП на Сейвер " .. tostring(saverId)
			else
				statusLabel.Text = "Статус: персонаж не готовий"
			end
		end)
	end

	local hopRow = Instance.new("Frame")
	hopRow.Name = "ServerHopRow"
	hopRow.Size = UDim2.new(1, 0, 0, 44)
	hopRow.BackgroundColor3 = Color3.fromRGB(42, 35, 58)
	hopRow.BorderSizePixel = 0
	safeSetParent(hopRow, saversScroll)

	local hopCorner = Instance.new("UICorner")
	hopCorner.CornerRadius = UDim.new(0, 7)
	safeSetParent(hopCorner, hopRow)

	local hopLbl = Instance.new("TextLabel")
	hopLbl.Size = UDim2.new(0.68, -6, 1, -4)
	hopLbl.Position = UDim2.new(0, 6, 0, 2)
	hopLbl.BackgroundTransparency = 1
	hopLbl.Text = "Інший сервер • Авто-ГУІ при вході\nЗараз на сервері: " .. tostring(currentCount) .. "/" .. tostring(maxPlr)
	hopLbl.TextColor3 = Color3.fromRGB(210, 185, 255)
	hopLbl.TextSize = 10
	hopLbl.Font = Enum.Font.GothamSemibold
	hopLbl.TextXAlignment = Enum.TextXAlignment.Left
	hopLbl.TextYAlignment = Enum.TextYAlignment.Center
	safeSetParent(hopLbl, hopRow)

	local hopBtn = Instance.new("TextButton")
	hopBtn.Name = "ServerHopBtn"
	hopBtn.Size = UDim2.new(0.32, -6, 0, 30)
	hopBtn.Position = UDim2.new(0.68, 0, 0.5, -15)
	hopBtn.BackgroundColor3 = Color3.fromRGB(130, 85, 210)
	hopBtn.BorderSizePixel = 0
	hopBtn.Text = "ЗМІНИТИ"
	hopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	hopBtn.TextSize = 10
	hopBtn.Font = Enum.Font.GothamBold
	safeSetParent(hopBtn, hopRow)

	local hopBtnCorner = Instance.new("UICorner")
	hopBtnCorner.CornerRadius = UDim.new(0, 6)
	safeSetParent(hopBtnCorner, hopBtn)

	hopBtn.MouseButton1Click:Connect(function()
		hopToNewServer()
	end)

	task.wait()
	saversScroll.CanvasSize = UDim2.new(0, 0, 0, scrollLayout.AbsoluteContentSize.Y + 12)
	updateStats()
	statusLabel.Text = "Статус: сейвери 1-7 + 100 активні (на мапі: " .. tostring(realFoundCount) .. ")"
end

local function teleportToEmptySaverOrServer(labelText)
	for _, saverId in ipairs(saverListIds) do
		local cf = findSaverObject(saverId)
		if cf and countOtherPlayersNear(cf, 35) == 0 then
			if teleportToCFrame(cf) then
				statusLabel.Text = "Статус: " .. labelText .. " -> Сейвер " .. tostring(saverId)
				return
			end
		end
	end

	hopToNewServer()
end

tpPlayerBtn.MouseButton1Click:Connect(function()
	local myRoot = getRootPart(player.Character)
	if not myRoot then
		statusLabel.Text = "Статус: персонаж не готовий"
		return
	end
	local closestRoot = nil
	local closestDist = math.huge
	local closestName = nil
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character then
			local otherRoot = getRootPart(plr.Character)
			if otherRoot then
				local d = (otherRoot.Position - myRoot.Position).Magnitude
				if d < closestDist then
					closestDist = d
					closestRoot = otherRoot
					closestName = plr.DisplayName
				end
			end
		end
	end
	if closestRoot then
		teleportToCFrame(closestRoot.CFrame * CFrame.new(0, 0, -4))
		statusLabel.Text = "Статус: ТП до " .. tostring(closestName)
	else
		statusLabel.Text = "Статус: інших гравців немає"
	end
end)

escapeBtn.MouseButton1Click:Connect(function()
	antiBossEnabled = true
	antiKbEnabled = true
	antiKillEnabled = true
	setToggleVisual(antiBossBtn, true)
	setToggleVisual(antiKbBtn, true)
	setToggleVisual(antiKillBtn, true)
	syncStateToTeleport()
	teleportToEmptySaverOrServer("ВТЕЧА")
end)

zeroNineBtn.MouseButton1Click:Connect(function()
	teleportToEmptySaverOrServer("0/9 вільний")
end)

refreshBtn.MouseButton1Click:Connect(function()
	rebuildSaversList()
end)

TeleportService.TeleportInitFailed:Connect(function(plr, teleportResult)
	if plr == player then
		statusLabel.Text = "Помилка ТП: " .. tostring(teleportResult.Name)
	end
end)

local function toggleMenuByKey()
	if not gui.Parent then
		return
	end
	if reopenBtn.Visible then
		reopenBtn.Visible = false
		mainFrame.Visible = true
	else
		mainFrame.Visible = not mainFrame.Visible
	end
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end
	if input.KeyCode == Enum.KeyCode.E then
		toggleMenuByKey()
	end
end)

minBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
	reopenBtn.Visible = true
end)

reopenBtn.MouseButton1Click:Connect(function()
	reopenBtn.Visible = false
	mainFrame.Visible = true
end)

closeBtn.MouseButton1Click:Connect(function()
	aimbotEnabled = false
	espEnabled = false
	flyEnabled = false
	noclipEnabled = false
	speedJumpEnabled = false
	autoPickupEnabled = false
	antiKbEnabled = false
	antiKillEnabled = false
	antiBossEnabled = false
	clearAllEsp()
	stopFly()
	gui:Destroy()
	reopenGui:Destroy()
end)

local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil

topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

topBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

local elapsedAccum = 0
RunService.Heartbeat:Connect(function(dt)
	elapsedAccum += dt
	if elapsedAccum >= 1 then
		elapsedAccum = 0
		if gui.Parent then
			updateStats()
		end
	end
end)

Players.PlayerAdded:Connect(rebuildSaversList)
Players.PlayerRemoving:Connect(rebuildSaversList)
rebuildSaversList()
