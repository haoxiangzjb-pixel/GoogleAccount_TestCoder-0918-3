import 'dart:io';
import 'dart:convert';
import 'dart:math';

Future<void> fetchAndSaveData(String url, String outputDirectory) async {
  try {
    print('Fetching data from $url...');
    final httpClient = HttpClient();
    final request = await httpClient.getUrl(Uri.parse(url));
    final response = await request.close();

    if (response.statusCode == 200) {
      final responseBody = await response.transform(utf8.decoder).join();
      print('Data fetched successfully. Length: ${responseBody.length}');

      // Generate a random filename
      final random = Random();
      final randomName = 'data_${random.nextInt(10000)}.dart';
      final filePath = '$outputDirectory/$randomName';

      print('Saving data to $filePath...');
      final file = File(filePath);
      await file.writeAsString(responseBody);
      print('Data saved successfully to $filePath.');
    } else {
      throw HttpException('Failed to fetch data. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('An error occurred: $e');
    rethrow; // Re-throw the exception to be handled by the caller if needed
  }
}

void main() async {
  // Example usage: Fetch data from a public API and save it.
  // Note: Using a simple JSON placeholder for demonstration.
  await fetchAndSaveData('https://httpbin.org/json', '.');
}
