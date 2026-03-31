import 'package:mobx/mobx.dart';
import 'package:todo/data/model/task_model.dart';

part 'add_task_store.g.dart';

class AddTaskStore = _AddTaskStore with _$AddTaskStore;

var taskStore = AddTaskStore();

abstract class _AddTaskStore with Store {
  @observable
  ObservableList<TaskModel> taskList = ObservableList();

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
    print("Index $index");
    print("Before ${taskList[index].completed}");

    taskList[index].toggle();
    print("Status ${taskList[index].completed}");
    taskList[index] = taskList[index];
    print("Status 1 ${taskList[index].completed}");
  }
}
