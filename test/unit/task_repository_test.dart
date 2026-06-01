import 'package:flutter_test/flutter_test.dart';
import 'package:lr14_testing_app/models/task.dart';
import 'package:lr14_testing_app/services/task_repository.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'task_repository_test.mocks.dart';

@GenerateMocks([TaskRepository])
void main() {
  late MockTaskRepository repository;

  setUp(() {
    repository = MockTaskRepository();
  });

  test('fetchTasks повертає список із репозиторію (stub)', () async {
    final tasks = [
      Task(id: '1', title: 'Mocked', createdAt: DateTime(2026, 1, 1)),
    ];
    when(repository.fetchTasks()).thenAnswer((_) async => tasks);

    final result = await repository.fetchTasks();

    expect(result, hasLength(1));
    expect(result.first.title, 'Mocked');
    verify(repository.fetchTasks()).called(1);
  });

  test('saveTask викликається з правильним аргументом', () async {
    final task =
        Task(id: '2', title: 'Save me', createdAt: DateTime(2026, 1, 1));
    when(repository.saveTask(any)).thenAnswer((_) async {});

    await repository.saveTask(task);

    verify(repository.saveTask(task)).called(1);
  });
}
