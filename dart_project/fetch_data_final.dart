import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Map<String, dynamic>> fetchData() async {
  final url = Uri.parse('https://api.github.com/repos/dart-lang/sdk/issues');
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final List<dynamic> data = json.decode(response.body);
    // 返回前5条数据
    return {'success': true, 'data': data.sublist(0, 5)};
  } else {
    return {'success': false, 'error': 'Failed to load data: ${response.statusCode}'};
  }
}

void main() async {
  print('Fetching data...');
  try {
    final result = await fetchData();
    if (result['success']) {
      print('Data fetched successfully:');
      for (var item in result['data']) {
        print('Issue #${item['number']}: ${item['title']}');
      }
    } else {
      print('Error: ${result['error']}');
    }
  } catch (e) {
    print('Exception occurred: $e');
  }
}