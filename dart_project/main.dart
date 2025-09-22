import 'dart:io';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'dart:math';

/// Generates a random .dart filename.
String generateRandomDartFilename() {
  final random = Random();
  final randomBytes = List<int>.generate(16, (i) => random.nextInt(256));
  final digest = sha256.convert(randomBytes);
  // Use first 8 characters of the SHA256 hash for the filename
  return '${digest.toString().substring(0, 8)}.dart';
}

/// Fetches data from a URL and saves it to a file with a random name.
Future<void> fetchDataAndSave() async {
  final url = 'http://example.com/data.json'; // Replace with your target URL
  final httpClient = HttpClient();

  try {
    final request = await httpClient.getUrl(Uri.parse(url));
    final response = await request.close();

    if (response.statusCode == HttpStatus.ok) {
      final responseBody = await response.transform(utf8.decoder).join();
      final filename = generateRandomDartFilename();
      final file = File(filename);

      await file.writeAsString(responseBody);
      print('Data fetched successfully and saved to $filename');
    } else {
      print('Failed to fetch data. Status code: ${response.statusCode}');
    }
  } on SocketException catch (e) {
    print('Network error occurred: $e');
  } on IOException catch (e) {
    print('File I/O error occurred: $e');
  } catch (e) {
    print('An unexpected error occurred: $e');
  } finally {
    httpClient.close();
  }
}

void main() async {
  await fetchDataAndSave();
}