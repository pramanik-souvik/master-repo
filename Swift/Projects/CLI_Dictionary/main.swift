// Swift CLI Dictionary Project - CSV Version
// A command-line dictionary app that reads, writes, and manages words in a CSV file

import Foundation

// MARK: - Dictionary Manager
class DictionaryManager {
    private var entries: [String: String] = [:]
    private let fileURL: URL
    
    init(filename: String = "dictionary.csv") {
        let currentDirectory = FileManager.default.currentDirectoryPath
        self.fileURL = URL(fileURLWithPath: currentDirectory).appendingPathComponent(filename)
        loadFromCSV()
    }
    
    // Add or update an entry
    func add(word: String, meaning: String) {
        entries[word.lowercased()] = meaning
        print("'\(word)' added/updated successfully.")
        saveToCSV()
    }
    
    // Search for a word
    func search(word: String) {
        if let meaning = entries[word.lowercased()] {
            print("\(word.capitalized): \(meaning)")
        } else {
            print("'\(word)' not found in dictionary.")
        }
    }
    
    // Remove a word
    func remove(word: String) {
        if entries.removeValue(forKey: word.lowercased()) != nil {
            print("'\(word)' removed successfully.")
            saveToCSV()
        } else {
            print("'\(word)' not found.")
        }
    }
    
    // List all words
    func listAll() {
        print("\n--- Dictionary Entries ---")
        for (word, meaning) in entries.sorted(by: { $0.key < $1.key }) {
            print("\(word.capitalized): \(meaning)")
        }
        print("--------------------------\n")
    }
    
    // Search by prefix
    func searchByPrefix(_ prefix: String) {
        let results = entries.filter { $0.key.hasPrefix(prefix.lowercased()) }
        if results.isEmpty {
            print("No words found with prefix '\(prefix)'.")
        } else {
            print("\nWords starting with '\(prefix)':")
            for (word, meaning) in results.sorted(by: { $0.key < $1.key }) {
                print("- \(word.capitalized): \(meaning)")
            }
        }
    }
    
    // MARK: - File Handling
    private func saveToCSV() {
        let csvString = entries.map { "\($0.key),\($0.value)" }.joined(separator: "\n")
        do {
            try csvString.write(to: fileURL, atomically: true, encoding: .utf8)
        } catch {
            print("Error saving to CSV file:", error.localizedDescription)
        }
    }
    
    private func loadFromCSV() {
        do {
            let content = try String(contentsOf: fileURL, encoding: .utf8)
            let lines = content.split(separator: "\n")
            for line in lines {
                let parts = line.split(separator: ",", maxSplits: 1).map { String($0).trimmingCharacters(in: .whitespaces) }
                if parts.count == 2 {
                    entries[parts[0].lowercased()] = parts[1]
                }
            }
        } catch {
            // If file doesn't exist, initialize with some defaults
            entries = [
                "apple": "A fruit that keeps the doctor away",
                "swift": "A programming language by Apple"
            ]
            saveToCSV()
        }
    }
}

// MARK: - CLI Interface
class DictionaryCLI {
    private let manager = DictionaryManager()
    private var running = true
    
    func start() {
        print("""
        ================================
              Swift CLI Dictionary
        ================================
        """)
        
        while running {
            showMenu()
            handleChoice()
        }
    }
    
    private func showMenu() {
        print("""
        Choose an option:
        1. Search for a word
        2. Add or update a word
        3. Remove a word
        4. List all words
        5. Search by prefix
        6. Exit
        """)
    }
    
    private func handleChoice() {
        guard let input = readLine(), let choice = Int(input) else {
            print("Invalid input.\n")
            return
        }
        
        switch choice {
        case 1:
            print("Enter word to search:")
            if let word = readLine() { manager.search(word: word) }
        case 2:
            print("Enter new word:")
            guard let word = readLine(), !word.isEmpty else { return }
            print("Enter meaning:")
            guard let meaning = readLine(), !meaning.isEmpty else { return }
            manager.add(word: word, meaning: meaning)
        case 3:
            print("Enter word to remove:")
            if let word = readLine() { manager.remove(word: word) }
        case 4:
            manager.listAll()
        case 5:
            print("Enter prefix to search:")
            if let prefix = readLine() { manager.searchByPrefix(prefix) }
        case 6:
            print("Exiting dictionary. Goodbye!")
            running = false
        default:
            print("Invalid option. Please try again.")
        }
        
        print("") // Blank line for spacing
    }
}

// MARK: - Run the App
let app = DictionaryCLI()
app.start()