import 'package:get/get.dart';
import 'package:test_mobile/app/data/providers/todo_list_provider.dart';

import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ToDoProvider>(() => ToDoProvider());
    Get.lazyPut<HomeController>(
      () => HomeController(toDoProvider: Get.find<ToDoProvider>()),
    );
  }
}
