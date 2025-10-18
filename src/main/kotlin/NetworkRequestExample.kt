import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 模拟从网络获取的数据
        """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "randomValue": ${Random().nextInt(1000)}
            }
        }
        """.trimIndent()
    }
}

// 保存数据到随机命名的.kt文件
fun saveDataToRandomKtFile(data: String) {
    val randomFileName = "Output_${System.currentTimeMillis()}_${Random().nextInt(1000)}.kt"
    val file = File(randomFileName)
    
    file.writeText(
        """
        // Generated file: $randomFileName
        // Generated at: ${Date()}
        
        fun getNetworkData(): String {
            return \"\"\"$data\"\"\"
        }
        
        fun main() {
            println("Network data retrieved:")
            println(getNetworkData())
        }
        """.trimIndent()
    )
    
    println("Data saved to: $randomFileName")
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    try {
        val networkData = fetchDataFromNetwork()
        println("网络请求完成，数据如下：")
        println(networkData)
        
        saveDataToRandomKtFile(networkData)
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}