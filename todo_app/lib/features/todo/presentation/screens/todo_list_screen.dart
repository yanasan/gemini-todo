import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/features/todo/domain/notifiers/todo_notifier.dart';
import 'package:todo_app/features/todo/presentation/widgets/add_edit_todo_dialog.dart';
import 'package:todo_app/features/todo/presentation/widgets/todo_list_item.dart';

class TodoListScreen extends StatelessWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TODO App')),
      body: Consumer<TodoNotifier>(
        builder: (context, notifier, child) {
          if (notifier.todos.isEmpty) {
            return const Center(child: Text('No todos yet!'));
          }
          return ListView.builder(
            itemCount: notifier.todos.length,
            itemBuilder: (context, index) {
              final todo = notifier.todos[index];
              return GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => AddEditTodoDialog(todo: todo),
                  );
                },
                child: TodoListItem(todo: todo),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => const AddEditTodoDialog(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
