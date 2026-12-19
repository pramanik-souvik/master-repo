fun main() {
    val text = "  Kotlin Language  "

    // Trim and case manipulation
    val trimmed = text.trim()
    println("Original: '$text'")
    println("Trimmed: '$trimmed'")
    println("Lowercase: ${trimmed.lowercase()}")
    println("Uppercase: ${trimmed.uppercase()}")

    // Replacement and substring
    val replaced = trimmed.replace("Kotlin", "Java")
    println("Replaced: $replaced")
    println("Substring (0..3): ${trimmed.substring(0, 4)}")

    // Split and join
    val words = trimmed.split(" ")
    println("Words: $words")
    println("Joined with '-': ${words.joinToString("-")}")

    // Check content
    println("Contains 'Language'? ${trimmed.contains("Language")}")
    println("Starts with 'Kot'? ${trimmed.startsWith("Kot")}")
    println("Ends with 'age'? ${trimmed.endsWith("age")}")
}