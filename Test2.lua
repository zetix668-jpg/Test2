-- Цвет заливки (строго ЧЁРНЫЙ) и контур (белый, чтобы видеть сквозь стены)
local BLACK_COLOR = Color3.fromRGB(0, 0, 0)
local WHITE_OUTLINE = Color3.fromRGB(255, 255, 255)

-- Список тех самых редких брендов и вещей, которые реально надо покупать ради навара
local SUPER_RARE_BRANDS = {
    "margiela", "maison", "off", "white", "bape", "supreme", 
    "bag", "backpack", "сумка", "рюкзак", "limited", "лимит"
}

local function applyBlackESP(model)
    if not model or model:FindFirstChild("TsumBlackTag") then return end

    -- Защита от повторного срабатывания, чтобы Delta не лагала
    local tag = Instance.new("BoolValue")
    tag.Name = "TsumBlackTag"
    tag.Parent = model

    -- Подсветка самой вешалки/полки в магазине
    local highlight = Instance.new("Highlight")
    highlight.Name = "EspCore"
    highlight.FillColor = BLACK_COLOR
    highlight.FillTransparency = 0.15 -- Делаем плотный, заметный чёрный силуэт
    highlight.OutlineColor = WHITE_OUTLINE
    highlight.OutlineTransparency = 0
    highlight.Adornee = model
    highlight.Parent = model
end

local function scanShopShelves()
    for _, obj in pairs(workspace:GetDescendants()) do
        -- Проверяем модели на полках магазинов
        if obj:IsA("Model") and not obj:IsDescendantOf(game.Players.LocalPlayer.Character or workspace) then
            
            -- Собираем весь текст (название модели + текст на ценнике стойки, если он есть)
            local textData = obj.Name:lower()
            local textLabel = obj:FindFirstChildOfClass("TextLabel") or obj:FindFirstChildOfClass("TextBox")
            if textLabel then
                textData = textData .. " " .. textLabel.Text:lower()
            end

            -- Проверяем: вещь должна быть ЛЕГЕНДАРНОЙ
            if textData:find("legend") or textData:find("легенд") then
                -- И при этом принадлежать к нашему списку дорогих редких брендов
                for _, brand in pairs(SUPER_RARE_BRANDS) do
                    if textData:find(brand) then
                        applyBlackESP(obj)
                        break
                    end
                end
            end
        end
    end
end

-- Постоянный фоновый поиск редкого шмота (оптимизирован под телефоны)
task.spawn(function()
    while true do
        scanShopShelves()
        task.wait(0.8) -- Интервал проверки, чтобы игра не фризила
    end
end)

print("[ЦУМ АНАЛИТИКА]: Скрипт запущен! Ищем только ценные бренды (Margiela, Off-White, Сумки). Подсветка: ЧЁРНАЯ.")
