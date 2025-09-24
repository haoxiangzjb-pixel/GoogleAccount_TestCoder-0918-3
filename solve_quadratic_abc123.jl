# Функция для решения квадратного уравнения ax^2 + bx + c = 0
function solve_quadratic(a, b, c)
    # Проверка на нулевой коэффициент a
    if a == 0
        if b == 0
            # Если a и b равны нулю, уравнение не является квадратным
            if c == 0
                println("Уравнение 0 = 0, все x являются решениями.")
                return []
            else
                println("Уравнение $c = 0 неверно, решений нет.")
                return nothing
            end
        else
            # Линейное уравнение bx + c = 0
            x = -c / b
            println("Уравнение линейное, x = $x.")
            return [x]
        end
    end

    # Вычисление дискриминанта
    discriminant = b^2 - 4*a*c
    println("Дискриминант D = $discriminant")

    if discriminant > 0
        # Два различных действительных корня
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        println("Два различных действительных корня: x1 = $x1, x2 = $x2")
        return [x1, x2]
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        println("Один действительный корень (кратный): x = $x")
        return [x]
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        println("Комплексные корни: x1 = $x1, x2 = $x2")
        return [x1, x2]
    end
end

# Примеры использования
println("Пример 1: x^2 - 5x + 6 = 0 (a=1, b=-5, c=6)")
roots1 = solve_quadratic(1, -5, 6)
println("Корни: ", roots1)
println()

println("Пример 2: x^2 - 4x + 4 = 0 (a=1, b=-4, c=4)")
roots2 = solve_quadratic(1, -4, 4)
println("Корни: ", roots2)
println()

println("Пример 3: x^2 + 1 = 0 (a=1, b=0, c=1)")
roots3 = solve_quadratic(1, 0, 1)
println("Корни: ", roots3)
println()

println("Пример 4: Линейное уравнение 2x - 4 = 0 (a=0, b=2, c=-4)")
roots4 = solve_quadratic(0, 2, -4)
println("Корни: ", roots4)