import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/timetable_update.dart';

class FileStorage {
  static Future<String> _getFilePath() async {
    final dir = await getApplicationDocumentsDirectory();
    return '${dir.path}/updates.json';
  }

  static Future<void> saveUpdate(TimetableUpdate update) async {
    final updates = await loadUpdates();
    updates.insert(0, update); // newest first

    final file = File(await _getFilePath());
    await file.writeAsString(
      jsonEncode(updates.map((e) => e.toJson()).toList()),
      flush: true,
    );
  }

  static Future<List<TimetableUpdate>> loadUpdates() async {
    try {
      final file = File(await _getFilePath());

      if (!await file.exists()) {
        return [];
      }

      final content = await file.readAsString();
      if (content.isEmpty) return [];

      final List data = jsonDecode(content);
      return data.map((e) => TimetableUpdate.fromJson(e)).toList();
    } catch (_) {
      return [];
    }
  }
}
