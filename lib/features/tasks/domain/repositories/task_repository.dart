import '../entities/task.dart';

abstract class TaskRepository {
  Future<List<Task>> getTasks();
  Future<Task> createTask({required String title, String? description});
  Future<Task> updateTaskStatus({required String id, required TaskStatus status});
  Future<void> deleteTask(String id);
}
