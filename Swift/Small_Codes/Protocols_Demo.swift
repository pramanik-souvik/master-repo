// Swift Protocols Demo

import Foundation

// Define a base protocol with required behavior
protocol Animal {
    var name: String { get }
    var age: Int { get set }
    func sound()
    func description() -> String
}

// Extend the protocol to provide a default implementation
extension Animal {
    func description() -> String {
        return "\(name) is \(age) years old."
    }
}

// Define another protocol for additional behavior
protocol Pet {
    var owner: String? { get set }
    func play()
}

// Combine multiple protocols in a single type
struct Cat: Animal, Pet {
    let name: String
    var age: Int
    var owner: String?

    func sound() {
        print("\(name) says: Meow")
    }

    func play() {
        print("\(name) is chasing a toy mouse.")
    }
}

// Another type conforming to Animal only
struct Dog: Animal {
    let name: String
    var age: Int

    func sound() {
        print("\(name) barks loudly: Woof!")
    }
}

// A generic function that works with any Animal type
func introduce<T: Animal>(_ animal: T) {
    print("Introducing \(animal.name):")
    animal.sound()
    print(animal.description())
    print()
}

// Demonstrate protocol-oriented programming
let cat = Cat(name: "Whiskers", age: 3, owner: "Souvik")
let dog = Dog(name: "Buddy", age: 5)

introduce(cat)
introduce(dog)

cat.play()

// Using a protocol type collection
let animals: [Animal] = [cat, dog]
print("All animals in the system:")
for animal in animals {
    print("- \(animal.name)")
}