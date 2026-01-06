import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../models/food_entry.dart';

/// Service for exporting and importing food entries as JSON.
class ExportImportService {
  /// Export food entries to a JSON file and share it.
  static Future<void> exportEntries(List<FoodEntry> entries) async {
    try {
      final jsonData = {
        'version': '1.0',
        'exportDate': DateTime.now().toIso8601String(),
        'entries': entries.map((e) => e.toJson()).toList(),
      };

      final jsonString = const JsonEncoder.withIndent('  ').convert(jsonData);

      if (kIsWeb) {
        // Web: use Share API
        await Share.share(jsonString, subject: 'Calorie Counter Export');
      } else {
        // Mobile/Desktop: save to file and share
        final directory = await getApplicationDocumentsDirectory();
        final file = File('${directory.path}/calorie_entries_export.json');
        await file.writeAsString(jsonString);

        await Share.shareXFiles(
          [XFile(file.path)],
          subject: 'Calorie Counter Export',
          text: 'Food entries export from Calorie Counter app',
        );
      }
    } catch (e) {
      throw Exception('Failed to export entries: $e');
    }
  }

  /// Import food entries from a JSON file.
  static Future<List<FoodEntry>> importEntries() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );

      if (result == null || result.files.single.path == null) {
        throw Exception('No file selected');
      }

      final file = File(result.files.single.path!);
      final jsonString = await file.readAsString();
      final jsonData = jsonDecode(jsonString) as Map<String, dynamic>;

      if (jsonData['entries'] == null) {
        throw Exception('Invalid file format: missing entries');
      }

      final entriesList = jsonData['entries'] as List<dynamic>;
      return entriesList
          .map((e) => FoodEntry.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to import entries: $e');
    }
  }
}

