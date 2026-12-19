data class Person(
    val name: String,
    val age: Int,
    val city: String = "Unknown"
) {
    // Custom behavior
    fun isAdult() = age >= 18
    fun greet() = "Hi, I'm $name from $city!"
}

fun main() {
    val p1 = Person("Souvik", 25, "Bangladesh")
    val p2 = Person("Riaz", 16)
    val p3 = p1.copy(name = "Pramanik", city = "New York")

    println("=== Person Records ===")
    listOf(p1, p2, p3).forEach {
        println("${it.greet()} | Adult: ${it.isAdult()}")
    }

    println("\n=== Equality & Destructuring ===")
    val (n, a, c) = p1
    println("Destructured -> Name: $n, Age: $a, City: $c")
    println("p1 == p3 ? ${p1 == p3}")
}