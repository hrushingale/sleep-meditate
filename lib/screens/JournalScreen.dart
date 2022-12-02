import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:provider/provider.dart';
import 'package:sleep/model/Boxes.dart';
import 'package:sleep/model/SleepJournalData.dart';
import 'package:sleep/providers/table_calendar_provider.dart';
import 'package:sleep/screens/sleep_journal.dart';
import 'package:sleep/screens/sleep_journal_edit.dart';
import 'package:sleep/widgets/add_your_journal_widget.dart';
import 'package:sleep/widgets/build_voice_note.dart';
import 'package:sleep/widgets/sleep_schedule.dart';
import 'package:sleep/widgets/table_calendar_widget.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';

import '../main.dart';
import '../providers/journal_provider.dart';
import '../providers/music_player_provider.dart';
import '../widgets/custom_floating_button.dart';
import '../widgets/slidable_widget.dart';

class JournalScreen extends StatefulWidget {
  Stream<int> animationStream;

  JournalScreen({Key? key,required this.animationStream}) : super(key: key);


  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> with SingleTickerProviderStateMixin{
  late AnimationController animationController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    animationController=AnimationController(vsync: this,duration: Duration(milliseconds: 250),animationBehavior: AnimationBehavior.preserve);
    animationController.forward();
    widget.animationStream.listen((event) {
      refreshAnimation();
    });
  }
  void refreshAnimation(){
    print("animation refreshed");
    if(mounted) {
      setState(() {

      });
    }

    animationController.reset();
    animationController.forward();
  }

  @override
  Widget build(BuildContext context) {

    var selectedDate=context.watch<TableCalendarProvider>().chosenDate;
    var temp=context.watch<TableCalendarProvider>().temp;
    // var showAdd=context.watch<TableCalendarProvider>().showAdd;

    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //   // context.read<TableCalendarProvider>().getInitialDate();
    //
    //   if(temp==1){
    //     // context.read<TableCalendarProvider>().setDate(DateTime.now());
    //     context.read<TableCalendarProvider>().setTemp(0);
    //
    //   }
    // });




    return Scaffold(
      backgroundColor: HexColor("#191927"),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).size.height*0.1),
        child: Stack(

            children:[

              CustomFloatingButton(floatingStream: floatingController.stream,)
            ]

        ),
      ),
      body: SafeArea(
        child:Stack(
          children: [
            Positioned(
              left: MediaQuery.of(context).size.width*0.47,
              top: MediaQuery.of(context).size.height*0.58,
              child: Container(


                width: MediaQuery.of(context).size.width*0.8,
                height: MediaQuery.of(context).size.height*0.4,
                decoration: BoxDecoration(
                    gradient: RadialGradient(

                        colors: [
                          HexColor("#D16835").withOpacity(0.5),

                          HexColor("#D16835").withOpacity(0),
                        ]
                    )
                ),






              ),
            ),
            Column(

              children: [
                Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(bottomRight: Radius.circular(20),bottomLeft: Radius.circular(20)),
                        color: HexColor('#2E3033')

                    ),


                    child: TableCalendarWidget()),
                Expanded(
                  child: SingleChildScrollView(
                    child: SlideTransition(
                      position: Tween(
                          begin: Offset(0,1),
                          end: Offset(0,0)
                      ).animate(animationController),
                      child: Column(
                        children:  [



                          Padding(
                            padding: const EdgeInsets.all(25.0),
                            child: SleepSchedule(defaultSleep: 0),
                          ),

                          ValueListenableBuilder<Box<SleepJournalData>>(
                            valueListenable: Boxes.getSleepJournal().listenable(),
                            builder: (context,box,_){
                              final sleep=box.values.where((element) => isSameDay(element.dateTime, selectedDate)).toList().cast<SleepJournalData>();

                              if(sleep.isEmpty){
                                return GestureDetector(
                                    onTap: (){
                                      floatingController.add(true);
                                      print("add your journal tapped");
                                    },
                                    child: AddYourJournalWidget()
                                );

                              }
                              else{
                                return ListView.builder(

                                    shrinkWrap: true,
                                    scrollDirection: Axis.vertical,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: sleep.length,

                                    itemBuilder: (context, index) {

                                      final card=sleep[index];
                                      return Slidable(

                                          endActionPane:ActionPane(
                                            motion: ScrollMotion(),
                                            extentRatio: (card.type=="text")?0.8:0.5,
                                            children: <Widget>[
                                              (card.type=="text")?Builder(
                                                  builder: (context) {
                                                    return GestureDetector(
                                                      onTap:(){
                                                        showModalBottomSheet(
                                                            backgroundColor: Colors.transparent,
                                                            isScrollControlled: true,
                                                            context: context,
                                                            builder: (context) {

                                                              print("tapped");

                                                              return Wrap(
                                                                children: <Widget>[



                                                                  SleepJournalEdit(card: card,)

                                                                ],
                                                              );
                                                            });
                                                        Slidable.of(context)!.close();

                                                      },
                                                      child: Padding(
                                                        padding: const EdgeInsets.only( right: 10,bottom: 10),
                                                        child: SlidableElement(icon:  Icon(Icons.edit,color: HexColor("#474747")),label: 'Edit',),
                                                      ),
                                                    );
                                                  }
                                              ):Container(),



                                              Builder(
                                                  builder: (context) {
                                                    return GestureDetector(
                                                      onTap:(){
                                                        showDialog(context: context, builder: (context)=>AlertDialog(
                                                          title: const Text('Delete Journal'),

                                                          titleTextStyle: GoogleFonts.inter(
                                                            fontSize: 22,
                                                            fontWeight: FontWeight.bold,
                                                            color: Colors.black
                                                          ),
                                                          contentTextStyle: GoogleFonts.inter(
                                                            fontSize: 14,
                                                            color: Colors.black
                                                          ),

                                                          content: const Text('Are you sure you want to delete this journal?'),
                                                          actions: <Widget>[
                                                            TextButton(
                                                              onPressed: ()
                                                            {
                                                              Navigator.pop(context);


                                                            },

                                                              child: const Text('NO'),
                                                            ),
                                                            TextButton(

                                                              onPressed: () {

                                                              card.delete();

                                                              Navigator.pop(context);

                                                              },
                                                              child: const Text('YES'),
                                                            ),
                                                          ],
                                                        ));


                                                        Slidable.of(context)!.close();



                                                      },
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(bottom: 10),
                                                        child: SlidableElement(icon: Icon(Icons.delete,color: HexColor("#474747"),),label: 'Delete',),
                                                      ),
                                                    );
                                                  }
                                              ),



                                            ],
                                          ) ,
                                          child: (card.type=="text")?buildListTile(card,context):BuildVoiceNote(card: card)

                                      );




                                    });


                              }




                            },

                          ),

                          SizedBox(height: 100,)
                        ],
                      ),
                    ),
                  ),
                ),

              ],
            ),


          ],
        )


      ),

    );

  }

  Widget buildListTile(SleepJournalData card,BuildContext context){
    return Padding(
      padding: const EdgeInsets.only(left: 25,right: 25,bottom: 10),
      child: Container(
        width: MediaQuery.of(context).size.width,

        height: 80,
        decoration: BoxDecoration(
            color: HexColor("#222222"),
          borderRadius: BorderRadius.circular(10)
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10.0,right: 10),
              child: SvgPicture.asset("images/main_screen/sleep_journal_icon.svg"),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Text(
                  "Sleep Journal",
                  style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: HexColor("#DADADA")
                  ),

                ),
                SizedBox(height: 10,),
                Text(
                  card.notes,
                  style: GoogleFonts.inter(
                      fontSize: 8,
                      fontWeight: FontWeight.w300,
                      color: Colors.white
                  ),

                )

              ],
            ),
          ],
        ),
      ),

    );
  }


}
