// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_task_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AddTaskStore on _AddTaskStore, Store {
  Computed<int>? _$totalTaskComputed;

  @override
  int get totalTask => (_$totalTaskComputed ??= Computed<int>(
    () => super.totalTask,
    name: '_AddTaskStore.totalTask',
  )).value;

  late final _$taskListAtom = Atom(
    name: '_AddTaskStore.taskList',
    context: context,
  );

  @override
  ObservableList<TaskModel> get taskList {
    _$taskListAtom.reportRead();
    return super.taskList;
  }

  @override
  set taskList(ObservableList<TaskModel> value) {
    _$taskListAtom.reportWrite(value, super.taskList, () {
      super.taskList = value;
    });
  }

  late final _$_AddTaskStoreActionController = ActionController(
    name: '_AddTaskStore',
    context: context,
  );

  @override
  void addTask(TaskModel task) {
    final _$actionInfo = _$_AddTaskStoreActionController.startAction(
      name: '_AddTaskStore.addTask',
    );
    try {
      return super.addTask(task);
    } finally {
      _$_AddTaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  List<TaskModel>? getAllList() {
    final _$actionInfo = _$_AddTaskStoreActionController.startAction(
      name: '_AddTaskStore.getAllList',
    );
    try {
      return super.getAllList();
    } finally {
      _$_AddTaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void changeStatus(int index) {
    final _$actionInfo = _$_AddTaskStoreActionController.startAction(
      name: '_AddTaskStore.changeStatus',
    );
    try {
      return super.changeStatus(index);
    } finally {
      _$_AddTaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void removeTask(int index, BuildContext context) {
    final _$actionInfo = _$_AddTaskStoreActionController.startAction(
      name: '_AddTaskStore.removeTask',
    );
    try {
      return super.removeTask(index, context);
    } finally {
      _$_AddTaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
taskList: ${taskList},
totalTask: ${totalTask}
    ''';
  }
}
