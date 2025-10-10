import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

/// 异步获取网络数据的函数
Future<Map<String, dynamic>?> fetchJsonData(String url) async {
  try {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      // 解析 JSON 响应
      final Map<String, dynamic> data = jsonDecode(response.body);
      print('数据获取成功: $url');
      return data;
    } else {
      print('请求失败，状态码: ${response.statusCode}');
      return null;
    }
  } catch (e) {
    print('发生错误: $e');
    return null;
  }
}

/// 将数据写入指定文件
Future<void> writeToFile(String content, String filename) async {
  final file = File(filename);
  await file.writeAsString(content);
  print('数据已保存到 $filename');
}

void main() async {
  // 示例：获取 JSONPlaceholder 的用户数据
  final data = await fetchJsonData('https://jsonplaceholder.typicode.com/users/1');
  if (data != null) {
    // 将获取的数据转换为字符串
    String content = "// Generated file\n\n";
    content += "// Data fetched from https://jsonplaceholder.typicode.com/users/1\n";
    content += "final Map<String, dynamic> fetchedData = ${jsonEncode(data)};\n";

    // 生成随机文件名
    final random = DateTime.now().millisecondsSinceEpoch;
    final fileName = 'random_data_$random.dart';

    // 写入文件
    await writeToFile(content, fileName);
  } else {
    print('未能获取数据，无法保存文件。');
  }
}