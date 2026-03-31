import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:todo/controller/add_task_store.dart';
import 'package:todo/utils/colors/color.dart';
import 'package:todo/utils/constant/app_route.dart';
import 'package:todo/widget/common/custom_text.dart';
import 'package:todo/widget/common/list_item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff9fafb),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: CustomText(
          label: "Tasks",
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: Observer(
        builder: (BuildContext context) {
          print("Iam Here");

          log("Im ");
          return ListView.builder(
            padding: EdgeInsets.symmetric(vertical: 20),
            itemCount: taskStore.taskList.length,

            itemBuilder: (context, index) {
              return ListItem(index: index);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: .circular(50)),
        onPressed: () => Navigator.pushNamed(context, AppRoute.addTask),
        backgroundColor: AppColor.primaryColor,

        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
