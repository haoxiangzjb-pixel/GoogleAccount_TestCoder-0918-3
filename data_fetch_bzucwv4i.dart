import 'dart:convert';
import 'dart:io';

/// 模拟一个异步函数，用于获取网络数据。
/// 由于当前环境限制，此函数不实际发出网络请求，
/// 而是返回一个模拟的JSON响应。
Future<Map<String, dynamic>> fetchNetworkData() async {
  print('Fetching data...');
  // 模拟网络延迟
  await Future.delayed(Duration(seconds: 1));

  // 模拟从网络接收到的JSON数据
  String jsonData = '''
  {
    "userId": 1,
    "id": 10,
    "title": "Dart异步编程示例",
    "completed": false
  }
  ''';

  try {
    // 解析JSON数据
    Map<String, dynamic> parsedData = jsonDecode(jsonData);
    print('Data fetched successfully!');
    return parsedData;
  } catch (e) {
    throw Exception('Failed to parse data: $e');
  }
}

/// 主函数，调用异步函数并打印结果。
void main() async {
  try {
    final data = await fetchNetworkData();
    print('Received data: $data');
  } catch (e) {
    print('Error: $e');
  }
}