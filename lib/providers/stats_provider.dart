import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/book_model.dart';
import 'books_provider.dart';

// Stats data class
class StatsData {
  final int totalFinished;
  final int finishedThisMonth;
  final String? topAuthor;
  final int? averageDays;
  final Map<int, int> monthlyBreakdown;
  final Map<String, int> tagDistribution;
  final int last30DaysCount;
  final int totalPages;

  StatsData({
    required this.totalFinished,
    required this.finishedThisMonth,
    this.topAuthor,
    this.averageDays,
    required this.monthlyBreakdown,
    required this.tagDistribution,
    required this.last30DaysCount,
    required this.totalPages,
  });
}

// Stats provider
final statsProvider = FutureProvider<StatsData>((ref) async {
  final finishedBooksThisYear = await ref.watch(finishedBooksThisYearProvider.future);
  final allFinishedBooks = await ref.watch(allFinishedBooksProvider.future);
  
  final now = DateTime.now();
  final currentMonth = now.month;
  final currentYear = now.year;
  final thirtyDaysAgo = now.subtract(const Duration(days: 30));

  // Total finished this year
  final totalFinished = finishedBooksThisYear.length;

  // Finished this month
  final finishedThisMonth = finishedBooksThisYear
      .where((book) => book.finishDate?.month == currentMonth && book.finishDate?.year == currentYear)
      .length;

  // Top author (from ALL finished books, not just this year)
  final authorCounts = <String, int>{};
  for (final book in allFinishedBooks) {
    if (book.author.isNotEmpty) {
      authorCounts[book.author] = (authorCounts[book.author] ?? 0) + 1;
    }
  }
  final topAuthor = authorCounts.isEmpty
      ? null
      : authorCounts.entries.reduce((a, b) => a.value > b.value ? a : b).key;

  // Average days to finish (from all finished books)
  int? averageDays;
  final booksWithDates = allFinishedBooks
      .where((book) => book.startDate != null && book.finishDate != null)
      .toList();
  if (booksWithDates.isNotEmpty) {
    final totalDays = booksWithDates.fold<int>(
      0,
      (sum, book) => sum + book.finishDate!.difference(book.startDate!).inDays,
    );
    averageDays = totalDays ~/ booksWithDates.length;
  }

  // Monthly breakdown (this year only)
  final monthlyBreakdown = <int, int>{};
  for (var i = 1; i <= 12; i++) {
    monthlyBreakdown[i] = 0;
  }
  for (final book in finishedBooksThisYear) {
    if (book.finishDate != null) {
      final month = book.finishDate!.month;
      monthlyBreakdown[month] = (monthlyBreakdown[month] ?? 0) + 1;
    }
  }

  // Tag distribution (from all finished books)
  final tagDistribution = <String, int>{};
  for (final book in allFinishedBooks) {
    for (final tag in book.tags) {
      tagDistribution[tag] = (tagDistribution[tag] ?? 0) + 1;
    }
  }

  // Last 30 days count
  final last30DaysCount = allFinishedBooks
      .where((book) =>
          book.finishDate != null && book.finishDate!.isAfter(thirtyDaysAgo))
      .length;

  // Total pages read (this year)
  final totalPages = finishedBooksThisYear.fold<int>(
    0,
    (sum, book) => sum + (book.pageCount ?? 0),
  );

  return StatsData(
    totalFinished: totalFinished,
    finishedThisMonth: finishedThisMonth,
    topAuthor: topAuthor,
    averageDays: averageDays,
    monthlyBreakdown: monthlyBreakdown,
    tagDistribution: tagDistribution,
    last30DaysCount: last30DaysCount,
    totalPages: totalPages,
  );
});
