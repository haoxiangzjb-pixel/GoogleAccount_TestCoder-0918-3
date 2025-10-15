import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：从网络获取数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('正在尝试连接到: $url');
    
    // 创建HTTP客户端
    HttpClient client = HttpClient();
    
    // 设置请求头，模拟浏览器请求
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    request.headers.set('User-Agent', 'Dart HttpClient');
    
    // 发起GET请求
    HttpClientResponse response = await request.close();
    
    print('响应状态码: ${response.statusCode}');
    
    // 检查响应状态
    if (response.statusCode != 200) {
      client.close();
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    print('响应数据长度: ${responseBody.length} 字符');
    
    // 关闭客户端
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据写入随机命名的.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $randomFileName');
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

/// 模拟获取网络数据的异步函数（使用延迟模拟网络请求）
Future<String> simulateNetworkDataFetch() async {
  print('模拟网络请求中...');
  await Future.delayed(Duration(seconds: 1)); // 模拟网络延迟
  
  // 返回一些示例数据
  return '''// 这是从网络获取的数据示例
class NetworkData {
  final String title;
  final List<String> items;
  
  NetworkData({required this.title, required this.items});
  
  factory NetworkData.fromJson(Map<String, dynamic> json) {
    return NetworkData(
      title: json['title'] as String,
      items: (json['items'] as List).map((e) => e.toString()).toList(),
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'items': items,
    };
  }
}
''';
}

/// 将模拟的网络数据保存到随机命名的.dart文件中
Future<String> saveSimulatedNetworkData() async {
  try {
    // 获取模拟的网络数据
    String data = await simulateNetworkDataFetch();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据写入随机命名的.dart文件
    File file = File(randomFileName);
    await file.writeAsString(data);
    
    print('模拟的网络数据已成功保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 主函数示例
void main() async {
  print('=== 使用真实网络请求 ===');
  try {
    // 示例：获取httpbin.org的JSON数据
    String url = 'https://httpbin.org/json';
    String fileName = await fetchAndSaveNetworkData(url);
    print('文件保存成功: $fileName');
    
    // 读取并显示文件大小
    File file = File(fileName);
    int fileSize = await file.length();
    print('文件大小: $fileSize 字节');
  } catch (e) {
    print('真实网络请求失败，使用模拟数据: $e');
    
    print('\n=== 使用模拟网络数据 ===');
    try {
      String fileName = await saveSimulatedNetworkData();
      print('模拟数据文件保存成功: $fileName');
      
      // 读取并显示文件大小
      File file = File(fileName);
      int fileSize = await file.length();
      print('文件大小: $fileSize 字节');
    } catch (e) {
      print('模拟数据保存也失败: $e');
    }
  }
}