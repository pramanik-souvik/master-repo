import kotlinx.coroutines.*

fun main() = runBlocking {
    println("Starting coroutine demo...")

    val job1 = launch {
        delay(500L)
        println("Task 1 done!")
    }

    val job2 = launch {
        delay(1000L)
        println("Task 2 done!")
    }

    val result = async {
        delay(800L)
        42
    }

    println("Waiting for results...")
    println("Async result: ${result.await()}")

    job1.join()
    job2.join()

    println("All tasks completed!")
}