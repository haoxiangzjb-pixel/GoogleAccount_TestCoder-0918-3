import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 这是一个完整的示例，展示如何使用Kotlin协程发起网络请求
// 并将结果保存到随机命名的.kt文件中

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    delay(1000) // 模拟网络延迟
    return """{
    "userId": 1,
    "id": 1,
    "title": "delectus aut autem",
    "completed": false
}"""
}

// 生成随机文件名的函数
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = "output_${System.currentTimeMillis()}_${random.nextInt(1000)}.kt"
    return fileName
}

// 主函数
fun main() = runBlocking {
    try {
        // 发起网络请求
        println("发起网络请求...")
        val data = withTimeout(5000) { // 设置5秒超时
            fetchNetworkData()
        }
        println("网络请求完成，收到数据:")
        println(data)
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        println("生成的随机文件名: $randomFileName")
        
        // 将数据保存到随机命名的.kt文件中
        val file = File(randomFileName)
        file.writeText("// 网络请求结果\nval networkResult = \"\"\"$data\"\"\"")
        
        println("数据已保存到文件: $randomFileName")
        println("文件内容:")
        println(file.readText())
        
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}