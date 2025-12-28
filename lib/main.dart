import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_app/data/models/todo.dart';
import 'package:my_app/data/services/notification_service.dart';
import 'package:my_app/data/services/todo_service.dart';
import 'package:my_app/modules/add_todo/views/add_todo_view.dart';
import 'package:my_app/modules/home/views/home_view.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TodoAdapter());

  final todoService = TodoService();
  await todoService.init();

  final notificationService = NotificationService();
  await notificationService.init();

  runApp(MyApp(todoService: todoService));
}

class MyApp extends StatelessWidget {
  final TodoService todoService;

  const MyApp({super.key, required this.todoService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeView(),
        '/add_todo': (context) => const AddTodoView(),
      },
    );
  }
}
