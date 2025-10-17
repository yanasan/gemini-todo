import 'package:flutter/foundation.dart';
import 'package:todo_app/features/todo/domain/models/todo.dart';
import 'package:todo_app/features/todo/domain/repositories/todo_repository.dart';
import 'package:uuid/uuid.dart';

class TodoNotifier extends ChangeNotifier {
  final TodoRepository _repository;

  TodoNotifier(this._repository);

  List<Todo> _todos = [];
  List<Todo> get todos => _todos;

  Future<void> loadTodos() async {
    _todos = await _repository.getTodos();
    notifyListeners();
  }

  Future<void> addTodo(
    String title,
    Priority priority,
    DateTime dueDate,
  ) async {
    final newTodo = Todo(
      id: Uuid().v4(),
      title: title,
      priority: priority,
      dueDate: dueDate,
    );
    _todos.add(newTodo);
    await _repository.saveTodos(_todos);
    notifyListeners();
  }

  Future<void> updateTodo(Todo todo) async {
    final index = _todos.indexWhere((t) => t.id == todo.id);
    if (index != -1) {
      _todos[index] = todo;
      await _repository.saveTodos(_todos);
      notifyListeners();
    }
  }

  Future<void> deleteTodo(String id) async {
    _todos.removeWhere((t) => t.id == id);
    await _repository.saveTodos(_todos);
    notifyListeners();
  }

  Future<void> toggleTodoStatus(String id) async {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      final todo = _todos[index];
      _todos[index] = todo.copyWith(isCompleted: !todo.isCompleted);
      await _repository.saveTodos(_todos);
      notifyListeners();
    }
  }
}
