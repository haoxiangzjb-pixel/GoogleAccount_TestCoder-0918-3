const std = @import("std");
const io = std.io;
const fs = std.fs;
const mem = std.mem;

// Определяем структуру точки
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.print();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    const random = prng.random();
    
    var random_name: [16]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&random_name) |*byte| {
        byte.* = charset[random.uintAtMost(usize, charset.len - 1)];
    }
    
    // Создаем имя файла с расширением .dat
    var file_path_buffer: [21]u8 = undefined;  // 16 + 4 (.dat) + 1 для безопасности
    const prefix_slice = random_name[0..16];
    const suffix = ".dat";
    
    // Копируем префикс и суффикс в буфер
    @memcpy(file_path_buffer[0..16], prefix_slice);
    @memcpy(file_path_buffer[16..20], suffix);
    file_path_buffer[20] = 0;  // Завершающий ноль
    
    const file_path = file_path_buffer[0..20];
    
    // Открываем файл для записи
    const file = try fs.cwd().createFile(file_path, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(mem.asBytes(&point));
    
    std.debug.print("Point data saved to file: {s}\n", .{file_path});
}