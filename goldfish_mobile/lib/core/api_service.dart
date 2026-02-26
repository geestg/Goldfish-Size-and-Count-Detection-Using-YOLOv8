import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "172.27.80.42"; // IP laptop kamu

  static Future<void> uploadFile(File file) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/upload'),
    );

    request.files.add(
      await http.MultipartFile.fromPath('file', file.path),
    );

    var response = await request.send();

    if (response.statusCode == 200) {
      print("Upload success");
    } else {
      print("Upload failed");
    }
  }
}