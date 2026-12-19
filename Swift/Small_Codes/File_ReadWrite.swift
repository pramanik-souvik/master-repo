import Foundation

struct FileManagerHelper {
    static let fileName = "swift_demo.txt"
    static var fileURL: URL {
        FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent(fileName)
    }
    
    static func write(_ text: String) throws {
        try text.write(to: fileURL, atomically: true, encoding: .utf8)
        print(" Successfully wrote to file at: \(fileURL.path)")
    }
    
    static func read() throws -> String {
        let content = try String(contentsOf: fileURL, encoding: .utf8)
        return content
    }
    
    static func fileExists() -> Bool {
        FileManager.default.fileExists(atPath: fileURL.path)
    }
}

do {
    let message = """
    --- Swift File I/O Demo ---
    Time: \(Date())
    Message: Learning Swift file handling is fun! 
    """
    
    try FileManagerHelper.write(message)
    
    if FileManagerHelper.fileExists() {
        let content = try FileManagerHelper.read()
        print("\n File Content:\n\(content)")
    } else {
        print(" File not found.")
    }
} catch {
    print(" Error:", error.localizedDescription)
}