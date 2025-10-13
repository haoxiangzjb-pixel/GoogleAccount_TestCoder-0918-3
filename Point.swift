import Foundation

/// Структура, представляющая точку в двумерном пространстве.
struct Point {
    var x: Double
    var y: Double
    
    /// Инициализирует точку с заданными координатами.
    /// - Parameters:
    ///   - x: Координата x.
    ///   - y: Координата y.
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
}

// Пример использования
let point = Point(x: 10.0, y: 5.0)
print("Создана точка: (\(point.x), \(point.y))")