// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,

    // Простая функция для вывода координат точки
    pub fn display(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

const std = @import("std");

pub fn main() void {
    const p = Point{ .x = 3.14, .y = 2.71 };
    p.display();
}