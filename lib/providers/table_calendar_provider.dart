
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:sleep/model/Boxes.dart';
import 'package:sleep/model/SleepScheduleData.dart';
import 'package:table_calendar/table_calendar.dart';

class TableCalendarProvider extends ChangeNotifier{

  DateTime _initialDate=DateTime.now();
  DateTime _chosenDate=DateTime.now();
  CalendarFormat _calendarFormat=CalendarFormat.week;



  int _temp=1;

  TableCalendarProvider(){

    // getInitialDate();
    getDefaultTime();
    addSleepSchedule();
    // setDate(DateTime.now());
  }



  int get temp=>_temp;

  void setTemp(int value){
    _temp=value;
    notifyListeners();
  }




  bool _showAdd=true;

  bool get showAdd=>_showAdd;

  void setShowAdd(bool value){
    _showAdd=value;
    notifyListeners();
  }




  DateTime get initialDate=>_initialDate;

  DateTime get chosenDate=>_chosenDate;

  CalendarFormat get calendarFormat=>_calendarFormat;

  // Future<void> getInitialDate() async {
  //
  //     // final box=await Hive.openBox('timeDetails');
  //     //
  //     // _initialDate=box.get('initialDate');
  //     // // setDate(DateTime.now());
  //     // print("initial date fetched");
  //     // // notifyListeners();
  //
  //
  // }

  TimeOfDay generalSleepTime=TimeOfDay(hour: 23, minute: 00);
  TimeOfDay generalWakeUpTime=TimeOfDay(hour: 07, minute: 00);
  TimeOfDay? _sleepTime;
  TimeOfDay? _wakeUpTime;

  TimeOfDay? get sleepTime=>_sleepTime;
  TimeOfDay? get wakeUpTime=>_wakeUpTime;

  TimeOfDay timeDiff(TimeOfDay one, TimeOfDay two){


    var minutes = (one.hour * 60 + one.minute) - (two.hour * 60 + two.minute);

    if(minutes<0){
      minutes=(24*60)+minutes;
    }

    return TimeOfDay(hour: (minutes ~/ 60), minute: minutes % 60);



  }

  void getDefaultTime()async{
    final timeBox=await Hive.openBox('timeDetails');

    generalSleepTime=TimeOfDay(hour: timeBox.get('sleepHour'), minute: timeBox.get('sleepMinutes'));
    generalWakeUpTime=TimeOfDay(hour: timeBox.get('wakeUpHour'), minute: timeBox.get('wakeUpMinutes'));
    // _chosenDate=DateTime.now();

    notifyListeners();


  }

  void addSleepSchedule() async{

    final timeBox=await Hive.openBox('timeDetails');

    generalSleepTime=TimeOfDay(hour: timeBox.get('sleepHour'), minute: timeBox.get('sleepMinutes'));
    generalWakeUpTime=TimeOfDay(hour: timeBox.get('wakeUpHour'), minute: timeBox.get('wakeUpMinutes'));

    print("fetch sleep time:"+generalSleepTime.toString());
    print("fetch wake up time:"+generalWakeUpTime.toString());



    final box=Boxes.getSleepSchedule();
    final key="${_chosenDate.day}-${_chosenDate.month}-${_chosenDate.year}";

    final SleepScheduleData scheduleData=SleepScheduleData()
    ..dateTime=_chosenDate
    ..sleepHour=generalSleepTime.hour
    ..sleepMin=generalSleepTime.minute
    ..wakeUpHour=generalWakeUpTime.hour
    ..wakeUpMin=generalWakeUpTime.minute
    ..diffHour=timeDiff(TimeOfDay(hour: generalWakeUpTime.hour, minute: generalWakeUpTime.minute), TimeOfDay(hour: generalSleepTime.hour, minute: generalSleepTime.minute)).hour
    ..diffMin=timeDiff(TimeOfDay(hour: generalWakeUpTime.hour, minute: generalWakeUpTime.minute), TimeOfDay(hour: generalSleepTime.hour, minute: generalSleepTime.minute)).minute;

    if(box.containsKey(key)){
      print("present");


      SleepScheduleData? tempData=box.get(key);

      if(tempData!.dateTime.isAfter(DateTime.now())){
        box.put(key,scheduleData);

      }
      else{
        print("this is before today's data");
      }


    }
    else{
      box.put(key,scheduleData);


      print("new entry added");
    }
    getTimings();


  }
  void getTimings(){
    final box=Boxes.getSleepSchedule();
    final key="${_chosenDate.day}-${_chosenDate.month}-${_chosenDate.year}";
    SleepScheduleData? sleepScheduleData=box.get(key);

    setWakeUpTime(
        TimeOfDay(hour: sleepScheduleData!.wakeUpHour, minute: sleepScheduleData.wakeUpMin)
    );
    setSleepTime(
        TimeOfDay(hour: sleepScheduleData.sleepHour, minute: sleepScheduleData.sleepMin)
    );
  }

  void setSleepTime(TimeOfDay time){

    _sleepTime=time;
    notifyListeners();

  }
  void setWakeUpTime(TimeOfDay time){
    _wakeUpTime=time;
    notifyListeners();

  }

  void setDate(DateTime value){
    _chosenDate=value;
    addSleepSchedule();
    notifyListeners();
  }

  void setCalendarFormat(CalendarFormat format){
    _calendarFormat=format;
    notifyListeners();

  }
  void updateWakeTime(BuildContext context,TimeOfDay wake)async{
    final TimeOfDay? newTime=await showTimePicker(
        context: context,
        initialTime: wake,
        helpText: "Wake Up Time"
    );

    if(newTime!=null){
      _wakeUpTime=newTime;
      onWakeUpTimeChanged(newTime);
      notifyListeners();

    }
    else{


    }

  }

  void updateDefaultWakeTime(BuildContext context,TimeOfDay wake)async{
    final TimeOfDay? newTime=await showTimePicker(
        context: context,
        initialTime: wake,
        helpText: "Default Wake Up Time"
    );

    if(newTime!=null){
      generalWakeUpTime=newTime;
      addToHive('wakeUpHour', generalWakeUpTime.hour);
      addToHive('wakeUpMinutes', generalWakeUpTime.minute);
      notifyListeners();

    }
    else{


    }

  }

  void updateDefaultSleepTime(BuildContext context,TimeOfDay sleep)async{
    final TimeOfDay? newTime=await showTimePicker(
        context: context,
        initialTime: sleep,
        helpText: "Default Sleep Time"
    );

    if(newTime!=null){
      generalSleepTime=newTime;
      addToHive('sleepHour', generalSleepTime.hour);
      addToHive('sleepMinutes', generalSleepTime.minute);
      notifyListeners();

    }
    else{


    }

  }
  void addToHive(String key,int timeOfDay) async{

    final box=await Hive.openBox('timeDetails');

    box.put(key, timeOfDay);

    print("$key"+timeOfDay.toString());

    print("great success");

  }
  void onWakeUpTimeChanged(TimeOfDay timeOfDay) {
    // addToHive('wakeUpHour', _wakeUpTime.hour);
    // addToHive('wakeUpMinutes', _wakeUpTime.minute);
    final box=Boxes.getSleepSchedule();
    DateTime today=DateTime.now();
    final key="${today.day}-${today.month}-${today.year}";
    final SleepScheduleData scheduleData=SleepScheduleData()
      ..dateTime=today
      ..sleepHour=_sleepTime!.hour
      ..sleepMin=_sleepTime!.minute
      ..wakeUpHour=timeOfDay.hour
      ..wakeUpMin=timeOfDay.minute
      ..diffHour=timeDiff(timeOfDay,_sleepTime!).hour
      ..diffMin=timeDiff(timeOfDay,_sleepTime!).minute;

    print("wake time changed diffHr:"+scheduleData.diffHour.toString()+" diffMin:"+scheduleData.diffMin.toString());

    box.put(key,scheduleData);
    _chosenDate=today;
    print("WakeUp time DB:"+_wakeUpTime.toString());

  }
  void onSleepTimeChanged(TimeOfDay timeOfDay) {
    // addToHive('sleepHour', _sleepTime.hour);
    // addToHive('sleepMinutes', _sleepTime.minute);
    final box=Boxes.getSleepSchedule();
    DateTime today=DateTime.now();
    final key="${today.day}-${today.month}-${today.year}";
    final SleepScheduleData scheduleData=SleepScheduleData()
      ..dateTime=today
      ..sleepHour=timeOfDay.hour
      ..sleepMin=timeOfDay.minute
      ..wakeUpHour=_wakeUpTime!.hour
      ..wakeUpMin=_wakeUpTime!.minute
      ..diffHour=timeDiff(_wakeUpTime!,timeOfDay).hour
      ..diffMin=timeDiff(_wakeUpTime!,timeOfDay).minute;

    print("sleep time changed diffHr:"+scheduleData.diffHour.toString()+" diffMin:"+scheduleData.diffMin.toString());


    box.put(key,scheduleData);
    _chosenDate=today;
    print("Sleep time DB:"+_sleepTime.toString());
  }

  void updateSleepTime(BuildContext context,TimeOfDay sleep)async{
    final TimeOfDay? newTime=await showTimePicker(
        context: context,
        initialTime: sleep,
      helpText: "Sleep Time"
    );

    if(newTime!=null){
      _sleepTime=newTime;
      onSleepTimeChanged(newTime);
      notifyListeners();
    }
    else{


    }
  }

  // void updateTime()async{
  //
  //   final box=Boxes.getSleepSchedule();
  //   DateTime today=DateTime.now();
  //   final key="${today.day}-${today.month}-${today.year}";
  //   final SleepScheduleData scheduleData=SleepScheduleData()
  //     ..dateTime=today
  //     ..sleepHour=_sleepTime.hour
  //     ..sleepMin=_sleepTime.minute
  //     ..wakeUpHour=_wakeUpTime.hour
  //     ..wakeUpMin=_wakeUpTime.minute
  //     ..diffHour=timeDiff(TimeOfDay(hour: _wakeUpTime.hour, minute: _wakeUpTime.minute), TimeOfDay(hour: _sleepTime.hour, minute: _sleepTime.minute)).hour
  //     ..diffMin=timeDiff(TimeOfDay(hour: _wakeUpTime.hour, minute: _wakeUpTime.minute), TimeOfDay(hour: _sleepTime.hour, minute: _sleepTime.minute)).minute;
  //
  //
  //   box.put(key,scheduleData);
  //   _chosenDate=today;
  //
  // }







}