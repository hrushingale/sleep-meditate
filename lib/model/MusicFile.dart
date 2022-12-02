import 'package:hive/hive.dart';
part 'MusicFile.g.dart';


@HiveType(typeId: 3)
class MusicFile extends HiveObject{



  @HiveField(0)
  late String title;

  @HiveField(1)
  late String url;

  @HiveField(2)
  late String img;

  @HiveField(3)
  late String original;

  @HiveField(4)
  late String desc;

  @HiveField(5)
  late int index;









}