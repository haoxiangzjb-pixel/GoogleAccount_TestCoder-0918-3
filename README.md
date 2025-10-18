# Kotlin协程网络请求示例

此项目演示了如何使用Kotlin协程发起网络请求并将结果保存到随机命名的.kt文件中。

## 代码说明

`NetworkRequestExample.kt` 文件包含：

1. 使用Kotlin协程模拟网络请求的函数
2. 保存数据到随机命名的.kt文件的函数
3. 主函数，协调整个流程

## 代码结构

```kotlin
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
```

## 运行说明

要运行此代码，您需要：

1. 安装Kotlin和Gradle
2. 在项目目录中运行 `gradle run`

## 生成的文件

程序运行后会生成一个随机命名的.kt文件，例如 `Output_1623456789012_123.kt`，其中包含从"网络请求"获取的数据。

## 依赖

- Kotlin 1.8+
- kotlinx-coroutines-core 1.6.4