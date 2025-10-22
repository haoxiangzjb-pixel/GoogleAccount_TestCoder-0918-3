import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchNetworkDataAndSave({
  required String url,
  String? directory,
}) async {
  try {
    // 导入http包（需要在pubspec.yaml中添加依赖）
    // 这里使用HttpClient作为示例，也可以使用http包
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    
    // 确定保存目录
    final saveDirectory = directory != null ? Directory(directory) : Directory.current;
    if (!saveDirectory.existsSync()) {
      throw Exception('Directory does not exist: ${saveDirectory.path}');
    }
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    final filePath = '${saveDirectory.path}/${randomFileName}';
    
    // 创建文件并写入数据
    final file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('Data successfully saved to: $filePath');
    
    // 关闭HTTP客户端
    client.close();
    
    return filePath;
  } catch (e) {
    print('Error fetching or saving network data: $e');
    rethrow;
  }
}

/// 使用http包的替代实现（需要添加http依赖）
/// 需要在pubspec.yaml中添加: http: ^0.13.5

Future<String> fetchNetworkDataAndSaveWithHttp({
  required String url,
  String? directory,
}) async {
  try {
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      final saveDirectory = directory != null ? Directory(directory) : Directory.current;
      if (!saveDirectory.existsSync()) {
        throw Exception('Directory does not exist: ${saveDirectory.path}');
      }
      
      final random = Random();
      final randomFileName = 'data_${random.nextInt(1000000)}.dart';
      final filePath = '${saveDirectory.path}/${randomFileName}';
      
      final file = File(filePath);
      await file.writeAsString(response.body);
      
      print('Data successfully saved to: $filePath');
      
      return filePath;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error fetching or saving network data: $e');
    rethrow;
  }
}

/// 示例用法
Future<void> main() async {
  try {
    // 示例：获取JSONPlaceholder API的数据并保存
    final filePath = await fetchNetworkDataAndSave(
      url: 'https://jsonplaceholder.typicode.com/posts/1',
      directory: './', // 可以指定目录，或使用默认值
    );
    
    print('File saved at: $filePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}