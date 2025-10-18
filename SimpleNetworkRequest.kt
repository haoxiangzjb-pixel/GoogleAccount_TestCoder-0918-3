import kotlin.concurrent.thread
import java.io.File
import java.util.*

// 使用线程模拟协程行为的网络请求函数
fun fetchDataFromNetwork(callback: (String) -> Unit) {
    thread {
        // 模拟网络延迟
        Thread.sleep(1000)
        // 模拟从网络获取的数据
        val data = """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "randomValue": ${Random().nextInt(1000)}
            }
        }
        """.trimIndent()
        
        callback(data)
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

fun main() {
    println("发起网络请求...")
    
    fetchDataFromNetwork { networkData ->
        println("网络请求完成，数据如下：")
        println(networkData)
        
        saveDataToRandomKtFile(networkData)
        
        // 确保主线程等待，以便看到结果
        Thread.sleep(2000)
    }
    
    // 等待结果
    Thread.sleep(3000)
}