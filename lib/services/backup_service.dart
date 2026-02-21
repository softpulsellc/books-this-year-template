import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/database/database.dart';
import '../data/models/book_model.dart';
import 'device_service.dart';
import 'remote_config_service.dart';

/// Service for cloud backup and restore functionality.
/// Premium feature only.
class BackupService {
  static const String _lastBackupKey = 'last_backup_timestamp';
  static const String _lastBackupStatusKey = 'last_backup_status';
  
  static BackupService? _instance;
  static BackupService get instance => _instance ??= BackupService._();
  
  BackupService._();
  
  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
  ));
  
  /// Backup all books to cloud
  Future<BackupResult> backupBooks(List<BookModel> books) async {
    try {
      final deviceId = await DeviceService.instance.getDeviceId();
      final config = RemoteConfigService.instance.config;
      
      print('BackupService: Starting backup...');
      print('BackupService: Device ID: $deviceId');
      print('BackupService: Backend URL: ${config.backendBaseUrl}');
      
      if (config.backendBaseUrl.isEmpty) {
        print('BackupService: ERROR - Backend URL is empty!');
        return BackupResult.error('Backend URL yapılandırılmamış');
      }
      
      // Convert books to JSON
      final booksJson = books.map((book) => book.toJson()).toList();
      
      // Create backup payload
      final payload = {
        'device_id': deviceId,
        'timestamp': DateTime.now().toIso8601String(),
        'book_count': books.length,
        'books': booksJson,
        'app_version': '1.0.0',
      };
      
      final url = '${config.backendBaseUrl}/backup.php';
      print('BackupService: Sending to URL: $url');
      print('BackupService: Book count: ${books.length}');
      
      // Send to backend
      final response = await _dio.post(
        url,
        data: payload,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'X-Device-ID': deviceId,
          },
        ),
      );
      
      print('BackupService: Response status: ${response.statusCode}');
      print('BackupService: Response data: ${response.data}');
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        await _saveBackupTimestamp();
        print('BackupService: Backup successful!');
        return BackupResult.success(books.length);
      } else {
        print('BackupService: Backup failed with status ${response.statusCode}');
        return BackupResult.error('Yedekleme başarısız: ${response.statusCode}');
      }
    } catch (e) {
      print('BackupService: Exception: $e');
      return BackupResult.error('Yedekleme hatası: $e');
    }
  }
  
  /// Restore books from cloud
  Future<RestoreBackupResult> restoreBooks() async {
    try {
      final deviceId = await DeviceService.instance.getDeviceId();
      final config = RemoteConfigService.instance.config;
      
      if (config.backendBaseUrl.isEmpty) {
        return RestoreBackupResult.error('Backend URL yapılandırılmamış');
      }
      
      final url = '${config.backendBaseUrl}/backup.php/$deviceId';
      
      // Fetch backup from backend
      final response = await _dio.get(
        url,
        options: Options(
          headers: {
            'X-Device-ID': deviceId,
          },
        ),
      );
      
      if (response.statusCode == 200) {
        final data = response.data;
        
        if (data == null || data['books'] == null) {
          return RestoreBackupResult.error('Yedek bulunamadı');
        }
        
        final booksJson = data['books'] as List;
        final books = booksJson.map((json) => BookModel.fromJson(json)).toList();
        final backupDate = DateTime.tryParse(data['timestamp'] ?? '');
        
        return RestoreBackupResult.success(books, backupDate);
      } else if (response.statusCode == 404) {
        return RestoreBackupResult.error('Bu cihaz için yedek bulunamadı');
      } else {
        return RestoreBackupResult.error('Geri yükleme başarısız: ${response.statusCode}');
      }
    } catch (e) {
      return RestoreBackupResult.error('Geri yükleme hatası: $e');
    }
  }
  
  /// Check if backup exists for this device
  Future<BackupInfo?> getBackupInfo() async {
    try {
      final deviceId = await DeviceService.instance.getDeviceId();
      final config = RemoteConfigService.instance.config;
      
      if (config.backendBaseUrl.isEmpty) return null;
      
      final response = await _dio.get(
        '${config.backendBaseUrl}/backup.php/$deviceId/info',
        options: Options(
          headers: {
            'X-Device-ID': deviceId,
          },
        ),
      );
      
      if (response.statusCode == 200 && response.data != null) {
        return BackupInfo.fromJson(response.data);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
  
  /// Get last backup timestamp from local storage
  Future<DateTime?> getLastBackupTimestamp() async {
    final prefs = await SharedPreferences.getInstance();
    final timestamp = prefs.getString(_lastBackupKey);
    if (timestamp != null) {
      return DateTime.tryParse(timestamp);
    }
    return null;
  }
  
  /// Save backup timestamp locally
  Future<void> _saveBackupTimestamp() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastBackupKey, DateTime.now().toIso8601String());
    await prefs.setString(_lastBackupStatusKey, 'success');
  }
  
  /// Delete backup from cloud
  Future<bool> deleteBackup() async {
    try {
      final deviceId = await DeviceService.instance.getDeviceId();
      final config = RemoteConfigService.instance.config;
      
      if (config.backendBaseUrl.isEmpty) return false;
      
      final response = await _dio.delete(
        '${config.backendBaseUrl}/backup.php/$deviceId',
        options: Options(
          headers: {
            'X-Device-ID': deviceId,
          },
        ),
      );
      
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}

/// Result of backup operation
class BackupResult {
  final bool success;
  final int? bookCount;
  final String? error;
  
  BackupResult._({
    required this.success,
    this.bookCount,
    this.error,
  });
  
  factory BackupResult.success(int bookCount) {
    return BackupResult._(success: true, bookCount: bookCount);
  }
  
  factory BackupResult.error(String error) {
    return BackupResult._(success: false, error: error);
  }
}

/// Result of restore operation
class RestoreBackupResult {
  final bool success;
  final List<BookModel>? books;
  final DateTime? backupDate;
  final String? error;
  
  RestoreBackupResult._({
    required this.success,
    this.books,
    this.backupDate,
    this.error,
  });
  
  factory RestoreBackupResult.success(List<BookModel> books, DateTime? backupDate) {
    return RestoreBackupResult._(
      success: true,
      books: books,
      backupDate: backupDate,
    );
  }
  
  factory RestoreBackupResult.error(String error) {
    return RestoreBackupResult._(success: false, error: error);
  }
}

/// Backup info from server
class BackupInfo {
  final DateTime timestamp;
  final int bookCount;
  final String? appVersion;
  
  BackupInfo({
    required this.timestamp,
    required this.bookCount,
    this.appVersion,
  });
  
  factory BackupInfo.fromJson(Map<String, dynamic> json) {
    return BackupInfo(
      timestamp: DateTime.parse(json['timestamp']),
      bookCount: json['book_count'] ?? 0,
      appVersion: json['app_version'],
    );
  }
}

/// Extension to convert BookModel to/from JSON for backup
extension BookModelBackup on BookModel {
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'status': status.name,
      'startDate': startDate?.toIso8601String(),
      'finishDate': finishDate?.toIso8601String(),
      'tags': tags,
      'genre': genre,
      'imagePath': imagePath,
      'isbn': isbn,
      'pageCount': pageCount,
      'description': description,
      'publishedDate': publishedDate,
      'publisher': publisher,
      'isFavorite': isFavorite,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
  
  static BookModel fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'],
      title: json['title'] ?? '',
      author: json['author'] ?? '',
      status: BookStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => BookStatus.toRead,
      ),
      startDate: json['startDate'] != null ? DateTime.parse(json['startDate']) : null,
      finishDate: json['finishDate'] != null ? DateTime.parse(json['finishDate']) : null,
      tags: (json['tags'] as List?)?.cast<String>() ?? [],
      genre: json['genre'],
      imagePath: json['imagePath'],
      isbn: json['isbn'],
      pageCount: json['pageCount'],
      description: json['description'],
      publishedDate: json['publishedDate'],
      publisher: json['publisher'],
      isFavorite: json['isFavorite'] ?? false,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }
}
