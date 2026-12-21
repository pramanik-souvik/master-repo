import Foundation

struct User: Codable, CustomStringConvertible {
    let name: String
    let age: Int
    let isActive: Bool?
    
    var description: String {
        "User(name: \(name), age: \(age), active: \(isActive ?? false))"
    }
}

let jsonString = """
{
    "name": "Souvik",
    "age": 25,
    "isActive": true
}
"""

guard let jsonData = jsonString.data(using: .utf8) else {
    fatalError("Failed to convert JSON string to Data.")
}

do {
    let decoder = JSONDecoder()
    decoder.keyDecodingStrategy = .convertFromSnakeCase
    let user = try decoder.decode(User.self, from: jsonData)
    print("Decoded user:", user)
} catch {
    print("Decoding failed with error:", error.localizedDescription)
}