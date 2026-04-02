import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/controller/add_task_store.dart';
import 'package:todo/utils/colors/color.dart';
import 'package:todo/utils/constant/app_route.dart';
import 'package:todo/widget/common/custom_text.dart';
import 'package:todo/widget/common/list_item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    print("Build Called");
    return Scaffold(
      backgroundColor: Color(0xfff9fafb),

      body: Observer(
        builder: (BuildContext context) {
          print("OBSERVER ARE CALL");
          return showTask();
        },
      ),
      floatingActionButton: addTaskButton(context),
    );
  }

  Widget addTaskButton(BuildContext context) {
    return FloatingActionButton(
      shape: RoundedRectangleBorder(borderRadius: .circular(50)),
      onPressed: () => Navigator.pushNamed(context, AppRoute.addTask),
      backgroundColor: AppColor.primaryColor,

      child: Icon(Icons.add, color: Colors.white),
    );
  }

  Widget showTask() {
    var totalTask = taskStore.taskList.isNotEmpty
        ? taskStore.taskList.length
        : 0;
    var completedTask = 0;
    taskStore.taskList.forEach((element) {
      if (element.completed) {
        completedTask += 1;
      }
    });
    return Column(
      mainAxisSize: .max,
      mainAxisAlignment: taskStore.taskList.isEmpty
          ? MainAxisAlignment.center
          : .start,
      children: [
        AppBar(
          backgroundColor: Colors.white,
          title: Column(
            crossAxisAlignment: .start,
            children: [
              CustomText(
                label: "Tasks",
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),

              CustomText(
                label:
                    "Total Task : $totalTask    Completed Task : $completedTask",
                color: Colors.black,
                fontSize: 14.spMin,
              ),
            ],
          ),
        ),
        taskStore.taskList.isEmpty
            ? Expanded(child: Center(child: emptyDataWidget()))
            : ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(vertical: 20),
                itemCount: taskStore.taskList.length,

                itemBuilder: (context, index) {
                  return ListItem(index: index);
                },
              ),
      ],
    );
  }

  Widget emptyDataWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: .center,

        children: [
          Container(
            padding: .all(30),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withValues(alpha: 0.1),

              borderRadius: BorderRadius.circular(100.r),
            ),
            child: Icon(
              Icons.task_outlined,
              size: 40,
              color: AppColor.primaryColor,
            ),
          ),
          20.verticalSpace,
          CustomText(
            label: "Not Task Yet ",
            color: Colors.black,
            fontSize: 20.spMin,
            fontWeight: .w500,
          ),
          10.verticalSpace,
          CustomText(
            label: "Get started adding your first task",
            color: Colors.grey,
            fontSize: 18.spMin,
            fontWeight: .w400,
          ),
        ],
      ),
    );
  }
}
