// Point structure in Zig

const std = @import("std");

// Structure to represent a point in 2D space
pub const Point = struct {
    x: f64,
    y: f64,
    
    // Method to create a new point
    pub fn init(x: f64, y: f64) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Method to calculate distance from another point
    pub fn distance(self: Point, other: Point) f64 {
        const dx = self.x - other.x;
        const dy = self.y - other.y;
        return @sqrt(dx * dx + dy * dy);
    }
    
    // Method to display point information
    pub fn display(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

// Example usage
pub fn main() void {
    const point1 = Point.init(3.0, 4.0);
    const point2 = Point.init(0.0, 0.0);
    
    point1.display();
    point2.display();
    
    const dist = point1.distance(point2);
    std.debug.print("Distance between points: {d}\n", .{dist});
}