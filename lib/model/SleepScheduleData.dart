

import 'package:hive/hive.dart';
part 'SleepScheduleData.g.dart';


@HiveType(typeId: 2)
class SleepScheduleData extends HiveObject{
  @HiveField(0)
  late DateTime dateTime;

  @HiveField(1)
  late int wakeUpHour;

  @HiveField(2)
  late int wakeUpMin;

  @HiveField(3)
  late int sleepHour;

  @HiveField(4)
  late int sleepMin;

  @HiveField(5)
  late int diffHour;

  @HiveField(6)
  late int diffMin;


}