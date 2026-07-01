import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';
import '../bloc/task_state.dart';
import '../widgets/create_task_sheet.dart';
import '../widgets/task_tile.dart';

class TaskListPage extends StatelessWidget {
  const TaskListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Задачи')),
      body: BlocConsumer<TaskBloc, TaskState>(
        listener: (context, state) {
          if (state is TaskLoaded && state.actionError != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.actionError!)),
            );
          }
        },
        builder: (context, state) {
          if (state is TaskLoading || state is TaskInitial) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is TaskError) {
            return Center(child: Text(state.message));
          }
          final tasks = (state as TaskLoaded).tasks;
          if (tasks.isEmpty) {
            return const Center(child: Text('Пока нет задач'));
          }
          return RefreshIndicator(
            onRefresh: () async => context.read<TaskBloc>().add(const TasksRequested()),
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return TaskTile(
                  task: task,
                  onStatusChanged: (status) =>
                      context.read<TaskBloc>().add(TaskStatusChanged(task: task, status: status)),
                  onDelete: () => context.read<TaskBloc>().add(TaskDeleted(task.id)),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final bloc = context.read<TaskBloc>();
          final result = await showModalBottomSheet<Map<String, String>>(
            context: context,
            isScrollControlled: true,
            builder: (_) => const CreateTaskSheet(),
          );
          if (result != null) {
            final description = result['description'] ?? '';
            bloc.add(TaskCreated(
              title: result['title']!,
              description: description.isEmpty ? null : description,
            ));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
