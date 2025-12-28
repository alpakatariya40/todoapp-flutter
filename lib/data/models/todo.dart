import 'package:hive/hive.dart';

part 'todo.g.dart';

@HiveType(typeId: 1)
class Todo {
  @HiveField(0)
  String name;

  @HiveField(1)
  String description;

  @HiveField(2)
  DateTime dateTime;

  @HiveField(3)
  bool isCompleted;

  Todo({
    required this.name,
    required this.description,
    required this.dateTime,
    this.isCompleted = false,
  });
}
