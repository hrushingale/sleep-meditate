import 'package:day_night_time_picker/lib/daynight_timepicker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:sleep/providers/time_provider.dart';
import 'package:sleep/screens/bottom_nav.dart';


class WakeUpTime extends StatelessWidget {
  static const String route='/wakeuptime';

  const WakeUpTime({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var wakeUpTime=context.watch<TimeProvider>().wakeUpTime;



    return Scaffold(
      backgroundColor: HexColor("#141414"),
      body: SafeArea(
        child: Column(
          children: [
            Container(


                child: Row(
                    children: [
                      IconButton(onPressed: (){


                        Navigator.pop(context);

                      }, icon: const Icon(Icons.arrow_back_outlined,color: Colors.white,)),


                      Text(
                        "When do you usually wake up?",



                        style: GoogleFonts.inter(

                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: HexColor("#DADADA")


                        ),

                      ),]
                )






            ),



            Expanded(
              child: createInlinePicker(

                value: wakeUpTime,
                okText: "",
                accentColor: HexColor("#D16835"),
                themeData: ThemeData(
                    cardColor: HexColor("#141414"),


                    textButtonTheme: TextButtonThemeData(
                        style: ButtonStyle(
                            foregroundColor: MaterialStateProperty.all(HexColor("#141414"))
                        )
                    ),
                    applyElevationOverlayColor: false,
                    shadowColor: HexColor("#141414")
                ),
                elevation: 0,

                blurredBackground: false,
                barrierColor: HexColor("#141414"),
                isOnChangeValueMode: true,
                barrierDismissible: false,
                onChange: (value){
                  // context.read<TimeProvider>().setWakeUpTime(value);

                },
              ),
            ),




            Container(

              height: 48,
              width: MediaQuery.of(context).size.width*0.9,

              child: ElevatedButton(onPressed: (){
                context.read<TimeProvider>().onWakeUpTimeChanged();

                context.read<TimeProvider>().sharedPrefs();
                Navigator.pushNamed(context, BottomNav.route);
                context.read<TimeProvider>().addInitialDate(DateTime.now().subtract(Duration(days: 1)));


              },
                child: Text("Continue",style: GoogleFonts.inter(textStyle: TextStyle(fontSize: 18,color: HexColor("#DADADA"),fontWeight: FontWeight.bold)),),
                style: ElevatedButton.styleFrom(
                    primary: HexColor("#D16835"),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),

                    )
                ),



              ),
            ),
            TextButton(onPressed: (){

            }, child: Text("Skip",style: GoogleFonts.inter(color: HexColor("#D16835")),)),
          ],
        ),
      ),

    );
  }
}
