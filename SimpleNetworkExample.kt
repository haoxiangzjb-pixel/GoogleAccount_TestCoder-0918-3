import kotlinx.coroutines.*
import java.io.File
import kotlin.random.Random

// 模拟网络请求函数
suspend fun performNetworkRequest(): String {
    println("发起网络请求...")
    delay(1000) // 模拟网络延迟
    return "{\"status\": \"success\", \"message\": \"Hello from network!\"}"
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val chars = ('a'..'z') + ('A'..'Z') + ('0'..'9')
    val randomString = (1..10)
        .map { chars.random() }
        .joinToString("")
    return "random_${randomString}.${extension}"
}

// 主函数
fun main() = runBlocking {
    println("开始执行协程网络请求...")
    
    // 使用协程发起网络请求
    val networkResult = withContext(Dispatchers.IO) {
        performNetworkRequest()
    }
    
    println("网络请求完成，结果: $networkResult")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    
    // 创建包含网络请求结果的Kotlin代码
    val kotlinCodeWithResult = """
        // 这个文件是通过Kotlin协程网络请求后自动生成的
        // 网络请求结果: $networkResult
        
        fun getNetworkResponse(): String {
            return "$networkResult"
        }
        
        fun main() {
            println("从网络获取的数据: ${"$"}{getNetworkResponse()}")
        }
    """.trimIndent()
    
    // 将结果保存到随机命名的.kt文件
    val outputFile = File(randomFileName)
    outputFile.writeText(kotlinCodeWithResult)
    
    println("结果已保存到随机命名的文件: $randomFileName")
    println("文件内容预览:")
    println("-".repeat(40))
    println(kotlinCodeWithResult)
    println("-".repeat(40))
    
    // 验证文件是否创建成功
    if (outputFile.exists()) {
        println("✓ 随机命名的Kotlin文件创建成功!")
        println("文件大小: ${outputFile.length()} 字节")
    } else {
        println("✗ 文件创建失败!")
    }
}