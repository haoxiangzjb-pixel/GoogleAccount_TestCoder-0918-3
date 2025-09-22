import Foundation

struct Point {
    var x: Double
    var y: Double
    
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    init() {
        self.x = 0.0
        self.y = 0.0
    }
}

extension Point: CustomStringConvertible {
    var description: String {
        return "Point(x: \(x), y: \(y))"
    }
}

// Example usage
let point1 = Point(x: 3.0, y: 4.0)
let point2 = Point()

print(point1)
print(point2)