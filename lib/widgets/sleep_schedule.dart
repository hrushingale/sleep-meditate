import 'dart:math';

import 'package:day_night_time_picker/day_night_time_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import 'package:provider/provider.dart';
import 'package:sleep/model/SleepJournalData.dart';
import 'package:sleep/providers/table_calendar_provider.dart';
import 'package:sleep/providers/time_provider.dart';

class SleepSchedule extends StatefulWidget {

  int defaultSleep;

  SleepSchedule({Key? key,required this.defaultSleep}) : super(key: key);

  @override
  State<SleepSchedule> createState() => _SleepScheduleState();
}

class _SleepScheduleState extends State<SleepSchedule> {


  TimeOfDay timeDiff(TimeOfDay one, TimeOfDay two){


      var minutes = (one.hour * 60 + one.minute) - (two.hour * 60 + two.minute);

      if(minutes<0){
        minutes=(24*60)+minutes;
      }

      return TimeOfDay(hour: (minutes ~/ 60), minute: minutes % 60);



  }

  @override
  Widget build(BuildContext context) {

    var wakeUpTime=context.watch<TableCalendarProvider>().wakeUpTime;
    var sleepTime=context.watch<TableCalendarProvider>().sleepTime;
    var defaultWake=context.watch<TableCalendarProvider>().generalWakeUpTime;
    var defaultSleep=context.watch<TableCalendarProvider>().generalSleepTime;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.transparent,
        border: Border.all(color: HexColor("#D16835"),width: 2)

      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Text((widget.defaultSleep==0)?"Sleep schedule":"Default sleep schedule",
            style: GoogleFonts.inter(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: HexColor("#DADADA")
            ),
          ),

          (sleepTime!=null&&wakeUpTime!=null)?Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: [
              Container(
                height: MediaQuery.of(context).size.height*0.18,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    GestureDetector(

                        onTap: () {
                          if(widget.defaultSleep==0){
                            context.read<TableCalendarProvider>().updateSleepTime(context,sleepTime);
                          }
                          else{
                            context.read<TableCalendarProvider>().updateDefaultSleepTime(context,defaultSleep);

                          }





                        },

                        child: timeBlock((widget.defaultSleep==0)?sleepTime:defaultSleep, "images/sleep_schedule/sleeping.svg",context)


                    ),
                    SizedBox(height: MediaQuery.of(context).size.height*0.05,),

                    GestureDetector(
                        onTap: (){
                          if(widget.defaultSleep==0){

                            context.read<TableCalendarProvider>().updateWakeTime(context,wakeUpTime);
                          }
                          else{
                            context.read<TableCalendarProvider>().updateDefaultWakeTime(context,defaultWake);

                          }



                        },

                        child: timeBlock((widget.defaultSleep==0)?wakeUpTime:defaultWake, "images/sleep_schedule/wakeup.svg",context)

                    ),

                  ],
                ),
              ),
              Stack(
                alignment: Alignment.center,

                children: [
                  Transform.rotate(
                    angle: -(pi/4),
                    child: CircularPercentIndicator(

                      backgroundColor: HexColor("#D16835").withOpacity(0.2),
                      radius:  MediaQuery.of(context).size.width*0.18,
                      circularStrokeCap: CircularStrokeCap.round,
                      percent: 0.75,
                      lineWidth: 6,
                      progressColor: HexColor("#D16835"),
                    ),
                  ),

                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text:
                      (widget.defaultSleep==0)?
                      (timeDiff(wakeUpTime, sleepTime).hour).toString()
                          +":"
                          +timeDiff(wakeUpTime, sleepTime).minute.toString().padLeft(2,'0')
                         :
                      (timeDiff(defaultWake, defaultSleep).hour).toString()
                          +":"
                          +timeDiff(defaultWake, defaultSleep).minute.toString().padLeft(2,'0')



                        ,
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                        color: HexColor("#DADADA"),

                      ),
                      children: [
                        TextSpan(
                          text: "\nhours of sleep",
                          style: GoogleFonts.inter(
                            color: HexColor("#D16835"),
                            fontSize: 11,
                            fontWeight:FontWeight.w500
                          )
                        )
                      ]
                    ),
                  )

                ],
              )


            ],


          ):Center(child: CircularProgressIndicator(color: HexColor("#D16835"),),),

          SizedBox(height: 10,),

        ],


      ),


    );
  }

  Widget timeBlock(TimeOfDay time,String img,BuildContext context)=>Row(
    children: [
      SvgPicture.asset(img,width: 25,height: 25,),
      SizedBox(width: 10,),
      Text(
        MaterialLocalizations.of(context).formatTimeOfDay(time),
        textHeightBehavior: TextHeightBehavior(),
        style: GoogleFonts.inter(
          fontWeight: FontWeight.w600,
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
}
