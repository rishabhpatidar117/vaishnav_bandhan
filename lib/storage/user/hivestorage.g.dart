// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hivestorage.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserStoredModelAdapter extends TypeAdapter<UserStoredModel> {
  @override
  final int typeId = 0;

  @override
  UserStoredModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserStoredModel(
      name: fields[0] as String,
      mobile: fields[1] as String,
      password: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, UserStoredModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.mobile)
      ..writeByte(2)
      ..write(obj.password);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserStoredModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
