import 'package:drift/drift.dart';
import '../database/database.dart';
import '../models/book_model.dart';
import '../models/note_model.dart';

class BookRepository {
  final AppDatabase _db;

  BookRepository(this._db);

  // Get all books
  Future<List<BookModel>> getAllBooks() async {
    final books = await _db.select(_db.books).get();
    return books.map(_bookFromDb).toList();
  }

  // Get books by status
  Future<List<BookModel>> getBooksByStatus(BookStatus status) async {
    final query = _db.select(_db.books)
      ..where((tbl) => tbl.status.equals(status.value));
    final books = await query.get();
    return books.map(_bookFromDb).toList();
  }

  // Get finished books for current year
  Future<List<BookModel>> getFinishedBooksThisYear(int year) async {
    final query = _db.select(_db.books)
      ..where((tbl) =>
          tbl.status.equals(BookStatus.finished.value) &
          tbl.finishDate.year.equals(year));
    final books = await query.get();
    return books.map(_bookFromDb).toList();
  }

  // Search books
  Future<List<BookModel>> searchBooks(String query) async {
    final searchQuery = _db.select(_db.books)
      ..where((tbl) =>
          tbl.title.contains(query) | tbl.author.contains(query));
    final books = await searchQuery.get();
    return books.map(_bookFromDb).toList();
  }

  // Get book by ID
  Future<BookModel?> getBookById(int id) async {
    final query = _db.select(_db.books)..where((tbl) => tbl.id.equals(id));
    final book = await query.getSingleOrNull();
    return book != null ? _bookFromDb(book) : null;
  }

  // Find existing book by title and author (case-insensitive)
  Future<BookModel?> findExistingBook(String title, String author) async {
    final query = _db.select(_db.books)
      ..where((tbl) => 
          tbl.title.lower().equals(title.toLowerCase()) & 
          tbl.author.lower().equals(author.toLowerCase()));
    final book = await query.getSingleOrNull();
    return book != null ? _bookFromDb(book) : null;
  }

  // Find existing book by ISBN
  Future<BookModel?> findBookByIsbn(String isbn) async {
    final query = _db.select(_db.books)
      ..where((tbl) => tbl.isbn.equals(isbn));
    final book = await query.getSingleOrNull();
    return book != null ? _bookFromDb(book) : null;
  }

  // Insert book
  Future<int> insertBook(BookModel book) async {
    return await _db.into(_db.books).insert(
          BooksCompanion.insert(
            title: book.title,
            author: book.author,
            status: book.status.value,
            startDate: Value(book.startDate),
            finishDate: Value(book.finishDate),
            tags: Value(book.tagsJson),
            genre: Value(book.genre),
            imagePath: Value(book.imagePath),
            isbn: Value(book.isbn),
            pageCount: Value(book.pageCount),
            currentPage: Value(book.currentPage),
            description: Value(book.description),
            publishedDate: Value(book.publishedDate),
            publisher: Value(book.publisher),
            isFavorite: Value(book.isFavorite),
          ),
        );
  }

  // Update book
  Future<bool> updateBook(BookModel book) async {
    return await _db.update(_db.books).replace(
          Book(
            id: book.id!,
            title: book.title,
            author: book.author,
            status: book.status.value,
            startDate: book.startDate,
            finishDate: book.finishDate,
            tags: book.tagsJson,
            genre: book.genre,
            imagePath: book.imagePath,
            isbn: book.isbn,
            pageCount: book.pageCount,
            currentPage: book.currentPage,
            description: book.description,
            publishedDate: book.publishedDate,
            publisher: book.publisher,
            isFavorite: book.isFavorite,
            createdAt: book.createdAt,
            updatedAt: DateTime.now(),
          ),
        );
  }

  // Delete book
  Future<int> deleteBook(int id) async {
    return await (_db.delete(_db.books)..where((tbl) => tbl.id.equals(id)))
        .go();
  }

  // Get notes for book
  Future<List<NoteModel>> getNotesForBook(int bookId) async {
    final query = _db.select(_db.notes)
      ..where((tbl) => tbl.bookId.equals(bookId))
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    final notes = await query.get();
    return notes.map(_noteFromDb).toList();
  }

  // Add note to book
  Future<int> addNote(NoteModel note) async {
    return await _db.into(_db.notes).insert(
          NotesCompanion.insert(
            bookId: note.bookId,
            noteText: note.text,
            imagePath: Value(note.imagePath),
          ),
        );
  }

  // Delete note
  Future<int> deleteNote(int id) async {
    return await (_db.delete(_db.notes)..where((tbl) => tbl.id.equals(id)))
        .go();
  }

  // Get recently finished books
  Future<List<BookModel>> getRecentlyFinished({int limit = 5}) async {
    final query = _db.select(_db.books)
      ..where((tbl) => tbl.status.equals(BookStatus.finished.value))
      ..orderBy([(t) => OrderingTerm.desc(t.finishDate)])
      ..limit(limit);
    final books = await query.get();
    return books.map(_bookFromDb).toList();
  }

  // Get recently added books (all statuses)
  Future<List<BookModel>> getRecentlyAdded({int limit = 5}) async {
    final query = _db.select(_db.books)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
      ..limit(limit);
    final books = await query.get();
    return books.map(_bookFromDb).toList();
  }

  // Helper methods
  BookModel _bookFromDb(Book book) {
    return BookModel(
      id: book.id,
      title: book.title,
      author: book.author,
      status: BookStatus.fromString(book.status),
      startDate: book.startDate,
      finishDate: book.finishDate,
      tags: BookModel.tagsFromJson(book.tags),
      genre: book.genre,
      imagePath: book.imagePath,
      isbn: book.isbn,
      pageCount: book.pageCount,
      currentPage: book.currentPage,
      description: book.description,
      publishedDate: book.publishedDate,
      publisher: book.publisher,
      isFavorite: book.isFavorite,
      createdAt: book.createdAt,
      updatedAt: book.updatedAt,
    );
  }

  NoteModel _noteFromDb(Note note) {
    return NoteModel(
      id: note.id,
      bookId: note.bookId,
      text: note.noteText,
      imagePath: note.imagePath,
      createdAt: note.createdAt,
    );
  }
}
