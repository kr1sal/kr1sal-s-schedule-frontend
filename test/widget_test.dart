import 'package:flutter_test/flutter_test.dart';
import 'package:schedule/features/tasks/domain/entities/task.dart';

void main() {
  test('task status transitions follow the order lifecycle', () {
    expect(TaskStatus.newTask.canTransitionTo(TaskStatus.inProgress), isTrue);
    expect(TaskStatus.newTask.canTransitionTo(TaskStatus.done), isFalse);
    expect(TaskStatus.inProgress.canTransitionTo(TaskStatus.done), isTrue);
    expect(TaskStatus.done.canTransitionTo(TaskStatus.inProgress), isFalse);
  });
}
