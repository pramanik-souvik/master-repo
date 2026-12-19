// Swift String Utilities Demo

import Foundation

struct StringUtility {
    
    static func analyze(_ input: String) {
        print("\n--- String Analysis ---")
        print("Original: \(input)")
        print("Uppercased: \(input.uppercased())")
        print("Lowercased: \(input.lowercased())")
        print("Reversed: \(String(input.reversed()))")
        print("Character Count: \(input.count)")
        print("Word Count: \(input.split(separator: " ").count)")
        
        if let first = input.first, let last = input.last {
            print("First Character: '\(first)', Last Character: '\(last)'")
        }
        
        let noSpaces = input.replacingOccurrences(of: " ", with: "")
        print("Without Spaces: \(noSpaces)")
        
        print("Contains 'Swift'? -> \(input.contains("Swift") ? "Yes" : "No")")
        print("------------------------\n")
    }
}

// Get user input from command line
print("Enter a string to analyze:")
if let userInput = readLine(), !userInput.isEmpty {
    StringUtility.analyze(userInput)
} else {
    print("No input provided. Using default example.\n")
    StringUtility.analyze("Hello Swift Programming")
}