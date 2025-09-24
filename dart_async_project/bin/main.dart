import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 模拟一个异步网络请求函数
/// 在实际应用中，这里会使用 http 包发起真实的网络请求
Future<Map<String, dynamic>> fetchNetworkData() async {
  print('Fetching data from network...');
  await Future.delayed(Duration(seconds: 2)); // 模拟网络延迟
  // 模拟返回的 JSON 数据
  return {
    'title': 'Sample Data',
    'message': 'This data was fetched asynchronously!',
    'timestamp': DateTime.now().toIso8601String(),
    'random_number': Random().nextInt(100),
  };
}

/// 将获取到的数据保存到一个随机命名的 .dart 文件中
Future<void> saveDataToFile(Map<String, dynamic> data) async {
  final random = Random();
  final randomName = 'generated_file_${random.nextInt(10000)}.dart';
  final filePath = '/workspace/dart_async_project/bin/$randomName';

  final fileContent = '''
// This file was generated on ${DateTime.now().toString()}.
// It contains data fetched from a simulated network call.

const Map<String, dynamic> networkData = ${jsonEncode(data)};
''';

  final file = File(filePath);
  await file.writeAsString(fileContent);
  print('Data successfully saved to $filePath');
}

/// 主函数，调用异步函数并处理结果
Future<void> main() async {
  try {
    final data = await fetchNetworkData();
    await saveDataToFile(data);
  } catch (e) {
    print('An error occurred: \$e');
  }
}