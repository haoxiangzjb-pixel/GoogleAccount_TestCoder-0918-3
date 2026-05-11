import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import kotlin.random.Random

/**
 * 使用 Kotlin 协程发起网络请求，并保存到随机命名的 .kt 文件中
 */

// 数据类表示网络响应
data class ApiResponse(
    val userId: Int,
    val id: Int,
    val title: String,
    val body: String
)

/**
 * 模拟发起网络请求（使用 JSONPlaceholder API）
 * 在实际项目中，建议使用 Retrofit 或 Ktor 等库
 */
suspend fun fetchNetworkData(): String = withContext(Dispatchers.IO) {
    val url = URL("https://jsonplaceholder.typicode.com/posts/1")
    val connection = url.openConnection()
    connection.connectTimeout = 5000
    connection.readTimeout = 5000
    
    try {
        connection.inputStream.bufferedReader().use { reader ->
            reader.readText()
        }
    } catch (e: Exception) {
        throw RuntimeException("网络请求失败: ${e.message}", e)
    }
}

/**
 * 生成随机的文件名
 */
fun generateRandomFileName(): String {
    val randomSuffix = Random.nextInt(100000, 999999)
    return "network_response_$randomSuffix.kt"
}

/**
 * 将内容保存到随机命名的 .kt 文件中
 */
suspend fun saveToFile(content: String): File = withContext(Dispatchers.IO) {
    val fileName = generateRandomFileName()
    val file = File(fileName)
    
    file.writeText("""
// 自动生成的文件 - $fileName
// 网络请求结果保存时间：${System.currentTimeMillis()}

package com.example.network

/**
 * 网络响应数据
 */
object NetworkResponse {
    val data = """$content"""
}
""".trimIndent())
    
    file
}

/**
 * 主函数：执行网络请求并保存结果
 */
fun main() = runBlocking {
    println("开始发起网络请求...")
    
    try {
        // 使用协程发起网络请求
        val response = fetchNetworkData()
        println("网络请求成功，收到数据：\n$response\n")
        
        // 保存数据到随机命名的 .kt 文件
        val savedFile = saveToFile(response)
        println("数据已保存到文件：${savedFile.absolutePath}")
        println("文件大小：${savedFile.length()} bytes")
        
    } catch (e: Exception) {
        println("发生错误：${e.message}")
        e.printStackTrace()
    }
}

/**
 * 如果需要并发执行多个网络请求，可以使用以下方式：
 */
suspend fun fetchMultipleRequests(): List<String> = coroutineScope {
    val urls = listOf(
        "https://jsonplaceholder.typicode.com/posts/1",
        "https://jsonplaceholder.typicode.com/posts/2",
        "https://jsonplaceholder.typicode.com/posts/3"
    )
    
    // 并发执行多个网络请求
    urls.map { url ->
        async(Dispatchers.IO) {
            URL(url).openStream().bufferedReader().use { it.readText() }
        }
    }.awaitAll()
}
