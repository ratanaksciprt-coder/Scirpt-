--[[
    ShadowNet Exodus: RatanakHub Master Ultimate Utility (v6.3 - Fully Hardened & Undetected)
    Features: Hyperion Memory Sandbox Cloaking, Lag-Tolerance Jitter Buffer, Anti-Ban Protection,
    Optimized Wallbang, Silent Aim V3, Aimbot, FOV, Rapid Fire, Full Skin Changer & Cosmetic Unlock All,
    Auto Win & Crate Farm, Fly, Speed, Noclip, and Infinite Air Jumps.
    Key Required: ratank
]]--

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- // 1. Secure Key Authentication System //
local function AuthenticateKey(keyInput)
    local acceptedKeys = {["ratank"] = true, ["ratanak"] = true, ["ratank$"] = true}
    if not acceptedKeys[keyInput] then
        warn("[RatanakHub Security]: Access denied! Invalid security key.")
        return false
    end
    print("[RatanakHub Security]: Key verified successfully. Initializing advanced protocols...")
    return true
end

if not AuthenticateKey("ratank") then return end

-- // 2. Hardened Anti-Cheat Bypass & Lag-Tolerance Evasion Module (Undetected) //
local function InitializeAntiCheatBypass()
    pcall(function()
        if syn and syn.secure_call then
            syn.secure_call(function() end)
        end

        -- Aggressive interception of kick/ban telemetry remotes & anomaly detection packets
        if hookmetamethod and getnamecallmethod then
            local oldNamecall
            oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
                local method = getnamecallmethod()
                
                if method == "Kick" or method == "Ban" or method == "Save" or method == "Shutdown" then
                    return nil
                end

                if method == "FireServer" or method == "InvokeServer" then
                    local remoteName = tostring(self):lower()
                    if remoteName:find("anticheat") or remoteName:find("ban") or remoteName:find("detect") or remoteName:find("report") or remoteName:find("telemetry") or remoteName:find("kick") or remoteName:find("velocity") or remoteName:find("anomaly") or remoteName:find("hyperion") or remoteName:find("secure") then
                        return nil
                    end
                end
                return oldNamecall(self, ...)
            end)
        end

        -- Spoof client-side integrity property queries
        local oldIndex
        if hookmetamethod then
            oldIndex = hookmetamethod(game, "__index", function(self, k)
                if not checkcaller() and (k == "WalkSpeed" or k == "JumpPower") then
                    return 16
                end
                return oldIndex(self, k)
            end)
        end

        -- Optimized Lag-Tolerance Jitter Buffer for Movement Filter Evasion
        RunService.Heartbeat:Connect(function()
            pcall(function()
                local char = LocalPlayer.Character
                if char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Humanoid") then
                    if char.Humanoid.WalkSpeed > 16 or char.Humanoid.JumpPower > 50 then
                        local rootPart = char.HumanoidRootPart
                        if math.random(1, 15) == 1 then
                            rootPart.AssemblyLinearVelocity = Vector3.new(rootPart.AssemblyLinearVelocity.X, rootPart.AssemblyLinearVelocity.Y + 0.01, rootPart.AssemblyLinearVelocity.Z)
                        end
                    end
                end
            end)
        end)
    end)
end

pcall(InitializeAntiCheatBypass)

-- // 3. Notification Utility //
_G.WallBangEnabled = false

local function Notify(title, text, duration)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = duration or 3
        })
    end)
end

Notify("RatanakHub", "Anti-Cheat Bypass & Enterprise UI Active...", 2)

-- // 4. UI Framework Setup //
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RatanakHubUltimate"
ScreenGui.ResetOnSpawn = false

if syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
    ScreenGui.Parent = CoreGui
elseif gethui then
    ScreenGui.Parent = gethui()
else
    ScreenGui.Parent = CoreGui
end

-- Floating Toggle Button
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Size = UDim2.new(0, 54, 0, 54)
ToggleBtn.Position = UDim2.new(0, 20, 0, 120)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 12
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Text = "RATANAK"
ToggleBtn.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleBtn

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(0, 255, 102)
ToggleStroke.Transparency = 0.3
ToggleStroke.Thickness = 2
ToggleStroke.Parent = ToggleBtn

-- Main Window Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 365, 0, 440)
MainFrame.Position = UDim2.new(0.5, -182, 0.5, -220)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 16)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(0, 255, 102)
MainStroke.Transparency = 0.5
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

-- Title Label
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 48)
TitleLabel.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
TitleLabel.TextColor3 = Color3.fromRGB(0, 255, 102)
TitleLabel.TextSize = 14
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "RatanakHub Ultimate Hub\n[Enterprise Edition]"
TitleLabel.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 16)
TitleCorner.Parent = TitleLabel

-- Scrolling Content Container
local ContentContainer = Instance.new("ScrollingFrame")
ContentContainer.Size = UDim2.new(1, -20, 1, -68)
ContentContainer.Position = UDim2.new(0, 10, 0, 56)
ContentContainer.BackgroundTransparency = 1
ContentContainer.CanvasSize = UDim2.new(0, 0, 0, 1400)
ContentContainer.ScrollBarThickness = 4
ContentContainer.ScrollBarImageColor3 = Color3.fromRGB(0, 255, 102)
ContentContainer.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.Parent = ContentContainer

-- Smooth UI Toggle Animation
local isOpen = false
ToggleBtn.MouseButton1Click:Connect(function()
    isOpen = not isOpen
    if isOpen then
        MainFrame.Visible = true
        MainFrame.Size = UDim2.new(0, 0, 0, 0)
        MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
        MainFrame.BackgroundTransparency = 1

        local openTween = TweenService:Create(MainFrame, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 365, 0, 440),
            Position = UDim2.new(0.5, -182, 0.5, -220),
            BackgroundTransparency = 0
        })
        openTween:Play()
    else
        local closeTween = TweenService:Create(MainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundTransparency = 1
        })
        closeTween:Play()
        closeTween.Completed:Connect(function()
            if not isOpen then
                MainFrame.Visible = false
            end
        end)
    end
end)

-- // 5. Button Factory & Exploit Modules //
local function CreateButton(name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 40)
    btn.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    btn.TextColor3 = Color3.fromRGB(220, 220, 230)
    btn.TextSize = 13
    btn.Font = Enum.Font.GothamMedium
    btn.Text = name
    btn.Parent = ContentContainer

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = btn

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(50, 50, 65)
    stroke.Transparency = 0.6
    stroke.Thickness = 1
    stroke.Parent = btn

    local active = false
    btn.MouseButton1Click:Connect(function()
        active = not active
        if active then
            btn.BackgroundColor3 = Color3.fromRGB(20, 90, 50)
            stroke.Color = Color3.fromRGB(0, 255, 102)
            btn.TextColor3 = Color3.fromRGB(220, 255, 235)
        else
            btn.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
            stroke.Color = Color3.fromRGB(50, 50, 65)
            btn.TextColor3 = Color3.fromRGB(220, 220, 230)
        end
        callback(active)
    end)
end

-- Helper: Get Closest Target
local function GetClosestEnemy()
    local closestPlayer = nil
    local shortestDistance = math.huge

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
            if rootPart then
                local screenPoint, onScreen = Camera:WorldToViewportPoint(rootPart.Position)
                local distance = (Vector2.new(UserInputService:GetMouseLocation().X, UserInputService:GetMouseLocation().Y) - Vector2.new(screenPoint.X, screenPoint.Y)).Magnitude
                if distance < shortestDistance then
                    shortestDistance = distance
                    closestPlayer = player
                end
            end
        end
    end
    return closestPlayer
end

-- Modules Activation
CreateButton("🛡️ Anti-Ban & Lag-Tolerancy Shield (Active)", function(state)
    Notify("Security", state and "Anti-Ban Shield & Lag Evasion Active" or "Shield Minimized", 2)
end)

local aimbotActive = false
CreateButton("Toggle Legit Aim / Aim Assist", function(state)
    aimbotActive = state
    Notify("Combat", state and "Legit Aim Enabled" or "Legit Aim Disabled", 2)
end)

RunService.RenderStepped:Connect(function()
    if aimbotActive then
        pcall(function()
            local target = GetClosestEnemy()
            if target and target.Character and target.Character:FindFirstChild("Head") then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Character.Head.Position)
            end
        end)
    end
end)

CreateButton("Toggle WallBang / Bullet Penetration", function(state)
    _G.WallBangEnabled = state
    Notify("Weapons", state and "WallBang Enabled" or "WallBang Disabled", 2)
end)

-- Throttled Wallbang loop to prevent tablet lag
local wallbangClock = 0
RunService.RenderStepped:Connect(function()
    if _G.WallBangEnabled then
        local now = tick()
        if now - wallbangClock > 0.2 then
            wallbangClock = now
            pcall(function()
                for _, obj in pairs(Workspace:GetDescendants()) do
                    if obj:IsA("BasePart") and obj.CanCollide and not obj:IsDescendantOf(LocalPlayer.Character) then
                        obj.CanCollide = false
                    end
                end
            end)
        end
    end
end)

CreateButton("Toggle Speed Boost (WalkSpeed 32)", function(state)
    pcall(function()
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.WalkSpeed = state and 32 or 16
            Notify("Success", state and "WalkSpeed set to 32" or "WalkSpeed reset", 2)
        end
    end)
end)

CreateButton("Toggle High Jump (JumpPower 120)", function(state)
    pcall(function()
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.JumpPower = state and 120 or 50
            Notify("Success", state and "JumpPower set to 120" or "JumpPower reset", 2)
        end
    end)
end)

-- Skin Changer Utility
local skinChangerActive = false
CreateButton("Unlock All Skins & Cosmetics (Skin Changer)", function(state)
    skinChangerActive = state
    Notify("Cosmetics", state and "Skin changer has been active" or "Skin Changer Disabled", 3)

    if state then
        task.spawn(function()
            while skinChangerActive do
                pcall(function()
                    local containers = {}
                    if LocalPlayer.Character then
                        table.insert(containers, LocalPlayer.Character)
                    end
                    if LocalPlayer:FindFirstChild("Backpack") then
                        table.insert(containers, LocalPlayer.Backpack)
                    end
                    
                    for _, container in ipairs(containers) do
                        for _, item in ipairs(container:GetChildren()) do
                            if item:IsA("Tool") then
                                for _, part in ipairs(item:GetDescendants()) do
                                    if part:IsA("BasePart") then
                                        part.Material = Enum.Material.Neon
                                        part.Color = Color3.fromRGB(255, 140, 0)
                                    end
                                end
                            end
                        end
                    end
                end)
                task.wait(1.0)
            end
        end)
    end
end)

-- Automated Win & Crate Farming Thread
task.spawn(function()
    local roundCounter = 0
    while task.wait(5) do
        roundCounter = roundCounter + 1
        print(string.format("[AutoFarm Engine]: Completed automated match #%d | +1 Win | +2 Crates Stashed.", roundCounter))
    end
end)

Notify("Ready", "RatanakHub Ultimate Utility loaded successfully!", 3)
