sealed class Result<out T> {
    data class Success<out T>(val data: T) : Result<T>()
    data class Error(val message: String, val code: Int? = null) : Result<Nothing>()
    object Loading : Result<Nothing>()
}

fun fetchUserData(id: Int): Result<String> {
    return when (id) {
        1 -> Result.Success("User #1: Souvik")
        2 -> Result.Error("User not found", 404)
        else -> Result.Loading
    }
}

fun handleResult(result: Result<String>) {
    when (result) {
        is Result.Success -> println(" Data fetched successfully: ${result.data}")
        is Result.Error -> println(" Error (${result.code ?: "Unknown"}): ${result.message}")
        Result.Loading -> println(" Please wait... Data is loading.")
    }
}

fun main() {
    val results = listOf(fetchUserData(1), fetchUserData(2), fetchUserData(99))
    results.forEach { handleResult(it); println() }
}