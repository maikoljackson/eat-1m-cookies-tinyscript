-- Eat 1 Million Cookies // All-in-One Script
-- Sponsored by https://tinyscript.xyz

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local lp = Players.LocalPlayer

local SITE_URL = "https://tinyscript.xyz"

if _G.TinyScriptCookieGui and _G.TinyScriptCookieGui.Parent then
    _G.TinyScriptCookieGui:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "TinyScriptCookieGui"
gui.ResetOnSpawn = false
pcall(function() gui.Parent = CoreGui end)
if not gui.Parent then gui.Parent = lp:WaitForChild("PlayerGui") end
_G.TinyScriptCookieGui = gui

local function fireAct(btn)
    if not btn then return end
    if type(firesignal) == "function" then
        pcall(firesignal, btn.Activated)
    elseif type(getconnections) == "function" then
        for _, c in ipairs(getconnections(btn.Activated)) do
            pcall(function() c:Fire() end)
        end
    end
end

local isLobby = workspace:FindFirstChild("Lobby") and workspace.Lobby:FindFirstChild("Bays") ~= nil
local isMatch = workspace:FindFirstChild("PileCookies") ~= nil

local frameHeight = isMatch and 462 or 330
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.fromOffset(276, frameHeight)
frame.Position = UDim2.new(0.02, 0, 0.25, 0)
frame.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local stroke = Instance.new("UIStroke", frame)
stroke.Color = Color3.fromRGB(255, 175, 55)
stroke.Thickness = 1.5

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, -34, 0, 26)
title.Position = UDim2.fromOffset(10, 4)
title.BackgroundTransparency = 1
title.Text = isMatch and "TINYSCRIPT // COOKIE FARM" or "TINYSCRIPT // LOBBY PARTY"
title.TextColor3 = Color3.fromRGB(255, 220, 130)
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.TextXAlignment = Enum.TextXAlignment.Left

local closeBtn = Instance.new("TextButton", frame)
closeBtn.Size = UDim2.fromOffset(22, 22)
closeBtn.Position = UDim2.new(1, -26, 0, 6)
closeBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 55)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

-- Tab Bar (Main | pls check)
local tabBar = Instance.new("Frame", frame)
tabBar.Size = UDim2.new(1, -20, 0, 26)
tabBar.Position = UDim2.fromOffset(10, 32)
tabBar.BackgroundTransparency = 1

local tabMainBtn = Instance.new("TextButton", tabBar)
tabMainBtn.Position = UDim2.fromOffset(0, 0)
tabMainBtn.Size = UDim2.fromOffset(124, 24)
tabMainBtn.Text = "Main"
tabMainBtn.Font = Enum.Font.GothamBold
tabMainBtn.TextSize = 11
tabMainBtn.TextColor3 = Color3.new(1, 1, 1)
tabMainBtn.BorderSizePixel = 0
Instance.new("UICorner", tabMainBtn).CornerRadius = UDim.new(0, 6)

local tabCheckBtn = Instance.new("TextButton", tabBar)
tabCheckBtn.Position = UDim2.fromOffset(132, 0)
tabCheckBtn.Size = UDim2.fromOffset(124, 24)
tabCheckBtn.Text = "pls check"
tabCheckBtn.Font = Enum.Font.GothamBold
tabCheckBtn.TextSize = 11
tabCheckBtn.TextColor3 = Color3.new(1, 1, 1)
tabCheckBtn.BorderSizePixel = 0
Instance.new("UICorner", tabCheckBtn).CornerRadius = UDim.new(0, 6)

local mainPage = Instance.new("Frame", frame)
mainPage.Size = UDim2.new(1, 0, 1, -100)
mainPage.Position = UDim2.fromOffset(0, 30)
mainPage.BackgroundTransparency = 1

local checkPage = Instance.new("Frame", frame)
checkPage.Size = UDim2.new(1, -20, 1, -106)
checkPage.Position = UDim2.fromOffset(10, 64)
checkPage.BackgroundTransparency = 1
checkPage.Visible = false

local function switchTab(which)
    mainPage.Visible = (which == "main")
    checkPage.Visible = (which == "check")
    tabMainBtn.BackgroundColor3 = (which == "main") and Color3.fromRGB(65, 130, 255) or Color3.fromRGB(34, 38, 50)
    tabCheckBtn.BackgroundColor3 = (which == "check") and Color3.fromRGB(65, 130, 255) or Color3.fromRGB(34, 38, 50)
end
tabMainBtn.MouseButton1Click:Connect(function() switchTab("main") end)
tabCheckBtn.MouseButton1Click:Connect(function() switchTab("check") end)
switchTab("main")

local function makeBtn(text, x, y, w, h, parent)
    local b = Instance.new("TextButton", parent or mainPage)
    b.Position = UDim2.fromOffset(x, y)
    b.Size = UDim2.fromOffset(w, h)
    b.Text = text
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 11
    b.TextColor3 = Color3.new(1, 1, 1)
    b.BackgroundColor3 = Color3.fromRGB(38, 42, 54)
    b.BorderSizePixel = 0
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    return b
end

-- pls check page
local checkMsg = Instance.new("TextLabel", checkPage)
checkMsg.Size = UDim2.new(1, 0, 0, 56)
checkMsg.Position = UDim2.fromOffset(0, 0)
checkMsg.BackgroundTransparency = 1
checkMsg.Text = "Everybody can buy their own custom script by DMing me on Discord! Click any link below to copy:"
checkMsg.TextColor3 = Color3.fromRGB(235, 240, 250)
checkMsg.Font = Enum.Font.GothamSemibold
checkMsg.TextSize = 11
checkMsg.TextWrapped = true
checkMsg.TextXAlignment = Enum.TextXAlignment.Left
checkMsg.TextYAlignment = Enum.TextYAlignment.Top

local function makeCopyLink(label, url, y)
    local b = makeBtn(label .. ": " .. url, 0, y, 256, 34, checkPage)
    b.BackgroundColor3 = Color3.fromRGB(32, 38, 52)
    b.TextColor3 = Color3.fromRGB(130, 195, 255)
    b.TextSize = 10
    b.MouseButton1Click:Connect(function()
        if type(setclipboard) == "function" then
            pcall(setclipboard, url)
            b.Text = "Copied: " .. url
            task.delay(2, function()
                if b and b.Parent then
                    b.Text = label .. ": " .. url
                end
            end)
        end
    end)
end

makeCopyLink("Website", "https://tinyscript.xyz/", 64)
makeCopyLink("Discord", "https://tinyscript.xyz/verify", 104)
makeCopyLink("Custom Service", "https://tinyscript.xyz/verify#/services", 144)

-- Sponsor Banner
local sponsorBtn = makeBtn("Sponsored by tinyscript.xyz (Copy Link)", 10, frameHeight - 34, 256, 26, frame)
sponsorBtn.BackgroundColor3 = Color3.fromRGB(30, 34, 46)
sponsorBtn.TextColor3 = Color3.fromRGB(130, 195, 255)
sponsorBtn.Font = Enum.Font.GothamBold
sponsorBtn.TextSize = 11
sponsorBtn.MouseButton1Click:Connect(function()
    if type(setclipboard) == "function" then
        pcall(setclipboard, SITE_URL)
        sponsorBtn.Text = "Copied: " .. SITE_URL
        task.delay(2, function()
            if sponsorBtn and sponsorBtn.Parent then
                sponsorBtn.Text = "Sponsored by tinyscript.xyz (Copy Link)"
            end
        end)
    end
end)

-- ============================================================================
-- LOBBY MODE
-- ============================================================================
if isLobby and not isMatch then
    local selectedMode = "Normal"
    local selectedDiff = "Easy"

    local normalBtn = makeBtn("Normal", 10, 38, 123, 30)
    local xmasBtn = makeBtn("Christmas", 143, 38, 123, 30)

    local diffs = { "Easy", "Normal", "Hard", "Impossible" }
    local diffBtns = {}
    for i, d in ipairs(diffs) do
        local col = (i - 1) % 2
        local row = math.floor((i - 1) / 2)
        diffBtns[d] = makeBtn(d, 10 + col * 133, 76 + row * 34, 123, 28)
    end

    local statusLbl = Instance.new("TextLabel", mainPage)
    statusLbl.Size = UDim2.new(1, -20, 0, 42)
    statusLbl.Position = UDim2.fromOffset(10, 148)
    statusLbl.BackgroundTransparency = 1
    statusLbl.Text = "Ready. Pick a mode and difficulty."
    statusLbl.TextColor3 = Color3.fromRGB(185, 195, 215)
    statusLbl.Font = Enum.Font.Gotham
    statusLbl.TextSize = 11
    statusLbl.TextWrapped = true
    statusLbl.TextXAlignment = Enum.TextXAlignment.Left

    local goBtn = makeBtn("JOIN BAY & START", 10, 196, 256, 36)
    goBtn.BackgroundColor3 = Color3.fromRGB(45, 150, 85)
    goBtn.Font = Enum.Font.GothamBold
    goBtn.TextSize = 12

    local function refreshLobbyUI()
        normalBtn.BackgroundColor3 = selectedMode == "Normal" and Color3.fromRGB(65, 130, 255) or Color3.fromRGB(38, 42, 54)
        xmasBtn.BackgroundColor3 = selectedMode == "Christmas" and Color3.fromRGB(205, 55, 65) or Color3.fromRGB(38, 42, 54)
        for d, b in pairs(diffBtns) do
            b.BackgroundColor3 = selectedDiff == d and Color3.fromRGB(65, 130, 255) or Color3.fromRGB(38, 42, 54)
        end
    end

    normalBtn.MouseButton1Click:Connect(function() selectedMode = "Normal"; refreshLobbyUI() end)
    xmasBtn.MouseButton1Click:Connect(function() selectedMode = "Christmas"; refreshLobbyUI() end)
    for d, b in pairs(diffBtns) do
        b.MouseButton1Click:Connect(function() selectedDiff = d; refreshLobbyUI() end)
    end
    refreshLobbyUI()

    closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

    local busy = false
    goBtn.MouseButton1Click:Connect(function()
        if busy then return end
        busy = true

        local wantXmas = (selectedMode == "Christmas")
        local bays = workspace.Lobby.Bays
        local targetBay = nil
        for _, bay in ipairs(bays:GetChildren()) do
            if (bay:GetAttribute("Xmas") == true) == wantXmas and bay:GetAttribute("State") == "empty" then
                targetBay = bay
                break
            end
        end

        if not targetBay then
            statusLbl.Text = "No empty " .. selectedMode .. " bay found!"
            statusLbl.TextColor3 = Color3.fromRGB(255, 110, 110)
            busy = false
            return
        end

        local pad = targetBay:FindFirstChild("PadFill", true) or targetBay:FindFirstChildWhichIsA("BasePart")
        local char = lp.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not pad or not hrp then
            statusLbl.Text = "Character or Pad not found."
            statusLbl.TextColor3 = Color3.fromRGB(255, 110, 110)
            busy = false
            return
        end

        statusLbl.Text = "Entering " .. targetBay.Name .. " (" .. selectedMode .. ")..."
        statusLbl.TextColor3 = Color3.fromRGB(255, 220, 100)
        char:PivotTo(pad.CFrame + Vector3.new(0, 3, 0))

        local pc = lp.PlayerGui:WaitForChild("PartyCard", 5)
        local t0 = os.clock()
        while pc and not pc.Enabled and (os.clock() - t0) < 4 do
            task.wait(0.1)
        end
        if not pc or not pc.Enabled then
            statusLbl.Text = "PartyCard did not open. Try again."
            statusLbl.TextColor3 = Color3.fromRGB(255, 110, 110)
            busy = false
            return
        end

        local body = pc.Holder.Panel.Body
        local diffVal = body.Difficulty.Value
        local moreBtn = body.Difficulty.More
        local target = selectedDiff:upper()

        for _ = 1, 10 do
            if diffVal.Text:upper() == target then break end
            fireAct(moreBtn)
            task.wait(0.18)
        end

        if diffVal.Text:upper() ~= target then
            statusLbl.Text = "Difficulty not found: " .. diffVal.Text
            statusLbl.TextColor3 = Color3.fromRGB(255, 110, 110)
            busy = false
            return
        end

        if target == "IMPOSSIBLE" then
            local face = body.Start.Bounce.Look.Face
            local locked = (face:FindFirstChild("LockPicture") and face.LockPicture.Visible)
                or (face:FindFirstChild("LockIconShadow") and face.LockIconShadow.Visible)
            if locked then
                statusLbl.Text = "IMPOSSIBLE LOCKED! Beat Hard difficulty first."
                statusLbl.TextColor3 = Color3.fromRGB(255, 95, 95)
                busy = false
                return
            end
        end

        fireAct(body.Start)
        statusLbl.Text = "Started: " .. selectedMode .. " - " .. selectedDiff
        statusLbl.TextColor3 = Color3.fromRGB(110, 255, 145)
        busy = false
    end)
    return
end

-- ============================================================================
-- IN-GAME AUTOFARM MODE
-- ============================================================================
local EatRemotes = ReplicatedStorage:WaitForChild("EatRemotes")
local EatRemote = EatRemotes:WaitForChild("Eat")
local BuyUpgradeRemote = EatRemotes:WaitForChild("BuyUpgrade")
local QuestRemote = EatRemotes:FindFirstChild("Quest")
local PileCookies = workspace:WaitForChild("PileCookies")

local farmOn = false
local colorPriority = true
local autoSell = true
local tpToCookie = true
local autoUpgrade = true
local autoBuyTools = true
local autoQuest = true

local farmBtn = makeBtn("AUTOFARM: OFF", 10, 36, 256, 28)
local prioBtn = makeBtn("COLORED PRIORITY: ON", 10, 70, 256, 28)
local sellBtn = makeBtn("AUTO-SELL (MAX): ON", 10, 104, 256, 28)
local tpBtn = makeBtn("TP TO COOKIE: ON", 10, 138, 256, 28)
local upgBtn = makeBtn("AUTO-UPGRADE (ALL): ON", 10, 172, 256, 28)
local buyBtn = makeBtn("AUTO-BUY TOOLS: ON", 10, 206, 256, 28)
local questBtn = makeBtn("AUTO QUEST: ON", 10, 240, 256, 28)
local codesBtn = makeBtn("REDEEM ALL CODES", 10, 274, 256, 28)

local statusLbl = Instance.new("TextLabel", mainPage)
statusLbl.Size = UDim2.new(1, -20, 0, 76)
statusLbl.Position = UDim2.fromOffset(10, 310)
statusLbl.BackgroundTransparency = 1
statusLbl.Text = "Ready."
statusLbl.TextColor3 = Color3.fromRGB(185, 195, 215)
statusLbl.Font = Enum.Font.Gotham
statusLbl.TextSize = 11
statusLbl.TextWrapped = true
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextYAlignment = Enum.TextYAlignment.Top

local function refreshUI()
    farmBtn.Text = "AUTOFARM: " .. (farmOn and "ON" or "OFF")
    farmBtn.BackgroundColor3 = farmOn and Color3.fromRGB(45, 150, 85) or Color3.fromRGB(38, 42, 54)

    prioBtn.Text = "COLORED PRIORITY: " .. (colorPriority and "ON" or "OFF")
    prioBtn.BackgroundColor3 = colorPriority and Color3.fromRGB(145, 85, 210) or Color3.fromRGB(38, 42, 54)

    sellBtn.Text = "AUTO-SELL (MAX): " .. (autoSell and "ON" or "OFF")
    sellBtn.BackgroundColor3 = autoSell and Color3.fromRGB(65, 130, 255) or Color3.fromRGB(38, 42, 54)

    tpBtn.Text = "TP TO COOKIE: " .. (tpToCookie and "ON" or "OFF")
    tpBtn.BackgroundColor3 = tpToCookie and Color3.fromRGB(65, 130, 255) or Color3.fromRGB(38, 42, 54)

    upgBtn.Text = "AUTO-UPGRADE (ALL): " .. (autoUpgrade and "ON" or "OFF")
    upgBtn.BackgroundColor3 = autoUpgrade and Color3.fromRGB(215, 135, 45) or Color3.fromRGB(38, 42, 54)

    buyBtn.Text = "AUTO-BUY TOOLS: " .. (autoBuyTools and "ON" or "OFF")
    buyBtn.BackgroundColor3 = autoBuyTools and Color3.fromRGB(205, 75, 145) or Color3.fromRGB(38, 42, 54)

    questBtn.Text = "AUTO QUEST: " .. (autoQuest and "ON" or "OFF")
    questBtn.BackgroundColor3 = autoQuest and Color3.fromRGB(45, 165, 155) or Color3.fromRGB(38, 42, 54)

    codesBtn.BackgroundColor3 = Color3.fromRGB(70, 80, 110)
end

closeBtn.MouseButton1Click:Connect(function()
    farmOn = false
    gui:Destroy()
end)

farmBtn.MouseButton1Click:Connect(function() farmOn = not farmOn; refreshUI() end)
prioBtn.MouseButton1Click:Connect(function() colorPriority = not colorPriority; refreshUI() end)
sellBtn.MouseButton1Click:Connect(function() autoSell = not autoSell; refreshUI() end)
tpBtn.MouseButton1Click:Connect(function() tpToCookie = not tpToCookie; refreshUI() end)
upgBtn.MouseButton1Click:Connect(function() autoUpgrade = not autoUpgrade; refreshUI() end)
buyBtn.MouseButton1Click:Connect(function() autoBuyTools = not autoBuyTools; refreshUI() end)
questBtn.MouseButton1Click:Connect(function() autoQuest = not autoQuest; refreshUI() end)
refreshUI()

local CODES = { "MERRYXMAS", "SANTA", "NORTHPOLE", "HAPPYHOLIDAYS", "100K" }
local redeeming = false
codesBtn.MouseButton1Click:Connect(function()
    if redeeming then return end
    redeeming = true
    codesBtn.Text = "REDEEMING..."
    task.spawn(function()
        local shop = lp.PlayerGui:FindFirstChild("Shop")
        local codesFrame = shop and shop:FindFirstChild("Codes", true)
        local entry = codesFrame and codesFrame:FindFirstChild("Entry") and codesFrame.Entry:FindFirstChild("Code")
        local redeemBtn = codesFrame and codesFrame:FindFirstChild("Redeem")

        if entry and redeemBtn then
            for _, code in ipairs(CODES) do
                entry.Text = code
                fireAct(redeemBtn)
                task.wait(0.6)
            end
            codesBtn.Text = "CODES REDEEMED!"
        else
            codesBtn.Text = "CODES UI NOT FOUND"
        end
        task.wait(2)
        if codesBtn and codesBtn.Parent then
            codesBtn.Text = "REDEEM ALL CODES"
        end
        redeeming = false
    end)
end)

local PRIORITY_SCORE = {
    Rainbow = 100, RainbowFar = 95,
    Shimmer = 80, ShimmerFar = 75,
    Purple = 60, PurpleFar = 55,
    Normal = 10, NormalFar = 5,
}

local function getCookiePriority(name)
    if PRIORITY_SCORE[name] then return PRIORITY_SCORE[name] end
    local lower = name:lower()
    if lower:find("rainbow") then return 95 end
    if lower:find("shimmer") or lower:find("gold") then return 75 end
    if lower:find("purple") then return 55 end
    if not lower:find("normal") then return 40 end
    return 5
end

local function pickBestCookie()
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local myPos = hrp and hrp.Position or Vector3.zero

    local bestPart, bestScore, bestDist = nil, -1, math.huge
    for _, c in ipairs(PileCookies:GetChildren()) do
        if c:IsA("BasePart") and c.Position.Y < 1000 then
            local score = colorPriority and getCookiePriority(c.Name) or 10
            local dist = (c.Position - myPos).Magnitude
            if score > bestScore or (score == bestScore and dist < bestDist) then
                bestScore = score
                bestDist = dist
                bestPart = c
            end
        end
    end
    return bestPart
end

local function findDepositPrompt()
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local myPos = hrp and hrp.Position or Vector3.zero

    local bestEnabled, bestEnabledDist = nil, math.huge
    local bestAny, bestAnyDist = nil, math.huge
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.ActionText == "Deposit" then
            local part = d.Parent
            if part and part:IsA("BasePart") then
                local dist = (part.Position - myPos).Magnitude
                if d.Enabled and dist < bestEnabledDist then
                    bestEnabled = d
                    bestEnabledDist = dist
                end
                if dist < bestAnyDist then
                    bestAny = d
                    bestAnyDist = dist
                end
            end
        end
    end
    return bestEnabled or bestAny
end

local ALL_TOOLS = { "Magnet", "Vacuum", "Drill", "Flamethrower" }
local ALL_UPGRADES = {
    "Belly", "Cash", "Hold", "Size", "Speed",
    "MagnetRange", "MagnetPull", "MagnetSpeed",
    "VacuumWidth", "VacuumPower", "VacuumReach",
    "DrillPower", "DrillSpeed", "DrillLength",
    "FlameHeat", "FlameSpread", "FlameRange"
}
local QUEST_IDS = { "eat", "deposit", "upgrade", "purple", "rainbow" }

local lastUpg = 0
local function tryAutoUpgrades()
    if (os.clock() - lastUpg) < 1.2 then return end
    lastUpg = os.clock()
    if autoBuyTools then
        for _, t in ipairs(ALL_TOOLS) do
            pcall(function() BuyUpgradeRemote:FireServer("unlock:" .. t) end)
        end
    end
    if autoUpgrade then
        for _, name in ipairs(ALL_UPGRADES) do
            pcall(function() BuyUpgradeRemote:FireServer(name) end)
        end
    end
end

local lastQuest = 0
local function tryAutoQuests()
    if not autoQuest then return end
    if (os.clock() - lastQuest) < 2.0 then return end
    lastQuest = os.clock()

    if QuestRemote then
        for _, qid in ipairs(QUEST_IDS) do
            pcall(function() QuestRemote:FireServer("claim", qid) end)
        end
    end

    local qGui = lp.PlayerGui:FindFirstChild("Quests")
    local rows = qGui and qGui:FindFirstChild("Holder") and qGui.Holder:FindFirstChild("Panel")
        and qGui.Holder.Panel:FindFirstChild("Body") and qGui.Holder.Panel.Body:FindFirstChild("Rows")
    if rows then
        for _, r in ipairs(rows:GetChildren()) do
            local count = r:FindFirstChild("Count", true)
            local claim = r:FindFirstChild("Claim", true)
            if count and count:IsA("TextLabel") and count.Text == "Done!" and claim and claim:IsA("GuiButton") then
                fireAct(claim)
            end
        end
    end
end

local function doSell()
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local pp = findDepositPrompt()
    if not pp then
        statusLbl.Text = "No Deposit prompt found!"
        return
    end

    local savedCF = char:GetPivot()
    local depPart = pp.Parent
    statusLbl.Text = "Backpack full! Selling..."
    hrp.AssemblyLinearVelocity = Vector3.zero
    char:PivotTo(depPart.CFrame + Vector3.new(0, 2, 3))
    task.wait(0.25)

    if type(fireproximityprompt) == "function" then
        pcall(fireproximityprompt, pp)
        task.wait(0.18)
        if (lp:GetAttribute("Stomach") or 0) > 0 then
            pcall(fireproximityprompt, pp)
        end
    end

    local t0 = os.clock()
    while (lp:GetAttribute("Stomach") or 0) > 0 and (os.clock() - t0) < 1.8 do
        task.wait(0.1)
    end

    tryAutoUpgrades()
    tryAutoQuests()

    if char and char.Parent and hrp and hrp.Parent then
        hrp.AssemblyLinearVelocity = Vector3.zero
        char:PivotTo(savedCF)
    end
end

task.spawn(function()
    while gui.Parent do
        local stomach = lp:GetAttribute("Stomach") or 0
        local stomachMax = lp:GetAttribute("StomachMax") or 300
        local cash = lp:GetAttribute("Cash") or 0
        local canes = lp:GetAttribute("Canes") or 0
        local diamonds = lp:GetAttribute("Diamonds") or 0

        tryAutoUpgrades()
        tryAutoQuests()

        if not farmOn then
            statusLbl.Text = string.format(
                "Stomach: %d / %d\nCash: $%d | Gems: %d | Canes: %d\ntinyscript.xyz",
                stomach, stomachMax, cash, diamonds, canes
            )
            task.wait(0.25)
        else
            if autoSell and stomach >= stomachMax then
                doSell()
                task.wait(0.2)
            else
                local target = pickBestCookie()
                if target and target.Parent then
                    local char = lp.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if tpToCookie and char and hrp and (target.Position - hrp.Position).Magnitude > 6 then
                        hrp.AssemblyLinearVelocity = Vector3.zero
                        char:PivotTo(CFrame.new(target.Position + Vector3.new(0, 3.5, 0)))
                    end
                    statusLbl.Text = string.format(
                        "Target: %s | %d / %d\nCash: $%d | Gems: %d | Canes: %d\ntinyscript.xyz",
                        target.Name, stomach, stomachMax, cash, diamonds, canes
                    )
                    EatRemote:FireServer(target.Position)
                else
                    statusLbl.Text = string.format(
                        "Scanning cookies... | %d / %d\nCash: $%d | Gems: %d | Canes: %d",
                        stomach, stomachMax, cash, diamonds, canes
                    )
                end
                local gap = lp:GetAttribute("BiteGap") or 0.45
                task.wait(math.max(0.12, gap * 0.85))
            end
        end
    end
end)
