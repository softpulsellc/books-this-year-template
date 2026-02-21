class NoteModel {
  final int? id;
  final int bookId;
  final String text;
  final String? imagePath;
  final DateTime createdAt;

  NoteModel({
    this.id,
    required this.bookId,
    required this.text,
    this.imagePath,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  NoteModel copyWith({
    int? id,
    int? bookId,
    String? text,
    String? imagePath,
    DateTime? createdAt,
  }) {
    return NoteModel(
      id: id ?? this.id,
      bookId: bookId ?? this.bookId,
      text: text ?? this.text,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bookId': bookId,
      'text': text,
      'imagePath': imagePath,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      id: json['id'] as int?,
      bookId: json['bookId'] as int,
      text: json['text'] as String,
      imagePath: json['imagePath'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
