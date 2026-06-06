
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local lp = Players.LocalPlayer
local gui = lp:WaitForChild("PlayerGui")

local screen = Instance.new("ScreenGui")
screen.Name = "wm"
screen.ResetOnSpawn = false
screen.DisplayOrder = 999
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.IgnoreGuiInset = true
screen.Parent = gui

local holder = Instance.new("Frame")
holder.Size = UDim2.new(0, 400, 0, 72)
holder.Position = UDim2.new(0.5, -200, 0, 87)
holder.BackgroundTransparency = 1
holder.BorderSizePixel = 0
holder.Parent = screen

local function makeLabel(text, yPos)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 24)
	lbl.Position = UDim2.new(0, 0, 0, yPos)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Color3.fromRGB(255, 0, 0)
	lbl.TextStrokeTransparency = 0
	lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	lbl.Font = Enum.Font.GothamBlack
	lbl.TextSize = 17
	lbl.TextXAlignment = Enum.TextXAlignment.Center
	lbl.Parent = holder
	return lbl
end

local line1 = makeLabel("discord.gg/rivalsconfigs", 0)
local line2 = makeLabel("follow!", 24)
local line3 = makeLabel("SCRIPTS : Unnamed Enhancements", 48)

local colors = {
	Color3.fromRGB(255, 0, 0),
	Color3.fromRGB(255, 80, 0),
	Color3.fromRGB(255, 210, 0),
	Color3.fromRGB(160, 255, 0),
	Color3.fromRGB(0, 255, 90),
	Color3.fromRGB(0, 255, 220),
	Color3.fromRGB(0, 150, 255),
	Color3.fromRGB(80, 0, 255),
	Color3.fromRGB(210, 0, 255),
	Color3.fromRGB(255, 0, 120),
}

local idx = 1
local tweenInfo = TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

local function shiftColor()
	idx = idx % #colors + 1
	local col = colors[idx]
	TweenService:Create(line1, tweenInfo, { TextColor3 = col }):Play()
	TweenService:Create(line2, tweenInfo, { TextColor3 = col }):Play()
	TweenService:Create(line3, tweenInfo, { TextColor3 = col }):Play()
end

while true do
	task.wait(6)
	shiftColor()
end


game:GetService("Players").LocalPlayer.OnTeleport:Connect(function(State)
    if State == Enum.TeleportState.Started then
        queue_on_teleport('task.wait(8) loadstring(game:HttpGet("https://raw.githubusercontent.com/fl6d/discord.gg-rivalsconfigs/refs/heads/main/h"))()')
    end
end)