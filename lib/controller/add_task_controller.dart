import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:todo/data/enum/priority.dart';

class AddTaskController {
  static final GlobalKey<FormState> formKey = GlobalKey();
  static final TextEditingController titleController = TextEditingController();
  static final TextEditingController dateController = TextEditingController(
    text: DateFormat("MMMM dd,yyyy").format(DateTime.now()),
  );
  static Priority priorityLevel = Priority.low;
}
