import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/features/todo/domain/models/todo.dart';

abstract class TodoLocalDataSource {
  Future<List<Todo>> getTodos();
  Future<void> saveTodos(List<Todo> todos);
}

class TodoLocalDataSourceImpl implements TodoLocalDataSource {
  final SharedPreferences sharedPreferences;

  TodoLocalDataSourceImpl({required this.sharedPreferences});

  static const String _todosKey = 'todos';

  @override
  Future<List<Todo>> getTodos() async {
    final jsonString = sharedPreferences.getString(_todosKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((json) => Todo.fromMap(json)).toList();
    }
    return [];
  }

  @override
  Future<void> saveTodos(List<Todo> todos) async {
    final List<Map<String, dynamic>> jsonList = todos
        .map((todo) => todo.toMap())
        .toList();
    await sharedPreferences.setString(_todosKey, json.encode(jsonList));
  }
}
