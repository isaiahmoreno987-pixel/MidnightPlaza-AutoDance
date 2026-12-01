-- Auto Dance GUI
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local dancing = false
local danceTrack

local gui = Instance.new("ScreenGui")
gui.Name = "AutoDanceGUI"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 180, 0, 110)
frame.Position = UDim2.new(0.5, -90, 0.5, -55)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.Text = "MIDNIGHT PLAZA"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1
title.Parent = frame

local button = Instance.new("TextButton")
button.Size = UDim2.new(0.8, 0, 0, 40)
button.Position = UDim2.new(0.1, 0, 0, 50)
button.Text = "AUTO DANCE: OFF"
button.BackgroundColor3 = Color3.fromRGB(150, 40, 40)
button.TextColor3 = Color3.new(1,1,1)
button.Parent = frame

local function stopDance()
    dancing = false
    if danceTrack then
        danceTrack:Stop()
        danceTrack:Destroy()
        danceTrack = nil
    end
end

local function startDance()
    local character = player.Character
    if not character then return end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    local animator = humanoid:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = humanoid
    end

    local animation = Instance.new("Animation")
    animation.AnimationId = "rbxassetid://507771019"

    danceTrack = animator:LoadAnimation(animation)
    danceTrack.Looped = true
    danceTrack:Play()
    dancing = true
end

button.MouseButton1Click:Connect(function()
    if dancing then
        stopDance()
        button.Text = "AUTO DANCE: OFF"
        button.BackgroundColor3 = Color3.fromRGB(150, 40, 40)
    else
        startDance()
        if dancing then
            button.Text = "AUTO DANCE: ON"
            button.BackgroundColor3 = Color3.fromRGB(30, 150, 70)
        end
    end
end)

player.CharacterAdded:Connect(function()
    stopDance()
end)
