import 'package:isar/isar.dart';

part 'todo.g.dart';

@collection
class Todo {
  Id id = Isar.autoIncrement;
  late String text;
  DateTime dateTime = DateTime.now();
  bool isDone = false;
}
