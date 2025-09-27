const std = @import("std");

const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    std.debug.print("Point coordinates: x = {d}, y = {d}\n", .{ point.x, point.y });
}