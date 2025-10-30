import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestWithCoroutines {
    
    /**
     * 使用协程发起GET请求
     */
    suspend fun performGetRequest(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin App")
            
            val responseCode = connection.responseCode
            println("GET Request Response Code: $responseCode")
            
            if (responseCode == HttpURLConnection.HTTP_OK) {
                val reader = BufferedReader(InputStreamReader(connection.inputStream))
                val response = reader.readText()
                reader.close()
                connection.disconnect()
                response
            } else {
                "Error: HTTP $responseCode"
            }
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    /**
     * 使用协程发起POST请求
     */
    suspend fun performPostRequest(url: String, body: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "POST"
            connection.doOutput = true
            connection.setRequestProperty("Content-Type", "application/json")
            connection.setRequestProperty("User-Agent", "Kotlin App")
            
            // 写入请求体
            connection.outputStream.use { it.write(body.toByteArray()) }
            
            val responseCode = connection.responseCode
            println("POST Request Response Code: $responseCode")
            
            if (responseCode == HttpURLConnection.HTTP_OK) {
                val reader = BufferedReader(InputStreamReader(connection.inputStream))
                val response = reader.readText()
                reader.close()
                connection.disconnect()
                response
            } else {
                "Error: HTTP $responseCode"
            }
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

/**
 * 主函数演示如何使用协程进行网络请求
 */
fun main() = runBlocking {
    val networkClient = NetworkRequestWithCoroutines()
    
    // 示例1: 发起GET请求到一个公共API
    println("发起GET请求...")
    val getResult = async { 
        networkClient.performGetRequest("https://httpbin.org/get") 
    }
    
    // 示例2: 发起POST请求
    println("发起POST请求...")
    val postData = """{"key": "value", "message": "Hello from Kotlin Coroutines!"}"""
    val postResult = async { 
        networkClient.performPostRequest("https://httpbin.org/post", postData) 
    }
    
    // 等待两个请求完成
    println("等待请求完成...")
    val getResponse = getResult.await()
    val postResponse = postResult.await()
    
    println("\nGET响应:\n${getResponse.substring(0, minOf(getResponse.length, 200))}...")
    println("\nPOST响应:\n${postResponse.substring(0, minOf(postResponse.length, 200))}...")
    
    // 模拟保存响应到文件
    withContext(Dispatchers.IO) {
        // 生成随机文件名
        val randomFileName = "response_${System.currentTimeMillis()}.txt"
        val file = java.io.File(randomFileName)
        file.writeText("GET Response:\n${getResponse}\n\nPOST Response:\n${postResponse}")
        println("\n响应已保存到文件: $randomFileName")
    }
    
    println("\n所有网络请求完成!")
}