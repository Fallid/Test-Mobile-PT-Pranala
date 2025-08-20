import 'package:get/get.dart';
import 'package:test_mobile/app/data/models/todo_list_model.dart';
import 'package:test_mobile/app/data/providers/todo_list_provider.dart';

class HomeController extends GetxController {
  final ToDoProvider toDoProvider;
  HomeController({required this.toDoProvider});

  // stroing data
  final RxList<TodoList> todoTaskList = <TodoList>[].obs;
  // loading state
  final RxBool isLoading = true.obs;
  // storing error
  final RxString errorMassage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void fetchProducts() async {
    try {
      isLoading.value = true;
      final taskList = await toDoProvider.getTasks();
      todoTaskList.assignAll(taskList);
    } catch (e) {
      errorMassage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
