import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'dart:async';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 模拟网络请求 - 实际应用中这里会是真实的网络请求
    // 为了演示目的，我们使用一个模拟的响应
    print('正在从 $url 获取数据...');
    
    // 模拟网络延迟
    await Future.delayed(Duration(seconds: 1));
    
    // 这里是模拟的网络响应数据
    String responseBody = '''{
  "message": "Hello from network!",
  "timestamp": "${DateTime.now()}",
  "data": {
    "id": 1,
    "title": "Sample Data",
    "body": "This is sample network data that would normally come from an API."
  }
}''';
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 创建文件并写入数据
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到文件: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成8位随机字符串
  for (int i = 0; i < 8; i++) {
    int randomChar = random.nextInt(26) + 65; // A-Z
    randomString += String.fromCharCode(randomChar);
  }
  
  return '${randomString.toLowerCase()}_data.dart';
}

/// 主函数示例
void main() async {
  // 示例：获取一个简单的文本内容
  String url = 'https://httpbin.org/json';  // 使用httpbin.org，更可靠
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('文件创建完成: $fileName');
    
    // 验证文件内容
    File file = File(fileName);
    if (await file.exists()) {
      String content = await file.readAsString();
      print('文件内容预览 (前200个字符):');
      print(content.length > 200 ? content.substring(0, 200) + '...' : content);
    }
  } catch (e) {
    print('程序执行出错: $e');
  }
}