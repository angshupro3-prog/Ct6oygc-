local Players = game:GetService("Players")

local function addMaxDaysToAll()
    for _, player in ipairs(Players:GetPlayers()) do
        local leaderstats = player:FindFirstChild("leaderstats")
        if leaderstats then
            local maxDays = leaderstats:FindFirstChild("Max Days")
            if maxDays and maxDays:IsA("IntValue") then
                maxDays.Value = maxDays.Value + 100
                print(player.Name .. " now has " .. maxDays.Value .. " Max Days")
            end
        end
    end
end

-- Run once
addMaxDaysToAll()

-- Optional: Run every time a player joins
Players.PlayerAdded:Connect(function(player)
    wait(1) -- ensure leaderstats exist
    local leaderstats = player:FindFirstChild("leaderstats")
    if leaderstats then
        local maxDays = leaderstats:FindFirstChild("MaxDays")
        if maxDays and maxDays:IsA("IntValue") then
            maxDays.Value = maxDays.Value + 100
            print(player.Name .. " now has " .. maxDays.Value .. " Max Days")
        end
    end
end)
