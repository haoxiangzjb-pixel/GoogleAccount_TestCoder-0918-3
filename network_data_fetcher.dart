import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 异步函数：从网络获取数据并保存到随机命名的 Dart 文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 发起网络请求
    final response = await HttpClient().getUrl(Uri.parse(url));
    final responseString = await response.close().transform(utf8.decoder).join();

    if (response.statusCode != HttpStatus.ok) {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }

    // 生成随机文件名
    final random = Random();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomSuffix = random.nextInt(10000);
    final fileName = 'network_data_${timestamp}_$randomSuffix.dart';

    // 保存到 .dart 文件
    final file = File(fileName);
    await file.writeAsString('''
// 自动生成的数据文件 - $timestamp
// 随机后缀: $randomSuffix

const String networkData = """$responseString""";
''');

    print('数据已保存到: $fileName');
    return fileName;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 主函数示例
Future<void> main() async {
  // 示例 URL，可替换为实际的 API 地址
  final url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    final savedFile = await fetchAndSaveNetworkData(url);
    print('成功保存文件: $savedFile');
  } catch (e) {
    print('获取网络数据失败: $e');
  }
}
