"""
    solve_quadratic(a, b, c)

Решает квадратное уравнение ax² + bx + c = 0.

Возвращает:
- tuple: корни уравнения (x1, x2)
- Возвращает кортеж с комплексными числами, если дискриминант отрицательный
"""
function solve_quadratic(a, b, c)
    if a == 0
        error("Коэффициент a не должен быть равен 0 для квадратного уравнения")
    end
    
    D = b^2 - 4*a*c
    
    if D > 0
        x1 = (-b + sqrt(D)) / (2*a)
        x2 = (-b - sqrt(D)) / (2*a)
        return (x1, x2)
    elseif D == 0
        x = -b / (2*a)
        return (x, x)
    else
        x1 = (-b + complex(0, sqrt(-D))) / (2*a)
        x2 = (-b - complex(0, sqrt(-D))) / (2*a)
        return (x1, x2)
    end
end

# Примеры использования:
# solve_quadratic(1, -3, 2)  # корни: 2 и 1
# solve_quadratic(1, 2, 5)   # комплексные корни
