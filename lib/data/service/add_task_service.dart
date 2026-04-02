import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:todo/controller/add_task_controller.dart';
import 'package:todo/controller/add_task_store.dart';
import 'package:todo/data/enum/priority.dart';
import 'package:todo/data/model/task_model.dart';
import 'package:todo/utils/message.dart';

class AddTaskService {
  static void showDate(BuildContext context) async {
    var date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      initialDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    AddTaskController.dateController.text = DateFormat(
      "MMMM dd,yyyy",
    ).format(date!);
  }

  static void addTask(BuildContext context) {
    if (AddTaskController.dateController.text.isEmpty) {
      Message.showMessage(context, "Please Select Date");
    } else {
      if (AddTaskController.formKey.currentState!.validate()) {
        taskStore.addTask(
          TaskModel(
            AddTaskController.titleController.text,
            AddTaskController.dateController.text,
            AddTaskController.priorityLevel,
          ),
        );
        AddTaskController.titleController.clear();
        AddTaskController.dateController.text = DateFormat(
          "MMMM dd,yyyy",
        ).format(DateTime.now());
        AddTaskController.priorityLevel = Priority.low;
        Navigator.pop(context);
      }
    }
  }

  static void removeTask(int index, BuildContext context) {
    taskStore.removeTask(index, context);
  }
}
