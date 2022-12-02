// import 'dart:io';
//
// import 'package:audio_waveforms/audio_waveforms.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// // import 'package:flutter_sound/flutter_sound.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hexcolor/hexcolor.dart';
// import 'package:hive/hive.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:provider/provider.dart';
// import 'package:sleep/model/Boxes.dart';
// import 'package:sleep/model/SleepJournalData.dart';
// import 'package:sleep/providers/journal_provider.dart';
// import 'package:sleep/widgets/recorder_stopped.dart';
// import 'package:intl/intl.dart';
//
// class VoiceJournal extends StatefulWidget {
//   const VoiceJournal({Key? key}) : super(key: key);
//
//   @override
//   State<VoiceJournal> createState() => _VoiceJournalState();
// }
//
// class _VoiceJournalState extends State<VoiceJournal> {
//
//   DateFormat format=DateFormat('dd-M-yyyy ss');
//
//   List<String> pathFiles=[];
//
//   RecorderController recorder=RecorderController();
//   late Directory appDirectory;
//   String? path;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     // final recorder=RecorderController();
//     _getDir();
//   }
//
//
//   void _getDir() async {
//     appDirectory = (await getExternalStorageDirectory())!;
//     path = "${appDirectory.path}/${format.format(DateTime.now())}.aac";
//   }
//
//   void addToDB(String path){
//     final box=Boxes.getSleepJournal();
//     SleepJournalData voiceJournalData=SleepJournalData()
//     ..dateTime=DateTime.now()
//     ..path=path
//     ..type="voice"
//     ..notes="";
//
//     box.add(voiceJournalData);
//
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(10),
//         color: HexColor("#121212"),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//
//             "Voice journal",
//             style: GoogleFonts.inter(
//
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//                 color: Colors.white
//
//             ),
//
//
//
//           ),
//
//           Center(
//             child: Text(
//               "Record your voice here!",
//               style: GoogleFonts.inter(
//                 fontWeight: FontWeight.w500,
//                 color: Colors.white,
//                 fontSize: 24
//
//               ),
//             ),
//           ),
//
//           Center(
//             child: AudioWaveforms(
//
//                 size: Size(MediaQuery.of(context).size.width, 200.0),
//
//                 recorderController: recorder),
//           ),
//
//           Center(
//             child: GestureDetector(
//               onTap: ()async{
//
//                 if(recorder.isRecording){
//                   final path=await recorder.stop();
//                   final audioFile=File(path!);
//                   // await audioFile.create();
//                   // audioFile.writeAsBytes([]);
//                   pathFiles.add(path);
//                   print(pathFiles);
//                   print(audioFile);
//                   addToDB(path);
//                 }
//                 else{
//
//                   await recorder.record(path);
//                 }
//
//               },
//                 child: (recorder.isRecording)?SvgPicture.asset("images/journal_screen/mic_stop.svg",width: 60,height: 60,):
//                 SvgPicture.asset("images/journal_screen/mic_recorder.svg",width: 60,height: 60,)
//
//
//             )
//             ,
//           )
//         ],
//       ),
//
//     );
//   }
// }
