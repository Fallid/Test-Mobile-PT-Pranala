import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:test_mobile/app/modules/home/views/task_card.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios_new, size: 24.r),
        ),
        title: Text(
          "Today's Task",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed:
                () => Get.snackbar(
                  'Out of Service',
                  'Sorry the service under maintenance',
                ),
            icon: Icon(Icons.notification_add, size: 24.r),
          ),
        ],
        centerTitle: true,
        backgroundColor: Colors.grey,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.errorMassage.isNotEmpty) {
          return Center(
            child: Text(
              'Error: ${controller.errorMassage.value}',
              textAlign: TextAlign.center,
            ),
          );
        }
        if (controller.todoTaskList.isEmpty) {
          return const Center(child: Text('Task not found'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(15.0),
          itemCount: controller.todoTaskList.length,
          itemBuilder: (context, index) {
            final task = controller.todoTaskList[index];

            return GestureDetector(
              onTap:
                  () => Get.snackbar(
                    'Out of Service',
                    'Sorry the service under maintenance',
                  ),
              child: TaskCard(todoTask: task),
            );
          },
        );
      }),
    );
  }
}
