import kotlinx.coroutines.*

// 简单的网络请求模拟函数
suspend fun simulateNetworkRequest(): String = withContext(Dispatchers.IO) {
    // 模拟网络延迟
    delay(1000)
    "Simulated network response"
}

fun main() = runBlocking {
    println("Starting network request...")
    
    val response = async { simulateNetworkRequest() }
    val result = response.await()
    
    println("Response received: $result")
    println("Network request completed.")
}