// File: CurrencyConverter.kt
fun main() {
    val rates = mapOf(
        "USD" to 0.012,
        "EUR" to 0.011,
        "INR" to 1.0,
        "JPY" to 1.66,
        "GBP" to 0.0095
    )

    println("=== CLI Currency Converter ===")
    println("Base currency: BDT")
    println("Available currencies: ${rates.keys.joinToString(", ")}")

    while (true) {
        print("\nEnter target currency code (or type 'exit' to quit): ")
        val target = readLine()?.uppercase() ?: continue
        if (target == "EXIT") break

        if (!rates.containsKey(target)) {
            println("Invalid currency code. Try again.")
            continue
        }

        print("Enter amount in BDT: ")
        val amount = readLine()?.toDoubleOrNull()
        if (amount == null) {
            println("Invalid amount. Try again.")
            continue
        }

        val converted = amount * rates[target]!!
        println("%.2f BDT = %.2f %s".format(amount, converted, target))
    }

    println("Thank you for using CLI Currency Converter!")
}