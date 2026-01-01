// lib/models/todo_model.dart

class Todo {
  int? id;
  int userId; // relasi ke users.id
  String title;
  String? description;
  DateTime? date;
  DateTime? createdAt;
  bool isDone;

  Todo({
    this.id,
    required this.userId,
    required this.title,
    this.description,
    this.date,
    this.createdAt,
    this.isDone = false,
  });

  // Convert model -> Map (untuk SQLite)
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'user_id': userId,
      'title': title,
      'description': description,
      'date': date?.toIso8601String(),
      'created_at': createdAt?.toIso8601String(),
      'isDone': isDone ? 1 : 0,
    };
  }

  // Convert Map -> model (dari SQLite)
  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'] as int?,
      userId: map['user_id'] as int,
      title: map['title'] as String,
      description: map['description'] as String?,
      date: map['date'] != null ? DateTime.parse(map['date'] as String) : null,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
      isDone: (map['isDone'] == 1 || map['isDone'] == true),
    );
  }
}
