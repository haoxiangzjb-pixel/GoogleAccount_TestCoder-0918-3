# Julia функция для решения квадратного уравнения ax^2 + bx + c = 0
function solve_quadratic(a, b, c)
    # Проверка на равенство a нулю
    if a == 0
        if b == 0
            # Если a и b равны нулю, то уравнение не является квадратным
            if c == 0
                # 0 = 0, любое x является решением
                return "Any x"
            else
                # 0 = c (c != 0), решений нет
                return "No solution"
            end
        else
            # Линейное уравнение bx + c = 0, x = -c / b
            return [-c / b]
        end
    end

    # Вычисление дискриминанта
    discriminant = b^2 - 4*a*c

    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return [x1, x2]
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        return [x]
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return [x1, x2]
    end
end

# Примеры использования
println("Квадратное уравнение: ax^2 + bx + c = 0")
println("Пример 1: a=1, b=-3, c=2 (два действительных корня)")
println(solve_quadratic(1, -3, 2))

println("Пример 2: a=1, b=-2, c=1 (один действительный корень)")
println(solve_quadratic(1, -2, 1))

println("Пример 3: a=1, b=0, c=1 (комплексные корни)")
println(solve_quadratic(1, 0, 1))

println("Пример 4: a=0, b=2, c=-4 (линейное уравнение)")
println(solve_quadratic(0, 2, -4))

println("Пример 5: a=0, b=0, c=0 (любое x)")
println(solve_quadratic(0, 0, 0))

println("Пример 6: a=0, b=0, c=5 (нет решений)")
println(solve_quadratic(0, 0, 5))