function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Проверка, что a не равно нулю (иначе это не квадратное уравнение)
    if a == 0
        error("Коэффициент a не может быть равен нулю для квадратного уравнения.")
    end

    # Вычисление дискриминанта
    discriminant = b^2 - 4*a*c

    # Вычисление корней в зависимости от значения дискриминанта
    if discriminant > 0
        # Два различных вещественных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # Один вещественный корень
        x = -b / (2*a)
        return (x, x)
    else
        # Комплексные корни
        sqrt_discriminant = sqrt(complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Пример использования
println("Примеры решений квадратных уравнений:")
println("Корни уравнения x^2 - 5x + 6 = 0: ", solve_quadratic(1.0, -5.0, 6.0))
println("Корни уравнения x^2 - 2x + 1 = 0: ", solve_quadratic(1.0, -2.0, 1.0))
println("Корни уравнения x^2 + 1 = 0: ", solve_quadratic(1.0, 0.0, 1.0))