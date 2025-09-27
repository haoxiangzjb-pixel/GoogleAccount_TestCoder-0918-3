import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 模拟从网络获取数据的异步函数
/// 在实际应用中，这里会使用 http 包发起真实的网络请求
Future<Map<String, dynamic>> fetchNetworkData() async {
  // 模拟网络延迟
  await Future.delayed(Duration(seconds: 1));

  // 模拟返回的 JSON 数据
  return {
    'title': 'Sample Data from Network',
    'timestamp': DateTime.now().toIso8601String(),
    'data': [1, 2, 3, 4, 5],
    'info': {'status': 'success', 'version': '1.0.0'},
  };
}

/// 主函数
void main() async {
  try {
    print('Fetching data...');
    final data = await fetchNetworkData();
    print('Data received: $data');

    // 将数据转换为格式化的 JSON 字符串
    final jsonString = JsonEncoder.withIndent('  ').convert(data);

    // 生成随机文件名
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    final randomFileName = StringBuffer();
    for (int i = 0; i < 10; i++) {
      randomFileName.write(chars[random.nextInt(chars.length)]);
    }
    final fileName = '/workspace/dart_async/$randomFileName.dart';

    // 将数据写入一个以 .dart 为扩展名的随机命名文件中
    // 文件内容将是一个包含数据的 Dart 变量声明
    final fileContent = '''
// Auto-generated Dart file
// Data fetched at: ${DateTime.now().toIso8601String()}

/// Data received from network simulation
const networkData = $jsonString;

''';

    final file = File(fileName);
    await file.writeAsString(fileContent);

    print('Data successfully saved to $fileName');
  } catch (e) {
    print('An error occurred: $e');
  }
}