import 'package:day_night_time_picker/lib/daynight_timepicker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:sleep/providers/time_provider.dart';
import 'package:sleep/screens/bottom_nav.dart';
import 'package:sleep/screens/time/wake_up_time.dart';


class SleepTime extends StatelessWidget {
  static const String route='/sleeptime';

  SleepTime({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var sleepTime=context.watch<TimeProvider>().sleepTime;

    return Scaffold(
      backgroundColor: HexColor("#191927"),
      body: SafeArea(
        child:Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,


              children: [
                // Row(
                //     children: [
                //       IconButton(onPressed: (){
                //
                //         Navigator.pop(context);
                //
                //       }, icon: const Icon(Icons.arrow_back_outlined,color: Colors.white,)),
                //       Text(
                //         "When do you usually sleep?",
                //         style: GoogleFonts.inter(
                //             fontSize: 20,
                //             fontWeight: FontWeight.w600,
                //             color: HexColor("#DADADA")
                //         ),
                //       ),]
                // ),

                //     Expanded(
                //       child: createInlinePicker(
                //
                // value: sleepTime,
                // okText: "",
                // accentColor: HexColor("#D16835"),
                // themeData: ThemeData(
                //   cardColor: HexColor("#141414"),
                //
                //
                //   textButtonTheme: TextButtonThemeData(
                //         style: ButtonStyle(
                //             foregroundColor: MaterialStateProperty.all(HexColor("#141414"))
                //         )
                //   ),
                //   applyElevationOverlayColor: false,
                //   shadowColor: HexColor("#141414")
                // ),
                // elevation: 0,
                //
                // blurredBackground: false,
                // barrierColor: HexColor("#141414"),
                // isOnChangeValueMode: true,
                // barrierDismissible: false,
                // onChange: (value){
                //   context.read<TimeProvider>().setSleepTime(value);
                //
                // },
                // ),
                //     ),
                // Column(
                //   children: [
                //     Container(
                //
                //       height: 48,
                //       width: MediaQuery.of(context).size.width*0.9,
                //       margin: EdgeInsets.only(top: 30),
                //       child: ElevatedButton(onPressed: (){
                //
                //         context.read<TimeProvider>().onSleepTimeChanged();
                //
                //         Navigator.pushNamed(context, WakeUpTime.route);
                //
                //
                //
                //       },
                //         child: Text("Continue",style: GoogleFonts.inter(textStyle: TextStyle(fontSize: 18,color: HexColor("#DADADA"),fontWeight: FontWeight.bold)),),
                //         style: ElevatedButton.styleFrom(
                //             primary: HexColor("#D16835"),
                //
                //             shape: RoundedRectangleBorder(
                //               borderRadius: BorderRadius.circular(5),
                //
                //             )
                //         ),
                //
                //
                //
                //       ),
                //     ),
                //     TextButton(onPressed: (){
                //
                //     }, child: Text("Skip",style: GoogleFonts.inter(color: HexColor("#D16835")),)),
                //   ],
                // )


              ],
            ),
            // Container(
            //
            //
            //   child: Theme(
            //     data:ThemeData(
            //       textButtonTheme: TextButtonThemeData(
            //         style: ButtonStyle(
            //           foregroundColor: MaterialStateColor.resolveWith((states) => HexColor("#D16835")),
            //           overlayColor: MaterialStateColor.resolveWith((states) => Colors.deepOrange),
            //         ),
            //       ),
            //       timePickerTheme: TimePickerThemeData(
            //
            //         backgroundColor: HexColor("#191927"),
            //         dialTextColor: MaterialStateColor.resolveWith(
            //                 (states) => states.contains(MaterialState.selected) ?HexColor("#191927") : HexColor("#DADADA") ),
            //
            //         dialBackgroundColor: HexColor("#4F4F4F"),
            //         hourMinuteColor: MaterialStateColor.resolveWith((states) =>
            //         Colors.transparent),
            //         hourMinuteTextColor: MaterialStateColor.resolveWith(
            //                 (states) => states.contains(MaterialState.selected) ?HexColor("#D16835") : HexColor("#DADADA") ),
            //         dialHandColor: HexColor("#D16835"),
            //         dayPeriodTextColor: MaterialStateColor.resolveWith(
            //                 (states) => states.contains(MaterialState.selected) ?HexColor("#D16835") : HexColor("#DADADA") ),
            //
            //         dayPeriodBorderSide: BorderSide(color: Colors.transparent,width: 0),
            //         dayPeriodColor: Colors.transparent,
            //         hourMinuteTextStyle: GoogleFonts.roboto(fontSize: 56),
            //         dayPeriodTextStyle:  GoogleFonts.roboto(fontSize: 12),
            //
            //
            //
            //       )
            //     ),
            //     child: TimePickerDialog(
            //
            //
            //
            //       initialTime: TimeOfDay.now(),
            //       helpText: "",
            //       cancelText: "Skip".toUpperCase(),
            //       confirmText: "Continue".toUpperCase(),
            //       initialEntryMode: TimePickerEntryMode.dialOnly,
            //
            //
            //
            //
            //
            //
            //
            //     ),
            //   ),
            // ),


          ],
        )

      ),

    );
  }
}
