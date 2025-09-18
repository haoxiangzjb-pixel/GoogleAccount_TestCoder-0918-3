-- Function to calculate the area of a circle
function calculate_circle_area(radius)
    -- Check if radius is valid
    if radius < 0 then
        error("Radius cannot be negative")
    end
    
    -- Calculate area using π * r²
    local area = math.pi * radius * radius
    return area
end

-- Example usage:
-- local area = calculate_circle_area(5)
-- print("Area of circle with radius 5 is: " .. area)