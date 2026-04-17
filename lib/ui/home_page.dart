import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/store/add_task_store.dart';
import 'package:todo/utils/colors/color.dart';
import 'package:todo/utils/constant/app_route.dart';
import 'package:todo/widget/common/custom_text.dart';
import 'package:todo/widget/common/list_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    double maxWidth = width < 600
        ? width
        : width < 1024
        ? 600
        : 700;

    return Scaffold(
      backgroundColor: Color(0xfff9fafb),

      body: SafeArea(
        child: Observer(
          builder: (BuildContext context) {
            return showTask(maxWidth);
          },
        ),
      ),
      floatingActionButton: addTaskButton(context),
    );
  }

  Widget addTaskButton(BuildContext context) {
    return FloatingActionButton(
      shape: RoundedRectangleBorder(borderRadius: .circular(50)),
      onPressed: () => Navigator.pushNamed(context, AppRoute.postDetails),
      backgroundColor: AppColor.primaryColor,

      child: Icon(Icons.add, color: Colors.white),
    );
  }

  Widget showTask(double width) {
    var totalTask = taskStore.taskList.isNotEmpty
        ? taskStore.taskList.length
        : 0;
    var completedTask = 0;
    for (var element in taskStore.taskList) {
      if (element.completed) {
        completedTask += 1;
      }
    }
    return Center(
      child: SizedBox(
        width: width,
        child: Column(
          mainAxisSize: .max,
          crossAxisAlignment: .start,
          mainAxisAlignment: taskStore.taskList.isEmpty
              ? MainAxisAlignment.center
              : .start,
          children: [
            Column(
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
            taskStore.taskList.isEmpty
                ? Expanded(child: Center(child: emptyDataWidget()))
                : ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(vertical: 20),
                    itemCount: taskStore.taskList.length,

                    itemBuilder: (context, index) {
                      return ListItem(index: index, width: width);
                    },
                  ),
          ],
        ),
      ),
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
