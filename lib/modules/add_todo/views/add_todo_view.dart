import 'package:flutter/material.dart';
import 'package:my_app/data/models/todo.dart';
import 'package:my_app/modules/add_todo/controllers/add_todo_controller.dart';
import 'package:provider/provider.dart';

class AddTodoView extends StatelessWidget {
  const AddTodoView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AddTodoController(),
      child: Consumer<AddTodoController>(
        builder: (context, controller, child) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Add Todo'),
            ),
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    onChanged: controller.onNameChanged,
                    decoration: const InputDecoration(
                      labelText: 'Name',
                    ),
                  ),
                  TextField(
                    onChanged: controller.onDescriptionChanged,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text(
                        '${controller.selectedDate.toLocal()} '.split(' ')[0],
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        onPressed: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: controller.selectedDate,
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2100),
                          );
                          if (date != null) {
                            controller.onDateChanged(date);
                          }
                        },
                        child: const Text('Select Date'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      final newTodo = Todo(
                        name: controller.name,
                        description: controller.description,
                        dateTime: controller.selectedDate,
                      );
                      controller.scheduleNotification(newTodo);
                      Navigator.pop(context, newTodo);
                    },
                    child: const Text('Add Todo'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
