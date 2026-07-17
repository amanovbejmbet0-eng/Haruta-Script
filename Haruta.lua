
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Функция поиска способности по названию
local function getAbility(name)
    for _, tool in ipairs(player.Backpack:GetChildren()) do
        if tool:IsA("Tool") and tool.Name:find(name) then
            return tool
        end
    end
    for _, tool in ipairs(character:GetChildren()) do
        if tool:IsA("Tool") and tool.Name:find(name) then
            return tool
        end
    end
    return nil
end


game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.Q then  -- Нажмите Q для активации
        local dash = getAbility("Dash") or getAbility("Flash")
        if dash then
            -- Активируем способность
            game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvent"):FireServer(dash, "Activate")
            
            
            local oldSize = rootPart.Size
            rootPart.Size = Vector3.new(12, 6, 12)
            wait(0.1)
            rootPart.Size = oldSize
            for _, enemy in ipairs(game.Players:GetPlayers()) do
                if enemy ~= player then
                    local enemyChar = enemy.Character
                    if enemyChar and enemyChar:FindFirstChild("HumanoidRootPart") then
                        local dist = (rootPart.Position - enemyChar.HumanoidRootPart.Position).Magnitude
                        if dist < 15 then
                            local enemyHumanoid = enemyChar:FindFirstChild("Humanoid")
                            if enemyHumanoid
                                game:GetService("ReplicatedStorage"):WaitForChild("DamageRemote"):FireServer(enemyHumanoid, 9999)
                            end
                        end
                    end
                end
            end
        end
    end
end)

print
