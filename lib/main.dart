import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:todo/data/model/Posts.dart';
import 'package:todo/store/add_task_store.dart';
import 'package:todo/utils/colors/color.dart';
import 'package:todo/utils/constant/app_hive_key.dart';
import 'package:todo/utils/constant/app_pages.dart';
import 'package:todo/utils/constant/app_route.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(PostsAdapter());
  await Hive.openBox<Posts>(AppHiveKey.postHiveBox);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // taskStore.setupReaction(context);
    // taskStore.setupAutorun();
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
