import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/todo_api.dart';

class TaskStore {
  TaskStore._();

  static final TaskStore instance = TaskStore._();

  final ValueNotifier<List<Task>> tasks = ValueNotifier<List<Task>>([]);

  Future<void> refresh() async {
    final result = await TodoApi.instance.fetchMyTasks();
    tasks.value = result;
  }

  Future<void> addTask({
    required String title,
    required String description,
    String? imagePath,
  }) async {
    await TodoApi.instance.createTask(
      title: title,
      description: description,
      imagePath: imagePath,
    );
    await refresh();
  }

  Future<void> deleteTask(int id) async {
    await TodoApi.instance.deleteTask(id);
    await refresh();
  }

  Future<void> updateTask({
    required int id,
    required String title,
    required String description,
    String? imagePath,
  }) async {
    await TodoApi.instance.updateTask(
      id: id,
      title: title,
      description: description,
      imagePath: imagePath,
    );
    await refresh();
  }

  void clear() {
    tasks.value = [];
  }
}
