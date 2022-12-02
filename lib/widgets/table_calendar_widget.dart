
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:sleep/providers/table_calendar_provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../main.dart';


class TableCalendarWidget extends StatefulWidget {


  TableCalendarWidget({Key? key}) : super(key: key);

  @override
  State<TableCalendarWidget> createState() => _TableCalendarWidgetState();
}

class _TableCalendarWidgetState extends State<TableCalendarWidget> {

  DateFormat day=DateFormat('EEEE');
  final calendarDateFormat=DateFormat('MMM yyyy');



  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    getInitialDate();

  }



  DateTime? initialDate;


  Future<void> getInitialDate() async {

      final box=await Hive.openBox('timeDetails');
      setState(() {

        initialDate=box.get('initialDate');
      });




  }






  @override
  Widget build(BuildContext context) {

    var chosenDate=context.watch<TableCalendarProvider>().chosenDate;
    var calendarFormat=context.watch<TableCalendarProvider>().calendarFormat;



    print("chosen date:"+chosenDate.toString());

    return (initialDate!=null)?Column(
      children: [
        Stack(
            children:[

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(bottomRight: Radius.circular(20),bottomLeft: Radius.circular(20)),
                  border: Border.all(color: HexColor("#D16835")),

                  gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        HexColor("#D16835").withOpacity(0.21),
                        HexColor("#D16835").withOpacity(0.1),

                      ]
                  ),

                ),
                child: (initialDate!=null)?TableCalendar(


                  focusedDay: chosenDate,
                  firstDay: initialDate!,

                  lastDay: DateTime(2032,12,31),
                  calendarFormat: calendarFormat,
                  onHeaderTapped: (value){

                    if(calendarFormat!=CalendarFormat.week){
                      context.read<TableCalendarProvider>().setCalendarFormat(CalendarFormat.week);
                    }
                    else{
                      context.read<TableCalendarProvider>().setCalendarFormat(CalendarFormat.month);
                    }


                  },


                  headerStyle: HeaderStyle(

                      titleCentered: true,
                      formatButtonVisible: false,
                      titleTextStyle: GoogleFonts.inter(
                        textStyle: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: HexColor("#D16835"),
                        ),
                      ),
                      titleTextFormatter: (date,locale){
                        return calendarDateFormat.format(date);
                      },
                      leftChevronIcon: Icon(
                        CupertinoIcons.left_chevron,
                        color: HexColor("#D16835"),
                        size: 16,
                      ),

                      leftChevronPadding: const EdgeInsets.only(left: 5),
                      rightChevronIcon: Icon(
                        CupertinoIcons.right_chevron,
                        color: HexColor("#D16835"),
                        size: 16,
                      ),
                      headerPadding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.width*0.01,right: MediaQuery.of(context).size.width*0.45,top: 7,bottom: 7),
                      rightChevronPadding: const EdgeInsets.only(right: 30)
                  ),
                  daysOfWeekStyle: DaysOfWeekStyle(


                    weekendStyle: GoogleFonts.inter(

                        textStyle: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: HexColor("#D16835"),
                        )
                    ),
                    weekdayStyle:  GoogleFonts.inter(
                        textStyle: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: HexColor("#D16835"),
                        )
                    ),
                  ),
                  calendarStyle: CalendarStyle(
                    cellMargin: const EdgeInsets.all(3),

                    disabledTextStyle:  GoogleFonts.inter(
                        textStyle: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: HexColor("#D16835"),
                        )
                    ),
                    weekendTextStyle: GoogleFonts.inter(
                        textStyle: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: HexColor("#D16835")
                        )
                    ),
                    holidayTextStyle: GoogleFonts.inter(
                        textStyle: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: HexColor("#D16835"),
                        )
                    ),
                    selectedDecoration: BoxDecoration(shape: BoxShape.circle,color: HexColor("#D16835")),
                    selectedTextStyle: GoogleFonts.inter(
                        textStyle: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: HexColor("#474747")
                        )
                    ),
                    isTodayHighlighted: false,
                    outsideTextStyle: GoogleFonts.inter(
                        textStyle: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: HexColor("#D16835"),
                        )
                    ),


                    defaultTextStyle: GoogleFonts.inter(
                        textStyle: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: HexColor("#D16835"),
                        )
                    ),

                  ),
                  onDaySelected: (_selectedDay, _focusedDay) {


                    setState(() {


                      context.read<TableCalendarProvider>().setDate(_selectedDay);
                      animationController.add(1);



                    });
                  },
                  selectedDayPredicate: (day)=>isSameDay(day, chosenDate),
                  availableGestures: AvailableGestures.horizontalSwipe,
                  pageAnimationEnabled: true,
                  rowHeight: MediaQuery.of(context).size.height*0.05,
                ):Center(child: CircularProgressIndicator()),
              ),
              !isSameDay(chosenDate,DateTime.now())?Align(
                  alignment:Alignment.topRight,
                  child: GestureDetector(
                    onTap: (){
                      context.read<TableCalendarProvider>().setDate(DateTime.now());
                      animationController.add(1);


                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left:12,right:15,top: 6),
                      child: Container(
                        height: 18,
                        width: 63,
                        decoration: BoxDecoration(
                            color: HexColor("#D16835"),
                            borderRadius: BorderRadius.circular(20)
                        ),
                        child: Center(child: Text("Today",style: GoogleFonts.inter(textStyle: TextStyle(color: HexColor("#474747"),fontWeight: FontWeight.w600,fontSize: 13)),)),
                      ),
                    ),
                  )
              ):Align(
                  alignment:Alignment.topRight,
                  child: Container(
                    margin: const EdgeInsets.only(right: 10,top: 10),
                    height: 21,
                    width: 70,
                  )
              ),
            ]
        ),
        SvgPicture.asset("images/journal_screen/cover_photo.svg"),
      ],
    ):Center(child: CircularProgressIndicator());
  }
}

