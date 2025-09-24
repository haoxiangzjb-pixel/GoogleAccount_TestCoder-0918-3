function calculate_circle_area(radius)
    -- Проверка на положительность радиуса
    if radius < 0 then
        error("Радиус не может быть отрицательным")
    end
    local pi = 3.141592653589793
    return pi * radius * radius
end

-- Пример использования
local radius = 5
local area = calculate_circle_area(radius)
print("Площадь круга с радиусом " .. radius .. " равна " .. area)