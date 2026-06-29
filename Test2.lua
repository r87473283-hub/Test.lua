-- Помещаем этот скрипт в ServerScriptService (ВАЖНО: на сервере!)

local DataStoreService = game:GetService("DataStoreService")
local currencyStore = DataStoreService:GetDataStore("PlayerCurrency")

game.Players.PlayerAdded:Connect(function(player)
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player
    
    local currency = Instance.new("NumberValue")
    currency.Name = "Brainrot" -- Ваша валюта
    currency.Parent = leaderstats
    
    -- Загружаем сохраненные данные
    local success, saved = pcall(function()
        return currencyStore:GetAsync(player.UserId)
    end)
    
    if success and saved then
        currency.Value = saved
    else
        currency.Value = 0 -- Стартовый баланс
    end
end)

-- Функция для безопасного добавления (вызывайте её из своих событий)
function AddCurrency(player, amount)
    local currency = player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Brainrot")
    if currency then
        currency.Value = currency.Value + amount
        -- Сохраняем в DataStore
        pcall(function()
            currencyStore:SetAsync(player.UserId, currency.Value)
        end)
    end
end
