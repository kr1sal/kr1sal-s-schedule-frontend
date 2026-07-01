import '../entities/task.dart';
import '../repositories/task_repository.dart';

class InvalidTaskTransition implements Exception {
  final TaskStatus from;
  final TaskStatus to;

  InvalidTaskTransition(this.from, this.to);

  @override
  String toString() => 'Cannot transition task from $from to $to';
}

class UpdateTaskStatus {
  final TaskRepository repository;

  UpdateTaskStatus(this.repository);

  Future<Task> call({required Task task, required TaskStatus status}) {
    if (!task.status.canTransitionTo(status)) {
      throw InvalidTaskTransition(task.status, status);
    }
    return repository.updateTaskStatus(id: task.id, status: status);
  }
}
