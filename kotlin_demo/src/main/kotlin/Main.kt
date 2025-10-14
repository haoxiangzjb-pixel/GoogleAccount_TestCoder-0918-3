import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import kotlin.io.path.createTempFile

fun main() = runBlocking {
    val client = HttpClient(CIO)

    try {
        println("发起网络请求...")
        val response: HttpResponse = client.get("https://httpbin.org/get")
        val responseData = response.bodyAsText()
        println("请求成功，响应长度: ${responseData.length}")

        // 生成一个随机的 .kt 文件名
        val tempFile = createTempFile(suffix = ".kt")
        val randomKtFile = File(tempFile.toFile().parent, "RandomRequest_${tempFile.fileName}.kt")

        // 将响应数据保存到文件
        randomKtFile.writeText("// 网络请求响应数据\nval responseData: String = \"\"\"$responseData\"\"\"")

        println("响应数据已保存到: ${randomKtFile.absolutePath}")
    } catch (e: Exception) {
        println("请求失败: $e")
    } finally {
        client.close()
    }
}