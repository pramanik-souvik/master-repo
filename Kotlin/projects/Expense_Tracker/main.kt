import java.io.File

data class Expense(val item: String, val amount: Double)

fun main() {
    val fileName = "expenses.csv"
    val expenses = mutableListOf<Expense>()

    // Load expenses from file if exists
    if (File(fileName).exists()) {
        File(fileName).forEachLine { line ->
            val parts = line.split(",")
            if (parts.size == 2) {
                val item = parts[0]
                val amount = parts[1].toDoubleOrNull()
                if (amount != null) expenses.add(Expense(item, amount))
            }
        }
    }

    while (true) {
        println("\n--- Expense Tracker ---")
        println("1. Add Expense")
        println("2. View Expenses")
        println("3. Delete Expense")
        println("4. View Summary")
        println("5. Exit")
        print("Choose an option: ")

        when (readLine()?.toIntOrNull()) {
            1 -> {
                print("Item: "); val item = readLine()!!
                print("Amount: ")
                val amount = readLine()?.toDoubleOrNull()
                if (amount != null && amount >= 0) {
                    expenses.add(Expense(item, amount))
                    println(" Expense added!")
                } else {
                    println(" Invalid amount!")
                }
            }
            2 -> {
                if (expenses.isEmpty()) println("No expenses yet.")
                else {
                    println("\n--- Expenses ---")
                    expenses.forEachIndexed { i, e -> println("${i + 1}. ${e.item} : ${e.amount}") }
                }
            }
            3 -> {
                if (expenses.isEmpty()) {
                    println("No expenses to delete.")
                    continue
                }
                print("Enter index to delete: "); val index = readLine()?.toIntOrNull()
                if (index != null && index in 1..expenses.size) {
                    val removed = expenses.removeAt(index - 1)
                    println(" Removed ${removed.item} : ${removed.amount}")
                } else println(" Invalid index!")
            }
            4 -> {
                if (expenses.isEmpty()) println("No expenses yet.")
                else {
                    val total = expenses.sumOf { it.amount }
                    val avg = expenses.map { it.amount }.average()
                    println("\n--- Summary ---")
                    println("Total Expenses: $total")
                    println("Average Expense: %.2f".format(avg))
                    println("Number of Expenses: ${expenses.size}")
                }
            }
            5 -> {
                // Save to file before exit
                File(fileName).writeText(expenses.joinToString("\n") { "${it.item},${it.amount}" })
                println(" Expenses saved to $fileName. Goodbye!")
                return
            }
            else -> println(" Invalid option!")
        }
    }
}