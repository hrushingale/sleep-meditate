import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:sleep/providers/journal_provider.dart';

class RecorderStopped extends StatelessWidget {
  const RecorderStopped({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: (){
            context.read<JournalProvider>().deleteRecording(context);


          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 42,
                height: 42,
                padding: EdgeInsets.all(8.0),

                decoration: BoxDecoration(color: HexColor("#2A2A2A"),shape: BoxShape.circle),
                child: SvgPicture.asset("images/recorder_stopped/trash.svg"),

              ),
              SizedBox(height: 5,),
              Text("Delete",
              style: GoogleFonts.inter(
                fontSize: 6.74,
                fontWeight: FontWeight.w600,
                color: HexColor("#C0C0C0")
              ),

              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20,right: 20),
          child: GestureDetector(
            onTap: (){
              context.read<JournalProvider>().saveVoiceNote();
              Navigator.pop(context);
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  padding: EdgeInsets.all(8.0),

                  decoration: BoxDecoration(
                      color: HexColor("#D16835"),
                  shape: BoxShape.circle,


                  ),
                  child: SvgPicture.asset("images/recorder_stopped/save.svg"),

                ),
                SizedBox(height: 5,),
                Text("Save",
                  style: GoogleFonts.inter(
                      fontSize: 6.74,
                      fontWeight: FontWeight.w600,
                      color: HexColor("#C0C0C0")
                  ),

                )

              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: (){
            context.read<JournalProvider>().resetRecording();
            context.read<JournalProvider>().setRecordingComplete(false);

          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 42,
                height: 42,
                padding: EdgeInsets.all(8.0),

                decoration: BoxDecoration(color: HexColor("#2A2A2A"),shape: BoxShape.circle),
                child: SvgPicture.asset("images/recorder_stopped/refresh.svg"),

              ),
              SizedBox(height: 5,),
              Text(
                "Re-start",
                style: GoogleFonts.inter(
                    fontSize: 6.74,
                    fontWeight: FontWeight.w600,
                    color: HexColor("#C0C0C0")
                ),

              )
            ],
          ),
        ),


      ],



    );
  }
}
