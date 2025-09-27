struct Point {
    var x: Double
    var y: Double
}

// Пример использования
let point1 = Point(x: 1.5, y: 2.7)
let point2 = Point(x: -3.0, y: 4.2)

print("Точка 1: x = \(point1.x), y = \(point1.y)")
print("Точка 2: x = \(point2.x), y = \(point2.y)")

// Функция для вычисления расстояния между двумя точками
extension Point {
    func distance(to otherPoint: Point) -> Double {
        let dx = self.x - otherPoint.x
        let dy = self.y - otherPoint.y
        return sqrt(dx * dx + dy * dy)
    }
}

let distance = point1.distance(to: point2)
print("Расстояние между точкой 1 и точкой 2: \(distance)")