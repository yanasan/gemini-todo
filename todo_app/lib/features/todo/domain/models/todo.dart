import 'dart:convert';

enum Priority { high, medium, low }

class Todo {
  final String id;
  final String title;
  final bool isCompleted;
  final Priority priority;
  final DateTime dueDate;

  Todo({
    required this.id,
    required this.title,
    this.isCompleted = false,
    required this.priority,
    required this.dueDate,
  });

  Todo copyWith({
    String? id,
    String? title,
    bool? isCompleted,
    Priority? priority,
    DateTime? dueDate,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      priority: priority ?? this.priority,
      dueDate: dueDate ?? this.dueDate,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted,
      'priority': priority.index,
      'dueDate': dueDate.toIso8601String(),
    };
  }

  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'],
      title: map['title'],
      isCompleted: map['isCompleted'],
      priority: Priority.values[map['priority']],
      dueDate: DateTime.parse(map['dueDate']),
    );
  }

  String toJson() => json.encode(toMap());

  factory Todo.fromJson(String source) => Todo.fromMap(json.decode(source));
}
