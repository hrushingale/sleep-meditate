// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'MusicFile.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MusicFileAdapter extends TypeAdapter<MusicFile> {
  @override
  final int typeId = 3;

  @override
  MusicFile read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MusicFile()
      ..title = fields[0] as String
      ..url = fields[1] as String
      ..img = fields[2] as String
      ..original = fields[3] as String
      ..desc = fields[4] as String
      ..index = fields[5] as int;
  }

  @override
  void write(BinaryWriter writer, MusicFile obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.url)
      ..writeByte(2)
      ..write(obj.img)
      ..writeByte(3)
      ..write(obj.original)
      ..writeByte(4)
      ..write(obj.desc)
      ..writeByte(5)
      ..write(obj.index);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicFileAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
