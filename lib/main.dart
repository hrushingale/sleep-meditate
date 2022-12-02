import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:sleep/model/MusicFile.dart';
import 'package:sleep/model/SleepScheduleData.dart';
import 'package:sleep/providers/bottom_nav_provider.dart';
import 'package:sleep/providers/music_player_provider.dart';
import 'package:sleep/providers/onboarding_provider.dart';
import 'package:sleep/providers/settings_provider.dart';
import 'package:sleep/providers/sounds_provider.dart';
import 'package:sleep/providers/table_calendar_provider.dart';
import 'package:sleep/providers/time_provider.dart';
import 'package:sleep/screens/bottom_nav.dart';
import 'package:sleep/screens/onboarding_screen.dart';
import 'package:sleep/screens/time/sleep_time.dart';
import 'package:sleep/screens/time/wake_up_time.dart';

import 'firebase_options.dart';
import 'model/SleepJournalData.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Hive.initFlutter();
  Hive.registerAdapter(SleepJournalDataAdapter());
  Hive.registerAdapter(SleepScheduleDataAdapter());
  Hive.registerAdapter(MusicFileAdapter());

  await Hive.openBox<SleepJournalData>('sleep-journal');
  await Hive.openBox<SleepScheduleData>('sleep-schedule-data');

  await Hive.openBox<MusicFile>('music-file-data');

  await precachePicture(ExactAssetPicture(SvgPicture.svgStringDecoderBuilder, 'images/onboarding/2.svg'), null);
  await precachePicture(ExactAssetPicture(SvgPicture.svgStringDecoderBuilder, 'images/onboarding/1.svg'), null);
  await precachePicture(ExactAssetPicture(SvgPicture.svgStringDecoderBuilder, 'images/app_icon.svg'), null);

  await JustAudioBackground.init(

    androidNotificationChannelId: 'com.ryanheise.bg_demo.channel.audio',
    androidNotificationChannelName: 'Audio playback',
    androidNotificationOngoing: true,

  );

  runApp(const MyApp());
}

StreamController<bool> floatingController=StreamController<bool>.broadcast();
StreamController<bool> refreshController=StreamController<bool>.broadcast();
StreamController<int> statSortController=StreamController<int>.broadcast();
StreamController<DateTime> dateController=StreamController<DateTime>.broadcast();
StreamController<int> animationController=StreamController<int>.broadcast();
StreamController<int> musicFileController=StreamController<int>.broadcast();
StreamController<List<MusicFile>> musicListController=StreamController<List<MusicFile>>.broadcast();

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool permissionGranted=false;

  Future getStoragePermission() async {

    var status=await Permission.storage.status;
    if(!status.isGranted){
      await Permission.storage.request();
    }



  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getStoragePermission();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        primarySwatch: Colors.blue,
        timePickerTheme:
              TimePickerThemeData(

                helpTextStyle:
                GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w600, color: HexColor("#DADADA")),

                backgroundColor: HexColor("#191927"),
                dialTextColor: MaterialStateColor.resolveWith(
                        (states) => states.contains(MaterialState.selected) ?HexColor("#191927") : HexColor("#DADADA") ),

                dialBackgroundColor: HexColor("#4F4F4F"),
                hourMinuteColor: MaterialStateColor.resolveWith((states) =>
                Colors.transparent),
                hourMinuteTextColor: MaterialStateColor.resolveWith(
                        (states) => states.contains(MaterialState.selected) ?HexColor("#D16835") : HexColor("#DADADA") ),
                dialHandColor: HexColor("#D16835"),
                dayPeriodTextColor: MaterialStateColor.resolveWith(
                        (states) => states.contains(MaterialState.selected) ?HexColor("#D16835") : HexColor("#DADADA") ),

                dayPeriodBorderSide: BorderSide(color: Colors.transparent,width: 0),
                dayPeriodColor: Colors.transparent,
                hourMinuteTextStyle: GoogleFonts.roboto(fontSize: 56),
                dayPeriodTextStyle:  GoogleFonts.roboto(fontSize: 12),



              ),
              textButtonTheme: TextButtonThemeData(
                style: ButtonStyle(
                  foregroundColor: MaterialStateColor.resolveWith((states) => HexColor("#D16835")),
                  overlayColor: MaterialStateColor.resolveWith((states) => Colors.deepOrange),
                ),
              ),
      ),





      initialRoute: OnboardingScreen.route,
      onGenerateRoute: (value){
        switch(value.name){

        case OnboardingScreen.route:
        return MaterialPageRoute(

            builder: (context)=>MultiProvider(

              providers: [ChangeNotifierProvider(create: (_)=>OnboardingProvider()),ChangeNotifierProvider(create: (_)=>TimeProvider())],

                child: OnboardingScreen()));

          case SleepTime.route:
            return MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(create: (_)=> TimeProvider() ,
            child: SleepTime()));


          case WakeUpTime.route:
            return MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(create: (_)=> TimeProvider() ,
                child: const WakeUpTime()));

          case BottomNav.route:
            return MaterialPageRoute(builder: (context)=>MultiProvider(
              providers: [
                ChangeNotifierProvider(create: (_)=> BottomNavProvider()),
                ChangeNotifierProvider(create: (_)=> MusicPlayerProvider()),
                ChangeNotifierProvider(create: (_)=> TableCalendarProvider()),
                ChangeNotifierProvider(create: (_)=> TimeProvider()),
                ChangeNotifierProvider(create: (_)=> SettingsProvider()),
                ChangeNotifierProvider(create: (_)=> SoundProvider()),

              ],
              child: BottomNav()
            ));
        }
      },
    );
  }
}

