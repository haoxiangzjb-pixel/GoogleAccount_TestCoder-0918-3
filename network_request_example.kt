import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 示例：使用Kotlin协程发起网络请求
class NetworkRequestExample {
    suspend fun makeNetworkRequest() {
        withContext(Dispatchers.IO) {
            // 这里使用简单的延迟模拟网络请求
            delay(1000) // 模拟网络延迟
            println("网络请求完成")
            
            // 创建随机命名的.kt文件并保存内容
            val randomFileName = generateRandomFileName()
            val content = """
                // 随机生成的Kotlin文件
                fun main() {
                    println("这是一个随机命名的Kotlin文件: $randomFileName")
                    println("网络请求数据已保存")
                }
                
                // 模拟从网络请求获取的数据
                data class NetworkData(
                    val id: Int = Random().nextInt(1000),
                    val title: String = "Sample Data",
                    val timestamp: Long = System.currentTimeMillis()
                )
            """.trimIndent()
            
            File(randomFileName).writeText(content)
            println("文件已保存为: $randomFileName")
        }
    }
    
    private fun generateRandomFileName(): String {
        val random = Random()
        val suffix = (10000..99999).random(random)
        return "random_file_${suffix}.kt"
    }
}

// 使用示例
fun main() = runBlocking {
    val example = NetworkRequestExample()
    example.makeNetworkRequest()
}