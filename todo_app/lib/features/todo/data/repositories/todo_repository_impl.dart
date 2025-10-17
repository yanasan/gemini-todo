import 'package:todo_app/features/todo/data/data_sources/todo_local_data_source.dart';
import 'package:todo_app/features/todo/domain/models/todo.dart';
import 'package:todo_app/features/todo/domain/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDataSource localDataSource;

  TodoRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Todo>> getTodos() {
    return localDataSource.getTodos();
  }

  @override
  Future<void> saveTodos(List<Todo> todos) {
    return localDataSource.saveTodos(todos);
  }
}
