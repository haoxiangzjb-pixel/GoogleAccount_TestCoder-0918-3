import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// Fetches data from a given URL and saves it to a randomly named .dart file.
Future<void> fetchAndSaveData(String url) async {
  try {
    // Create an HTTP client instance
    final client = HttpClient();

    // Make the GET request
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();

    // Check the response status code
    if (response.statusCode == 200) {
      // Read the response body
      final responseBody = await response.transform(utf8.decoder).join();

      // Generate a random filename
      final random = Random();
      final randomFileName = 'output_${random.nextInt(10000)}.dart';

      // Write the data to the file
      final file = File(randomFileName);
      await file.writeAsString(responseBody);

      print('Data successfully fetched and saved to $randomFileName');
    } else {
      print('Failed to fetch data. Status code: ${response.statusCode}');
    }

    // Close the client
    client.close();
  } catch (e) {
    print('An error occurred: $e');
  }
}

void main() async {
  // Example usage: fetching a simple JSON placeholder
  await fetchAndSaveData('https://jsonplaceholder.typicode.com/posts/1');
}
