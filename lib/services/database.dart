import 'package:flutter/widgets.dart';
import 'package:flutter_application_2/models/todo.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

class DatabaseService extends ChangeNotifier {
  // ISAR Başlat
  static late Isar isar;
  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open([TodoSchema], directory: dir.path);
  }

  // Görevler için liste oluştur
  List<Todo> currentTodos = [];

  // Görev ekle
  Future<void> addTodo(String todoText) async {
    final Todo todo = Todo()..text = todoText;
    await isar.writeTxn(() => isar.todos.put(todo));
    fetchTodos();
  }

  // Görev Getir
  Future<void> fetchTodos() async {
    currentTodos = await isar.todos.where().findAll();
    notifyListeners();
  }

  // Görev Güncelle
  Future<void> updateTodo({
    required int id,
    required String text,
    bool isDone = false,
  }) async {
    final existingTodo = await isar.todos.get(id);
    if (existingTodo != null) {
      existingTodo
        ..text = text
        ..isDone = isDone;
      await isar.writeTxn(() => isar.todos.put(existingTodo));
    }

    fetchTodos();
  }

  // Görev Sil
  Future<void> deleteTodo(int id) async {
    await isar.writeTxn(() => isar.todos.delete(id));
    fetchTodos();
  }
}
