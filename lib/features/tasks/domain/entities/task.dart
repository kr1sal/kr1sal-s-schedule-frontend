import 'package:equatable/equatable.dart';

enum TaskStatus { newTask, inProgress, done, cancelled }

extension TaskStatusX on TaskStatus {
  String get apiValue => switch (this) {
        TaskStatus.newTask => 'NEW',
        TaskStatus.inProgress => 'IN_PROGRESS',
        TaskStatus.done => 'DONE',
        TaskStatus.cancelled => 'CANCELLED',
      };

  static TaskStatus fromApiValue(String value) => switch (value) {
        'IN_PROGRESS' => TaskStatus.inProgress,
        'DONE' => TaskStatus.done,
        'CANCELLED' => TaskStatus.cancelled,
        _ => TaskStatus.newTask,
      };

  bool canTransitionTo(TaskStatus next) => switch (this) {
        TaskStatus.newTask => next == TaskStatus.inProgress || next == TaskStatus.cancelled,
        TaskStatus.inProgress => next == TaskStatus.done || next == TaskStatus.cancelled,
        TaskStatus.done => false,
        TaskStatus.cancelled => false,
      };
}

class Task extends Equatable {
  final String id;
  final String title;
  final String? description;
  final TaskStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Task({
    required this.id,
    required this.title,
    this.description,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  Task copyWith({
    String? title,
    String? description,
    TaskStatus? status,
    DateTime? updatedAt,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, title, description, status, createdAt, updatedAt];
}
