# Функция для решения квадратного уравнения ax^2 + bx + c = 0
function solve_quadratic(a, b, c)
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c

    if discriminant > 0
        # Два различных действительных корня
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        # Один действительный корень (повторяющийся)
        root = -b / (2*a)
        return (root, root)
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        return (complex(real_part, imag_part), complex(real_part, -imag_part))
    end
end

# Пример использования
println("Примеры решения квадратных уравнений:")
println("Корни уравнения x^2 - 5x + 6 = 0: ", solve_quadratic(1, -5, 6))
println("Корни уравнения x^2 - 2x + 1 = 0: ", solve_quadratic(1, -2, 1))
println("Корни уравнения x^2 + 1 = 0: ", solve_quadratic(1, 0, 1))