package network_requests

import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.call.*
import io.ktor.client.plugins.contentnegotiation.*
import io.ktor.client.request.*
import io.ktor.serialization.kotlinx.json.*
import kotlinx.serialization.json.Json
import java.io.File
import kotlin.io.path.createTempFile

val client = HttpClient {
    install(ContentNegotiation) {
        json(Json {
            ignoreUnknownKeys = true
        })
    }
}

suspend fun fetchData(): String {
    val response: String = client.get("https://httpbin.org/get").body()
    return response
}

fun saveToFile(content: String) {
    val tempFile = createTempFile(suffix = ".kt").toFile()
    tempFile.writeText(content)
    println("Data saved to random file: ${tempFile.absolutePath}")
}

fun main() = runBlocking {
    val data = fetchData()
    saveToFile(data)
    client.close()
}