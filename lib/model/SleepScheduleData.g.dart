// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'SleepScheduleData.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SleepScheduleDataAdapter extends TypeAdapter<SleepScheduleData> {
  @override
  final int typeId = 2;

  @override
  SleepScheduleData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SleepScheduleData()
      ..dateTime = fields[0] as DateTime
      ..wakeUpHour = fields[1] as int
      ..wakeUpMin = fields[2] as int
      ..sleepHour = fields[3] as int
      ..sleepMin = fields[4] as int
      ..diffHour = fields[5] as int
      ..diffMin = fields[6] as int;
  }

  @override
  void write(BinaryWriter writer, SleepScheduleData obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.dateTime)
      ..writeByte(1)
      ..write(obj.wakeUpHour)
      ..writeByte(2)
      ..write(obj.wakeUpMin)
      ..writeByte(3)
      ..write(obj.sleepHour)
      ..writeByte(4)
      ..write(obj.sleepMin)
      ..writeByte(5)
      ..write(obj.diffHour)
      ..writeByte(6)
      ..write(obj.diffMin);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SleepScheduleDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
