import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/features/todo/domain/models/todo.dart';
import 'package:todo_app/features/todo/domain/notifiers/todo_notifier.dart';

class TodoListItem extends StatelessWidget {
  final Todo todo;

  const TodoListItem({super.key, required this.todo});

  Color _getPriorityColor(Priority priority) {
    switch (priority) {
      case Priority.high:
        return Colors.red;
      case Priority.medium:
        return Colors.green;
      case Priority.low:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final notifier = Provider.of<TodoNotifier>(context, listen: false);
    return Opacity(
      opacity: todo.isCompleted ? 0.5 : 1.0,
      child: Card(
        child: ListTile(
          leading: Checkbox(
            value: todo.isCompleted,
            onChanged: (_) => notifier.toggleTodoStatus(todo.id),
          ),
          title: Text(
            todo.title,
            style: TextStyle(
              decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
            ),
          ),
          subtitle: Text(DateFormat.yMMMd().format(todo.dueDate)),
          trailing: Icon(Icons.circle, color: _getPriorityColor(todo.priority)),
        ),
      ),
    );
  }
}
