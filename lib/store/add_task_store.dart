import 'package:flutter/cupertino.dart';
import 'package:mobx/mobx.dart';
import 'package:todo/data/model/task_model.dart';
import 'package:todo/utils/message.dart';

part 'add_task_store.g.dart';

class AddTaskStore = _AddTaskStore with _$AddTaskStore;

final taskStore = AddTaskStore();

abstract class _AddTaskStore with Store {
  @observable
  ObservableList<TaskModel> taskList = ObservableList();

  @computed
  int get totalTask => taskList.length;

  @action
  void addTask(TaskModel task) {
    taskList.add(task);
  }

  @action
  List<TaskModel>? getAllList() {
    return taskList.toList();
  }

  @action
  void changeStatus(int index) {
    taskList[index].toggle();
    taskList = ObservableList.of(taskList);
  }

  @action
  void removeTask(int index, BuildContext context) {
    taskList.removeAt(index);
    Message.showMessage(context, "Task Deleted");
  }

  void setupAutorun() {
    autorun((_) {
      debugPrint("Total Count  :- $totalTask");
      debugPrint("Total: ${taskList.length}");
      debugPrint("Completed: ${taskList.where((e) => e.completed).length}");
    });
  }

  void setupReaction(BuildContext context) {
    reaction<int>((_) => taskList.length, (count) {
      Message.showMessage(context, "Completed tasks: $count");
      debugPrint("Completed tasks: $count");
    });
  }
}
