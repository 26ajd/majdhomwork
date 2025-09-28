class Idea {
  String id;
  String title;
  String content;
  DateTime createdAt;
  String category;

  Idea({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.category,
  });

  // نسخة محدثة من الفكرة
  Idea copyWith({
    String? id,
    String? title,
    String? content,
    DateTime? createdAt,
    String? category,
  }) {
    return Idea(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      category: category ?? this.category,
    );
  }
}
