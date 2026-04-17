import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:todo/store/post_details_store.dart';
import 'package:todo/utils/constant/app_hive_key.dart';

import '../data/model/Posts.dart';
import '../widget/common/custom_text.dart';

class PostDetails extends StatefulWidget {
  const PostDetails({super.key});

  @override
  State<PostDetails> createState() => _PostDetailsState();
}

class _PostDetailsState extends State<PostDetails>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  final box = Hive.box<Posts>(AppHiveKey.postHiveBox);

  @override
  void initState() {
    tabController = TabController(length: 2, vsync: this);

    super.initState();

    postDetailsStore.fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, title: Text("Post List")),

      body: Column(
        children: [
          TabBar(
            controller: tabController,
            tabs: [
              CustomText(label: "Api Data", color: Colors.black, fontSize: 20),
              CustomText(
                label: "Local Data",
                color: Colors.black,
                fontSize: 20,
              ),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [apiData(), localData()],
            ),
          ),
        ],
      ),
    );
  }

  Widget apiData() {
    return Observer(
      builder: (context) {
        print("ERROR DISPLAY ${postDetailsStore.error}");
        return postDetailsStore.isLoading
            ? Center(child: CircularProgressIndicator(color: Colors.blue))
            : postDetailsStore.error.isNotEmpty
            ? Center(
                child: CustomText(
                  label: postDetailsStore.error,
                  color: Colors.black,
                  fontSize: 15.spMin,
                ),
              )
            : ListView.builder(
                itemCount: postDetailsStore.postResponse.length,
                itemBuilder: (context, index) {
                  var post = postDetailsStore.postResponse[index];
                  return Container(
                    margin: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: .circular(20),
                    ),
                    child: ListTile(
                      leading: CustomText(
                        label: post.id.toString(),
                        color: Colors.black,
                        fontSize: 15.spMin,
                      ),
                      title: CustomText(
                        textAlign: .start,
                        maxLines: 1,
                        label: post.title ?? "",
                        color: Colors.black,
                        fontSize: 15.spMin,
                      ),
                      // subtitle: CustomText(
                      //   textAlign: .start,
                      //
                      //   label: post.body ?? "",
                      //   color: Colors.black,
                      //   maxLines: 1,
                      //   fontSize: 15.spMin,
                      // ),
                    ),
                  );
                },
              );
      },
    );
  }

  Widget localData() {
    return ValueListenableBuilder(
      valueListenable: box.listenable(),
      builder: (context, value, child) {
        return value.isEmpty
            ? Center(
                child: CustomText(
                  label: "Not Data Found",
                  color: Colors.black,
                  fontSize: 20.sp,
                ),
              )
            : ListView.builder(
                itemCount: value.values.length,

                itemBuilder: (context, index) {
                  Iterable<Posts> posts = value.values.toList().reversed;
                  var post = posts.toList()[index];

                  return Container(
                    margin: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: .circular(20),
                    ),
                    child: ListTile(
                      leading: CustomText(
                        label: post.id.toString(),
                        color: Colors.black,
                        fontSize: 15.spMin,
                      ),
                      title: CustomText(
                        textAlign: .start,
                        maxLines: 1,
                        label: post.title ?? "",
                        color: Colors.black,
                        fontSize: 15.spMin,
                      ),
                      // subtitle: CustomText(
                      //   textAlign: .start,
                      //
                      //   label: post.body ?? "",
                      //   color: Colors.black,
                      //   maxLines: 1,
                      //   fontSize: 15.spMin,
                      // ),
                    ),
                  );
                },
              );
      },
    );
  }
}
