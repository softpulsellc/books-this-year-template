import 'package:drift/drift.dart';
import 'connection/connection.dart';

part 'database.g.dart';

// Books table
class Books extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get author => text()();
  TextColumn get status => text()(); // to_read, reading, finished, abandoned
  DateTimeColumn get startDate => dateTime().nullable()();
  DateTimeColumn get finishDate => dateTime().nullable()();
  TextColumn get tags => text().withDefault(const Constant('[]'))(); // JSON array
  TextColumn get genre => text().nullable()();
  TextColumn get imagePath => text().nullable()();
  TextColumn get isbn => text().nullable()();
  IntColumn get pageCount => integer().nullable()();
  IntColumn get currentPage => integer().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get publishedDate => text().nullable()();
  TextColumn get publisher => text().nullable()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Notes table
class Notes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get bookId => integer().references(Books, #id, onDelete: KeyAction.cascade)();
  TextColumn get noteText => text()();
  TextColumn get imagePath => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// Settings table
class Settings extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get yearlyGoal => integer().withDefault(const Constant(24))();
  IntColumn get currentYear => integer()();
  TextColumn get locale => text().withDefault(const Constant('tr'))();
  TextColumn get theme => text().withDefault(const Constant('light'))();
}

@DriftDatabase(tables: [Books, Notes, Settings])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(openConnection());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      // Insert default settings
      await into(settings).insert(
        SettingsCompanion.insert(
          currentYear: DateTime.now().year,
        ),
      );
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.addColumn(books, books.genre);
        await m.addColumn(books, books.imagePath);
      }
      if (from < 3) {
        await m.addColumn(books, books.isbn);
        await m.addColumn(books, books.pageCount);
        await m.addColumn(books, books.currentPage);
        await m.addColumn(books, books.description);
        await m.addColumn(books, books.publishedDate);
        await m.addColumn(books, books.publisher);
        await m.addColumn(books, books.isFavorite);
      }
      if (from < 4) {
        await m.addColumn(notes, notes.imagePath);
      }
    },
  );
}

