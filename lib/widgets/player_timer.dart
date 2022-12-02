import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:just_audio/just_audio.dart';
import 'package:numberpicker/numberpicker.dart';

class PlayerTimer extends StatefulWidget {

  AudioPlayer audioPlayer;
  PlayerTimer({Key? key,required this.audioPlayer}) : super(key: key);

  @override
  _PlayerTimerState createState() => _PlayerTimerState();
}

class _PlayerTimerState extends State<PlayerTimer> {
  int timerValue=12;



  @override
  Widget build(BuildContext context) {

    return Stack(
      alignment: Alignment.center,
      children:[
        Container(
          width: MediaQuery.of(context).size.width*0.7,
          height: MediaQuery.of(context).size.height*0.5,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: HexColor("#222222"),
          ),
          padding: EdgeInsets.all(10),


          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  NumberPicker(
                    minValue: 1,
                    maxValue: 60,
                    selectedTextStyle: GoogleFonts.inter(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      color: HexColor("#D16835"),
                      decoration:TextDecoration.none
                    ),


                    textStyle: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                        color: HexColor("#DADADA"),
                        decoration:TextDecoration.none

                    ),
                    onChanged: (value){
                      setState(() {
                        timerValue=value;
                      });

                      print(timerValue);

                    },
                    value: timerValue,

                  ),
                  Text("Mins",
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: HexColor("#D16835"),
                    fontWeight: FontWeight.bold
                  ),


                  )
                ],
              ),
              Text(
                "Sleep sounds will stop after this time as you fall asleep",
                style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    decoration: TextDecoration.none
                ),
                textAlign: TextAlign.center,


              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                        onPressed: (){
                          Navigator.pop(context);
                        },
                        child: Text(
                          "Cancel",
                          style: GoogleFonts.inter(

                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: HexColor("#DADADA")
                          ),


                        )



                    ),
                    ElevatedButton(
                      onPressed: (){

                        Navigator.pop(context);

                        Future.delayed(Duration(minutes: timerValue),(){

                          SystemNavigator.pop();
                          widget.audioPlayer.stop();

                        });




                      },
                      style: ElevatedButton.styleFrom(
                          primary: HexColor("#D16835"),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)
                          )
                      ),
                      child: Text(
                        "Done",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: Colors.white

                        ),


                      ),


                    )

                  ],
                ),
              )

            ],
          ),


        )
      ],
    );
  }
}
