data class Contact(val name: String, val phone: String)

fun main() {
    val contacts = mutableListOf<Contact>()

    while (true) {
        println("\n--- Contact Book ---")
        println("1. Add Contact")
        println("2. View Contacts")
        println("3. Search Contact")
        println("4. Delete Contact")
        println("5. Exit")
        print("Choose an option: ")

        when (readLine()?.toIntOrNull()) {
            1 -> {
                print("Name: "); val name = readLine()!!
                print("Phone: "); val phone = readLine()!!
                contacts.add(Contact(name, phone))
                println(" Contact added!")
            }
            2 -> {
                println("\n--- All Contacts ---")
                contacts.forEachIndexed { i, c -> println("${i + 1}. ${c.name} : ${c.phone}") }
            }
            3 -> {
                print("Enter name to search: "); val query = readLine()!!
                val results = contacts.filter { it.name.contains(query, ignoreCase = true) }
                if (results.isEmpty()) println("No contacts found.")
                else results.forEach { println("${it.name} : ${it.phone}") }
            }
            4 -> {
                print("Enter index to delete: "); val index = readLine()?.toIntOrNull()
                if (index != null && index in 1..contacts.size) {
                    val removed = contacts.removeAt(index - 1)
                    println("Removed ${removed.name}")
                } else println("Invalid index!")
            }
            5 -> return
            else -> println("Invalid option!")
        }
    }
}