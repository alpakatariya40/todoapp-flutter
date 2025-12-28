import 'package:hive/hive.dart';
import 'package:my_app/data/models/todo.dart';

class TodoService {
  late Box<Todo> _todoBox;

  Future<void> init() async {
    _todoBox = await Hive.openBox<Todo>('todos');
  }

  List<Todo> getTodos() {
    return _todoBox.values.toList();
  }

  void addTodo(Todo todo) {
    _todoBox.add(todo);
  }

  void updateTodo(int index, Todo todo) {
    _todoBox.putAt(index, todo);
  }

  void deleteTodo(int index) {
    _todoBox.deleteAt(index);
  }
}
