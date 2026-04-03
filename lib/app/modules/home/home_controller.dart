import 'package:get/get.dart';
import '../../data/models/task_model.dart';
import '../../data/repositories/task_repository.dart';
import '../../data/providers/api_provider.dart';

class HomeController extends GetxController {
  var taskList = <Task>[].obs;
  var isLoading = false.obs;

  final repo = TaskRepository(ApiProvider());

  @override
  void onInit() {
    fetchTasks();
    super.onInit();
  }

  void fetchTasks() async {
    isLoading.value = true;
    taskList.value = await repo.getTasks();
    isLoading.value = false;
  }

  void toggleTask(int index) {
    taskList[index].completed = !taskList[index].completed;
    taskList.refresh();
  }
}