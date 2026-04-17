import 'dart:convert';

import 'package:hive_ce/hive.dart';
part 'Posts.g.dart';
Posts postsFromJson(String str) => Posts.fromJson(json.decode(str));

String postsToJson(Posts data) => json.encode(data.toJson());

@HiveType(typeId: 0)
class Posts extends HiveObject {
  Posts({int? userId, int? id, String? title, String? body}) {
    _userId = userId;
    _id = id;
    _title = title;
    _body = body;
  }

  Posts.fromJson(dynamic json) {
    _userId = json['userId'];
    _id = json['id'];
    _title = json['title'];
    _body = json['body'];
  }

  @HiveField(0)
  int? _userId;
  @HiveField(1)
  int? _id;
  @HiveField(2)
  String? _title;
  @HiveField(3)
  String? _body;

  int? get userId => _userId;

  int? get id => _id;

  String? get title => _title;

  String? get body => _body;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['userId'] = _userId;
    map['id'] = _id;
    map['title'] = _title;
    map['body'] = _body;
    return map;
  }
}
