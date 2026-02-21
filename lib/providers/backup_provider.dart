import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/backup_service.dart';
import 'books_provider.dart';
import 'premium_provider.dart';

/// Provider for last backup timestamp
final lastBackupProvider = FutureProvider<DateTime?>((ref) async {
  return await BackupService.instance.getLastBackupTimestamp();
});

/// Provider for backup info from server
final backupInfoProvider = FutureProvider<BackupInfo?>((ref) async {
  final isPremium = ref.watch(premiumStatusProvider);
  if (!isPremium) return null;
  
  return await BackupService.instance.getBackupInfo();
});

/// Provider for backup actions
final backupActionsProvider = Provider<BackupActions>((ref) {
  return BackupActions(ref);
});

class BackupActions {
  final Ref _ref;
  
  BackupActions(this._ref);
  
  /// Backup all books to cloud
  Future<BackupResult> backup() async {
    final books = await _ref.read(booksProvider.future);
    return await BackupService.instance.backupBooks(books);
  }
  
  /// Restore books from cloud
  Future<RestoreBackupResult> restore() async {
    final result = await BackupService.instance.restoreBooks();
    
    if (result.success && result.books != null) {
      // Add restored books to local database
      final bookActions = _ref.read(bookActionsProvider);
      for (final book in result.books!) {
        await bookActions.addBook(book);
      }
      // Refresh books provider
      _ref.invalidate(booksProvider);
    }
    
    return result;
  }
  
  /// Delete backup from cloud
  Future<bool> deleteBackup() async {
    return await BackupService.instance.deleteBackup();
  }
}
