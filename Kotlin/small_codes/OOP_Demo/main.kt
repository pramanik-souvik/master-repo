// Base class
open class Animal(val name: String) {
    open fun sound() = println("$name makes a sound.")
    open fun info() = println("This is a generic animal named $name.")
}

// Derived class with overridden behavior
class Dog(name: String, val breed: String) : Animal(name) {
    override fun sound() = println("$name the $breed barks loudly!")
    override fun info() = println("$name is a friendly $breed who loves playing fetch.")
}

// Another subclass
class Cat(name: String) : Animal(name) {
    override fun sound() = println("$name meows softly.")
}

// Demonstrating polymorphism
fun makeAnimalSpeak(animal: Animal) {
    animal.info()
    animal.sound()
    println()
}

fun main() {
    val dog = Dog("Buddy", "Golden Retriever")
    val cat = Cat("Misty")

    val animals = listOf(dog, cat)
    for (a in animals) makeAnimalSpeak(a)
}