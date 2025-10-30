const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;
const mem = std.mem;
const crypto = std.crypto;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры Point
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var random_bytes: [8]u8 = undefined;
    std.crypto.random.bytes(&random_bytes);
    
    // Преобразуем байты в шестнадцатеричную строку для использования в имени файла
    var file_name: [17]u8 = undefined;
    const hex_str = std.fmt.fmtSliceHexLower(&random_bytes);
    std.mem.copyForwards(u8, file_name[0..16], hex_str[0..16]);
    file_name[16] = 0; // null terminator
    
    // Добавляем расширение .dat к имени файла
    var full_name: [21]u8 = undefined;
    var full_name_len = try std.fmt.bufPrint(&full_name, "{s}.dat", .{file_name[0..16]});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(full_name[0..full_name_len.len], .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(mem.asBytes(&point));
    
    print("Point data saved to file: {s}\n", .{full_name[0..full_name_len.len]});
}