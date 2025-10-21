import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// [url] 要获取数据的网络地址
/// [directory] 保存文件的目录，默认为当前目录
/// 返回生成的文件名
Future<String> fetchNetworkDataAndSave(String url, {String directory = '.'}) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发起网络请求，添加User-Agent头部以避免某些服务器的限制
    final response = await http.get(
      Uri.parse(url),
      headers: {'User-Agent': 'Dart Network Data Fetcher'},
    );
    
    if (response.statusCode == 200) {
      print('数据获取成功，状态码: ${response.statusCode}');
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '$directory/$randomFileName';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已保存到: $filePath');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机的.dart文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  
  // 生成8位随机字符
  String randomString = List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}_data.dart';
}

/// 示例使用函数
Future<void> exampleUsage() async {
  try {
    // 示例：获取JSONPlaceholder API的数据并保存
    String fileName = await fetchNetworkDataAndSave(
      'https://httpbin.org/json',
      directory: '.',
    );
    print('完成！数据已保存到文件: $fileName');
  } catch (e) {
    print('示例执行失败: $e');
  }
}

void main() async {
  await exampleUsage();
}