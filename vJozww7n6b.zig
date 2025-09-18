// Point structure in Zig
const std = @import("std");

// Structure to represent a point in 2D space
pub const Point = struct {
    x: f64,
    y: f64,
    
    // Method to calculate distance from origin
    pub fn distanceFromOrigin(self: Point) f64 {
        return std.math.sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Method to calculate distance between two points
    pub fn distanceFrom(self: Point, other: Point) f64 {
        const dx = self.x - other.x;
        const dy = self.y - other.y;
        return std.math.sqrt(dx * dx + dy * dy);
    }
    
    // Method to move a point by dx, dy
    pub fn translate(self: Point, dx: f64, dy: f64) Point {
        return Point{
            .x = self.x + dx,
            .y = self.y + dy,
        };
    }
};

// Example usage
pub fn main() void {
    const point1 = Point{ .x = 3.0, .y = 4.0 };
    const point2 = Point{ .x = 0.0, .y = 0.0 };
    
    std.debug.print("Point 1: ({}, {})\n", .{ point1.x, point1.y });
    std.debug.print("Distance from origin: {}\n", .{point1.distanceFromOrigin()});
    
    std.debug.print("Point 2: ({}, {})\n", .{ point2.x, point2.y });
    std.debug.print("Distance between points: {}\n", .{point1.distanceFrom(point2)});
    
    const moved_point = point1.translate(1.0, 1.0);
    std.debug.print("Moved point: ({}, {})\n", .{ moved_point.x, moved_point.y });
}