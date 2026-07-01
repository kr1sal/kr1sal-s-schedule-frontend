import 'package:dio/dio.dart';

import '../../domain/entities/task.dart';
import '../models/task_model.dart';

abstract class TaskRemoteDataSource {
  Future<List<TaskModel>> getTasks();
  Future<TaskModel> createTask({required String title, String? description});
  Future<TaskModel> updateTask({
    required String id,
    String? title,
    String? description,
    TaskStatus? status,
  });
  Future<void> deleteTask(String id);
}

class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  final Dio dio;

  TaskRemoteDataSourceImpl(this.dio);

  @override
  Future<List<TaskModel>> getTasks() async {
    final response = await dio.get('/api/tasks');
    return (response.data as List)
        .map((json) => TaskModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<TaskModel> createTask({required String title, String? description}) async {
    final response = await dio.post('/api/tasks', data: {
      'title': title,
      'description': description,
    });
    return TaskModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<TaskModel> updateTask({
    required String id,
    String? title,
    String? description,
    TaskStatus? status,
  }) async {
    final response = await dio.put('/api/tasks/$id', data: {
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (status != null) 'status': status.apiValue,
    });
    return TaskModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> deleteTask(String id) async {
    await dio.delete('/api/tasks/$id');
  }
}
