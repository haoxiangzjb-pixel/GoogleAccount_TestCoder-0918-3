const std = @import("std");

// Определяем структуру Point
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const my_point = Point{ .x = 3.14, .y = 2.71 };

    // Генерируем случайное имя файла
    var buf: [10]u8 = undefined;
    _ = std.crypto.random.bytes(buf[0..6]);
    const random_name = try std.fmt.bufPrint(&buf, "point_{}.zig", .{std.fmt.fmtSliceHexLower(buf[0..6])});

    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(random_name, .{});

    // Записываем данные точки в файл (в виде простого текста для демонстрации)
    try file.writer().print("Point({d}, {d})", .{ my_point.x, my_point.y });
    try file.close();

    std.debug.print("Структура точки сохранена в файл: {s}\n", .{random_name});
}