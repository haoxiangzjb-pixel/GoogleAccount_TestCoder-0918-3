import 'dart:io';
import 'dart:convert';

Future<void> fetchAndSaveData(String url, String filePath) async {
  try {
    print('Fetching data from $url...');
    final response = await HttpClient().getUrl(Uri.parse(url));
    final data = await response.close();
    final body = await data.transform(utf8.decoder).join();

    await File(filePath).writeAsString(body);
    print('Data successfully saved to $filePath');
  } catch (e) {
    print('An error occurred: $e');
    rethrow; // Re-throw to be handled by the caller if needed
  }
}