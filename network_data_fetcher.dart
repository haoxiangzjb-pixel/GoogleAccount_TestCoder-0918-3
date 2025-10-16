import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 导入http库需要添加依赖，这里使用HttpClient
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('HTTP request failed with status: ${response.statusCode}');
    }
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 确定保存目录
    final saveDirectory = directory != null ? Directory(directory) : Directory.current;
    
    // 创建文件路径
    final filePath = '${saveDirectory.path}/${randomFileName}';
    
    // 将数据写入.dart文件
    final file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 使用http包的版本（需要在pubspec.yaml中添加http依赖）
/// 这是一个替代实现，展示了如何使用更现代的http包
/*
Future<String> fetchAndSaveNetworkDataWithHttp(String url, {String? directory}) async {
  try {
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('HTTP request failed with status: ${response.statusCode}');
    }
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 确定保存目录
    final saveDirectory = directory != null ? Directory(directory) : Directory.current;
    
    // 创建文件路径
    final filePath = '${saveDirectory.path}/${randomFileName}';
    
    // 将数据写入.dart文件
    final file = File(filePath);
    await file.writeAsString(response.body);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}
*/

void main() async {
  // 示例：获取网络数据并保存
  // 注意：实际使用时请替换为有效的URL
  try {
    // 示例1：获取JSONPlaceholder API的数据
    final filePath = await fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/posts/1',
      directory: '/workspace', // 指定保存目录
    );
    print('文件保存路径: $filePath');
  } catch (e) {
    print('获取数据失败: $e');
  }
  
  print('\n程序执行完成！');
}