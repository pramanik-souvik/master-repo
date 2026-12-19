fun main() {
    // Immutable List
    val numbers = listOf(1, 2, 3, 4, 5, 6)
    println("Original numbers: $numbers")
    
    // Functional operations
    val evenSquares = numbers.filter { it % 2 == 0 }.map { it * it }
    println("Squares of even numbers: $evenSquares")
    
    val sumOfNumbers = numbers.reduce { acc, n -> acc + n }
    println("Sum of numbers: $sumOfNumbers")
    
    // Mutable List
    val fruits = mutableListOf("Apple", "Banana", "Cherry")
    fruits.add("Date")
    fruits.remove("Banana")
    println("Fruits: $fruits")
    
    // Set (unique elements)
    val uniqueNumbers = numbers + listOf(2, 3, 7)
    val numberSet = uniqueNumbers.toSet()
    println("Unique numbers using Set: $numberSet")
    
    // Map / Dictionary
    val nameToAge = mutableMapOf("Souvik" to 23, "Riaz" to 30)
    nameToAge["Pramanik"] = 28
    println("Name to Age Map: $nameToAge")
    
    // Iterating with forEach
    println("Iterating over fruits:")
    fruits.forEach { println("- $it") }
}