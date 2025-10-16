-- Функция для вычисления площади круга
function calculateCircleArea(radius)
    if radius < 0 then
        error("Радиус не может быть отрицательным")
    end
    return math.pi * radius * radius
end

-- Пример использования (опционально, можно закомментировать или удалить)
-- local r = 5
-- print("Площадь круга с радиусом " .. r .. " равна " .. calculateCircleArea(r))