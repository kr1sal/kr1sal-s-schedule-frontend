import 'dart:convert';

import 'package:hive/hive.dart';

import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  List<TaskModel> getCachedTasks();
  Future<void> cacheTasks(List<TaskModel> tasks);
  Future<void> upsertTask(TaskModel task);
  Future<void> deleteTask(String id);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  static const boxName = 'tasks_box';

  final Box<String> box;

  TaskLocalDataSourceImpl(this.box);

  @override
  List<TaskModel> getCachedTasks() {
    return box.values
        .map((raw) => TaskModel.fromJson(jsonDecode(raw) as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> cacheTasks(List<TaskModel> tasks) async {
    await box.clear();
    for (final task in tasks) {
      await box.put(task.id, jsonEncode(task.toJson()));
    }
  }

  @override
  Future<void> upsertTask(TaskModel task) async {
    await box.put(task.id, jsonEncode(task.toJson()));
  }

  @override
  Future<void> deleteTask(String id) async {
    await box.delete(id);
  }
}
