import 'package:flutter/material.dart';
import 'package:my_app/data/models/todo.dart';
import 'package:my_app/data/services/todo_service.dart';

class HomeController extends ChangeNotifier {
  final TodoService _todoService;

  HomeController(this._todoService);

  List<Todo> _todos = [];
  List<Todo> get todos => _todos;

  void loadTodos() {
    _todos = _todoService.getTodos();
    notifyListeners();
  }

  void addTodo(Todo todo) {
    _todoService.addTodo(todo);
    loadTodos();
  }

  void updateTodo(int index, Todo todo) {
    _todoService.updateTodo(index, todo);
    loadTodos();
  }

  void deleteTodo(int index) {
    _todoService.deleteTodo(index);
    loadTodos();
  }
}
