
import 'package:hive/hive.dart';
import 'package:sleep/model/MusicFile.dart';
import 'package:sleep/model/SleepScheduleData.dart';

import 'SleepJournalData.dart';


class Boxes{

  static Box<SleepJournalData> getSleepJournal()=>Hive.box('sleep-journal');

  static Box<SleepScheduleData> getSleepSchedule()=>Hive.box('sleep-schedule-data');

  static Box<MusicFile> getMusicFiles()=>Hive.box('music-file-data');

}