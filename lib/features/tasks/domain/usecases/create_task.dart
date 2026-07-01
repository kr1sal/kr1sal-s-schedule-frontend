import '../entities/task.dart';
import '../repositories/task_repository.dart';

class CreateTask {
  final TaskRepository repository;

  CreateTask(this.repository);

  Future<Task> call({required String title, String? description}) {
    return repository.createTask(title: title, description: description);
  }
}
