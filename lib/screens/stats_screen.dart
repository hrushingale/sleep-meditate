import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:sleep/model/Boxes.dart';
import 'package:sleep/model/SleepJournalData.dart';
import 'package:sleep/model/SleepScheduleData.dart';
import 'package:intl/intl.dart';
import 'package:sleep/widgets/sort_stats_widget.dart';
import 'package:sleep/widgets/stats_element.dart';
import 'package:table_calendar/table_calendar.dart';

import '../main.dart';

class StatsScreen extends StatefulWidget {

  Stream<int> sortOption;
  StatsScreen({Key? key,required this.sortOption}) : super(key: key);

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  DateTime dateTime=DateTime.now();
  DateFormat dateFormat=DateFormat("dd MMM yy");
  FocusNode searchNode=FocusNode();
  TextEditingController searchController=TextEditingController(text: "");
  // List<SleepScheduleData> elements=[];

  int selectIndex=1;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.sortOption.listen((event) {
      setSort(event);
    });

  }

  void setSort(int value){
    setState(() {
      selectIndex=value;
    });
  }





  void selectDate()async{
    final box=await Hive.openBox('timeDetails');
    DateTime initial=box.get('initialDate');
    DateTime? selectedDate=await showDatePicker(
        context: context,
        builder: ((context, child) {
          return Theme(
              data:ThemeData().copyWith(
                colorScheme: ColorScheme.light(
                  primary: HexColor("#D16835"),
                  onPrimary: HexColor("#474747"),
                  surface: HexColor("#D16835"),
                  onSurface: Colors.white,



                ),







                dialogBackgroundColor: HexColor("#222222"),




              ),
              child: child!);
        }),
        initialDate: DateTime.now(),
        firstDate:initial,
        lastDate: DateTime(2032,12,31)
    );
    setState(() {
      dateTime=selectedDate!;
    });




  }

  List<SleepScheduleData> taskSearch=[];

  void searchDB(String query){



    final journalBox=Boxes.getSleepJournal();
    final scheduleBox=Boxes.getSleepSchedule();

    if(query==""){
      taskSearch=scheduleBox.values.toList();
    }
    else{
      final journalSearch=journalBox.values.where((element) {

        final soundTitle=element.notes.toLowerCase();
        final input=query.toLowerCase();

        return soundTitle.contains(input);
      }).toList();
      print("journal search:"+journalSearch.toString());

      if(journalSearch.isNotEmpty){
        taskSearch=scheduleBox.values.where((element) => isSameDay(element.dateTime, journalSearch.first.dateTime)).toList();
      }
      else{
        taskSearch=[];
        print("task search:"+taskSearch.toString());
      }




    }
    
    

    
    

    setState(() {

    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: HexColor("#191927"),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20.0,right: 20,top: 20),
                child: Text("Stats",
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: HexColor("#DADADA")
                  ),

                ),
              ),
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Padding(padding: EdgeInsets.only(top: 10),
                    child: Image.asset("images/stats_screen/cover.png"),

                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: 150,
                          height: 80,
                          decoration: BoxDecoration(
                              color: HexColor("#222222"),
                              borderRadius: BorderRadius.circular(15)
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Hours slept",

                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: HexColor("#DADADA")
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 5,),
                              ValueListenableBuilder<Box<SleepScheduleData>>(

                                  valueListenable: Boxes.getSleepSchedule().listenable(),

                                  builder: (context,box,_){

                                    final elements=box.values.toList().cast<SleepScheduleData>();
                                    int sumHr=0,sumMin=0;
                                    elements.forEach((element) {

                                      sumHr=sumHr+element.diffHour;
                                      sumMin=sumMin+element.diffMin;
                                    });
                                    sumHr=sumHr+(sumMin~/60);
                                    sumMin=sumMin%60;


                                    return Text(
                                      sumHr.toString()+" hrs "+sumMin.toString().padLeft(2,'0')+" mins ",
                                      style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w600,
                                          color: HexColor("#D16835"),
                                        fontSize: 14
                                      ),

                                    );



                                  }


                              ),

                            ],
                          ),
                        ),
                        Container(
                          width: 150,
                          height: 80,
                          decoration: BoxDecoration(
                              color: HexColor("#222222"),
                              borderRadius: BorderRadius.circular(15)
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Days",

                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: HexColor("#DADADA")
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 5,),
                              ValueListenableBuilder<Box<SleepScheduleData>>(

                                  valueListenable: Boxes.getSleepSchedule().listenable(),

                                  builder: (context,box,_){

                                    final elements=box.values.toList().cast<SleepScheduleData>();


                                    return Text(
                                      elements.length.toString(),
                                      style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w600,
                                          color: HexColor("#D16835")
                                      ),

                                    );



                                  }


                              ),

                            ],
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20.0,right: 20,top: 20,bottom: 20),
                child: Row(
                  children: [

                    Expanded(
                      child: Container(
                        width: MediaQuery.of(context).size.width*0.32,
                        height: 38,
                        child: ElevatedButton.icon(
                          onPressed: (){
                            selectDate();
                          },
                          icon: SvgPicture.asset("images/stats_screen/calendar.svg",),
                          label: Text(
                            dateFormat.format(dateTime),
                            style: GoogleFonts.roboto(
                                color: HexColor("#D16835"),
                                fontSize: 13,
                                fontWeight: FontWeight.bold
                            ),

                          ),
                          style: ElevatedButton.styleFrom(
                              primary: HexColor("#222222"),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20)
                              )

                          ),

                        ),
                      ),
                    ),
                    SizedBox(width: 10,),
                    Container(
                      width: MediaQuery.of(context).size.width*0.5,
                      height: 38,
                      decoration: BoxDecoration(
                          color: HexColor("#222222"),
                          borderRadius: BorderRadius.circular(20)
                      ),
                      child: TextField(


                        focusNode: searchNode,
                        controller: searchController,
                        cursorColor: HexColor("#DADADA"),
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            color:HexColor("#DADADA"),
                            fontSize: 12
                        ),


                        decoration: InputDecoration(
                          suffixIcon: GestureDetector(
                            onTap: (){
                              showDialog(context: context, builder: (context)=>SortStatsDialog(selectIndex: selectIndex,));
                            },
                            child: Container(
                              margin: EdgeInsets.only(right: 10),


                                child: SvgPicture.asset("images/stats_screen/sort.svg",width: 20,height: 20,)),
                          ),

                          suffixIconConstraints: BoxConstraints(),



                          fillColor: HexColor("#222222"),
                          filled: true,

                          contentPadding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height*0.02,horizontal: 5),
                          prefixIcon: Container(
                              margin: const EdgeInsets.only(left: 10,right: 10),
                              child: Icon(Icons.search,color: HexColor("#D16835"),)),


                          prefixIconConstraints: const BoxConstraints(),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.transparent),
                            borderRadius: BorderRadius.circular(20),
                          ),


                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(width: 0,style: BorderStyle.none),
                          ),
                          hintText: (searchNode.hasFocus)?"":"Search",
                          hintStyle: GoogleFonts.roboto(
                              fontSize: 12,
                              color: HexColor("#DADADA")
                          ),





                        ),


                        onChanged: (value){

                          searchDB(value);

                        },
                      ),
                    )


                  ],
                ),
              ),
              ValueListenableBuilder<Box<SleepScheduleData>>(

                  valueListenable: Boxes.getSleepSchedule().listenable(),

                  builder: (context,box,_){

                    final elements=box.values.toList().cast<SleepScheduleData>();
                    elements.sort((a, b) => a.dateTime.compareTo(b.dateTime));
                    widget.sortOption.listen((value) {
                      switch(value){
                        case 0:{
                          print("sort selected:"+value.toString());

                            taskSearch=box.values.toList().cast<SleepScheduleData>().reversed.toList();
                            taskSearch.sort((a, b) => a.dateTime.compareTo(b.dateTime));
                            taskSearch=taskSearch.reversed.toList();



                          break;
                        }

                        case 1:{
                          print("sort selected:"+value.toString());

                          taskSearch=box.values.toList().cast<SleepScheduleData>().reversed.toList();
                          taskSearch.sort((a, b) => a.dateTime.compareTo(b.dateTime));

                          break;
                        }

                        case 2:{
                          print("sort selected:"+value.toString());
                            taskSearch=box.values.toList().cast<SleepScheduleData>();
                            taskSearch.sort((a, b) => a.diffHour.compareTo(b.diffHour),);


                          break;
                        }

                        case 3:{
                          print("sort selected:"+value.toString());
                            taskSearch=box.values.toList().cast<SleepScheduleData>();
                            taskSearch.sort((a, b) => a.diffHour.compareTo(b.diffHour),);
                            taskSearch=taskSearch.reversed.toList();
                          break;
                        }
                      }

                      setState(() {

                      });
                    });



                    return ListView.builder(

                      itemCount: (searchController.text.isEmpty)?elements.length:taskSearch.length,
                        shrinkWrap: true,
                        physics: BouncingScrollPhysics(),
                        itemBuilder: (context, index) {

                          final element=(taskSearch.isEmpty)?elements[index]:taskSearch[index];
                          return (taskSearch.isEmpty&&searchController.text.isNotEmpty)?Container(child: Text("No elements!"),):Padding(
                            padding: const EdgeInsets.only(left: 20, right: 20,bottom: 20),
                            child: StatsElement(sleepScheduleData: element),
                          );

                    });



                  }


              ),
              SizedBox(height: 100,)


            ],
          ),
        ),
      ),



    );
  }

}
