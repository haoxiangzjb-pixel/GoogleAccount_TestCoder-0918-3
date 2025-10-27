const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    z: f32 = 0.0,  // по умолчанию z = 0
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point({d}, {d}, {d})\n", .{ self.x, self.y, self.z });
    }
    
    // Метод для вычисления расстояния до начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y + self.z * self.z);
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    var point = Point{
        .x = 3.5,
        .y = 4.2,
        .z = 2.1,
    };
    
    // Выводим информацию о точке
    point.display();
    print("Distance from origin: {d}\n", .{point.distanceFromOrigin()});
    
    // Генерируем случайное имя файла
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var random_name = try std.ArrayList(u8).initCapacity(allocator, 20);
    defer random_name.deinit();
    
    const rand = std.Random.DefaultPrng.init(@as(u64, @intFromPtr(&random_name)));
    const random = rand.random();
    
    // Генерируем случайное имя файла
    const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (0..15) |_| {
        const c = chars[random.uintAtMost(chars.len - 1)];
        random_name.appendAssumeCapacity(c);
    }
    random_name.appendAssumeCapacity('.');

    for (0..3) |_| {
        const c = chars[random.uintAtMost(chars.len - 1)];
        random_name.appendAssumeCapacity(c);
    }
    
    // Открываем файл для записи
    const file_name = try std.fmt.allocPrint(allocator, "{s}", .{random_name.items});
    defer allocator.free(file_name);
    
    print("Writing point data to file: {s}\n", .{file_name});
    
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл в формате JSON
    try file.writeAll(try std.json.stringifyAlloc(allocator, point, .{}));
    
    print("Point data successfully written to {s}\n", .{file_name});
}