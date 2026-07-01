import 'package:equatable/equatable.dart';

import '../../domain/entities/task.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object?> get props => [];
}

class TasksRequested extends TaskEvent {
  const TasksRequested();
}

class TaskCreated extends TaskEvent {
  final String title;
  final String? description;

  const TaskCreated({required this.title, this.description});

  @override
  List<Object?> get props => [title, description];
}

class TaskStatusChanged extends TaskEvent {
  final Task task;
  final TaskStatus status;

  const TaskStatusChanged({required this.task, required this.status});

  @override
  List<Object?> get props => [task, status];
}

class TaskDeleted extends TaskEvent {
  final String id;

  const TaskDeleted(this.id);

  @override
  List<Object?> get props => [id];
}
