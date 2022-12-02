
import 'package:hive/hive.dart';

part 'SleepJournalData.g.dart';


@HiveType(typeId: 0)
class SleepJournalData extends HiveObject{

  @HiveField(0)
  late DateTime dateTime;

  @HiveField(1)
  late String notes;

  @HiveField(2)
  late String path;

  @HiveField(3)
  late String type;

  @HiveField(4)
  int min=0;

  @HiveField(5)
  int seconds=0;





}
