import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

/// Fetches data from a given URL and saves it to a randomly named .dart file.
Future<void> fetchAndSaveData(String url) async {
  try {
    print('Fetching data from $url...');
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      // Generate a random filename
      final randomFileName = 'data_${DateTime.now().millisecondsSinceEpoch}.dart';
      print('Data fetched successfully. Saving to $randomFileName...');

      // Write the data to the file
      final file = File(randomFileName);
      await file.writeAsString(response.body);
      print('Data saved successfully to ${file.absolute.path}');
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('An error occurred: $e');
  }
}

void main() async {
  // Example usage: fetching a public JSON placeholder
  await fetchAndSaveData('https://jsonplaceholder.typicode.com/posts/1');
}