# Функция для решения квадратного уравнения ax^2 + bx + c = 0
function solve_quadratic(a, b, c)
    # Проверка на то, что это действительно квадратное уравнение (a ≠ 0)
    if a == 0
        error("Коэффициент 'a' не должен быть равен нулю для квадратного уравнения")
    end
    
    # Вычисление дискриминанта
    D = b^2 - 4*a*c
    
    # Определение количества и типа корней
    if D > 0
        # Два различных действительных корня
        x1 = (-b + sqrt(D)) / (2*a)
        x2 = (-b - sqrt(D)) / (2*a)
        return (x1, x2)
    elseif D == 0
        # Один действительный корень (кратности 2)
        x = -b / (2*a)
        return (x,)
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imaginary_part = sqrt(-D) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return (x1, x2)
    end
end

# Примеры использования:
# println(solve_quadratic(1, -3, 2))   # Два корня: 2.0 и 1.0
# println(solve_quadratic(1, 2, 1))    # Один корень: -1.0
# println(solve_quadratic(1, 0, 1))    # Комплексные корни: 0+1im и 0-1im