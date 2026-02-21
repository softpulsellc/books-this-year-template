import 'dart:convert';
import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../data/models/book_model.dart';

class ExportService {
  // Export books to CSV
  Future<String> exportToCSV(List<BookModel> books) async {
    final List<List<dynamic>> rows = [
      ['Title', 'Author', 'Status', 'Start Date', 'Finish Date', 'Tags', 'Created At'],
    ];

    for (final book in books) {
      rows.add([
        book.title,
        book.author,
        book.status.value,
        book.startDate?.toIso8601String() ?? '',
        book.finishDate?.toIso8601String() ?? '',
        book.tags.join(', '),
        book.createdAt.toIso8601String(),
      ]);
    }

    final csv = const ListToCsvConverter().convert(rows);
    
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/books_export_${DateTime.now().millisecondsSinceEpoch}.csv');
    await file.writeAsString(csv);
    
    return file.path;
  }

  // Share CSV file
  Future<void> shareCSV(String filePath) async {
    await Share.shareXFiles([XFile(filePath)], text: 'Books Export');
  }

  // Export all data as JSON backup
  Future<String> createBackup(List<BookModel> books) async {
    final backup = {
      'version': '1.0.0',
      'exportDate': DateTime.now().toIso8601String(),
      'books': books.map((book) => book.toJson()).toList(),
    };

    final json = jsonEncode(backup);
    
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/books_backup_${DateTime.now().millisecondsSinceEpoch}.json');
    await file.writeAsString(json);
    
    return file.path;
  }

  // Share backup file
  Future<void> shareBackup(String filePath) async {
    await Share.shareXFiles([XFile(filePath)], text: 'Books Backup');
  }

  // Restore from backup
  Future<List<BookModel>> restoreFromBackup(String filePath) async {
    final file = File(filePath);
    final json = await file.readAsString();
    final data = jsonDecode(json) as Map<String, dynamic>;
    
    final booksJson = data['books'] as List<dynamic>;
    return booksJson.map((json) => BookModel.fromJson(json as Map<String, dynamic>)).toList();
  }
}
