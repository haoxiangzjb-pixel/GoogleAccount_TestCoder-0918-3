"""
Function to solve quadratic equations of the form ax^2 + bx + c = 0
Returns the roots of the equation as a tuple
"""
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        # One real root
        root = -b / (2*a)
        return (root, root)
    else
        # Complex roots
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        return (complex(real_part, imag_part), complex(real_part, -imag_part))
    end
end

# Example usage
println("Example: Solve x^2 - 5x + 6 = 0 (a=1, b=-5, c=6)")
roots = solve_quadratic(1.0, -5.0, 6.0)
println("Roots: ", roots)

println("\nExample: Solve x^2 - 2x + 1 = 0 (a=1, b=-2, c=1)")
roots = solve_quadratic(1.0, -2.0, 1.0)
println("Roots: ", roots)

println("\nExample: Solve x^2 + 1 = 0 (a=1, b=0, c=1)")
roots = solve_quadratic(1.0, 0.0, 1.0)
println("Roots: ", roots)