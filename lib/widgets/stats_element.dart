import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:sleep/model/SleepScheduleData.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:sleep/providers/bottom_nav_provider.dart';
import 'package:sleep/providers/onboarding_provider.dart';
import 'package:sleep/providers/table_calendar_provider.dart';

class StatsElement extends StatelessWidget {
  SleepScheduleData sleepScheduleData;
  StatsElement({Key? key,required this.sleepScheduleData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        print(sleepScheduleData.diffHour);
        print(sleepScheduleData.diffMin);
        context.read<BottomNavProvider>().setPage(1);
        context.read<TableCalendarProvider>().setDate(sleepScheduleData.dateTime);
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 100,
        decoration: BoxDecoration(
          color: HexColor("#222222"),
          borderRadius: BorderRadius.circular(10)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            Text(DateFormat("dd MMM yy").format(sleepScheduleData.dateTime),
            style: GoogleFonts.inter(
              fontSize: 14,
              color: HexColor("#D16835"),
              fontWeight: FontWeight.bold
            ),

            ),
            Container(
              height: MediaQuery.of(context).size.height*0.13,
              padding: EdgeInsets.only(top: 8,bottom: 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  timeBlock(

                  TimeOfDay(hour: sleepScheduleData.sleepHour, minute: sleepScheduleData.sleepMin)

                  , "images/sleep_schedule/sleeping.svg",context),

                  timeBlock(
                      TimeOfDay(hour: sleepScheduleData.wakeUpHour, minute: sleepScheduleData.wakeUpMin)
                      ,"images/sleep_schedule/wakeup.svg",context),

                ],
              ),
            ),
            Stack(
              alignment: Alignment.center,

              children: [
                Center(
                  child: Transform.rotate(

                    angle: -(pi/4),
                    child: CircularPercentIndicator(

                      backgroundColor: HexColor("#D16835").withOpacity(0.2),
                      radius:  MediaQuery.of(context).size.width*0.12,
                      circularStrokeCap: CircularStrokeCap.round,
                      percent: 0.75,
                      lineWidth: 5,

                      progressColor: HexColor("#D16835"),
                    ),
                  ),
                ),

                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                      text:

                      (timeDiff(

                          TimeOfDay(hour: sleepScheduleData.wakeUpHour, minute: sleepScheduleData.wakeUpMin),

                          TimeOfDay(hour: sleepScheduleData.sleepHour, minute: sleepScheduleData.sleepMin)

                      ).hour).toString()
                          +":"
                          +timeDiff(
                          TimeOfDay(hour: sleepScheduleData.wakeUpHour, minute: sleepScheduleData.wakeUpMin),

                          TimeOfDay(hour: sleepScheduleData.sleepHour, minute: sleepScheduleData.sleepMin)
                      )
                          .minute.toString().padLeft(2,'0')



                      ,
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: HexColor("#DADADA"),

                      ),
                      children: [
                        TextSpan(
                            text: "\nhours of sleep",
                            style: GoogleFonts.inter(
                                color: HexColor("#D16835"),
                                fontSize: 8,
                                fontWeight:FontWeight.w500
                            )
                        )
                      ]
                  ),
                )

              ],
            )



          ],
        ),


      ),
    );
  }
  Widget timeBlock(TimeOfDay time,String img,BuildContext context)=>Row(
    children: [
      SvgPicture.asset(img,width: 20,height: 20),
      SizedBox(width: 10,),
      Text(
        MaterialLocalizations.of(context).formatTimeOfDay(time),
        textHeightBehavior: TextHeightBehavior(),
        style: GoogleFonts.inter(
          fontWeight: FontWeight.w500,
          fontSize: 14,

          height: 2,
          shadows: [
            Shadow(
                color: HexColor("#DADADA"),
                offset: Offset(0, -5))
          ],
          color: Colors.transparent,
          decorationThickness: 3,
          decoration: TextDecoration.underline,
          decorationColor: HexColor("#DF8D2E"),


        ),
      ),
    ],
  );

  TimeOfDay timeDiff(TimeOfDay one, TimeOfDay two){


    var minutes = (one.hour * 60 + one.minute) - (two.hour * 60 + two.minute);

    if(minutes<0){
      minutes=(24*60)+minutes;
    }

    return TimeOfDay(hour: (minutes ~/ 60), minute: minutes % 60);



  }
}
