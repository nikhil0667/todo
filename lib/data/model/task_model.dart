import '../enum/priority.dart';

class TaskModel {
  final String title;
  final String date;
  final Priority priority;
  bool completed = false;

  TaskModel(this.title, this.date, this.priority);

  void toggle() {
    completed = !completed;
  }
}
