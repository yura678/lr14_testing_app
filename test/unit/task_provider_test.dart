import 'package:flutter_test/flutter_test.dart';
import 'package:lr14_testing_app/models/task.dart';
import 'package:lr14_testing_app/providers/task_provider.dart';

void main() {
  group('TaskProvider', () {
    late TaskProvider provider;

    setUp(() {
      provider = TaskProvider();
    });

    Task makeTask(String id) =>
        Task(id: id, title: 'Task $id', createdAt: DateTime(2026, 1, 1));

    test('початковий стан порожній', () {
      expect(provider.tasks, isEmpty);
      expect(provider.filter, TaskFilter.all);
    });

    test('addTask додає задачу', () {
      provider.addTask(makeTask('1'));
      expect(provider.tasks.length, 1);
      expect(provider.tasks.first.id, '1');
    });

    test('removeTask видаляє задачу', () {
      provider.addTask(makeTask('1'));
      provider.removeTask('1');
      expect(provider.tasks, isEmpty);
    });

    test('toggleTask змінює isCompleted', () {
      provider.addTask(makeTask('1'));
      provider.toggleTask('1');
      expect(provider.allTasks.first.isCompleted, isTrue);
      provider.toggleTask('1');
      expect(provider.allTasks.first.isCompleted, isFalse);
    });

    test('фільтрація active/completed', () {
      provider.addTask(makeTask('1'));
      provider.addTask(makeTask('2'));
      provider.toggleTask('1');

      provider.setFilter(TaskFilter.completed);
      expect(provider.tasks.map((t) => t.id), ['1']);

      provider.setFilter(TaskFilter.active);
      expect(provider.tasks.map((t) => t.id), ['2']);

      provider.setFilter(TaskFilter.all);
      expect(provider.tasks.length, 2);
    });

    test('notifyListeners викликається при додаванні', () {
      var notified = 0;
      provider.addListener(() => notified++);
      provider.addTask(makeTask('1'));
      expect(notified, 1);
    });
  });
}
