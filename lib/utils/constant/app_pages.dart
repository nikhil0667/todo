import 'package:flutter/material.dart';
import 'package:todo/ui/add_task.dart';
import 'package:todo/ui/home_page.dart';

import 'app_route.dart';

class AppPages {
  static Map<String, WidgetBuilder> routes = {
    AppRoute.home: (context) => HomePage(),
    AppRoute.addTask: (context) => AddTask(),
  };
}
