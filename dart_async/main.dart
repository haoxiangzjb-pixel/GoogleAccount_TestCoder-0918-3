import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// Fetches data from a given URL and saves it to a randomly named .dart file.
Future<void> fetchAndSaveData(String url) async {
  try {
    print('Fetching data from $url...');
    // In a real Dart environment, you would use the `http` package.
    // For this example, we'll simulate the network call with a mock response.
    // final response = await http.get(Uri.parse(url));
    // if (response.statusCode == 200) {
    //   final data = response.body;
    final data = '{"message": "This is mock data fetched from $url", "timestamp": "${DateTime.now()}", "random_number": ${Random().nextInt(100)}}';

    final randomFileName = 'data_${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(1000)}.dart';
    final filePath = '/workspace/dart_async/$randomFileName';

    print('Data received. Saving to $filePath...');
    await File(filePath).writeAsString(data);
    print('Data successfully saved to $filePath.');
  } catch (e) {
    print('An error occurred: $e');
  }
}

void main() async {
  await fetchAndSaveData('https://api.example.com/data');
}