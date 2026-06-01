import '../models/task.dart';

abstract class TaskRepository {
  Future<List<Task>> fetchTasks();
  Future<void> saveTask(Task task);
}

class InMemoryTaskRepository implements TaskRepository {
  final List<Task> _storage = [];

  @override
  Future<List<Task>> fetchTasks() async => List.unmodifiable(_storage);

  @override
  Future<void> saveTask(Task task) async => _storage.add(task);
}
