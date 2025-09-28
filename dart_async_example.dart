import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<void> fetchAndSaveData() async {
  final url = 'https://httpbin.org/json'; // 一个公开的测试API
  final httpClient = HttpClient();

  try {
    final request = await httpClient.getUrl(Uri.parse(url));
    final response = await request.close();

    if (response.statusCode == 200) {
      final responseBody = await response.transform(utf8.decoder).join();
      print('原始数据: $responseBody');

      // 生成随机文件名
      const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
      final random = Random();
      final fileName = 'data_${String.fromCharCodes(Iterable.generate(8, (_) => chars.codeUnitAt(random.nextInt(chars.length))))}.dart';

      // 将数据写入文件
      final file = File(fileName);
      await file.writeAsString('// Fetched data on ${DateTime.now()}\n\nfinal data = ${responseBody};\n');
      print('数据已保存到文件: $fileName');
    } else {
      print('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
  } finally {
    httpClient.close();
  }
}

void main() async {
  await fetchAndSaveData();
}