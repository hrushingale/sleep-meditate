

import 'dart:async';
import 'dart:io';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:day_night_time_picker/lib/state/time.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sleep/model/Boxes.dart';
import 'package:intl/intl.dart';

import '../model/SleepJournalData.dart';
class JournalProvider extends ChangeNotifier{



  TextEditingController _notes=TextEditingController();
  TextEditingController get notes=>_notes;

  File savePath=File('');

  Duration _duration=Duration.zero;

  bool _editFlag=false;

  bool get editFlag=>_editFlag;

  // DateFormat format=DateFormat('dd-M-yyyy ss');

  List<String> pathFiles=[];

  RecorderController _recorder=RecorderController();

  RecorderController get recorder=>_recorder;

  bool _recordingComplete=false;

  bool get recordingComplete=>_recordingComplete;

  String? path;
  Timer _timer=Timer(Duration.zero, (){});
  int _start = 0;
  void startTimer() {

    const oneSec = const Duration(seconds: 1);
    _timer = new Timer.periodic(
      oneSec,
          (Timer timer) {
        if (_recordingComplete) {

            timer.cancel();

        } else {

            _start++;

        }
      },
    );
  }

  void _getDir() async {
    Directory appDirectory = (await getExternalStorageDirectory())!;
    path = "${appDirectory.path}/${DateTime.now().toString()}.aac";
  }


  void setSleepNote(String note){
    _notes.text=note;
    notifyListeners();
  }

  void setEditFlag(bool value){
    _editFlag=value;
    notifyListeners();
  }


  void addSleepJournal()async{

    final box=Boxes.getSleepJournal();

    final data=SleepJournalData()
    ..dateTime=DateTime.now()
    ..notes=_notes.text
    ..path=""
    ..type="text";

    box.add(data);


  }

  void editSleepJournal(SleepJournalData card)async{
    card.notes=_notes.text;
    card.save();
  }

  void addVoiceJournal(String path)async{
    final box=Boxes.getSleepJournal();

    final data=SleepJournalData()
      ..dateTime=DateTime.now()
      ..path=path
    ..notes=""
    ..type="voice"
    ..min=(_start>60)?_start~/60:0
    ..seconds=(_start%60==0)?0:_start%60
    ;

    box.add(data);


  }

  void saveVoiceNote()async{
    // _getDir();
    print(_start);

    final path=await _recorder.stop();
    final audioFile=File(path!);
    // await audioFile.create();
    // audioFile.writeAsBytes([]);
    pathFiles.add(path);
    print(pathFiles);
    print(audioFile);
    addVoiceJournal(path);
    notifyListeners();
  }

  void recordVoiceNote()async{
    _getDir();
    startTimer();

    await _recorder.record(path);
    notifyListeners();

  }

  void stopVoiceNote()async{

    await _recorder.pause();
    notifyListeners();

  }

  void setRecordingComplete(bool value)async{

    _recordingComplete=value;
    notifyListeners();


  }

  void deleteRecording(BuildContext context)async{
    Navigator.pop(context);
  }

  void resetRecording(){
    _recorder.reset();

  }





}