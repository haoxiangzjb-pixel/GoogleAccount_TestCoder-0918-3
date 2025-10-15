import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

/**
 * 使用Kotlin协程发起网络请求的示例
 * 此函数在IO调度器上下文中执行网络请求
 */
suspend fun makeNetworkRequest(urlString: String): String = withContext(Dispatchers.IO) {
    try {
        val url = URL(urlString)
        val connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.connectTimeout = 5000 // 5秒连接超时
        connection.readTimeout = 5000   // 5秒读取超时
        
        val responseCode = connection.responseCode
        if (responseCode == HttpURLConnection.HTTP_OK) {
            val reader = BufferedReader(InputStreamReader(connection.inputStream))
            val response = StringBuilder()
            var line: String?
            
            // 读取响应内容
            while (reader.readLine().also { line = it } != null) {
                response.append(line)
            }
            reader.close()
            
            connection.disconnect()
            response.toString()
        } else {
            throw Exception("HTTP请求失败，响应码: $responseCode")
        }
    } catch (e: Exception) {
        throw Exception("网络请求失败: ${e.message}")
    }
}

/**
 * 主函数演示如何使用协程发起网络请求
 */
fun main() = runBlocking {
    // 定义要请求的URL列表
    val urls = listOf(
        "https://httpbin.org/get",
        "https://jsonplaceholder.typicode.com/posts/1",
        "https://api.github.com/users/octocat"
    )
    
    // 随机选择一个URL进行请求
    val randomUrl = urls.random()
    println("正在向 $randomUrl 发起网络请求...")
    
    try {
        // 使用async启动异步任务
        val deferredResponse = async { makeNetworkRequest(randomUrl) }
        
        // 等待结果
        val result = deferredResponse.await()
        
        println("请求成功！")
        println("响应内容: ${result.take(200)}...") // 只显示前200个字符
    } catch (e: Exception) {
        println("请求失败: ${e.message}")
    }
    
    println("网络请求完成。")
}