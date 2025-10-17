"""
Function to solve a quadratic equation of the form ax^2 + bx + c = 0
Returns the solutions as a tuple (x1, x2) or appropriate values for special cases
"""
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Check if it's actually a quadratic equation
    if a == 0.0
        if b == 0.0
            # Neither quadratic nor linear - constant equation
            if c == 0.0
                return (0.0, 0.0)  # Identity holds for all x
            else
                return (NaN, NaN)  # No solution
            end
        else
            # Linear equation bx + c = 0
            x = -c / b
            return (x, x)
        end
    end

    # Calculate discriminant
    discriminant = b^2 - 4*a*c

    if discriminant > 0
        # Two real solutions
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution (repeated root)
        x = -b / (2*a)
        return (x, x)
    else
        # Complex solutions
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return (x1, x2)
    end
end

# Example usage
println("Example: solving x^2 - 5x + 6 = 0")
a, b, c = 1.0, -5.0, 6.0
x1, x2 = solve_quadratic(a, b, c)
println("Solutions: x1 = $x1, x2 = $x2")

println("\nExample: solving x^2 - 2x + 1 = 0")
a, b, c = 1.0, -2.0, 1.0
x1, x2 = solve_quadratic(a, b, c)
println("Solutions: x1 = $x1, x2 = $x2")

println("\nExample: solving x^2 + 1 = 0")
a, b, c = 1.0, 0.0, 1.0
x1, x2 = solve_quadratic(a, b, c)
println("Solutions: x1 = $x1, x2 = $x2")