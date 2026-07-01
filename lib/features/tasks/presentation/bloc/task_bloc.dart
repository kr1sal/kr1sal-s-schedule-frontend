import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/create_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/update_task_status.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetTasks getTasks;
  final CreateTask createTask;
  final UpdateTaskStatus updateTaskStatus;
  final DeleteTask deleteTask;

  TaskBloc({
    required this.getTasks,
    required this.createTask,
    required this.updateTaskStatus,
    required this.deleteTask,
  }) : super(const TaskInitial()) {
    on<TasksRequested>(_onTasksRequested);
    on<TaskCreated>(_onTaskCreated);
    on<TaskStatusChanged>(_onTaskStatusChanged);
    on<TaskDeleted>(_onTaskDeleted);
  }

  Future<void> _onTasksRequested(TasksRequested event, Emitter<TaskState> emit) async {
    emit(const TaskLoading());
    try {
      final tasks = await getTasks();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onTaskCreated(TaskCreated event, Emitter<TaskState> emit) async {
    try {
      await createTask(title: event.title, description: event.description);
      final tasks = await getTasks();
      emit(TaskLoaded(tasks));
    } catch (e) {
      _emitActionError(emit, e);
    }
  }

  Future<void> _onTaskStatusChanged(TaskStatusChanged event, Emitter<TaskState> emit) async {
    try {
      await updateTaskStatus(task: event.task, status: event.status);
      final tasks = await getTasks();
      emit(TaskLoaded(tasks));
    } catch (e) {
      _emitActionError(emit, e);
    }
  }

  Future<void> _onTaskDeleted(TaskDeleted event, Emitter<TaskState> emit) async {
    try {
      await deleteTask(event.id);
      final tasks = await getTasks();
      emit(TaskLoaded(tasks));
    } catch (e) {
      _emitActionError(emit, e);
    }
  }

  void _emitActionError(Emitter<TaskState> emit, Object error) {
    final current = state;
    if (current is TaskLoaded) {
      emit(TaskLoaded(current.tasks, actionError: error.toString()));
    } else {
      emit(TaskError(error.toString()));
    }
  }
}
