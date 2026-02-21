import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/book_model.dart';
import '../data/models/note_model.dart';
import 'database_provider.dart';

// All books provider
final booksProvider = StreamProvider<List<BookModel>>((ref) async* {
  final repository = ref.watch(bookRepositoryProvider);
  yield await repository.getAllBooks();
});

// Books by status provider
final booksByStatusProvider = FutureProvider.family<List<BookModel>, BookStatus>((ref, status) async {
  final repository = ref.read(bookRepositoryProvider);
  return await repository.getBooksByStatus(status);
});

// Finished books this year provider
final finishedBooksThisYearProvider = FutureProvider<List<BookModel>>((ref) async {
  final repository = ref.read(bookRepositoryProvider);
  final currentYear = DateTime.now().year;
  return await repository.getFinishedBooksThisYear(currentYear);
});

// All finished books provider (for stats - includes all years)
final allFinishedBooksProvider = FutureProvider<List<BookModel>>((ref) async {
  final repository = ref.read(bookRepositoryProvider);
  return await repository.getBooksByStatus(BookStatus.finished);
});

// Recently finished books provider
final recentlyFinishedProvider = FutureProvider<List<BookModel>>((ref) async {
  final repository = ref.read(bookRepositoryProvider);
  return await repository.getRecentlyFinished(limit: 5);
});

// Recently added books provider (all statuses)
final recentlyAddedProvider = FutureProvider<List<BookModel>>((ref) async {
  final repository = ref.read(bookRepositoryProvider);
  return await repository.getRecentlyAdded(limit: 5);
});

// Search books provider
final searchBooksProvider = FutureProvider.family<List<BookModel>, String>((ref, query) async {
  if (query.isEmpty) {
    final repository = ref.read(bookRepositoryProvider);
    return await repository.getAllBooks();
  }
  final repository = ref.read(bookRepositoryProvider);
  return await repository.searchBooks(query);
});

// Book by ID provider
final bookByIdProvider = FutureProvider.family<BookModel?, int>((ref, id) async {
  final repository = ref.read(bookRepositoryProvider);
  return await repository.getBookById(id);
});

// Notes for book provider
final notesForBookProvider = FutureProvider.family<List<NoteModel>, int>((ref, bookId) async {
  final repository = ref.read(bookRepositoryProvider);
  return await repository.getNotesForBook(bookId);
});

// To read books provider
final toReadBooksProvider = FutureProvider<List<BookModel>>((ref) async {
  final repository = ref.read(bookRepositoryProvider);
  return await repository.getBooksByStatus(BookStatus.toRead);
});

// Favorite books provider
final favoriteBooksProvider = FutureProvider<List<BookModel>>((ref) async {
  final repository = ref.read(bookRepositoryProvider);
  final allBooks = await repository.getAllBooks();
  return allBooks.where((book) => book.isFavorite).toList();
});

// Reading streak provider - calculates weekly activity based on book updates
final readingStreakProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final repository = ref.read(bookRepositoryProvider);
  final allBooks = await repository.getAllBooks();
  
  final now = DateTime.now();
  final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
  
  // Initialize weekly activity (0=Monday, 6=Sunday)
  final weeklyActivity = <int, bool>{
    0: false, 1: false, 2: false, 3: false, 4: false, 5: false, 6: false,
  };
  
  // Check each day of the current week for reading activity
  for (int i = 0; i < 7; i++) {
    final dayStart = DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day + i);
    final dayEnd = dayStart.add(const Duration(days: 1));
    
    // Check if any book was updated on this day (reading progress)
    final hasActivity = allBooks.any((book) {
      if (book.status == BookStatus.reading || book.status == BookStatus.finished) {
        final updated = book.updatedAt;
        return updated.isAfter(dayStart.subtract(const Duration(seconds: 1))) && 
               updated.isBefore(dayEnd);
      }
      return false;
    });
    
    weeklyActivity[i] = hasActivity;
  }
  
  // Calculate current streak
  int streak = 0;
  for (int i = now.weekday - 1; i >= 0; i--) {
    if (weeklyActivity[i] == true) {
      streak++;
    } else {
      break;
    }
  }
  
  return {
    'weeklyActivity': weeklyActivity,
    'currentStreak': streak,
  };
});

// Book actions provider
final bookActionsProvider = Provider<BookActions>((ref) {
  final repository = ref.read(bookRepositoryProvider);
  return BookActions(repository, ref);
});

class BookActions {
  final dynamic _repository;
  final Ref _ref;

  BookActions(this._repository, this._ref);

  /// Check if a book already exists by ISBN or title+author
  Future<BookModel?> findExistingBook({String? isbn, String? title, String? author}) async {
    // First try ISBN if available
    if (isbn != null && isbn.isNotEmpty) {
      final book = await _repository.findBookByIsbn(isbn);
      if (book != null) return book;
    }
    // Then try title + author
    if (title != null && author != null && title.isNotEmpty && author.isNotEmpty) {
      return await _repository.findExistingBook(title, author);
    }
    return null;
  }

  Future<int> addBook(BookModel book) async {
    final id = await _repository.insertBook(book);
    _ref.invalidate(booksProvider);
    _ref.invalidate(finishedBooksThisYearProvider);
    _ref.invalidate(recentlyAddedProvider);
    _ref.invalidate(toReadBooksProvider);
    _ref.invalidate(favoriteBooksProvider);
    return id;
  }

  Future<void> updateBook(BookModel book) async {
    await _repository.updateBook(book);
    _ref.invalidate(booksProvider);
    _ref.invalidate(finishedBooksThisYearProvider);
    _ref.invalidate(allFinishedBooksProvider);
    _ref.invalidate(recentlyAddedProvider);
    _ref.invalidate(recentlyFinishedProvider);
    _ref.invalidate(bookByIdProvider(book.id!));
    _ref.invalidate(toReadBooksProvider);
    _ref.invalidate(favoriteBooksProvider);
    _ref.invalidate(readingStreakProvider);
  }

  Future<void> deleteBook(int id) async {
    await _repository.deleteBook(id);
    _ref.invalidate(booksProvider);
    _ref.invalidate(finishedBooksThisYearProvider);
    _ref.invalidate(recentlyAddedProvider);
    _ref.invalidate(toReadBooksProvider);
    _ref.invalidate(favoriteBooksProvider);
  }

  Future<int> addNote(NoteModel note) async {
    final id = await _repository.addNote(note);
    _ref.invalidate(notesForBookProvider(note.bookId));
    return id;
  }

  Future<void> deleteNote(int id, int bookId) async {
    await _repository.deleteNote(id);
    _ref.invalidate(notesForBookProvider(bookId));
  }

  Future<void> toggleFavorite(int bookId) async {
    final book = await _repository.getBookById(bookId);
    if (book != null) {
      final updatedBook = book.copyWith(isFavorite: !book.isFavorite);
      await _repository.updateBook(updatedBook);
      _ref.invalidate(booksProvider);
      _ref.invalidate(favoriteBooksProvider);
      _ref.invalidate(bookByIdProvider(bookId));
    }
  }
}
