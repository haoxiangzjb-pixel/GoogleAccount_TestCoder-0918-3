function solve_quadratic(a, b, c)
    # Проверяем, является ли уравнение квадратным
    if a == 0
        error("Коэффициент 'a' не может быть равен нулю для квадратного уравнения.")
    end

    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c

    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # Один действительный корень (повторяющийся)
        x = -b / (2*a)
        return (x, x)
    else
        # Комплексные корни
        sqrt_discriminant = sqrt(Complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Пример использования:
# a = 1; b = -3; c = 2
# roots = solve_quadratic(a, b, c)
# println("Корни уравнения: ", roots)