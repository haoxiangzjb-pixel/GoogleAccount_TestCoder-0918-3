const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерация случайного имени файла
    var seed: u64 = @truncate(@as(u128, @bitCast(std.time.microTimestamp())));
    var prng = std.Random.DefaultPrng.init(seed);
    var random = prng.random();
    
    var file_name: [20]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&file_name) |*char| {
        char.* = alphabet[random.intRangeAtMost(usize, 0, alphabet.len - 1)];
    }
    file_name[0] = 'p'; // Начинаем с 'p' для обозначения точки
    file_name[19] = 0;  // Завершающий нуль для C-строки
    
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var full_name = try std.fmt.allocPrint(allocator, "{s}.bin", .{file_name[0..19]});
    defer allocator.free(full_name);
    
    const file = try std.fs.cwd().createFile(full_name, .{});
    defer file.close();
    
    try file.writeStruct(point);
    
    std.debug.print("Структура точки сохранена в файл: {s}\n", .{full_name});
}