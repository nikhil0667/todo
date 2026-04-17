import 'package:hive_ce/hive.dart';
import 'package:todo/utils/constant/app_hive_key.dart';

import '../model/Posts.dart';

class HivePostService {
  static final box = Hive.box<Posts>(AppHiveKey.postHiveBox);

  static void addPosts(List<Posts> post) {
    box.addAll(post);
  }

  static Future<void> clearAllPosts() async {
    await box.clear();
  }

  static List<Posts> getAllPosts() {
    return box.values.toList();
  }
}
