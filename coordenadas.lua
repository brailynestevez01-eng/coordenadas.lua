--[[ 
    CoordinateCollector.lua
    Captura la posición del jugador y la guarda en una tabla
--]]

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local savedPositions = {} -- Aquí guardaremos las coordenadas

-- Función para capturar la posición actual del jugador
local function capturePosition()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local pos = player.Character.HumanoidRootPart.Position
        table.insert(savedPositions, pos)
        print("Posición guardada:", pos)
    end
end

-- Conectamos la función a una tecla (por ejemplo "C")
local UserInputService = game:GetService("UserInputService")
UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
    if gameProcessedEvent then return end
    if input.KeyCode == Enum.KeyCode.C then
        capturePosition()
    end
end)

-- Función para listar posiciones guardadas
local function listPositions()
    for i, pos in ipairs(savedPositions) do
        print(i, pos)
    end
end

-- Llamar listPositions() en la consola para verlas
