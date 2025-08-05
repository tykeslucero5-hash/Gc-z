local VirtualInputManager = game:GetService("VirtualInputManager")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- GUI (ALWAYS SPAWNS)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FastGCZ"
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 180, 0, 50)
btn.Position = UDim2.new(0.5, -90, 0.8, 0)
btn.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Text = "Fast GC-Z"
btn.TextScaled = true
btn.Parent = ScreenGui

-- SETTINGS
local GC_SLOT = Enum.KeyCode.Three -- Slot 3
local GC_Z = Enum.KeyCode.Z

local function PressKey(key)
    VirtualInputManager:SendKeyEvent(true, key, false, game)
    task.wait(0.05)
    VirtualInputManager:SendKeyEvent(false, key, false, game)
end

local function EquipSlot(slot)
    VirtualInputManager:SendKeyEvent(true, slot, false, game)
    task.wait(0.03)
    VirtualInputManager:SendKeyEvent(false, slot, false, game)
    task.wait(0.08)
end

btn.MouseButton1Click:Connect(function()
    -- â Safe equip check (won't crash)
    local equipped = false
    local char = player.Character
    if char then
        for _,v in pairs(char:GetChildren()) do
            if v:IsA("Tool") and string.find(string.lower(v.Name), "gravity") then
                equipped = true
                break
            end
        end
    end

    if not equipped then
        EquipSlot(GC_SLOT)
        task.wait(0.05)
    end
    PressKey(GC_Z)
end)

-- â Dragging
local dragging = false
local dragStart, startPos, dragInput

local function update(input)
    local delta = input.Position - dragStart
    btn.Position = UDim2.new(
        startPos.X.Scale,
        startPos.X.Offset + delta.X,
        startPos.Y.Scale,
        startPos.Y.Offset + delta.Y
    )
end

btn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = btn.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

btn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        update(input)
    end
end)
