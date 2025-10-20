import Foundation

struct Point {
    var x: Double
    var y: Double
    
    // Initialize with default values
    init() {
        self.x = 0.0
        self.y = 0.0
    }
    
    // Initialize with custom values
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    // Method to calculate distance from origin
    func distanceFromOrigin() -> Double {
        return sqrt(x * x + y * y)
    }
    
    // Method to calculate distance to another point
    func distance(to other: Point) -> Double {
        let dx = self.x - other.x
        let dy = self.y - other.y
        return sqrt(dx * dx + dy * dy)
    }
}

// Example usage:
let origin = Point()
let pointA = Point(x: 3.0, y: 4.0)

print("Point A: (\(pointA.x), \(pointA.y))")
print("Distance from origin: \(pointA.distanceFromOrigin())")

let pointB = Point(x: 0.0, y: 4.0)
print("Distance from A to B: \(pointA.distance(to: pointB))")