// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hexcolor/hexcolor.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:just_audio_background/just_audio_background.dart';
// import 'package:sleep/model/SleepJournalData.dart';
//
//
// class BuildVoiceNote extends StatefulWidget {
//
//
//   SleepJournalData card;
//   BuildVoiceNote({Key? key,required this.card}) : super(key: key);
//
//   @override
//   _BuildVoiceNoteState createState() => _BuildVoiceNoteState();
// }
//
// class _BuildVoiceNoteState extends State<BuildVoiceNote> {
//
//   bool isPlaying=false;
//   final player=new AudioPlayer();
//   Duration _duration= new Duration();
//   Duration _position= new Duration();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 25,right: 25,bottom: 25),
//       child: Container(
//         width: MediaQuery.of(context).size.width,
//         height: MediaQuery.of(context).size.height*0.15,
//         decoration: BoxDecoration(
//             color: HexColor("#222222"),
//             borderRadius: BorderRadius.circular(10)
//         ),
//         child: Row(
//
//           children: [
//             IconButton(
//
//                 onPressed: (){
//                   setState(() {
//                     widget.card.isPlaying=!widget.card.isPlaying;
//                   });
//
//                   if(player.processingState==ProcessingState.idle){
//                     final file=File(widget.card.path);
//                     setState(() {
//
//
//                       player.setAudioSource(AudioSource.uri(
//
//                           Uri.file(file.path),
//                           tag: MediaItem(
//                             title: "Title",
//                             id: file.path,
//                             artUri: Uri.parse('$file.path'),
//
//                           )
//
//
//                       ));
//
//
//
//
//                       player.play();
//                       isPlaying=true;
//
//
//
//
//
//                     });
//                   }
//                   else{
//                     setState(() {
//
//                       player.stop();
//                     });
//                   }
//
//
//
//
//
//
//
//
//
//
//                 },
//
//                 icon: (widget.card.isPlaying)?
//                 Icon(Icons.stop_circle_rounded,size: 60,color: HexColor("#DF916B"),)
//                     :Icon(Icons.play_circle_fill_rounded,size: 60,color: HexColor("#DF916B"),)),
//             Column(
//               children: [
//                 Slider(
//
//                     value: _position.inSeconds.toDouble(),
//                     min: 0,
//                     max: _duration.inSeconds.toDouble(),
//                     thumbColor: Colors.white,
//                     activeColor: Colors.white,
//                     inactiveColor: Colors.white.withOpacity(0.5),
//
//
//                     onChanged: (value){
//                       Duration newDuration=Duration(seconds: value.toInt());
//                       player.seek(newDuration);
//                     }),
//                 Padding(
//                   padding: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.02,right: MediaQuery.of(context).size.width*0.05),
//                   child: Row(
//                     children: [
//                       Text(_position.toString().split(":")[1]+":"+_position.toString().split(":")[2].split(".")[0],style: GoogleFonts.inter(fontSize:10, color: Colors.white,fontWeight: FontWeight.w600),),
//                       Text(" / ",style: GoogleFonts.inter(fontSize:10, color: Colors.white,fontWeight: FontWeight.w600),),
//
//                       Text(_duration.toString().split(":")[1]+":"+_duration.toString().split(":")[2].split(".")[0],style: GoogleFonts.inter(fontSize:10, color: Colors.white,fontWeight: FontWeight.w600),),
//
//
//                     ],
//                   ),
//                 ),
//               ],
//             )
//
//           ],
//
//         ),
//       ),
//     );
//   }
// }
