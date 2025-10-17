import Foundation

/// A structure representing a point with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    /// Initializes a point with the given x and y coordinates
    init(x: Double = 0.0, y: Double = 0.0) {
        self.x = x
        self.y = y
    }
    
    /// Returns the distance from the origin (0, 0)
    var distanceFromOrigin: Double {
        return sqrt(x * x + y * y)
    }
    
    /// Returns the distance to another point
    func distance(to otherPoint: Point) -> Double {
        let dx = self.x - otherPoint.x
        let dy = self.y - otherPoint.y
        return sqrt(dx * dx + dy * dy)
    }
    
    /// Moves the point by the specified deltas
    mutating func moveBy(deltaX: Double, deltaY: Double) {
        x += deltaX
        y += deltaY
    }
}

// Example usage:
let point1 = Point(x: 3.0, y: 4.0)
print("Point 1: (\(point1.x), \(point1.y))")

let point2 = Point(x: 0.0, y: 0.0)
print("Point 2: (\(point2.x), \(point2.y))")

print("Distance from origin for point1: \(point1.distanceFromOrigin)")
print("Distance between point1 and point2: \(point1.distance(to: point2))")

var mutablePoint = Point(x: 1.0, y: 1.0)
print("Before moving: (\(mutablePoint.x), \(mutablePoint.y))")
mutablePoint.moveBy(deltaX: 2.0, deltaY: 3.0)
print("After moving: (\(mutablePoint.x), \(mutablePoint.y))")