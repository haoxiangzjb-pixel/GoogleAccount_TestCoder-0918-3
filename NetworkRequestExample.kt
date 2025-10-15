import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

// 网络请求示例函数
suspend fun makeNetworkRequest(urlString: String): String = withContext(Dispatchers.IO) {
    try {
        val url = URL(urlString)
        val connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.connectTimeout = 5000 // 5秒超时
        connection.readTimeout = 5000
        
        val responseCode = connection.responseCode
        if (responseCode == HttpURLConnection.HTTP_OK) {
            val reader = BufferedReader(InputStreamReader(connection.inputStream))
            val response = StringBuilder()
            var line: String?
            
            while (reader.readLine().also { line = it } != null) {
                response.append(line)
            }
            reader.close()
            
            connection.disconnect()
            response.toString()
        } else {
            throw Exception("HTTP Request failed with response code: $responseCode")
        }
    } catch (e: Exception) {
        throw Exception("Network request failed: ${e.message}")
    }
}

fun main() = runBlocking {
    // 示例：向一个公开的API发起请求
    val urls = listOf(
        "https://httpbin.org/get",
        "https://jsonplaceholder.typicode.com/posts/1",
        "https://api.github.com/users/octocat"
    )
    
    // 随机选择一个URL进行请求
    val randomUrl = urls.random()
    println("Making request to: $randomUrl")
    
    try {
        val response = async { makeNetworkRequest(randomUrl) }
        val result = response.await()
        println("Response received:")
        println(result)
    } catch (e: Exception) {
        println("Error occurred: ${e.message}")
    }
    
    println("Network request completed.")
}