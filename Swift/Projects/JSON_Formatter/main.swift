//
//  JSONFormatter.swift
//  Command-Line JSON Formatter
//
//  Created by Souvik Pramanik on 2025-10-21.
//

import Foundation

// MARK: - JSONFormatterError
enum JSONFormatterError: Error, CustomStringConvertible {
    case fileNotFound
    case invalidJSON
    case writeFailed
    case unknown

    var description: String {
        switch self {
        case .fileNotFound: return " Error: File not found."
        case .invalidJSON: return " Error: The file does not contain valid JSON."
        case .writeFailed: return " Error: Could not write formatted JSON to output file."
        case .unknown: return " Error: An unknown error occurred."
        }
    }
}

// MARK: - JSONFormatter
struct JSONFormatter {
    let fileURL: URL

    func format(pretty: Bool = true, outputToFile: Bool = true) throws {
        // Step 1: Read the JSON file
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            throw JSONFormatterError.fileNotFound
        }

        let data = try Data(contentsOf: fileURL)

        // Step 2: Parse the JSON
        guard let jsonObject = try? JSONSerialization.jsonObject(with: data, options: []) else {
            throw JSONFormatterError.invalidJSON
        }

        // Step 3: Convert to formatted JSON
        let options: JSONSerialization.WritingOptions = pretty ? .prettyPrinted : []
        let formattedData = try JSONSerialization.data(withJSONObject: jsonObject, options: options)

        // Step 4: Print or save output
        let formattedString = String(data: formattedData, encoding: .utf8) ?? ""
        if outputToFile {
            let outputURL = fileURL.deletingPathExtension().appendingPathExtension("formatted.json")
            do {
                try formattedString.write(to: outputURL, atomically: true, encoding: .utf8)
                print(" Successfully formatted JSON saved to: \(outputURL.path)")
            } catch {
                throw JSONFormatterError.writeFailed
            }
        } else {
            print("\nFormatted JSON:\n")
            print(formattedString)
        }
    }
}

// MARK: - Utility Functions
func readJSONInput() -> String? {
    print("Enter a JSON string to format:")
    return readLine()
}

func writeSampleJSONFile(at path: String) {
    let sampleJSON = """
    {
        "name": "Alice",
        "age": 30,
        "skills": ["Swift", "Python", "Kotlin"],
        "profile": {
            "github": "alice-dev",
            "experience": 5
        }
    }
    """
    try? sampleJSON.write(toFile: path, atomically: true, encoding: .utf8)
}

// MARK: - Main Execution

print("""
===============================
     JSON Formatter CLI
===============================
Options:
1. Format an existing JSON file
2. Enter JSON manually
3. Create and format a sample JSON file
4. Exit
""")

while true {
    print("\nEnter choice (1-4): ", terminator: "")
    guard let choice = readLine(), let option = Int(choice) else { continue }

    switch option {
    case 1:
        print("Enter file path: ", terminator: "")
        if let path = readLine(), !path.isEmpty {
            let fileURL = URL(fileURLWithPath: path)
            let formatter = JSONFormatter(fileURL: fileURL)
            do {
                try formatter.format(pretty: true)
            } catch let error as JSONFormatterError {
                print(error.description)
            } catch {
                print(JSONFormatterError.unknown.description)
            }
        }

    case 2:
        if let jsonString = readJSONInput(), let data = jsonString.data(using: .utf8) {
            do {
                let jsonObject = try JSONSerialization.jsonObject(with: data, options: [])
                let prettyData = try JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted)
                if let formatted = String(data: prettyData, encoding: .utf8) {
                    print("\nFormatted JSON:\n\(formatted)")
                }
            } catch {
                print("Invalid JSON input.")
            }
        }

    case 3:
        let path = FileManager.default.currentDirectoryPath + "/sample.json"
        writeSampleJSONFile(at: path)
        print("Sample JSON created at \(path)")
        let formatter = JSONFormatter(fileURL: URL(fileURLWithPath: path))
        try? formatter.format(pretty: true)

    case 4:
        print("Exiting JSON Formatter.")
        exit(0)

    default:
        print("Invalid choice. Please enter 1–4.")
    }
}