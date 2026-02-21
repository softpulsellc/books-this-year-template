import 'dart:convert';

enum BookStatus {
  toRead('to_read'),
  reading('reading'),
  finished('finished'),
  abandoned('abandoned');

  final String value;
  const BookStatus(this.value);

  static BookStatus fromString(String value) {
    return BookStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => BookStatus.toRead,
    );
  }
}

class PurchaseInfo {
  final DateTime? purchaseDate;
  final String? platform;
  final double? price;
  final String? currency;

  PurchaseInfo({
    this.purchaseDate,
    this.platform,
    this.price,
    this.currency,
  });

  Map<String, dynamic> toJson() {
    return {
      'purchaseDate': purchaseDate?.toIso8601String(),
      'platform': platform,
      'price': price,
      'currency': currency,
    };
  }

  factory PurchaseInfo.fromJson(Map<String, dynamic> json) {
    return PurchaseInfo(
      purchaseDate: json['purchaseDate'] != null
          ? DateTime.parse(json['purchaseDate'] as String)
          : null,
      platform: json['platform'] as String?,
      price: json['price'] as double?,
      currency: json['currency'] as String?,
    );
  }
}

class LendingInfo {
  final DateTime? borrowedDate;
  final DateTime? dueDate;
  final String? lender;
  final String? notes;

  LendingInfo({
    this.borrowedDate,
    this.dueDate,
    this.lender,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'borrowedDate': borrowedDate?.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'lender': lender,
      'notes': notes,
    };
  }

  factory LendingInfo.fromJson(Map<String, dynamic> json) {
    return LendingInfo(
      borrowedDate: json['borrowedDate'] != null
          ? DateTime.parse(json['borrowedDate'] as String)
          : null,
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'] as String)
          : null,
      lender: json['lender'] as String?,
      notes: json['notes'] as String?,
    );
  }
}

class BookModel {
  final int? id;
  final String title;
  final String author;
  final BookStatus status;
  final DateTime? startDate;
  final DateTime? finishDate;
  final List<String> tags;
  final String? genre;
  final String? imagePath;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? isbn;
  final int? pageCount;
  final String? description;
  final String? publishedDate;
  final String? publisher;
  final PurchaseInfo? purchaseInfo;
  final LendingInfo? lendingInfo;
  final bool isFavorite;
  final int? currentPage;

  BookModel({
    this.id,
    required this.title,
    required this.author,
    required this.status,
    this.startDate,
    this.finishDate,
    this.tags = const [],
    this.genre,
    this.imagePath,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isbn,
    this.pageCount,
    this.description,
    this.publishedDate,
    this.publisher,
    this.purchaseInfo,
    this.lendingInfo,
    this.isFavorite = false,
    this.currentPage,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  BookModel copyWith({
    int? id,
    String? title,
    String? author,
    BookStatus? status,
    DateTime? startDate,
    DateTime? finishDate,
    List<String>? tags,
    String? genre,
    String? imagePath,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? isbn,
    int? pageCount,
    String? description,
    String? publishedDate,
    String? publisher,
    PurchaseInfo? purchaseInfo,
    LendingInfo? lendingInfo,
    bool? isFavorite,
    int? currentPage,
  }) {
    return BookModel(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      status: status ?? this.status,
      startDate: startDate ?? this.startDate,
      finishDate: finishDate ?? this.finishDate,
      tags: tags ?? this.tags,
      genre: genre ?? this.genre,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isbn: isbn ?? this.isbn,
      pageCount: pageCount ?? this.pageCount,
      description: description ?? this.description,
      publishedDate: publishedDate ?? this.publishedDate,
      publisher: publisher ?? this.publisher,
      purchaseInfo: purchaseInfo ?? this.purchaseInfo,
      lendingInfo: lendingInfo ?? this.lendingInfo,
      isFavorite: isFavorite ?? this.isFavorite,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'status': status.value,
      'startDate': startDate?.toIso8601String(),
      'finishDate': finishDate?.toIso8601String(),
      'tags': tags,
      'genre': genre,
      'imagePath': imagePath,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isbn': isbn,
      'pageCount': pageCount,
      'description': description,
      'publishedDate': publishedDate,
      'publisher': publisher,
      'purchaseInfo': purchaseInfo?.toJson(),
      'lendingInfo': lendingInfo?.toJson(),
      'isFavorite': isFavorite,
      'currentPage': currentPage,
    };
  }

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'] as int?,
      title: json['title'] as String,
      author: json['author'] as String,
      status: BookStatus.fromString(json['status'] as String),
      startDate: json['startDate'] != null
          ? DateTime.parse(json['startDate'] as String)
          : null,
      finishDate: json['finishDate'] != null
          ? DateTime.parse(json['finishDate'] as String)
          : null,
      tags: (json['tags'] as List<dynamic>?)?.cast<String>() ?? [],
      genre: json['genre'] as String?,
      imagePath: json['imagePath'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isbn: json['isbn'] as String?,
      pageCount: json['pageCount'] as int?,
      description: json['description'] as String?,
      publishedDate: json['publishedDate'] as String?,
      publisher: json['publisher'] as String?,
      purchaseInfo: json['purchaseInfo'] != null
          ? PurchaseInfo.fromJson(json['purchaseInfo'] as Map<String, dynamic>)
          : null,
      lendingInfo: json['lendingInfo'] != null
          ? LendingInfo.fromJson(json['lendingInfo'] as Map<String, dynamic>)
          : null,
      isFavorite: json['isFavorite'] as bool? ?? false,
      currentPage: json['currentPage'] as int?,
    );
  }

  String get tagsJson => jsonEncode(tags);

  static List<String> tagsFromJson(String json) {
    try {
      return (jsonDecode(json) as List<dynamic>).cast<String>();
    } catch (_) {
      return [];
    }
  }
}
