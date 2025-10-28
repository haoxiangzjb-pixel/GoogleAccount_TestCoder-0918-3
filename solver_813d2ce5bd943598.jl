"""
Function to solve a quadratic equation of the form ax^2 + bx + c = 0
Returns the solutions as a tuple (x1, x2) or (real_part, imaginary_part) for complex solutions
"""
function solve_quadratic(a, b, c)
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution
        x = -b / (2*a)
        return (x, x)
    else
        # Complex solutions
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        return (real_part, imaginary_part)
    end
end

# Example usage:
println("Example: Solve x^2 - 5x + 6 = 0")
a, b, c = 1, -5, 6
solutions = solve_quadratic(a, b, c)
println("Solutions: ", solutions)

println("\nExample: Solve x^2 - 2x + 1 = 0")
a, b, c = 1, -2, 1
solutions = solve_quadratic(a, b, c)
println("Solutions: ", solutions)

println("\nExample: Solve x^2 + 1 = 0")
a, b, c = 1, 0, 1
solutions = solve_quadratic(a, b, c)
println("Real part: ", solutions[1], ", Imaginary part: ±", solutions[2])