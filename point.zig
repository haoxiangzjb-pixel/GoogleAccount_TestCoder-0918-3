const std = @import("std");
const ascii = @import("std").ascii;

pub fn main() !void {
    // Создаем экземпляр структуры Point
    const my_point = Point{ .x = 3.14, .y = 2.71 };

    // Генерируем случайное имя файла во время выполнения
    const random_suffix = try generateRandomSuffix(std.heap.page_allocator);
    defer std.heap.page_allocator.free(random_suffix);
    const file_name = try std.fmt.allocPrint(std.heap.page_allocator, "/tmp/point_data_{s}.txt", .{random_suffix});
    defer std.heap.page_allocator.free(file_name);

    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(file_name, .{});

    // Записываем данные точки в файл
    try file.writer().print("Point coordinates: x = {}, y = {}\n", .{ my_point.x, my_point.y });

    // Закрываем файл
    file.close();

    std.debug.print("Point data saved to file: {s}\n", .{file_name});
}

// Определяем структуру Point
const Point = struct {
    x: f32,
    y: f32,
};

// Функция для генерации случайного суффикса
fn generateRandomSuffix(allocator: std.mem.Allocator) ![]u8 {
    const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    var result = std.ArrayList(u8).init(allocator);
    defer result.deinit();

    const seed: u64 = @intCast(std.time.microTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    const random = prng.random();

    const length = 8; // Длина случайной строки
    var i: usize = 0;
    while (i < length) : (i += 1) {
        const random_index = random.uintAtMost(usize, chars.len - 1);
        try result.append(chars[random_index]);
    }

    return result.toOwnedSlice();
}