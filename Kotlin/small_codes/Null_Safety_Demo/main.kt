fun main() {
    var username: String? = "Souvik"

    // Safe call
    println("Username length: ${username?.length}")

    // Using let for conditional execution
    username?.let {
        println("Welcome, ${it.uppercase()}!")
    } ?: println("No username provided.")

    // Set to null and test again
    username = null

    // Elvis operator to provide fallback
    val displayName = username ?: "Guest"
    println("Hello, $displayName")

    // Chained null-safe operations
    val city: String? = null
    println("City length: ${city?.trim()?.length ?: 0}")

    // Combining null safety with function call
    greetUser(username)
}

fun greetUser(name: String?) {
    println("Greeting: Hello, ${name ?: "Anonymous User"}!")
}