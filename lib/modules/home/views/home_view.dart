import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:todoapp/data/models/todo.dart';
import 'package:todoapp/modules/home/controllers/home_controller.dart';
import 'package:todoapp/modules/home/widgets/add_todo_dialog.dart';
import 'package:todoapp/modules/home/widgets/theme_selection_dialog.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(
              'Hi, ${controller.userName.value}!',
              style: const TextStyle(fontWeight: FontWeight.bold),
            )),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () {
              Get.dialog(const ThemeSelectionDialog());
            },
          ),
          PopupMenuButton<String>(
            onSelected: controller.setFilter,
            itemBuilder: (BuildContext context) {
              return {'All', 'Pending', 'Completed'}.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(choice),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: ValueListenableBuilder<Box<Todo>>(
        valueListenable: controller.todoBox.listenable(),
        builder: (context, box, _) {
          return Obx(() {
            final todos = controller.filteredTodos;
            final pendingTodos = todos.where((todo) => !todo.isDone).toList();
            final completedTodos = todos.where((todo) => todo.isDone).toList();

            if (todos.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 100,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'All tasks completed!',
                      style: TextStyle(fontSize: 22),
                    ),
                  ],
                ),
              );
            }
            return ListView(
              children: [
                if (pendingTodos.isNotEmpty)
                  ...pendingTodos.map((todo) => TodoListItem(
                        todo: todo,
                        onToggle: () => controller.toggleTodoStatus(todo),
                        onDelete: () => _showDeleteConfirmation(context, todo),
                      )),
                if (completedTodos.isNotEmpty)
                  ExpansionTile(
                    title: const Text('Completed'),
                    initiallyExpanded: false,
                    children: completedTodos
                        .map((todo) => TodoListItem(
                              todo: todo,
                              onToggle: () => controller.toggleTodoStatus(todo),
                              onDelete: () =>
                                  _showDeleteConfirmation(context, todo),
                            ))
                        .toList(),
                  ),
              ],
            );
          });
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.dialog(AddTodoDialog());
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, Todo todo) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Task'),
        content: const Text('Are you sure you want to delete this task?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              controller.deleteTodo(todo);
              Get.back();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class TodoListItem extends StatelessWidget {
  final Todo todo;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TodoListItem({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Checkbox(
        value: todo.isDone,
        onChanged: (bool? value) => onToggle(),
      ),
      title: Text(
        todo.title,
        style: TextStyle(
          decoration:
              todo.isDone ? TextDecoration.lineThrough : TextDecoration.none,
        ),
      ),
      subtitle: Text(
        DateFormat.yMMMd().add_jm().format(todo.dueDate),
        style: TextStyle(
          color: theme.textTheme.bodySmall?.color?.withOpacity(0.6),
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _getPriorityColor(todo.priority),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              todo.priority,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'High':
        return Colors.red;
      case 'Medium':
        return Colors.orange;
      case 'Low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
