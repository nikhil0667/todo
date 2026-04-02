import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/controller/add_task_store.dart';
import 'package:todo/utils/colors/color.dart';
import 'package:todo/utils/constant/app_pages.dart';
import 'package:todo/utils/constant/app_route.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    taskStore.setupReaction(context); taskStore.setupAutorun();
    return ScreenUtilInit(
      designSize: const Size(436, 972),
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Flutter Demo",
          theme: ThemeData(
            colorScheme: .fromSeed(seedColor: AppColor.primaryColor),
          ),

          routes: AppPages.routes,
          initialRoute: AppRoute.home,
        );
      },
    );
  }
}
