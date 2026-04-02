import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/controller/add_task_controller.dart';
import 'package:todo/data/enum/priority.dart';
import 'package:todo/data/service/add_task_service.dart';
import 'package:todo/utils/validator/form_validators.dart';
import 'package:todo/widget/common/custom_button.dart';
import 'package:todo/widget/common/custom_text.dart';
import 'package:todo/widget/common/custom_text_form_field.dart';

class AddTask extends StatefulWidget {
  const AddTask({super.key});

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  @override
  Widget build(BuildContext context) {
    AddTaskController.priorityLevel = Priority.low;
    return Scaffold(
      extendBodyBehindAppBar: false,
      backgroundColor: Color(0xfff9fafb),
      appBar: AppBar(
        title: CustomText(
          label: "Add New Task",
          color: Colors.black,
          fontWeight: .w500,
          fontSize: 20,
        ),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 40),
              margin: .all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
                border: Border.all(color: Colors.grey, width: 0.3),
              ),
              child: Form(
                key: AddTaskController.formKey,
                child: Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .start,
                  children: [
                    CustomText(
                      label: "Task Title",
                      color: Colors.black,
                      fontWeight: .w500,
                      fontSize: 17.spMin,
                    ),
                    10.verticalSpace,
                    CustomTextFormField(
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp("[a-zA-Z]")),
                        LengthLimitingTextInputFormatter(50),
                      ],
                      controller: AddTaskController.titleController,
                      hintText: "Enter task title",
                      validator: (value) =>
                          FormValidators.blankValidator(value),
                    ),
                    25.verticalSpace,
                    CustomText(
                      label: "Due Dates",
                      color: Colors.black,
                      fontWeight: .w500,
                      fontSize: 17.spMin,
                    ),
                    10.verticalSpace,

                    CustomTextFormField(
                      controller: AddTaskController.dateController,
                      readOnly: true,
                      hintText: "Enter task Date",
                      validator: (p0) => FormValidators.blankValidator(p0),
                      onTap: () => AddTaskService.showDate(context),
                      prefixIcon: Icons.calendar_today_outlined,
                    ),
                    25.verticalSpace,
                    CustomText(
                      label: "Priority Level",
                      color: Colors.black,
                      fontWeight: .w500,
                      fontSize: 17.spMin,
                    ),

                    10.verticalSpace,
                    dropDownBox(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: CustomButton(
                label: "Add Task",
                onPressed: () => AddTaskService.addTask(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget dropDownBox() {
    return DropdownButtonFormField<Priority>(
      decoration: InputDecoration(
        hintText: "Select Priority Level",

        hintStyle: TextStyle(color: Colors.grey),

        counterText: "",

        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
          borderRadius: BorderRadius.circular(10),
        ),
        focusColor: Colors.grey,
      ),
      validator: (value) => FormValidators.blankValidator(value?.name),
      items: List.generate(Priority.values.length, (index) {
        var value = Priority.values[index];
        return DropdownMenuItem(
          value: value,
          child: Row(
            spacing: 10,
            children: [
              Icon(
                Icons.circle,
                color: value == Priority.high
                    ? Colors.red
                    : value == Priority.medium
                    ? Colors.orangeAccent
                    : Colors.green,
              ),
              Text(
                value.name.substring(0, 1).toUpperCase() +
                    value.name.substring(1),
              ),
            ],
          ),
        );
      }),
      onChanged: (value) {
        AddTaskController.priorityLevel = value!;
      },
    );
  }
}
