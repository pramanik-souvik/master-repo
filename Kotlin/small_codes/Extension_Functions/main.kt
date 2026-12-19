// Extension function for String
fun String.smartFormat(): String = 
    this.trim().replaceFirstChar { it.uppercase() }.plus(" ✔")

// Extension function for Int
fun Int.isPrime(): Boolean {
    if (this < 2) return false
    for (i in 2..this / 2) if (this % i == 0) return false
    return true
}

// Extension function for List<Int>
fun List<Int>.averageEven(): Double =
    this.filter { it % 2 == 0 }.average()

fun main() {
    val text = " kotlin extensions are awesome "
    println("Formatted: ${text.smartFormat()}")
    
    val number = 13
    println("Is $number prime? ${number.isPrime()}")

    val nums = listOf(3, 8, 12, 5, 6)
    println("Average of even numbers in $nums = ${nums.averageEven()}")
}