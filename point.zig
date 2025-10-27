// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для создания новой точки
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
    
    // Метод для вычисления расстояния до начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
};

const std = @import("std");
const print = std.debug.print;

// Пример использования структуры Point
pub fn main() void {
    // Создаем точку
    var point = Point.init(3.0, 4.0);
    
    // Выводим информацию о точке
    point.print();
    
    // Выводим расстояние до начала координат
    print("Distance from origin: {d}\n", .{point.distanceFromOrigin()});
    
    // Сохраняем точку в файл со случайным именем
    savePointToFile(point) catch |err| {
        print("Error saving point to file: {}\n", .{err});
    };
}

// Функция для сохранения точки в файл со случайным именем
fn savePointToFile(point: Point) !void {
    // Генерируем случайное имя файла
    var random_name: [16]u8 = undefined;
    var random = std.Random.DefaultPrng.init(1234);
    var prng = random.random();
    
    for (0..16) |i| {
        const c = prng.intRangeAtMost(u8, 'a', 'z');
        random_name[i] = c;
    }
    
    // Добавляем расширение .txt
    var file_name = std.ArrayList(u8).init(std.heap.page_allocator);
    defer file_name.deinit();
    
    try file_name.appendSlice(&random_name);
    try file_name.appendSlice(".txt");
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(file_name.items, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writer().print("Point: x={d}, y={d}\n", .{ point.x, point.y });
    
    print("Point saved to file: {s}\n", .{file_name.items});
}