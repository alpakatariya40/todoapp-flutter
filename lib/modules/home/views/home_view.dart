import 'package:flutter/material.dart';
import 'package:my_app/data/models/todo.dart';
import 'package:my_app/data/services/todo_service.dart';
import 'package:my_app/modules/home/controllers/home_controller.dart';
import 'package:provider/provider.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeController(Provider.of<TodoService>(context, listen: false)),
      child: Consumer<HomeController>(
        builder: (context, controller, child) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Todo App'),
            ),
            body: ListView.builder(
              itemCount: controller.todos.length,
              itemBuilder: (context, index) {
                final todo = controller.todos[index];
                return ListTile(
                  title: Text(todo.name),
                  subtitle: Text(todo.description),
                  trailing: Checkbox(
                    value: todo.isCompleted,
                    onChanged: (value) {
                      final updatedTodo = todo;
                      updatedTodo.isCompleted = value!;
                      controller.updateTodo(index, updatedTodo);
                    },
                  ),
                  onLongPress: () => controller.deleteTodo(index),
                );
              },
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () async {
                final newTodo = await Navigator.pushNamed(context, '/add_todo');
                if (newTodo != null) {
                  controller.addTodo(newTodo as Todo);
                }
              },
              child: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}
