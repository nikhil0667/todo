import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/store/add_task_store.dart';
import 'package:todo/utils/colors/color.dart';

import '../../data/enum/priority.dart';
import 'custom_text.dart';

class ListItem extends StatelessWidget {
  const ListItem({super.key, required this.index, required this.width});

  final int index;
  final double width;

  @override
  Widget build(BuildContext context) {
    var item = taskStore.taskList[index];

    Color color = item.priority == Priority.high
        ? Colors.red
        : item.priority == Priority.medium
        ? Colors.orangeAccent
        : Colors.green;

    return Container(
      width: width,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      margin: .symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        border: Border.all(color: Colors.grey, width: 0.3),
      ),
      child: Row(
        spacing: 20,
        crossAxisAlignment: .start,
        children: [
          Checkbox(
            activeColor: AppColor.primaryColor,
            checkColor: Colors.white,

            side: BorderSide(color: AppColor.primaryColor, width: 2),
            value: item.completed,
            onChanged: (value) {
              taskStore.changeStatus(index);
              // AddTaskService.removeTask(index, context);
            },
          ),
          // Icon(Icons.check_box_outline_blank),
          Column(
            spacing: 10,
            mainAxisAlignment: .start,
            crossAxisAlignment: .start,

            children: [
              CustomText(
                textDecoration: item.completed
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
                label: item.title,
                color: Colors.black,
                fontSize: 20,
                textAlign: .start,
              ),
              Row(
                spacing: 10,
                children: [
                  customContainer(
                    child: Row(
                      spacing: 5,
                      children: [
                        Icon(Icons.calendar_today_outlined, size: 15),
                        CustomText(
                          label: item.date,
                          color: Colors.black,
                          fontSize: 14.spMin,
                        ),
                      ],
                    ),
                    color: Colors.grey,
                  ),
                  customContainer(
                    child: CustomText(
                      label:
                          item.priority.name.substring(0, 1).toUpperCase() +
                          item.priority.name.substring(1),
                      color: color,
                      fontSize: 14.spMin,
                    ),
                    color: color,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget customContainer({required Widget child, required Color color}) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color, width: 1),
      ),
      child: child,
    );
  }
}
