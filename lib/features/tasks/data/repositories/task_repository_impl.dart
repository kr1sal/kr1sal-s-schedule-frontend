import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_data_source.dart';
import '../datasources/task_remote_data_source.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;
  final TaskLocalDataSource localDataSource;

  TaskRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<Task>> getTasks() async {
    try {
      final tasks = await remoteDataSource.getTasks();
      await localDataSource.cacheTasks(tasks);
      return tasks;
    } catch (_) {
      return localDataSource.getCachedTasks();
    }
  }

  @override
  Future<Task> createTask({required String title, String? description}) async {
    final task = await remoteDataSource.createTask(title: title, description: description);
    await localDataSource.upsertTask(task);
    return task;
  }

  @override
  Future<Task> updateTaskStatus({required String id, required TaskStatus status}) async {
    final task = await remoteDataSource.updateTask(id: id, status: status);
    await localDataSource.upsertTask(TaskModel.fromEntity(task));
    return task;
  }

  @override
  Future<void> deleteTask(String id) async {
    await remoteDataSource.deleteTask(id);
    await localDataSource.deleteTask(id);
  }
}
