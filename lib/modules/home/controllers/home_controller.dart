import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:todoapp/data/models/todo.dart';
import 'package:todoapp/data/services/storage_service.dart';
import 'package:todoapp/data/services/notification_service.dart';

class HomeController extends GetxController {
  final StorageService _storageService = Get.find();
  final NotificationService _notificationService = Get.find();

  final RxString userName = 'User'.obs;
  final RxString _filter = 'All'.obs;

  late Box<Todo> _todoBox;

  @override
  void onInit() {
    super.onInit();
    userName.value = _storageService.userName ?? 'User';
    _todoBox = Hive.box<Todo>('todos');
  }

  // Using a getter for the box
  Box<Todo> get todoBox => _todoBox;

  List<Todo> get filteredTodos {
    final allTodos = _todoBox.values.toList();
    if (_filter.value == 'All') {
      return allTodos;
    } else if (_filter.value == 'Pending') {
      return allTodos.where((todo) => !todo.isDone).toList();
    } else {
      return allTodos.where((todo) => todo.isDone).toList();
    }
  }

  void setFilter(String filter) {
    _filter.value = filter;
  }

  void addTodo(String title, DateTime dueDate, String priority) {
    final newTodo = Todo(
      title: title,
      dueDate: dueDate,
      priority: priority,
    );
    _todoBox.add(newTodo);
    _notificationService.scheduleNotification(newTodo);
  }

  void toggleTodoStatus(Todo todo) {
    todo.isDone = !todo.isDone;
    todo.save(); // Save the updated todo object
  }

  void deleteTodo(Todo todo) {
    _notificationService.cancelNotification(todo.hashCode);
    todo.delete(); // Delete the todo from the box
  }
}
