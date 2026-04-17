import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
    double width = MediaQuery.of(context).size.width;

    double maxWidth = width < 600
        ? width
        : width < 1024
        ? 600
        : 700;

    AddTaskController.priorityLevel = Priority.low;
    return Scaffold(
      extendBodyBehindAppBar: false,
      backgroundColor: Color(0xfff9fafb),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: SizedBox(
          width: maxWidth,
          child: Row(
            spacing: 20,
            crossAxisAlignment: .center,
            mainAxisAlignment: .start,
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back),
              ),
              CustomText(
                label: "Add New Task",
                color: Colors.black,
                fontWeight: .w500,
                fontSize: 20,
              ),
            ],
          ),
        ),

        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 30),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                      border: Border.all(color: Colors.grey, width: 0.3),
                    ),
                    child: Form(
                      key: AddTaskController.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            label: "Task Title",
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                          SizedBox(height: 10),

                          CustomTextFormField(
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp("[a-zA-Z ]"),
                              ),
                              LengthLimitingTextInputFormatter(50),
                            ],
                            controller: AddTaskController.titleController,
                            hintText: "Enter task title",
                            validator: (value) =>
                                FormValidators.blankValidator(value),
                          ),

                          SizedBox(height: 20),

                          CustomText(
                            label: "Due Dates",
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                          SizedBox(height: 10),

                          CustomTextFormField(
                            controller: AddTaskController.dateController,
                            readOnly: true,
                            hintText: "Enter task Date",
                            validator: (p0) =>
                                FormValidators.blankValidator(p0),
                            onTap: () => AddTaskService.showDate(context),
                            prefixIcon: Icons.calendar_today_outlined,
                          ),

                          SizedBox(height: 20),

                          CustomText(
                            label: "Priority Level",
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                          SizedBox(height: 10),

                          dropDownBox(),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  CustomButton(
                    width: maxWidth,
                    label: "Add Task",
                    onPressed: () => AddTaskService.addTask(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget dropDownBox() {
    return DropdownButtonFormField<Priority>(
      decoration: InputDecoration(
        hintText: "Select Priority Level",

        hintStyle: TextStyle(color: Colors.grey, overflow: .ellipsis),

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
