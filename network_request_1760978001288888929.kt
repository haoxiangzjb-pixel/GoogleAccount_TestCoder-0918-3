import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

// 网络请求函数，使用Kotlin协程
suspend fun performNetworkRequest(urlString: String): String = withContext(Dispatchers.IO) {
    val url = URL(urlString)
    val connection = url.openConnection() as HttpURLConnection
    connection.requestMethod = "GET"
    connection.setRequestProperty("User-Agent", "Kotlin-App/1.0")
    
    try {
        val responseCode = connection.responseCode
        println("Response Code: $responseCode")
        
        val response = StringBuilder()
        val reader = BufferedReader(InputStreamReader(connection.inputStream))
        
        var line: String?
        while (reader.readLine().also { line = it } != null) {
            response.append(line)
        }
        reader.close()
        
        response.toString()
    } finally {
        connection.disconnect()
    }
}

// 主函数演示协程网络请求
fun main() = runBlocking {
    println("开始网络请求...")
    
    // 使用协程发起网络请求
    val deferredResponse = async {
        performNetworkRequest("https://httpbin.org/get")
    }
    
    try {
        val result = deferredResponse.await()
        println("请求成功，响应长度: ${result.length}")
        println("响应预览: ${result.take(200)}...")
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
    }
    
    println("程序结束")
}