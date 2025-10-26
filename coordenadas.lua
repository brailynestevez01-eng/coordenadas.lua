local Players = game:GetService("Players")
local player = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local savedPositions = {}

-- Espera hasta que el personaje se cargue
player.CharacterAdded:Wait()
local character = player.Character
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Función para capturar la posición
local function capturePosition()
    if rootPart then
        local pos = rootPart.Position
        table.insert(savedPositions, pos)
        -- Mensaje en consola del ejecutor
        print("Posición guardada:", pos)
    end
end

-- Conectamos la tecla C
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.C then
        capturePosition()
    end
end)

print("Coordinate Collector listo. Presiona C para guardar coordenadas.")
