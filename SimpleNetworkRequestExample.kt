import java.io.File
import java.util.*

// 模拟网络请求的函数
fun simulateNetworkRequest(): String {
    // 模拟网络延迟
    Thread.sleep(1000)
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

// 使用线程模拟协程行为的函数
fun main() {
    println("发起网络请求...")
    
    // 使用线程模拟协程行为
    val thread = Thread {
        try {
            val data = simulateNetworkRequest()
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
            
        } catch (e: Exception) {
            println("发生错误: ${e.message}")
            e.printStackTrace()
        }
    }
    
    thread.start()
    thread.join() // 等待线程完成
    
    println("程序执行完成")
}