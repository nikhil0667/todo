import 'package:hive_ce/hive.dart';
import 'package:todo/utils/constant/app_hive_key.dart';

import '../model/Posts.dart';

class HiveUserService {
  static final box = Hive.box<Posts>(AppHiveKey.post);

  static void addPosts(List<Posts> post) {
    box.addAll(post);

    print("List get Local Storge : - ${box.values.toList().length}");
  }
}
