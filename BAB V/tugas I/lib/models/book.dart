// lib/models/book.dart
class Book {
  final int? id;
  final String title;
  final String author;
  final String description;

  Book({
    this.id,
    required this.title,
    required this.author,
    required this.description,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] is int ? json['id'] : int.tryParse('${json['id']}'),
      title: json['title'] ?? '',
      author: json['author'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'title': title,
      'author': author,
      'description': description,
    };
    if (id != null) map['id'] = id;
    return map;
  }
}
