import 'Reactions.dart';
import 'dart:convert';

Post postFromJson(String str) => Post.fromJson(json.decode(str));
String postToJson(Post data) => json.encode(data.toJson());
class Post {
  Post({
      int? id, 
      String? title, 
      String? body, 
      List<String>? tags, 
      Reactions? reactions, 
      int? views, 
      int? userId,}){
    _id = id;
    _title = title;
    _body = body;
    _tags = tags;
    _reactions = reactions;
    _views = views;
    _userId = userId;
}

  Post.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _body = json['body'];
    _tags = json['tags'] != null ? json['tags'].cast<String>() : [];
    _reactions = json['reactions'] != null ? Reactions.fromJson(json['reactions']) : null;
    _views = json['views'];
    _userId = json['userId'];
  }
  int? _id;
  String? _title;
  String? _body;
  List<String>? _tags;
  Reactions? _reactions;
  int? _views;
  int? _userId;
Post copyWith({  int? id,
  String? title,
  String? body,
  List<String>? tags,
  Reactions? reactions,
  int? views,
  int? userId,
}) => Post(  id: id ?? _id,
  title: title ?? _title,
  body: body ?? _body,
  tags: tags ?? _tags,
  reactions: reactions ?? _reactions,
  views: views ?? _views,
  userId: userId ?? _userId,
);
  int? get id => _id;
  String? get title => _title;
  String? get body => _body;
  List<String>? get tags => _tags;
  Reactions? get reactions => _reactions;
  int? get views => _views;
  int? get userId => _userId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['body'] = _body;
    map['tags'] = _tags;
    if (_reactions != null) {
      map['reactions'] = _reactions?.toJson();
    }
    map['views'] = _views;
    map['userId'] = _userId;
    return map;
  }

}