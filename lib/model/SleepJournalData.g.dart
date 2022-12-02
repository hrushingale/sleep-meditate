// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'SleepJournalData.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SleepJournalDataAdapter extends TypeAdapter<SleepJournalData> {
  @override
  final int typeId = 0;

  @override
  SleepJournalData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SleepJournalData()
      ..dateTime = fields[0] as DateTime
      ..notes = fields[1] as String
      ..path = fields[2] as String
      ..type = fields[3] as String
      ..min = fields[4] as int
      ..seconds = fields[5] as int;
  }

  @override
  void write(BinaryWriter writer, SleepJournalData obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.dateTime)
      ..writeByte(1)
      ..write(obj.notes)
      ..writeByte(2)
      ..write(obj.path)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.min)
      ..writeByte(5)
      ..write(obj.seconds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SleepJournalDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
