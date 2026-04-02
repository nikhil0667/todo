import 'dart:convert';

Reactions reactionsFromJson(String str) => Reactions.fromJson(json.decode(str));
String reactionsToJson(Reactions data) => json.encode(data.toJson());
class Reactions {
  Reactions({
      int? likes, 
      int? dislikes,}){
    _likes = likes;
    _dislikes = dislikes;
}

  Reactions.fromJson(dynamic json) {
    _likes = json['likes'];
    _dislikes = json['dislikes'];
  }
  int? _likes;
  int? _dislikes;
Reactions copyWith({  int? likes,
  int? dislikes,
}) => Reactions(  likes: likes ?? _likes,
  dislikes: dislikes ?? _dislikes,
);
  int? get likes => _likes;
  int? get dislikes => _dislikes;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['likes'] = _likes;
    map['dislikes'] = _dislikes;
    return map;
  }

}