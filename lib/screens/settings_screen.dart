import 'package:day_night_time_picker/lib/daynight_timepicker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:sleep/providers/settings_provider.dart';
import 'package:sleep/providers/table_calendar_provider.dart';
import 'package:sleep/screens/image_attribution.dart';
import 'package:sleep/widgets/sleep_schedule.dart';

import '../providers/time_provider.dart';
import '../widgets/settings_row.dart';


class SettingsScreen extends StatelessWidget {
  static const route="/settingsscreen";

  const SettingsScreen({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    var toggle=context.watch<SettingsProvider>().toggle;
    var wakeUpTime=context.watch<TimeProvider>().wakeUpTime;
    var sleepTime=context.watch<TimeProvider>().sleepTime;


    return SafeArea(
      child: Scaffold(
        backgroundColor: HexColor("#191927"),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Settings",
                  style: GoogleFonts.rubik(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.white
                  ),
                ),
                SizedBox(height: 10,),
                Container(
                  height: MediaQuery.of(context).size.height*0.15,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: HexColor("#12121E"),
                  ),

                  child: Row(


                    children: [

                      Padding(
                        padding: const EdgeInsets.only(left: 15,right: 30),
                        child: SvgPicture.asset("images/main_screen/sleep_journal_icon.svg",width: MediaQuery.of(context).size.height*0.1,height: MediaQuery.of(context).size.height*0.1,fit: BoxFit.fitWidth),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(

                            "Sleep App",
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                                color: Colors.white
                            ),
                          ),
                          SizedBox(height: 20,),
                          Text(

                            "Sleep Therapy  |  Journal  |  Sounds",
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 9,
                                color: Colors.white
                            ),
                          ),
                        ],
                      )


                    ],
                  ),
                ),
                SizedBox(height: 20,),
                // Stack(
                //   alignment: Alignment.centerRight,
                //   children:[
                //     SettingsRow(
                //       text: 'Notification',
                //       icon: 'images/settings/bell.svg',
                //     ),
                //     Switch(
                //         value: toggle,
                //         focusColor: HexColor("#DF8D2E"),
                //         activeColor: HexColor("#DF8D2E"),
                //         onChanged: (value){
                //           context.read<SettingsProvider>().setToggle();
                //         })
                //   ] ,
                // ),
                // GestureDetector(
                //   onTap: (){
                //
                //
                //     Navigator.of(context).push(
                //
                //
                //         showPicker(
                //
                //             value: sleepTime,
                //             accentColor: HexColor("#D16835"),
                //             themeData: ThemeData(
                //                 cardColor: HexColor("#222222")
                //             ),
                //
                //             onChange: (value){
                //               // context.read<TimeProvider>().setSleepTime(value);
                //               // context.read<TimeProvider>().onSleepTimeChanged();
                //               //
                //               // print("sleep time added:"+value.toString());
                //             }
                //         )
                //     );
                //
                //     Navigator.of(context).push(showPicker(
                //         value: wakeUpTime,
                //         accentColor: HexColor("#D16835"),
                //         themeData: ThemeData(
                //             cardColor: HexColor("#222222")
                //         ),
                //
                //         onChange: (value){
                //           // context.read<TimeProvider>().setWakeUpTime(value);
                //           // context.read<TimeProvider>().onWakeUpTimeChanged();
                //           //
                //           // print("wake time added:"+value.toString());
                //
                //         }
                //
                //     )
                //     );
                //   },
                //   child: SettingsRow(
                //     text: 'Default Sleep Schedule',
                //     icon: 'images/settings/hotel.svg',
                //   ),
                // ),
                SleepSchedule(defaultSleep: 1),
                SizedBox(height: 10,),
                GestureDetector(
                  onTap: (){
                    context.read<SettingsProvider>().launchInBrowser(Uri(scheme:'https',host: 'play.google.com',path: "/store/apps/details",query: "id=com.example.sleep"));

                  },
                  child: SettingsRow(
                    text: 'Rate app',
                    icon: 'images/settings/rate.svg',
                  ),
                ),
                GestureDetector(
                  onTap: (){

                    context.read<SettingsProvider>().launchInBrowser(Uri(scheme:'https',host: 'www.tokntech.com',path: '/privacy-policy'));
                    // _launchInBrowser(Uri(scheme:'https',host: 'www.tokntech.com',path: '/privacy-policy'));

                  },
                  child: SettingsRow(
                    text: 'Privacy policy',
                    icon: 'images/settings/privacy_policy.svg',
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    context.read<SettingsProvider>().launchEmail();
                  },
                  child: SettingsRow(
                    text: 'Feedback',
                    icon: 'images/settings/feedback.svg',
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    context.read<SettingsProvider>().shareApp();

                  },
                  child: SettingsRow(
                    text: 'Share app',
                    icon: 'images/settings/share.svg',
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChangeNotifierProvider(

                        create: (_)=>SettingsProvider(),
                        child: ImageAttribution())));
                  },
                  child: SettingsRow(
                    text: 'Image attribution',
                    icon: 'images/bottom_nav/image_attr.svg',
                  ),
                ),
                SizedBox(height: 100,)
              ],

            ),
          ),
        ),

      ),
    );
  }
}
