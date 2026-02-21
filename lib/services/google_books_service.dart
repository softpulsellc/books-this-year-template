import 'dart:convert';
import 'package:http/http.dart' as http;

class GoogleBook {
  final String id;
  final String title;
  final String? author;
  final String? publishedDate;
  final String? description;
  final String? thumbnailUrl;
  final int? pageCount;
  final String? isbn;
  final String? publisher;
  final List<String> categories;

  GoogleBook({
    required this.id,
    required this.title,
    this.author,
    this.publishedDate,
    this.description,
    this.thumbnailUrl,
    this.pageCount,
    this.isbn,
    this.publisher,
    this.categories = const [],
  });

  factory GoogleBook.fromJson(Map<String, dynamic> json) {
    final volumeInfo = json['volumeInfo'] ?? {};
    
    // Get authors
    String? author;
    if (volumeInfo['authors'] != null && volumeInfo['authors'].isNotEmpty) {
      author = (volumeInfo['authors'] as List).join(', ');
    }
    
    // Get thumbnail
    String? thumbnailUrl;
    if (volumeInfo['imageLinks'] != null) {
      thumbnailUrl = volumeInfo['imageLinks']['thumbnail'] ??
                     volumeInfo['imageLinks']['smallThumbnail'];
    }
    
    // Get ISBN
    String? isbn;
    if (volumeInfo['industryIdentifiers'] != null && 
        volumeInfo['industryIdentifiers'].isNotEmpty) {
      for (var identifier in volumeInfo['industryIdentifiers']) {
        if (identifier['type'] == 'ISBN_13' || identifier['type'] == 'ISBN_10') {
          isbn = identifier['identifier'];
          break;
        }
      }
    }
    
    // Get categories
    List<String> categories = [];
    if (volumeInfo['categories'] != null) {
      categories = List<String>.from(volumeInfo['categories']);
    }

    return GoogleBook(
      id: json['id'] ?? '',
      title: volumeInfo['title'] ?? '',
      author: author,
      publishedDate: volumeInfo['publishedDate'],
      description: volumeInfo['description'],
      thumbnailUrl: thumbnailUrl,
      pageCount: volumeInfo['pageCount'],
      isbn: isbn,
      publisher: volumeInfo['publisher'],
      categories: categories,
    );
  }
}

class GoogleBooksService {
  static const String _baseUrl = 'https://www.googleapis.com/books/v1/volumes';
  static const String _openLibraryUrl = 'https://openlibrary.org/search.json';
  
  /// Search books using Open Library API (better international results)
  static Future<List<GoogleBook>> searchBooksOpenLibrary(String query, {int maxResults = 20}) async {
    if (query.trim().isEmpty) {
      return [];
    }

    try {
      final url = '$_openLibraryUrl?q=${Uri.encodeComponent(query)}&limit=$maxResults&language=eng';
      final uri = Uri.parse(url);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decodedBody = utf8.decode(response.bodyBytes);
        final data = json.decode(decodedBody);
        
        if (data['docs'] != null) {
          return (data['docs'] as List).map((doc) {
            // Get cover image
            String? thumbnailUrl;
            if (doc['cover_i'] != null) {
              thumbnailUrl = 'https://covers.openlibrary.org/b/id/${doc['cover_i']}-M.jpg';
            }
            
            // Get ISBN
            String? isbn;
            if (doc['isbn'] != null && (doc['isbn'] as List).isNotEmpty) {
              isbn = doc['isbn'][0];
            }
            
            // Get author
            String? author;
            if (doc['author_name'] != null && (doc['author_name'] as List).isNotEmpty) {
              author = (doc['author_name'] as List).join(', ');
            }
            
            return GoogleBook(
              id: doc['key'] ?? '',
              title: doc['title'] ?? '',
              author: author,
              publishedDate: doc['first_publish_year']?.toString(),
              description: null,
              thumbnailUrl: thumbnailUrl,
              pageCount: doc['number_of_pages_median'],
              isbn: isbn,
              publisher: doc['publisher']?.isNotEmpty == true ? doc['publisher'][0] : null,
              categories: doc['subject'] != null 
                  ? List<String>.from((doc['subject'] as List).take(3))
                  : [],
            );
          }).toList();
        }
      }
      
      return [];
    } catch (e) {
      return [];
    }
  }
  
  /// Search books by query
  /// Returns a list of books matching the search query
  /// langRestrict: Restrict results to a specific language (e.g., 'en', 'tr', 'es')
  static Future<List<GoogleBook>> searchBooks(String query, {int maxResults = 20, String? langRestrict}) async {
    if (query.trim().isEmpty) {
      return [];
    }

    try {
      // Build URL with language restriction
      var url = '$_baseUrl?q=${Uri.encodeComponent(query)}&maxResults=$maxResults&orderBy=relevance';
      
      // Add language restriction if specified
      if (langRestrict != null && langRestrict.isNotEmpty) {
        url += '&langRestrict=$langRestrict';
      }
      
      final uri = Uri.parse(url);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        // Decode with UTF-8 to handle special characters
        final decodedBody = utf8.decode(response.bodyBytes);
        final data = json.decode(decodedBody);
        
        if (data['items'] != null) {
          return (data['items'] as List)
              .map((item) => GoogleBook.fromJson(item))
              .toList();
        }
      }
      
      return [];
    } catch (e) {
      // Return empty list on error
      return [];
    }
  }
  
  /// Search books by ISBN
  /// Returns a single book if found, null otherwise
  static Future<GoogleBook?> searchByISBN(String isbn) async {
    if (isbn.trim().isEmpty) {
      return null;
    }

    try {
      final uri = Uri.parse('$_baseUrl?q=isbn:${Uri.encodeComponent(isbn)}&maxResults=1');
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data['items'] != null && data['items'].isNotEmpty) {
          return GoogleBook.fromJson(data['items'][0]);
        }
      }
      
      return null;
    } catch (e) {
      return null;
    }
  }
}
