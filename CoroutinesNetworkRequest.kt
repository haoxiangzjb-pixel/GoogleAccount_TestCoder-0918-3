import kotlinx.coroutines.*
import java.io.File
import java.util.*

/**
 * 使用Kotlin协程发起网络请求的完整示例
 * 此代码演示了如何:
 * 1. 使用协程发起网络请求
 * 2. 处理网络响应
 * 3. 将结果保存到随机命名的.kt文件
 */

class NetworkRequestHandler {
    
    /**
     * 模拟网络请求函数
     * 在实际应用中，这里会使用如OkHttp、Retrofit等库发起真实的网络请求
     */
    suspend fun performNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        
        // 模拟网络请求结果
        val responses = listOf(
            "成功获取用户数据",
            "成功获取产品列表", 
            "成功获取配置信息",
            "API调用成功"
        )
        
        responses.random() + " - 时间: ${Date()}"
    }
    
    /**
     * 保存网络请求结果到随机命名的.kt文件
     */
    fun saveResultToFile(content: String) {
        // 生成随机文件名
        val timestamp = System.currentTimeMillis()
        val randomSuffix = (1000..9999).random()
        val fileName = "NetworkResult_${timestamp}_${randomSuffix}.kt"
        
        val file = File(fileName)
        
        // 创建包含结果的Kotlin文件
        val fileContent = """
            /**
             * 网络请求结果文件
             * 生成时间: ${Date()}
             * 随机后缀: $randomSuffix
             */
            
            object NetworkResponse {
                const val timestamp = $timestamp
                const val result = "$content"
                
                fun displayResult() {
                    println("网络请求结果: $result")
                    println("请求时间戳: $timestamp")
                }
                
                fun getResult(): String {
                    return result
                }
            }
            
            // 主函数用于测试
            fun main() {
                NetworkResponse.displayResult()
            }
        """.trimIndent()
        
        file.writeText(fileContent)
        println("✅ 网络请求结果已保存到: $fileName")
    }
    
    /**
     * 执行完整的网络请求流程
     */
    suspend fun executeRequestFlow() {
        println("🚀 开始执行网络请求流程...")
        
        try {
            // 执行网络请求
            val result = performNetworkRequest("https://api.example.com/data")
            println("✅ 网络请求成功: $result")
            
            // 保存结果到随机命名的.kt文件
            saveResultToFile(result)
            
        } catch (e: Exception) {
            println("❌ 网络请求失败: ${e.message}")
            // 即使失败也创建一个错误报告文件
            saveResultToFile("请求失败: ${e.message}")
        }
    }
}

/**
 * 主函数 - 演示如何使用协程进行网络请求
 */
fun main() = runBlocking {
    val handler = NetworkRequestHandler()
    
    println("🌐 Kotlin协程网络请求示例")
    println("=" * 40)
    
    // 执行网络请求流程
    handler.executeRequestFlow()
    
    println("=" * 40)
    println("✨ 示例执行完成")
}