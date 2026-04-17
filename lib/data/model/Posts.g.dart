// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Posts.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PostsAdapter extends TypeAdapter<Posts> {
  @override
  final typeId = 0;

  @override
  Posts read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Posts()
      .._userId = (fields[0] as num?)?.toInt()
      .._id = (fields[1] as num?)?.toInt()
      .._title = fields[2] as String?
      .._body = fields[3] as String?;
  }

  @override
  void write(BinaryWriter writer, Posts obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj._userId)
      ..writeByte(1)
      ..write(obj._id)
      ..writeByte(2)
      ..write(obj._title)
      ..writeByte(3)
      ..write(obj._body);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
