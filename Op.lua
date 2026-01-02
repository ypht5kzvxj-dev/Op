--// INSTANT TP PREMIUM (ANTI BRAINROT SLOW)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local plr = Players.LocalPlayer

local function getChar()
    return plr.Character or plr.CharacterAdded:Wait()
end

local function getHRP()
    return getChar():WaitForChild("HumanoidRootPart")
end

local function getHumanoid()
    return getChar():WaitForChild("Humanoid")
end

-- UI ROOT
local gui = Instance.new("ScreenGui")
gui.Name = "PremiumTPGui"
gui.ResetOnSpawn = false
gui.Parent = gethui and gethui() or game.CoreGui

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,260,0,150)
frame.Position = UDim2.new(0.5,-130,0.65,0)
frame.BackgroundColor3 = Color3.fromRGB(18,18,18)
frame.AnchorPoint = Vector2.new(0.5,0.5)

Instance.new("UICorner", frame).CornerRadius = UDim.new(0,18)

-- DRAG
do
    local dragging, dragInput, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- TITLE
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,32)
title.BackgroundTransparency = 1
title.Text = "⚡ INSTANT TP PREMIUM"
title.TextColor3 = Color3.fromRGB(0,255,180)
title.Font = Enum.Font.GothamBold
title.TextSize = 16

-- BUTTONS
local function makeBtn(text, y)
    local b = Instance.new("TextButton", frame)
    b.Size = UDim2.new(1,-30,0,38)
    b.Position = UDim2.new(0,15,0,y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(40,40,40)
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,12)
    return b
end

local setBtn = makeBtn("SET TP", 40)
local tpBtn  = makeBtn("TP", 85)

-- LOGIC
local tpPos
local busy = false

local function noclip(state)
    for _,v in pairs(getChar():GetDescendants()) do
        if v:IsA("BasePart") then
            v.CanCollide = not state
        end
    end
end

setBtn.MouseButton1Click:Connect(function()
    tpPos = getHRP().Position + Vector3.new(0,3,0)
    setBtn.Text = "TP SAVED ✔"
    task.delay(1, function()
        setBtn.Text = "SET TP"
    end)
end)

tpBtn.MouseButton1Click:Connect(function()
    if not tpPos or busy then return end
    busy = true

    local hum = getHumanoid()
    local hrp = getHRP()

    -- SAVE
    local oldWS = hum.WalkSpeed
    local oldJP = hum.JumpPower

    -- OVERRIDE BRAINROT SLOW
    hum.WalkSpeed = 0
    hum.JumpPower = 0
    hum.AutoRotate = false

    noclip(true)
    hrp.Anchored = true
    hrp.CFrame = CFrame.new(tpPos)

    task.wait(0.15)

    hrp.Anchored = false
    noclip(false)

    hum.WalkSpeed = oldWS
    hum.JumpPower = oldJP
    hum.AutoRotate = true

    busy = false
end)
