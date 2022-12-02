

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleep/providers/settings_provider.dart';
import 'package:sleep/providers/sounds_provider.dart';
import 'package:sleep/providers/table_calendar_provider.dart';

import '../screens/bottom_nav.dart';
import 'bottom_nav_provider.dart';
import 'music_player_provider.dart';

class TimeProvider extends ChangeNotifier{



  void addToHive(String key,int timeOfDay) async{

    final box=await Hive.openBox('timeDetails');

    box.put(key, timeOfDay);

    print("$key"+timeOfDay.toString());

    print("great success");

  }

  void onSleepTimeChanged() {
    addToHive('sleepHour', _sleepTime.hour);
    addToHive('sleepMinutes', _sleepTime.minute);
    print("Sleep time DB:"+_sleepTime.toString());
  }

  Future<void> addInitialDate(DateTime dateTime) async {
    final box=await Hive.openBox('timeDetails');

    box.put('initialDate', dateTime);
    print("initial date success");

  }

  void onWakeUpTimeChanged() {
    addToHive('wakeUpHour', _wakeUpTime.hour);
    addToHive('wakeUpMinutes', _wakeUpTime.minute);
    print("WakeUp time DB:"+_wakeUpTime.toString());

  }

  TimeOfDay _wakeUpTime=TimeOfDay(hour: 7, minute: 00);
  TimeOfDay _sleepTime=TimeOfDay(hour: 23, minute: 00);

  TimeOfDay get wakeUpTime=>_wakeUpTime;
  TimeOfDay get sleepTime=>_sleepTime;

  void setWakeUpTime(BuildContext context)async{





    // final TimeOfDay? newTime=await showTimePicker(
    //
    //     context: context,
    //
    //     initialTime: _wakeUpTime,
    //     helpText: "When do you usually wake up?",
    //   builder: ((context, child) {
    //     return Container(
    //       width: MediaQuery.of(context).size.width*0.5,
    //       height: MediaQuery.of(context).size.height*0.7,
    //       color: HexColor("#191927"),
    //       child: child,
    //     );
    //   })
    //
    //
    //
    // );
    final TimeOfDay? newTime=await showDialog(context: context,
        barrierDismissible: false,



        builder: (context)=>Container(

          width: MediaQuery.of(context).size.width*0.2,
          height: MediaQuery.of(context).size.height*0.7,
          color: HexColor("#191927"),

          child: TimePickerDialog(




          initialTime: _wakeUpTime,
          initialEntryMode: TimePickerEntryMode.dialOnly,



          helpText: "When do you usually wake up?"
    ),
        ));





    if(newTime!=null){
      _wakeUpTime=newTime;
      onWakeUpTimeChanged();
    }
    else{
      _wakeUpTime=TimeOfDay(hour: 07, minute: 00);
      onWakeUpTimeChanged();

    }







    print(_wakeUpTime);
  }




  void setSleepTime(BuildContext context)async{

    final TimeOfDay? newTime=await
    showDialog(context: context,

        barrierDismissible: false,



        builder: (context)=>Container(
          width: MediaQuery.of(context).size.width*0.2,
          height: MediaQuery.of(context).size.height*0.7,
          color: HexColor("#191927"),
          child: TimePickerDialog(

              initialTime: _sleepTime,
              initialEntryMode: TimePickerEntryMode.dialOnly,



              helpText: "When do you usually sleep?"
          ),
        ));


    if(newTime!=null){
      _sleepTime=newTime;
      onSleepTimeChanged();
      sharedPrefs();
      Navigator.pop(context);

      Navigator.push(context, MaterialPageRoute(builder: (context)=>MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_)=> BottomNavProvider()),
            ChangeNotifierProvider(create: (_)=> MusicPlayerProvider()),
            ChangeNotifierProvider(create: (_)=> TableCalendarProvider()),
            ChangeNotifierProvider(create: (_)=> TimeProvider()),
            ChangeNotifierProvider(create: (_)=> SettingsProvider()),
            ChangeNotifierProvider(create: (_)=> SoundProvider()),
          ],
          child: BottomNav()
      )));
    }
    else{
      _sleepTime=TimeOfDay(hour: 23, minute: 00);
      onSleepTimeChanged();
      sharedPrefs();

      Navigator.pop(context);
      Navigator.push(context, MaterialPageRoute(builder: (context)=>MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_)=> BottomNavProvider()),
            ChangeNotifierProvider(create: (_)=> MusicPlayerProvider()),
            ChangeNotifierProvider(create: (_)=> TableCalendarProvider()),
            ChangeNotifierProvider(create: (_)=> TimeProvider()),
            ChangeNotifierProvider(create: (_)=> SettingsProvider()),
            ChangeNotifierProvider(create: (_)=> SoundProvider()),
          ],
          child: BottomNav()
      )));

    }



    print(_sleepTime);
  }




  void setWake(TimeOfDay time){
    _wakeUpTime=time;
    notifyListeners();

  }

  void setSleep(TimeOfDay time){
    _sleepTime=time;
    notifyListeners();

  }

  void sharedPrefs() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboardingStatus', true);
  }











}