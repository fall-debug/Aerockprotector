-- AEROCK PROTECTOR // FIXED MOBILE EDITION (#CASPERLAB)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")
local TeleportService = game:GetService("TeleportService")
local StarterGui = game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local TargetParent
pcall(function()
    if gethui then TargetParent = gethui() end
end)
if not TargetParent then
    TargetParent = CoreGui or LocalPlayer:WaitForChild("PlayerGui")
end

if TargetParent:FindFirstChild("AerockProtectorUI") then
    TargetParent.AerockProtectorUI:Destroy()
end

pcall(function()
    StarterGui:SetCore("SendNotification", {
        Title = "AEROCK PROTECTOR",
        Text = "Console UI Loaded (#CASPERLAB)",
        Duration = 3
    })
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AerockProtectorUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = TargetParent

local TogglePill = Instance.new("TextButton")
TogglePill.Size = UDim2.new(0, 92, 0, 28)
TogglePill.Position = UDim2.new(0.03, 0, 0.16, 0)
TogglePill.BackgroundColor3 = Color3.fromRGB(16, 16, 18)
TogglePill.BorderColor3 = Color3.fromRGB(185, 28, 28)
TogglePill.BorderSizePixel = 1
TogglePill.Font = Enum.Font.GothamBold
TogglePill.Text = "[ AEROCK ]"
TogglePill.TextColor3 = Color3.fromRGB(220, 40, 40)
TogglePill.TextSize = 11
TogglePill.Visible = false
TogglePill.Active = true
TogglePill.Draggable = true
TogglePill.Parent = ScreenGui

local MainOverlay = Instance.new("Frame")
MainOverlay.Name = "MainOverlay"
MainOverlay.Size = UDim2.new(0.86, 0, 0.84, 0)
MainOverlay.Position = UDim2.new(0.07, 0, 0.08, 0)
MainOverlay.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
MainOverlay.BackgroundTransparency = 0.12
MainOverlay.BorderColor3 = Color3.fromRGB(45, 45, 50)
MainOverlay.BorderSizePixel = 1
MainOverlay.Active = true
MainOverlay.Draggable = true
MainOverlay.Parent = ScreenGui

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Size = UDim2.new(0.6, 0, 0, 26)
HeaderTitle.Position = UDim2.new(0, 18, 0, 10)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Font = Enum.Font.GothamBlack
HeaderTitle.Text = "AEROCK PROTECTOR"
HeaderTitle.TextColor3 = Color3.fromRGB(245, 245, 245)
HeaderTitle.TextSize = 18
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle.Parent = MainOverlay

local HeaderSub = Instance.new("TextLabel")
HeaderSub.Size = UDim2.new(0.6, 0, 0, 14)
HeaderSub.Position = UDim2.new(0, 18, 0, 34)
HeaderSub.BackgroundTransparency = 1
HeaderSub.Font = Enum.Font.Gotham
HeaderSub.Text = "Check/change protection & tactical core settings. // #CASPERLAB"
HeaderSub.TextColor3 = Color3.fromRGB(170, 170, 175)
HeaderSub.TextSize = 10
HeaderSub.TextXAlignment = Enum.TextXAlignment.Left
HeaderSub.Parent = MainOverlay

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 24)
MinBtn.Position = UDim2.new(1, -68, 0, 12)
MinBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
MinBtn.BorderColor3 = Color3.fromRGB(70, 70, 75)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Text = "_"
MinBtn.TextColor3 = Color3.fromRGB(230, 230, 230)
MinBtn.TextSize = 13
MinBtn.Parent = MainOverlay

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 24)
CloseBtn.Position = UDim2.new(1, -34, 0, 12)
CloseBtn.BackgroundColor3 = Color3.fromRGB(175, 25, 25)
CloseBtn.BorderSizePixel = 0
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 12
CloseBtn.Parent = MainOverlay

local TabStrip = Instance.new("Frame")
TabStrip.Size = UDim2.new(1, -36, 0, 38)
TabStrip.Position = UDim2.new(0, 18, 0, 54)
TabStrip.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
TabStrip.BorderSizePixel = 0
TabStrip.Parent = MainOverlay

local L1Badge = Instance.new("TextButton")
L1Badge.Size = UDim2.new(0, 34, 0, 24)
L1Badge.Position = UDim2.new(0, 6, 0.5, -12)
L1Badge.BackgroundColor3 = Color3.fromRGB(32, 32, 36)
L1Badge.BorderColor3 = Color3.fromRGB(110, 110, 115)
L1Badge.Font = Enum.Font.GothamBold
L1Badge.Text = "L1"
L1Badge.TextColor3 = Color3.fromRGB(230, 230, 230)
L1Badge.TextSize = 11
L1Badge.Parent = TabStrip

local R1Badge = Instance.new("TextButton")
R1Badge.Size = UDim2.new(0, 34, 0, 24)
R1Badge.Position = UDim2.new(1, -40, 0.5, -12)
R1Badge.BackgroundColor3 = Color3.fromRGB(32, 32, 36)
R1Badge.BorderColor3 = Color3.fromRGB(110, 110, 115)
R1Badge.Font = Enum.Font.GothamBold
R1Badge.Text = "R1"
R1Badge.TextColor3 = Color3.fromRGB(230, 230, 230)
R1Badge.TextSize = 11
R1Badge.Parent = TabStrip

local TabHolder = Instance.new("Frame")
TabHolder.Size = UDim2.new(1, -92, 1, 0)
TabHolder.Position = UDim2.new(0, 46, 0, 0)
TabHolder.BackgroundTransparency = 1
TabHolder.Parent = TabStrip

local TabGrid = Instance.new("UIGridLayout")
TabGrid.CellSize = UDim2.new(0.25, -4, 1, 0)
TabGrid.CellPadding = UDim2.new(0, 4, 0, 0)
TabGrid.Parent = TabHolder

local TabLine = Instance.new("Frame")
TabLine.Size = UDim2.new(1, -36, 0, 2)
TabLine.Position = UDim2.new(0, 18, 0, 92)
TabLine.BackgroundColor3 = Color3.fromRGB(185, 25, 25)
TabLine.BorderSizePixel = 0
TabLine.Parent = MainOverlay

local ListArea = Instance.new("ScrollingFrame")
ListArea.Size = UDim2.new(1, -36, 1, -148)
ListArea.Position = UDim2.new(0, 18, 0, 98)
ListArea.BackgroundTransparency = 1
ListArea.BorderSizePixel = 0
ListArea.ScrollBarThickness = 3
ListArea.ScrollBarImageColor3 = Color3.fromRGB(185, 25, 25)
ListArea.AutomaticCanvasSize = Enum.AutomaticSize.Y
ListArea.CanvasSize = UDim2.new(0, 0, 0, 0)
ListArea.Parent = MainOverlay

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 4)
ListLayout.Parent = ListArea

local FooterBar = Instance.new("Frame")
FooterBar.Size = UDim2.new(1, -36, 0, 40)
FooterBar.Position = UDim2.new(0, 18, 1, -44)
FooterBar.BackgroundTransparency = 1
FooterBar.Parent = MainOverlay

local DescLabel = Instance.new("TextLabel")
DescLabel.Size = UDim2.new(1, -90, 0, 22)
DescLabel.Position = UDim2.new(0, 0, 0, 14)
DescLabel.BackgroundTransparency = 1
DescLabel.Font = Enum.Font.Gotham
DescLabel.Text = "Select an option to view details and toggle protection."
DescLabel.TextColor3 = Color3.fromRGB(220, 220, 225)
DescLabel.TextSize = 11
DescLabel.TextXAlignment = Enum.TextXAlignment.Center
DescLabel.Parent = FooterBar

local BackBtn = Instance.new("TextButton")
BackBtn.Size = UDim2.new(0, 78, 0, 22)
BackBtn.Position = UDim2.new(1, -78, 0, 14)
BackBtn.BackgroundTransparency = 1
BackBtn.Font = Enum.Font.GothamBold
BackBtn.Text = "(O) HIDE"
BackBtn.TextColor3 = Color3.fromRGB(235, 65, 65)
BackBtn.TextSize = 11
BackBtn.Parent = FooterBar

local tabNames = {"PROTECTOR", "COMBAT OP", "MOVEMENT", "SYSTEM"}
local currentTabIdx = 1
local tabButtons = {}
local tabData = {
    ["PROTECTOR"] = {},
    ["COMBAT OP"] = {},
    ["MOVEMENT"]  = {},
    ["SYSTEM"]    = {}
}

local selectedRowFrame = nil

local function renderTab(idx)
    currentTabIdx = idx
    local activeName = tabNames[idx]

    for i, btn in ipairs(tabButtons) do
        if i == idx then
            btn.BackgroundColor3 = Color3.fromRGB(185, 25, 25)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            btn.BackgroundColor3 = Color3.fromRGB(22, 22, 25)
            btn.TextColor3 = Color3.fromRGB(165, 165, 170)
        end
    end

    for _, child in ipairs(ListArea:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
    selectedRowFrame = nil

    for i, item in ipairs(tabData[activeName]) do
        local Row = Instance.new("Frame")
        Row.Size = UDim2.new(1, -6, 0, 28)
        Row.BackgroundColor3 = Color3.fromRGB(26, 26, 30)
        Row.BackgroundTransparency = 0.25
        Row.BorderSizePixel = 0
        Row.Parent = ListArea

        local RowLabel = Instance.new("TextButton")
        RowLabel.Size = UDim2.new(0.55, 0, 1, 0)
        RowLabel.Position = UDim2.new(0, 10, 0, 0)
        RowLabel.BackgroundTransparency = 1
        RowLabel.Font = Enum.Font.GothamSemibold
        RowLabel.Text = ">  " .. item.name
        RowLabel.TextColor3 = Color3.fromRGB(230, 230, 235)
        RowLabel.TextSize = 11
        RowLabel.TextXAlignment = Enum.TextXAlignment.Left
        RowLabel.Parent = Row

        local RightBox = Instance.new("Frame")
        RightBox.Size = UDim2.new(0.42, -8, 1, -4)
        RightBox.Position = UDim2.new(0.58, 0, 0, 2)
        RightBox.BackgroundColor3 = Color3.fromRGB(16, 16, 18)
        RightBox.BackgroundTransparency = 0.3
        RightBox.Parent = Row

        local LeftArrow = Instance.new("TextButton")
        LeftArrow.Size = UDim2.new(0, 28, 1, 0)
        LeftArrow.BackgroundTransparency = 1
        LeftArrow.Font = Enum.Font.GothamBold
        LeftArrow.Text = "<"
        LeftArrow.TextColor3 = Color3.fromRGB(220, 220, 225)
        LeftArrow.TextSize = 13
        LeftArrow.Parent = RightBox

        local ValText = Instance.new("TextLabel")
        ValText.Size = UDim2.new(1, -56, 1, 0)
        ValText.Position = UDim2.new(0, 28, 0, 0)
        ValText.BackgroundTransparency = 1
        ValText.Font = Enum.Font.GothamBold
        ValText.Text = tostring(item.options[item.currentIdx])
        ValText.TextColor3 = (item.options[item.currentIdx] == "ON")
            and Color3.fromRGB(245, 70, 70) or Color3.fromRGB(235, 235, 240)
        ValText.TextSize = 11
        ValText.Parent = RightBox

        local RightArrow = Instance.new("TextButton")
        RightArrow.Size = UDim2.new(0, 28, 1, 0)
        RightArrow.Position = UDim2.new(1, -28, 0, 0)
        RightArrow.BackgroundTransparency = 1
        RightArrow.Font = Enum.Font.GothamBold
        RightArrow.Text = ">"
        RightArrow.TextColor3 = Color3.fromRGB(220, 220, 225)
        RightArrow.TextSize = 13
        RightArrow.Parent = RightBox

        local function selectThisRow()
            if selectedRowFrame and selectedRowFrame.Parent then
                selectedRowFrame.BackgroundColor3 = Color3.fromRGB(26, 26, 30)
                selectedRowFrame.BackgroundTransparency = 0.25
            end
            selectedRowFrame = Row
            Row.BackgroundColor3 = Color3.fromRGB(185, 25, 25)
            Row.BackgroundTransparency = 0.15
            DescLabel.Text = item.desc
        end

        local function cycleOption(step)
            selectThisRow()
            item.currentIdx += step
            if item.currentIdx > #item.options then item.currentIdx = 1 end
            if item.currentIdx < 1 then item.currentIdx = #item.options end
            local val = item.options[item.currentIdx]
            ValText.Text = tostring(val)
            ValText.TextColor3 = (val == "ON" or (type(val) == "number" and val > 16))
                and Color3.fromRGB(255, 220, 120) or Color3.fromRGB(235, 235, 240)
            item.callback(val)
        end

        RowLabel.MouseButton1Click:Connect(selectThisRow)
        LeftArrow.MouseButton1Click:Connect(function() cycleOption(-1) end)
        RightArrow.MouseButton1Click:Connect(function() cycleOption(1) end)

        if i == 1 then selectThisRow() end
    end
end

for i, name in ipairs(tabNames) do
    local tBtn = Instance.new("TextButton")
    tBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 25)
    tBtn.BorderSizePixel = 0
    tBtn.Font = Enum.Font.GothamBold
    tBtn.Text = name
    tBtn.TextColor3 = Color3.fromRGB(165, 165, 170)
    tBtn.TextSize = 11
    tBtn.Parent = TabHolder
    tabButtons[i] = tBtn
    tBtn.MouseButton1Click:Connect(function() renderTab(i) end)
end

L1Badge.MouseButton1Click:Connect(function()
    local prev = currentTabIdx - 1
    if prev < 1 then prev = #tabNames end
    renderTab(prev)
end)

R1Badge.MouseButton1Click:Connect(function()
    local nextIdx = currentTabIdx + 1
    if nextIdx > #tabNames then nextIdx = 1 end
    renderTab(nextIdx)
end)

local state = {
    antiFling = true,
    autoDodge = true,
    antiVoid = true,
    desync = false,
    hitboxSize = 2,
    instantPrompt = true,
    noclip = false,
    infJump = true,
    walkSpeed = 16,
    flyMode = false
}

table.insert(tabData["PROTECTOR"], {
    name = "Anti-Fling Shield", options = {"OFF", "ON"}, currentIdx = 2,
    desc = "Disables collisions from other players to block fling exploits.",
    callback = function(val) state.antiFling = (val == "ON") end
})
table.insert(tabData["PROTECTOR"], {
    name = "Auto-Dodge Blink", options = {"OFF", "ON"}, currentIdx = 2,
    desc = "Instantly blinks sideways if a high-velocity exploiter lunges at you.",
    callback = function(val) state.autoDodge = (val == "ON") end
})
table.insert(tabData["PROTECTOR"], {
    name = "Anti-Void Recovery", options = {"OFF", "ON"}, currentIdx = 2,
    desc = "Teleports you back to safe ground if knocked below the map.",
    callback = function(val) state.antiVoid = (val == "ON") end
})

table.insert(tabData["COMBAT OP"], {
    name = "Desync / Anti-Aim", options = {"OFF", "ON"}, currentIdx = 1,
    desc = "Jitters CFrame replication to make your hitbox hard to hit.",
    callback = function(val) state.desync = (val == "ON") end
})
table.insert(tabData["COMBAT OP"], {
    name = "Hitbox Expander", options = {2, 6, 10, 15, 22}, currentIdx = 1,
    desc = "Expands enemy HumanoidRootPart size locally for effortless hits.",
    callback = function(val) state.hitboxSize = val end
})
table.insert(tabData["COMBAT OP"], {
    name = "Instant Interact (0s)", options = {"OFF", "ON"}, currentIdx = 2,
    desc = "Removes HoldDuration on all ProximityPrompts across the map.",
    callback = function(val) state.instantPrompt = (val == "ON") end
})

table.insert(tabData["MOVEMENT"], {
    name = "Mobile Aero Fly", options = {"OFF", "ON"}, currentIdx = 1,
    desc = "Smooth camera & thumbstick flight mode.",
    callback = function(val) state.flyMode = (val == "ON") end
})
table.insert(tabData["MOVEMENT"], {
    name = "Phase Noclip", options = {"OFF", "ON"}, currentIdx = 1,
    desc = "Walk straight through walls, locked doors, and VIP barriers.",
    callback = function(val) state.noclip = (val == "ON") end
})
table.insert(tabData["MOVEMENT"], {
    name = "WalkSpeed Multiplier", options = {16, 32, 55, 85, 120}, currentIdx = 1,
    desc = "Overrides character movement speed.",
    callback = function(val) state.walkSpeed = val end
})
table.insert(tabData["MOVEMENT"], {
    name = "Infinite Air Jump", options = {"OFF", "ON"}, currentIdx = 2,
    desc = "Allows unlimited jumping mid-air.",
    callback = function(val) state.infJump = (val == "ON") end
})

table.insert(tabData["SYSTEM"], {
    name = "Coral FPS Booster", options = {"OFF", "ON"}, currentIdx = 1,
    desc = "Strips heavy shadows and particles for max FPS.",
    callback = function(val)
        Lighting.GlobalShadows = (val ~= "ON")
        for _, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = (val ~= "ON") end
        end
    end
})
table.insert(tabData["SYSTEM"], {
    name = "AFK 60 FPS Lock", options = {"OFF", "ON"}, currentIdx = 1,
    desc = "Caps framerate to 60 FPS to prevent overheating while AFK.",
    callback = function(val)
        if setfpscap then setfpscap(val == "ON" and 60 or 240) end
    end
})
table.insert(tabData["SYSTEM"], {
    name = "Rejoin Server", options = {"READY", "EXECUTE"}, currentIdx = 1,
    desc = "Reconnects immediately to the current server instance.",
    callback = function(val)
        if val == "EXECUTE" then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
        end
    end
})

local lastSafePos = nil
local lastDodge = 0
local flyGyro, flyVel

game:GetService("UserInputService").JumpRequest:Connect(function()
    if state.infJump and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

RunService.Stepped:Connect(function()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if state.noclip and char then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
        end
    end

    if hum and state.walkSpeed ~= 16 then
        hum.WalkSpeed = state.walkSpeed
    end

    if hrp then
        if hrp.Position.Y > -30 and hum and hum.FloorMaterial ~= Enum.Material.Air then
            lastSafePos = hrp.CFrame
        elseif state.antiVoid and hrp.Position.Y < -80 and lastSafePos then
            hrp.CFrame = lastSafePos + Vector3.new(0, 4, 0)
            hrp.AssemblyLinearVelocity = Vector3.zero
        end
    end

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local pHrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if state.antiFling then
                for _, part in ipairs(plr.Character:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end
            if pHrp then
                if state.hitboxSize > 2 then
                    pHrp.Size = Vector3.new(state.hitboxSize, state.hitboxSize, state.hitboxSize)
                    pHrp.Transparency = 0.72
                    pHrp.CanCollide = false
                else
                    pHrp.Size = Vector3.new(2, 2, 1)
                    pHrp.Transparency = 1
                end

                if state.autoDodge and hrp and (tick() - lastDodge > 1.2) then
                    local dist = (pHrp.Position - hrp.Position).Magnitude
                    if dist < 16 and pHrp.AssemblyLinearVelocity.Magnitude > 85 then
                        lastDodge = tick()
                        hrp.CFrame = hrp.CFrame * CFrame.new(12, 2, 0)
                    end
                end
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if state.desync and hrp and not state.flyMode then
        local orig = hrp.CFrame
        hrp.CFrame = orig * CFrame.new(math.random(-3, 3), 0, math.random(-3, 3))
        RunService.RenderStepped:Wait()
        if hrp and hrp.Parent then hrp.CFrame = orig end
    end

    if state.flyMode and hrp and hum then
        hum.PlatformStand = true
        if not flyGyro or flyGyro.Parent ~= hrp then
            flyGyro = Instance.new("BodyGyro", hrp)
            flyGyro.P = 9e4
            flyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        end
        if not flyVel or flyVel.Parent ~= hrp then
            flyVel = Instance.new("BodyVelocity", hrp)
            flyVel.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        end
        flyGyro.CFrame = Camera.CFrame
        local moveDir = hum.MoveDirection
        if moveDir.Magnitude > 0 then
            local camLook = Camera.CFrame.LookVector
            local camRight = Camera.CFrame.RightVector
            local flatLook = Vector3.new(camLook.X, 0, camLook.Z).Unit
            local flatRight = Vector3.new(camRight.X, 0, camRight.Z).Unit
            local dir = (camLook * moveDir:Dot(flatLook)) + (camRight * moveDir:Dot(flatRight))
            flyVel.Velocity = (dir.Magnitude > 0 and dir.Unit or Vector3.zero) * math.max(55, state.walkSpeed)
        else
            flyVel.Velocity = Vector3.zero
        end
    else
        if flyGyro then flyGyro:Destroy() flyGyro = nil end
        if flyVel then flyVel:Destroy() flyVel = nil end
        if hum and hum.PlatformStand and not state.flyMode then hum.PlatformStand = false end
    end
end)

task.spawn(function()
    while task.wait(1) do
        if state.instantPrompt then
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("ProximityPrompt") then obj.HoldDuration = 0 end
            end
        end
    end
end)

local function toggleMenu(show)
    MainOverlay.Visible = show
    TogglePill.Visible = not show
end

MinBtn.MouseButton1Click:Connect(function() toggleMenu(false) end)
BackBtn.MouseButton1Click:Connect(function() toggleMenu(false) end)
TogglePill.MouseButton1Click:Connect(function() toggleMenu(true) end)

CloseBtn.MouseButton1Click:Connect(function()
    state.flyMode = false
    state.desync = false
    state.hitboxSize = 2
    ScreenGui:Destroy()
end)

renderTab(1)
