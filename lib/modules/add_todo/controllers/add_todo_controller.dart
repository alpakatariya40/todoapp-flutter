import 'package:flutter/material.dart';
import 'package:my_app/data/models/todo.dart';
import 'package:my_app/data/services/notification_service.dart';

class AddTodoController extends ChangeNotifier {
  final NotificationService _notificationService = NotificationService();

  String name = '';
  String description = '';
  DateTime selectedDate = DateTime.now();

  void onNameChanged(String value) {
    name = value;
  }

  void onDescriptionChanged(String value) {
    description = value;
  }

  void onDateChanged(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  void scheduleNotification(Todo todo) {
    _notificationService.scheduleNotification(
      todo.hashCode,
      todo.name,
      todo.description,
      todo.dateTime,
    );
  }
}
