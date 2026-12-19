import java.io.File
import java.io.IOException

fun main() {
    val fileName = "data_log.txt"
    val file = File(fileName)

    try {
        // Write initial content
        file.writeText("=== Kotlin File Handling Demo ===\n")
        println("File created: ${file.absolutePath}")

        // Append more lines
        file.appendText("Timestamp: ${System.currentTimeMillis()}\n")
        file.appendText("Status: File write successful\n")

        // Read the whole content
        println("\n--- Full File Content ---")
        println(file.readText())

        // Read line by line
        println("\n--- Reading Line by Line ---")
        file.forEachLine { line ->
            println("> $line")
        }

        // Check file info
        println("\n--- File Info ---")
        println("Size: ${file.length()} bytes")
        println("Exists: ${file.exists()}")
        println("Readable: ${file.canRead()} | Writable: ${file.canWrite()}")

    } catch (e: IOException) {
        println("Error handling file: ${e.message}")
    }
}