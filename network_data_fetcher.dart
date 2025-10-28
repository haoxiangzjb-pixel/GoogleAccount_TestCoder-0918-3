import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 模拟获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 模拟网络请求，生成示例数据
    String responseBody = '''{
  "userId": 1,
  "id": 1,
  "title": "delectus aut autem",
  "completed": false
}''';
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '/workspace/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('模拟数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer buffer = StringBuffer();
  
  for (int i = 0; i < 10; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return buffer.toString();
}

/// 示例用法
void main() async {
  try {
    // 示例：获取HTTPBin的GET请求数据
    String url = 'https://httpbin.org/get';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('文件保存路径: $savedFilePath');
  } catch (e) {
    print('执行失败: $e');
  }
}