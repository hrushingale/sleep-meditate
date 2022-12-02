import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:provider/provider.dart';
import 'package:sleep/model/SleepJournalData.dart';

import '../providers/music_player_provider.dart';



class BuildVoiceNote extends StatefulWidget {


  SleepJournalData card;
  BuildVoiceNote({Key? key,required this.card}) : super(key: key);

  @override
  _BuildVoiceNoteState createState() => _BuildVoiceNoteState();
}

class _BuildVoiceNoteState extends State<BuildVoiceNote> {

  final audioPlayer=AudioPlayer();

  bool isPlaying=false;


  int x=0;

  Duration position=Duration();
  Duration duration=Duration();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }
  void setAudioFile(String path){


    final file=File(path);
    audioPlayer.setAudioSource(AudioSource.uri(
        Uri.parse(file.path),


        tag: MediaItem(
          title: "Voice Note",
          id: path,
          artUri: Uri.parse('https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep_art.png?alt=media&token=1e02dee2-07e5-491f-a7d9-3307dfaa2160'),

        )

    ));
    audioPlayer.durationStream.listen((event) {
      setState(() {

        duration=event!;
      });
    });


    audioPlayer.positionStream.listen((event) {
      setState(() {

        position=event;
      });
      if(audioPlayer.position==audioPlayer.duration){
        print("clip ended");
        setState(() {
          audioPlayer.seek(Duration(seconds: 0));
          isPlaying=false;
          audioPlayer.stop();

        });





      }

    });



  }
  void pausePlayer(){


      audioPlayer.pause();
      // setState(() {
      isPlaying=false;
    // });
  }
  void playPlayer(){


      audioPlayer.play();
      // setState(() {
        isPlaying=true;
      // });



  }

  // @override
  // void dispose() {
  //   // TODO: implement dispose
  //   super.dispose();
  //   audioPlayer.dispose();
  // }



  @override
  Widget build(BuildContext context) {
    // final position=context.watch<MusicPlayerProvider>().position;
    // final duration=context.watch<MusicPlayerProvider>().duration;

    return Padding(
      padding: const EdgeInsets.only(left: 25,right: 25,bottom: 15,top: 5),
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
              padding: const EdgeInsets.only(bottom: 35.0,right: 10),
              child: IconButton(




                  onPressed: (){


                      if(audioPlayer.playing){
                        setState(() {

                          pausePlayer();
                        });

                      }
                      else{
                        if(x==0){

                          setAudioFile(widget.card.path);
                          setState(() {
                            isPlaying=true;
                          });
                        }
                        setState(() {

                          playPlayer();
                        });
                      }



                    // if(!player.playing){
                    //   setState(() {
                    //     player.play();
                    //     isPlaying=true;
                    //   });
                    // }
                    //
                    // else{
                    //   setState(() {
                    //     player.seek(Duration(seconds: 0));
                    //
                    //     player.stop();
                    //   });
                    // }

                  },

                  icon: (audioPlayer.playing&&isPlaying)?
                  Icon(Icons.stop_circle_rounded,size: 60,color: HexColor("#DF916B"),)
                      :Icon(Icons.play_circle_fill_rounded,size: 60,color: HexColor("#DF916B"),)),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SliderTheme(
                  data: SliderThemeData(
                  trackHeight: 2,
                  thumbShape: RoundSliderThumbShape(enabledThumbRadius: 5),
                  ),
                  child: Container(
                    width: MediaQuery.of(context).size.width*0.7,
                    child: Slider(

                        value: isPlaying?position.inSeconds.toDouble():0,
                        min: 0,
                        max: duration.inSeconds.toDouble(),
                        thumbColor: Colors.white,
                        activeColor: Colors.white,
                        inactiveColor: Colors.white.withOpacity(0.5),


                        onChanged: (value){

                            Duration newDuration =
                                Duration(seconds: value.toInt());
                            audioPlayer.seek(newDuration);

                        }),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.02,right: MediaQuery.of(context).size.width*0.05),
                  child: Row(
                    children: [
                      // Text(_position.toString().split(":")[1]+":"+_position.toString().split(":")[2].split(".")[0],style: GoogleFonts.inter(fontSize:10, color: Colors.white,fontWeight: FontWeight.w600),),
                      // Text(" / ",style: GoogleFonts.inter(fontSize:10, color: Colors.white,fontWeight: FontWeight.w600),),

                      Text(widget.card.min.toString().padLeft(2, '0')+":"+widget.card.seconds.toString().padLeft(2, '0'),style: GoogleFonts.inter(fontSize:10, color: Colors.white,fontWeight: FontWeight.w600),),


                    ],
                  ),
                ),
              ],
            )

          ],

        ),
      ),
    );
  }
}
