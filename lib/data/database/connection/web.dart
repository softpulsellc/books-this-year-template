import 'package:drift/drift.dart';
import 'package:drift/web.dart';

QueryExecutor openConnection() {
  // We use WebDatabase from drift for browser support.
  // In the future, drift_sqlite3 with WASM could be used for better performance and consistency.
  return WebDatabase('books_this_year', logStatements: true);
}
