import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import '../data/models/book_model.dart';

class DemoDataService {
  
  /// Download cover image and return local path
  static Future<String?> _downloadCover(String url, String filename) async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final appDir = await getApplicationDocumentsDirectory();
        final file = File('${appDir.path}/$filename.jpg');
        await file.writeAsBytes(response.bodyBytes);
        return file.path;
      }
    } catch (e) {
      // Ignore errors
    }
    return null;
  }
  
  static Future<List<BookModel>> getDemoBooks() async {
    final now = DateTime.now();
    final thisYear = now.year;
    
    // Download cover images
    final covers = await Future.wait([
      _downloadCover('https://covers.openlibrary.org/b/isbn/9780451524935-M.jpg', 'demo_1984'),
      _downloadCover('https://covers.openlibrary.org/b/isbn/9780743273565-M.jpg', 'demo_gatsby'),
      _downloadCover('https://covers.openlibrary.org/b/isbn/9780735211292-M.jpg', 'demo_atomic'),
      _downloadCover('https://covers.openlibrary.org/b/isbn/9780062316097-M.jpg', 'demo_sapiens'),
      _downloadCover('https://covers.openlibrary.org/b/isbn/9780062315007-M.jpg', 'demo_alchemist'),
      _downloadCover('https://covers.openlibrary.org/b/isbn/9780374533557-M.jpg', 'demo_thinking'),
      _downloadCover('https://covers.openlibrary.org/b/isbn/9780441172719-M.jpg', 'demo_dune'),
      _downloadCover('https://covers.openlibrary.org/b/isbn/9780857197689-M.jpg', 'demo_psychology_money'),
      _downloadCover('https://covers.openlibrary.org/b/isbn/9780593135204-M.jpg', 'demo_hail_mary'),
      _downloadCover('https://covers.openlibrary.org/b/isbn/9780525559474-M.jpg', 'demo_midnight'),
      _downloadCover('https://covers.openlibrary.org/b/isbn/9780399590504-M.jpg', 'demo_educated'),
      _downloadCover('https://covers.openlibrary.org/b/isbn/9781250301697-M.jpg', 'demo_silent'),
    ]);
    
    return [
      // Finished books (5) - for stats
      BookModel(
        title: '1984',
        author: 'George Orwell',
        status: BookStatus.finished,
        startDate: DateTime(thisYear, 1, 5),
        finishDate: DateTime(thisYear, 1, 18),
        pageCount: 328,
        currentPage: 328,
        genre: 'fiction',
        isFavorite: true,
        description: 'A dystopian novel set in a totalitarian society ruled by Big Brother.',
        tags: ['dystopia', 'classic', 'political'],
        imagePath: covers[0],
      ),
      BookModel(
        title: 'The Great Gatsby',
        author: 'F. Scott Fitzgerald',
        status: BookStatus.finished,
        startDate: DateTime(thisYear, 2, 1),
        finishDate: DateTime(thisYear, 2, 10),
        pageCount: 180,
        currentPage: 180,
        genre: 'fiction',
        isFavorite: true,
        description: 'A story of wealth, love, and the American Dream in the Jazz Age.',
        tags: ['classic', 'american'],
        imagePath: covers[1],
      ),
      BookModel(
        title: 'Atomic Habits',
        author: 'James Clear',
        status: BookStatus.finished,
        startDate: DateTime(thisYear, 3, 15),
        finishDate: DateTime(thisYear, 4, 2),
        pageCount: 320,
        currentPage: 320,
        genre: 'selfHelp',
        isFavorite: false,
        description: 'An easy and proven way to build good habits and break bad ones.',
        tags: ['productivity', 'self-improvement'],
        imagePath: covers[2],
      ),
      BookModel(
        title: 'Sapiens',
        author: 'Yuval Noah Harari',
        status: BookStatus.finished,
        startDate: DateTime(thisYear, 5, 10),
        finishDate: DateTime(thisYear, 6, 5),
        pageCount: 443,
        currentPage: 443,
        genre: 'history',
        isFavorite: true,
        description: 'A brief history of humankind from the Stone Age to the present.',
        tags: ['history', 'science', 'anthropology'],
        imagePath: covers[3],
      ),
      BookModel(
        title: 'The Alchemist',
        author: 'Paulo Coelho',
        status: BookStatus.finished,
        startDate: DateTime(thisYear, 7, 1),
        finishDate: DateTime(thisYear, 7, 8),
        pageCount: 208,
        currentPage: 208,
        genre: 'fiction',
        isFavorite: true,
        description: 'A magical story about following your dreams.',
        tags: ['inspirational', 'adventure'],
        imagePath: covers[4],
      ),
      
      // Currently reading (3)
      BookModel(
        title: 'Thinking, Fast and Slow',
        author: 'Daniel Kahneman',
        status: BookStatus.reading,
        startDate: DateTime(thisYear, 11, 20),
        pageCount: 499,
        currentPage: 245,
        genre: 'psychology',
        isFavorite: false,
        description: 'How we think and make decisions.',
        tags: ['psychology', 'economics'],
        imagePath: covers[5],
      ),
      BookModel(
        title: 'Dune',
        author: 'Frank Herbert',
        status: BookStatus.reading,
        startDate: DateTime(thisYear, 12, 1),
        pageCount: 688,
        currentPage: 320,
        genre: 'scienceFiction',
        isFavorite: true,
        description: 'A science fiction masterpiece about politics, religion, and ecology.',
        tags: ['sci-fi', 'epic', 'classic'],
        imagePath: covers[6],
      ),
      BookModel(
        title: 'The Psychology of Money',
        author: 'Morgan Housel',
        status: BookStatus.reading,
        startDate: DateTime(thisYear, 12, 15),
        pageCount: 256,
        currentPage: 89,
        genre: 'business',
        isFavorite: false,
        description: 'Timeless lessons on wealth, greed, and happiness.',
        tags: ['finance', 'psychology'],
        imagePath: covers[7],
      ),
      
      // To read (4)
      BookModel(
        title: 'Project Hail Mary',
        author: 'Andy Weir',
        status: BookStatus.toRead,
        pageCount: 496,
        genre: 'scienceFiction',
        isFavorite: false,
        description: 'A lone astronaut must save Earth from disaster.',
        tags: ['sci-fi', 'space'],
        imagePath: covers[8],
      ),
      BookModel(
        title: 'The Midnight Library',
        author: 'Matt Haig',
        status: BookStatus.toRead,
        pageCount: 304,
        genre: 'fiction',
        isFavorite: false,
        description: 'Between life and death there is a library.',
        tags: ['fantasy', 'philosophical'],
        imagePath: covers[9],
      ),
      BookModel(
        title: 'Educated',
        author: 'Tara Westover',
        status: BookStatus.toRead,
        pageCount: 334,
        genre: 'biography',
        isFavorite: false,
        description: 'A memoir about growing up in a survivalist family.',
        tags: ['memoir', 'education'],
        imagePath: covers[10],
      ),
      BookModel(
        title: 'The Silent Patient',
        author: 'Alex Michaelides',
        status: BookStatus.toRead,
        pageCount: 336,
        genre: 'thriller',
        isFavorite: false,
        description: 'A psychological thriller about a woman who stops speaking.',
        tags: ['thriller', 'mystery'],
        imagePath: covers[11],
      ),
    ];
  }
}
