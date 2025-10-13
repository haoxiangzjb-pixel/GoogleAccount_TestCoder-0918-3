const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Определяем структуру Point
const Point = struct {
    x: f32,
    y: f32,

    // Простой конструктор
    fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры Point
    var point = Point.init(3.14, 2.71);

    // Генерируем случайное имя файла
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    // Используем текущее время для генерации "случайного" имени
    const seed = @as(u64, @bitCast(std.time.milliTimestamp()));
    var prng = std.rand.DefaultPrng.init(seed);
    const rand = prng.random();

    var random_name = ArrayList(u8).init(allocator);
    defer random_name.deinit();

    // Добавляем префикс и расширение
    try random_name.appendSlice("point_data_");
    try random_name.appendSlice(&[_]u8{ 'a' + @as(u8, @truncate(rand.int(u32) % 26)) });
    try random_name.appendSlice(&[_]u8{ 'a' + @as(u8, @truncate(rand.int(u32) % 26)) });
    try random_name.appendSlice("_");
    try random_name.appendSlice(&[_]u8{ '0' + @as(u8, @truncate((rand.int(u32) % 10000) / 1000)) });
    try random_name.appendSlice(&[_]u8{ '0' + @as(u8, @truncate((rand.int(u32) % 1000) / 100)) });
    try random_name.appendSlice(&[_]u8{ '0' + @as(u8, @truncate((rand.int(u32) % 100) / 10)) });
    try random_name.appendSlice(&[_]u8{ '0' + @as(u8, @truncate(rand.int(u32) % 10)) });
    try random_name.appendSlice(".dat");

    const file_name = random_name.items;

    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(file_name, .{});

    // Записываем данные точки в файл (в двоичном формате для примера)
    try file.writeAll(std.mem.asBytes(&point.x));
    try file.writeAll(std.mem.asBytes(&point.y));

    print("Структура Point сохранена в файл: {s}\n", .{file_name});
}