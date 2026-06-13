

-- [[ TOUCH FLING SCRIPT ]] --

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Настройки

local FlingForce = 10^6 -- Сила отталкивания
local IsFlinging = true -- Включить/Выключить

-- Функция для подготовки персонажа к флингу

local function setupFling(character)
    local hrp = character:WaitForChild("HumanoidRootPart")
    
    -- Создаем физические силы для нестабильности
    local velocity = Instance.new("LinearVelocity")
    velocity.MaxForce = math.huge
    velocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
    velocity.VectorVelocity = Vector3.new(0, 0, 0)
    
    local attachment = Instance.new("Attachment")
    attachment.Parent = hrp
    velocity.Attachment0 = attachment
    velocity.Parent = hrp

    -- Основной цикл флинга
    RunService.Stepped:Connect(function()
        if IsFlinging and character and hrp then
            -- Заставляем персонажа вращаться и дергаться с безумной скоростью
            hrp.RotVelocity = Vector3.new(math.huge, math.huge, math.huge)
            velocity.VectorVelocity = Vector3.new(math.huge, math.huge, math.huge)
        else
            velocity.VectorVelocity = Vector3.new(0, 0, 0)
            hrp.RotVelocity = Vector3.new(0, 0, 0)
        end
    end)
end

-- Запуск при спавне

LocalPlayer.CharacterAdded:Connect(setupFling)
if LocalPlayer.Character then
    setupFling(LocalPlayer.Character)
end

print("Touch Fling Loaded! Идите в толпу игроков.")
