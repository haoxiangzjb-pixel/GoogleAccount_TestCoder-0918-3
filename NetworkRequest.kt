import kotlinx.coroutines.*
import java.io.File
import java.util.*

fun main() = runBlocking {
    // Simulate a network request using delay
    val data = async(Dispatchers.IO) {
        delay(1000) // Simulate network delay
        "Sample data fetched from the network"
    }

    val result = data.await()
    println("Data received: $result")

    // Generate a random filename
    val fileName = "NetworkResult_${UUID.randomUUID()}.kt"
    val file = File(fileName)

    // Write the result to the file
    file.writeText("// Result from network request\nval networkData = \"$result\"\n")
    println("Data saved to file: ${file.absolutePath}")
}