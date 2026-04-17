import 'package:flutter/material.dart';
import 'package:todo/ui/post_details.dart';

import '../../ui/add_task.dart';
import '../../ui/home_page.dart';
import 'app_route.dart';

class AppPages {
  static Map<String, WidgetBuilder> routes = {
    AppRoute.home: (context) => HomePage(),
    AppRoute.addTask: (context) => AddTask(),
    AppRoute.postDetails: (context) => PostDetails(),
  };
}
