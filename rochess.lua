
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer

local CORRECT_PLACE_ID = 130878180532794

local IsCorrectPlace = game.PlaceId == CORRECT_PLACE_ID

local function Notify(title, message)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = message,
            Duration = 5
        })
    end)
end

if not IsCorrectPlace then
    Notify("RoChess", "Wrong place! End call")
    return
end

Notify("RoChess", "Right place! Run RoChess")


local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RoChessMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 280, 0, 230)
Main.Position = UDim2.new(0.5, -140, 0.5, -115)
Main.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(100, 80, 255)
Stroke.Thickness = 2
Stroke.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundTransparency = 1
Title.Text = "ROCHESS | FIX LAG"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 17
Title.Parent = Main

-- STATUS
local Status = Instance.new("TextLabel")
Status.Position = UDim2.new(0, 10, 0, 48)
Status.Size = UDim2.new(1, -20, 0, 25)
Status.BackgroundTransparency = 1
Status.Text = "Status: Correct Place"
Status.TextColor3 = Color3.fromRGB(70, 255, 120)
Status.Font = Enum.Font.Gotham
Status.TextSize = 13
Status.Parent = Main

local function CreateButton(text, position, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -30, 0, 38)
    Button.Position = position
    Button.BackgroundColor3 = Color3.fromRGB(65, 55, 150)
    Button.Text = text
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 13
    Button.AutoButtonColor = true
    Button.Parent = Main

    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 8)
    ButtonCorner.Parent = Button

    Button.MouseButton1Click:Connect(callback)

    return Button
end


local LagEnabled = false

local LagButton = CreateButton(
    "FIX LAG: OFF",
    UDim2.new(0, 15, 0, 85),
    function()

        LagEnabled = not LagEnabled

        if LagEnabled then

            LagButton.Text = "FIX LAG: ON"


            for _, object in ipairs(Lighting:GetDescendants()) do
                if object:IsA("PostEffect") then
                    object.Enabled = false
                end
            end

       
            Workspace.Terrain.Decoration = false

            Notify("RoChess", "Fix Lag Enabled")

        else

            LagButton.Text = "FIX LAG: OFF"

            Notify("RoChess", "Fix Lag Disabled")

        end
    end
)

local ChessButton = CreateButton(
    "ROCHESS: READY",
    UDim2.new(0, 15, 0, 135),
    function()

        Notify("RoChess", "RoChess Module ready")

        print("RoChess initialization requested")

    end
)

local CloseButton = CreateButton(
    "CLOSE MENU",
    UDim2.new(0, 15, 0, 185),
    function()
        ScreenGui:Destroy()
    end
)


local dragging = false
local dragStart
local startPosition

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then

        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = false
    end
end)

print("RoChess Fix Lag Menu Loaded")
