// Swift Structs and Classes Demo

import Foundation

// MARK: - Value Type Example (Struct)
struct Point: CustomStringConvertible {
    var x: Double
    var y: Double

    var description: String {
        "Point(x: \(x), y: \(y))"
    }
    
    func distance(to other: Point) -> Double {
        let dx = x - other.x
        let dy = y - other.y
        return (dx * dx + dy * dy).squareRoot()
    }
}

// MARK: - Reference Type Example (Class)
class Animal {
    var name: String
    
    init(name: String) {
        self.name = name
    }
    
    func sound() {
        print("\(name) makes a sound.")
    }
}

class Dog: Animal {
    var breed: String
    
    init(name: String, breed: String) {
        self.breed = breed
        super.init(name: name)
    }
    
    override func sound() {
        print("\(name) the \(breed) barks loudly!")
    }
    
    func fetch(item: String) {
        print("\(name) fetched the \(item).")
    }
}

// MARK: - Usage Example
let p1 = Point(x: 3, y: 4)
let p2 = Point(x: 7, y: 1)
print("First Point:", p1)
print("Second Point:", p2)
print("Distance between points:", String(format: "%.2f", p1.distance(to: p2)))

print("\n--- Animal Hierarchy ---")
let genericAnimal = Animal(name: "Creature")
genericAnimal.sound()

let dog = Dog(name: "Rex", breed: "Golden Retriever")
dog.sound()
dog.fetch(item: "ball")