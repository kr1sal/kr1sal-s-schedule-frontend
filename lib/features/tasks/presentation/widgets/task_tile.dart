import 'package:flutter/material.dart';

import '../../domain/entities/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final ValueChanged<TaskStatus> onStatusChanged;
  final VoidCallback onDelete;

  const TaskTile({
    super.key,
    required this.task,
    required this.onStatusChanged,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final nextActions = <TaskStatus>[
      TaskStatus.newTask,
      TaskStatus.inProgress,
      TaskStatus.done,
      TaskStatus.cancelled,
    ].where((status) => task.status.canTransitionTo(status)).toList();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(task.title),
        subtitle: task.description != null && task.description!.isNotEmpty
            ? Text(task.description!)
            : null,
        leading: _StatusChip(status: task.status),
        trailing: PopupMenuButton<Object>(
          onSelected: (value) {
            if (value == 'delete') {
              onDelete();
            } else if (value is TaskStatus) {
              onStatusChanged(value);
            }
          },
          itemBuilder: (context) => [
            for (final status in nextActions)
              PopupMenuItem(value: status, child: Text('→ ${_label(status)}')),
            const PopupMenuItem(value: 'delete', child: Text('Удалить')),
          ],
        ),
      ),
    );
  }

  String _label(TaskStatus status) => switch (status) {
        TaskStatus.newTask => 'Новая',
        TaskStatus.inProgress => 'В работе',
        TaskStatus.done => 'Готово',
        TaskStatus.cancelled => 'Отменена',
      };
}

class _StatusChip extends StatelessWidget {
  final TaskStatus status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    final (color, label) = switch (status) {
      TaskStatus.newTask => (Colors.blueGrey, 'Новая'),
      TaskStatus.inProgress => (Colors.orange, 'В работе'),
      TaskStatus.done => (Colors.green, 'Готово'),
      TaskStatus.cancelled => (Colors.red, 'Отменена'),
    };
    return Chip(
      label: Text(label, style: const TextStyle(fontSize: 11, color: Colors.white)),
      backgroundColor: color,
      visualDensity: VisualDensity.compact,
    );
  }
}
