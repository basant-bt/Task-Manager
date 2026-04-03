import '../providers/api_provider.dart';
import '../models/task_model.dart';

class TaskRepository {
  final ApiProvider api;

  TaskRepository(this.api);

  Future<List<Task>> getTasks() async {
    final data = await api.fetchTasks();
    return data.map((e) => Task.fromJson(e)).toList();
  }
}