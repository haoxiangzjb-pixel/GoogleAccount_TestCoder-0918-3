import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 模拟一个异步函数来获取网络数据
/// 实际项目中需要 `import 'package:http/http.dart' as http;`
Future<String> fetchDataFromNetwork() async {
  // 模拟网络延迟
  await Future.delayed(const Duration(seconds: 1));

  // 模拟获取的数据
  final data = {
    'title': 'Sample Data',
    'content': 'This is a simulated response from the network.',
    'timestamp': DateTime.now().toIso8601String(),
  };

  return jsonEncode(data);
}

/// 将数据保存到一个随机命名的.dart文件中
Future<void> saveDataToFile(String data) async {
  var rng = Random();
  // 生成一个随机文件名
  String fileName = 'random_output_${rng.nextInt(10000)}.dart';

  // 文件内容模板
  String fileContent = '''
// This file was generated on ${DateTime.now()}
// Data retrieved from network:

const String networkData = r\'''
$data
\''';

void main() {
  print("Data loaded from network:");
  print(networkData);
}
''';

  // 写入文件
  File file = File(fileName);
  await file.writeAsString(fileContent);

  print('Data successfully saved to \$fileName');
}

/// 主函数演示
Future<void> main() async {
  try {
    print('Fetching data...');
    String data = await fetchDataFromNetwork();
    print('Data fetched successfully.');
    print('Saving data...');
    await saveDataToFile(data);
    print('Process completed.');
  } catch (e) {
    print('An error occurred: \$e');
  }
}