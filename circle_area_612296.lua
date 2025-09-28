function calculate_circle_area(radius)
    if radius < 0 then
        error("Radius cannot be negative")
    end
    return math.pi * radius * radius
end

-- Example usage:
-- local r = 5
-- local area = calculate_circle_area(r)
-- print("The area of a circle with radius " .. r .. " is " .. area)
