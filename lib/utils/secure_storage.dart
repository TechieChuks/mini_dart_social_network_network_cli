import 'dart:convert';
import 'dart:io';

class SecureStorage {
  String filePath = 'data/users.json';

  // Reads and parses the file into a Map
  Future<Map<String, dynamic>> read() async {
    final file = File(filePath);
    if (!await file.exists()) {
      await file.create(recursive: true);
      await file.writeAsString('{}');
    }

    final contents = await file.readAsString();
    try {
      return jsonDecode(contents);
    } catch (e) {
      return {};
    }
  }

  // Writes JSON data to the file
  Future<void> write(Map<String, dynamic> data) async {
    final file = File(filePath);
    await file.writeAsString(jsonEncode(data), flush: true);
  }

  // Utility for clearing storage (for tests or reset)
  Future<void> clear() async {
    final file = File(filePath);
    if (await file.exists()) {
      await file.writeAsString('{}');
    }
  }
}
