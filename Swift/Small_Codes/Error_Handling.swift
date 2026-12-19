import Foundation

enum FileError: Error, CustomStringConvertible {
    case notFound(String)
    case accessDenied(String)
    
    var description: String {
        switch self {
        case .notFound(let file): return " File '\(file)' not found."
        case .accessDenied(let file): return " Access denied to '\(file)'."
        }
    }
}

func readFile(named filename: String) throws {
    if filename.isEmpty { throw FileError.notFound("Unknown") }
    if filename == "secret.txt" { throw FileError.accessDenied(filename) }
    print(" Reading file:", filename)
}

do {
    try readFile(named: "secret.txt")
} catch {
    print("Error:", error)
}