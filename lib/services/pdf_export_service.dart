import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../data/models/book_model.dart';
import '../providers/stats_provider.dart';

class PdfExportService {
  // Export year summary as PDF
  Future<String> exportYearSummary({
    required int year,
    required List<BookModel> books,
    required StatsData stats,
    required int yearlyGoal,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'Books This Year - $year Summary',
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Divider(),
              pw.SizedBox(height: 20),
              
              // Overview
              pw.Text(
                'Overview',
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),
              _buildStatRow('Total Books Finished', stats.totalFinished.toString()),
              _buildStatRow('Yearly Goal', yearlyGoal.toString()),
              _buildStatRow('Goal Progress', '${((stats.totalFinished / yearlyGoal) * 100).toStringAsFixed(1)}%'),
              if (stats.topAuthor != null)
                _buildStatRow('Top Author', stats.topAuthor!),
              if (stats.averageDays != null)
                _buildStatRow('Average Reading Time', '${stats.averageDays} days'),
              
              pw.SizedBox(height: 20),
              pw.Divider(),
              pw.SizedBox(height: 20),
              
              // Monthly Breakdown
              pw.Text(
                'Monthly Breakdown',
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),
              ...List.generate(12, (index) {
                final month = index + 1;
                final count = stats.monthlyBreakdown[month] ?? 0;
                return _buildStatRow(_getMonthName(month), count.toString());
              }),
              
              pw.SizedBox(height: 20),
              pw.Divider(),
              pw.SizedBox(height: 20),
              
              // Books List
              pw.Text(
                'Books Read',
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),
              ...books.map((book) => pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 8),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      book.title,
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text('by ${book.author}'),
                    if (book.finishDate != null)
                      pw.Text(
                        'Finished: ${book.finishDate!.day}/${book.finishDate!.month}/${book.finishDate!.year}',
                        style: const pw.TextStyle(fontSize: 10),
                      ),
                  ],
                ),
              )),
            ],
          );
        },
      ),
    );

    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/books_summary_$year.pdf');
    await file.writeAsBytes(await pdf.save());
    
    return file.path;
  }

  // Share PDF file
  Future<void> sharePDF(String filePath) async {
    await Share.shareXFiles([XFile(filePath)], text: 'Books Year Summary');
  }

  // Export simple book list as PDF
  Future<String> exportToPdf(List<BookModel> books) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return [
            pw.Text(
              'Kitap Listem',
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),
            pw.Text(
              'Toplam: ${books.length} kitap',
              style: const pw.TextStyle(fontSize: 12),
            ),
            pw.SizedBox(height: 20),
            pw.Divider(),
            pw.SizedBox(height: 10),
            ...books.asMap().entries.map((entry) {
              final index = entry.key;
              final book = entry.value;
              return pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 12),
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text('${index + 1}. ', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    pw.Expanded(
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            book.title,
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                          ),
                          pw.Text('Yazar: ${book.author}'),
                          pw.Text('Durum: ${_getStatusText(book.status)}'),
                          if (book.pageCount != null)
                            pw.Text('Sayfa: ${book.pageCount}'),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ];
        },
      ),
    );

    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/kitap_listesi_${DateTime.now().millisecondsSinceEpoch}.pdf');
    await file.writeAsBytes(await pdf.save());
    
    return file.path;
  }

  String _getStatusText(BookStatus status) {
    switch (status) {
      case BookStatus.toRead:
        return 'Okunacak';
      case BookStatus.reading:
        return 'Okunuyor';
      case BookStatus.finished:
        return 'Tamamlandı';
      case BookStatus.abandoned:
        return 'Bırakıldı';
    }
  }

  pw.Widget _buildStatRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 5),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label),
          pw.Text(
            value,
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
        ],
      ),
    );
  }

  String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }
}
