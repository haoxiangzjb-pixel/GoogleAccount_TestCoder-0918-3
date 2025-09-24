import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

Future<void> fetchDataAndSave() async {
  try {
    print('正在获取网络数据...');
    final response = await http.get(Uri.parse('https://httpbin.org/json'));

    if (response.statusCode == 200) {
      print('数据获取成功！');

      // 生成随机文件名
      var random = Random();
      String randomFileName = 'data_${random.nextInt(10000)}.dart';

      // 将数据写入随机命名的.dart文件
      File file = File('/workspace/dart_async/$randomFileName');
      await file.writeAsString(response.body);
      print('数据已保存到 $randomFileName');
    } else {
      print('获取数据失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
  }
}

void main() async {
  await fetchDataAndSave();
}