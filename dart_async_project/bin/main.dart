import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// Asynchronously fetches data from a URL and saves it to a randomly named .dart file.
Future<void> fetchDataAndSaveToFile() async {
  const String url = 'https://httpbin.org/json'; // Example API that returns JSON data

  try {
    print('Fetching data from $url...');
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final String data = response.body;
      print('Data fetched successfully. Length: ${data.length} characters.');

      // Generate a random filename
      final String randomFileName = _generateRandomFileName();
      final File file = File(randomFileName);

      print('Writing data to $randomFileName...');
      await file.writeAsString(data);

      print('Data successfully written to $randomFileName.');
    } else {
      print('Failed to fetch data. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('An error occurred: $e');
  }
}

/// Generates a random filename with a .dart extension.
String _generateRandomFileName() {
  const String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  return '${randomString}.dart';
}

void main() async {
  await fetchDataAndSaveToFile();
}