import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求函数
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟的网络响应数据
        "{\n  \"status\": \"success\",\n  \"data\": \"Sample response from network request\",\n  \"timestamp\": \"${System.currentTimeMillis()}\"\n}"
    }
}

fun main() = runBlocking {
    // 发起网络请求
    val response = performNetworkRequest()
    
    // 生成随机文件名
    val randomFileName = "NetworkResponse_${UUID.randomUUID()}.kt"
    
    // 创建包含响应数据的Kotlin文件内容
    val fileContent = """
        // Generated at ${Date()}
        // Network response saved to random file
        
        object NetworkResponse {
            const val RESPONSE_DATA = ${'"' + response.replace("\"", "\\\"") + '"'}
            
            fun getResponse(): String {
                return RESPONSE_DATA
            }
        }
        
        fun main() {
            println("Network Response:")
            println(NetworkResponse.getResponse())
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    val file = File(randomFileName)
    file.writeText(fileContent)
    
    println("网络请求完成，响应已保存到文件: $randomFileName")
    println("响应内容: $response")
}