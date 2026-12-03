import 'package:flutter/material.dart';
import 'package:todo_app/models/to_do_model.dart';
import 'package:todo_app/services/db_service.dart';
import 'package:uuid/uuid.dart';

class ToDoController extends ChangeNotifier {
  final DBService _dbService = DBService();

  List<ToDoModel> _tasks = [];
  List<ToDoModel> get tasks => List.unmodifiable(_tasks);

  Future<void> getTasks() async {
    _tasks = await _dbService.getAllToDos();
    notifyListeners();
  }

  Future<void> newTask(String title, String descr) async {
    final task = ToDoModel(id: Uuid().v4(), title: title, description: descr);
    await _dbService.insertToDo(task);
    await getTasks();
  }

  Future<void> updateToDo(
    int index,
    String? title,
    String? descr,
    bool? done,
  ) async {
    final task = ToDoModel(
      id: _tasks[index].id,
      title: title ?? _tasks[index].title,
      description: descr ?? _tasks[index].description,
      toBeDone: done ?? _tasks[index].toBeDone,
    );
    await _dbService.updateToDo(task);
    await getTasks();
  }

  Future<void> deleteToDo(String id) async {
    await _dbService.deleteToDo(id);
    await getTasks();
  }
}
