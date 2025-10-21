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
    
    /// Calculates the distance from this point to another point
    func distance(to other: Point) -> Double {
        let deltaX = self.x - other.x
        let deltaY = self.y - other.y
        return sqrt(deltaX * deltaX + deltaY * deltaY)
    }
    
    /// Returns a new point with both coordinates negated
    func negated() -> Point {
        return Point(x: -x, y: -y)
    }
    
    /// Moves the point by the given delta values
    mutating func moveBy(deltaX: Double, deltaY: Double) {
        self.x += deltaX
        self.y += deltaY
    }
}

// Example usage:
let origin = Point()
let pointA = Point(x: 3.0, y: 4.0)
let pointB = Point(x: 0.0, y: 0.0)

print("Origin: (\(origin.x), \(origin.y))")
print("Point A: (\(pointA.x), \(pointA.y))")
print("Distance from A to origin: \(pointA.distance(to: origin))")

var mutablePoint = Point(x: 1.0, y: 2.0)
mutablePoint.moveBy(deltaX: 3.0, deltaY: 5.0)
print("Moved point: (\(mutablePoint.x), \(mutablePoint.y))")