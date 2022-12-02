import 'dart:io';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_sound/flutter_sound.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:sleep/model/Boxes.dart';
import 'package:sleep/model/SleepJournalData.dart';
import 'package:sleep/providers/journal_provider.dart';
import 'package:sleep/widgets/recorder_stopped.dart';
import 'package:intl/intl.dart';

class VoiceJournal extends StatefulWidget {
  const VoiceJournal({Key? key}) : super(key: key);

  @override
  State<VoiceJournal> createState() => _VoiceJournalState();
}

class _VoiceJournalState extends State<VoiceJournal> {

  bool permissionGranted=false;



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getMicPermission();


  }

  Future getMicPermission()async{
    var status1=await Permission.microphone.status;
    if(!status1.isGranted){
      await Permission.microphone.request();



    }

    var status2=await Permission.notification.status;
    if(!status2.isGranted){

      await Permission.notification.request();
    }
    setState(() {

    });

  }







  @override
  Widget build(BuildContext context) {

    var recorder=context.watch<JournalProvider>().recorder;
    var recordingComplete=context.watch<JournalProvider>().recordingComplete;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: HexColor("#121212"),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(

              "Voice journal",
              style: GoogleFonts.inter(

                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white

              ),



            ),
          ),



          (!recorder.isRecording && !recordingComplete)?Center(
            child: Text(
              "Record your voice here!",
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  fontSize: 24

              ),
            ),
          ):AudioWaveforms(
              waveStyle: WaveStyle(
                  waveColor: HexColor("#E1605D")
              ),

              size: Size(MediaQuery.of(context).size.width, MediaQuery.of(context).size.height*0.2),

              recorderController: recorder),






          Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: GestureDetector(
                onTap: ()async{

                  if(!recorder.isRecording){

                    context.read<JournalProvider>().recordVoiceNote();
                  }
                  else{
                    context.read<JournalProvider>().stopVoiceNote();
                    context.read<JournalProvider>().setRecordingComplete(true);
                  }

                },
                  child: (recordingComplete)?RecorderStopped()
                      :(recorder.isRecording)?Padding(
                        padding: const EdgeInsets.only(bottom: 15.0),
                        child: SvgPicture.asset("images/journal_screen/mic_stop.svg",width: 80,height: 80,),
                      ):
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: SvgPicture.asset("images/journal_screen/mic_recorder.svg",width: 80,height: 80,),
                  )


              ),
            ),
          )
        ],
      ),

    );
  }
}
