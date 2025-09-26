import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.plugins.contentnegotiation.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import io.ktor.serialization.kotlinx.json.*
import kotlinx.serialization.Serializable
import kotlinx.serialization.json.Json
import java.io.File
import kotlin.io.path.createTempFile

@Serializable
data class Post(val id: Int, val title: String, val body: String, val userId: Int)

fun generateRandomKotlinFileName(): String {
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    return "Request_" + (1..8).map { chars.random() }.joinToString("") + ".kt"
}

suspend fun fetchAndSavePost() {
    val client = HttpClient(CIO) {
        install(ContentNegotiation) {
            json(Json {
                ignoreUnknownKeys = true
            })
        }
    }

    try {
        val response: HttpResponse = client.get("https://jsonplaceholder.typicode.com/posts/1")
        val responseBody = response.bodyAsText()

        val fileName = generateRandomKotlinFileName()
        val file = File(fileName)
        file.writeText(responseBody)
        println("Response saved to $fileName")

    } catch (e: Exception) {
        e.printStackTrace()
    } finally {
        client.close()
    }
}

fun main() = runBlocking {
    fetchAndSavePost()
}