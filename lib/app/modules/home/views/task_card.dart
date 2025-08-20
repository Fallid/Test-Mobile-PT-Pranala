import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_mobile/app/data/models/todo_list_model.dart';

class TaskCard extends StatelessWidget {
  final TodoList todoTask;
  const TaskCard({super.key, required this.todoTask});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.only(left: 15.0, right: 15.0).r,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 0.02.sh),
            SizedBox(
              width: 0.7.sw,
              child: Text(
                todoTask.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            SizedBox(height: 0.01.sh),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Wrap(
                  spacing: 5.w,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Icon(Icons.av_timer_rounded, size: 24.r),
                    Text('07:00 PM'),
                  ],
                ),
                Text(
                  todoTask.completed.toString(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
            SizedBox(height: 0.02.sh),
          ],
        ),
      ),
    );
  }
}
