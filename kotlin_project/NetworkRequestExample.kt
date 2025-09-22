import kotlinx.coroutines.*
import java.net.http.*
import java.net.URI
import java.time.Duration

fun main() = runBlocking {
    val httpClient = HttpClient.newBuilder()
        .connectTimeout(Duration.ofSeconds(5))
        .build()

    val httpRequest = HttpRequest.newBuilder()
        .uri(URI("https://httpbin.org/get"))
        .timeout(Duration.ofSeconds(10))
        .GET()
        .build()

    try {
        println("发起请求: ${httpRequest.uri()}")
        val response = httpClient.sendAsync(httpRequest, HttpResponse.BodyHandlers.ofString()).await()
        println("响应状态码: ${response.statusCode()}")
        println("响应内容: ${response.body()}")
    } catch (e: Exception) {
        println("请求失败: ${e.message}")
    }
}