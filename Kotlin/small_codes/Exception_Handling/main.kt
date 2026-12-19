import java.io.File
import java.lang.NumberFormatException

fun riskyDivision(a: Int, b: Int): Int {
    require(b != 0) { "Denominator cannot be zero!" }
    return a / b
}

fun main() {
    try {
        println("=== Exception Handling Demo ===")
        
        // Simulate invalid user input
        val input = "abc"
        println("Converting input '$input' to integer...")
        val number = input.toInt()

        // Perform a risky operation
        val result = riskyDivision(number, 0)
        println("Result: $result")

    } catch (e: NumberFormatException) {
        println(" Invalid number format: ${e.message}")
    } catch (e: IllegalArgumentException) {
        println(" Invalid argument: ${e.message}")
    } catch (e: Exception) {
        println("Unexpected error: ${e.localizedMessage}")
    } finally {
        println(" Program finished (finally block executed).")
    }
}