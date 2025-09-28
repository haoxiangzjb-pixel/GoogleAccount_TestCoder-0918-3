function solve_quadratic(a, b, c)
    discriminant = b^2 - 4*a*c
    if discriminant > 0
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        x = -b / (2*a)
        return (x,)
    else
        sqrt_discriminant = sqrt(complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Пример использования
# a = 1, b = -3, c = 2 -> x = 2, x = 1
# a = 1, b = -2, c = 1 -> x = 1
# a = 1, b = 0, c = 1 -> x = 0 + i, x = 0 - i
println(solve_quadratic(1, -3, 2))
println(solve_quadratic(1, -2, 1))
println(solve_quadratic(1, 0, 1))