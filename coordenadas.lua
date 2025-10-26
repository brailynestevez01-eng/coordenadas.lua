--// GUI de coordenadas para Xeno
if game.CoreGui:FindFirstChild("CoordMenu") then
    game.CoreGui.CoordMenu:Destroy()
end

local Players = game:GetService("Players")
local player = Players.LocalPlayer
repeat task.wait() until player.Character and player.Character:FindFirstChild("HumanoidRootPart")
local rootPart = player.Character:WaitForChild("HumanoidRootPart")

local savedPositions = {}

--// Crear pantalla principal
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "CoordMenu"

local Frame = Instance.new("Frame", ScreenGui)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.Size = UDim2.new(0, 220, 0, 260)
Frame.Position = UDim2.new(0.05, 0, 0.3, 0)
Frame.Active = true
Frame.Draggable = true
Frame.BorderSizePixel = 0

--// Título
local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
Title.Text = "📍 Coordenadas"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 18

--// Botón: Guardar posición
local SaveButton = Instance.new("TextButton", Frame)
SaveButton.Text = "💾 Guardar posición"
SaveButton.Size = UDim2.new(1, -10, 0, 30)
SaveButton.Position = UDim2.new(0, 5, 0, 40)
SaveButton.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
SaveButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SaveButton.Font = Enum.Font.SourceSansBold
SaveButton.TextSize = 16

--// Lista de coordenadas
local ListBox = Instance.new("ScrollingFrame", Frame)
ListBox.Position = UDim2.new(0, 5, 0, 80)
ListBox.Size = UDim2.new(1, -10, 0, 160)
ListBox.CanvasSize = UDim2.new(0, 0, 0, 0)
ListBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ListBox.BorderSizePixel = 0
ListBox.ScrollBarThickness = 6

--// Guardar coordenadas
local function refreshList()
	ListBox:ClearAllChildren()
	for i, pos in ipairs(savedPositions) do
		local btn = Instance.new("TextButton", ListBox)
		btn.Size = UDim2.new(1, -10, 0, 25)
		btn.Position = UDim2.new(0, 5, 0, (i - 1) * 28)
		btn.Text = string.format("Isla %d: (%.1f, %.1f, %.1f)", i, pos.X, pos.Y, pos.Z)
		btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
		btn.TextColor3 = Color3.fromRGB(255, 255, 255)
		btn.Font = Enum.Font.SourceSans
		btn.TextSize = 14
		btn.MouseButton1Click:Connect(function()
			rootPart.CFrame = CFrame.new(pos)
		end)
	end
	ListBox.CanvasSize = UDim2.new(0, 0, 0, #savedPositions * 28)
end

SaveButton.MouseButton1Click:Connect(function()
	local pos = rootPart.Position
	table.insert(savedPositions, pos)
	refreshList()
end)

print("✅ Menú de coordenadas cargado. Usa los botones para guardar y teletransportarte.")

