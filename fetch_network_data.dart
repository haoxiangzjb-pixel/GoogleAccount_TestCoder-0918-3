import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：从网络获取数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HTTP客户端
    HttpClient client = HttpClient();
    
    // 设置请求头，模拟浏览器请求
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    request.headers.set('User-Agent', 'Dart HttpClient');
    
    // 发起GET请求
    HttpClientResponse response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      client.close();
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 关闭客户端
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据写入随机命名的.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('网络数据已成功保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  
  // 生成8位随机字符串
  String randomString = List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '/workspace/data_$randomString.dart';
}

/// 主函数
void main() async {
  // 示例URL
  String url = 'https://httpbin.org/json';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('完成！数据已保存到: $fileName');
  } catch (e) {
    print('程序执行失败: $e');
  }
}