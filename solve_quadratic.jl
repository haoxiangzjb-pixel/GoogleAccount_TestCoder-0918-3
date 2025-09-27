function solve_quadratic(a, b, c)
    # Решение квадратного уравнения ax^2 + bx + c = 0
    discriminant = b^2 - 4*a*c
    if discriminant > 0
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        root = -b / (2*a)
        return (root,)
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        root1 = complex(real_part, imag_part)
        root2 = complex(real_part, -imag_part)
        return (root1, root2)
    end
end

# Пример использования
println(solve_quadratic(1, -5, 6))  # (3.0, 2.0)
println(solve_quadratic(1, -2, 1))  # (1.0,)
println(solve_quadratic(1, 0, 1))   # (0.0 + 1.0im, 0.0 - 1.0im)