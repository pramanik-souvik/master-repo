// Swift Optionals Demo
struct Developer {
    var name: String?
    
    func greet() {
        // Safe unwrapping using if-let
        if let actualName = name {
            print("Hello, \(actualName)! Welcome back to the Swift workspace.")
        } else {
            print("Hello, Guest! Please set your developer name.")
        }
    }
}

var dev = Developer(name: "Souvik")
dev.greet()

// Updating name to nil to show optional handling
dev.name = nil
dev.greet()

// Nil-coalescing and optional chaining demo
let nickname: String? = "SwiftMaster"
print("Nickname:", nickname?.uppercased() ?? "No nickname provided")