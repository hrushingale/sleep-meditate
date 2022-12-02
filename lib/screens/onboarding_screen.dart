
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:sleep/providers/onboarding_provider.dart';
import 'package:sleep/providers/sounds_provider.dart';
import 'package:sleep/screens/time/sleep_time.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../providers/bottom_nav_provider.dart';
import '../providers/music_player_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/table_calendar_provider.dart';
import '../providers/time_provider.dart';
import '../widgets/onboarding_image.dart';
import 'bottom_nav.dart';
import 'package:provider/provider.dart';



class OnboardingScreen extends StatelessWidget {
  static const route='/onboarding';

  OnboardingScreen({Key? key}) : super(key: key);


  PageController pageController=PageController(initialPage: 0);


  Future fetchPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final onboardingStatus = prefs.getBool('onboardingStatus')??false;
    return onboardingStatus;
  }




  @override
  Widget build(BuildContext context) {
    var page=context.watch<OnboardingProvider>().getPage;
    return FutureBuilder(
      future: fetchPrefs(),
      builder: (BuildContext context,AsyncSnapshot<dynamic> snapshot){
        if(snapshot.hasData){
          return (snapshot.data==false)?Scaffold(
            backgroundColor: HexColor("#191927"),
            body: Column(
              children: [
                Expanded(
                  child: PageView(
                    onPageChanged: (index){

                      context.read<OnboardingProvider>().setPage(index);

                    },
                    controller: pageController,
                    children: [
                      OnboardingImage(
                        url: 'images/onboarding/1.svg',
                        text1: 'Improve sleep quality',
                        text2: 'with relaxing music, sleep stories and ambient sounds', Svg: true,
                      ),
                      OnboardingImage(
                        url: 'images/onboarding/2.svg',
                        text1: 'Based on sleep science',
                        text2: 'uses Cognitive Behavioral Therapy techniques for better sleep', Svg: true,
                      ),
                      OnboardingImage(
                        url: 'images/onboarding/3.png',
                        text1: 'Track your sleeping habits',
                        text2: 'with in-built sleep journal or voice journal tool to track your sleep', Svg: false,
                      ),

                    ],

                  ),
                ),
                // SizedBox(height: MediaQuery.of(context).size.height*0.1,),
                SmoothPageIndicator(
                  controller: pageController,
                  count: 3,


                  effect: ExpandingDotsEffect(
                      spacing: 10,
                      activeDotColor: HexColor("#DF8D2E"),
                      expansionFactor: 5,

                      dotHeight: 8,
                      dotWidth: 8
                  ),

                  onDotClicked: (index)=>pageController.animateToPage(index, duration: const Duration(milliseconds: 500), curve:  Curves.easeInOut),
                ),
                const SizedBox(height: 40,),
                Container(
                    height: 48,
                    width: MediaQuery.of(context).size.width*0.9,
                    child: (page!=2)?ElevatedButton(
                      onPressed: (){
                        pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
                      },
                      style: ElevatedButton.styleFrom(
                          primary: HexColor("#D16835"),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),

                          )
                      ),
                      child: Text("Continue",style: GoogleFonts.inter(textStyle: TextStyle(fontSize: 18,color: HexColor("#474747"),fontWeight: FontWeight.w600)),),


                    ):ElevatedButton(
                      onPressed: (){
                        // Navigator.pushNamed(context, SleepTime.route);
                        context.read<TimeProvider>().setSleepTime(context,);

                        context.read<TimeProvider>().setWakeUpTime(context);
                        context.read<TimeProvider>().addInitialDate(DateTime.now());




                      },
                      child: Text("Get Started",style: GoogleFonts.inter(textStyle:  TextStyle(fontSize: 18,color: HexColor("#474747"),fontWeight: FontWeight.w600)),),
                      style: ElevatedButton.styleFrom(
                          primary: HexColor("#D16835"),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),

                          )
                      ),
                    )
                ),


                (page!=2)?TextButton(onPressed: (){

                  pageController.jumpToPage(2);
                }, child: Text("Skip",style: GoogleFonts.inter(color: HexColor("#D16835")),)):TextButton(onPressed: (){


                }, child: Text(""))
              ],
            ),




          ):MultiProvider(
              providers: [
                ChangeNotifierProvider(create: (_)=> BottomNavProvider()),
                ChangeNotifierProvider(create: (_)=> MusicPlayerProvider()),
                ChangeNotifierProvider(create: (_)=> TableCalendarProvider()),
                ChangeNotifierProvider(create: (_)=> TimeProvider()),
                ChangeNotifierProvider(create: (_)=> SettingsProvider()),
                ChangeNotifierProvider(create: (_)=> SoundProvider()),
              ],
              child: BottomNav()
          );
        }
        else{
          return Center(child: CircularProgressIndicator());
        }


      },

    );
  }
}
